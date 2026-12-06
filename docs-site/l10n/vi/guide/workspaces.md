# Không gian làm việc và nhóm

Không gian làm việc chứa các bot của bạn, máy tính của chúng, trí nhớ, kết nối, bí mật, thanh toán và những người bạn làm việc cùng. Hãy dùng các không gian làm việc riêng để tách bạch mọi thứ, chẳng hạn công việc và gia đình, hoặc mỗi nhóm một không gian. Không có gì được chia sẻ giữa các không gian làm việc.

## Tạo và chuyển đổi không gian làm việc

Không gian làm việc đầu tiên được tạo sẵn cho bạn vào lần đầu đăng nhập, đặt theo tên bạn (ví dụ "Không gian của Ana"). Nếu sau này bạn đổi tên trong **Cài đặt → Giới thiệu về bạn**, không gian làm việc vẫn mang tên do Casama đặt sẽ được đổi tên theo. Tên do chính bạn chọn sẽ không bao giờ bị đổi.

Bộ chuyển không gian làm việc nằm ở đầu thanh bên trên màn hình lớn, trên thanh điều hướng dọc ở màn hình vừa, và ở thanh tiêu đề trên điện thoại. Một chấm trên đó nghĩa là có không gian làm việc khác đang có phê duyệt chờ xử lý hoặc thông báo chưa đọc.

Để tạo một không gian làm việc:

1. Mở bộ chuyển không gian làm việc.
2. Chạm **Không gian làm việc mới**.
3. Nhập **Tên không gian làm việc**, chọn **Biểu tượng** và **Màu sắc**, rồi xác nhận.

Bạn trở thành chủ sở hữu của không gian làm việc. Để chuyển đổi, mở bộ chuyển và chọn một không gian làm việc. Ứng dụng ghi nhớ lựa chọn của bạn trên từng thiết bị.

Từ CLI:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Để đổi tên một không gian làm việc hoặc thay đổi diện mạo của nó, chủ sở hữu hoặc quản trị viên mở **Cài đặt → Cài đặt không gian làm việc**.

## Vai trò

Mỗi thành viên có một vai trò: **Chủ sở hữu**, **Quản trị viên** hoặc **Thành viên**. Mỗi vai trò làm được mọi thứ mà vai trò bên dưới làm được.

| Vai trò | Có thể làm gì |
| --- | --- |
| **Thành viên** | Tạo bot và quản lý các bot mình đã tạo; dùng bot của nhóm; trả lời phê duyệt cho các bot mình dùng được; xem mức sử dụng và gói; quản lý giờ yên lặng, đăng nhập hai bước và dữ liệu của chính mình |
| **Quản trị viên** | Mời mọi người (qua liên kết, mã hoặc email) làm thành viên hoặc quản trị viên; phê duyệt yêu cầu tham gia; mở không gian làm việc cho tên miền email của mình; đổi tên không gian làm việc và thay đổi diện mạo; quản lý mọi bot của nhóm; thêm quy tắc hành động cho không gian làm việc; đặt thời gian lưu lịch sử lượt chạy; bắt buộc đăng nhập hai bước; quản lý cài đặt không gian làm việc như bot nói chuyện với nhau, cuộc gọi điện thoại, nơi lưu bí mật và trí nhớ, kết nối ứng dụng AI và tệp không gian làm việc; mua gói và tín dụng, và tạo khóa Casama Link trên Casama Cloud |
| **Chủ sở hữu** | Mọi thứ ở trên, cộng thêm bật mã hóa và thiết lập thanh toán |

Trên máy chủ [tự lưu trữ](/self-hosting/), giấy phép cá nhân có một thành viên. Mời người thứ hai, và chia sẻ không gian làm việc, cần có [giấy phép doanh nghiệp](/self-hosting/licenses).

