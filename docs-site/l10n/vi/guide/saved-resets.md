# Lượt đặt lại đã lưu

Lượt đặt lại đã lưu sẽ nạp lại tín dụng đi kèm của không gian làm việc. Quản trị viên máy chủ có thể tặng bạn một lượt sau sự cố hoặc như một thiện chí. Không thể mua hay kiếm được lượt này.

Xem dưới đồng hồ đo tín dụng trong **Mức sử dụng** hoặc **Thanh toán**. Thông báo hiện chính xác thời hạn theo giờ địa phương của bạn. Chủ sở hữu không gian làm việc có thể chọn **Dùng lượt đặt lại** và xem số tín dụng được nạp trước khi xác nhận. Các thành viên khác thấy được lượt đặt lại nhưng không dùng được.

Lượt đặt lại nạp thêm vào hạn mức đi kèm; dùng khi hạn mức gần đầy sẽ được ít tín dụng. Lượt đặt lại không bao giờ nạp vượt quá mức mà kỳ đó thực sự cấp, như mức nhỏ hơn của bản dùng thử, và không gian làm việc miễn phí thứ hai không có tín dụng miễn phí thì cũng không nhận được gì từ lượt đặt lại. Tín dụng đã mua không bị ảnh hưởng. Khi số dư âm, một phần tín dụng nạp lại sẽ trả khoản nợ trước. Tín dụng nạp lại hết hạn vào cuối kỳ thanh toán hiện tại. Lượt đặt lại cũng có thể xóa giới hạn mô hình trong ngày hoặc nạp lại giờ máy tính của tháng khi quản trị viên đã đưa vào các tùy chọn đó. Giới hạn ngày đã được xóa áp dụng ở mọi nơi: chat, cuộc gọi thoại, Casama Link và tin chủ động. Chủ sở hữu không gian làm việc không thể hoàn tác sau khi xác nhận.

Chiến dịch tạm dừng, ngân sách chiến dịch đã hết, hạn mức theo kỳ của không gian làm việc, hoặc chưa có gì để nạp lại có thể khiến lượt đặt lại tạm thời không dùng được; dòng dưới đồng hồ đo cho biết lý do. Thời hạn của nó vẫn tiếp tục đếm ngược. Nếu có nhiều lượt đặt lại đã lưu, lượt khả dụng hết hạn sớm nhất được dùng trước.

## Dành cho chủ sở hữu phiên bản

Mở **Admin → Resets**. Bật lượt đặt lại đã lưu, đặt hạn mức theo kỳ và giới hạn số lượt được giữ, rồi tạo chiến dịch. Chọn đối tượng, thời điểm bắt đầu và hết hạn, tỷ lệ phần trăm nạp lại, mức trần mỗi lần dùng (không bắt buộc), tổng ngân sách (không bắt buộc), và thông báo khi đến/nhắc nhở. Xem trước số người nhận và mức tín dụng tối đa có thể phát ra trước khi lưu. Chiến dịch mới là bản nháp; chọn **Schedule** để khởi chạy.

Các bộ lọc đối tượng giao nhau. Danh sách gói hoặc không gian làm việc để trống nghĩa là không giới hạn theo bộ lọc đó. Danh sách không gian làm việc được cố định khi chiến dịch bắt đầu. Không gian làm việc đã giữ số lượt tối đa sẽ bị bỏ qua. Không gian làm việc đăng ký sau khi khởi chạy sẽ không được thêm lượt đặt lại.

Chiến dịch ở dạng nháp và đã lên lịch có thể sửa toàn bộ. Sau khi khởi chạy, cài đặt đối tượng và nạp lại được cố định. Tạm dừng sẽ ngừng việc sử dụng lượt đặt lại trong khi thời hạn vẫn tiếp tục chạy. Hủy sẽ dừng mọi lượt đặt lại chưa dùng. Chỉ bản nháp mới xóa được. Để đổi đối tượng của chiến dịch đã khởi chạy, hãy hủy và tạo chiến dịch khác.

Khi lượt đặt lại đã lưu đang tắt, không có gì được phát ra: chiến dịch đã lên lịch sẽ chờ và khởi chạy khi tính năng được bật (nếu chưa hết hạn), còn lượt đặt lại lẻ sẽ bị từ chối.

Dùng trường ID không gian làm việc để tặng một lượt đặt lại lẻ, tải lịch sử, thu hồi lượt đặt lại chưa dùng, hoặc hoàn tác phần nạp lại chưa tiêu của lượt đặt lại đã dùng. **Sao chép CSV** sao chép toàn bộ lịch sử kiểm tra đã lọc. Lịch sử vẫn còn sau khi bản nháp hoặc không gian làm việc bị xóa.

Nhà phát triển dùng `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` với `CASAMA_API_URL` và `CASAMA_ACCESS_TOKEN_FILE` trỏ tới tệp token của chủ sở hữu phiên bản. Cách này dùng cùng cơ chế cấp quyền và nhật ký kiểm tra như ứng dụng. Đừng đặt token trong đối số của lệnh. Endpoint `/v1/admin/limit-resets/events.csv` trả về toàn bộ nhật ký đã lọc. Endpoint sự kiện JSON nhận các bộ lọc `campaign_id`, `org_id` và `limit` để xuất lịch sử tập trung hơn.

[Bot quản trị](./workspaces.md#the-admin-bot) của chủ sở hữu phiên bản cũng làm được tất cả những việc này từ cuộc chat. Bot đọc mà không cần hỏi; mọi thay đổi đều chờ chủ sở hữu phê duyệt, và chiến dịch bot đề xuất luôn có tổng ngân sách.

Lượt đặt lại đã lưu được ẩn trên máy chủ tắt tính năng thanh toán.
