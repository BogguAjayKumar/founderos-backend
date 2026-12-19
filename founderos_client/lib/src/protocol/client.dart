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
import 'dart:typed_data' as _idt;
import 'package:founderos_client/src/protocol/greetings/greeting.dart'
    as _i2t3iv8a;
import 'package:founderos_client/src/protocol/media/media_asset.dart'
    as _iwycyp4k;
import 'package:founderos_client/src/protocol/media/upload_ticket.dart'
    as _ib4fwsj0;
import 'package:founderos_client/src/protocol/proposals/change_proposal.dart'
    as _il9ljmo1;
import 'package:founderos_client/src/protocol/proposals/site_sync_log.dart'
    as _ilnzvjt2;
import 'package:founderos_client/src/protocol/proposals/site_update_event.dart'
    as _iy7wewed;
import 'package:founderos_client/src/protocol/proposals/sync_result.dart'
    as _i0o6696z;
import 'package:founderos_client/src/protocol/sites/site.dart' as _i25e5uh3;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i2t3iv8a.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i2t3iv8a.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Serverpod RPC endpoint for storing camera-captured posters, banners, and
/// documents inside Serverpod public file storage.
/// {@category Endpoint}
class EndpointMedia extends _isc.EndpointRef {
  EndpointMedia(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'media';

  /// Single-step upload for mobile camera captures (stores in Serverpod `public` storage).
  _ida.Future<_iwycyp4k.MediaAsset> uploadBytes({
    required String fileName,
    required String contentType,
    required _idt.ByteData bytes,
    String? ocrText,
  }) => caller.callServerEndpoint<_iwycyp4k.MediaAsset>(
    'media',
    'uploadBytes',
    {
      'fileName': fileName,
      'contentType': contentType,
      'bytes': bytes,
      'ocrText': ocrText,
    },
  );

  /// Creates a direct upload ticket for larger files using Serverpod's upload protocol.
  _ida.Future<_ib4fwsj0.UploadTicket> createUploadTicket({
    required String fileName,
  }) => caller.callServerEndpoint<_ib4fwsj0.UploadTicket>(
    'media',
    'createUploadTicket',
    {'fileName': fileName},
  );

  /// Verifies a direct upload and persists its [MediaAsset] record.
  _ida.Future<_iwycyp4k.MediaAsset> verifyAndSaveUpload({
    required String storagePath,
    required String fileName,
    required String contentType,
    required int sizeBytes,
    String? ocrText,
  }) => caller.callServerEndpoint<_iwycyp4k.MediaAsset>(
    'media',
    'verifyAndSaveUpload',
    {
      'storagePath': storagePath,
      'fileName': fileName,
      'contentType': contentType,
      'sizeBytes': sizeBytes,
      'ocrText': ocrText,
    },
  );

  /// Lists recently uploaded camera media assets.
  _ida.Future<List<_iwycyp4k.MediaAsset>> getRecentMedia({
    required int limit,
  }) => caller.callServerEndpoint<List<_iwycyp4k.MediaAsset>>(
    'media',
    'getRecentMedia',
    {'limit': limit},
  );
}

/// Serverpod RPC endpoint for AI-powered change proposals, approvals, and rejections.
/// {@category Endpoint}
class EndpointProposal extends _isc.EndpointRef {
  EndpointProposal(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'proposal';

  /// Interprets voice transcript, ML Kit OCR text, and optional uploaded camera
  /// image into a pending before/after [ChangeProposal] awaiting founder approval.
  _ida.Future<_il9ljmo1.ChangeProposal> proposeChange({
    required String sourceType,
    String? voiceTranscript,
    String? ocrText,
    int? mediaAssetId,
  }) => caller.callServerEndpoint<_il9ljmo1.ChangeProposal>(
    'proposal',
    'proposeChange',
    {
      'sourceType': sourceType,
      'voiceTranscript': voiceTranscript,
      'ocrText': ocrText,
      'mediaAssetId': mediaAssetId,
    },
  );

  /// Lists proposals, optionally filtered by [status] ("pending", "applied", "rejected", "failed").
  _ida.Future<List<_il9ljmo1.ChangeProposal>> getProposals({
    String? status,
    required int limit,
  }) => caller.callServerEndpoint<List<_il9ljmo1.ChangeProposal>>(
    'proposal',
    'getProposals',
    {
      'status': status,
      'limit': limit,
    },
  );

  /// Fetches a single proposal by ID.
  _ida.Future<_il9ljmo1.ChangeProposal?> getProposalById(int proposalId) =>
      caller.callServerEndpoint<_il9ljmo1.ChangeProposal?>(
        'proposal',
        'getProposalById',
        {'proposalId': proposalId},
      );

  /// Approves a pending (or retries a failed) proposal and synchronizes updates
  /// across [selectedSiteKeys] (or all affected sites when omitted).
  _ida.Future<List<_i0o6696z.SyncResult>> approveProposal(
    int proposalId, {
    List<String>? selectedSiteKeys,
  }) => caller.callServerEndpoint<List<_i0o6696z.SyncResult>>(
    'proposal',
    'approveProposal',
    {
      'proposalId': proposalId,
      'selectedSiteKeys': selectedSiteKeys,
    },
  );

  /// Rejects a pending proposal without modifying any connected website.
  _ida.Future<_il9ljmo1.ChangeProposal> rejectProposal(int proposalId) =>
      caller.callServerEndpoint<_il9ljmo1.ChangeProposal>(
        'proposal',
        'rejectProposal',
        {'proposalId': proposalId},
      );
}

/// Serverpod RPC endpoint for managing connected websites (FinEdge, GrowthX).
/// {@category Endpoint}
class EndpointSite extends _isc.EndpointRef {
  EndpointSite(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'site';

  /// Returns all connected websites, ensuring demo seed data exists.
  _ida.Future<List<_i25e5uh3.Site>> getSites() =>
      caller.callServerEndpoint<List<_i25e5uh3.Site>>(
        'site',
        'getSites',
        {},
      );

  /// Returns a single connected website by [siteKey] (e.g. "finedge", "growthx").
  _ida.Future<_i25e5uh3.Site?> getSiteByKey(String siteKey) =>
      caller.callServerEndpoint<_i25e5uh3.Site?>(
        'site',
        'getSiteByKey',
        {'siteKey': siteKey},
      );

  /// Returns sync history and rollback snapshots, newest first.
  _ida.Future<List<_ilnzvjt2.SiteSyncLog>> getSyncHistory({
    String? siteKey,
    required int limit,
  }) => caller.callServerEndpoint<List<_ilnzvjt2.SiteSyncLog>>(
    'site',
    'getSyncHistory',
    {
      'siteKey': siteKey,
      'limit': limit,
    },
  );

  /// Rolls [siteKey] back to [targetVersion], or the previous version if omitted.
  _ida.Future<_i0o6696z.SyncResult> rollbackSite(
    String siteKey, {
    int? targetVersion,
  }) => caller.callServerEndpoint<_i0o6696z.SyncResult>(
    'site',
    'rollbackSite',
    {
      'siteKey': siteKey,
      'targetVersion': targetVersion,
    },
  );

  /// Live stream emitting an event whenever any connected website updates or rolls back.
  _ida.Stream<_iy7wewed.SiteUpdateEvent> watchSiteUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iy7wewed.SiteUpdateEvent>,
        _iy7wewed.SiteUpdateEvent
      >(
        'site',
        'watchSiteUpdates',
        {},
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointMedia media = EndpointMedia(this);

  late final EndpointProposal proposal = EndpointProposal(this);

  late final EndpointSite site = EndpointSite(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'media': media,
    'proposal': proposal,
    'site': site,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
