import 'dart:async';

import '../generated/protocol.dart';

/// In-process real-time broadcast hub connecting Serverpod RPC streams and
/// website Server-Sent Events (SSE) routes without requiring Redis.
class SiteEventHub {
  SiteEventHub._();

  static final SiteEventHub instance = SiteEventHub._();

  final StreamController<SiteUpdateEvent> _controller =
      StreamController<SiteUpdateEvent>.broadcast();

  /// Broadcasts an update to all subscribed mobile clients and websites.
  void publish(SiteUpdateEvent event) {
    if (!_controller.isClosed) {
      _controller.add(event);
    }
  }

  /// Stream of all site updates across FounderOS.
  Stream<SiteUpdateEvent> get stream => _controller.stream;

  /// Stream filtered to a single connected website key.
  Stream<SiteUpdateEvent> forSite(String siteKey) {
    final normalized = siteKey.toLowerCase();
    return _controller.stream.where(
      (event) => event.siteKey.toLowerCase() == normalized,
    );
  }
}
