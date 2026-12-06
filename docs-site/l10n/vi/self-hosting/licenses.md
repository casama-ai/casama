# Giấy phép

Máy chủ Casama tự lưu trữ chạy theo một khóa giấy phép. Có ba loại.

| | Cá nhân | Dùng thử | Doanh nghiệp |
| --- | --- | --- | --- |
| **Dành cho ai** | Một người, dùng cho mục đích cá nhân, trên máy tính hoặc máy chủ của bạn | Đánh giá Casama cho doanh nghiệp | Công việc và công ty |
| **Giá** | Miễn phí | Miễn phí | $29 cho mỗi người dùng hoạt động mỗi tháng, hoặc $24 mỗi tháng khi thanh toán theo năm. [Liên hệ với chúng tôi](mailto:partners@casama.ai) |
| **Cách nhận** | Đăng nhập bằng tài khoản Casama | Yêu cầu tại [casama.ai/self-hosted](https://casama.ai/self-hosted); khóa được gửi qua email | Viết thư cho [partners@casama.ai](mailto:partners@casama.ai); khóa được gửi qua email |
| **Thời hạn** | 30 ngày, tự gia hạn trực tuyến | 30 ngày | Theo thỏa thuận |
| **Số người** | Một thành viên | Do khóa quy định | Số người dùng hoạt động tối đa bằng số suất |

## Cá nhân

Giấy phép cá nhân là miễn phí. Giấy phép dành cho một người và cho mục đích cá nhân, không dành cho công việc hay doanh nghiệp. Giấy phép áp dụng cho máy tính hoặc máy chủ của riêng bạn.

Giấy phép bao gồm những gì người dùng Casama Cloud Pro có, trừ mô hình của Casama Cloud: một thành viên, số bot tùy máy của bạn chạy được, khóa nhà cung cấp của riêng bạn và endpoint tương thích OpenAI (kể cả endpoint cục bộ), và một địa chỉ [Casama Link](/self-hosting/remote-access).

Chia sẻ không gian làm việc, đăng nhập một lần và xuất nhật ký kiểm tra cần giấy phép doanh nghiệp. Mời người thứ hai sẽ yêu cầu giấy phép đó.

**Để nhận giấy phép**, hãy đăng nhập bằng tài khoản Casama khi máy chủ yêu cầu. Trong ứng dụng máy tính, đây là một bước của quá trình thiết lập. Trên máy chủ, hãy dùng ứng dụng Casama đã kết nối với nó, hoặc chạy `casama selfhost license personal`. Nếu chưa có tài khoản Casama, bạn có thể tạo ngay trong bước đó: yêu cầu giấy phép cá nhân cho phép địa chỉ email của bạn vượt qua danh sách mời.

## Doanh nghiệp

Doanh nghiệp cần giấy phép trả phí cho mỗi người dùng hoạt động: $29 cho mỗi người dùng hoạt động mỗi tháng, hoặc $24 mỗi tháng khi thanh toán theo năm. Người dùng hoạt động là thành viên đã dùng máy chủ trong tháng đó. Hãy viết thư cho [partners@casama.ai](mailto:partners@casama.ai). Giấy phép năm có thể thêm đăng nhập một lần, chuyển tiếp nhật ký kiểm tra và khóa ngoại tuyến.

### Dùng thử trước

Nhập địa chỉ email của bạn tại [casama.ai/self-hosted](https://casama.ai/self-hosted) và chúng tôi sẽ gửi email cho bạn một khóa dùng thử 30 ngày. Khóa tự gắn với máy chủ của bạn vào lần gia hạn đầu tiên.

### Suất

Giấy phép doanh nghiệp tính theo người dùng hoạt động. Khi mọi suất đã được dùng, việc thêm thành viên sẽ thất bại với `license_seats` cho đến khi bạn có thêm suất hoặc xóa bớt một người.

### Khóa ngoại tuyến

Khóa ngoại tuyến, một phần của giấy phép năm, không gia hạn trực tuyến. Nhập nó như mọi khóa khác. Hãy yêu cầu khóa mới trước khi khóa cũ hết hạn.

## Nhập khóa

Làm một trong các cách sau:

- Mở ứng dụng Casama đã kết nối với máy chủ và chọn nhập khóa doanh nghiệp.
- Chạy `casama selfhost license` trên máy chủ.
- Đặt nó vào `.env` dưới dạng `CASAMA_LICENSE_KEY`, rồi chạy `casama selfhost up`.

Khi máy chủ chưa có giấy phép, bất kỳ ai truy cập được máy chủ đều có thể nhập giấy phép đầu tiên. Sau đó, chỉ chủ sở hữu instance mới đổi được. Khóa bạn đặt trong ứng dụng hoặc bằng CLI được lưu trong cơ sở dữ liệu và được ưu tiên hơn khóa trong `.env` nếu mới hơn.

## Gia hạn

Khóa cá nhân và dùng thử có thời hạn 30 ngày. Từ ngày thứ 20, máy chủ tự gia hạn chúng ở chế độ nền tại `api.casama.ai`. Việc này cần kết nối HTTPS ra ngoài thỉnh thoảng. Lần gia hạn chỉ gửi những gì được liệt kê trong [Những gì gửi về Casama](/self-hosting/what-goes-home).

## Khi giấy phép hết hạn

Dữ liệu của bạn không bao giờ bị khóa. Đăng nhập, đọc, xuất và sao lưu vẫn hoạt động.

| Khi nào | Điều gì xảy ra |
| --- | --- |
| Trước khi hết hạn | Mọi thứ đều hoạt động |
| 14 ngày sau khi hết hạn (thời gian ân hạn) | Mọi thứ đều hoạt động, và một biểu ngữ cho biết cách gia hạn |
| Sau thời gian ân hạn | Lượt chạy bot mới dừng với `license_expired`. Đọc, xuất và sao lưu vẫn hoạt động |

Gia hạn hoặc nhập khóa mới và bot sẽ hoạt động trở lại.

## Chuyển sang máy tính mới

Mỗi tài khoản có một giấy phép cá nhân. Để chuyển, hãy cài Casama trên máy tính hoặc máy chủ mới và đăng nhập bằng cùng tài khoản Casama. Giấy phép sẽ chuyển sang đó, và máy chủ cũ ngừng gia hạn. Khóa của máy chủ cũ dùng được đến khi hết hạn, sau đó áp dụng thời gian ân hạn.

Để mang dữ liệu theo, hãy [sao lưu](/self-hosting/operations#back-up-your-server) máy chủ cũ và khôi phục trên máy chủ mới.

## Kiểm tra giấy phép

Ứng dụng hiển thị trạng thái giấy phép. `casama selfhost license` hiển thị nó trong terminal. Máy chủ cũng trả lời mà không cần đăng nhập:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Kết quả trả về gồm trạng thái (`setup`, `active`, `grace` hoặc `expired`), phiên bản giấy phép, thời điểm khóa hết hạn, thời điểm kết thúc thời gian ân hạn, số thành viên và suất, và phiên bản engine.

## Điều khoản

Giấy phép không cho phép gỡ bỏ hoặc lách bước kiểm tra giấy phép, chia sẻ khóa, hoặc cung cấp engine cho người khác dưới dạng dịch vụ lưu trữ. Điều khoản đầy đủ đi kèm giấy phép, và [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) liệt kê những phần là mã nguồn mở.

## Liên quan

- [Tự lưu trữ](/self-hosting/)
- [Cập nhật và khôi phục phiên bản](/self-hosting/updates)
- [Những gì gửi về Casama](/self-hosting/what-goes-home)
