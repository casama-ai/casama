# Những gì gửi về Casama

Những gì một Casama tự lưu trữ gửi cho chúng tôi. Cuộc trò chuyện, tệp và trí nhớ của bạn vẫn ở trên máy chủ của bạn.

## Máy chủ của bạn

Mọi máy chủ tự lưu trữ, kể cả máy chủ của ứng dụng máy tính, tự gửi một thứ cho Casama: một **lần kiểm tra giấy phép hằng ngày**. Nó mang khóa giấy phép của bạn (cho biết tài khoản Casama hoặc công ty của bạn), id instance của máy chủ, phiên bản engine và hai con số: máy chủ có bao nhiêu thành viên và bao nhiêu bot. Không bao giờ có tên, cuộc trò chuyện, tệp hay trí nhớ. Nó gửi đến `api.casama.ai` (`CASAMA_LICENSE_SERVER`) và gia hạn khóa của bạn. Không tắt được khi máy chủ dùng khóa trực tuyến. Khóa doanh nghiệp ngoại tuyến không gửi kiểm tra.

Nếu một lần kiểm tra thất bại vì bạn đang ngoại tuyến, không có gì thay đổi cho đến khi khóa hết hạn. Nếu Casama thu hồi giấy phép, lần kiểm tra tiếp theo đưa máy chủ vào trạng thái hết hạn: dữ liệu của bạn vẫn đọc và xuất được, còn các lượt chạy bot mới bị dừng.

Mọi thứ khác từ máy chủ đều tắt trừ khi bạn bật:

- **Ping mức sử dụng:** mặc định tắt. Với `TELEMETRY=on`, máy chủ gửi mỗi tuần một lần một id instance ngẫu nhiên, phiên bản Casama, và số bot cùng người dùng hoạt động trong 7 ngày qua.
- **Phân tích sản phẩm và báo cáo lỗi:** tắt trừ khi bạn đặt khóa của riêng mình. Dữ liệu đi đến nơi bạn chỉ định.
- **`DO_NOT_TRACK=1`** tắt mọi thứ không bắt buộc.

Nhịp tình trạng cho máy chủ doanh nghiệp được lên kế hoạch cho bản phát hành sau: phiên bản, digest của image, trạng thái migration và tình trạng dịch vụ, không bao giờ có cuộc trò chuyện, tệp hay trí nhớ. Nó sẽ bật theo mặc định, với một cài đặt để tắt.

## Những thứ bạn dùng

Những thứ này trao đổi với Casama hoặc bên khác chỉ vì chức năng của chúng:

