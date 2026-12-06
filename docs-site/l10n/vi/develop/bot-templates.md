# Định dạng mẫu bot

Mẫu bot là một tệp JSON mô tả một bot mà mọi người có thể nhập: hướng dẫn, kỹ năng, quy trình và các dịch vụ bot làm việc cùng. Mẫu không bao giờ chứa khóa, bí mật hay cuộc trò chuyện, nên chia sẻ công khai là an toàn. Tệp dùng phần mở rộng `.casama-bot.json`, và định dạng có tên `casama.bot`, phiên bản 1.

## Mẫu đến từ đâu

- **Xuất từ ứng dụng.** Trong cài đặt của bot, **Chia sẻ dưới dạng mẫu** lưu tệp hoặc sao chép liên kết chia sẻ. Bạn chọn có kèm ký ức của bot hay không.
- **Xuất từ API.** `GET /v1/bots/{id}/export` trả về mẫu cho bất kỳ bot nào bạn xem được. Thêm `?memories=true` để kèm ký ức; tùy chọn này chỉ có hiệu lực với người quản lý bot.
- **Tự viết.** Đây là JSON thuần; ví dụ đầy đủ bên dưới là điểm khởi đầu tốt.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Ví dụ đầy đủ

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Các trường

| Trường | Kiểu | Bắt buộc | Quy tắc |
| --- | --- | --- | --- |
| `format` | string | có | Luôn là `"casama.bot"` |
| `version` | integer | có | Luôn là `1` |
| `name` | string | có | 1 đến 80 ký tự |
| `description` | string | không | Tối đa 300 ký tự. Tóm tắt một dòng cho người đang duyệt mẫu. |
| `persona_md` | string | có | Hướng dẫn của bot, bằng Markdown. Tối đa 20.000 ký tự (có thể để trống). |
| `autonomy` | string | có | `ask_always`, `ask_risky` hoặc `autonomous` |
| `avatar` | string hoặc null | không | Một linh vật có sẵn, `mascot:<name>`, hoặc `null` |
| `skills` | array | không | Tối đa 30. Xem [Kỹ năng](#skills). |
| `routines` | array | không | Tối đa 20. Xem [Quy trình](#routines). |
| `connections` | array | không | Tối đa 30. Xem [Kết nối](#connections). |
| `memories` | array | không | Tối đa 200. Xem [Ký ức](#memories). |

Có thể bỏ qua các danh sách tùy chọn; thiếu danh sách nghĩa là không có.

### `autonomy`

Bot được làm bao nhiêu việc mà không cần hỏi. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

| Giá trị | Ý nghĩa |
| --- | --- |
| `ask_always` | Hỏi trước mọi hành động có tác động |
| `ask_risky` | Mặc định. Hỏi trước hành động rủi ro cao, tra cứu dữ liệu trả phí và thanh toán, và trước hành động rủi ro trung bình gửi dữ liệu ra ngoài sau khi đọc nội dung bên ngoài |
| `autonomous` | Chỉ hỏi trước hành động rủi ro cao trên máy tính cá nhân |

### `avatar`

Một trong các linh vật có sẵn: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` hoặc `mascot:wow`. Giá trị không bắt đầu bằng `mascot:` sẽ bị bỏ khi nhập, và ảnh đã tải lên không bao giờ được xuất.

### Kỹ năng

Kỹ năng riêng của bot, theo cấu trúc mở [Agent Skills](https://agentskills.io). Xem [Kỹ năng](/guide/skills).

| Trường | Kiểu | Bắt buộc | Quy tắc |
| --- | --- | --- | --- |
| `name` | string | có | Chữ thường, chữ số, `-` và `_`, bắt đầu bằng chữ cái hoặc chữ số; tối đa 63 ký tự |
| `description` | string | có | 1 đến 300 ký tự. Bot đọc phần này khi chọn kỹ năng, nên hãy nói rõ khi nào cần dùng. |
| `body_md` | string | có | Hướng dẫn của kỹ năng, tối đa 50.000 ký tự |
| `files` | array | không | Các tệp kỹ năng dùng, tối đa 60 |

Mỗi tệp:

| Trường | Kiểu | Bắt buộc | Quy tắc |
| --- | --- | --- | --- |
| `path` | string | có | Đường dẫn tương đối gồm chữ cái, chữ số, `.`, `_`, `-` và `/`, không có `..` |
| `content_base64` | string | có | Dữ liệu byte của tệp, mã hóa base64. Tối đa 1 MB mỗi tệp sau khi giải mã. |
| `executable` | boolean | không | Giữ bit thực thi (mặc định `false`) |

Tổng dung lượng các tệp của một kỹ năng tối đa 5 MB. Script trong kỹ năng chỉ chạy trên máy tính sandbox riêng của bot, không bao giờ chạy trên máy chủ Casama.

### Quy trình

Lịch lặp lại. Xem [Quy trình](/guide/routines).

| Trường | Kiểu | Bắt buộc | Quy tắc |
| --- | --- | --- | --- |
| `name` | string | có | 1 đến 120 ký tự |
| `instructions_md` | string | có | Việc cần làm mỗi lần, 1 đến 20.000 ký tự |
| `schedule_cron` | string | có | Biểu thức cron chuẩn 5 trường, chẳng hạn `0 9 * * 1` (thứ hai lúc 9:00) |

Tệp không chứa múi giờ: quy trình chạy theo múi giờ của người nhập. Điểm kết thúc (`ends_at` hoặc `max_runs`) cũng không đi kèm, nên quy trình được nhập sẽ lặp lại cho đến khi có người đặt.

Bản xuất gồm mọi quy trình có lịch cron, kể cả quy trình đang tạm dừng, trừ tin chủ động, vốn thuộc về cài đặt tin chủ động của bot. Quy trình được nhập sẽ bật sẵn.

### Kết nối

Các dịch vụ bot làm việc cùng, để người nhập biết cần kết nối những gì. Chỉ có tên: không bao giờ kèm thông tin xác thực, token hay địa chỉ.

| Trường | Kiểu | Quy tắc |
| --- | --- | --- |
| `kind` | string | Loại kết nối, chẳng hạn `mcp`, `openapi`, `composio` hoặc `a2a`. Tối đa 40 ký tự. |
| `name` | string | Tên của kết nối trong không gian làm việc xuất mẫu. Tối đa 120 ký tự. |

### Ký ức

Chỉ có khi người xuất chọn kèm theo.

| Trường | Kiểu | Quy tắc |
| --- | --- | --- |
| `kind` | string | `fact`, `episode`, `summary` hoặc `preference` |
| `content` | string | 1 đến 8.000 ký tự |

Bản xuất gồm tối đa 200 ký ức, ưu tiên ký ức đã ghim và quan trọng nhất.

## Không bao giờ có trong mẫu

Casama không bao giờ ghi những thứ sau vào mẫu, và khi nhập cũng không đọc chúng:

- khóa mô hình, bí mật, token OAuth hay bất kỳ thông tin xác thực nào khác
- lựa chọn mô hình (người nhập tự chọn khóa và mô hình)
- các cuộc trò chuyện và lịch sử trò chuyện
- tệp từ máy tính của bot
- ảnh đại diện đã tải lên
- kỹ năng dùng chung cho cả không gian làm việc, kỹ năng đã tắt, và quy trình không chạy theo lịch lặp lại (webhook, một lần và các trình kích hoạt khác)

## Nhập mẫu

Trong ứng dụng, mở **Bot → Nhập bot** và chọn tệp, hoặc mở liên kết chia sẻ (`https://<your app>/import/<token>`). Casama hiển thị trước hướng dẫn, kỹ năng, quy trình, kết nối và số ký ức, rồi bạn chọn khóa mô hình và mô hình, cùng việc có mang theo quy trình và ký ức hay không.

Từ API, `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Trường | Bắt buộc | Ý nghĩa |
| --- | --- | --- |
| `org_id` | có | Không gian làm việc để tạo bot |
| `template` | có | Nội dung tệp mẫu |
| `credential_id` | có | Một khóa mô hình từ không gian làm việc đó |
| `model` | có | Id mô hình bot dùng trên khóa đó |

Trên Casama Cloud, và trên bất kỳ máy chủ nào bật thanh toán cùng nguồn mô hình riêng của Casama, bot mới sẽ dùng mô hình đám mây và tín dụng của máy chủ thay thế: `credential_id` và `model` vẫn bắt buộc nhưng bị thay. | `include_routines` | không | Tạo các quy trình (mặc định `true`) | | `include_memories` | không | Thêm các ký ức (mặc định `true`) |

API trả về `201 Created`:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

Việc nhập sẽ làm những gì:

- **Kiểm tra trước.** Tệp phải khớp schema ở trên (`validation_failed` liệt kê chỗ sai), tệp của mọi kỹ năng được kiểm tra theo giới hạn, và lịch cron của mọi quy trình được xác thực. Có vấn đề thì việc nhập dừng lại mà không tạo gì cả (`skill_too_large`, `skill_bad_path` hoặc `invalid_cron`).
- **Tạo bot mới** do bạn sở hữu, với tên, hướng dẫn, mức tự chủ và linh vật của mẫu, cùng khóa và mô hình bạn đã chọn. Bot được tính vào giới hạn bot của gói khi bật thanh toán.
- **Thêm các kỹ năng** cùng tệp và bit thực thi của chúng.
- **Thêm các quy trình** (nếu `include_routines`) theo múi giờ trong hồ sơ của bạn, hoặc UTC nếu bạn chưa đặt.
- **Thêm các ký ức** (nếu `include_memories`).
- **Không kết nối gì cả.** `connections_to_add` liệt kê các dịch vụ bạn cần tự kết nối; xem [Kết nối](/guide/connections).

Nhập luôn tạo bot mới; không bao giờ thay đổi bot hiện có. Lỗi thường gặp: `forbidden` (bạn không được tạo bot trong không gian làm việc đó), `credential_not_found` (khóa không nằm trong không gian làm việc đó) và giới hạn bot của gói.

## Chuyển đổi agent từ OpenClaw hoặc Hermes Agent

`POST /v1/agent-imports` đọc thư mục OpenClaw hoặc Hermes Agent và trả về một mẫu `casama.bot` để bạn xem lại. Chưa có gì được tạo. Gửi thư mục dưới dạng ZIP hoặc danh sách tệp, tối đa 50 MB và 3.000 tệp:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Trường phản hồi | Ý nghĩa |
| --- | --- |
| `id` | Lượt nhập, dùng để sao chép các tệp còn lại sau này |
| `kind` | `openclaw` hoặc `hermes` |
| `template` | Một mẫu `casama.bot`, sẵn sàng cho `POST /v1/bots/import` |
| `sources` | Nguồn gốc của từng kỹ năng, quy trình và ký ức, theo cùng thứ tự với mẫu |
| `leftovers` | Các tệp không ánh xạ vào đâu, kèm kích thước |
| `skipped` | Các tệp không bao giờ được đọc (khóa, cài đặt, phiên, log), kèm lý do |
| `notes` | Những gì bị bỏ ra hoặc cắt bớt, chẳng hạn tác vụ đang tạm dừng hoặc hình mẫu dài quá 20.000 ký tự |

Bỏ những gì bạn không muốn khỏi `template`, rồi gửi tới `POST /v1/bots/import` như trên. Để sao chép các tệp còn lại vào `~/imported/openclaw/` hoặc `~/imported/hermes/` trên máy tính của bot mới, gọi `POST /v1/agent-imports/{id}/files` với `{"bot_id": "..."}` (dành cho người quản lý bot). API trả về `409` khi bot chưa có máy tính. Tệp tải lên được giữ một ngày. Xem [Nhập agent](/guide/sharing#import-an-agent) để biết mỗi loại được ánh xạ thành gì.

## Chuyển đổi thiết lập dán từ Grok Bot, Muse, Dots, Duet, Hark hoặc Instinct

`GET /v1/bot-imports/paste/prompt?source=grok_bot` trả về `{prompt, version}`: prompt để gửi cho bot cũ để nó tự mô tả thiết lập của mình. `source` là `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` hoặc `other`. Gửi câu trả lời của bot đó tới `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

API trả về cùng các trường như khi nhập agent, với `kind` đặt theo nguồn, không có `leftovers` và không có tệp `skipped`. Không có gì được lưu, và `id` chỉ là giá trị giữ chỗ. Văn bản tối đa 100.000 ký tự được đọc mà không gọi mô hình. Các dòng trông giống khóa bị gỡ trước, và văn bản không theo định dạng sẽ trở thành `persona_md` của mẫu. API trả về `400 import_empty` khi không có gì để nhập. Xem [Dán thiết lập của bot](/guide/sharing#paste-a-bot-s-setup) để biết định dạng.

## Liên kết chia sẻ

`POST /v1/bots/{id}/share` (dành cho người quản lý bot) lưu một bản chụp của mẫu và trả về liên kết:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` từ 1 đến 365 (mặc định 30), hoặc `null` cho liên kết không hết hạn. Bất kỳ ai đã đăng nhập vào cùng máy chủ Casama, ở bất kỳ không gian làm việc nào, đều có thể mở liên kết để xem trước và nhập bản chụp; `GET /v1/bot-shares/{token}` trả về bản chụp đó. Bản chụp không đổi khi bạn sửa bot sau này: hãy chia sẻ lại để có bản mới.

## Giới hạn

| Hạng mục | Giới hạn |
| --- | --- |
| Tên | 80 ký tự |
| Mô tả | 300 ký tự |
| Hướng dẫn (`persona_md`) | 20.000 ký tự |
| Kỹ năng | 30 mỗi mẫu |
| Nội dung kỹ năng | 50.000 ký tự |
| Số tệp mỗi kỹ năng | 60 |
| Kích thước tệp | 1 MB mỗi tệp, 5 MB mỗi kỹ năng |
| Quy trình | 20 mỗi mẫu |
| Kết nối | 30 mỗi mẫu |
| Ký ức | 200 mỗi mẫu, mỗi ký ức 8.000 ký tự |
| Thời hạn liên kết chia sẻ | 1 đến 365 ngày, hoặc không bao giờ hết hạn |

## Liên quan

- [Bot](/guide/bots)
- [Kỹ năng](/guide/skills)
- [Quy trình](/guide/routines)
- [Chia sẻ](/guide/sharing)
- [Quy trình và kỹ năng dưới dạng tệp](/develop/workspace-files): quy trình và kỹ năng của không gian làm việc dưới dạng tệp Markdown
