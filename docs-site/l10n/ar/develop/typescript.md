# عميل TypeScript

`@casama/client` هي مكتبة TypeScript وJavaScript الخاصة بـ Casama. تعطيك عميلًا محدد الأنواع لكامل [HTTP API](/develop/api)، إضافة إلى أدوات مساعدة لسؤال بوت وانتظار رده، ومتابعة عملية تشغيل مباشرة، والبت في الموافقات. يكمل محررك كل مسار ومعامل وحقل، ويتحقق منها المترجم.

تُولَّد الأنواع من مستند OpenAPI لواجهة API، وتمر الطلبات عبر [openapi-fetch](https://openapi-ts.dev/openapi-fetch/)، طبقة رقيقة محددة الأنواع فوق `fetch`. تعمل في أي مكان يعمل فيه `fetch`: Node 20 أو أحدث، وBun، وDeno، والمتصفحات، وبيئات التشغيل الطرفية.

## التثبيت

```sh
npm i @casama/client
```

أبقِ إصدار العميل متوافقًا مع `api_version` لخادمك (من `GET /v1/config`): فهو مولَّد من مسارات إصدار ذلك الخادم.

## الاتصال

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

القيمة الافتراضية لـ `apiUrl` هي Casama Cloud، `https://api.casama.ai`.

| الخيار | ما يفعله |
| --- | --- |
| `apiUrl` | عنوان API للخادم |
| `token` | رمز وصول ثابت، يُرسل كـ `Authorization: Bearer` |
| `getToken` | دالة تُستدعى قبل كل طلب للحصول على الرمز الحالي. استخدمها عندما تُجدَّد الرموز. |
| `fetch` | `fetch` خاص بك، للاختبارات أو الوكلاء أو إعادة المحاولة |
| `headers` | ترويسات إضافية على كل طلب |

## تسجيل الدخول

تأخذ واجهة API رمز تسجيل دخول Casama: رمز الوصول من خادم Supabase Auth المذكور في `GET /v1/config` (راجع [المصادقة](/develop/api#authentication)). أسهل طريقة للحصول عليه وإبقائه محدّثًا هي `@supabase/supabase-js`:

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

يحدّث Supabase الجلسة نيابةً عنك، وتسلّم `getToken` العميل الرمز الحالي مع كل طلب. لسكربت سريع، يكفي `token` مع رمز نسخته؛ ويبقى صالحًا نحو ساعة.

مفاتيح API لمساحة العمل (`ksk_...`) لا تعمل على HTTP API. فهي مخصصة لـ [نقطة MCP المستضافة](/guide/mcp) ولاستدعاءات [من وكيل إلى وكيل](/develop/a2a).

## عرض مساحات العمل والبوتات

تسمّي الاستدعاءات الخام المسار كما يظهر في [مرجع API](/api/). وتُرجع `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## سؤال بوت

يبدأ `ask` محادثة (أو يواصل محادثة)، ويرسل رسالتك، وينتظر انتهاء عملية التشغيل ويُرجع الرد:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| الخيار | ما يفعله |
| --- | --- |
| `conversationId` | مواصلة هذه المحادثة. ودونه، يبدأ `ask` محادثة جديدة. |
| `title` | عنوان المحادثة الجديدة |
| `timeoutMs` | التوقف عن الانتظار بعد هذه المدة (الافتراضي 10 دقائق) وإرجاع ما وصل، مع `timedOut: true` |
| `onEvent` | يُستدعى لكل حدث فور وصوله، مثلًا لطباعة الرد مباشرة |
| `onApproval` | يُستدعى عندما يطلب البوت موافقة (انظر [أدناه](#approvals)) |
| `message` | حقول رسالة إضافية، مثل `attachments` أو `skills` |
| `transport` | يبث `sse` (الافتراضي) عملية التشغيل؛ ويطلب `poll` الأحداث الجديدة كل `pollIntervalMs` |
| `signal` | `AbortSignal` للتوقف مبكرًا |

تحتوي النتيجة على `text` (نص رسائل البوت المكتملة)، و`run` (الحالة، والرموز المميزة، والتكلفة، وأي خطأ)، و`runId`، و`conversationId`، و`messageId`، وكل `events` رآها، و`timedOut`. تحمل كل رسالة `Idempotency-Key`، فلا تُرسلها إعادة المحاولة مرتين أبدًا.

طباعة الرد أثناء كتابته:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## متابعة عملية تشغيل

تتابع `watchRun` عملية تشغيل بدأتها بطريقة أخرى، مثلًا من `POST /v1/conversations/{id}/messages`، أو من روتين، أو من تطبيق آخر:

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

- **اللحاق أولًا.** تحصل على كل ما حدث بالفعل، ثم على الأحداث المباشرة فور وصولها.
- **بالترتيب، ومرة واحدة.** تصل الأحداث حسب `seq`، دون تكرار.
- **إعادة الاتصال.** إذا انقطع البث، تعيد الاتصال مع تراجع تدريجي (250 ms، تتضاعف حتى 8 ثوانٍ) وتستأنف بعد آخر حدث. بعد 8 إخفاقات متتالية (`maxRetries`) ترمي خطأ. وأخطاء العميل، مثل 404 `run_not_found`، تُرمى فورًا.
- **تنتهي مع عملية التشغيل.** تنتهي الحلقة بعد `run.completed` أو `run.failed` أو `run.cancelled`.

يضيّق `switch (e.type)` قيمة `e.payload` إلى حقول ذلك الحدث. يمكن لخادم أحدث أن يرسل أنواع أحداث لا يسردها هذا الإصدار؛ تجاهل ما لا تعرفه. للاستئناف لاحقًا، مرّر آخر `seq` عالجته كقيمة `afterSeq`. وتصف [صفحة HTTP API](/develop/api#event-types) كل نوع.

## الموافقات

عندما يحتاج البوت إلى موافقة شخص على خطوة، تنتظر عملية التشغيل عند حدث `approval.requested`. أعطِ `ask` دالة `onApproval` فتجيب نيابةً عنك:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

أرجع `{ decision: "approved", alwaysAllow: true }` للتوقف عن السؤال عن تلك الأداة لذلك البوت. الرفض يُفشل تلك الخطوة وحدها. ودون `onApproval`، يعود `ask` بمجرد أن تنتظر عملية التشغيل، مع الطلب في `pendingApproval`؛ وابتّ فيه لاحقًا بـ `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

اعرض كل ما ينتظر بـ `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. راجع [الاستقلالية والموافقات](/guide/autonomy).

## إلغاء عملية تشغيل

```ts
await casama.cancelRun(runId);
```

تتوقف عملية التشغيل خلال ثانيتين تقريبًا وتنتهي `watchRun` بـ `run.cancelled`.

## المواقع والنطاقات

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

وأيضًا `sites.list` و`sites.checkAddress` و`sites.unpublish` و`domains.list` و`domains.get` و`domains.setSite` و`domains.disconnect` و`domains.search` (الأسماء والأسعار؛ والشراء يتم في التطبيق). راجع [المواقع والنطاقات](/guide/sites-and-domains).

## الحزم

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

وأيضًا `packs.list` و`packs.checkUpdate` و`packs.update` و`packs.remove` (تبقى البوتات ما لم يُمرَّر `{ deleteBots: true }`) و`packs.export` و`packs.share`. راجع [الحزم](/develop/packs).

## الأخطاء

ترمي الأدوات المساعدة (`ask`، `watchRun`، `decideApproval`، `cancelRun`، `sites`، `domains`) استثناء `CasamaError`، المبني من [تفاصيل المشكلة](/develop/api#errors) الخاصة بواجهة API. طابق على `code`، فهو ثابت:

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

| الحقل | المعنى |
| --- | --- |
| `status` | حالة HTTP |
| `code` | رمز ثابت، مثل `bot_not_found` أو `rate_limited`. و`http_502` وما شابهه عندما لا يكون الرد تفاصيل مشكلة (صفحة خطأ من وكيل). |
| `detail`، `title` | جمل للقراء من البشر |
| `errors` | مع `validation_failed`: إدخال واحد لكل حقل غير صالح |
| `retryAfter` | مع 429: الثواني التي يجب انتظارها |
| `requestId` | قيمة `x-request-id`؛ أدرجها عند الإبلاغ عن مشكلة |

لا ترمي الاستدعاءات الخام استثناءات لأخطاء الـ API؛ بل تُرجع `error`. غلّف استدعاءً بـ `casama.unwrap` لتحصل على `data` أو على `CasamaError` مرمي:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## الاستدعاءات الخام محددة الأنواع

كل ما عدا ذلك في [مرجع API](/api/) استدعاء خام: `GET` و`POST` و`PUT` و`PATCH` و`DELETE`، مع التحقق من معاملات المسار والنص الأساسي مقابل المخطط.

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

أنواع المخطط مُصدَّرة أيضًا، لدوالك الخاصة:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` هو عميل openapi-fetch الأساسي، للبرمجيات الوسيطة مثل التسجيل أو إعادة المحاولة: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## ذو صلة

- [HTTP API](/develop/api): المصادقة، والأخطاء، وبروتوكول الأحداث
- [مرجع API](/api/): كل نقطة نهاية، وكل منها استدعاء خام هنا
- [Dart SDK](/develop/sdk): الشيء نفسه لـ Dart وFlutter
- [MCP المستضاف](/guide/mcp): استخدام البوتات من تطبيقات الذكاء الاصطناعي دون شيفرة
