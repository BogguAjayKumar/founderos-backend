import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../sites/content_patcher.dart';

/// Structured output returned by the FounderOS AI Change Orchestrator.
class OrchestratorResult {
  OrchestratorResult({
    required this.summary,
    required this.impactTag,
    required this.aiProvider,
    required this.diffs,
    required this.affectedSites,
  });

  final String summary;
  final String impactTag;
  final String aiProvider;
  final List<FieldDiff> diffs;
  final List<String> affectedSites;
}

/// Converts voice transcripts, ML Kit OCR text, and optional uploaded camera
/// banners into validated, site-targeted [FieldDiff] proposals.
///
/// Uses Gemini (`gemini-2.0-flash`) when `geminiApiKey` is configured in
/// `config/passwords.yaml` or `GEMINI_API_KEY` env var. Automatically falls
/// back to a deterministic rule-based parser so demos keep working offline or
/// without an API key.
class AiOrchestrator {
  static Future<OrchestratorResult> analyze({
    required Session session,
    required List<Site> sites,
    required String sourceType,
    String? voiceTranscript,
    String? ocrText,
    MediaAsset? mediaAsset,
  }) async {
    final apiKey =
        session.passwords['geminiApiKey'] ??
        Platform.environment['GEMINI_API_KEY'];

    final combinedParts = <String>[
      if (voiceTranscript != null && voiceTranscript.trim().isNotEmpty)
        'Voice command: ${voiceTranscript.trim()}',
      if (ocrText != null && ocrText.trim().isNotEmpty)
        'Camera OCR text: ${ocrText.trim()}',
    ];
    final combinedInput = combinedParts.join('\n').trim();

    if (apiKey != null && apiKey.trim().isNotEmpty) {
      try {
        final geminiResult = await _callGemini(
          apiKey: apiKey.trim(),
          sites: sites,
          voiceTranscript: voiceTranscript,
          ocrText: ocrText,
          mediaAsset: mediaAsset,
        );
        if (geminiResult != null && geminiResult.diffs.isNotEmpty) {
          return geminiResult;
        }
      } catch (e, stack) {
        session.log(
          'Gemini call failed, falling back to deterministic parser: $e',
          level: LogLevel.warning,
          stackTrace: stack,
        );
      }
    }

    return FallbackParser.parse(
      sites: sites,
      combinedInput: combinedInput,
      voiceTranscript: voiceTranscript,
      ocrText: ocrText,
      mediaAsset: mediaAsset,
    );
  }

