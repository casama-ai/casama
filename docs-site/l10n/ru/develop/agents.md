# Разработка с ИИ-агентами

Если вы создаёте на Casama что-то с помощью агента для кода, такого как Claude Code, Codex или Cursor, дайте ему всё это, и он будет отвечать по настоящей документации и API, а не гадать. Все варианты бесплатны и не требуют аккаунта Casama.

| Что | Что получит ваш агент | Как подключить |
| --- | --- | --- |
| [Набор для агентов](#the-agent-kit) | Навыки для плагинов, API, A2A, шаблонов ботов, галереи и репозитория Casama, а также сервер документации | Одна команда в Claude Code |
| [Сервер документации (MCP)](#the-docs-server) | Поиск по документации, чтение любой страницы, поиск любой операции API | Один URL |
| [Документация в Markdown](#docs-as-markdown) | `llms.txt`, копия каждой страницы в Markdown, документ OpenAPI | Ничего |
| [Галерея](#check-the-gallery-first) | Готовые навыки, приложения, сценарии, боты, плагины и стили, которые стоит использовать, прежде чем делать своё | `gallery_search` или обычный JSON |
| [Стартовые проекты](#starter-projects) | Плагин, навык, бот или сценарий, с которого можно начать, вместе с `AGENTS.md` | `casama init` |
| [Проверка плагина](#check-a-plugin) | Те же проверки, что Casama выполняет при установке | `npx @casama/plugin-check` |
| [Клиент для TypeScript](/develop/typescript) | Типизированные вызовы для каждого маршрута API | `npm i @casama/client` |

## Набор для агентов

Набор для агентов — это набор навыков, по одному на каждую задачу, плюс сервер документации. В навыке собраны точные форматы, ограничения и шаги для его задачи, а агент загружает его, только когда задача того требует.

| Навык | Для чего |
| --- | --- |
| `casama-overview` | Что такое Casama, её понятия, где лежит документация и какой навык загрузить следующим |
| `casama-plugin` | Написать, проверить и опубликовать [плагин](/develop/plugins) |
| `casama-api` | Работа с [HTTP API](/develop/api): вход, чат с ботом, отслеживание запусков, одобрения, [вебхуки](/develop/webhooks), SDK и CLI |
| `casama-a2a` | Опубликовать бота по [A2A](/develop/a2a) или вызвать внешнего агента |
| `casama-bot-template` | [Шаблоны ботов](/develop/bot-templates), а также [сценарии и навыки в виде файлов](/develop/workspace-files) |
| `casama-gallery` | Добавление приложений, навыков, стартовых ботов, идей сценариев, плагинов и тем в [галерею](https://gallery.casama.ai) |
| `casama-sites` | Публикация страниц как [сайтов](/guide/sites-and-domains) по их собственному адресу, подключение доменов, чтение DNS-записей и состояний |
| `casama-contribute` | Изменение самой Casama. См. также [Участие в разработке Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor и другие инструменты:** скопируйте папки из [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) туда, где ваш инструмент ищет навыки (для Codex это `~/.codex/skills`), и добавьте сервер документации, описанный ниже.

**Бот Casama:** набор — это ещё и плагин Casama. В настройках бота в разделе **Плагины** вставьте `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## Сервер документации

`https://api.casama.ai/mcp/docs` — это MCP-сервер (Streamable HTTP) с инструментами для документации. Входить в аккаунт не нужно, и он не видит ни один аккаунт.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) и другие инструменты, которые принимают JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Инструмент | Что делает |
| --- | --- |
| `search_docs` | Ищет по документации по ключевым словам и возвращает самые подходящие разделы |
| `read_doc` | Одна страница в Markdown или один её раздел |
| `list_doc_pages` | Все страницы с заголовками и адресами |
| `get_api_operation` | Находит операции API по operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) или ключевым словам и показывает их параметры, тело запроса и ответы в виде типов |

Локальный сервер, `npx -y @casama/mcp`, имеет те же инструменты плюс `check_plugin` и `gallery_search`, а после входа ещё и инструменты для работы с вашими ботами. С `--docs-only` он работает без входа. См. [Подключение ИИ-приложений](/guide/mcp#docs-tools-for-building-on-casama).

Сервер, развёрнутый на своём сервере, тоже отвечает по адресу `/mcp/docs`, используя документацию, которая поставляется вместе с ним.

## Документация в Markdown

| Адрес | Что там |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Указатель всех страниц с кратким описанием в одну строку и ссылкой на Markdown-версию ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Любая страница в Markdown: добавьте `.md` к её адресу, например [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Все страницы в одном файле, около 600 КБ |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | HTTP API в формате OpenAPI 3.1. Ваш собственный сервер отдаёт свою версию по адресу `/openapi.json`. |

Кнопки вверху каждой страницы делают то же вручную: **Скопировать страницу** копирует её Markdown, а **Открыть в Claude** и **Открыть в ChatGPT** запускают чат, который её читает.

## Сначала загляните в галерею

Прежде чем агент напишет новый навык, бота, сценарий, плагин или стиль, пусть заглянет в [галерею](https://gallery.casama.ai): возможно, это уже кто-то сделал, а элемент из галереи приходит проверенным и готовым к добавлению.

- **MCP:** инструмент `gallery_search` из `npx -y @casama/mcp` принимает обычные слова и, при желании, виды для поиска (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Он возвращает лучшие совпадения с указанием, к чему у каждого есть доступ, что ему нужно, и со ссылкой на его страницу.
- **Терминал:** `casama gallery search "summarize unread email"`, либо начните с бота или плагина через `casama init --from-gallery bot/<id>` (или `plugin/<id>`). См. [CLI](/develop/cli#the-gallery-gallery).
- **Обычный JSON**, без входа:

| Файл | Что внутри |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Темы, цветовые схемы, обои и навыки |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Приложения, к которым могут подключаться боты |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Стартовые боты |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Идеи сценариев |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Проверенные плагины, каждый закреплён за конкретным коммитом |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Стартовые наборы из элементов, которые подходят друг к другу |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Авторы и их элементы |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | SHA-256 каждого файла выше, подписанный Ed25519 в `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Сколько человек пользуются каждым элементом, что набирает популярность и как часто его запуски завершаются, по ключу `<type>/<id>`. Малые числа не показываются. |

У каждого элемента есть страница `https://gallery.casama.ai/i/<type>/<id>/` с кнопкой **Открыть в Casama**. Форматы элементов описаны в разделе [Формат каталога галереи](/develop/gallery-format).

Боты внутри Casama делают то же самое: если человек просит о том, для чего у бота нет навыка или приложения, бот ищет в галерее и предлагает подходящее в виде карточки с кнопкой **Добавить**.

## Стартовые проекты

[CLI](/develop/cli) создаёт заготовку, которая уже проходит проверки Casama:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

В каждую входит `AGENTS.md`: в нём агенту для кода рассказано о правилах формата, о том, как проверять работу и где лежит документация. `init` не требует входа и никогда не перезаписывает файлы, если вы не передали `--force`.

У примеров в репозитории он тоже есть: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) и [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Проверка плагина

```sh
npx @casama/plugin-check . --strict
```

Проверка запускает тот же код, что и Casama при установке плагина, и завершается с кодом 1, если Casama его отклонила бы (с `--strict` — и если что-то пропустила бы). Агенты могут запускать её после каждого изменения и исправлять то, о чём она сообщает. В CI используйте GitHub Action, как описано в разделе [Плагины](/develop/plugins#check-your-plugin).

## Советы по работе с агентом

- Попросите его сначала загрузить `casama-overview` или прочитать `llms.txt`, прежде чем что-либо планировать.
- Пусть ищет в галерее, прежде чем создавать навык, бота, сценарий или плагин.
- Для работы с API пусть ищет каждую операцию через `get_api_operation`, а не пишет тела запросов по памяти. API меняется от версии к версии, а документ OpenAPI не обманет.
- Направьте его на свой сервер: локальный MCP-сервер читает `CASAMA_API_URL`, а `/openapi.json` на вашем сервере в точности описывает то, что на нём работает.
- Для плагинов включите проверку плагина в цикл: написать, проверить, исправить, зафиксировать коммитом.

## Читайте также

- [HTTP API](/develop/api)
- [Плагины](/develop/plugins)
- [Подключение ИИ-приложений (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [Клиент для TypeScript](/develop/typescript)
