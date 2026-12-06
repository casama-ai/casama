# Client TypeScript

`@casama/client` là thư viện TypeScript và JavaScript cho Casama. Thư viện cung cấp client có kiểu cho toàn bộ [HTTP API](/develop/api), cùng các helper để hỏi bot và chờ câu trả lời, theo dõi lượt chạy trực tiếp và quyết định phê duyệt. Trình soạn thảo của bạn tự hoàn thành mọi đường dẫn, tham số và trường, và trình biên dịch kiểm tra chúng.

Các kiểu được sinh từ tài liệu OpenAPI của API, và yêu cầu đi qua [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), một lớp mỏng có kiểu bọc quanh `fetch`. Thư viện chạy ở mọi nơi `fetch` chạy: Node 20 trở lên, Bun, Deno, trình duyệt và edge runtime.

## Cài đặt

```sh
npm i @casama/client
```

Giữ phiên bản của client khớp với `api_version` của máy chủ (từ `GET /v1/config`): client được sinh từ các route của phiên bản máy chủ đó.

## Kết nối

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` mặc định là Casama Cloud, `https://api.casama.ai`.

| Tùy chọn | Chức năng |
| --- | --- |
| `apiUrl` | Địa chỉ API của máy chủ |
| `token` | Một access token cố định, gửi dưới dạng `Authorization: Bearer` |
| `getToken` | Hàm được gọi trước mỗi yêu cầu để lấy token hiện tại. Dùng khi token được làm mới. |
| `fetch` | `fetch` của riêng bạn, cho kiểm thử, proxy hoặc thử lại |
| `headers` | Header bổ sung cho mọi yêu cầu |

## Đăng nhập

