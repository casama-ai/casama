# Внести вклад в Casama

Casama — проект с открытым исходным кодом, и мы рады сообщениям об ошибках, исправлениям документации, тестам и новым функциям. На этой странице вы настроите машину для разработки, узнаете, как запускать проверки, и как изменение попадает в проект. Карту кода смотрите в разделе [Как устроена Casama](/develop/architecture) — начните с него.

- Нашли ошибку? [Создайте issue](https://github.com/casama-ai/casama/issues/new/choose) и опишите шаги для её воспроизведения.
- Планируете крупное изменение? Сначала начните [обсуждение](https://github.com/casama-ai/casama/discussions), чтобы договориться о подходе до того, как вы его напишете.
- Нашли уязвимость? Не создавайте issue. Следуйте инструкциям в [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Хотите начать с чего-нибудь небольшого? Найдите задачу с меткой [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) и напишите, что берёте её.

## Что находится в репозитории

[`casama-ai/casama`](https://github.com/casama-ai/casama) содержит открытые части Casama: приложения (`client/`, включая приложения для Apple Watch и Wear OS), расширение для браузера (`apps/extension`), `computerd`, CLI и SDK (`dart/`, `packages/client`), MCP-сервер и проверку плагинов, схемы API (`packages/contracts`), правила безопасности (`packages/safety`), образ компьютера бота и сетевую защиту (`infra/`), набор для разработки на Casama и эту документацию. В [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) перечислены все папки.

Casama Engine (API, воркер, агент и база данных, на которых работает Casama Cloud) не является открытым исходным кодом и не входит в репозиторий, поэтому изменения в нём нельзя отправить как pull request. Расскажите, что вам нужно, в issue. Приложения и CLI работают с Casama Cloud.

## Что понадобится

| Инструмент    | Версия                                  | Для чего                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 или новее (см. `.nvmrc`)               | Пакеты TypeScript и расширение  |
| pnpm    | 12 (`packageManager` в `package.json`)  | Зависимости JavaScript                    |
| Dart    | 3 (stable)                               | CLI, SDK и `computerd`              |
| Flutter | 3.50                                     | Приложения                                   |

На macOS: `brew install node pnpm`, затем установите Flutter. На Ubuntu и Debian: `npm install -g pnpm@12` (или `corepack enable`), затем Flutter. Для приложения под Linux также установите пакеты для сборки:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` необязателен: без него у демонстрации экрана из приложения для Linux не будет системного звука.

Затем клонируйте репозиторий и установите зависимости JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Запуск приложения

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Если хотите, вместо `macos` используйте `-d linux`, `-d chrome`, симулятор iOS или эмулятор Android. Всё остальное приложение получает из API, поэтому адрес API — единственная настройка. Войдите в свой аккаунт Casama. Официальные сборки для магазинов делает Stackwares.

### Карточки карт

Карты, которые боты рисуют в чате, загружают тайлы из одного из четырёх источников в таком порядке: Google Map Tiles, MapTiler, HERE, затем OpenStreetMap. Источник без ключа пропускается. Если какой-то из них отказывает (отказ, ограничение частоты, нет сети), все следующие карты в этом сеансе приложения переходят к следующему источнику.

Передайте ключи при сборке приложения через `--dart-define` или файл, указанный в `--dart-define-from-file`:

| Параметр | Источник |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Без ключей карты используют публичные тайлы OpenStreetMap. Задайте дневную квоту для ключа Google, чтобы лишний трафик получал отказ, который переходит к следующему источнику, а не списание денег. У HERE есть оповещения, но нет жёсткого лимита расходов, поэтому оставьте его ключ пустым, если не следите за использованием.

## Запуск CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Все команды описаны в разделе [CLI](/develop/cli).

## Запуск документации

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Запуск проверок

Перед отправкой запустите то, что относится к вашему изменению. CI репозитория запускает всё это для каждого pull request.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Для одного пакета укажите его имя: `pnpm --filter @casama/safety test`. Для одного файла тестов приложения: `(cd client && flutter test test/<file>_test.dart)`.

- **Ни один тест не обращается к настоящей модели или к Casama Cloud.** Тесты приложения работают с поддельным бэкендом, а сквозные тесты CLI пропускаются, если `CASAMA_E2E_API` не указывает на сервер.
- **В Windows первый `flutter test` занимает несколько минут.** Нативные хуки сборки Flutter (sqlite3, flutter_soloud, cnativeapi и другие) пересобираются при каждом изменении `PATH`, поэтому переключение между PowerShell, Git Bash и другим терминалом один раз обходится примерно в 2,5 минуты. Кроме того, первая компиляция висит на «loading» 2–3 минуты, пока Windows Defender сканирует кэш пакетов. После этого файл тестов выполняется около 15 секунд. Чтобы ускорить, запускайте тесты из одного вида оболочки и добавьте исключения Defender (от имени администратора) для папки репозитория, `%LOCALAPPDATA%\Pub\Cache` и Flutter SDK, либо разместите их на Dev Drive.
- **Сборки Android в Windows:** JDK, SDK, эмуляторы и инструменты выпуска настраиваются так, как описано в [Сборки Android в Windows](./android-windows.md).

## Правила для каждого изменения

1. **Только открытые папки.** Меняйте папки, перечисленные в `LICENSING.md`. Корневые `package.json`, `pnpm-workspace.yaml`, `pnpm-lock.yaml` и другие корневые файлы конфигурации записываются синхронизацией; если для вашего изменения нужно поправить один из них, скажите об этом в pull request.
2. **Сначала контракты.** Меняйте маршруты и схемы в `packages/contracts`, запускайте `pnpm gen` и фиксируйте то, что он записал. Никогда не правьте сгенерированный клиент Dart (`dart/casama_api`) вручную.
3. **Никаких секретов** в коде, журналах, фикстурах и выводе тестов.
4. **Тесты к каждому изменению.** Если тест падает, исправьте причину; не пропускайте тест.
5. **Текст в приложении** добавляется в `client/lib/l10n/app_en.arb`.
6. **Новые зависимости** — в их последней совместимой версии и с лицензией, совместимой с лицензией папки. Обновления выносите в отдельный коммит.
7. **Документация меняется вместе с поведением**, которое она описывает. Документация для пользователей находится в `docs-site/`.
8. **Форматируйте только то, что меняете.** Запускайте `npx biome check --write <files>` для изменённого TypeScript и `dart format <files>` для созданных вами файлов Dart. Существующий код приложения не соответствует ширине `dart format`, поэтому существующие файлы Dart правьте вручную. Не переформатируйте целые папки.

## Отправка изменения

1. Сделайте форк репозитория и создайте ветку от `main`.
2. Вносите изменения небольшими целенаправленными коммитами и с тестами.
3. Подписывайте каждый коммит:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Это добавляет строку `Signed-off-by`, которая удостоверяет [Developer Certificate of Origin](https://developercertificate.org/): вы написали изменение сами или имеете право его отправить.
4. Откройте pull request в `casama-ai/casama` и заполните шаблон: что изменилось, почему и как вы это проверили.
5. Подпишите разовое [Лицензионное соглашение с контрибьютором](https://github.com/casama-ai/casama/blob/main/CLA.md), оставив комментарий к своему первому pull request: «I have read the Casama CLA (CLA.md) and I agree to it.»

Мейнтейнер проверит его, обычно в течение нескольких дней. Небольшие pull request проверяются быстрее всего.

**Что происходит, когда мы принимаем изменение:** публичный репозиторий — это копия закрытого репозитория Casama, которая обновляется одним коммитом синхронизации за раз. Мейнтейнер копирует ваш pull request в закрытый репозиторий, указывая вас соавтором, и запускает там все проверки. Затем ваше изменение попадает в следующий коммит синхронизации, а мы закрываем ваш pull request со ссылкой на этот коммит. Поэтому pull request выглядит закрытым, а не принятым, но изменение и упоминание вашего авторства оказываются в репозитории.

## Лицензии

Приложения, `computerd` и правила безопасности (правила о том, когда бот должен сначала спросить, что ему никогда нельзя делать на сайтах, кто что может делать в рабочем пространстве, тихие часы и как скрываются секреты), образ компьютера бота и сетевая защита распространяются под AGPL-3.0. SDK, CLI, MCP-сервер, набор для плагинов, примеры и эта документация — под Apache-2.0, поэтому то, что вы создаёте на Casama, может использовать любую лицензию. Casama Cloud работает на Casama Engine, который не является открытым исходным кодом. Ваш вклад публикуется под лицензией той папки, которую вы меняете, и для каждого вклада нужно разовое [Лицензионное соглашение с контрибьютором](https://github.com/casama-ai/casama/blob/main/CLA.md). Подробности — в [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md), а использование названия Casama в форках описано в [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md).
