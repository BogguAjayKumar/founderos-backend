import 'package:founderos_server/src/web/routes/sites_api_route.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

void main() {
  test(
    'Serverpod REST/SSE/Media routes register without collision and resolve remainingPath',
    () {
      final app = RelicRouter();
      final healthRoute = HealthApiRoute();
      final listRoute = SitesListApiRoute();
      final detailRoute = SiteDetailApiRoute();
      final mediaRoute = MediaServeApiRoute();

      void mount(Route route, String mountPath) {
        app.injectAt('*/$mountPath', route);
      }

      mount(healthRoute, '/api/health');
      mount(listRoute, '/api/sites');
      mount(detailRoute, '/api/sites');
      mount(mediaRoute, '/api/media');

      RouterMatch<Handler> expectMatch(Method method, String path) {
        final result = app.lookup(method, path);
        expect(result, isA<RouterMatch<Handler>>(), reason: '$method $path');
        return result as RouterMatch<Handler>;
      }

      final health = expectMatch(Method.get, 'localhost/api/health');
      expect(health.remaining.segments, isEmpty);

      final listGet = expectMatch(Method.get, 'localhost/api/sites');
      expect(listGet.remaining.segments, isEmpty);

      final listOpt = expectMatch(Method.options, 'localhost/api/sites');
      expect(listOpt.remaining.segments, isEmpty);

      final detail = expectMatch(Method.get, 'localhost/api/sites/finedge');
      expect(detail.remaining.segments, ['finedge']);

      final history = expectMatch(
        Method.get,
        'localhost/api/sites/finedge/history',
      );
      expect(history.remaining.segments, ['finedge', 'history']);

      final stream = expectMatch(
        Method.get,
        'localhost/api/sites/growthx/stream',
      );
      expect(stream.remaining.segments, ['growthx', 'stream']);

      final media = expectMatch(Method.get, 'localhost/api/media/7');
      expect(media.remaining.segments, ['7']);

      // Confirm exact list route and wildcard detail route are distinct handlers.
      expect(identical(listGet.value, detail.value), isFalse);
      expect(identical(detail.value, history.value), isTrue);
      expect(identical(detail.value, stream.value), isTrue);
    },
  );
}
