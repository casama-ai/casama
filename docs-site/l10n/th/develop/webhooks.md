# เว็บฮุก

เว็บฮุกให้บริการอื่นเริ่มงานใน Casama ได้ ชนิดหลักคือ**เว็บฮุกของกิจวัตร**: กิจวัตรที่ทริกเกอร์เป็นคำขอ HTTP แทนที่จะเป็นตารางเวลา GitHub เรียกได้เมื่อมีการพุชหรือ issue ใหม่ หรือระบบของคุณเองเรียกเมื่อมีอะไรเกิดขึ้น และบอตจะได้เนื้อหาของคำขอเป็นบริบท

หน้าเว็บนี้ว่าด้วยเว็บฮุกที่เข้า**มาหา** Casama ทุกตัวถูกตรวจด้วยลายเซ็น HMAC เฉพาะผู้ส่งที่รู้ข้อมูลลับเท่านั้นที่ทริกเกอร์อะไรได้

## เว็บฮุกของกิจวัตร

มีสองแบบ:

| ทริกเกอร์ | URL | เฮดเดอร์ลายเซ็น |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (GitHub เป็นผู้ส่ง) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (คุณคำนวณเอง) |

ทั้งสองแบบใช้ลายเซ็นเดียวกัน: `sha256=` ตามด้วย HMAC-SHA256 แบบเลขฐานสิบหกของเนื้อหาคำขอดิบ โดยใช้ข้อมูลลับของกิจวัตรเป็นคีย์

### สร้างหนึ่งตัว

ในแอป ให้สร้างกิจวัตรและเลือกทริกเกอร์เว็บฮุกหรือ GitHub (ดู[กิจวัตร](/guide/routines)) หรือใช้ API:

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

ผลลัพธ์คือกิจวัตร บวกสองฟิลด์ที่แสดง**เพียงครั้งนี้ครั้งเดียว**:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

เก็บข้อมูลลับไว้ในที่ปลอดภัย Casama เก็บไว้ในห้องนิรภัยและไม่แสดงอีก ถ้าทำหาย ให้สร้างกิจวัตรใหม่

สำหรับกิจวัตร GitHub ให้ตั้ง `"trigger": "github"` และจะใส่ `"events"` ด้วยก็ได้: ชื่อเหตุการณ์ของ GitHub ที่จะรับ เช่น `["push", "issues"]` (ไม่เกิน 20 รายการ) ถ้าไม่มี `events` ทุกเหตุการณ์จะเริ่มรอบการทำงาน

กิจวัตรเว็บฮุกจบเองได้ด้วย ใส่ `ends_at` (เวลาพร้อมออฟเซ็ต) เพื่อปิดมันถาวร ณ เวลานั้น หรือ `max_runs` (1 ถึง 10,000) เพื่อปิดหลังรันครบจำนวนนั้น เปลี่ยนหรือเอาออกภายหลังได้ด้วย `PATCH /v1/routines/{id}` โดย `null` คือเอาออก รอบการทำงานที่คุณเริ่มเองด้วย **รันเลย** ไม่นับรวมใน `max_runs`

::: tip หลังพร็อกซี
`webhook_url` สร้างจากที่อยู่ที่คำขอของคุณไปถึง ถ้า API อยู่หลังพร็อกซี ให้ตรวจว่า URL ใช้ที่อยู่สาธารณะของคุณก่อนแจกจ่าย
:::

### GitHub

ในรีโพซิทอรี (หรือองค์กร) เปิด **Settings → Webhooks → Add webhook** แล้วกรอก:

| ฟิลด์ | ค่า |
| --- | --- |
| Payload URL | `webhook_url` ของกิจวัตร |
| Content type | `application/json` |
| Secret | `webhook_secret` ของกิจวัตร |
| Events | ที่คุณระบุใน `events` หรือที่คุณต้องการ |

GitHub ลงนามทุกการส่งด้วย `X-Hub-Signature-256` และบอกชื่อเหตุการณ์ใน `X-GitHub-Event` Casama ตรวจทั้งสองอย่าง

