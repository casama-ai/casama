# HTTP API

ทุกอย่างที่แอป Casama ทำผ่าน HTTP API ตัวเดียว และคุณก็เรียกได้เช่นกัน จากสคริปต์เชลล์ บริการแบ็กเอนด์ หรือแอปของคุณเอง หน้านี้ครอบคลุมสิ่งที่ทุกคำขอมีร่วมกัน (การยืนยันตัวตน ข้อผิดพลาด ขีดจำกัดอัตรา idempotency) และวิธีติดตามงานของบอตแบบสด สำหรับทุก endpoint และสคีมา ดู [เอกสารอ้างอิง API](/api/)

เส้นทางทั้งหมดกำหนดไว้ที่เดียวในรูปสคีมา Zod ใน `packages/contracts` และเอกสาร OpenAPI สร้างจากสคีมาเหล่านั้น เอกสารอ้างอิง ไคลเอนต์ Dart และเซิร์ฟเวอร์จึงไม่คลาดเคลื่อนจากกัน

## Base URL และการกำหนดเวอร์ชัน

ใช้ที่อยู่ API ของเซิร์ฟเวอร์ของคุณ เช่น `https://casama.example.com` ทุกเส้นทางอยู่ใต้ `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| พาธ | คืออะไร |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | เอกสาร OpenAPI 3.1 ของเซิร์ฟเวอร์นี้ |
| `/docs` | เอกสารอ้างอิงแบบโต้ตอบที่สร้างจากเอกสารนั้น |
| `/healthz` | `{"status":"ok"}` ขณะที่โปรเซสทำงานอยู่ |
| `/readyz` | 200 เมื่อฐานข้อมูลและส่วนที่ต้องพึ่งพาอื่นตอบกลับ 503 เมื่อไม่ตอบ |

คำนำหน้า `/v1` จะเปลี่ยนเฉพาะเมื่อมีการเปลี่ยนแปลงที่ทำให้ใช้งานต่อไม่ได้ ภายใน `/v1` อาจมีฟิลด์ endpoint และชนิดเหตุการณ์ใหม่เพิ่มขึ้นได้ทุกเมื่อ จึงควรข้ามฟิลด์ที่ไม่รู้จัก เวอร์ชันของเซิร์ฟเวอร์อยู่ใน `api_version` จาก `GET /v1/config` และใน `info.version` ของ `/openapi.json`

## การตั้งค่าสาธารณะ

`GET /v1/config` ไม่ต้องลงชื่อเข้าใช้ และบอกไคลเอนต์ทุกอย่างที่ต้องใช้นอกจากที่อยู่ API:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| ฟิลด์ | ความหมาย |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | ลงชื่อเข้าใช้ที่ไหนและอย่างไร (ดูด้านล่าง) |
| `billing_enabled` | แพ็กเกจและเพย์วอลล์ใช้กับเซิร์ฟเวอร์นี้หรือไม่ |
| `default_models` | id โมเดลเริ่มต้นของผู้ให้บริการโมเดลแต่ละราย |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` หรือ `max` |
| `signup_proofs` | หลักฐานที่บัญชีใหม่ต้องมี (ถ้ามี): `app_check`, `pow` |
| `chatgpt_sign_in` | ผู้ใช้เชื่อมต่อแพ็กเกจ ChatGPT ที่นี่ได้หรือไม่ |
| `wallpapers_enabled` | การค้นหารูปวอลเปเปอร์ใช้ได้หรือไม่ |
| `trace_url_template` | ที่ที่ trace ของรอบการทำงานเปิด โดยมี `{trace_id}` อยู่ในนั้น หรือ `null` |
| `server_voice` | ฟีเจอร์เสียงที่ครอบคลุมด้วยคีย์ของเซิร์ฟเวอร์เอง: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Google client id ที่ Auth ยอมรับ สำหรับหน้าจอลงชื่อเข้าใช้ของ Google เองในแอป |
| `sign_in_codes` | เซิร์ฟเวอร์นี้สร้างรหัสสแกนเพื่อลงชื่อเข้าใช้หรือไม่ (ดูด้านล่าง) |
| `signups_open` | `false` เมื่อสร้างบัญชีใหม่ที่นี่ไม่ได้ ไคลเอนต์จึงควรแสดงเฉพาะการลงชื่อเข้าใช้ |
| `signups_by_invitation` | ระบุว่าบัญชีใหม่สร้างได้เฉพาะกับอีเมลที่มีคนบนเซิร์ฟเวอร์นี้เชิญ และเป็น `true` ด้วยเมื่อระบบจำกัดการสมัครของ Casama Cloud เปิดอยู่ |
| `signup_gate` | เฉพาะขณะที่ระบบจำกัดการสมัครของ Casama Cloud เปิดอยู่: `{ "mode": "invite_only", "waitlist_url": "…" }` ไม่มีฟิลด์นี้ในกรณีอื่น |

ฟิลด์ที่อยู่หลัง `default_reasoning_effort` ไม่บังคับ และบางเซิร์ฟเวอร์อาจไม่มี

## การยืนยันตัวตน

API รับ **Supabase access token** (JWT) เป็น bearer token:

```http
Authorization: Bearer eyJhbGciOi...
```

