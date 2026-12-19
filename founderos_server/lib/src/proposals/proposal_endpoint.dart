import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../sites/seed_data.dart';
import 'ai_orchestrator.dart';
import 'sync_service.dart';

/// Serverpod RPC endpoint for AI-powered change proposals, approvals, and rejections.
class ProposalEndpoint extends Endpoint {
  /// Interprets voice transcript, ML Kit OCR text, and optional uploaded camera
  /// image into a pending before/after [ChangeProposal] awaiting founder approval.
  Future<ChangeProposal> proposeChange(
    Session session, {
    required String sourceType,
    String? voiceTranscript,
    String? ocrText,
    int? mediaAssetId,
  }) async {
    await SeedData.ensureSeeded(session);

    final sites = await Site.db.find(session, orderBy: (t) => t.siteKey);
    MediaAsset? mediaAsset;
    if (mediaAssetId != null) {
      mediaAsset = await MediaAsset.db.findById(session, mediaAssetId);
      if (mediaAsset == null) {
        throw StateError('MediaAsset #$mediaAssetId not found.');
      }
    }

    final effectiveOcr = (ocrText != null && ocrText.trim().isNotEmpty)
        ? ocrText.trim()
        : mediaAsset?.ocrText;

    final result = await AiOrchestrator.analyze(
      session: session,
      sites: sites,
      sourceType: sourceType,
      voiceTranscript: voiceTranscript,
      ocrText: effectiveOcr,
      mediaAsset: mediaAsset,
    );

    final rawInput = [
      if (voiceTranscript != null && voiceTranscript.trim().isNotEmpty)
        voiceTranscript.trim(),
      if (effectiveOcr != null && effectiveOcr.trim().isNotEmpty)
        effectiveOcr.trim(),
    ].join('\n');

    return ChangeProposal.db.insertRow(
      session,
      ChangeProposal(
        sourceType: sourceType.trim().isEmpty ? 'voice' : sourceType.trim(),
        rawInputText: rawInput,
        voiceTranscript: voiceTranscript?.trim().isEmpty == true
            ? null
            : voiceTranscript?.trim(),
        ocrText: effectiveOcr,
        mediaAssetId: mediaAsset?.id,
        summary: result.summary,
        impactTag: result.impactTag,
        aiProvider: result.aiProvider,
        diffJson: jsonEncode(result.diffs.map((d) => d.toJson()).toList()),
        affectedSitesJson: jsonEncode(result.affectedSites),
        status: 'pending',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Lists proposals, optionally filtered by [status] ("pending", "applied", "rejected", "failed").
  Future<List<ChangeProposal>> getProposals(
    Session session, {
    String? status,
    int? limit,
  }) async {
    final safeLimit = (limit ?? 30).clamp(1, 100);
    if (status != null && status.trim().isNotEmpty) {
      final normalized = status.trim().toLowerCase();
      return ChangeProposal.db.find(
        session,
        where: (t) => t.status.equals(normalized),
        orderBy: (t) => t.createdAt.desc(),
        limit: safeLimit,
      );
    }
    return ChangeProposal.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
    );
  }

  /// Fetches a single proposal by ID.
  Future<ChangeProposal?> getProposalById(
    Session session,
    int proposalId,
  ) async {
    return ChangeProposal.db.findById(session, proposalId);
  }

  /// Approves a pending (or retries a failed) proposal and synchronizes updates
  /// across [selectedSiteKeys] (or all affected sites when omitted).
  Future<List<SyncResult>> approveProposal(
    Session session,
    int proposalId, {
    List<String>? selectedSiteKeys,
  }) async {
    final proposal = await ChangeProposal.db.findById(session, proposalId);
    if (proposal == null) {
      throw StateError('Proposal #$proposalId not found.');
    }
    if (proposal.status == 'applied') {
      throw StateError('Proposal #$proposalId has already been applied.');
    }
    if (proposal.status == 'rejected') {
      throw StateError(
        'Proposal #$proposalId was rejected and cannot be applied.',
      );
    }

    return SyncService.applyProposal(
      session: session,
      proposal: proposal,
      selectedSiteKeys: selectedSiteKeys,
    );
  }

  /// Rejects a pending proposal without modifying any connected website.
  Future<ChangeProposal> rejectProposal(
    Session session,
    int proposalId,
  ) async {
    final proposal = await ChangeProposal.db.findById(session, proposalId);
    if (proposal == null) {
      throw StateError('Proposal #$proposalId not found.');
    }
    if (proposal.status != 'pending') {
      throw StateError(
        'Only pending proposals can be rejected (current: ${proposal.status}).',
      );
    }
    proposal.status = 'rejected';
    proposal.resolvedAt = DateTime.now().toUtc();
    return ChangeProposal.db.updateRow(session, proposal);
  }
}
