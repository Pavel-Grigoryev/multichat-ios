# MultiChat

Нативное приложение для управления несколькими аккаунтами мессенджера на iPhone и iPad. При запуске открывается пустой список аккаунтов. Кнопка «Добавить аккаунт» ведёт к инструкции по подключению. Авторизации, веб-клиента и обмена сообщениями пока нет.

## Запуск

Потребуются macOS, Xcode 16 или новее (Swift 6, синхронизируемые папки) и совместимый iOS Simulator. Минимальная версия приложения — iOS 17.0 или iPadOS 17.0. Сторонних пакетов нет.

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

`MultiChatTests` проверяет разделение локальных каталогов. `MultiChatUITests` проверяет пустой список, переход к подключению и возврат в обеих ориентациях. Повторите проверку на iPhone и iPad. Для проверки минимальной версии нужны устройства или симуляторы с ОС 17.0: запуск на более новой ОС её не заменяет.

## Структура

Исходники находятся в `MultiChat/`. Тесты, `docs/` и проект Xcode находятся рядом с ним в корне репозитория. Swift Package Manager используется средствами Xcode; отдельный `Package.swift` для приложения не нужен.

- [Требования](docs/tasks/whatsapp-multiaccount/prd.md)
- [Архитектура и внедрение зависимостей](docs/tasks/whatsapp-multiaccount/plan.md#архитектура)
- [План реализации](docs/tasks/whatsapp-multiaccount/plan.md)
- [Критерии приёмки](docs/tasks/whatsapp-multiaccount/prd.md#критерии-готовности)
- [Ограничения WebKit и интеграции с WhatsApp](docs/tasks/whatsapp-multiaccount/research.md)
- [Правила для агентов](AGENTS.md)
