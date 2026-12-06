# Agent-to-Agent (A2A)

[A2A](https://a2a-protocol.org) là giao thức mở để các AI agent giao việc cho nhau. Casama hỗ trợ cả hai chiều:

- **Xuất bản bot** để agent bên ngoài (trợ lý của công ty khác, framework agent của riêng bạn, một script) có thể giao việc cho bot.
- **Gọi agent bên ngoài** từ bot, như một công cụ bot dùng giống mọi công cụ khác.

Casama triển khai A2A phiên bản 1.0 qua binding JSON-RPC: agent card tại `/.well-known/agent-card.json`, các phương thức `SendMessage`, `GetTask`, `CancelTask` và `ListTasks`, cùng tin nhắn văn bản. Streaming và thông báo đẩy chưa được hỗ trợ; agent card có ghi rõ điều này.

## Xuất bản bot

Tính năng xuất bản tắt cho đến khi bạn bật, gồm hai bước:

1. **Bật A2A cho không gian làm việc.** Chủ sở hữu hoặc quản trị viên bật **Agent-to-Agent (A2A)** trong cài đặt không gian làm việc, hoặc đặt `a2a_enabled` bằng `PATCH /v1/orgs/{id}/settings`. Tắt đi sau này sẽ hủy xuất bản mọi bot.
2. **Xuất bản bot.** Người quản lý bot bật **Xuất bản dưới dạng A2A agent** trong cài đặt của bot, hoặc gọi API:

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

   Xuất bản khi công tắc của không gian làm việc đang tắt sẽ trả về 409 `a2a_off`. `GET /v1/bots/{id}/a2a` đọc cùng trạng thái đó. Việc xuất bản và hủy xuất bản đều được ghi vào nhật ký kiểm tra.

### Tạo khóa API cho không gian làm việc

Bên gọi xác thực bằng **khóa API của không gian làm việc**, cũng là loại khóa `ksk_...` mà [endpoint MCP được lưu trữ](/guide/mcp) dùng. Chủ sở hữu hoặc quản trị viên tạo khóa trong cài đặt không gian làm việc, mục **Kết nối ứng dụng AI**, hoặc bằng API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

Giá trị `key` trong phản hồi chỉ hiện một lần. Thu hồi khóa bằng `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Một khóa **hành động với tư cách người đã tạo ra nó**, và chỉ trong không gian làm việc đó. Vì vậy, tác vụ gửi bằng khóa sẽ chạy như tin nhắn từ người đó: vẫn theo các phê duyệt, ngân sách và quy tắc hành động thường lệ của bot, được ghi vào nhật ký kiểm tra, và chỉ trên những bot mà người đó được dùng. Khóa ngừng hoạt động khi người đó rời không gian làm việc.

::: tip
Hãy tạo khóa từ tài khoản có quyền truy cập vừa đúng với phạm vi bên gọi cần, và cấp cho mỗi bên gọi một khóa riêng để bạn có thể thu hồi một khóa mà không ảnh hưởng các khóa khác.
:::

### Agent card

Card của bot đã xuất bản là công khai (không chứa gì bí mật), nên mọi client A2A đều có thể tìm thấy:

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

Phần mô tả là đoạn đầu của hướng dẫn của bot (tối đa 500 ký tự), nên hãy viết những dòng đầu của hướng dẫn với người đọc bên ngoài trong đầu. Bot chưa xuất bản sẽ trả về 404.

## Giao tác vụ cho bot

Mỗi lệnh gọi là một `POST` JSON-RPC 2.0 tới `/a2a/{bot id}` với khóa làm bearer token. Header `A2A-Version` là tùy chọn; nếu gửi thì giá trị phải là `1` hoặc `1.x`.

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

- Tin nhắn cần có `role: "ROLE_USER"` và ít nhất một phần có `text`. Các phần văn bản được nối lại; các loại phần khác bị bỏ qua.
- Tác vụ trở thành một lượt chạy trong cuộc trò chuyện với bot, do người sở hữu khóa tạo, nên nó hiện trong ứng dụng như mọi cuộc trò chuyện khác.
- **Mặc định là chờ.** Lệnh gọi chờ tối đa 55 giây để bot làm xong hoặc cần phê duyệt. Nếu bot vẫn đang làm, bạn nhận tác vụ ở trạng thái hiện tại; hãy gọi `GetTask` định kỳ để kiểm tra. Truyền `"configuration": {"returnImmediately": true}` trong `params` để nhận lại tác vụ ngay lập tức.
- **Tin nhắn tiếp theo.** Gửi `contextId` của một tác vụ (phải là UUID) trong tin nhắn kế tiếp để tiếp tục cùng cuộc trò chuyện, nhờ vậy bot nhớ những gì hai bên đã bàn. Hoặc gửi `taskId` để tiếp tục cuộc trò chuyện của tác vụ đó.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Kết quả là tác vụ. Câu trả lời đến dưới dạng artifact tên `answer` và dưới dạng tin nhắn trạng thái cuối cùng, khi trạng thái là `TASK_STATE_COMPLETED`.

| Trạng thái lượt chạy Casama | Trạng thái tác vụ |
| --- | --- |
| Đang xếp hàng | `TASK_STATE_SUBMITTED` |
| Đang chạy, đang chờ phê duyệt, đang chờ người tiếp quản | `TASK_STATE_WORKING` |
| Đã hoàn tất | `TASK_STATE_COMPLETED` |
| Thất bại | `TASK_STATE_FAILED` |
| Đã hủy | `TASK_STATE_CANCELED` |

Trong khi bot chờ chủ sở hữu phê duyệt một bước, trạng thái vẫn là `TASK_STATE_WORKING` với tin nhắn trạng thái "Waiting for the bot's owner to approve a step." Việc phê duyệt diễn ra trong Casama, không qua A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Hủy lượt chạy và trả về tác vụ ở trạng thái `TASK_STATE_CANCELED`. Tác vụ đã kết thúc sẽ trả về lỗi `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Trả về `{"tasks": [...], "nextPageToken": ""}`: các tác vụ mà người sở hữu khóa đã gửi cho bot này, mới nhất trước, có thể lọc chỉ những tác vụ thuộc một `contextId`. `pageSize` từ 1 đến 100 (mặc định 50). Không có trang tiếp theo.

### Lỗi

Lỗi được trả về dưới dạng lỗi JSON-RPC:

| Mã | Mã trạng thái HTTP | Ý nghĩa |
| --- | --- | --- |
| `-32600` | 404 | Không có bot đã xuất bản nào với id đó |
| `-32600` | 401 | Thiếu khóa, khóa đã bị thu hồi hoặc sai, hoặc khóa của không gian làm việc khác |
| `-32600` | 403 | Người sở hữu khóa không được dùng bot này |
| `-32600` | 200 | Không phải yêu cầu JSON-RPC hợp lệ |
| `-32700` | 200 | Nội dung không phải JSON |
| `-32601` | 200 | Phương thức không xác định |
| `-32602` | 200 | Tham số sai, chẳng hạn tin nhắn thiếu `ROLE_USER` hoặc văn bản |
| `-32001` | 200 | Không tìm thấy tác vụ (hoặc không phải của bạn) |
| `-32002` | 200 | Tác vụ đã kết thúc và không thể hủy |
| `-32009` | 200 | `A2A-Version` không được hỗ trợ |
| `-32603` | 200 | Có lỗi trên máy chủ |

## Gọi agent bên ngoài từ bot

Bất kỳ agent nào xuất bản agent card A2A 1.0 với giao diện JSON-RPC đều có thể trở thành công cụ cho bot của bạn, kể cả bot trên một máy chủ Casama khác.

**Trong ứng dụng:** thêm một kết nối loại **AI agent (A2A)**, nhập địa chỉ của agent hoặc URL agent card của nó, cùng access token nếu cần. Sau đó gắn kết nối vào những bot sẽ dùng nó.

**Bằng API:** tạo một kết nối với `kind: "a2a"`, rồi gắn vào bot:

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

| Trường | Ý nghĩa |
| --- | --- |
| `name` | Chữ thường, chữ số và `_`, bắt đầu bằng chữ cái, tối đa 40 ký tự |
| `config.url` | Địa chỉ của agent (Casama thêm `/.well-known/agent-card.json`) hoặc URL đầy đủ của agent card (kết thúc bằng `.json`) |
| `secret` | Tùy chọn. Gửi dưới dạng `Authorization: Bearer <secret>`. Được lưu trong kho bí mật, không bao giờ trả về. |

Chỉ chủ sở hữu và quản trị viên mới thêm được kết nối. Casama đọc agent card ngay để kiểm tra kết nối.

### Bot nhận được gì

Một công cụ, `a2a.<name>.send`, được mô tả theo phần mô tả và kỹ năng trong agent card, với các đầu vào sau:

| Đầu vào | Ý nghĩa |
| --- | --- |
| `task` | Việc cần làm, kèm mọi thứ agent cần (bắt buộc) |
| `context_id` | Tiếp tục một cuộc trò chuyện trước đó với agent này |
| `task_id` | Trả lời một tác vụ đã yêu cầu thêm thông tin |

Công cụ gửi tác vụ, rồi cứ 1,5 giây kiểm tra một lần cho đến khi tác vụ xong, cần thêm thông tin, hoặc hết 10 phút. Công cụ trả về câu trả lời của agent (các artifact, hoặc tin nhắn trạng thái cuối cùng) và `context_id` để hỏi tiếp, đồng thời cho biết khi agent cần thêm thông tin, thất bại hoặc từ chối.

Công cụ này có **rủi ro trung bình**, nên với mức tự chủ mặc định, bot có thể hỏi trước khi dùng, ví dụ sau khi đã đọc nội dung không đáng tin cậy. Bạn có thể đổi mức rủi ro như với công cụ của bất kỳ kết nối nào. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

### Kết nối hai máy chủ Casama

Để bot trên một máy chủ dùng được bot trên máy chủ khác:

1. Trên máy chủ kia, xuất bản bot và tạo khóa API cho không gian làm việc.
2. Trên máy chủ của bạn, thêm một kết nối A2A với địa chỉ của bot đã xuất bản (`https://other.example.com/a2a/<bot id>`) và dùng khóa làm access token.

Với hai người tin tưởng nhau, [bot liên kết](/guide/bots-together#linked-bots) đơn giản hơn: mỗi bên mời hoặc chấp nhận trong ứng dụng, không cần xuất bản hay khóa. Liên kết bên dưới cũng dùng A2A, với token riêng cho từng liên kết thay vì khóa API của không gian làm việc, nên bot liên kết trả lời trên cùng địa chỉ `/a2a/{bot id}` dù có xuất bản hay không.

## Giới hạn

| Hạng mục | Giới hạn |
| --- | --- |
| Thời gian chờ của `SendMessage` | 55 giây, sau đó gọi `GetTask` để kiểm tra |
| Kích thước trang của `ListTasks` | 100 (mặc định 50) |
| Mô tả trong card | 500 ký tự |
| Thời gian chờ của công cụ agent bên ngoài | 10 phút |
| Mô tả công cụ lấy từ card | 1.024 ký tự |
| Các phần của tin nhắn | Chỉ văn bản, cả vào lẫn ra |

## Liên quan

- [MCP được lưu trữ](/guide/mcp): cách khác để dùng bot từ bên ngoài, với cùng loại khóa
- [Kết nối](/guide/connections): thêm và gắn kết nối
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Bot làm việc cùng nhau](/guide/bots-together)
- [HTTP API](/develop/api)
