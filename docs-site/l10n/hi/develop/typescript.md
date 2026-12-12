# TypeScript क्लाइंट

`@casama/client` Casama के लिए TypeScript और JavaScript लाइब्रेरी है। यह पूरे [HTTP API](/develop/api) के लिए टाइप्ड क्लाइंट देती है, साथ में बॉट से पूछने और उसके जवाब का इंतज़ार करने, रन को लाइव फ़ॉलो करने और मंज़ूरियाँ तय करने के हेल्पर। आपका एडिटर हर पाथ, पैरामीटर और फ़ील्ड पूरा करता है, और कंपाइलर उन्हें जाँचता है।

टाइप API के OpenAPI दस्तावेज़ से जनरेट होते हैं, और अनुरोध [openapi-fetch](https://openapi-ts.dev/openapi-fetch/) से जाते हैं, जो `fetch` के ऊपर एक पतली टाइप्ड परत है। यह हर उस जगह चलता है जहाँ `fetch` चलता है: Node 20 या बाद का, Bun, Deno, ब्राउज़र और एज रनटाइम।

## इंस्टॉल करें

```sh
npm i @casama/client
```

क्लाइंट का वर्शन अपने सर्वर के `api_version` (`GET /v1/config` से) के साथ मिलाकर रखें: यह उसी सर्वर वर्शन के रूट से जनरेट होता है।

## कनेक्ट करें

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` का डिफ़ॉल्ट Casama Cloud, `https://api.casama.ai` है।

| विकल्प | यह क्या करता है |
| --- | --- |
| `apiUrl` | सर्वर का API पता |
| `token` | एक तय एक्सेस टोकन, जो `Authorization: Bearer` के रूप में भेजा जाता है |
| `getToken` | एक फ़ंक्शन जो हर अनुरोध से पहले मौजूदा टोकन के लिए बुलाया जाता है। टोकन रीफ़्रेश होते हों तो इसे इस्तेमाल करें। |
| `fetch` | आपका अपना `fetch`, टेस्ट, प्रॉक्सी या रीट्राई के लिए |
| `headers` | हर अनुरोध पर अतिरिक्त हेडर |

## साइन इन करें

API को Casama का साइन-इन टोकन चाहिए: `GET /v1/config` में नामित Supabase Auth सर्वर का एक्सेस टोकन ([ऑथेंटिकेशन](/develop/api#authentication) देखें)। उसे पाने और ताज़ा रखने का सबसे आसान तरीका `@supabase/supabase-js` है:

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

Supabase सेशन अपने आप रीफ़्रेश करता है, और `getToken` हर अनुरोध पर क्लाइंट को मौजूदा टोकन देता है। छोटी स्क्रिप्ट के लिए कॉपी किए टोकन के साथ `token` काफ़ी है; वह करीब एक घंटे चलता है।

वर्कस्पेस API कुंजियाँ (`ksk_...`) HTTP API पर काम नहीं करतीं। वे [होस्टेड MCP एंडपॉइंट](/guide/mcp) और [बॉट-से-बॉट](/develop/a2a) कॉल के लिए हैं।

## वर्कस्पेस और बॉट की सूची

कच्ची कॉल पाथ को वैसे ही लिखती हैं जैसे वह [API रेफ़रेंस](/api/) में दिखता है। वे `{ data, error, response }` लौटाती हैं:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## बॉट से पूछें

`ask` बातचीत शुरू करता है (या जारी रखता है), आपका संदेश भेजता है, रन के ख़त्म होने का इंतज़ार करता है और जवाब लौटाता है:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| विकल्प | यह क्या करता है |
| --- | --- |
| `conversationId` | इस बातचीत को जारी रखें। इसके बिना `ask` नई बातचीत शुरू करता है। |
| `title` | नई बातचीत का शीर्षक |
| `timeoutMs` | इतनी देर के बाद इंतज़ार बंद करें (डिफ़ॉल्ट 10 मिनट) और जो आया उसे `timedOut: true` के साथ लौटाएँ |
| `onEvent` | हर इवेंट के आते ही बुलाया जाता है, जैसे जवाब को लाइव प्रिंट करने के लिए |
| `onApproval` | जब बॉट मंज़ूरी माँगता है तब बुलाया जाता है ([नीचे](#approvals) देखें) |
| `message` | संदेश के अतिरिक्त फ़ील्ड, जैसे `attachments` या `skills` |
| `transport` | `sse` (डिफ़ॉल्ट) रन को स्ट्रीम करता है; `poll` हर `pollIntervalMs` पर नए इवेंट माँगता है |
| `signal` | जल्दी छोड़ने के लिए एक `AbortSignal` |

नतीजे में `text` (बॉट के पूरे हुए संदेशों का टेक्स्ट), `run` (स्थिति, टोकन, लागत और कोई एरर), `runId`, `conversationId`, `messageId`, देखे गए सारे `events` और `timedOut` होते हैं। हर संदेश के साथ एक `Idempotency-Key` जाता है, इसलिए रीट्राई उसे कभी दो बार नहीं भेजता।

जवाब को लिखे जाते समय ही प्रिंट करें:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## रन देखें

`watchRun` उस रन को फ़ॉलो करता है जिसे आपने किसी और तरीके से शुरू किया, जैसे `POST /v1/conversations/{id}/messages`, किसी रूटीन या किसी दूसरे ऐप से:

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

- **पहले पीछे का सब कुछ।** जो हो चुका वह सब मिलता है, फिर लाइव इवेंट जैसे-जैसे आएँ।
- **क्रम से, एक बार।** इवेंट `seq` के क्रम में आते हैं, दोहराव के बिना।
- **दोबारा कनेक्शन।** स्ट्रीम टूटे तो यह बैकऑफ़ के साथ फिर जुड़ता है (250 ms, दोगुना होता हुआ 8 सेकंड तक) और आख़िरी इवेंट के बाद से आगे बढ़ता है। लगातार 8 नाकामियों (`maxRetries`) के बाद यह एरर फेंकता है। क्लाइंट एरर, जैसे 404 `run_not_found`, तुरंत एरर फेंकते हैं।
- **रन के साथ ख़त्म।** `run.completed`, `run.failed` या `run.cancelled` के बाद लूप ख़त्म हो जाता है।

`switch (e.type)` `e.payload` को उस इवेंट के फ़ील्ड तक सीमित कर देता है। नया सर्वर ऐसे इवेंट प्रकार भेज सकता है जो इस वर्शन में सूचीबद्ध नहीं हैं; जो न पहचानें, उसे अनदेखा करें। बाद में फिर शुरू करने के लिए आख़िरी सँभाला हुआ `seq` `afterSeq` के रूप में दें। हर प्रकार का वर्णन [HTTP API पेज](/develop/api#event-types) में है।

## मंज़ूरियाँ

जब बॉट को किसी चरण के लिए व्यक्ति की मंज़ूरी चाहिए, तो रन `approval.requested` इवेंट पर रुका रहता है। `ask` को `onApproval` फ़ंक्शन दें और वह आपकी ओर से जवाब दे देता है:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

उस बॉट के उस टूल के बारे में पूछना बंद करने के लिए `{ decision: "approved", alwaysAllow: true }` लौटाएँ। अस्वीकार करने से सिर्फ़ वही चरण फ़ेल होता है। `onApproval` के बिना, रन के रुकते ही `ask` लौट आता है और अनुरोध `pendingApproval` में होता है; उसे बाद में `decideApproval` से तय करें:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

इंतज़ार कर रही हर चीज़ की सूची `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })` से पाएँ। [आज़ादी और मंज़ूरियाँ](/guide/autonomy) देखें।

## रन रद्द करें

```ts
await casama.cancelRun(runId);
```

रन करीब दो सेकंड में रुक जाता है और `watchRun` `run.cancelled` के साथ ख़त्म होता है।

## साइट और डोमेन

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

साथ में `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` और `domains.search` (नाम और दाम; खरीदना ऐप में होता है)। [साइट और डोमेन](/guide/sites-and-domains) देखें।

## पैक

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

साथ में `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (बॉट तब तक रहते हैं जब तक `{ deleteBots: true }` न हो), `packs.export` और `packs.share`। [पैक](/develop/packs) देखें।

## एरर

हेल्पर (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) `CasamaError` फेंकते हैं, जो API के [प्रॉब्लम डिटेल](/develop/api#errors) से बनता है। `code` पर मिलान करें, जो स्थिर है:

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

| फ़ील्ड | मतलब |
| --- | --- |
| `status` | HTTP स्टेटस |
| `code` | स्थिर कोड, जैसे `bot_not_found` या `rate_limited`। जब जवाब प्रॉब्लम डिटेल न हो (प्रॉक्सी का एरर पेज) तो `http_502` जैसा कुछ। |
| `detail`, `title` | लोगों के लिए वाक्य |
| `errors` | `validation_failed` के लिए: हर गलत फ़ील्ड की एक एंट्री |
| `retryAfter` | 429 के लिए: कितने सेकंड रुकना है |
| `requestId` | `x-request-id`; समस्या बताते समय इसे शामिल करें |

कच्ची कॉल API एरर पर फेंकती नहीं; वे `error` लौटाती हैं। `data` पाने के लिए या `CasamaError` फेंके जाने के लिए किसी को `casama.unwrap` में लपेटें:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## कच्ची टाइप्ड कॉल

[API रेफ़रेंस](/api/) में बाकी सब कच्ची कॉल है: `GET`, `POST`, `PUT`, `PATCH` और `DELETE`, जिनमें पाथ के पैरामीटर और बॉडी स्कीमा के सामने जाँचे जाते हैं।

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

स्कीमा टाइप भी एक्सपोर्ट होते हैं, आपके अपने फ़ंक्शन के लिए:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` नीचे का openapi-fetch क्लाइंट है, लॉगिंग या रीट्राई जैसे मिडलवेयर के लिए: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`।

## संबंधित

- [HTTP API](/develop/api): ऑथेंटिकेशन, एरर और इवेंट प्रोटोकॉल
- [API रेफ़रेंस](/api/): हर एंडपॉइंट, यहाँ हर एक कच्ची कॉल है
- [Dart SDK](/develop/sdk): Dart और Flutter के लिए वही
- [होस्टेड MCP](/guide/mcp): बिना कोड के AI ऐप से बॉट इस्तेमाल करें
