/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:founderos_server/src/generated/media/media_asset.dart'
    as _idiqt4q8;
import 'package:founderos_server/src/generated/proposals/change_proposal.dart'
    as _iq47p38x;
import 'package:founderos_server/src/generated/proposals/site_sync_log.dart'
    as _ikn5h8o3;
import 'package:founderos_server/src/generated/proposals/sync_result.dart'
    as _izaf6iyf;
import 'package:founderos_server/src/generated/sites/site.dart' as _iln0nl9v;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'media/media_asset.dart' as _ijjfwapm;
import 'media/upload_ticket.dart' as _illp1jkh;
import 'proposals/change_proposal.dart' as _ila44wce;
import 'proposals/field_diff.dart' as _i3gdezqa;
import 'proposals/site_sync_log.dart' as _iek1te4z;
import 'proposals/site_update_event.dart' as _iuj43oeq;
import 'proposals/sync_result.dart' as _i0vx368e;
import 'sites/site.dart' as _ilajh623;
export 'greetings/greeting.dart';
export 'media/media_asset.dart';
export 'media/upload_ticket.dart';
export 'proposals/change_proposal.dart';
export 'proposals/field_diff.dart';
export 'proposals/site_sync_log.dart';
export 'proposals/site_update_event.dart';
export 'proposals/sync_result.dart';
export 'sites/site.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ijjfwapm.MediaAsset>,
          _is.getType<_illp1jkh.UploadTicket>,
          _is.getType<_ila44wce.ChangeProposal>,
          _is.getType<_i3gdezqa.FieldDiff>,
          _is.getType<_iek1te4z.SiteSyncLog>,
          _is.getType<_iuj43oeq.SiteUpdateEvent>,
          _is.getType<_i0vx368e.SyncResult>,
          _is.getType<_ilajh623.Site>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ijjfwapm.MediaAsset?>,
          _is.getType<_illp1jkh.UploadTicket?>,
          _is.getType<_ila44wce.ChangeProposal?>,
          _is.getType<_i3gdezqa.FieldDiff?>,
          _is.getType<_iek1te4z.SiteSyncLog?>,
          _is.getType<_iuj43oeq.SiteUpdateEvent?>,
          _is.getType<_i0vx368e.SyncResult?>,
          _is.getType<_ilajh623.Site?>,
          _is.getType<List<_idiqt4q8.MediaAsset>>,
          _is.getType<List<_iq47p38x.ChangeProposal>>,
          _is.getType<List<_izaf6iyf.SyncResult>>,
          _is.getType<List<String>>,
          _is.getType<List<String>?>,
          _is.getType<List<_iln0nl9v.Site>>,
          _is.getType<List<_ikn5h8o3.SiteSyncLog>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'Greeting',
          'MediaAsset',
          'UploadTicket',
          'ChangeProposal',
          'FieldDiff',
          'SiteSyncLog',
          'SiteUpdateEvent',
          'SyncResult',
          'Site',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'change_proposal',
      dartName: 'ChangeProposal',
      schema: 'public',
      module: 'founderos',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sourceType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rawInputText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'voiceTranscript',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'ocrText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mediaAssetId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'impactTag',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'aiProvider',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'diffJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'affectedSitesJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'proposal_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'media_asset',
      dartName: 'MediaAsset',
      schema: 'public',
      module: 'founderos',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'fileName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'contentType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'publicUrl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sizeBytes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ocrText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'media_storage_path_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storagePath',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'site',
      dartName: 'Site',
      schema: 'public',
      module: 'founderos',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'siteKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'baseUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'contentJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'site_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'siteKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'site_sync_log',
      dartName: 'SiteSyncLog',
      schema: 'public',
      module: 'founderos',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'proposalId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'siteKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'previousVersion',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'appliedVersion',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'previousContentJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'newContentJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'diffSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'errorMessage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'syncedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sync_log_site_version_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'siteKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'appliedVersion',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ijjfwapm.MediaAsset) {
      return _ijjfwapm.MediaAsset.fromJson(data) as T;
    }
    if (t == _illp1jkh.UploadTicket) {
      return _illp1jkh.UploadTicket.fromJson(data) as T;
    }
    if (t == _ila44wce.ChangeProposal) {
      return _ila44wce.ChangeProposal.fromJson(data) as T;
    }
    if (t == _i3gdezqa.FieldDiff) {
      return _i3gdezqa.FieldDiff.fromJson(data) as T;
    }
    if (t == _iek1te4z.SiteSyncLog) {
      return _iek1te4z.SiteSyncLog.fromJson(data) as T;
    }
    if (t == _iuj43oeq.SiteUpdateEvent) {
      return _iuj43oeq.SiteUpdateEvent.fromJson(data) as T;
    }
    if (t == _i0vx368e.SyncResult) {
      return _i0vx368e.SyncResult.fromJson(data) as T;
    }
    if (t == _ilajh623.Site) {
      return _ilajh623.Site.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijjfwapm.MediaAsset?>()) {
      return (data != null ? _ijjfwapm.MediaAsset.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_illp1jkh.UploadTicket?>()) {
      return (data != null ? _illp1jkh.UploadTicket.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ila44wce.ChangeProposal?>()) {
      return (data != null ? _ila44wce.ChangeProposal.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3gdezqa.FieldDiff?>()) {
      return (data != null ? _i3gdezqa.FieldDiff.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iek1te4z.SiteSyncLog?>()) {
      return (data != null ? _iek1te4z.SiteSyncLog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuj43oeq.SiteUpdateEvent?>()) {
      return (data != null ? _iuj43oeq.SiteUpdateEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0vx368e.SyncResult?>()) {
      return (data != null ? _i0vx368e.SyncResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilajh623.Site?>()) {
      return (data != null ? _ilajh623.Site.fromJson(data) : null) as T;
    }
    if (t == List<_idiqt4q8.MediaAsset>) {
      return (data as List)
              .map((e) => deserialize<_idiqt4q8.MediaAsset>(e))
              .toList()
          as T;
    }
    if (t == List<_iq47p38x.ChangeProposal>) {
      return (data as List)
              .map((e) => deserialize<_iq47p38x.ChangeProposal>(e))
              .toList()
          as T;
    }
    if (t == List<_izaf6iyf.SyncResult>) {
      return (data as List)
              .map((e) => deserialize<_izaf6iyf.SyncResult>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_iln0nl9v.Site>) {
      return (data as List).map((e) => deserialize<_iln0nl9v.Site>(e)).toList()
          as T;
    }
    if (t == List<_ikn5h8o3.SiteSyncLog>) {
      return (data as List)
              .map((e) => deserialize<_ikn5h8o3.SiteSyncLog>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _ijjfwapm.MediaAsset => 'MediaAsset',
      _illp1jkh.UploadTicket => 'UploadTicket',
      _ila44wce.ChangeProposal => 'ChangeProposal',
      _i3gdezqa.FieldDiff => 'FieldDiff',
      _iek1te4z.SiteSyncLog => 'SiteSyncLog',
      _iuj43oeq.SiteUpdateEvent => 'SiteUpdateEvent',
      _i0vx368e.SyncResult => 'SyncResult',
      _ilajh623.Site => 'Site',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('founderos.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ijjfwapm.MediaAsset():
        return 'MediaAsset';
      case _illp1jkh.UploadTicket():
        return 'UploadTicket';
      case _ila44wce.ChangeProposal():
        return 'ChangeProposal';
      case _i3gdezqa.FieldDiff():
        return 'FieldDiff';
      case _iek1te4z.SiteSyncLog():
        return 'SiteSyncLog';
      case _iuj43oeq.SiteUpdateEvent():
        return 'SiteUpdateEvent';
      case _i0vx368e.SyncResult():
        return 'SyncResult';
      case _ilajh623.Site():
        return 'Site';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'MediaAsset') {
      return deserialize<_ijjfwapm.MediaAsset>(data['data']);
    }
    if (dataClassName == 'UploadTicket') {
      return deserialize<_illp1jkh.UploadTicket>(data['data']);
    }
    if (dataClassName == 'ChangeProposal') {
      return deserialize<_ila44wce.ChangeProposal>(data['data']);
    }
    if (dataClassName == 'FieldDiff') {
      return deserialize<_i3gdezqa.FieldDiff>(data['data']);
    }
    if (dataClassName == 'SiteSyncLog') {
      return deserialize<_iek1te4z.SiteSyncLog>(data['data']);
    }
    if (dataClassName == 'SiteUpdateEvent') {
      return deserialize<_iuj43oeq.SiteUpdateEvent>(data['data']);
    }
    if (dataClassName == 'SyncResult') {
      return deserialize<_i0vx368e.SyncResult>(data['data']);
    }
    if (dataClassName == 'Site') {
      return deserialize<_ilajh623.Site>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ijjfwapm.MediaAsset:
        return _ijjfwapm.MediaAsset.t;
      case _ila44wce.ChangeProposal:
        return _ila44wce.ChangeProposal.t;
      case _iek1te4z.SiteSyncLog:
        return _iek1te4z.SiteSyncLog.t;
      case _ilajh623.Site:
        return _ilajh623.Site.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'founderos';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
