# Kết nối ứng dụng AI với Casama (MCP)

Casama là một máy chủ MCP, nên các ứng dụng AI như Claude, ChatGPT, Gemini CLI, Cursor và các ứng dụng khách MCP khác có thể liệt kê bot của bạn, giao việc cho bot và đọc kết quả. Hãy dùng khi bạn làm việc trong một ứng dụng AI khác và muốn một bot Casama, với máy tính, trí nhớ và công cụ riêng, làm một phần công việc.

Có hai cách kết nối:

| | Lưu trữ sẵn, qua URL | Cục bộ, qua stdio |
| --- | --- | --- |
| Địa chỉ | `https://<your Casama API>/mcp` (Streamable HTTP) | Lệnh `casama-mcp` từ `@casama/mcp` |
| Phù hợp nhất cho | Ứng dụng chỉ nhận URL: ứng dụng AI trên web và di động, trình kết nối tùy chỉnh | Công cụ lập trình trên máy tính |
| Đăng nhập | OAuth, hoặc khóa API của không gian làm việc | Phiên `casama login` của bạn, hoặc `CASAMA_TOKEN` |
| Phạm vi | Một không gian làm việc | Mọi không gian làm việc bạn tham gia |

Cả hai đều có cùng công cụ, và phê duyệt, quy tắc hành động và ngân sách của bot đều áp dụng như nhau.

