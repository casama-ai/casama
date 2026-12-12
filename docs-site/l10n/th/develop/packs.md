# ชุดรวม

ชุดรวมคือ[ปลั๊กอิน](./plugins.md)ที่นำมามากกว่าสกิลและเครื่องมือของบอต: บอตทั้งตัว กิจวัตร แอปที่ต้องเชื่อมต่อ สกิลของพื้นที่ทำงาน และสไตล์ ตั้งค่าให้ในการติดตั้งครั้งเดียว ยังคงเป็นโฟลเดอร์ Agent Plugins 1.0 โฟลเดอร์เดียวบน GitHub ส่วนที่เพิ่มอยู่ในโฟลเดอร์ `com.casama/` ซึ่งแอปอื่นที่อ่านรูปแบบนี้จะไม่สนใจ ชุดรวมจึงยังใช้งานได้ในฐานะปลั๊กอินธรรมดาที่อื่น

คนหาชุดรวมได้บนชั้น **ชุดรวม** ในแกลเลอรี หรือวางลิงก์ GitHub ที่ **แกลเลอรี > เพิ่มชุดรวมจากลิงก์** ก่อนติดตั้งอะไรก็ตาม จะเห็นบอต สกิล กิจวัตร แอป และสไตล์ทั้งหมด เอาเครื่องหมายถูกออกจากสิ่งที่ไม่ต้องการได้ ตอบคำถามของชุดรวม และดูว่ามันเข้าถึงอะไรได้บ้าง Casama ติดตั้งคอมมิตที่เขาดูตัวอย่างไปเป๊ะๆ

เริ่มจากตัวอย่าง [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack) หรือสร้างโครงขึ้นมา:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## โฟลเดอร์

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| ฟิลด์ | ทำอะไร |
|---|---|
| `format`, `version` | เป็น `"casama.pack"` และ `1` เสมอ เซิร์ฟเวอร์รุ่นเก่าจะปฏิเสธเวอร์ชันที่ใหม่กว่า แทนที่จะอ่านผิด |
| `title` | ชื่อที่คนเห็น ไม่เกิน 64 ตัวอักษร ถ้าไม่มี จะใช้ `name` ของปลั๊กอินที่แปลงให้อ่านง่าย (`stand-up-kit` → “Stand up kit”) `name` ของปลั๊กอินยังเป็นตัวตนของชุดรวมสำหรับการอัปเดต |
| `icon` | ชื่อไอคอน Lucide สำหรับชั้นวาง |
| `summary` | หนึ่งบรรทัด ไม่เกิน 160 ตัวอักษร |
| `inputs` | คำถามไม่เกิน 6 ข้อที่ถามตอนติดตั้ง ในรูปแบบของแกลเลอรี (`text`, `number`, `time`, `choice`...) `{{key}}` ในบุคลิก ข้อความเริ่มต้น คำสั่งของกิจวัตร และตารางเวลาจะถูกเติมด้วยคำตอบ คำตอบชนิด `time` ยังให้ `{{key.hour}}` และ `{{key.minute}}` ด้วย |
| `needs.apps` | แอปในตัวหรือแอปในแกลเลอรีที่ชุดรวมทำงานด้วยได้ดีที่สุด คนจะถูกขอให้เชื่อมต่อหลังติดตั้ง |
| `includes` | รายการในแกลเลอรีไม่เกิน 12 รายการที่ติดตั้งไปด้วยกัน (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`) หรือปลั๊กอินอื่นด้วย `url` และ `commit` |
| `workspace_skills` | สกิลจาก `skills/` ที่ไปอยู่ทั้งพื้นที่ทำงานแทนที่จะเป็นของบอตตัวใดตัวหนึ่ง สกิลที่ไม่มีบอตตัวไหนระบุชื่อก็ไปอยู่ที่พื้นที่ทำงานด้วย |
| `examples` | สิ่งที่ถามได้ไม่เกิน 3 ข้อ แสดงบนชั้นวาง |

placeholder ที่ไม่มีคำถามตรงกันจะทำให้ชุดรวมถูกปฏิเสธ ส่วนคำถามที่ไม่มีอะไรใช้จะเป็นคำเตือน ไฟล์การ์ด (`com.casama/cards/`) ไม่ถูกเติมตอนติดตั้ง: การผูก `{{result…}}` ของมันถูกเติมจากผลลัพธ์ของเครื่องมือทุกครั้งที่รัน ([การ์ดสำหรับเครื่องมือของคุณ](./plugins.md#cards-for-your-tools))

### บอต

`com.casama/bots/<id>.json` คือรูปแบบบอตของแกลเลอรีบวกสิ่งที่บอตได้จากชุดรวม:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` ระบุโฟลเดอร์ใต้ `skills/` `routines` ระบุไฟล์ใต้ `com.casama/routines/` และ `tools` ระบุเซิร์ฟเวอร์ใน `mcp.json` บอตที่ระบุเครื่องมือจะได้เซิร์ฟเวอร์ของปลั๊กอิน ถ้าไม่มีบอตตัวไหนระบุเลย บอตทุกตัวของชุดรวมจะได้
- `autonomy` เป็น `ask_always` หรือ `ask_risky` บอตของชุดรวมไม่เคยเริ่มแบบอิสระเต็มที่: `autonomous` จะถูกลดเป็น `ask_risky` พร้อมคำเตือน
- `rules` ใช้ได้แค่จำกัดสิ่งที่บอตทำได้: `ask` (ถามก่อน) หรือ `hand_off` (คนเป็นผู้ทำ) จับคู่ด้วย `tool`, `group` หรือ `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`) กฎที่อนุญาตจะถูกข้าม ไม่เกิน 20 กฎ
- `knowledge` มีแหล่งที่บอตอ่านได้ไม่เกิน 5 แหล่ง: `website` (ที่อยู่ `https`, `max_pages` ไม่เกิน 200 ค่าเริ่มต้น 20) หรือ `github` (รีโพซิทอรี `github.com`) ซิงค์ทุกวัน ซึ่งมีค่าใช้จ่ายเล็กน้อย ตัวอย่างจึงนับจำนวนหน้า

