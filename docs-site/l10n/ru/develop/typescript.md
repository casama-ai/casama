# Клиент TypeScript

`@casama/client` — это библиотека TypeScript и JavaScript для Casama. Она даёт типизированный клиент для всего [HTTP API](/develop/api), а также помощники, чтобы спросить бота и дождаться его ответа, следить за запуском в реальном времени и принимать решения по одобрениям. Редактор подсказывает каждый путь, параметр и поле, а компилятор их проверяет.

Типы генерируются из документа OpenAPI для API, а запросы идут через [openapi-fetch](https://openapi-ts.dev/openapi-fetch/) — тонкий типизированный слой поверх `fetch`. Он работает везде, где есть `fetch`: Node 20 и новее, Bun, Deno, браузеры и граничные среды выполнения.

## Установка

```sh
npm i @casama/client
```

Держите версию клиента в соответствии с `api_version` вашего сервера (из `GET /v1/config`): клиент сгенерирован по маршрутам именно этой версии сервера.

## Подключение

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` по умолчанию указывает на Casama Cloud, `https://api.casama.ai`.

| Параметр | Что делает |
| --- | --- |
| `apiUrl` | Адрес API сервера |
| `token` | Фиксированный токен доступа, отправляется как `Authorization: Bearer` |
| `getToken` | Функция, которая вызывается перед каждым запросом, чтобы получить текущий токен. Используйте её, если токены обновляются. |
| `fetch` | Ваш собственный `fetch`, для тестов, прокси или повторных попыток |
| `headers` | Дополнительные заголовки для каждого запроса |

## Вход

API принимает токен входа в Casama: токен доступа от сервера Supabase Auth, указанного в `GET /v1/config` (см. [Аутентификация](/develop/api#authentication)). Проще всего получить его и поддерживать актуальным через `@supabase/supabase-js`:

```ts
import { createClient } from "@supabase/supabase-js";
import { createCasamaClient } from "@casama/client";

const apiUrl = "https://casama.example.com";
const { data: config } = await createCasamaClient({ apiUrl }).GET("/v1/config");
const supabase = createClient(config!.supabase_url, config!.supabase_anon_key);
await supabase.auth.signInWithPassword({ email: "ana@example.com", password: "correct-horse-battery" });

const casama = createCasamaClient({
  apiUrl,
  getToken: async () => (await supabase.auth.getSession()).data.session?.access_token,
});
```

Supabase обновляет сессию за вас, а `getToken` передаёт клиенту текущий токен при каждом запросе. Для быстрого скрипта достаточно `token` со скопированным токеном; он действует около часа.

API-ключи рабочего пространства (`ksk_...`) в HTTP API не работают. Они предназначены для [размещённой конечной точки MCP](/guide/mcp) и вызовов [агент–агент](/develop/a2a).

## Список рабочих пространств и ботов

Необработанные вызовы указывают путь так, как он записан в [справочнике API](/api/). Они возвращают `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Спросить бота

`ask` начинает разговор (или продолжает существующий), отправляет ваше сообщение, ждёт окончания запуска и возвращает ответ:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Параметр | Что делает |
| --- | --- |
| `conversationId` | Продолжить этот разговор. Без него `ask` начинает новый. |
| `title` | Название нового разговора |
| `timeoutMs` | Перестать ждать через это время (по умолчанию 10 минут) и вернуть то, что пришло, с `timedOut: true` |
| `onEvent` | Вызывается для каждого события по мере его появления, например чтобы выводить ответ в реальном времени |
| `onApproval` | Вызывается, когда бот просит одобрения (см. [ниже](#approvals)) |
| `message` | Дополнительные поля сообщения, например `attachments` или `skills` |
| `transport` | `sse` (по умолчанию) передаёт запуск потоком; `poll` запрашивает новые события каждые `pollIntervalMs` |
| `signal` | `AbortSignal`, чтобы отказаться раньше |

В результате есть `text` (текст завершённых сообщений бота), `run` (статус, токены, стоимость и возможная ошибка), `runId`, `conversationId`, `messageId`, все увиденные `events` и `timedOut`. Каждое сообщение несёт `Idempotency-Key`, поэтому повторная попытка никогда не отправит его дважды.

Вывод ответа по мере его написания:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Наблюдение за запуском

`watchRun` следит за запуском, который вы начали другим способом, например через `POST /v1/conversations/{id}/messages`, сценарий или другое приложение:

```ts
for await (const e of casama.watchRun(runId)) {
  switch (e.type) {
    case "message.delta":
      process.stdout.write(e.payload.text);
      break;
    case "tool.started":
      console.log(`\n[tool] ${e.payload.tool}`);
      break;
    case "run.failed":
      console.log(`\nFailed: ${e.payload.message} (${e.payload.error_code})`);
      break;
  }
}
```

- **Сначала догоняет.** Вы получаете всё, что уже произошло, а затем живые события по мере их появления.
- **По порядку и по одному разу.** События приходят по `seq`, без повторов.
- **Переподключения.** Если поток обрывается, он переподключается с задержкой (250 мс, удваивается до 8 секунд) и продолжает после последнего события. После 8 неудач подряд (`maxRetries`) выбрасывается ошибка. Ошибки клиента, например 404 `run_not_found`, выбрасываются сразу.
- **Заканчивается вместе с запуском.** Цикл заканчивается после `run.completed`, `run.failed` или `run.cancelled`.

`switch (e.type)` сужает `e.payload` до полей этого события. Более новый сервер может присылать типы событий, которых нет в этой версии; игнорируйте то, чего не знаете. Чтобы продолжить позже, передайте последний обработанный `seq` как `afterSeq`. Каждый тип описан на [странице HTTP API](/develop/api#event-types).

## Одобрения

Когда боту нужно, чтобы человек одобрил шаг, запуск ждёт события `approval.requested`. Передайте `ask` функцию `onApproval`, и она ответит за вас:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Верните `{ decision: "approved", alwaysAllow: true }`, чтобы больше не спрашивать об этом инструменте для этого бота. Отказ приводит к сбою только этого шага. Без `onApproval` `ask` возвращается, как только запуск начинает ждать, оставляя запрос в `pendingApproval`; решите его позже через `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Список всего, что ждёт, можно получить через `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. См. [Самостоятельность и одобрения](/guide/autonomy).

## Отмена запуска

```ts
await casama.cancelRun(runId);
```

Запуск останавливается примерно за две секунды, и `watchRun` завершается событием `run.cancelled`.

## Сайты и домены

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Также доступны `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` и `domains.search` (названия и цены; покупка выполняется в приложении). См. [Сайты и домены](/guide/sites-and-domains).

## Наборы

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Также доступны `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (боты остаются, если не указано `{ deleteBots: true }`), `packs.export` и `packs.share`. См. [Наборы](/develop/packs).

## Ошибки

Помощники (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) выбрасывают `CasamaError`, построенный из [подробностей проблемы](/develop/api#errors) API. Опирайтесь на `code`, он стабилен:

```ts
import { CasamaError } from "@casama/client";

try {
  await casama.cancelRun(runId);
} catch (e) {
  if (e instanceof CasamaError && e.code === "run_finished") {
    console.log("Already done.");
  } else if (e instanceof CasamaError) {
    console.log(`${e.code}: ${e.detail ?? e.title}`);
    for (const f of e.errors) console.log(`  ${f.path}: ${f.message}`);
  } else {
    throw e; // a network error, not an API answer
  }
}
```

| Поле | Значение |
| --- | --- |
| `status` | Статус HTTP |
| `code` | Стабильный код, например `bot_not_found` или `rate_limited`. `http_502` и подобные, когда ответ не был подробностями проблемы (страница ошибки прокси). |
| `detail`, `title` | Фразы для людей |
| `errors` | Для `validation_failed`: по одной записи на каждое неверное поле |
| `retryAfter` | Для 429: сколько секунд ждать |
| `requestId` | `x-request-id`; указывайте его, когда сообщаете о проблеме |

Необработанные вызовы не выбрасывают ошибки API, а возвращают `error`. Оберните вызов в `casama.unwrap`, чтобы получить `data` или выброшенный `CasamaError`:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Необработанные типизированные вызовы

Всё остальное в [справочнике API](/api/) — это необработанный вызов: `GET`, `POST`, `PUT`, `PATCH` и `DELETE`, с параметрами пути и телом, проверенными по схеме.

```ts
const { data: conversation } = await casama.POST("/v1/conversations", {
  body: { bot_id: botId, title: "From TypeScript" },
});

const { data: sent } = await casama.POST("/v1/conversations/{id}/messages", {
  params: { path: { id: conversation!.id } },
  headers: { "idempotency-key": crypto.randomUUID() },
  body: { text: "Summarise this week's tickets." },
});

const { data: page } = await casama.GET("/v1/runs/{id}/events", {
  params: { path: { id: sent!.run_id }, query: { after_seq: 0, limit: 500 } },
});
```

Типы схемы тоже экспортируются, для ваших собственных функций:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` — это базовый клиент openapi-fetch для промежуточного ПО, такого как журналирование или повторные попытки: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Читайте также

- [HTTP API](/develop/api): аутентификация, ошибки и протокол событий
- [Справочник API](/api/): каждая конечная точка — здесь это необработанный вызов
- [Dart SDK](/develop/sdk): то же самое для Dart и Flutter
- [Размещённый MCP](/guide/mcp): используйте ботов из ИИ-приложений без кода
