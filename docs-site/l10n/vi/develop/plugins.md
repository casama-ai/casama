# Plugin

Plugin cung cấp cho bot kỹ năng mới và công cụ mới chỉ với một lần cài. Casama đọc định dạng mở [Agent Plugins 1.0](https://agent-plugins.org), nên plugin là một thư mục trên GitHub có `plugin.json`, cùng tùy chọn `mcp.json` (máy chủ công cụ) và thư mục `skills/`. Plugin viết cho ứng dụng khác đọc định dạng này cũng chạy được trong Casama.

Mọi người cài plugin bằng cách dán liên kết GitHub của nó vào cài đặt của bot, mục **Plugin**. Họ thấy plugin thêm những gì trước khi bất cứ thứ gì chạy, và Casama cài đúng commit mà họ đã xem.

Plugin cũng có thể mang cả bot, quy trình, ứng dụng và diện mạo vào không gian làm việc: đó là một [bộ gói](./packs.md), cùng thư mục đó cộng thêm thư mục `com.casama/`.

Cách bắt đầu nhanh nhất là ví dụ [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): một kỹ năng họp đứng cùng một máy chủ ghi chú nhỏ với một bí mật.

## Plugin gồm những gì

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` phải là địa chỉ 1.0.0 ở trên. Phiên bản khác sẽ bị từ chối.
- `name`: chữ thường, chữ số, dấu chấm và dấu gạch ngang, tối đa 64 ký tự, bắt đầu và kết thúc bằng chữ cái hoặc chữ số, không có `--` hoặc `..`. Tên không được đổi giữa các phiên bản: bản cập nhật có tên mới sẽ bị từ chối.
- `version`, `description`, `homepage`, `repository` và `license` là chuỗi; `keywords` là danh sách chuỗi; `author` chỉ có `name`, `email` và `url`.
- Các trường cấp cao nhất khác bị bỏ qua, kèm cảnh báo. Đặt cài đặt riêng cho ứng dụng dưới `extensions`.

### Kỹ năng

Mỗi thư mục con trực tiếp của `skills/` có chứa `SKILL.md` là một kỹ năng, theo cấu trúc mở [Agent Skills](https://agentskills.io):

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: chữ thường, chữ số, `-` và `_`, tối đa 63 ký tự. Dùng tên của thư mục.
- `description` là bắt buộc; Casama giữ 300 ký tự đầu. Bot thấy phần này khi chọn kỹ năng, nên hãy nói rõ khi nào cần dùng.
- Các tệp khác của kỹ năng đi kèm tới máy tính của bot (`~/skills/<name>/`), giữ nguyên bit thực thi. Tối đa 60 tệp, mỗi tệp 1 MB và tổng cộng 5 MB, với tên gồm chữ cái, chữ số, `.`, `_`, `-` và `/`.
- Kỹ năng bị lỗi sẽ bị bỏ qua kèm cảnh báo; phần còn lại của plugin vẫn được cài.

### Máy chủ MCP (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

Hai loại máy chủ:

| Loại | Chạy ở đâu | Các trường |
| --- | --- | --- |
| `stdio` | Bên trong máy tính của bot, do Casama khởi động | `command`, `args`, `env`, `cwd` |
| `streamable-http` hoặc `sse` | Máy chủ của riêng bạn, do Casama gọi tới | `url`, `headers` |

Quy tắc cho máy chủ `stdio`:

- `command` là một chương trình (`node`, `python3`) hoặc đường dẫn bên trong plugin bắt đầu bằng `./` (`./bin/server`). Không dùng dòng lệnh shell, không có dấu cách.
- `${PLUGIN_ROOT}` (nơi chứa tệp của plugin) và `${PLUGIN_DATA}` (thư mục được giữ lại qua các bản cập nhật) được điền vào, chỉ trong `args`, giá trị `env` và `cwd`. Máy chủ cũng nhận chúng dưới dạng biến môi trường `PLUGIN_ROOT` và `PLUGIN_DATA`; `env` không được tự đặt hai biến này.
- `cwd` phải nằm trong plugin hoặc thư mục dữ liệu của nó. Nếu không có, máy chủ khởi động trong `PLUGIN_ROOT`.

Quy tắc cho máy chủ từ xa:

- `url` dùng https (http thường chỉ cho `localhost`, `127.x` và `::1`), không có tên người dùng, mật khẩu hay `#fragment`.
- Tên header phải hợp lệ và không lặp lại.

Máy chủ có bất kỳ trường nào khác, hoặc vi phạm quy tắc, sẽ bị bỏ qua kèm cảnh báo. `mcp.json` bị lỗi (không phải JSON, `$schema` khác, không có `mcpServers`, hoặc có trường cấp cao nhất khác) chỉ tắt các máy chủ của plugin; kỹ năng của nó vẫn được cài.

## Bí mật

Định dạng này không có cách khai báo bí mật, và cấm đặt bí mật trong `env` hoặc `headers`. Casama bổ sung một cách, dưới extension riêng của mình:

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: chữ in hoa, chữ số và `_`, bắt đầu bằng chữ cái, tối đa 64 ký tự.
- `server`: khóa của một máy chủ trong `mcp.json`.
- Với máy chủ `stdio`, `env` chỉ tên biến môi trường chứa giá trị. Với máy chủ từ xa, `header` chỉ tên header, và `format` (tùy chọn, phải chứa `{{value}}`) định dạng giá trị.
- `description` được hiển thị cho người cài (300 ký tự đầu). Hãy nói rõ lấy giá trị ở đâu.
- Bí mật không có `name` hợp lệ, `server` đã biết, hoặc `env` hay `header` mà máy chủ của nó cần sẽ bị bỏ qua kèm cảnh báo.

Người cài được hỏi mọi bí mật trước khi cài. Giá trị được lưu trong kho bí mật của Casama, không bao giờ nằm trong cài đặt của plugin và không bao giờ hiển thị cho mô hình, và được giữ lại qua các bản cập nhật.

## Cài đặt

Các giá trị không bí mật, như tên thư mục hay khu vực, là cài đặt. Chúng được khai báo cạnh bí mật, điền giá trị mặc định, có thể sửa sau trên trang của plugin (hoặc `PATCH /v1/plugins/{id}/settings`), và được lưu trong cài đặt của kết nối, không phải trong kho bí mật:

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

Quy tắc giống như với bí mật: `env` cho máy chủ `stdio`, `header` (và `format` tùy chọn) cho máy chủ từ xa. Tối đa 20 cài đặt; cài đặt không được trùng tên với bí mật, và giá trị là một dòng tối đa 500 ký tự. Cài đặt được giữ lại qua các bản cập nhật.

## Máy tính của bot

Máy chủ `stdio` chạy bên trong máy tính Linux sandbox của bot, không bao giờ trên máy chủ của Casama. Hãy viết chúng cho môi trường này:

- **Ubuntu 24.04** với **Node.js 24**, **Python 3** (có `pip` và `venv`), bash, git, curl, jq và ripgrep, cùng Chromium và Playwright. Mọi thứ khác, hãy đóng gói sẵn trong plugin.
- Chạy dưới người dùng không có đặc quyền (`casama`). Thư mục home là nơi duy nhất ghi được và tồn tại lâu dài, cùng với `/tmp`. Tệp của bạn nằm ở `~/.casama/plugins/<name>/` và dữ liệu ở `~/.casama/plugin-data/<name>/`.
- **Không có gì được cài sẵn cho bạn.** Casama sao chép tệp của plugin; nó không chạy `npm install` hay `pip install`. Hãy đóng gói máy chủ thành một tệp (với Node, `esbuild --bundle --platform=node`) hoặc commit những gì nó cần. `npx` dùng được, nhưng sẽ tải gói ở lần khởi động đầu tiên, và máy chủ chỉ có **30 giây** để trả lời `initialize`.
- **Mạng** đi qua egress proxy chặn các địa chỉ riêng tư và metadata đám mây. Máy chủ cục bộ của plugin không thể truy cập mạng riêng, theo thiết kế.
- Mặc định, máy tính ngủ sau 5 phút không hoạt động (người dùng có thể chọn 15, 30 hoặc 60), và máy chủ không hoạt động sẽ bị dừng sau 10 phút; Casama khởi động lại nó ở lệnh gọi kế tiếp. Hãy giữ trạng thái trong `PLUGIN_DATA`, không phải trong bộ nhớ.
- Ghi log ra stderr. stdout là kênh MCP (mỗi dòng một thông điệp JSON-RPC).
- Đánh dấu tệp thực thi là executable trong git (`git update-index --chmod=+x bin/server`), hoặc khởi động chúng bằng `node` hay `python3`.

## Trên máy tính riêng của một người

Khi người cài plugin đã ghép nối ứng dụng desktop Casama với **Công cụ cục bộ (MCP)** đang bật, và máy tính đó đang trực tuyến, họ có thể chọn chạy các máy chủ `stdio` của plugin ở đó thay vì trên máy tính của bot (`device_id` trên `POST /v1/plugins` hoặc `POST /v1/packs`). Máy chủ từ xa không bị ảnh hưởng. Khi đó:

- Casama sao chép gói tới `~/.casama/plugins/<name>/` trên máy tính đó, với dữ liệu trong `~/.casama/plugin-data/<name>/`; các đường dẫn `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` và `./` được phân giải tại đó. Các thư mục này nằm ngoài những thư mục người đó chia sẻ với bot, nên bot không sửa được mã.
- Bí mật và cài đặt điền vào môi trường giống như trên máy tính của bot. Các lệnh chạy trên macOS, Windows hoặc Linux của người đó với những gì đã cài ở đó, nên hãy nói rõ máy chủ của bạn cần gì.
- Chỉ những lượt chạy hành động thay người đó mới dùng được các công cụ; trong cuộc trò chuyện của người khác, chúng không được đề xuất, và bot sẽ giải thích lý do. Khi máy tính ngoại tuyến, các lệnh gọi sẽ báo như vậy.
- Chỉ người đó mới cập nhật được plugin hoặc đổi cài đặt của nó; bất kỳ ai quản lý bot đều có thể gỡ plugin, việc này cũng gỡ nó khỏi máy tính.
- Trang của plugin hiển thị "Chạy trên" kèm tên máy tính.

## Công cụ và phê duyệt

Casama liệt kê công cụ của từng máy chủ khi cài (nó khởi động máy tính của bot để liệt kê công cụ `stdio`) và lại liệt kê ở mỗi lần cập nhật. Mức rủi ro của từng công cụ lấy từ annotation MCP của nó:

| Annotation | Rủi ro |
| --- | --- |
| `readOnlyHint: true` | thấp |
| `destructiveHint: true` | cao |
| không có cái nào | trung bình |

Cài đặt mức tự chủ của bot quyết định mức rủi ro nào cần ai đó phê duyệt trước (xem [Mức tự chủ và phê duyệt](/guide/autonomy)), và mọi người có thể đổi mức rủi ro của bất kỳ công cụ nào, như với mọi kết nối. Hãy annotate trung thực: công cụ chỉ đọc chạy mà không cần hỏi giúp plugin dễ chịu khi dùng.

## Thẻ cho công cụ của bạn

Kết quả của công cụ thường đến với người dùng qua bot, dưới dạng văn bản. Plugin có thể hiển thị nó thành thẻ thay vào đó: mỗi công cụ một tệp, `com.casama/cards/<tool>.json`, chỉ tên một thẻ trong danh mục mà ứng dụng vốn đã vẽ. Không có widget mới, không HTML và không web view: thẻ được vẽ native, theo đúng diện mạo của ứng dụng.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** là bắt buộc và bằng `1`. Định dạng mới hơn sẽ bị bỏ qua, nên Casama phiên bản cũ hiển thị văn bản.
- **`card`** là một thành phần của danh mục, và phần còn lại của tệp là các trường của nó: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, các thẻ trực tiếp (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` và các thẻ khác; thẻ do plugin của bạn điền sẽ ghi plugin của bạn là nguồn và không được Casama làm mới), các thẻ tổ hợp (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` và các thẻ khác), hoặc các thẻ cơ bản (`Text`, `Image`, `Video`, …). Các trường giống với những gì công cụ `ui.show` của bot nhận (liệt kê trong [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), tài liệu tham chiếu mà bot đọc bằng công cụ `ui.catalog`). Với bố cục gồm nhiều thành phần cơ bản, hãy dùng `"components": [ … ]` thay vào đó (một danh sách phẳng, có một mục với `"id": "root"`).
- **Binding.** `{{result.path}}` đọc kết quả của công cụ: `structuredContent` MCP của nó, nếu không thì văn bản được phân tích dưới dạng JSON. Đường dẫn có dạng `result.a.b` hoặc `result.items[0].name`. Chuỗi chỉ gồm đúng một binding sẽ giữ kiểu của giá trị (số, danh sách, `true`), nên `"labels": "{{result.days}}"` cung cấp nhãn cho biểu đồ. Binding không có giá trị sẽ bỏ trống trường tùy chọn; nằm giữa văn bản khác thì nó thành chuỗi rỗng.
- **Danh sách.** Trong danh sách của thẻ (`rows`, `items`, `events`, `messages`, `markers`, …), một dòng có `"each": "result.items"` được lặp lại cho mỗi mục, với `{{item.x}}` và `{{index}}` (bắt đầu từ 0). `"max"` giới hạn số lần lặp (mặc định 20, tối đa 60).
- **`when`** (tùy chọn) là một đường dẫn. Thẻ chỉ hiển thị khi đường dẫn có giá trị (không thiếu, không rỗng, không `false` hay danh sách rỗng); nếu không, kết quả vẫn là văn bản.
- **Nút** là những nút thẻ vốn có, và như mọi nút trong thẻ của bot, chúng gửi câu trả lời của người dùng dưới dạng tin nhắn. Thẻ không bao giờ gọi công cụ, nên phê duyệt và quy tắc vẫn được áp dụng.

Sau khi công cụ chạy, Casama điền thẻ, kiểm tra thẻ đã điền như cách nó kiểm tra `ui.show` của bot, và hiển thị thẻ dưới câu trả lời. Bot vẫn nhận kết quả thô như trước, cộng thêm một dòng cho biết kết quả đã hiển thị thành thẻ, để bot không lặp lại. Nếu thẻ không điền được hoặc không đạt (thiếu trường bắt buộc, thời gian không theo ISO 8601, quá nhiều dòng), kết quả vẫn là văn bản và lý do được ghi vào log của máy chủ. Ứng dụng có trước thành phần của thẻ sẽ bỏ qua nó, nên hãy để bot nói thêm một dòng bằng văn bản.

Trình kiểm tra từ chối thẻ có thành phần không có trong danh mục, binding không điền được (`{{env.HOME}}`, `{{` chưa đóng, `{{item.x}}` nằm ngoài dòng `each`) hoặc trường sai loại. Thẻ bị từ chối sẽ bị bỏ qua kèm cảnh báo (plugin vẫn được cài), nên `plugin-check --strict` sẽ thất bại với nó; plugin-check cũng liệt kê công cụ nào có thẻ. Hãy trả về `structuredContent` từ công cụ để thẻ không phụ thuộc vào câu chữ của văn bản. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) hiển thị một pull request dưới dạng thẻ Details và danh sách pull request dưới dạng Results.

