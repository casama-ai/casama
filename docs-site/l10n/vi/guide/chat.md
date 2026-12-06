# Chat với bot

Chat là nơi bạn giao việc cho bot và xem bot làm: câu trả lời, từng bước bot thực hiện, các tệp bot tạo ra và mọi câu hỏi bot muốn hỏi bạn. Mỗi bot giữ các cuộc trò chuyện riêng, và những gì bot học được trong một cuộc chat có thể nhớ lại ở các cuộc chat khác.

## Bắt đầu cuộc trò chuyện

1. Chọn một bot trên thanh bên (trên điện thoại, chạm vào bot trong **Chat**).
2. Nhập vào ô tin nhắn và gửi.

Trên máy tính, Casama mở cuộc chat bạn mở gần nhất, sẵn sàng để gõ.

Mở một bot sẽ đưa bạn tới chat **Chung** với bot đó. Đó là nơi bạn trò chuyện hằng ngày, và là nơi bot liên hệ với bạn: bản tóm tắt sáng, kết quả quy trình và gợi ý đều được gửi tới đó.

Công việc cần không gian riêng sẽ chạy trong một **chủ đề**:

- **Làm ngay** trên một gợi ý sẽ mở một chủ đề để bot làm việc, rồi đăng kết quả một dòng trở lại chat Chung kèm liên kết tới chủ đề.
- Để tự bắt đầu một chủ đề, chọn **Chủ đề mới**.
- Các chủ đề đang có việc diễn ra hiện thành chip ở đầu chat Chung. **Cần bạn** đứng trước, rồi đến các chủ đề bot đang làm.
- **Tất cả chủ đề** liệt kê mọi chủ đề. Chủ đề không hoạt động trong một tuần sẽ chuyển xuống **Cũ hơn**.
- Bên trong một chủ đề, chip **Chung** đưa bạn quay lại.

Chủ đề mới được đặt tiêu đề dựa trên các tin nhắn đầu tiên. Để đổi tên hoặc ghim một chủ đề, mở **Chủ đề** từ menu **Thêm** (**…**) của chat và dùng menu trên dòng của chủ đề: **Đổi tên**, **Ghim** hoặc **Bỏ ghim**. Chủ đề được ghim luôn ở gần đầu, sau chat Chung và những mục cần bạn, và không bao giờ chuyển xuống **Cũ hơn**. Không thể đổi tên hay ghim chat Chung.

Cuộc chat dài vẫn nhanh và tiết kiệm: khi lịch sử chat vượt khoảng 16.000 token, bot giữ nguyên văn phần gần nhất và một bản tóm tắt cho phần còn lại.

Cuộc chat đang mở luôn được cập nhật trực tiếp trên mọi thiết bị. Tin nhắn bạn gửi từ điện thoại sẽ hiện lên, cùng câu trả lời của bot đang truyền về, trên máy tính xách tay đang mở cùng cuộc chat, và điều tương tự xảy ra với đồng đội trong chat dùng chung hoặc với quy trình đăng vào chat đó. Danh sách bot cũng cập nhật trực tiếp, nên bot tạo trên thiết bị này sẽ xuất hiện trên các thiết bị khác.

Trên máy tính và web, **Enter** để gửi và **Shift+Enter** để xuống dòng. Trên điện thoại, dùng nút gửi. Tin nhắn bạn chưa gửi được giữ làm bản nháp, cả trên web, cho đến khi bạn gửi hoặc đăng xuất.

## Trong lúc bot làm việc

Trước tiên, bot nói trong một dòng ngắn việc nó sắp làm, rồi lặng lẽ làm việc trong khi mỗi công cụ bot dùng (một lệnh, một tệp, trình duyệt, tìm kiếm web) hiện thành một bước trong chat. Các dòng tiến độ ngắn sau dòng đầu tiên được giữ lại trừ khi đã qua một phút yên lặng (hoặc ghi chú dài), để chat luôn gọn gàng trong khi danh sách bước cho thấy tiến độ. Lượt chạy dài hơn sẽ thu gọn các bước trước đó sau **Hiện … bước trước đó**.

