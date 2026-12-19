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

/// Real-time event broadcast whenever a website is updated or rolled back.
abstract class SiteUpdateEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SiteUpdateEvent._({
    required this.siteKey,
    required this.version,
    required this.action,
    required this.summary,
    this.proposalId,
    required this.updatedAt,
  });

  factory SiteUpdateEvent({
    required String siteKey,
    required int version,
    required String action,
    required String summary,
    int? proposalId,
    required DateTime updatedAt,
  }) = _SiteUpdateEventImpl;

  factory SiteUpdateEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return SiteUpdateEvent(
      siteKey: jsonSerialization['siteKey'] as String,
      version: jsonSerialization['version'] as int,
      action: jsonSerialization['action'] as String,
      summary: jsonSerialization['summary'] as String,
      proposalId: jsonSerialization['proposalId'] as int?,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String siteKey;

  int version;

  String action;

  String summary;

  int? proposalId;

  DateTime updatedAt;

  /// Returns a shallow copy of this [SiteUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SiteUpdateEvent copyWith({
    String? siteKey,
    int? version,
    String? action,
    String? summary,
    int? proposalId,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SiteUpdateEvent',
      'siteKey': siteKey,
      'version': version,
      'action': action,
      'summary': summary,
      if (proposalId != null) 'proposalId': proposalId,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SiteUpdateEvent',
      'siteKey': siteKey,
      'version': version,
      'action': action,
      'summary': summary,
      if (proposalId != null) 'proposalId': proposalId,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SiteUpdateEventImpl extends SiteUpdateEvent {
  _SiteUpdateEventImpl({
    required String siteKey,
    required int version,
    required String action,
    required String summary,
    int? proposalId,
    required DateTime updatedAt,
  }) : super._(
         siteKey: siteKey,
         version: version,
         action: action,
         summary: summary,
         proposalId: proposalId,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SiteUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SiteUpdateEvent copyWith({
    String? siteKey,
    int? version,
    String? action,
    String? summary,
    Object? proposalId = _Undefined,
    DateTime? updatedAt,
  }) {
    return SiteUpdateEvent(
      siteKey: siteKey ?? this.siteKey,
      version: version ?? this.version,
      action: action ?? this.action,
      summary: summary ?? this.summary,
      proposalId: proposalId is int? ? proposalId : this.proposalId,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
