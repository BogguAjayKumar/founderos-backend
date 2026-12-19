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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// A proposed website change generated from voice, camera OCR, or both — awaiting founder approval.
abstract class ChangeProposal
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = ChangeProposalTable();

  static const db = ChangeProposalRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ChangeProposal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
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

  static ChangeProposalInclude include() {
    return ChangeProposalInclude._();
  }

  static ChangeProposalIncludeList includeList({
    _is.WhereExpressionBuilder<ChangeProposalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChangeProposalTable>? orderBy,
    _is.OrderByListBuilder<ChangeProposalTable>? orderByList,
    ChangeProposalInclude? include,
  }) {
    return ChangeProposalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChangeProposal.t),
      orderByList: orderByList?.call(ChangeProposal.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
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
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

class ChangeProposalUpdateTable extends _is.UpdateTable<ChangeProposalTable> {
  ChangeProposalUpdateTable(super.table);

  _is.ColumnValue<String, String> sourceType(String value) => _is.ColumnValue(
    table.sourceType,
    value,
  );

  _is.ColumnValue<String, String> rawInputText(String value) => _is.ColumnValue(
    table.rawInputText,
    value,
  );

  _is.ColumnValue<String, String> voiceTranscript(String? value) =>
      _is.ColumnValue(
        table.voiceTranscript,
        value,
      );

  _is.ColumnValue<String, String> ocrText(String? value) => _is.ColumnValue(
    table.ocrText,
    value,
  );

  _is.ColumnValue<int, int> mediaAssetId(int? value) => _is.ColumnValue(
    table.mediaAssetId,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> impactTag(String value) => _is.ColumnValue(
    table.impactTag,
    value,
  );

  _is.ColumnValue<String, String> aiProvider(String value) => _is.ColumnValue(
    table.aiProvider,
    value,
  );

  _is.ColumnValue<String, String> diffJson(String value) => _is.ColumnValue(
    table.diffJson,
    value,
  );

  _is.ColumnValue<String, String> affectedSitesJson(String value) =>
      _is.ColumnValue(
        table.affectedSitesJson,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );
}

class ChangeProposalTable extends _is.Table<int?> {
  ChangeProposalTable({super.tableRelation})
    : super(tableName: 'change_proposal') {
    updateTable = ChangeProposalUpdateTable(this);
    sourceType = _is.ColumnString(
      'sourceType',
      this,
    );
    rawInputText = _is.ColumnString(
      'rawInputText',
      this,
    );
    voiceTranscript = _is.ColumnString(
      'voiceTranscript',
      this,
    );
    ocrText = _is.ColumnString(
      'ocrText',
      this,
    );
    mediaAssetId = _is.ColumnInt(
      'mediaAssetId',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    impactTag = _is.ColumnString(
      'impactTag',
      this,
    );
    aiProvider = _is.ColumnString(
      'aiProvider',
      this,
    );
    diffJson = _is.ColumnString(
      'diffJson',
      this,
    );
    affectedSitesJson = _is.ColumnString(
      'affectedSitesJson',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
  }

  late final ChangeProposalUpdateTable updateTable;

  /// Sensor input source: "voice", "camera", or "combined".
  late final _is.ColumnString sourceType;

  /// Combined raw text sent to the AI orchestrator.
  late final _is.ColumnString rawInputText;

  /// Spoken transcript captured from the phone microphone.
  late final _is.ColumnString voiceTranscript;

  /// Text extracted from a camera capture via ML Kit OCR.
  late final _is.ColumnString ocrText;

  /// Optional uploaded media asset ID to attach as a promo banner or reference.
  late final _is.ColumnInt mediaAssetId;

  /// Human-readable summary of what this proposal changes.
  late final _is.ColumnString summary;

  /// Short impact tag (e.g. "Pricing", "Marketing", "Contact", "Promotion").
  late final _is.ColumnString impactTag;

  /// Orchestrator source: "gemini" or "fallback-parser".
  late final _is.ColumnString aiProvider;

  /// JSON-encoded array of FieldDiff objects.
  late final _is.ColumnString diffJson;

  /// JSON-encoded array of affected site keys (e.g. ["finedge", "growthx"]).
  late final _is.ColumnString affectedSitesJson;

  /// Lifecycle status: "pending", "applied", "rejected", or "failed".
  late final _is.ColumnString status;

  /// Timestamp when the proposal was created.
  late final _is.ColumnDateTime createdAt;

  /// Timestamp when approved, applied, or rejected.
  late final _is.ColumnDateTime resolvedAt;

  @override
  List<_is.Column> get columns => [
    id,
    sourceType,
    rawInputText,
    voiceTranscript,
    ocrText,
    mediaAssetId,
    summary,
    impactTag,
    aiProvider,
    diffJson,
    affectedSitesJson,
    status,
    createdAt,
    resolvedAt,
  ];
}

class ChangeProposalInclude extends _is.IncludeObject {
  ChangeProposalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ChangeProposal.t;
}

class ChangeProposalIncludeList extends _is.IncludeList {
  ChangeProposalIncludeList._({
    _is.WhereExpressionBuilder<ChangeProposalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ChangeProposal.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ChangeProposal.t;
}

class ChangeProposalRepository {
  const ChangeProposalRepository._();

  /// Returns a list of [ChangeProposal]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ChangeProposal>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChangeProposalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChangeProposalTable>? orderBy,
    _is.OrderByListBuilder<ChangeProposalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ChangeProposal>(
      where: where?.call(ChangeProposal.t),
      orderBy: orderBy?.call(ChangeProposal.t),
      orderByList: orderByList?.call(ChangeProposal.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ChangeProposal]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ChangeProposal.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ChangeProposal>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChangeProposalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChangeProposalTable>? orderBy,
    _is.OrderByListBuilder<ChangeProposalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ChangeProposal>(
      where: where?.call(ChangeProposal.t),
      orderBy: orderBy?.call(ChangeProposal.t),
      orderByList: orderByList?.call(ChangeProposal.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ChangeProposal] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ChangeProposal?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChangeProposalTable>? where,
    int? offset,
    _is.OrderByBuilder<ChangeProposalTable>? orderBy,
    _is.OrderByListBuilder<ChangeProposalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ChangeProposal>(
      where: where?.call(ChangeProposal.t),
      orderBy: orderBy?.call(ChangeProposal.t),
      orderByList: orderByList?.call(ChangeProposal.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ChangeProposal] by its [id] or null if no such row exists.
  Future<ChangeProposal?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ChangeProposal>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ChangeProposal]s in the list and returns the inserted rows.
  ///
  /// The returned [ChangeProposal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeProposal>> insert(
    _is.DatabaseSession session,
    List<ChangeProposal> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ChangeProposal>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ChangeProposal] and returns the inserted row.
  ///
  /// The returned [ChangeProposal] will have its `id` field set.
  Future<ChangeProposal> insertRow(
    _is.DatabaseSession session,
    ChangeProposal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ChangeProposal>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ChangeProposal]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ChangeProposal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeProposal>> upsert(
    _is.DatabaseSession session,
    List<ChangeProposal> rows, {
    required _is.ColumnSelections<ChangeProposalTable> conflictColumns,
    _is.ColumnSelections<ChangeProposalTable>? updateColumns,
    _is.WhereExpressionBuilder<ChangeProposalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ChangeProposal>(
      rows,
      conflictColumns: conflictColumns(ChangeProposal.t),
      updateColumns: updateColumns?.call(ChangeProposal.t),
      updateWhere: updateWhere?.call(ChangeProposal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ChangeProposal] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ChangeProposal] will have its `id` field set.
  Future<ChangeProposal?> upsertRow(
    _is.DatabaseSession session,
    ChangeProposal row, {
    required _is.ColumnSelections<ChangeProposalTable> conflictColumns,
    _is.ColumnSelections<ChangeProposalTable>? updateColumns,
    _is.WhereExpressionBuilder<ChangeProposalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ChangeProposal>(
      row,
      conflictColumns: conflictColumns(ChangeProposal.t),
      updateColumns: updateColumns?.call(ChangeProposal.t),
      updateWhere: updateWhere?.call(ChangeProposal.t),
      transaction: transaction,
    );
  }

  /// Updates all [ChangeProposal]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeProposal>> update(
    _is.DatabaseSession session,
    List<ChangeProposal> rows, {
    _is.ColumnSelections<ChangeProposalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ChangeProposal>(
      rows,
      columns: columns?.call(ChangeProposal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ChangeProposal]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ChangeProposal> updateRow(
    _is.DatabaseSession session,
    ChangeProposal row, {
    _is.ColumnSelections<ChangeProposalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ChangeProposal>(
      row,
      columns: columns?.call(ChangeProposal.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ChangeProposal] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ChangeProposal?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ChangeProposalUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ChangeProposal>(
      id,
      columnValues: columnValues(ChangeProposal.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ChangeProposal]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeProposal>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ChangeProposalUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ChangeProposalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChangeProposalTable>? orderBy,
    _is.OrderByListBuilder<ChangeProposalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ChangeProposal>(
      columnValues: columnValues(ChangeProposal.t.updateTable),
      where: where(ChangeProposal.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChangeProposal.t),
      orderByList: orderByList?.call(ChangeProposal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ChangeProposal]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeProposal>> delete(
    _is.DatabaseSession session,
    List<ChangeProposal> rows, {
    _is.OrderByBuilder<ChangeProposalTable>? orderBy,
    _is.OrderByListBuilder<ChangeProposalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ChangeProposal>(
      rows,
      orderBy: orderBy?.call(ChangeProposal.t),
      orderByList: orderByList?.call(ChangeProposal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ChangeProposal].
  Future<ChangeProposal> deleteRow(
    _is.DatabaseSession session,
    ChangeProposal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ChangeProposal>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeProposal>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChangeProposalTable> where,
    _is.OrderByBuilder<ChangeProposalTable>? orderBy,
    _is.OrderByListBuilder<ChangeProposalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ChangeProposal>(
      where: where(ChangeProposal.t),
      orderBy: orderBy?.call(ChangeProposal.t),
      orderByList: orderByList?.call(ChangeProposal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChangeProposalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ChangeProposal>(
      where: where?.call(ChangeProposal.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ChangeProposal] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChangeProposalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ChangeProposal>(
      where: where(ChangeProposal.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
