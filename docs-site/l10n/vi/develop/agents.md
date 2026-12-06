# Xây dựng cùng AI agent

Nếu bạn xây dựng trên Casama bằng một coding agent như Claude Code, Codex hay Cursor, hãy đưa cho nó những thứ dưới đây để nó trả lời dựa trên tài liệu và API thật thay vì đoán. Mọi lựa chọn đều miễn phí và không cần tài khoản Casama.

| Hạng mục | Agent của bạn nhận được | Cài đặt |
| --- | --- | --- |
| [Agent kit](#the-agent-kit) | Kỹ năng cho plugin, API, A2A, mẫu bot, Kho mẫu và repo Casama, cùng máy chủ tài liệu | Một lệnh trong Claude Code |
| [Máy chủ tài liệu (MCP)](#the-docs-server) | Tìm kiếm tài liệu, đọc bất kỳ trang nào, tra cứu bất kỳ thao tác API nào | Một URL |
| [Tài liệu dạng markdown](#docs-as-markdown) | `llms.txt`, bản markdown của mọi trang, tài liệu OpenAPI | Không cần gì |
| [Kho mẫu](#check-the-gallery-first) | Kỹ năng, ứng dụng, quy trình, bot, plugin và diện mạo làm sẵn để dùng lại trước khi tự xây | `gallery_search`, hoặc JSON thuần |
| [Dự án khởi đầu](#starter-projects) | Một plugin, kỹ năng, bot hoặc quy trình để bắt đầu, kèm `AGENTS.md` | `casama init` |
| [Trình kiểm tra plugin](#check-a-plugin) | Cùng các bước kiểm tra Casama chạy khi cài đặt | `npx @casama/plugin-check` |
| [Client TypeScript](/develop/typescript) | Lệnh gọi có kiểu cho mọi route API | `npm i @casama/client` |

## Agent kit

Agent kit là một bộ kỹ năng, mỗi kỹ năng cho một việc, cùng máy chủ tài liệu. Mỗi kỹ năng chứa đúng định dạng, giới hạn và các bước cho việc của nó, và agent chỉ tải kỹ năng khi tác vụ cần đến.

| Kỹ năng | Dùng cho |
| --- | --- |
| `casama-overview` | Casama là gì, các khái niệm, tài liệu nằm ở đâu, và nên tải kỹ năng nào tiếp theo |
| `casama-plugin` | Viết, kiểm tra và xuất bản [plugin](/develop/plugins) |
| `casama-api` | Gọi [HTTP API](/develop/api): đăng nhập, trò chuyện với bot, theo dõi lượt chạy, phê duyệt, [webhook](/develop/webhooks), SDK và CLI |
| `casama-a2a` | Xuất bản bot qua [A2A](/develop/a2a), hoặc gọi agent bên ngoài |
| `casama-bot-template` | [Mẫu bot](/develop/bot-templates), và [quy trình cùng kỹ năng dưới dạng tệp](/develop/workspace-files) |
| `casama-gallery` | Thêm ứng dụng, kỹ năng, bot mẫu, ý tưởng quy trình, plugin và diện mạo vào [Kho mẫu](https://gallery.casama.ai) |
| `casama-sites` | Xuất bản trang thành [trang web](/guide/sites-and-domains) tại địa chỉ riêng, kết nối tên miền, đọc bản ghi DNS và trạng thái |
| `casama-contribute` | Thay đổi chính Casama. Xem thêm [Đóng góp cho Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor và các công cụ khác:** sao chép các thư mục trong [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) vào nơi công cụ của bạn đọc kỹ năng (với Codex là `~/.codex/skills`), và thêm máy chủ tài liệu bên dưới.

**Bot Casama:** bộ kit này cũng là một plugin Casama. Trong cài đặt của bot, mục **Plugin**, dán `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## Máy chủ tài liệu

`https://api.casama.ai/mcp/docs` là một máy chủ MCP (Streamable HTTP) chứa các công cụ tài liệu. Máy chủ không cần đăng nhập và không thấy được tài khoản nào.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) và các công cụ khác nhận cấu hình JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Công cụ | Chức năng |
| --- | --- |
| `search_docs` | Tìm trong tài liệu theo từ khóa và trả về các phần khớp nhất |
| `read_doc` | Một trang dạng markdown, hoặc một phần của trang |
| `list_doc_pages` | Mọi trang, kèm tiêu đề và địa chỉ |
| `get_api_operation` | Tìm thao tác API theo operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) hoặc từ khóa, và hiển thị tham số, nội dung yêu cầu và phản hồi của chúng dưới dạng kiểu |

Máy chủ cục bộ, `npx -y @casama/mcp`, có cùng các công cụ này cùng với `check_plugin` và `gallery_search`, và các công cụ làm việc với bot của bạn sau khi bạn đăng nhập. Với `--docs-only`, máy chủ chạy mà không cần đăng nhập. Xem [Kết nối ứng dụng AI](/guide/mcp#docs-tools-for-building-on-casama).

Máy chủ tự lưu trữ cũng phản hồi tại `/mcp/docs`, từ bộ tài liệu đi kèm với nó.

## Tài liệu dạng markdown

| Địa chỉ | Nội dung |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Mục lục mọi trang, kèm tóm tắt một dòng và liên kết tới bản markdown ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Bất kỳ trang nào dưới dạng markdown: thêm `.md` vào địa chỉ, ví dụ [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Mọi trang trong một tệp, khoảng 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | HTTP API theo chuẩn OpenAPI 3.1. Máy chủ của riêng bạn cung cấp phiên bản của nó tại `/openapi.json`. |

Các nút ở đầu mỗi trang làm điều tương tự bằng tay: **Sao chép trang** sao chép bản markdown, còn **Mở trong Claude** và **Mở trong ChatGPT** bắt đầu cuộc trò chuyện đọc trang đó.

## Xem Kho mẫu trước

Trước khi agent của bạn viết kỹ năng, bot, quy trình, plugin hay diện mạo mới, hãy để nó tìm trong [Kho mẫu](https://gallery.casama.ai): có thể ai đó đã làm rồi, và mục trong Kho mẫu đã được kiểm tra, sẵn sàng để thêm.

- **MCP:** công cụ `gallery_search` của `npx -y @casama/mcp` nhận từ ngữ thông thường và, tùy chọn, các loại cần tìm (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Công cụ trả về các kết quả khớp nhất, kèm quyền truy cập, yêu cầu và trang của từng mục.
- **Terminal:** `casama gallery search "summarize unread email"`, hoặc bắt đầu từ một bot hay plugin với `casama init --from-gallery bot/<id>` (hoặc `plugin/<id>`). Xem [CLI](/develop/cli#the-gallery-gallery).
- **JSON thuần**, không cần đăng nhập:

| Tệp | Nội dung |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Diện mạo, bảng màu, hình nền và kỹ năng |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Ứng dụng mà bot có thể kết nối |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Bot mẫu |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Ý tưởng quy trình |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Plugin đã được duyệt, mỗi plugin được ghim vào một commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Bộ mẫu gồm các mục đi cùng nhau |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Tác giả và các mục của họ |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | SHA-256 của mọi tệp ở trên, được ký bằng Ed25519 trong `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Số người dùng mỗi mục, mục nào đang thịnh hành và lượt chạy của mục hoàn tất thường xuyên đến đâu, theo khóa `<type>/<id>`. Các con số nhỏ được lược bỏ. |

Mỗi mục có một trang tại `https://gallery.casama.ai/i/<type>/<id>/` với nút **Mở trong Casama**. Định dạng các mục có trong [Định dạng danh mục Kho mẫu](/develop/gallery-format).

Bot trong Casama cũng làm vậy: khi ai đó yêu cầu điều mà bot chưa có kỹ năng hay ứng dụng phù hợp, bot tìm trong Kho mẫu và đề xuất mục khớp dưới dạng thẻ có nút **Thêm**.

## Dự án khởi đầu

[CLI](/develop/cli) tạo sẵn điểm khởi đầu đã vượt qua các bước kiểm tra của Casama:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Mỗi dự án đều có `AGENTS.md` cho coding agent biết quy tắc của định dạng, cách kiểm tra kết quả và tài liệu nằm ở đâu. `init` không cần đăng nhập và không bao giờ ghi đè tệp trừ khi bạn truyền `--force`.

Các ví dụ trong repo cũng có tệp này: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) và [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Kiểm tra plugin

```sh
npx @casama/plugin-check . --strict
```

Công cụ chạy đúng đoạn mã Casama chạy khi có người cài plugin, và thoát với mã 1 khi Casama sẽ từ chối plugin (với `--strict`, cả khi Casama sẽ bỏ qua bất kỳ thứ gì). Agent có thể chạy nó sau mỗi thay đổi và sửa những gì nó báo. Trong CI, hãy dùng GitHub Action như mô tả trong [Plugin](/develop/plugins#check-your-plugin).

## Mẹo làm việc với agent

- Yêu cầu agent tải `casama-overview` trước, hoặc đọc `llms.txt`, trước khi lên kế hoạch bất cứ điều gì.
- Để agent tìm trong Kho mẫu trước khi xây kỹ năng, bot, quy trình hay plugin.
- Với việc liên quan đến API, hãy để agent tra từng thao tác bằng `get_api_operation` thay vì viết nội dung yêu cầu theo trí nhớ. API thay đổi giữa các phiên bản; tài liệu OpenAPI thì không nói sai.
- Trỏ agent tới máy chủ của riêng bạn: máy chủ MCP cục bộ đọc `CASAMA_API_URL`, và `/openapi.json` trên máy chủ của bạn mô tả chính xác những gì nó đang chạy.
- Với plugin, hãy đưa bước kiểm tra plugin vào vòng lặp: viết, kiểm tra, sửa, rồi commit.

## Liên quan

- [HTTP API](/develop/api)
- [Plugin](/develop/plugins)
- [Kết nối ứng dụng AI (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [Client TypeScript](/develop/typescript)
