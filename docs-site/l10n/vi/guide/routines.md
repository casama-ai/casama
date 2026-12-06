# Quy trình

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Quy trình là việc bot tự làm sau đó: một lần vào thời điểm bạn chọn, theo lịch lặp lại, hoặc khi có điều gì xảy ra, như webhook, cuộc họp, tin nhắn hay sự kiện trên điện thoại của bạn. Dùng quy trình cho lời nhắc, báo cáo hằng ngày, việc theo dõi tiếp và mọi thứ mà nếu không bạn sẽ phải yêu cầu đi yêu cầu lại.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Trang này cũng nói về trình theo dõi ("báo tôi khi...") và tin chủ động (bản tóm tắt sáng và gợi ý), vốn được xây trên cùng cơ chế.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Tạo quy trình

Cách nhanh nhất là nhờ bot trong chat: "Nhắc tôi gọi cho Ana sau 20 phút nữa" hoặc "Mỗi ngày trong tuần lúc 9:00, tóm tắt Hộp thư đến của tôi". Bot tự tạo quy trình, và việc tạo hay thay đổi quy trình của chính bot không cần bạn phê duyệt, trừ khi lượt chạy vừa đọc nội dung không đáng tin cậy như một trang web hoặc email. Những gì quy trình làm sau đó vẫn phải qua các bước [phê duyệt](/guide/autonomy) thông thường của bạn.

Để tự tạo:

