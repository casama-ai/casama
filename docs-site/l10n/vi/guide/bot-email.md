# Địa chỉ email của bot

Mỗi bot có thể có địa chỉ email riêng, như `ada@example.com`. Cấp cho bot một địa chỉ là mọi người có thể viết email cho bot; bot đọc thư và trả lời trong cùng chuỗi thư, kèm tệp. Hãy chuyển tiếp cho bot bất cứ thứ gì: hóa đơn, đặt chỗ, bản tin. Mỗi chuỗi thư cũng hiện thành một cuộc chat trong ứng dụng Casama.

Đây là dịch vụ của Casama Cloud. Không cần thiết lập gì: không tài khoản, không DNS, không webhook. (Máy chủ tự lưu trữ vẫn dùng [ứng dụng chat email tự mang](/guide/chat-apps), với địa chỉ nằm trên tên miền của riêng bạn.)

<ReelEmbed id="b8" />

## Nhận địa chỉ

Mở bot, rồi **Hồ sơ bot** → **Địa chỉ email**, và chọn một tên. Hoặc chỉ cần nhờ bot tự lấy địa chỉ: bot đề xuất một tên và bạn phê duyệt địa chỉ đầy đủ trước khi địa chỉ được nhận.

Vài quy tắc:

- Mỗi bot một địa chỉ. Một không gian làm việc có số địa chỉ tối đa theo gói.
- Tên được cấp theo nguyên tắc ai đến trước được trước trên toàn bộ Casama Cloud.
- **Tên không thể đổi về sau**, và tên đã giải phóng sẽ không bao giờ được cấp lại. Hãy chọn cẩn thận.
- Địa chỉ này dành cho bot: không có thông tin đăng nhập cho nó, và bạn không thể dùng nó làm hộp thư của riêng mình.

Ngay sau khi nhận địa chỉ, bot gửi cho bạn một thư chào mừng từ địa chỉ mới. Hãy trả lời thư đó, hoặc chuyển tiếp cho bot thứ gì đó, và xem chuỗi thư hiện thành một cuộc chat. Chuỗi email nhận một câu trả lời hoàn chỉnh cho mỗi lượt chạy (kèm tệp đính kèm nếu có) thay vì cập nhật từng bước; nếu công việc mất hơn một phút, bot gửi một email ngắn kiểu "đang xử lý" trong lúc làm.

## Ai được trả lời

Bot chỉ trả lời thư từ bạn và những người trong danh sách **Người gửi được phép**. Thư từ bất kỳ ai khác được giữ lại và hiển thị, nhưng không khởi động gì cả: không lượt chạy, không trả lời. Thêm người trong **Hồ sơ bot** → **Địa chỉ email** → **Người gửi được phép**, hoặc chạm **Cho phép** trên thư của họ trong phần Hoạt động của ứng dụng chat.

Người gửi được kiểm tra, không phải tin theo lời họ. Thư chỉ được tính là của người gửi khi tên miền của người gửi xác nhận điều đó; thư tự nhận là từ một địa chỉ được phép mà không có xác nhận sẽ bị xem như người lạ. Nếu bạn chuyển tiếp từ một địa chỉ thứ hai (chẳng hạn địa chỉ công việc), hãy thêm cả địa chỉ đó, nếu không bot sẽ im lặng.

Thư tự động — thư báo lỗi gửi, trả lời vắng mặt, danh sách thư — không bao giờ được trả lời.

## Khi không gian làm việc nghỉ

