# Trang

Trang là một trang web nhỏ do bot xuất bản cho bạn: báo cáo, bảng điều khiển, công cụ theo dõi, trang web hoặc trò chơi. Hãy yêu cầu khi câu trả lời phù hợp để xem, lưu giữ, chơi hoặc chia sẻ hơn là một tin nhắn chat: bản tóm tắt doanh số hằng tuần, công cụ theo dõi dự án, lịch trình chuyến đi, biểu mẫu đăng ký, một trò chơi nhỏ trên trình duyệt. Trang mở trong trình duyệt, ở chế độ riêng tư cho đến khi bạn chia sẻ, và được lưu trong [Thư viện](/guide/library).

## Nhờ bot tạo trang

<ReelStrip :ids="['e1', 'e2']" />

Yêu cầu trong chat, ví dụ: "Tạo một trang theo dõi các lỗi đang mở theo mức độ nghiêm trọng, và làm mới mỗi sáng."

Bot viết trang và xuất bản. Câu trả lời hiện một thẻ trang (**Trang · Chạm để mở**). Chạm vào để mở trang. Dưới bước xuất bản của bot, **Hiện trong Thư viện** mở Thư viện tại mục trang web và trò chơi của bot đó. Nếu sau này bạn hỏi lại một trang có sẵn trong chat, bot sẽ gửi lại dưới dạng thẻ chạm để mở.

Trang mới ở chế độ riêng tư trừ khi bot được yêu cầu chia sẻ với không gian làm việc.

Trang có thể tự làm mới theo lịch. Bot liên kết một quy trình cập nhật dữ liệu của trang trong khi bố cục vẫn giữ nguyên.

Để thay đổi trang, hãy nhờ bot, hoặc mở trang trong Thư viện và chạm **Sửa lại**. Bot có thể thay bố cục, chỉ cập nhật dữ liệu, hoặc thay đổi ai được xem. Bot chỉ thay đổi được trang của chính mình.

## Trang web và trò chơi

Với trang web hoặc trò chơi có hình ảnh, âm thanh, script và kiểu dáng riêng, bot dựng một thư mục trên máy tính của bot với tệp `index.html` và xuất bản toàn bộ thư mục. Hãy yêu cầu "một trò chơi nhỏ có thể chơi trên trình duyệt" hoặc "một trang web một trang cho doanh nghiệp của tôi".

- Một trang web hoặc trò chơi có thể có tối đa 300 tệp và tổng cộng 25 MB.
- Tệp chỉ tải từ địa chỉ trang của Casama. Không có gì từ trang web khác được tải.
- Trong Thư viện, nút chính của trò chơi là **Phát**; các trang khác hiện **Mở**.
- Xuất bản lại trang dưới dạng một tệp HTML sẽ bỏ các tệp của nó.

Để đưa trang web lên mạng tại một địa chỉ người khác có thể gõ, như `crumb-bakery.<sites domain>`, hoặc trên tên miền của riêng bạn, hãy dùng **Xuất bản lên web**. Xem [Trang web và tên miền](/guide/sites-and-domains).