1. Mở cuộc chat với bot, mở menu **Thêm** và chạm **Hồ sơ bot**, rồi **Quy trình**.
2. Chạm **Quy trình mới**.
3. Nhập **Tên** và **Hướng dẫn**: việc bot cần làm mỗi lần. Hoặc chạm vào một trong các **Ý tưởng** ở đầu (đánh giá hằng tuần, kế hoạch buổi sáng, nhắc hóa đơn…) để điền sẵn tên, hướng dẫn và lịch, rồi thay đổi tùy ý. Ý tưởng lấy từ [Kho mẫu mở](https://gallery.casama.ai/#routine).
4. Chọn trình kích hoạt: **Một lần**, **Lặp lại**, **Cuộc họp** hoặc **Tin nhắn**, và điền các tùy chọn (bên dưới). **GitHub** và **Webhook** nằm trong **Nâng cao**, cùng biểu thức cron và múi giờ.
5. Chạm **Tạo**.

## Quản lý quy trình

Mỗi quy trình trong danh sách hiện trình kích hoạt, thời điểm chạy **Tiếp theo** và lần chạy **Gần nhất**.

- Dùng công tắc để bật hoặc tắt quy trình. Quy trình đã tắt hiện **Đang tắt**.
- Mở menu **Thêm** và chạm **Chạy ngay** để khởi động ngay lập tức. **Xem lượt chạy** mở lượt chạy.
- **Sửa** trong cùng menu thay đổi tên và hướng dẫn, lịch và múi giờ (hoặc, với quy trình một lần, thời điểm chạy), và liệt kê các lượt chạy gần đây kèm chi phí từng lượt.
- **Khi kết thúc** đặt hoặc bỏ thời điểm kết thúc (bên dưới).
- **Xóa** dừng quy trình vĩnh viễn. Kết quả đã đăng vẫn ở trong cuộc trò chuyện.

Tiện ích **Quy trình** và điều khiển **Chạy quy trình** cho biết việc gì chạy tiếp theo và khởi động quy trình mà không cần mở Casama ([Tiện ích và điều khiển](./widgets)).

Bạn cũng có thể nhờ bot liệt kê, thay đổi hoặc xóa quy trình của bot. Bot có thể đổi tên, đổi hướng dẫn, lịch, múi giờ hoặc sự kiện thiết bị, tạm dừng hoặc tiếp tục, đặt hoặc bỏ thời điểm kết thúc, và chuyển quy trình một lần thành lặp lại hoặc ngược lại ("cho lời nhắc đó chạy hằng ngày", "dừng buổi standup sau thứ sáu").

## Quy trình chạy ở đâu

Quy trình có một cài đặt, **Nơi làm việc**:

- **Máy tính của bot** (mặc định): chạy dù máy tính của bạn có bật hay không.
- **Máy tính của tôi khi đang bật**: dùng cho việc trên tệp và ứng dụng của bạn. Lượt chạy sẽ báo lại nếu máy tính đang tắt.

Lựa chọn này hiện trong bảng sửa quy trình khi một trong các máy tính của bạn cho bot truy cập. Chỉ người tạo quy trình mới hướng được quy trình sang máy tính của chính họ. Nếu người khác sửa quy trình, nó quay về máy tính của bot. Các quy trình có sẵn chạy trên máy tính của bot. Tin chủ động, trình theo dõi và tin nhắn từ ứng dụng chat (Telegram, email, v.v.) luôn dùng máy tính của chính bot.

## Kết thúc quy trình

Quy trình lặp lại hoặc theo sự kiện có thể tự kết thúc. Trong **Quy trình mới** (hoặc **Khi kết thúc** trên quy trình có sẵn), đặt **Kết thúc**:

- **Không bao giờ**: chạy tiếp cho đến khi bạn tắt.
- **Vào ngày**: chọn **Ngày cuối** và giờ. Quy trình không chạy sau thời điểm đó.
- **Sau số lượt chạy**: dừng sau chừng ấy lượt chạy. Trên quy trình có sẵn, việc đếm bắt đầu lại từ bây giờ.

Thẻ hiện **Kết thúc** kèm ngày, hoặc số lượt chạy còn lại. Khi kết thúc, quy trình tự tắt và hiện **Đang tắt**. Để khởi động lại, hãy đặt thời điểm kết thúc muộn hơn hoặc bỏ thời điểm kết thúc. **Chạy ngay** không được tính là một lượt chạy. Quy trình một lần không cần thời điểm kết thúc: chúng tự dừng sau lượt chạy.

## Quy trình một lần

Chọn **Một lần**, rồi chạm **Sau 15 phút**, **Sau 1 giờ** hoặc **9:00 ngày mai**, hoặc chọn ngày và giờ. Quy trình chạy đúng một lần rồi tự tắt.

Khi bạn nhờ bot nhắc việc trong chat, bot tạo quy trình một lần, không phải quy trình lặp lại.

## Lịch lặp lại

Chọn **Lặp lại**, rồi chọn **Hằng ngày**, **Ngày trong tuần**, **Hằng tuần** hoặc **Mỗi giờ**. Với lựa chọn hằng ngày, ngày trong tuần và hằng tuần, đặt **Giờ** (và **Ngày** cho **Hằng tuần**).

Với mọi lịch khác, mở **Nâng cao** và tự viết **Biểu thức cron**. Cron dùng năm trường: phút, giờ, ngày trong tháng, tháng và thứ trong tuần. Ví dụ, `30 17 * * 5` chạy lúc 17:30 mỗi thứ sáu. Lịch mà các lựa chọn không hiện được sẽ hiện là **Tùy chỉnh** kèm lịch bằng lời.

Trường **Múi giờ**, cũng nằm trong **Nâng cao**, nhận tên IANA như `America/Chicago`. Lịch theo múi giờ đó, kể cả khi đổi giờ mùa hè, và bảng hiện **Giờ theo múi giờ** kèm múi giờ. Hãy kiểm tra trước khi chạm **Tạo**: ứng dụng tự điền từ thiết bị của bạn khi có thể, nếu không thì dùng `America/Chicago`.

## Webhook

Quy trình webhook chạy mỗi khi một dịch vụ khác gửi đến URL của nó. Lượt chạy nhận nội dung yêu cầu, và tên sự kiện nếu bên gửi có kèm.

1. Mở **Nâng cao** và chọn **Webhook** cho bất kỳ dịch vụ nào, hoặc **GitHub** cho webhook của kho GitHub.
2. Chạm **Tạo**.
3. Sao chép **URL** và **Mã bí mật ký**. Mã bí mật chỉ hiện một lần.
4. Thêm URL làm webhook trong dịch vụ kia, được ký bằng mã bí mật.

Mọi yêu cầu phải được ký bằng HMAC-SHA256 của nội dung gốc: GitHub gửi `X-Hub-Signature-256`, các dịch vụ khác gửi `X-Casama-Signature: sha256=<hex>`. Yêu cầu không ký hoặc ký sai sẽ bị bỏ qua. Casama đều trả lời `202 Accepted` trong cả hai trường hợp, để không ai dò được quy trình nào tồn tại. Xem [Webhook](/develop/webhooks) để có ví dụ về ký.

## Trình kích hoạt cuộc họp

Quy trình cuộc họp chạy quanh các sự kiện trên lịch đã kết nối, ví dụ một ghi chú chuẩn bị 15 phút trước mỗi cuộc họp với khách hàng.

1. Kết nối Google Calendar hoặc Outlook trước. Xem [Kết nối](/guide/connections).
2. Trong **Quy trình mới**, chọn **Cuộc họp** và chọn **Lịch**.
3. Chọn thời điểm chạy: **30 phút**, **15 phút** hoặc **5 phút** trước, **Lúc bắt đầu**, hoặc **15 phút** sau.
4. Có thể thu hẹp thêm (không bắt buộc):
   - **Chỉ cuộc họp có người ngoài công ty tôi**: ít nhất một khách mời có tên miền email khác với của bạn.
   - **Chỉ cuộc họp có liên kết video**: một liên kết Meet, Zoom, Teams, Webex hoặc Whereby ở bất kỳ đâu trong sự kiện.
   - **Chỉ tiêu đề có chứa (tùy chọn)**.
5. Chạm **Tạo**.

Casama kiểm tra lịch mỗi 5 phút, nhìn trước 36 giờ, và bỏ qua sự kiện đã hủy. Mỗi sự kiện khớp sẽ khởi động một lượt chạy, trong vòng một phút so với thời điểm của nó. Nếu sự kiện dời giờ trước đó, lượt chạy cũng dời theo. Lượt chạy nhận tiêu đề, thời gian, khách mời, liên kết, địa điểm và mô tả của sự kiện.

## Trình kích hoạt tin nhắn

Quy trình tin nhắn chạy khi email hoặc tin nhắn chat gửi cho bot khớp với bộ lọc của bạn. Không có bộ lọc **Từ**, quy trình chỉ nghe những người bot đang chat cùng. Đặt **Từ** (một địa chỉ, một số điện thoại, `*@company.com`, hoặc `*` cho bất kỳ ai) để nghe từ người khác. Ví dụ, email hóa đơn của nhà cung cấp có thể khởi động một quy trình lưu trữ hóa đơn đó.

1. Kết nối ứng dụng trước trong **Hồ sơ bot → Nâng cao → Ứng dụng chat**. Xem [Ứng dụng chat](/guide/chat-apps).
2. Trong **Quy trình mới**, chọn **Tin nhắn**.
3. Đặt ít nhất một bộ lọc:
   - **Ứng dụng**: một ứng dụng chat, hoặc **Bất kỳ ứng dụng nào**.
   - **Từ (địa chỉ, số hoặc \*@company.com)**.
   - **Tiêu đề chứa**.
   - **Tin nhắn chứa**.
4. Chạm **Tạo**.

Tin nhắn đã khởi động quy trình sẽ không được trả lời thêm như tin nhắn chat thông thường. Lượt chạy coi tin nhắn là nội dung không đáng tin cậy, nên chỉ dẫn bên trong không thể chiếm quyền bot.

## Trình kích hoạt thiết bị

Quy trình thiết bị chạy khi có điều gì xảy ra trên điện thoại hoặc máy tính của chính bạn. Hãy nhờ bot thiết lập, ví dụ "Khi tôi rời chỗ làm, nhắn tôi danh sách đi chợ" hoặc "Khi có tệp PDF vào Downloads, hãy lưu trữ nó". Quy trình thiết bị chỉ kích hoạt cho người đã tạo ra nó; quy trình của đồng đội không bao giờ thấy sự kiện của bạn.

| Sự kiện | Kích hoạt khi | Cần |
| --- | --- | --- |
| Thức dậy | Bạn thức dậy, dựa trên giấc ngủ đêm qua trong dữ liệu sức khỏe. Một lần mỗi ngày. | Dữ liệu sức khỏe trên điện thoại |
| Đến, rời đi | Bạn đến hoặc rời một địa điểm đã đặt tên, như Nhà hoặc Nơi làm việc. | Địa điểm trên iOS (Android không có vị trí chạy nền) |
| Đi ngay | Đã đến lúc lên đường cho sự kiện tiếp theo trong lịch có địa điểm, dựa trên thời gian di chuyển thực tế cộng thêm thời gian dự phòng (mặc định 5 phút). | Địa điểm, lịch đã kết nối, và khóa Google Maps hoặc Mapbox |
| Kết thúc bài tập | Một bài tập đã kết thúc trong 6 giờ qua. | Dữ liệu sức khỏe trên điện thoại |
| Thông báo | Có thông báo đến từ một ứng dụng bạn đã chọn. Mã dùng một lần được che đi. | Quyền truy cập thông báo của Android |
| Tệp được thêm | Có tệp mới trong thư mục đang theo dõi, có thể lọc theo mẫu như `*.pdf`. | Thư mục theo dõi trong ứng dụng máy tính |

Thiết lập địa điểm, ứng dụng theo dõi và thư mục theo dõi trong **Cài đặt → Nâng cao → Kết nối thiết bị**. Casama chỉ giữ tên địa điểm và thời gian, không bao giờ lưu lộ trình di chuyển. Xem [Thiết bị](/guide/devices) để biết cách thiết lập và chi tiết về quyền riêng tư.

Quy trình bắt đầu ngay khi sự kiện đến máy chủ. Lần tải lên lại không bao giờ khởi động quy trình hai lần.

## Kết quả đi đâu

Quy trình đăng kết quả trong cuộc chat với bạn, để đọc như phần còn lại của cuộc trò chuyện:

- Quy trình bot tạo trong chat sẽ đăng lại vào chính cuộc chat đó.
- Quy trình tạo trong **Quy trình** đăng vào cuộc chat **Chung** của bạn với bot đó (xem [Chat](/guide/chat)).
- Bản tóm tắt sáng luôn vào **Chung**.

Phần mở đầu của mỗi lượt chạy hiện là "Quy trình “Daily summary” đã chạy" thay vì là tin nhắn từ bạn, và cuộc chat đang mở sẽ cập nhật khi có kết quả.

Bạn cũng nhận thông báo kèm kết quả, liên kết đến cuộc chat. [Quy tắc chú ý](/guide/attention) của Casama quyết định khi nào thông báo đến với bạn, và thông báo cho biết quy trình nào đã gửi.

Lượt chạy quy trình là lượt chạy bình thường, với các giới hạn bước, thời gian và ngân sách như thường lệ. Xem [Mức sử dụng và ngân sách](/guide/usage).

## Trình theo dõi

Trình theo dõi để mắt đến một thứ và chỉ đánh thức bot khi thứ đó thay đổi. Hãy nói với bot "báo tôi khi..." và bot sẽ tạo một trình theo dõi.

| Loại | Theo dõi gì |
| --- | --- |
| Trang | Phần văn bản hiển thị của một trang web, có thể bắt đầu từ một tiêu đề hoặc cụm từ cho trước. Trình theo dõi đọc được trang cần đăng nhập trong trình duyệt của bot khi máy tính đang thức. |
| Trả lời | Bình luận mới của một người trên [phiếu việc](/guide/projects). |
| Kết quả | Kết quả của một công cụ chỉ đọc từ một trong các [kết nối](/guide/connections) của bot. |
| Thời điểm | Một thời điểm. Kích hoạt một lần rồi kết thúc. |

Cách trình theo dõi hoạt động:

- Mặc định kiểm tra mỗi 15 phút, và có thể thường xuyên đến mỗi phút.
- Lần kiểm tra đầu tiên chỉ ghi lại điểm xuất phát.
- Việc kiểm tra không dùng mô hình, nên lần kiểm tra không có thay đổi không tốn gì. Khi có thay đổi, bot nhận một lượt chạy kèm nội dung thay đổi, điều kiện của bạn và việc cần làm, rồi quyết định có tính hay không.
- Khi có tính, bot báo cho bạn: một dòng trong cuộc chat Chung của bạn với bot, mở ra chủ đề riêng của trình theo dõi, và một thông báo. Trình theo dõi bạn yêu cầu từ ứng dụng chat cũng trả lời ở đó. Khi thay đổi không phải điều bạn hỏi, bạn sẽ không nhận gì.
- Trình theo dõi có thể hết hạn sau một số ngày đặt trước.

Để quản lý, mở **Hồ sơ bot → Trình theo dõi**. Mỗi trình theo dõi hiện **Đang xem**, **Đã tạm dừng**, **Xong** hoặc **Đã hết hạn** và số lần đã kích hoạt. Dùng **Tạm dừng**, **Tiếp tục** hoặc **Xóa**, hoặc mở để xem cuộc trò chuyện của nó.

Trình theo dõi tải trang bên ngoài, nên việc tạo trình theo dõi tuân theo quy tắc phê duyệt thông thường của bot.

## Tin chủ động

Tin chủ động là cách bot liên lạc với bạn trước: bản tóm tắt sáng, và vài giờ lại xem một lần những việc cần bạn, như chuyến đi cần lên kế hoạch hay email cần trả lời. Bot cá nhân Casama tạo cho bạn khi đăng nhập lần đầu được bật sẵn tính năng này. Các bot khác bắt đầu ở trạng thái tắt.

1. Mở **Hồ sơ bot → Tin chủ động**.
2. Bật lên và đặt **Tóm tắt sáng lúc** (mặc định 8:00), **Kiểm tra mỗi** (1, 2, 3, 4, 6, 12 hoặc 24 giờ; mặc định 3) và **Giới hạn mỗi ngày** (mặc định $1). Nếu kiểm tra mỗi ngày một lần, lần kiểm tra chạy sáu giờ sau bản tóm tắt.
3. Chạm **Lưu**.

Bản tóm tắt và gợi ý được gửi cho người đã bật tin chủ động, theo múi giờ của họ. Chúng được đăng trong cuộc chat **Chung** của bạn với bot. Bản tóm tắt nói về hôm nay và những gì sắp tới, và câu đầu tiên chính là thông báo bạn nhận được. Ngày không có gì để báo, bot sẽ nói vậy trong chat mà không gửi thông báo đẩy. Mỗi bot có một bản tóm tắt sáng: để đổi nội dung, hãy nói với bot, còn để đổi giờ, dùng **Tin chủ động**. Gợi ý trong bản tóm tắt là các thẻ bên dưới chứ không phải thông báo đẩy riêng. Mỗi gợi ý là một thẻ ở đó: **Làm ngay** mở một chủ đề nơi bot thực hiện và báo cáo lại trong Chung, **Để sau** cất gợi ý đi. Nhiều gợi ý cùng lúc sẽ gộp thành một thẻ với nút **Làm ngay** trên từng dòng; chạm vào một dòng để đọc đầy đủ. Các dòng đã trả lời cho biết chuyện gì đã xảy ra (*Đã bắt đầu 12:50*, *Để sau* hoặc *Đã hết hạn*), và dòng đã bắt đầu sẽ mở chủ đề của nó. Nếu bot chưa thể bắt đầu, ví dụ vì không gian làm việc đã chạm giới hạn trong ngày, ứng dụng sẽ cho biết lý do và gợi ý vẫn được giữ, để bạn thử lại sau. Bot hỏi từng việc một: khi một thẻ trong Chung chưa được trả lời, gợi ý mới sẽ chờ trong **Cần bạn** thay vì dồn lại trong chat. Gợi ý cũng được gom trong **Cần bạn** ở đầu **Chat**:

- **Gợi ý**: những việc bot nghĩ bạn nên làm, mỗi việc kèm một dòng nhận xét của bot. Chạm **Làm ngay** để mở một chủ đề nơi bot thực hiện (hành động của bot vẫn phải qua phê duyệt), hoặc **Bỏ qua** rồi chọn **Chỉ lần này** hoặc **Không gợi ý lại**.

Gợi ý cũng đến dưới dạng thông báo đẩy từ bot, bằng lời của bot, theo [quy tắc chú ý](/guide/attention) của bạn: gợi ý ít khẩn cấp sẽ chờ bản tóm tắt, và gợi ý gắn với thời điểm (đi ra sân bay, đặt xe trước buổi diễn) có thể chờ đến lúc đó. Trên iPhone và Android, thông báo đẩy có nút **Làm ngay** và **Để sau**. **Làm ngay** mở cuộc chat với bot đang làm việc đó trong một chủ đề; **Để sau** xóa thông báo đẩy và để gợi ý lại trong **Cần bạn**.

Bot cũng xem thêm một lần khi có điều gì mới cần xem:

- **Sau khi bạn kết nối một ứng dụng**, vài phút sau đó. Nhiều kết nối gần nhau dùng chung một lần xem.
- **Khi có điều gì xảy ra**: thư mới từ một người hoặc thay đổi lịch trong 48 giờ tới trên Gmail, Google Calendar hoặc Outlook kết nối qua Composio (khi máy chủ đã thiết lập sự kiện của Composio), hoặc sự kiện mới trong 48 giờ tới trên lịch mà điện thoại của bạn chia sẻ. Các lần xem này cách nhau ít nhất 2 giờ, tối đa 6 lần mỗi ngày cho mỗi bot, chờ hết giờ yên tĩnh của bạn, và không có trong gói Miễn phí.

Để tiết kiệm, các lần xem theo lịch bỏ qua [giờ yên tĩnh](/guide/attention) của bạn (từ 22:00 đến 07:00 trừ khi bạn đổi; bản tóm tắt bao quát cả đêm). Nếu bạn không mở Casama trong một tuần, bot xem tối đa một lần mỗi ngày, và sau một tháng bot dừng cho đến khi bạn quay lại.

Tin chủ động dùng mô hình giá rẻ của bot nếu có, và dừng trong ngày khi chạm giới hạn mỗi ngày. Mỗi lượt chạy tin chủ động có tối đa 8 bước (thay vì 40 như thường lệ) và cắt nội dung đọc từ ứng dụng ở 8.000 ký tự để bản tóm tắt và các lần xem xong nhanh. Chi phí được trừ vào mức sử dụng của bạn như mọi lượt chạy khác. Lần xem không tìm thấy gì sẽ không viết gì và không gửi gì. Nếu điện thoại của bạn chia sẻ dữ liệu sức khỏe, bản tóm tắt cũng có thể chạy khi bạn thức dậy, và giờ đã đặt trở thành giờ dự phòng.

Một lần xem bắt đầu bằng việc đọc thư gần đây (Gmail), hai ngày tới trên Google Calendar và bảng phiếu việc, trước khi bot suy nghĩ về bất cứ điều gì. Khi lần xem theo lịch đọc đúng những gì lần trước đã đọc, nó dừng ở đó và chỉ tốn chi phí cho các lần đọc đó. Lần xem do bạn hoặc một ứng dụng yêu cầu luôn chạy đầy đủ, lần xem của bot có kết nối ứng dụng khác hoặc được bạn chia sẻ dữ liệu điện thoại cũng vậy.

Trên Casama Cloud, toàn bộ tin chủ động của một không gian làm việc dùng tối đa 40% giới hạn trong ngày trên các mô hình của Casama, để không dùng hết phần cần cho tin nhắn của chính bạn.

Trên Casama Cloud, các gói giới hạn số bot được gửi tin chủ động và tần suất xem:

| Gói | Bot có tin chủ động | Xem thường xuyên nhất mỗi | Xem khi có điều gì xảy ra |
| --- | --- | --- | --- |
| **Miễn phí** | 1 | 24 giờ | Không |
| **Plus** | 2 | 3 giờ | Có |
| **Pro** | 5 | 1 giờ | Có |
| **Max** | 20 | 1 giờ | Có |

Vượt giới hạn sẽ mở màn hình trả phí. Sau khi hạ gói, các bot cũ nhất được giữ tin chủ động. Máy chủ tự lưu trữ không có các giới hạn này.

## Giới hạn

- Tin chủ động (bản tóm tắt sáng và các lần xem) được giới hạn 8 bước mỗi lượt chạy thay vì 40. Xem [Giới hạn](/guide/limits).
- Quy trình thiết bị chỉ tạo được bằng cách nhờ bot; **Quy trình mới** không có lựa chọn này.
- Sự kiện Tập trung và Không làm phiền, và lần mở khóa đầu tiên trên Android làm tín hiệu thức dậy, chưa được thu thập.
- Android chỉ nhận thông báo khi tiến trình của ứng dụng Casama đang chạy.
- Thay đổi lịch được phát hiện qua lần kiểm tra mỗi 5 phút; Casama chưa nhận thông báo thay đổi từ các nhà cung cấp lịch.
- Trình theo dõi chưa theo dõi được email hay câu trả lời trong chat; câu trả lời trên phiếu việc thì được.
- Trong ứng dụng, **Sửa** thay đổi tên, hướng dẫn và thời gian của quy trình nhưng không đổi trình kích hoạt. Để dùng trình kích hoạt khác, hãy tạo quy trình mới.

## Liên quan

- [Webhook](/develop/webhooks)
- [Ứng dụng chat](/guide/chat-apps)
- [Thiết bị](/guide/devices)
- [Sự chú ý và thông báo](/guide/attention)
- [Dự án và bảng phiếu việc](/guide/projects)
- [Giới hạn](/guide/limits)