Một không gian làm việc luôn có ít nhất một chủ sở hữu. Chỉ chủ sở hữu mới có thể chỉ định người khác làm chủ sở hữu, và hiện chưa có màn hình cho việc đó (xem [Giới hạn](#limits)). Bot riêng tư chỉ hiển thị với người đã tạo bot và những người họ chia sẻ. Xem [Chia sẻ](/guide/sharing).

## Mời mọi người

Chủ sở hữu và quản trị viên mời mọi người từ **Cài đặt → Mọi người**. Bộ chuyển không gian làm việc có lối tắt **Mời mọi người**. Thành viên cũng có thể mở **Mọi người** để xem ai đang ở trong không gian làm việc.

### Liên kết mời

Mỗi không gian làm việc có một liên kết mời cố định. Bất kỳ ai mở liên kết đều có thể tham gia với vai trò thành viên.

1. Mở **Cài đặt → Mọi người**.
2. Trong **Liên kết mời**, chạm **Sao chép liên kết** hoặc **Chia sẻ**. Để mời ai đó đang ở cùng phòng, hoặc để chuyển từ máy tính sang điện thoại, chạm **Mã QR** và cho họ quét.

Liên kết luôn giữ nguyên, nên bạn có thể sao chép lại bất cứ khi nào cần. Để liên kết ngừng hoạt động, chạm **Đặt lại liên kết**. Liên kết cũ ngừng ngay lập tức và bạn nhận một liên kết mới; những người đã tham gia vẫn ở lại.

Bật **Hỏi ý kiến tôi trước khi người khác tham gia** để có thể đăng liên kết ở nơi bán công khai một cách an toàn. Khi đó, người dùng liên kết sẽ gửi yêu cầu tham gia, và yêu cầu của họ chờ trong **Đang chờ tham gia**, nơi chủ sở hữu hoặc quản trị viên chạm **Phê duyệt** hoặc **Từ chối**. Quản trị viên nhận thông báo cho mỗi yêu cầu.

### Mã mời

Để đọc to trong cuộc gọi hoặc nhập trên thiết bị khác, chạm **Lấy mã**. Bạn nhận một mã ngắn như `7F3Q-9XWD`. Mã có hiệu lực trong 48 giờ và không khắt khe về cách nhập: chữ thường, dấu cách, hoặc chữ O thay cho số không đều được. Mã không dùng các chữ cái trông giống nhau.

### Qua email

1. Trong **Mời qua email**, dán một hoặc nhiều địa chỉ, phân tách bằng dấu phẩy hoặc xuống dòng.
2. Bật **Mời làm quản trị viên** nếu họ nên là quản trị viên.
3. Chạm **Gửi lời mời** (hoặc **Gửi 3 lời mời**).

Điều xảy ra tiếp theo tùy thuộc vào việc máy chủ có gửi được email hay không:

- **Khi đã thiết lập email**, mỗi người nhận một email kèm liên kết. Liên kết có hiệu lực trong 7 ngày, chỉ cho địa chỉ đã được gửi đến.
- **Khi không có email**, ứng dụng liệt kê từng người kèm liên kết của họ. Hãy sao chép và tự gửi cho họ.

Lời mời chưa được chấp nhận được liệt kê trong **Lời mời chưa được chấp nhận**. Mở menu bên cạnh một lời mời để **Gửi lại** (liên kết mới, có hiệu lực thêm 7 ngày) hoặc **Hủy lời mời**.

Từ CLI:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Tham gia theo tên miền email

Nếu bạn đăng nhập bằng email công việc đã xác minh, hãy bật **Anyone with a verified @example.com email can join** trong **Tham gia theo tên miền email**. Khi đó, những người có địa chỉ đã xác minh thuộc tên miền đó sẽ thấy không gian làm việc mà không cần lời mời: người mới được đề xuất tham gia trước khi không gian làm việc đầu tiên của họ được tạo, và những người khác tìm thấy nó trong **Không gian làm việc bạn có thể tham gia** ở bộ chuyển không gian làm việc. Quản trị viên nhận thông báo khi có người tham gia theo cách này.

Bạn chỉ có thể mở không gian làm việc cho tên miền của chính mình, và không bao giờ cho các tên miền dùng chung như gmail.com hay outlook.com.

### Liên kết tùy chỉnh

Trong **Liên kết tùy chỉnh**, tạo một liên kết với **Vai trò** riêng (**Thành viên** hoặc **Quản trị viên**), **Hết hạn** (1, 7 hoặc 30 ngày, hoặc **Không bao giờ**) và **Lượt dùng** (1, 5, 25 hoặc **Không giới hạn**). Hãy sao chép hoặc chia sẻ ngay: vì lý do bảo mật, liên kết tùy chỉnh sẽ không hiện lại. Danh sách hiện từng liên kết và mã cùng vai trò, lượt dùng và nhãn **Đã thu hồi** nếu đã bị thu hồi; chạm **Thu hồi** để dừng một liên kết.

### Tham gia

Mở liên kết. Casama hiện thông tin không gian làm việc trước: tên, người đã mời bạn, số thành viên và vai trò bạn sẽ nhận. Chạm **Tham gia** (hoặc **Yêu cầu tham gia** khi quản trị viên phê duyệt người mới). Sau khi tham gia, bạn đến một trang chào mừng với các bot của không gian làm việc.

- **Chưa đăng nhập:** chạm **Đăng nhập để tham gia**. Casama ghi nhớ lời mời và hiện lại sau khi bạn đăng nhập, ngay cả khi ứng dụng đã khởi động lại.
- **Nhận được mã hoặc liên kết trong tin nhắn:** mở bộ chuyển không gian làm việc, chạm **Tham gia bằng liên kết hoặc mã** rồi dán hoặc nhập vào. Trên điện thoại, bạn cũng có thể quét mã QR. Trên Android và máy tính, liên kết bạn đã sao chép sẽ tự điền vào.
- **Liên kết dành cho máy chủ khác:** ứng dụng đề xuất chuyển sang máy chủ đó.

Người tạo lời mời nhận thông báo khi bạn tham gia.

**Mở liên kết trong ứng dụng.** Khi ứng dụng đã được cài, liên kết mời sẽ mở thẳng ứng dụng khi máy chủ đã công bố các tệp liên kết của ứng dụng (xem [Cấu hình](/self-hosting/configuration)). Nếu không, liên kết mở một trang trong trình duyệt với **Mở trong Casama**. Trên máy chủ tự lưu trữ không có ứng dụng web, trang đó do API cung cấp.

## Bắt buộc đăng nhập hai bước cho quản trị viên

Chủ sở hữu và quản trị viên có thể bắt buộc đăng nhập hai bước cho mọi người có quyền quản trị trong không gian làm việc.

1. Trước tiên, hãy thiết lập đăng nhập hai bước cho chính bạn. Xem [Quyền riêng tư và bảo mật](/guide/privacy#two-step-sign-in).
2. Mở **Cài đặt → Đăng nhập hai bước**.
3. Trong **Không gian làm việc**, bật **Bắt buộc đăng nhập hai bước cho chủ sở hữu và quản trị viên**.

Bạn chỉ có thể bật tùy chọn này từ một phiên mà bạn đã đăng nhập bằng mã, để bạn không tự khóa mình ra ngoài. Khi đã bật:

- Chủ sở hữu và quản trị viên không đăng nhập bằng mã chỉ có quyền truy cập của thành viên. Cài đặt sẽ nhắc họ thiết lập đăng nhập hai bước hoặc đăng nhập lại bằng mã.
- Thành viên không bị ảnh hưởng.

## Bắt buộc khóa ứng dụng

Chủ sở hữu và quản trị viên có thể bắt buộc [khóa ứng dụng](/guide/privacy#app-lock) trên mọi thiết bị mở Casama với không gian làm việc này.

1. Trước tiên, hãy bật khóa ứng dụng trên thiết bị của chính bạn.
2. Mở **Cài đặt → Khóa ứng dụng**.
3. Trong **Không gian làm việc**, bật **Bắt buộc khóa ứng dụng**.

Khi đã bật, thành viên có thiết bị chưa bật khóa sẽ thấy **Bật khóa ứng dụng** trước mọi thứ khác, và không thể tắt khóa khi còn ở trong không gian làm việc. Thành viên dùng web cần có khóa truy cập, nên máy chủ không hỗ trợ khóa truy cập sẽ không dùng được từ trình duyệt khi yêu cầu này đang bật.

Yêu cầu này do ứng dụng kiểm tra. Nó giữ các thiết bị của chính thành viên ở trạng thái khóa; nó không thể ngăn người dùng API hoặc phiên bản ứng dụng cũ hơn.

## Đăng nhập một lần cho doanh nghiệp (SAML)

Đăng nhập một lần SAML là tính năng dành cho doanh nghiệp. Tính năng này cần giấy phép có bao gồm nó (giấy phép doanh nghiệp theo năm; khi tự lưu trữ, khóa được đặt trong `CASAMA_LICENSE_KEY` hoặc trong ứng dụng) và, khi tự lưu trữ, cần `SUPABASE_SERVICE_ROLE_KEY` cùng SAML được bật trong dịch vụ xác thực. Không có khóa hợp lệ, các endpoint doanh nghiệp trả về `402 license_required`; phần còn lại của Casama vẫn hoạt động bình thường.

Chủ sở hữu và quản trị viên thiết lập tính năng này qua API:

1. Lấy bản ghi xác minh cho từng tên miền email: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Thêm bản ghi TXT được trả về (`casama-verification=...`) vào DNS của tên miền đó.
3. Đăng ký nhà cung cấp danh tính bằng URL metadata (hoặc XML) và các tên miền của bạn:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Mọi người đăng nhập bằng cách chạm **Tiếp tục với SSO** trên màn hình đăng nhập và nhập email công việc. Casama chuyển họ đến nhà cung cấp danh tính của bạn.

`GET /v1/orgs/{id}/sso` hiển thị cấu hình và `DELETE` sẽ xóa nó. Mỗi tên miền chỉ có thể thuộc về SSO của một không gian làm việc.

Với cùng giấy phép đó, chủ sở hữu và quản trị viên cũng có thể tải nhật ký kiểm tra của không gian làm việc dưới dạng CSV hoặc JSON (`GET /v1/orgs/{id}/audit-log/export`, tùy chọn thêm `from`, `to` và `format=json`; mặc định là 90 ngày gần nhất).

## Bảng quản trị

Trên máy chủ tự lưu trữ, chủ sở hữu phiên bản có một bảng quản trị cho toàn bộ máy chủ. Chủ sở hữu phiên bản là bất kỳ ai có trong `INSTANCE_ADMIN_EMAILS`, hoặc người đầu tiên đăng ký khi biến này chưa được đặt.

Mở **Cài đặt → Admin console**. Bảng quản trị tự khóa sau một khoảng thời gian không dùng ngắn (hiển thị trong ô đếm ngược) và mở khóa bằng một phương thức mỗi lần — khóa màn hình của thiết bị (bao gồm Face ID, vân tay, hoặc Touch ID / mật khẩu Mac trên các bản dựng Mac đã ký), khóa truy cập, mã PIN, mật khẩu hoặc mã qua email.

Các mục được nhóm dưới **Money**, **People** và **System** (danh sách bên cạnh có huy hiệu cần chú ý trên màn hình rộng, hoặc trang tổng quan trên điện thoại; nhấn **Cmd+K** / **Ctrl+K** để chuyển thẳng đến một mục):

| Nhóm | Các mục và những gì bạn có thể làm |
| --- | --- |
| **Overview** | Các tổng số như bot, **Máy tính đang chạy** và **Máy tính cá nhân trực tuyến**; các mục cần chú ý; điều khiển tài khoản không hoạt động; dung lượng máy chủ; phiên bản Casama và thông báo cập nhật |
| **Growth** | Lượt đăng ký và số người hoạt động theo ngày, lượt chạy của bot theo loại kèm số lỗi, các bước đầu tiên của người mới (tạo bot, gửi tin nhắn, nhận được kết quả hữu ích, quay lại), các nhóm quay lại theo tuần, số người đăng ký trả phí và doanh thu hằng tháng theo giá niêm yết, lý do lượt chạy thất bại, và tốc độ trả lời, trong 7, 30 hoặc 90 ngày. Các tài khoản được đánh dấu **Count as team** trong **Users** (và các chủ sở hữu của máy chủ) không được tính |
| **Money** | **Pricing** (tên gói, giá, giới hạn, sản phẩm trên cửa hàng, gói tín dụng và mặc định của màn hình nâng cấp), **Costs** (chi tiêu theo dịch vụ, khóa, ứng dụng, mô hình và không gian làm việc, có xuất CSV), **Vendors** (số dư, hạn mức và ngày gia hạn của nhà cung cấp), **Resets** ([lượt đặt lại đã lưu](/guide/saved-resets)), **Free plans** (gói tặng và mã quà tặng) và **Domains** (đơn đặt và gia hạn tên miền) |
| **People** | **Users** (tài khoản, không gian làm việc, lần đăng nhập gần nhất, trạng thái không hoạt động, **Keep** và **Count as team**), **Workspaces** (thành viên, bot, **Sửa hạn mức**, **Đình chỉ** / **Bỏ đình chỉ**), **Waitlist** (hàng chờ và lời mời), **Support** (phiếu hỗ trợ đang mở), **Reports** (báo cáo nội dung) và **Abuse** (hoạt động đáng ngờ) |
| **System** | **Services** (trạng thái các dịch vụ tùy chọn, **App settings** cho phiên bản tối thiểu, bảo trì, thông báo, cờ tính năng và liên kết, **Email words** cho nội dung email chào mừng và email tổng hợp, và giới hạn cuộc gọi) |

Thông báo cập nhật chỉ xuất hiện khi máy chủ đặt `UPDATE_CHECK_URL`; nếu không, máy chủ không bao giờ kiểm tra cập nhật.

### Bot quản trị

Chủ sở hữu phiên bản có thể cho một trong các bot của mình giúp vận hành máy chủ ngay từ cuộc chat: tra cứu tài khoản và danh sách chờ, cho người khác vào, cấm và bỏ cấm tài khoản, đình chỉ hoặc bỏ đình chỉ không gian làm việc, quản lý [lượt đặt lại đã lưu](./saved-resets.md), và tặng gói miễn phí. Bot chỉ đề xuất; **mọi thay đổi đều chờ chủ sở hữu phê duyệt trong ứng dụng**, bất kể mức tự chủ, Toàn quyền truy cập hay quy tắc hành động của bot nói gì.

Tính năng này chỉ hoạt động khi tất cả các điều sau đều đúng:

- `INSTANCE_ADMIN_EMAILS` đã được đặt (phương án dự phòng "người đầu tiên đăng ký" không được tính) và email của chủ sở hữu đã được xác nhận;
- chủ sở hữu đã bật tính năng cho bot đó (`PUT /v1/admin/admin-bot` với `{"enabled": true, "bot_id": "..."}`, hoặc `scripts/admin-bot.sh on BOT_ID`);
- mọi người trong không gian làm việc của bot đều là chủ sở hữu phiên bản;
- đó là cuộc chat một-một của chính chủ sở hữu với bot trong ứng dụng Casama: không phải quy trình, tin chủ động, chat nhóm, cuộc gọi, hay ứng dụng chat như Telegram hoặc Slack.

Phê duyệt quản trị không thể trả lời từ đồng hồ, tiện ích, thông báo, ứng dụng chat hay ứng dụng khách MCP, và không thể đặt là "luôn cho phép". Mỗi hành động kiểm tra lại phê duyệt của nó khi chạy, tối đa 25 người mỗi hành động và 60 hành động mỗi giờ. Mọi hành động đều có trong nhật ký kiểm tra dưới dạng `admin_bot.<action>`.

Lệnh cấm sẽ chặn đăng nhập, kết thúc các phiên của người đó và đình chỉ các không gian làm việc mà chỉ mình họ sở hữu. Các không gian làm việc họ dùng chung vẫn tiếp tục chạy cho những người khác. Bỏ cấm sẽ gỡ lệnh cấm và các lệnh đình chỉ đó.

Với lượt đặt lại đã lưu, bot có thể, mà không cần hỏi, cho xem tính năng đang bật hay không và mọi chiến dịch kèm số liệu, các lượt đặt lại và lịch sử của một không gian làm việc, nhật ký, và bản xem trước về việc một đợt phát sẽ đến được ai và có thể tốn bao nhiêu. Mỗi thay đổi đều hiện thẻ phê duyệt trước: bật hoặc tắt lượt đặt lại đã lưu và các giới hạn của chúng, tạo chiến dịch (luôn kèm tổng ngân sách), sửa, lên lịch, tạm dừng, tiếp tục, hủy hoặc xóa một chiến dịch, tặng một lượt đặt lại cho một không gian làm việc, và thu hồi hoặc hoàn tác một lượt đặt lại. Chúng tuân theo cùng quy tắc như Admin → Resets, và nhật ký lượt đặt lại đã lưu ghi tên chủ sở hữu đã phê duyệt.

Với gói miễn phí (Casama Cloud), bot có thể, mà không cần hỏi, liệt kê công tắc, các gói miễn phí đang chạy và mã quà tặng. Tặng gói, kéo dài gói, kết thúc gói, tạo mã quà tặng và vô hiệu hóa hoặc bật lại mã đều hiện thẻ phê duyệt trước. Mã quà tặng mới chỉ xuất hiện một lần, trong kết quả ngay trong cuộc chat riêng của chủ sở hữu.

## Giới hạn người có thể đăng ký

Trên máy chủ tự lưu trữ, bạn có thể đóng đăng ký hoặc chỉ cho phép một số người nhất định:

- `DISABLE_SIGNUP=true` khiến máy chủ chỉ cho vào bằng lời mời khi các tài khoản đầu tiên đã tồn tại.
- `SIGNUP_ALLOWED_EMAILS` chỉ cho phép các email hoặc tên miền được liệt kê (ví dụ `ana@example.com,@example.com`). Biến này áp dụng cho mọi phương thức đăng nhập, kể cả Google. Nó cần hook đăng ký được thiết lập; nếu không có hook, việc đăng ký sẽ bị từ chối thay vì mở cho tất cả mọi người.

Xem [Cấu hình](/self-hosting/configuration).

## Giới hạn

- **Mọi người** liệt kê các thành viên, nhưng việc đổi vai trò của ai đó, xóa thành viên hoặc rời khỏi không gian làm việc hiện chưa có trong ứng dụng hay CLI.
- Tham gia theo tên miền email cần địa chỉ email đã xác minh, và chỉ nhận thành viên.
- Lời mời sai bị giới hạn 10 lần thử trong 10 phút cho mỗi người (hoặc mỗi địa chỉ, khi chưa đăng nhập).
- Trên Casama Cloud, số chỗ của gói giới hạn số người một không gian làm việc có thể có. Gói Miễn phí và Plus có một chỗ, là chủ sở hữu; Pro và Max có thể mua thêm. Xem [Mức sử dụng, ngân sách và gói](/guide/usage#plans).
- Trên Casama Cloud, mỗi người có thể sở hữu tối đa năm không gian làm việc.
- Đăng nhập bằng SSO không tự thêm ai vào không gian làm việc. Hãy mời mọi người như bình thường.
- Thiết lập SSO và xuất nhật ký kiểm tra chưa có màn hình trong ứng dụng; hãy dùng API.

## Liên quan

- [Quyền riêng tư và bảo mật](/guide/privacy)
- [Chia sẻ](/guide/sharing)
- [Mức sử dụng, ngân sách và gói](/guide/usage)
- [Cấu hình tự lưu trữ](/self-hosting/configuration)
- [API](/develop/api)