  static Future<OrchestratorResult?> _callGemini({
    required String apiKey,
    required List<Site> sites,
    String? voiceTranscript,
    String? ocrText,
    MediaAsset? mediaAsset,
  }) async {
    final siteContext = sites.map((s) {
      return {
        'siteKey': s.siteKey,
        'name': s.name,
        'category': s.category,
        'content': jsonDecode(s.contentJson),
      };
    }).toList();

    final prompt =
        '''
You are the AI Change Orchestrator for FounderOS.
Your job is to convert a founder's phone sensor inputs (microphone transcript and/or camera OCR text, plus optional uploaded promo banner URL) into precise JSON diffs for the connected websites below.

Connected websites and their current content:
${jsonEncode(siteContext)}

Sensor inputs:
- Voice transcript: ${voiceTranscript ?? '(none)'}
- Camera OCR text: ${ocrText ?? '(none)'}
- Uploaded media public URL: ${mediaAsset?.publicUrl ?? '(none)'}

Rules:
1. Only use existing siteKey values from the connected websites list.
2. Allowed path patterns:
   - "pricingPlans.<planId>.price" (integer in INR, no currency symbol)
   - "pricingPlans.<planId>.name"
   - "contact.email", "contact.phone", "contact.address"
   - "hero.heading", "hero.subtitle"
   - "promoBannerUrl" (use the uploaded media public URL if a poster/banner is being published)
   - "announcements.+" (newValue must be a JSON string: {"id":"...","title":"...","body":"...","tag":"Promotion","createdAt":"<ISO-8601>"})
3. If the command mentions "both" or "all websites", emit diffs for every connected website.
4. For pricing changes, match FinEdge plans (starter, professional, enterprise) and GrowthX plans (basic, growth, premium).
5. Return ONLY valid JSON matching this schema:
{
  "summary": "Short 1-sentence human summary",
  "impactTag": "Pricing | Contact | Promotion | Content",
  "diffs": [
    {
      "siteKey": "finedge",
      "path": "pricingPlans.professional.price",
      "label": "FinEdge Professional Plan Price",
      "oldValue": "999",
      "newValue": "1199"
    }
  ]
}
''';

    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey',
    );
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final request = await client.postUrl(uri);
      request.headers.contentType = ContentType.json;
      request.write(
        jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt},
              ],
            },
          ],
          'generationConfig': {
            'responseMimeType': 'application/json',
            'temperature': 0.1,
          },
        }),
      );
      final response = await request.close().timeout(
        const Duration(seconds: 15),
      );
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return null;
      }

      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final candidates = decoded['candidates'] as List<dynamic>?;
      if (candidates == null || candidates.isEmpty) return null;
      final parts =
          ((candidates.first as Map)['content'] as Map?)?['parts']
              as List<dynamic>?;
      final rawText = parts?.first?['text'] as String?;
      if (rawText == null || rawText.trim().isEmpty) return null;

      final parsed = jsonDecode(rawText) as Map<String, dynamic>;
      final siteMap = {for (final s in sites) s.siteKey: s};
      final rawDiffs = (parsed['diffs'] as List<dynamic>? ?? []);
      final validDiffs = <FieldDiff>[];
      final affected = <String>{};

      for (final d in rawDiffs) {
        if (d is! Map) continue;
        final siteKey = d['siteKey']?.toString().toLowerCase() ?? '';
        final path = d['path']?.toString() ?? '';
        final newValue = d['newValue']?.toString() ?? '';
        if (!siteMap.containsKey(siteKey) || path.isEmpty) continue;

        final currentContent =
            jsonDecode(siteMap[siteKey]!.contentJson) as Map<String, dynamic>;
        final actualOld = path == 'announcements.+'
            ? ''
            : ContentPatcher.formatValue(
                ContentPatcher.getAtPath(currentContent, path),
              );

        validDiffs.add(
          FieldDiff(
            siteKey: siteKey,
            path: path,
            label: d['label']?.toString() ?? '$siteKey · $path',
            oldValue: actualOld,
            newValue: newValue,
          ),
        );
        affected.add(siteKey);
      }

      if (validDiffs.isEmpty) return null;
      return OrchestratorResult(
        summary:
            parsed['summary']?.toString() ??
            'AI-proposed update across ${affected.join(', ')}',
        impactTag: parsed['impactTag']?.toString() ?? 'Content',
        aiProvider: 'gemini',
        diffs: validDiffs,
        affectedSites: affected.toList(),
      );
    } finally {
      client.close(force: true);
    }
  }
}

