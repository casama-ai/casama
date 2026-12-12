# รูปแบบแค็ตตาล็อกแกลเลอรี

[แกลเลอรี](https://gallery.casama.ai)คือโฟลเดอร์ของรายการที่ใครก็เพิ่มได้ด้วย pull request ไปที่ [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) ตัวตรวจจะแปลงโฟลเดอร์เป็นไฟล์ JSON ไม่กี่ไฟล์ที่เซิร์ฟเวอร์ Casama แอป และแกลเลอรีบนเว็บอ่าน หน้านี้อธิบายโฟลเดอร์ ทุกฟิลด์ของ `item.json` เทสต์ของสกิล ชุดเริ่มต้น และไฟล์ที่ตัวตรวจเขียน โฟลเดอร์ใดที่จัดแบบเดียวกันก็เป็นแค็ตตาล็อกที่ใช้ได้ คุณจึงรันของตัวเองได้

## โฟลเดอร์

แต่ละรายการคือโฟลเดอร์ที่ตั้งชื่อตาม id ของมัน (ตัวพิมพ์เล็ก ตัวเลข และขีดกลาง):

| ประเภท | โฟลเดอร์ | ไฟล์ที่อยู่ข้าง `item.json` | สิทธิ์การใช้งาน |
| --- | --- | --- | --- |
| ธีม | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| ชุดสี | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| วอลเปเปอร์ | `wallpapers/<id>/` | `wallpaper.json` และรูปของมัน | CC0-1.0, CC-BY-4.0 |
| สกิล | `skills/<id>/` | `SKILL.md` ไฟล์ที่มันใช้ และ `tests.json` (ไม่บังคับ) | MIT, Apache-2.0 |
| แอป | `apps/<id>/` | `app.json` และ `logo.svg` (ไม่บังคับ) | CC0-1.0 |
| บอตเริ่มต้น | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 หรือ CC-BY-4.0 |
| ไอเดียกิจวัตร | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 หรือ CC-BY-4.0 |
| ปลั๊กอิน | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| ชุดเริ่มต้น | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

เอกสารของแต่ละประเภท (`theme.json`, `app.json`, `bot.json` และอื่นๆ) อธิบายไว้ใน [README](https://github.com/stackwares/casama-gallery#readme) ของแค็ตตาล็อก

### ภาพปก

สกิล บอตเริ่มต้น ไอเดียกิจวัตร ปลั๊กอิน และชุดเริ่มต้น มีภาพปกที่วาดไว้ได้ (ไม่บังคับ) คือ `cover.webp` ข้าง `item.json` ต้องเป็นภาพ WebP จริง เป็นสี่เหลี่ยมจัตุรัส ด้านละ 256 ถึง 1024 px และไม่เกิน 80 KB ภาพปกใช้แสดงผลเท่านั้น: ไม่รวมใน `files`, `sha256` และ `size` ของรายการ การเพิ่มหรือเปลี่ยนภาพปกจึงไม่เปลี่ยนแฮชของรายการและไม่แสดงเป็นการอัปเดต เมื่อมีภาพปก เรคคอร์ดในดัชนีจะได้ `cover` (เช่น `"sets/founder-kit/cover.webp"` สัมพัทธ์กับรากของแค็ตตาล็อก) และเซิร์ฟเวอร์ส่ง URL แบบสมบูรณ์บนที่อยู่ของแค็ตตาล็อกเองให้แอป แอปแสดงภาพปกบนการ์ดแกลเลอรีและในตัวเลือก

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| ฟิลด์ | รูปแบบ | กฎ |
| --- | --- | --- |
| `name` | สตริง | 1 ถึง 60 ตัวอักษร |
| `author` | `{ name, url?, handle? }` | `name` ไม่เกิน 80 ตัวอักษร `url` เป็น https `handle` (`[a-z0-9-]` ไม่เกิน 39) จัดกลุ่มรายการของผู้เขียนไว้ในหน้าผู้เขียนหน้าเดียว ถ้าไม่มี รายการจะถูกจัดกลุ่มตาม slug ของชื่อ |
| `license` | สตริง | หนึ่งในสิทธิ์การใช้งานของประเภทนั้นที่ระบุข้างบน |
| `tags` | อาร์เรย์ของสตริง | ไม่เกิน 8 แต่ละแท็ก `[a-z0-9-]` ไม่เกิน 24 ตัวอักษร |
| `category`, `icon` | สตริง | หมวดหมู่ของสกิลในแค็ตตาล็อก (จำเป็นสำหรับสกิล) และชื่อไอคอน Lucide |
| `featured` | บูลีน | แสดงเป็นตัวเลือกแนะนำ |
| `pick` | สตริง | ไม่เกิน 140 ตัวอักษร: เหตุผลที่เป็นตัวเลือกแนะนำ ใช้ได้เมื่อมี `featured: true` เท่านั้น |
| `retired` | บูลีน | ซ่อนจากรายการ คนที่เพิ่มไปแล้วยังมีอยู่ |
| `replaced_by` | `{ type, id }` | สำหรับรายการที่เลิกใช้แล้ว: ให้ใช้อะไรแทน ต้องมีอยู่จริง |
| `version` | จำนวนเต็ม | เริ่มที่ 1 เพิ่มค่าเมื่อรายการเปลี่ยนในแบบที่คนควรอัปเดต |
| `added` | `YYYY-MM-DD` | **จำเป็น** วันที่รายการเข้ามาอยู่ในแกลเลอรี |
| `updated` | `YYYY-MM-DD` | ไม่บังคับ ค่าเริ่มต้นคือวันที่ใน changelog ที่ใหม่สุด ถ้าไม่มีใช้ `added` |
| `changelog` | `[{ version, date, note, breaking? }]` | เรียงจากใหม่สุด เวอร์ชันลดลงเรื่อยๆ และรายการบนสุดเท่ากับ `version` จำเป็นเมื่อ `version` มากกว่า 1 `note` ไม่เกิน 160 ตัวอักษร `breaking: true` ทำให้แอปถามก่อนอัปเดต |
| `examples` | อาร์เรย์ของสตริง | พรอมต์ 1 ถึง 3 รายการ ไม่เกิน 160 ตัวอักษร ให้คนลองใช้ สำหรับสกิล แอป และบอต |
| `access` | ออบเจกต์ | สิ่งที่รายการแตะต้องได้ สำหรับสกิล แอป กิจวัตร บอต และปลั๊กอิน ดูด้านล่าง |
| `needs` | `{ apps?, skills? }` | สิ่งที่กิจวัตรหรือบอตต้องมีก่อน ดูด้านล่าง |
| `inputs` | อาร์เรย์ของ question | คำถามไม่เกิน 6 ข้อที่ถามเมื่อเพิ่มกิจวัตรหรือบอต ดูด้านล่าง |
| `remix_of` | `{ type, id }` | รายการในแกลเลอรีที่นำมาดัดแปลง ต้องมีอยู่จริง |
| `min_app`, `min_server` | `x.y.z` | เวอร์ชันต่ำสุดของแอปหรือเซิร์ฟเวอร์ที่ใช้รายการนี้ได้ แอปรุ่นเก่าจะซ่อนรายการ เซิร์ฟเวอร์รุ่นเก่าจะตัดออก |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | แสดงในแถวตามฤดูกาลระหว่างวันเหล่านี้ คาบเกี่ยวสิ้นปีได้ (`12-01` ถึง `01-06`) |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` และ `writes`: วลีสั้นๆ ไม่เกิน 8 วลี วลีละไม่เกิน 40 ตัวอักษร เขียนถึงคนที่จะเพิ่มรายการนี้ (“ไฟล์ที่คุณแชร์”, “สร้างและแก้ไขไฟล์ Word”)
- `runs_code` และ `computer`: รายการนั้นรันโค้ดและต้องใช้คอมพิวเตอร์ของบอตหรือไม่ สกิลที่มีสคริปต์มาด้วย (`.py`, `.sh`, `.js` และไฟล์ทำนองเดียวกัน) ได้ทั้งสองค่าเสมอ และการระบุ `false` ถือเป็นข้อผิดพลาด
- `credits`: `none`, `low`, `medium` หรือ `high` เป็นแนวทางคร่าวๆ ว่ารอบการทำงานหนึ่งรอบเสียค่าใช้จ่ายเท่าไร

เมื่อการอัปเดตทำให้ `access` กว้างขึ้น (อ่านหรือเขียนเพิ่ม หรือมีโค้ดทั้งที่เดิมไม่มี) แอปจะแสดงความแตกต่างและถามก่อนอัปเดต

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` คือ id ของแอปในแกลเลอรีหรือ id ของแอปในตัว (`gmail`, `google_calendar`, `slack`, `github` และอื่นๆ) `skills` คือ id ของสกิลในแกลเลอรี การติดตั้งรายการนี้จะติดตั้งสกิลด้วย และพาคนใช้ผ่านการเชื่อมต่อแต่ละแอป

### inputs

คำถามที่ถามเมื่อเพิ่มกิจวัตรหรือบอต คำตอบแต่ละข้อจะเติมใน `{{key}}` ของ `instructions_md` ในกิจวัตร หรือ `persona` และ `starters` ของบอต

| ฟิลด์ | กฎ |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$` และไม่ซ้ำกัน |
| `label` | 1 ถึง 60 ตัวอักษร |
| `type` | `text`, `choice`, `time` (`HH:MM` แบบ 24 ชั่วโมง) หรือ `timezone` (`Europe/Berlin`, `UTC`) |
| `options` | ใช้กับ `choice` เท่านั้น: 2 ถึง 8 ตัวเลือก ตัวเลือกละไม่เกิน 60 ตัวอักษร |
| `default` | จำเป็น 1 ถึง 120 ตัวอักษร และต้องเข้ากับชนิด ฟอร์มเริ่มต้นด้วยค่านี้ และเซิร์ฟเวอร์รุ่นก่อนมี inputs ก็ใช้ค่านี้ |
| `help` | ไม่บังคับ ไม่เกิน 120 ตัวอักษร |

input ชนิด `time` ที่ชื่อ `time` ใช้ตั้งตารางเวลาของกิจวัตรได้ด้วย:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

ทุก placeholder ต้องมี input และทุก input ต้องถูกใช้ คำตอบห้ามมี `{` หรือ `}`

## เทสต์ของสกิล

โฟลเดอร์สกิลมี `tests.json` ได้ โดยมี 1 ถึง 5 เคส:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` ไม่เกิน 500 ตัวอักษร และ `expect` ซึ่งเป็นเกณฑ์ที่เขียนด้วยคำธรรมดา ไม่เกิน 300 ไฟล์นี้เป็นส่วนหนึ่งของสกิลเหมือนไฟล์อื่น ในรีโพซิทอรี Casama `node scripts/gallery-skill-tests.mts` รันแต่ละพรอมต์โดยโหลดสกิล แล้วให้โมเดลตรวจคำตอบกับ `expect` (ต้องมี `OPENROUTER_API_KEY` ส่วน `GALLERY_TEST_MODEL` และ `GALLERY_JUDGE_MODEL` ใช้เลือกโมเดล) แล้วเขียน `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

สกิลที่ผ่านในเวอร์ชันปัจจุบันจะได้ `tested: { version, date }` ในเรคคอร์ด ซึ่งแอปแสดงเป็น **ตรวจแล้ว**

## ชุดเริ่มต้น

`sets/<id>/set.json` รวมรายการที่คนมักเพิ่มพร้อมกัน:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` ไม่เกิน 200 ตัวอักษร `icon` เป็นชื่อ Lucide และมี 2 ถึง 12 รายการชนิด `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` หรือ `plugin` ทุกรายการต้องอยู่ในแกลเลอรีและไม่ถูกเลิกใช้ `tags` ของชุด (ใน `item.json`) เป็นคำที่ใช้จับคู่ในการเริ่มต้นใช้งานด้วย: ชุดที่แท็กมีคำตรงกับสิ่งที่ใครสักคนบอกว่าอยากทำจะถูกแนะนำ ใส่แท็กให้ชุดอย่างน้อยสามแท็ก

## รายการ

`lists/<id>.json` เก็บเนื้อหาที่ Casama อ่านแทนสำเนาในตัว (D-372) ไม่ใช่รายการ: ไม่มีโฟลเดอร์หรือ `item.json` มีแค่ `name`, `version`, วันที่ `updated` และฟิลด์ของรายการนั้น ถ้าอ่านรายการไม่ได้ หรือฟิลด์ใดขาดไป จะย้อนกลับไปใช้สำเนาในตัว และข้อความของแกลเลอรีแสดงในแอปเป็นภาษาอังกฤษเท่านั้น

| ไฟล์ | เก็บอะไร |
| --- | --- |
| `search-words.json` | `words`: คำเพิ่มเติมที่การค้นหาในแกลเลอรีจับคู่ด้วย เช่น `{ "email": ["mail", "inbox"] }` ไม่เกิน 12 คำต่อคีย์ อ่านโดยแอป `gallery.search` ของบอต และเซิร์ฟเวอร์ MCP |
| `welcome.json` | `focus`: ตัวเลือกของแชทต้อนรับตาม id ที่กำหนดไว้ (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`) แต่ละตัวมี `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`) `starters` (id ของบอต) ไม่เกิน 4 ตัว และ `apps` 4 รายการ |
| `starters.json` | ข้อความเริ่มต้นของหน้าจอว่าง: `library` (ไม่เกิน 9 รายการ ประกอบด้วย `id`, `label`, `prompt`, `icon` ของ Lucide, `hue`) `tasks` และ `support` (ไม่เกิน 6 รายการ ประกอบด้วย `id`, `text`) |
| `app-curation.json` | ฟิลด์สำหรับแสดงผลของแอปในตัวเท่านั้น: `apps` (`id` และ `name`, `description`, `color`, `featured` ที่ไม่บังคับ) `order` และ `starter_apps` (id ไม่เกิน 8 รายการสำหรับแชทว่าง) การลงชื่อเข้าใช้ สโคป และที่อยู่เซิร์ฟเวอร์ยังอยู่ในโค้ด |

ตัวตรวจเขียนสิ่งเหล่านี้ลง `lists.json` เป็นเรคคอร์ด `{ type: "list", id, name, version, updated, document }` เซิร์ฟเวอร์อ่าน `lists.json` จากแกลเลอรีหลักเท่านั้น ไม่เคยอ่านจากแค็ตตาล็อกที่เพิ่มเข้ามา

บอตเริ่มต้น 26 ตัวที่มาพร้อม Casama ก็อยู่ใน `bots/` ภายใต้ id ของตัวเองเช่นกัน และสำเนาในแกลเลอรีมีผลเหนือกว่าสำเนาในตัว

## ชุดรวม

ชุดรวมแสดงรายการเหมือนปลั๊กอินทั่วไป: รายการ `plugins/<id>/plugin.json` ที่ปักไว้ที่คอมมิตซึ่งผ่านการตรวจ เมื่อโฟลเดอร์ ณ คอมมิตนั้นมี `com.casama/pack.json` เซิร์ฟเวอร์จะแสดงบนชั้น **ชุดรวม** พร้อมสิ่งที่อยู่ข้างใน (หาจากโฟลเดอร์ แคชตามคอมมิต) และชุดเริ่มต้นก็ปรากฏบนชั้นเดียวกัน การติดตั้งชุดรวมจากไดเรกทอรีนับรวมเข้ากับการใช้งานและรางวัลของรายการปลั๊กอิน ดู[ชุดรวม](/develop/packs)สำหรับรูปแบบ

## ไฟล์ที่ตัวตรวจเขียน

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| ไฟล์ | เก็บอะไร |
| --- | --- |
| `index.json` | ธีม ชุดสี วอลเปเปอร์ และสกิล |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | ประเภทที่เหลือ ไฟล์ละประเภท |
| `lists.json` | [รายการ](#lists) |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }` |
| `prompts.json` | พรอมต์ของข้อความทักทายและการตั้งค่า: `{ schema: 1, items: [{ id, version, text }] }` (ดู[พรอมต์](#prompts)) |
| `prompts/versions.json` | เวอร์ชันของแต่ละพรอมต์และ sha256 ของข้อความ ข้อความที่เปลี่ยนจะได้เวอร์ชันถัดไป |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` ครอบคลุมทุกไฟล์ข้างบน `created` คือวันที่ `updated` ที่ใหม่สุดในแค็ตตาล็อก |
| `manifest.sig` | เขียนใน CI ด้วย `node sign.mjs` ไม่เคยถูกคอมมิต |

`index.json` มีเฉพาะสี่ประเภทดั้งเดิมเท่านั้น เพราะแอปและเซิร์ฟเวอร์รุ่นก่อนมีประเภทอื่นอ่านไม่ได้ ทุกประเภทใหม่จึงมีไฟล์ของตัวเอง ทุกไฟล์รายการเป็น `{ "schema": 1, "items": [...] }` และแต่ละเรคคอร์ดมีหน้าตาดังนี้:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

ฟิลด์จะปรากฏเมื่อรายการมีเท่านั้น: `category`, `icon`, `description`, `requires` (สิ่งที่สไตล์ต้องการจากแอป) `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` และ `tested` `document` คือสิ่งที่การ์ดหรือการติดตั้งต้องใช้โดยไม่ต้องขอเพิ่ม สำหรับกิจวัตรหรือบอตที่มี inputs จะมีค่าเริ่มต้นเติมไว้แล้ว และ `template` เก็บฟิลด์พร้อม placeholder ของมัน `sha256` ครอบคลุมทุกไฟล์ในโฟลเดอร์ (พาธที่เรียงแล้ว ความยาว และไบต์) และการติดตั้งจะตรวจค่านี้

## เอเจนต์เขียนโค้ด

`coding-agents.json` คือรายการ[เอเจนต์เขียนโค้ด](/guide/coding-agents)ที่บอตใช้ได้ Casama เป็นผู้เขียน pull request จากภายนอกจะถูกปฏิเสธ และตัวตรวจจะตรวจสอบแต่ไม่เขียนทับ เซิร์ฟเวอร์อ่านจากแกลเลอรีหลักเท่านั้น และเฉพาะเมื่อ manifest ที่ลงนามครอบคลุมไฟล์นี้ ไม่เช่นนั้นจะใช้รายการในตัว รายการที่เซิร์ฟเวอร์อ่านไม่ได้ หรือที่ `min_server` ใหม่กว่าเซิร์ฟเวอร์ จะถูกข้าม และคงรายการในตัวที่มี id เดียวกันไว้

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` มีหนึ่งเทมเพลตต่อหนึ่งที่ใน `where` (`my_computer`, `bot_computer`) placeholder ที่ใช้ได้มีแค่ `{task}`, `{folder}` และ `{result_file}` แบบทั้งคำ เซิร์ฟเวอร์จะใส่เครื่องหมายคำพูดครอบค่าให้ ทุกคำสั่งในเทมเพลตต้องขึ้นต้นด้วย `bin` เครื่องหมายคำพูด `;`, `&&`, `||`, `|` และการเปลี่ยนเส้นทางอย่าง `2>&1` ใช้ได้ แต่ `$` เครื่องหมายแบ็กทิก และ placeholder อื่นใช้ไม่ได้
- `result`: `json_result`, `marker` (พร้อม `{result_file}`), `json_field:<name>`, `stream_json` หรือ `tail`
- ไม่บังคับ: `browser` (`claude` หรือ `codex` ซึ่งเป็นแฟล็กของเครื่องมือเบราว์เซอร์) `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`
- เอเจนต์อื่นนอกจาก Claude Code, Codex, Cursor, Pi และ T3 Code ต้องกดอนุญาตหนึ่งครั้งบนคอมพิวเตอร์แต่ละเครื่อง

## พรอมต์

`prompts/<id>.md` เก็บข้อความที่บอตทำตามสำหรับข้อความทักทายและการสัมภาษณ์ตั้งค่า (D-374) เซิร์ฟเวอร์อ่าน `prompts.json` จากแค็ตตาล็อกหลักทุก 15 นาที ไม่เคยอ่านจากแหล่งเสริม และใช้สำเนาในตัวสำหรับพรอมต์ที่ขาดหรือไม่ผ่านการตรวจ pull request ที่ผ่านการรีวิวจึงเปลี่ยนสิ่งที่บอตทุกตัวทำได้โดยไม่ต้องดีพลอย

| Id | ใช้ทำอะไร |
| --- | --- |
| `checkin.brief` | สรุปช่วงเช้า |
| `checkin.scan` | การสแกนข้อความทักทาย |
| `checkin.setup_scan` | เพิ่มเข้าไปในการสแกนครั้งแรกหลังตั้งค่า |
| `checkin.reason.connection`, `checkin.reason.event` | เพิ่มเข้าไปในการสแกนที่เริ่มจากการเชื่อมต่อแอปหรือการเปลี่ยนแปลงของแอป |
| `setup.guide` | การสัมภาษณ์ตั้งค่า |

ส่วนที่โค้ดตรวจหาไม่อยู่ในไฟล์เหล่านี้และห้ามอยู่: บรรทัดเปิดของสรุป (“Write my morning brief for today.”) ของการสแกน (“Check-in scan.”) คำตอบ “Quiet day” และ `NOTHING_NEW` และ “You're all set.” ในสรุปการตั้งค่า เซิร์ฟเวอร์เพิ่มส่วนเหล่านี้รอบข้อความ และตัวตรวจจะปฏิเสธไฟล์ที่มีส่วนเหล่านี้ ข้อความยาว 20 ถึง 8000 ตัวอักษร

`node check.mjs` ให้เวอร์ชันถัดไปแก่พรอมต์ที่เปลี่ยน `--check` จะล้มเหลวเมื่อ `prompts.json` หรือ `versions.json` ล้าสมัย pull request ที่เปลี่ยนพรอมต์จะรัน eval ของพรอมต์กับโมเดลจริง (`packages/evals/src/prompts.ts` งาน `prompts` ใน `.github/workflows/evals.yml`): สรุปของวันเงียบยังขึ้นต้นด้วย “Quiet day” การสแกนที่ไม่มีอะไรยังตอบ `NOTHING_NEW` และการสัมภาษณ์ตั้งค่ายังเปิดด้วยการ์ด eval ยังรันทุกคืนด้วย ถ้าจะรันด้วยมือ:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## การลงนาม

เซิร์ฟเวอร์ Casama ตรวจ `manifest.sig` ซึ่งเป็นลายเซ็น Ed25519 แบบ base64 บนไบต์ที่แน่นอนของ `manifest.json` ด้วยคีย์สาธารณะของแค็ตตาล็อก แล้วตรวจไฟล์ JSON แต่ละไฟล์ที่อ่านกับแฮชใน manifest หากต้องการลงนามแค็ตตาล็อกของคุณเอง:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` เป็น PKCS8 PEM หรือ seed ดิบ 32 ไบต์แบบ base64 ส่วนคีย์สาธารณะคือ 32 ไบต์ดิบแบบ base64 เก็บคีย์ส่วนตัวไว้ในข้อมูลลับของ CI ของคุณ ห้ามอยู่ในรีโพซิทอรี

## ที่เกี่ยวข้อง

- [รูปแบบเทมเพลตบอต](/develop/bot-templates)
- [ปลั๊กอิน](/develop/plugins)
- [สร้างด้วยเอเจนต์ AI](/develop/agents): สกิล `casama-gallery` เพิ่มรายการให้คุณ
