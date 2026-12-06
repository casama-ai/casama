# Bot trên Màn hình khóa

Khi bạn bắt đầu một việc với bot trên điện thoại, tiến độ sẽ theo bạn lên Màn hình khóa (Hoạt động trực tiếp trên iPhone, thông báo trực tiếp trên Android), để bạn có thể đặt điện thoại xuống mà vẫn thấy mọi việc đang diễn ra thế nào.

## iPhone: Hoạt động trực tiếp

Mỗi lượt chạy bạn bắt đầu đều có một Hoạt động trực tiếp:

- **Trên Màn hình khóa** (và ở chế độ StandBy): bot, việc bot đang làm bằng lời thường ngày ("Đang tìm trên web"), bot đã làm bao lâu và đã đi bao nhiêu bước. **Dừng** và **Mở** nằm bên dưới.
- **Trong Dynamic Island**: biểu tượng của bot và một dấu hiệu nhỏ cho biết tiến độ, kèm thời gian đã chạy. Chạm và giữ để xem bot, bước hiện tại và các nút.
- **Cần bạn xác nhận**: hoạt động chuyển sang màu cam và hiện **Cho phép**, **Từ chối** và **Xem xét**. Cho phép và Từ chối trả lời ngay tại đó, sau Face ID hoặc mật mã, không cần mở Casama. Xem xét mở yêu cầu trong Casama để đọc đầy đủ. Yêu cầu rủi ro cao chỉ có Xem xét, để bạn luôn thấy chi tiết trước. Thông báo của chính yêu cầu vẫn rung một lần; hoạt động không bao giờ phát âm thanh.
- **Đã xong**: hoạt động ở lại trên Màn hình khóa 15 phút rồi tự biến mất. Lượt chạy bạn đã dừng sẽ biến mất ngay.

Chạm vào hoạt động để mở cuộc chat với bot. **Dừng** dừng bot ngay tại đó, không cần mở Casama (không cần Face ID: dừng lại luôn an toàn). Nếu Casama không làm được tại chỗ, ví dụ ngay sau khi điện thoại khởi động lại, ứng dụng sẽ mở ra và làm ở đó. Cho phép, Từ chối và Dừng cần iOS 17 trở lên.

Hoạt động vẫn cập nhật khi Casama đã đóng: máy chủ gửi từng bước mới (tối đa một lần mỗi vài giây) và gửi ngay khi bot cần bạn hoặc làm xong. Nếu hai phút không có cập nhật, hoạt động sẽ mờ đi và hiện **Mở Casama để xem mới nhất**. Lượt chạy vẫn đang diễn ra khi bạn mở Casama sẽ có lại hoạt động của mình, kể cả những lượt iOS đã kết thúc sau 8 giờ.

Lượt chạy bạn bắt đầu trên điện thoại này, hoặc vẫn đang diễn ra khi bạn mở ứng dụng, đều được hiển thị. Lượt chạy bạn bắt đầu trên thiết bị khác, như máy Mac hoặc ứng dụng web, cũng vậy: vài giây sau khi bắt đầu, máy chủ sẽ đưa lượt chạy đó lên điện thoại của bạn (xem [Bot bạn bắt đầu ở nơi khác](#bots-you-start-elsewhere)). Quy trình không chiếm Màn hình khóa của bạn.

### Tắt tính năng này

Hoạt động trực tiếp là một cài đặt của iPhone: **Cài đặt → Casama → Hoạt động trực tiếp**. Khi tắt, ứng dụng vẫn hiện mọi lượt chạy bên trong Casama.

## Android: thông báo trực tiếp

Mỗi lượt chạy bạn bắt đầu có một thông báo luôn hiện trong lúc bot làm việc:

- **Trên Android 16 trở lên**, thông báo trở thành **Cập nhật trực tiếp**: một chip trên thanh trạng thái với thời gian đã chạy (hoặc **Cần bạn** khi bot đang chờ bạn), và một thẻ ở đầu ngăn thông báo và trên màn hình khóa.
- **Trên Android cũ hơn**, hoặc khi đã tắt Cập nhật trực tiếp cho Casama, đó là một thông báo thông thường nằm ở đầu, hiện bot, bước hiện tại và thời gian đã chạy. Mở rộng để xem các bước đến giờ.
- **Nút:** **Dừng** và **Mở** trong lúc bot làm việc. Khi cần bạn xác nhận: **Cho phép**, **Từ chối** và **Xem xét** (yêu cầu rủi ro cao chỉ có Xem xét). Dừng, Cho phép và Từ chối hoạt động mà không cần đưa Casama ra trước, miễn là điện thoại đã mở khóa; nếu Casama không chạy, các nút sẽ mở ứng dụng ở chỗ bạn có thể làm nốt.
- **Đã xong:** thông báo thôi được ghim và tự xóa sau 15 phút. Lượt chạy bạn đã dừng sẽ biến mất ngay. Vuốt để bỏ thì thông báo sẽ không quay lại trong lượt chạy đó.

Thông báo này không bao giờ phát âm thanh: thông báo của chính yêu cầu mới là thông báo báo cho bạn. Thông báo vẫn cập nhật khi Casama đã đóng, từ máy chủ, giống như trên iPhone.

Tiện ích **Bot** hiện bot đang chạy, bước hiện tại và nút **Dừng** khi có việc đang chạy. Xem mọi tiện ích tại [Tiện ích và điều khiển](./widgets). Trên đồng hồ, xem [Casama trên Apple Watch](./apple-watch) và [Casama trên Wear OS](./wear-os).

### Tắt tính năng này

Nhấn giữ thông báo, hoặc vào **Cài đặt → Ứng dụng → Casama → Thông báo**: tắt **Bot đang làm việc** để ẩn các thông báo này, hoặc tắt Cập nhật trực tiếp để dùng loại thông thường.

## Bot bạn bắt đầu ở nơi khác

Bắt đầu một bot trên máy Mac, ứng dụng web hoặc điện thoại khác, vài giây sau bot cũng hiện trên Màn hình khóa của điện thoại này, với cùng các cập nhật và cùng trạng thái Đã xong. Điện thoại đã hiện lượt chạy rồi thì không nhận thêm lần thứ hai. Trên iPhone, tính năng này cần iOS 17.2 trở lên.

Để không đưa lượt chạy từ thiết bị khác lên điện thoại này, tắt **Cài đặt → Ứng dụng → Bot bạn bắt đầu ở nơi khác** trong Casama. Lượt chạy bạn bắt đầu trên điện thoại này vẫn hiện. Nếu bạn dùng chung điện thoại, tính năng này theo người đăng nhập gần nhất, và dừng khi bạn đăng xuất.

## Những gì hiện trên Màn hình khóa

Trên cả hai loại điện thoại: tên bot, bước hiện tại bằng lời chung chung và thời gian. Không bao giờ hiện nội dung bot đang tìm, tên tệp, trang web, tin nhắn hay nội dung yêu cầu: những thứ đó ở lại trong ứng dụng. Trên máy chủ tự lưu trữ bật **Thông báo riêng tư**, ngay cả tên bot hay bước hiện tại cũng không rời khỏi máy chủ của bạn (xem [Dùng máy chủ của bạn trên điện thoại](/self-hosting/remote-access#notifications)).