/// Deterministic rule-based parser covering core FounderOS demo commands:
/// - Pricing updates (`starter`, `professional`, `enterprise`, `basic`, `growth`, `premium`)
/// - Contact updates (email, phone, office address)
/// - Hero heading updates
/// - Promotional poster / announcement publishing (camera + optional voice)
class FallbackParser {
  static OrchestratorResult parse({
    required List<Site> sites,
    required String combinedInput,
    String? voiceTranscript,
    String? ocrText,
    MediaAsset? mediaAsset,
  }) {
    final text = combinedInput;
    final lower = text.toLowerCase();
    final contentByKey = {
      for (final s in sites)
        s.siteKey: jsonDecode(s.contentJson) as Map<String, dynamic>,
    };

    final explicitAll =
        lower.contains('both') ||
        lower.contains('all website') ||
        lower.contains('all site') ||
        lower.contains('every website') ||
        lower.contains('everywhere');

    final explicitTargets = <String>{
      if (lower.contains('finedge') || lower.contains('finance')) 'finedge',
      if (lower.contains('growthx') || lower.contains('marketing')) 'growthx',
    };

    final diffs = <FieldDiff>[];
    final tags = <String>{};

    List<String> resolveTargets({String? defaultSite}) {
      if (explicitAll) return sites.map((s) => s.siteKey).toList();
      if (explicitTargets.isNotEmpty) {
        return explicitTargets.where(contentByKey.containsKey).toList();
      }
      if (defaultSite != null && contentByKey.containsKey(defaultSite)) {
        return [defaultSite];
      }
      return sites.map((s) => s.siteKey).toList();
    }

    // 1. Pricing plan updates
    final planOwners = <String, String>{
      'starter': 'finedge',
      'professional': 'finedge',
      'enterprise': 'finedge',
      'basic': 'growthx',
      'growth': 'growthx',
      'premium': 'growthx',
    };
    final planMatched = _extractPriceUpdates(text, planOwners);
    for (final match in planMatched) {
      final siteKey = match.siteKey;
      final content = contentByKey[siteKey];
      if (content == null) continue;
      final path = 'pricingPlans.${match.planId}.price';
      final oldVal = ContentPatcher.formatValue(
        ContentPatcher.getAtPath(content, path),
      );
      final siteName = sites.firstWhere((s) => s.siteKey == siteKey).name;
      final planLabel =
          '${match.planId[0].toUpperCase()}${match.planId.substring(1)}';
      diffs.add(
        FieldDiff(
          siteKey: siteKey,
          path: path,
          label: '$siteName $planLabel Plan Price (INR)',
          oldValue: oldVal,
          newValue: match.newPrice.toString(),
        ),
      );
      tags.add('Pricing');
    }

    // 2. Contact email update
    final emailMatch = RegExp(
      r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b',
    ).firstMatch(text);
    if (emailMatch != null) {
      final newEmail = emailMatch.group(0)!;
      for (final siteKey in resolveTargets()) {
        final content = contentByKey[siteKey]!;
        final siteName = sites.firstWhere((s) => s.siteKey == siteKey).name;
        diffs.add(
          FieldDiff(
            siteKey: siteKey,
            path: 'contact.email',
            label: '$siteName Contact Email',
            oldValue: ContentPatcher.formatValue(
              ContentPatcher.getAtPath(content, 'contact.email'),
            ),
            newValue: newEmail,
          ),
        );
      }
      tags.add('Contact');
    }

    // 3. Contact phone update
    final phoneMatch = RegExp(
      r'(\+?\d{1,3}[\s-]?)?\b\d{5}[\s-]?\d{5}\b',
    ).firstMatch(text);
    if (phoneMatch != null) {
      final newPhone = phoneMatch.group(0)!.trim();
      for (final siteKey in resolveTargets()) {
        final content = contentByKey[siteKey]!;
        final siteName = sites.firstWhere((s) => s.siteKey == siteKey).name;
        diffs.add(
          FieldDiff(
            siteKey: siteKey,
            path: 'contact.phone',
            label: '$siteName Contact Phone',
            oldValue: ContentPatcher.formatValue(
              ContentPatcher.getAtPath(content, 'contact.phone'),
            ),
            newValue: newPhone,
          ),
        );
      }
      tags.add('Contact');
    }

    // 4. Office address update
    final addressMatch = RegExp(
      r'(?:address|location|office)\s+(?:to|is|:)\s+([^.\n]+)',
      caseSensitive: false,
    ).firstMatch(text);
    if (addressMatch != null) {
      final newAddress = addressMatch.group(1)!.trim();
      for (final siteKey in resolveTargets()) {
        final content = contentByKey[siteKey]!;
        final siteName = sites.firstWhere((s) => s.siteKey == siteKey).name;
        diffs.add(
          FieldDiff(
            siteKey: siteKey,
            path: 'contact.address',
            label: '$siteName Office Address',
            oldValue: ContentPatcher.formatValue(
              ContentPatcher.getAtPath(content, 'contact.address'),
            ),
            newValue: newAddress,
          ),
        );
      }
      tags.add('Contact');
    }

    // 5. Hero heading update
    final headingMatch = RegExp(
      r'(?:heading|headline|title)\s+(?:to|as|:)\s+["'
      "'"
      r']?([^.\n"'
      "'"
      r']+)["'
      "'"
      r']?',
      caseSensitive: false,
    ).firstMatch(text);
    if (headingMatch != null &&
        !lower.contains('promo') &&
        !lower.contains('announcement')) {
      final newHeading = headingMatch.group(1)!.trim();
      for (final siteKey in resolveTargets()) {
        final content = contentByKey[siteKey]!;
        final siteName = sites.firstWhere((s) => s.siteKey == siteKey).name;
        diffs.add(
          FieldDiff(
            siteKey: siteKey,
            path: 'hero.heading',
            label: '$siteName Hero Heading',
            oldValue: ContentPatcher.formatValue(
              ContentPatcher.getAtPath(content, 'hero.heading'),
            ),
            newValue: newHeading,
          ),
        );
      }
      tags.add('Content');
    }

    // 6. Camera promo banner + OCR announcement publishing
    final hasPromoSignal =
        mediaAsset != null ||
        lower.contains('promo') ||
        lower.contains('offer') ||
        lower.contains('discount') ||
        lower.contains('sale') ||
        lower.contains('poster') ||
        lower.contains('banner') ||
        lower.contains('announcement') ||
        lower.contains('launch') ||
        RegExp(r'\d+\s*%\s*off', caseSensitive: false).hasMatch(text);

    if (hasPromoSignal) {
      final targets = resolveTargets();
      final nowIso = DateTime.now().toUtc().toIso8601String();
      final headlineSource = (ocrText != null && ocrText.trim().isNotEmpty)
          ? ocrText.trim().split('\n').first.trim()
          : (voiceTranscript?.trim() ?? 'New Promotion');
      final promoTitle = headlineSource.length > 64
          ? '${headlineSource.substring(0, 61)}...'
          : headlineSource;
      final promoBody = (ocrText != null && ocrText.trim().isNotEmpty)
          ? ocrText.trim()
          : (voiceTranscript?.trim() ?? 'Published live via FounderOS.');

      for (final siteKey in targets) {
        final content = contentByKey[siteKey]!;
        final siteName = sites.firstWhere((s) => s.siteKey == siteKey).name;

        if (mediaAsset != null) {
          diffs.add(
            FieldDiff(
              siteKey: siteKey,
              path: 'promoBannerUrl',
              label: '$siteName Promo Banner Image',
              oldValue: ContentPatcher.formatValue(
                ContentPatcher.getAtPath(content, 'promoBannerUrl'),
              ),
              newValue: mediaAsset.publicUrl,
            ),
          );
        }

        final announcementObj = jsonEncode({
          'id': 'promo-${DateTime.now().millisecondsSinceEpoch}-$siteKey',
          'title': promoTitle,
          'body': promoBody,
          'tag': mediaAsset != null ? 'Poster Sync' : 'Announcement',
          if (mediaAsset != null) 'imageUrl': mediaAsset.publicUrl,
          'createdAt': nowIso,
        });

        diffs.add(
          FieldDiff(
            siteKey: siteKey,
            path: 'announcements.+',
            label: '$siteName New Announcement',
            oldValue: '',
            newValue: announcementObj,
          ),
        );
      }
      tags.add('Promotion');
    }

    // 7. Generic fallback announcement if nothing matched but text was provided
    if (diffs.isEmpty && text.trim().isNotEmpty) {
      final nowIso = DateTime.now().toUtc().toIso8601String();
      for (final siteKey in resolveTargets()) {
        final siteName = sites.firstWhere((s) => s.siteKey == siteKey).name;
        final announcementObj = jsonEncode({
          'id': 'update-${DateTime.now().millisecondsSinceEpoch}-$siteKey',
          'title': 'FounderOS Update',
          'body': text.trim(),
          'tag': 'Update',
          'createdAt': nowIso,
        });
        diffs.add(
          FieldDiff(
            siteKey: siteKey,
            path: 'announcements.+',
            label: '$siteName New Announcement',
            oldValue: '',
            newValue: announcementObj,
          ),
        );
      }
      tags.add('Content');
    }

    final affectedSites = diffs.map((d) => d.siteKey).toSet().toList();
    final impactTag = tags.isEmpty ? 'Content' : tags.first;
    final summary = diffs.isEmpty
        ? 'No structured changes detected from input.'
        : _buildSummary(diffs, affectedSites);

    return OrchestratorResult(
      summary: summary,
      impactTag: impactTag,
      aiProvider: 'fallback-parser',
      diffs: diffs,
      affectedSites: affectedSites,
    );
  }

