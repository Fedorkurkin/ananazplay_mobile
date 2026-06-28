# AnanazPlay Mobile

## Нет Mac?

| Цель | Решение |
|------|---------|
| **Играть с телефона** | **Android** — `launcher\AnanazPlayLauncherAndroid\build_apk.bat` |
| **Лаунчер на iPhone** | **PWA** — `launcher\AnanazPlayLauncherIOS\serve_ios.bat` → Safari → «На экран Домой» |
| **IPA без Mac** | GitHub Actions — см. `ios/BUILD_WITHOUT_MAC.md` |
| **IPA на iPhone** | Sideloadly (Windows) + Apple ID |

Подробно: `ios/BUILD_WITHOUT_MAC.md`


| Platform | Path | Status |
|----------|------|--------|
| Docs | `docs/ARCHITECTURE.md` | Ready |
| Server | `include/ananazplay_src/ap_mobile.inc` | Ready |
| Android game | `android/` + existing launcher | Phase 2 |
| iOS IPA launcher | `ios/AnanazPlay/` | Phase 3 scaffold |

## Build server

```
AnanazPlayMobile\server\build_mobile_server.bat
```

Restart `samp-server.exe`.

## Play on Android today

```
launcher\AnanazPlayLauncherAndroid\build_apk.bat
```

## iOS IPA

Requires Mac — see `ios/BUILD_IPA.md`.

**We do not ship GTA files inside IPA.**

## Structure

```
AnanazPlayMobile/
  docs/
  shared/server.json
  server/
  android/
  ios/
```

Parent server: `C:\SA-MP\`
