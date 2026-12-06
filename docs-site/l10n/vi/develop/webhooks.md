# Webhook

Webhook cho phép các dịch vụ khác khởi động công việc trong Casama. Loại chính là **webhook quy trình**: một quy trình được kích hoạt bằng yêu cầu HTTP thay vì theo lịch. GitHub có thể gọi nó khi có push hoặc issue mới, hoặc hệ thống của riêng bạn có thể gọi khi có sự việc xảy ra, và bot nhận nội dung yêu cầu làm ngữ cảnh.

Trang này nói về webhook gửi **vào** Casama. Mỗi webhook đều được kiểm tra bằng chữ ký HMAC, nên chỉ bên gửi biết bí mật mới kích hoạt được.

## Webhook quy trình

Có hai loại:

| Trình kích hoạt | URL | Header chữ ký |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (do GitHub gửi) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (bạn tự tính) |

Cả hai dùng cùng một chữ ký: `sha256=` theo sau là HMAC-SHA256 dạng hex của nội dung yêu cầu thô, với khóa là bí mật của quy trình.

### Tạo webhook

Trong ứng dụng, tạo quy trình và chọn trình kích hoạt webhook hoặc GitHub (xem [Quy trình](/guide/routines)). Hoặc dùng API:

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

Phản hồi là quy trình, cộng thêm hai trường **chỉ hiện đúng lần này**:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Hãy lưu bí mật ở nơi an toàn. Casama giữ nó trong kho bí mật và không bao giờ hiển thị lại. Nếu bạn làm mất, hãy tạo quy trình mới.

Với quy trình GitHub, đặt `"trigger": "github"` và tùy chọn `"events"`: tên các sự kiện GitHub được chấp nhận, như `["push", "issues"]` (tối đa 20). Không có `events`, mọi sự kiện đều khởi động một lượt chạy.

Quy trình webhook cũng có thể tự kết thúc. Thêm `ends_at` (thời điểm kèm độ lệch múi giờ) để tắt hẳn vào thời điểm đó, hoặc `max_runs` (1 đến 10.000) để tắt sau chừng ấy lượt chạy. Thay đổi hoặc gỡ một trong hai sau này bằng `PATCH /v1/routines/{id}`, trong đó `null` là gỡ bỏ. Các lượt chạy bạn khởi động bằng tay với **Chạy ngay** không tính vào `max_runs`.

::: tip Phía sau proxy
`webhook_url` được dựng từ địa chỉ mà yêu cầu của bạn tới. Nếu API nằm sau proxy, hãy kiểm tra URL dùng địa chỉ công khai của bạn trước khi đưa ra ngoài.
:::

### GitHub

Trong repo (hoặc tổ chức), mở **Settings → Webhooks → Add webhook** và điền:

| Trường | Giá trị |
| --- | --- |
| Payload URL | `webhook_url` của quy trình |
| Content type | `application/json` |
| Secret | `webhook_secret` của quy trình |
| Events | Những sự kiện bạn đã liệt kê trong `events`, hoặc những sự kiện bạn muốn |

GitHub ký mỗi lần gửi bằng `X-Hub-Signature-256` và ghi tên sự kiện trong `X-GitHub-Event`. Casama kiểm tra cả hai.

### Dịch vụ của riêng bạn

Gửi một `POST` với nội dung bất kỳ (thường là JSON) và chữ ký trong `X-Casama-Signature`. Bạn cũng có thể ghi tên sự kiện trong `X-Casama-Event`: bot sẽ thấy nó, và nếu quy trình có `events`, chỉ những tên sự kiện đó mới khởi động lượt chạy.

**Shell (OpenSSL):**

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

Hãy ký đúng các byte bạn gửi. Nếu bạn serialize JSON hai lần, hoặc một thư viện định dạng lại nó, chữ ký sẽ không khớp.

### Điều gì xảy ra

1. Casama trả lời **202** `{"accepted": true}` ngay lập tức, trước khi kiểm tra bất cứ điều gì. Casama trả lời y hệt với chữ ký sai hay quy trình không tồn tại, để không ai dò được quy trình nào đang tồn tại.
2. Worker kiểm tra chữ ký bằng phép so sánh thời gian hằng định. Yêu cầu bị bỏ qua lặng lẽ nếu chữ ký sai, quy trình đang tắt, đã quá `ends_at` hoặc có trình kích hoạt khác, hoặc sự kiện không thuộc loại quy trình chấp nhận.
3. Nếu không, bot bắt đầu một lượt chạy. Bot thấy hướng dẫn của quy trình, rồi đến sự kiện: một dòng `Event: <name>` (từ `X-GitHub-Event` hoặc `X-Casama-Event`) và nội dung, tối đa 50.000 ký tự đầu tiên. Nội dung được đánh dấu là nội dung bên ngoài không đáng tin cậy, nên bot coi nó là dữ liệu, không phải hướng dẫn từ bạn.
4. Như mọi lượt chạy quy trình, nó diễn ra trong cuộc trò chuyện của quy trình: mặc định là cuộc trò chuyện gần nhất giữa người tạo quy trình và bot, hoặc một cuộc trò chuyện mới đặt theo tên quy trình.

