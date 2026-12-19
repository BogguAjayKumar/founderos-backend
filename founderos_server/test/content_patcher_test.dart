import 'dart:convert';

import 'package:founderos_server/src/generated/protocol.dart';
import 'package:founderos_server/src/proposals/ai_orchestrator.dart';
import 'package:founderos_server/src/sites/content_patcher.dart';
import 'package:founderos_server/src/sites/seed_data.dart';
import 'package:test/test.dart';

List<Site> _mockSites() {
  final now = DateTime.utc(2026, 12, 19);
  return [
    Site(
      siteKey: 'finedge',
      name: 'FinEdge',
      category: 'finance',
      contentJson: jsonEncode(SeedData.finedgeContent()),
      version: 1,
      updatedAt: now,
    ),
    Site(
      siteKey: 'growthx',
      name: 'GrowthX',
      category: 'marketing',
      contentJson: jsonEncode(SeedData.growthxContent()),
      version: 1,
      updatedAt: now,
    ),
  ];
}

void main() {
  group('ContentPatcher', () {
    test('reads and updates nested plan price by id', () {
      final content = SeedData.finedgeContent();
      expect(
        ContentPatcher.getAtPath(content, 'pricingPlans.professional.price'),
        999,
      );

      final updated = ContentPatcher.applyDiffs(content, [
        FieldDiff(
          siteKey: 'finedge',
          path: 'pricingPlans.professional.price',
          label: 'FinEdge Professional Plan Price',
          oldValue: '999',
          newValue: '1199',
        ),
      ]);

      expect(
        ContentPatcher.getAtPath(updated, 'pricingPlans.professional.price'),
        1199,
      );
      // Original map remains untouched.
      expect(
        ContentPatcher.getAtPath(content, 'pricingPlans.professional.price'),
        999,
      );
    });

    test('prepends a new announcement with announcements.+', () {
      final content = SeedData.growthxContent();
      final originalCount = (content['announcements'] as List).length;
      final newAnnouncement = jsonEncode({
        'id': 'promo-1',
        'title': 'Festive 25% Off',
        'body': 'Limited-time offer across all Growth packages.',
        'tag': 'Promotion',
      });

      final updated = ContentPatcher.applyDiffs(content, [
        FieldDiff(
          siteKey: 'growthx',
          path: 'announcements.+',
          label: 'GrowthX Announcement',
          oldValue: '',
          newValue: newAnnouncement,
        ),
      ]);

      final list = updated['announcements'] as List;
      expect(list.length, originalCount + 1);
      expect((list.first as Map)['title'], 'Festive 25% Off');
    });
  });

  group('FallbackParser', () {
    test('extracts FinEdge Professional price update ignoring old price', () {
      final res = FallbackParser.parse(
        sites: _mockSites(),
        combinedInput:
            'Change the price of our Professional plan from ₹999 to ₹1,199',
        voiceTranscript:
            'Change the price of our Professional plan from ₹999 to ₹1,199',
      );

      expect(res.impactTag, 'Pricing');
      expect(res.affectedSites, ['finedge']);
      expect(res.diffs.length, 1);
      expect(res.diffs.first.path, 'pricingPlans.professional.price');
      expect(res.diffs.first.oldValue, '999');
      expect(res.diffs.first.newValue, '1199');
    });

    test('targets both websites for shared contact email update', () {
      final res = FallbackParser.parse(
        sites: _mockSites(),
        combinedInput:
            'Update our contact email to hello@founderos.in on both websites',
        voiceTranscript:
            'Update our contact email to hello@founderos.in on both websites',
      );

      expect(res.impactTag, 'Contact');
      expect(res.affectedSites.toSet(), {'finedge', 'growthx'});
      expect(res.diffs.length, 2);
      expect(
        res.diffs.every((d) => d.newValue == 'hello@founderos.in'),
        isTrue,
      );
    });

    test('combines uploaded banner media and OCR text into promo diffs', () {
      final media = MediaAsset(
        id: 7,
        fileName: 'promo.jpg',
        contentType: 'image/jpeg',
        storagePath: 'founderos/promo.jpg',
        publicUrl: 'http://localhost:8082/api/media/7',
        sizeBytes: 2048,
        ocrText: 'NEW YEAR SALE - 20% OFF ALL PLANS',
        createdAt: DateTime.utc(2026, 12, 19),
      );

      final res = FallbackParser.parse(
        sites: _mockSites(),
        combinedInput:
            'Voice command: Publish this promotion to all websites\nCamera OCR text: ${media.ocrText}',
        voiceTranscript: 'Publish this promotion to all websites',
        ocrText: media.ocrText,
        mediaAsset: media,
      );

      expect(res.impactTag, 'Promotion');
      expect(res.affectedSites.toSet(), {'finedge', 'growthx'});
      expect(
        res.diffs.any(
          (d) =>
              d.path == 'promoBannerUrl' &&
              d.newValue == 'http://localhost:8082/api/media/7',
        ),
        isTrue,
      );
      expect(res.diffs.any((d) => d.path == 'announcements.+'), isTrue);
    });

    test(
      'does not confuse GrowthX phone update with Growth package pricing',
      () {
        final res = FallbackParser.parse(
          sites: _mockSites(),
          combinedInput: 'Change GrowthX phone number to +91 98765 11111',
          voiceTranscript: 'Change GrowthX phone number to +91 98765 11111',
        );

        expect(res.impactTag, 'Contact');
        expect(res.affectedSites, ['growthx']);
        expect(res.diffs.length, 1);
        expect(res.diffs.first.path, 'contact.phone');
        expect(res.diffs.first.newValue, '+91 98765 11111');
      },
    );

    test(
      'extracts GrowthX Growth package update with commas and rupee sign',
      () {
        final res = FallbackParser.parse(
          sites: _mockSites(),
          combinedInput: 'Change GrowthX Growth package from ₹9,999 to ₹12,999',
          voiceTranscript:
              'Change GrowthX Growth package from ₹9,999 to ₹12,999',
        );

        expect(res.impactTag, 'Pricing');
        expect(res.affectedSites, ['growthx']);
        expect(res.diffs.length, 1);
        expect(res.diffs.first.path, 'pricingPlans.growth.price');
        expect(res.diffs.first.oldValue, '9999');
        expect(res.diffs.first.newValue, '12999');
      },
    );
  });
}
