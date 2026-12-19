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

/// Result of syncing a proposal or rollback to a single website.
abstract class SyncResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SyncResult._({
    this.proposalId,
    required this.siteKey,
    required this.status,
    required this.appliedVersion,
    required this.message,
  });

  factory SyncResult({
    int? proposalId,
    required String siteKey,
    required String status,
    required int appliedVersion,
    required String message,
  }) = _SyncResultImpl;

  factory SyncResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return SyncResult(
      proposalId: jsonSerialization['proposalId'] as int?,
      siteKey: jsonSerialization['siteKey'] as String,
      status: jsonSerialization['status'] as String,
      appliedVersion: jsonSerialization['appliedVersion'] as int,
      message: jsonSerialization['message'] as String,
    );
  }

  int? proposalId;

  String siteKey;

  String status;

  int appliedVersion;

  String message;

  /// Returns a shallow copy of this [SyncResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SyncResult copyWith({
    int? proposalId,
    String? siteKey,
    String? status,
    int? appliedVersion,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SyncResult',
      if (proposalId != null) 'proposalId': proposalId,
      'siteKey': siteKey,
      'status': status,
      'appliedVersion': appliedVersion,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SyncResult',
      if (proposalId != null) 'proposalId': proposalId,
      'siteKey': siteKey,
      'status': status,
      'appliedVersion': appliedVersion,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SyncResultImpl extends SyncResult {
  _SyncResultImpl({
    int? proposalId,
    required String siteKey,
    required String status,
    required int appliedVersion,
    required String message,
  }) : super._(
         proposalId: proposalId,
         siteKey: siteKey,
         status: status,
         appliedVersion: appliedVersion,
         message: message,
       );

  /// Returns a shallow copy of this [SyncResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SyncResult copyWith({
    Object? proposalId = _Undefined,
    String? siteKey,
    String? status,
    int? appliedVersion,
    String? message,
  }) {
    return SyncResult(
      proposalId: proposalId is int? ? proposalId : this.proposalId,
      siteKey: siteKey ?? this.siteKey,
      status: status ?? this.status,
      appliedVersion: appliedVersion ?? this.appliedVersion,
      message: message ?? this.message,
    );
  }
}
