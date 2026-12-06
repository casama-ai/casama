# Thanh toán có phê duyệt

Bot có thể thanh toán cho người bán thay bạn, như thanh toán một đơn hàng trên trang web, bằng thẻ ảo dùng một lần mà bạn phê duyệt mỗi lần. Thẻ được phát hành từ tài khoản Stripe Issuing riêng của không gian làm việc, và bot không bao giờ thấy số thẻ.

## Thiết lập thanh toán

Chủ sở hữu không gian làm việc kết nối thanh toán một lần.

1. Trong Stripe, đảm bảo tài khoản của bạn có Issuing.
2. Trong Casama, mở **Cài đặt** → **Cài đặt không gian làm việc** → **Thanh toán**.
3. Nhập **Khóa bí mật Stripe (có Issuing)**.
4. Trong Stripe, thêm một webhook trỏ tới địa chỉ hiện trong **Trỏ webhook Stripe tới đây**, cho các sự kiện `issuing_authorization.request` và `issuing_authorization.created`. Dán **Mã bí mật ký webhook** của nó vào Casama.
5. Điền thông tin chủ thẻ: **Tên trên thẻ**, email, địa chỉ và quốc gia.
6. Đặt giới hạn (xem bên dưới), rồi chạm **Lưu**.

Casama kiểm tra khóa trước khi lưu, lưu khóa và mã bí mật ký ở dạng mã hóa, và tạo chủ thẻ trong tài khoản Stripe của bạn.

## Giới hạn chi tiêu

| Giới hạn                                 | Mặc định | Giới hạn điều gì                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Giới hạn không gian làm việc mỗi tháng (USD)**   | $500    | Tổng số tiền đã phê duyệt cho mọi bot trong tháng này   |
| **Giới hạn mỗi bot mỗi tháng (USD)**     | $200    | Số tiền đã phê duyệt cho từng bot trong tháng này      |

Giới hạn tính số tiền của các thẻ đã phát hành và đã dùng trong tháng dương lịch hiện tại. Yêu cầu nào vượt giới hạn sẽ bị từ chối trước khi có thẻ. Dòng **Thanh toán** cho biết đã chi bao nhiêu trong tháng này.

## Một lần thanh toán diễn ra thế nào

1. Bot xin thanh toán, kèm người bán, số tiền, loại tiền và lý do.
2. Bạn nhận thẻ phê duyệt ghi số tiền và người bán, như "for $89.50". Hãy phê duyệt hoặc từ chối.
3. Khi bạn phê duyệt, Casama phát hành một thẻ ảo cho đúng giao dịch mua đó.
4. Bot điền biểu mẫu thanh toán. Bot nhận các giá trị giữ chỗ, không phải thông tin thẻ, và Casama điền số thẻ thật, ngày hết hạn và mã bảo mật vào trang.
5. Khi người bán trừ tiền thẻ, Stripe yêu cầu Casama duyệt theo thời gian thực. Casama chỉ duyệt đúng khoản trừ tiền hợp lệ, rồi hủy thẻ.

::: warning Thanh toán luôn hỏi trước
Mọi lần thanh toán đều hỏi bạn trước, bất kể mức tự chủ của bot, quyền "luôn cho phép" hay quy tắc hành động. Chọn "luôn cho phép" trên một phê duyệt thanh toán không có tác dụng.
:::

## Quy tắc của thẻ

Mỗi thẻ:

- **Chỉ dùng một lần.** Sau khoản trừ tiền đầu tiên được duyệt, thẻ bị hủy.
- **Giới hạn ở số tiền cộng thêm 5%**, để bù thuế hoặc chênh lệch nhỏ.
- **Giới hạn trong một giờ.** Thẻ không dùng sẽ tự động bị hủy.
- **Gắn với người bán.** Khoản trừ tiền chỉ được duyệt nếu một từ đặc trưng trong tên người bán đã được phê duyệt xuất hiện trong tên người bán của khoản trừ tiền, loại tiền khớp, số tiền nằm trong mức 5%, và thẻ vẫn còn hiệu lực.

Một số giao dịch mua không bao giờ được phép, và không quy tắc nào nới lỏng được điều này. Casama từ chối các giao dịch này trước khi có thẻ, dựa trên người bán và lý do:

- Chứng khoán, cổ phiếu và công ty môi giới
- Tiền mã hóa
- Thẻ quà tặng và thẻ trả trước
- Chuyển tiền và chuyển khoản điện tử
- Ứng dụng thanh toán dùng để trả tiền cho cá nhân

Để chắc chắn hơn, mọi thẻ còn chặn các nhóm người bán sau: môi giới chứng khoán, lệnh chuyển tiền, nạp tiền vào thẻ lưu giá trị và thẻ quà tặng, chuyển khoản điện tử, tổ chức tài chính, giải ngân tiền mặt và cờ bạc.

## Giữ kín thông tin thẻ

Bot chỉ xử lý các giá trị giữ chỗ. Casama chỉ điền giá trị thật:

- trong các công cụ nhận bí mật, như điền biểu mẫu web hoặc gửi yêu cầu HTTP,
- cho thẻ được phát hành cho chính lượt chạy đó, khi thẻ vẫn còn hiệu lực.

Giá trị đã điền được xóa khỏi đầu ra của công cụ, nên thông tin thẻ không bao giờ đến được mô hình, dòng thời gian hay nhật ký.

## Xem lại các khoản thanh toán

Mục **Thanh toán** trong cài đặt không gian làm việc liệt kê năm thẻ gần nhất, kèm số tiền, người bán, trạng thái và lý do. Trạng thái gồm đã phát hành, đã dùng, bị từ chối, hết hạn và đã hủy.

## Giới hạn

- Thanh toán chỉ hoạt động với tài khoản Stripe Issuing của riêng bạn. Không có thẻ do Casama phát hành trên Casama Cloud.
- Chỉ chủ sở hữu mới thiết lập được thanh toán và thay đổi giới hạn.
- Giới hạn mỗi bot áp dụng cho mọi bot. Hiện chưa có cài đặt để đặt giới hạn khác cho một bot.
- Giới hạn hằng tháng được đặt bằng đô la Mỹ và so với số tiền của từng thẻ như khi được yêu cầu, không quy đổi tiền tệ.
- Kết nối Stripe làm theo tài liệu API công khai của Stripe và đã được thử với môi trường giả lập, chưa thử với tài khoản Issuing thật.

## Liên quan

- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Ứng dụng và kết nối](/guide/connections)
- [Mức sử dụng và ngân sách](/guide/usage)
- [Quyền riêng tư và dữ liệu](/guide/privacy)
