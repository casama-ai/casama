---
description: "Casama trên Apple Watch: trả lời bot, hỏi bot bằng giọng nói và xem ai đang làm việc. Cần watchOS 26 và hoạt động mà không cần iPhone ở gần."
---

# Casama trên Apple Watch

Ứng dụng đồng hồ cho phép bạn trả lời bot, hỏi bot bằng giọng nói và xem ai đang làm việc, ngay trên cổ tay. Ứng dụng tự đăng nhập, vẫn hoạt động khi iPhone ở ngoài tầm, và để mọi thứ dài dòng cho điện thoại.

Ứng dụng cần watchOS 26 trở lên. Với đồng hồ Wear OS, xem [Casama trên Wear OS](./wear-os).

## Bạn có thể làm gì

| Màn hình | Chức năng |
|---|---|
| **Hiện tại** | Màn hình đầu tiên. **Cần bạn** ở trước, rồi đến từng bot đang làm việc kèm bước hiện tại và đồng hồ, rồi đến việc sẽ chạy tiếp theo. Không có gì đang chờ: **Ổn cả**. |
| **Cần bạn** | Trả lời yêu cầu bằng **Cho phép** hoặc **Từ chối**, hoặc trả lời gợi ý bằng **Làm đi** hoặc **Để sau**. |
| **Hỏi** | Bắt đầu lắng nghe. Nói một điều, và bot sẽ trả lời. |
| **Bot** | Tối đa tám bot và tình trạng của từng bot. Chạm vào một bot để xem cuộc chat mới nhất. |
| **Tiếp theo** | Các quy trình theo thứ tự chạy, mỗi quy trình có nút **Chạy ngay**. |
| **Tóm tắt** | Bản tóm tắt sáng nay, kèm **Đọc to**. |
| **Cài đặt** | Ai đang đăng nhập, bot mà **Hỏi** dùng, và các công tắc quyền riêng tư bên dưới. |

Câu trả lời hiển thị dạng văn bản thuần, dài khoảng một hai màn hình. Câu trả lời dài hơn sẽ kết thúc bằng "Xem tiếp trên iPhone". Thẻ, trang, tệp hoặc hình ảnh hiển thị thành một dòng kèm **Mở trên iPhone**.

**Mở trên iPhone** mở mục đó trong Casama trên điện thoại khi ứng dụng đang mở trước mặt bạn. Nếu không, nó để lại một thông báo trên điện thoại, chạm vào sẽ mở mục đó.

## Đăng nhập

**Từ iPhone.** Mở Casama trên đồng hồ khi Casama đã đăng nhập trên iPhone. Điện thoại sẽ đăng nhập đồng hồ giúp bạn, và cả hai đều báo như vậy. Nếu ứng dụng trên iPhone không chạy, hoặc chưa ai đăng nhập trên điện thoại, đồng hồ sẽ báo "Mở Casama trên iPhone để hoàn tất" và đăng nhập ngay khi bạn làm xong. Khi bật [khóa ứng dụng](./privacy), iPhone sẽ hỏi trước khi đăng nhập đồng hồ. Nếu bạn từ chối ở đó, đồng hồ sẽ chờ cho đến khi bạn chạm **Thử lại**.

**Bằng mã.** Trên đồng hồ, chọn **Đăng nhập bằng mã**. Đồng hồ hiển thị một mã có hiệu lực mười phút. Trong Casama trên điện thoại hoặc máy tính, mở **Cài đặt → Đồng hồ → Đăng nhập đồng hồ bằng mã**, nhập mã, kiểm tra đồng hồ nào đang yêu cầu, rồi chạm **Đăng nhập thiết bị**. Cách này dùng được với Casama Cloud. Máy chủ [tự lưu trữ](/self-hosting/) đăng nhập đồng hồ qua iPhone.

Đồng hồ không bao giờ giữ mật khẩu của bạn. Nó tự tạo một khóa riêng và chỉ dấu vân tay của khóa đó rời khỏi đồng hồ.

## Trả lời yêu cầu

Khi bot cần bạn đồng ý, một thông báo sẽ đến cổ tay bạn kèm **Cho phép** và **Từ chối**. Máy chủ quyết định đồng hồ được phép cho phép những gì:

| Yêu cầu | Trên đồng hồ |
|---|---|
| Rủi ro thấp | **Cho phép** chỉ với một lần chạm, hoặc **Từ chối** |
| Rủi ro trung bình | **Nhấn giữ để cho phép**, sau khi hiển thị những gì sẽ được gửi hoặc thay đổi, hoặc **Từ chối** |
| Rủi ro cao, hoặc thanh toán | **Xem trên iPhone**, hoặc **Từ chối** |
| Tiếp quản, mật khẩu, câu hỏi từ ứng dụng đã kết nối, kỹ năng mới | **Mở trên iPhone** |

