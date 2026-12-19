import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Canonical initial content for the two demo websites managed by FounderOS.
class SeedData {
  static const String finedgeKey = 'finedge';
  static const String growthxKey = 'growthx';

  static Map<String, dynamic> finedgeContent() => {
    'siteKey': finedgeKey,
    'brand': {
      'name': 'FinEdge',
      'tagline': 'Modern Financial Advisory & Planning',
      'description':
          'Smart, transparent financial management built for founders and growing businesses.',
    },
    'hero': {
      'heading': 'Make Smarter Financial Decisions.',
      'subtitle':
          'Simplified financial planning, tax strategy, and real-time analytics from a single trusted partner.',
      'primaryCta': 'Explore Services',
      'secondaryCta': 'Get Started',
    },
    'about': {
      'title': 'Trusted Financial Clarity for Growing Teams',
      'description':
          'FinEdge helps startups and SMEs turn complex numbers into confident business decisions.',
      'mission':
          'Make institutional-grade financial guidance accessible to every founder.',
    },
    'services': [
      {
        'id': 'financial-planning',
        'title': 'Financial Planning',
        'description':
            'Structured cash-flow projections and runway planning tailored to your stage.',
      },
      {
        'id': 'investment-consulting',
        'title': 'Investment Consulting',
        'description':
            'Capital allocation guidance to help treasury and surplus funds work harder.',
      },
      {
        'id': 'business-accounting',
        'title': 'Business Accounting',
        'description':
            'Clean monthly books, reconciliations, and audit-ready financial statements.',
      },
      {
        'id': 'tax-planning',
        'title': 'Tax Planning',
        'description':
            'Proactive compliance and tax optimization across GST and corporate filings.',
      },
      {
        'id': 'financial-analysis',
        'title': 'Financial Analysis',
        'description':
            'Unit economics, burn-rate diagnostics, and executive reporting dashboards.',
      },
    ],
    'pricingPlans': [
      {
        'id': 'starter',
        'name': 'Starter',
        'price': 499,
        'currency': 'INR',
        'billingCycle': 'month',
        'features': [
          'Monthly expense summary',
          'Basic tax checklist',
          'Email advisory support',
        ],
      },
      {
        'id': 'professional',
        'name': 'Professional',
        'price': 999,
        'currency': 'INR',
        'billingCycle': 'month',
        'featured': true,
        'features': [
          'Full financial planning & cash-flow model',
          'Quarterly tax optimization',
          'Dedicated finance advisor',
          'Priority FounderOS alerts',
        ],
      },
      {
        'id': 'enterprise',
        'name': 'Enterprise',
        'price': 1999,
        'currency': 'INR',
        'billingCycle': 'month',
        'features': [
          'Fractional CFO review calls',
          'Custom board & investor reporting',
          'Multi-entity accounting support',
          '24/7 compliance desk',
        ],
      },
    ],
    'announcements': [
      {
        'id': 'welcome-finedge',
        'title': 'Connected Live to FounderOS',
        'body':
            'Pricing, promos, and contact details on this site sync directly from FounderOS.',
        'tag': 'Live Sync',
        'createdAt': '2026-12-19T00:00:00Z',
      },
    ],
    'promoBannerUrl': null,
    'contact': {
      'email': 'hello@finedge.in',
      'phone': '+91 98765 43210',
      'address': 'HITEC City, Hyderabad, India',
    },
  };

