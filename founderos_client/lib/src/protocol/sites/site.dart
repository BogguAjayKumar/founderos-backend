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

/// Represents a connected business website managed by FounderOS (e.g. FinEdge, GrowthX).
abstract class Site
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Site._({
    this.id,
    required this.siteKey,
    required this.name,
    required this.category,
    this.baseUrl,
    required this.contentJson,
    required this.version,
    required this.updatedAt,
  });

  factory Site({
    int? id,
    required String siteKey,
    required String name,
    required String category,
    String? baseUrl,
    required String contentJson,
    required int version,
    required DateTime updatedAt,
  }) = _SiteImpl;

  factory Site.fromJson(Map<String, dynamic> jsonSerialization) {
    return Site(
      id: jsonSerialization['id'] as int?,
      siteKey: jsonSerialization['siteKey'] as String,
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String,
      baseUrl: jsonSerialization['baseUrl'] as String?,
      contentJson: jsonSerialization['contentJson'] as String,
      version: jsonSerialization['version'] as int,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Stable identifier such as "finedge" or "growthx".
  String siteKey;

  /// Display name of the website.
  String name;

  /// Business category (e.g. "finance", "marketing").
  String category;

  /// Optional public URL of the deployed website frontend.
  String? baseUrl;

  /// Full structured JSON content rendered dynamically by the website.
  String contentJson;

  /// Monotonic version incremented on every applied update or rollback.
  int version;

  /// Timestamp of the most recent update.
  DateTime updatedAt;

  /// Returns a shallow copy of this [Site]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Site copyWith({
    int? id,
    String? siteKey,
    String? name,
    String? category,
    String? baseUrl,
    String? contentJson,
    int? version,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Site',
      if (id != null) 'id': id,
      'siteKey': siteKey,
      'name': name,
      'category': category,
      if (baseUrl != null) 'baseUrl': baseUrl,
      'contentJson': contentJson,
      'version': version,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Site',
      if (id != null) 'id': id,
      'siteKey': siteKey,
      'name': name,
      'category': category,
      if (baseUrl != null) 'baseUrl': baseUrl,
      'contentJson': contentJson,
      'version': version,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SiteImpl extends Site {
  _SiteImpl({
    int? id,
    required String siteKey,
    required String name,
    required String category,
    String? baseUrl,
    required String contentJson,
    required int version,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         siteKey: siteKey,
         name: name,
         category: category,
         baseUrl: baseUrl,
         contentJson: contentJson,
         version: version,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Site]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Site copyWith({
    Object? id = _Undefined,
    String? siteKey,
    String? name,
    String? category,
    Object? baseUrl = _Undefined,
    String? contentJson,
    int? version,
    DateTime? updatedAt,
  }) {
    return Site(
      id: id is int? ? id : this.id,
      siteKey: siteKey ?? this.siteKey,
      name: name ?? this.name,
      category: category ?? this.category,
      baseUrl: baseUrl is String? ? baseUrl : this.baseUrl,
      contentJson: contentJson ?? this.contentJson,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
