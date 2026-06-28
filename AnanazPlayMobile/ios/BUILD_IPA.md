# AnanazPlay iOS Launcher — сборка IPA (без App Store)

## Что это

**Лаунчер v0.1** — ник, адрес сервера, `samp://` ссылка.  
**Игра внутри IPA пока не включена** — нужен Phase 4 (native client + GTA SA iOS у пользователя).

## Требования

- Mac с Xcode 15+ (обязательно для IPA)
- Apple ID (бесплатный — подпись на 7 дней через AltStore)
- или платный Developer ($99/год — подпись на 1 год)

## Шаги (Mac)

1. Скопируй папку `ios/AnanazPlay` на Mac
2. Скопируй `shared/server.json` в `AnanazPlay/server.json` (в bundle target)
3. Xcode → File → New → Project → iOS App → SwiftUI
4. Замени сгенерированные файлы на наши `.swift` + `Info.plist`
5. Signing & Capabilities → Team = твой Apple ID
6. Product → Archive → Distribute → **Ad Hoc** или **Development**
7. Получишь `.ipa`

## Windows (без Mac)

- **Sideloadly** + Apple ID: укажи `.ipa` после сборки на Mac / CI
- **GitHub Actions** с macos-latest — см. `.github/workflows/ios.yml` (добавить позже)

## AltStore (iPhone)

1. Установи AltServer на PC/Mac
2. Установи AltStore на iPhone
3. Sideload IPA лаунчера
4. Переподписывай каждые 7 дней (бесплатный Apple ID)

## Следующий этап (игра в IPA)

1. Порт libsamp на iOS (C++/Objective-C++)
2. Интеграция с купленной GTA SA iOS (без redistribution)
3. Объединение с этим лаунчером в один бинарник

Это отдельный проект на месяцы — см. `docs/ROADMAP.md`.