### บริการของคุณเอง

ส่ง `POST` พร้อมเนื้อหาอะไรก็ได้ (โดยทั่วไปเป็น JSON) และลายเซ็นใน `X-Casama-Signature` คุณระบุชื่อเหตุการณ์ใน `X-Casama-Event` ได้ด้วย: บอตเห็นมัน และถ้ากิจวัตรมี `events` เฉพาะเหตุการณ์ที่มีชื่ออยู่ในนั้นเท่านั้นที่เริ่มรอบการทำงาน

**เชลล์ (OpenSSL):**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js:**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python:**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

ลงนามไบต์ที่ส่งจริงเป๊ะๆ ถ้าคุณแปลง JSON เป็นสตริงสองรอบ หรือไลบรารีจัดรูปแบบใหม่ ลายเซ็นจะไม่ตรง

### จะเกิดอะไรขึ้น

1. Casama ตอบ **202** `{"accepted": true}` ทันที ก่อนตรวจอะไรทั้งสิ้น และตอบแบบเดียวกันเมื่อลายเซ็นผิดหรือกิจวัตรไม่มีอยู่ จึงไม่มีใครลองสอดแนมได้ว่ากิจวัตรไหนมีอยู่
2. เวิร์กเกอร์ตรวจลายเซ็นด้วยการเปรียบเทียบแบบใช้เวลาคงที่ คำขอจะถูกทิ้งเงียบๆ ถ้าลายเซ็นผิด กิจวัตรถูกปิดอยู่ เลย `ends_at` ไปแล้ว หรือมีทริกเกอร์อื่น หรือเหตุการณ์ไม่ใช่ชนิดที่กิจวัตรรับ
3. นอกนั้น บอตเริ่มรอบการทำงาน มันเห็นคำสั่งของกิจวัตร แล้วจึงเห็นเหตุการณ์: บรรทัด `Event: <name>` (จาก `X-GitHub-Event` หรือ `X-Casama-Event`) และเนื้อหา 50,000 ตัวอักษรแรก เนื้อหาถูกทำเครื่องหมายเป็นเนื้อหาภายนอกที่ไม่น่าเชื่อถือ บอตจึงถือเป็นข้อมูล ไม่ใช่คำสั่งจากคุณ
4. เหมือนรอบการทำงานของกิจวัตรทั่วไป มันเกิดในบทสนทนาของกิจวัตร: โดยค่าเริ่มต้นคือแชทล่าสุดระหว่างผู้สร้างกิจวัตรกับบอต หรือแชทใหม่ที่ตั้งชื่อตามกิจวัตร

เพราะคำขอที่ไม่ถูกต้องก็ได้ 202 เหมือนกัน ให้ทดสอบเว็บฮุกใหม่โดยดูว่ามีรอบการทำงานปรากฏในแชทของบอตหรือไม่ ถ้าไม่มีอะไรขึ้น ให้ตรวจข้อมูลลับ และตรวจว่าคุณลงนามเนื้อหาดิบ

### การลองใหม่และรายการซ้ำ

Casama ไม่ตัดการส่งซ้ำ: ทุกคำขอที่ลายเซ็นถูกต้องเริ่มรอบการทำงานของตัวเอง 202 บอก GitHub และผู้ส่งส่วนใหญ่ว่าการส่งสำเร็จ จึงไม่ลองใหม่ ถ้าตัวส่งของคุณเองลองใหม่เมื่อเครือข่ายผิดพลาด ให้คาดว่าบางครั้งจะมีรอบที่สอง หรือเขียนคำสั่งให้ทำซ้ำได้อย่างปลอดภัย (เช่น “ข้ามออเดอร์ที่คุณยืนยันไปแล้ว”)

Casama ตอบอย่างอื่นนอกจาก 202 เฉพาะเมื่อ:

| สถานะ | เมื่อไร | ต้องทำอะไร |
| --- | --- | --- |
| 413 | เนื้อหาเกิน 1 MB | ส่งให้น้อยลง: id และลิงก์แทนทั้งออบเจกต์ |
| 429 | คำขอจากที่อยู่เดียวกันมากเกินไปใน 1 นาที | รอ `Retry-After` วินาที แล้วลองใหม่ |

## เว็บฮุกซิงค์ Git

[การซิงค์ Git](/develop/workspace-files#git-sync) เก็บกิจวัตรและสกิลของพื้นที่ทำงานไว้ในรีโพซิทอรี GitHub Casama ตรวจรีโพซิทอรีทุก 10 นาทีอยู่แล้ว เว็บฮุกการพุชทำให้มันรับการเปลี่ยนแปลงภายในหนึ่งนาที

เมื่อผู้ดูแลตั้งค่าการซิงค์ Git ครั้งแรก Casama จะแสดง URL เว็บฮุกและข้อมูลลับ ครั้งเดียว:

| ฟิลด์ | ค่า |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | ข้อมูลลับที่แสดงตอนตั้งค่า |
| Events | เฉพาะเหตุการณ์ push |

ต่างจากเว็บฮุกของกิจวัตร ตัวนี้ตอบทันที: **202** `{"ok": true}` เมื่อลายเซ็น `X-Hub-Signature-256` ตรงกัน และ **401** `bad_signature` เมื่อไม่ตรง (หรือยังไม่ได้ตั้งค่าการซิงค์ Git หรือปิดอยู่) บันทึกการส่งของ GitHub แสดงว่าเป็นแบบไหน

## เว็บฮุกขาเข้าอื่นๆ

บางฟีเจอร์รับเว็บฮุกจากผู้ให้บริการที่คุณเชื่อมต่อ Casama แสดง URL ตอนที่คุณตั้งค่าฟีเจอร์ และตรวจลายเซ็นของผู้ให้บริการแต่ละราย:

| ฟีเจอร์ | URL | ตรวจด้วย |
| --- | --- | --- |
| [แอปแชท](/guide/chat-apps) | `/hooks/channels/<channel id>` | ลายเซ็นของผู้ให้บริการเอง (แต่ละอะแดปเตอร์ตรวจตามรูปแบบของแพลตฟอร์มนั้น) |
| [Slack](/guide/chat-apps) กับแอป Slack ของเซิร์ฟเวอร์เอง | `/hooks/slack/events` และ `/hooks/slack/interact` | signing secret ของแอป Slack (`SLACK_SIGNING_SECRET`) |
| [การชำระเงิน](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature` พร้อม signing secret ของเว็บฮุก Stripe ที่คุณสร้าง |

วาง URL เหล่านี้ในการตั้งค่าของผู้ให้บริการตามที่คู่มือของฟีเจอร์อธิบาย คุณไม่ต้องเรียกเอง

## ขีดจำกัด

| อะไร | ขีดจำกัด |
| --- | --- |
| ขนาดเนื้อหา | 1 MB (เกินนี้ได้ 413) |
| เนื้อหาที่บอตเห็น | 50,000 ตัวอักษรแรก |
| คำขอ | 120 ต่อนาทีต่อที่อยู่ IP ของผู้ส่งโดยค่าเริ่มต้น ใช้ร่วมกันทุก URL `/hooks/` |
| `events` ของ GitHub ต่อกิจวัตร | 20 |

## ที่เกี่ยวข้อง

- [กิจวัตร](/guide/routines): ตารางเวลา ทริกเกอร์ และที่ที่ผลลัพธ์ไป
- [กิจวัตรและสกิลแบบไฟล์](/develop/workspace-files): การตั้งค่าการซิงค์ Git
- [HTTP API](/develop/api): สร้างกิจวัตรจากโค้ด
- [ความเป็นอิสระและการอนุมัติ](/guide/autonomy): สิ่งที่รอบการทำงานที่เริ่มจากเว็บฮุกทำเองได้