**Luôn cho phép** không có trên đồng hồ: tùy chọn này thay đổi cách bot hoạt động từ đó về sau, nên dành cho điện thoại. **Từ chối** luôn dùng được. Yêu cầu đã có người trả lời sẽ hiện "Đã trả lời trước đó".

Đồng hồ đăng nhập vào một không gian làm việc, chính là không gian iPhone của bạn đang dùng. Thông báo từ không gian làm việc khác của bạn vẫn đến cổ tay, nhưng không có nút: thông báo cho biết nó thuộc không gian làm việc khác, và **Mở trên iPhone** sẽ đưa bạn tới đó. Đổi không gian làm việc trên điện thoại thì đồng hồ cũng đổi theo.

Nếu câu trả lời từ thông báo không gửi được (mất kết nối, máy chủ gặp sự cố), yêu cầu sẽ mở trên đồng hồ và cho biết lý do, để bạn thử lại.

**Cần bạn** liệt kê những gì đồng hồ trả lời được. Khi có nhiều mục đang chờ hơn mức đồng hồ hiển thị được (một kỹ năng mới, một câu hỏi từ ứng dụng đã kết nối), đồng hồ sẽ cho biết còn bao nhiêu mục nữa trên điện thoại.

Trên đồng hồ có Chạm hai lần, chụm ngón tay sẽ nhấn **Cho phép** cho yêu cầu rủi ro thấp. Với VoiceOver, **Nhấn giữ để cho phép** trở thành một lần chạm kèm câu hỏi xác nhận.

Muốn cho phép, đồng hồ phải đang đeo trên cổ tay và đã mở khóa. Đồng hồ không có mật mã chỉ đọc và từ chối được, không cho phép được.

Chọn mức đồng hồ được phép cho phép trong **Cài đặt → Đồng hồ → Cho phép từ đồng hồ**: **Rủi ro thấp và vừa** (mặc định), **Chỉ rủi ro thấp**, hoặc **Không bao giờ**.

## Hỏi bằng giọng nói

Chạm **Hỏi** và nói. Đồng hồ ngừng nghe sau một lúc im lặng, hoặc khi bạn chạm. Những gì đồng hồ nghe được sẽ hiện trong giây lát kèm **Hoàn tác**, rồi biến mất. Các câu mở đầu của riêng bạn nằm dưới micrô, và **Nhập chữ thay thế** mở bàn phím, Viết nguệch ngoạc và đọc chính tả của đồng hồ.

Mỗi lần hỏi sẽ bắt đầu một cuộc chat mới, giống Hỏi nhanh trên điện thoại. **Trả lời** trên câu trả lời của bot sẽ tiếp tục cuộc chat đó. Nếu đồng hồ ngoại tuyến, câu hỏi được giữ lại và gửi đi khi có mạng trở lại, và màn hình sẽ báo như vậy. Nếu máy chủ không nhận được câu hỏi đã giữ sau vài lần thử, đồng hồ sẽ bỏ nó và báo cho bạn.

Đọc chính tả và **Đọc to** dùng cùng dịch vụ giọng nói như điện thoại và có cùng chi phí. **Nói**, tức cuộc gọi trực tiếp, vẫn bắt đầu trên điện thoại: cuộc gọi trên cổ tay chưa được xây dựng.

## Trên mặt đồng hồ

**Complication** bạn có thể thêm vào mặt đồng hồ:

| Hình dạng | Complication | Hiển thị |
|---|---|---|
| Nội dòng | **Casama** | "2 mục cần bạn", nếu không thì quy trình tiếp theo, nếu không nữa thì "Ổn cả" |
| Tròn | **Cần bạn** | Số lượng |
| Tròn | **Hỏi** | Khuôn mặt của một bot; chạm để hỏi bot đó |
| Tròn | **Tín dụng** | Bạn đã dùng bao nhiêu trong kỳ này |
| Góc | **Cần bạn** | Số lượng |
| Chữ nhật | **Cần bạn** | Ai cần gì, kèm nút **Cho phép** ngay tại chỗ cho yêu cầu rủi ro thấp và **Xem xét** cho phần còn lại |
| Chữ nhật | **Bot** | Một bot, tình trạng và bước hiện tại của bot đó |
| Chữ nhật | **Tiếp theo** | Quy trình tiếp theo và thời gian đếm ngược |

**Ngăn xếp thông minh.** Xoay Digital Crown trên mặt đồng hồ. **Cần bạn** hiện lên khi có việc đang chờ, **Đang làm việc** khi bot bạn khởi động đang làm việc, **Tiếp theo** ngay trước một quy trình, và **Tóm tắt** sau khi bản tóm tắt đến.

