# FounderOS Backend (Serverpod · Dart)

Centralized **Dart / Serverpod 4.2.0** backend powering **FounderOS** — turning smartphone **Camera (ML Kit OCR)** and **Microphone (Voice)** inputs into AI-proposed, founder-approved live updates synchronized across **FinEdge** (finance website) and **GrowthX** (marketing website).

## What’s Included

- **Embedded PostgreSQL database** (no Docker needed for local dev/testing)
- **Serverpod File Storage** (`public` bucket with local `DatabaseCloudStorage` fallback) for camera-captured posters/banners served at `/api/media/:id`
- **AI Change Orchestrator** (`lib/src/proposals/ai_orchestrator.dart`) using Gemini (`gemini-2.0-flash`) when `geminiApiKey` / `GEMINI_API_KEY` is configured, with a built-in deterministic fallback parser for offline demos
- **Approval & Transactional Sync Engine** (`lib/src/proposals/sync_service.dart`) with per-site sync status, full JSON audit snapshots, and 1-tap rollback
- **Real-Time Live Updates**:
  - Serverpod RPC stream (`site.watchSiteUpdates`) for the Flutter mobile app
  - Server-Sent Events (`/api/sites/:siteKey/stream`) for FinEdge & GrowthX websites
- **CORS-enabled REST API** (`/api/health`, `/api/sites`, `/api/sites/:siteKey`, `/api/sites/:siteKey/history`, `/api/media/:id`)
- **Automatic Idempotent Seeding** of `finedge` (Starter ₹499 / Professional ₹999 / Enterprise ₹1,999) and `growthx` (Basic ₹4,999 / Growth ₹9,999 / Premium ₹19,999)

See [API_CONTRACT.md](./API_CONTRACT.md) for teammate integration guides (Flutter & Web).

## Local Commands

From `founderos_server/`:

```powershell
# Start full dev stack (embedded Postgres + hot reload)
serverpod runner start

# Regenerate client & server code after changing .spy.yaml or endpoints
serverpod generate

# Create database migration after table changes
serverpod create-migration

# Run tests (embedded Postgres, no Docker needed)
dart test
```

## Project Layout

```text
founderos/
├── API_CONTRACT.md                  # Integration contract for Flutter & Website teammates
├── founderos_client/                # Generated Dart client consumed by the Flutter app
└── founderos_server/
    ├── lib/
    │   ├── server.dart              # Route registration, cloud storage, startup seeding
    │   └── src/
    │       ├── sites/               # Site model, seed data, content patcher, event hub, SiteEndpoint
    │       ├── media/               # MediaAsset model, upload ticket, MediaEndpoint
    │       ├── proposals/           # Proposal/SyncLog models, AI orchestrator, SyncService, ProposalEndpoint
    │       └── web/routes/          # CORS REST, SSE stream, and media serving routes
    └── test/
        ├── content_patcher_test.dart
        └── integration/founderos_flow_test.dart
```
