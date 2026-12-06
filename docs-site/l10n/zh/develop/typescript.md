# TypeScript 客户端

`@casama/client` 是 Casama 的 TypeScript 和 JavaScript 库。它为整个 [HTTP API](/develop/api) 提供类型化客户端，外加一些辅助方法：向机器人提问并等待回复、实时跟踪执行，以及处理批准。你的编辑器会补全每个路径、参数和字段，编译器会检查它们。

类型由 API 的 OpenAPI 文档生成，请求通过 [openapi-fetch](https://openapi-ts.dev/openapi-fetch/) 发出，它是 `fetch` 之上的一层轻量类型封装。凡是能运行 `fetch` 的地方都能运行它：Node 20 或更高版本、Bun、Deno、浏览器和边缘运行时。

## 安装

```sh
npm i @casama/client
```

请让客户端的版本与服务器的 `api_version`（来自 `GET /v1/config`）保持一致：它是根据该服务器版本的路由生成的。

## 连接

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` 默认为 Casama Cloud，即 `https://api.casama.ai`。

| 选项 | 作用 |
| --- | --- |
| `apiUrl` | 服务器的 API 地址 |
| `token` | 固定的访问令牌，以 `Authorization: Bearer` 发送 |
| `getToken` | 每次请求前调用、用于获取当前令牌的函数。令牌会刷新时使用它。 |
| `fetch` | 你自己的 `fetch`，用于测试、代理或重试 |
| `headers` | 每个请求上附加的请求头 |

## 登录

API 接受 Casama 登录令牌：即来自 `GET /v1/config` 中指定的 Supabase Auth 服务器的访问令牌（参见[身份验证](/develop/api#authentication)）。获取令牌并保持其有效的最简单方式是使用 `@supabase/supabase-js`：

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

Supabase 会替你刷新会话，`getToken` 会在每次请求时把当前令牌交给客户端。如果只是一个快速脚本，用 `token` 传入一个你复制来的令牌就够了；它的有效期约为一小时。

工作区 API 密钥（`ksk_...`）不能用于 HTTP API。它们用于[托管 MCP 端点](/guide/mcp)和 [Agent 间通信](/develop/a2a)调用。

## 列出工作区和机器人

原始调用使用 [API 参考](/api/)中所列的路径。它们返回 `{ data, error, response }`：

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## 向机器人提问

`ask` 会开始一个对话（或继续一个对话），发送你的消息，等待执行结束并返回回复：

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| 选项 | 作用 |
| --- | --- |
| `conversationId` | 继续此对话。不提供时，`ask` 会开始一个新对话。 |
| `title` | 新对话的标题 |
| `timeoutMs` | 等待这么久后停止等待（默认 10 分钟），返回已收到的内容，并带上 `timedOut: true` |
| `onEvent` | 每个事件到达时调用，例如用来实时输出回复 |
| `onApproval` | 机器人请求批准时调用（见[下文](#approvals)） |
| `message` | 额外的消息字段，例如 `attachments` 或 `skills` |
| `transport` | `sse`（默认）以流的形式接收执行；`poll` 每隔 `pollIntervalMs` 请求一次新事件 |
| `signal` | 用于提前放弃的 `AbortSignal` |

结果包含 `text`（机器人已完成消息的文本）、`run`（状态、Token、费用和任何错误）、`runId`、`conversationId`、`messageId`、它看到的所有 `events`，以及 `timedOut`。每条消息都带有 `Idempotency-Key`，因此重试绝不会重复发送。

边写边输出回复：

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## 关注执行

`watchRun` 用来跟踪以其他方式启动的执行，例如通过 `POST /v1/conversations/{id}/messages`、例行任务或其他应用启动的：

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

- **先补齐。** 你会先收到已经发生的所有事件，然后在实时事件到来时接收它们。
- **按顺序，只一次。** 事件按 `seq` 到达，不会重复。
- **自动重连。** 如果流断开，它会以退避方式重连（250 ms，逐次翻倍，最长 8 秒），并从最后一个事件之后继续。连续失败 8 次（`maxRetries`）后会抛出错误。客户端错误（例如 404 `run_not_found`）会立即抛出。
- **随执行结束。** 循环会在 `run.completed`、`run.failed` 或 `run.cancelled` 之后结束。

`switch (e.type)` 会把 `e.payload` 收窄为该事件的字段。较新的服务器可能会发送此版本未列出的事件类型；忽略你不认识的即可。如果之后要继续，把你处理过的最后一个 `seq` 作为 `afterSeq` 传入。[HTTP API 页面](/develop/api#event-types)介绍了每种类型。

## 批准

当机器人需要有人批准某个步骤时，执行会在 `approval.requested` 事件上等待。给 `ask` 提供一个 `onApproval` 函数，它就会替你作答：

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

返回 `{ decision: "approved", alwaysAllow: true }` 后，该机器人使用该工具时将不再询问。拒绝只会让这一步失败。没有 `onApproval` 时，`ask` 会在执行开始等待时立即返回，请求放在 `pendingApproval` 中；之后用 `decideApproval` 处理：

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

用 `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })` 列出所有待处理的批准。参见[自主程度与批准](/guide/autonomy)。

## 取消执行

```ts
await casama.cancelRun(runId);
```

执行会在约两秒内停止，`watchRun` 会以 `run.cancelled` 结束。

## 网站与域名

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

此外还有 `sites.list`、`sites.checkAddress`、`sites.unpublish`、`domains.list`、`domains.get`、`domains.setSite`、`domains.disconnect` 和 `domains.search`（名称和价格；购买在应用中进行）。参见[网站与域名](/guide/sites-and-domains)。

## 组合包

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

此外还有 `packs.list`、`packs.checkUpdate`、`packs.update`、`packs.remove`（除非传入 `{ deleteBots: true }`，否则机器人会保留）、`packs.export` 和 `packs.share`。参见[组合包](/develop/packs)。

## 错误

辅助方法（`ask`、`watchRun`、`decideApproval`、`cancelRun`、`sites`、`domains`）会抛出 `CasamaError`，它根据 API 的[问题详情](/develop/api#errors)构建。请根据稳定的 `code` 进行匹配：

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

| 字段 | 含义 |
| --- | --- |
| `status` | HTTP 状态 |
| `code` | 稳定的代码，例如 `bot_not_found` 或 `rate_limited`。如果响应不是问题详情格式（例如代理的错误页面），则为 `http_502` 之类。 |
| `detail`、`title` | 给人看的句子 |
| `errors` | 用于 `validation_failed`：每个有问题的字段一条 |
| `retryAfter` | 用于 429：需要等待的秒数 |
| `requestId` | `x-request-id`；报告问题时请附上它 |

原始调用遇到 API 错误时不会抛出，而是返回 `error`。用 `casama.unwrap` 包装后，可以得到 `data` 或抛出的 `CasamaError`：

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## 原始类型化调用

[API 参考](/api/)中的其他所有内容都是原始调用：`GET`、`POST`、`PUT`、`PATCH` 和 `DELETE`，路径参数和请求体都会按数据结构检查。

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

数据结构类型也会导出，供你自己的函数使用：

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` 是底层的 openapi-fetch 客户端，可用于日志或重试等中间件：`casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`。

## 相关内容

- [HTTP API](/develop/api)：身份验证、错误和事件协议
- [API 参考](/api/)：所有端点，每个在这里都是一个原始调用
- [Dart SDK](/develop/sdk)：面向 Dart 和 Flutter 的同类库
- [托管 MCP](/guide/mcp)：无需代码即可在 AI 应用中使用机器人
