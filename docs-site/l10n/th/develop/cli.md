# CLI

`casama` คือไคลเอนต์บรรทัดคำสั่งของ Casama ใช้คุยกับเซิร์ฟเวอร์ Casama ได้ทุกเครื่อง: ลงชื่อเข้าใช้ จัดการพื้นที่ทำงานและคนในนั้น คีย์โมเดลและบอต แชทกับบอตและดูมันทำงาน อ่านและจัดการการสนทนา การอนุมัติ กิจวัตร งาน ตัวติดตาม ความจำ สกิล ปลั๊กอิน แอป ข้อมูลลับ ความรู้ ช่องทาง โปรเจกต์ คลัง และการเรียกเก็บเงิน เข้าถึงคอมพิวเตอร์ของบอต ย้ายกิจวัตรและสกิลเป็นไฟล์ และรันเซิร์ฟเวอร์ของคุณเอง ทุกคำสั่งพิมพ์ JSON ให้สคริปต์ใช้ได้

## ติดตั้ง

### Homebrew (macOS และ Linux)

```sh
brew install stackwares/tap/casama
```

### ไบนารีรุ่นเผยแพร่

CLI แต่ละรุ่นบน [GitHub](https://github.com/casama-ai/casama-releases/releases) (แท็ก `cli-v<version>`) มีไบนารีเนทีฟสำหรับแต่ละแพลตฟอร์ม พร้อมไฟล์ checksum SHA-256 อยู่ข้างกัน:

| แพลตฟอร์ม | ไฟล์ |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

ไบนารีนี้ครบในตัว ไม่ต้องมีรันไทม์ Dart

### จากซอร์สโค้ด

ด้วย [Dart SDK](https://dart.dev/get-dart) 3.13 ขึ้นไป และโคลนของรีโพซิทอรี:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## เชื่อมต่อและลงชื่อเข้าใช้

CLI คุยกับ Casama Cloud (`https://api.casama.ai`) จนกว่าคุณจะชี้ไปที่อื่น สำหรับเซิร์ฟเวอร์ของคุณเอง ให้บันทึกที่อยู่ไว้ครั้งเดียว แล้วลงชื่อเข้าใช้:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` ถามรหัสผ่านของคุณ (หรืออ่านจาก `CASAMA_PASSWORD`) ถ้าบัญชีเปิดการลงชื่อเข้าใช้สองขั้นตอน จะถามรหัสจากแอปยืนยันตัวตน (หรือรับ `--code` หรือ `CASAMA_2FA_CODE`) ถ้าใช้ `--magic-link` จะส่งรหัสครั้งเดียวไปทางอีเมล แล้วให้คุณพิมพ์รหัสนั้นแทนการใช้รหัสผ่าน ในสคริปต์ ให้ลงชื่อเข้าใช้ด้วยรหัสในสองรอบ: `casama login -e <email> --magic-link </dev/null` ส่งอีเมลแล้วหยุด (ไม่มีรหัสในอินพุต) จากนั้น `casama login -e <email> --magic-code <code>` ลงชื่อเข้าใช้โดยไม่ส่งอีเมลอีก

คำสั่งส่วนใหญ่ทำงานในพื้นที่ทำงานเดียว ตั้งค่าเริ่มต้นไว้ จะได้ไม่ต้องใส่ `--org` ทุกครั้ง:

```sh
casama org list
casama org use acme
```

### การตั้งค่าเก็บไว้ที่ไหน

| ไฟล์ | มีอะไรอยู่ข้างใน |
| --- | --- |
| `~/.config/casama/config.json` | `api_url` ที่บันทึกไว้และ `org` เริ่มต้น |
| `~/.config/casama/session.json` | เซสชันของคุณ (โทเค็นเข้าถึงและโทเค็นรีเฟรช) อ่านได้เฉพาะคุณ |

บน Windows โฟลเดอร์คือ `%APPDATA%\casama` ตั้ง `CASAMA_CONFIG_DIR` เพื่อใช้โฟลเดอร์อื่น เช่น หนึ่งโฟลเดอร์ต่อเซิร์ฟเวอร์ CLI รีเฟรชเซสชันเอง ส่วน `casama logout` ลบเซสชันทิ้ง

ที่อยู่ API มาจากแหล่งเหล่านี้ตามลำดับ: `--api`, `CASAMA_API_URL`, `api_url` ที่บันทึกไว้ และสุดท้ายคือ `https://api.casama.ai` (Casama Cloud) `casama config` แสดงที่อยู่ที่ใช้อยู่

## ตัวเลือกส่วนกลาง

| ตัวเลือก | ความหมาย |
| --- | --- |
| `--api <url>` | URL ฐานของ API สำหรับคำสั่งนี้ |
| `--json` | พิมพ์ JSON แทนข้อความ (ดู[การเขียนสคริปต์](#scripting-with-json)) |
| `--version` | พิมพ์เวอร์ชันของ CLI |
| `-h`, `--help` | วิธีใช้ของคำสั่งใดก็ได้ หรือใช้ `casama help <command>` |

ใส่ตัวเลือกส่วนกลางไว้ก่อนคำสั่ง: `casama --json bot list`

หลายคำสั่งรับ `--org` (`-o`): slug หรือ id ของพื้นที่ทำงาน ถ้าไม่ใส่ จะใช้ค่าเริ่มต้นจาก `casama org use` ระบุบอตด้วย id หรือชื่อก็ได้ (ไม่แยกตัวพิมพ์เล็กใหญ่)

คำสั่งที่ลบ เพิกถอน รีเซ็ต หรือใช้เงิน จะแค่บอกว่าจะทำอะไร เว้นแต่คุณใส่ `--yes` (`-y`) เมื่อใช้ `--json` จะพิมพ์ `{"would": ..., "confirm": "--yes"}` ตัวเลือกข้อความยาว (`--persona`, `--instructions`, `--notes` และอื่นๆ ที่คล้ายกัน) รับ `@file` เพื่ออ่านข้อความจากไฟล์

## คำสั่ง

### บัญชีและการลงชื่อเข้าใช้

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama config [--api-url <url>]` | แสดงที่อยู่ API และโฟลเดอร์คอนฟิก ถ้าใส่ `--api-url` จะบันทึกที่อยู่นั้น |
| `casama signup --email <email> [--password <pw>]` | สร้างบัญชี ถ้าเซิร์ฟเวอร์ส่งอีเมลยืนยัน ให้ยืนยันก่อน แล้วค่อยลงชื่อเข้าใช้ |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | ลงชื่อเข้าใช้ `-e` คือรูปย่อของ `--email` `--code` คือรหัสลงชื่อเข้าใช้สองขั้นตอน ส่วน `--magic-code` คือรหัสครั้งเดียวที่ส่งทางอีเมล |
| `casama logout` | ลืมเซสชันที่เก็บไว้ |
| `casama whoami` | อีเมลของคุณ และพื้นที่ทำงานของคุณพร้อมบทบาทในแต่ละที่ |
| `casama pair` | แสดง QR code ที่ลงชื่อเข้าใช้โทรศัพท์เป็นคุณ บนเซิร์ฟเวอร์ที่ CLI นี้ชี้อยู่ ใช้ได้ครั้งเดียวภายในห้านาที อย่าแชร์ ใครสแกนก็ลงชื่อเข้าใช้เป็นคุณ |
| `casama account export [-o <file.zip>]` | ดาวน์โหลดทุกอย่างที่คุณมองเห็นเป็น ZIP ของไฟล์ JSON (ค่าเริ่มต้น `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | ลบบัญชีของคุณและพื้นที่ทำงานที่คุณเป็นเจ้าของคนเดียว หลังช่วงผ่อนผัน จะให้พิมพ์อีเมลของคุณ เว้นแต่ใส่ `--confirm` |

`--email` มาจาก `CASAMA_EMAIL` ได้ และ `--password` มาจาก `CASAMA_PASSWORD` ได้

`pair` ใช้ได้กับทุกเซิร์ฟเวอร์ รวมถึง Casama Cloud ถ้าเซิร์ฟเวอร์ตอบเฉพาะบนคอมพิวเตอร์หรือเครือข่ายของคุณเอง `pair` จะบอกให้ทราบ โทรศัพท์ที่อยู่ที่อื่นต้องเปิด[การเข้าถึงระยะไกล](#self-hosting-selfhost)ก่อน (`casama selfhost remote on`)

### พื้นที่ทำงาน: `org` และ `invite`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama org list` | พื้นที่ทำงานของคุณ: slug ชื่อ และบทบาท |
| `casama org create <name> [--slug <slug>]` | สร้างพื้นที่ทำงาน คุณเป็นเจ้าของ |
| `casama org use <slug or id>` | ตั้งพื้นที่ทำงานเริ่มต้นสำหรับคำสั่งอื่น |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | เชิญคนเข้าพื้นที่ทำงานเริ่มต้น หรือที่ระบุด้วย `--org` (บทบาทเริ่มต้นคือ `member`) |
| `casama invite accept <token>` | เข้าร่วมพื้นที่ทำงานด้วยโทเค็นคำเชิญ |
| `casama org members` | คนในพื้นที่ทำงานและบทบาทของแต่ละคน |
| `casama org invites` | คำเชิญทางอีเมลที่ยังรออยู่ |
| `casama org invite-resend <invite id>` | ส่งอีเมลคำเชิญที่ยังรออยู่อีกครั้ง |
| `casama org invite-revoke <invite id> [--yes]` | ยกเลิกคำเชิญที่ยังรออยู่ |
| `casama org invite-batch <file> [--role member\|admin]` | เชิญหลายคนจากไฟล์รายการอีเมล |
| `casama org invite-links` | ลิงก์เชิญที่คนใช้เข้าร่วมได้ |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | สร้างลิงก์เชิญ |
| `casama org invite-link-delete <link id> [--yes]` | ปิดลิงก์เชิญ |
| `casama org requests` | คนที่รอเข้าร่วมผ่านลิงก์ที่ต้องมีการอนุมัติ |
| `casama org request <request id> approve\|deny` | อนุมัติหรือปฏิเสธคำขอเข้าร่วม |
| `casama org rename <new name>` | เปลี่ยนชื่อพื้นที่ทำงาน |
| `casama org settings [key=value ...]` | แสดงการตั้งค่าของพื้นที่ทำงาน หรือเปลี่ยนบางค่า |
| `casama org mcp-keys` | คีย์ที่เครื่องมืออื่นใช้เข้าถึงพื้นที่ทำงานผ่าน MCP |
| `casama org mcp-key-create <name>` | สร้างคีย์ MCP คีย์จะแสดงครั้งเดียว |
| `casama org mcp-key-delete <key id> [--yes]` | เพิกถอนคีย์ MCP เครื่องมือที่ใช้คีย์นั้นจะหยุดทำงาน |
| `casama org git-sync` | แสดงการซิงค์ Git ของไฟล์พื้นที่ทำงาน |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | ตั้งหรือเปลี่ยนรีโพซิทอรี Git ที่ไฟล์พื้นที่ทำงานซิงค์ด้วย |
| `casama org git-sync-run` | ซิงค์กับ Git ตอนนี้ |
| `casama org git-sync-off [--yes]` | ลบการตั้งค่าซิงค์ Git |
| `casama org encryption` | แสดงสถานะการเข้ารหัสของพื้นที่ทำงาน การเปลี่ยนคีย์ทำได้ผ่าน API เท่านั้น |

คำสั่ง `org` ทั้งหมด ยกเว้น `list`, `create` และ `use` รับ `--org` เมื่อเซิร์ฟเวอร์ไม่มีผู้ให้บริการอีเมล `org invite` จะพิมพ์บรรทัด `casama invite accept <token>` ให้คุณส่งให้คนนั้นเอง

### คีย์โมเดล: `credential`

คีย์โมเดลเก็บอยู่ใน vault ของเซิร์ฟเวอร์ และจะไม่แสดงอีก `key` เป็นชื่อแทนของ `credential`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | เพิ่มคีย์ จะถามหาคีย์ (หรืออ่านจาก `CASAMA_MODEL_KEY`) เมื่อไม่มี `--key` ค่าเริ่มต้นของ `--label` คือ `Default` |
| `casama credential list` | คีย์ในพื้นที่ทำงาน: id ผู้ให้บริการ ป้ายชื่อ 4 ตัวอักษรสุดท้าย และสถานะการทดสอบ แพ็กเกจ ChatGPT จะแสดงบัญชีและสถานะแทน |
| `casama credential test <id> [--model <model>]` | ตรวจคีย์ด้วยการเรียกที่ใช้หนึ่งโทเค็น ออกด้วยรหัส 1 ถ้าล้มเหลว |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | เชื่อมต่อแพ็กเกจ ChatGPT ของคุณในเบราว์เซอร์ เพื่อให้บอตของคุณรันบนแพ็กเกจนั้นแทนคีย์ API มีเพียงคุณที่ใช้แพ็กเกจนี้ได้ `--no-browser` พิมพ์แค่ลิงก์ |
| `casama credential remove <id>` | ลบคีย์ (การลงชื่อเข้าใช้ ChatGPT จะถูกเพิกถอนก่อน) |

`add`, `list` และ `chatgpt` รับ `--org` `--provider` เป็นหนึ่งใน: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox` สำหรับ `openai_compatible` ให้ใส่ `--base-url` (เช่น `http://localhost:11434/v1`) คีย์ไม่บังคับ เชื่อมต่อ `chatgpt` ด้วย `credential chatgpt` ไม่ใช่ `credential add`

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### บอต: `bot`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama bot list` | บอตที่คุณใช้ได้: id ชื่อ สถานะ โมเดลหลัก และการมองเห็น |
| `casama bot create <name> --credential <id> [options]` | สร้างบอต |
| `casama bot show <bot>` | โมเดล ความเป็นอิสระ งบประมาณ การมองเห็น และบุคลิกของบอต |
| `casama bot export <bot> [--out <file>] [--memories]` | บอตในรูปไฟล์ที่แชร์ได้ ไม่มีคีย์ และมีความจำเฉพาะเมื่อใช้ `--memories` พิมพ์ออกมา เว้นแต่ใส่ `--out` |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | สร้างบอตจากไฟล์ที่ทำด้วย `bot export` ความจำและกิจวัตรติดมาด้วย เว้นแต่คุณปิด |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | สร้างลิงก์ที่ให้คนอื่นเพิ่มสำเนาของบอตได้ ใช้ได้ 30 วันโดยค่าเริ่มต้น (1 ถึง 365) |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | แสดงข้อความทักทายที่บอตเริ่มเอง หรือเปลี่ยนค่า: เวลาของสรุปประจำวัน ความถี่ในการสแกน (1 ถึง 24 ชั่วโมง) และเงินที่ใช้ได้มากที่สุดต่อวัน (ไม่เกิน 100) |
| `casama bot starters <bot>` | ข้อความแรกที่แนะนำสำหรับแชทว่างของบอต |

ตัวเลือกของ `bot create`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `-k`, `--credential <id>` | คีย์โมเดลสำหรับโมเดลของบอต (จำเป็น) |
| `-m`, `--model <model>` | โมเดลหลัก ค่าเริ่มต้นคือค่าของเซิร์ฟเวอร์สำหรับผู้ให้บริการของคีย์นั้น หรือถ้าไม่มี (แพ็กเกจ ChatGPT หรือ endpoint แบบกำหนดเอง) จะใช้โมเดลแรกที่คีย์แสดง |
| `--fallback <model>` | โมเดลสำรองบนคีย์เดียวกัน ใส่ซ้ำเพื่อเพิ่มอีก โดยเรียงตามลำดับ |
| `--cheap-model <model>` | โมเดลที่ถูกกว่าสำหรับสรุป ความจำ และข้อความทักทาย ถ้าไม่ระบุ สรุปและความจำจะใช้โมเดลเล็กของผู้ให้บริการ (ถ้าไม่มีก็ใช้โมเดลหลัก) และข้อความทักทายจะใช้โมเดลหลัก |
| `--persona <text>` | คำสั่ง หรือ `@file.md` เพื่ออ่านจากไฟล์ |
| `--autonomy <level>` | `ask_always`, `ask_risky` (ค่าเริ่มต้น) หรือ `autonomous` |
| `--private` | มีเพียงคุณที่เห็นและใช้บอตได้ |
| `--run-budget <usd>` | เงินที่รอบการทำงานหนึ่งใช้ได้มากที่สุด |
| `--daily-budget <usd>` | เงินที่บอตใช้ได้มากที่สุดต่อวัน |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### แชท: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

ถ้าใส่ข้อความ `chat` จะส่งข้อความนั้น สตรีมรอบการทำงาน แล้วออก ถ้าไม่ใส่ จะเริ่มแชทแบบโต้ตอบ บรรทัดว่าง `/exit` หรือ `/quit` จะจบแชท ทุกครั้งที่เรียกจะเริ่มการสนทนาใหม่และพิมพ์ id ของมัน ใส่ `-c <id>` (`--conversation`) เพื่อต่อการสนทนาเดิม

คำตอบออกทาง stdout ส่วนขั้นตอนของเครื่องมือ (`→ tool`, `✓ result`, `✗ error`) ความจำ สกิล และสรุปค่าใช้จ่ายออกทาง stderr คุณจึงส่งต่อเฉพาะคำตอบผ่านไปป์ได้:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

ในเทอร์มินัล กด Ctrl+C หนึ่งครั้งเพื่อยกเลิกรอบการทำงาน สองครั้งเพื่อออก (บน Windows Ctrl+C ออกจาก CLI โดยไม่ยกเลิกรอบการทำงาน ให้ใช้ `casama runs cancel`)

### การสนทนา: `chats`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama chats list <bot>` | การสนทนาของบอต เรียงจากใหม่สุด |
| `casama chats show <conversation id> [--limit <n>]` | พิมพ์การสนทนา: ใครพูด เมื่อไร และพูดอะไร `-n` เป็นรูปย่อของ `--limit`: เฉพาะ `n` ข้อความล่าสุด |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | ดาวน์โหลดการสนทนา (ค่าเริ่มต้น Markdown) พิมพ์ออกมา เว้นแต่ใส่ `--out` |
| `casama chats rename <conversation id> <title>` | ตั้งชื่อใหม่ให้การสนทนา |
| `casama chats share <conversation id> [--stop]` | สร้างลิงก์สาธารณะแบบอ่านอย่างเดียว `--stop` ทำให้ลิงก์เลิกใช้งาน |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | แก้ข้อความที่ส่งไปแล้ว การสนทนาจะแตกสาขาตรงนั้นและบอตตอบใหม่ |
| `casama chats branch <conversation id> --from <message id>` | สลับไปสาขาที่มีข้อความนั้น (สร้างจากการแก้ข้อความ) |
| `casama chats message-delete <conversation id> <message id> --yes` | ลบข้อความหนึ่งข้อความ |
| `casama chats delete <conversation id> --yes` | ลบการสนทนา |
| `casama chats clear <bot> --yes` | ลบการสนทนาทั้งหมดของบอต |

`list` และ `clear` รับ `--org`

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### รอบการทำงาน: `runs`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | สตรีมเหตุการณ์ของรอบการทำงานจนจบ เริ่มหลัง `seq` (ค่าเริ่มต้น 0) |
| `casama runs cancel <run id>` | ยกเลิกรอบการทำงานและรอบของตัวช่วยที่มันเริ่มไว้ |
| `casama runs show <run id>` | รอบการทำงานหนึ่งรอบ: สถานะ บอต เวลา และต้นทุน |
| `casama runs usage <run id>` | สิ่งที่รอบการทำงานใช้และค่าใช้จ่าย |

`runs watch` ตามเหตุการณ์ที่คุณพลาดให้ทัน แล้วติดตามสด และเชื่อมต่อใหม่เองถ้าการเชื่อมต่อหลุด

### การอนุมัติ: `approvals`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | การอนุมัติที่บอตขออยู่ (ค่าเริ่มต้น `pending`) |
| `casama approvals approve <approval id> [--always]` | อนุญาตสิ่งที่บอตขอทำ `--always` ยังอนุญาตเครื่องมือนั้นต่อจากนี้ด้วย |
| `casama approvals deny <approval id>` | ปฏิเสธ |

### กิจวัตร: `routines`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama routines list [--bot <bot>]` | กิจวัตรในพื้นที่ทำงาน หรือของบอตตัวเดียว |
| `casama routines show <routine id>` | กิจวัตรหนึ่งรายการ: ตารางเวลา สถานะ และคำสั่ง |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | สร้างกิจวัตรให้บอต |
| `casama routines edit <routine id> [options]` | เปลี่ยนกิจวัตร เฉพาะตัวเลือกที่คุณใส่เท่านั้นที่เปลี่ยน |
| `casama routines run <routine id> [--watch]` | รันกิจวัตรทันที `-w` สตรีมรอบการทำงานจนจบ |
| `casama routines delete <routine id> --yes` | ลบกิจวัตร |

ตัวเลือกของ `routines create` และ `routines edit`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `--name <name>` | ชื่อกิจวัตร |
| `--schedule <cron>` | ตาราง cron เช่น `"0 9 * * 1-5"` (วันธรรมดา 9 โมง) |
| `--at <time>` | รันครั้งเดียวตามเวลานี้แทน เช่น `2026-12-31T09:00:00Z` |
| `--instructions <text>` | สิ่งที่บอตควรทำ หรือ `@file` |
| `--timezone <zone>` | โซน IANA เช่น `Europe/Berlin` |
| `--ends-at <date>` | หยุดหลังวันที่นี้ |
| `--max-runs <n>` | หยุดหลังรันครบจำนวนครั้งนี้ |
| `--notify`, `--no-notify` | แจ้งเตือนคุณเมื่อเสร็จ |
| `--enable`, `--disable` | ใช้กับ `edit` เท่านั้น: เปิดหรือปิดกิจวัตร |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### งาน: `tasks`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | งานในพื้นที่ทำงาน งานที่เสร็จแล้วจะถูกซ่อน เว้นแต่คุณใส่ `--all` `-s` เป็นรูปย่อของ `--status` |
| `casama tasks add <title> [options]` | เพิ่มงาน |
| `casama tasks edit <id> [options]` | เปลี่ยนงาน เฉพาะตัวเลือกที่คุณใส่เท่านั้นที่เปลี่ยน |
| `casama tasks done <id>` | ทำเครื่องหมายว่างานเสร็จแล้ว |
| `casama tasks comment <id> <text>` | เพิ่มความคิดเห็น |
| `casama tasks comments <id>` | แสดงความคิดเห็นของงาน |
| `casama tasks delete <id> --yes` | ลบงานและความคิดเห็นของงานนั้น |

ตัวเลือกของ `tasks add` และ `tasks edit`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `--title <title>` | ใช้กับ `edit` เท่านั้น: ชื่อใหม่ |
| `--bot <bot>` | มอบงานให้บอตตัวนี้ (ชื่อหรือ id) |
| `--due <date>` | วันครบกำหนด เช่น `2026-12-01` |
| `--notes <text>` | รายละเอียด หรือ `@file` |
| `--status <status>` | `todo` (ค่าเริ่มต้นของ `add`), `in_progress`, `in_review`, `blocked` หรือ `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` หรือ `none` |
| `--label <label>` | ใช้กับ `add` เท่านั้น: ป้ายกำกับ ใส่ซ้ำเพื่อเพิ่มอีก |
| `--done` | ใช้กับ `edit` เท่านั้น: ทำเครื่องหมายว่าเสร็จแล้ว |

### ตัวติดตาม: `watchers`

ตัวติดตามตรวจหน้าเว็บหนึ่งหน้า แล้วปลุกบอตเมื่อมีการเปลี่ยนแปลง

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama watchers list <bot>` | ตัวติดตามของบอต |
| `casama watchers add <bot> <url> [options]` | ติดตามหน้าเว็บ |
| `casama watchers edit <id> --pause\|--resume` | หยุดตรวจชั่วคราว หรือเริ่มใหม่ |
| `casama watchers delete <id> --yes` | หยุดและลบตัวติดตาม |

ตัวเลือกของ `watchers add`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `--name <name>` | ชื่อของตัวติดตาม (ค่าเริ่มต้น: ที่อยู่ของหน้า) |
| `--anchor <text>` | เปรียบเทียบตั้งแต่ข้อความนี้เป็นต้นไป (ป้ายชื่อที่อยู่ก่อนส่วนสำคัญ) |
| `--chars <n>` | จำนวนตัวอักษรหลัง anchor ที่ใช้เปรียบเทียบ |
| `--condition <words>` | อะไรนับเป็นการเปลี่ยนแปลงที่คุ้มกับการปลุกบอต อธิบายเป็นคำพูด |
| `--every <minutes>` | ตรวจทุกๆ กี่นาที |
| `--where server\|mine` | `server` อ่านหน้าเว็บสาธารณะ ส่วน `mine` อ่านหน้าเว็บที่ลงชื่อเข้าใช้ไว้ในเบราว์เซอร์ของคุณเอง |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### ความจำ: `memory`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | ความจำของบอต โดยรายการที่ปักหมุดอยู่ก่อน (มี `*` กำกับ) `-s` เป็นรูปย่อของ `--search` |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | เปลี่ยนข้อความของความจำ หรือปักหมุดให้จำไว้เสมอ |
| `casama memory delete <bot> <memory id> --yes` | ให้บอตลืมความจำหนึ่งรายการ |
| `casama memory import <bot> <file or -> [--dry-run]` | บันทึกความจำจากคำตอบที่ผู้ช่วยตัวอื่นให้ต่อ `import-prompt` `-` อ่านจากอินพุตมาตรฐาน `--dry-run` แสดงสิ่งที่จะบันทึกโดยไม่บันทึกอะไร |
| `casama memory import-prompt` | พิมพ์พรอมต์ให้วางในผู้ช่วยตัวอื่น (ChatGPT, Claude) เพื่อให้มันบอกว่ารู้อะไรเกี่ยวกับคุณบ้าง |

### การใช้งาน: `usage`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama usage [--period day\|month]` | ต้นทุนและโทเค็นแยกตามบอต ตั้งแต่ต้นวันหรือต้นเดือน (ค่าเริ่มต้น `month`) เวลาของคอมพิวเตอร์ที่ไม่มีบอตตัวไหนรันจะแสดงเป็นบรรทัดแยก |

### คอมพิวเตอร์: `computer`

ทุกคำสั่ง `computer` ยกเว้น `status` ทำงานกับคอมพิวเตอร์หนึ่งเครื่อง: `--computer <id>` (`-c`) หรือคอมพิวเตอร์ของทีมในพื้นที่ทำงานเมื่อไม่ใส่ ทุกคำสั่งรับ `--org`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama computer status` | คอมพิวเตอร์ในพื้นที่ทำงาน: id ชื่อ สถานะ โปรไฟล์ และกิจกรรมล่าสุด |
| `casama computer start` | เริ่มคอมพิวเตอร์ หรือปลุกจากโหมดพัก |
| `casama computer stop` | บันทึกไฟล์ลงที่เก็บข้อมูลแล้วให้คอมพิวเตอร์พัก |
| `casama computer shell` | เปิดเทอร์มินัลแบบโต้ตอบในคอมพิวเตอร์นั้น พิมพ์ `exit` เพื่อออก |
| `casama computer files ls [path]` | แสดงรายการในโฟลเดอร์ |
| `casama computer files get <path> [-O <local file>]` | ดาวน์โหลดไฟล์ไปที่ stdout หรือไปที่ไฟล์ด้วย `-O` (`--output`) |
| `casama computer files put <local file> <path>` | อัปโหลดไฟล์ |
| `casama computer files rm <path>` | ลบไฟล์ |
| `casama computer checkpoints` | จุดคืนค่า เรียงจากใหม่สุด |
| `casama computer restore <checkpoint id>` | ย้อนกลับไปยังจุดคืนค่า ซึ่งจะแทนที่ไฟล์ของคอมพิวเตอร์ |
| `casama computer checkpoint [--label <name>]` | สร้างจุดคืนค่าตอนนี้ (ป้ายกำกับเริ่มต้น `Saved from the CLI`) |
| `casama computer restart` | พักแล้วเริ่มใหม่ ไฟล์ยังอยู่ |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | รีเซ็ตเป็นระบบใหม่ โดยเก็บไฟล์ของคุณไว้ `--erase` ล้างโฟลเดอร์โฮมด้วย เหมือนคอมพิวเตอร์เครื่องใหม่ ระบบจะบันทึกจุดคืนค่าก่อน เว้นแต่ใส่ `--no-checkpoint` |
| `casama computer update [--force] [--yes]` | รีสตาร์ทบนระบบรุ่นใหม่ทันที ไฟล์ยังอยู่ แต่หน้าต่างและโปรแกรมที่เปิดอยู่จะปิด `--force` รีสตาร์ทแม้มีคำสั่งกำลังรันอยู่ |
| `casama computer processes` | โปรแกรมที่กำลังรันบนคอมพิวเตอร์ |
| `casama computer kill <pid>` | หยุดโปรแกรมด้วย PID (ดู `processes`) |
| `casama computer screenshot [-O <file>]` | บันทึกภาพหน้าจอ (ค่าเริ่มต้น `screenshot.png`) |
| `casama computer vitals` | การใช้ CPU หน่วยความจำ และดิสก์ในตอนนี้ |
| `casama computer storage` | พื้นที่ดิสก์ที่ใช้ แยกตามหมวด |
| `casama computer storage-clean [--yes]` | เพิ่มพื้นที่ว่างด้วยการลบแคชและไฟล์ชั่วคราว (ไม่แตะ `~/workspace` เด็ดขาด) |
| `casama computer history` | สิ่งที่เกิดขึ้นกับคอมพิวเตอร์ เรียงจากใหม่สุด |
| `casama computer usage` | เวลาและต้นทุนของคอมพิวเตอร์เดือนนี้ |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

ดู[คอมพิวเตอร์](/guide/computers)เพื่อทราบว่าคอมพิวเตอร์ของบอตคืออะไร

### สกิล: `skills`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama skills catalog [query]` | สกิลที่ติดตั้งได้ ใส่คำเพื่อค้นหา |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | ติดตั้งสกิลจากแค็ตตาล็อก หรือสกิลจาก URL ของ GitHub `--bot` ติดตั้งให้บอตตัวเดียว `--gallery` หมายถึง id เป็น id ของแกลเลอรี สกิลจาก GitHub จะแสดงตัวอย่างก่อน ใส่ `--yes` เพื่อติดตั้ง |
| `casama skills stats <skill id>` | สกิลถูกใช้บ่อยแค่ไหน และใช้ได้ผลบ่อยแค่ไหน |
| `casama skills update <skill id> [--yes]` | แสดงการอัปเดตที่รออยู่ของสกิล ใส่ `--yes` เพื่อใช้ |

### ปลั๊กอิน: `plugins`

ปลั๊กอินนำสกิลและเครื่องมือจากรีโพซิทอรี Git มาใส่ให้บอต ดู[ปลั๊กอิน](/develop/plugins)

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama plugins list --bot <bot>` | ปลั๊กอินที่ติดตั้งบนบอต |
| `casama plugins preview <git url> [--commit <sha>]` | ปลั๊กอินจะติดตั้งอะไรและเข้าถึงอะไรได้บ้าง |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | ติดตั้งปลั๊กอิน จะแสดงตัวอย่างก่อน ใส่ `--yes` เพื่อติดตั้ง `--secret NAME` เปล่าๆ จะถามค่า `--device` รันบนคอมพิวเตอร์ของคุณเอง |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | แสดงสิ่งที่การอัปเดตเปลี่ยน ใส่ `--yes` เพื่อใช้ |
| `casama plugins settings <plugin id> key=value...` | เปลี่ยนการตั้งค่าของปลั๊กอิน |
| `casama plugins remove <plugin id> --yes` | นำปลั๊กอินออกจากบอต |

### แอป: `apps`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama apps list [--connected]` | แอปที่เชื่อมต่อได้ (Slack, GitHub, ...) และอันที่เชื่อมต่อแล้ว `--connected` แสดงเฉพาะการเชื่อมต่อของคุณ พร้อม id |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | เชื่อมต่อแอป การลงชื่อเข้าใช้จะเปิดในเบราว์เซอร์ของคุณ และคำสั่งจะรอได้นานสุด 3 นาที วิธีเริ่มต้นคือวิธีที่ดีที่สุดที่แอปมี ถ้าไม่ใส่ `--api-key` จะถามหา |
| `casama apps test <connection id \| app id \| name>` | ตรวจว่าการเชื่อมต่อใช้ได้ และแสดงรายการเครื่องมือของมัน |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | เปลี่ยนระดับความเสี่ยงของเครื่องมือ เพื่อให้บอตถามก่อน ใส่ `--risk` ซ้ำเพื่อเพิ่มอีก |
| `casama apps remove <connection> --yes` | ยกเลิกการเชื่อมต่อแอป |

### ข้อมูลลับ: `secrets`

ข้อมูลลับคือคีย์ API และรหัสผ่านที่บอตใช้ได้ CLI ไม่แสดงค่าของมันเลย

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama secrets list` | ชื่อข้อมูลลับและที่ที่ใช้ได้ |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | บันทึกข้อมูลลับ `--host` คือโฮสต์ที่ส่งไปได้ ใส่ซ้ำเพื่อเพิ่มอีก `--bot` จำกัดให้บอตตัวหนึ่ง (ค่าเริ่มต้น: ทุกตัว) ใส่ซ้ำเพื่อเพิ่มอีก `--kind totp` บันทึกค่าเริ่มต้นของรหัสสองขั้นตอน ถ้าไม่ใส่ `--value` จะถามหา และไม่แสดงสิ่งที่พิมพ์ |
| `casama secrets remove <id \| name> --yes` | ลบข้อมูลลับ |
| `casama secrets requests [--all]` | ข้อมูลลับที่บอตขอจากคุณ `--all` รวมคำขอที่ตอบแล้วและหมดอายุแล้ว |
| `casama secrets fulfill <request id> [--value <secret>]` | ให้ข้อมูลลับที่บอตขอ ถ้าไม่ใส่ `--value` จะถามหา |
| `casama secrets decline <request id>` | บอกบอตว่าไม่ |

### ความรู้: `knowledge`

แหล่งความรู้คือเว็บไซต์ รีโพซิทอรี และไฟล์ที่บอตค้นหาได้

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | แหล่งความรู้ของพื้นที่ทำงาน หรือของบอตตัวเดียว |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | เพิ่มแหล่ง |
| `casama knowledge sync <id>` | อ่านแหล่งอีกครั้งทันที |
| `casama knowledge remove <id> --yes` | ลบแหล่งและสิ่งที่อ่านมาจากแหล่งนั้น |

ตัวเลือกของ `knowledge add`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `-b`, `--bot <bot>` | ให้แหล่งนี้กับบอตตัวเดียว (ค่าเริ่มต้น: ทั้งพื้นที่ทำงาน) |
| `--url <url>` | เว็บไซต์ที่จะอ่าน |
| `--max-pages <n>` | จำนวนหน้าที่จะอ่านจากเว็บไซต์ |
| `--repo <url>` | URL ของรีโพซิทอรี GitHub |
| `--sync-every-hours <n>` | อ่านรีโพซิทอรีใหม่ทุกกี่ชั่วโมง |
| `-f`, `--file <file>` | ไฟล์ที่จะอัปโหลด ใส่ซ้ำเพื่อเพิ่มอีก |
| `--integration <id>` | id ของการเชื่อมต่อที่จะอ่าน ใช้ร่วมกับ `--documents` |
| `--documents <json>` | รายการ JSON ของ `{tool, args, title}` หรือ `@file` |

### ช่องทาง: `channels`

ช่องทางคือที่ที่ติดต่อบอตได้

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama channels list --bot <bot>` | ช่องทางของบอต |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | เพิ่มช่องทาง `<kind>` คือ `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` หรือ `jira` ทุกตัวเลือกใส่ซ้ำได้ และ `--secret key` เปล่าๆ จะถามหาค่า สำหรับ Slack ใช้ `channels slack` |
| `casama channels slack --bot <bot> [--no-browser]` | เชื่อมบอตกับ Slack จะเปิดหน้าติดตั้ง Slack |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | เปลี่ยนชื่อช่องทาง แทนที่ผู้ส่งที่อนุญาต หรือเปิดหรือปิดช่องทาง |
| `casama channels events <id>` | ข้อความล่าสุดที่เข้าและออกของช่องทาง |
| `casama channels remove <id> --yes` | ลบช่องทาง |

### โปรเจกต์: `projects`

โปรเจกต์มีเป้าหมาย แผนงาน และไมล์สโตนที่บอตหัวหน้าทำไปทีละขั้น

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama projects list` | โปรเจกต์ของพื้นที่ทำงาน |
| `casama projects show <project id>` | โปรเจกต์หนึ่งรายการ พร้อมแผนงานและไมล์สโตน |
| `casama projects create <name> --bot <bot> [options]` | เริ่มโปรเจกต์ที่บอตเป็นหัวหน้า |
| `casama projects edit <project id> [options]` | เปลี่ยนโปรเจกต์ เฉพาะตัวเลือกที่คุณใส่เท่านั้นที่เปลี่ยน |
| `casama projects approve-plan <project id>` | อนุมัติแผนงานที่เสนอ เพื่อให้บอตเริ่มทำงาน |
| `casama projects signoff <project id> <milestone id>` | รับรองไมล์สโตนที่ทำเสร็จแล้ว |

ตัวเลือกของ `projects create` และ `projects edit`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `--title <title>` | ใช้กับ `edit` เท่านั้น: ชื่อใหม่ |
| `--status <status>` | ใช้กับ `edit` เท่านั้น: `active`, `paused`, `cancelled` หรือ `done` |
| `--goal <text>` | โปรเจกต์นี้มีไว้เพื่ออะไร หรือ `@file` |
| `--done <text>` | เมื่อไรถึงนับว่าเสร็จ หรือ `@file` |
| `--plan <markdown>` | ใช้กับ `edit` เท่านั้น: แผนงาน หรือ `@file` |
| `--budget <usd>` | วงเงินที่ใช้ได้ เป็น USD |
| `--deadline <date>` | วันครบกำหนด เช่น `2026-12-31` |
| `--autonomous`, `--no-autonomous` | ให้บอตทำงานต่อไปโดยไม่ต้องถาม |

### คลัง: `library`

คลังเก็บไฟล์และหน้าเว็บที่บอตของคุณสร้าง

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama library list [options]` | ไฟล์และหน้าเว็บที่บอตสร้าง |
| `casama library show <id>` | รายละเอียดของไฟล์หรือหน้าเว็บหนึ่งรายการ |
| `casama library download <id> [--out <path>]` | บันทึกไฟล์หรือหน้าเว็บลงคอมพิวเตอร์เครื่องนี้ `-O` เป็นรูปย่อของ `--out`: ไฟล์หรือโฟลเดอร์ (ค่าเริ่มต้น: ชื่อของรายการนั้น ในโฟลเดอร์ปัจจุบัน) |
| `casama library duplicate <id>` | สร้างสำเนา |
| `casama library rename <id> <new title>` | ตั้งชื่อใหม่ |
| `casama library delete <id> --yes` | ลบ กู้คืนได้ภายใน 30 วัน หลังจากนั้นจะหายไปถาวร |
| `casama library restore <id>` | นำสิ่งที่ลบไปในช่วง 30 วันที่ผ่านมากลับมา (ดู `list --deleted`) |

ตัวเลือกของ `library list`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `--project <id>` | เฉพาะโปรเจกต์นี้ |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` หรือ `file` |
| `-s`, `--search <words>` | ค้นหาในชื่อ |
| `--bot <bot>` | เฉพาะสิ่งที่บอตตัวนี้สร้าง |
| `--deleted` | แสดงสิ่งที่ลบไปในช่วง 30 วันที่ผ่านมา |
| `--limit <n>` | จำนวนที่ต้องการ 1 ถึง 100 |

### การเรียกเก็บเงิน: `billing`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama billing show` | แพ็กเกจ รอบเรียกเก็บ สิทธิ์ผู้ใช้ และเครดิต |
| `casama billing usage` | การใช้งานที่เรียกเก็บเงินของเดือนนี้และรายการเครดิตล่าสุด |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | เริ่มชำระเงินสำหรับแพ็กเกจ (รอบเรียกเก็บเริ่มต้นคือ `monthly`) การเปลี่ยนแพ็กเกจอาจทำให้ถูกเรียกเก็บเงิน ถ้าไม่ใส่ `--yes` จะแค่บอกว่าจะเกิดอะไรขึ้น และจะเปิดหน้าชำระเงิน เว้นแต่ใส่ `--no-browser` |
| `casama billing portal [--no-browser]` | เปิดหน้าจัดการวิธีชำระเงินและใบแจ้งหนี้ ถ้าใส่ `--no-browser` จะพิมพ์แค่ลิงก์ |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### กิจวัตรและสกิลเป็นไฟล์: `files`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama files export <folder>` | เขียนกิจวัตรและสกิลของพื้นที่ทำงานลงโฟลเดอร์ |
| `casama files import <folder> [--dry-run]` | สร้างและอัปเดตกิจวัตรและสกิลจากโฟลเดอร์ ออกด้วยรหัส 1 ถ้ามีไฟล์ใดผิดพลาด |

ทั้งสองคำสั่งสำหรับผู้ดูแลพื้นที่ทำงาน `import` ข้ามไฟล์และโฟลเดอร์ที่ชื่อขึ้นต้นด้วย `.` (จึงปลอดภัยกับ `.git`) ไม่ลบอะไรเลย และพิมพ์ `+` สำหรับที่สร้างใหม่ `~` สำหรับที่อัปเดต และ `!` สำหรับข้อผิดพลาด ดู[กิจวัตรและสกิลเป็นไฟล์](/develop/workspace-files)สำหรับรูปแบบ

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### เว็บไซต์และโดเมน: `sites` และ `domains`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama sites list` | เว็บไซต์ที่เผยแพร่ของพื้นที่ทำงาน |
| `casama sites publish <page id> [--name crumb] [--indexable]` | นำหน้าเว็บขึ้นเว็บที่ `<name>.<sites zone>` หน้านั้นจะเป็นสาธารณะ |
| `casama sites unpublish <page id>` | นำออกจากเว็บ หน้านั้นจะกลับเป็นส่วนตัวอีกครั้ง |
| `casama domains list` | โดเมนและสถานะ |
| `casama domains show <domain>` | โฮสต์ สถานะ และเรคคอร์ด DNS ที่ต้องเพิ่ม พร้อมสิ่งที่ DNS แสดงในตอนนี้ |
| `casama domains connect <name> [--page <page id>]` | เชื่อมต่อโดเมนที่คุณเป็นเจ้าของ (ผู้ดูแล) และพิมพ์เรคคอร์ดที่ต้องเพิ่ม |
| `casama domains check <domain>` | ตรวจ DNS และใบรับรองทันที |
| `casama domains disconnect <domain>` | ยกเลิกการเชื่อมต่อ โดเมนที่ซื้อไว้ยังคงจดทะเบียนอยู่ |

`<domain>` คือชื่อหรือ id การซื้อ ต่ออายุ และย้ายโดเมนออกทำได้ในแอป ดู[เว็บไซต์และโดเมน](/guide/sites-and-domains)

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### โฮสต์เอง: `selfhost`

`selfhost` ติดตั้งและรันเซิร์ฟเวอร์[ที่โฮสต์เอง](/self-hosting/)ด้วย Docker Compose ไม่ต้องใช้ซอร์สโค้ด: `install` ดาวน์โหลดรุ่นที่เผยแพร่ ให้รันคำสั่งอื่นจากโฟลเดอร์ติดตั้งของคุณ หรือชี้ไปที่โฟลเดอร์นั้นด้วย `--dir <path>` (หรือ `CASAMA_SELFHOST_DIR`) `--dir` ต้องอยู่ถัดจาก `selfhost` ทันที: `casama selfhost --dir /srv/casama status` เมื่อเปิดการเข้าถึงระยะไกล `up`, `down`, `status` และ `logs` จะรวมตัวเชื่อมต่อ Casama Link ด้วย (บริการของมันคือ `connector`)

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | ดาวน์โหลดรุ่นล่าสุด เขียนการตั้งค่าและข้อมูลลับ ดึงอิมเมจ และเริ่มเซิร์ฟเวอร์ |
| `casama selfhost update` | สำรองข้อมูล ติดตั้งรุ่นล่าสุด และตรวจสุขภาพของระบบ ถ้าการตรวจไม่ผ่านจะกลับไปใช้อิมเมจเดิม |
| `casama selfhost license` | ดูสิทธิ์การใช้งานของเซิร์ฟเวอร์ หรือกำหนดให้ ดู[สิทธิ์การใช้งาน](/self-hosting/licenses) |
| `casama selfhost license personal` | รับสิทธิ์การใช้งานรุ่นส่วนตัวฟรีด้วยบัญชี Casama ของคุณ |
| `casama selfhost cloud-models on [--workspace <name>]` | ให้บอตของเซิร์ฟเวอร์ใช้โมเดลของ Casama Cloud โดยพื้นที่ทำงาน Casama ของคุณแห่งใดแห่งหนึ่งเป็นผู้จ่าย ต้องลงชื่อเข้าใช้เซิร์ฟเวอร์ด้วย CLI ในฐานะผู้ดูแลของเซิร์ฟเวอร์นั้น |
| `casama selfhost cloud-models status` / `off` | เซิร์ฟเวอร์ใช้โมเดลของ Casama Cloud หรือไม่ และใครเป็นผู้จ่าย `off` ให้บอตแต่ละตัวกลับไปใช้คีย์ที่เคยใช้ |
| `casama selfhost up` | เริ่มชุดบริการทั้งหมด |
| `casama selfhost down` | หยุดชุดบริการ ข้อมูลยังอยู่ |
| `casama selfhost status` | บริการและสุขภาพของแต่ละบริการ |
| `casama selfhost logs [service...] [-f]` | บรรทัดล็อก 200 บรรทัดล่าสุด (บริการเริ่มต้น: `api` และ `worker`) `-f` คือติดตามต่อเนื่อง |
| `casama selfhost backup [options]` | สำรองฐานข้อมูล คีย์ Vault ของมัน ไฟล์เก็บถาวรของคอมพิวเตอร์ ไฟล์ของคลัง และ `.env` ลงโฟลเดอร์ที่ติดเวลา |
| `casama selfhost restore <backup folder> [--identity <key file>]` | กู้คืนข้อมูลสำรอง ซึ่งจะแทนที่ข้อมูลปัจจุบัน |
| `casama selfhost remote on [options]` | ให้เซิร์ฟเวอร์บนคอมพิวเตอร์ของคุณเองมีที่อยู่ที่โทรศัพท์เข้าถึงได้ ผ่าน Casama Link: ไม่ต้องมีโดเมน ไม่ต้องเปิดพอร์ต อนุมัติรหัสในเบราว์เซอร์ แล้วชุดบริการจะรีสตาร์ทพร้อมที่อยู่นั้น |
| `casama selfhost remote off [-v]` | กลับไปใช้เฉพาะบนคอมพิวเตอร์เครื่องนี้ ลิงก์และที่อยู่ยังเก็บไว้สำหรับครั้งหน้า |
| `casama selfhost remote status` | ที่อยู่ ตอบจากภายนอกได้หรือไม่ และถ้าไม่ได้ ติดอยู่ที่ไหน |
| `casama selfhost remote link [options]` | เชื่อมเซิร์ฟเวอร์ที่มีโดเมนของตัวเองเข้ากับ Casama Cloud เพื่อให้การแจ้งเตือนของเซิร์ฟเวอร์ไปถึงแอปจาก App Store และ Google Play โดยไม่สร้างที่อยู่ |

ตัวเลือกของ `remote on` และ `remote link`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `--name <name>` | จะเรียกเซิร์ฟเวอร์นี้ว่าอะไรใน Casama Cloud (ค่าเริ่มต้น: ชื่อของเครื่องนี้) |
| `--relink` | เชื่อมใหม่แม้เซิร์ฟเวอร์นี้มีคีย์อยู่แล้ว |
| `--no-browser` | พิมพ์แค่ลิงก์ ไม่พยายามเปิดเบราว์เซอร์ |
| `-v`, `--verbose` | แสดงผลลัพธ์ของตัวติดตั้งขณะเซิร์ฟเวอร์รีสตาร์ท |
| `--cloud <url>` | ที่อยู่ของ Casama Cloud สำหรับคลาวด์ที่คุณรันเอง (หรือ `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | ใช้กับ `remote on` เท่านั้น ให้คนที่คุณเชิญสร้างบัญชีได้ขณะเปิดการเข้าถึงระยะไกล หรือปิดการสมัคร ถ้าไม่ใส่: ที่อยู่ใหม่จะปิดไว้ ส่วนที่อยู่ที่เปิดอยู่แล้วจะไม่เปลี่ยน |

`remote on` ต้องให้ชุดบริการรันอยู่ และคุณมีบัญชีของตัวเองบนเซิร์ฟเวอร์แล้ว: การเข้าถึงระยะไกลจะปิดการสมัคร และจนกว่าจะถึงตอนนั้น บัญชีแรกที่สมัครจะเป็นเจ้าของเซิร์ฟเวอร์ ให้สร้างบัญชีก่อนในแอปหรือด้วย `casama signup` ดู[ใช้เซิร์ฟเวอร์ของคุณบนโทรศัพท์](/self-hosting/remote-access)เพิ่มเติม

ตัวเลือกของ `install`: `--domain` (โดเมนสาธารณะพร้อม HTTPS อัตโนมัติ) หรือ `--local` (เฉพาะเครื่องนี้ HTTP ธรรมดา) ดู[ติดตั้งบนเซิร์ฟเวอร์](/self-hosting/server)

ตัวเลือกของ `backup`:

| ตัวเลือก | ความหมาย |
| --- | --- |
| `--out <folder>` | ที่เก็บข้อมูลสำรอง (ค่าเริ่มต้น `casama-backups`) |
| `--encrypt` | เข้ารหัสทุกไฟล์ด้วย [age](https://age-encryption.org) |
| `--recipient <key>` | คีย์สาธารณะ age (`age1...`) หรือคีย์สาธารณะ SSH ที่ใช้เข้ารหัส ใส่ซ้ำเพื่อเพิ่มอีก อ่านจาก `CASAMA_BACKUP_RECIPIENTS` ได้ด้วย (คั่นด้วยจุลภาค) |
| `--keep <n>` | เก็บเฉพาะข้อมูลสำรองใหม่สุด `n` ชุดใน `--out` |
| `--keep-days <n>` | ลบข้อมูลสำรองที่เก่ากว่า `n` วัน ถ้าใช้ร่วมกับ `--keep` ข้อมูลสำรองจะถูกลบเมื่อเข้าเกณฑ์ทั้งสองข้อเท่านั้น |

การเข้ารหัสต้องติดตั้งโปรแกรม `age` ข้อมูลสำรองที่เข้ารหัสต้องใช้ `--identity` (ไฟล์ identity age ของคุณ) ตอนกู้คืน ข้อมูลสำรองที่ไม่มีคีย์ Vault กู้คืนได้ แต่ข้อมูลลับที่บันทึกไว้ (คีย์โมเดล การลงชื่อเข้าใช้แอป) ต้องใส่ใหม่ เว้นแต่เครื่องใหม่มีคีย์เดิมอยู่แล้ว ดู[การดูแลระบบ](/self-hosting/operations)สำหรับตารางเวลาสำรองข้อมูลและการอัปเกรด

### เริ่มโปรเจกต์: `init`

`init` สร้างโครงโปรเจกต์สำหรับต่อยอดบน Casama พร้อม `AGENTS.md` ที่บอกเอเจนต์เขียนโค้ดของคุณถึงกฎและข้อจำกัดของรูปแบบ วิธีตรวจงานของตัวเอง และเอกสารอยู่ที่ไหน ทำงานแบบออฟไลน์ได้และไม่ต้องลงชื่อเข้าใช้

| คำสั่ง | สร้างอะไร |
| --- | --- |
| `casama init plugin [folder]` | ปลั๊กอิน [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` พร้อมเซิร์ฟเวอร์ MCP แบบ Node ที่ไม่มี dependency ใน `server/` สกิลใน `skills/<name>/` ไฟล์ `README.md` และ workflow ของ GitHub ที่รันการตรวจปลั๊กอิน |
| `casama init pack [folder]` | [ชุดรวม](/develop/packs): ปลั๊กอินข้างบนบวก `com.casama/` ที่มีบอต กิจวัตรรายสัปดาห์ และคำถามหนึ่งข้อ |
| `casama init skill [folder]` | [สกิล](/guide/skills)หนึ่งตัว: โฟลเดอร์ที่มี `SKILL.md` ตั้งชื่อตามสกิลนั้น |
| `casama init bot [folder]` | [เทมเพลตบอต](/develop/bot-templates) `<name>.casama-bot.json` พร้อมสกิลและกิจวัตรตัวอย่าง |
| `casama init routine [folder]` | [ไฟล์กิจวัตร](/develop/workspace-files#routine-files) `<name>.md` สำหรับ `casama files import` |

โฟลเดอร์ค่าเริ่มต้นคือโฟลเดอร์ปัจจุบัน และชื่อคือชื่อโฟลเดอร์ แปลงเป็นตัวพิมพ์เล็กและใช้ขีดกลาง (`My Plugin` กลายเป็น `my-plugin`) `--name <name>` (`-n`) ใช้กำหนดชื่อแทน: สำหรับปลั๊กอินหรือสกิล ต้องเป็นชื่อที่ถูกต้องอยู่แล้ว ส่วนบอตหรือกิจวัตรจะเป็นชื่อที่แสดง และไฟล์ตั้งชื่อตามนั้น `init` ไม่เขียนทับไฟล์ เว้นแต่คุณใส่ `--force` ไม่เช่นนั้นจะไม่เขียนอะไรเลยและออกด้วยรหัส 1 จะพิมพ์ไฟล์ที่เขียนและสิ่งที่ต้องทำต่อ

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

ทุก `AGENTS.md` ชี้ไปที่ [llms.txt](https://docs.casama.ai/llms.txt) เวอร์ชัน `.md` ของหน้าที่เกี่ยวข้อง ชุดเครื่องมือเอเจนต์ของ Casama สำหรับ Claude Code (`/plugin marketplace add casama-ai/casama` แล้ว `/plugin install casama-dev@casama`) และเซิร์ฟเวอร์ MCP ของเอกสารที่ `https://api.casama.ai/mcp/docs`

### เริ่มจากแกลเลอรี: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` เขียนบอตเริ่มต้นจากแกลเลอรีเป็น[เทมเพลตบอต](/develop/bot-templates) (`<id>.casama-bot.json` และ `AGENTS.md`) โดยเติมคำตอบเริ่มต้นให้ทุกคำถามตั้งค่า ส่วน `casama init --from-gallery plugin/<id> [folder]` คัดลอกโฟลเดอร์ของปลั๊กอินที่ผ่านการตรวจในแกลเลอรี ณ คอมมิตเดียวกับที่แกลเลอรีตรวจ จาก GitHub โฟลเดอร์ค่าเริ่มต้นคือ id ของรายการ เหมือนคำสั่ง `init` อื่นๆ คือไม่เขียนทับไฟล์ เว้นแต่คุณใส่ `--force` หา id ได้ด้วย `casama gallery search`

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### ชุดรวม: `packs`

[ชุดรวม](/develop/packs)นำบอต สกิล กิจวัตร แอป และสไตล์เข้ามาในพื้นที่ทำงานในการติดตั้งครั้งเดียว

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | แสดงสิ่งที่ชุดรวมนำมา: บอต สกิล กิจวัตร แอป สไตล์ เครื่องมือ คำถาม ข้อมูลลับ และสิ่งที่เข้าถึงได้ |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | ติดตั้งชุดรวม ลิงก์จะติดตั้งคอมมิตที่ตัวอย่างแสดง โฟลเดอร์บนคอมพิวเตอร์เครื่องนี้จะถูกส่งเป็นไฟล์ ตอบ 202 เมื่อผู้ดูแลต้องอนุมัติชุดรวมในพื้นที่ทำงานนั้น |
| `casama packs list` | ชุดรวมที่ติดตั้งแล้ว |
| `casama packs update <pack id> [--yes] [--take kind:id]` | แสดงเวอร์ชันใหม่เป็น diff ใส่ `--yes` เพื่อใช้ สิ่งที่คุณแก้ไว้ยังเป็นของคุณ เว้นแต่ `--take` ระบุถึง |
| `casama packs remove <pack id> [--delete-bots]` | นำชุดรวมออก บอตของชุดรวมและสิ่งที่คุณแก้ไว้ยังอยู่ เว้นแต่คุณระบุเป็นอย่างอื่น |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | แปลงบอตเป็นโฟลเดอร์ชุดรวม หรือลิงก์แชร์ที่ใช้ได้ 30 วัน บรรทัดที่ดูเหมือนคีย์จะถูกแสดงรายการ และ `--share` จะปฏิเสธ เว้นแต่ใส่ `--ignore-findings` |

ทุกคำสั่งรับ `--org` เหมือนคำสั่งอื่นของพื้นที่ทำงาน

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### แกลเลอรี: `gallery`

| คำสั่ง | ทำอะไร |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | ค้นหา[แกลเลอรี](https://gallery.casama.ai)หาสกิล แอป กิจวัตร บอต ปลั๊กอิน ชุด และสไตล์ ใส่ `--type` (`-t`) ได้หลายครั้ง: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper` พิมพ์ประเภทและ id คำอธิบาย และหน้าเว็บของแต่ละรายการที่ตรง |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | ดาวน์โหลดสำเนาแกลเลอรีสำหรับเซิร์ฟเวอร์ที่ไม่มีอินเทอร์เน็ต: ทุกไฟล์แค็ตตาล็อก `manifest.json` `manifest.sig` และไฟล์ของแต่ละรายการ |

`mirror` ตรวจทุกไฟล์แค็ตตาล็อกกับ SHA-256 ใน `manifest.json` และไฟล์ของแต่ละรายการกับแฮชในระเบียนแค็ตตาล็อก ก่อนเขียนอะไรลงไป ถ้ามีคีย์สาธารณะ (`--public-key` หรือ `CASAMA_GALLERY_PUBLIC_KEY`) จะตรวจ `manifest.sig` ซึ่งเป็นลายเซ็น Ed25519 ของแค็ตตาล็อกด้วย และปฏิเสธถ้าไม่มีหรือไม่ถูกต้อง ถ้าไม่มีคีย์ จะแจ้งว่าสำเนานี้ไม่ได้ตรวจลายเซ็น `--json-only` ข้ามไฟล์ของรายการ ให้บริการโฟลเดอร์ผ่าน HTTP แล้วตั้ง `GALLERY_URL` ของเซิร์ฟเวอร์เป็นที่อยู่นั้น (ดู[การตั้งค่า](/self-hosting/configuration))

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

ทั้งสองคำสั่งไม่ต้องลงชื่อเข้าใช้ `--gallery <url>` (หรือ `CASAMA_GALLERY_URL`) ชี้ทั้งสองคำสั่ง และ `init --from-gallery` ไปยังแค็ตตาล็อกอื่นที่จัดโครงสร้างแบบเดียวกัน

## การเขียนสคริปต์ด้วย JSON

เมื่อใช้ `--json` คำสั่งจะพิมพ์ผลลัพธ์เป็น JSON ทาง stdout ซึ่งมักเป็น body ที่ API ตอบมาเอง:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` และ `runs watch` พิมพ์ซองเหตุการณ์ของรอบการทำงานหนึ่งรายการต่อบรรทัด (JSON Lines) รูปแบบเดียวกับ[เหตุการณ์ของ HTTP API](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- ข้อผิดพลาดออกทาง stderr เป็น `{"error": "<code>", "message": "..."}` โค้ดคือรหัสปัญหาของ API ถ้ามี (`forbidden`, `run_finished`, ...) หรือรหัสของ CLI เอง: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` และ `http_<status>` (เช่น `http_502`: เซิร์ฟเวอร์ตอบด้วยข้อผิดพลาดที่ไม่ใช่ body ของปัญหา มักเป็นพร็อกซีหรือที่อยู่ที่ผิด) คำสั่งที่ใหม่กว่าเพิ่ม `file_not_found` (อาร์กิวเมนต์ `@file` หรือไฟล์ที่ไม่มีอยู่), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` ไม่พบที่อยู่อีเมล), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` และ `connect_expired` (`apps connect`) `selfhost` เพิ่ม `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` และ `no_account` และ `selfhost remote` ส่งต่อรหัสของ Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...) `init` เพิ่ม `file_exists` `gallery` และ `init --from-gallery` เพิ่ม `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` และ `plugin_too_big`
- พรอมต์ (รหัสผ่าน รหัสสองขั้นตอน) อ่านตัวแปรสภาพแวดล้อมก่อน สคริปต์จึงไม่ต้องรออินพุต: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`

### ตัวแปรสภาพแวดล้อม

| ตัวแปร | ใช้ทำอะไร |
| --- | --- |
| `CASAMA_API_URL` | ที่อยู่ API เมื่อไม่ได้ใส่ `--api` |
| `CASAMA_CONFIG_DIR` | โฟลเดอร์คอนฟิกแทน `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` สำหรับ `login` และ `signup` |
| `CASAMA_PASSWORD` | รหัสผ่านสำหรับ `login` และ `signup` |
| `CASAMA_2FA_CODE` | รหัสลงชื่อเข้าใช้สองขั้นตอนสำหรับ `login` |
| `CASAMA_MODEL_KEY` | คีย์สำหรับ `credential add` |
| `CASAMA_APP_KEY` | คีย์ API สำหรับ `apps connect --method api_key` เมื่อไม่ได้ใส่ `--api-key` |
| `CASAMA_SECRET_VALUE` | ค่าสำหรับ `secrets add` และ `secrets fulfill` เมื่อไม่ได้ใส่ `--value` |
| `CASAMA_SELFHOST_DIR` | โฟลเดอร์ติดตั้งสำหรับ `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | ผู้รับ age สำหรับ `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | ที่อยู่ Casama Cloud สำหรับ `selfhost remote` เมื่อไม่ได้ใส่ `--cloud` |
| `CASAMA_GALLERY_URL` | ที่อยู่แกลเลอรีสำหรับ `gallery` และ `init --from-gallery` เมื่อไม่ได้ใส่ `--gallery` |
| `CASAMA_GALLERY_PUBLIC_KEY` | คีย์สาธารณะที่ `gallery mirror` ใช้ตรวจ `manifest.sig` เมื่อไม่ได้ใส่ `--public-key` |

## รหัสออก

| รหัส | ความหมาย |
| --- | --- |
| 0 | สำเร็จ |
| 1 | ข้อผิดพลาด (พิมพ์ทาง stderr) รอบการทำงานที่ล้มเหลว (`chat`, `runs watch`) คีย์ที่ใช้ไม่ได้ (`credential test`) หรือไฟล์ที่มีข้อผิดพลาด (`files import`) |
| 64 | ใช้คำสั่งผิด: ขาดอาร์กิวเมนต์หรือมีตัวเลือกที่ไม่รู้จัก |
| 130 | คุณกด Ctrl+C สองครั้งระหว่างรอบการทำงาน |

คำสั่ง `selfhost` ส่วนใหญ่ออกด้วยรหัสของโปรแกรมที่รัน (`docker`)

## ที่เกี่ยวข้อง

- [HTTP API](/develop/api): สิ่งที่ CLI เรียก
- [Dart SDK](/develop/sdk): ไลบรารีที่ CLI สร้างขึ้นบนนั้น
- [กิจวัตรและสกิลเป็นไฟล์](/develop/workspace-files)
- [โฮสต์เอง](/self-hosting/)
- [คอมพิวเตอร์](/guide/computers)
