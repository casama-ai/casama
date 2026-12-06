# Bot ở phần khuyết và thanh menu

Trên máy Mac, Casama cập nhật cho bạn từ đầu màn hình, dù ứng dụng nào đang ở phía trước: tiến độ của bot quanh camera (phần khuyết) và trên thanh menu. Bạn có thể trả lời yêu cầu, dừng bot hoặc hỏi bot điều gì đó mà không cần mở cửa sổ Casama.

## Đóng cửa sổ

Đóng cửa sổ Casama vẫn giữ ứng dụng chạy trên thanh menu, để bot vẫn liên lạc được với bạn. **Cmd+Q** để thoát. Nhấp vào biểu tượng trên Dock, biểu tượng trên thanh menu hoặc phần khuyết để mở lại cửa sổ.

## Phần khuyết

Khi bot đang làm việc bạn đã bắt đầu, phần khuyết mở rộng để hiện biểu tượng của bot và một chỉ báo nhỏ. Di chuột lên (hoặc nhấp vào) để mở danh sách:

- **Đang làm việc:** bot, việc bot đang làm bằng lời thường ngày ("Đang tìm trên web"), bot đã làm bao lâu, và nút **Dừng**.
- **Cần bạn xác nhận:** phần khuyết tự mở ra, kể cả khi ứng dụng khác đang ở phía trước, và hiện việc bot xin làm. **Cho phép** và **Từ chối** trả lời ngay tại đó; yêu cầu rủi ro cao còn có **Mở** để đọc đầy đủ trước. Không có gì được trả lời nếu bạn chưa nhấp.
- **Muốn bạn tiếp quản:** **Mở** đưa bạn đến máy tính của bot.
- **Đã xong:** hiện trong hai giây, rồi phần khuyết trở về trạng thái nghỉ.

Phần khuyết cũng hiện các yêu cầu hỏi bạn từ lượt chạy của người khác, như quy trình của đồng đội.

### Hỏi từ phần khuyết

Mở phần khuyết và gõ vào **Hỏi một bot…**. Câu hỏi được gửi đến bot bạn hỏi gần nhất (chọn bot khác từ menu bên cạnh), phần khuyết đóng lại, và lượt chạy hiện trong phần khuyết như mọi lượt khác. Nếu không liên lạc được với bot, cửa sổ Casama sẽ mở ra kèm tin nhắn của bạn.

Kéo tệp vào phần khuyết để hỏi bot về các tệp đó: **Thả vào đây để hỏi bot** mở Hỏi nhanh với các tệp đã đính kèm.

### Cuộc gọi thoại trong phần khuyết

Khi bạn đang trong cuộc gọi thoại với bot, phần khuyết sẽ hiện cuộc gọi: biểu tượng của bot, thanh mức âm thanh chuyển động theo người đang nói, và thời lượng cuộc gọi. Di chuột lên để thấy **Tắt tiếng** (hoặc **Bật tiếng**) và **Cúp máy**, hoạt động giống các nút trên màn hình cuộc gọi. Cúp máy sẽ lưu bản chép lời vào chat như thường lệ. Nhấp vào tên bot để mở lại cửa sổ cuộc gọi.

### Máy Mac không có phần khuyết

Trên máy Mac không có phần khuyết, hoặc trên màn hình ngoài, một viên thuốc nhỏ thay thế ở đầu màn hình khi bot đang làm việc, và biến mất khi không có gì diễn ra.

## Thanh menu

Biểu tượng Casama trên thanh menu có một chấm khi có việc cần bạn. Nhấp vào để xem cùng danh sách, cộng thêm **Hỏi nhanh…**, **Mở Casama**, **Cài đặt…** và **Thoát**.

## Windows và Linux: khay hệ thống

Windows và Linux không có phần khuyết, nên biểu tượng Casama trong khay hệ thống mang cùng danh sách đó. Nhấp vào để xem từng bot đang làm việc và việc bot đang làm, với cùng các nút: **Dừng** khi bot đang làm, **Cho phép** và **Từ chối** khi bot cần bạn xác nhận, và **Mở**. Các yêu cầu hỏi bạn từ lượt chạy của người khác (quy trình của đồng đội) cũng hiện ở đây. Chú thích công cụ cho biết điều quan trọng nhất, và trên Linux, tên bot (hoặc **Cần bạn**) hiện bên cạnh biểu tượng. **Mở Casama** và **Hỏi nhanh…** nằm ở dưới cùng.

Trên GNOME, biểu tượng cần có khay hệ thống để hiện. Ubuntu đi kèm khay này dưới dạng tiện ích mở rộng **Ubuntu AppIndicators**, có thể đang bị tắt: bật trong ứng dụng Extensions, hoặc chạy `gnome-extensions enable ubuntu-appindicators@ubuntu.com`. GNOME gốc (Fedora và các bản khác) cần tiện ích mở rộng AppIndicator and KStatusNotifierItem Support. Không có khay hệ thống, mục **Cần bạn** trong thanh bên của ứng dụng có cùng danh sách.

## Cài đặt

Trong **Cài đặt → Ứng dụng**, cạnh **Mở khi đăng nhập**:

| Cài đặt | Tác dụng |
|---|---|
| **Hiện bot ở phần khuyết** | Tắt phần khuyết để chỉ giữ biểu tượng trên thanh menu. Bật theo mặc định |
| **Mở phần khuyết khi di chuột** | Tắt: nhấp vào phần khuyết để mở. Bật theo mặc định |

## Quyền riêng tư

- Phần khuyết không bao giờ hiện trong ảnh chụp màn hình, bản ghi màn hình hay khi chia sẻ màn hình, nên bot nhìn màn hình của bạn sẽ không bao giờ đọc được yêu cầu của chính mình trên đó.
- Không cần quyền mới nào: không cần quyền trợ năng, ghi màn hình hay theo dõi thao tác nhập.
- Phần khuyết chỉ phản hồi khi bạn nhấp. Ứng dụng khác không thể bấm các nút của nó.

## Trợ năng

VoiceOver đọc từng dòng (bot, việc bot đang làm, đã bao lâu) và mọi nút. Khi bật **Giảm chuyển động**, không có gì nhấp nháy, và phần khuyết mở và đóng bằng hiệu ứng mờ dần ngắn thay vì hiệu ứng nảy.