### กิจวัตร

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

กิจวัตรรันบนบอตที่ระบุไว้ ถ้าไม่ระบุก็บอตที่คนเลือก ถ้าไม่เลือกก็บอตตัวแรกของชุดรวม กิจวัตรจากชุดรวมที่ Casama ยังไม่ได้ตรวจจะเริ่มแบบปิดอยู่

### แอปและสไตล์

`com.casama/apps/<id>/app.json` คือรูปแบบแอปของแกลเลอรีบวก `name` แอปของชุดรวมเข้าไปอยู่ในรายการแอปของพื้นที่ทำงานนั้นเป็น `<pack>.<id>` แอปใช้ชื่อเดียวกับแอปในตัวหรือแอปในแกลเลอรีที่คุยกับโฮสต์อื่นไม่ได้

สไตล์คือไฟล์ธีม ชุดสี และวอลเปเปอร์ของแกลเลอรีบวก `name` จะเสนอให้บนอุปกรณ์หลังติดตั้ง และไม่เปลี่ยนสไตล์ของใครโดยอัตโนมัติ

## สิ่งที่เข้าถึงได้

ตัวอย่างและ `plugin-check` หาจากไฟล์ ไม่ใช่จากคำบอกของผู้เขียน ว่า:

- รันโค้ดหรือไม่ และบนคอมพิวเตอร์ของบอตกี่ตัว
- ทุกโฮสต์ที่เซิร์ฟเวอร์ แอป และความรู้ของมันคุยด้วย
- ข้อมูลลับและการตั้งค่าที่มันขอ
- กิจวัตรของมันสร้างรอบการทำงานตามกำหนดสัปดาห์ละกี่รอบ ตามคำตอบเริ่มต้น
- บอตของมันอ่านแหล่งความรู้และหน้าเว็บกี่รายการ

การอัปเดตที่เข้าถึงมากขึ้น (โฮสต์ ข้อมูลลับ หรือเซิร์ฟเวอร์ใหม่) จะถามอีกครั้งก่อนติดตั้ง

## การติดตั้ง อัปเดต และนำออก