**Điều khiển** (Trung tâm điều khiển, Ngăn xếp thông minh và nút Tác vụ trên Apple Watch Ultra): **Hỏi Casama**, **Nói chuyện với bot**, **Chạy quy trình**.

**Siri.** Nói "Hỏi Casama", "Chạy bản tóm tắt sáng của tôi trong Casama" (kèm tên quy trình), hoặc "Có việc gì cần tôi trong Casama".

**Cài đặt → Đồng hồ** trong Casama trên iPhone hướng dẫn cách thêm từng mục. Chạm và giữ mặt đồng hồ, chạm **Sửa**, rồi chọn Casama.

Complication làm mới theo lịch riêng của đồng hồ và mỗi khi ứng dụng đồng hồ chạy. Complication nào không làm mới được trong nửa giờ sẽ không còn hiển thị thông tin cũ như thể đó là hiện tại: loại lớn cho biết thông tin đã cũ bao lâu ("tính đến 9:12") và bỏ đồng hồ đang chạy cùng nút **Cho phép**, còn loại nhỏ hiển thị biểu tượng Casama. Máy chủ chưa đẩy cập nhật tới mặt đồng hồ.

## Quyền riêng tư

- Khi bạn hạ cổ tay, số lượng, tên bot và đồng hồ vẫn hiển thị, còn nội dung chữ bị ẩn. Đây là **Ẩn chi tiết khi hạ cổ tay** trong **Cài đặt** của đồng hồ, bật sẵn theo mặc định.
- **Hiện chi tiết trên đồng hồ** trong Casama trên iPhone (**Cài đặt → Đồng hồ**) tắt hiển thị những gì bot viết trên mọi đồng hồ: khi đó đồng hồ chỉ hiển thị số lượng và tên bot. Tùy chọn này tắt khi khóa ứng dụng đang bật, cho đến khi bạn bật nó lên. Khi tắt, thông báo mở trên đồng hồ chỉ hiển thị bot và "Cần bạn đồng ý" mà không có nội dung. Cái nhìn đầu tiên của thông báo mà iPhone chuyển sang đồng hồ do hệ thống vẽ từ bản trên điện thoại, nên hãy ẩn cả bản xem trước thông báo trên iPhone.
- **Ẩn nội dung trả lời** (Cài đặt → Thông báo) ẩn nội dung câu trả lời trên đồng hồ giống như trên điện thoại.
- Không có gì từ bản ghi âm được giữ lại trên đồng hồ. Đồng hồ giữ bản tóm tắt cuối cùng và cuộc chat cuối cùng đã hiển thị, và xóa cả hai khi bạn đăng xuất.

## Gỡ đồng hồ

Trong Casama trên iPhone, mở **Cài đặt → Đồng hồ**, tìm đồng hồ trong **Đồng hồ đã đăng nhập**, và chạm **Gỡ bỏ**. Đồng hồ sẽ đăng xuất ngay lập tức. Bạn cũng có thể chạm **Đăng xuất khỏi đồng hồ này** trên đồng hồ, hoặc đăng xuất khỏi Casama trên điện thoại. Complication của đồng hồ đã gỡ sẽ hiện "Mở Casama để đăng nhập". Đồng hồ đã đăng xuất vẫn ở trạng thái đăng xuất cho đến khi bạn chạm **Đăng nhập** trên đồng hồ.

## Tự lưu trữ

Đồng hồ kết nối với máy chủ của riêng bạn, nên đồng hồ phải truy cập được máy chủ. Khi ra ngoài, hãy dùng địa chỉ [Casama Link](./casama-link). Đăng nhập qua iPhone, vì đồng hồ không tự biết được địa chỉ máy chủ. Đồng hồ cần https, trừ máy chủ trong mạng gia đình của bạn (địa chỉ như `192.168.1.20`, tên `.local` hoặc tên trơn), vốn cũng truy cập được qua http. Thông báo đẩy đi qua relay của Casama Cloud, giống như với điện thoại; khi bật thông báo riêng tư, chúng không chứa nội dung và đồng hồ tự lấy phần còn lại.

## Giới hạn

- Đồng hồ không phải toàn bộ ứng dụng. Không có cài đặt cho bot, không có Thư viện, không có thanh toán.
- Chưa thể tắt phê duyệt trên đồng hồ cho cả không gian làm việc. Mỗi người tự cài đặt cho mình.
- Apple Watch còn ở watchOS 10 trở xuống chỉ có thông báo được phản chiếu từ điện thoại, không có gì thêm.
- Tính năng này còn mới: chưa được thử trên mọi đồng hồ.

## Liên quan

- [Casama trên Wear OS](./wear-os)
- [Tiện ích và điều khiển](./widgets)
- [Bot trên Màn hình khóa](./lock-screen)
- [Thông báo và sự chú ý](./attention)
