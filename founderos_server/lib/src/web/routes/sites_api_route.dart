import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../../sites/seed_data.dart';
import '../../sites/site_event_hub.dart';

Headers _corsHeaders({Map<String, List<String>>? extra}) {
  return Headers.fromMap({
    'access-control-allow-origin': ['*'],
    'access-control-allow-methods': ['GET, OPTIONS'],
    'access-control-allow-headers': ['Content-Type, Authorization'],
    'cache-control': ['no-store'],
    ...?extra,
  });
}

Response _jsonResponse(
  Object payload, {
  int statusCode = 200,
}) {
  final body = Body.fromString(
    jsonEncode(payload),
    mimeType: MimeType.json,
  );
  return Response(
    statusCode,
    body: body,
    headers: _corsHeaders(),
  );
}

Response _preflightResponse() {
  return Response(
    204,
    body: Body.empty(),
    headers: _corsHeaders(),
  );
}

/// `GET /api/health` — quick health check for teammates and deployment monitoring.
Headers _clientLogHeaders() {
  return Headers.fromMap({
    'access-control-allow-origin': ['*'],
    'access-control-allow-methods': ['POST, OPTIONS'],
    'access-control-allow-headers': ['Content-Type'],
    'cache-control': ['no-store'],
  });
}

Response _clientLogResponse(
  Object payload, {
  int statusCode = 202,
}) {
  return Response(
    statusCode,
    body: Body.fromString(jsonEncode(payload), mimeType: MimeType.json),
    headers: _clientLogHeaders(),
  );
}

Future<Uint8List?> _readLimitedBody(Request request, int maxBytes) async {
  final builder = BytesBuilder(copy: false);
  var length = 0;
  var tooLarge = false;

  await for (final chunk in request.read()) {
    length += chunk.length;
    if (length > maxBytes) {
      tooLarge = true;
      builder.clear();
      continue;
    }
    builder.add(chunk);
  }

  return tooLarge ? null : builder.takeBytes();
}

/// Accepts Flutter diagnostics and writes them to Serverpod's session log.
class FlutterClientLogApiRoute extends Route {
  FlutterClientLogApiRoute() : super(methods: {Method.post, Method.options});

  static const _maxBodyBytes = 8 * 1024;
  static const _maxMessageLength = 2000;
  static const _maxDetailLength = 4000;

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    if (request.method == Method.options) {
      return Response(
        204,
        body: Body.empty(),
        headers: _clientLogHeaders(),
      );
    }

    final body = await _readLimitedBody(request, _maxBodyBytes);
    if (body == null) {
      return _clientLogResponse(
        {'error': 'Log payload exceeds 8 KB'},
        statusCode: 413,
      );
    }

    late final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(body));
    } on FormatException {
      return _clientLogResponse(
        {'error': 'Expected a JSON log payload'},
        statusCode: 400,
      );
    }

    if (decoded is! Map<String, dynamic>) {
      return _clientLogResponse(
        {'error': 'Expected a JSON object'},
        statusCode: 400,
      );
    }

    final rawMessage = decoded['message'];
    if (rawMessage is! String || rawMessage.trim().isEmpty) {
      return _clientLogResponse(
        {'error': 'A non-empty message is required'},
        statusCode: 400,
      );
    }

    final rawLevel = decoded['level'];
    final level = rawLevel is String ? rawLevel.toLowerCase() : 'info';
    final logLevel = switch (level) {
      'debug' => LogLevel.debug,
      'warning' => LogLevel.warning,
      'error' => LogLevel.error,
      'fatal' => LogLevel.fatal,
      _ => LogLevel.info,
    };

    String limitedString(Object? value, int maxLength) {
      if (value is! String) return '';
      final trimmed = value.trim();
      return trimmed.length <= maxLength
          ? trimmed
          : trimmed.substring(0, maxLength);
    }

    final platform = limitedString(decoded['platform'], 64);
    final error = limitedString(decoded['error'], _maxDetailLength);
    final stackTrace = limitedString(
      decoded['stack_trace'],
      _maxDetailLength,
    );
    final message = limitedString(rawMessage, _maxMessageLength);
    final logText = [
      '[Flutter${platform.isEmpty ? '' : ' / $platform'}] $message',
      if (error.isNotEmpty) 'Error: $error',
      if (stackTrace.isNotEmpty) 'Stack trace:\n$stackTrace',
    ].join('\n');

    session.log(logText, level: logLevel);
    return _clientLogResponse({'accepted': true});
  }
}

class HealthApiRoute extends Route {
  HealthApiRoute() : super(methods: {Method.get, Method.options});

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    if (request.method == Method.options) return _preflightResponse();
    await SeedData.ensureSeeded(session);
    final sites = await Site.db.find(session, orderBy: (t) => t.siteKey);
    return _jsonResponse({
      'status': 'ok',
      'service': 'founderos-serverpod',
      'sites': sites
          .map((s) => {'siteKey': s.siteKey, 'version': s.version})
          .toList(),
      'timestamp': DateTime.now().toUtc().toIso8601String(),
    });
  }
}

/// `GET /api/sites` — lists all connected websites and their current versions.
class SitesListApiRoute extends Route {
  SitesListApiRoute() : super(methods: {Method.get, Method.options});

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    if (request.method == Method.options) return _preflightResponse();
    await SeedData.ensureSeeded(session);
    final sites = await Site.db.find(session, orderBy: (t) => t.siteKey);
    return _jsonResponse({
      'sites': sites
          .map(
            (s) => {
              'siteKey': s.siteKey,
              'name': s.name,
              'category': s.category,
              'baseUrl': s.baseUrl,
              'version': s.version,
              'updatedAt': s.updatedAt.toIso8601String(),
            },
          )
          .toList(),
    });
  }
}

