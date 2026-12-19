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

/// A proposed website change generated from voice, camera OCR, or both — awaiting founder approval.
abstract class ChangeProposal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChangeProposal._({
    this.id,
    required this.sourceType,
    required this.rawInputText,
    this.voiceTranscript,
    this.ocrText,
    this.mediaAssetId,
    required this.summary,
    required this.impactTag,
    required this.aiProvider,
    required this.diffJson,
    required this.affectedSitesJson,
    required this.status,
    required this.createdAt,
    this.resolvedAt,
  });

  factory ChangeProposal({
    int? id,
    required String sourceType,
    required String rawInputText,
    String? voiceTranscript,
    String? ocrText,
    int? mediaAssetId,
    required String summary,
    required String impactTag,
    required String aiProvider,
    required String diffJson,
    required String affectedSitesJson,
    required String status,
    required DateTime createdAt,
    DateTime? resolvedAt,
  }) = _ChangeProposalImpl;

  factory ChangeProposal.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChangeProposal(
      id: jsonSerialization['id'] as int?,
      sourceType: jsonSerialization['sourceType'] as String,
      rawInputText: jsonSerialization['rawInputText'] as String,
      voiceTranscript: jsonSerialization['voiceTranscript'] as String?,
      ocrText: jsonSerialization['ocrText'] as String?,
      mediaAssetId: jsonSerialization['mediaAssetId'] as int?,
      summary: jsonSerialization['summary'] as String,
      impactTag: jsonSerialization['impactTag'] as String,
      aiProvider: jsonSerialization['aiProvider'] as String,
      diffJson: jsonSerialization['diffJson'] as String,
      affectedSitesJson: jsonSerialization['affectedSitesJson'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Sensor input source: "voice", "camera", or "combined".
  String sourceType;

  /// Combined raw text sent to the AI orchestrator.
  String rawInputText;

  /// Spoken transcript captured from the phone microphone.
  String? voiceTranscript;

  /// Text extracted from a camera capture via ML Kit OCR.
  String? ocrText;

  /// Optional uploaded media asset ID to attach as a promo banner or reference.
  int? mediaAssetId;

  /// Human-readable summary of what this proposal changes.
  String summary;

  /// Short impact tag (e.g. "Pricing", "Marketing", "Contact", "Promotion").
  String impactTag;

  /// Orchestrator source: "gemini" or "fallback-parser".
  String aiProvider;

  /// JSON-encoded array of FieldDiff objects.
  String diffJson;

  /// JSON-encoded array of affected site keys (e.g. ["finedge", "growthx"]).
  String affectedSitesJson;

  /// Lifecycle status: "pending", "applied", "rejected", or "failed".
  String status;

  /// Timestamp when the proposal was created.
  DateTime createdAt;

  /// Timestamp when approved, applied, or rejected.
  DateTime? resolvedAt;

  /// Returns a shallow copy of this [ChangeProposal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChangeProposal copyWith({
    int? id,
    String? sourceType,
    String? rawInputText,
    String? voiceTranscript,
    String? ocrText,
    int? mediaAssetId,
    String? summary,
    String? impactTag,
    String? aiProvider,
    String? diffJson,
    String? affectedSitesJson,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChangeProposal',
      if (id != null) 'id': id,
      'sourceType': sourceType,
      'rawInputText': rawInputText,
      if (voiceTranscript != null) 'voiceTranscript': voiceTranscript,
      if (ocrText != null) 'ocrText': ocrText,
      if (mediaAssetId != null) 'mediaAssetId': mediaAssetId,
      'summary': summary,
      'impactTag': impactTag,
      'aiProvider': aiProvider,
      'diffJson': diffJson,
      'affectedSitesJson': affectedSitesJson,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChangeProposal',
      if (id != null) 'id': id,
      'sourceType': sourceType,
      'rawInputText': rawInputText,
      if (voiceTranscript != null) 'voiceTranscript': voiceTranscript,
      if (ocrText != null) 'ocrText': ocrText,
      if (mediaAssetId != null) 'mediaAssetId': mediaAssetId,
      'summary': summary,
      'impactTag': impactTag,
      'aiProvider': aiProvider,
      'diffJson': diffJson,
      'affectedSitesJson': affectedSitesJson,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChangeProposalImpl extends ChangeProposal {
  _ChangeProposalImpl({
    int? id,
    required String sourceType,
    required String rawInputText,
    String? voiceTranscript,
    String? ocrText,
    int? mediaAssetId,
    required String summary,
    required String impactTag,
    required String aiProvider,
    required String diffJson,
    required String affectedSitesJson,
    required String status,
    required DateTime createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         sourceType: sourceType,
         rawInputText: rawInputText,
         voiceTranscript: voiceTranscript,
         ocrText: ocrText,
         mediaAssetId: mediaAssetId,
         summary: summary,
         impactTag: impactTag,
         aiProvider: aiProvider,
         diffJson: diffJson,
         affectedSitesJson: affectedSitesJson,
         status: status,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [ChangeProposal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChangeProposal copyWith({
    Object? id = _Undefined,
    String? sourceType,
    String? rawInputText,
    Object? voiceTranscript = _Undefined,
    Object? ocrText = _Undefined,
    Object? mediaAssetId = _Undefined,
    String? summary,
    String? impactTag,
    String? aiProvider,
    String? diffJson,
    String? affectedSitesJson,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ChangeProposal(
      id: id is int? ? id : this.id,
      sourceType: sourceType ?? this.sourceType,
      rawInputText: rawInputText ?? this.rawInputText,
      voiceTranscript: voiceTranscript is String?
          ? voiceTranscript
          : this.voiceTranscript,
      ocrText: ocrText is String? ? ocrText : this.ocrText,
      mediaAssetId: mediaAssetId is int? ? mediaAssetId : this.mediaAssetId,
      summary: summary ?? this.summary,
      impactTag: impactTag ?? this.impactTag,
      aiProvider: aiProvider ?? this.aiProvider,
      diffJson: diffJson ?? this.diffJson,
      affectedSitesJson: affectedSitesJson ?? this.affectedSitesJson,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
