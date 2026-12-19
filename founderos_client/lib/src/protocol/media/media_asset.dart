/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Stores metadata for camera-captured posters, banners, or documents in Serverpod file storage.
abstract class MediaAsset
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MediaAsset._({
    this.id,
    required this.fileName,
    required this.contentType,
    required this.storagePath,
    required this.publicUrl,
    required this.sizeBytes,
    this.ocrText,
    required this.createdAt,
  });

  factory MediaAsset({
    int? id,
    required String fileName,
    required String contentType,
    required String storagePath,
    required String publicUrl,
    required int sizeBytes,
    String? ocrText,
    required DateTime createdAt,
  }) = _MediaAssetImpl;

  factory MediaAsset.fromJson(Map<String, dynamic> jsonSerialization) {
    return MediaAsset(
      id: jsonSerialization['id'] as int?,
      fileName: jsonSerialization['fileName'] as String,
      contentType: jsonSerialization['contentType'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      publicUrl: jsonSerialization['publicUrl'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      ocrText: jsonSerialization['ocrText'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Original uploaded file name.
  String fileName;

  /// MIME content type (e.g. "image/jpeg", "image/png").
  String contentType;

  /// Cloud storage path inside the public bucket.
  String storagePath;

  /// Public URL accessible by connected websites and the mobile app.
  String publicUrl;

  /// Size of the uploaded asset in bytes.
  int sizeBytes;

  /// Optional OCR text extracted on-device via ML Kit.
  String? ocrText;

  /// Upload timestamp.
  DateTime createdAt;

  /// Returns a shallow copy of this [MediaAsset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MediaAsset copyWith({
    int? id,
    String? fileName,
    String? contentType,
    String? storagePath,
    String? publicUrl,
    int? sizeBytes,
    String? ocrText,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MediaAsset',
      if (id != null) 'id': id,
      'fileName': fileName,
      'contentType': contentType,
      'storagePath': storagePath,
      'publicUrl': publicUrl,
      'sizeBytes': sizeBytes,
      if (ocrText != null) 'ocrText': ocrText,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MediaAsset',
      if (id != null) 'id': id,
      'fileName': fileName,
      'contentType': contentType,
      'storagePath': storagePath,
      'publicUrl': publicUrl,
      'sizeBytes': sizeBytes,
      if (ocrText != null) 'ocrText': ocrText,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MediaAssetImpl extends MediaAsset {
  _MediaAssetImpl({
    int? id,
    required String fileName,
    required String contentType,
    required String storagePath,
    required String publicUrl,
    required int sizeBytes,
    String? ocrText,
    required DateTime createdAt,
  }) : super._(
         id: id,
         fileName: fileName,
         contentType: contentType,
         storagePath: storagePath,
         publicUrl: publicUrl,
         sizeBytes: sizeBytes,
         ocrText: ocrText,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MediaAsset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MediaAsset copyWith({
    Object? id = _Undefined,
    String? fileName,
    String? contentType,
    String? storagePath,
    String? publicUrl,
    int? sizeBytes,
    Object? ocrText = _Undefined,
    DateTime? createdAt,
  }) {
    return MediaAsset(
      id: id is int? ? id : this.id,
      fileName: fileName ?? this.fileName,
      contentType: contentType ?? this.contentType,
      storagePath: storagePath ?? this.storagePath,
      publicUrl: publicUrl ?? this.publicUrl,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      ocrText: ocrText is String? ? ocrText : this.ocrText,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
