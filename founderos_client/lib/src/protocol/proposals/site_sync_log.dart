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

/// Per-site sync audit record and rollback snapshot.
abstract class SiteSyncLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SiteSyncLog._({
    this.id,
    this.proposalId,
    required this.siteKey,
    required this.action,
    required this.status,
    required this.previousVersion,
    required this.appliedVersion,
    required this.previousContentJson,
    required this.newContentJson,
    required this.diffSummary,
    this.errorMessage,
    required this.syncedAt,
  });

  factory SiteSyncLog({
    int? id,
    int? proposalId,
    required String siteKey,
    required String action,
    required String status,
    required int previousVersion,
    required int appliedVersion,
    required String previousContentJson,
    required String newContentJson,
    required String diffSummary,
    String? errorMessage,
    required DateTime syncedAt,
  }) = _SiteSyncLogImpl;

  factory SiteSyncLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return SiteSyncLog(
      id: jsonSerialization['id'] as int?,
      proposalId: jsonSerialization['proposalId'] as int?,
      siteKey: jsonSerialization['siteKey'] as String,
      action: jsonSerialization['action'] as String,
      status: jsonSerialization['status'] as String,
      previousVersion: jsonSerialization['previousVersion'] as int,
      appliedVersion: jsonSerialization['appliedVersion'] as int,
      previousContentJson: jsonSerialization['previousContentJson'] as String,
      newContentJson: jsonSerialization['newContentJson'] as String,
      diffSummary: jsonSerialization['diffSummary'] as String,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      syncedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['syncedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Proposal that triggered this sync (null for manual rollback).
  int? proposalId;

  /// Target website key.
  String siteKey;

  /// Action performed: "update" or "rollback".
  String action;

  /// Sync status: "synced" or "failed".
  String status;

  /// Site version before this sync.
  int previousVersion;

  /// Site version after this sync.
  int appliedVersion;

  /// Full JSON snapshot before this change (used for instant rollback).
  String previousContentJson;

  /// Full JSON snapshot after this change.
  String newContentJson;

  /// Concise summary of applied changes.
  String diffSummary;

  /// Optional error message if sync failed.
  String? errorMessage;

  /// Timestamp of sync execution.
  DateTime syncedAt;

  /// Returns a shallow copy of this [SiteSyncLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SiteSyncLog copyWith({
    int? id,
    int? proposalId,
    String? siteKey,
    String? action,
    String? status,
    int? previousVersion,
    int? appliedVersion,
    String? previousContentJson,
    String? newContentJson,
    String? diffSummary,
    String? errorMessage,
    DateTime? syncedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SiteSyncLog',
      if (id != null) 'id': id,
      if (proposalId != null) 'proposalId': proposalId,
      'siteKey': siteKey,
      'action': action,
      'status': status,
      'previousVersion': previousVersion,
      'appliedVersion': appliedVersion,
      'previousContentJson': previousContentJson,
      'newContentJson': newContentJson,
      'diffSummary': diffSummary,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'syncedAt': syncedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SiteSyncLog',
      if (id != null) 'id': id,
      if (proposalId != null) 'proposalId': proposalId,
      'siteKey': siteKey,
      'action': action,
      'status': status,
      'previousVersion': previousVersion,
      'appliedVersion': appliedVersion,
      'previousContentJson': previousContentJson,
      'newContentJson': newContentJson,
      'diffSummary': diffSummary,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'syncedAt': syncedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SiteSyncLogImpl extends SiteSyncLog {
  _SiteSyncLogImpl({
    int? id,
    int? proposalId,
    required String siteKey,
    required String action,
    required String status,
    required int previousVersion,
    required int appliedVersion,
    required String previousContentJson,
    required String newContentJson,
    required String diffSummary,
    String? errorMessage,
    required DateTime syncedAt,
  }) : super._(
         id: id,
         proposalId: proposalId,
         siteKey: siteKey,
         action: action,
         status: status,
         previousVersion: previousVersion,
         appliedVersion: appliedVersion,
         previousContentJson: previousContentJson,
         newContentJson: newContentJson,
         diffSummary: diffSummary,
         errorMessage: errorMessage,
         syncedAt: syncedAt,
       );

  /// Returns a shallow copy of this [SiteSyncLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SiteSyncLog copyWith({
    Object? id = _Undefined,
    Object? proposalId = _Undefined,
    String? siteKey,
    String? action,
    String? status,
    int? previousVersion,
    int? appliedVersion,
    String? previousContentJson,
    String? newContentJson,
    String? diffSummary,
    Object? errorMessage = _Undefined,
    DateTime? syncedAt,
  }) {
    return SiteSyncLog(
      id: id is int? ? id : this.id,
      proposalId: proposalId is int? ? proposalId : this.proposalId,
      siteKey: siteKey ?? this.siteKey,
      action: action ?? this.action,
      status: status ?? this.status,
      previousVersion: previousVersion ?? this.previousVersion,
      appliedVersion: appliedVersion ?? this.appliedVersion,
      previousContentJson: previousContentJson ?? this.previousContentJson,
      newContentJson: newContentJson ?? this.newContentJson,
      diffSummary: diffSummary ?? this.diffSummary,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      syncedAt: syncedAt ?? this.syncedAt,
    );
  }
}