คุณจะได้โทเค็นนี้จากการลงชื่อเข้าใช้ที่เซิร์ฟเวอร์ Supabase Auth ที่ระบุใน `/v1/config` Casama ไม่มี endpoint ลงชื่อเข้าใช้ของตัวเอง แต่จะตรวจลายเซ็นของโทเค็น และกำหนดให้ `aud=authenticated` และ `role=authenticated`

### ลงชื่อเข้าใช้ด้วยอีเมลและรหัสผ่าน

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

ผลลัพธ์มี `access_token`, `refresh_token` และ `expires_in` (วินาที) ส่ง access token ให้ Casama ก่อนที่จะหมดอายุ ให้นำ refresh token ไปแลกเป็นชุดใหม่:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

นี่เป็น endpoint มาตรฐานของ Supabase Auth ไลบรารีไคลเอนต์ของ Supabase ตัวใดก็ใช้ได้เช่นกัน [Dart SDK](/develop/sdk) และ [CLI](/develop/cli) จัดการการลงชื่อเข้าใช้และการรีเฟรชให้ รวมถึงรหัส magic link และการลงชื่อเข้าใช้สองขั้นตอน

::: tip การลงชื่อเข้าใช้สองขั้นตอน
พื้นที่ทำงานกำหนดให้เจ้าของและผู้ดูแลลงชื่อเข้าใช้สองขั้นตอนได้ โทเค็นจากการลงชื่อเข้าใช้ด้วยรหัสผ่านอย่างเดียวยังใช้ได้กับทุกอย่างอื่น แต่การทำงานของผู้ดูแลในพื้นที่ทำงานนั้นจะตอบ 403 พร้อมรหัส `mfa_required` จนกว่าคุณจะยืนยันปัจจัยที่สอง (เซสชัน `aal2`)
:::

### แล้วคีย์ API ของพื้นที่ทำงานล่ะ

คีย์ API ของพื้นที่ทำงาน (`ksk_...` ที่ผู้ดูแลสร้างในการตั้งค่าพื้นที่ทำงาน) ใช้กับ `/v1` ไม่ได้ ใช้สำหรับ [MCP endpoint แบบโฮสต์](/guide/mcp) และการเรียก [agent-to-agent](/develop/a2a) เท่านั้น สำหรับสคริปต์ที่เรียก REST API ให้ลงชื่อเข้าใช้ในฐานะบุคคล (บัญชีเฉพาะใช้ได้ดี) และรีเฟรชโทเค็นตามที่แสดงข้างต้น

### Endpoint ที่ไม่ต้องใช้โทเค็น

บาง endpoint ไม่ต้องใช้ bearer token:

