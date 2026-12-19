import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../sites/content_patcher.dart';
import '../sites/site_event_hub.dart';

/// Coordinates transactional multi-site publishing, audit logging, and rollback.
class SyncService {
  /// Applies an approved [proposal] to [selectedSiteKeys] (or all affected
  /// sites on the proposal if null/empty).
  static Future<List<SyncResult>> applyProposal({
    required Session session,
    required ChangeProposal proposal,
    List<String>? selectedSiteKeys,
  }) async {
    final proposalId = proposal.id;
    final allDiffs = (jsonDecode(proposal.diffJson) as List<dynamic>)
        .map((e) => FieldDiff.fromJson(e as Map<String, dynamic>))
        .toList();

    final requested = selectedSiteKeys
        ?.map((k) => k.trim().toLowerCase())
        .where((k) => k.isNotEmpty)
        .toSet();

    final diffsBySite = <String, List<FieldDiff>>{};
    for (final diff in allDiffs) {
      final key = diff.siteKey.toLowerCase();
      if (requested != null &&
          requested.isNotEmpty &&
          !requested.contains(key)) {
        continue;
      }
      diffsBySite.putIfAbsent(key, () => []).add(diff);
    }

    final results = <SyncResult>[];
    final now = DateTime.now().toUtc();
    var anyFailed = false;

    for (final entry in diffsBySite.entries) {
      final siteKey = entry.key;
      final siteDiffs = entry.value;

      try {
        final result = await session.db.transaction((tx) async {
          final site = await Site.db.findFirstRow(
            session,
            where: (t) => t.siteKey.equals(siteKey),
            transaction: tx,
          );
          if (site == null) {
            throw StateError('Site "$siteKey" not found');
          }

          final prevJson = site.contentJson;
          final prevVersion = site.version;
          final nextVersion = prevVersion + 1;

          final currentMap = jsonDecode(prevJson) as Map<String, dynamic>;
          final updatedMap = ContentPatcher.applyDiffs(currentMap, siteDiffs);
          final nextJson = jsonEncode(updatedMap);

          site.contentJson = nextJson;
          site.version = nextVersion;
          site.updatedAt = now;
          await Site.db.updateRow(session, site, transaction: tx);

          final summary = siteDiffs.map((d) => d.label).join(', ');
          await SiteSyncLog.db.insertRow(
            session,
            SiteSyncLog(
              proposalId: proposalId,
              siteKey: siteKey,
              action: 'update',
              status: 'synced',
              previousVersion: prevVersion,
              appliedVersion: nextVersion,
              previousContentJson: prevJson,
              newContentJson: nextJson,
              diffSummary: summary,
              syncedAt: now,
            ),
            transaction: tx,
          );

          return SyncResult(
            proposalId: proposalId,
            siteKey: siteKey,
            status: 'synced',
            appliedVersion: nextVersion,
            message: 'Synced v$nextVersion to ${site.name}',
          );
        });

        results.add(result);
        SiteEventHub.instance.publish(
          SiteUpdateEvent(
            siteKey: siteKey,
            version: result.appliedVersion,
            action: 'update',
            summary: proposal.summary,
            proposalId: proposalId,
            updatedAt: now,
          ),
        );
      } catch (e, stack) {
        anyFailed = true;
        session.log(
          'Failed syncing proposal $proposalId to $siteKey: $e',
          level: LogLevel.error,
          stackTrace: stack,
        );
        await SiteSyncLog.db.insertRow(
          session,
          SiteSyncLog(
            proposalId: proposalId,
            siteKey: siteKey,
            action: 'update',
            status: 'failed',
            previousVersion: 0,
            appliedVersion: 0,
            previousContentJson: '{}',
            newContentJson: '{}',
            diffSummary: proposal.summary,
            errorMessage: e.toString(),
            syncedAt: now,
          ),
        );
        results.add(
          SyncResult(
            proposalId: proposalId,
            siteKey: siteKey,
            status: 'failed',
            appliedVersion: 0,
            message: 'Sync failed: $e',
          ),
        );
      }
    }

    proposal.status = anyFailed ? 'failed' : 'applied';
    proposal.resolvedAt = now;
    await ChangeProposal.db.updateRow(session, proposal);

    return results;
  }

  /// Restores [siteKey] to [targetVersion]'s content snapshot (or the most
  /// recent previous snapshot when [targetVersion] is null).
  static Future<SyncResult> rollbackSite({
    required Session session,
    required String siteKey,
    int? targetVersion,
  }) async {
    final normalizedKey = siteKey.trim().toLowerCase();
    final now = DateTime.now().toUtc();

    final result = await session.db.transaction((tx) async {
      final site = await Site.db.findFirstRow(
        session,
        where: (t) => t.siteKey.equals(normalizedKey),
        transaction: tx,
      );
      if (site == null) {
        throw StateError('Site "$normalizedKey" not found');
      }

      String restoredJson;
      int restoredFromVersion;

      if (targetVersion != null) {
        final targetLog = await SiteSyncLog.db.findFirstRow(
          session,
          where: (t) =>
              t.siteKey.equals(normalizedKey) &
              t.appliedVersion.equals(targetVersion) &
              t.status.equals('synced'),
          transaction: tx,
        );
        if (targetLog == null) {
          throw StateError(
            'No synced snapshot found for $normalizedKey v$targetVersion',
          );
        }
        restoredJson = targetLog.newContentJson;
        restoredFromVersion = targetLog.appliedVersion;
      } else {
        final latestLog = await SiteSyncLog.db.findFirstRow(
          session,
          where: (t) =>
              t.siteKey.equals(normalizedKey) &
              t.appliedVersion.equals(site.version) &
              t.status.equals('synced'),
          transaction: tx,
        );
        if (latestLog == null || latestLog.previousVersion <= 0) {
          throw StateError('No earlier version available to roll back to.');
        }
        restoredJson = latestLog.previousContentJson;
        restoredFromVersion = latestLog.previousVersion;
      }

      final prevJson = site.contentJson;
      final prevVersion = site.version;
      final nextVersion = prevVersion + 1;

      site.contentJson = restoredJson;
      site.version = nextVersion;
      site.updatedAt = now;
      await Site.db.updateRow(session, site, transaction: tx);

      await SiteSyncLog.db.insertRow(
        session,
        SiteSyncLog(
          siteKey: normalizedKey,
          action: 'rollback',
          status: 'synced',
          previousVersion: prevVersion,
          appliedVersion: nextVersion,
          previousContentJson: prevJson,
          newContentJson: restoredJson,
          diffSummary: 'Rolled back to content from v$restoredFromVersion',
          syncedAt: now,
        ),
        transaction: tx,
      );

      return SyncResult(
        siteKey: normalizedKey,
        status: 'synced',
        appliedVersion: nextVersion,
        message:
            'Rolled back ${site.name} to v$restoredFromVersion (now v$nextVersion)',
      );
    });

    SiteEventHub.instance.publish(
      SiteUpdateEvent(
        siteKey: normalizedKey,
        version: result.appliedVersion,
        action: 'rollback',
        summary: result.message,
        updatedAt: now,
      ),
    );

    return result;
  }
}
