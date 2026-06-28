# AnanazPlay Mobile — Architecture

## Goal

Standalone mobile experience (launcher + game client + server) similar in *feel* to
Black Russia / Matryoshka, but connecting to **AnanazPlay** servers using a
SA-MP-derived protocol stack.

## Layers

```
┌─────────────────────────────────────────────────────────┐
│  Launcher (Android APK / iOS IPA)                       │
│  - nick, server list, news, updates                     │
└────────────────────┬────────────────────────────────────┘
                     │ samp:// IP:PORT
┌────────────────────▼────────────────────────────────────┐
│  Game client (native)                                   │
│  Android: libsamp.so + GTA SA Mobile (Phase 1–2)        │
│  iOS: native port (Phase 3+, requires GTA SA iOS)       │
└────────────────────┬────────────────────────────────────┘
                     │ SA-MP 0.3.7 RakNet + RPC
┌────────────────────▼────────────────────────────────────┐
│  AnanazPlay server (OpenMP / 0.3.7)                     │
│  gamemode + ap_mobile.inc (mobile detection & UX)       │
└─────────────────────────────────────────────────────────┘
```

## Phase plan

| Phase | Deliverable | Status |
|-------|-------------|--------|
| 0 | Monorepo, shared config, docs | **Started** |
| 1 | Server `ap_mobile.inc`, branded Android launcher | **Started** |
| 2 | Custom Android client fork (SA-MP 2.10 + AnanazPlay) | Scaffold |
| 3 | iOS launcher IPA (sideload, no App Store) | Scaffold |
| 4 | iOS game client (native C++/Obj-C) | Research |
| 5 | Auth, anti-cheat, CDN updates | Future |

## Legal / assets

- **GTA San Andreas** must be legally owned by the player (Play / App Store).
- We **do not** redistribute Rockstar game files or full client IPAs with GTA bundled.
- Launcher IPA = our code only; game files come from user's purchase.

## Repository layout

```
AnanazPlayMobile/
  docs/           — architecture, roadmap, build guides
  shared/         — server.json, protocol notes
  server/         — patches for C:\SA-MP gamemode
  android/        — custom client + launcher integration
  ios/            — Swift launcher + IPA build docs
```

## Protocol notes (mobile clients)

Standard SA-MP 0.3.7 handshake. Mobile forks often report version strings
containing `Mobile`, `Android`, or custom build tags — server uses
`GetPlayerVersion()` for detection.

Black Russia uses a **different** packet/auth layer; we do **not** target BR
compatibility — we target SA-MP Mobile / CRMP mobile forks.
