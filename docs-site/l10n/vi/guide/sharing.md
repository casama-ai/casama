# Mẫu, chia sẻ và nhập

Bạn có thể chuyển một bot cho người khác theo hai cách: chia sẻ bản sao dưới dạng mẫu để bất kỳ ai cũng nhập được vào không gian làm việc của họ, hoặc cho người trong không gian làm việc quyền truy cập chính bot đó. Bạn cũng có thể đưa bot từ một ứng dụng agent khác sang.

| Bạn muốn | Dùng |
| --- | --- |
| Cho ai đó một bản sao bot để thiết lập thành bot của riêng họ | [Chia sẻ làm mẫu](#share-a-bot-as-a-template) |
| Cho đồng đội chat, sửa hoặc quản lý một bot của bạn | [Chia sẻ](#share-a-bot-with-people) |
| Chuyển agent từ OpenClaw hoặc Hermes Agent | [Nhập agent](#import-an-agent) |
| Chuyển bot từ Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark hoặc Instinct | [Dán thiết lập của bot](#paste-a-bot-s-setup) |
| Mang theo những gì ChatGPT hoặc Claude biết về bạn | [Nhập ký ức](#import-memories-from-chatgpt-or-claude) |
| Chia sẻ trang, hình ảnh, tài liệu hoặc tệp bot đã tạo | [Chia sẻ những gì bot tạo](#share-what-bots-make) |
| Chia sẻ cuộc chat | [Chia sẻ hoặc xuất cuộc chat](#share-or-export-a-chat) |

## Chia sẻ bot làm mẫu

Mẫu là bản sao phần thiết lập của bot: hướng dẫn, kỹ năng, quy trình và các dịch vụ bot dùng. Mẫu không bao giờ chứa khóa, bí mật hay phiên đăng nhập.

1. Mở **Hồ sơ bot** → **Nâng cao** → **Chia sẻ làm mẫu** của bot.
2. Không bắt buộc: chọn **Bao gồm trí nhớ**. Hãy để tắt trừ khi bạn tin người nhận, vì nó mang theo những gì bot đã biết về bạn và công việc của bạn.
3. Chọn cách chia sẻ:
   - **Lưu thành tệp** lưu một tệp `.casama-bot.json`.
   - **Sao chép liên kết** tạo một liên kết và sao chép nó. Liên kết có hiệu lực 30 ngày.

Ai thấy được bot cũng có thể lưu bot thành tệp. Việc tạo liên kết, và bao gồm trí nhớ, dành cho những người quản lý bot. Mọi lần chia sẻ đều được ghi vào nhật ký kiểm tra.

Mẫu mang theo những gì:

| Có | Không bao giờ có |
| --- | --- |
| Tên, mô tả và hướng dẫn | Khóa mô hình và lựa chọn mô hình |
| Mức tự chủ | Bí mật và mật khẩu |
| Linh vật có sẵn của bot | Phiên đăng nhập ứng dụng (OAuth token) |
| Kỹ năng riêng của bot, kèm tệp của chúng | Kỹ năng của không gian làm việc |
| Các quy trình lặp lại của bot | Quy trình một lần |
| Các ứng dụng và dịch vụ bot dùng, chỉ theo tên | |
| Ký ức, chỉ khi bạn đã chọn **Bao gồm trí nhớ** | |

Mẫu dùng định dạng mở `casama.bot`, cũng là định dạng mà kho mẫu cộng đồng chấp nhận. Xem [Mẫu bot](/develop/bot-templates) để biết định dạng tệp.

## Nhập bot

1. Mở mẫu:
   - **Tệp:** chọn **Thêm** (nút **+**) → **Nhập bot**, rồi chọn tệp.
   - **Liên kết:** mở liên kết. Liên kết hoạt động với bất kỳ ai đã đăng nhập Casama, trong bất kỳ không gian làm việc nào.
2. Xem lại **Thành phần đi kèm**: hướng dẫn, kỹ năng, quy trình, các ứng dụng cần **Kết nối sau khi nhập**, và số ký ức.
3. Chọn có **Lên lịch các quy trình** và **Giữ ký ức** hay không.
4. Trên máy chủ tự lưu trữ, trong **Mô hình**, chọn một **Khóa mô hình** từ không gian làm việc và một **Mô hình**. Mô hình mặc định của khóa được điền sẵn. Casama Cloud tự chọn mô hình cho bạn và bỏ qua bước này.
5. Chọn **Nhập bot**.

Bot mới thuộc về bạn, và quy trình của bot chạy theo múi giờ của bạn. Casama không thể đăng nhập ứng dụng thay bạn, nên nếu mẫu dùng ứng dụng nào, bạn sẽ thấy những ứng dụng cần kết nối trong Tích hợp. Việc nhập được tính vào giới hạn số bot của không gian làm việc.

## Chia sẻ bot với mọi người

Mặc định, mọi người trong không gian làm việc đều chat được với bot. Đặt bot ở chế độ riêng tư để chọn chính xác ai được thấy, hoặc thêm những người được phép thay đổi bot.

1. Mở **Hồ sơ bot** → **Chia sẻ** của bot.
2. Bật **Riêng tư** để ẩn bot với mọi người trừ bạn và những người bạn liệt kê.
3. Trong **Mọi người**, thêm thành viên không gian làm việc. Mỗi người bắt đầu với **Có thể chat**.
4. Đổi quyền truy cập của từng người, hoặc xóa họ bằng **×**.
5. Chọn **Lưu**.

| Quyền truy cập | Họ làm được gì |
| --- | --- |
| **Có thể chat** | Thấy bot và chat với bot. |
| **Có thể sửa** | Thay đổi được cả cài đặt, trí nhớ, kiến thức và những thứ khác mà người quản lý bot có thể thay đổi. |
| **Có thể quản lý** | Thay đổi được cả ai có quyền truy cập. |

Người tạo bot và quản trị viên không gian làm việc luôn thay đổi được chia sẻ. Chỉ thành viên không gian làm việc mới được liệt kê, và mọi thay đổi đều được ghi vào nhật ký kiểm tra. Quyền truy cập cũng có thể cấp cho cả một vai trò (ví dụ mọi người từ quản trị viên trở lên) qua API; các mục như vậy hiện là **Tất cả …**.

Từ CLI, `casama bot create --private` tạo một bot chỉ mình bạn thấy được.

### Bot làm việc cho ai thì chỉ dùng đồ của người đó

Khi nhiều người dùng chung một bot, bot hành động cho người đã bắt đầu công việc, và chỉ dùng những gì người đó được phép dùng:

- Công cụ cục bộ (máy chủ MCP) trên máy tính riêng của ai đó chỉ có trong lượt chạy của họ.
- Bot có máy tính là máy tính cá nhân của ai đó sẽ không dùng máy đó trong lượt chạy của người khác.
- Trình quản lý mật khẩu cá nhân và gói ChatGPT cũng hoạt động như vậy.

Kiến thức thuộc về bot hoặc không gian làm việc, nên mọi người chat được với bot đều dùng chung.

## Nhập agent

Đưa agent từ OpenClaw hoặc Hermes Agent sang: hình mẫu, kỹ năng, lịch chạy và ký ức. Bạn xem lại mọi thứ trước khi bot được tạo, và khóa cùng tệp cài đặt không bao giờ bị đọc.

1. Chọn **Thêm** (nút **+**) → **Nhập Agent**.
2. Trong ứng dụng máy tính, chọn **Chọn thư mục**. Ở bất cứ đâu, bạn đều có thể chọn **Tải lên tệp ZIP thư mục** (tệp ZIP của toàn bộ thư mục home hoặc chỉ thư mục workspace đều được).
3. Xem lại những gì tìm được. Sửa **Tên**, đọc hình mẫu, và bỏ chọn kỹ năng, quy trình hoặc ký ức bạn không muốn. Các tệp không được nhập sẽ được liệt kê kèm lý do.
4. Trên máy chủ tự lưu trữ, chọn **Khóa mô hình** và **Mô hình**. Rồi chọn **Nhập Agent**.

Cái gì trở thành cái gì:

| Từ | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Hình mẫu | `SOUL.md` và `AGENTS.md`; `IDENTITY.md` cho tên | `SOUL.md`, cùng `AGENTS.md` hoặc `.hermes.md` |
| Thông tin | `MEMORY.md` | `memories/MEMORY.md` |
| Sở thích | `USER.md` | `memories/USER.md` |
| Sự kiện | 60 ghi chú hằng ngày mới nhất trong `memory/` | |
| Kỹ năng | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Quy trình | Tác vụ theo lịch trong `cron/jobs.json` | Tác vụ theo lịch trong `cron/jobs.json` |

Trong quá trình đó:

- **Không bao giờ đọc:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, cơ sở dữ liệu, phiên, nhật ký và lịch sử chạy.
- **Không chuyển thành quy trình, kèm ghi chú:** tác vụ đã tạm dừng, chạy một lần, đã xong và không đọc được. Tác vụ chạy theo múi giờ của bạn.
- **Tự sửa:** tên kỹ năng không hợp lệ sẽ được đổi, nên `Weekly Report` thành `weekly-report`.
- **Các tệp khác** (như `HEARTBEAT.md` hoặc ghi chú) có thể được sao chép vào `~/imported/openclaw/` hoặc `~/imported/hermes/` trên máy tính của bot mới. Chọn **Sao chép … tệp khác** để làm vậy.

Việc nhập phải qua cùng bước xem lại và giới hạn như mẫu, nên chỉ có một cách để tạo bot từ bên ngoài Casama.

## Dán thiết lập của bot

Đưa bot từ Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet hoặc Cowork, Hark Pro, Instinct, hoặc bất kỳ ứng dụng nào có bot tự mô tả được. Bot cũ của bạn trả lời một câu lệnh bằng phần thiết lập của nó, và bạn dán câu trả lời vào Casama. Không có gì được đọc từ máy chủ của ứng dụng kia.

1. Chọn **Thêm** (nút **+**) → **Nhập Agent** → **Dán thiết lập của bot**.
2. Chọn nơi bot của bạn đang ở. **Sao chép** câu lệnh và gửi cho bot cũ.
3. Dán toàn bộ câu trả lời của bot vào **2. Dán câu trả lời của bot**, rồi chọn **Tiếp theo**.
4. Xem lại những gì tìm được, bỏ chọn những gì bạn không muốn, và chọn **Nhập Agent**.

Câu lệnh yêu cầu một định dạng cố định:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

Cái gì trở thành cái gì:

| Trong câu trả lời | Trong Casama |
| --- | --- |
| `NAME`, `ABOUT` | Tên và mô tả của bot |
| `INSTRUCTIONS` | Hướng dẫn của bot |
| `ASK_FIRST` | Danh sách "Hỏi tôi trước khi" trong hướng dẫn; quy tắc như "bất cứ việc gì" sẽ đặt bot hỏi mọi lúc |
| `SCHEDULE` | Quy trình. Thời gian có thể là `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` hoặc `every 30 minutes`, và chạy theo múi giờ của bạn |
| `EVENT` | Không chuyển thành quy trình. Một ghi chú nêu trình kích hoạt gần nhất: Cuộc họp, Tin nhắn, GitHub hoặc webhook |
| `SKILL` | Kỹ năng, với các bước làm hướng dẫn của kỹ năng |
| `APP` | Hiện dưới dạng ứng dụng cần kết nối sau khi nhập |
| `MEMORY`, `PREFERENCE` | Ký ức |

Trong quá trình đó:

- **Khóa bị xóa.** Các dòng trông giống khóa, token, mật khẩu hoặc số thẻ bị loại bỏ trước khi đọc bất cứ thứ gì, kèm ghi chú cho biết số lượng.
- **Markdown không sao.** Nhãn in đậm, tiêu đề như `## Schedules`, danh sách gạch đầu dòng và khối mã đều dùng được.
- **Văn bản nào cũng được.** Nếu nội dung dán không theo định dạng, ví dụ văn bản sao chép từ trang cài đặt, toàn bộ sẽ thành hướng dẫn của bot, kèm ghi chú.
- **Những gì không được chuyển sang:** máy tính, tệp và phiên đăng nhập của ứng dụng kia. Hãy đăng nhập lại vào các ứng dụng của bot trong Tích hợp.
- **ChatGPT Dots** không có lịch chạy, và không liệt kê được từng ký ức, nên bản nhập từ Dots chủ yếu là hướng dẫn.
- **Hark Pro** không có trí nhớ ở EEA, Vương quốc Anh hoặc Thụy Sĩ, nên bản nhập từ đó không có ký ức.
- **Instinct** hoạt động qua tin nhắn văn bản, nên câu lệnh của nó ngắn và yêu cầu các dòng thuần, không định dạng. Nếu câu trả lời đến thành nhiều tin nhắn, hãy dán tất cả vào ô cùng lúc.

Áp dụng cùng bước xem lại và giới hạn như mẫu.

## Nhập ký ức từ ChatGPT hoặc Claude

1. Mở màn hình **Trí nhớ** của bot và chọn nút nhập.
2. **Sao chép** câu lệnh vào ChatGPT hoặc Claude, rồi dán câu trả lời vào **Câu trả lời** và chọn **Tiếp theo**.
3. Bỏ chọn những gì sai, rồi chọn **Lưu**.

Xem [Trí nhớ và kiến thức](/guide/memory).

## Chia sẻ những gì bot tạo

Trang, hình ảnh, video, âm thanh, tài liệu và tệp bot tạo được lưu trong [Thư viện](/guide/library), và mỗi mục đều chia sẻ riêng được.

1. Mở mục đó trong Thư viện.
2. Trong **Ai có thể xem**, chọn **Chỉ mình tôi**, **Không gian làm việc** hoặc **Bất kỳ ai có liên kết**.

**Bất kỳ ai có liên kết** cho một liên kết công khai mà bất kỳ ai cũng mở được mà không cần đăng nhập. Công khai lại sẽ tạo liên kết mới, và liên kết cũ ngừng hoạt động. Mỗi không gian làm việc tạo được tối đa 20 liên kết công khai mới mỗi ngày, và mọi mục công khai đều có liên kết để người xem báo cáo. Xem [Thư viện](/guide/library) để biết chi tiết.

Để đưa trang web lên mạng tại địa chỉ riêng, hoặc trên tên miền của bạn, xem [Trang web và tên miền](/guide/sites-and-domains).

## Chia sẻ hoặc xuất cuộc chat

Qua [HTTP API](/develop/api), bạn có thể:

- **Xuất cuộc chat** dạng Markdown hoặc JSON (`GET /v1/conversations/{id}/export`). Bản xuất chỉ có những gì bạn thấy được trong đó.
- **Chia sẻ liên kết chỉ đọc** đến một cuộc chat (`POST /v1/conversations/{id}/share` với `public: true`). Liên kết hiện cuộc chat như người bắt đầu đã thấy, với tệp đính kèm chỉ liệt kê theo tên. Chia sẻ lại sẽ tạo liên kết mới; `public: false` tắt chia sẻ. Chỉ người bắt đầu cuộc chat hoặc người quản lý bot mới chia sẻ được, và cuộc chat chứa dữ liệu cá nhân từ thiết bị không thể công khai.

Ứng dụng chưa có nút cho các việc này.

## Giới hạn

- Một mẫu chứa tối đa 30 kỹ năng, 20 quy trình, 200 ký ức và 20.000 ký tự hướng dẫn. Bản nhập agent vượt các giới hạn này sẽ bị cắt bớt, kèm ghi chú.
- Tệp tải lên của agent có thể tối đa 50 MB và 3.000 tệp.
- Không thể thu hồi liên kết chia sẻ mẫu từ ứng dụng; liên kết hết hạn sau 30 ngày.
- Ứng dụng chỉ chia sẻ bot với từng thành viên. Quyền truy cập theo vai trò cần dùng API (`PUT /v1/bots/{id}/access`).
- Các phiên bản OpenClaw mới hơn lưu tác vụ theo lịch trong cơ sở dữ liệu, vốn không được đọc, nên các tác vụ đó không được chuyển sang.
- Các tệp khác được giữ một ngày sau khi nhập agent. Nếu bot mới chưa có máy tính, các tệp không sao chép được; hãy cấp máy tính cho bot và nhập lại.

## Liên quan

- [Bộ gói](/guide/packs): chia sẻ nhiều bot cùng kỹ năng và quy trình trong một liên kết
- [Mẫu bot](/develop/bot-templates)
- [Bot và mô hình](/guide/bots)
- [Trí nhớ và kiến thức](/guide/memory)
- [Không gian làm việc và nhóm](/guide/workspaces)
