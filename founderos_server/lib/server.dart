import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/generated/serverpod.dart';
import 'src/sites/seed_data.dart';
import 'src/web/routes/root.dart';
import 'src/web/routes/sites_api_route.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  // Setup a default page at the web root.
  // These are used by the default page.
  pod.webServer.addRoute(RootRoute(), '/');
  pod.webServer.addRoute(RootRoute(), '/index.html');

  // FounderOS REST + SSE + Media API routes for FinEdge & GrowthX websites.
  pod.webServer.addRoute(HealthApiRoute(), '/api/health');
  pod.webServer.addRoute(FlutterClientLogApiRoute(), '/api/client-logs');
  pod.webServer.addRoute(SitesListApiRoute(), '/api/sites');
  pod.webServer.addRoute(SiteDetailApiRoute(), '/api/sites');
  pod.webServer.addRoute(MediaServeApiRoute(), '/api/media');

  // Serve all files in the web/static relative directory under /web.
  // These are used by the default web page.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server.
  await pod.start();

  // Seed default FinEdge and GrowthX site records idempotently on boot.
  final session = await pod.createSession();
  try {
    await SeedData.ensureSeeded(session);
  } finally {
    await session.close();
  }
}
