# AnanazPlay Android Client (Phase 2)

Custom **SA-MP Mobile 2.10** fork with AnanazPlay branding and default server.

## Quick path (play today)

Use existing launcher — no fork required:

```
C:\SA-MP\launcher\AnanazPlayLauncherAndroid\build_apk.bat
```

Install **SAMP Mobile** from Google Play + **GTA SA Mobile**.

## Custom client path (this folder)

1. Run `setup_upstream.bat` (clones SA-MP 2.10)
2. Apply branding from `branding/`
3. Copy `config/settings.ini` to device:
   `Android/data/com.rockstargames.gtasa/files/SAMP/settings.ini`
4. Build APK in Android Studio (see upstream README)

## settings.ini

Preconfigured server list points to AnanazPlay. Change `host` to your
public IP before release.

## Requirements

- Android Studio + NDK
- JDK 17
- Legally owned GTA San Andreas on device
- ~2 GB free space
