# FounderOS — Backend API Contract

This document defines the exact integration contract between the **FounderOS Serverpod (Dart) Backend** and:
1. **Flutter Mobile App** (`founderos_client` RPC + Streams on port **`8080`**)
2. **FinEdge & GrowthX Websites** (Public REST + SSE + Media on port **`8082`** with CORS enabled)

---

## 1. Local Ports & Base URLs

| Service | Local URL | Purpose |
| :--- | :--- | :--- |
| Serverpod API Server (RPC + Streams) | `http://localhost:8080/` | Flutter mobile app (`founderos_client`) |
| Serverpod Web Server (REST + SSE + Media) | `http://localhost:8082/` | FinEdge & GrowthX websites |
| Serverpod Insights | `http://localhost:8081/` | Local diagnostics |
| Embedded PostgreSQL | `localhost:8090` | Managed automatically by Serverpod (no Docker needed) |

> **Real Android phone note:** Replace `localhost` with your laptop's LAN IP (e.g. `http://192.168.1.x:8080/`), or run `adb reverse tcp:8080 tcp:8080` and `adb reverse tcp:8082 tcp:8082` while connected over USB.

---

## 2. Website Integration (FinEdge & GrowthX)

All `/api/*` routes return **CORS headers** (`Access-Control-Allow-Origin: *`) and `Cache-Control: no-store`.

### Endpoints

| Method & Path | Description |
| :--- | :--- |
| `GET /api/health` | Health check returning connected site keys and versions |
| `GET /api/sites` | List all connected sites (`finedge`, `growthx`) and versions |
| `GET /api/sites/:siteKey` | Full dynamic JSON content for `finedge` or `growthx` |
| `GET /api/sites/:siteKey/history` | Recent sync log & rollback history (newest first) |
| `GET /api/sites/:siteKey/stream` | **SSE stream** pushing `site-update` events in real time |
| `GET /api/media/:id` | Serves camera-uploaded promo banners from Serverpod storage |

### `GET /api/sites/finedge` Response Shape

```json
{
  "siteKey": "finedge",
  "name": "FinEdge",
  "category": "finance",
  "version": 1,
  "updatedAt": "2026-12-19T07:50:00.000Z",
  "content": {
    "siteKey": "finedge",
    "brand": { "name": "FinEdge", "tagline": "...", "description": "..." },
    "hero": {
      "heading": "Make Smarter Financial Decisions.",
      "subtitle": "...",
      "primaryCta": "Explore Services",
      "secondaryCta": "Get Started"
    },
    "about": { "title": "...", "description": "...", "mission": "..." },
    "services": [
      { "id": "financial-planning", "title": "Financial Planning", "description": "..." }
    ],
    "pricingPlans": [
      { "id": "starter", "name": "Starter", "price": 499, "currency": "INR", "billingCycle": "month", "features": ["..."] },
      { "id": "professional", "name": "Professional", "price": 999, "currency": "INR", "billingCycle": "month", "featured": true, "features": ["..."] },
      { "id": "enterprise", "name": "Enterprise", "price": 1999, "currency": "INR", "billingCycle": "month", "features": ["..."] }
    ],
    "announcements": [
      { "id": "...", "title": "...", "body": "...", "tag": "Live Sync", "imageUrl": "optional", "createdAt": "..." }
    ],
    "promoBannerUrl": null,
    "contact": {
      "email": "hello@finedge.in",
      "phone": "+91 98765 43210",
      "address": "HITEC City, Hyderabad, India"
    }
  }
}
```

`growthx` follows the **exact same schema** with `pricingPlans` IDs `basic` (₹4,999), `growth` (₹9,999), `premium` (₹19,999), plus an optional `portfolio` array.

### Drop-in React/JS Live Sync Hook (Recommended)

```js
const API_BASE = "http://localhost:8082"; // Replace with deployed URL later

export function subscribeToSite(siteKey, onData) {
  const fetchContent = async () => {
    const res = await fetch(`${API_BASE}/api/sites/${siteKey}`);
    if (res.ok) onData(await res.json());
  };

  // 1. Initial load
  fetchContent();

  // 2. Real-time Server-Sent Events (instant update when approved/rolled back!)
  const es = new EventSource(`${API_BASE}/api/sites/${siteKey}/stream`);
  es.addEventListener("site-update", () => fetchContent());

  // 3. Lightweight polling backup (if proxy drops SSE)
  const timer = setInterval(fetchContent, 10000);

  return () => {
    es.close();
    clearInterval(timer);
  };
}
```

