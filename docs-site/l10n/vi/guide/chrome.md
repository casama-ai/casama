# Casama cho Chrome

Casama cho Chrome kết nối trình duyệt với các bot Casama của bạn. Hỏi bot về trang bạn đang xem, gửi cho bot những thứ cần lưu hoặc cần xử lý, và trả lời những gì bot cần mà không phải mở ứng dụng. Tiện ích hoạt động trên Chrome, và trên các trình duyệt cài từ Chrome Web Store (Brave, Arc, Vivaldi, Opera). Tiện ích cũng có cho [Edge và Firefox](#edge-and-firefox).

Tiện ích chỉ đọc trang khi bạn yêu cầu: khi bạn bắt đầu một tin nhắn về trang đó, bật một chip, dùng menu hoặc phím tắt của tiện ích, hoặc lưu trang. Chuyển tab chỉ cập nhật địa chỉ và tiêu đề của tab mới trên các chip. Không có gì được đọc ngầm, và không có gì rời khỏi trình duyệt cho đến khi bạn gửi hoặc lưu.

## Cài đặt và đăng nhập

1. Cài **Casama** từ [Chrome Web Store](https://casama.ai/get/chrome) (hoặc [Edge Add-ons](https://casama.ai/get/edge) trên Microsoft Edge), rồi ghim lên thanh công cụ từ menu hình mảnh ghép.
2. Phần Settings của tiện ích sẽ mở. Đọc những gì tiện ích gửi đi và chạm **Agree and continue**.
3. Chọn nơi tiện ích được đọc trang (xem [Quyền truy cập trang web](#site-access)). Khuyên dùng **On all sites**.
4. Đăng nhập theo một trong ba cách:
   - **Bằng ứng dụng web**: trong [app.casama.ai](https://app.casama.ai), mở **Đăng nhập trên thiết bị khác** và chạm **Connect Chrome**. Ứng dụng web sẽ chuyển phần đăng nhập cho tiện ích.
   - **Bằng liên kết đăng nhập**: trong ứng dụng, chạm **Đăng nhập trên thiết bị khác**, sao chép liên kết và dán vào tiện ích.
   - **Bằng mã gửi qua email**: nhập địa chỉ email, rồi nhập mã sáu chữ số.

Để dùng máy chủ tự lưu trữ, chạm **Change** cạnh máy chủ trước khi đăng nhập và nhập địa chỉ của máy chủ. Bạn có thể thêm tài khoản và máy chủ sau này từ menu **Account**, và chuyển không gian làm việc cũng ở đó.

## Bảng bên

Nhấp vào nút Casama trên thanh công cụ, hoặc nhấn <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, để mở bảng bên. Bảng bên có bốn thẻ.

### Chat

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Chọn một bot hoặc chat nhóm và một cuộc trò chuyện ở trên cùng, gõ, rồi nhấn <kbd>Enter</kbd>. Bạn cũng có thể chuyển không gian làm việc ngay từ đầu bảng. Câu trả lời được truyền về kèm dòng thời gian công cụ có thể thu gọn (bao gồm cả vị trí máy tính mà bot đã dùng), các thẻ dữ liệu phong phú và trực tiếp (thời tiết, chuyến bay kèm theo dõi giá, chỗ ở, sản phẩm, bưu kiện, biểu đồ, bảng, danh sách kiểm tra, đơn hàng và nhiều hơn nữa), cùng các thẻ Takeover / Share Login, bí mật và MCP-in-chat ngay trong chat. **Stop** kết thúc câu trả lời. Dưới câu trả lời, **Copy** để sao chép, **Read aloud** để phát (kèm nút Stop), và bạn có thể **Edit**, **Regenerate**, **Branch**, **Delete** hoặc **Report** tin nhắn. Di chuột qua tin nhắn và nhấp vào mặt cười để thả một trong sáu emoji; nhấp vào chip biểu cảm để thêm, hoặc nhấp vào chip của bạn để gỡ (xem [Biểu cảm](/guide/chat#reactions)). Khi bot đang dùng màn hình máy tính đám mây, một **Screen Card** có thể thu gọn với con trỏ bot chuyển động sẽ xuất hiện phía trên chat.

Phía trên ô nhập, các chip cho biết những gì đi kèm tin nhắn của bạn:

| Chip | Gửi gì | Bật sẵn |
|---|---|---|
| **Page** (trang) | Địa chỉ và tiêu đề của tab | Có |
| **Selection** (phần đã chọn) | Văn bản bạn đã chọn, tối đa 8.000 ký tự | Có |
| **Page text** (văn bản trang) | Văn bản đọc được của trang, tối đa 60.000 ký tự. Với PDF, chip này là **PDF text**; với video YouTube, chip này là **Transcript**, kèm vị trí bạn đang xem trong video | Không |
| **Screenshot** (ảnh chụp màn hình) | Những gì đang hiển thị trong tab | Không |

Chạm vào một chip để bật hoặc tắt nó cho tin nhắn này; đổi mặc định trong Settings. Khi bạn bắt đầu viết, mỗi chip hiển thị kích thước của nó, vì một trang dài là khá nhiều để bot đọc và tốn nhiều tín dụng hơn. Chip phần đã chọn cũng xuất hiện lúc đó, nếu bạn có chọn gì.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Thêm tệp bằng **Attach**, bằng cách dán ảnh, hoặc kéo thả tệp hay hình ảnh từ trang vào bảng. **Region** cho phép bạn kéo một khung trên trang để chỉ gửi phần đó. **Mic** ghi lại những gì bạn nói (Settings sẽ xin quyền dùng micrô một lần).

Dưới mỗi tin nhắn bạn đã gửi, **What was sent** liệt kê chính xác những gì đã đi kèm, và liên kết tới dòng thời gian của lượt chạy trong ứng dụng.

Thêm trong ô nhập:

- Gõ **/** để dùng [lệnh trang](#page-commands) của bạn và kỹ năng của bot; chọn một mục để điền vào ô nhập.
- Gõ **@** để nhắc đến một ứng dụng đã kết nối (`@App`), một bot (`@Bot` trong chat nhóm), hoặc thêm một tab hay nhóm tab đang mở khác vào tin nhắn. Chrome sẽ hỏi một lần để cho Casama xem tiêu đề các tab; một tab chỉ được đọc khi bạn chọn nó.
- **Point** cho phép bạn nhấp vào một bảng, một nút hoặc một phần của trang để nói "cái này".
- Khi bạn đã chọn văn bản và mô hình AI tích hợp của Chrome có trên máy tính, **On this computer** sẽ đề xuất Tóm tắt, Giải thích và Dịch. Câu trả lời được tạo trên máy tính của bạn và không có gì được gửi đi. Không có mô hình này thì các tùy chọn đó không xuất hiện.
- **Send less of long pages** (bật sẵn trong Settings) rút gọn trang dài, ngay trên máy tính của bạn, chỉ còn những phần khớp với câu hỏi trước khi gửi. "What was sent" sẽ cho biết khi việc này xảy ra.

**Call** ở trên cùng bắt đầu cuộc gọi trực tiếp với bot trong lúc bạn xem trang. Bot biết địa chỉ và tiêu đề của trang (khi chip Page bật), và những gì đã nói được lưu vào cuộc trò chuyện khi bạn gác máy.

Khi bạn quay lại một trang đã từng chat hoặc đánh dấu, **This page before** sẽ báo cho bạn. Chạm **Show** để liệt kê các cuộc chat và đoạn đánh dấu đó; chỉ khi đó bảng mới hỏi máy chủ của bạn.

### Hộp thư đến

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Lọc theo **All**, **Needs you**, **Briefs** hoặc **Updates**. Bản tóm tắt hôm nay nằm trên cùng, theo sau là mọi thứ đang chờ bạn: yêu cầu tiếp quản (kèm **Share Login**), các bước chờ phê duyệt (kèm bản xem trước tham số đã che và huy hiệu vị trí máy tính — **Approve**, **Deny** hoặc **Always allow**), bí mật bot yêu cầu, đề xuất kỹ năng, gợi ý (kèm thời hạn và **Don't suggest again**), cập nhật kèm trạng thái đã đọc, và lượt chạy đang diễn ra kèm **Stop**. Huy hiệu trên nút thanh công cụ đếm những gì đang chờ.

### Thư viện

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Lưu trang vào [Thư viện](/guide/library) dưới dạng **Markdown**, **PDF** hoặc **Screenshot**, vào một dự án nếu bạn chọn. Bản PDF là bản sao gọn gàng, dễ đọc của văn bản trên trang; hình ảnh vẫn là liên kết. Duyệt những gì đã tạo với tìm kiếm, bộ lọc loại (**Images**, **Docs**, **Notes**, **Files**), ảnh bìa thu nhỏ, xóa, và mở các việc cần làm mà bạn có thể đánh dấu xong ngay tại chỗ. Bên dưới, gửi trang cho bot: **Add page to knowledge**, **Add whole site** hoặc **Make a task**. Các lần lưu khi bạn ngoại tuyến sẽ chờ và được gửi khi bạn có mạng trở lại.

### Thêm

**Trang này:** **Translate the page** (dịch tại chỗ, trên máy tính của bạn, khi Chrome hỗ trợ; nếu không, bot dịch trong chat), **Read the page aloud** bằng giọng đọc của máy tính, **Watch part of this page** (nhấp vào phần cần theo dõi, như giá, và bot sẽ báo khi nó thay đổi; máy chủ của bạn kiểm tra trang công khai, không dùng cookie của bạn, nên trang cần đăng nhập không theo dõi được theo cách này; trình theo dõi tự dừng sau 90 ngày, bạn có thể giữ tối đa 25 trình theo dõi cùng lúc, và có thể tạm dừng hoặc dừng những trình theo dõi bạn tạo từ danh sách trình theo dõi của bot), **Read it for me later** (bot tóm tắt trang trong bản tóm tắt tiếp theo của bạn) và **Send these tabs** (nhóm tab bạn đang ở, hoặc các tab của cửa sổ này, sẽ đi kèm tin nhắn tiếp theo).

Bên dưới: tìm kiếm cuộc trò chuyện, chạy hoặc tạm dừng quy trình, xem máy tính đám mây của bot (**Live view**: **Watch** ngay tại đây, **Pop out** ra một cửa sổ nhỏ với video WebRTC trực tiếp tùy chọn trên máy tính, hoặc **Take over in Casama**), xem tín dụng, đếm ngược mức trần hằng ngày, **Use Reset** một cú nhấp, giờ máy tính và các khóa nhà cung cấp riêng đã kết nối, và mở Settings.

**Record** trong ô chat ghi lại tab bạn đang xem, kèm âm thanh, tối đa hai phút (nhấn lại để dừng). Chrome hiển thị rằng tab đang được chia sẻ trong lúc ghi; video sẽ đi kèm tin nhắn tiếp theo. Đóng bảng sẽ dừng ghi.

## Trên trang

Khi quyền truy cập trang web là trên mọi trang hoặc trên các trang bạn chọn, Casama có thể thêm vài thứ vào trang. Mỗi thứ có công tắc riêng trong Settings, mục **On pages**, và không thứ nào đọc gì cho đến khi bạn chạm vào.

- **Selection bar** (tắt cho đến khi bạn bật): chọn văn bản và một thanh nhỏ sẽ đề xuất Hỏi, Giải thích, Tóm tắt, Dịch, Đánh dấu và các lệnh trang đầu tiên của bạn.
- **Write button** (tắt cho đến khi bạn bật): trong ô văn bản, nút tròn **C** đề xuất Soạn nháp, Viết lại, Rút gọn và Trả lời theo giọng văn của tôi. Văn bản của bot được đưa vào ô để bạn kiểm tra và tự gửi. <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> trong ô văn bản cũng làm như vậy.
- **Site helpers**: trên video YouTube (tóm tắt, chương), chuỗi thư Gmail (tóm tắt, soạn thư trả lời), pull request và issue trên GitHub (tóm tắt, ghi chú review), kết quả tìm kiếm (một câu trả lời), chuỗi bài dài trên X, LinkedIn và Reddit, và trang mua sắm (so sánh, theo dõi giá). Nếu một trang web thay đổi giao diện khiến trình hỗ trợ không tìm được chỗ của mình, trình hỗ trợ sẽ tự ẩn.
- **Highlights**: **Highlight** trên thanh chọn sẽ lưu lại đoạn văn bản. Đoạn đó hiện lại ở lần truy cập sau, và bot của bạn có thể tìm thấy khi bạn hỏi về điều gì đó bạn đã đọc.

## Lệnh trang

Các prompt đã lưu mà bạn chạy bằng **/** trong bảng, như "tldr: Tóm tắt trang này thành ba gạch đầu dòng cho nhóm của tôi". Thêm và xóa chúng trong Settings, mục **Page commands**. Chúng được lưu trong tài khoản của bạn, nên mọi trình duyệt bạn đăng nhập đều có.

Menu chuột phải cũng có **Send this link's file to the bot's computer** (chỉ tệp công khai, vào máy tính riêng của bot đó), **Read it for me (in my next brief)** và **Watch part of this page for changes**.

## Chuột phải, phím tắt và thanh địa chỉ

Nhấp chuột phải vào phần đã chọn, liên kết, hình ảnh hoặc trang để dùng các thao tác **Casama**: hỏi, giải thích, tóm tắt, dịch hoặc viết lại phần đã chọn; ghi nhớ nó; lưu ghi chú, liên kết, hình ảnh hoặc trang vào Thư viện; thêm trang vào kiến thức của bot; tạo việc cần làm.

| Phím tắt | Chức năng |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Mở bảng bên |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | Hỏi về phần đã chọn |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Chụp màn hình một phần trang |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> | Lưu trang vào Thư viện |

Đổi phím tắt tại `chrome://extensions/shortcuts`.

Trong thanh địa chỉ, gõ `ca`, một dấu cách, rồi câu hỏi để hỏi bot bạn dùng gần nhất.

## Thông báo

Khi bot cần bạn hoặc xong việc, Chrome sẽ hiển thị thông báo. Thông báo phê duyệt có nút **Approve** và **Deny** ngay trên đó; nhấp vào chỗ khác trên thông báo để mở bảng. Tắt thông báo trong Settings của tiện ích. Trình duyệt của bạn xuất hiện trong danh sách thiết bị ở Cài đặt, nơi **Đăng xuất khỏi mọi nơi** sẽ đăng xuất mọi trình duyệt và thiết bị cùng lúc.

## Quyền truy cập trang web

Chrome chỉ cho phép tiện ích đọc một tab khi bạn cho phép. Chọn một tùy chọn trong Settings:

- **On all sites** (khuyên dùng): bảng đi theo bạn từ tab này sang tab khác và có thể đọc tab bạn đang xem khi bạn yêu cầu.
- **On sites you pick**: tương tự, nhưng chỉ trên các trang web bạn liệt kê.
- **When you click**: tiện ích chỉ đọc được một tab sau khi bạn nhấp vào nút của nó, hoặc dùng menu hay phím tắt của nó ở đó. Khi không đọc được, bảng sẽ hiện **Allow on this site**.

Dù bạn chọn gì, tiện ích chỉ đọc khi bạn yêu cầu.

## Những trang tiện ích không bao giờ đọc

- Các trang của chính Casama, kể cả địa chỉ máy chủ của bạn nếu bạn tự lưu trữ.
- Mọi trang có trường mật khẩu hoặc thẻ thanh toán. Ảnh chụp màn hình và lần lưu cũng bỏ qua những trang này.
- Trang ngân hàng và thanh toán, sức khỏe, trình quản lý mật khẩu và giấy tờ tùy thân của chính phủ, theo mặc định.
- Các trang trong **never-list** của bạn ở Settings, mỗi dòng một trang.

Trên những trang đó, các chip cho biết vì sao không có gì được gửi.

## Quyền riêng tư

Những gì bạn gửi trở thành một phần của cuộc trò chuyện trên máy chủ Casama của bạn, như mọi tin nhắn khác. Tiện ích chỉ giữ thông tin đăng nhập và cài đặt trong trình duyệt này và không bao giờ đồng bộ sang các máy tính khác của bạn. Xem [Quyền riêng tư và bảo mật](/guide/privacy) và [chính sách quyền riêng tư](https://casama.ai/privacy#chrome).

## Bot trong trình duyệt của bạn

Những bot bạn chọn có thể mở trang và thao tác trong trình duyệt này, nơi bạn đã đăng nhập sẵn vào các trang web của mình, nên bot không bao giờ cần mật khẩu của bạn.

**Ghép nối.** Trong bảng, mở **More**, chọn các bot trong **Your browser** và nhấn **Let bots use this browser**. Khi đó trình duyệt sẽ hiện trong ứng dụng tại Cài đặt, Kết nối thiết bị, nơi bạn cũng có thể hủy ghép nối. Chủ sở hữu không gian làm việc có thể tắt tính năng này cho mọi người trong cài đặt của không gian làm việc.

**Bot dùng trình duyệt nào.** Chat bạn bắt đầu từ tiện ích sẽ dùng trình duyệt của bạn khi trình duyệt đang trực tuyến; các chat khác dùng máy tính riêng của bot. Nói "trong trình duyệt của tôi" để yêu cầu dùng trình duyệt của bạn. Quy trình hoặc trình theo dõi trang có thể được đặt để dùng trình duyệt của bạn, và chờ trình duyệt (hoặc dùng máy tính của bot) khi trình duyệt ngoại tuyến. Chỉ người tạo quy trình mới trỏ được quy trình đó vào trình duyệt của chính mình: nếu người khác sửa, nó sẽ quay về máy tính của bot. Trình theo dõi trang tự chạy, nên chỉ đọc những trang web bạn đặt là **Always allow** và không bao giờ hỏi.

**Những gì bạn thấy.**

- Mỗi bot làm việc trong nhóm tab riêng, đặt theo tên bot, thường được thu gọn trong lúc bạn duyệt web. Bot chỉ thấy các tab trong nhóm đó: kéo một tab vào để chia sẻ, kéo ra để lấy lại.
- Tab mà bot đang làm việc có khung màu và một biểu ngữ kèm nút **Stop**.
- Chrome hiển thị một thanh cho biết Casama đã bắt đầu gỡ lỗi trình duyệt này. Đó là cách bot nhấp và gõ. Nút **Cancel** trên thanh đó cũng dừng bot.
- Thẻ **More** của bảng liệt kê từng bước của mỗi bot khi bot làm, kèm **Stop**.

**Tiếp quản.** Nhấp hoặc gõ trong tab và bot sẽ tạm dừng ("You took over"). Nhấn **Hand back** trên biểu ngữ hoặc trong bảng khi bạn xong.

**Những gì hỏi bạn trước.** Một cửa sổ Casama nhỏ (và một thông báo) sẽ hỏi trước khi:

- bot dùng một trang web lần đầu: **Allow this once**, **Always allow** hoặc **Never**;
- một cú nhấp để gửi, xóa, xuất bản, chia sẻ hoặc đăng nhập, hoặc phím Enter của biểu mẫu làm những việc đó;
- nhấn Enter (hoặc Ctrl hay Cmd cùng Enter) trong ô văn bản không phải ô tìm kiếm, vì ô chat và ô bình luận gửi theo cách đó;
- gõ văn bản đọc được từ trang web này vào trang web khác;
- đưa một tệp vào trường tải lên của trang.

Không trả lời trong 5 phút được tính là không đồng ý.

**Những gì bot không bao giờ làm.** Mua hàng, đổi mật khẩu, trường mật khẩu, số thẻ và mã dùng một lần được chuyển cho bạn: bot dừng lại và cho biết còn lại việc gì. Các trang của chính Casama luôn bị chặn, nên bot không thể tự phê duyệt các bước của mình. Trang ngân hàng và thanh toán, sức khỏe, trình quản lý mật khẩu và giấy tờ tùy thân của chính phủ cũng bị chặn; bạn có thể cho bot xin dùng một loại trang trong **Settings**, mục **Your browser**, nơi bạn cũng liệt kê những trang bot được dùng mà không cần hỏi và những trang bot không bao giờ được dùng. Never-list của bạn cũng áp dụng cho bot. Văn bản mà trang giấu khỏi người xem (vô hình, nằm ngoài trang, rất nhỏ) bị loại khỏi những gì bot đọc.

**Bot còn làm được gì.** Đọc trang, điền biểu mẫu (từ Giới thiệu về bạn, trí nhớ hoặc một tệp), sao chép bảng thành CSV, tải tệp bằng phiên đăng nhập của bạn vào Thư viện, đưa tệp trong Thư viện vào trường tải lên, trả lời hộp thoại của trang, và, với nhà phát triển, đọc console và các yêu cầu mạng của tab.

**Dừng lại.** Bất kỳ thao tác nào sau đây đều dừng ngay công việc của bot trong trình duyệt và hủy tác vụ của bot: **Stop** trên biểu ngữ, **Stop** trong bảng, **Cancel** của Chrome, đóng nhóm tab của bot, hoặc hủy ghép nối. Nếu trình duyệt mất kết nối, bước đang chạy sẽ kết thúc và bot tiếp tục khi có kết nối trở lại.

**Dạy bằng cách làm mẫu.** Trong **Your browser**, chọn một bot và nhấn **Teach in this tab**, rồi làm tác vụ đó một lần. Casama ghi lại các trang bạn mở theo địa chỉ, những gì bạn nhấp và những gì bạn gõ (không bao giờ ghi mật khẩu) rồi viết thành một kỹ năng; **Save skill** để lưu. Các bước được phát lại trong trình duyệt của bạn mà không cần mô hình.

**Dành cho quản trị viên.** Chính sách doanh nghiệp của Chrome có thể đặt `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` và `ExtensionDisabled` cho Casama cho Chrome.

Prompt injection: một trang có thể cố dụ bot làm điều gì đó. Các bước hỏi ở trên, bộ lọc văn bản ẩn và những nơi bị chặn khiến việc đó khó hơn nhiều, nhưng không phải là không thể, nên hãy để mắt đến những gì bot làm trên các trang web quan trọng.

## Trình duyệt này như một thiết bị

Những bot bạn cho phép có thể hỏi trình duyệt này vài điều từ bất cứ đâu: Telegram, điện thoại của bạn, một quy trình. Mỗi mục tắt cho đến khi bạn bật trong **Settings**, mục **This browser as a device**, và Chrome sẽ xin quyền tương ứng lúc đó.

- **Tab phía trước:** cho câu hỏi "tôi đang xem gì?". Địa chỉ, tiêu đề, phần bạn đã chọn và, khi có quyền truy cập trang web, văn bản của tab. Chỉ đọc khi bot hỏi, không bao giờ lưu giữ. Hỏi nhanh của ứng dụng máy tính trên Windows và Linux cũng dùng mục này để biết bạn đang ở tab nào.
- **Lịch sử và dấu trang:** cho câu như "bài báo tôi đọc tuần trước". Chỉ gửi những trang khớp với tìm kiếm, tối đa 50; không bao giờ lưu giữ.
- **Khởi động quy trình:** quy trình có thể bắt đầu khi bạn mở một trang web mà nó nêu tên, khi tải xuống xong hoặc khi bạn thêm dấu trang. Chỉ những sự kiện đó được gửi, và chỉ khi có quy trình của bạn khởi động theo chúng. Trang ngân hàng, sức khỏe, trình quản lý mật khẩu và giấy tờ tùy thân của chính phủ, cùng các trang của chính Casama, không bao giờ khởi động quy trình.
- **Tóm tắt hoạt động:** số phút trên mỗi trang web, theo từng giờ (chỉ tên trang web, không bao giờ có trang cụ thể hay tiêu đề), cho bản tóm tắt cuối ngày. Lưu giữ 30 ngày.

Những bot được phép hỏi nằm trong ứng dụng tại Cài đặt, Kết nối thiết bị, nơi bạn có thể ngừng cho một bot hỏi. **Private models only** chỉ gửi những gì trình duyệt này chia sẻ, và nội dung trang bạn gửi từ bảng, tới những bot có toàn bộ mô hình chạy riêng tư; nếu không, mô hình tích hợp của Chrome sẽ trả lời ngay trên máy tính này khi có thể ("Nothing was sent"), hoặc không có gì được gửi.

**Bring in your bookmarks** đưa dấu trang (và danh sách đọc) của bạn vào kiến thức của bot dưới dạng một danh sách tiêu đề và địa chỉ, một lần duy nhất. Sau đó không có gì được đồng bộ.

**Meeting notes from captions**, nếu không gian làm việc của bạn có: trong cuộc gọi Google Meet, mở thẻ **More** của bảng và nhấn **Take notes from captions** sau khi đã báo cho những người khác (có sẵn một ghi chú để dán vào chat của Meet). Một biểu ngữ hiện trên màn hình của bạn trong lúc ghi chú. Hãy bật phụ đề trong Meet trước: ghi chú lấy từ phụ đề, và không có âm thanh nào được ghi lại. **Stop and write notes** gửi bản chép lời cho bot; **Stop without sending** không gửi gì. Ghi lại lời người khác nói có thể cần sự đồng ý của họ tùy nơi bạn ở.

## Coding agent trong trình duyệt của bạn

Khi bot chạy Claude Code hoặc Codex trên máy tính của bạn và trình duyệt này đã được ghép nối và cho phép bot đó, coding agent có thể mở trang trong trình duyệt của bạn để kiểm tra công việc, kể cả địa chỉ cục bộ như `http://localhost:3000`. Coding agent làm việc trong nhóm tab của bot theo cùng quy tắc với bot: cùng các bước hỏi, trang bị chặn và nút Stop. Quyền truy cập của nó kết thúc khi tác vụ của bot kết thúc.

## Edge và Firefox

**Edge**: cài **Casama** từ [Edge Add-ons](https://casama.ai/get/edge). Đó là cùng một tiện ích, với bảng bên và mọi thứ trên trang này. Có hai điểm khác: Edge không có dịch vụ đẩy cho tiện ích, nên thông báo phê duyệt đến trong vòng một phút thay vì ngay lập tức, và các tin khác (kết quả quy trình, tin nhắn của bot) hiện trong bảng và trên huy hiệu thanh công cụ mà không có thông báo; ngoài ra, câu trả lời nhanh trên máy tính dùng mô hình tích hợp riêng của Edge nếu Edge của bạn có.

**Firefox** (140 trở lên): cài **Casama** từ Firefox Add-ons. Bản này hỗ trợ hỏi về trang, lưu, lệnh trang, menu chuột phải, phím tắt và Hộp thư đến. Bản này không có [bot trong trình duyệt của bạn](#bots-in-your-browser) (Firefox không có giao diện cho việc đó), [trình duyệt này như một thiết bị](#this-browser-as-a-device), ghi tab, ghi chú cuộc họp, hay các tính năng hỗ trợ [trên trang](#on-pages) (thanh chọn, nút viết, trình hỗ trợ trang web và đánh dấu): Firefox không thể giữ thông tin đăng nhập của tiện ích ngoài tầm với của các script chạy trên trang. Ngoài ra:

- Bảng chính là thanh bên của Firefox. Nút trên thanh công cụ và <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> sẽ mở nó.
- Đăng nhập bằng liên kết đăng nhập hoặc mã gửi qua email. Không có bước **Connect Chrome**: Firefox không cho trang web chuyển thông tin đăng nhập cho tiện ích.
- Thông báo phê duyệt không có nút **Approve** và **Deny**. Nhấp vào thông báo sẽ mở mục phê duyệt trong ứng dụng web, và thông báo đến trong vòng một phút. Các tin khác hiện trong thanh bên và trên huy hiệu.
- **Read aloud** phát trong thanh bên, nên sẽ dừng khi bạn đóng thanh bên.
- Khi cài đặt, Firefox cho biết những gì tiện ích gửi tới máy chủ Casama của bạn: thông tin đăng nhập, tin nhắn và nội dung trang bạn gửi. Việc đưa dấu trang vào sẽ hỏi riêng.

