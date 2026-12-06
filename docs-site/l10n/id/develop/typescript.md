# Klien TypeScript

`@casama/client` adalah library TypeScript dan JavaScript untuk Casama. Library ini memberimu klien bertipe untuk seluruh [HTTP API](/develop/api), ditambah helper untuk bertanya ke bot dan menunggu balasannya, mengikuti eksekusi secara langsung, dan memutuskan persetujuan. Editor-mu melengkapi setiap path, parameter, dan kolom, dan compiler memeriksanya.

Tipe-tipenya dibuat dari dokumen OpenAPI milik API, dan permintaan melewati [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), lapisan bertipe tipis di atas `fetch`. Library ini berjalan di mana pun `fetch` berjalan: Node 20 atau yang lebih baru, Bun, Deno, browser, dan edge runtime.

## Instalasi

```sh
npm i @casama/client
```

Selaraskan versi klien dengan `api_version` server-mu (dari `GET /v1/config`): klien dibuat dari rute versi server tersebut.

## Menghubungkan

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` default-nya Casama Cloud, `https://api.casama.ai`.

| Opsi | Fungsinya |
| --- | --- |
| `apiUrl` | Alamat API server |
| `token` | Access token tetap, dikirim sebagai `Authorization: Bearer` |
| `getToken` | Fungsi yang dipanggil sebelum setiap permintaan untuk mendapatkan token saat ini. Gunakan saat token diperbarui. |
| `fetch` | `fetch` milikmu sendiri, untuk pengujian, proxy, atau percobaan ulang |
| `headers` | Header tambahan di setiap permintaan |

## Masuk

