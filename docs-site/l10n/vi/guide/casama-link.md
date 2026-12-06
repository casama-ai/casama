# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link kết nối máy chủ Casama do bạn tự chạy với một không gian làm việc trên Casama Cloud. Trước đây nó có tên Casama Connect, và phần trả phí có tên Cloud Connect.

Casama Link có hai phần. Bạn có thể dùng một trong hai, hoặc cả hai.

| Phần | Mang lại gì cho máy chủ của bạn | Chi phí | Bắt đầu từ đâu |
| --- | --- | --- | --- |
| **Truy cập từ xa** | Một địa chỉ `https://….casama.link` mà điện thoại truy cập được mà không cần tên miền hay mở cổng, đăng nhập bằng cách quét mã, và thông báo trong các ứng dụng từ App Store và Google Play | Miễn phí ở mọi gói. Video trực tiếp khi ở xa máy tính có từ gói Plus trở lên. | [Dùng máy chủ trên điện thoại](/self-hosting/remote-access) |
| **Máy tính đám mây và tín dụng** | Máy tính của bot chạy trên Casama Cloud, và lệnh gọi mô hình trả bằng tín dụng Casama Cloud | Tính phí vào không gian làm việc trên đám mây | [Máy tính đám mây và tín dụng](/self-hosting/casama-link-cloud) |

Casama Link cần tài khoản Casama Cloud. Xem [Đăng ký](/guide/getting-an-invite).

Dù dùng cách nào, bot, chat, trí nhớ và tệp của bạn vẫn ở trên máy chủ của bạn. Casama Cloud lưu thông tin về máy chủ đã liên kết (tên, địa chỉ và lần cuối máy chủ báo về) và chuyển tiếp những gì phần bạn dùng cần: thông báo cho truy cập từ xa, lệnh máy tính và lệnh gọi mô hình cho phần trả phí.

<ReelEmbed id="i2" />

## Tôi cần phần nào?

- **Máy chủ của tôi chạy trên Mac hoặc PC, và tôi muốn dùng nó từ điện thoại.** Truy cập từ xa. Chạy `casama selfhost remote on`, hoặc chọn **Dùng trên điện thoại** trong **Cài đặt → Casama Link** của ứng dụng máy tính.
- **Máy chủ của tôi có tên miền riêng, nhưng thông báo không đến được các ứng dụng từ cửa hàng.** Chỉ cần phần thông báo của truy cập từ xa: `casama selfhost remote link`. Xem [Liên kết không cần địa chỉ](/self-hosting/remote-access#link-without-an-address).
- **Tôi không muốn lưu trữ máy tính cho bot hay quản lý khóa mô hình.** Máy tính đám mây và tín dụng.
- **Máy chạy máy chủ của tôi không chạy được máy tính cho bot.** Máy tính đám mây cho bot của máy chủ đó một nơi để chạy. Xem [Máy tính đám mây và tín dụng](/self-hosting/casama-link-cloud).

## Khóa

Mỗi máy chủ đã liên kết giữ một khóa (`kcc_…`) trong `CASAMA_CLOUD_KEY`. Khóa được làm gì tùy thuộc vào cách tạo khóa:

| Tạo bởi | Làm được | Tiêu tín dụng |
| --- | --- | --- |
| Liên kết (`casama selfhost remote on` hoặc `remote link`, hoặc ứng dụng máy tính) | Giữ địa chỉ, gửi thông báo | Không |
| **Khóa Casama Link mới** trong màn hình Thanh toán của Casama Cloud | Máy tính đám mây, tín dụng mô hình | Có |
| API (`POST /v1/orgs/{id}/link/keys` kèm `scopes`) | Kết hợp bất kỳ trong bốn quyền | Nếu bao gồm máy tính hoặc mô hình |

Chủ sở hữu và quản trị viên không gian làm việc xem máy chủ đã liên kết và khóa trong Casama Cloud tại **Cài đặt → Thanh toán**, mục **Phí theo máy chủ, máy chủ Casama Link và khóa**. Thu hồi một khóa sẽ khiến máy chủ đó ngừng dùng khóa ngay lập tức, và xóa địa chỉ của máy chủ nếu có.

## Liên quan

- [Dùng máy chủ trên điện thoại](/self-hosting/remote-access)
- [Máy tính đám mây và tín dụng](/self-hosting/casama-link-cloud)
- [Tự lưu trữ](/self-hosting/)
- [Mức sử dụng, ngân sách và gói](/guide/usage)
- [Quyền riêng tư và bảo mật](/guide/privacy)
