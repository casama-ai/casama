# Quy trình và kỹ năng dưới dạng tệp

Mọi quy trình và kỹ năng trong không gian làm việc đều có thể tồn tại dưới dạng tệp Markdown. Xuất chúng ra một thư mục, sửa bằng trình soạn thảo bất kỳ, xem lại thay đổi trong pull request, rồi nhập trở lại. Hoặc kết nối một repo GitHub và để Casama đồng bộ cả hai phía.

Xuất, nhập và đồng bộ Git dành cho chủ sở hữu và quản trị viên không gian làm việc, vì các tệp bao trùm mọi bot trong không gian làm việc.

## Cấu trúc thư mục

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

Thư mục bot được đặt theo tên bot (chữ thường, nối bằng dấu gạch ngang). `workspace/` được dành riêng cho các kỹ năng dùng chung trong cả không gian làm việc.

### casama.json

Tệp chỉ mục gắn thư mục với bot:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

Khi nhập, thư mục khớp với bot theo `id` trong `casama.json`. Nếu không khớp ở đó (hoặc không có `casama.json`), Casama so tên thư mục với tên bot. Đổi tên bot trong ứng dụng không làm hỏng liên kết, miễn là `casama.json` vẫn giữ id của bot.

### Tệp quy trình

`<bot>/routines/<name>.md`: front matter nằm giữa các dòng `---`, sau đó là hướng dẫn.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Trường | Bắt buộc | Ý nghĩa |
| --- | --- | --- |
| `id` | không | Id của quy trình. Casama ghi id khi xuất; bỏ trống với quy trình mới. |
| `name` | có | Tối đa 120 ký tự |
| `schedule` | với trình kích hoạt `schedule` | Biểu thức cron 5 trường; `null` với các trình kích hoạt khác |
| `run_at` | với trình kích hoạt `once` | Thời điểm quy trình một lần chạy, như `2027-01-15T09:00:00.000Z`. Xem [Quy trình chạy một lần](#one-time-routines). |
| `timezone` | không | Múi giờ IANA, như `America/Chicago`. Mặc định là `UTC`. |
| `trigger` | không | `schedule` (mặc định), `once`, `webhook`, `github`, `calendar_event`, `message` hoặc `device` |
| `calendar`, `message`, `device` | với các trình kích hoạt đó | Cài đặt của trình kích hoạt. Xem [Trình kích hoạt theo sự kiện](#event-triggers). |
| `enabled` | không | `true` (mặc định) hoặc `false` |
| `notify` | không | Có thông báo cho bạn khi quy trình chạy hay không: `true` (mặc định) hoặc `false` |
| `ends_at` | không | Thời điểm quy trình tự tắt, hoặc `null` nếu không bao giờ. Không dùng cho `once`. |
| `max_runs` | không | Số lượt chạy còn lại trước khi quy trình tự tắt (1 đến 10.000), hoặc `null` nếu không giới hạn. Không dùng cho `once`. |

Phần nội dung sau front matter là hướng dẫn: bắt buộc, tối đa 20.000 ký tự.

#### Quy trình chạy một lần

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

Khi xuất, lượt chạy đang chờ được ghi thành `run_at`, và là `null` khi quy trình đã chạy. Khi nhập, `run_at` sẽ dời lượt chạy; thiếu `run_at` (hoặc `null`) thì giữ nguyên lượt chạy đang chờ của quy trình, nên sửa hướng dẫn không làm hủy nó. Bật một quy trình chạy một lần cần `run_at` ở tương lai. Đổi `trigger` giữa `schedule` và `once` sẽ chuyển quy trình giữa lặp lại và chạy một lần, như trong ứng dụng.

#### Trình kích hoạt theo sự kiện

Quy trình lịch hẹn, tin nhắn và thiết bị giữ cài đặt dưới một khóa đặt theo tên trình kích hoạt: `calendar` cho `calendar_event`, `message` và `device`. Khi xuất, chúng được ghi thành một dòng JSON (cũng là YAML hợp lệ); các trường giống với [trường `calendar`, `message` và `device`](/develop/api) của API:

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

Khi viết tay, một map thụt lề cũng dùng được:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

Khi nhập, chúng được kiểm tra như API: quy trình tin nhắn cần ít nhất một bộ lọc, đến và rời đi cần `place`, quy trình thông báo cần `app`, quy trình tệp cần `folder`, và `integration_id` của quy trình lịch hẹn phải là một lịch đã kết nối trong không gian làm việc này (nên quy trình lịch hẹn từ không gian làm việc khác cần đổi id trước). Đồng bộ Git không tạo được quy trình thiết bị, vì chúng theo điện thoại hoặc máy tính của một người: hãy nhập chúng từ ứng dụng hoặc CLI.

#### Khi quy trình kết thúc

`ends_at` và `max_runs` hoạt động như **Khi kết thúc** trong ứng dụng và `PATCH /v1/routines/{id}`:

- Khi xuất, cả hai được ghi cho mọi quy trình trừ `once`, là `null` khi không có điểm kết thúc.
- Khi nhập, `null` gỡ điểm kết thúc và khóa bị thiếu thì giữ nguyên (tệp có trước khi có tính năng kết thúc không mang các khóa này).
- `max_runs` đã thay đổi được tính từ lúc nhập, nên `max_runs: 3` nghĩa là thêm ba lượt chạy nữa. Giá trị không đổi thì tiếp tục đếm.
- Không thể bật quy trình (`enabled: true`) khi đã quá `ends_at` hoặc đã chạy đủ `max_runs` lần. Tệp được báo trong `errors` và quy trình vẫn tắt cho đến khi tệp dời điểm kết thúc, tăng số lượt chạy hoặc gỡ bỏ chúng. Quy trình đang tạm dừng có thể giữ `ends_at` đã qua, nên bản xuất của các quy trình đã kết thúc vẫn nhập lại được y nguyên.

::: warning Trình kích hoạt webhook và GitHub
Tệp không thể tạo quy trình webhook hoặc GitHub, hay chuyển một quy trình sang các loại này, vì chúng cần một bí mật mà chỉ ứng dụng mới hiển thị. Hãy tạo chúng trong ứng dụng hoặc qua API (xem [Webhook](/develop/webhooks)); sau đó, tệp của chúng có thể cập nhật tên, hướng dẫn và các trường khác như mọi quy trình.
:::

::: tip Đổi trình kích hoạt
Tệp có thể chuyển quy trình giữa `schedule` và `once`. Quy trình lịch hẹn, tin nhắn, thiết bị, webhook và GitHub giữ nguyên loại trình kích hoạt (cài đặt của chúng có thể thay đổi); để đổi loại, hãy tạo quy trình mới.
:::

### Tệp kỹ năng

`<bot>/skills/<name>/SKILL.md` cho kỹ năng của một bot, hoặc `workspace/skills/<name>/SKILL.md` cho kỹ năng mà mọi bot trong không gian làm việc đều có. Đây là một `SKILL.md` [Agent Skills](https://agentskills.io) bình thường, cộng thêm `id` và `enabled` của Casama:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Trường | Bắt buộc | Ý nghĩa |
| --- | --- | --- |
| `name` | có | Chữ thường, chữ số, `-` và `_`, tối đa 63 ký tự. Phải khớp với tên thư mục. |
| `description` | có | Khi nào dùng kỹ năng. Casama giữ 300 ký tự đầu. |
| `id` | không | Được ghi khi xuất |
| `enabled` | không | `true` (mặc định) hoặc `false` |

Phần nội dung là hướng dẫn của kỹ năng (tối đa 50.000 ký tự). Mọi tệp khác trong thư mục kỹ năng đều đi kèm, nên bot tìm thấy chúng trên máy tính của mình. Tệp nhập theo cách này không được đánh dấu là có quyền thực thi, nên hãy chạy script bằng trình thông dịch của nó (`bash scripts/check.sh`, `python3 tool.py`). Xem [Kỹ năng](/guide/skills).

### Những gì bị bỏ ra

Khi xuất, các kỹ năng do [plugin](/develop/plugins) cài sẽ bị bỏ qua (hãy thay đổi plugin), cũng như các quy trình tin chủ động mà Casama quản lý giúp bạn. Bot đã lưu trữ không được xuất.

Tệp quy trình không mang số lượt đã chạy của quy trình (đã chạy bao nhiêu lần so với `max_runs`), bí mật của webhook hay danh sách sự kiện của quy trình GitHub; những thứ đó được giữ nguyên.

## Xuất

**Trong ứng dụng:** Cài đặt không gian làm việc → **Quy trình và kỹ năng dưới dạng tệp** → **Xuất thành tệp** lưu một tệp ZIP.

**Bằng CLI:**

```sh
casama files export ./casama-files --org acme
```

**Bằng API:** `POST /v1/orgs/{id}/files/export` trả về cùng các tệp đó, vừa gộp thành một tệp ZIP vừa từng tệp riêng, mã hóa base64:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## Nhập

**Trong ứng dụng:** Cài đặt không gian làm việc → **Quy trình và kỹ năng dưới dạng tệp** → **Nhập tệp**, chọn một tệp ZIP, xem lại bản xem trước (mới, đã thay đổi và không đổi), rồi nhấn **Áp dụng**.

**Bằng CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

CLI bỏ qua các tệp và thư mục có tên bắt đầu bằng `.`, như `.git`.

**Bằng API:** `POST /v1/orgs/{id}/files/import` nhận một tệp ZIP hoặc một danh sách tệp:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Trường | Ý nghĩa |
| --- | --- |
| `zip_base64` | Tệp ZIP của thư mục, mã hóa base64. Tệp ZIP có mọi tệp nằm trong một thư mục cấp cao nhất chứa `casama.json` cũng dùng được. |
| `files` | Thay cho tệp ZIP: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true` để xem điều gì sẽ thay đổi mà không thay đổi gì cả |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### Việc nhập quyết định thế nào

- **Khớp.** Quy trình khớp theo `id`, nếu không thì theo bot và tên. Kỹ năng khớp theo bot và tên.
- **Thay đổi.** Tệp đã thay đổi sẽ cập nhật quy trình hoặc kỹ năng tương ứng; tệp mới sẽ tạo mới. Đổi lịch hoặc múi giờ sẽ dời lượt chạy kế tiếp.
- **Không có gì bị xóa.** Gỡ tệp rồi nhập vẫn giữ nguyên quy trình hoặc kỹ năng. Hãy xóa trong ứng dụng. (Đồng bộ Git thì khác; xem bên dưới.)
- **Tệp lỗi bị bỏ qua.** Mọi tệp đều được kiểm tra: front matter, cron, múi giờ, tên, cài đặt trình kích hoạt, điểm kết thúc (như trên), và thư mục của kỹ năng có khớp tên không. Các vấn đề được liệt kê trong `errors`, và các tệp còn lại vẫn được áp dụng. CLI thoát với mã 1 khi có lỗi.
- **Kỹ năng từ plugin giữ nguyên.** Tệp cho một kỹ năng đến từ plugin sẽ bị báo lỗi.

## Đồng bộ Git

Đồng bộ Git giữ quy trình và kỹ năng của không gian làm việc trong một repo GitHub, theo cả hai chiều. Sửa quy trình trong ứng dụng và Casama sẽ commit thay đổi; đẩy thay đổi lên repo và Casama sẽ áp dụng nó.

### Thiết lập

1. **Thêm token GitHub.** Trong phần bí mật của không gian làm việc, thêm một bí mật tên `GITHUB_TOKEN`, được phép dùng cho host `api.github.com`, với một token có quyền push lên repo và mở pull request.
2. **Kết nối repo.** Trong Cài đặt không gian làm việc → **Quy trình và kỹ năng dưới dạng tệp** → **Đồng bộ Git**, nhập repo (`owner/name`), nhánh (mặc định `main`) và, tùy chọn, một thư mục trong repo. Hoặc dùng API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Thêm webhook.** Lần thiết lập đầu tiên trả về `webhook_url` và `webhook_secret`, chỉ hiển thị đúng lần này. Trong **Settings → Webhooks** của repo, thêm một webhook cho sự kiện push với payload URL và secret đó, cùng content type `application/json`. Xem [Webhook đồng bộ Git](/develop/webhooks#git-sync-webhook).

Webhook là tùy chọn nhưng giúp thay đổi từ repo đến trong vòng một phút thay vì trong vòng 10 phút.

### Đồng bộ hoạt động thế nào

Mỗi lần đồng bộ so sánh ba phiên bản của mọi tệp: bản đã đồng bộ lần trước, bản Casama đang có, và bản nhánh đang có.

| Thay đổi ở | Kết quả |
| --- | --- |
| Chỉ Casama | Casama commit thay đổi lên nhánh |
| Chỉ repo | Casama kiểm tra tệp và áp dụng. Tệp lỗi được báo lại và thử lại khi đã sửa. |
| Cả hai | Casama giữ phiên bản của mình và mở pull request với phiên bản đó trên nhánh `casama/sync-...`. Merge pull request sẽ làm hai bên khớp nhau. |

- **Khi nào.** Thay đổi trong Casama được đồng bộ trong khoảng một phút. Casama cũng kiểm tra repo mỗi 10 phút, và webhook push khiến Casama kiểm tra ngay ở phút kế tiếp. **Đồng bộ ngay** trong ứng dụng (hoặc `POST /v1/orgs/{id}/git-sync/run`) cũng làm như vậy.
- **Cùng quy tắc như khi nhập.** Đồng bộ Git áp dụng tệp từ repo với các bước kiểm tra ở trên, nên một lần push cũng không thể bật quy trình đã quá điểm kết thúc hoặc đã hết lượt chạy.
- **Xóa.** Khác với nhập, đồng bộ Git sẽ xóa quy trình hoặc kỹ năng khi bạn gỡ tệp của nó khỏi repo (chỉ với tệp có `id`).
- **Chuyển chỗ.** Đổi repo, nhánh hoặc thư mục sẽ bắt đầu lại từ đầu, như đồng bộ lần đầu.

`GET /v1/orgs/{id}/git-sync` hiển thị trạng thái: `last_synced_at`, `last_commit`, `last_error` (tệp lỗi và các vấn đề khác) và `open_pr_url` khi có pull request đang chờ bạn. `has_token` cho biết bí mật `GITHUB_TOKEN` đã có hay chưa. `DELETE /v1/orgs/{id}/git-sync` dừng đồng bộ và giữ nguyên repo.

## Giới hạn

| Hạng mục | Giới hạn |
| --- | --- |
| Tên quy trình | 120 ký tự |
| Hướng dẫn của quy trình | 20.000 ký tự |
| Tên kỹ năng | 63 ký tự |
| Mô tả kỹ năng | Giữ 300 ký tự |
| Nội dung kỹ năng | Giữ 50.000 ký tự |
| Số tệp trong danh sách `files` khi nhập qua API | 5,000 |
| Ai được dùng | Chủ sở hữu và quản trị viên không gian làm việc |

## Liên quan

- [Quy trình](/guide/routines)
- [Kỹ năng](/guide/skills)
- [Webhook](/develop/webhooks)
- [Định dạng mẫu bot](/develop/bot-templates): một bot dưới dạng tệp có thể chia sẻ
- [CLI](/develop/cli#routines-and-skills-as-files-files)
