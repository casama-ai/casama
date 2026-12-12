# ไคลเอนต์ TypeScript

`@casama/client` คือไลบรารี TypeScript และ JavaScript สำหรับ Casama ให้ไคลเอนต์แบบมีชนิดข้อมูลครอบคลุม [HTTP API](/develop/api) ทั้งหมด พร้อมตัวช่วยสำหรับถามบอตและรอคำตอบ ติดตามรอบการทำงานแบบสด และตัดสินการอนุมัติ เอดิเตอร์ของคุณเติมให้ครบทุกพาธ พารามิเตอร์ และฟิลด์ และคอมไพเลอร์ตรวจให้

ชนิดข้อมูลสร้างจากเอกสาร OpenAPI ของ API และคำขอผ่าน [openapi-fetch](https://openapi-ts.dev/openapi-fetch/) ซึ่งเป็นชั้นบางที่มีชนิดข้อมูลครอบ `fetch` อีกที ใช้ได้ทุกที่ที่มี `fetch`: Node 20 ขึ้นไป Bun Deno เบราว์เซอร์ และ edge runtime

## การติดตั้ง

```sh
npm i @casama/client
```

ให้เวอร์ชันของไคลเอนต์ตรงกับ `api_version` ของเซิร์ฟเวอร์ (จาก `GET /v1/config`) เพราะถูกสร้างจากเส้นทางของเซิร์ฟเวอร์เวอร์ชันนั้น

## การเชื่อมต่อ

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` มีค่าเริ่มต้นเป็น Casama Cloud, `https://api.casama.ai`

| ตัวเลือก | ทำอะไร |
| --- | --- |
| `apiUrl` | ที่อยู่ API ของเซิร์ฟเวอร์ |
| `token` | โทเค็นเข้าถึงแบบคงที่ ส่งเป็น `Authorization: Bearer` |
| `getToken` | ฟังก์ชันที่เรียกก่อนทุกคำขอเพื่อขอโทเค็นปัจจุบัน ใช้เมื่อโทเค็นมีการรีเฟรช |
| `fetch` | `fetch` ของคุณเอง สำหรับการทดสอบ พร็อกซี หรือการลองใหม่ |
| `headers` | เฮดเดอร์เพิ่มเติมในทุกคำขอ |

## ลงชื่อเข้าใช้

API รับโทเค็นลงชื่อเข้าใช้ของ Casama: โทเค็นเข้าถึงจากเซิร์ฟเวอร์ Supabase Auth ที่ระบุใน `GET /v1/config` (ดู[การยืนยันตัวตน](/develop/api#authentication)) วิธีที่ง่ายที่สุดในการได้มาและทำให้สดอยู่เสมอคือ `@supabase/supabase-js`:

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

Supabase รีเฟรชเซสชันให้ และ `getToken` ส่งโทเค็นปัจจุบันให้ไคลเอนต์ทุกคำขอ สำหรับสคริปต์ด่วน ใช้ `token` กับโทเค็นที่คุณคัดลอกมาก็พอ ใช้ได้ประมาณหนึ่งชั่วโมง

คีย์ API ของพื้นที่ทำงาน (`ksk_...`) ใช้กับ HTTP API ไม่ได้ ใช้ได้กับ[เอนด์พอยต์ MCP แบบโฮสต์](/guide/mcp)และการเรียก[เอเจนต์ถึงเอเจนต์](/develop/a2a)

## แสดงรายการพื้นที่ทำงานและบอต

การเรียกแบบดิบระบุพาธตามที่ปรากฏใน[เอกสารอ้างอิง API](/api/) และคืนค่า `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## ถามบอต

`ask` เริ่มบทสนทนา (หรือต่อบทสนทนาเดิม) ส่งข้อความของคุณ รอจนรอบการทำงานจบ และคืนคำตอบ:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| ตัวเลือก | ทำอะไร |
| --- | --- |
| `conversationId` | ต่อบทสนทนานี้ ถ้าไม่ระบุ `ask` จะเริ่มบทสนทนาใหม่ |
| `title` | ชื่อของบทสนทนาใหม่ |
| `timeoutMs` | เลิกรอเมื่อครบเวลานี้ (ค่าเริ่มต้น 10 นาที) และคืนสิ่งที่มาถึงแล้ว พร้อม `timedOut: true` |
| `onEvent` | เรียกทุกครั้งที่มีเหตุการณ์เข้ามา เช่นเพื่อพิมพ์คำตอบแบบสด |
| `onApproval` | เรียกเมื่อบอตขอการอนุมัติ (ดู[ด้านล่าง](#approvals)) |
| `message` | ฟิลด์ข้อความเพิ่มเติม เช่น `attachments` หรือ `skills` |
| `transport` | `sse` (ค่าเริ่มต้น) สตรีมรอบการทำงาน ส่วน `poll` ขอเหตุการณ์ใหม่ทุก `pollIntervalMs` |
| `signal` | `AbortSignal` สำหรับเลิกกลางคัน |

ผลลัพธ์มี `text` (ข้อความของข้อความที่บอตเขียนเสร็จแล้ว) `run` (สถานะ โทเค็น ค่าใช้จ่าย และข้อผิดพลาดถ้ามี) `runId`, `conversationId`, `messageId`, `events` ทั้งหมดที่เห็น และ `timedOut` แต่ละข้อความมี `Idempotency-Key` ลองใหม่จึงไม่ส่งซ้ำสองครั้ง

พิมพ์คำตอบขณะที่ถูกเขียน:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## ดูรอบการทำงาน

`watchRun` ติดตามรอบการทำงานที่คุณเริ่มด้วยวิธีอื่น เช่นจาก `POST /v1/conversations/{id}/messages` กิจวัตร หรือแอปอื่น:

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

- **ตามให้ทันก่อน** คุณได้ทุกอย่างที่เกิดไปแล้ว ตามด้วยเหตุการณ์สดเมื่อเกิดขึ้น
- **เรียงลำดับ และครั้งเดียว** เหตุการณ์มาตาม `seq` และไม่ซ้ำ
- **เชื่อมต่อใหม่** ถ้าสตรีมหลุด มันจะเชื่อมต่อใหม่แบบ backoff (250 ms เพิ่มเป็นสองเท่าจนถึง 8 วินาที) และต่อจากเหตุการณ์สุดท้าย หลังล้มเหลวติดกัน 8 ครั้ง (`maxRetries`) มันจะโยนข้อผิดพลาด ข้อผิดพลาดฝั่งไคลเอนต์ เช่น 404 `run_not_found` โยนทันที
- **จบพร้อมรอบการทำงาน** ลูปจบหลัง `run.completed`, `run.failed` หรือ `run.cancelled`

`switch (e.type)` ทำให้ `e.payload` แคบลงเหลือฟิลด์ของเหตุการณ์นั้น เซิร์ฟเวอร์ที่ใหม่กว่าอาจส่งประเภทเหตุการณ์ที่เวอร์ชันนี้ไม่ได้ลงรายการไว้ ให้ข้ามสิ่งที่ไม่รู้จัก หากต้องการกลับมาดูต่อภายหลัง ให้ส่ง `seq` สุดท้ายที่คุณจัดการแล้วเป็น `afterSeq` [หน้าเว็บ HTTP API](/develop/api#event-types) อธิบายแต่ละประเภท

## การอนุมัติ

เมื่อบอตต้องการให้คนอนุมัติขั้นตอนหนึ่ง รอบการทำงานจะรอที่เหตุการณ์ `approval.requested` ส่งฟังก์ชัน `onApproval` ให้ `ask` แล้วมันจะตอบแทนคุณ:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

คืนค่า `{ decision: "approved", alwaysAllow: true }` เพื่อเลิกถามเรื่องเครื่องมือนั้นสำหรับบอตตัวนั้น การปฏิเสธทำให้ล้มเหลวเฉพาะขั้นตอนนั้น ถ้าไม่มี `onApproval` `ask` จะคืนค่าทันทีที่รอบการทำงานรอ พร้อมคำขอใน `pendingApproval` แล้วค่อยตัดสินภายหลังด้วย `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

แสดงทุกอย่างที่รออยู่ด้วย `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })` ดู[ความเป็นอิสระและการอนุมัติ](/guide/autonomy)

## ยกเลิกรอบการทำงาน

```ts
await casama.cancelRun(runId);
```

รอบการทำงานจะหยุดภายในประมาณสองวินาที และ `watchRun` จบด้วย `run.cancelled`

## เว็บไซต์และโดเมน

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

ยังมี `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` และ `domains.search` (ชื่อและราคา การซื้อทำในแอป) ดู[เว็บไซต์และโดเมน](/guide/sites-and-domains)

## ชุดรวม

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

ยังมี `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (บอตยังอยู่ เว้นแต่ใส่ `{ deleteBots: true }`) `packs.export` และ `packs.share` ดู[ชุดรวม](/develop/packs)

## ข้อผิดพลาด

ตัวช่วย (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) โยน `CasamaError` ซึ่งสร้างจาก[รายละเอียดปัญหา](/develop/api#errors)ของ API จับคู่ด้วย `code` ซึ่งคงที่:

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

| ฟิลด์ | ความหมาย |
| --- | --- |
| `status` | สถานะ HTTP |
| `code` | รหัสที่คงที่ เช่น `bot_not_found` หรือ `rate_limited` และ `http_502` ทำนองนั้นเมื่อคำตอบไม่ใช่รายละเอียดปัญหา (หน้าแสดงข้อผิดพลาดของพร็อกซี) |
| `detail`, `title` | ประโยคสำหรับคนอ่าน |
| `errors` | สำหรับ `validation_failed`: หนึ่งรายการต่อหนึ่งฟิลด์ที่ไม่ถูกต้อง |
| `retryAfter` | สำหรับ 429: จำนวนวินาทีที่ต้องรอ |
| `requestId` | `x-request-id` ใส่มาด้วยเมื่อรายงานปัญหา |

การเรียกแบบดิบไม่โยนข้อผิดพลาดของ API แต่คืน `error` ครอบด้วย `casama.unwrap` เพื่อให้ได้ `data` หรือ `CasamaError` ที่ถูกโยน:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## การเรียกแบบดิบที่มีชนิดข้อมูล

ทุกอย่างอื่นใน[เอกสารอ้างอิง API](/api/)เป็นการเรียกแบบดิบ: `GET`, `POST`, `PUT`, `PATCH` และ `DELETE` โดยพารามิเตอร์ของพาธและเนื้อหาถูกตรวจกับสคีมา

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

ชนิดข้อมูลของสคีมาก็ส่งออกด้วย สำหรับฟังก์ชันของคุณเอง:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` คือไคลเอนต์ openapi-fetch ที่อยู่ข้างใต้ สำหรับมิดเดิลแวร์ เช่นการบันทึกล็อกหรือการลองใหม่: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`

## ที่เกี่ยวข้อง

- [HTTP API](/develop/api): การยืนยันตัวตน ข้อผิดพลาด และโปรโตคอลเหตุการณ์
- [เอกสารอ้างอิง API](/api/): ทุกเอนด์พอยต์ ซึ่งในที่นี้เป็นการเรียกแบบดิบทั้งหมด
- [Dart SDK](/develop/sdk): แบบเดียวกันสำหรับ Dart และ Flutter
- [MCP แบบโฮสต์](/guide/mcp): ใช้บอตจากแอป AI โดยไม่ต้องเขียนโค้ด