- **Dừng** kết thúc lượt chạy hiện tại. Nút này hiện ở chỗ nút **Gửi** khi ô tin nhắn trống. Yêu cầu đã dừng sẽ dừng hẳn: bot không tiếp tục yêu cầu đó ở tin nhắn tiếp theo của bạn trừ khi bạn yêu cầu lại.
- **Hoạt động** (mở menu **Thêm**, rồi **Hồ sơ bot** → **Nâng cao** → **Hoạt động**) liệt kê mọi lượt chạy của bot. Mỗi lượt chạy mở ra một **Dòng thời gian lượt chạy** với mọi sự kiện, chi phí và token.
- Nếu một lượt chạy thất bại, chat sẽ giải thích lý do bằng lời dễ hiểu, kèm **Chi tiết** và **Mở dòng thời gian lượt chạy**.
- Nếu lượt chạy dùng hết số bước hoặc thời gian, bot vẫn trả lời những gì đã làm được, điều gì cản trở và bot đề xuất gì, và nút **Tiếp tục** xuất hiện dưới câu trả lời để bạn tiếp tục từ chỗ đã dừng chỉ với một lần chạm.
- Hỏi bot đang làm gì từ một cuộc chat khác và bot vẫn biết về công việc của mình ở nơi khác.

### Gửi thêm trong lúc bot làm việc

Bạn không cần chờ. Trong chat với một bot, hãy bắt đầu gõ trong lúc bot làm việc và nút **Dừng** sẽ chuyển thành **Gửi**. Tin nhắn của bạn được đưa vào lượt chạy đang diễn ra: trước bước tiếp theo, bot đọc tin nhắn, được đánh dấu là gửi trong lúc bot đang làm, và quyết định gộp vào, chuyển sang nó, hay hoàn tất việc đang làm trước. Nếu lượt chạy kết thúc trước khi bot thấy tin nhắn, tin nhắn sẽ có một lượt chạy tiếp theo riêng.

Chat nhóm hoạt động khác: mỗi tin nhắn ở đó bắt đầu các lượt chạy mới cho những bot mà nó đánh thức. Xem [Chat nhóm](/guide/group-chats).

## Đính kèm tệp

1. Chọn **Đính kèm**, rồi **Tệp**, **Thư viện ảnh** hoặc **Chụp ảnh**. Trên máy tính và web, bạn cũng có thể thả tệp vào chat, hoặc dán ảnh bằng **Cmd+V** (macOS) hoặc **Ctrl+V**. Trên Android, bạn có thể chia sẻ ảnh, video hoặc tệp vào Casama từ ứng dụng khác.
2. Tệp được tải lên ngay vào `~/workspace/uploads` trên máy tính của bot. Nút Gửi chờ đến khi tải xong.
3. Viết tin nhắn và gửi.

| Quy tắc | Giới hạn |
| --- | --- |
| Số tệp mỗi tin nhắn | 10 |
| Kích thước một tệp | 25 MB |
| Hình ảnh cũng được hiển thị cho mô hình thị giác | 4 ảnh đầu tiên, tối đa 5 MB mỗi ảnh |

Mọi mô hình đều thấy danh sách tệp đính kèm (đường dẫn, tên, loại và kích thước) và có thể mở chúng trên máy tính của bot. **Thư viện ảnh** có trên thiết bị di động và macOS, còn **Chụp ảnh** có trên thiết bị di động. Bot không có máy tính thì không nhận được tệp đính kèm. Tệp được gửi tới máy tính mặc định của bot, nếu không thì máy tính riêng của bot, nếu không nữa thì máy tính nhóm; không bao giờ tới máy tính khác trong không gian làm việc.

## Tệp bot chia sẻ

Khi bot tạo một tệp, bot liên kết tệp đó theo đường dẫn trên máy tính của bot, như `[report.md](workspace/report.md)`. Các tệp đó xuất hiện dưới câu trả lời: hình ảnh (PNG, JPEG, GIF, WebP) dưới dạng hình thu nhỏ, còn tài liệu, dữ liệu, mã, tệp nén, âm thanh và video dưới dạng thẻ tệp, tối đa 8 tệp mỗi câu trả lời.

Hình ảnh và video bot tạo ra tự hiện dưới câu trả lời, kể cả khi bot không có máy tính. Video trên máy tính của bot hiển thị khung hình đầu tiên và độ dài khi máy tính đang thức; xem chúng không bao giờ đánh thức máy tính đang ngủ.

