# Chuyển sang Casama Cloud

Chuyển cả một không gian làm việc từ máy chủ của bạn sang Casama Cloud, hoặc ngược lại. Bot, cuộc trò chuyện, trí nhớ, quy trình, tệp và máy tính đều được chuyển cùng. Không có gì thay đổi cho đến khi bạn xác nhận một màn hình cho biết những gì sẽ thay đổi, và bên cũ vẫn nguyên vẹn cho đến khi chuyển xong.

Nếu bạn chỉ muốn dùng mô hình của Casama và giữ máy chủ, hãy xem [Mô hình Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

Chỉ chủ sở hữu không gian làm việc mới chuyển được nó.

## Chuyển sang Casama Cloud

1. Mở **Cài đặt** và chọn **Chuyển sang Casama Cloud**.
2. Chọn **Chuyển sang Casama Cloud**, đăng nhập bằng tài khoản Casama, và chọn nơi chuyển đến:
   - **Một không gian làm việc mới** bắt đầu trống trên Casama Cloud, mang tên bạn.
   - **Một không gian làm việc bạn đã có** sẽ nhận các mục được chuyển, đặt cạnh dữ liệu sẵn có. Không có gì bị ghi đè, và tên bị trùng sẽ thêm “(moved)”. Không gian làm việc đang trả phí cho mô hình Cloud là một lựa chọn tốt.
3. Đọc màn hình kiểm tra. Bước này miễn phí, không thay đổi gì, và mất chưa đến 30 giây.
4. Chọn **Bắt đầu chuyển**.
5. Theo dõi tiến trình, hoặc đóng ứng dụng. Việc chuyển vẫn tiếp tục mà không cần ứng dụng, và bạn nhận thông báo khi xong hoặc khi cần bạn.

Việc chuyển đi thẳng từ máy chủ của bạn đến Casama Cloud, không bao giờ qua điện thoại.

### Màn hình kiểm tra

- **Sẵn sàng chuyển** cho biết dung lượng và thời gian ước tính, và bot sẽ tạm dừng bao lâu gần cuối. Nếu thời gian tạm dừng dài, màn hình sẽ nói rõ, và bạn có thể chọn lúc ít hoạt động.
- **Những gì được chuyển cùng** đếm số bot, cuộc trò chuyện, ký ức, quy trình, tệp, máy tính và người.
- **Những việc cần bạn sau khi chuyển** liệt kê những gì bạn cần làm ở bên kia (xem bên dưới).
- **Không gian làm việc này vượt quá gói ở nơi mới** cho biết phần nào vượt quá, và gói nào phù hợp: người, bot, máy tính hoặc dung lượng lưu trữ. Chọn gói trên Casama Cloud, rồi chọn **Kiểm tra lại**.
- **Hãy cập nhật máy chủ này trước** hiện khi máy chủ của bạn cũ hơn máy chủ bạn chuyển đến. Hãy cập nhật nó (`casama selfhost update`, hoặc ứng dụng máy tính), rồi kiểm tra lại.
- **Mang theo khóa API của tôi** bật theo mặc định. Xem bên dưới.

### Điều gì xảy ra trong lúc chuyển

1. **Sao chép.** Tệp và thư mục home của máy tính được sao chép trong khi mọi thứ vẫn hoạt động.
2. **Tạm dừng.** Bot, quy trình và kênh tạm dừng trong thời gian ngắn, và cuộc trò chuyện chuyển sang chỉ đọc. Các thay đổi cuối cùng được sao chép, rồi mọi thứ chuyển sang. Thường khoảng 2 phút với máy chủ cá nhân.
3. **Nhập.** Casama Cloud nhập dữ liệu và ứng dụng tự chuyển sang Cloud.

Bên gửi gọi webhook của máy chủ cũ trong lúc tạm dừng sẽ được báo thử lại sau.

## Những gì được chuyển và không được chuyển

| Được chuyển cùng | Cần bạn xử lý sau khi chuyển |
| --- | --- |
| Bot, cuộc trò chuyện, lượt chạy và sự kiện | Kết nối ứng dụng (Google, Slack và các ứng dụng tương tự): đăng nhập lại. Chúng thuộc về đăng ký ứng dụng riêng của máy chủ bạn nên không thể chuyển |
| Trí nhớ (tìm kiếm theo từ khóa được ngay; **Trí nhớ đang đồng bộ** cho đến khi lập chỉ mục lại xong, mất vài phút) | Gói ChatGPT liên kết với một người: đăng nhập lại ChatGPT |
| Quy trình, tệp, ứng dụng và dữ liệu của chúng, plugin, cài đặt | Mọi người: thành viên được ghép với tài khoản Casama theo email. Những người khác nhận lời mời qua email và hiện là “(invited)” cho đến khi chấp nhận |
| Thư mục home của từng máy tính | Máy tính khởi động mới, với thư mục home được khôi phục. Các gói bạn cài vào hệ thống sẽ không còn |
| Khóa mô hình và khóa ứng dụng trò chuyện, với **Mang theo khóa API của tôi** | Phê duyệt, toàn quyền truy cập và quyền truy cập thiết bị bắt đầu từ mặc định của máy chủ mới. Hãy kiểm tra cho từng bot |

Plugin và ứng dụng đi qua cùng các bước kiểm tra như khi cài từ Kho mẫu khi chúng đến nơi.

### Mang theo khóa API của tôi

Khi bật **Mang theo khóa API của tôi**, khóa mô hình và khóa ứng dụng trò chuyện (Telegram, Slack, v.v.) được chuyển từ máy chủ này sang máy chủ kia, được niêm phong để chỉ máy chủ mới đọc được. Bot Telegram được trỏ đến nơi mới khi khóa của nó được chuyển cùng. Khi tắt, bạn thêm lại khóa ở bên kia. Màn hình kiểm tra cho biết có bao nhiêu khóa được chuyển.

## Thời gian tạm dừng

Với máy chủ cá nhân thông thường, thời gian tạm dừng dưới 5 phút, và màn hình kiểm tra cho bạn biết con số thực trước. Trong thời gian đó, bot, quy trình và kênh sẽ chờ, và cuộc trò chuyện ở chế độ chỉ đọc. Bên gửi gọi webhook của bạn trong lúc đó nhận câu trả lời “thử lại sau” và sẽ thử lại. Không có gì chạy hai lần: sau khi chuyển, chỉ một máy chủ chạy quy trình và kênh của bạn.

## Máy chủ cũ sau khi chuyển

- Máy chủ cũ chuyển sang **chỉ đọc**, với dòng “Không gian làm việc này đã được chuyển” và một nút để đăng nhập vào Casama Cloud, hoặc **Xem bản sao cũ**.
- Quy trình, kênh và mô hình Casama Cloud của nó bị tắt.
- Trong 30 ngày, nó **chuyển tiếp webhook đến** sang Casama Cloud, miễn là nó vẫn chạy. Hãy cung cấp địa chỉ webhook mới cho từng bên gửi khi có thể; danh sách kiểm tra liệt kê chúng.
- Các thiết bị khác đã đăng nhập vào nó sẽ thấy **Không gian làm việc này đã được chuyển**, với một chạm để chuyển sang.
- Sau 30 ngày, hãy gỡ nó. Trong ứng dụng máy tính, chỉ cần một chạm.
- Ứng dụng quá cũ để biết về việc chuyển vẫn hiện một thông báo đơn giản: “Không gian làm việc này đã được chuyển. Hãy cập nhật ứng dụng hoặc đăng nhập tại casama.ai”.

Mỗi không gian làm việc chỉ chuyển một lần. Bắt đầu lại cùng một lần chuyển sẽ cho biết nó đã được chuyển lúc nào, thay vì tạo bản sao.

## Khi có sự cố

Nếu việc chuyển bị dừng, màn hình hiện **Quá trình chuyển đã dừng** và “Không có gì thay đổi ở đây: không gian làm việc này vẫn hoạt động.” Máy chủ cũ tự tiếp tục chạy, bản sao dở dang ở bên kia bị xóa, và không có khoản phí nào. Chọn **Thử lại**: việc chuyển tiếp tục từ chỗ đã dừng, giữ lại những gì đã đến nơi. Nếu mã chuyển đã hết hạn, màn hình sẽ yêu cầu mã mới.

## Chuyển sang máy chủ của riêng tôi

Dành cho những ai muốn rời Casama Cloud, hoặc chuyển giữa hai máy chủ của riêng mình.

1. Trên máy chủ sẽ nhận không gian làm việc, mở **Cài đặt** và chọn **Đưa không gian làm việc về đây**. Màn hình hiện địa chỉ của máy chủ và một mã chuyển. Mã chỉ dùng được một lần, cho đến thời điểm được hiển thị. Chưa có máy chủ? Trong các ứng dụng máy tính có thể cài máy chủ (ứng dụng Mac từ casama.ai, Windows và Linux), hãy chọn **Cài đặt Máy chủ Casama** trước. Ứng dụng trên Mac App Store, iOS, Android và web chỉ nhận địa chỉ của máy chủ đã chạy sẵn.
2. Trên không gian làm việc bạn muốn chuyển, mở **Cài đặt** và chọn **Chuyển sang máy chủ của riêng tôi**.
3. Nhập địa chỉ và mã chuyển, rồi chọn **Kiểm tra**.
4. Đọc màn hình kiểm tra như trên, rồi chọn **Bắt đầu chuyển**.

Bước kiểm tra, tạm dừng và chuyển đổi tương tự diễn ra theo chiều ngược lại. Sau đó:

- Không gian làm việc Casama Cloud chuyển sang chỉ đọc trong 30 ngày, rồi theo thời gian chờ xóa thông thường. Xem [Quyền riêng tư và bảo mật](/guide/privacy).

## Gói đăng ký

Gói vẫn ở nguyên chỗ cũ. Việc chuyển không bao giờ chuyển khoản thanh toán.

- **Chuyển sang Casama Cloud:** bot chạy trên gói Cloud của không gian làm việc. Nếu bạn đã trả tiền cho giấy phép doanh nghiệp của máy chủ cũ, hãy hủy nó khi không còn cần. Xem [Giấy phép](/self-hosting/licenses).
- **Chuyển về máy chủ của riêng bạn:** gói Casama Cloud vẫn tiếp tục gia hạn. Chọn **Quản lý gói** trên màn hình cuối và hủy gói khi đã ổn định. Nếu bạn muốn dùng mô hình của Casama trên máy chủ, hãy giữ gói và bật mô hình Casama Cloud.
- **Gói mua qua cửa hàng ứng dụng** không thể do Casama hủy. **Quản lý gói** mở trang gói đăng ký của cửa hàng.

## Liên quan

- [Mô hình, máy tính và tín dụng của Casama Cloud](/self-hosting/casama-link-cloud)
- [Những gì gửi về Casama](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Giấy phép](/self-hosting/licenses)
- [Cập nhật và khôi phục phiên bản](/self-hosting/updates)
- [Vận hành](/self-hosting/operations)