| Tính năng | Những gì rời khỏi máy chủ của bạn | Cách tắt |
| --- | --- | --- |
| Kho mẫu | Tải danh mục công khai từ `gallery.casama.ai` và số lượt dùng từ `api.casama.ai`. Những gì bạn cài không được gửi đi | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | Tên, địa chỉ và các lần kiểm tra của máy chủ | Tắt cho đến khi bạn bật |
| Thông báo trên điện thoại | Ứng dụng từ các cửa hàng chỉ nhận được thông báo qua push relay của Casama, nên thông báo gửi đến điện thoại của bạn đi qua Casama Cloud trên đường đến. Không có gì được lưu ở đó: không token thiết bị, không nội dung | Bật thông báo riêng tư để gửi mà không kèm nội dung chữ |
| [Mô hình Casama Cloud](#casama-cloud-models) | Lời nhắc và câu trả lời của các bot bạn chuyển sang, chỉ đi qua | Tắt cho đến khi quản trị viên bật |
| [Máy tính và tín dụng đám mây](/self-hosting/casama-link-cloud) | Lệnh máy tính và lệnh gọi mô hình | Tắt cho đến khi bạn thêm khóa |
| [Chuyển sang hoặc rời khỏi Casama Cloud](#when-you-move-to-casama-cloud) | Toàn bộ không gian làm việc, một lần | Chỉ khi bạn bắt đầu chuyển |
| Mô hình | Cuộc trò chuyện của bạn đi đến nhà cung cấp mô hình bạn đã chọn. Mô hình cục bộ giữ chúng trên máy của bạn | Lựa chọn mô hình của bạn |
| Ứng dụng và tìm kiếm web | Những gì bot gửi đến các dịch vụ bạn kết nối | Các kết nối của bạn |

Đăng nhập bằng tài khoản Casama để nhận giấy phép là một lần đăng nhập bình thường vào Casama Cloud, được điều chỉnh bởi [chính sách quyền riêng tư](https://casama.ai/privacy) của chúng tôi.

## Mô hình Casama Cloud

Tắt cho đến khi quản trị viên máy chủ bật trong **Cài đặt → Mô hình → Casama Cloud**. Khi đó, với các bot và công việc dùng nó:

- **Đi qua:** tin nhắn bot gửi đến mô hình, và câu trả lời của nó, đi qua Casama Cloud đến nhà cung cấp mô hình. Casama không lưu chúng.
- **Được ghi lại:** tên máy chủ, mô hình, số token và chi phí. Chúng hiện trên hóa đơn Cloud của không gian làm việc trả phí và trên màn hình Mức sử dụng của máy chủ. Lệnh gọi thực hiện cho một người mang một id ẩn danh, để giới hạn hằng ngày theo từng người có thể hoạt động.
- **Cũng được gửi:** một lần kiểm tra hằng ngày về gói, mức sử dụng còn lại và suất, cùng số thành viên của máy chủ từ lần kiểm tra giấy phép.
- **Ở lại máy chủ:** bot, cuộc trò chuyện, trí nhớ, tệp và máy tính. Các công việc dùng khóa của riêng bạn, như giọng nói trực tiếp, cuộc gọi điện thoại và video, không bao giờ đi qua Casama.

Thành viên của máy chủ doanh nghiệp hoặc dùng thử được thông báo một lần, vào lần đầu một bot của họ trả lời qua Casama Cloud. Tắt tính năng này sẽ dừng tất cả những điều trên cùng lúc. Xem [Mô hình Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Khi bạn chuyển sang Casama Cloud

Chỉ khi bạn bắt đầu chuyển, máy chủ mới gửi không gian làm việc đến Casama Cloud, trực tiếp giữa hai máy chủ, một lần: bot, cuộc trò chuyện và lượt chạy, trí nhớ, quy trình, tệp, ứng dụng và dữ liệu của chúng, plugin, cài đặt và thư mục home của từng máy tính. Khóa mô hình và khóa ứng dụng trò chuyện chỉ đi kèm khi bạn đánh dấu **Mang theo khóa API của tôi**, được niêm phong để chỉ Casama Cloud đọc được. Sau đó Casama Cloud lưu không gian làm việc như mọi không gian làm việc khác và tính phí như một không gian làm việc. Chuyển về máy chủ của riêng bạn sẽ gửi theo chiều ngược lại. Xem [Chuyển sang Casama Cloud](/self-hosting/move-to-cloud).

## Các ứng dụng chính thức

Các ứng dụng Casama kết nối với máy chủ của bạn chỉ gửi báo cáo sự cố và một ping ẩn danh “ứng dụng đã được dùng hôm nay” mỗi ngày. Không có màn hình, không có sự kiện, không có id tài khoản. Tắt **Cài đặt → Quyền riêng tư → Chia sẻ dữ liệu sử dụng** sẽ dừng chúng. Xem [Quyền riêng tư và bảo mật](/guide/privacy).

## Liên quan

- [Giấy phép](/self-hosting/licenses)
- [Chuyển sang Casama Cloud](/self-hosting/move-to-cloud)
- [Cấu hình](/self-hosting/configuration#telemetry-and-observability)
- [Quyền riêng tư và bảo mật](/guide/privacy)
