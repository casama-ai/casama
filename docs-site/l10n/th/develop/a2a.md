# Agent-to-agent (A2A)

[A2A](https://a2a-protocol.org) เป็นโปรโตคอลเปิดให้เอเจนต์ AI ส่งต่องานให้กัน Casama รองรับทั้งสองทิศทาง:

- **เผยแพร่บอต** เพื่อให้เอเจนต์ภายนอก (ผู้ช่วยของบริษัทอื่น เฟรมเวิร์กเอเจนต์ของคุณเอง หรือสคริปต์) มอบงานให้ได้
- **เรียกเอเจนต์ภายนอก** จากบอต โดยใช้เป็นเครื่องมือเหมือนเครื่องมืออื่น

Casama รองรับ A2A เวอร์ชัน 1.0 ผ่าน JSON-RPC binding ได้แก่ การ์ดเอเจนต์ที่ `/.well-known/agent-card.json` เมธอด `SendMessage`, `GetTask`, `CancelTask` และ `ListTasks` และข้อความตัวอักษร ยังไม่รองรับการสตรีมและการแจ้งเตือนแบบพุช ซึ่งการ์ดเอเจนต์ระบุไว้ชัดเจน

## เผยแพร่บอต

การเผยแพร่ปิดอยู่จนกว่าคุณจะเปิด มีสองขั้นตอน:

1. **เปิด A2A สำหรับพื้นที่ทำงาน** เจ้าของหรือผู้ดูแลเปิด **Agent-to-agent (A2A)** ในการตั้งค่าพื้นที่ทำงาน หรือตั้ง `a2a_enabled` ด้วย `PATCH /v1/orgs/{id}/settings` หากปิดภายหลัง บอตทุกตัวจะเลิกเผยแพร่
2. **เผยแพร่บอต** ผู้ที่จัดการบอตเปิด **เผยแพร่เป็นเอเจนต์ A2A** ในการตั้งค่าของบอต หรือเรียก API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   การเผยแพร่ขณะที่สวิตช์ของพื้นที่ทำงานปิดอยู่จะตอบ 409 `a2a_off` `GET /v1/bots/{id}/a2a` อ่านสถานะเดียวกัน การเผยแพร่และการเลิกเผยแพร่บันทึกไว้ในบันทึกการตรวจสอบ

### สร้างคีย์ API ของพื้นที่ทำงาน

ผู้เรียกยืนยันตัวตนด้วย **คีย์ API ของพื้นที่ทำงาน** ซึ่งเป็นคีย์ `ksk_...` ชนิดเดียวกับที่ [MCP endpoint แบบโฮสต์](/guide/mcp) ใช้ เจ้าของหรือผู้ดูแลสร้างได้ในการตั้งค่าพื้นที่ทำงานที่ **เชื่อมต่อแอป AI** หรือผ่าน API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

`key` ในผลลัพธ์แสดงเพียงครั้งเดียว เพิกถอนคีย์ด้วย `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`

คีย์ **ทำงานในฐานะผู้ที่สร้างคีย์** และเฉพาะในพื้นที่ทำงานนั้น งานที่ส่งด้วยคีย์จึงรันเหมือนข้อความจากคนนั้น ภายใต้การอนุมัติ งบ และกฎการกระทำตามปกติของบอต บันทึกไว้ในบันทึกการตรวจสอบ และใช้ได้เฉพาะกับบอตที่คนนั้นใช้ได้ คีย์จะใช้ไม่ได้เมื่อเจ้าของคีย์ออกจากพื้นที่ทำงาน

::: tip
สร้างคีย์จากบัญชีที่มีสิทธิ์เข้าถึงพอดีกับสิ่งที่ผู้เรียกควรเข้าถึง และให้ผู้เรียกแต่ละรายมีคีย์ของตัวเอง เพื่อเพิกถอนรายหนึ่งได้โดยไม่กระทบรายอื่น
:::

### การ์ดเอเจนต์

การ์ดของบอตที่เผยแพร่แล้วเป็นสาธารณะ (ไม่มีข้อมูลลับ) ไคลเอนต์ A2A ทุกตัวจึงค้นพบได้:

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

คำอธิบายคือส่วนต้นของคำสั่งของบอต (ไม่เกิน 500 ตัวอักษร) จึงควรเขียนบรรทัดแรก ๆ ของคำสั่งโดยคำนึงถึงผู้อ่านภายนอก บอตที่ยังไม่ได้เผยแพร่จะตอบ 404

## ส่งงานให้บอต

ทุกการเรียกเป็น JSON-RPC 2.0 `POST` ไปที่ `/a2a/{bot id}` โดยใช้คีย์เป็น bearer token เฮดเดอร์ `A2A-Version` ไม่บังคับ ถ้าส่งต้องเป็น `1` หรือ `1.x`

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- ข้อความต้องมี `role: "ROLE_USER"` และอย่างน้อยหนึ่ง part ที่มี `text` ระบบจะนำ part ข้อความมาต่อกัน และข้าม part ชนิดอื่น
- งานจะกลายเป็นรอบการทำงานในบทสนทนากับบอต ซึ่งสร้างโดยเจ้าของคีย์ จึงแสดงในแอปเหมือนแชทอื่น
- **รอจนเสร็จเป็นค่าเริ่มต้น** การเรียกจะรอได้สูงสุด 55 วินาทีให้บอตทำเสร็จหรือต้องขอการอนุมัติ หากยังทำงานอยู่ คุณจะได้งานในสถานะปัจจุบัน ให้ poll `GetTask` ส่ง `"configuration": {"returnImmediately": true}` ใน `params` เพื่อรับงานกลับทันที
- **ต่อบทสนทนา** ส่ง `contextId` จากงาน (ต้องเป็น UUID) ในข้อความถัดไปเพื่อคุยต่อในบทสนทนาเดิม บอตจะจำได้ว่าคุยอะไรกันไว้ หรือส่ง `taskId` เพื่อต่อบทสนทนาของงานนั้น

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

ผลลัพธ์คือตัวงาน คำตอบจะมาในรูป artifact ชื่อ `answer` และเป็นข้อความสถานะสุดท้าย เมื่อสถานะเป็น `TASK_STATE_COMPLETED`

| สถานะรอบการทำงานของ Casama | สถานะงาน |
| --- | --- |
| อยู่ในคิว | `TASK_STATE_SUBMITTED` |
| กำลังรัน รอการอนุมัติ หรือรอให้คนเข้าควบคุม | `TASK_STATE_WORKING` |
| เสร็จสิ้น | `TASK_STATE_COMPLETED` |
| ล้มเหลว | `TASK_STATE_FAILED` |
| ยกเลิกแล้ว | `TASK_STATE_CANCELED` |

ขณะที่บอตรอให้เจ้าของอนุมัติขั้นตอนหนึ่ง สถานะจะยังเป็น `TASK_STATE_WORKING` พร้อมข้อความสถานะ “Waiting for the bot's owner to approve a step.” การอนุมัติทำใน Casama ไม่ใช่ผ่าน A2A

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

ยกเลิกรอบการทำงานและคืนงานเป็น `TASK_STATE_CANCELED` งานที่เสร็จไปแล้วจะตอบข้อผิดพลาด `-32002`

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

คืน `{"tasks": [...], "nextPageToken": ""}` ซึ่งเป็นงานที่เจ้าของคีย์ส่งให้บอตตัวนี้ เรียงจากใหม่สุด และจะกรองเฉพาะ `contextId` เดียวก็ได้ `pageSize` มีค่า 1 ถึง 100 (ค่าเริ่มต้น 50) ไม่มีหน้าถัดไป

### ข้อผิดพลาด

ข้อผิดพลาดจะกลับมาในรูป JSON-RPC error:

| รหัส | สถานะ HTTP | ความหมาย |
| --- | --- | --- |
| `-32600` | 404 | ไม่มีบอตที่เผยแพร่ด้วย id นั้น |
| `-32600` | 401 | ไม่มีคีย์ คีย์ที่เพิกถอนแล้ว คีย์ผิด หรือคีย์จากพื้นที่ทำงานอื่น |
| `-32600` | 403 | เจ้าของคีย์ใช้บอตตัวนี้ไม่ได้ |
| `-32600` | 200 | ไม่ใช่คำขอ JSON-RPC ที่ถูกต้อง |
| `-32700` | 200 | เนื้อหาไม่ใช่ JSON |
| `-32601` | 200 | ไม่รู้จักเมธอด |
| `-32602` | 200 | พารามิเตอร์ไม่ถูกต้อง เช่น ข้อความที่ไม่มี `ROLE_USER` หรือไม่มีข้อความ |
| `-32001` | 200 | ไม่พบงาน (หรือไม่ใช่งานของคุณ) |
| `-32002` | 200 | งานเสร็จไปแล้วและยกเลิกไม่ได้ |
| `-32009` | 200 | ไม่รองรับ `A2A-Version` |
| `-32603` | 200 | เกิดข้อผิดพลาดบนเซิร์ฟเวอร์ |

## เรียกเอเจนต์ภายนอกจากบอต

เอเจนต์ใดก็ตามที่เผยแพร่การ์ดเอเจนต์ A2A 1.0 พร้อมอินเทอร์เฟซ JSON-RPC ก็เป็นเครื่องมือให้บอตของคุณได้ รวมถึงบอตบนเซิร์ฟเวอร์ Casama เครื่องอื่น

**ในแอป:** เพิ่มการเชื่อมต่อประเภท **เอเจนต์ AI (A2A)** ใส่ที่อยู่ของเอเจนต์หรือ URL ของการ์ดเอเจนต์ และโทเค็นเข้าถึงหากต้องใช้ จากนั้นแนบการเชื่อมต่อกับบอตที่ควรใช้งาน

**ผ่าน API:** สร้าง integration ด้วย `kind: "a2a"` แล้วแนบกับบอต:

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| ฟิลด์ | ความหมาย |
| --- | --- |
| `name` | ตัวอักษรพิมพ์เล็ก ตัวเลข และ `_` ขึ้นต้นด้วยตัวอักษร ไม่เกิน 40 ตัวอักษร |
| `config.url` | ที่อยู่ของเอเจนต์ (Casama จะเติม `/.well-known/agent-card.json` ให้) หรือ URL เต็มของการ์ดเอเจนต์ (ลงท้ายด้วย `.json`) |
| `secret` | ไม่บังคับ ส่งเป็น `Authorization: Bearer <secret>` เก็บไว้ในห้องนิรภัย และไม่ส่งกลับมาให้ดู |

เฉพาะเจ้าของและผู้ดูแลที่เพิ่ม integration ได้ Casama จะอ่านการ์ดเอเจนต์ทันทีเพื่อตรวจการเชื่อมต่อ

### สิ่งที่บอตได้รับ

เครื่องมือหนึ่งตัวคือ `a2a.<name>.send` ซึ่งคำอธิบายมาจากคำอธิบายและสกิลในการ์ดเอเจนต์ พร้อมอินพุตเหล่านี้:

| อินพุต | ความหมาย |
| --- | --- |
| `task` | สิ่งที่ต้องทำ พร้อมทุกอย่างที่เอเจนต์ต้องใช้ (จำเป็น) |
| `context_id` | คุยต่อจากบทสนทนาก่อนหน้ากับเอเจนต์นี้ |
| `task_id` | ตอบงานที่ขอข้อมูลเพิ่ม |

เครื่องมือจะส่งงาน แล้วตรวจทุก 1.5 วินาทีจนกว่าจะเสร็จ ต้องการข้อมูลเพิ่ม หรือครบ 10 นาที จากนั้นคืนคำตอบของเอเจนต์ (artifact หรือข้อความสถานะล่าสุด) และ `context_id` สำหรับคุยต่อ พร้อมแจ้งเมื่อเอเจนต์ต้องการข้อมูลเพิ่ม ล้มเหลว หรือปฏิเสธ

เครื่องมือนี้มี**ความเสี่ยงปานกลาง** ภายใต้ความเป็นอิสระระดับเริ่มต้น บอตอาจถามก่อนใช้ เช่น หลังจากอ่านเนื้อหาที่ไว้ใจไม่ได้ คุณเปลี่ยนระดับความเสี่ยงได้เหมือนเครื่องมือของการเชื่อมต่ออื่น ดู [ความเป็นอิสระและการอนุมัติ](/guide/autonomy)

### เชื่อมเซิร์ฟเวอร์ Casama สองเครื่อง

หากต้องการให้บอตบนเซิร์ฟเวอร์หนึ่งใช้บอตบนอีกเซิร์ฟเวอร์:

1. บนเซิร์ฟเวอร์อีกเครื่อง เผยแพร่บอตและสร้างคีย์ API ของพื้นที่ทำงาน
2. บนเครื่องของคุณ เพิ่มการเชื่อมต่อ A2A ด้วยที่อยู่ของบอตที่เผยแพร่ (`https://other.example.com/a2a/<bot id>`) และใช้คีย์เป็นโทเค็นเข้าถึง

สำหรับคนสองคนที่ไว้ใจกัน [บอตที่เชื่อมโยงกัน](/guide/bots-together#linked-bots) ง่ายกว่า คือแต่ละฝ่ายเชิญหรือตอบรับในแอป ไม่ต้องเผยแพร่หรือใช้คีย์ ลิงก์นี้ใช้ A2A เบื้องหลังเช่นกัน โดยใช้โทเค็นเฉพาะลิงก์แทนคีย์ API ของพื้นที่ทำงาน บอตที่เชื่อมโยงจึงตอบที่ที่อยู่ `/a2a/{bot id}` เดียวกัน ไม่ว่าจะเผยแพร่หรือไม่

## ขีดจำกัด

| รายการ | ขีดจำกัด |
| --- | --- |
| การรอของ `SendMessage` | 55 วินาที จากนั้น poll `GetTask` |
| ขนาดหน้าของ `ListTasks` | 100 (ค่าเริ่มต้น 50) |
| คำอธิบายในการ์ด | 500 ตัวอักษร |
| เวลารอเครื่องมือเอเจนต์ภายนอก | 10 นาที |
| คำอธิบายเครื่องมือจากการ์ด | 1,024 ตัวอักษร |
| ส่วนของข้อความ | เฉพาะข้อความตัวอักษร ทั้งขาเข้าและขาออก |

## ที่เกี่ยวข้อง

- [MCP แบบโฮสต์](/guide/mcp): อีกวิธีหนึ่งในการใช้บอตจากภายนอก ด้วยคีย์ชุดเดียวกัน
- [การเชื่อมต่อ](/guide/connections): เพิ่มและแนบการเชื่อมต่อ
- [ความเป็นอิสระและการอนุมัติ](/guide/autonomy)
- [บอตทำงานร่วมกัน](/guide/bots-together)
- [HTTP API](/develop/api)