Casama tự kiểm tra mọi yêu cầu tạo hình ảnh và video trước khi thực hiện, bất kể bot dùng khóa hay mô hình nào: Casama sẽ không tạo nội dung tình dục liên quan đến trẻ vị thành niên, ảnh tình dục hoặc khỏa thân của người thật (kể cả từ ảnh bạn gửi), hay nội dung bạo lực và máu me ghê rợn, và bot sẽ cho bạn biết lý do.

Chạm vào một tệp để mở bản xem trước, rồi chọn **Mở**, **Lưu** hoặc **Chia sẻ**. Tệp không có bản xem trước vẫn mở hoặc lưu được. Mọi thứ bot tạo trên máy tính của mình cũng được giữ trong **Tệp** của bot; xem [Máy tính](/guide/computers). Tệp mà câu trả lời liên kết tới cũng được giữ trong [Thư viện](/guide/library). Nếu câu trả lời của bot liên kết tới một tệp không tồn tại, Casama buộc bot sửa câu trả lời trước khi bạn thấy.

## Sửa ảnh và tài liệu không cần máy tính

Bot có thể xử lý ảnh hoặc tài liệu ngay từ chat, kể cả khi bot không có máy tính, hoặc khi bot dùng máy tính của bạn mà bạn chưa chia sẻ thư mục nào. Bản sao mới hiện dưới câu trả lời của bot, còn bản gốc giữ nguyên.

- **Ảnh:** cắt theo khung hoặc theo hình (vuông, 16:9, 4:5, v.v.), đổi kích thước, xoay, lật, chuyển đổi giữa PNG, JPEG và WebP, hoặc giảm dung lượng tệp. Thông tin vị trí và máy ảnh bị xóa khỏi bản sao.
- **Tài liệu:** đọc văn bản của tệp PDF, Word (.docx), CSV, Markdown, HTML hoặc tệp văn bản. PDF dạng quét không có văn bản để đọc.
- **PDF:** gộp PDF và ảnh thành một PDF (biên lai, bản quét), giữ, sắp xếp lại hoặc bỏ trang, xoay trang, hoặc tách một PDF thành nhiều phần.
- **Tệp PDF và Word mới:** yêu cầu thứ gì đó "dưới dạng PDF" hoặc "dưới dạng tài liệu Word" và bot sẽ viết: tiêu đề, danh sách, bảng, trích dẫn, mã và ảnh từ chat, kèm số trang. Tiếng Trung, tiếng Nhật và tiếng Hàn cũng được hỗ trợ.
- **Mã QR:** tạo mã cho một liên kết, văn bản hoặc mạng Wi-Fi, hoặc đọc mã trong một bức ảnh.

Mỗi tệp tối đa 50 MB, và ảnh tối đa khoảng 50 megapixel. Ảnh HEIC từ iPhone cần máy tính của bot. Chỉnh sửa video cũng cần máy tính của bot.

