# Giới hạn

Mọi giới hạn mặc định, thời gian chờ, ngân sách và mức trần trong Casama, điều gì xảy ra khi một lượt chạy hoặc lệnh gọi chạm tới, và bạn có thay đổi được hay không. Về điều xảy ra khi một lượt chạy nền hoặc lượt chạy chat kết thúc do giới hạn, xem [Khi lượt chạy chạm giới hạn](/guide/usage#when-a-run-hits-a-limit); về cuộc gọi trực tiếp, xem [Khi cuộc gọi trực tiếp kết thúc do giới hạn](#when-a-live-call-ends-for-a-limit).

## Lượt chạy, tin chủ động và ngân sách

| Giới hạn | Mặc định | Khi chạm tới | Thay đổi được không? | Chi tiết |
| --- | --- | --- | --- | --- |
| Số bước mỗi lượt chạy | Theo gói: Miễn phí 40, Plus 60, Pro 100, Max 150; 100 khi tự lưu trữ | Bot cho biết đã làm tới đâu, và lượt chạy kết thúc với `max_steps_exceeded`; chạm **Tiếp tục** để làm tiếp | Theo gói của bạn | [Mức dùng](/guide/usage#other-limits-on-every-run) |
| Số bước mỗi tin chủ động (bản tóm tắt và lượt kiểm tra) | 8 (cộng 8.000 ký tự cho mỗi lần đọc ứng dụng) | Tin chủ động kết thúc với `max_steps_exceeded`; kết quả dài từ ứng dụng bị cắt bớt | Không (cố định) | [Quy trình](/guide/routines#check-ins) |
| Thời gian mỗi lượt chạy | 30 phút | Lượt chạy kết thúc với `wall_time_exceeded` | Không (cố định) | [Mức dùng](/guide/usage#other-limits-on-every-run) |
| Ngân sách mỗi lượt chạy của bot | $1 | Lượt chạy kết thúc với `budget_exceeded` | Có (CLI, API, hoặc một bot quản lý bot) | [Mức dùng](/guide/usage#bot-budgets) |
| Ngân sách hằng ngày của bot | $10 (theo ngày UTC) | Lượt chạy đang chạy dừng lại và lượt chạy mới bị từ chối (`daily_budget_exceeded`) cho đến nửa đêm UTC | Có (CLI, API, hoặc một bot quản lý bot) | [Mức dùng](/guide/usage#bot-budgets) |
| Lệnh gọi ứng dụng tính phí mỗi lượt chạy (tài khoản Composio của máy chủ) | 40 lệnh gọi | Các lệnh gọi tiếp theo dừng lại và bot hỏi trước khi tiếp tục; tin nhắn tiếp theo của bạn bắt đầu hạn mức mới. Việc hàng loạt dùng công cụ xử lý theo lô | Không (cố định) | [Kết nối](/guide/connections#composio-and-pipedream) |
| Ngân sách và thời gian của subagent | 20% ngân sách còn lại của bot cha (tối thiểu $0.01); mặc định 10 phút (tối đa 1 giờ) | Subagent dừng lại và trả trạng thái về cho bot cha | Bot cha có thể xin ngân sách ít hơn hoặc đặt thời gian tới 1 giờ | [Các bot làm việc cùng nhau](/guide/bots-together#subagents) |
| Subagent chạy song song | Tối đa 5 cùng lúc (dùng chung 40% ngân sách còn lại) | Bot chờ đợt hiện tại xong rồi mới bắt đầu thêm | Không (cố định) | [Các bot làm việc cùng nhau](/guide/bots-together#subagents) |
| Độ sâu ủy quyền giữa các bot | Sâu 3 cấp | Giao việc sâu hơn nữa, hoặc giao vòng ngược lại cho một bot đã có trong chuỗi, sẽ bị từ chối | Không (cố định) | [Bot làm việc cùng nhau](/guide/bots-together#hand-a-task-to-another-bot) |
| Chốt chặn vòng lặp | Bước thay đổi giống hệt nhau lần thứ 3 liên tiếp bị chặn; 5 bước thất bại liên tiếp sẽ kết thúc lượt chạy | Lượt chạy dừng với `stuck_looping`, cho biết đã làm được gì và đề nghị Tiếp tục | Không (cố định) | [Mức tự chủ](/guide/autonomy#the-loop-guard) |
| Đang chờ phê duyệt hoặc tiếp quản màn hình | 24 giờ | Yêu cầu hết hạn và được tính là bị từ chối hoặc bỏ qua | Không (cố định) | [Mức tự chủ](/guide/autonomy#approvals) |
| Ứng dụng AI đã kết nối (`ask_bot`) và agent A2A bên ngoài chờ | 10 phút | Bên gọi nhận `waiting_approval` hoặc trạng thái hết thời gian chờ | Không (cố định) | [MCP](/guide/mcp), [Bot làm việc cùng nhau](/guide/bots-together) |
| Số lượt chạy đồng thời mỗi không gian làm việc | 5 lượt chạy đang hoạt động (20 mỗi worker) | Lượt chạy dư phải xếp hàng chờ đến khi có chỗ trống | Tự lưu trữ: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Cấu hình](/self-hosting/configuration#models-and-ai-gateway) |

## Công cụ, coding agent và máy tính

| Giới hạn | Mặc định | Khi chạm giới hạn | Có thay đổi được không? | Chi tiết |
| --- | --- | --- | --- | --- |
| Thời gian chờ lệnh shell | 10 phút (bot có thể xin tối đa 1 giờ) | Lệnh bị dừng và trả lỗi hết thời gian chờ cho lượt chạy | Bot có thể đặt tối đa 3.600 giây cho mỗi lệnh | [Máy tính](/guide/computers#limits) |
| Thời gian chờ thao tác trình duyệt | 90 giây | Bước thất bại với lỗi trình duyệt | Không (cố định) | [Máy tính](/guide/computers#the-browser-and-sign-ins) |
| Chờ khóa trình duyệt giữa các cuộc chat | 90 giây | Cuộc chat/bot thứ hai tiếp tục mà không dùng trình duyệt hoặc báo bạn biết là đang chờ | Không (cố định) | [Máy tính](/guide/computers#the-browser-and-sign-ins) |
| Thời gian chờ thao tác desktop | 60 giây | Bước thất bại với lỗi desktop | Không (cố định) | [Máy tính](/guide/computers#limits) |
| Lượt chạy coding agent | 30 phút trên máy tính; 60 phút trên đám mây | Tiến trình agent hoặc tác vụ đám mây bị dừng | Bot hoặc agent tùy chỉnh có thể đặt từ 1–120 phút | [Coding agent](/guide/coding-agents#options-the-bot-can-set) |
| Lệnh hỗ trợ của công cụ lập trình (cài đặt, git diff) | 2 phút | Bước hỗ trợ thất bại với lỗi hết thời gian chờ | Không (cố định) | [Coding agent](/guide/coding-agents#limits) |
| Máy tính ngủ khi rảnh | 5 phút không dùng | Thư mục home được lưu và máy tính dừng | Có, theo từng máy tính: 5, 15, 30 hoặc 60 phút | [Máy tính](/guide/computers#sleep-and-wake) |
| Tự tạm dừng xem trực tiếp | 5 phút không có thao tác của bạn hay việc của bot | Hỏi **Bạn vẫn đang xem chứ?**, rồi tạm dừng luồng để máy tính có thể ngủ | Không (cố định) | [Máy tính](/guide/computers#live-view) |
| Trả lại quyền điều khiển xem trực tiếp | 15 phút không có thao tác | Quyền điều khiển tự động trả lại cho bot | Không (cố định) | [Máy tính](/guide/computers#take-control-and-hand-back) |
| Kết nối lại xem trực tiếp | ~45 giây | Chuyển sang ảnh chụp màn hình kèm nút **Thử lại** | Không (cố định) | [Máy tính](/guide/computers#live-view) |
| Điểm khôi phục | Điểm tự động cách nhau 10 phút; giữ 20 điểm gần nhất hoặc 7 ngày | Xóa liên tục sẽ không tạo thêm điểm tự động; điểm cũ nhất bị xóa | Bot hoặc bạn có thể lưu điểm khôi phục thủ công bất cứ lúc nào | [Máy tính](/guide/computers#restore-points) |
| Tải xuống tất cả tệp dạng zip | 1 GB (`~/workspace`) | Thư mục lớn hơn không thể nén zip trong một lần tải | Không (cố định) | [Máy tính](/guide/computers#manage-a-computer) |
| Thời gian chờ lệnh / câu hỏi của trình đồng hành cục bộ | 10 phút chờ câu trả lời của bạn | Câu hỏi hết hạn và được xem là bị từ chối | Không (cố định) | [Máy tính của bạn](/guide/companion) |

## Giọng nói, cuộc gọi trực tiếp và bot đổ chuông

Chủ sở hữu máy chủ tự lưu trữ có thể đổi giới hạn cuộc gọi và đổ chuông trong **Admin console → Dịch vụ → Call limits** (hoặc `GET`/`PUT /v1/admin/call-limits`).

| Giới hạn | Mặc định | Khi chạm giới hạn | Có thay đổi được không? | Chi tiết |
| --- | --- | --- | --- | --- |
| Gác máy khi cuộc gọi im lặng | 60 giây không có tiếng nói | Ứng dụng gác máy (tạm dừng khi đang có tác vụ chạy hoặc cuộc gọi đang giữ máy) | Admin console: `silence_seconds` (20–900 giây) | [Giọng nói](/guide/voice#the-call-screen) |
| Cuộc gọi trực tiếp dài nhất | 60 phút | Bot báo trước khi hết giờ, chào tạm biệt và cuộc gọi kết thúc | Admin console: `max_call_minutes` (5–240 phút) | [Giọng nói](/guide/voice#the-call-screen) |
| Cảnh báo trước giới hạn | ~60 giây trước giới hạn thời lượng hoặc chi tiêu | Bot báo bằng một câu ngắn trước khi kết thúc | Admin console: `warning_seconds` (15–300 giây, tối đa nửa thời lượng cuộc gọi) | [Giọng nói](/guide/voice#the-call-screen) |
| Dọn cuộc gọi bị bỏ dở | 60 giây không nhận được tín hiệu từ ứng dụng | Máy chủ kết thúc cuộc gọi và quyết toán phí (`heartbeat_seconds` 15 giây, 5–60 giây) | Admin console: `abandoned_seconds` (60–900 giây) | [Giọng nói](/guide/voice#the-call-screen) |
| Số cuộc gọi trực tiếp tính phí đồng thời mỗi không gian làm việc | 3 cuộc gọi đang mở | Cuộc gọi mới bị từ chối với `429 too_many_calls` | Không (cố định) | [Giọng nói](/guide/voice) |
| Mức dự trữ để bắt đầu cuộc gọi trực tiếp (Casama Cloud) | Ít nhất 2 phút tín dụng | Cuộc gọi bị từ chối (`out_of_credits`) trước khi kết nối | Thêm tín dụng hoặc nâng cấp gói | [Giọng nói](/guide/voice) |
| Thời gian đổ chuông của bot | 45 giây | Ngừng đổ chuông và gửi thông báo cuộc gọi nhỡ | Không (cố định) | [Giọng nói](/guide/voice#when-a-bot-calls-you) |
| Giới hạn đổ chuông mỗi ngày của bot | 3 lần đổ chuông mỗi ngày cho tất cả bot | Ngừng đổ chuông, gửi thông báo và cho bot biết lý do. Lần đổ chuông không đến được thiết bị nào thì không tính | Admin console: `ring_daily_cap` (0–20; `0` tắt đổ chuông) | [Giọng nói](/guide/voice#when-a-bot-calls-you) |
| Thời gian nghỉ đổ chuông của mỗi bot | 30 phút giữa các lần đổ chuông | Cùng một bot phải chờ mới được đổ chuông lại; thay vào đó sẽ gửi thông báo. Lần đổ chuông không đến được thiết bị nào thì không tính | Admin console: `ring_cooldown_minutes` (0–1440 phút) | [Giọng nói](/guide/voice#when-a-bot-calls-you) |
| Chuyển công cụ khỏi cuộc gọi | ~12 giây | Công cụ chạy lâu hơn chuyển sang chat và bot báo bạn khi xong | Không (cố định) | [Giọng nói](/guide/voice#the-call-screen) |
| Ngữ cảnh cuộc gọi và hình mẫu | 1.500 ký tự đầu của hướng dẫn; tối đa 20 lượt trước đó (~600 token); cửa sổ trực tiếp cuộn ~5 phút | Lượt trực tiếp cũ nhất bị cắt bớt (8.000 → 3.000 token); mọi thứ vẫn được lưu trong chat | Tự lưu trữ: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Giọng nói](/guide/voice#the-call-screen), [Cấu hình](/self-hosting/configuration#advanced-settings) |
| Đoạn đọc to | 4.000 ký tự | Câu trả lời dài hơn chỉ được đọc đến giới hạn | Không (cố định) | [Giọng nói](/guide/voice) |

## Khi cuộc gọi trực tiếp kết thúc vì chạm giới hạn

Khác với chat và lượt chạy quy trình (kết thúc ngay với mã lượt chạy thất bại trong [Khi lượt chạy chạm giới hạn](/guide/usage#when-a-run-hits-a-limit)), cuộc gọi trực tiếp cố gắng kết thúc gọn gàng để bạn không bị ngắt giữa chừng.

### Trước khi cuộc gọi bắt đầu

Trên Casama Cloud (hoặc bất kỳ máy chủ nào áp dụng thanh toán/hạn mức), khi bắt đầu cuộc gọi, hệ thống kiểm tra còn đủ dư địa trước khi mở phiên. Nếu đã chạm giới hạn, cuộc gọi sẽ không bắt đầu:

- **Hết tín dụng** (`out_of_credits`): không gian làm việc còn dưới 2 phút dự trữ cho cuộc gọi; ứng dụng mở bảng tín dụng hoặc màn hình trả phí.
- **Giới hạn ngày của gói** (`cloud_daily_cap`): không gian làm việc Casama Cloud đã chạm mức chi tiêu mô hình/giọng nói mỗi ngày (đặt lại lúc nửa đêm UTC).
- **Hạn mức tháng của không gian làm việc** (`quota_exceeded`): không gian làm việc tự lưu trữ đã chạm giới hạn chi tiêu hằng tháng.
- **Ngân sách ngày của bot** (`daily_budget_exceeded`): bot đã dùng hết ngân sách trong ngày (theo UTC).
- **Quá nhiều cuộc gọi đang mở** (`too_many_calls`): đã có 3 cuộc gọi tính phí đang diễn ra trong không gian làm việc.

### Trong cuộc gọi

Với cuộc gọi qua relay (Casama Cloud, hoặc tự lưu trữ với `LIVE_CALL_RELAY=on`), máy chủ kiểm tra thời gian còn lại và dư địa mỗi 20 giây:

1. **Cảnh báo (còn ~60 giây):** Bot nhận lời nhắc để báo bạn bằng một câu ngắn rằng cuộc gọi sắp chạm giới hạn.
2. **Chào tạm biệt và kết thúc gọn gàng:** Khi chạm giới hạn (hoặc dư địa còn dưới 20 giây), bot nói lời tạm biệt ngắn 1–2 câu, giải thích lý do và cho biết mọi việc đã bắt đầu sẽ tiếp tục trong chat. Khi phát xong (tối đa 30 giây), máy chủ đóng cuộc gọi gọn gàng (ứng dụng không tự kết nối lại), quyết toán mức sử dụng và đăng thẻ tóm tắt cuộc gọi trong chat.

| Lý do kết thúc (`end_reason`) | Vì sao cuộc gọi kết thúc |
| --- | --- |
| `max_length` | Đã chạm giới hạn cuộc gọi dài nhất (mặc định 60 phút) |
| `credits` | Không gian làm việc đã hết tín dụng |
| `daily_cap` | Gói Casama Cloud đã chạm giới hạn chi tiêu mỗi ngày (đặt lại lúc nửa đêm UTC) |
| `quota` | Không gian làm việc đã chạm hạn mức chi tiêu hằng tháng |
| `bot_budget` | Bot đã dùng hết ngân sách trong ngày (đặt lại lúc nửa đêm UTC) |
| `silent` | Gác máy khi cuộc gọi im lặng (60 giây không có tiếng nói hay tác vụ đang chạy) hoặc dọn cuộc gọi bị bỏ dở (60 giây không nhận tín hiệu từ ứng dụng) |
| `hung_up` | Bạn (hoặc một cuộc gọi khác thay thế) đã kết thúc cuộc gọi |

Với cuộc gọi kết nối thẳng tới Gemini bằng khóa Google AI của riêng bạn (`LIVE_CALL_RELAY=off`), máy chủ không nằm trên đường truyền âm thanh, nên chính ứng dụng sẽ gác máy khi im lặng và kết thúc cuộc gọi dài nhất, còn tác vụ dọn cuộc gọi bị bỏ dở của máy chủ xử lý các ứng dụng bị rớt kết nối.

## Thông báo, không gian làm việc và gói Casama Cloud

| Giới hạn | Mặc định | Khi chạm giới hạn | Có thay đổi được không? | Chi tiết |
| --- | --- | --- | --- | --- |
| Thông báo đẩy chủ động không khẩn cấp | 5 mỗi bot mỗi ngày (theo múi giờ của bạn; không tính bản tóm tắt) | Thông báo đẩy mức bình thường vượt mức sẽ chờ trong Hộp thư đến đến bản tóm tắt sáng hôm sau | Không (thông báo khẩn cấp và câu trả lời không tính) | [Sự chú ý](/guide/attention#attention-rules-when-youre-busy) |
| Giờ yên tĩnh | 22:00 đến 07:00 | Thông báo không khẩn cấp và tin chủ động đã lên lịch chờ đến khi hết giờ yên tĩnh | Có, trong Cài đặt hoặc theo từng bot | [Sự chú ý](/guide/attention#set-quiet-hours) |
| Phần giới hạn ngày dành cho tin chủ động (Casama Cloud) | 40% cho tất cả tin chủ động | Tin chủ động dừng trong ngày để cuộc chat của chính bạn còn dư địa | Không (cố định) | [Quy trình](/guide/routines#check-ins) |
| Mã mời và liên kết mời vào không gian làm việc | Mã: 48 giờ; lời mời qua email: 7 ngày; liên kết tùy chỉnh: 1, 7, 30 ngày hoặc không bao giờ hết hạn (1, 5, 25 lượt hoặc không giới hạn) | Lời mời hết hạn bị từ chối; nhập sai lời mời 10 lần trong 10 phút sẽ bị khóa | Quản trị viên chọn thời hạn/số lượt cho liên kết tùy chỉnh | [Không gian làm việc](/guide/workspaces#invite-people) |
| Số không gian làm việc Casama Cloud mỗi người | Tối đa 5 không gian làm việc bạn sở hữu | Không thể tạo thêm không gian làm việc | Không (cố định) | [Mức sử dụng](/guide/usage#plans) |
| Phần thưởng mời bạn bè | Tối đa 20 người bạn được thưởng (mỗi người $2 tín dụng); nhập mã trong vòng 7 ngày sau khi đăng ký | Lời mời vượt mức không được thưởng tín dụng | Không (cố định) | [Mức sử dụng](/guide/usage#invite-friends) |
| Hạn mức không gian làm việc tự lưu trữ | Không giới hạn trừ khi được đặt | Chặn bot hoặc lượt chạy mới khi vượt mức chi tiêu tháng (`quota_exceeded`) | Admin console → **Không gian làm việc** → **Sửa hạn mức** | [Mức sử dụng](/guide/usage#workspace-quotas) |
| Địa chỉ email của bot | Miễn phí 1, Plus 2, Pro 5, Max 15 mỗi không gian làm việc; số lần nhận địa chỉ mỗi năm: con số đó cộng 3 | Không thể nhận thêm địa chỉ | Nâng cấp, hoặc bỏ một địa chỉ | [Địa chỉ email của bot](/guide/bot-email) |
| Thư bot đã gửi | Miễn phí 20, Plus 50, Pro 150, Max 300 mỗi ngày; gửi đến người mới: gói Miễn phí không được, các gói còn lại 10, 30, 100 | Ngừng gửi trong ngày. Xóa thư đã gửi không đặt lại giới hạn | Không (cố định) | [Địa chỉ email của bot](/guide/bot-email#writing-to-new-people) |
| Dung lượng hộp thư của bot | Miễn phí 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB mỗi địa chỉ, tính cả bản gốc của từng thư và tệp đính kèm | Thông báo khi đạt 90%; khi đầy, thư mới bị từ chối với "mailbox full" | Xóa thư cũ, hoặc nâng cấp | [Địa chỉ email của bot](/guide/bot-email#limits) |
| Thư từ người lạ được giữ | 30 ngày | Tự động xóa | Không (cố định) | [Địa chỉ email của bot](/guide/bot-email) |
| Bản gốc của thư (`.eml`) | 30 ngày | Tự động xóa; nội dung và tệp vẫn được giữ | Không (cố định) | [Địa chỉ email của bot](/guide/bot-email#storage-and-deleting-mail) |

### Giới hạn của các gói Casama Cloud

| Gói | Bot | Máy tính (chạy cùng lúc) | Giờ máy tính / tháng | Giới hạn mô hình & giọng nói mỗi ngày | Thành viên | Dung lượng Thư viện | Máy chủ Casama Link |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Miễn phí** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Không giới hạn | 5 (2) | 100 | $10 | 3 (+ mua thêm) | 50 GB | 3 |
| **Max** | Không giới hạn | 10 (2) | 300 | $25 | 10 (+ mua thêm) | 200 GB | 10 |

Xem [Gói và tín dụng Casama Cloud](/guide/usage#casama-cloud-plans-and-credits) để biết đầy đủ quy định về gói, mức dùng thử và giới hạn tần suất tin chủ động.

## Liên quan

- [Mức sử dụng, ngân sách và gói](/guide/usage)
- [Giọng nói và cuộc gọi](/guide/voice)
- [Máy tính](/guide/computers)
- [Coding agent](/guide/coding-agents)
- [Quy trình và trình kích hoạt](/guide/routines)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Cấu hình tự lưu trữ](/self-hosting/configuration)
