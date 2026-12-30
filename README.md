# MultiChat

Нативное приложение для управления несколькими аккаунтами мессенджера на iPhone и iPad. Сейчас это инфраструктурный проект: при запуске отображается только название **MultiChat**. Авторизации, веб-клиента и обмена сообщениями нет.

## Запуск

Потребуются macOS, Xcode 16 или новее (Swift 6, синхронизируемые папки) и совместимый iOS Simulator. Минимальная версия приложения — iOS/iPadOS 16.0. Сторонних пакетов нет.

1. Из корня `multichat-ios` выполните `open MultiChat.xcodeproj`.
2. Выберите схему `MultiChat` и симулятор iPhone или iPad.
3. Нажмите **⌘R**. Для запуска обоих тестовых таргетов нажмите **⌘U**.

Для Simulator команда разработчика не требуется. `com.example.MultiChat` — идентификатор для разработки. Перед распространением потребуются собственный идентификатор, подпись и иконка приложения.

## Проверка из терминала

```bash
xcodebuild -list -project MultiChat.xcodeproj
xcodebuild -project MultiChat.xcodeproj -scheme MultiChat \
  -configuration Debug -destination 'generic/platform=iOS Simulator' build

xcrun simctl list devices available
```

Подставьте UUID доступного симулятора вместо `UDID` и выполните:

```bash
xcodebuild -project MultiChat.xcodeproj -scheme MultiChat \
  -destination 'platform=iOS Simulator,id=UDID' -parallel-testing-enabled NO test
```

`MultiChatTests` проверяет разделение локальных каталогов. `MultiChatUITests` запускает приложение и проверяет заголовок. В Xcode 27.2 библиотеки XCTest для Simulator собраны с минимумом 17.0: при сборке тестовых таргетов с минимумом 16.0 возможны предупреждения линковщика. Для проверки на самой iOS 16 нужна совместимая версия Xcode и соответствующая среда выполнения.

## Структура

Исходники находятся в `MultiChat/`. Тесты, `docs/` и проект Xcode находятся рядом с ним в корне репозитория. Swift Package Manager используется средствами Xcode; отдельный `Package.swift` для приложения не нужен.

- [Требования](docs/REQUIREMENTS.md)
- [Архитектура и внедрение зависимостей](docs/ARCHITECTURE.md)
- [План реализации](docs/IMPLEMENTATION_PLAN.md)
- [Критерии приёмки](docs/ACCEPTANCE_CRITERIA.md)
- [Риски WebKit, iOS 16 и WhatsApp](docs/TECHNICAL_RISKS.md)
- [Правила для агентов](AGENTS.md)
