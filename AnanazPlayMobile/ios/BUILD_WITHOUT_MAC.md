# Сборка IPA без Mac (GitHub Actions)
# ==================================
#
# Нужно:
#   1. Аккаунт GitHub (бесплатный)
#   2. Apple ID (бесплатный — для подписи на 7 дней)
#
# Шаги:
#
# 1) Залей папку AnanazPlayMobile на GitHub (приватный репозиторий — ок)
#
# 2) GitHub → Settings → Secrets → Actions → New secret:
#      APPLE_ID          = твой email Apple ID
#      APPLE_APP_PASSWORD = пароль приложения (appleid.apple.com → Безопасность)
#      TEAM_ID           = опционально, если есть Developer аккаунт
#
# 3) Actions → "Build iOS IPA" → Run workflow
#
# 4) Скачай артефакт AnanazPlay-IPA.zip
#
# 5) На Windows установи Sideloadly или AltServer:
#      https://sideloadly.io
#    Подключи iPhone USB → залей IPA → введи Apple ID
#
# Без Apple ID: workflow соберёт .app, но на iPhone не установится.
#
# --- Альтернатива без IPA вообще ---
# PWA лаунчер (уже есть):
#   C:\SA-MP\launcher\AnanazPlayLauncherIOS\serve_ios.bat
#   iPhone Safari → http://IP_ПК:8766 → На экран «Домой»