API nhận token đăng nhập Casama: access token từ máy chủ Supabase Auth được nêu trong `GET /v1/config` (xem [Xác thực](/develop/api#authentication)). Cách dễ nhất để lấy và giữ token luôn mới là `@supabase/supabase-js`:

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

Supabase làm mới phiên cho bạn, và `getToken` đưa cho client token hiện tại ở mỗi yêu cầu. Với script nhanh, chỉ cần `token` với một token bạn đã sao chép; token dùng được khoảng một giờ.

Khóa API của không gian làm việc (`ksk_...`) không dùng được trên HTTP API. Chúng dành cho [endpoint MCP được lưu trữ](/guide/mcp) và các lệnh gọi [agent-to-agent](/develop/a2a).

## Liệt kê không gian làm việc và bot

Lệnh gọi thô ghi đường dẫn đúng như trong [tài liệu tham chiếu API](/api/). Chúng trả về `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Hỏi bot

`ask` bắt đầu một cuộc trò chuyện (hoặc tiếp tục), gửi tin nhắn của bạn, chờ lượt chạy kết thúc và trả về câu trả lời:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Tùy chọn | Chức năng |
| --- | --- |
| `conversationId` | Tiếp tục cuộc trò chuyện này. Nếu không có, `ask` bắt đầu cuộc trò chuyện mới. |
| `title` | Tiêu đề của cuộc trò chuyện mới |
| `timeoutMs` | Ngừng chờ sau khoảng thời gian này (mặc định 10 phút) và trả về những gì đã nhận, kèm `timedOut: true` |
| `onEvent` | Được gọi cho mỗi sự kiện khi nó đến, ví dụ để in câu trả lời trực tiếp |
| `onApproval` | Được gọi khi bot xin phê duyệt (xem [bên dưới](#approvals)) |
| `message` | Các trường tin nhắn bổ sung, như `attachments` hoặc `skills` |
| `transport` | `sse` (mặc định) stream lượt chạy; `poll` hỏi sự kiện mới sau mỗi `pollIntervalMs` |
| `signal` | Một `AbortSignal` để bỏ cuộc sớm |

Kết quả có `text` (văn bản các tin nhắn đã hoàn tất của bot), `run` (trạng thái, token, chi phí và lỗi nếu có), `runId`, `conversationId`, `messageId`, mọi `events` đã thấy và `timedOut`. Mỗi tin nhắn mang một `Idempotency-Key`, nên thử lại không bao giờ gửi hai lần.

In câu trả lời ngay khi nó được viết:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Theo dõi lượt chạy

`watchRun` theo dõi một lượt chạy bạn khởi động bằng cách khác, ví dụ từ `POST /v1/conversations/{id}/messages`, một quy trình hoặc ứng dụng khác:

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

- **Bắt kịp trước.** Bạn nhận mọi thứ đã xảy ra, rồi đến các sự kiện trực tiếp khi chúng tới.
- **Đúng thứ tự, đúng một lần.** Sự kiện đến theo `seq`, không lặp lại.
- **Tự kết nối lại.** Nếu luồng bị ngắt, hàm kết nối lại với backoff (250 ms, nhân đôi tới tối đa 8 giây) và tiếp tục sau sự kiện cuối cùng. Sau 8 lần thất bại liên tiếp (`maxRetries`), hàm ném lỗi. Lỗi phía client, như 404 `run_not_found`, được ném ngay lập tức.
- **Kết thúc cùng lượt chạy.** Vòng lặp kết thúc sau `run.completed`, `run.failed` hoặc `run.cancelled`.

`switch (e.type)` thu hẹp `e.payload` về các trường của sự kiện đó. Máy chủ mới hơn có thể gửi loại sự kiện mà phiên bản này không liệt kê; hãy bỏ qua những gì bạn không biết. Để tiếp tục sau, truyền `seq` cuối cùng bạn đã xử lý làm `afterSeq`. [Trang HTTP API](/develop/api#event-types) mô tả từng loại.

## Phê duyệt

Khi bot cần người phê duyệt một bước, lượt chạy chờ ở sự kiện `approval.requested`. Truyền cho `ask` một hàm `onApproval` và nó sẽ trả lời giúp bạn:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Trả về `{ decision: "approved", alwaysAllow: true }` để không hỏi lại về công cụ đó cho bot đó. Từ chối chỉ làm bước đó thất bại. Không có `onApproval`, `ask` trả về ngay khi lượt chạy bắt đầu chờ, với yêu cầu nằm trong `pendingApproval`; quyết định sau bằng `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Liệt kê mọi thứ đang chờ bằng `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

## Hủy lượt chạy

```ts
await casama.cancelRun(runId);
```

Lượt chạy dừng trong khoảng hai giây và `watchRun` kết thúc với `run.cancelled`.

## Trang web và tên miền

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Ngoài ra còn `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` và `domains.search` (tên và giá; việc mua diễn ra trong ứng dụng). Xem [Trang web và tên miền](/guide/sites-and-domains).

## Bộ gói

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Ngoài ra còn `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (bot được giữ lại trừ khi `{ deleteBots: true }`), `packs.export` và `packs.share`. Xem [Bộ gói](/develop/packs).

## Lỗi

Các helper (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) ném `CasamaError`, được dựng từ [problem details](/develop/api#errors) của API. Hãy đối chiếu theo `code`, vốn ổn định:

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

| Trường | Ý nghĩa |
| --- | --- |
| `status` | Mã trạng thái HTTP |
| `code` | Mã ổn định, như `bot_not_found` hoặc `rate_limited`. `http_502` và tương tự khi câu trả lời không phải problem details (trang lỗi của proxy). |
| `detail`, `title` | Câu chữ dành cho người đọc |
| `errors` | Với `validation_failed`: mỗi trường sai một mục |
| `retryAfter` | Với 429: số giây cần chờ |
| `requestId` | `x-request-id`; kèm nó khi bạn báo lỗi |

Lệnh gọi thô không ném lỗi API; chúng trả về `error`. Bọc lệnh gọi trong `casama.unwrap` để nhận `data` hoặc một `CasamaError` được ném ra:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Lệnh gọi thô có kiểu

Mọi thứ khác trong [tài liệu tham chiếu API](/api/) là lệnh gọi thô: `GET`, `POST`, `PUT`, `PATCH` và `DELETE`, với tham số đường dẫn và nội dung được kiểm tra theo schema.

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

Các kiểu schema cũng được export, để dùng trong hàm của riêng bạn:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` là client openapi-fetch bên dưới, dùng cho middleware như ghi log hoặc thử lại: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Liên quan

- [HTTP API](/develop/api): xác thực, lỗi và giao thức sự kiện
- [Tài liệu tham chiếu API](/api/): mọi endpoint, mỗi endpoint là một lệnh gọi thô ở đây
- [Dart SDK](/develop/sdk): tương tự cho Dart và Flutter
- [MCP được lưu trữ](/guide/mcp): dùng bot từ ứng dụng AI mà không cần viết mã
