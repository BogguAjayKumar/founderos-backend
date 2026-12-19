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

/// Per-site sync audit record and rollback snapshot.
abstract class SiteSyncLog
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      syncedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['syncedAt'],
      ),
    );
  }

  static final t = SiteSyncLogTable();

  static const db = SiteSyncLogRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SiteSyncLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static SiteSyncLogInclude include() {
    return SiteSyncLogInclude._();
  }

  static SiteSyncLogIncludeList includeList({
    _is.WhereExpressionBuilder<SiteSyncLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SiteSyncLogTable>? orderBy,
    _is.OrderByListBuilder<SiteSyncLogTable>? orderByList,
    SiteSyncLogInclude? include,
  }) {
    return SiteSyncLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SiteSyncLog.t),
      orderByList: orderByList?.call(SiteSyncLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class SiteSyncLogUpdateTable extends _is.UpdateTable<SiteSyncLogTable> {
  SiteSyncLogUpdateTable(super.table);

  _is.ColumnValue<int, int> proposalId(int? value) => _is.ColumnValue(
    table.proposalId,
    value,
  );

  _is.ColumnValue<String, String> siteKey(String value) => _is.ColumnValue(
    table.siteKey,
    value,
  );

  _is.ColumnValue<String, String> action(String value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> previousVersion(int value) => _is.ColumnValue(
    table.previousVersion,
    value,
  );

  _is.ColumnValue<int, int> appliedVersion(int value) => _is.ColumnValue(
    table.appliedVersion,
    value,
  );

  _is.ColumnValue<String, String> previousContentJson(String value) =>
      _is.ColumnValue(
        table.previousContentJson,
        value,
      );

  _is.ColumnValue<String, String> newContentJson(String value) =>
      _is.ColumnValue(
        table.newContentJson,
        value,
      );

  _is.ColumnValue<String, String> diffSummary(String value) => _is.ColumnValue(
    table.diffSummary,
    value,
  );

  _is.ColumnValue<String, String> errorMessage(String? value) =>
      _is.ColumnValue(
        table.errorMessage,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> syncedAt(DateTime value) =>
      _is.ColumnValue(
        table.syncedAt,
        value,
      );
}

class SiteSyncLogTable extends _is.Table<int?> {
  SiteSyncLogTable({super.tableRelation}) : super(tableName: 'site_sync_log') {
    updateTable = SiteSyncLogUpdateTable(this);
    proposalId = _is.ColumnInt(
      'proposalId',
      this,
    );
    siteKey = _is.ColumnString(
      'siteKey',
      this,
    );
    action = _is.ColumnString(
      'action',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    previousVersion = _is.ColumnInt(
      'previousVersion',
      this,
    );
    appliedVersion = _is.ColumnInt(
      'appliedVersion',
      this,
    );
    previousContentJson = _is.ColumnString(
      'previousContentJson',
      this,
    );
    newContentJson = _is.ColumnString(
      'newContentJson',
      this,
    );
    diffSummary = _is.ColumnString(
      'diffSummary',
      this,
    );
    errorMessage = _is.ColumnString(
      'errorMessage',
      this,
    );
    syncedAt = _is.ColumnDateTime(
      'syncedAt',
      this,
    );
  }

  late final SiteSyncLogUpdateTable updateTable;

  /// Proposal that triggered this sync (null for manual rollback).
  late final _is.ColumnInt proposalId;

  /// Target website key.
  late final _is.ColumnString siteKey;

  /// Action performed: "update" or "rollback".
  late final _is.ColumnString action;

  /// Sync status: "synced" or "failed".
  late final _is.ColumnString status;

  /// Site version before this sync.
  late final _is.ColumnInt previousVersion;

  /// Site version after this sync.
  late final _is.ColumnInt appliedVersion;

  /// Full JSON snapshot before this change (used for instant rollback).
  late final _is.ColumnString previousContentJson;

  /// Full JSON snapshot after this change.
  late final _is.ColumnString newContentJson;

  /// Concise summary of applied changes.
  late final _is.ColumnString diffSummary;

  /// Optional error message if sync failed.
  late final _is.ColumnString errorMessage;

  /// Timestamp of sync execution.
  late final _is.ColumnDateTime syncedAt;

  @override
  List<_is.Column> get columns => [
    id,
    proposalId,
    siteKey,
    action,
    status,
    previousVersion,
    appliedVersion,
    previousContentJson,
    newContentJson,
    diffSummary,
    errorMessage,
    syncedAt,
  ];
}

class SiteSyncLogInclude extends _is.IncludeObject {
  SiteSyncLogInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SiteSyncLog.t;
}

class SiteSyncLogIncludeList extends _is.IncludeList {
  SiteSyncLogIncludeList._({
    _is.WhereExpressionBuilder<SiteSyncLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SiteSyncLog.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SiteSyncLog.t;
}

class SiteSyncLogRepository {
  const SiteSyncLogRepository._();

  /// Returns a list of [SiteSyncLog]s matching the given query parameters.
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
  Future<List<SiteSyncLog>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SiteSyncLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SiteSyncLogTable>? orderBy,
    _is.OrderByListBuilder<SiteSyncLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SiteSyncLog>(
      where: where?.call(SiteSyncLog.t),
      orderBy: orderBy?.call(SiteSyncLog.t),
      orderByList: orderByList?.call(SiteSyncLog.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SiteSyncLog]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SiteSyncLog.t`.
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
  _ida.Stream<List<SiteSyncLog>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SiteSyncLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SiteSyncLogTable>? orderBy,
    _is.OrderByListBuilder<SiteSyncLogTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SiteSyncLog>(
      where: where?.call(SiteSyncLog.t),
      orderBy: orderBy?.call(SiteSyncLog.t),
      orderByList: orderByList?.call(SiteSyncLog.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SiteSyncLog] matching the given query parameters.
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
  Future<SiteSyncLog?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SiteSyncLogTable>? where,
    int? offset,
    _is.OrderByBuilder<SiteSyncLogTable>? orderBy,
    _is.OrderByListBuilder<SiteSyncLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SiteSyncLog>(
      where: where?.call(SiteSyncLog.t),
      orderBy: orderBy?.call(SiteSyncLog.t),
      orderByList: orderByList?.call(SiteSyncLog.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SiteSyncLog] by its [id] or null if no such row exists.
  Future<SiteSyncLog?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SiteSyncLog>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SiteSyncLog]s in the list and returns the inserted rows.
  ///
  /// The returned [SiteSyncLog]s will have their `id` fields set.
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
  Future<List<SiteSyncLog>> insert(
    _is.DatabaseSession session,
    List<SiteSyncLog> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SiteSyncLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SiteSyncLog] and returns the inserted row.
  ///
  /// The returned [SiteSyncLog] will have its `id` field set.
  Future<SiteSyncLog> insertRow(
    _is.DatabaseSession session,
    SiteSyncLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SiteSyncLog>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SiteSyncLog]s in the list and returns the resulting rows.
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
  /// The returned [SiteSyncLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SiteSyncLog>> upsert(
    _is.DatabaseSession session,
    List<SiteSyncLog> rows, {
    required _is.ColumnSelections<SiteSyncLogTable> conflictColumns,
    _is.ColumnSelections<SiteSyncLogTable>? updateColumns,
    _is.WhereExpressionBuilder<SiteSyncLogTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SiteSyncLog>(
      rows,
      conflictColumns: conflictColumns(SiteSyncLog.t),
      updateColumns: updateColumns?.call(SiteSyncLog.t),
      updateWhere: updateWhere?.call(SiteSyncLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SiteSyncLog] and returns the resulting row.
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
  /// The returned [SiteSyncLog] will have its `id` field set.
  Future<SiteSyncLog?> upsertRow(
    _is.DatabaseSession session,
    SiteSyncLog row, {
    required _is.ColumnSelections<SiteSyncLogTable> conflictColumns,
    _is.ColumnSelections<SiteSyncLogTable>? updateColumns,
    _is.WhereExpressionBuilder<SiteSyncLogTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SiteSyncLog>(
      row,
      conflictColumns: conflictColumns(SiteSyncLog.t),
      updateColumns: updateColumns?.call(SiteSyncLog.t),
      updateWhere: updateWhere?.call(SiteSyncLog.t),
      transaction: transaction,
    );
  }

  /// Updates all [SiteSyncLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SiteSyncLog>> update(
    _is.DatabaseSession session,
    List<SiteSyncLog> rows, {
    _is.ColumnSelections<SiteSyncLogTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SiteSyncLog>(
      rows,
      columns: columns?.call(SiteSyncLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SiteSyncLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SiteSyncLog> updateRow(
    _is.DatabaseSession session,
    SiteSyncLog row, {
    _is.ColumnSelections<SiteSyncLogTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SiteSyncLog>(
      row,
      columns: columns?.call(SiteSyncLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SiteSyncLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SiteSyncLog?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SiteSyncLogUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SiteSyncLog>(
      id,
      columnValues: columnValues(SiteSyncLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SiteSyncLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SiteSyncLog>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SiteSyncLogUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SiteSyncLogTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SiteSyncLogTable>? orderBy,
    _is.OrderByListBuilder<SiteSyncLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SiteSyncLog>(
      columnValues: columnValues(SiteSyncLog.t.updateTable),
      where: where(SiteSyncLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SiteSyncLog.t),
      orderByList: orderByList?.call(SiteSyncLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SiteSyncLog]s in the list and returns the deleted rows.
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
  Future<List<SiteSyncLog>> delete(
    _is.DatabaseSession session,
    List<SiteSyncLog> rows, {
    _is.OrderByBuilder<SiteSyncLogTable>? orderBy,
    _is.OrderByListBuilder<SiteSyncLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SiteSyncLog>(
      rows,
      orderBy: orderBy?.call(SiteSyncLog.t),
      orderByList: orderByList?.call(SiteSyncLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SiteSyncLog].
  Future<SiteSyncLog> deleteRow(
    _is.DatabaseSession session,
    SiteSyncLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SiteSyncLog>(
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
  Future<List<SiteSyncLog>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SiteSyncLogTable> where,
    _is.OrderByBuilder<SiteSyncLogTable>? orderBy,
    _is.OrderByListBuilder<SiteSyncLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SiteSyncLog>(
      where: where(SiteSyncLog.t),
      orderBy: orderBy?.call(SiteSyncLog.t),
      orderByList: orderByList?.call(SiteSyncLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SiteSyncLogTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SiteSyncLog>(
      where: where?.call(SiteSyncLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SiteSyncLog] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SiteSyncLogTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SiteSyncLog>(
      where: where(SiteSyncLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
