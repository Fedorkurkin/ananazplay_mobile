@echo off
chcp 65001 >nul
set ROOT=%~dp0
set UPSTREAM=https://github.com/kuzia15/SA-MP-2.10.git
set CLONE=%ROOT%upstream

echo === AnanazPlay Android Client Setup ===
echo.

if not exist "%CLONE%" (
    echo Cloning SA-MP 2.10 upstream...
    git clone --depth 1 %UPSTREAM% "%CLONE%"
    if errorlevel 1 (
        echo Git clone failed. Install Git or download ZIP manually:
        echo %UPSTREAM%
        pause
        exit /b 1
    )
) else (
    echo Upstream folder exists: %CLONE%
)

echo.
echo Next steps (on PC with Android Studio + NDK):
echo   1. Open %CLONE% in Android Studio
echo   2. Copy config\settings.ini to game SAMP folder on phone
echo   3. Replace splash in app res with branding\
echo   4. Build release APK
echo.
echo Quick play TODAY: use AnanazPlayLauncherAndroid + Play Store SAMP Mobile
echo.
pause