---

## 3. Flutter Mobile App Integration (`founderos_client`)

Add `founderos_client` to your Flutter app:

```yaml
dependencies:
  founderos_client:
    path: ../founderos/founderos_client
```

> **Workspace note:** `founderos_client/pubspec.yaml` includes `resolution: workspace` because it lives inside the `founderos` Dart workspace. If your Flutter app is in a **separate standalone repo**, either:
> - Place your Flutter project folder inside `founderos/` and list it in `founderos/pubspec.yaml` `workspace:`, **or**
> - Copy `founderos_client/` into your Flutter repo and remove the `resolution: workspace` line from its `pubspec.yaml`.

> **Media URL host note:** In local dev, `MediaAsset.publicUrl` uses `webServer.publicHost` from `founderos_server/config/development.yaml` (`http://localhost:8082/api/media/<id>`). On a real phone over USB use `adb reverse tcp:8080 tcp:8080` and `adb reverse tcp:8082 tcp:8082`. Over Wi-Fi without USB, set `publicHost` to your laptop's LAN IP (or deploy to Serverpod Cloud).

### Initialize Client

```dart
final client = Client('http://localhost:8080/');
```

### Core Flows

#### A. Upload Camera Poster / Document (Serverpod File Storage)
```dart
final asset = await client.media.uploadBytes(
  fileName: 'promo.jpg',
  contentType: 'image/jpeg',
  bytes: ByteData.sublistView(jpegBytes),
  ocrText: extractedMlKitText,
);
// asset.id -> pass to proposeChange
// asset.publicUrl -> http://localhost:8082/api/media/<id>
```

For large files, you can also use `client.media.createUploadTicket(fileName: ...)` + `FileUploader` + `client.media.verifyAndSaveUpload(...)`.

#### B. Create AI Change Proposal (Voice, Camera, or Combined)
```dart
final proposal = await client.proposal.proposeChange(
  sourceType: 'combined', // 'voice' | 'camera' | 'combined'
  voiceTranscript: 'Add this promotion to all websites',
  ocrText: extractedMlKitText, // optional if already attached on MediaAsset
  mediaAssetId: asset.id,       // optional
);
```

Decode `proposal.diffJson` to render the Before / After preview:
```dart
final diffs = (jsonDecode(proposal.diffJson) as List)
    .map((e) => FieldDiff.fromJson(e as Map<String, dynamic>))
    .toList();
// Each diff has: siteKey, path, label, oldValue, newValue
```

#### C. Approve & Publish (or Select Specific Sites)
```dart
final results = await client.proposal.approveProposal(
  proposal.id!,
  selectedSiteKeys: ['finedge', 'growthx'], // optional; defaults to all affected
);
// Each SyncResult has: siteKey, status ('synced'|'failed'), appliedVersion, message
```

To discard without changing any website:
```dart
await client.proposal.rejectProposal(proposal.id!);
```

#### D. Version History & 1-Tap Rollback
```dart
final sites = await client.site.getSites();
final history = await client.site.getSyncHistory(siteKey: 'finedge');
final rollback = await client.site.rollbackSite('finedge'); // or targetVersion: 1
```

#### E. Real-Time Dashboard Stream
```dart
final subscription = client.site.watchSiteUpdates().listen((event) {
  print('${event.siteKey} updated to v${event.version} (${event.action})');
});
```

---

## 4. Optional Gemini API Key

The AI Orchestrator automatically uses **Gemini (`gemini-2.0-flash`)** when a key is provided via either:
- `GEMINI_API_KEY` environment variable, or
- `geminiApiKey` under `shared:` / `development:` in `founderos_server/config/passwords.yaml`.

If no key is set (or if Gemini is unreachable), the backend automatically falls back to a built-in deterministic parser covering:
- Pricing updates (`starter`, `professional`, `enterprise`, `basic`, `growth`, `premium`)
- Shared contact updates (`email`, `phone`, `address`)
- Hero heading updates
- Camera poster + OCR promotional announcements across one or both websites
