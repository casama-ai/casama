# CLI

`casama` — это клиент Casama для командной строки. Он работает с любым сервером Casama: вход, управление рабочими пространствами и людьми в них, ключами моделей и ботами, чат с ботом и наблюдение за его работой, чтение и управление разговорами, одобрениями, сценариями, задачами, отслеживаниями, памятью, навыками, плагинами, приложениями, секретами, знаниями, каналами, проектами, библиотекой и оплатой, доступ к компьютеру бота, перенос сценариев и навыков в виде файлов и запуск собственного сервера. Любая команда может выводить JSON для скриптов.

## Установка

### Homebrew (macOS и Linux)

```sh
brew install stackwares/tap/casama
```

### Готовые бинарные файлы

В каждом релизе CLI на [GitHub](https://github.com/casama-ai/casama-releases/releases) (с тегом `cli-v<version>`) есть собственный бинарный файл для каждой платформы, рядом с которым лежит файл с контрольной суммой SHA-256:

| Платформа | Файл |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

Бинарный файл самодостаточен: среда выполнения Dart не нужна.

### Из исходного кода

С [Dart SDK](https://dart.dev/get-dart) версии 3.13 или новее и клоном репозитория:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Подключение и вход

CLI работает с Casama Cloud (`https://api.casama.ai`), пока вы не укажете другой адрес. Для собственного сервера один раз сохраните его адрес, а затем войдите:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` запрашивает пароль (или читает `CASAMA_PASSWORD`). Если в аккаунте включён двухэтапный вход, он запрашивает код из приложения-аутентификатора (или принимает `--code` либо `CASAMA_2FA_CODE`). С `--magic-link` вместо пароля он отправляет на почту одноразовый код и просит ввести его. В скрипте вход по коду выполняется за два запуска: `casama login -e <email> --magic-link </dev/null` отправляет письмо и останавливается (на вход не пришёл код), затем `casama login -e <email> --magic-code <code>` входит, не отправляя ещё одно письмо.

Большинство команд работают в одном рабочем пространстве. Задайте пространство по умолчанию, чтобы не передавать `--org` каждый раз:

```sh
casama org list
casama org use acme
```

### Где хранятся настройки

| Файл | Что внутри |
| --- | --- |
| `~/.config/casama/config.json` | Сохранённые `api_url` и `org` по умолчанию |
| `~/.config/casama/session.json` | Ваша сессия (токены доступа и обновления), доступна для чтения только вам |

В Windows папка называется `%APPDATA%\casama`. Чтобы использовать другую папку, например по одной на сервер, задайте `CASAMA_CONFIG_DIR`. CLI обновляет сессию сам; `casama logout` её удаляет.

Адрес API берётся по порядку из: `--api`, `CASAMA_API_URL`, сохранённого `api_url` и, наконец, `https://api.casama.ai` (Casama Cloud). `casama config` показывает используемый.

## Глобальные параметры

| Параметр | Значение |
| --- | --- |
| `--api <url>` | Базовый URL API для этой команды |
| `--json` | Выводить JSON вместо текста (см. [Скрипты](#scripting-with-json)) |
| `--version` | Показать версию CLI |
| `-h`, `--help` | Справка по любой команде, также `casama help <command>` |

Глобальные параметры ставьте перед командой: `casama --json bot list`.

Многие команды принимают `--org` (`-o`): slug или идентификатор рабочего пространства. Без него используется пространство по умолчанию из `casama org use`. Ботов можно называть по идентификатору или по имени (без учёта регистра).

Команды, которые удаляют, отзывают, сбрасывают или тратят деньги, только сообщают, что сделали бы, пока вы не передадите `--yes` (`-y`). С `--json` они выводят `{"would": ..., "confirm": "--yes"}`. Параметры с длинным текстом (`--persona`, `--instructions`, `--notes` и подобные) принимают `@file`, чтобы читать текст из файла.

## Команды

### Аккаунт и вход

| Команда | Что делает |
| --- | --- |
| `casama config [--api-url <url>]` | Показать адрес API и папку настроек; с `--api-url` сохранить адрес |
| `casama signup --email <email> [--password <pw>]` | Создать аккаунт. Если сервер отправляет письмо с подтверждением, подтвердите его, затем войдите. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Войти. `-e` — сокращение от `--email`. `--code` — код двухэтапного входа; `--magic-code` — одноразовый код из письма. |
| `casama logout` | Забыть сохранённую сессию |
| `casama whoami` | Ваш адрес эл. почты и ваши рабочие пространства с вашей ролью в каждом |
| `casama pair` | Показать QR-код, по которому телефон входит под вашим именем на сервере, на который указывает этот CLI. Работает один раз и пять минут. Никому его не показывайте: тот, кто его отсканирует, войдёт как вы. |
| `casama account export [-o <file.zip>]` | Скачать всё, что вы видите, в виде ZIP-архива с файлами JSON (по умолчанию `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Удалить ваш аккаунт и рабочие пространства, в которых вы единственный владелец, после отсрочки. Просит ввести ваш адрес эл. почты, если не передан `--confirm`. |

`--email` можно также взять из `CASAMA_EMAIL`, а `--password` — из `CASAMA_PASSWORD`.

`pair` работает с любым сервером, включая Casama Cloud. Если сервер отвечает только на вашем компьютере или в вашей сети, `pair` скажет об этом: телефону в другом месте сначала нужен [удалённый доступ](#self-hosting-selfhost) (`casama selfhost remote on`).

### Рабочие пространства: `org` и `invite`

| Команда | Что делает |
| --- | --- |
| `casama org list` | Ваши рабочие пространства: slug, название и роль |
| `casama org create <name> [--slug <slug>]` | Создать рабочее пространство; вы становитесь его владельцем |
| `casama org use <slug or id>` | Задать рабочее пространство по умолчанию для других команд |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Пригласить человека в рабочее пространство по умолчанию или в `--org` (роль по умолчанию — `member`) |
| `casama invite accept <token>` | Присоединиться к рабочему пространству по токену приглашения |
| `casama org members` | Люди в рабочем пространстве и их роли |
| `casama org invites` | Приглашения по почте, которые ещё ждут ответа |
| `casama org invite-resend <invite id>` | Отправить письмо с приглашением ещё раз |
| `casama org invite-revoke <invite id> [--yes]` | Отозвать приглашение, которое ещё ждёт ответа |
| `casama org invite-batch <file> [--role member\|admin]` | Пригласить многих людей из файла со списком адресов эл. почты |
| `casama org invite-links` | Ссылки-приглашения, по которым люди могут присоединиться |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Создать ссылку-приглашение |
| `casama org invite-link-delete <link id> [--yes]` | Отключить ссылку-приглашение |
| `casama org requests` | Люди, которые ждут возможности присоединиться по ссылке, требующей одобрения |
| `casama org request <request id> approve\|deny` | Одобрить или отклонить заявку на присоединение |
| `casama org rename <new name>` | Изменить название рабочего пространства |
| `casama org settings [key=value ...]` | Показать настройки рабочего пространства или изменить некоторые |
| `casama org mcp-keys` | Ключи, с помощью которых другие инструменты обращаются к рабочему пространству по MCP |
| `casama org mcp-key-create <name>` | Создать ключ MCP. Ключ показывается один раз. |
| `casama org mcp-key-delete <key id> [--yes]` | Отозвать ключ MCP; инструменты, которые им пользуются, перестанут работать |
| `casama org git-sync` | Показать синхронизацию файлов рабочего пространства с Git |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Задать или изменить репозиторий Git, с которым синхронизируются файлы рабочего пространства |
| `casama org git-sync-run` | Синхронизировать с Git сейчас |
| `casama org git-sync-off [--yes]` | Убрать настройку синхронизации с Git |
| `casama org encryption` | Показать состояние шифрования рабочего пространства. Менять ключи можно только через API. |

Все команды `org`, кроме `list`, `create` и `use`, принимают `--org`. Если на сервере нет поставщика почты, `org invite` выводит строку `casama invite accept <token>`, которую нужно отправить человеку самостоятельно.

### Ключи моделей: `credential`

Ключи моделей хранятся в хранилище секретов сервера и больше никогда не показываются. `key` — псевдоним для `credential`.

| Команда | Что делает |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Добавить ключ. Если нет `--key`, запрашивает его (или читает `CASAMA_MODEL_KEY`). `--label` по умолчанию — `Default`. |
| `casama credential list` | Ключи в рабочем пространстве: идентификатор, провайдер, метка, последние 4 символа и результат проверки. У тарифа ChatGPT вместо этого показываются аккаунт и статус. |
| `casama credential test <id> [--model <model>]` | Проверить ключ вызовом на один токен. Завершается с кодом 1, если проверка не прошла. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Подключить ваш тариф ChatGPT в браузере, чтобы ваши боты работали на нём вместо ключа API. Пользоваться тарифом можете только вы. `--no-browser` только выводит ссылку. |
| `casama credential remove <id>` | Удалить ключ (вход ChatGPT сначала отзывается) |

`add`, `list` и `chatgpt` принимают `--org`. `--provider` — одно из: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Для `openai_compatible` передайте `--base-url` (например, `http://localhost:11434/v1`); ключ необязателен. `chatgpt` подключайте через `credential chatgpt`, а не через `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Боты: `bot`

| Команда | Что делает |
| --- | --- |
| `casama bot list` | Боты, которыми вы можете пользоваться: идентификатор, имя, статус, основная модель и видимость |
| `casama bot create <name> --credential <id> [options]` | Создать бота |
| `casama bot show <bot>` | Модель бота, самостоятельность, бюджет, видимость и роль |
| `casama bot export <bot> [--out <file>] [--memories]` | Бот в виде файла, которым можно поделиться. В нём нет ключей, а записи памяти — только с `--memories`. Выводит его, если не задан `--out`. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Создать бота из файла, сделанного командой `bot export`. Записи памяти и сценарии переносятся, если их не отключить. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Создать ссылку, по которой другой человек может добавить копию бота. По умолчанию действует 30 дней (от 1 до 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Показать регулярные проверки бота или изменить их: время утренней сводки, как часто проверять (от 1 до 24 часов) и наибольшую сумму трат в день (до 100) |
| `casama bot starters <bot>` | Предлагаемые первые сообщения для пустого чата с ботом |

Параметры `bot create`:

| Параметр | Значение |
| --- | --- |
| `-k`, `--credential <id>` | Ключ модели для моделей бота (обязательно) |
| `-m`, `--model <model>` | Основная модель. По умолчанию — модель сервера по умолчанию для провайдера этого ключа, а если её нет (тариф ChatGPT, собственная конечная точка), то первая модель из списка ключа. |
| `--fallback <model>` | Запасная модель с тем же ключом; повторите параметр для остальных, в нужном порядке |
| `--cheap-model <model>` | Более дешёвая модель для сводок, памяти и регулярных проверок. Без неё сводки и память используют малую модель провайдера (а при её отсутствии — основную), а проверки — основную. |
| `--persona <text>` | Инструкции или `@file.md`, чтобы прочитать их из файла |
| `--autonomy <level>` | `ask_always`, `ask_risky` (по умолчанию) или `autonomous` |
| `--private` | Видеть бота и пользоваться им можете только вы |
| `--run-budget <usd>` | Наибольшая сумма, которую может потратить один запуск |
| `--daily-budget <usd>` | Наибольшая сумма, которую бот может потратить за день |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Чат: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

С сообщением `chat` отправляет его, показывает запуск потоком и завершается. Без сообщения запускает интерактивный чат; пустая строка, `/exit` или `/quit` завершает его. Каждый вызов начинает новый разговор и выводит его идентификатор; чтобы продолжить разговор, передайте `-c <id>` (`--conversation`).

Ответ идёт в stdout. Шаги инструментов (`→ tool`, `✓ result`, `✗ error`), записи памяти, навыки и сводка по стоимости идут в stderr, поэтому можно передать по конвейеру только ответ:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

В терминале нажмите Ctrl+C один раз, чтобы отменить запуск, и дважды, чтобы выйти. (В Windows Ctrl+C завершает CLI, не отменяя запуск; используйте `casama runs cancel`.)

### Разговоры: `chats`

| Команда | Что делает |
| --- | --- |
| `casama chats list <bot>` | Разговоры бота, сначала новые |
| `casama chats show <conversation id> [--limit <n>]` | Вывести разговор: кто, когда и что сказал. `-n` — сокращение от `--limit`: только последние `n` сообщений. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Скачать разговор (по умолчанию Markdown). Выводит его, если не задан `--out`. |
| `casama chats rename <conversation id> <title>` | Дать разговору новое название |
| `casama chats share <conversation id> [--stop]` | Создать публичную ссылку только для чтения; `--stop` отключает ссылку |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Изменить отправленное сообщение. С этого места разговор разветвляется, и бот отвечает снова. |
| `casama chats branch <conversation id> --from <message id>` | Перейти на ветку, в которой есть это сообщение (она появляется при изменении сообщения) |
| `casama chats message-delete <conversation id> <message id> --yes` | Удалить одно сообщение |
| `casama chats delete <conversation id> --yes` | Удалить разговор |
| `casama chats clear <bot> --yes` | Удалить все разговоры бота |

`list` и `clear` принимают `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Запуски: `runs`

| Команда | Что делает |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Получать события запуска потоком, пока он не завершится, начиная после `seq` (по умолчанию 0) |
| `casama runs cancel <run id>` | Отменить запуск и запуски помощников, которые он начал |
| `casama runs show <run id>` | Один запуск: статус, бот, время и стоимость |
| `casama runs usage <run id>` | Что использовал запуск и сколько это стоило |

`runs watch` догоняет пропущенные события, затем следит в реальном времени и сам переподключается, если соединение оборвалось.

### Одобрения: `approvals`

| Команда | Что делает |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Одобрения, которых просят боты (по умолчанию `pending`) |
| `casama approvals approve <approval id> [--always]` | Разрешить то, о чём просит бот; `--always` разрешает этот инструмент и впредь |
| `casama approvals deny <approval id>` | Отклонить |

### Сценарии: `routines`

| Команда | Что делает |
| --- | --- |
| `casama routines list [--bot <bot>]` | Сценарии в рабочем пространстве или одного бота |
| `casama routines show <routine id>` | Один сценарий: расписание, состояние и инструкции |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Создать сценарий для бота |
| `casama routines edit <routine id> [options]` | Изменить сценарий. Меняются только переданные параметры. |
| `casama routines run <routine id> [--watch]` | Запустить сценарий сейчас; `-w` показывает запуск потоком до конца |
| `casama routines delete <routine id> --yes` | Удалить сценарий |

Параметры `routines create` и `routines edit`:

| Параметр | Значение |
| --- | --- |
| `--name <name>` | Название сценария |
| `--schedule <cron>` | Расписание в формате cron, например `"0 9 * * 1-5"` (по будням в 9:00) |
| `--at <time>` | Вместо расписания запустить один раз в это время, например `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Что должен делать бот, или `@file` |
| `--timezone <zone>` | Часовой пояс IANA, например `Europe/Berlin` |
| `--ends-at <date>` | Остановить после этой даты |
| `--max-runs <n>` | Остановить после стольких запусков |
| `--notify`, `--no-notify` | Уведомить вас, когда запуск завершится |
| `--enable`, `--disable` | Только для `edit`: включить или выключить сценарий |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Задачи: `tasks`

| Команда | Что делает |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Задачи рабочего пространства. Выполненные задачи скрыты, если не указать `--all`. `-s` — сокращение для `--status`. |
| `casama tasks add <title> [options]` | Добавить задачу |
| `casama tasks edit <id> [options]` | Изменить задачу. Меняются только указанные параметры. |
| `casama tasks done <id>` | Отметить задачу выполненной |
| `casama tasks comment <id> <text>` | Добавить комментарий |
| `casama tasks comments <id>` | Показать комментарии к задаче |
| `casama tasks delete <id> --yes` | Удалить задачу вместе с комментариями |

Параметры `tasks add` и `tasks edit`:

| Параметр | Значение |
| --- | --- |
| `--title <title>` | Только для `edit`: новое название |
| `--bot <bot>` | Поручить задачу этому боту (имя или id) |
| `--due <date>` | Срок выполнения, например `2026-12-01` |
| `--notes <text>` | Подробности, или `@file` |
| `--status <status>` | `todo` (по умолчанию для `add`), `in_progress`, `in_review`, `blocked` или `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` или `none` |
| `--label <label>` | Только для `add`: метка; повторите параметр, чтобы добавить несколько |
| `--done` | Только для `edit`: отметить задачу выполненной |

### Отслеживания: `watchers`

Отслеживание проверяет страницу и будит бота, когда она меняется.

| Команда | Что делает |
| --- | --- |
| `casama watchers list <bot>` | Отслеживания бота |
| `casama watchers add <bot> <url> [options]` | Начать отслеживать страницу |
| `casama watchers edit <id> --pause\|--resume` | Приостановить проверки или возобновить их |
| `casama watchers delete <id> --yes` | Остановить и удалить отслеживание |

Параметры `watchers add`:

| Параметр | Значение |
| --- | --- |
| `--name <name>` | Название отслеживания (по умолчанию — адрес) |
| `--anchor <text>` | Сравнивать начиная с этого текста (метка прямо перед нужной частью страницы) |
| `--chars <n>` | Сколько символов после якоря сравнивать |
| `--condition <words>` | Словами: какое изменение стоит того, чтобы будить бота |
| `--every <minutes>` | Проверять каждые столько минут |
| `--where server\|mine` | `server` читает публичные страницы; `mine` читает страницы, где нужен вход, в вашем собственном браузере |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Память: `memory`

| Команда | Что делает |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | Записи памяти бота, сначала закреплённые (помечены `*`). `-s` — сокращение для `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Изменить текст записи памяти или закрепить её, чтобы бот помнил её всегда |
| `casama memory delete <bot> <memory id> --yes` | Заставить бота забыть одну запись памяти |
| `casama memory import <bot> <file or -> [--dry-run]` | Сохранить записи памяти из ответа, который другой ассистент дал на `import-prompt`; `-` читает стандартный ввод. `--dry-run` показывает, что было бы сохранено, но ничего не сохраняет. |
| `casama memory import-prompt` | Вывести запрос, который можно вставить в другого ассистента (ChatGPT, Claude), чтобы он перечислил всё, что знает о вас |

### Использование: `usage`

| Команда | Что делает |
| --- | --- |
| `casama usage [--period day\|month]` | Стоимость и токены по ботам с начала дня или месяца (по умолчанию `month`). Время работы компьютера, которое не относится ни к одному боту, показано отдельной строкой. |

### Компьютеры: `computer`

Каждая команда `computer`, кроме `status`, работает с одним компьютером: `--computer <id>` (`-c`) или с командным компьютером рабочего пространства, если параметр не указан. Все они принимают `--org`.

| Команда | Что делает |
| --- | --- |
| `casama computer status` | Компьютеры рабочего пространства: id, имя, состояние, профиль и последняя активность |
| `casama computer start` | Запустить компьютер или разбудить его из спящего режима |
| `casama computer stop` | Сохранить его файлы в хранилище и перевести в спящий режим |
| `casama computer shell` | Открыть в нём интерактивный терминал; чтобы выйти, введите `exit` |
| `casama computer files ls [path]` | Показать содержимое папки |
| `casama computer files get <path> [-O <local file>]` | Скачать файл в стандартный вывод или в файл с помощью `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Загрузить файл |
| `casama computer files rm <path>` | Удалить файл |
| `casama computer checkpoints` | Точки восстановления, сначала новые |
| `casama computer restore <checkpoint id>` | Вернуться к точке восстановления. Файлы компьютера будут заменены. |
| `casama computer checkpoint [--label <name>]` | Создать точку восстановления прямо сейчас (метка по умолчанию — `Saved from the CLI`) |
| `casama computer restart` | Перейти в спящий режим и запуститься снова. Файлы сохраняются. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Сбросить систему до свежей, сохранив ваши файлы. `--erase` также очищает домашнюю папку, как у нового компьютера. Сначала сохраняется точка восстановления, если не указан `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Сразу перезапустить на более новой системе. Файлы сохраняются; открытые окна и программы закрываются. `--force` перезапускает, даже если выполняется команда. |
| `casama computer processes` | Программы, запущенные на компьютере |
| `casama computer kill <pid>` | Остановить программу по её PID (см. `processes`) |
| `casama computer screenshot [-O <file>]` | Сохранить снимок экрана (по умолчанию `screenshot.png`) |
| `casama computer vitals` | Текущая нагрузка на процессор, память и диск |
| `casama computer storage` | Занятое место на диске по категориям |
| `casama computer storage-clean [--yes]` | Освободить место, удалив кэши и временные файлы (папку `~/workspace` — никогда) |
| `casama computer history` | Что происходило с компьютером, сначала новые события |
| `casama computer usage` | Время работы компьютера и стоимость за этот месяц |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

О том, что такое компьютер бота, читайте в разделе [Компьютеры](/guide/computers).

### Навыки: `skills`

| Команда | Что делает |
| --- | --- |
| `casama skills catalog [query]` | Навыки, которые можно установить; добавьте слова для поиска |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Установить навык из каталога или из URL на GitHub. `--bot` устанавливает навык только одному боту; `--gallery` означает, что id — это id из галереи. Навык с GitHub сначала показывается в предпросмотре; `--yes` устанавливает его. |
| `casama skills stats <skill id>` | Как часто навык используется и как часто он срабатывает |
| `casama skills update <skill id> [--yes]` | Показать ожидающее обновление навыка; `--yes` применяет его |

### Плагины: `plugins`

Плагины добавляют боту навыки и инструменты из Git-репозитория. Читайте [Плагины](/develop/plugins).

| Команда | Что делает |
| --- | --- |
| `casama plugins list --bot <bot>` | Плагины, установленные у бота |
| `casama plugins preview <git url> [--commit <sha>]` | Что установит плагин и к чему он получит доступ |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Установить плагин. Сначала показывается предпросмотр; `--yes` устанавливает. Если указать `--secret NAME` без значения, команда спросит его. `--device` запускает плагин на вашем компьютере. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Показать, что изменит обновление; `--yes` применяет его |
| `casama plugins settings <plugin id> key=value...` | Изменить настройки плагина |
| `casama plugins remove <plugin id> --yes` | Удалить плагин у его бота |

### Приложения: `apps`

| Команда | Что делает |
| --- | --- |
| `casama apps list [--connected]` | Приложения, которые можно подключить (Slack, GitHub, ...), и какие из них уже подключены; `--connected` показывает только ваши подключения с их id |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Подключить приложение. Вход открывается в браузере, и команда ждёт его до 3 минут. По умолчанию выбирается лучший способ из доступных у приложения; без `--api-key` команда спросит ключ. |
| `casama apps test <connection id \| app id \| name>` | Проверить, что подключение работает, и вывести список его инструментов |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Изменить уровень риска инструмента, чтобы боты сначала спрашивали; повторите `--risk`, чтобы изменить несколько |
| `casama apps remove <connection> --yes` | Отключить приложение |

### Секреты: `secrets`

Секреты — это API-ключи и пароли, которые могут использовать боты. CLI никогда не показывает их значения.

| Команда | Что делает |
| --- | --- |
| `casama secrets list` | Названия секретов и где их можно использовать |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Сохранить секрет. `--host` — хост, на который его разрешено отправлять; повторите параметр, чтобы указать несколько. `--bot` ограничивает секрет ботом (по умолчанию — все боты); повторите параметр, чтобы указать несколько. `--kind totp` сохраняет начальное значение для двухфакторного кода. Без `--value` команда спросит значение, и оно не отображается. |
| `casama secrets remove <id \| name> --yes` | Удалить секрет |
| `casama secrets requests [--all]` | Секреты, которые просят у вас боты; `--all` добавляет запросы, на которые уже ответили, и просроченные |
| `casama secrets fulfill <request id> [--value <secret>]` | Передать боту секрет, который он просил. Без `--value` команда спросит значение. |
| `casama secrets decline <request id>` | Отказать боту |

### Знания: `knowledge`

Источники знаний — это сайты, репозитории и файлы, по которым боты могут искать.

| Команда | Что делает |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Источники знаний рабочего пространства или одного бота |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Добавить источник |
| `casama knowledge sync <id>` | Прочитать источник заново прямо сейчас |
| `casama knowledge remove <id> --yes` | Удалить источник и всё, что было из него прочитано |

Параметры `knowledge add`:

| Параметр | Значение |
| --- | --- |
| `-b`, `--bot <bot>` | Отдать источник только одному боту (по умолчанию — всему рабочему пространству) |
| `--url <url>` | Сайт, который нужно прочитать |
| `--max-pages <n>` | Сколько страниц сайта прочитать |
| `--repo <url>` | URL репозитория на GitHub |
| `--sync-every-hours <n>` | Как часто перечитывать репозиторий |
| `-f`, `--file <file>` | Файл для загрузки; повторите параметр, чтобы загрузить несколько |
| `--integration <id>` | id подключения, из которого нужно читать; используется вместе с `--documents` |
| `--documents <json>` | JSON-список из `{tool, args, title}` или `@file` |

### Каналы: `channels`

Каналы — это способы связаться с ботом.

| Команда | Что делает |
| --- | --- |
| `casama channels list --bot <bot>` | Каналы бота |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Добавить канал. `<kind>` — это `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` или `jira`. Каждый параметр можно повторять; если указать `--secret key` без значения, команда спросит его. Для Slack используйте `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Подключить бота к Slack. Открывается страница установки Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Переименовать канал, заменить список разрешённых отправителей или включить либо выключить канал |
| `casama channels events <id>` | Последние входящие и исходящие сообщения канала |
| `casama channels remove <id> --yes` | Удалить канал |

### Проекты: `projects`

У проекта есть цель, план и этапы, по которым работает ведущий бот.

| Команда | Что делает |
| --- | --- |
| `casama projects list` | Проекты рабочего пространства |
| `casama projects show <project id>` | Один проект с его планом и этапами |
| `casama projects create <name> --bot <bot> [options]` | Начать проект, который ведёт бот |
| `casama projects edit <project id> [options]` | Изменить проект. Меняются только указанные параметры. |
| `casama projects approve-plan <project id>` | Одобрить предложенный план, чтобы бот приступил к работе |
| `casama projects signoff <project id> <milestone id>` | Принять завершённый этап |

Параметры `projects create` и `projects edit`:

| Параметр | Значение |
| --- | --- |
| `--title <title>` | Только для `edit`: новое название |
| `--status <status>` | Только для `edit`: `active`, `paused`, `cancelled` или `done` |
| `--goal <text>` | Для чего нужен проект, или `@file` |
| `--done <text>` | Когда проект считается завершённым, или `@file` |
| `--plan <markdown>` | Только для `edit`: план или `@file` |
| `--budget <usd>` | Лимит расходов в долларах США |
| `--deadline <date>` | Срок сдачи, например `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Разрешить боту продолжать работу, ничего не спрашивая |

### Библиотека: `library`

В библиотеке хранятся файлы и страницы, которые создали ваши боты.

| Команда | Что делает |
| --- | --- |
| `casama library list [options]` | Файлы и страницы, созданные ботами |
| `casama library show <id>` | Сведения об одном файле или одной странице |
| `casama library download <id> [--out <path>]` | Сохранить файл или страницу на этот компьютер. `-O` — сокращение для `--out`: файл или папка (по умолчанию — имя элемента, в текущей папке). |
| `casama library duplicate <id>` | Сделать копию |
| `casama library rename <id> <new title>` | Дать ему новое название |
| `casama library delete <id> --yes` | Удалить его. В течение 30 дней его можно восстановить, потом он исчезнет навсегда. |
| `casama library restore <id>` | Вернуть то, что было удалено за последние 30 дней (см. `list --deleted`) |

Параметры `library list`:

| Параметр | Значение |
| --- | --- |
| `--project <id>` | Только этот проект |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` или `file` |
| `-s`, `--search <words>` | Искать по названиям |
| `--bot <bot>` | Только то, что создал этот бот |
| `--deleted` | Показать то, что было удалено за последние 30 дней |
| `--limit <n>` | Сколько элементов показать, от 1 до 100 |

### Оплата: `billing`

| Команда | Что делает |
| --- | --- |
| `casama billing show` | Тариф, период, рабочие места и кредиты |
| `casama billing usage` | Оплачиваемое использование за этот месяц и последние записи по кредитам |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Начать оформление тарифа (период по умолчанию — `monthly`). Смена тарифа может привести к списанию денег, поэтому без `--yes` команда только сообщает, что произойдёт. Она открывает страницу оформления, если не указан `--no-browser`. |
| `casama billing portal [--no-browser]` | Открыть страницу управления способами оплаты и счетами. С `--no-browser` команда только выводит ссылку. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Сценарии и навыки в виде файлов: `files`

| Команда | Что делает |
| --- | --- |
| `casama files export <folder>` | Записать сценарии и навыки рабочего пространства в папку |
| `casama files import <folder> [--dry-run]` | Создать и обновить сценарии и навыки из папки. Завершается с кодом 1, если в каком-либо файле была ошибка. |

Обе команды предназначены для администраторов рабочего пространства. `import` пропускает файлы и папки, имена которых начинаются с `.` (поэтому `.git` в безопасности), ничего не удаляет и выводит `+` для созданных, `~` для обновлённых и `!` для ошибок. О формате читайте в разделе [Сценарии и навыки в виде файлов](/develop/workspace-files).

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Сайты и домены: `sites` и `domains`

| Команда | Что делает |
| --- | --- |
| `casama sites list` | Опубликованные сайты рабочего пространства |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Опубликовать страницу в интернете по адресу `<name>.<sites zone>`; страница становится публичной |
| `casama sites unpublish <page id>` | Снять с публикации; страница снова становится приватной |
| `casama domains list` | Домены и их состояния |
| `casama domains show <domain>` | Хосты, состояния и DNS-записи, которые нужно добавить, а также то, что DNS показывает сейчас |
| `casama domains connect <name> [--page <page id>]` | Подключить ваш домен (для администраторов) и вывести записи, которые нужно добавить |
| `casama domains check <domain>` | Проверить DNS и сертификат прямо сейчас |
| `casama domains disconnect <domain>` | Отключить его; купленный домен остаётся зарегистрированным |

`<domain>` — это имя или id. Покупка, продление и перенос домена в другое место выполняются в приложении. Читайте [Сайты и домены](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### На своём сервере: `selfhost`

`selfhost` устанавливает и запускает сервер [на своём сервере](/self-hosting/) с помощью Docker Compose. Исходный код не нужен: `install` скачивает релиз. Остальные команды запускайте из папки установки или укажите её через `--dir <path>` (или `CASAMA_SELFHOST_DIR`). `--dir` пишется сразу после `selfhost`: `casama selfhost --dir /srv/casama status`. Когда включён удалённый доступ, `up`, `down`, `status` и `logs` затрагивают и коннектор Casama Link (его служба называется `connector`).

| Команда | Что делает |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Скачать новейший релиз, записать его настройки и секреты, загрузить образы и запустить сервер |
| `casama selfhost update` | Сделать резервную копию, установить новейший релиз и проверить его работу; если проверка не пройдена, вернуться к прежним образам |
| `casama selfhost license` | Посмотреть лицензию сервера или выдать ему лицензию. Читайте [Лицензии](/self-hosting/licenses) |
| `casama selfhost license personal` | Получить бесплатную лицензию «Персональная» с вашим аккаунтом Casama |
| `casama selfhost cloud-models on [--workspace <name>]` | Запускать ботов сервера на моделях Casama Cloud, которые оплачивает одно из ваших рабочих пространств Casama. CLI должен быть авторизован на сервере как его администратор |
| `casama selfhost cloud-models status` / `off` | Использует ли сервер модели Casama Cloud и кто за них платит; `off` возвращает каждому боту ключ, который он использовал раньше |
| `casama selfhost up` | Запустить стек |
| `casama selfhost down` | Остановить стек; данные сохраняются |
| `casama selfhost status` | Службы и их состояние |
| `casama selfhost logs [service...] [-f]` | Последние 200 строк журнала (службы по умолчанию: `api` и `worker`); `-f` следит за новыми строками |
| `casama selfhost backup [options]` | Сохранить базу данных, её ключ Vault, архивы компьютеров, файлы библиотеки и `.env` в папку с отметкой времени |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Восстановить резервную копию. Текущие данные будут заменены. |
| `casama selfhost remote on [options]` | Дать серверу на вашем компьютере адрес, доступный с телефона, через Casama Link: без домена и открытых портов. Одобрите код в браузере; стек перезапустится уже с этим адресом. |
| `casama selfhost remote off [-v]` | Вернуться к доступу только с этого компьютера. Подключение и адрес сохраняются до следующего раза. |
| `casama selfhost remote status` | Адрес, отвечает ли он снаружи и, если нет, на каком шаге останавливается |
| `casama selfhost remote link [options]` | Привязать сервер с собственным доменом к Casama Cloud, чтобы его уведомления доходили до приложений из App Store и Google Play. Адрес при этом не создаётся. |

Параметры `remote on` и `remote link`:

| Параметр | Значение |
| --- | --- |
| `--name <name>` | Как назвать этот сервер в Casama Cloud (по умолчанию — имя этой машины) |
| `--relink` | Привязать заново, даже если у этого сервера уже есть ключ |
| `--no-browser` | Только вывести ссылку, не пытаясь открыть браузер |
| `-v`, `--verbose` | Показывать вывод установщика, пока сервер перезапускается |
| `--cloud <url>` | Адрес Casama Cloud, если вы запускаете облако самостоятельно (или `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Только для `remote on`. Разрешить приглашённым вами людям создавать аккаунт, пока включён удалённый доступ, или закрыть регистрацию. Если параметр не указан: для нового адреса регистрация закрыта, для уже включённого остаётся как была. |

`remote on` требует, чтобы стек был запущен, а ваш аккаунт уже существовал на сервере: удалённый доступ закрывает регистрацию, а до этого момента владельцем сервера становится первый, кто зарегистрируется. Сначала создайте аккаунт в приложении или командой `casama signup`. Подробнее — в разделе [Используйте свой сервер с телефона](/self-hosting/remote-access).

Параметры `install`: `--domain` (публичный домен с автоматическим HTTPS) или `--local` (только эта машина, обычный HTTP). Читайте [Установка на сервер](/self-hosting/server).

Параметры `backup`:

| Параметр | Значение |
| --- | --- |
| `--out <folder>` | Куда сохранять резервные копии (по умолчанию `casama-backups`) |
| `--encrypt` | Зашифровать каждый файл с помощью [age](https://age-encryption.org) |
| `--recipient <key>` | Открытый ключ age (`age1...`) или открытый ключ SSH, для которого нужно зашифровать; повторите параметр, чтобы указать несколько. Также читается из `CASAMA_BACKUP_RECIPIENTS` (через запятую). |
| `--keep <n>` | Оставить в `--out` только `n` самых новых резервных копий |
| `--keep-days <n>` | Удалить резервные копии старше `n` дней. Если указан и `--keep`, копия удаляется, только когда она выходит за оба ограничения. |

Для шифрования должна быть установлена программа `age`. Чтобы восстановить зашифрованную копию, нужен `--identity` (ваш файл идентификатора age). Копия без ключа Vault восстанавливается, но сохранённые секреты (ключи моделей, входы в приложения) придётся ввести заново, если на новой машине нет исходного ключа. О расписании резервных копий и обновлениях читайте в разделе [Эксплуатация](/self-hosting/operations).

### Начать проект: `init`

`init` создаёт заготовку проекта для разработки на Casama, с файлом `AGENTS.md`, который объясняет вашему coding-агенту правила и ограничения формата, как проверять свою работу и где лежит документация. Работает офлайн и не требует входа.

| Команда | Что создаёт |
| --- | --- |
| `casama init plugin [folder]` | Плагин [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` с MCP-сервером на Node без зависимостей в `server/`, навык в `skills/<name>/`, `README.md` и рабочий процесс GitHub, который запускает проверку плагина |
| `casama init pack [folder]` | [Набор](/develop/packs): плагин из предыдущей строки плюс `com.casama/` с ботом, еженедельным сценарием и одним вопросом |
| `casama init skill [folder]` | Один [навык](/guide/skills): папка с файлом `SKILL.md`, названная так же, как навык |
| `casama init bot [folder]` | [Шаблон бота](/develop/bot-templates), `<name>.casama-bot.json`, с примером навыка и сценария |
| `casama init routine [folder]` | [Файл сценария](/develop/workspace-files#routine-files), `<name>.md`, для `casama files import` |

По умолчанию берётся текущая папка, а имя — по имени папки, строчными буквами и через дефисы (`My Plugin` превращается в `my-plugin`). Параметр `--name <name>` (`-n`) задаёт имя явно: для плагина или навыка оно уже должно быть допустимым именем; для бота или сценария это отображаемое имя, и файл назван по нему. `init` никогда не перезаписывает файлы, если не указан `--force`; иначе он ничего не записывает и завершается с кодом 1. Он выводит записанные файлы и что делать дальше.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Каждый `AGENTS.md` ссылается на [llms.txt](https://docs.casama.ai/llms.txt), версию нужной страницы в формате `.md`, набор агента Casama для Claude Code (`/plugin marketplace add casama-ai/casama`, затем `/plugin install casama-dev@casama`) и MCP-сервер документации по адресу `https://api.casama.ai/mcp/docs`.

### Начать с галереи: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` записывает стартового бота из галереи как [шаблон бота](/develop/bot-templates) (`<id>.casama-bot.json` и `AGENTS.md`), где на каждый вопрос настройки уже дан ответ по умолчанию. `casama init --from-gallery plugin/<id> [folder]` копирует с GitHub папку проверенного плагина из галереи ровно на том коммите, который проверила галерея. По умолчанию папка называется по id элемента. Как и другие команды `init`, она никогда не перезаписывает файлы, если не указан `--force`. Найти id можно командой `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Наборы: `packs`

[Наборы](/develop/packs) приносят в рабочее пространство ботов, навыки, сценарии, приложения и стили за одну установку.

| Команда | Что делает |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Показывает, что приносит набор: ботов, навыки, сценарии, приложения, стили, инструменты, вопросы, секреты и то, к чему он получит доступ |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Устанавливает набор. Ссылка устанавливает коммит, который показан в предпросмотре; папка на этом компьютере отправляется как файлы. Возвращает 202, если администратор одобряет наборы в этом рабочем пространстве |
| `casama packs list` | Установленные наборы |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Показывает новую версию в виде различий; `--yes` применяет её. Всё, что вы изменили, остаётся вашим, если только `--take` не называет это явно |
| `casama packs remove <pack id> [--delete-bots]` | Удаляет набор; его боты и всё, что вы изменили, остаются, если не указано иное |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Превращает ботов в папку набора или в ссылку для общего доступа на 30 дней. Строки, похожие на ключи, перечисляются; `--share` отказывает при их наличии, если не указан `--ignore-findings` |

Все они принимают `--org`, как и другие команды рабочего пространства.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### Галерея: `gallery`

| Команда | Что делает |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Ищет в [галерее](https://gallery.casama.ai) навыки, приложения, сценарии, ботов, плагины, наборы и стили. `--type` (`-t`) можно указать несколько раз: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Для каждого найденного элемента выводятся его тип и id, описание и страница. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Скачивает копию галереи для сервера без интернета: каждый файл каталога, `manifest.json`, `manifest.sig` и файлы каждого элемента. |

Прежде чем что-либо записать, `mirror` сверяет каждый файл каталога с SHA-256 из `manifest.json`, а файлы каждого элемента — с хэшем из его записи в каталоге. Если указан открытый ключ (`--public-key` или `CASAMA_GALLERY_PUBLIC_KEY`), он также проверяет `manifest.sig` — подпись Ed25519 каталога — и отказывает, если подписи нет или она неверна. Без ключа команда сообщает, что подпись копии не проверена. `--json-only` пропускает файлы элементов. Раздайте папку по HTTP и укажите её адрес в `GALLERY_URL` сервера (см. [Конфигурация](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Обеим командам вход не нужен. `--gallery <url>` (или `CASAMA_GALLERY_URL`) направляет их, а также `init --from-gallery`, на другой каталог с такой же структурой.

## Скрипты и JSON

С параметром `--json` команда выводит результат в stdout в виде JSON — обычно это тело ответа самого API:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` и `runs watch` выводят по одному конверту события запуска в строке (JSON Lines), в той же форме, что и [события HTTP API](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Ошибки идут в stderr в виде `{"error": "<code>", "message": "..."}`. Код — это код проблемы из API, если он есть (`forbidden`, `run_finished`, ...), или один из собственных кодов CLI: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` и `http_<status>` (например, `http_502`: сервер ответил ошибкой, которая не была телом проблемы, — часто это прокси или неверный адрес). Новые команды добавляют `file_not_found` (файл `@file` или аргумент-файл не найден), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` не нашла адресов), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` и `connect_expired` (`apps connect`). `selfhost` добавляет `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` и `no_account`, а `selfhost remote` передаёт коды Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` добавляет `file_exists`. `gallery` и `init --from-gallery` добавляют `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` и `plugin_too_big`.
- Запросы (пароль, код двухэтапного входа) сначала читают переменные окружения, поэтому скрипты никогда не ждут ввода: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Переменные окружения

| Переменная | Для чего |
| --- | --- |
| `CASAMA_API_URL` | Адрес API, если не указан `--api` |
| `CASAMA_CONFIG_DIR` | Папка конфигурации вместо `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` для `login` и `signup` |
| `CASAMA_PASSWORD` | Пароль для `login` и `signup` |
| `CASAMA_2FA_CODE` | Код двухэтапного входа для `login` |
| `CASAMA_MODEL_KEY` | Ключ для `credential add` |
| `CASAMA_APP_KEY` | API-ключ для `apps connect --method api_key`, если не указан `--api-key` |
| `CASAMA_SECRET_VALUE` | Значение для `secrets add` и `secrets fulfill`, если не указан `--value` |
| `CASAMA_SELFHOST_DIR` | Папка установки для `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | Получатели age для `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | Адрес Casama Cloud для `selfhost remote`, если не указан `--cloud` |
| `CASAMA_GALLERY_URL` | Адрес галереи для `gallery` и `init --from-gallery`, если не указан `--gallery` |
| `CASAMA_GALLERY_PUBLIC_KEY` | Открытый ключ, которым `gallery mirror` проверяет `manifest.sig`, если не указан `--public-key` |

## Коды выхода

| Код | Значение |
| --- | --- |
| 0 | Успех |
| 1 | Ошибка (выводится в stderr), запуск, завершившийся сбоем (`chat`, `runs watch`), неработающий ключ (`credential test`) или файлы с ошибками (`files import`) |
| 64 | Неверное использование: не хватает аргумента или указан неизвестный параметр |
| 130 | Вы дважды нажали Ctrl+C во время запуска |

Большинство команд `selfhost` завершаются с кодом запущенной ими программы (`docker`).

## Читайте также

- [HTTP API](/develop/api): что вызывает CLI
- [Dart SDK](/develop/sdk): библиотека, на которой построен CLI
- [Сценарии и навыки в виде файлов](/develop/workspace-files)
- [На своём сервере](/self-hosting/)
- [Компьютеры](/guide/computers)
