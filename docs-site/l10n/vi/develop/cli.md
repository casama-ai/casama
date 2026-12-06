# CLI

`casama` là client dòng lệnh của Casama. Nó làm việc với mọi máy chủ Casama: đăng nhập, quản lý không gian làm việc và thành viên, khóa mô hình và bot, trò chuyện với bot và xem bot làm việc, đọc và quản lý cuộc trò chuyện, phê duyệt, quy trình, tác vụ, trình theo dõi, trí nhớ, kỹ năng, plugin, ứng dụng, bí mật, kiến thức, kênh, dự án, Thư viện và thanh toán, truy cập vào máy tính của bot, chuyển quy trình và kỹ năng dưới dạng tệp, và chạy máy chủ của riêng bạn. Mọi lệnh đều có thể in JSON cho script.

## Cài đặt

### Homebrew (macOS và Linux)

```sh
brew install stackwares/tap/casama
```

### Tệp nhị phân phát hành

Mỗi bản phát hành CLI trên [GitHub](https://github.com/casama-ai/casama-releases/releases) (gắn tag `cli-v<version>`) có một tệp nhị phân native cho từng nền tảng, kèm tệp checksum SHA-256 bên cạnh:

| Nền tảng | Tệp |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

Tệp nhị phân chạy độc lập: không cần Dart runtime.

### Từ mã nguồn

Với [Dart SDK](https://dart.dev/get-dart) 3.13 trở lên và một bản clone của repo:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Kết nối và đăng nhập

CLI làm việc với Casama Cloud (`https://api.casama.ai`) cho đến khi bạn trỏ nó sang nơi khác. Với máy chủ của riêng bạn, lưu địa chỉ một lần rồi đăng nhập:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` hỏi mật khẩu (hoặc đọc `CASAMA_PASSWORD`). Nếu tài khoản bật đăng nhập hai bước, lệnh hỏi mã từ ứng dụng xác thực (hoặc nhận `--code`, hoặc `CASAMA_2FA_CODE`). Với `--magic-link`, lệnh gửi email chứa mã dùng một lần và yêu cầu bạn nhập vào, thay vì dùng mật khẩu. Trong script, đăng nhập bằng mã qua hai lần chạy: `casama login -e <email> --magic-link </dev/null` gửi email rồi dừng (vì không có mã ở đầu vào), sau đó `casama login -e <email> --magic-code <code>` đăng nhập mà không gửi thêm email.

Hầu hết lệnh làm việc trong một không gian làm việc. Đặt mặc định để không phải truyền `--org` mỗi lần:

```sh
casama org list
casama org use acme
```

### Cài đặt nằm ở đâu

| Tệp | Nội dung |
| --- | --- |
| `~/.config/casama/config.json` | `api_url` đã lưu và `org` mặc định |
| `~/.config/casama/session.json` | Phiên của bạn (access token và refresh token), chỉ bạn đọc được |

Trên Windows, thư mục là `%APPDATA%\casama`. Đặt `CASAMA_CONFIG_DIR` để dùng thư mục khác, ví dụ mỗi máy chủ một thư mục. CLI tự làm mới phiên; `casama logout` xóa phiên.

Địa chỉ API được lấy theo thứ tự: `--api`, `CASAMA_API_URL`, `api_url` đã lưu, và cuối cùng là `https://api.casama.ai` (Casama Cloud). `casama config` hiển thị địa chỉ đang dùng.

## Tùy chọn chung

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `--api <url>` | URL cơ sở của API cho lệnh này |
| `--json` | In JSON thay vì văn bản (xem [Viết script](#scripting-with-json)) |
| `--version` | In phiên bản của CLI |
| `-h`, `--help` | Trợ giúp cho bất kỳ lệnh nào, hoặc `casama help <command>` |

Đặt tùy chọn chung trước lệnh: `casama --json bot list`.

Nhiều lệnh nhận `--org` (`-o`): slug hoặc id của không gian làm việc. Không có tùy chọn này, lệnh dùng mặc định từ `casama org use`. Bot có thể gọi bằng id hoặc bằng tên (không phân biệt hoa thường).

Các lệnh xóa, thu hồi, đặt lại hoặc tiêu tiền chỉ nói chúng sẽ làm gì, trừ khi bạn truyền `--yes` (`-y`). Với `--json`, chúng in `{"would": ..., "confirm": "--yes"}`. Các tùy chọn văn bản dài (`--persona`, `--instructions`, `--notes` và tương tự) chấp nhận `@file` để đọc văn bản từ tệp.

## Các lệnh

### Tài khoản và đăng nhập

| Lệnh | Chức năng |
| --- | --- |
| `casama config [--api-url <url>]` | Hiển thị địa chỉ API và thư mục cấu hình; với `--api-url`, lưu địa chỉ |
| `casama signup --email <email> [--password <pw>]` | Tạo tài khoản. Nếu máy chủ gửi email xác nhận, hãy xác nhận rồi đăng nhập. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Đăng nhập. `-e` là dạng ngắn của `--email`. `--code` là mã đăng nhập hai bước; `--magic-code` là mã dùng một lần gửi qua email. |
| `casama logout` | Xóa phiên đã lưu |
| `casama whoami` | Email của bạn và các không gian làm việc kèm vai trò của bạn trong từng nơi |
| `casama pair` | Hiển thị mã QR để đăng nhập điện thoại bằng tài khoản của bạn, trên máy chủ mà CLI này đang trỏ tới. Mã dùng được một lần, trong năm phút. Đừng chia sẻ: ai quét mã sẽ được đăng nhập dưới tên bạn. |
| `casama account export [-o <file.zip>]` | Tải mọi thứ bạn xem được dưới dạng tệp ZIP chứa các tệp JSON (mặc định `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Xóa tài khoản của bạn và các không gian làm việc chỉ mình bạn sở hữu, sau một thời gian ân hạn. Lệnh yêu cầu bạn gõ email, trừ khi bạn truyền `--confirm`. |

`--email` cũng có thể lấy từ `CASAMA_EMAIL`, và `--password` từ `CASAMA_PASSWORD`.

`pair` hoạt động với mọi máy chủ, kể cả Casama Cloud. Nếu máy chủ chỉ phản hồi trên máy tính hoặc mạng của riêng bạn, `pair` sẽ báo điều đó: điện thoại ở nơi khác cần [truy cập từ xa](#self-hosting-selfhost) trước (`casama selfhost remote on`).

### Không gian làm việc: `org` và `invite`

| Lệnh | Chức năng |
| --- | --- |
| `casama org list` | Các không gian làm việc của bạn: slug, tên và vai trò |
| `casama org create <name> [--slug <slug>]` | Tạo không gian làm việc; bạn trở thành chủ sở hữu |
| `casama org use <slug or id>` | Đặt không gian làm việc mặc định cho các lệnh khác |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Mời ai đó vào không gian làm việc mặc định, hoặc `--org` (vai trò mặc định là `member`) |
| `casama invite accept <token>` | Tham gia không gian làm việc bằng token mời |
| `casama org members` | Thành viên trong không gian làm việc và vai trò của họ |
| `casama org invites` | Lời mời qua email đang chờ |
| `casama org invite-resend <invite id>` | Gửi lại email mời đang chờ |
| `casama org invite-revoke <invite id> [--yes]` | Hủy lời mời đang chờ |
| `casama org invite-batch <file> [--role member\|admin]` | Mời nhiều người từ một tệp chứa địa chỉ email |
| `casama org invite-links` | Liên kết mời mọi người có thể dùng để tham gia |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Tạo liên kết mời |
| `casama org invite-link-delete <link id> [--yes]` | Tắt liên kết mời |
| `casama org requests` | Người đang chờ tham gia qua liên kết cần phê duyệt |
| `casama org request <request id> approve\|deny` | Phê duyệt hoặc từ chối yêu cầu tham gia |
| `casama org rename <new name>` | Đổi tên không gian làm việc |
| `casama org settings [key=value ...]` | Hiển thị cài đặt của không gian làm việc, hoặc thay đổi một vài cài đặt |
| `casama org mcp-keys` | Khóa mà công cụ khác dùng để truy cập không gian làm việc qua MCP |
| `casama org mcp-key-create <name>` | Tạo khóa MCP. Khóa chỉ hiện một lần. |
| `casama org mcp-key-delete <key id> [--yes]` | Thu hồi khóa MCP; công cụ đang dùng khóa sẽ ngừng hoạt động |
| `casama org git-sync` | Hiển thị trạng thái đồng bộ Git của các tệp không gian làm việc |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Đặt hoặc đổi repo Git mà các tệp không gian làm việc đồng bộ cùng |
| `casama org git-sync-run` | Đồng bộ với Git ngay |
| `casama org git-sync-off [--yes]` | Gỡ thiết lập đồng bộ Git |
| `casama org encryption` | Hiển thị trạng thái mã hóa của không gian làm việc. Thay đổi khóa chỉ làm được qua API. |

Mọi lệnh `org` trừ `list`, `create` và `use` đều nhận `--org`. Khi máy chủ không có nhà cung cấp email, `org invite` in ra dòng `casama invite accept <token>` để bạn tự gửi cho người được mời.

### Khóa mô hình: `credential`

Khóa mô hình được lưu trong kho bí mật của máy chủ và không bao giờ hiện lại. `key` là bí danh của `credential`.

| Lệnh | Chức năng |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Thêm khóa. Hỏi khóa (hoặc đọc `CASAMA_MODEL_KEY`) khi thiếu `--key`. `--label` mặc định là `Default`. |
| `casama credential list` | Các khóa trong không gian làm việc: id, nhà cung cấp, nhãn, 4 ký tự cuối và trạng thái kiểm tra. Gói ChatGPT thì hiển thị tài khoản và trạng thái. |
| `casama credential test <id> [--model <model>]` | Kiểm tra khóa bằng một lệnh gọi một token. Thoát với mã 1 nếu thất bại. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Kết nối gói ChatGPT của bạn trong trình duyệt để bot chạy trên gói đó thay vì khóa API. Chỉ bạn dùng được gói này. `--no-browser` chỉ in ra liên kết. |
| `casama credential remove <id>` | Xóa khóa (lượt đăng nhập ChatGPT sẽ bị thu hồi trước) |

`add`, `list` và `chatgpt` nhận `--org`. `--provider` là một trong: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Với `openai_compatible`, truyền `--base-url` (ví dụ `http://localhost:11434/v1`); khóa là tùy chọn. Kết nối `chatgpt` bằng `credential chatgpt`, không dùng `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Bot: `bot`

| Lệnh | Chức năng |
| --- | --- |
| `casama bot list` | Các bot bạn được dùng: id, tên, trạng thái, mô hình chính và phạm vi hiển thị |
| `casama bot create <name> --credential <id> [options]` | Tạo bot |
| `casama bot show <bot>` | Mô hình, mức tự chủ, ngân sách, phạm vi hiển thị và hình mẫu của bot |
| `casama bot export <bot> [--out <file>] [--memories]` | Bot dưới dạng tệp có thể chia sẻ. Tệp không chứa khóa, và chỉ có ký ức khi dùng `--memories`. In ra màn hình nếu không có `--out`. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Tạo bot từ tệp do `bot export` tạo ra. Ký ức và quy trình đi kèm trừ khi bạn tắt chúng. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Tạo liên kết cho người khác thêm một bản sao của bot. Mặc định dùng được 30 ngày (1 đến 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Hiển thị tin chủ động của bot, hoặc thay đổi chúng: giờ gửi bản tóm tắt hằng ngày, tần suất quét (1 đến 24 giờ) và mức chi tối đa mỗi ngày (tới 100) |
| `casama bot starters <bot>` | Các tin nhắn đầu tiên được gợi ý cho cuộc trò chuyện trống của bot |

Tùy chọn cho `bot create`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `-k`, `--credential <id>` | Khóa mô hình cho các mô hình của bot (bắt buộc) |
| `-m`, `--model <model>` | Mô hình chính. Mặc định là mô hình mặc định của máy chủ cho nhà cung cấp của khóa, hoặc, khi không có (gói ChatGPT, endpoint tùy chỉnh), là mô hình đầu tiên khóa liệt kê. |
| `--fallback <model>` | Mô hình dự phòng trên cùng khóa; lặp lại để thêm nhiều mô hình, theo thứ tự |
| `--cheap-model <model>` | Mô hình rẻ hơn cho tóm tắt, trí nhớ và tin chủ động. Không có tùy chọn này, tóm tắt và trí nhớ dùng mô hình nhỏ của nhà cung cấp (nếu không có thì dùng mô hình chính) và tin chủ động dùng mô hình chính. |
| `--persona <text>` | Hướng dẫn, hoặc `@file.md` để đọc từ tệp |
| `--autonomy <level>` | `ask_always`, `ask_risky` (mặc định) hoặc `autonomous` |
| `--private` | Chỉ bạn xem và dùng được bot |
| `--run-budget <usd>` | Mức chi tối đa cho một lượt chạy |
| `--daily-budget <usd>` | Mức chi tối đa của bot trong một ngày |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Trò chuyện: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Khi có tin nhắn, `chat` gửi tin nhắn, stream lượt chạy rồi thoát. Khi không có, lệnh mở cuộc trò chuyện tương tác; một dòng trống, `/exit` hoặc `/quit` sẽ kết thúc. Mỗi lần gọi bắt đầu một cuộc trò chuyện mới và in id của nó; truyền `-c <id>` (`--conversation`) để tiếp tục một cuộc trò chuyện.

Câu trả lời ra stdout. Các bước công cụ (`→ tool`, `✓ result`, `✗ error`), ký ức, kỹ năng và tóm tắt chi phí ra stderr, nên bạn có thể pipe riêng câu trả lời:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

Trong terminal, nhấn Ctrl+C một lần để hủy lượt chạy, hai lần để thoát. (Trên Windows, Ctrl+C thoát CLI mà không hủy lượt chạy; hãy dùng `casama runs cancel`.)

### Cuộc trò chuyện: `chats`

| Lệnh | Chức năng |
| --- | --- |
| `casama chats list <bot>` | Các cuộc trò chuyện của bot, mới nhất trước |
| `casama chats show <conversation id> [--limit <n>]` | In một cuộc trò chuyện: ai, khi nào và đã nói gì. `-n` là dạng ngắn của `--limit`: chỉ `n` tin nhắn mới nhất. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Tải cuộc trò chuyện xuống (mặc định Markdown). In ra màn hình nếu không có `--out`. |
| `casama chats rename <conversation id> <title>` | Đặt tiêu đề mới cho cuộc trò chuyện |
| `casama chats share <conversation id> [--stop]` | Tạo liên kết công khai chỉ đọc; `--stop` làm liên kết ngừng hoạt động |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Sửa tin nhắn đã gửi. Cuộc trò chuyện rẽ nhánh tại đó và bot trả lời lại. |
| `casama chats branch <conversation id> --from <message id>` | Chuyển sang nhánh chứa một tin nhắn (nhánh được tạo khi sửa tin nhắn) |
| `casama chats message-delete <conversation id> <message id> --yes` | Xóa một tin nhắn |
| `casama chats delete <conversation id> --yes` | Xóa một cuộc trò chuyện |
| `casama chats clear <bot> --yes` | Xóa mọi cuộc trò chuyện của một bot |

`list` và `clear` nhận `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Lượt chạy: `runs`

| Lệnh | Chức năng |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Stream sự kiện của lượt chạy cho đến khi kết thúc, bắt đầu sau `seq` (mặc định 0) |
| `casama runs cancel <run id>` | Hủy lượt chạy cùng các lượt chạy phụ nó đã khởi động |
| `casama runs show <run id>` | Một lượt chạy: trạng thái, bot, thời gian và chi phí |
| `casama runs usage <run id>` | Lượt chạy đã dùng gì và tốn bao nhiêu |

`runs watch` bắt kịp các sự kiện bạn đã bỏ lỡ, rồi theo dõi trực tiếp, và tự kết nối lại nếu mất kết nối.

### Phê duyệt: `approvals`

| Lệnh | Chức năng |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Các phê duyệt mà bot đang yêu cầu (mặc định `pending`) |
| `casama approvals approve <approval id> [--always]` | Cho phép điều bot đang xin làm; `--always` cho phép luôn công cụ đó từ giờ trở đi |
| `casama approvals deny <approval id>` | Từ chối |

### Quy trình: `routines`

| Lệnh | Chức năng |
| --- | --- |
| `casama routines list [--bot <bot>]` | Các quy trình trong không gian làm việc, hoặc của một bot |
| `casama routines show <routine id>` | Một quy trình: lịch, trạng thái và hướng dẫn |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Tạo quy trình cho bot |
| `casama routines edit <routine id> [options]` | Thay đổi quy trình. Chỉ những tùy chọn bạn truyền mới thay đổi. |
| `casama routines run <routine id> [--watch]` | Chạy quy trình ngay; `-w` stream lượt chạy cho đến khi kết thúc |
| `casama routines delete <routine id> --yes` | Xóa quy trình |

Tùy chọn cho `routines create` và `routines edit`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `--name <name>` | Tên quy trình |
| `--schedule <cron>` | Lịch cron, ví dụ `"0 9 * * 1-5"` (ngày thường lúc 9 giờ) |
| `--at <time>` | Thay vào đó chạy một lần vào thời điểm này, ví dụ `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Việc bot cần làm, hoặc `@file` |
| `--timezone <zone>` | Múi giờ IANA, ví dụ `Europe/Berlin` |
| `--ends-at <date>` | Dừng sau ngày này |
| `--max-runs <n>` | Dừng sau chừng này lượt chạy |
| `--notify`, `--no-notify` | Thông báo cho bạn khi xong |
| `--enable`, `--disable` | Chỉ với `edit`: bật hoặc tắt quy trình |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Việc: `tasks`

| Lệnh | Chức năng |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Các việc trong không gian làm việc. Việc đã xong bị ẩn trừ khi bạn truyền `--all`. `-s` là dạng ngắn của `--status`. |
| `casama tasks add <title> [options]` | Thêm việc |
| `casama tasks edit <id> [options]` | Thay đổi việc. Chỉ những tùy chọn bạn truyền mới thay đổi. |
| `casama tasks done <id>` | Đánh dấu việc đã xong |
| `casama tasks comment <id> <text>` | Thêm bình luận |
| `casama tasks comments <id>` | Hiển thị bình luận của việc |
| `casama tasks delete <id> --yes` | Xóa việc cùng các bình luận |

Tùy chọn cho `tasks add` và `tasks edit`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `--title <title>` | Chỉ với `edit`: tiêu đề mới |
| `--bot <bot>` | Giao việc cho bot này (tên hoặc id) |
| `--due <date>` | Hạn chót, ví dụ `2026-12-01` |
| `--notes <text>` | Chi tiết, hoặc `@file` |
| `--status <status>` | `todo` (mặc định cho `add`), `in_progress`, `in_review`, `blocked` hoặc `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` hoặc `none` |
| `--label <label>` | Chỉ với `add`: một nhãn; lặp lại để thêm nhiều nhãn |
| `--done` | Chỉ với `edit`: đánh dấu đã xong |

### Trình theo dõi: `watchers`

Trình theo dõi kiểm tra một trang và đánh thức bot khi trang thay đổi.

| Lệnh | Chức năng |
| --- | --- |
| `casama watchers list <bot>` | Các trình theo dõi của bot |
| `casama watchers add <bot> <url> [options]` | Theo dõi một trang |
| `casama watchers edit <id> --pause\|--resume` | Tạm ngừng kiểm tra, hoặc bắt đầu lại |
| `casama watchers delete <id> --yes` | Dừng và xóa trình theo dõi |

Tùy chọn cho `watchers add`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `--name <name>` | Tên cho trình theo dõi (mặc định: địa chỉ) |
| `--anchor <text>` | So sánh từ đoạn văn bản này trở đi (một nhãn ngay trước phần quan trọng) |
| `--chars <n>` | Số ký tự sau mốc cần so sánh |
| `--condition <words>` | Mô tả bằng lời thế nào là thay đổi đáng để đánh thức bot |
| `--every <minutes>` | Kiểm tra sau mỗi chừng này phút |
| `--where server\|mine` | `server` đọc trang công khai; `mine` đọc trang cần đăng nhập trong trình duyệt của riêng bạn |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Trí nhớ: `memory`

| Lệnh | Chức năng |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | Các ký ức của bot, ký ức đã ghim trước (đánh dấu `*`). `-s` là dạng ngắn của `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Sửa nội dung một ký ức hoặc ghim nó để bot luôn nhớ |
| `casama memory delete <bot> <memory id> --yes` | Khiến bot quên một ký ức |
| `casama memory import <bot> <file or -> [--dry-run]` | Lưu ký ức từ câu trả lời mà trợ lý khác đưa ra cho `import-prompt`; `-` đọc từ đầu vào chuẩn. `--dry-run` cho biết sẽ lưu những gì mà không lưu gì cả. |
| `casama memory import-prompt` | In ra một prompt để dán vào trợ lý khác (ChatGPT, Claude) để nó liệt kê những gì nó biết về bạn |

### Mức sử dụng: `usage`

| Lệnh | Chức năng |
| --- | --- |
| `casama usage [--period day\|month]` | Chi phí và token theo bot từ đầu ngày hoặc đầu tháng (mặc định `month`). Thời gian máy tính không thuộc bot nào hiện thành dòng riêng. |

### Máy tính: `computer`

Mọi lệnh `computer` trừ `status` đều tác động lên một máy tính: `--computer <id>` (`-c`), hoặc máy tính nhóm của không gian làm việc khi bạn bỏ trống. Tất cả đều nhận `--org`.

| Lệnh | Chức năng |
| --- | --- |
| `casama computer status` | Các máy tính trong không gian làm việc: id, tên, trạng thái, cấu hình và hoạt động gần nhất |
| `casama computer start` | Khởi động máy tính, hoặc đánh thức nó khỏi chế độ ngủ |
| `casama computer stop` | Lưu tệp vào bộ lưu trữ và cho máy tính ngủ |
| `casama computer shell` | Mở terminal tương tác trong máy tính; gõ `exit` để thoát |
| `casama computer files ls [path]` | Liệt kê một thư mục |
| `casama computer files get <path> [-O <local file>]` | Tải tệp ra stdout, hoặc vào tệp với `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Tải tệp lên |
| `casama computer files rm <path>` | Xóa tệp |
| `casama computer checkpoints` | Các điểm khôi phục, mới nhất trước |
| `casama computer restore <checkpoint id>` | Quay về một điểm khôi phục. Thao tác này thay thế các tệp trên máy tính. |
| `casama computer checkpoint [--label <name>]` | Tạo điểm khôi phục ngay (nhãn mặc định `Saved from the CLI`) |
| `casama computer restart` | Ngủ rồi khởi động lại. Tệp được giữ nguyên. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Đặt lại về hệ thống mới tinh, giữ lại tệp của bạn. `--erase` xóa luôn thư mục home, như một máy tính mới. Một điểm khôi phục được lưu trước, trừ khi có `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Khởi động lại trên hệ thống mới hơn ngay. Tệp được giữ nguyên; các cửa sổ và chương trình đang mở sẽ đóng. `--force` khởi động lại ngay cả khi đang có lệnh chạy. |
| `casama computer processes` | Các chương trình đang chạy trên máy tính |
| `casama computer kill <pid>` | Dừng một chương trình theo PID (xem `processes`) |
| `casama computer screenshot [-O <file>]` | Lưu ảnh chụp màn hình (mặc định `screenshot.png`) |
| `casama computer vitals` | Mức dùng CPU, bộ nhớ và ổ đĩa hiện tại |
| `casama computer storage` | Dung lượng ổ đĩa đã dùng, theo danh mục |
| `casama computer storage-clean [--yes]` | Giải phóng dung lượng bằng cách xóa bộ nhớ đệm và tệp tạm (không bao giờ xóa `~/workspace`) |
| `casama computer history` | Những gì đã xảy ra với máy tính, mới nhất trước |
| `casama computer usage` | Thời gian máy tính và chi phí trong tháng này |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Xem [Máy tính](/guide/computers) để biết máy tính của bot là gì.

### Kỹ năng: `skills`

| Lệnh | Chức năng |
| --- | --- |
| `casama skills catalog [query]` | Các kỹ năng bạn có thể cài; thêm từ khóa để tìm |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Cài kỹ năng từ danh mục, hoặc kỹ năng từ URL GitHub. `--bot` chỉ cài cho một bot; `--gallery` nghĩa là id là id trong Kho mẫu. Kỹ năng từ GitHub sẽ hiện bản xem trước; `--yes` để cài. |
| `casama skills stats <skill id>` | Tần suất kỹ năng được dùng và tỷ lệ thành công |
| `casama skills update <skill id> [--yes]` | Hiển thị bản cập nhật đang chờ của kỹ năng; `--yes` để áp dụng |

### Plugin: `plugins`

Plugin đưa kỹ năng và công cụ từ một repo Git vào bot. Xem [Plugin](/develop/plugins).

| Lệnh | Chức năng |
| --- | --- |
| `casama plugins list --bot <bot>` | Các plugin đã cài trên bot |
| `casama plugins preview <git url> [--commit <sha>]` | Plugin sẽ cài những gì và truy cập được những gì |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Cài plugin. Lệnh hiện bản xem trước trước; `--yes` để cài. `--secret NAME` không kèm giá trị sẽ hỏi giá trị. `--device` chạy plugin trên máy tính của riêng bạn. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Hiển thị những gì bản cập nhật thay đổi; `--yes` để áp dụng |
| `casama plugins settings <plugin id> key=value...` | Thay đổi cài đặt của plugin |
| `casama plugins remove <plugin id> --yes` | Gỡ plugin khỏi bot |

### Ứng dụng: `apps`

| Lệnh | Chức năng |
| --- | --- |
| `casama apps list [--connected]` | Các ứng dụng bạn có thể kết nối (Slack, GitHub, ...) và ứng dụng nào đã kết nối; `--connected` chỉ hiện các kết nối của bạn, kèm id |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Kết nối ứng dụng. Trang đăng nhập mở trong trình duyệt và lệnh chờ tối đa 3 phút. Phương thức mặc định là phương thức tốt nhất ứng dụng hỗ trợ; nếu không có `--api-key`, lệnh sẽ hỏi. |
| `casama apps test <connection id \| app id \| name>` | Kiểm tra kết nối có hoạt động không và liệt kê công cụ của nó |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Đổi mức rủi ro của một công cụ để bot hỏi trước; lặp lại `--risk` cho nhiều công cụ |
| `casama apps remove <connection> --yes` | Ngắt kết nối ứng dụng |

### Bí mật: `secrets`

Bí mật là khóa API và mật khẩu mà bot có thể dùng. CLI không bao giờ hiển thị giá trị của chúng.

| Lệnh | Chức năng |
| --- | --- |
| `casama secrets list` | Tên bí mật và nơi được phép dùng |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Lưu bí mật. `--host` là host bí mật được phép gửi tới; lặp lại để thêm nhiều host. `--bot` giới hạn cho một bot (mặc định: tất cả); lặp lại để thêm nhiều bot. `--kind totp` lưu seed xác thực hai bước. Không có `--value`, lệnh sẽ hỏi và không hiển thị gì khi bạn gõ. |
| `casama secrets remove <id \| name> --yes` | Xóa bí mật |
| `casama secrets requests [--all]` | Các bí mật bot đang xin bạn; `--all` gồm cả yêu cầu đã trả lời và đã hết hạn |
| `casama secrets fulfill <request id> [--value <secret>]` | Đưa cho bot bí mật nó đã xin. Không có `--value`, lệnh sẽ hỏi. |
| `casama secrets decline <request id>` | Từ chối bot |

### Kiến thức: `knowledge`

Nguồn kiến thức là các trang web, repo và tệp mà bot có thể tìm kiếm.

| Lệnh | Chức năng |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Các nguồn kiến thức của không gian làm việc, hoặc của một bot |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Thêm nguồn |
| `casama knowledge sync <id>` | Đọc lại nguồn ngay |
| `casama knowledge remove <id> --yes` | Xóa nguồn và những gì đã đọc từ nguồn đó |

Tùy chọn cho `knowledge add`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `-b`, `--bot <bot>` | Chỉ cấp nguồn cho một bot (mặc định: cả không gian làm việc) |
| `--url <url>` | Trang web cần đọc |
| `--max-pages <n>` | Số trang cần đọc từ trang web |
| `--repo <url>` | URL của một repo GitHub |
| `--sync-every-hours <n>` | Tần suất đọc lại repo |
| `-f`, `--file <file>` | Tệp cần tải lên; lặp lại để thêm nhiều tệp |
| `--integration <id>` | Id kết nối để đọc từ đó, dùng cùng `--documents` |
| `--documents <json>` | Danh sách JSON gồm `{tool, args, title}`, hoặc `@file` |

### Kênh: `channels`

Kênh là nơi có thể liên lạc với bot.

| Lệnh | Chức năng |
| --- | --- |
| `casama channels list --bot <bot>` | Các kênh của bot |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Thêm kênh. `<kind>` là `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` hoặc `jira`. Mỗi tùy chọn có thể lặp lại; `--secret key` không kèm giá trị sẽ hỏi giá trị. Với Slack, dùng `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Kết nối bot với Slack. Lệnh mở trang cài đặt của Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Đổi tên kênh, thay danh sách người gửi được phép, hoặc bật/tắt kênh |
| `casama channels events <id>` | Các tin nhắn gần đây đi vào và đi ra khỏi kênh |
| `casama channels remove <id> --yes` | Xóa kênh |

### Dự án: `projects`

Dự án có mục tiêu, kế hoạch và các cột mốc mà một bot chủ trì lần lượt thực hiện.

| Lệnh | Chức năng |
| --- | --- |
| `casama projects list` | Các dự án của không gian làm việc |
| `casama projects show <project id>` | Một dự án kèm kế hoạch và các cột mốc |
| `casama projects create <name> --bot <bot> [options]` | Bắt đầu dự án do một bot chủ trì |
| `casama projects edit <project id> [options]` | Thay đổi dự án. Chỉ những tùy chọn bạn truyền mới thay đổi. |
| `casama projects approve-plan <project id>` | Phê duyệt kế hoạch đề xuất để bot bắt đầu làm |
| `casama projects signoff <project id> <milestone id>` | Xác nhận hoàn thành một cột mốc đã xong |

Tùy chọn cho `projects create` và `projects edit`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `--title <title>` | Chỉ với `edit`: tên mới |
| `--status <status>` | Chỉ với `edit`: `active`, `paused`, `cancelled` hoặc `done` |
| `--goal <text>` | Mục đích của dự án, hoặc `@file` |
| `--done <text>` | Khi nào được coi là xong, hoặc `@file` |
| `--plan <markdown>` | Chỉ với `edit`: kế hoạch, hoặc `@file` |
| `--budget <usd>` | Hạn mức chi tiêu tính bằng USD |
| `--deadline <date>` | Hạn chót, ví dụ `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Để bot tiếp tục làm mà không cần hỏi |

### Thư viện: `library`

Thư viện chứa các tệp và trang mà bot của bạn đã tạo.

| Lệnh | Chức năng |
| --- | --- |
| `casama library list [options]` | Các tệp và trang bot đã tạo |
| `casama library show <id>` | Chi tiết của một tệp hoặc trang |
| `casama library download <id> [--out <path>]` | Lưu tệp hoặc trang về máy tính này. `-O` là dạng ngắn của `--out`: một tệp hoặc thư mục (mặc định: tên của mục, trong thư mục hiện tại). |
| `casama library duplicate <id>` | Tạo bản sao |
| `casama library rename <id> <new title>` | Đặt tiêu đề mới |
| `casama library delete <id> --yes` | Xóa mục. Có thể khôi phục trong 30 ngày, sau đó mục bị xóa hẳn. |
| `casama library restore <id>` | Khôi phục mục đã xóa trong 30 ngày qua (xem `list --deleted`) |

Tùy chọn cho `library list`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `--project <id>` | Chỉ dự án này |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` hoặc `file` |
| `-s`, `--search <words>` | Tìm trong tiêu đề |
| `--bot <bot>` | Chỉ những gì bot này tạo |
| `--deleted` | Hiển thị những gì đã xóa trong 30 ngày qua |
| `--limit <n>` | Số lượng, từ 1 đến 100 |

### Thanh toán: `billing`

| Lệnh | Chức năng |
| --- | --- |
| `casama billing show` | Gói, chu kỳ, số suất và tín dụng |
| `casama billing usage` | Mức sử dụng tính phí của tháng này và các giao dịch tín dụng gần đây |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Bắt đầu thanh toán cho một gói (chu kỳ mặc định là `monthly`). Đổi gói có thể phát sinh phí, nên nếu không có `--yes`, lệnh chỉ cho biết điều gì sẽ xảy ra. Lệnh mở trang thanh toán trừ khi có `--no-browser`. |
| `casama billing portal [--no-browser]` | Mở trang quản lý phương thức thanh toán và hóa đơn. Với `--no-browser`, lệnh chỉ in ra liên kết. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Quy trình và kỹ năng dưới dạng tệp: `files`

| Lệnh | Chức năng |
| --- | --- |
| `casama files export <folder>` | Ghi quy trình và kỹ năng của không gian làm việc vào một thư mục |
| `casama files import <folder> [--dry-run]` | Tạo và cập nhật quy trình và kỹ năng từ một thư mục. Thoát với mã 1 nếu có tệp nào bị lỗi. |

Cả hai lệnh dành cho quản trị viên không gian làm việc. `import` bỏ qua các tệp và thư mục có tên bắt đầu bằng `.` (nên `.git` an toàn), không bao giờ xóa gì, và in `+` cho mục được tạo, `~` cho mục được cập nhật và `!` cho lỗi. Xem [Quy trình và kỹ năng dưới dạng tệp](/develop/workspace-files) để biết định dạng.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Trang web và tên miền: `sites` và `domains`

| Lệnh | Chức năng |
| --- | --- |
| `casama sites list` | Các trang web đã xuất bản của không gian làm việc |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Đưa một trang lên web tại `<name>.<sites zone>`; trang trở thành công khai |
| `casama sites unpublish <page id>` | Gỡ khỏi web; trang trở lại riêng tư |
| `casama domains list` | Các tên miền và trạng thái của chúng |
| `casama domains show <domain>` | Host, trạng thái và các bản ghi DNS cần thêm, kèm những gì DNS đang hiển thị |
| `casama domains connect <name> [--page <page id>]` | Kết nối tên miền bạn sở hữu (quản trị viên) và in các bản ghi cần thêm |
| `casama domains check <domain>` | Kiểm tra DNS và chứng chỉ ngay |
| `casama domains disconnect <domain>` | Ngắt kết nối tên miền; tên miền đã mua vẫn được giữ đăng ký |

`<domain>` là tên hoặc id. Mua, gia hạn và chuyển tên miền đi nơi khác được thực hiện trong ứng dụng. Xem [Trang web và tên miền](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Tự lưu trữ: `selfhost`

`selfhost` cài đặt và chạy máy chủ [tự lưu trữ](/self-hosting/) bằng Docker Compose. Lệnh không cần mã nguồn: `install` tải bản phát hành về. Chạy các lệnh khác từ thư mục cài đặt, hoặc trỏ tới thư mục đó bằng `--dir <path>` (hoặc `CASAMA_SELFHOST_DIR`). `--dir` đặt ngay sau `selfhost`: `casama selfhost --dir /srv/casama status`. Khi bật truy cập từ xa, `up`, `down`, `status` và `logs` bao gồm cả connector của Casama Link (dịch vụ tên `connector`).

| Lệnh | Chức năng |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Tải bản phát hành mới nhất, ghi cài đặt và bí mật, kéo image về và khởi động máy chủ |
| `casama selfhost update` | Sao lưu, cài bản phát hành mới nhất và kiểm tra tình trạng; quay về image trước đó nếu kiểm tra thất bại |
| `casama selfhost license` | Xem giấy phép của máy chủ, hoặc cấp giấy phép cho nó. Xem [Giấy phép](/self-hosting/licenses) |
| `casama selfhost license personal` | Nhận giấy phép cá nhân miễn phí bằng tài khoản Casama của bạn |
| `casama selfhost cloud-models on [--workspace <name>]` | Chạy bot của máy chủ trên các mô hình của Casama Cloud, do một trong các không gian làm việc Casama của bạn chi trả. Cần CLI đăng nhập vào máy chủ với tư cách quản trị viên |
| `casama selfhost cloud-models status` / `off` | Máy chủ có dùng mô hình của Casama Cloud hay không và ai trả tiền; `off` đưa từng bot về lại khóa nó dùng trước đó |
| `casama selfhost up` | Khởi động stack |
| `casama selfhost down` | Dừng stack; dữ liệu được giữ lại |
| `casama selfhost status` | Các dịch vụ và tình trạng của chúng |
| `casama selfhost logs [service...] [-f]` | 200 dòng log cuối (dịch vụ mặc định: `api` và `worker`); `-f` để theo dõi liên tục |
| `casama selfhost backup [options]` | Sao lưu cơ sở dữ liệu, khóa Vault của nó, bản lưu trữ máy tính, tệp của Thư viện và `.env` vào một thư mục có dấu thời gian |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Khôi phục bản sao lưu. Thao tác này thay thế dữ liệu hiện tại. |
| `casama selfhost remote on [options]` | Cấp cho máy chủ trên máy tính của bạn một địa chỉ mà điện thoại truy cập được, qua Casama Link: không cần tên miền, không cần mở cổng. Phê duyệt một mã trong trình duyệt; stack khởi động lại với địa chỉ mới. |
| `casama selfhost remote off [-v]` | Quay lại chỉ dùng trên máy tính này. Liên kết và địa chỉ được giữ cho lần sau. |
| `casama selfhost remote status` | Địa chỉ, có phản hồi từ bên ngoài hay không và, nếu không, bị chặn ở đâu |
| `casama selfhost remote link [options]` | Liên kết máy chủ có tên miền riêng với Casama Cloud, để thông báo của nó tới được ứng dụng tải từ App Store và Google Play. Không tạo địa chỉ nào. |

Tùy chọn cho `remote on` và `remote link`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `--name <name>` | Tên gọi máy chủ này trong Casama Cloud (mặc định: tên của máy này) |
| `--relink` | Liên kết lại ngay cả khi máy chủ này đã có khóa |
| `--no-browser` | Chỉ in liên kết; không thử mở trình duyệt |
| `-v`, `--verbose` | Hiển thị đầu ra của trình cài đặt trong khi máy chủ khởi động lại |
| `--cloud <url>` | Địa chỉ Casama Cloud, dành cho đám mây bạn tự vận hành (hoặc `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Chỉ với `remote on`. Cho phép người bạn đã mời tạo tài khoản khi truy cập từ xa đang bật, hoặc đóng đăng ký. Nếu bỏ trống: đóng với địa chỉ mới, giữ nguyên với địa chỉ đã bật. |

`remote on` cần stack đang chạy và tài khoản của bạn đã có trên máy chủ: truy cập từ xa sẽ đóng đăng ký, và trước đó, tài khoản đầu tiên đăng ký sẽ sở hữu máy chủ. Hãy tạo tài khoản trước trong ứng dụng hoặc bằng `casama signup`. Xem [Dùng máy chủ trên điện thoại](/self-hosting/remote-access) để biết thêm.

Tùy chọn của `install`: `--domain` (tên miền công khai với HTTPS tự động) hoặc `--local` (chỉ máy này, HTTP thường). Xem [Cài trên máy chủ](/self-hosting/server).

Tùy chọn của `backup`:

| Tùy chọn | Ý nghĩa |
| --- | --- |
| `--out <folder>` | Nơi lưu bản sao lưu (mặc định `casama-backups`) |
| `--encrypt` | Mã hóa mọi tệp bằng [age](https://age-encryption.org) |
| `--recipient <key>` | Khóa công khai age (`age1...`) hoặc khóa công khai SSH dùng để mã hóa; lặp lại để thêm nhiều khóa. Cũng đọc từ `CASAMA_BACKUP_RECIPIENTS` (phân tách bằng dấu phẩy). |
| `--keep <n>` | Chỉ giữ `n` bản sao lưu mới nhất trong `--out` |
| `--keep-days <n>` | Xóa bản sao lưu cũ hơn `n` ngày. Khi dùng cùng `--keep`, bản sao lưu chỉ bị xóa khi nằm ngoài cả hai điều kiện. |

Mã hóa cần cài chương trình `age`. Bản sao lưu đã mã hóa cần `--identity` (tệp identity age của bạn) để khôi phục. Bản sao lưu không có khóa Vault vẫn khôi phục được, nhưng các bí mật đã lưu (khóa mô hình, đăng nhập ứng dụng) phải nhập lại, trừ khi máy mới đã có khóa gốc. Xem [Vận hành](/self-hosting/operations) để biết lịch sao lưu và nâng cấp.

### Bắt đầu dự án: `init`

`init` tạo khung dự án để xây dựng trên Casama, kèm `AGENTS.md` cho coding agent biết quy tắc và giới hạn của định dạng, cách kiểm tra kết quả và tài liệu nằm ở đâu. Lệnh chạy ngoại tuyến và không cần đăng nhập.

| Lệnh | Tạo ra gì |
| --- | --- |
| `casama init plugin [folder]` | Một plugin [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` với máy chủ MCP Node không phụ thuộc thư viện ngoài trong `server/`, một kỹ năng trong `skills/<name>/`, một `README.md` và một GitHub workflow chạy bước kiểm tra plugin |
| `casama init pack [folder]` | Một [bộ gói](/develop/packs): plugin ở trên cộng thêm `com.casama/` với một bot, một quy trình hằng tuần và một câu hỏi |
| `casama init skill [folder]` | Một [kỹ năng](/guide/skills): thư mục chứa `SKILL.md` mang tên của nó |
| `casama init bot [folder]` | Một [mẫu bot](/develop/bot-templates), `<name>.casama-bot.json`, kèm một kỹ năng và một quy trình mẫu |
| `casama init routine [folder]` | Một [tệp quy trình](/develop/workspace-files#routine-files), `<name>.md`, dùng cho `casama files import` |

Thư mục mặc định là thư mục hiện tại, và tên mặc định là tên thư mục, viết thường và nối bằng dấu gạch ngang (`My Plugin` thành `my-plugin`). `--name <name>` (`-n`) đặt tên khác: với plugin hoặc kỹ năng, tên phải hợp lệ sẵn; với bot hoặc quy trình, đó là tên hiển thị, và tệp được đặt theo tên này. `init` không bao giờ ghi đè tệp trừ khi bạn truyền `--force`; nếu không, lệnh không ghi gì và thoát với mã 1. Lệnh in ra các tệp đã ghi và việc cần làm tiếp theo.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Mọi `AGENTS.md` đều trỏ tới [llms.txt](https://docs.casama.ai/llms.txt), phiên bản `.md` của trang liên quan, agent kit của Casama cho Claude Code (`/plugin marketplace add casama-ai/casama`, rồi `/plugin install casama-dev@casama`) và máy chủ MCP tài liệu tại `https://api.casama.ai/mcp/docs`.

### Bắt đầu từ Kho mẫu: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` ghi một bot mẫu từ Kho mẫu thành [mẫu bot](/develop/bot-templates) (`<id>.casama-bot.json` và một `AGENTS.md`), với mọi câu hỏi thiết lập được điền câu trả lời mặc định. `casama init --from-gallery plugin/<id> [folder]` sao chép thư mục của một plugin đã duyệt trong Kho mẫu từ GitHub, đúng tại commit mà Kho mẫu đã duyệt. Thư mục mặc định là id của mục. Giống các lệnh `init` khác, lệnh này không bao giờ ghi đè tệp trừ khi bạn truyền `--force`. Tìm id bằng `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Bộ gói: `packs`

[Bộ gói](/develop/packs) mang bot, kỹ năng, quy trình, ứng dụng và diện mạo vào không gian làm việc chỉ với một lần cài.

| Lệnh | Chức năng |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Hiển thị những gì bộ gói mang lại: bot, kỹ năng, quy trình, ứng dụng, diện mạo, công cụ, câu hỏi, bí mật và những gì nó truy cập được |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Cài bộ gói. Liên kết sẽ cài đúng commit mà bản xem trước hiển thị; thư mục trên máy tính này được gửi dưới dạng tệp. Trả về 202 khi bộ gói trong không gian làm việc đó cần quản trị viên phê duyệt |
| `casama packs list` | Các bộ gói đã cài |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Hiển thị phiên bản mới hơn dưới dạng diff; `--yes` để áp dụng. Những gì bạn đã sửa vẫn được giữ, trừ khi `--take` chỉ định nó |
| `casama packs remove <pack id> [--delete-bots]` | Gỡ bộ gói; bot của nó và những gì bạn đã sửa vẫn được giữ, trừ khi bạn yêu cầu khác |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Biến bot thành thư mục bộ gói, hoặc liên kết chia sẻ dùng trong 30 ngày. Các dòng trông giống khóa được liệt kê; `--share` từ chối chúng trừ khi có `--ignore-findings` |

Tất cả đều nhận `--org` như các lệnh không gian làm việc khác.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### Kho mẫu: `gallery`

| Lệnh | Chức năng |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Tìm trong [Kho mẫu](https://gallery.casama.ai) các kỹ năng, ứng dụng, quy trình, bot, plugin, bộ mẫu và diện mạo. `--type` (`-t`) có thể truyền nhiều lần: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. In ra loại và id, mô tả và trang của từng kết quả. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Tải một bản sao Kho mẫu cho máy chủ không có internet: mọi tệp danh mục, `manifest.json`, `manifest.sig` và tệp của từng mục. |

`mirror` kiểm tra mọi tệp danh mục với SHA-256 trong `manifest.json`, và tệp của từng mục với mã băm trong bản ghi danh mục của nó, trước khi ghi bất cứ thứ gì. Khi có khóa công khai (`--public-key`, hoặc `CASAMA_GALLERY_PUBLIC_KEY`), lệnh còn kiểm tra `manifest.sig`, chữ ký Ed25519 của danh mục, và từ chối nếu chữ ký thiếu hoặc sai. Không có khóa, lệnh báo rằng bản sao chưa được kiểm tra chữ ký. `--json-only` bỏ qua tệp của các mục. Phục vụ thư mục qua HTTP và đặt `GALLERY_URL` của máy chủ thành địa chỉ đó (xem [Cấu hình](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Cả hai lệnh đều không cần đăng nhập. `--gallery <url>` (hoặc `CASAMA_GALLERY_URL`) trỏ chúng, và cả `init --from-gallery`, tới một danh mục khác có cùng cấu trúc.

## Viết script với JSON

Với `--json`, lệnh in kết quả dưới dạng JSON ra stdout, thường chính là nội dung phản hồi của API:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` và `runs watch` in mỗi dòng một phong bì sự kiện lượt chạy (JSON Lines), cùng cấu trúc với [sự kiện của HTTP API](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Lỗi ra stderr dưới dạng `{"error": "<code>", "message": "..."}`. Mã là problem code của API khi có (`forbidden`, `run_finished`, ...), hoặc một mã riêng của CLI: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error`, và `http_<status>` (ví dụ `http_502`: máy chủ trả lỗi không có nội dung problem, thường do proxy hoặc sai địa chỉ). Các lệnh mới hơn thêm `file_not_found` (đối số `@file` hoặc tệp không tồn tại), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` không tìm thấy địa chỉ nào), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` và `connect_expired` (`apps connect`). `selfhost` thêm `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` và `no_account`, còn `selfhost remote` chuyển tiếp mã của Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` thêm `file_exists`. `gallery` và `init --from-gallery` thêm `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` và `plugin_too_big`.
- Các lời nhắc nhập (mật khẩu, mã hai bước) đọc biến môi trường trước, nên script không bao giờ phải chờ nhập: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Biến môi trường

| Biến | Dùng cho |
| --- | --- |
| `CASAMA_API_URL` | Địa chỉ API, khi không có `--api` |
| `CASAMA_CONFIG_DIR` | Thư mục cấu hình thay cho `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` cho `login` và `signup` |
| `CASAMA_PASSWORD` | Mật khẩu cho `login` và `signup` |
| `CASAMA_2FA_CODE` | Mã đăng nhập hai bước cho `login` |
| `CASAMA_MODEL_KEY` | Khóa cho `credential add` |
| `CASAMA_APP_KEY` | Khóa API cho `apps connect --method api_key`, khi không có `--api-key` |
| `CASAMA_SECRET_VALUE` | Giá trị cho `secrets add` và `secrets fulfill`, khi không có `--value` |
| `CASAMA_SELFHOST_DIR` | Thư mục cài đặt cho `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | Người nhận age cho `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | Địa chỉ Casama Cloud cho `selfhost remote`, khi không có `--cloud` |
| `CASAMA_GALLERY_URL` | Địa chỉ Kho mẫu cho `gallery` và `init --from-gallery`, khi không có `--gallery` |
| `CASAMA_GALLERY_PUBLIC_KEY` | Khóa công khai mà `gallery mirror` dùng để kiểm tra `manifest.sig`, khi không có `--public-key` |

## Mã thoát

| Mã | Ý nghĩa |
| --- | --- |
| 0 | Thành công |
| 1 | Lỗi (in ra stderr), lượt chạy thất bại (`chat`, `runs watch`), khóa không hoạt động (`credential test`), hoặc tệp có lỗi (`files import`) |
| 64 | Dùng sai cú pháp: thiếu đối số hoặc tùy chọn không xác định |
| 130 | Bạn đã nhấn Ctrl+C hai lần trong khi lượt chạy đang chạy |

Hầu hết lệnh `selfhost` thoát với mã của chương trình mà chúng chạy (`docker`).

## Liên quan

- [HTTP API](/develop/api): những gì CLI gọi tới
- [Dart SDK](/develop/sdk): thư viện mà CLI được xây dựng trên đó
- [Quy trình và kỹ năng dưới dạng tệp](/develop/workspace-files)
- [Tự lưu trữ](/self-hosting/)
- [Máy tính](/guide/computers)
