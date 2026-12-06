# Chuyển từ Grok Bot sang Casama

Hướng dẫn này đối chiếu các khái niệm của Grok Bot với Casama, và hướng dẫn từng bước chuyển các Bot của bạn. Cách nhanh nhất là dán phần thiết lập của từng Bot vào Casama: tên, hướng dẫn, lịch chạy, kỹ năng và ứng dụng sẽ được chuyển sang, và bạn đăng nhập lại vào các ứng dụng của Bot đó. Bạn cũng có thể dựng lại Bot thủ công.

Casama không liên kết với xAI hay Grok Bot. Grok Bot là nhãn hiệu của chủ sở hữu tương ứng.

## Khái niệm tương ứng

| Trong Grok Bot | Trong Casama | Xem thêm |
| --- | --- | --- |
| Một Bot | Một bot, với hướng dẫn, mô hình, trí nhớ, kỹ năng, quy trình và máy tính riêng | [Bot và mô hình](/guide/bots) |
| Một máy tính đám mây dùng chung cho tất cả Bot của bạn | Một máy tính Linux trong sandbox cho mỗi bot | [Máy tính](/guide/computers) |
| Lịch chạy và sự kiện | Quy trình: một lần, lặp lại, cuộc họp, tin nhắn, GitHub hoặc webhook | [Quy trình và trình kích hoạt](/guide/routines) |
| Mẫu và chợ mẫu | Kho mẫu mở, cùng Chia sẻ làm mẫu và Nhập bot | [Mẫu, chia sẻ và nhập](/guide/sharing) |
| Bot nhóm trong Slack hoặc Teams | Ứng dụng chat kết nối với bot, và không gian làm việc cho mọi người | [Ứng dụng chat](/guide/chat-apps), [Không gian làm việc và nhóm](/guide/workspaces) |
| Quy trình làm việc bạn ghi lại một lần | Dạy bằng cách làm mẫu: ghi lại trên máy tính của bot và nó trở thành một kỹ năng | [Dạy bằng cách làm mẫu](/guide/teach) |
| Quy tắc "hỏi trước" | Mức tự chủ và quy tắc hành động của bot | [Mức tự chủ và phê duyệt](/guide/autonomy) |
| Hạn mức sử dụng hằng tuần, sau đó tính phí theo chi phí token | Tín dụng trên Casama Cloud với ngân sách cho mỗi lượt chạy và mỗi ngày, hoặc khóa mô hình của riêng bạn khi tự lưu trữ | [Mức sử dụng, ngân sách và gói](/guide/usage) |