Bot cũng có thể tạo âm thanh giọng nói, chẳng hạn lời thuyết minh, phát ngay dưới câu trả lời. Xem [Giọng nói và cuộc gọi](/guide/voice#bots-that-make-spoken-audio).

## Thẻ tương tác

Với các lựa chọn và biểu mẫu ngắn, bot có thể hiển thị thẻ tương tác trong chat thay vì bắt bạn gõ: nút, chip lựa chọn, vài trường nhập. Buổi phỏng vấn thiết lập và chat chào mừng dùng các thẻ này.

- Chạm một nút hoặc điền các trường rồi gửi. Câu trả lời của bạn được gửi như một tin nhắn bình thường tóm tắt những gì bạn đã chọn.
- Danh sách câu trả lời được đánh chữ cái (A, B, C…). Thẻ có hai câu hỏi trở lên sẽ hỏi từng câu một: trả lời và chạm **Tiếp**, hoặc **Bỏ qua**; bước cuối cùng có nút riêng của thẻ.
- Thẻ đã trả lời vẫn ở trong chuỗi tin nhắn, được làm mờ và đánh dấu **Đã gửi**.
- Bot hiển thị từng thẻ một và chờ bạn trả lời trước khi tiếp tục.
- Nút gửi của biểu mẫu có thể bị tắt cho đến khi các trường bắt buộc được điền đúng, như tên hoặc email hợp lệ. Di chuột qua hoặc nhấn giữ nút để xem còn thiếu gì.
- Thẻ có thể hiển thị bản đồ, hoặc phát video hay đoạn âm thanh bằng nút phát.
- Bot không hỏi mật khẩu hay khóa trên thẻ, vì những gì bạn gửi sẽ ở lại trong chat. Thay vào đó, bot hỏi bằng một thẻ được bảo vệ, lưu giá trị vào phần bí mật của bạn.
- Liên kết trên thẻ mở trong trình duyệt của bạn, và chỉ với địa chỉ web.
- Nếu thẻ không vẽ được, bạn sẽ thấy "Không hiển thị được phần này của câu trả lời."

Thẻ dùng giao thức mở A2UI và được ứng dụng vẽ bằng giao diện gốc, theo diện mạo của ứng dụng. Hiển thị thẻ không bao giờ cần bạn phê duyệt.

## Dùng kỹ năng với /

Để chắc chắn bot làm theo một kỹ năng cụ thể, hãy gắn kỹ năng đó vào tin nhắn.

1. Gõ `/` trong ô tin nhắn trống. Các kỹ năng đang bật của bot hiện trong **Gắn kỹ năng**.
2. Tiếp tục gõ để lọc, rồi chọn một kỹ năng. Kỹ năng hiện thành chip phía trên ô nhập.
3. Viết tin nhắn và gửi.

Bot tải hướng dẫn của kỹ năng trước khi bắt đầu. Bạn có thể gắn tối đa năm kỹ năng vào một tin nhắn. Xem [Kỹ năng](/guide/skills).

## Sửa và gửi lại

Bạn có thể sửa tin nhắn đã gửi và chạy lại cuộc trò chuyện từ điểm đó.

1. Nhấn giữ tin nhắn của bạn (hoặc nhấp chuột phải) và chọn **Sửa**.
2. Sửa nội dung và gửi. Bot trả lời phiên bản mới.

Phiên bản gốc và các câu trả lời của nó được giữ lại. Tin nhắn có nhiều phiên bản hiển thị mũi tên (**Phiên bản trước**, **Phiên bản sau**) để chuyển qua lại. Tệp đính kèm và kỹ năng từ bản gốc được mang theo. Chỉ phiên bản đang hiển thị mới đến được mô hình.

Tính năng sửa hoạt động với tin nhắn của chính bạn trong chat với một bot, và không dùng được khi đang có lượt chạy.

## Thao tác với tin nhắn

Với chuột, di chuột qua tin nhắn để thấy các thao tác trong một thanh nhỏ bên dưới. Nhấp chuột phải sẽ thêm chúng vào menu văn bản. Trên màn hình cảm ứng, nhấn giữ một tin nhắn: bong bóng thu nhỏ lại một chút khi bạn giữ, rồi menu mở ra.

| Thao tác | Chức năng |
| --- | --- |
| **Sao chép** | Sao chép văn bản. |
| **Sửa** | Chỉ với tin nhắn của bạn; xem ở trên. |
| **Đọc to** | Đọc câu trả lời bằng giọng của bot. Xem [Giọng nói và cuộc gọi](/guide/voice). |
| **Chọn văn bản** | Mở văn bản để bạn chọn một phần (chỉ có trong menu). |
| **Chia sẻ** | Mở bảng chia sẻ của hệ thống. |
| **Tạo lại** | Trên câu trả lời của bot: hỏi lại cùng câu hỏi. Câu trả lời cũ vẫn ở đó, cách một mũi tên, giống như khi sửa. Chỉ trong chat với một bot. |
| **Xóa tin nhắn** | Xóa một tin nhắn với tất cả mọi người trong chat. Các tin nhắn xung quanh vẫn giữ nguyên. |

Tạo lại và Xóa tin nhắn bị ẩn trong lúc bot đang làm việc. Bạn có thể xóa tin nhắn của mình; người bắt đầu chat và người quản lý bot có thể xóa bất kỳ tin nhắn nào trong đó.

## Tin nhắn được gửi khi nào

Chat đặt một nhãn nhỏ ở chỗ chuyển sang ngày mới ("Hôm nay · 15:42", "Hôm qua · 09:05", "T2, 16 thg 11 · 08:15") và, trong cùng một ngày, hiển thị giờ sau mỗi khoảng nghỉ từ một giờ trở lên. Thời gian của từng tin nhắn nằm trong menu của nó: ở trên cùng khi bạn nhấn giữ, hoặc ở cuối thanh thao tác khi dùng chuột (di chuột qua thời gian để xem ngày đầy đủ). Trình đọc màn hình đọc thời gian sau mỗi tin nhắn.

## Biểu cảm

Thả cảm xúc cho bất kỳ tin nhắn nào, của bạn hay của bot, bằng emoji:

- **Cảm ứng:** nhấn giữ một tin nhắn và chạm một trong 👍 ❤️ 😂 😮 😢 👎 ở đầu menu, hoặc **+** để chọn emoji bất kỳ. Chạm hai lần vào tin nhắn để gửi ❤️.
- **Chuột:** di chuột qua tin nhắn và nhấp vào mặt cười trên thanh thao tác, hoặc nhấp chuột phải và chọn **Thả cảm xúc**.

Mỗi emoji hiện thành một chip dưới tin nhắn kèm số người đã thả; chip của bạn có viền. Chạm vào một chip để thêm biểu cảm đó, hoặc chạm vào chip của bạn để gỡ. Giữ một chip (nhấp chuột phải nếu dùng chuột) để xem ai đã thả, với một thẻ cho mỗi emoji; chạm vào dòng của bạn ở đó để gỡ biểu cảm của bạn.

Bạn có một biểu cảm cho mỗi tin nhắn: chọn emoji khác sẽ thay thế. Mọi người trong chat thấy biểu cảm ngay khi chúng xảy ra, trên mọi thiết bị. Biểu cảm không gửi thông báo.

**Bot thấy biểu cảm.** Biểu cảm không bao giờ khởi động lượt chạy; lần tới bot làm việc trong chat đó, lịch sử sẽ ghi lại biểu cảm trên các tin nhắn trước. 👍 hoặc ❤️ cho bot biết câu trả lời đã ổn; 👎 hoặc 😢 được tính như một lời góp ý sửa, và trên câu trả lời có dùng kỹ năng, nó có thể khiến bot đề xuất phiên bản tốt hơn của kỹ năng đó (xem [Kỹ năng](/guide/skills)).

**Thỉnh thoảng bot cũng thả cảm xúc.** Khi tin nhắn của bạn mang cảm xúc (tin vui, câu đùa, điều tử tế, điều khó khăn), bot có thể thả một emoji và vẫn viết câu trả lời. Bot chọn emoji nào phù hợp, không chỉ sáu emoji nhanh. Tin nhắn không cần trả lời, như "cảm ơn", có thể chỉ nhận một 👍. Hầu hết tin nhắn không nhận biểu cảm: sau khi thả cảm xúc cho một tin nhắn của bạn, bot sẽ để yên ba tin nhắn tiếp theo. Bảo bot ngừng thả cảm xúc là bot ngừng, và nhớ điều đó cho các cuộc chat sau. Trong chat đến từ một ứng dụng chat, biểu cảm của bot cũng hiện ở đó (xem [Ứng dụng chat](/guide/chat-apps#reactions)).

## Tìm trong chat

Mở menu **Thêm** (**…**) và chọn **Tìm trong cuộc trò chuyện**, hoặc nhấn **Cmd+F** (macOS) hoặc **Ctrl+F**. Gõ để xem kết quả khớp và duyệt qua từng kết quả. Tìm kiếm xem qua các tin nhắn đã tải đến lúc đó; cuộn lên để tải tin nhắn cũ hơn.

## Xóa chat

1. Trong chat, mở menu **Thêm** (**…**) và chọn **Xóa cuộc trò chuyện**. Bạn cũng có thể xóa chat từ **Chủ đề**: dùng menu trên dòng của chat đó. Nếu bạn xóa chat Chung, chủ đề gần nhất của bạn sẽ trở thành chat Chung.
2. Nếu bot đã làm ra thứ gì trong chat này, hộp xác nhận sẽ đếm chúng và đề xuất **Xóa luôn N thứ đã làm ở đây**. Tùy chọn này tắt trừ khi bạn đánh dấu.
3. Xác nhận.

Tin nhắn, ảnh và tệp của chat bị xóa với tất cả những ai xem được chat đó. Bản ghi mức sử dụng vẫn giữ, và bất cứ điều gì bot ghi nhớ từ chat vẫn ở trong trí nhớ của bot. Chat với một bot sau khi xóa sẽ bắt đầu lại từ đầu; xóa chat nhóm sẽ đưa bạn về danh sách chat. Bạn không thể xóa chat khi bot đang làm việc trong đó.

Bạn có thể xóa các chat do bạn bắt đầu. Người quản lý bot có thể xóa bất kỳ chat nào với bot đó. Để xóa tất cả cùng lúc, mở hồ sơ của bot và chọn **Xóa tất cả cuộc trò chuyện**; chat nhóm và chat bot đang bận làm việc sẽ được giữ nguyên. Để xóa một tin nhắn, hãy dùng **Xóa tin nhắn** (xem [Thao tác với tin nhắn](#message-actions)).

## Xuất hoặc chia sẻ chat

Hiện tại các tính năng này hoạt động qua [API](/develop/api); ứng dụng chưa có nút cho chúng.

- **Xuất:** `GET /v1/conversations/{id}/export` tải chat về dưới dạng Markdown, hoặc JSON với `?format=json`. Mỗi tin nhắn có tác giả, thời gian, nội dung và tên các tệp đính kèm. Bản xuất chỉ chứa phiên bản đang hiển thị của chat, và chỉ những gì bạn xem được.
- **Liên kết chỉ đọc:** `POST /v1/conversations/{id}/share` với `{"public": true}` trả về một liên kết hiển thị chat ở chế độ chỉ đọc cho bất kỳ ai có liên kết. Tệp đính kèm chỉ được liệt kê theo tên, không được chia sẻ. Chia sẻ lại sẽ tạo liên kết mới và vô hiệu liên kết cũ; `{"public": false}` ngừng chia sẻ.

Chỉ người bắt đầu chat và người quản lý bot mới chia sẻ được. Chat riêng tư chứa dữ liệu cá nhân từ thiết bị của bạn không thể chia sẻ.

## Quy trình trong chat của bạn

Khi bạn nhờ bot trong chat làm điều gì đó sau ("nhắc tôi sau một giờ", "mỗi ngày trong tuần lúc 9 giờ"), bot tạo quy trình mà không hỏi bạn trước. Kết quả của quy trình quay về chính chat đó, kèm thông báo. Trong chuỗi tin nhắn, lượt chạy do quy trình khởi động hiển thị là **Quy trình "…" đã chạy** thay vì tin nhắn từ bạn.

Quy trình tạo trong Cài đặt, và bản tóm tắt sáng, đăng vào chat **Chung** của bạn với bot đó. Xem [Quy trình](/guide/routines).

## Tìm kiếm

Tìm kiếm tìm tin nhắn, chat, ký ức, kỹ năng, quy trình, phiếu việc và tệp trên toàn không gian làm việc.

- **Máy tính và web:** nhấn **Cmd+K** (macOS) hoặc **Ctrl+K**, hoặc dùng nút tìm kiếm trên thanh bên.
- **Điện thoại:** nút tìm kiếm ở đầu **Chat**, cạnh nút **+**.

Trước khi bạn gõ, tìm kiếm gợi ý nơi cần đến: các lần tìm **Gần đây** (lưu trên thiết bị này), **Quay lại ngay** với những bot bạn nói chuyện gần nhất, **Cần bạn** khi có việc đang chờ bạn, và **Đi tới** cho Hỏi nhanh, Tác vụ, Kỹ năng và Cài đặt.

Từ chữ cái đầu tiên, các bot và nơi khớp sẽ hiện trong **Kết quả hàng đầu**. Từ hai chữ cái, kết quả từ máy chủ được thêm vào, nhóm theo loại. Chạm một chip dưới ô nhập (**Tất cả**, **Chat**, **Ký ức**, **Kỹ năng**, **Quy trình**, **Phiếu việc** hoặc **Tệp**) để chỉ tìm loại đó; mỗi chip hiển thị số kết quả tìm được. Nếu không có gì khớp, **Hỏi … về "…"** sẽ bắt đầu Hỏi nhanh với bot bạn nói chuyện gần nhất.

Kết quả mở chính mục đó: tin nhắn mở chat và cuộn tới đúng tin nhắn, ký ức mở trình chỉnh sửa, quy trình được làm nổi bật trong danh sách, phiếu việc mở bảng của nó, và tệp mở trong bản xem trước. Trên máy tính bảng hoặc máy tính, dùng phím mũi tên và **Enter** để mở một kết quả, và **Esc** để xóa hoặc đóng. Tìm kiếm chỉ bao gồm bot và chat bạn xem được.

Tìm kiếm tệp xem tên và nội dung trong `~/workspace` trên tối đa ba máy tính đang thức. Máy tính đang ngủ không bị đánh thức để tìm kiếm; hãy khởi động một máy để đưa tệp của nó vào. Khi bật mã hóa lúc lưu trữ, tìm kiếm khớp theo tiêu đề và ý nghĩa, không khớp chính xác từ trong văn bản đã mã hóa. Xem [Quyền riêng tư và bảo mật](/guide/privacy).

## Phím tắt

| Phím tắt | Ở đâu | Chức năng |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | Ứng dụng máy tính và web | Mở tìm kiếm. |
| **Cmd+F** / **Ctrl+F** | Trong chat, ứng dụng máy tính và web | Tìm trong cuộc trò chuyện. |
| **Cmd+V** / **Ctrl+V** | Trong chat, ứng dụng máy tính và web | Đính kèm ảnh từ bộ nhớ tạm. |
| **Cmd+Shift+K** (macOS) / **Ctrl+Shift+K** | Ứng dụng máy tính, ở bất cứ đâu trên máy tính | Mở **Hỏi nhanh**: một yêu cầu nhanh bắt đầu chat mới với bot bạn chọn. |
| **Hỏi một bot**, **Chạy quy trình**, **Việc cần tôi** | Siri, Spotlight và Phím tắt trên iOS 16 và macOS 13 trở lên. Gửi, Soạn nháp, Tìm kiếm và Mở chat cần iOS 27 hoặc macOS 27. | Xem [Siri](#siri). |
| **Hỏi nhanh**, **Hỏi …**, **Chạy …** | Nhấn giữ biểu tượng ứng dụng trên Android | Hỏi nhanh, hỏi một trong hai bot đầu tiên của bạn, hoặc chạy quy trình đầu tiên của bạn. |

## Siri

**Sẽ có trong bản cập nhật ứng dụng tiếp theo.** Các ứng dụng trên cửa hàng chưa có những thao tác Siri này.

Trên iPhone hoặc Mac, nói "Hỏi Casama", "Chạy quy trình trong Casama" hoặc "Có việc gì cần tôi trong Casama", hoặc dùng các thao tác tương tự trong Phím tắt và Spotlight. Siri sẽ yêu cầu bạn mở khóa trước.

Trên iPhone, Siri cần cài ứng dụng **Phím tắt** của Apple. Nếu bạn đã xóa nó, Siri sẽ không biết các thao tác của Casama: hãy cài lại từ App Store. Lần đầu tiên, iOS hỏi "Bật phím tắt Casama với Siri?": chạm **Bật**.

- **Hỏi một bot** bắt đầu chat mới với bot bạn nêu tên, hoặc bot bạn nói chuyện gần nhất (Siri cho biết bot nào đã trả lời), và đọc câu trả lời mà không cần mở ứng dụng. Câu trả lời mất nhiều thời gian hơn vẫn tiếp tục: Siri báo rằng bot vẫn đang làm việc và bạn nhận thông báo khi xong.
- Với Siri mới, việc hỏi gồm hai bước: nói "Hỏi Casama", chờ Siri hỏi bạn muốn hỏi gì, rồi nói câu hỏi. Nếu bạn nói một mạch, Siri thường tự trả lời hoặc dùng ứng dụng khác (với "gửi email cho tôi …" là Mail).
- **Chạy quy trình** khởi động quy trình ngay; kết quả đến giống như khi quy trình tự chạy.
- **Việc cần tôi** cho biết có bao nhiêu yêu cầu, yêu cầu tiếp quản và gợi ý đang chờ bạn.
- Nếu bot cần bạn đồng ý trước, Siri sẽ báo như vậy: hãy trả lời trong ứng dụng.
- Khi bật khóa ứng dụng hoặc **Ẩn nội dung trả lời**, Siri không đọc câu trả lời. Xem [Quyền riêng tư](/guide/privacy#siri-and-spotlight).

Trên iOS 27 và macOS 27, Siri cũng dùng các thao tác tin nhắn và tìm kiếm của Apple với Casama:

- **Gửi tin nhắn**: nói "Bảo Milo trong Casama kiểm tra thời tiết" (dùng tên bất kỳ bot nào). Siri hiển thị bản xem trước với lời của bạn, **Hủy** và **Gửi**. Sau khi **Gửi**, Siri báo đã gửi. Việc này bắt đầu chat mới với bot đó. Câu trả lời đến trong ứng dụng và qua thông báo; Siri không chờ. Giọng nói chỉ gửi văn bản: hãy thêm ảnh, tệp, địa điểm và lịch gửi trong ứng dụng.
- **Soạn nháp tin nhắn**: nói "Soạn tin nhắn cho Milo trong Casama rằng …". Siri hiển thị bản xem trước tương tự. Trên iOS 27, Siri gửi tin khi bạn chạm **Gửi**.
- **Tìm kiếm**: nói "Tìm hóa đơn trong Casama" để mở tìm kiếm của Casama với những từ đó.
- **Mở chat**: Siri có thể mở một chat của bạn theo tiêu đề.
- Để tìm bot theo tên, Siri dùng các tên mà Casama đưa vào Spotlight. Vì vậy, gửi bằng giọng nói cần bật **Hiện trong Spotlight và Siri** và tắt khóa ứng dụng. Khi bật khóa ứng dụng, không có gì được chia sẻ với Spotlight hay Siri, và Siri không tìm được bot của bạn theo tên: Siri có thể chọn một liên hệ có tên tương tự và báo có lỗi.

Trên iOS 18 và macOS 15 trở lên, bot, quy trình và tiêu đề chat của bạn hiển thị trong Spotlight. Trên iOS 27 và macOS 27, mỗi bot và chat chỉ hiện một lần. Chạm vào một bot sẽ mở chat của bot, chạm vào một quy trình sẽ mở màn hình **Quy trình** của bot đó, và chạm vào tiêu đề chat sẽ mở chat đó. **Cài đặt → Quyền riêng tư → Hiện trong Spotlight và Siri** để tắt tính năng này.

## Ngoại tuyến

Ứng dụng di động và máy tính giữ một bản sao những gì đã hiển thị cho bạn: không gian làm việc, bot, và 100 tin nhắn gần nhất của mỗi chat bạn đã mở. Chat mở ngay lập tức từ bản sao này và được làm mới từ máy chủ.

Khi bạn ngoại tuyến, ứng dụng vẫn mở và vẫn đăng nhập. Bot và tin nhắn đã lưu vẫn hiển thị, và chat hiện **Ngoại tuyến. Đang hiển thị tin nhắn đã lưu.** kèm **Thử lại**. Thẻ tương tác không được lưu. Bản sao bị xóa khi bạn đăng xuất.

## Giới hạn

- Ứng dụng web không giữ bản sao ngoại tuyến, chỉ giữ bản nháp chưa gửi của bạn.
- Sửa và gửi lại, cũng như Tạo lại, chỉ hoạt động trong chat với một bot. Trong chat nhóm, tin nhắn được giữ trên một dòng duy nhất.
- Chia sẻ tệp vào Casama từ ứng dụng khác sẽ chuyển tệp trên Android. Trên iOS, chỉ chuyển được văn bản.
- Bản xuất và liên kết chỉ đọc chưa có trong ứng dụng; hãy dùng API.
- Kỹ năng bạn chọn bằng `/` không đi kèm tin nhắn gửi trong lúc bot đang làm việc.
- Biểu cảm không xuất hiện trong tìm kiếm, bản xuất hay liên kết chỉ đọc.
- Bản tóm tắt cuộc trò chuyện tạo trước khi sửa (chat dài được tóm tắt dần khi dài ra) có thể vẫn nhắc đến phiên bản kia.
- Câu lệnh Siri cần iOS 16 hoặc macOS 13; hệ thống cũ hơn không hỗ trợ. Spotlight cần iOS 18 hoặc macOS 15.
- **Hỏi một bot** và **Gửi tin nhắn** của Siri mỗi lần đều bắt đầu chat mới; chưa thể tiếp tục chat có sẵn.
- Siri chờ câu trả lời cho **Hỏi một bot** khoảng 20 giây; câu trả lời lâu hơn sẽ đến qua thông báo.

## Liên quan

- [Bot và mô hình](/guide/bots)
- [Chat nhóm](/guide/group-chats)
- [Kỹ năng](/guide/skills)
- [Quy trình](/guide/routines)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
