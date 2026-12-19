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
import 'dart:typed_data' as _idt;
import 'package:serverpod/serverpod.dart' as _is;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../media/media_endpoint.dart' as _i9ppd1x8;
import '../proposals/proposal_endpoint.dart' as _i0y0g112;
import '../sites/site_endpoint.dart' as _irep6smp;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'media': _i9ppd1x8.MediaEndpoint()
        ..initialize(
          server,
          'media',
          null,
        ),
      'proposal': _i0y0g112.ProposalEndpoint()
        ..initialize(
          server,
          'proposal',
          null,
        ),
      'site': _irep6smp.SiteEndpoint()
        ..initialize(
          server,
          'site',
          null,
        ),
    };
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['media'] = _is.EndpointConnector(
      name: 'media',
      endpoint: endpoints['media']!,
      methodConnectors: {
        'uploadBytes': _is.MethodConnector(
          name: 'uploadBytes',
          params: {
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contentType': _is.ParameterDescription(
              name: 'contentType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
            'ocrText': _is.ParameterDescription(
              name: 'ocrText',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['media'] as _i9ppd1x8.MediaEndpoint).uploadBytes(
                    session,
                    fileName: params['fileName'],
                    contentType: params['contentType'],
                    bytes: params['bytes'],
                    ocrText: params['ocrText'],
                  ),
        ),
        'createUploadTicket': _is.MethodConnector(
          name: 'createUploadTicket',
          params: {
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['media'] as _i9ppd1x8.MediaEndpoint)
                  .createUploadTicket(
                    session,
                    fileName: params['fileName'],
                  ),
        ),
        'verifyAndSaveUpload': _is.MethodConnector(
          name: 'verifyAndSaveUpload',
          params: {
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contentType': _is.ParameterDescription(
              name: 'contentType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sizeBytes': _is.ParameterDescription(
              name: 'sizeBytes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'ocrText': _is.ParameterDescription(
              name: 'ocrText',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['media'] as _i9ppd1x8.MediaEndpoint)
                  .verifyAndSaveUpload(
                    session,
                    storagePath: params['storagePath'],
                    fileName: params['fileName'],
                    contentType: params['contentType'],
                    sizeBytes: params['sizeBytes'],
                    ocrText: params['ocrText'],
                  ),
        ),
        'getRecentMedia': _is.MethodConnector(
          name: 'getRecentMedia',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['media'] as _i9ppd1x8.MediaEndpoint)
                  .getRecentMedia(
                    session,
                    limit: params['limit'],
                  ),
        ),
      },
    );
    connectors['proposal'] = _is.EndpointConnector(
      name: 'proposal',
      endpoint: endpoints['proposal']!,
      methodConnectors: {
        'proposeChange': _is.MethodConnector(
          name: 'proposeChange',
          params: {
            'sourceType': _is.ParameterDescription(
              name: 'sourceType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'voiceTranscript': _is.ParameterDescription(
              name: 'voiceTranscript',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'ocrText': _is.ParameterDescription(
              name: 'ocrText',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'mediaAssetId': _is.ParameterDescription(
              name: 'mediaAssetId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['proposal'] as _i0y0g112.ProposalEndpoint)
                  .proposeChange(
                    session,
                    sourceType: params['sourceType'],
                    voiceTranscript: params['voiceTranscript'],
                    ocrText: params['ocrText'],
                    mediaAssetId: params['mediaAssetId'],
                  ),
        ),
        'getProposals': _is.MethodConnector(
          name: 'getProposals',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['proposal'] as _i0y0g112.ProposalEndpoint)
                  .getProposals(
                    session,
                    status: params['status'],
                    limit: params['limit'],
                  ),
        ),
        'getProposalById': _is.MethodConnector(
          name: 'getProposalById',
          params: {
            'proposalId': _is.ParameterDescription(
              name: 'proposalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['proposal'] as _i0y0g112.ProposalEndpoint)
                  .getProposalById(
                    session,
                    params['proposalId'],
                  ),
        ),
        'approveProposal': _is.MethodConnector(
          name: 'approveProposal',
          params: {
            'proposalId': _is.ParameterDescription(
              name: 'proposalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'selectedSiteKeys': _is.ParameterDescription(
              name: 'selectedSiteKeys',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['proposal'] as _i0y0g112.ProposalEndpoint)
                  .approveProposal(
                    session,
                    params['proposalId'],
                    selectedSiteKeys: params['selectedSiteKeys'],
                  ),
        ),
        'rejectProposal': _is.MethodConnector(
          name: 'rejectProposal',
          params: {
            'proposalId': _is.ParameterDescription(
              name: 'proposalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['proposal'] as _i0y0g112.ProposalEndpoint)
                  .rejectProposal(
                    session,
                    params['proposalId'],
                  ),
        ),
      },
    );
    connectors['site'] = _is.EndpointConnector(
      name: 'site',
      endpoint: endpoints['site']!,
      methodConnectors: {
        'getSites': _is.MethodConnector(
          name: 'getSites',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['site'] as _irep6smp.SiteEndpoint).getSites(
                session,
              ),
        ),
        'getSiteByKey': _is.MethodConnector(
          name: 'getSiteByKey',
          params: {
            'siteKey': _is.ParameterDescription(
              name: 'siteKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['site'] as _irep6smp.SiteEndpoint).getSiteByKey(
                    session,
                    params['siteKey'],
                  ),
        ),
        'getSyncHistory': _is.MethodConnector(
          name: 'getSyncHistory',
          params: {
            'siteKey': _is.ParameterDescription(
              name: 'siteKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['site'] as _irep6smp.SiteEndpoint).getSyncHistory(
                    session,
                    siteKey: params['siteKey'],
                    limit: params['limit'],
                  ),
        ),
        'rollbackSite': _is.MethodConnector(
          name: 'rollbackSite',
          params: {
            'siteKey': _is.ParameterDescription(
              name: 'siteKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetVersion': _is.ParameterDescription(
              name: 'targetVersion',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['site'] as _irep6smp.SiteEndpoint).rollbackSite(
                    session,
                    params['siteKey'],
                    targetVersion: params['targetVersion'],
                  ),
        ),
        'watchSiteUpdates': _is.MethodStreamConnector(
          name: 'watchSiteUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['site'] as _irep6smp.SiteEndpoint)
                  .watchSiteUpdates(session),
        ),
      },
    );
  }
}
