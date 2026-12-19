import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Serverpod RPC endpoint for storing camera-captured posters, banners, and
/// documents inside Serverpod public file storage.
class MediaEndpoint extends Endpoint {
  /// Single-step upload for mobile camera captures (stores in Serverpod `public` storage).
  Future<MediaAsset> uploadBytes(
    Session session, {
    required String fileName,
    required String contentType,
    required ByteData bytes,
    String? ocrText,
  }) async {
    final sanitizedName = _sanitizeFileName(fileName);
    final storagePath =
        'founderos/${DateTime.now().millisecondsSinceEpoch}_$sanitizedName';

    await session.storage.storeFile(
      storageId: 'public',
      path: storagePath,
      byteData: bytes,
    );

    final asset = await MediaAsset.db.insertRow(
      session,
      MediaAsset(
        fileName: sanitizedName,
        contentType: contentType.trim().isEmpty
            ? 'image/jpeg'
            : contentType.trim(),
        storagePath: storagePath,
        publicUrl: '',
        sizeBytes: bytes.lengthInBytes,
        ocrText: ocrText?.trim().isEmpty == true ? null : ocrText?.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    final webPublicUrl = _buildMediaUrl(session, asset.id!);
    asset.publicUrl = webPublicUrl;
    return MediaAsset.db.updateRow(session, asset);
  }

  /// Creates a direct upload ticket for larger files using Serverpod's upload protocol.
  Future<UploadTicket> createUploadTicket(
    Session session, {
    required String fileName,
  }) async {
    final sanitizedName = _sanitizeFileName(fileName);
    final storagePath =
        'founderos/${DateTime.now().millisecondsSinceEpoch}_$sanitizedName';
    final description = await session.storage.createUploadDescription(
      storageId: 'public',
      path: storagePath,
    );
    return UploadTicket(
      storagePath: storagePath,
      uploadDescription: description,
    );
  }

  /// Verifies a direct upload and persists its [MediaAsset] record.
  Future<MediaAsset> verifyAndSaveUpload(
    Session session, {
    required String storagePath,
    required String fileName,
    required String contentType,
    required int sizeBytes,
    String? ocrText,
  }) async {
    final verified = await session.storage.verifyUpload(
      storageId: 'public',
      path: storagePath,
    );
    if (!verified) {
      throw StateError('Upload verification failed for "$storagePath".');
    }

    final asset = await MediaAsset.db.insertRow(
      session,
      MediaAsset(
        fileName: _sanitizeFileName(fileName),
        contentType: contentType.trim().isEmpty
            ? 'image/jpeg'
            : contentType.trim(),
        storagePath: storagePath,
        publicUrl: '',
        sizeBytes: sizeBytes,
        ocrText: ocrText?.trim().isEmpty == true ? null : ocrText?.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    asset.publicUrl = _buildMediaUrl(session, asset.id!);
    return MediaAsset.db.updateRow(session, asset);
  }

  /// Lists recently uploaded camera media assets.
  Future<List<MediaAsset>> getRecentMedia(
    Session session, {
    int? limit,
  }) async {
    return MediaAsset.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: (limit ?? 20).clamp(1, 100),
    );
  }

  String _sanitizeFileName(String raw) {
    final trimmed = raw.trim().isEmpty ? 'capture.jpg' : raw.trim();
    return trimmed.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
  }

  String _buildMediaUrl(Session session, int mediaId) {
    final webConfig = session.serverpod.config.webServer;
    final scheme = webConfig?.publicScheme ?? 'http';
    final host = webConfig?.publicHost ?? 'localhost';
    final port = webConfig?.publicPort;
    final portPart =
        (port == null ||
            (scheme == 'http' && port == 80) ||
            (scheme == 'https' && port == 443))
        ? ''
        : ':$port';
    return '$scheme://$host$portPart/api/media/$mediaId';
  }
}
