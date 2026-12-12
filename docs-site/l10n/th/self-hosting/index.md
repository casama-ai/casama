# โฮสต์เอง

Casama ทำงานได้บน Casama Cloud หรือบนคอมพิวเตอร์หรือเซิร์ฟเวอร์ของคุณเอง เมื่อโฮสต์เอง เครื่องเดียวที่มี Docker จะรันทั้งระบบ ได้แก่ Supabase (Postgres, Auth, REST และ Realtime), API และเวิร์กเกอร์ของ Casama, ซูเปอร์ไวเซอร์ของแซนด์บ็อกซ์และพร็อกซีขาออกสำหรับคอมพิวเตอร์ของบอต, รีเลย์ TURN สำหรับมุมมองสด และ Caddy สำหรับ HTTPS คุณนำคีย์โมเดลของคุณเองมา หรือใช้โมเดลที่คุณรันเอง

## รุ่นส่วนตัวและรุ่นธุรกิจ

| | รุ่นส่วนตัว | รุ่นธุรกิจ |
| --- | --- | --- |
| **สำหรับ** | คนเดียว ใช้งานส่วนตัว ไม่ใช้เพื่อการทำงานหรือธุรกิจ | งานและบริษัท |
| **ราคา** | ฟรี | $29 ต่อผู้ใช้ที่ใช้งานอยู่ต่อเดือน หรือ $24 ต่อเดือนเมื่อจ่ายรายปี [ติดต่อเรา](mailto:partners@casama.ai) |
| **วิธีรับสิทธิ์** | ลงชื่อเข้าใช้ด้วยบัญชี Casama | คีย์รุ่นธุรกิจ คีย์ทดลองใช้ 30 วันขอได้ที่ [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **ผู้คน** | สมาชิก 1 คน | ผู้ใช้ที่ใช้งานอยู่ไม่เกินจำนวนที่นั่งในสิทธิ์การใช้งาน |
| **บอต** | เท่าที่เครื่องของคุณรันไหว | เท่าที่เครื่องของคุณรันไหว |
| **โมเดล** | คีย์ผู้ให้บริการของคุณเองและ endpoint ที่เข้ากันได้กับ OpenAI รวมถึงที่รันในเครื่อง ใช้ได้ฟรี หรือใช้ [โมเดลของ Casama Cloud](/self-hosting/casama-link-cloud) กับแพ็กเกจ Cloud ใดก็ได้ | คีย์ผู้ให้บริการของคุณเองและ endpoint ที่เข้ากันได้กับ OpenAI ใช้ได้ฟรี หรือใช้ [โมเดลของ Casama Cloud](/self-hosting/casama-link-cloud) กับแพ็กเกจ Cloud ใดก็ได้ |
| **การแชร์พื้นที่ทำงาน, SSO, การส่งออกบันทึกการตรวจสอบ** | ไม่มี | มีในรุ่นธุรกิจ SSO และการส่งต่อบันทึกการตรวจสอบมาพร้อมสิทธิ์การใช้งานรายปี |

สิทธิ์การใช้งานรุ่นส่วนตัวมีที่อยู่ [Casama Link](/self-hosting/remote-access) สำหรับโทรศัพท์ของคุณ สิทธิ์การใช้งานต่ออายุเองทางออนไลน์ เมื่อหมดอายุ ข้อมูลของคุณยังเป็นของคุณ อ่านและส่งออกได้ ดู [สิทธิ์การใช้งาน](/self-hosting/licenses)

## ส่วนที่เปิดและส่วนที่ปิด

แอปของ Casama, `computerd`, SDK, CLI และเซิร์ฟเวอร์ MCP เป็นโอเพนซอร์ส (AGPL-3.0 และ Apache-2.0) เช่นเดียวกับทุกส่วนที่กำหนดว่าบอตทำอะไรได้บ้าง ได้แก่ กฎความปลอดภัย คอมพิวเตอร์ของบอต และตัวป้องกันเครือข่าย Casama Cloud รันบน Casama Engine ซึ่งไม่ใช่โอเพนซอร์ส

หากต้องการรันเอนจินเอง คุณติดตั้งเป็นอิมเมจคอนเทนเนอร์ที่ลงนามไว้ภายใต้สิทธิ์การใช้งาน อิมเมจไม่ต้องล็อกอินรีจิสทรี ส่วนที่เปิด รวมถึงอิมเมจคอมพิวเตอร์และพร็อกซีขาออก สร้างจากซอร์สสาธารณะ ดู [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)

## สองวิธีติดตั้ง

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[บนคอมพิวเตอร์ของคุณ](/self-hosting/desktop):** คลิกเดียวในแอป Mac ที่ดาวน์โหลดจาก casama.ai หรือในแอปเดสก์ท็อป Windows หรือ Linux
- **[บนเซิร์ฟเวอร์](/self-hosting/server):** รุ่นโฮสต์เองจาก GitHub ติดตั้งด้วย `install.sh` หรือ `casama selfhost install`

จากนั้นดู [อัปเดตและย้อนกลับ](/self-hosting/updates), [ข้อมูลที่ส่งกลับไปยัง Casama](/self-hosting/what-goes-home), [การกำหนดค่า](/self-hosting/configuration) และ [การดูแลระบบ](/self-hosting/operations)

## สิ่งที่คุณได้รับ

การติดตั้งจะเริ่มบริการเหล่านี้ด้วย Docker Compose (โปรเจกต์ `casama-selfhost` จึงไม่ชนกับสแต็ก Casama อื่นบนเครื่องเดียวกัน):

| บริการ         | หน้าที่                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | ที่อยู่สาธารณะเพียงแห่งเดียว ขอใบรับรอง TLS ให้อัตโนมัติ และส่งคำขอไปยัง API, Supabase หรือเว็บแอป |
| `api`           | API ของ Casama (พอร์ต 8787 ภายในสแต็ก) พร้อม Pages บนพอร์ต 8790                                         |
| `worker`        | รันบอต: แชต กิจวัตร ความจำ การเชื่อมต่อ และงานตามเวลา                                          |
| `db`            | Supabase Postgres 17 เก็บข้อมูลทั้งหมด รวมถึงข้อมูลลับที่เข้ารหัสไว้ใน Supabase Vault                         |
| `auth`          | Supabase Auth (บัญชี การลงชื่อเข้าใช้ การลงชื่อเข้าใช้สองขั้นตอน, SAML SSO)                                               |
| `rest`          | PostgREST ที่แอปใช้อ่านข้อมูล                                                                       |
| `realtime`      | Supabase Realtime ที่สตรีมอัปเดตแชตและการทำงานไปยังแอป                                           |
| `kong`          | เกตเวย์ของ Supabase หน้า Auth, REST และ Realtime                                                    |
| `migrate`       | รันครั้งเดียวทุกครั้งที่เริ่ม รอ Auth และ Realtime แล้วจึงใช้ migration ของฐานข้อมูล Casama             |
| `supervisor`    | สร้าง พัก และปลุกคอมพิวเตอร์ของบอต เป็นบริการเดียวที่เข้าถึง Docker socket ได้                   |
| `egress`        | เส้นทางเดียวจากคอมพิวเตอร์ไปยังอินเทอร์เน็ต บล็อกที่อยู่ส่วนตัว loopback และ metadata ของคลาวด์        |
| `turn`          | รีเลย์ coturn สำหรับมุมมองสดของคอมพิวเตอร์เดสก์ท็อป                                                           |

โปรไฟล์ Compose เพิ่มเติม (ไม่บังคับ) ที่เพิ่มบริการอื่นได้:

| โปรไฟล์      | บริการ                                   | วิธีเปิด                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter และ Grafana      | ตัวเลือกของตัวติดตั้ง `--monitoring`                |
| `search`     | SearXNG ค้นหาเว็บฟรีสำหรับบอต          | ตัวเลือกของตัวติดตั้ง `--search`                            |
| `backup`     | สำรองข้อมูลนอกสถานที่ทุกวัน                     | ตัวเลือกของตัวติดตั้ง `--backups`                           |
| `link`       | `connector`: อุโมงค์ของ Casama Link ที่อยู่สาธารณะโดยไม่ต้องมีโดเมน | `casama selfhost remote on` ดู [ใช้เซิร์ฟเวอร์นี้บนโทรศัพท์ของคุณ](/self-hosting/remote-access) |
| `pdf`        | Gotenberg สำหรับ **ส่งออก PDF** บนเพจ     | ดู [PDF ของเพจ](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS พื้นที่เก็บออบเจ็กต์ที่เข้ากันได้กับ S3    | ดู [พื้นที่เก็บออบเจ็กต์](/self-hosting/configuration#object-storage) |

คำขอไหลไปอย่างไร:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

คอมพิวเตอร์ของบอตคือคอนเทนเนอร์ Docker ที่ตั้งชื่อ `casama-c-<id>` รันด้วยผู้ใช้ที่ไม่ใช่ root มีระบบไฟล์ root แบบอ่านอย่างเดียว ไม่มี Linux capabilities จำกัด CPU หน่วยความจำและจำนวนโพรเซส และอยู่ในเครือข่ายส่วนตัวที่ทางออกเดียวคือพร็อกซีขาออก ดู [ผู้ให้บริการคอมพิวเตอร์](/self-hosting/computers) สำหรับรายละเอียด และสำหรับการรันคอมพิวเตอร์บน E2B, Daytona, Kubernetes และอื่น ๆ

## ที่เกี่ยวข้อง

- [ติดตั้งบนคอมพิวเตอร์ของคุณ](/self-hosting/desktop)
- [ติดตั้งบนเซิร์ฟเวอร์](/self-hosting/server)
- [สิทธิ์การใช้งาน](/self-hosting/licenses)
- [อัปเดตและย้อนกลับ](/self-hosting/updates)
- [ข้อมูลที่ส่งกลับไปยัง Casama](/self-hosting/what-goes-home)
- [การกำหนดค่า](/self-hosting/configuration)
- [การดูแลระบบ](/self-hosting/operations)
- [ผู้ให้บริการคอมพิวเตอร์](/self-hosting/computers)
- [ใช้เซิร์ฟเวอร์นี้บนโทรศัพท์ของคุณ](/self-hosting/remote-access)
- [โมเดล คอมพิวเตอร์ และเครดิตของ Casama Cloud](/self-hosting/casama-link-cloud)
- [ย้ายไป Casama Cloud](/self-hosting/move-to-cloud)
- [การแก้ปัญหา](/self-hosting/troubleshooting)
- [เริ่มต้นอย่างรวดเร็ว](/quick-start)
- [CLI](/develop/cli)
- [AI เอเจนต์ที่โฮสต์เองด้วย Docker ทีละขั้นตอน](https://casama.ai/learn/how-to-self-host-an-ai-agent) (บน casama.ai)
