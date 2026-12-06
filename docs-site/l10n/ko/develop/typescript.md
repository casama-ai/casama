# TypeScript 클라이언트

`@casama/client`는 Casama용 TypeScript 및 JavaScript 라이브러리예요. [HTTP API](/develop/api) 전체에 대한 타입 지정 클라이언트와 함께, 봇에게 묻고 답을 기다리기, 실행을 실시간으로 따라가기, 승인 결정하기를 돕는 도우미를 제공해요. 에디터가 모든 경로, 매개변수, 필드를 자동 완성하고 컴파일러가 검사해요.

타입은 API의 OpenAPI 문서로 생성되고, 요청은 `fetch` 위의 얇은 타입 계층인 [openapi-fetch](https://openapi-ts.dev/openapi-fetch/)를 거쳐요. `fetch`가 있는 곳이면 어디서든 실행돼요: Node 20 이상, Bun, Deno, 브라우저, 엣지 런타임.

## 설치

```sh
npm i @casama/client
```

클라이언트 버전을 서버의 `api_version`(`GET /v1/config`에서 확인)과 맞춰 두세요. 클라이언트는 그 서버 버전의 경로로 생성돼요.

## 연결하기

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` 기본값은 Casama Cloud, `https://api.casama.ai`예요.

| 옵션 | 하는 일 |
| --- | --- |
| `apiUrl` | 서버의 API 주소 |
| `token` | `Authorization: Bearer`로 보내는 고정 액세스 토큰 |
| `getToken` | 요청할 때마다 현재 토큰을 얻기 위해 호출하는 함수. 토큰이 갱신될 때 쓰세요. |
| `fetch` | 테스트, 프록시, 재시도용 사용자 지정 `fetch` |
| `headers` | 모든 요청에 붙는 추가 헤더 |

## 로그인하기

API는 Casama 로그인 토큰을 받아요. `GET /v1/config`에 나온 Supabase Auth 서버에서 받은 액세스 토큰이에요([인증](/develop/api#authentication) 참고). 토큰을 받고 최신 상태로 유지하는 가장 쉬운 방법은 `@supabase/supabase-js`예요.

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

Supabase가 세션을 대신 갱신하고, `getToken`이 요청할 때마다 현재 토큰을 클라이언트에 넘겨요. 간단한 스크립트라면 복사한 토큰을 `token`에 넣는 것으로 충분해요. 약 1시간 동안 유효해요.

워크스페이스 API 키(`ksk_...`)는 HTTP API에서 작동하지 않아요. 이 키는 [호스팅 MCP 엔드포인트](/guide/mcp)와 [에이전트 간 통신](/develop/a2a) 호출용이에요.

## 워크스페이스와 봇 나열하기

원시 호출은 [API 레퍼런스](/api/)에 나온 그대로 경로를 지정해요. `{ data, error, response }`를 돌려줘요.

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## 봇에게 묻기

`ask`는 대화를 시작하거나 이어 가고, 메시지를 보내고, 실행이 끝날 때까지 기다린 뒤 답장을 돌려줘요.

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| 옵션 | 하는 일 |
| --- | --- |
| `conversationId` | 이 대화를 이어 가요. 없으면 `ask`가 새 대화를 시작해요. |
| `title` | 새 대화의 제목 |
| `timeoutMs` | 이 시간이 지나면(기본값 10분) 기다리기를 멈추고 도착한 내용을 `timedOut: true`와 함께 돌려줘요 |
| `onEvent` | 이벤트가 도착할 때마다 호출돼요. 예를 들어 답장을 실시간으로 출력할 때 써요 |
| `onApproval` | 봇이 승인을 요청할 때 호출돼요([아래](#approvals) 참고) |
| `message` | `attachments`나 `skills` 같은 추가 메시지 필드 |
| `transport` | `sse`(기본값)는 실행을 스트리밍하고, `poll`은 `pollIntervalMs`마다 새 이벤트를 요청해요 |
| `signal` | 일찍 포기할 때 쓰는 `AbortSignal` |

결과에는 `text`(봇이 완료한 메시지의 텍스트), `run`(상태, 토큰, 비용, 오류), `runId`, `conversationId`, `messageId`, 받은 모든 `events`, `timedOut`이 있어요. 각 메시지에는 `Idempotency-Key`가 붙으므로, 다시 시도해도 두 번 보내지 않아요.

답장을 작성되는 대로 출력하기:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## 실행 지켜보기

`watchRun`은 다른 방법으로 시작한 실행을 따라가요. 예를 들어 `POST /v1/conversations/{id}/messages`, 루틴, 다른 앱에서 시작한 실행이에요.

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

- **먼저 따라잡아요.** 이미 일어난 모든 일을 받은 다음, 실시간 이벤트를 받아요.
- **순서대로, 한 번씩.** 이벤트는 `seq` 순서로 반복 없이 도착해요.
- **다시 연결해요.** 스트림이 끊기면 백오프(250ms부터 두 배씩 최대 8초)로 다시 연결하고 마지막 이벤트 이후부터 이어 가요. 연속으로 8번(`maxRetries`) 실패하면 예외를 던져요. 404 `run_not_found` 같은 클라이언트 오류는 즉시 던져요.
- **실행과 함께 끝나요.** 루프는 `run.completed`, `run.failed` 또는 `run.cancelled` 후에 끝나요.

`switch (e.type)`은 `e.payload`를 해당 이벤트의 필드로 좁혀요. 새 서버는 이 버전에 없는 이벤트 유형을 보낼 수 있으니, 모르는 유형은 무시하세요. 나중에 이어 가려면 마지막으로 처리한 `seq`를 `afterSeq`로 넘기세요. 각 유형은 [HTTP API 페이지](/develop/api#event-types)에 설명되어 있어요.

## 승인

봇에게 단계를 승인할 사람이 필요하면 실행은 `approval.requested` 이벤트에서 기다려요. `ask`에 `onApproval` 함수를 주면 대신 응답해요.

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

`{ decision: "approved", alwaysAllow: true }`를 돌려주면 그 봇에서 그 도구에 대해 더 이상 묻지 않아요. 거절하면 그 단계만 실패해요. `onApproval`이 없으면 `ask`는 실행이 기다리기 시작하는 즉시 `pendingApproval`에 요청을 담아 돌아와요. 나중에 `decideApproval`로 결정하세요.

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

대기 중인 모든 항목은 `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`로 나열해요. [자율성과 승인](/guide/autonomy)을 참고하세요.

## 실행 취소하기

```ts
await casama.cancelRun(runId);
```

실행은 약 2초 안에 멈추고 `watchRun`은 `run.cancelled`로 끝나요.

## 사이트와 도메인

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

그 밖에 `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect`, `domains.search`(이름과 가격. 구매는 앱에서 해요)도 있어요. [사이트와 도메인](/guide/sites-and-domains)을 참고하세요.

## 팩

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

그 밖에 `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove`(`{ deleteBots: true }`가 아니면 봇은 남아요), `packs.export`, `packs.share`도 있어요. [팩](/develop/packs)을 참고하세요.

## 오류

도우미(`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`)는 API의 [problem details](/develop/api#errors)로 만든 `CasamaError`를 던져요. 고정된 값인 `code`로 비교하세요.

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

| 필드 | 의미 |
| --- | --- |
| `status` | HTTP 상태 |
| `code` | `bot_not_found`나 `rate_limited` 같은 고정 코드. 응답이 problem details가 아니면(프록시의 오류 페이지) `http_502` 등이에요. |
| `detail`, `title` | 사람이 읽는 문장 |
| `errors` | `validation_failed`일 때: 잘못된 필드마다 하나씩 |
| `retryAfter` | 429일 때: 기다릴 초 |
| `requestId` | `x-request-id`. 문제를 신고할 때 함께 알려 주세요 |

원시 호출은 API 오류에 예외를 던지지 않고 `error`를 돌려줘요. `casama.unwrap`으로 감싸면 `data`를 받거나 `CasamaError` 예외가 던져져요.

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## 타입 지정 원시 호출

[API 레퍼런스](/api/)의 나머지는 모두 원시 호출이에요. `GET`, `POST`, `PUT`, `PATCH`, `DELETE`로, 경로의 매개변수와 본문을 스키마와 대조해 검사해요.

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

스키마 타입도 내보내므로 직접 만든 함수에 쓸 수 있어요.

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api`는 기반이 되는 openapi-fetch 클라이언트로, 로깅이나 재시도 같은 미들웨어에 써요: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## 관련 문서

- [HTTP API](/develop/api): 인증, 오류, 이벤트 프로토콜
- [API 레퍼런스](/api/): 모든 엔드포인트. 여기서는 각각 원시 호출이에요
- [Dart SDK](/develop/sdk): Dart와 Flutter용 같은 기능
- [호스팅 MCP](/guide/mcp): 코드 없이 AI 앱에서 봇 쓰기