Không gian làm việc không ai dùng trong 30 ngày sẽ chuyển sang trạng thái nghỉ. Thư từ bạn và từ người gửi được phép của bạn được tính là có dùng không gian làm việc, nên nó hoạt động lại và bot trả lời. Thư từ người lạ không được tính: khi không gian làm việc đang nghỉ, thư được giữ lại nhưng không khởi động gì. Xem [Tài khoản không hoạt động](/guide/privacy#inactive-accounts).

## Tạm dừng, chuyển và giải phóng

- **Tạm dừng** khiến bot ngừng trả lời và gửi thư; thư vẫn được nhận và lưu giữ.
- **Chuyển** giao địa chỉ và thư của nó cho một bot khác trong không gian làm việc.
- **Giải phóng** ngừng nhận thư vĩnh viễn. Thư của địa chỉ đó bị xóa sau 30 ngày, và tên sẽ không bao giờ được cấp lại. Bạn luôn có thể giải phóng; mỗi năm, một không gian làm việc nhận được tối đa số địa chỉ theo giới hạn của gói cộng thêm 3 địa chỉ.

Xóa bot cũng thu hồi địa chỉ của bot theo cách tương tự.

## Quy trình với thư

<ReelEmbed id="b8b" />

Quy trình có trình kích hoạt **Tin nhắn** có thể theo dõi địa chỉ: lưu biên lai gửi tới `ada+receipts@example.com`, hoặc gửi cho bạn một bản tổng hợp các bản tin trong tuần. Phần `+tag` chỉ là nhãn: ai cũng dùng được bất kỳ tag nào. Quy trình chỉ nghe người gửi đã được xác nhận, trừ khi bạn cho phép nghe tất cả.

## Viết thư cho người mới

Nhờ bot viết thư cho ai đó mới và bot sẽ cho bạn xem toàn bộ thư trước: mọi người nhận, tiêu đề và nội dung. Bạn phê duyệt một lần cho mỗi thư, ở mọi mức tự chủ. Thư trả lời của họ quay về cùng cuộc chat. Thư đầu tiên gửi cho người mới kết thúc bằng một dòng giải thích đây là gì.

Thư gửi cho người mới có giới hạn hằng ngày (xem [Giới hạn](/guide/limits)), và gói Miễn phí không gửi được thư nào. Thư bị trả lại hoặc bị báo cáo quá thường xuyên sẽ tự động tạm dừng địa chỉ; chủ sở hữu phiên bản cài đặt có thể gỡ tạm dừng từ Admin. Ai trả lời "stop" hoặc "unsubscribe" sẽ không nhận thêm thư từ địa chỉ đó.

## Đăng ký dịch vụ

<ReelEmbed id="b8c" />

Bot có thể đăng ký dịch vụ bằng địa chỉ riêng và tự đọc mã xác minh: hãy nhờ bot, phê duyệt việc đăng ký, và bot sẽ báo khi mã đến. Không bao giờ dùng địa chỉ của bot làm địa chỉ khôi phục cho ngân hàng, nhà đăng ký tên miền hay tài khoản quản trị.

## Dung lượng và xóa thư

Màn hình Thư cho biết hộp thư đầy đến đâu, chẳng hạn **312 MB trên 500 MB**. Mỗi thư tính cả bản gốc và tệp đính kèm. Ba mươi ngày sau khi thư đến, bản gốc bị xóa; nội dung và tệp đính kèm vẫn còn, và dung lượng được trả lại.

Để giải phóng dung lượng, hãy tự xóa thư:

- **Một thư:** mở thư và chạm **Xóa**.
- **Nhiều thư, hoặc cả chuỗi thư:** **⋯ → Chọn**, chọn các thư (hoặc nhấn giữ một chuỗi thư), rồi **Xóa**.
- **Thư cũ:** **⋯ → Xóa thư cũ hơn**, rồi chọn cũ hơn 30 ngày, 6 tháng hoặc một năm.

Thư đã xóa sẽ mất vĩnh viễn. Tệp bot đã đưa vào chat vẫn ở trong chat đó. Bot không thể xóa thư. Xóa thư không đặt lại giới hạn gửi hằng ngày.

Bạn nhận thông báo khi hộp thư đầy 90%. Khi hộp thư đầy, thư mới bị từ chối cho đến khi bạn xóa bớt hoặc nâng cấp.

## Giới hạn

| | Miễn phí | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Địa chỉ mỗi không gian làm việc | 1 | 2 | 5 | 15 |
| Thư mỗi ngày | 20 | 50 | 150 | 300 |
| Thư gửi người mới mỗi ngày | không có | 10 | 30 | 100 |
| Hộp thư mỗi địa chỉ | 100 MB | 500 MB | 1 GB | 2 GB |

Xem [Giới hạn](/guide/limits) để biết phần còn lại. Lượt chạy bắt đầu từ thư tiêu tín dụng của chủ sở hữu như mọi lượt chạy khác; bản thân việc gửi thư không tính phí. Casama Cloud cũng giới hạn tổng lượng thư mà tất cả không gian làm việc gửi trong một ngày; khi chạm mức đó, việc gửi sẽ thất bại với thông báo "Mail is busy right now" và hoạt động lại sau vài giờ.