- **การติดตั้ง** สร้างบอต สกิล กิจวัตร และการเชื่อมต่อแบบธรรมดา บอตผ่านขีดจำกัดและนโยบายโมเดลเดียวกับบอตที่คุณสร้างเอง สกิลของพื้นที่ทำงานต้องใช้ผู้ดูแล สำหรับคนอื่นจะถูกข้ามพร้อมหมายเหตุ กฎแกลเลอรีของพื้นที่ทำงาน (**การตั้งค่า > แกลเลอรี**) มีผล: ชุดรวมจากไดเรกทอรีตามรายการปลั๊กอิน (`plugin/<id>`) ลิงก์ตามรีโพซิทอรี (`repo/<owner>:<repo>`) ไฟล์หรือลิงก์แชร์ตามชื่อ (`pack/<name>`) เมื่อต้องได้รับการอนุมัติจากผู้ดูแล คำขอทั้งหมดจะรอผู้ดูแล
- **การอัปเดต** แสดง diff ของทุกบอต สกิล กิจวัตร แอป สไตล์ และเซิร์ฟเวอร์ สิ่งที่คุณแก้ไว้ยังเป็นของคุณ เว้นแต่คุณเลือกเวอร์ชันของชุดรวม สิ่งที่เวอร์ชันใหม่ตัดออกจะยังอยู่กับคุณ
- **การนำออก** เอาเครื่องมือของชุดรวมและรายการที่คุณไม่ได้เปลี่ยนออกไป บอตยังอยู่ เว้นแต่คุณสั่งให้ลบ และสิ่งที่คุณแก้ไว้ก็เช่นกัน

## แชร์เป็นชุดรวม

ใครก็แปลงบอตเป็นชุดรวมได้: **แชร์เป็นชุดรวม** ในแอป `casama packs export` หรือ `POST /v1/orgs/{id}/packs/export` มันเขียนบุคลิกของบอต สกิล (พร้อมไฟล์) กิจวัตรที่ตั้งเวลา แอปที่ใช้ (ตามชื่อ ไม่รวมการลงชื่อเข้าใช้) ปลั๊กอิน (ตามลิงก์และคอมมิต) และ ถ้าต้องการ สไตล์ของอุปกรณ์นี้ ความจำ แชท ไฟล์ และข้อมูลลับไม่ถูกใส่ไปเด็ดขาด ก่อนแชร์ ทุกไฟล์ถูกสแกนหาสิ่งที่ดูเหมือนคีย์ และค่าข้อมูลลับของพื้นที่ทำงานเอง

ลิงก์แชร์ (`POST /v1/orgs/{id}/packs/share`) ใช้ได้ 30 วันสำหรับทุกคนที่ลงชื่อเข้าใช้ และยุติก่อนกำหนดหรือรายงานได้

## ตรวจสอบ

```sh
npx @casama/plugin-check my-kit --strict
```

พิมพ์บอต สกิล กิจวัตร แอป สไตล์ กฎ คำถาม และสิ่งที่เข้าถึงของชุดรวม และล้มเหลวกับทุกอย่างที่ Casama จะปฏิเสธ workflow ของ GitHub จาก `casama init` รันการตรวจเดียวกันทุกครั้งที่ push

## API

| | |
|---|---|
| `POST /v1/packs/preview` | สิ่งที่ชุดรวมนำมา: ระบุ `url` (และ `commit`) `gallery_id` `share_token` หรือ `files` |
| `POST /v1/packs` | ติดตั้ง: แหล่งเดียวกันบวก `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on` 201 ติดตั้งแล้ว 202 รอผู้ดูแล |
| `GET /v1/packs?org_id=` | ชุดรวมที่ติดตั้งแล้ว พร้อมแต่ละรายการและว่าคุณแก้ไขหรือไม่ |
| `GET`/`POST /v1/packs/{id}/update` | เวอร์ชันใหม่ในรูป diff ใช้ด้วย `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | นำออก |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | แชร์เป็นชุดรวม |
| `GET`/`DELETE /v1/pack-shares/{token}` | ตัวอย่างของลิงก์แชร์ และการยุติลิงก์ |
| `GET /v1/gallery/packs` | ชั้นวางชุดรวม |

ยังมี: `casama packs preview|install|list|update|remove|export` ใน [CLI](./cli.md) `client.packs` ใน[ไคลเอนต์ TypeScript](./typescript.md) `client.packs` ใน [Dart SDK](./sdk.md) และ `list_packs`, `preview_pack` และ `install_pack` ผ่าน MCP

## ขีดจำกัด

บอตละไม่เกิน 5 ตัว สกิล 30 รายการ กิจวัตร 20 รายการ แอป 12 รายการ สไตล์ 12 รายการ includes 12 รายการ คำถาม 6 ข้อ กฎ 20 ข้อ และแหล่งความรู้ 5 แหล่ง ส่วนขีดจำกัดของปลั๊กอิน (400 ไฟล์ 10 MB) ใช้กับทั้งโฟลเดอร์
