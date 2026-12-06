---
description: "Casama là gì: đồng đội AI mã nguồn mở (bot) với máy tính Linux trong sandbox, trí nhớ và lịch trình riêng, luôn hỏi trước khi làm điều gì rủi ro."
---

# Casama là gì

Casama mang đến cho bạn những đồng đội AI, gọi là bot, tiếp tục làm việc sau khi bạn đóng cuộc chat. Mỗi bot có hướng dẫn, trí nhớ, kỹ năng riêng và một máy tính Linux trong sandbox. Bot có thể nghiên cứu, viết, lập trình, duyệt web và chạy tác vụ theo lịch, và hỏi trước khi làm điều gì rủi ro. Dùng Casama trên Casama Cloud, hoặc chạy trên máy tính hay máy chủ của riêng bạn với khóa mô hình của riêng bạn, và truy cập bot từ ứng dụng trên mọi nền tảng, từ terminal, ứng dụng chat hoặc các công cụ lập trình AI của bạn.

Trang này giải thích các ý chính. Để dùng thử, hãy đến [Bắt đầu nhanh](/quick-start), hoặc xem [danh mục đầy đủ các tính năng, có thể tìm kiếm](https://casama.ai/features).

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## Các ý chính

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Không gian làm việc

**Không gian làm việc** chứa các bot, cuộc chat, kết nối và khóa mô hình của bạn. Bạn có thể thuộc về nhiều không gian, chẳng hạn một không gian cá nhân và một không gian cho nhóm. Mỗi người trong không gian làm việc có một vai trò (chủ sở hữu, quản trị viên hoặc thành viên) quyết định những gì họ được thay đổi. Xem [Không gian làm việc và nhóm](/guide/workspaces).

### Bot

**Bot** là một đồng đội có:

- **Hướng dẫn**: bot là ai và làm việc thế nào, do bạn viết, bắt đầu từ một hình mẫu, hoặc do chính bot đề xuất trong một buổi phỏng vấn thiết lập ngắn.
- **Một mô hình**: bất kỳ mô hình nào bạn có khóa (kể cả mô hình cục bộ hoặc gói ChatGPT), với mô hình dự phòng nếu một mô hình không khả dụng. Trên Casama Cloud, Casama chọn mô hình.
- **Trí nhớ**: các thông tin và sở thích bot lưu lại trong lúc làm việc và nhớ lại trong các cuộc chat sau.
- **Kỹ năng**: hướng dẫn dùng lại được cho các tác vụ bot thường làm, được tải khi có liên quan.
- **Một máy tính**: máy riêng trong sandbox để làm việc với tệp, mã và web.
- **Giới hạn**: mức tự chủ, ngân sách và các công cụ bot được dùng.

Xem [Bot và mô hình](/guide/bots).

### Cuộc chat và lượt chạy

Bạn nói chuyện với bot trong một **cuộc chat**. Mỗi bot có một cuộc trò chuyện chính với bạn, gọi là **Chung**, nơi các câu hỏi nhanh, tóm tắt sáng, kết quả quy trình và gợi ý của bot xuất hiện. Các phần việc lớn hơn có **chủ đề** riêng, và khi xong sẽ đăng kết quả một dòng về Chung. Xem [Chat với bot](/guide/chat).

Mỗi lần bot làm việc gì đó, từ một tin nhắn, một lịch hoặc một webhook, bot bắt đầu một **lượt chạy**. Lượt chạy là một chuỗi bước: mô hình suy nghĩ, gọi công cụ, đọc kết quả và trả lời. Mọi bước đều được ghi lại trong dòng thời gian của lượt chạy, nên bạn có thể thấy bot đã làm gì, tốn bao nhiêu và vì sao. Lượt chạy vẫn tồn tại qua các lần khởi động lại: nếu máy chủ dừng giữa chừng, lượt chạy tiếp tục từ bước đã hoàn tất gần nhất.

### Công cụ và rủi ro

Bot hành động thông qua **công cụ**: lệnh shell, tệp, trình duyệt, trí nhớ, kết nối ứng dụng, máy chủ MCP và nhiều thứ khác. Mỗi công cụ có một mức rủi ro (thấp, vừa hoặc cao). Cài đặt **mức tự chủ** của bot quyết định hành động nào bot tự làm và hành động nào phải chờ bạn **phê duyệt**. Yêu cầu phê duyệt đến với bạn trong ứng dụng, kèm thông báo đẩy, và trong Telegram và Slack dưới dạng nút trong cuộc chat. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

### Máy tính

Mỗi bot làm việc trên một **máy tính**: một máy Linux biệt lập có shell, tệp và trình duyệt, và có thể có cả màn hình desktop đầy đủ. Máy tính ngủ khi không dùng và thức dậy với mọi thứ còn nguyên. Bạn có thể xem trực tiếp, giành quyền điều khiển, và khôi phục điểm khôi phục được tạo trước một lệnh phá hủy dữ liệu. Bot cũng có thể duyệt web ngay trong ứng dụng Casama trên điện thoại, máy Mac hoặc máy tính Linux của bạn trong lúc bạn xem, hoặc làm việc trên máy của chính bạn thông qua ứng dụng desktop. Xem [Máy tính](/guide/computers), [Trình duyệt trong ứng dụng](/guide/in-app-browser) và [Máy tính của bạn](/guide/companion).

### Quy trình và tin chủ động

**Quy trình** bắt đầu một lượt chạy mà không cần bạn: theo lịch, khi có webhook đến, trước hoặc sau một cuộc họp, khi có tin nhắn đến, hoặc khi điện thoại báo bạn đã đến một nơi nào đó. Quy trình có thể dừng vào một ngày nhất định hoặc sau một số lượt chạy.

**Tin chủ động** cho phép bot liên hệ trước. Bot gửi tóm tắt sáng, xem qua thư và lịch đã kết nối của bạn trong ngày, và đưa ra những việc nó có thể làm dưới dạng gợi ý với nút **Làm ngay** và **Để sau**. Bot đầu tiên của bạn có bật tính năng này, và các thông báo không khẩn cấp sẽ chờ qua giờ yên lặng (mặc định từ 22:00 đến 07:00). Xem [Quy trình và trình kích hoạt](/guide/routines) và [Thông báo và sự chú ý](/guide/attention).

### Thư viện và dự án

Mọi thứ bot giao cho bạn, như trang web và trò chơi, báo cáo, tài liệu, hình ảnh, video và âm thanh, đều được giữ trong **Thư viện**, có phiên bản, tìm kiếm và liên kết chia sẻ. Một **dự án** giữ một phần việc ở cùng một chỗ: cuộc chat, kế hoạch, việc cần làm và những gì đã được tạo cho nó. Trang web trong Thư viện có thể lên mạng tại địa chỉ riêng, trên tên miền trang web của Casama hoặc tên miền của riêng bạn. Xem [Thư viện](/guide/library), [Dự án và phiếu việc](/guide/projects) và [Trang web và tên miền](/guide/sites-and-domains).

### Khi không mở ứng dụng

Bạn không cần mở cửa sổ Casama trước mặt để biết bot đang làm gì. Thông báo đẩy cho bạn biết khi câu trả lời đã sẵn sàng. Bot đang làm việc hiện ở phần khuyết và thanh menu của máy Mac, và trên Màn hình khóa của điện thoại dưới dạng Hoạt động trực tiếp hoặc thông báo trực tiếp trên Android, nơi bạn có thể dừng bot hoặc trả lời yêu cầu. Casama cho Chrome đưa bot của bạn đến trang bạn đang xem. Xem [Thông báo và sự chú ý](/guide/attention), [Bot ở phần khuyết và thanh menu](/guide/notch), [Bot trên Màn hình khóa](/guide/lock-screen) và [Casama cho Chrome](/guide/chrome).

### Kết nối

**Kết nối** cho phép bot dùng các công cụ khác của bạn: ứng dụng có sẵn như GitHub, Notion, Slack và Google, ứng dụng ghi chú cuộc họp, bất kỳ máy chủ MCP nào, plugin, ứng dụng chat, trình quản lý mật khẩu và thiết bị của bạn. Bí mật được lưu trong kho bảo mật và không bao giờ hiển thị cho mô hình. Xem [Ứng dụng và kết nối](/guide/connections).

## Các cách chạy Casama

| Tùy chọn | Là gì |
| --- | --- |
| **Tự lưu trữ** | Toàn bộ hệ thống trên máy tính hoặc máy chủ của riêng bạn. Miễn phí cho mục đích cá nhân của một người; cần giấy phép trả phí cho mục đích kinh doanh. Engine là mã nguồn đóng và được cài đặt dưới dạng các container image đã ký. Xem [Tự lưu trữ](/self-hosting/). |
| **Casama Cloud** | Dịch vụ được lưu trữ sẵn tại [casama.ai](https://casama.ai). Gói miễn phí, rồi Plus ($15 mỗi tháng), Pro ($49) và Max ($99), trả bằng tín dụng. Không bắt buộc. Xem [Mức sử dụng, ngân sách và gói](/guide/usage). |
| **Casama Link** | Liên kết máy chủ tự lưu trữ với tài khoản Casama Cloud. Miễn phí: một địa chỉ như `https://k7qm2xfd9abc.casama.link` mà điện thoại của bạn truy cập được mà không cần tên miền hay mở cổng, đăng nhập bằng cách quét mã QR, và thông báo trong các ứng dụng từ cửa hàng. Tính phí: máy tính và tín dụng mô hình của Casama Cloud cho máy chủ của bạn. Xem [Dùng máy chủ của bạn trên điện thoại](/self-hosting/remote-access) và [Casama Link](/guide/casama-link). |

## Nơi bạn dùng Casama

- **Ứng dụng** cho iOS, iPadOS, Android, macOS, Windows, Linux và web.
- **CLI `casama`** cho terminal và script. Xem [CLI](/develop/cli).
- **Ứng dụng chat**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, email và SMS. Giao cho bot một issue trên Linear hoặc Jira và bot sẽ làm việc đó. Xem [Ứng dụng chat](/guide/chat-apps).
- **Giọng nói**: cuộc gọi trực tiếp trong ứng dụng, và cuộc gọi điện thoại. Xem [Giọng nói và cuộc gọi](/guide/voice).
- **Ứng dụng AI và công cụ lập trình** qua MCP. Xem [Kết nối ứng dụng AI](/guide/mcp).
- **HTTP API** và **Dart SDK** cho phần mềm của riêng bạn. Xem [HTTP API](/develop/api).

## Các phần kết hợp với nhau thế nào

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- **API** xử lý yêu cầu, kiểm tra bạn là ai, và xếp việc vào hàng đợi.
- **Worker** chạy bot: gọi mô hình, chạy công cụ và ghi lại mọi bước. Lượt chạy được lưu bền vững, nên khi có sự cố, lượt chạy tiếp tục từ bước đã hoàn tất gần nhất.
- **Postgres** lưu trữ mọi thứ, với bảo mật cấp hàng trên mọi bảng, nên một không gian làm việc không bao giờ đọc được dữ liệu của không gian khác. Cập nhật trực tiếp đến các ứng dụng thông qua Realtime.
- **Sandbox supervisor** khởi động và dừng các máy tính. Đây là phần duy nhất có quyền truy cập Docker (hoặc nhà cung cấp máy tính khác). Máy tính chỉ ra internet thông qua một egress proxy chặn các địa chỉ riêng và địa chỉ metadata của đám mây.

Để xem toàn cảnh, hãy đọc [Cách Casama được xây dựng](/develop/architecture).

## Mã nguồn mở

Casama là mã nguồn mở. Các ứng dụng của Casama, `computerd`, SDK, CLI và máy chủ MCP đều là mã nguồn mở (AGPL-3.0 và Apache-2.0), và mọi thứ quyết định bot được làm gì cũng vậy: các quy tắc an toàn, máy tính của bot và lớp bảo vệ mạng của nó. Casama Cloud chạy trên Casama Engine, vốn không phải mã nguồn mở. Mã nguồn có trên [GitHub](https://github.com/casama-ai/casama), và mọi đóng góp đều được hoan nghênh.

## Liên quan

- [Bắt đầu nhanh](/quick-start)
- [Tự lưu trữ](/self-hosting/)
- [Đóng góp cho Casama](/develop/contributing)
- [Câu hỏi thường gặp](/faq)