  static List<_PriceMatch> _extractPriceUpdates(
    String text,
    Map<String, String> planOwners,
  ) {
    final results = <_PriceMatch>[];
    final lower = text.toLowerCase();

    for (final entry in planOwners.entries) {
      final planId = entry.key;
      final siteKey = entry.value;
      // Use word boundaries so "growthx" does not falsely trigger the "growth" plan.
      if (!RegExp('\\b$planId\\b', caseSensitive: false).hasMatch(lower)) {
        continue;
      }

      // Prefer "... to ₹1,199" style phrasing when present (ignores old price).
      final toPattern = RegExp(
        '\\b$planId\\b[\\s\\S]{0,45}?\\bto\\s*(?:rs\\.?|inr|₹)?\\s*([\\d,]+)',
        caseSensitive: false,
      );
      final toMatch = toPattern.firstMatch(text);
      if (toMatch != null) {
        final val = int.tryParse(toMatch.group(1)!.replaceAll(',', ''));
        if (val != null && val > 0) {
          results.add(
            _PriceMatch(siteKey: siteKey, planId: planId, newPrice: val),
          );
          continue;
        }
      }

      // Fallback: currency/number right after the plan name (skip pure phone-number commands).
      if (RegExp(
            r'\b(phone|number|call|mobile|tel)\b',
            caseSensitive: false,
          ).hasMatch(lower) &&
          !RegExp(
            r'\b(price|plan|package|cost|pricing|fee)\b',
            caseSensitive: false,
          ).hasMatch(lower)) {
        continue;
      }
      final genericPattern = RegExp(
        '\\b$planId\\b[^\\d]{0,25}(?:rs\\.?|inr|₹)?\\s*([\\d,]+)',
        caseSensitive: false,
      );
      final gMatch = genericPattern.firstMatch(text);
      if (gMatch != null) {
        final val = int.tryParse(gMatch.group(1)!.replaceAll(',', ''));
        if (val != null && val > 0) {
          results.add(
            _PriceMatch(siteKey: siteKey, planId: planId, newPrice: val),
          );
        }
      }
    }

    return results;
  }

  static String _buildSummary(List<FieldDiff> diffs, List<String> sites) {
    final siteList = sites.join(', ');
    if (diffs.length == 1) {
      final d = diffs.first;
      if (d.oldValue.isNotEmpty) {
        return 'Update ${d.label} from ${d.oldValue} to ${d.newValue}.';
      }
      return 'Publish ${d.label}.';
    }
    return 'Apply ${diffs.length} updates across $siteList.';
  }
}

class _PriceMatch {
  _PriceMatch({
    required this.siteKey,
    required this.planId,
    required this.newPrice,
  });

  final String siteKey;
  final String planId;
  final int newPrice;
}