/// Handles:
/// - `GET /api/sites/<siteKey>` — full structured JSON content for FinEdge / GrowthX
/// - `GET /api/sites/<siteKey>/history` — recent sync audit & rollback log
/// - `GET /api/sites/<siteKey>/stream` — Server-Sent Events (SSE) live update stream
class SiteDetailApiRoute extends Route {
  SiteDetailApiRoute()
    : super(
        methods: {Method.get, Method.options},
        path: '/**',
      );

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    if (request.method == Method.options) return _preflightResponse();

    final segments = request.remainingPath.segments
        .where((s) => s.isNotEmpty)
        .toList();
    if (segments.isEmpty) {
      return _jsonResponse({'error': 'Missing siteKey'}, statusCode: 400);
    }

    final siteKey = segments.first.toLowerCase();
    final subAction = segments.length > 1 ? segments[1].toLowerCase() : null;

    await SeedData.ensureSeeded(session);
    final site = await Site.db.findFirstRow(
      session,
      where: (t) => t.siteKey.equals(siteKey),
    );
    if (site == null) {
      return _jsonResponse(
        {'error': 'Site "$siteKey" not found'},
        statusCode: 404,
      );
    }

    if (subAction == 'history') {
      final logs = await SiteSyncLog.db.find(
        session,
        where: (t) => t.siteKey.equals(siteKey),
        orderBy: (t) => t.syncedAt.desc(),
        limit: 30,
      );
      return _jsonResponse({
        'siteKey': site.siteKey,
        'currentVersion': site.version,
        'history': logs
            .map(
              (l) => {
                'id': l.id,
                'proposalId': l.proposalId,
                'action': l.action,
                'status': l.status,
                'previousVersion': l.previousVersion,
                'appliedVersion': l.appliedVersion,
                'diffSummary': l.diffSummary,
                'errorMessage': l.errorMessage,
                'syncedAt': l.syncedAt.toIso8601String(),
              },
            )
            .toList(),
      });
    }

    if (subAction == 'stream') {
      return _buildSseStream(site);
    }

    final content = jsonDecode(site.contentJson) as Map<String, dynamic>;
    return _jsonResponse({
      'siteKey': site.siteKey,
      'name': site.name,
      'category': site.category,
      'version': site.version,
      'updatedAt': site.updatedAt.toIso8601String(),
      'content': content,
    });
  }

  Response _buildSseStream(Site site) {
    final controller = StreamController<Uint8List>();

    void sendEvent(String eventName, Map<String, dynamic> data) {
      if (controller.isClosed) return;
      final frame = 'event: $eventName\ndata: ${jsonEncode(data)}\n\n';
      controller.add(Uint8List.fromList(utf8.encode(frame)));
    }

    // Immediate handshake so frontends know the live connection is active.
    sendEvent('connected', {
      'siteKey': site.siteKey,
      'version': site.version,
      'updatedAt': site.updatedAt.toIso8601String(),
    });

    final sub = SiteEventHub.instance.forSite(site.siteKey).listen((event) {
      sendEvent('site-update', {
        'siteKey': event.siteKey,
        'version': event.version,
        'action': event.action,
        'summary': event.summary,
        'proposalId': event.proposalId,
        'updatedAt': event.updatedAt.toIso8601String(),
      });
    });

    // Periodic heartbeat keeps proxies & browsers from timing out idle SSE connections.
    final heartbeat = Timer.periodic(const Duration(seconds: 20), (_) {
      if (controller.isClosed) return;
      controller.add(Uint8List.fromList(utf8.encode(': keepalive\n\n')));
    });

    controller.onCancel = () async {
      heartbeat.cancel();
      await sub.cancel();
      if (!controller.isClosed) {
        await controller.close();
      }
    };

    return Response.ok(
      body: Body.fromDataStream(
        controller.stream,
        mimeType: MimeType('text', 'event-stream'),
      ),
      headers: _corsHeaders(
        extra: {
          'connection': ['keep-alive'],
          'x-accel-buffering': ['no'],
        },
      ),
    );
  }
}

/// `GET /api/media/<id>` — serves camera-uploaded promo banners directly from
/// Serverpod public file storage with proper Content-Type and CORS headers.
class MediaServeApiRoute extends Route {
  MediaServeApiRoute()
    : super(
        methods: {Method.get, Method.options},
        path: '/**',
      );

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    if (request.method == Method.options) return _preflightResponse();

    final segments = request.remainingPath.segments
        .where((s) => s.isNotEmpty)
        .toList();
    if (segments.isEmpty) {
      return _jsonResponse({'error': 'Missing media id'}, statusCode: 400);
    }

    final mediaId = int.tryParse(segments.first);
    if (mediaId == null) {
      return _jsonResponse({'error': 'Invalid media id'}, statusCode: 400);
    }

    final asset = await MediaAsset.db.findById(session, mediaId);
    if (asset == null) {
      return _jsonResponse({'error': 'Media not found'}, statusCode: 404);
    }

    ByteData byteData;
    try {
      byteData = await session.storage.retrieveFile(
        storageId: 'public',
        path: asset.storagePath,
      );
    } on CloudStorageException {
      return _jsonResponse(
        {'error': 'Stored file missing'},
        statusCode: 404,
      );
    }

    final bytes = byteData.buffer.asUint8List(
      byteData.offsetInBytes,
      byteData.lengthInBytes,
    );
    final mimeParts = asset.contentType.split('/');
    final mimeType = mimeParts.length == 2
        ? MimeType(mimeParts[0], mimeParts[1])
        : MimeType.octetStream;

    return Response.ok(
      body: Body.fromData(bytes, mimeType: mimeType),
      headers: _corsHeaders(
        extra: {
          'cache-control': ['public, max-age=3600'],
        },
      ),
    );
  }
}
