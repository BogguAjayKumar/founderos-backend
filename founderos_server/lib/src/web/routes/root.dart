import 'package:founderos_server/src/cache_busting.dart';
import 'package:serverpod/serverpod.dart';

class RootRoute extends WidgetRoute {
  RootRoute() : super(cacheBustingConfig: cacheBustingConfig);

  @override
  Future<TemplateWidget> build(Session session, Request request) async {
    return FounderOsBackendPageWidget();
  }
}

class FounderOsBackendPageWidget extends TemplateWidget {
  FounderOsBackendPageWidget() : super(name: 'founderos_backend') {
    values = {'served': DateTime.now(), 'runmode': Serverpod.instance.runMode};
  }
}