Mã và các tệp làm việc khác ở lại trên máy tính của bot. Để giữ một bản sao tồn tại lâu hơn máy tính, hãy nhờ bot lưu thư mục vào Thư viện. Xem [Dự án](/guide/projects#files-and-code).

## Trang nhận dữ liệu nhập

Trang có thể thu thập câu trả lời, như danh sách đăng ký, xác nhận tham dự, biểu mẫu góp ý hoặc câu đố. Hãy yêu cầu và nói rõ cần làm gì với mỗi câu trả lời: "Tạo trang xác nhận tham dự bữa tối thứ bảy, và báo tôi mỗi khi có người trả lời."

- Câu trả lời chỉ gửi đến địa chỉ riêng của trang, không bao giờ đến trang web khác.
- Mỗi câu trả lời có thể tối đa 64 KB. Trên trang công khai, mỗi khách truy cập có thể gửi tối đa 20 câu trả lời mỗi giờ.
- Bot đọc câu trả lời khi bạn hỏi ("đến giờ có ai đăng ký rồi?"). Nếu bạn đã dặn bot làm gì với mỗi câu trả lời, một quy trình sẽ khởi động lượt chạy cho mỗi câu trả lời mới. Xem [Quy trình](/guide/routines).
- Người nhận trang và những người quản lý bot có thể đọc câu trả lời, thông qua bot. Trong không gian làm việc mã hóa nội dung, câu trả lời được mã hóa như các nội dung khác. Xem [Quyền riêng tư](/guide/privacy#encrypt-workspace-content).

Bot được dặn không bao giờ hỏi mật khẩu, số thẻ hay bí mật khác trên trang. Hãy xem câu trả lời từ trang công khai là đến từ người lạ.

Trang chỉ nhận dữ liệu nhập khi bot xuất bản theo cách đó. Các trang khác không gửi được gì.

## Tìm và mở trang

- **Mọi trang:** mở **Thư viện** và chọn **Trang web & trò chơi**.
- **Trang của một bot:** mở **Hồ sơ bot** → **Thư viện** của bot đó.
- **Từ cuộc chat:** chạm vào thẻ trang, hoặc nhấn giữ (hoặc nhấp chuột phải) rồi chọn **Hiện trong Thư viện**.

Trang mở trong trình duyệt, không bao giờ bên trong màn hình của ứng dụng:

| Nền tảng | Trang mở ở đâu |
| --- | --- |
| iOS | Safari View Controller, bên trong ứng dụng |
| Android | Chrome Custom Tabs, bên trong ứng dụng |
| macOS, Windows, Linux | Trình duyệt mặc định của bạn |
| Web | Một thẻ mới |

Với trang riêng tư và trang của không gian làm việc, ứng dụng nhận một liên kết dùng một lần có hiệu lực 60 giây và chỉ dành cho bạn. Sau đó trình duyệt của bạn giữ quyền truy cập trang đó trong 30 phút. Quyền truy cập được kiểm tra lại mỗi lần tải, nên thu hồi quyền của ai đó có hiệu lực ngay.

## Chia sẻ trang

Mỗi trang có một trong ba mức hiển thị:

| Mức hiển thị | Ai có thể mở |
| --- | --- |
| **Chỉ mình tôi** | Người mà trang được tạo cho, cùng những người quản lý bot. |
| **Không gian làm việc** | Mọi người thấy được bot. |
| **Bất kỳ ai có liên kết** | Bất kỳ ai có liên kết công khai, dù đã đăng nhập hay chưa. |

Để công khai một trang:

1. Mở trang trong **Thư viện**, rồi mở menu **…** → **Ai có thể xem** → **Bất kỳ ai có liên kết**.
2. Xác nhận **Công khai**. **Liên kết công khai** sẽ hiện ra và được sao chép sẵn cho bạn.

Liên kết công khai được ẩn khỏi công cụ tìm kiếm, và mọi trang công khai đều có cách để người xem báo cáo. Để thu hồi liên kết, đặt trang thành **Chỉ mình tôi** hoặc **Không gian làm việc**; liên kết cũ sẽ ngừng hoạt động. Công khai lại sẽ tạo liên kết mới.

Bot cũng có thể chia sẻ trang. Công khai trang là hành động rủi ro cao, còn chia sẻ với không gian làm việc là rủi ro trung bình. Cả hai đều tuân theo mức tự chủ của bot và mọi quy tắc hành động **Chia sẻ và mời**. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

Ai mở được trang thì đều xuất được trang. Việc thay đổi mức hiển thị hoặc xóa trang dành cho người mà trang được tạo cho, những người quản lý bot và quản trị viên không gian làm việc. Việc công khai trang, hoặc thu hồi, được ghi vào nhật ký kiểm tra.

Xem [Chia sẻ nội dung](/guide/library#share-something) để biết về liên kết công khai và báo cáo.

## Xuất PDF

Mở trang trong **Thư viện**, rồi mở menu **…** → **Xuất PDF**. Tệp PDF chính là trang đó, do máy chủ in ra, và mở ở nơi trang thường mở.

## Xóa trang

Mở trang trong **Thư viện**, rồi mở menu **…** → **Xóa**. Trang rời khỏi Thư viện ngay lập tức, và **Hoàn tác** sẽ đưa trang trở lại. Sau 30 ngày, trang bị xóa vĩnh viễn.

Trước thời điểm đó, liên kết công khai đến trang vẫn hoạt động và quy trình làm mới vẫn tiếp tục chạy. Để dừng ngay, hãy đặt trang thành **Chỉ mình tôi** và tắt quy trình trong **Quy trình** trước khi xóa.

## Trang làm được gì và không làm được gì

Trang là một tài liệu HTML kèm một khối dữ liệu JSON, cộng với các tệp riêng nếu là trang web hoặc trò chơi. Cùng một trang phục vụ ứng dụng, liên kết công khai và xuất PDF.

- **Không có yêu cầu ra bên ngoài.** Trang không thể tải script, kiểu dáng, hình ảnh hay dữ liệu từ trang web khác. Trang một tệp phải nhúng sẵn hình ảnh và phông chữ; trang web hoặc trò chơi tải chúng từ tệp riêng. Chỉ [trang nhận dữ liệu nhập](#pages-that-take-input) mới gửi được dữ liệu, và chỉ đến địa chỉ riêng của trang.
- **Không có hành động Casama.** Nút trên trang không thể gọi Casama hay bot. Để hành động dựa trên những gì bạn thấy, hãy quay lại chat.
- **Diện mạo.** Trang không theo diện mạo ứng dụng của bạn. Bot được yêu cầu dùng màu sáng và tối do Casama cung cấp, nên trang theo chế độ sáng hoặc tối của hệ thống.
- **Kích thước.** HTML có thể tối đa 2 MB và dữ liệu tối đa 1 MB. Tệp của trang web hoặc trò chơi có thể thêm tối đa 25 MB.
- **Phiên bản.** Casama giữ 20 phiên bản gần nhất của mỗi trang.
- **Dung lượng.** Trang được tính vào dung lượng Thư viện của không gian làm việc trên Casama Cloud. Xem [Dung lượng](/guide/library#storage).

## Dành cho người tự lưu trữ

Trang được phục vụ từ địa chỉ riêng, tách biệt với ứng dụng, nên trang không bao giờ chạm được vào phiên Casama của bạn. Đặt `PAGES_URL` thành địa chỉ công khai của nó và `PAGES_PORT` để phục vụ từ tiến trình API. Tệp của trang web hoặc trò chơi được lưu trong kho đối tượng của Thư viện; xem [Thư viện cho người tự lưu trữ](/guide/library#for-self-hosters). Xuất PDF chạy trong một container riêng: bật Compose profile `pdf` và đặt `PDF_RENDERER_URL=http://pdf:3000`. Xem [PDF của trang](/self-hosting/configuration#page-pdfs).

## Giới hạn

- Trên máy chủ tự lưu trữ, **Xuất PDF** sẽ thất bại cho đến khi quản trị viên máy chủ bật profile `pdf`.
- Ứng dụng chưa đặt được thời hạn cho liên kết công khai, khôi phục phiên bản cũ hay liệt kê câu trả lời của trang. Thời hạn và phiên bản cũ có qua API (`PATCH /v1/pages/{id}` với `expires_in_days`, và `POST /v1/pages/{id}/revert`); hãy hỏi bot để xem câu trả lời.
- Trang web không chạy được mã trên máy chủ. Về tên miền tùy chỉnh, xem [Trang web và tên miền](/guide/sites-and-domains).
- Khi trang web được xuất bản lại, tệp của các phiên bản cũ vẫn được lưu cho đến khi trang bị xóa.

## Liên quan

- [Thư viện](/guide/library)
- [Chat với bot](/guide/chat)
- [Quy trình](/guide/routines)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [API](/develop/api)
