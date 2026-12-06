# TypeScript 用戶端

`@casama/client` 是 Casama 的 TypeScript 和 JavaScript 程式庫。它提供涵蓋整個 [HTTP API](/develop/api) 的型別化用戶端，以及詢問機器人並等待回覆、即時追蹤執行和決定核准的輔助方法。你的編輯器會自動完成每個路徑、參數和欄位，編譯器也會檢查它們。

型別由 API 的 OpenAPI 文件產生，請求則透過 [openapi-fetch](https://openapi-ts.dev/openapi-fetch/) 送出，它是建構在 `fetch` 之上的輕量型別層。只要能執行 `fetch` 的地方就能使用：Node 20 或更新版本、Bun、Deno、瀏覽器和邊緣執行環境。

## 安裝

```sh
npm i @casama/client
```

請讓用戶端的版本與你伺服器的 `api_version`（來自 `GET /v1/config`）保持一致：它是由該伺服器版本的路由產生的。

## 連接

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` 預設為 Casama Cloud，`https://api.casama.ai`。

| 選項 | 功能 |
| --- | --- |
| `apiUrl` | 伺服器的 API 位址 |
| `token` | 固定的存取 Token，以 `Authorization: Bearer` 傳送 |
| `getToken` | 每次請求前呼叫以取得目前 Token 的函式。Token 會重新整理時請使用它。 |
| `fetch` | 你自己的 `fetch`，用於測試、代理或重試 |
| `headers` | 每次請求都附加的額外標頭 |

## 登入

API 接受 Casama 登入 Token：也就是來自 `GET /v1/config` 中指定之 Supabase Auth 伺服器的存取 Token（請參閱 [驗證](/develop/api#authentication)）。取得 Token 並保持其有效的最簡單方式是 `@supabase/supabase-js`：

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

Supabase 會幫你重新整理工作階段，而 `getToken` 會在每次請求時把目前的 Token 交給用戶端。如果只是快速寫個指令碼，用你複製來的 Token 設定 `token` 就夠了；它大約可以用一小時。

工作區 API 金鑰（`ksk_...`）不能用於 HTTP API。它們是給 [代管 MCP 端點](/guide/mcp) 和 [Agent 對 Agent](/develop/a2a) 呼叫使用的。

## 列出工作區和機器人

原始呼叫會使用 [API 參考](/api/) 中所列的路徑。它們會傳回 `{ data, error, response }`：

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## 詢問機器人

`ask` 會開始一段對話（或延續對話）、傳送你的訊息、等待執行結束，然後傳回回覆：

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| 選項 | 功能 |
| --- | --- |
| `conversationId` | 延續這段對話。若未指定，`ask` 會開始新的對話。 |
| `title` | 新對話的標題 |
| `timeoutMs` | 等待超過這段時間後停止（預設 10 分鐘），並傳回已收到的內容，附上 `timedOut: true` |
| `onEvent` | 每個事件送達時都會呼叫，例如用來即時印出回覆 |
| `onApproval` | 機器人請求核准時呼叫（請見 [下文](#approvals)） |
| `message` | 額外的訊息欄位，例如 `attachments` 或 `skills` |
| `transport` | `sse`（預設）以串流接收執行過程；`poll` 每隔 `pollIntervalMs` 請求一次新事件 |
| `signal` | 用來提早放棄的 `AbortSignal` |

結果包含 `text`（機器人已完成訊息的文字）、`run`（狀態、Token、費用和任何錯誤）、`runId`、`conversationId`、`messageId`、它看到的所有 `events`，以及 `timedOut`。每則訊息都帶有 `Idempotency-Key`，所以重試絕不會重複傳送。

在回覆撰寫時即時印出：

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## 監看執行

`watchRun` 會追蹤你以其他方式啟動的執行，例如來自 `POST /v1/conversations/{id}/messages`、例行任務或其他 App：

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

- **先補齊。** 你會先收到所有已發生的事件，接著在事件發生時即時收到。
- **依序且只送一次。** 事件依 `seq` 順序送達，不會重複。
- **自動重新連線。** 如果串流中斷，它會以退避方式重新連線（250 ms，每次加倍，最多 8 秒），並從最後一個事件之後繼續。連續失敗 8 次後（`maxRetries`）會擲出錯誤。用戶端錯誤（例如 404 `run_not_found`）會立即擲出。
- **隨執行一起結束。** 迴圈會在 `run.completed`、`run.failed` 或 `run.cancelled` 之後結束。

`switch (e.type)` 會將 `e.payload` 縮小為該事件的欄位。較新的伺服器可能會送出這個版本沒有列出的事件類型；忽略你不認得的即可。若之後要繼續，請將你最後處理的 `seq` 作為 `afterSeq` 傳入。[HTTP API 頁面](/develop/api#event-types) 說明了每種類型。

## 核准

當機器人需要有人核准某個步驟時，執行會等待 `approval.requested` 事件。為 `ask` 提供 `onApproval` 函式，它就會幫你回應：

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

傳回 `{ decision: "approved", alwaysAllow: true }`，這個機器人以後使用該工具時就不再詢問。拒絕只會讓該步驟失敗。若沒有 `onApproval`，`ask` 會在執行開始等待時立即返回，請求會放在 `pendingApproval` 中；之後再用 `decideApproval` 決定：

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

用 `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })` 列出所有等待中的項目。請參閱 [自主程度與核准](/guide/autonomy)。

## 取消執行

```ts
await casama.cancelRun(runId);
```

執行會在約兩秒內停止，`watchRun` 會以 `run.cancelled` 結束。

## 網站與網域

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

另外還有 `sites.list`、`sites.checkAddress`、`sites.unpublish`、`domains.list`、`domains.get`、`domains.setSite`、`domains.disconnect` 和 `domains.search`（名稱和價格；購買需在 App 中進行）。請參閱 [網站與網域](/guide/sites-and-domains)。

## 組合包

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

另外還有 `packs.list`、`packs.checkUpdate`、`packs.update`、`packs.remove`（除非指定 `{ deleteBots: true }`，否則機器人會保留）、`packs.export` 和 `packs.share`。請參閱 [組合包](/develop/packs)。

## 錯誤

輔助方法（`ask`、`watchRun`、`decideApproval`、`cancelRun`、`sites`、`domains`）會擲出 `CasamaError`，它是根據 API 的 [problem details](/develop/api#errors) 建立的。請比對固定不變的 `code`：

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

| 欄位 | 意義 |
| --- | --- |
| `status` | HTTP 狀態 |
| `code` | 固定的代碼，例如 `bot_not_found` 或 `rate_limited`。當回應不是 problem details 時（例如代理伺服器的錯誤頁面），則為 `http_502` 之類的代碼。 |
| `detail`、`title` | 給人看的說明文字 |
| `errors` | 用於 `validation_failed`：每個錯誤欄位一筆 |
| `retryAfter` | 用於 429：需要等待的秒數 |
| `requestId` | `x-request-id`；回報問題時請附上它 |

原始呼叫遇到 API 錯誤時不會擲出例外，而是傳回 `error`。用 `casama.unwrap` 包住呼叫，即可取得 `data`，或在出錯時擲出 `CasamaError`：

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## 原始型別化呼叫

[API 參考](/api/) 中的其他所有內容都是原始呼叫：`GET`、`POST`、`PUT`、`PATCH` 和 `DELETE`，路徑的參數和內容都會依結構描述檢查。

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

結構描述的型別也有匯出，可供你自己的函式使用：

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` 是底層的 openapi-fetch 用戶端，可用於紀錄或重試等中介軟體：`casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`。

## 相關內容

- [HTTP API](/develop/api)：驗證、錯誤和事件協定
- [API 參考](/api/)：所有端點，每個在這裡都是一個原始呼叫
- [Dart SDK](/develop/sdk)：Dart 和 Flutter 的同類工具
- [代管 MCP](/guide/mcp)：不用寫程式就能從 AI 應用程式使用機器人
