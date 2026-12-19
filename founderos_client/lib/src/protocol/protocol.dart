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
import 'package:founderos_client/src/protocol/media/media_asset.dart'
    as _iwycyp4k;
import 'package:founderos_client/src/protocol/proposals/change_proposal.dart'
    as _il9ljmo1;
import 'package:founderos_client/src/protocol/proposals/site_sync_log.dart'
    as _ilnzvjt2;
import 'package:founderos_client/src/protocol/proposals/sync_result.dart'
    as _i0o6696z;
import 'package:founderos_client/src/protocol/sites/site.dart' as _i25e5uh3;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ijjfwapm.MediaAsset>,
          _isc.getType<_illp1jkh.UploadTicket>,
          _isc.getType<_ila44wce.ChangeProposal>,
          _isc.getType<_i3gdezqa.FieldDiff>,
          _isc.getType<_iek1te4z.SiteSyncLog>,
          _isc.getType<_iuj43oeq.SiteUpdateEvent>,
          _isc.getType<_i0vx368e.SyncResult>,
          _isc.getType<_ilajh623.Site>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ijjfwapm.MediaAsset?>,
          _isc.getType<_illp1jkh.UploadTicket?>,
          _isc.getType<_ila44wce.ChangeProposal?>,
          _isc.getType<_i3gdezqa.FieldDiff?>,
          _isc.getType<_iek1te4z.SiteSyncLog?>,
          _isc.getType<_iuj43oeq.SiteUpdateEvent?>,
          _isc.getType<_i0vx368e.SyncResult?>,
          _isc.getType<_ilajh623.Site?>,
          _isc.getType<List<_iwycyp4k.MediaAsset>>,
          _isc.getType<List<_il9ljmo1.ChangeProposal>>,
          _isc.getType<List<_i0o6696z.SyncResult>>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_i25e5uh3.Site>>,
          _isc.getType<List<_ilnzvjt2.SiteSyncLog>>,
        ],
        modules: const [],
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijjfwapm.MediaAsset?>()) {
      return (data != null ? _ijjfwapm.MediaAsset.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_illp1jkh.UploadTicket?>()) {
      return (data != null ? _illp1jkh.UploadTicket.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ila44wce.ChangeProposal?>()) {
      return (data != null ? _ila44wce.ChangeProposal.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3gdezqa.FieldDiff?>()) {
      return (data != null ? _i3gdezqa.FieldDiff.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iek1te4z.SiteSyncLog?>()) {
      return (data != null ? _iek1te4z.SiteSyncLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuj43oeq.SiteUpdateEvent?>()) {
      return (data != null ? _iuj43oeq.SiteUpdateEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0vx368e.SyncResult?>()) {
      return (data != null ? _i0vx368e.SyncResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilajh623.Site?>()) {
      return (data != null ? _ilajh623.Site.fromJson(data) : null) as T;
    }
    if (t == List<_iwycyp4k.MediaAsset>) {
      return (data as List)
              .map((e) => deserialize<_iwycyp4k.MediaAsset>(e))
              .toList()
          as T;
    }
    if (t == List<_il9ljmo1.ChangeProposal>) {
      return (data as List)
              .map((e) => deserialize<_il9ljmo1.ChangeProposal>(e))
              .toList()
          as T;
    }
    if (t == List<_i0o6696z.SyncResult>) {
      return (data as List)
              .map((e) => deserialize<_i0o6696z.SyncResult>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i25e5uh3.Site>) {
      return (data as List).map((e) => deserialize<_i25e5uh3.Site>(e)).toList()
          as T;
    }
    if (t == List<_ilnzvjt2.SiteSyncLog>) {
      return (data as List)
              .map((e) => deserialize<_ilnzvjt2.SiteSyncLog>(e))
              .toList()
          as T;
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
    return super.deserializeByClassName(data);
  }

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
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