  static Map<String, dynamic> growthxContent() => {
    'siteKey': growthxKey,
    'brand': {
      'name': 'GrowthX',
      'tagline': 'Performance & Brand Marketing Agency',
      'description':
          'Full-funnel campaigns, bold creative, and measurable growth for ambitious startups.',
    },
    'hero': {
      'heading': 'Grow Your Brand. Reach Your Audience.',
      'subtitle':
          'Data-backed social, SEO, paid ads, and creative storytelling designed to convert attention into revenue.',
      'primaryCta': 'Explore Our Services',
      'secondaryCta': 'Book a Strategy Call',
    },
    'about': {
      'title': 'Creative Strategy Meets Measurable Growth',
      'description':
          'GrowthX partners with founders to launch high-impact campaigns without wasting ad spend.',
      'mission':
          'Turn every marketing rupee into compounding brand trust and customer acquisition.',
    },
    'services': [
      {
        'id': 'social-media',
        'title': 'Social Media Marketing',
        'description':
            'Consistent brand voice, short-form reels, and community growth systems.',
      },
      {
        'id': 'seo',
        'title': 'Search Engine Optimization',
        'description':
            'Technical SEO, content clusters, and organic acquisition engines.',
      },
      {
        'id': 'paid-ads',
        'title': 'Paid Advertising',
        'description':
            'High-ROAS Meta, Google, and LinkedIn acquisition campaigns.',
      },
      {
        'id': 'content-marketing',
        'title': 'Content Marketing',
        'description':
            'Thought leadership, landing pages, and launch storytelling.',
      },
      {
        'id': 'brand-strategy',
        'title': 'Brand Strategy',
        'description':
            'Positioning, visual identity direction, and messaging playbooks.',
      },
      {
        'id': 'web-dev',
        'title': 'Website Development',
        'description':
            'Fast, conversion-focused landing pages and campaign microsites.',
      },
    ],
    'pricingPlans': [
      {
        'id': 'basic',
        'name': 'Basic',
        'price': 4999,
        'currency': 'INR',
        'billingCycle': 'month',
        'features': [
          '12 social posts per month',
          'Basic keyword audit',
          'Monthly performance report',
        ],
      },
      {
        'id': 'growth',
        'name': 'Growth',
        'price': 9999,
        'currency': 'INR',
        'billingCycle': 'month',
        'featured': true,
        'features': [
          '24 social posts + 4 reels/month',
          'Paid ads management (Meta & Google)',
          'SEO optimization & blog sprints',
          'Bi-weekly growth reviews',
        ],
      },
      {
        'id': 'premium',
        'name': 'Premium',
        'price': 19999,
        'currency': 'INR',
        'billingCycle': 'month',
        'features': [
          'Full-stack creative & video studio',
          'Omnichannel paid acquisition',
          'Dedicated growth strategist',
          'Conversion rate experimentation',
        ],
      },
    ],
    'announcements': [
      {
        'id': 'welcome-growthx',
        'title': 'Q4 Growth Sprint Open',
        'body':
            'Book a campaign slot directly through our FounderOS-synced website.',
        'tag': 'Campaign',
        'createdAt': '2026-12-19T00:00:00Z',
      },
    ],
    'portfolio': [
      {
        'id': 'demo-case-1',
        'client': 'FinEdge (Demo Case Study)',
        'result': '3.2x qualified leads in 60 days',
        'category': 'Paid Ads & Funnel',
      },
      {
        'id': 'demo-case-2',
        'client': 'PulseKart (Demo Case Study)',
        'result': '48% lower CAC during festive launch',
        'category': 'Social & Creative',
      },
    ],
    'promoBannerUrl': null,
    'contact': {
      'email': 'hello@growthx.in',
      'phone': '+91 98765 43210',
      'address': 'HITEC City, Hyderabad, India',
    },
  };

  /// Idempotently seeds FinEdge and GrowthX if they do not exist yet.
  static Future<void> ensureSeeded(Session session) async {
    final now = DateTime.now().toUtc();
    final defaults = <Site>[
      Site(
        siteKey: finedgeKey,
        name: 'FinEdge',
        category: 'finance',
        contentJson: jsonEncode(finedgeContent()),
        version: 1,
        updatedAt: now,
      ),
      Site(
        siteKey: growthxKey,
        name: 'GrowthX',
        category: 'marketing',
        contentJson: jsonEncode(growthxContent()),
        version: 1,
        updatedAt: now,
      ),
    ];

    for (final site in defaults) {
      final existing = await Site.db.findFirstRow(
        session,
        where: (t) => t.siteKey.equals(site.siteKey),
      );
      if (existing == null) {
        final inserted = await Site.db.insertRow(session, site);
        await SiteSyncLog.db.insertRow(
          session,
          SiteSyncLog(
            siteKey: inserted.siteKey,
            action: 'seed',
            status: 'synced',
            previousVersion: 0,
            appliedVersion: 1,
            previousContentJson: inserted.contentJson,
            newContentJson: inserted.contentJson,
            diffSummary: 'Initial seed snapshot for ${inserted.name}',
            syncedAt: now,
          ),
        );
      }
    }
  }
}