API menerima token login Casama: access token dari server Supabase Auth yang disebutkan di `GET /v1/config` (lihat [Autentikasi](/develop/api#authentication)). Cara termudah untuk mendapatkannya dan menjaganya tetap baru adalah `@supabase/supabase-js`:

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

Supabase memperbarui sesi untukmu, dan `getToken` memberikan token saat ini ke klien di setiap permintaan. Untuk skrip singkat, `token` dengan token yang kamu salin sudah cukup; token itu berlaku sekitar satu jam.

Kunci API ruang kerja (`ksk_...`) tidak berfungsi di HTTP API. Kunci itu untuk [endpoint MCP yang di-host](/guide/mcp) dan panggilan [agent-to-agent](/develop/a2a).

## Menampilkan ruang kerja dan bot

Panggilan mentah menyebut path seperti yang tertulis di [referensi API](/api/). Panggilan ini mengembalikan `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Bertanya ke bot

`ask` memulai percakapan (atau melanjutkannya), mengirim pesanmu, menunggu eksekusi selesai, dan mengembalikan balasannya:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Opsi | Fungsinya |
| --- | --- |
| `conversationId` | Melanjutkan percakapan ini. Tanpanya, `ask` memulai percakapan baru. |
| `title` | Judul percakapan baru |
| `timeoutMs` | Berhenti menunggu setelah selama ini (default 10 menit) dan mengembalikan apa yang sudah datang, dengan `timedOut: true` |
| `onEvent` | Dipanggil untuk setiap event saat datang, misalnya untuk mencetak balasan secara langsung |
| `onApproval` | Dipanggil saat bot meminta persetujuan (lihat [di bawah](#approvals)) |
| `message` | Kolom pesan tambahan, seperti `attachments` atau `skills` |
| `transport` | `sse` (default) men-stream eksekusi; `poll` meminta event baru setiap `pollIntervalMs` |
| `signal` | `AbortSignal` untuk menyerah lebih awal |

Hasilnya berisi `text` (teks dari pesan bot yang sudah selesai), `run` (status, token, biaya, dan error jika ada), `runId`, `conversationId`, `messageId`, setiap `events` yang dilihatnya, dan `timedOut`. Setiap pesan membawa `Idempotency-Key`, jadi percobaan ulang tidak pernah mengirimnya dua kali.

Cetak balasan saat sedang ditulis:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Memantau eksekusi

`watchRun` mengikuti eksekusi yang kamu mulai dengan cara lain, misalnya dari `POST /v1/conversations/{id}/messages`, rutinitas, atau aplikasi lain:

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

- **Mengejar ketertinggalan dulu.** Kamu mendapat semua yang sudah terjadi, lalu event langsung saat datang.
- **Berurutan, sekali saja.** Event datang berdasarkan `seq`, tanpa pengulangan.
- **Menyambung ulang.** Jika stream terputus, ia menyambung ulang dengan backoff (250 ms, berlipat dua hingga 8 detik) dan melanjutkan setelah event terakhir. Setelah 8 kegagalan berturut-turut (`maxRetries`) ia melempar error. Error klien, seperti 404 `run_not_found`, langsung dilempar.
- **Berakhir bersama eksekusi.** Loop berakhir setelah `run.completed`, `run.failed` atau `run.cancelled`.

`switch (e.type)` mempersempit `e.payload` ke kolom-kolom event tersebut. Server yang lebih baru bisa mengirim jenis event yang tidak tercantum di versi ini; abaikan yang tidak kamu kenal. Untuk melanjutkan nanti, berikan `seq` terakhir yang kamu tangani sebagai `afterSeq`. [Halaman HTTP API](/develop/api#event-types) menjelaskan setiap jenis.

## Persetujuan

Saat bot memerlukan seseorang untuk menyetujui suatu langkah, eksekusi menunggu event `approval.requested`. Berikan fungsi `onApproval` ke `ask` dan fungsi itu yang menjawab untukmu:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Kembalikan `{ decision: "approved", alwaysAllow: true }` agar tidak ditanya lagi tentang alat itu untuk bot itu. Penolakan hanya menggagalkan langkah itu. Tanpa `onApproval`, `ask` langsung kembali begitu eksekusi menunggu, dengan permintaannya di `pendingApproval`; putuskan nanti dengan `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Tampilkan semua yang sedang menunggu dengan `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. Lihat [Otonomi dan persetujuan](/guide/autonomy).

## Batalkan eksekusi

```ts
await casama.cancelRun(runId);
```

Eksekusi berhenti dalam sekitar dua detik dan `watchRun` berakhir dengan `run.cancelled`.

## Situs dan domain

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Juga `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` dan `domains.search` (nama dan harga; pembelian dilakukan di aplikasi). Lihat [Situs dan domain](/guide/sites-and-domains).

## Bundel

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Juga `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (bot tetap ada kecuali `{ deleteBots: true }`), `packs.export` dan `packs.share`. Lihat [Bundel](/develop/packs).

## Error

Helper (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) melempar `CasamaError`, yang dibuat dari [problem details](/develop/api#errors) API. Cocokkan dengan `code`, yang stabil:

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

| Kolom | Arti |
| --- | --- |
| `status` | Status HTTP |
| `code` | Kode stabil, seperti `bot_not_found` atau `rate_limited`. `http_502` dan sejenisnya saat jawabannya bukan problem details (halaman error proxy). |
| `detail`, `title` | Kalimat untuk manusia |
| `errors` | Untuk `validation_failed`: satu entri per kolom yang salah |
| `retryAfter` | Untuk 429: berapa detik harus menunggu |
| `requestId` | `x-request-id`; sertakan saat kamu melaporkan masalah |

Panggilan mentah tidak melempar error API; panggilan itu mengembalikan `error`. Bungkus dengan `casama.unwrap` untuk mendapatkan `data` atau `CasamaError` yang dilempar:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Panggilan bertipe mentah

Semua hal lain di [referensi API](/api/) adalah panggilan mentah: `GET`, `POST`, `PUT`, `PATCH` dan `DELETE`, dengan parameter dan isi path diperiksa terhadap skema.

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

Tipe skema juga diekspor, untuk fungsi-fungsimu sendiri:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` adalah klien openapi-fetch di baliknya, untuk middleware seperti logging atau percobaan ulang: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Terkait

- [HTTP API](/develop/api): autentikasi, error, dan protokol event
- [Referensi API](/api/): setiap endpoint, masing-masing berupa panggilan mentah di sini
- [SDK Dart](/develop/sdk): hal yang sama untuk Dart dan Flutter
- [MCP yang di-host](/guide/mcp): memakai bot dari aplikasi AI tanpa kode