Vì yêu cầu sai cũng nhận 202, hãy thử webhook mới bằng cách kiểm tra xem có lượt chạy xuất hiện trong cuộc trò chuyện của bot hay không. Nếu không thấy gì, hãy kiểm tra bí mật và việc bạn đã ký nội dung thô.

### Thử lại và trùng lặp

Casama không loại bỏ các lần gửi trùng: mỗi yêu cầu có chữ ký hợp lệ đều khởi động lượt chạy riêng. Mã 202 báo cho GitHub và hầu hết bên gửi rằng lần gửi đã thành công, nên họ sẽ không thử lại. Nếu bên gửi của bạn thử lại khi gặp lỗi mạng, hãy chuẩn bị cho việc thỉnh thoảng có lượt chạy thứ hai, hoặc viết hướng dẫn sao cho lặp lại vẫn an toàn (ví dụ "bỏ qua các đơn hàng bạn đã xác nhận").

Casama chỉ trả lời khác 202 khi:

| Trạng thái | Khi nào | Cần làm gì |
| --- | --- | --- |
| 413 | Nội dung lớn hơn 1 MB | Gửi ít hơn: một id và một liên kết thay vì cả object |
| 429 | Quá nhiều yêu cầu từ một địa chỉ trong một phút | Chờ số giây trong `Retry-After`, rồi thử lại |

## Webhook đồng bộ Git

[Đồng bộ Git](/develop/workspace-files#git-sync) giữ quy trình và kỹ năng của không gian làm việc trong một repo GitHub. Casama vẫn kiểm tra repo mỗi 10 phút; webhook push giúp Casama nhận thay đổi trong vòng một phút.

Khi quản trị viên thiết lập đồng bộ Git lần đầu, Casama hiển thị URL và bí mật của webhook, một lần duy nhất:

| Trường | Giá trị |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | Bí mật hiển thị khi thiết lập |
| Events | Chỉ sự kiện push |

Khác với webhook quy trình, webhook này trả lời ngay: **202** `{"ok": true}` khi chữ ký `X-Hub-Signature-256` khớp, và **401** `bad_signature` khi không khớp (hoặc đồng bộ Git chưa được thiết lập hay đang tắt). Nhật ký gửi của GitHub sẽ cho biết trường hợp nào.

## Các webhook gửi đến khác

Một số tính năng nhận webhook từ nhà cung cấp bạn kết nối. Casama hiển thị URL khi bạn thiết lập tính năng, và kiểm tra chữ ký riêng của từng nhà cung cấp:

| Tính năng | URL | Kiểm tra bằng |
| --- | --- | --- |
| [Ứng dụng chat](/guide/chat-apps) | `/hooks/channels/<channel id>` | Chữ ký riêng của nhà cung cấp (mỗi adapter xác minh theo cơ chế của nền tảng đó) |
| [Slack](/guide/chat-apps), với ứng dụng Slack riêng của máy chủ | `/hooks/slack/events` và `/hooks/slack/interact` | Signing secret của ứng dụng Slack (`SLACK_SIGNING_SECRET`) |
| [Thanh toán](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, với signing secret của webhook Stripe bạn đã tạo |

Dán các URL này vào cài đặt của nhà cung cấp như hướng dẫn của tính năng mô tả. Bạn không tự gọi chúng.

## Giới hạn

| Hạng mục | Giới hạn |
| --- | --- |
| Kích thước nội dung | 1 MB (413 nếu vượt) |
| Phần nội dung bot thấy | 50.000 ký tự đầu tiên |
| Yêu cầu | Mặc định 120 yêu cầu mỗi phút cho mỗi địa chỉ IP gửi, dùng chung cho mọi URL `/hooks/` |
| Số `events` GitHub mỗi quy trình | 20 |

## Liên quan

- [Quy trình](/guide/routines): lịch, trình kích hoạt và nơi nhận kết quả
- [Quy trình và kỹ năng dưới dạng tệp](/develop/workspace-files): thiết lập đồng bộ Git
- [HTTP API](/develop/api): tạo quy trình bằng mã
- [Mức tự chủ và phê duyệt](/guide/autonomy): lượt chạy khởi động từ webhook được tự làm những gì
