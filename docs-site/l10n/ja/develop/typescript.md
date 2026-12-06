# TypeScriptクライアント

`@casama/client`は、Casama用のTypeScriptとJavaScriptのライブラリです。[HTTP API](/develop/api)全体に対応した型付きのクライアントに加えて、ボットに頼んで返信を待つ、実行をリアルタイムで追う、承認を判断する、といったヘルパーを提供します。エディターがすべてのパス、パラメーター、フィールドを補完し、コンパイラーがチェックします。

型はAPIのOpenAPIドキュメントから生成され、リクエストは`fetch`の上に薄い型付きの層をかぶせた[openapi-fetch](https://openapi-ts.dev/openapi-fetch/)を通ります。`fetch`が動く場所ならどこでも動きます：Node 20以降、Bun、Deno、ブラウザー、エッジランタイム。

## インストール

```sh
npm i @casama/client
```

クライアントのバージョンは、サーバーの`api_version`（`GET /v1/config`から取得）にそろえてください。そのバージョンのサーバーのルートから生成されています。

## 接続する

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl`のデフォルトはCasama Cloudの`https://api.casama.ai`です。

| オプション | できること |
| --- | --- |
| `apiUrl` | サーバーのAPIアドレス |
| `token` | 固定のアクセストークン。`Authorization: Bearer`として送られます |
| `getToken` | リクエストのたびに呼ばれ、現在のトークンを返す関数。トークンが更新される場合に使います。 |
| `fetch` | テスト、プロキシ、再試行用の独自の`fetch` |
| `headers` | すべてのリクエストに付ける追加のヘッダー |

## サインイン

APIは、Casamaのサインイントークンを受け付けます。`GET /v1/config`で示されるSupabase Authサーバーのアクセストークンです（[認証](/develop/api#authentication)参照）。いちばん簡単に取得して最新に保つ方法は、`@supabase/supabase-js`を使うことです。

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

Supabaseがセッションを更新し、`getToken`がリクエストのたびに現在のトークンをクライアントに渡します。ちょっとしたスクリプトなら、コピーしたトークンを`token`に渡すだけで十分です。約1時間有効です。

ワークスペースのAPIキー（`ksk_...`）はHTTP APIでは使えません。[ホスト型MCPエンドポイント](/guide/mcp)と[Agent-to-Agent](/develop/a2a)の呼び出し用です。

## ワークスペースとボットを一覧表示する

生の呼び出しでは、[APIリファレンス](/api/)に載っているとおりのパスを指定します。`{ data, error, response }`を返します。

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## ボットに頼む

`ask`は会話を始め（または続け）、メッセージを送り、実行が終わるのを待って返信を返します。

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| オプション | できること |
| --- | --- |
| `conversationId` | この会話を続けます。指定しない場合、`ask`は新しい会話を始めます。 |
| `title` | 新しい会話のタイトル |
| `timeoutMs` | この時間が過ぎたら待つのをやめ（デフォルトは10分）、届いた分を`timedOut: true`付きで返します |
| `onEvent` | イベントが届くたびに呼ばれます。返信をリアルタイムで表示する場合などに使います |
| `onApproval` | ボットが承認を求めたときに呼ばれます（[下記](#approvals)参照） |
| `message` | `attachments`や`skills`など、メッセージの追加フィールド |
| `transport` | `sse`（デフォルト）は実行をストリーミングし、`poll`は`pollIntervalMs`ごとに新しいイベントを問い合わせます |
| `signal` | 途中でやめるための`AbortSignal` |

結果には、`text`（ボットの完了したメッセージのテキスト）、`run`（状態、トークン、費用、エラー）、`runId`、`conversationId`、`messageId`、受け取ったすべての`events`、`timedOut`が含まれます。各メッセージには`Idempotency-Key`が付くので、再試行しても二重に送られることはありません。

書かれていく返信をそのまま表示します。

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## 実行を追跡する

`watchRun`は、ほかの方法で始めた実行を追跡します。たとえば`POST /v1/conversations/{id}/messages`、ルーティン、別のアプリから始めた実行です。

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

- **まず追いつきます。** すでに起きたことをすべて受け取ってから、ライブのイベントを受け取ります。
- **順番どおり、1回ずつ。** イベントは`seq`の順に届き、重複はありません。
- **再接続します。** ストリームが切れると、バックオフ（250ミリ秒から倍々に、最大8秒）で再接続し、最後のイベントの後から再開します。8回続けて失敗する（`maxRetries`）と例外を投げます。404 `run_not_found`などのクライアントエラーでは、すぐに例外を投げます。
- **実行とともに終わります。** ループは、`run.completed`、`run.failed`、`run.cancelled`のあとに終わります。

`switch (e.type)`で、`e.payload`がそのイベントのフィールドに絞り込まれます。新しいサーバーは、このバージョンに載っていない種類のイベントを送ることがあるので、知らないものは無視してください。あとで再開するには、最後に処理した`seq`を`afterSeq`として渡します。各種類については[HTTP APIのページ](/develop/api#event-types)で説明しています。

## 承認

ボットがステップに人の承認を必要とすると、実行は`approval.requested`イベントで待ちます。`ask`に`onApproval`関数を渡すと、代わりに答えます。

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

`{ decision: "approved", alwaysAllow: true }`を返すと、そのボットのそのツールについては今後確認しなくなります。拒否するとそのステップだけが失敗します。`onApproval`がない場合、`ask`は実行が待ち始めた時点で、`pendingApproval`にリクエストを入れて返ります。あとで`decideApproval`で判断してください。

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

待っているものは`casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`で一覧表示できます。[自律性と承認](/guide/autonomy)をご覧ください。

## 実行をキャンセルする

```ts
await casama.cancelRun(runId);
```

実行は約2秒以内に止まり、`watchRun`は`run.cancelled`で終わります。

## サイトとドメイン

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

ほかに`sites.list`、`sites.checkAddress`、`sites.unpublish`、`domains.list`、`domains.get`、`domains.setSite`、`domains.disconnect`、`domains.search`（名前と価格。購入はアプリで行います）もあります。[サイトとドメイン](/guide/sites-and-domains)をご覧ください。

## パック

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

ほかに`packs.list`、`packs.checkUpdate`、`packs.update`、`packs.remove`（`{ deleteBots: true }`でない限りボットは残ります）、`packs.export`、`packs.share`もあります。[パック](/develop/packs)をご覧ください。

## エラー

ヘルパー（`ask`、`watchRun`、`decideApproval`、`cancelRun`、`sites`、`domains`）は、APIの[問題詳細](/develop/api#errors)から作られた`CasamaError`を投げます。安定している`code`で照合してください。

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

| フィールド | 意味 |
| --- | --- |
| `status` | HTTPステータス |
| `code` | `bot_not_found`や`rate_limited`などの安定したコード。応答が問題詳細の形式でなかった場合（プロキシのエラーページなど）は`http_502`などになります。 |
| `detail`, `title` | 人向けの文章 |
| `errors` | `validation_failed`の場合：不正なフィールドごとに1件 |
| `retryAfter` | 429の場合：待つ秒数 |
| `requestId` | `x-request-id`。問題を報告するときに添えてください |

生の呼び出しは、APIのエラーで例外を投げず、`error`を返します。`casama.unwrap`で包むと、`data`を受け取るか、`CasamaError`が投げられます。

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## 生の型付き呼び出し

[APIリファレンス](/api/)にあるそれ以外のものは、すべて生の呼び出しです。`GET`、`POST`、`PUT`、`PATCH`、`DELETE`で、パスのパラメーターと本文がスキーマと照合されます。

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

スキーマの型もエクスポートされているので、自分の関数で使えます。

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api`は、内部で使われているopenapi-fetchのクライアントです。ログや再試行などのミドルウェアに使えます：`casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`。

## 関連ページ

- [HTTP API](/develop/api)：認証、エラー、イベントのプロトコル
- [APIリファレンス](/api/)：すべてのエンドポイント。どれもここでは生の呼び出しです
- [Dart SDK](/develop/sdk)：DartとFlutter向けの同等のもの
- [ホスト型MCP](/guide/mcp)：コードなしでAIアプリからボットを使う
