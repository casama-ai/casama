# สร้างด้วยเอเจนต์ AI

หากคุณสร้างบน Casama ด้วยเอเจนต์เขียนโค้ด เช่น Claude Code, Codex หรือ Cursor ลองใช้ของเหล่านี้ เอเจนต์จะตอบจากเอกสารและ API จริงแทนการเดา ทุกตัวเลือกใช้ฟรีและไม่ต้องมีบัญชี Casama

| รายการ | สิ่งที่เอเจนต์ได้รับ | วิธีตั้งค่า |
| --- | --- | --- |
| [Agent kit](#the-agent-kit) | สกิลสำหรับปลั๊กอิน API, A2A, เทมเพลตบอต, แกลเลอรี และรีโป Casama พร้อมเซิร์ฟเวอร์เอกสาร | คำสั่งเดียวใน Claude Code |
| [เซิร์ฟเวอร์เอกสาร (MCP)](#the-docs-server) | ค้นหาเอกสาร อ่านหน้าใดก็ได้ และค้นหาการทำงานของ API ใดก็ได้ | URL เดียว |
| [เอกสารแบบ markdown](#docs-as-markdown) | `llms.txt` สำเนา markdown ของทุกหน้า และเอกสาร OpenAPI | ไม่ต้องตั้งค่า |
| [แกลเลอรี](#check-the-gallery-first) | สกิล แอป กิจวัตร บอต ปลั๊กอิน และสไตล์ที่พร้อมใช้ ให้นำกลับมาใช้ก่อนสร้างใหม่ | `gallery_search` หรือ JSON ธรรมดา |
| [โปรเจกต์เริ่มต้น](#starter-projects) | ปลั๊กอิน สกิล บอต หรือกิจวัตรสำหรับเริ่มต้น พร้อม `AGENTS.md` | `casama init` |
| [ตัวตรวจปลั๊กอิน](#check-a-plugin) | การตรวจแบบเดียวกับที่ Casama รันตอนติดตั้ง | `npx @casama/plugin-check` |
| [ไคลเอนต์ TypeScript](/develop/typescript) | การเรียกที่มีชนิดข้อมูลครบทุกเส้นทาง API | `npm i @casama/client` |

## Agent kit

Agent kit คือชุดสกิล แยกตามงาน พร้อมเซิร์ฟเวอร์เอกสาร สกิลแต่ละตัวมีรูปแบบ ขีดจำกัด และขั้นตอนที่แน่นอนของงานนั้น และเอเจนต์จะโหลดเฉพาะเมื่องานต้องใช้

| สกิล | สำหรับ |
| --- | --- |
| `casama-overview` | Casama คืออะไร แนวคิดต่าง ๆ เอกสารอยู่ที่ไหน และควรโหลดสกิลไหนต่อ |
| `casama-plugin` | เขียน ตรวจ และเผยแพร่ [ปลั๊กอิน](/develop/plugins) |
| `casama-api` | เรียก [HTTP API](/develop/api): ลงชื่อเข้าใช้ แชทกับบอต ติดตามรอบการทำงาน การอนุมัติ [เว็บฮุก](/develop/webhooks) SDK และ CLI |
| `casama-a2a` | เผยแพร่บอตผ่าน [A2A](/develop/a2a) หรือเรียกเอเจนต์ภายนอก |
| `casama-bot-template` | [เทมเพลตบอต](/develop/bot-templates) และ [กิจวัตรกับสกิลในรูปแบบไฟล์](/develop/workspace-files) |
| `casama-gallery` | เพิ่มแอป สกิล บอตเริ่มต้น ไอเดียกิจวัตร ปลั๊กอิน และธีมลงใน [แกลเลอรี](https://gallery.casama.ai) |
| `casama-sites` | เผยแพร่หน้าเว็บเป็น [เว็บไซต์](/guide/sites-and-domains) บนที่อยู่ของตัวเอง เชื่อมต่อโดเมน อ่านเรคคอร์ด DNS และสถานะ |
| `casama-contribute` | แก้ไข Casama เอง ดู [ร่วมพัฒนา Casama](/develop/contributing) ด้วย |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor และเครื่องมืออื่น:** คัดลอกโฟลเดอร์ใน [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) ไปไว้ที่ที่เครื่องมือของคุณอ่านสกิล (สำหรับ Codex คือ `~/.codex/skills`) แล้วเพิ่มเซิร์ฟเวอร์เอกสารด้านล่าง

**บอต Casama:** ชุดนี้เป็นปลั๊กอิน Casama ด้วย ในการตั้งค่าของบอต ที่ **ปลั๊กอิน** ให้วาง `https://github.com/casama-ai/casama/tree/main/agent-kit`

## เซิร์ฟเวอร์เอกสาร

`https://api.casama.ai/mcp/docs` เป็นเซิร์ฟเวอร์ MCP (Streamable HTTP) ที่มีเครื่องมือสำหรับเอกสาร ไม่ต้องลงชื่อเข้าใช้ และมองไม่เห็นบัญชีใดเลย

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) และเครื่องมืออื่นที่รับ JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| เครื่องมือ | ทำอะไรได้ |
| --- | --- |
| `search_docs` | ค้นหาเอกสารด้วยคีย์เวิร์ดและคืนส่วนที่ตรงที่สุด |
| `read_doc` | หนึ่งหน้าในรูป markdown หรือเฉพาะบางส่วนของหน้า |
| `list_doc_pages` | ทุกหน้า พร้อมชื่อและที่อยู่ |
| `get_api_operation` | ค้นหาการทำงานของ API ด้วย operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) หรือคีย์เวิร์ด และแสดงพารามิเตอร์ request body และ response เป็นชนิดข้อมูล |

เซิร์ฟเวอร์ในเครื่อง `npx -y @casama/mcp` มีเครื่องมือชุดเดียวกัน บวก `check_plugin` และ `gallery_search` และเครื่องมือที่ใช้กับบอตของคุณเมื่อลงชื่อเข้าใช้ ถ้าใช้ `--docs-only` จะรันได้โดยไม่ต้องลงชื่อเข้าใช้ ดู [เชื่อมต่อแอป AI](/guide/mcp#docs-tools-for-building-on-casama)

เซิร์ฟเวอร์ที่โฮสต์เองก็ตอบที่ `/mcp/docs` เช่นกัน โดยใช้เอกสารที่มาพร้อมกับตัวเซิร์ฟเวอร์

## เอกสารแบบ markdown

| ที่อยู่ | มีอะไรบ้าง |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | สารบัญของทุกหน้า พร้อมสรุปหนึ่งบรรทัดและลิงก์ไปยัง markdown ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | หน้าใดก็ได้ในรูป markdown: เติม `.md` ต่อท้ายที่อยู่ เช่น [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | ทุกหน้าในไฟล์เดียว ประมาณ 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | HTTP API ในรูป OpenAPI 3.1 เซิร์ฟเวอร์ของคุณเองให้บริการเวอร์ชันของตัวเองที่ `/openapi.json` |

ปุ่มที่ด้านบนของทุกหน้าทำสิ่งเดียวกันด้วยมือ: **คัดลอกหน้า** คัดลอก markdown ของหน้านั้น ส่วน **เปิดใน Claude** และ **เปิดใน ChatGPT** จะเริ่มแชทที่อ่านหน้านั้น

## ดูแกลเลอรีก่อน

ก่อนที่เอเจนต์จะเขียนสกิล บอต กิจวัตร ปลั๊กอิน หรือสไตล์ใหม่ ให้ค้นใน [แกลเลอรี](https://gallery.casama.ai) ก่อน เพราะอาจมีคนทำไว้แล้ว และรายการในแกลเลอรีผ่านการตรวจและพร้อมเพิ่มทันที

- **MCP:** เครื่องมือ `gallery_search` ของ `npx -y @casama/mcp` รับคำธรรมดา และจะระบุประเภทที่ค้นก็ได้ (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`) แล้วคืนรายการที่ตรงที่สุด พร้อมสิ่งที่แต่ละรายการเข้าถึงได้ สิ่งที่ต้องใช้ และหน้าของรายการ
- **เทอร์มินัล:** `casama gallery search "summarize unread email"` หรือเริ่มจากบอตหรือปลั๊กอินด้วย `casama init --from-gallery bot/<id>` (หรือ `plugin/<id>`) ดู [CLI](/develop/cli#the-gallery-gallery)
- **JSON ธรรมดา** ไม่ต้องลงชื่อเข้าใช้:

| ไฟล์ | มีอะไรอยู่ข้างใน |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | ธีม ชุดสี วอลเปเปอร์ และสกิล |
| [`apps.json`](https://gallery.casama.ai/apps.json) | แอปที่บอตเชื่อมต่อได้ |
| [`bots.json`](https://gallery.casama.ai/bots.json) | บอตเริ่มต้น |
| [`routines.json`](https://gallery.casama.ai/routines.json) | ไอเดียกิจวัตร |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | ปลั๊กอินที่ตรวจแล้ว โดยแต่ละตัวล็อกไว้ที่คอมมิตเดียว |
| [`sets.json`](https://gallery.casama.ai/sets.json) | ชุดเริ่มต้นที่รวมรายการที่ใช้คู่กัน |
| [`authors.json`](https://gallery.casama.ai/authors.json) | ผู้เขียนและรายการของแต่ละคน |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | SHA-256 ของทุกไฟล์ข้างต้น ลงนามด้วย Ed25519 ใน `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | จำนวนคนที่ใช้แต่ละรายการ อะไรกำลังมาแรง และรอบการทำงานของรายการนั้นเสร็จบ่อยแค่ไหน โดยใช้คีย์ `<type>/<id>` ตัวเลขน้อยจะไม่แสดง |

แต่ละรายการมีหน้าที่ `https://gallery.casama.ai/i/<type>/<id>/` พร้อมปุ่ม **เปิดใน Casama** รูปแบบของแต่ละรายการอยู่ใน [รูปแบบแค็ตตาล็อกแกลเลอรี](/develop/gallery-format)

บอตใน Casama ก็ทำแบบเดียวกัน: เมื่อมีคนขอสิ่งที่บอตยังไม่มีสกิลหรือแอปรองรับ บอตจะค้นหาในแกลเลอรีและเสนอรายการที่ตรงเป็นการ์ดพร้อมปุ่ม **เพิ่ม**

## โปรเจกต์เริ่มต้น

[CLI](/develop/cli) เขียนจุดเริ่มต้นที่ผ่านการตรวจของ Casama ให้แล้ว:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

แต่ละอันมี `AGENTS.md` ที่บอกเอเจนต์เขียนโค้ดของคุณว่ารูปแบบนั้นมีกฎอะไร ตรวจงานอย่างไร และเอกสารอยู่ที่ไหน `init` ไม่ต้องลงชื่อเข้าใช้ และจะไม่เขียนทับไฟล์เดิม เว้นแต่คุณส่ง `--force`

ตัวอย่างในรีโปก็มีไฟล์แบบนี้เช่นกัน: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) และ [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample)

## ตรวจปลั๊กอิน

```sh
npx @casama/plugin-check . --strict
```

รันโค้ดเดียวกับที่ Casama รันตอนมีคนติดตั้งปลั๊กอิน และจบด้วยรหัส 1 เมื่อ Casama จะปฏิเสธปลั๊กอินนั้น (ถ้าใช้ `--strict` จะจบด้วยรหัส 1 เมื่อมีอะไรที่จะถูกข้ามด้วย) เอเจนต์รันได้ทุกครั้งที่แก้ไขและแก้ตามที่รายงาน ใน CI ให้ใช้ GitHub Action ตามที่อธิบายใน [ปลั๊กอิน](/develop/plugins#check-your-plugin)

## เคล็ดลับการทำงานกับเอเจนต์

- บอกให้โหลด `casama-overview` ก่อน หรืออ่าน `llms.txt` ก่อนวางแผนอะไรทั้งหมด
- ให้ค้นในแกลเลอรีก่อนสร้างสกิล บอต กิจวัตร หรือปลั๊กอิน
- สำหรับงาน API ให้ใช้ `get_api_operation` ค้นแต่ละการทำงาน แทนการเขียน request body จากความจำ API เปลี่ยนไปตามเวอร์ชัน แต่เอกสาร OpenAPI ไม่โกหก
- ชี้ไปที่เซิร์ฟเวอร์ของคุณเอง: เซิร์ฟเวอร์ MCP ในเครื่องอ่าน `CASAMA_API_URL` และ `/openapi.json` บนเซิร์ฟเวอร์ของคุณอธิบายสิ่งที่รันอยู่จริงทุกประการ
- สำหรับปลั๊กอิน ให้ใส่การตรวจปลั๊กอินไว้ในวงจร: เขียน ตรวจ แก้ แล้วค่อยคอมมิต

## ที่เกี่ยวข้อง

- [HTTP API](/develop/api)
- [ปลั๊กอิน](/develop/plugins)
- [เชื่อมต่อแอป AI (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [ไคลเอนต์ TypeScript](/develop/typescript)