## Trước khi bắt đầu

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Chọn nơi chạy Casama.** Casama Cloud có gói miễn phí, và bot chạy trên các mô hình do Casama chọn. Trên máy chủ của riêng bạn, bạn tự mang khóa mô hình và có thể dùng bất kỳ nhà cung cấp nào, gói ChatGPT hoặc mô hình cục bộ. Xem [tự lưu trữ](/self-hosting/) và [bảng giá](https://casama.ai/pricing).
2. **Thu thập mọi thứ của từng Bot.** Từ Grok Bot, ghi lại hướng dẫn, lịch chạy, các ứng dụng được dùng và các kênh mà từng Bot trả lời. Nếu bạn đã chia sẻ một Bot dưới dạng mẫu, cấu hình của nó nằm trong liên kết mẫu.
3. **Bỏ bí mật khỏi những gì bạn sao chép.** Đừng dán khóa hay mật khẩu vào hướng dẫn. Casama lưu thông tin xác thực riêng, và chúng không bao giờ đi kèm mẫu.

## Dán thiết lập của bot

1. Trong Casama, chọn **Thêm**, rồi **Nhập Agent**, rồi **Dán thiết lập của bot**, và chọn **Grok Bot**.
2. **Sao chép** câu lệnh và gửi cho Grok Bot của bạn. Bot sẽ trả lời bằng phần thiết lập theo định dạng cố định.
3. Dán toàn bộ câu trả lời vào Casama và chọn **Tiếp theo**.
4. Xem lại tên, hướng dẫn, quy trình, kỹ năng và ký ức, bỏ chọn những gì bạn không muốn, rồi nhập.

Lịch chạy trở thành quy trình. Sự kiện không được chuyển sang, và một ghi chú nêu trình kích hoạt gần nhất của Casama cho từng sự kiện. Các dòng trông giống khóa hoặc mật khẩu sẽ bị xóa. Xem [Dán thiết lập của bot](/guide/sharing#paste-a-bot-s-setup) để biết định dạng và cái gì trở thành cái gì.

Nếu Bot không trả lời theo định dạng, hãy dán hướng dẫn của nó từ Grok Bot: chúng sẽ trở thành hướng dẫn của bot mới.

## Tạo bot thủ công

1. Trong thanh bên, chọn **Thêm**, rồi **Bot mới**.
2. Trong **Hình mẫu**, chọn một điểm khởi đầu hoặc để **Trống**, rồi dán hướng dẫn từ Grok Bot vào **Hướng dẫn**. Kho mẫu có [bot mẫu](https://gallery.casama.ai/#bot) cho các công việc phổ biến.
3. Đặt tên, và trên máy chủ tự lưu trữ, chọn khóa mô hình và mô hình trong **Nâng cao**.
4. Đặt mức độ bot hỏi trước khi hành động. Bot mới bắt đầu ở **Hỏi với thao tác rủi ro**.

Khác biệt chính: mỗi bot có máy tính riêng. Trong Grok Bot, một máy tính cùng một bộ tệp và phiên đăng nhập được dùng chung cho mọi Bot của một người. Trong Casama, máy tính, tệp và phiên đăng nhập của bot thuộc về chính bot đó, và bạn có thể xem trực tiếp và tiếp quản. Các bot trong không gian làm việc không có máy tính riêng sẽ dùng máy tính nhóm của không gian làm việc, mỗi không gian làm việc có một máy. Xem [Máy tính](/guide/computers).

Bạn có thể đặt mức trần chi phí cho từng bot, theo lượt chạy và theo ngày, trong hồ sơ của bot. Xem [Bot và mô hình](/guide/bots#budgets-and-run-limits).

## Lịch chạy và sự kiện trở thành quy trình

Nhờ bot trong chat ("Mỗi ngày trong tuần lúc 9:00, tóm tắt Hộp thư đến của tôi") và bot sẽ tự tạo quy trình, hoặc mở hồ sơ của bot, rồi **Quy trình**, rồi **Quy trình mới**.

- Lịch chạy trở thành **Lặp lại**, hoặc **Một lần** cho một thời điểm duy nhất.
- Sự kiện trở thành **Cuộc họp** hoặc **Tin nhắn**, hoặc trình kích hoạt webhook hay GitHub trong **Nâng cao**.
- Bạn có thể đặt quy trình kết thúc vào một ngày hoặc sau một số lượt chạy.

Casama không cam kết có tương ứng một-một cho mọi loại sự kiện của Grok Bot. Hãy đối chiếu từng loại với danh sách trình kích hoạt trong [Quy trình và trình kích hoạt](/guide/routines). Kho mẫu có [ý tưởng](https://gallery.casama.ai/#routine) quy trình, như kế hoạch buổi sáng hoặc đánh giá hằng tuần.

## Mẫu trở thành Kho mẫu

Grok Bot chia sẻ một Bot dưới dạng liên kết để người khác thêm bản sao. Casama cũng làm vậy với **Hồ sơ bot**, rồi **Nâng cao**, rồi **Chia sẻ làm mẫu**: lưu thành tệp hoặc sao chép liên kết, có hiệu lực 30 ngày. Người nhận thấy những gì đi kèm, rồi nhập. Khóa và phiên đăng nhập không bao giờ đi kèm mẫu.

Để bắt đầu từ một bot, quy trình, kỹ năng hay ứng dụng có sẵn, hãy duyệt [Kho mẫu](https://gallery.casama.ai). Các mục tương ứng với mẫu của Grok Bot được liệt kê tại [Mẫu Grok Bot và các mục tương đương trên Casama](https://casama.ai/compare/grok-bot-templates).

## Bot nhóm trong Slack hoặc Teams trở thành ứng dụng chat

Trong Casama, một ứng dụng chat kết nối một bot với một công cụ nhắn tin: Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams hoặc Discord.

1. Mở bot, rồi **Hồ sơ bot**, **Nâng cao**, **Ứng dụng chat**, **Kết nối ứng dụng chat**.
2. Chọn Slack hoặc Microsoft Teams, và dán thông tin xác thực từ ứng dụng Slack hoặc bot Azure của bạn. Ứng dụng chat hiện một địa chỉ webhook để dán ngược lại vào công cụ.
3. Trong **Người gửi được phép**, thêm những người được nói chuyện với bot. Trước khi bạn thêm, bot không trả lời ai cả.

Bạn tự tạo ứng dụng Slack hoặc Teams, vì Casama không cài sẵn cho bạn. Mỗi chuỗi tin nhắn trở thành một cuộc trò chuyện mà những người trong không gian làm việc cũng thấy trong ứng dụng Casama. Để nhiều người dùng chung một bot trong Casama, hãy mời họ vào một [không gian làm việc](/guide/workspaces): mặc định mọi người ở đó đều chat được với bot, và bạn có thể đặt bot ở chế độ riêng tư cho những người được chọn. Các vai trò là Chủ sở hữu, Quản trị viên và Thành viên. Bạn cũng có thể đưa nhiều bot vào một [cuộc chat nhóm](/guide/group-chats).

## Quy trình làm việc được ghi lại trở thành tính năng dạy

Grok Bot có thể học một quy trình làm việc từ một bản ghi. Casama cũng vậy, trên bot có máy tính desktop:

1. Mở máy tính của bot, rồi **Mở chế độ xem trực tiếp**, rồi **Tiếp quản**.
2. Mở **Thêm**, rồi **Dạy một tác vụ**, và làm tác vụ đó một lần. Đánh dấu mọi thông tin nhạy cảm là bí mật.
3. Chạm **Dừng**. Bot soạn một kỹ năng từ các bước của bạn, rồi bạn xem lại, lưu và thử.

Bạn cũng có thể lưu các bước thành bản phát lại chạy mà không cần mô hình. Xem [Dạy bằng cách làm mẫu](/guide/teach).

## Địa chỉ email của một Bot trở thành địa chỉ email của bot

Grok Bot cấp cho mỗi tài khoản một địa chỉ duy nhất, dùng chung cho mọi Bot. Casama cấp cho mỗi bot một địa chỉ riêng: mở bot, rồi **Hồ sơ bot** → **Địa chỉ email**, và chọn một tên. Thư bạn gửi đến thành một tin nhắn chat mà bot trả lời; thư từ người lạ được giữ lại nhưng không khởi động gì cả. Địa chỉ có dấu cộng (`ada+shop@`) cho mỗi việc một kênh riêng, và quy trình có thể theo dõi các địa chỉ đó. Xem [Địa chỉ email của bot](/guide/bot-email).

## Điểm khác biệt

- **Mô hình.** Trên Casama Cloud, Casama chọn mô hình. Trên máy chủ tự lưu trữ, bạn tự chọn, cho từng bot.
- **Lưu trữ.** Grok Bot chỉ chạy trên đám mây của xAI. Casama chạy trên Casama Cloud, hoặc trên máy tính hay máy chủ của riêng bạn (miễn phí cho cá nhân; giấy phép trả phí cho doanh nghiệp).
- **Chi tiêu.** Casama cho biết mỗi câu trả lời tốn bao nhiêu, và lượt chạy dừng khi chạm ngân sách.
- **Độ trưởng thành.** Casama còn mới và có cộng đồng nhỏ hơn Grok Bot.

## Tiếp theo

- So sánh giá: [Bảng giá Grok Bot](https://casama.ai/compare/grok-bot-pricing) và [Grok Bot có miễn phí không?](https://casama.ai/compare/is-grok-bot-free)
- So sánh đầy đủ: [Casama và Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