## Kiểm tra plugin

`casama-plugin-check` chạy cùng các bước kiểm tra Casama chạy khi cài, và thêm mẹo cho những thứ cài được nhưng sẽ thất bại trên máy tính của bot (thiếu tệp, chương trình mà image không có, script không có quyền thực thi, tệp bạn chưa commit).

Trên GitHub, thêm nó vào workflow của plugin:

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Nó thất bại khi Casama sẽ từ chối plugin, và (với mặc định `strict: true`) khi Casama sẽ bỏ qua bất cứ thứ gì. Chạy cục bộ (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Coding agent có thể chạy cùng bước kiểm tra này qua công cụ `check_plugin` của [máy chủ MCP Casama](/guide/mcp#docs-tools-for-building-on-casama).

Thêm `--json` để nhận kết quả dạng JSON, và `--strict` để cũng thất bại khi Casama sẽ bỏ qua điều gì đó, như GitHub Action làm theo mặc định.

## Xuất bản và cài đặt

1. Đẩy plugin lên một repo GitHub **công khai**. Có thể là cả repo hoặc một thư mục trong đó.
2. Chia sẻ liên kết: `https://github.com/you/my-plugin`, hoặc một thư mục hay nhánh với `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. Trong Casama, mở cài đặt của bot → **Plugin** → **Thêm plugin**, rồi dán liên kết. Casama hiển thị các kỹ năng, lệnh hoặc địa chỉ của từng máy chủ, các host nó giao tiếp, các bí mật nó cần và mọi cảnh báo, rồi cài đúng commit đó.

**Danh mục plugin:** bảng **Thêm plugin** của bot cũng liệt kê **Plugin đã duyệt** từ [Kho mẫu mở](https://gallery.casama.ai/#plugin). Để đưa plugin của bạn vào, hãy mở pull request tới [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) với `plugins/<id>/plugin.json` chỉ tên thư mục trong repo và đúng commit cần duyệt. Người thêm plugin từ danh mục sẽ nhận commit đó; phiên bản mới hơn là một pull request khác thay đổi `commit`.

Bot cũng có thể gợi ý plugin trong cuộc trò chuyện. Thẻ mở cùng bảng cài đặt, nên người dùng vẫn thấy plugin thêm những gì và nhập bí mật của nó.

**Cập nhật:** đẩy commit mới. Mọi người nhấn **Kiểm tra bản cập nhật** trên trang của plugin và xem những gì đã thay đổi (kỹ năng và máy chủ được thêm, thay đổi hoặc gỡ bỏ, host mới, bí mật mới) trước khi cập nhật. Hãy gắn tag cho các bản phát hành và giữ `version` luôn mới để thay đổi dễ đọc.

**Gỡ cài đặt** xóa kỹ năng, tệp, máy chủ và bí mật của plugin.

### Cài bằng API

Các bước trong ứng dụng tương ứng với [HTTP API](/develop/api), rất tiện để thử plugin từ script. Xem trước trước; bản xem trước cho biết commit cần cài:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

Phản hồi liệt kê `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` và `warnings`. Cài commit đó cho một bot, kèm giá trị cho từng bí mật:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpoint | Chức năng |
| --- | --- |
| `GET /v1/plugin-directory` | Các plugin đã duyệt từ Kho mẫu, mỗi plugin kèm commit đã ghim |
| `POST /v1/plugins/preview` | Một plugin tại URL GitHub sẽ thêm những gì, ở commit mới nhất hoặc ở `commit` bạn truyền vào |
| `POST /v1/plugins` | Cài cho một bot, ghim vào một commit |
| `GET /v1/plugins?bot_id=...` | Các plugin của bot, kèm trạng thái và công cụ của từng máy chủ |
| `GET /v1/plugins/{id}/update` | Commit mới nhất và những gì sẽ thay đổi |
| `POST /v1/plugins/{id}/update` | Cập nhật lên một commit (`commit`, cùng `secrets` cho các bí mật mới) |
| `DELETE /v1/plugins/{id}` | Gỡ cài đặt |

## Giới hạn

- Tối đa 400 tệp và 10 MB mỗi plugin. Symlink bị bỏ qua.
- Tối đa 100 thẻ, mỗi thẻ 64 KB, 60 thành phần trong một thẻ.
- Repo GitHub công khai, hoặc repo riêng tư khi không gian làm việc có bí mật `GITHUB_TOKEN` được phép dùng cho `api.github.com`.
- Plugin được cài theo từng bot, không cho cả không gian làm việc (một [bộ gói](./packs.md) có thể thiết lập nhiều bot cùng lúc).
- Máy chủ `stdio` chạy trên máy tính của bot, hoặc trên máy tính riêng của người cài qua ứng dụng desktop (xem [Trên máy tính riêng của một người](#on-a-person-s-own-computer)). Hai bot có cùng plugin trên một máy tính dùng chung thư mục của plugin, nên phiên bản được cài hoặc cập nhật sau cùng là phiên bản nằm ở đó.

## Liên quan

- [Bộ gói](./packs.md): plugin mang theo bot, quy trình, ứng dụng và diện mạo
- [Kỹ năng](/guide/skills)
- [MCP được lưu trữ](/guide/mcp)
- [Máy tính](/guide/computers): môi trường mà máy chủ `stdio` chạy trong đó
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Kết nối](/guide/connections)
