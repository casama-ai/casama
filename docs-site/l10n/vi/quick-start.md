# Bắt đầu nhanh

Đăng nhập và giao cho bot đầu tiên của bạn một việc. Khoảng 15 phút.

Casama chạy trên Casama Cloud, hoặc trên máy tính hay máy chủ của riêng bạn. Hầu hết mọi người bắt đầu với Casama Cloud.

Tải [Casama Cloud](https://casama.ai/download) qua ứng dụng hoặc tại [app.casama.ai](https://app.casama.ai), rồi chuyển thẳng đến [bước 5](#_5-meet-your-first-bot). Bạn cũng có thể bắt đầu mà không cần cài gì bằng cách nhắn tin cho [@casama_ai_bot](https://t.me/casama_ai_bot) trên Telegram, gửi email đến **get@casama.app**, hoặc nhắn tin cho Casama trên [Messenger](https://m.me/1539129842611601). Xem [Ứng dụng chat](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Hoặc chạy máy chủ của riêng bạn

Miễn phí cho mục đích cá nhân của một người; mục đích kinh doanh cần [giấy phép](/self-hosting/licenses). Chọn một cách:

- **Trên máy tính của bạn:** trong ứng dụng Mac từ casama.ai, hoặc ứng dụng Windows hay Linux, chọn **Chạy trên máy Mac này** (**Chạy trên máy tính này**) trên màn hình đăng nhập. Xem [Cài đặt trên máy tính của bạn](/self-hosting/desktop). Quá trình thiết lập bao gồm các bước 2 đến 4.
- **Trên máy chủ:** chạy `casama selfhost install --domain casama.example.com` (hoặc `--local`). Xem [Cài đặt trên máy chủ](/self-hosting/server).

## 2. Cài đặt ứng dụng khách

- **Ứng dụng**: iOS, iPadOS, Android, macOS, Windows, Linux và web. Trên Mac, hãy tải ứng dụng từ [casama.ai/download](https://casama.ai/download) thay vì Mac App Store nếu bạn muốn bot dùng máy Mac của bạn hoặc muốn chạy máy chủ trên đó; xem [nên tải ứng dụng Mac nào](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama`, hoặc tải tệp nhị phân từ [trang phát hành](https://github.com/casama-ai/casama-releases/releases). Xem [CLI](/develop/cli).

## 3. Đăng nhập máy chủ của bạn

**Trong ứng dụng:**

1. Chạm **Bắt đầu thôi**.
2. Chạm **Tùy chọn khác**, rồi chạm nút hiển thị máy chủ hiện tại (**Máy chủ:** theo sau là một địa chỉ). Nhập địa chỉ máy chủ của bạn (ví dụ `https://casama.example.com`, hoặc địa chỉ mà `--local` đã in ra) và chạm **Kết nối**.
3. Chạm **Tiếp tục với Email** → **Dùng mật khẩu** → **Người mới? Tạo tài khoản**, rồi nhập email và mật khẩu.

Tài khoản đầu tiên trên máy chủ sẽ trở thành chủ sở hữu của máy chủ.

::: info Liên kết qua email, Google và Apple
Đăng nhập bằng liên kết gửi qua email cần máy chủ gửi được email, còn đăng nhập bằng Google và Apple cần được thiết lập trên máy chủ. Máy chủ mới chưa có cả hai, nên hãy bắt đầu bằng mật khẩu. Xem [Cấu hình](/self-hosting/configuration).
:::

**Với CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Thêm mô hình

Bot cần có mô hình. Trên Casama Cloud, bot đã có sẵn. Trên máy chủ của riêng bạn, mở **Cài đặt** → **Khóa mô hình** và chọn một trong các cách sau:

- **Tiếp tục với ChatGPT** để dùng gói ChatGPT mà bạn đang trả phí. Cách này cần ứng dụng desktop, hoặc `casama credential chatgpt` trong CLI.
- **Thêm khóa** cho OpenRouter, OpenAI, Anthropic, Google hoặc xAI.
- **Thêm khóa** → **OpenAI-compatible server** cho mô hình cục bộ do Ollama, LM Studio hoặc vLLM cung cấp. Hãy dùng địa chỉ mà máy chủ truy cập được: trên máy chủ tự lưu trữ, đó là địa chỉ mạng của máy chạy mô hình thay vì `localhost`, được cho phép bằng `OUTBOUND_ALLOW_CIDRS` (xem [Cấu hình](/self-hosting/configuration)). Gọi mô hình cục bộ không tốn phí.

Với CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Gặp gỡ bot đầu tiên

Lần đầu đăng nhập, ứng dụng hỏi **Bot nên gọi bạn là gì?**, rồi tạo một không gian làm việc đặt theo tên bạn và một bot cá nhân tên là Casama, và mở cuộc chat của bot. Đây là cuộc trò chuyện **Chung** của bot, nơi các câu hỏi nhanh, bản tóm tắt và gợi ý của bot xuất hiện. Cuộc chat bắt đầu trống, với các ô **Kết nối ứng dụng** và vài yêu cầu gợi ý mà bạn có thể chạm vào. Muốn tự thiết lập? Chọn **Thiết lập thủ công** trong lúc không gian làm việc đang được tạo.

Bot đầu tiên của bạn có bật tin chủ động: mỗi sáng bot gửi một bản tóm tắt, và trong ngày bot tìm những việc có thể giúp bạn rồi đưa ra dưới dạng gợi ý để bạn chấp nhận hoặc bỏ qua. Xem [Quy trình và trình kích hoạt](/guide/routines#check-ins).

Với CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Giao việc thật cho bot

Hãy thử một việc cần đến máy tính của bot:

> Tìm năm web framework Rust có nhiều sao nhất trên GitHub, so sánh các bản phát hành mới nhất của chúng, và lưu một bảng vào `frameworks.md`.

Mở máy tính của bot để xem bot làm việc. Khi bot muốn làm điều gì rủi ro, một yêu cầu phê duyệt sẽ xuất hiện trong cuộc chat và dưới dạng thông báo. Những gì bot tạo ra, như bảng ở trên, báo cáo, hình ảnh và trang web, đều được giữ trong [Thư viện](/guide/library).

::: tip Mọi thứ có chạy không?
Casama là phần mềm mã nguồn mở. Nếu thấy hữu ích, một [ngôi sao trên GitHub](https://github.com/casama-ai/casama) sẽ giúp nhiều người hơn biết tới.
:::

## Bước tiếp theo

- Kết nối công cụ của bạn: [Ứng dụng và kết nối](/guide/connections)
- Chạy theo lịch: [Quy trình và trình kích hoạt](/guide/routines)
- Quyết định những gì bot được tự làm: [Mức tự chủ và phê duyệt](/guide/autonomy)
- Mời nhóm của bạn: [Không gian làm việc và nhóm](/guide/workspaces)
- Truy cập bot từ Slack, Teams, Telegram và nhiều nơi khác: [Ứng dụng chat](/guide/chat-apps)
- Dùng bot từ công cụ lập trình của bạn: [Kết nối ứng dụng AI](/guide/mcp)
