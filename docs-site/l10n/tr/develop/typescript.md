# TypeScript istemcisi

`@casama/client`, Casama için TypeScript ve JavaScript kitaplığıdır. Tüm [HTTP API](/develop/api) için tipli bir istemcinin yanı sıra bir bota soru sorup yanıtını beklemek, bir çalıştırmayı canlı izlemek ve onaylara karar vermek için yardımcılar sunar. Düzenleyiciniz her yolu, parametreyi ve alanı tamamlar; derleyici de bunları denetler.

Tipler API'nin OpenAPI belgesinden üretilir ve istekler, `fetch` üzerinde ince bir tipli katman olan [openapi-fetch](https://openapi-ts.dev/openapi-fetch/) üzerinden geçer. `fetch`'in çalıştığı her yerde çalışır: Node 20 veya üstü, Bun, Deno, tarayıcılar ve edge çalışma zamanları.

## Kurulum

```sh
npm i @casama/client
```

İstemcinin sürümünü sunucunuzun `api_version` değeriyle (`GET /v1/config` yanıtından) uyumlu tutun: istemci, o sunucu sürümünün rotalarından üretilir.

## Bağlanın

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` varsayılan olarak Casama Cloud'dur, `https://api.casama.ai`.

| Seçenek | Ne yapar |
| --- | --- |
| `apiUrl` | Sunucunun API adresi |
| `token` | `Authorization: Bearer` olarak gönderilen sabit bir erişim token'ı |
| `getToken` | Geçerli token için her istekten önce çağrılan bir işlev. Token'lar yenileniyorsa bunu kullanın. |
| `fetch` | Testler, proxy'ler veya yeniden denemeler için kendi `fetch` işleviniz |
| `headers` | Her istekteki ek başlıklar |

## Oturum açın