Đang xây dựng gì đó trên Casama? [Công cụ tài liệu](#docs-tools-for-building-on-casama) cho phép coding agent tìm kiếm trong tài liệu này và tài liệu tham khảo API, không cần đăng nhập.

Trang này nói về việc ứng dụng AI dùng Casama. Để bot của bạn dùng các máy chủ MCP khác làm công cụ, xem [Kết nối](/guide/connections).

<ReelEmbed id="i1" />

## Tìm địa chỉ của bạn

1. Mở **Cài đặt → Cài đặt không gian làm việc** rồi mở **Nâng cao**.
2. Trong **Kết nối ứng dụng AI**, sao chép địa chỉ.

Đó là địa chỉ API của bạn kèm `/mcp`, ví dụ `https://api.example.com/mcp`. Người tự lưu trữ có thể đặt địa chỉ công bố bằng `PUBLIC_API_URL`; nếu không, Casama dùng địa chỉ mà yêu cầu gửi đến.

## Thêm Casama vào ứng dụng AI

Trên Casama Cloud, địa chỉ là `https://api.casama.ai/mcp`. Trên máy chủ của riêng bạn, hãy dùng [địa chỉ của bạn](#find-your-address). Mọi ứng dụng bên dưới đều đăng nhập bằng OAuth: bạn chọn không gian làm việc rồi chạm **Cho phép** trong Casama, như trong [Lưu trữ sẵn với OAuth](#hosted-with-oauth-recommended).

| Ứng dụng | Thêm ở đâu |
| --- | --- |
| Claude (claude.ai và ứng dụng máy tính) | **Settings → Connectors → Add custom connector**. Đặt tên (Casama) và nhập địa chỉ, rồi chọn **Connect**. |
| ChatGPT | Bật chế độ nhà phát triển trong **Settings → Apps → Advanced settings**, rồi tạo một ứng dụng với địa chỉ và đăng nhập OAuth. |
| Gemini (ứng dụng Gemini) | Bật **Developer Mode** trong phần cài đặt của ứng dụng Gemini, rồi thêm một máy chủ MCP từ xa với địa chỉ. Xem [Dùng Casama trong Gemini](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`, hoặc `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Sau đó `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`, rồi `/mcp` để đăng nhập. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Thêm địa chỉ vào `mcpServers` trong `~/.cursor/mcp.json` dưới dạng `"url"`. |

Tên menu thay đổi khi các ứng dụng này cập nhật; hãy tìm "connectors", "apps" hoặc "MCP servers". Ứng dụng không đăng nhập được bằng OAuth có thể dùng [khóa API](#hosted-with-an-api-key).

Hãy thử với một yêu cầu như:

- "Liệt kê các bot Casama của tôi."
- "Nhờ bot nghiên cứu của tôi so sánh ba phần mềm CRM cho một tiệm bánh năm người và đưa tôi một bảng."
- "Có bot Casama nào của tôi đang có bước chờ tôi phê duyệt không?"

## Lưu trữ sẵn với OAuth (khuyên dùng)

1. Trong ứng dụng AI, thêm một trình kết nối tùy chỉnh hoặc máy chủ MCP từ xa và nhập địa chỉ:

   ```text
   https://api.example.com/mcp
   ```

2. Ứng dụng tự tìm phần đăng nhập của Casama, tự đăng ký, và mở Casama trong trình duyệt của bạn.
3. Trên màn hình cho biết ứng dụng muốn dùng Casama, chọn **Không gian làm việc** rồi chạm **Cho phép** (hoặc **Từ chối**).
4. Khi thấy **Xong. Bạn có thể quay lại ứng dụng AI.**, hãy quay về ứng dụng đó.

Ứng dụng hành động thay bạn, chỉ trong không gian làm việc đó. Access token của ứng dụng có hiệu lực một giờ. Ứng dụng gia hạn nó bằng refresh token có hiệu lực 60 ngày và được thay mới mỗi lần sử dụng. Các kết nối được ghi vào nhật ký kiểm tra của không gian làm việc.

## Lưu trữ sẵn với khóa API

Dùng khóa cho các ứng dụng không hỗ trợ OAuth, hoặc cho script. Chủ sở hữu và quản trị viên tạo khóa.

1. Mở **Cài đặt → Cài đặt không gian làm việc → Nâng cao → Kết nối ứng dụng AI**.
2. Chạm **Khóa API mới**, nhập **Tên** rồi chạm **Tạo**.
3. Sao chép khóa (bắt đầu bằng `ksk_`). Khóa sẽ không hiện lại.

Khóa hành động với tư cách người đã tạo ra nó, chỉ trong không gian làm việc đó. Bạn có thể thu hồi khóa ở đó bất cứ lúc nào. Khóa hoặc kết nối OAuth cũng ngừng hoạt động nếu người đó rời khỏi không gian làm việc.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Mọi ứng dụng khách hỗ trợ Streamable HTTP với header tùy chỉnh đều làm theo cách tương tự.

## Cục bộ qua stdio

Máy chủ cục bộ chạy trên máy của bạn và dùng chung phiên đăng nhập với Casama CLI. `@casama/mcp` cũng có trong MCP Registry chính thức với tên `ai.casama/casama`, nên các công cụ duyệt registry có thể thêm nó từ đó.

1. Đăng nhập bằng CLI:

   ```sh
   casama login
   ```

2. Thêm máy chủ vào công cụ của bạn. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Mọi công cụ nhận cấu hình JSON:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Biến môi trường | Tác dụng |
| --- | --- |
| `CASAMA_API_URL` | API Casama của bạn. Mặc định: địa chỉ từ `casama config`, nếu không có thì `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Access token dùng thay cho phiên đã lưu của CLI |
| `CASAMA_CONFIG_DIR` | Nơi tìm phiên đã lưu và cấu hình của CLI |
| `CASAMA_DOCS_URL` | Nơi công cụ tài liệu đọc tài liệu. Mặc định: `https://docs.casama.ai` |

Với phiên CLI, máy chủ tự làm mới đăng nhập khi cần. Xem [CLI](/develop/cli).

## Công cụ

**Đọc** nghĩa là công cụ chỉ đọc. **Thay đổi** nghĩa là công cụ có thể thay đổi thứ gì đó trong Casama, và **Hành động** nghĩa là công cụ có thể dẫn đến hành động bên ngoài Casama. Mỗi công cụ đều cho ứng dụng AI biết nó thuộc loại nào, để ứng dụng có thể hỏi bạn trước khi gọi công cụ thay đổi hoặc hành động.

| Công cụ | Loại | Tác dụng |
| --- | --- | --- |
| `list_workspaces` | Đọc | Các không gian làm việc bạn tham gia, kèm vai trò của bạn |
| `list_bots` | Đọc | Các bot trong một không gian làm việc, kèm trạng thái. Có thể nhận slug, tên hoặc id của không gian làm việc (không bắt buộc). |
| `ask_bot` | Hành động | Gửi tin nhắn cho một bot (theo tên hoặc id) và chờ lượt chạy xong, thất bại hoặc cần phê duyệt. Trả về câu trả lời, các công cụ đã dùng, chi phí, cùng id cuộc trò chuyện và lượt chạy. Truyền `conversation_id` để tiếp tục một chuỗi hội thoại, và `wait_seconds` (5–120) để chờ ít hơn: khi đó bot vẫn đang làm sẽ trả lời "still working" kèm id lượt chạy, và bạn nhận thông báo khi bot xong. Bot có thể dùng máy tính của bot và các ứng dụng đã kết nối; các bước rủi ro sẽ chờ phê duyệt. |
| `get_run` | Đọc | Trạng thái và chi phí của một lượt chạy, cùng các sự kiện gần đây: lệnh gọi công cụ, đầu ra và lỗi |
| `react_to_message` | Thay đổi | Bày tỏ cảm xúc với một tin nhắn bằng một emoji, hoặc rút lại cảm xúc của bạn (`remove`). Không có `message_id` thì công cụ phản hồi câu trả lời mới nhất của bot trong cuộc trò chuyện. 👍 hoặc 👎 cho bot biết câu trả lời có hiệu quả hay không. |
| `what_needs_me` | Đọc | Những gì đang chờ bạn: phê duyệt, tiếp quản và gợi ý, mỗi mục kèm một liên kết để mở trong Casama |
| `list_approvals` | Đọc | Các hành động đang chờ phê duyệt trong một không gian làm việc |
| `decide_approval` | Hành động | Phê duyệt hoặc từ chối một hành động đang chờ. Bot tiếp tục, hoặc bỏ qua bước đó, ngay lập tức. Gemini không bao giờ quyết định: Gemini nhận liên kết của phê duyệt thay vào đó ([lý do](#use-casama-in-gemini)). |
| `list_routines` | Đọc | Các quy trình của bot, kèm lịch và lần chạy tiếp theo. Có thể nhận một bot (không bắt buộc). |
| `run_routine` | Hành động | Bắt đầu một quy trình ngay, theo tên hoặc id. Truyền `request_id` để lần thử lại trong vòng một phút không chạy quy trình hai lần. Kết quả đến trong Casama, giống như một lượt chạy theo lịch. |
| `list_sites` | Đọc | Các trang đã xuất bản trên web tại địa chỉ riêng, kèm máy chủ và trạng thái |
| `list_domains`, `get_domain` | Đọc | Tên miền đã kết nối và đã mua: trang web mỗi tên miền hiển thị, trạng thái, các bản ghi DNS cần thêm kèm những gì DNS đang hiện |
| `check_domain` | Thay đổi | Kiểm tra DNS và chứng chỉ của tên miền ngay bây giờ (quản trị viên) |
| `connect_domain` | Thay đổi | Kết nối một tên miền mà không gian làm việc sở hữu, có thể gắn với một trang web đã xuất bản; trả về các bản ghi cần thêm (quản trị viên) |
| `search_domains` | Đọc | Các tên miền kèm tình trạng còn trống và giá. Chỉ con người mới mua được, trong ứng dụng. |
| `list_packs` | Đọc | Các bộ gói đã cài trong không gian làm việc |
| `preview_pack` | Đọc | Những gì một bộ gói từ GitHub hoặc thư mục plugin sẽ thêm vào, và commit để cài |
| `install_pack` | Thay đổi | Cài một bộ gói tại commit đã xem trước. Bí mật được thêm trong ứng dụng, không bao giờ qua MCP. |

Cả hai máy chủ đều có [công cụ tài liệu](#docs-tools-for-building-on-casama), và máy chủ cục bộ có thêm `check_plugin` và `gallery_search`.

`ask_bot` chờ tối đa 10 phút trừ khi bạn truyền `wait_seconds`. Nếu bot cần phê duyệt, kết quả sẽ ghi `waiting_approval`; hãy phê duyệt trong ứng dụng Casama, hoặc bằng `decide_approval` nếu không gian làm việc cho phép.

## Công cụ tài liệu để xây dựng trên Casama

Dành cho những ai xây dựng trên Casama, và coding agent của họ, có một máy chủ chỉ chứa tài liệu tại `https://api.casama.ai/mcp/docs`. Máy chủ này không cần đăng nhập và không thấy được tài khoản nào. Máy chủ tự lưu trữ cũng có một máy chủ như vậy, tại `/mcp/docs`, đọc tài liệu đi kèm máy chủ đó.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Công cụ | Tác dụng |
| --- | --- |
| `search_docs` | Tìm trong tài liệu này theo từ khóa và trả về các mục khớp nhất, kèm địa chỉ |
| `read_doc` | Một trang dạng markdown, theo đường dẫn (`/develop/plugins`) hoặc địa chỉ. Truyền `section` để lấy một mục. |
| `list_doc_pages` | Mọi trang, kèm tiêu đề và địa chỉ |
| `get_api_operation` | Tra cứu [HTTP API](/develop/api) theo operationId (`sendMessage`), `METHOD /path` hoặc từ khóa, và hiện tham số, nội dung yêu cầu và phản hồi dưới dạng kiểu dữ liệu |
| `check_plugin` | Chỉ máy chủ cục bộ: kiểm tra một thư mục [plugin](/develop/plugins) theo cách Casama kiểm tra khi cài đặt |
| `gallery_search` | Chỉ máy chủ cục bộ: tìm trong [Kho mẫu](https://gallery.casama.ai) các kỹ năng, ứng dụng, quy trình, bot, plugin, bộ khởi đầu và diện mạo có sẵn, để agent dùng lại trước khi tự xây |

Máy chủ cục bộ cũng có các công cụ này. Để chỉ chạy các công cụ này, không cần đăng nhập:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Xem [Xây dựng với AI agent](/develop/agents) để biết các cách khác giúp agent tìm hiểu Casama.

## Cho phép phê duyệt từ ứng dụng AI

Mặc định, ứng dụng đã kết nối không thể phê duyệt hay từ chối hành động của bot, nên bot không thể để chính ứng dụng đã yêu cầu phê duyệt bước rủi ro của mình.

Để thay đổi điều đó, chủ sở hữu hoặc quản trị viên mở **Cài đặt → Cài đặt không gian làm việc → Nâng cao → Kết nối ứng dụng AI** và bật **Cho phép phê duyệt từ ứng dụng AI**.

| Kết nối | Có thể dùng `decide_approval` |
| --- | --- |
| OAuth hoặc khóa API | Chỉ khi bật **Cho phép phê duyệt từ ứng dụng AI** |
| Stdio cục bộ với phiên đăng nhập của chính bạn | Có, như ứng dụng |
| Gemini (đăng nhập qua Connected Apps của Google) | Không bao giờ. Gemini nhận liên kết đến phê duyệt trong Casama |

Dù theo cách nào, bước rủi ro cao vẫn dừng lại và chờ quyết định. Xem [Mức tự chủ, phê duyệt và quy tắc hành động](/guide/autonomy).

## Dùng Casama trong Gemini

Gemini đăng nhập Casama bằng OAuth như các ứng dụng ở trên. Phần đăng nhập của Google quay về qua các địa chỉ Connected Apps của chính Google (`oauth-redirect.googleusercontent.com`), và Casama hiện Gemini là ứng dụng đã biết trên màn hình **Cho phép**. Hiện tại bạn có thể tự thêm Casama bằng **Developer Mode** của ứng dụng Gemini:

1. Bật Developer Mode trong phần cài đặt của ứng dụng Gemini.
2. Thêm một máy chủ MCP từ xa với địa chỉ `https://api.casama.ai/mcp` (hoặc [địa chỉ của bạn](#find-your-address)).
3. Đăng nhập Casama khi Gemini yêu cầu, chọn không gian làm việc rồi chạm **Cho phép**.

Sau đó hãy hỏi, ví dụ:

- "@Casama hỏi Research xem danh sách ra mắt còn lại những gì"
- "@Casama có việc gì cần tôi không?"
- "Chạy bản tóm tắt sáng của tôi trong Casama"

Phê duyệt vẫn ở trong Casama. Gemini có thể liệt kê những gì đang chờ bạn, nhưng `decide_approval` không bao giờ quyết định thay Gemini, kể cả khi đã bật [Cho phép phê duyệt từ ứng dụng AI](#allow-approvals-from-ai-apps): công cụ trả về một liên kết mở phê duyệt trong Casama, nơi bạn xem xét. Gemini ngắt kết nối như mọi ứng dụng khác, trong [ứng dụng đã kết nối](#see-and-disconnect-connected-apps).

## Ứng dụng đã kết nối thấy được gì

Ứng dụng đã kết nối hành động thay bạn, trong một không gian làm việc, và chỉ qua các [công cụ](#tools) ở trên. Ứng dụng phải tuân theo cùng quy tắc như ứng dụng Casama, nên chỉ truy cập được những gì bạn truy cập được ở đó. Không công cụ nào đọc bí mật của các kết nối, mua thứ gì hay thay đổi thanh toán, và `decide_approval` bị từ chối trừ khi chủ sở hữu hoặc quản trị viên [cho phép](#allow-approvals-from-ai-apps). Việc ứng dụng làm gì với những gì nó đọc được thuộc chính sách quyền riêng tư của chính ứng dụng đó. Xem [Quyền riêng tư và bảo mật](/guide/privacy) và [casama.ai/privacy](https://casama.ai/privacy).

## Xem và ngắt kết nối ứng dụng đã kết nối

Mở **Cài đặt → Cài đặt không gian làm việc**, mở **Nâng cao**, rồi tìm **Ứng dụng AI đã kết nối**. Mục này liệt kê từng ứng dụng bạn đã kết nối bằng cách đăng nhập, kèm thời điểm dùng gần nhất. Chủ sở hữu và quản trị viên thấy ứng dụng đã kết nối của mọi người trong không gian làm việc, kèm người đã kết nối từng ứng dụng.

Chạm **Ngắt kết nối** cạnh một ứng dụng. Ứng dụng mất quyền truy cập không gian làm việc ngay lập tức: yêu cầu tiếp theo bị từ chối và ứng dụng không thể gia hạn đăng nhập. Để dùng lại, hãy kết nối lại từ ứng dụng. Gỡ Casama bên trong ứng dụng cũng chấm dứt quyền truy cập.

Khóa API ngừng hoạt động ngay khi bị thu hồi trong **Kết nối ứng dụng AI**, và rời khỏi không gian làm việc sẽ cắt mọi kết nối bạn đã tạo với nó. Thắc mắc: [support@casama.ai](mailto:support@casama.ai).

## Giới hạn

- Máy chủ cục bộ cần Node.js 20 trở lên.
- Kết nối OAuth và khóa API không được tính là đăng nhập hai bước. Trong không gian làm việc yêu cầu quản trị viên đăng nhập hai bước, các kết nối này chỉ có quyền thành viên.
- Mục **Kết nối ứng dụng AI** chỉ hiện với chủ sở hữu và quản trị viên.
- Đăng nhập OAuth chỉ chấp nhận ứng dụng có địa chỉ chuyển hướng là `https` hoặc `localhost`.

## Danh mục

Casama có trong [MCP registry chính thức](https://registry.modelcontextprotocol.io/) với tên `ai.casama/casama`, và trong các danh mục đọc từ registry đó:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Liên quan

- [Kết nối](/guide/connections)
- [Mức tự chủ, phê duyệt và quy tắc hành động](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Xây dựng với AI agent](/develop/agents)
- [Trò chuyện với agent bên ngoài (A2A)](/develop/a2a)
