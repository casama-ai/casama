# Формат каталога галереи

[Галерея](https://gallery.casama.ai) — это папка с элементами, в которую может добавлять любой желающий через pull request в [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Проверяющая программа превращает папки в несколько файлов JSON, которые читают серверы Casama, приложение и веб-галерея. На этой странице описаны папки, каждое поле `item.json`, тесты навыков, стартовые наборы и файлы, которые записывает проверка. Любая папка с такой же структурой — допустимый каталог, так что вы можете запустить свой.

## Папки

Каждый элемент — это папка, названная по его id (строчные буквы, цифры и дефисы):

| Тип | Папка | Файлы рядом с `item.json` | Лицензии |
| --- | --- | --- | --- |
| Тема | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Цветовая схема | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Обои | `wallpapers/<id>/` | `wallpaper.json`, его изображение | CC0-1.0, CC-BY-4.0 |
| Навык | `skills/<id>/` | `SKILL.md`, все используемые им файлы, необязательный `tests.json` | MIT, Apache-2.0 |
| Приложение | `apps/<id>/` | `app.json`, необязательный `logo.svg` | CC0-1.0 |
| Стартовый бот | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 или CC-BY-4.0 |
| Идея сценария | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 или CC-BY-4.0 |
| Плагин | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Стартовый набор | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

Документы для каждого типа (`theme.json`, `app.json`, `bot.json` и остальные) описаны в [README](https://github.com/stackwares/casama-gallery#readme) каталога.

### Обложки

У навыков, стартовых ботов, идей сценариев, плагинов и стартовых наборов может быть необязательная нарисованная обложка `cover.webp` рядом с `item.json`. Это должно быть настоящее изображение WebP, квадратное, со стороной от 256 до 1024 px и размером не более 80 КБ. Обложка нужна только для оформления: она не входит в `files`, `sha256` и `size` элемента, поэтому её добавление или замена никогда не меняет хэш элемента и не отображается как обновление. Если обложка есть, запись в индексе получает `cover` (например, `"sets/founder-kit/cover.webp"`, путь относительно корня каталога), а сервер передаёт приложению абсолютный URL на собственном адресе каталога. Приложение показывает её на карточках галереи и в окнах выбора.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Поле | Формат | Правило |
| --- | --- | --- |
| `name` | строка | От 1 до 60 символов. |
| `author` | `{ name, url?, handle? }` | `name` — до 80 символов, `url` — https. `handle` (`[a-z0-9-]`, до 39) объединяет элементы автора на одной странице автора; без него элементы группируются по слагу имени. |
| `license` | строка | Одна из лицензий для этого типа, указанных выше. |
| `tags` | string[] | До 8, каждый — `[a-z0-9-]`, до 24 символов. |
| `category`, `icon` | строка | Категория навыка в каталоге (обязательна для навыков) и название значка Lucide. |
| `featured` | логическое | Показывается в подборке. |
| `pick` | строка | До 140 символов: почему элемент попал в подборку. Только вместе с `featured: true`. |
| `retired` | логическое | Скрыт из списков; у тех, кто его добавил, он остаётся. |
| `replaced_by` | `{ type, id }` | Для снятого с публикации элемента — что использовать вместо него. Такой элемент должен существовать. |
| `version` | целое число | Начинается с 1. Увеличивайте, когда элемент меняется так, что людям стоит обновиться. |
| `added` | `YYYY-MM-DD` | **Обязательное.** День, когда элемент попал в галерею. |
| `updated` | `YYYY-MM-DD` | Необязательное. По умолчанию — дата самой новой записи в журнале изменений, а если её нет — `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Сначала новые, версии по убыванию, верхняя равна `version`. Обязательно, если `version` больше 1. `note` — до 160 символов. `breaking: true` заставляет приложение спросить перед обновлением. |
| `examples` | string[] | От 1 до 3 запросов длиной до 160 символов, которые люди могут попробовать. Для навыков, приложений и ботов. |
| `access` | объект | К чему элемент может прикасаться. Для навыков, приложений, сценариев, ботов и плагинов. См. ниже. |
| `needs` | `{ apps?, skills? }` | Что нужно сценарию или боту в первую очередь. См. ниже. |
| `inputs` | question[] | До 6 вопросов, которые задаются при добавлении сценария или бота. См. ниже. |
| `remix_of` | `{ type, id }` | Элемент галереи, на котором он основан. Такой элемент должен существовать. |
| `min_app`, `min_server` | `x.y.z` | Самая ранняя версия приложения или сервера, которая может его использовать. Более старые приложения его скрывают; более старые серверы его пропускают. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Показывается в сезонной подборке между этими датами. Может переходить через конец года (с `12-01` по `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` и `writes`: до 8 простых фраз не длиннее 40 символов, написанных для того, кто добавляет элемент («файлы, которыми вы делитесь», «создаёт и редактирует файлы Word»).
- `runs_code` и `computer`: запускает ли элемент код и нужен ли ему компьютер бота. Навык со скриптами (файлы `.py`, `.sh`, `.js` и подобные) всегда получает оба значения, а указать `false` — ошибка.
- `credits`: `none`, `low`, `medium` или `high` — примерная оценка стоимости запуска.

Когда обновление расширяет `access` (новое чтение или запись либо код там, где его не было), приложение показывает разницу и спрашивает, прежде чем обновить.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` — это id приложений галереи или встроенных приложений (`gmail`, `google_calendar`, `slack`, `github` и другие). `skills` — это id навыков галереи. Установка элемента устанавливает и эти навыки, а также проводит человека через подключение каждого приложения.

### inputs

Вопросы, которые задаются при добавлении сценария или бота. Каждый ответ подставляется вместо `{{key}}` в `instructions_md` сценария или в `persona` и `starters` бота.

| Поле | Правило |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, уникальный. |
| `label` | От 1 до 60 символов. |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24-часовой формат) или `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Только для `choice`: от 2 до 8 вариантов, каждый не длиннее 60 символов. |
| `default` | Обязательное, от 1 до 120 символов, подходящее к типу. С него начинается форма, и его используют серверы, появившиеся до вопросов. |
| `help` | Необязательное, до 120 символов. |

Вопрос типа `time` с именем `time` может также задавать расписание сценария:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Для каждой подстановки нужен вопрос, и каждый вопрос должен использоваться. Ответы не могут содержать `{` или `}`.

## Тесты навыков

В папке навыка может лежать `tests.json` с 1–5 случаями:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` — до 500 символов, а `expect` — критерий простыми словами — до 300. Этот файл — такая же часть навыка, как и остальные. В репозитории Casama `node scripts/gallery-skill-tests.mts` запускает каждый запрос с загруженным навыком, а модель проверяет ответ по `expect` (нужен `OPENROUTER_API_KEY`; модели выбираются через `GALLERY_TEST_MODEL` и `GALLERY_JUDGE_MODEL`). Он записывает `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Навык, прошедший проверку на своей текущей версии, получает в записи `tested: { version, date }`, и приложение показывает его как **Проверено**.

## Стартовые наборы

`sets/<id>/set.json` объединяет элементы, которые люди часто добавляют вместе:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` — до 200 символов, `icon` — название значка Lucide, а также от 2 до 12 элементов типа `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` или `plugin`. Каждый из них должен быть в галерее и не снят с публикации. `tags` набора (в `item.json`) — это ещё и слова, по которым он подбирается при знакомстве: набор, теги которого совпадают по словам с тем, что человек хочет делать, предлагается ему. Задайте набору не меньше трёх тегов.

## Списки

`lists/<id>.json` содержит контент, который Casama читает вместо встроенной копии (D-372). Это не элемент: нет ни папки, ни `item.json`, только `name`, `version`, дата `updated` и поля списка. Если список не удалось прочитать или поле пропущено, используется встроенная копия, а текст из галереи показывается в приложении только на английском.

| Файл | Содержит |
| --- | --- |
| `search-words.json` | `words`: дополнительные слова, по которым также находится поиск по галерее, `{ "email": ["mail", "inbox"] }`, до 12 на ключ. Читается приложением, `gallery.search` ботов и MCP-сервером. |
| `welcome.json` | `focus`: варианты приветственного чата по фиксированным id (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), у каждого `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), до 4 `starters` (id ботов) и 4 `apps`. |
| `starters.json` | Подсказки для пустого экрана: `library` (до 9 элементов из `id`, `label`, `prompt`, значок Lucide `icon`, `hue`), `tasks` и `support` (до 6 элементов из `id`, `text`). |
| `app-curation.json` | Поля отображения только для встроенных приложений: `apps` (`id`, необязательные `name`, `description`, `color`, `featured`), `order` и `starter_apps` (до 8 id для пустого чата). Вход, области доступа и адреса серверов остаются в коде. |

Проверка записывает их в `lists.json` как записи `{ type: "list", id, name, version, updated, document }`. Серверы читают `lists.json` только из основной галереи и никогда — из добавленного каталога.

26 стартовых ботов, встроенных в Casama, также лежат в `bots/` под своими id, и копия из галереи важнее встроенной.

## Наборы

Набор указывается как любой плагин: запись `plugins/<id>/plugin.json`, закреплённая за проверенным коммитом. Если в папке на этом коммите есть `com.casama/pack.json`, сервер показывает набор на полке **Наборы** вместе с тем, что внутри (определяется по папке, кэшируется по коммиту), и стартовые наборы появляются на той же полке. Установка набора из каталога засчитывается в использование и награды записи плагина. Формат описан в разделе [Наборы](/develop/packs).

## Файлы, которые записывает проверка

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Файл | Содержит |
| --- | --- |
| `index.json` | Темы, цветовые схемы, обои и навыки. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Остальные типы, по одному файлу на каждый. |
| `lists.json` | [Списки](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Запросы для проверок и настройки: `{ schema: 1, items: [{ id, version, text }] }` (см. [Запросы](#prompts)). |
| `prompts/versions.json` | Версия каждого запроса и sha256 его текста; изменённый текст получает следующую версию. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` для каждого файла выше. `created` — самая новая дата `updated` в каталоге. |
| `manifest.sig` | Создаётся в CI командой `node sign.mjs` и никогда не коммитится. |

В `index.json` всегда лежат только четыре исходных типа, потому что приложения и серверы, появившиеся до остальных типов, не умеют их читать; у каждого нового типа свой файл. Каждый файл-список имеет вид `{ "schema": 1, "items": [...] }`, а каждая запись выглядит так:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

Поля появляются, только если они есть у элемента: `category`, `icon`, `description`, `requires` (что стилю нужно от приложения), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` и `tested`. `document` — это то, что нужно карточке или установке без дополнительного запроса; у сценария или бота с вопросами в нём подставлены значения по умолчанию, а `template` хранит поля с подстановками. `sha256` покрывает каждый файл в папке (отсортированный путь, длину и байты), и установки его проверяют.

## Агенты для кода

`coding-agents.json` — это список [агентов для кода](/guide/coding-agents), которыми могут пользоваться боты. Его пишет Casama; внешние pull request отклоняются, а проверка валидирует его, но никогда не переписывает. Сервер читает его только из основной галереи и только когда подписанный манифест его покрывает, а в остальных случаях использует встроенный список. Запись, которую сервер не может прочитать или у которой `min_server` новее его версии, пропускается, а встроенная запись с тем же id сохраняется.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- В `command` по одному шаблону на каждое место в `where` (`my_computer`, `bot_computer`). Единственные подстановки — `{task}`, `{folder}` и `{result_file}`, и только как отдельные слова; значения сервер заключает в кавычки. Каждая команда в шаблоне начинается с `bin`; кавычки, `;`, `&&`, `||`, `|` и перенаправления вроде `2>&1` разрешены, а `$`, обратные кавычки и другие подстановки — нет.
- `result`: `json_result`, `marker` (с `{result_file}`), `json_field:<name>`, `stream_json` или `tail`.
- Необязательные: `browser` (`claude` или `codex` — флаги инструментов браузера), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Агентам, кроме Claude Code, Codex, Cursor, Pi и T3 Code, нужно одно разрешение (Allow) на каждом компьютере.

## Запросы

`prompts/<id>.md` содержит текст, которому следуют боты при проверках и в интервью по настройке (D-374). Сервер читает `prompts.json` из своего основного каталога каждые 15 минут, никогда не из дополнительного источника, и для любого запроса, которого нет или который не прошёл проверку, использует встроенную копию, так что проверенный pull request меняет поведение каждого бота без деплоя.

| Id | Для чего |
| --- | --- |
| `checkin.brief` | Утренняя сводка. |
| `checkin.scan` | Проверки-сканирования. |
| `checkin.setup_scan` | Добавляется к первому сканированию после настройки. |
| `checkin.reason.connection`, `checkin.reason.event` | Добавляется к сканированию, которое запустило подключение приложения или изменение в приложении. |
| `setup.guide` | Интервью по настройке. |

Части, которые проверяет код, в этих файлах не лежат и лежать не могут: вступительная строка сводки («Write my morning brief for today.»), строка сканирования («Check-in scan.»), ответы «Quiet day» и `NOTHING_NEW` и фраза «You're all set.» в итоге настройки. Сервер добавляет их вокруг текста, и проверка отклоняет файл, который их содержит. Длина текстов — от 20 до 8000 символов.

`node check.mjs` присваивает изменённому запросу следующую версию; `--check` завершается ошибкой, если `prompts.json` или `versions.json` устарели. Pull request, меняющий запрос, прогоняет оценки запросов на живой модели (`packages/evals/src/prompts.ts`, задача `prompts` в `.github/workflows/evals.yml`): тихая сводка по-прежнему начинается с «Quiet day», пустое сканирование по-прежнему отвечает `NOTHING_NEW`, а интервью по настройке по-прежнему открывается карточкой. Они запускаются и каждую ночь. Вручную:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Подпись

Сервер Casama проверяет `manifest.sig` — подпись Ed25519 в base64 над точными байтами `manifest.json` — открытым ключом каталога, а затем сверяет каждый читаемый им файл JSON с хэшами из манифеста. Чтобы подписать собственный каталог:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` — это PKCS8 PEM или сырое 32-байтовое начальное значение в base64; открытый ключ — это сырые 32 байта в base64. Храните закрытый ключ в секретах вашего CI, а не в репозитории.

## Читайте также

- [Формат шаблона бота](/develop/bot-templates)
- [Плагины](/develop/plugins)
- [Разработка с ИИ-агентами](/develop/agents): навык `casama-gallery` добавляет элементы за вас
