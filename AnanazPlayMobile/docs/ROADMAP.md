# Roadmap — AnanazPlay Mobile

## Month 1 (foundation) — YOU ARE HERE

- [x] Monorepo `C:\SA-MP\AnanazPlayMobile`
- [x] Server module `ap_mobile.inc`
- [x] Shared `server.json`
- [x] Android client scaffold + settings template
- [x] iOS Swift launcher source + IPA build guide
- [ ] Test Android end-to-end on real device
- [ ] Custom branded APK (fork SA-MP 2.10)

## Month 2 (Android client)

- Fork [SA-MP 2.10 arm64](https://github.com/kuzia15/SA-MP-2.10)
- AnanazPlay splash, default server, Russian UI
- MonetLoader / settings preconfigured
- OTA update check from `ananazplay.ru/mobile/version.json`

## Month 3 (iOS launcher IPA)

- Xcode project signed with free Apple ID (AltStore / Sideloadly)
- Server browser, nick, news
- Deep link when iOS game client exists

## Month 4+ (iOS game client — major)

- Requires Mac + GTA SA iOS + reverse engineering budget
- Port libsamp to iOS OR contract native team
- **Not** achievable by bundling a random IPA from the internet

## Server-side (ongoing)

- Mobile-optimized dialogs (shorter text)
- Touch-friendly job markers
- Reduced TextDraw count for weak phones
- Optional mobile-only spawn (LS center)