- `GET /v1/config`, `GET /v1/app-config` ([การตั้งค่าแอประยะไกล](/self-hosting/operations#remote-app-settings) ของเจ้าของ) และ `GET /v1/signup/challenge`
- `GET /v1/join/preview` และ `GET /v1/referral/preview` ซึ่งแสดงว่าคำเชิญเปิดอะไรให้ก่อนที่คุณจะสมัครใช้งาน
- [เส้นทางคิวรอ](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem` ซึ่งแลกรหัสลงชื่อเข้าใช้ที่สแกนเป็นโทเค็นลงชื่อเข้าใช้แบบใช้ครั้งเดียว
- `/healthz` และ `/readyz`
- [เว็บฮุก](/develop/webhooks) ขาเข้าใต้ `/hooks/` ซึ่งตรวจลายเซ็นแทน

WebSocket endpoint สองตัวใช้โทเค็นของตัวเองแทน bearer token ได้แก่ มุมมองสดของคอมพิวเตอร์ (`GET /v1/computers/{id}/stream` โดยใช้โทเค็นจาก `POST /v1/computers/{id}/stream-session`) และการเชื่อมต่อคอมพิวเตอร์ของแอปเดสก์ท็อป (`GET /v1/local-computer/connect`)

### ลงชื่อเข้าใช้อุปกรณ์อื่นด้วยรหัส

เมื่อ `sign_in_codes` เป็น `true` ใน `/v1/config` ไคลเอนต์ที่ลงชื่อเข้าใช้อยู่สร้างรหัสครั้งเดียวด้วย `POST /v1/auth/pairing-codes` และแสดงเป็นคิวอาร์โค้ดได้ อุปกรณ์อีกเครื่องส่งรหัสที่สแกนไปที่ `POST /v1/auth/pairing-codes/redeem` แล้วได้โทเค็นลงชื่อเข้าใช้แบบครั้งเดียวกลับมา แอปใช้วิธีนี้ลงชื่อเข้าใช้โทรศัพท์กับเซิร์ฟเวอร์ที่เข้าถึงผ่าน [Casama Link](/guide/casama-link)

## คิวรอ (Casama Cloud)

Casama Cloud รับบัญชีใหม่เฉพาะผู้ที่ได้รับเชิญได้ เส้นทางด้านล่างมีเฉพาะที่นั่น เซิร์ฟเวอร์ที่ไม่มีคิวรอ เช่นเซิร์ฟเวอร์ที่โฮสต์เอง จะตอบทุกเส้นทางด้วย 404 `waitlist_off` ขณะที่ระบบจำกัดการสมัครเปิดอยู่ `GET /v1/config` จะมี `signup_gate` และ `signups_by_invitation: true`

ยังไม่ลงชื่อเข้าใช้ สองเส้นทางแรกต้องแก้ปริศนาการสมัครก่อน (ดู `GET /v1/signup/challenge`):

| เส้นทาง | ทำอะไร | ข้อผิดพลาด |
| --- | --- | --- |
| `POST /v1/waitlist` | เพิ่มอีเมลลงในคิวรอ ไม่ส่งอีเมล และตอบเหมือนกันสำหรับทุกที่อยู่ | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | ใช้รหัสเชิญกับอีเมลหนึ่ง ซึ่งจากนั้นสมัครได้ด้วยวิธีลงชื่อเข้าใช้ใดก็ได้ รับ `email` หรือจะใช้โทเค็น ID ของ Apple หรือ Google แทนก็ได้ (ด้านล่าง) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503 เมื่อดึงคีย์ของ Apple หรือ Google ไม่ได้ |
| `GET /v1/invites/preview?code=` | บอกว่ารหัสเชิญคืออะไร และยังมีคำเชิญเหลือหรือไม่ | 404, 429 |
| `POST /v1/waitlist/leave` | เอาอีเมลออกจากคิวรอ โดยใช้โทเค็นจากอีเมล “คุณเข้าได้แล้ว” | 400, 404, 429 |

รหัสอาจเป็นรหัส 6 ตัวอักษรของสมาชิก รหัสแคมเปญ รหัสครั้งเดียวจากอีเมล “คุณเข้าได้แล้ว” (`XXXX-XXXX` ใช้ได้กับอีกหนึ่งที่อยู่) หรือลิงก์เชิญ `kind` ในคำตอบคือ `personal`, `campaign` หรือ `one_time`

**ด้วยโทเค็น ID** สำหรับ Sign in with Apple และหน้าจอลงชื่อเข้าใช้ของ Google เอง ให้ส่งโทเค็น ID แทน `email` แล้วที่อยู่ในโทเค็นจะได้รับอนุญาตให้เข้า วิธีนี้ทำให้ที่อยู่ Apple “Hide My Email” รับคำเชิญได้ จากนั้นลงชื่อเข้าใช้ด้วยโทเค็นเดียวกัน

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

เซิร์ฟเวอร์ตรวจลายเซ็นของโทเค็นกับคีย์สาธารณะของ Apple หรือ Google ตรวจผู้ออก วันหมดอายุ และ audience (หนึ่งใน client id ที่ Auth ยอมรับ: `APPLE_SIGNIN_APP_ID` และ `APPLE_SIGNIN_SERVICES_ID` สำหรับ Apple, `GOOGLE_AUTH_CLIENT_ID` สำหรับ Google) เมื่อโทเค็นมี claim `nonce` ให้ส่ง nonce ดิบเป็น `token_nonce` โดย claim ต้องเป็น SHA-256 ของค่านั้นในรูปฐานสิบหก ตามที่ Auth ตรวจ ที่อยู่ Google ต้องผ่านการยืนยัน

**ตอนสมัคร** การสมัครแนบรหัสไว้ใน user metadata ได้ และ sign-up hook จะใช้รหัสนั้นกับที่อยู่ของการสมัครทันทีในแบบเดียวกัน กับ supabase-js หรือ supabase_flutter คือ `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`) รหัสที่ใช้หมดแล้วจะทำให้ที่อยู่ไปอยู่ในคิวรอ และการสมัครถูกปฏิเสธด้วยข้อความตามปกติ การสมัครด้วยอีเมลยังต้องมี `signup_proof` และระบบตรวจหลักฐานก่อนใช้รหัส

เฉพาะเจ้าของอินสแตนซ์:

| เส้นทาง | ทำอะไร | ข้อผิดพลาด |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | ตัวเลขสรุป ระบบจำกัดการสมัคร วันสุดท้ายของรอบรับเข้ารายวัน (`stats.last_batch`) และรายการหนึ่งหน้า | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | รับรายการที่เลือกหรือ N รายการถัดไปเข้าระบบ ระบบรับเข้าตามที่ส่งอีเมล “คุณเข้าได้แล้ว” ออกไป และไม่เกินจำนวนของวันนั้น | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | รับที่อยู่อีเมลเข้าระบบด้วยมือ | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | ลบรายการ ที่อยู่ที่ลบแล้วจะสมัครอีกไม่ได้ | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | อ่านค่าระบบจำกัดการสมัคร | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | เปิดหรือปิดระบบจำกัดการสมัคร และตั้งเวลาเปิดกับตัวเลข ฟิลด์ที่ไม่ใส่จะคงค่าเดิม มีผลภายใน 15 วินาที | 400, 401, 403, 404 |

**รอบรับเข้ารายวัน** เมื่อ `daily_admit` มากกว่า 0 วันละครั้งตั้งแต่ `batch_hour_utc` (UTC ค่าเริ่มต้น 15) worker จะเลือกคนจากคิวรอได้ไม่เกิน `daily_admit` คน และไม่เกินที่อีเมล “คุณเข้าได้แล้ว” ของวันนั้น (`daily_emails_max`) รองรับ ระบบจะข้ามวันนั้นและส่งการแจ้งเตือนถึงเจ้าของอินสแตนซ์เมื่อวันก่อนหน้าคึกคัก คือคอมพิวเตอร์ใช้หน่วยความจำที่กันไว้ให้ (`COMPUTER_HOST_MEMORY_GB`) ถึง 7/9 ในช่วงสูงสุด หรือค่าใช้จ่ายโมเดลบนคีย์ของ Casama เกิน 60% ของ `OPENROUTER_DAILY_CAP_USD` (ค่าเริ่มต้น 50) เจ้าของยังรับคนเข้าด้วยมือได้ | `GET /v1/admin/invite-campaigns` | แสดงรายการรหัสเชิญแคมเปญ | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | สร้างรหัสแคมเปญพร้อมจำนวนรวม | 400 `bad_code`, 401, 403, 404, 409 เมื่อรหัสมีอยู่แล้ว | | `PATCH /v1/admin/invite-campaigns/{code}` | เปลี่ยนจำนวนรวม วันที่ หรือชื่อของรหัส หรือปิดรหัส | 400, 401, 403, 404 |

## ข้อผิดพลาด

ข้อผิดพลาดใช้ problem details ตาม [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) โดยมี content type `application/problem+json` และ `code` ที่คงที่ซึ่งคุณใช้จับคู่ได้:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| ฟิลด์ | ความหมาย |
| --- | --- |
| `code` | คงที่และเครื่องอ่านได้ ให้จับคู่กับฟิลด์นี้ ไม่ใช่ `title` หรือ `detail` |
| `status` | สถานะ HTTP ซ้ำอีกครั้ง |
| `title` | ชื่อมาตรฐานของสถานะ |
| `detail` | ประโยคสำหรับคน ซึ่งอาจเปลี่ยนได้ |
| `instance` | พาธของคำขอ |
| `errors` | สำหรับ `validation_failed`: หนึ่งรายการต่อฟิลด์ที่ผิด พร้อม `path` แบบมีจุดคั่น |

รหัสที่พบบ่อย:

| สถานะ | รหัส | เมื่อ |
| --- | --- | --- |
| 400 | `validation_failed` | body, query หรือพาธไม่ตรงกับสคีมา |
| 401 | `unauthorized` | ไม่มี bearer token ในเส้นทางที่ต้องใช้ |
| 401 | `invalid_token` | โทเค็นผิดรูปแบบ หมดอายุ หรือไม่ใช่โทเค็นผู้ใช้ |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | ถึงขีดจำกัดของแพ็กเกจ (เฉพาะเมื่อเปิดการเรียกเก็บเงิน) |
| 402 | `out_of_credits` | พื้นที่ทำงานเครดิตหมด คอมพิวเตอร์จึงไม่เริ่ม (เฉพาะเมื่อเปิดการเรียกเก็บเงิน) |
| 403 | `forbidden` | คุณลงชื่อเข้าใช้อยู่ แต่ไม่มีสิทธิ์ทำสิ่งนี้ |
| 403 | `mfa_required` | พื้นที่ทำงานกำหนดให้ลงชื่อเข้าใช้สองขั้นตอนสำหรับสิ่งนี้ |
| 403 | `email_unverified` | ยืนยันที่อยู่อีเมลของคุณก่อนเริ่มคอมพิวเตอร์ |
| 403 | `workspace_suspended` | เจ้าของอินสแตนซ์ระงับพื้นที่ทำงานนี้ |
| 403 | `computer_forbidden` | ไฟล์ของคอมพิวเตอร์ส่วนตัวเป็นของเจ้าของและบอตที่เจ้าของอนุญาตเท่านั้น |
| 404 | `not_found` | ไม่มีเส้นทางนี้ |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | ไม่มีสิ่งนั้น หรือคุณมองไม่เห็น |
| 409 | `run_finished` | คุณพยายามยกเลิกรอบการทำงานที่จบไปแล้ว |
| 409 | `device_offline` | แอปเดสก์ท็อปของคอมพิวเตอร์ส่วนตัวไม่ได้เชื่อมต่อ |
| 409 | `chat_private` | แชทที่มีข้อมูลส่วนบุคคลจากอุปกรณ์แชร์เป็นสาธารณะไม่ได้ |
| 422 | `idempotency_key_reused` | ใช้ `Idempotency-Key` กับอีกคำขอหนึ่งไปแล้ว |
| 429 | `rate_limited` | คำขอมากเกินไป ดู `Retry-After` |
| 429 | `too_many_links` | พื้นที่ทำงานสร้างลิงก์คลังสาธารณะครบจำนวนต่อวันแล้ว |
| 500 | `internal_error` | บั๊กที่ฝั่งเซิร์ฟเวอร์ ลองใหม่ภายหลัง เซิร์ฟเวอร์บันทึกไว้แล้ว |
| 503 | `computer_unavailable` | เข้าถึงคอมพิวเตอร์ของบอตไม่ได้ (กำลังหยุด ตื่น หรือรีสตาร์ต) ลองใหม่อีกสักครู่ |
| 503 | `capacity_full` | เซิร์ฟเวอร์ไม่มีที่ว่างพอจะเริ่มคอมพิวเตอร์เพิ่มตอนนี้ ลองใหม่ในอีกไม่กี่นาที |

ทุกการตอบกลับมีเฮดเดอร์ `x-request-id` ส่ง `x-request-id` ของคุณเองเพื่อผูกคำขอกับล็อกของคุณ และแนบมาด้วยเมื่อรายงานปัญหา

## ขีดจำกัดอัตรา

คำขอไปที่ `/v1/*` และ `/hooks/*` จำกัดต่อนาทีต่อผู้ใช้ที่ลงชื่อเข้าใช้ (หรือต่อ IP ของไคลเอนต์เมื่อไม่มีโทเค็น) ค่าเริ่มต้นคือ 120 คำขอต่อนาที ผู้โฮสต์เองปรับได้ด้วย `RATE_LIMIT_PER_MINUTE`

เมื่อเกินขีดจำกัด API จะตอบ 429 พร้อมรหัส `rate_limited` และเฮดเดอร์ `Retry-After` เป็นวินาที ให้รอตามนั้นแล้วลองใหม่

ช่วงเวลาเป็นหนึ่งนาทีแบบตายตัวที่เก็บไว้ในหน่วยความจำของโปรเซส API เซิร์ฟเวอร์ที่รันโปรเซส API หลายตัวจึงนับแยกกันแต่ละตัว พาธ [Casama Link](/guide/casama-link) ใต้ `/link/` ที่เซิร์ฟเวอร์ที่โฮสต์เองเรียก ได้ขีดจำกัดสูงกว่า 10 เท่า

## Idempotency key

ข้อผิดพลาดของเครือข่ายเกิดขึ้นได้ หากต้องการลอง `POST`, `PUT`, `PATCH` หรือ `DELETE` ซ้ำโดยไม่ทำซ้ำสองครั้ง ให้ส่งเฮดเดอร์ `Idempotency-Key` ที่มีค่าซึ่งคุณสร้างหนึ่งครั้งต่อหนึ่งการกระทำ (ใช้ UUID ได้ดี):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- ระบบเก็บคำตอบแรกที่ไม่ใช่ข้อผิดพลาดของเซิร์ฟเวอร์ (สถานะต่ำกว่า 500) ไว้ และการลองซ้ำด้วยคีย์เดียวกันจะได้สถานะและ body เดิมกลับมา พร้อมเฮดเดอร์ `idempotent-replayed: true`
- คีย์เป็นของผู้ใช้ที่ลงชื่อเข้าใช้และเก็บไว้ 24 ชั่วโมง
- การใช้คีย์ซ้ำกับเมธอดหรือพาธอื่นจะตอบ 422 `idempotency_key_reused`
- คีย์ยาวได้ไม่เกิน 255 ตัวอักษร ถ้ายาวกว่านั้นจะตอบ 400 `validation_failed` คำขอที่ไม่มีโทเค็นและคำขอ `GET` จะไม่สนใจเฮดเดอร์นี้

## รายการและการแบ่งหน้า

endpoint รายการส่วนใหญ่คืนทุกอย่างที่คุณมองเห็นในการตอบกลับเดียว ห่อในออบเจกต์:

```json
{ "items": [ { "id": "..." } ] }
```

บางรายการแบ่งหน้า โดยแต่ละรายการใช้วิธีที่เหมาะกับตัวเอง:

| รายการ | วิธีแบ่งหน้า |
| --- | --- |
| เหตุการณ์ของรอบการทำงาน (`GET /v1/runs/{id}/events`) | ตามหมายเลขลำดับ: `after_seq` และ `limit` (ดู [ด้านล่าง](#read-events-after-the-fact)) |
| คลัง (`GET /v1/creations`) | ตาม cursor: ส่ง `next_cursor` ของคำตอบกลับเป็น `cursor` จนกว่าจะเป็น `null` |
| ข้อความของแชท (`GET /v1/conversations/{id}/thread`) | ถ้าไม่มี `limit` จะได้ทั้งสาย ถ้ามี `limit` (สูงสุด 500) จะได้ข้อความใหม่สุด เพิ่ม `before=<message id>` เพื่อดึงหน้าก่อนหน้า |

[เอกสารอ้างอิง API](/api/) แสดงพารามิเตอร์ของแต่ละ endpoint

## รอบการทำงานและเหตุการณ์สด

เมื่อคุณส่งข้อความ บอตจะเริ่ม**รอบการทำงาน** คืองานหนึ่งชิ้นตั้งแต่อ่านข้อความของคุณจนถึงคำตอบสุดท้าย ทุกขั้นตอนของรอบการทำงานคือ**เหตุการณ์** ที่เก็บไว้ตามลำดับ คุณอ่านย้อนหลังได้ หรือสตรีมขณะที่รอบการทำงานยังเดินอยู่

### ซองเหตุการณ์

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| ฟิลด์ | ความหมาย |
| --- | --- |
| `v` | เวอร์ชันโปรโตคอล ตอนนี้คือ `1` |
| `run_id`, `bot_id` | รอบการทำงานไหน บอตตัวไหน |
| `seq` | 1, 2, 3, ... ต่อรอบการทำงาน ไม่มีช่องว่าง |
| `ts` | เกิดขึ้นเมื่อไร |
| `type` | ชนิดของเหตุการณ์ |
| `payload` | ขึ้นอยู่กับ `type` |

ข้ามชนิดเหตุการณ์ที่ไม่รู้จัก เพราะชนิดใหม่เพิ่มได้โดยไม่เปลี่ยนเวอร์ชัน

### ชนิดเหตุการณ์

ชนิดที่ไคลเอนต์ส่วนใหญ่สนใจ:

| ชนิด | Payload | ความหมาย |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | รอบการทำงานเริ่มแล้ว |
| `message.delta` | `message_id`, `text` | ส่วนหนึ่งของคำตอบของบอต ให้ต่อ `text` |
| `message.completed` | `message_id`, `content` | คำตอบครบแล้ว `content` คือรายการ part ทั้งหมด |
| `tool.started` | `call_id`, `tool`, `args_redacted` | บอตเริ่มใช้เครื่องมือ |
| `tool.output` | `call_id`, `chunk` | ผลลัพธ์จากเครื่องมือที่กำลังรัน เช่น คำสั่งเชลล์ |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | เครื่องมือทำงานเสร็จ |
| `tool.failed` | `call_id`, `error_code`, `message` | เครื่องมือล้มเหลว รอบการทำงานมักไปต่อได้ |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | บอตกำลังรอให้ใครสักคนอนุมัติขั้นตอนหนึ่ง |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` หรือ `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | ยอดรวมสะสมของรอบการทำงาน |
| `notice` | `code`, `message` | สิ่งที่ผู้ใช้ควรรู้เกี่ยวกับรอบการทำงาน |
| `run.completed` | `final_message_id` | เสร็จสิ้น เป็นเหตุการณ์สุดท้าย |
| `run.failed` | `error_code`, `message` | ล้มเหลว เป็นเหตุการณ์สุดท้าย |
| `run.cancelled` | `cancelled_by` | ยกเลิกแล้ว เป็นเหตุการณ์สุดท้าย |

ชนิดอื่นที่คุณอาจเห็น: `secret.requested` และ `secret.resolved` (บอตขอข้อมูลลับ), `takeover.requested` และ `takeover.resolved` (บอตขอให้คนเข้าควบคุมคอมพิวเตอร์ของตัวเอง), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` และ `subrun.completed` (งานที่ส่งต่อให้ตัวช่วย), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (เซิร์ฟเวอร์บนคอมพิวเตอร์ของผู้ใช้ต้องการให้ลงชื่อเข้าใช้), `mcp.question` และ `mcp.question_resolved` (เซิร์ฟเวอร์ MCP ที่เชื่อมต่อถามผู้ใช้บางอย่าง ตอบด้วย `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (การ์ดแบบโต้ตอบในแชท) และ `screen.pointer` (ตำแหน่งบนหน้าจอคอมพิวเตอร์ของบอตที่กำลังจะคลิกหรือพิมพ์ โดย `x` และ `y` อยู่ในภาพขนาด `width` คูณ `height` ส่งก่อนขั้นตอนนั้นเล็กน้อย เพื่อใช้วาดเคอร์เซอร์บนหน้าจอ) [เอกสารอ้างอิง API](/api/) มี payload ทุกแบบเป็นสคีมา (`RunEvent`)

### อ่านเหตุการณ์ย้อนหลัง

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (ค่าเริ่มต้น 0) คืนเหตุการณ์ที่มี `seq` สูงกว่า `limit` มีค่า 1 ถึง 1000 (ค่าเริ่มต้น 500) หากต้องการหน้าถัดไป ให้เรียกอีกครั้งโดยตั้ง `after_seq` เป็น `seq` สุดท้ายที่ได้ `run_status` คือสถานะของรอบการทำงานตอนนี้: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` หรือ `cancelled`

### สตรีมเหตุการณ์สด (SSE)

ส่ง `Accept: text/event-stream` ไปที่ endpoint เดียวกันเพื่อรับสตรีม [server-sent event](https://html.spec.whatwg.org/multipage/server-sent-events.html):

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- สตรีมจะส่งเหตุการณ์ที่เก็บไว้ทั้งหมดหลัง `after_seq` ก่อน แล้วตามด้วยเหตุการณ์สดเมื่อเกิดขึ้น
- `run_event` แต่ละรายการมี `seq` ของเหตุการณ์เป็น `id` ของ SSE
- ขณะที่ไม่มีอะไรเกิดขึ้น จะมีเหตุการณ์ `ping` มาทุก 15 วินาที ไม่ต้องสนใจ
- เซิร์ฟเวอร์จะปิดสตรีมหลัง `run.completed`, `run.failed` หรือ `run.cancelled` ถ้ารอบการทำงานจบไปแล้ว คุณจะได้เหตุการณ์ที่เก็บไว้ แล้วสตรีมจึงปิด

**การเชื่อมต่อใหม่** หากการเชื่อมต่อหลุด ให้เชื่อมต่อใหม่โดยตั้งเฮดเดอร์ `Last-Event-ID` เป็น `seq` สุดท้ายที่คุณประมวลผล (หรือใช้ `?after_seq=`) คุณจะได้เหตุการณ์ที่พลาดไปพอดี ระบบเก็บเหตุการณ์ก่อนส่ง จึงไม่มีอะไรหาย และไม่มีอะไรส่งซ้ำหากคุณติดตาม `seq` `watchRun` ของ Dart SDK ทำให้โดยอัตโนมัติพร้อม backoff

::: details แอป: Supabase Realtime
แอป Casama รับเหตุการณ์สดผ่าน Supabase Realtime แทน (topic ส่วนตัว `run:<run id>`) และเติมช่องว่างจาก `GET /v1/runs/{id}/events?after_seq=` SSE เป็นตัวเลือกที่ง่ายกว่าสำหรับสคริปต์และเซิร์ฟเวอร์
:::

### การอนุมัติ

เมื่อรอบการทำงานรอเหตุการณ์ `approval.requested` ผู้ที่มีสิทธิ์เข้าถึงจะอนุมัติหรือปฏิเสธได้:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` เป็น `approved` หรือ `denied` เพิ่ม `"always_allow": true` เพื่อเลิกถามเรื่องเครื่องมือนี้สำหรับบอตตัวนี้ การปฏิเสธทำให้เฉพาะขั้นตอนนั้นล้มเหลว และบอตทำต่อ การอนุมัติของบอตผู้ดูแล (เครื่องมือที่ชื่อ `admin.*`) ต้องใช้เซสชันลงชื่อเข้าใช้ปกติของเจ้าของอินสแตนซ์ และตั้งเป็นอนุญาตเสมอไม่ได้ ([บอตผู้ดูแล](/guide/workspaces#the-admin-bot)) `GET` และ `PUT /v1/admin/admin-bot` อ่านและตั้งว่าบอตตัวนั้นคือตัวไหน `GET /v1/approvals?org_id=...&status=pending` แสดงรายการที่รออยู่ ดู [ความเป็นอิสระและการอนุมัติ](/guide/autonomy) สำหรับวิธีที่ความเสี่ยงกำหนดว่าอะไรต้องถาม

### ยกเลิกรอบการทำงาน

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API ตอบ 202 พร้อมรอบการทำงาน และ worker จะหยุดรอบนั้น (รวมถึงรอบของตัวช่วยที่เริ่มไว้) ภายในประมาณสองวินาที จากนั้นรอบการทำงานจะจบด้วยเหตุการณ์ `run.cancelled` การยกเลิกรอบที่จบไปแล้วจะตอบ 409 `run_finished`

## คลัง

ทุกอย่างที่บอตสร้างและคุณเปิดดูซ้ำได้ (หน้าเว็บ รูปภาพ วิดีโอ เสียง เอกสาร และไฟล์ที่เก็บไว้) คือ**ผลงาน** ที่แสดงในคลัง แสดงรายการผลงานของพื้นที่ทำงาน เรียงจากใหม่สุด:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

กรองด้วย `kind` (`page`, `image`, `video`, `audio`, `document` หรือ `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` หรือคำค้นใน `q` `sort=opened` แสดงรายการที่คุณเปิดล่าสุดก่อน `limit` มีค่า 1 ถึง 100 (ค่าเริ่มต้น 40)

อ่านรายการเดียวด้วย `GET /v1/creations/{id}` ข้อมูลไฟล์มาจาก `GET /v1/creations/{id}/content` (รูป วิดีโอ และเสียง รองรับ byte range หนึ่งช่วง) ภาพการ์ดจาก `/cover` เมื่อ `has_cover` เป็น true และ PDF ของเอกสารจาก `/preview` เมื่อ `has_preview` เป็น true

เปลี่ยนว่าใครเห็นได้ด้วย `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` เป็น `private`, `workspace` (สมาชิกทุกคน) หรือ `public` (ทุกคนที่มีลิงก์) ลิงก์สาธารณะอยู่ใน `public_url` เฉพาะในการตอบกลับครั้งนี้เท่านั้น การตั้งเป็นสาธารณะอีกครั้งจะได้ลิงก์ใหม่ และลิงก์เก่าจะใช้ไม่ได้ `PATCH` เดียวกันนี้ยังเปลี่ยนชื่อ (`title`) ปักหมุด (`pinned`) หรือจัดเข้าโปรเจกต์ (`project_id`) ได้ `DELETE` ซ่อนทันที และ `POST /v1/creations/{id}/restore` นำกลับมาได้ภายใน 30 วัน

ลิงก์สาธารณะเปิดตัวดูแบบอ่านอย่างเดียวที่ที่อยู่หน้าเว็บของเซิร์ฟเวอร์ โดยไม่มีสคริปต์ รูป วิดีโอ เสียง และ PDF แสดงในหน้า ไฟล์อื่นจะดาวน์โหลดแทน

## ส่งออกหรือแชร์แชท

ดาวน์โหลดแชทเป็น Markdown (ค่าเริ่มต้น) หรือ JSON ซึ่งมีเฉพาะสิ่งที่คุณมองเห็น:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

สร้างลิงก์สาธารณะแบบอ่านอย่างเดียว:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

เฉพาะคนที่เริ่มแชท หรือผู้ที่จัดการบอตของแชทนั้น จึงแชร์ได้ การแชร์อีกครั้งจะได้ลิงก์ใหม่ `{"public": false}` ปิดลิงก์และคืน `{"url": null}` แชทที่มีข้อมูลส่วนบุคคลจากอุปกรณ์จะตอบ 409 `chat_private`

## รีแอ็กชัน

รีแอ็กต่อข้อความด้วยอีโมจิหนึ่งตัวเหมือนที่แอปทำ หนึ่งคนต่อหนึ่งข้อความมีได้หนึ่งรีแอ็กชัน อีโมจิอื่นจะแทนที่ของคุณ

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` ที่พาธเดียวกันเอารีแอ็กชันของคุณคืน `GET …/messages/$MESSAGE/reactions` แสดงทุกรีแอ็กชันพร้อมชื่อและรูปของคนหรือบอต แต่ละข้อความใน `GET /v1/conversations/{id}/thread` มี `reactions` จัดกลุ่มตามอีโมจิ เรียงมากสุดก่อน `users` มี 20 คนแรก

รีแอ็กชันไม่เริ่มรอบการทำงาน บอตจะเห็นเมื่อทำงานในแชทครั้งถัดไป ข้อผิดพลาด: 400 `invalid_emoji` เมื่อข้อความไม่ใช่อีโมจิเพียงตัวเดียว, 400 `not_reactable` สำหรับขั้นตอนของเครื่องมือและข้อความอื่นที่คนไม่ได้อ่าน, 404 `message_not_found` และ 429 `rate_limited` เมื่อเปลี่ยนเกิน 60 ครั้งต่อนาที แอปที่ดูแชทอยู่จะได้รับ broadcast `message_reaction` บน topic Realtime ของแชท

## ภาพรวมของ API

[เอกสารอ้างอิง API](/api/) จัดกลุ่ม endpoint ตามแท็ก กลุ่มหลักคือ:

| ส่วน | พาธ |
| --- | --- |
| พื้นที่ทำงาน สมาชิก คำเชิญ การตั้งค่า | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| บอตและความจำ | `/v1/bots`, `/v1/bots/{id}/...` |
| แชทและรอบการทำงาน | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| กิจวัตร ทิกเก็ต ตัวติดตาม | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| คอมพิวเตอร์ | `/v1/computers`, `/v1/local-devices` |
| คลังและหน้าเว็บ | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| การเชื่อมต่อและคีย์โมเดล | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| สกิลและปลั๊กอิน | `/v1/skills`, `/v1/plugins` |
| การใช้งานและการเรียกเก็บเงิน | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| เจ้าของอินสแตนซ์ | `/v1/admin/...` |

## ตัวอย่างทีละขั้น: แชทกับบอตจากเชลล์

ตัวอย่างนี้รวมทุกอย่างเข้าด้วยกันด้วย `curl` และ `jq` คุณต้องมีบัญชีบนเซิร์ฟเวอร์และบอตที่ใช้ได้

**1. ลงชื่อเข้าใช้**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. หาพื้นที่ทำงานและบอตของคุณ**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. เริ่มการสนทนา**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. ส่งข้อความ** API ตอบ 202 พร้อมรอบการทำงานที่เริ่มขึ้น

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

คำตอบยังมี `message_id` และ `conversation_id` ด้วย ถ้าบอตกำลังทำงานในการสนทนานี้อยู่แล้ว `joined` จะเป็น `true` และ `run_id` คือรอบนั้น บอตจะอ่านข้อความของคุณก่อนขั้นตอนถัดไป

**5. สตรีมรอบการทำงาน** แล้วพิมพ์คำตอบทันทีที่มาถึง:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. ตรวจผลลัพธ์** `GET /v1/runs/{id}` คืนสถานะ โทเค็น ต้นทุน และข้อผิดพลาดของรอบการทำงาน (ถ้ามี) ส่วน `GET /v1/conversations/{id}/thread` คืนข้อความของการสนทนา เรียงจากเก่าสุด

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## ขีดจำกัด

| อะไร | ขีดจำกัด |
| --- | --- |
| คำขอ | ค่าเริ่มต้น 120 ต่อนาทีต่อผู้ใช้หรือที่อยู่ IP (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 ตัวอักษร เก็บไว้ 24 ชั่วโมง |
| `text` ของข้อความ | 100,000 ตัวอักษร |
| ไฟล์แนบต่อข้อความ | 10 |
| เหตุการณ์ของรอบการทำงานต่อหน้า | 1,000 (ค่าเริ่มต้น 500) |
| รายการในคลังต่อหน้า | 100 (ค่าเริ่มต้น 40) |
| ข้อความแชทต่อหน้า | 500 |
| ลิงก์สาธารณะใหม่ของคลัง | 20 ต่อพื้นที่ทำงานต่อวัน |
| บอตในแชทกลุ่ม | 10 |

## ที่เกี่ยวข้อง

- [เอกสารอ้างอิง API](/api/): ทุก endpoint และสคีมา
- [Dart SDK](/develop/sdk): ไคลเอนต์แบบมีชนิดข้อมูล พร้อมการลงชื่อเข้าใช้และ `watchRun`
- [CLI](/develop/cli): API เดียวกันจากเทอร์มินัลของคุณ
- [Webhook](/develop/webhooks): เริ่มกิจวัตรจากบริการอื่น
- [Agent-to-agent (A2A)](/develop/a2a): เรียกบอตด้วยคีย์ API ของพื้นที่ทำงาน
- [MCP แบบโฮสต์](/guide/mcp): ใช้บอตจากแอป AI
