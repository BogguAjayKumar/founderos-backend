import 'dart:convert';
import 'dart:typed_data';

import 'package:founderos_server/src/sites/content_patcher.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given FounderOS backend', (sessionBuilder, endpoints) {
    test('seeds FinEdge and GrowthX with initial content', () async {
      final sites = await endpoints.site.getSites(sessionBuilder);
      expect(sites.map((s) => s.siteKey).toList(), ['finedge', 'growthx']);
      expect(sites.every((s) => s.version == 1), isTrue);

      final finedgeContent =
          jsonDecode(sites.first.contentJson) as Map<String, dynamic>;
      expect(
        ContentPatcher.getAtPath(
          finedgeContent,
          'pricingPlans.professional.price',
        ),
        999,
      );
    });

    test(
      'approves voice pricing update, syncs FinEdge, and rolls back cleanly',
      () async {
        final proposal = await endpoints.proposal.proposeChange(
          sessionBuilder,
          sourceType: 'voice',
          voiceTranscript:
              'Change the Professional plan price from ₹999 to ₹1,199',
        );
        expect(proposal.status, 'pending');
        expect(proposal.id, isNotNull);

        final results = await endpoints.proposal.approveProposal(
          sessionBuilder,
          proposal.id!,
        );
        expect(results.length, 1);
        expect(results.first.siteKey, 'finedge');
        expect(results.first.status, 'synced');
        expect(results.first.appliedVersion, 2);

        final finedge = await endpoints.site.getSiteByKey(
          sessionBuilder,
          'finedge',
        );
        expect(finedge!.version, 2);
        final updatedContent =
            jsonDecode(finedge.contentJson) as Map<String, dynamic>;
        expect(
          ContentPatcher.getAtPath(
            updatedContent,
            'pricingPlans.professional.price',
          ),
          1199,
        );

        // GrowthX should remain untouched at v1.
        final growthx = await endpoints.site.getSiteByKey(
          sessionBuilder,
          'growthx',
        );
        expect(growthx!.version, 1);

        // Roll back FinEdge to previous content (₹999).
        final rollbackResult = await endpoints.site.rollbackSite(
          sessionBuilder,
          'finedge',
        );
        expect(rollbackResult.status, 'synced');
        expect(rollbackResult.appliedVersion, 3);

        final rolledBack = await endpoints.site.getSiteByKey(
          sessionBuilder,
          'finedge',
        );
        final rbContent =
            jsonDecode(rolledBack!.contentJson) as Map<String, dynamic>;
        expect(
          ContentPatcher.getAtPath(
            rbContent,
            'pricingPlans.professional.price',
          ),
          999,
        );
      },
    );

    test('syncs contact email update across both websites', () async {
      final proposal = await endpoints.proposal.proposeChange(
        sessionBuilder,
        sourceType: 'voice',
        voiceTranscript:
            'Update our contact email to team@founderos.in on both websites',
      );

      final results = await endpoints.proposal.approveProposal(
        sessionBuilder,
        proposal.id!,
      );
      expect(results.length, 2);
      expect(results.every((r) => r.status == 'synced'), isTrue);

      for (final key in ['finedge', 'growthx']) {
        final site = await endpoints.site.getSiteByKey(sessionBuilder, key);
        final content = jsonDecode(site!.contentJson) as Map<String, dynamic>;
        expect(
          ContentPatcher.getAtPath(content, 'contact.email'),
          'team@founderos.in',
        );
      }
    });

    test(
      'uploads poster to Serverpod storage and publishes combined promo',
      () async {
        final fakePngBytes = Uint8List.fromList([
          0x89,
          0x50,
          0x4E,
          0x47,
          0x0D,
          0x0A,
          0x1A,
          0x0A,
        ]);
        final media = await endpoints.media.uploadBytes(
          sessionBuilder,
          fileName: 'summer-promo.png',
          contentType: 'image/png',
          bytes: ByteData.sublistView(fakePngBytes),
          ocrText: 'SUMMER OFFER - 30% OFF',
        );
        expect(media.id, isNotNull);
        expect(media.publicUrl, contains('/api/media/${media.id}'));

        final proposal = await endpoints.proposal.proposeChange(
          sessionBuilder,
          sourceType: 'combined',
          voiceTranscript: 'Add this promotion to all websites',
          mediaAssetId: media.id,
        );
        expect(proposal.mediaAssetId, media.id);

        final results = await endpoints.proposal.approveProposal(
          sessionBuilder,
          proposal.id!,
        );
        expect(results.length, 2);

        for (final key in ['finedge', 'growthx']) {
          final site = await endpoints.site.getSiteByKey(sessionBuilder, key);
          final content = jsonDecode(site!.contentJson) as Map<String, dynamic>;
          expect(content['promoBannerUrl'], media.publicUrl);
          final announcements = content['announcements'] as List;
          expect(
            (announcements.first as Map)['title'],
            'SUMMER OFFER - 30% OFF',
          );
        }
      },
    );

    test('rejects a pending proposal without modifying sites', () async {
      final proposal = await endpoints.proposal.proposeChange(
        sessionBuilder,
        sourceType: 'voice',
        voiceTranscript: 'Change Growth package to 12999',
      );
      final rejected = await endpoints.proposal.rejectProposal(
        sessionBuilder,
        proposal.id!,
      );
      expect(rejected.status, 'rejected');

      final growthx = await endpoints.site.getSiteByKey(
        sessionBuilder,
        'growthx',
      );
      expect(growthx!.version, 1);
    });
  });
}