API bir Casama oturum token'ı alır: `GET /v1/config` içinde adı geçen Supabase Auth sunucusundan gelen erişim token'ı (bkz. [Kimlik doğrulama](/develop/api#authentication)). Bir tane almanın ve güncel tutmanın en kolay yolu `@supabase/supabase-js` kullanmaktır:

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

Supabase oturumu sizin yerinize yeniler ve `getToken` her istekte istemciye geçerli token'ı verir. Hızlı bir betik için kopyaladığınız bir token'la `token` yeterlidir; yaklaşık bir saat geçerli kalır.

Çalışma alanı API anahtarları (`ksk_...`) HTTP API'de çalışmaz. Bunlar [barındırılan MCP uç noktası](/guide/mcp) ve [ajandan ajana](/develop/a2a) çağrılar içindir.

## Çalışma alanlarını ve botları listeleyin

Ham çağrılar, yolu [API başvurusunda](/api/) göründüğü gibi adlandırır. `{ data, error, response }` döndürürler:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Bir bota sorun

`ask` bir sohbet başlatır (ya da birini sürdürür), mesajınızı gönderir, çalıştırmanın bitmesini bekler ve yanıtı döndürür:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Seçenek | Ne yapar |
| --- | --- |
| `conversationId` | Bu sohbeti sürdürür. Verilmezse `ask` yeni bir sohbet başlatır. |
| `title` | Yeni sohbetin başlığı |
| `timeoutMs` | Bu kadar süre sonra (varsayılan 10 dakika) beklemeyi bırakır ve o ana kadar geleni `timedOut: true` ile döndürür |
| `onEvent` | Her olay geldiğinde çağrılır; örneğin yanıtı canlı yazdırmak için |
| `onApproval` | Bot onay istediğinde çağrılır ([aşağıya](#approvals) bakın) |
| `message` | `attachments` veya `skills` gibi ek mesaj alanları |
| `transport` | `sse` (varsayılan) çalıştırmayı akış olarak alır; `poll` her `pollIntervalMs` sürede yeni olayları ister |
| `signal` | Erken vazgeçmek için bir `AbortSignal` |

Sonuç şunları içerir: `text` (botun tamamlanmış mesajlarının metni), `run` (durum, token'lar, maliyet ve varsa hata), `runId`, `conversationId`, `messageId`, gördüğü tüm `events` ve `timedOut`. Her mesaj bir `Idempotency-Key` taşır; böylece bir yeniden deneme mesajı asla iki kez göndermez.

Yanıtı yazıldıkça yazdırın:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Bir çalıştırmayı izleyin

`watchRun`, başka bir yoldan başlattığınız bir çalıştırmayı izler; örneğin `POST /v1/conversations/{id}/messages`, bir rutin veya başka bir uygulamadan:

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

- **Önce yetişir.** Zaten olan her şeyi, ardından canlı olayları geldikçe alırsınız.
- **Sırayla ve bir kez.** Olaylar `seq` sırasıyla, tekrarsız gelir.
- **Yeniden bağlanır.** Akış koparsa geri çekilmeyle (250 ms, iki katına çıkarak en fazla 8 saniye) yeniden bağlanır ve son olaydan sonra devam eder. Art arda 8 başarısızlıktan (`maxRetries`) sonra hata fırlatır. 404 `run_not_found` gibi istemci hataları hemen fırlatılır.
- **Çalıştırmayla birlikte biter.** Döngü `run.completed`, `run.failed` veya `run.cancelled` sonrasında biter.

`switch (e.type)`, `e.payload` değerini o olayın alanlarına daraltır. Daha yeni bir sunucu, bu sürümün listelemediği olay türleri gönderebilir; bilmediklerinizi yok sayın. Daha sonra devam etmek için işlediğiniz son `seq` değerini `afterSeq` olarak verin. [HTTP API sayfası](/develop/api#event-types) her türü anlatır.

## Onaylar

Bot bir adımın bir kişi tarafından onaylanmasına ihtiyaç duyduğunda çalıştırma bir `approval.requested` olayında bekler. `ask` işlevine bir `onApproval` işlevi verin; sizin yerinize yanıtlar:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

O bot için o araç hakkında artık sorulmaması için `{ decision: "approved", alwaysAllow: true }` döndürün. Reddetmek yalnızca o adımı başarısız kılar. `onApproval` olmadan `ask`, çalıştırma beklemeye geçer geçmez, istek `pendingApproval` içinde olacak şekilde döner; ona daha sonra `decideApproval` ile karar verin:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Bekleyen her şeyi `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })` ile listeleyin. Bkz. [Otonomi ve onaylar](/guide/autonomy).

## Bir çalıştırmayı iptal edin

```ts
await casama.cancelRun(runId);
```

Çalıştırma yaklaşık iki saniye içinde durur ve `watchRun`, `run.cancelled` ile biter.

## Siteler ve alan adları

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Ayrıca `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` ve `domains.search` (adlar ve fiyatlar; satın alma uygulamada yapılır). Bkz. [Siteler ve alan adları](/guide/sites-and-domains).

## Paketler

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Ayrıca `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (`{ deleteBots: true }` verilmedikçe botlar kalır), `packs.export` ve `packs.share`. Bkz. [Paketler](/develop/packs).

## Hatalar

Yardımcılar (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`), API'nin [sorun ayrıntılarından](/develop/api#errors) oluşturulan `CasamaError` fırlatır. Sabit olan `code` ile eşleştirin:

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

| Alan | Anlamı |
| --- | --- |
| `status` | HTTP durumu |
| `code` | `bot_not_found` veya `rate_limited` gibi sabit bir kod. Yanıt sorun ayrıntıları değilse (bir proxy'nin hata sayfası) `http_502` ve benzerleri. |
| `detail`, `title` | İnsanlar için cümleler |
| `errors` | `validation_failed` için: her hatalı alan için bir kayıt |
| `retryAfter` | 429 için: beklenecek saniye |
| `requestId` | `x-request-id`; bir sorun bildirirken bunu ekleyin |

Ham çağrılar API hataları için istisna fırlatmaz; `error` döndürür. `data` almak ya da `CasamaError` fırlatmak için çağrıyı `casama.unwrap` ile sarın:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Ham tipli çağrılar

[API başvurusundaki](/api/) diğer her şey ham bir çağrıdır: `GET`, `POST`, `PUT`, `PATCH` ve `DELETE`; yolun parametreleri ve gövdesi şemaya göre denetlenir.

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

Şema tipleri de kendi işlevleriniz için dışa aktarılır:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api`, günlük kaydı veya yeniden denemeler gibi ara yazılımlar için alttaki openapi-fetch istemcisidir: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## İlgili

- [HTTP API](/develop/api): kimlik doğrulama, hatalar ve olay protokolü
- [API başvurusu](/api/): tüm uç noktalar; her biri burada ham bir çağrıdır
- [Dart SDK](/develop/sdk): Dart ve Flutter için aynısı
- [Barındırılan MCP](/guide/mcp): botları kod yazmadan yapay zeka uygulamalarından kullanın
