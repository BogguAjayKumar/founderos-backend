import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../proposals/sync_service.dart';
import 'seed_data.dart';
import 'site_event_hub.dart';

/// Serverpod RPC endpoint for managing connected websites (FinEdge, GrowthX).
class SiteEndpoint extends Endpoint {
  /// Returns all connected websites, ensuring demo seed data exists.
  Future<List<Site>> getSites(Session session) async {
    await SeedData.ensureSeeded(session);
    return Site.db.find(
      session,
      orderBy: (t) => t.siteKey,
    );
  }

  /// Returns a single connected website by [siteKey] (e.g. "finedge", "growthx").
  Future<Site?> getSiteByKey(Session session, String siteKey) async {
    await SeedData.ensureSeeded(session);
    return Site.db.findFirstRow(
      session,
      where: (t) => t.siteKey.equals(siteKey.trim().toLowerCase()),
    );
  }

  /// Returns sync history and rollback snapshots, newest first.
  Future<List<SiteSyncLog>> getSyncHistory(
    Session session, {
    String? siteKey,
    int? limit,
  }) async {
    final safeLimit = (limit ?? 50).clamp(1, 200);
    if (siteKey != null && siteKey.trim().isNotEmpty) {
      final key = siteKey.trim().toLowerCase();
      return SiteSyncLog.db.find(
        session,
        where: (t) => t.siteKey.equals(key),
        orderBy: (t) => t.syncedAt.desc(),
        limit: safeLimit,
      );
    }
    return SiteSyncLog.db.find(
      session,
      orderBy: (t) => t.syncedAt.desc(),
      limit: safeLimit,
    );
  }

  /// Rolls [siteKey] back to [targetVersion], or the previous version if omitted.
  Future<SyncResult> rollbackSite(
    Session session,
    String siteKey, {
    int? targetVersion,
  }) async {
    return SyncService.rollbackSite(
      session: session,
      siteKey: siteKey,
      targetVersion: targetVersion,
    );
  }

  /// Live stream emitting an event whenever any connected website updates or rolls back.
  Stream<SiteUpdateEvent> watchSiteUpdates(Session session) {
    return SiteEventHub.instance.stream;
  }
}
