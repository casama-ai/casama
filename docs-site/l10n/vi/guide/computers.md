# Máy tính

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Mỗi bot làm việc trên một máy tính Linux riêng trong sandbox: có shell, thư mục home được giữ lại giữa các cuộc chat, trình duyệt luôn giữ đăng nhập, và với máy tính có màn hình nền, một màn hình bạn có thể xem và điều khiển. Trang này giúp bạn hiểu trên máy tính có gì, máy ngủ và thức dậy thế nào, và cách can thiệp khi bot cần giúp.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Nếu bạn tự chạy máy chủ, phần thiết lập nhà cung cấp (Docker, gVisor, E2B, Daytona) nằm ở [Máy tính khi tự lưu trữ](/self-hosting/computers).

<ReelEmbed id="g3" />

## Máy tính nhóm, máy tính riêng và máy tính cá nhân

| Loại | Ai dùng | Hiển thị trong ứng dụng là |
| --- | --- | --- |
| Máy tính nhóm | Mọi bot trong không gian làm việc chưa có máy tính riêng. Mỗi không gian làm việc có một máy. | **Máy tính nhóm** |
| Máy tính riêng | Một bot. Tệp của nó tách biệt với máy tính nhóm. | **Máy tính của {bot}** |
| Máy tính của bạn | Những bot bạn cho phép, thông qua ứng dụng máy tính. Đây là nơi thứ hai bot có thể làm việc, không thay thế máy tính riêng của bot. Xem [Máy tính của bạn](/guide/companion). | **Thiết bị này** |

Bot chưa được cài đặt sẽ dùng máy tính riêng nếu có, nếu không thì dùng máy tính nhóm. Để chọn máy khác, mở **Hồ sơ bot → Máy tính** của bot và chọn **Tự động** hoặc một máy tính cụ thể. Danh sách đó chỉ hiện những máy tính có thể là máy của chính bot. Máy tính của bạn không có trong đó: nó có dòng riêng, **Máy tính của bạn**, nơi bạn chọn bot làm việc ở đâu cho bạn. Xem [Bot làm việc ở đâu](/guide/companion#where-a-bot-works).

Quản trị viên không gian làm việc quản lý máy tính nhóm. Ai quản lý bot thì quản lý máy tính riêng của bot đó. Bot không bao giờ dùng chung máy tính giữa các không gian làm việc.

## Tạo máy tính riêng

1. Mở **Cài đặt → Nâng cao → Máy tính**.
2. Chạm **Máy tính mới**.
3. Chọn bot trong **Cho bot** và đặt **Tên** cho máy tính.
4. Bật **Có màn hình nền** nếu bạn muốn có màn hình để xem trực tiếp. Tùy chọn này dùng nhiều bộ nhớ hơn.
5. Chạm **Tạo**.

Thẻ của mỗi máy tính cho biết đó là máy gì: của ai, hệ điều hành và cấu hình (ví dụ `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), nhãn **Đã lưu** khi tệp được giữ lại trong lúc máy dừng, và lần dùng gần nhất. Cũng trong danh sách đó, menu **Thêm** của mỗi máy tính có **Quản lý**, **Khởi động lại**, **Đặt lại…**, **Xem trực tiếp** (máy tính có màn hình nền), **Chuyển sang Màn hình nền** hoặc **Chuyển sang Không giao diện**, **Đổi tên** và **Xóa**. Xóa máy tính cũng xóa tệp, bản snapshot và điểm khôi phục của nó. Máy tính nhóm không có tùy chọn **Xóa**.

## Trên máy tính có gì

Mọi máy tính đều khởi đầu từ image của Casama, dựa trên Ubuntu 24.04:

| Mảng | Bao gồm |
| --- | --- |
| Shell và công cụ | bash, git, curl, wget, jq, ripgrep, zip và unzip, nano, vim, OpenSSH client, ffmpeg, công cụ build |
| Ngôn ngữ | Node.js 24, Python 3 kèm pip và venv |
| Tài liệu | LibreOffice, pandoc, Poppler, qpdf và Tesseract, cho các kỹ năng PDF, Word, Excel và PowerPoint |
| Trình duyệt | Chromium, được bot điều khiển qua agent-browser |
| Chỉ máy tính có màn hình nền | Màn hình nền có thanh tác vụ (**Trình duyệt**, **Terminal**, **Trình soạn thảo văn bản**), công cụ trợ năng để bot dùng được ứng dụng, và bộ truyền hình ảnh cho xem trực tiếp |

Bot làm việc dưới một người dùng không có đặc quyền tên `casama`, và thư mục home của nó là nơi duy nhất được giữ lại. Trên nhà cung cấp Docker mặc định, phần còn lại của hệ thống tệp là chỉ đọc, nên hãy cài thêm công cụ vào thư mục home: `pip install` cài cho người dùng, và `npm install -g` cài vào `~/.npm-global`. `/tmp` là vùng nháp 1 GB, bị xóa khi máy tính ngủ.

Mặc định, máy tính trên nhà cung cấp Docker có 1 CPU và 1 GB bộ nhớ. Người vận hành máy chủ của bạn có thể thay đổi mặc định này.

Trên Casama Cloud, gói của bạn quyết định cấu hình mỗi máy tính và số máy chạy cùng lúc:

| Gói | Cấu hình mỗi máy tính | Chạy cùng lúc |
| --- | --- | --- |
| **Miễn phí** | 1 CPU, 1 GB bộ nhớ | 1 |
| **Plus** | 1 CPU, 1 GB bộ nhớ | 1 |
| **Pro** | 2 CPU, 2 GB bộ nhớ | 2 |
| **Max** | 4 CPU, 4 GB bộ nhớ | 2 |

Khi bạn đã chạm giới hạn mà cần thêm một máy tính, Casama cho một máy không ai dùng trong 2 phút đi ngủ. Nếu mọi máy đang chạy đều đang được dùng, máy mới sẽ không khởi động và ứng dụng đề xuất gói lớn hơn. Xem [Mức dùng và gói](/guide/usage). Máy chủ tự lưu trữ không có giới hạn này.

## Máy tính không giao diện và máy tính có màn hình nền

Máy tính mới là **Không giao diện** trừ khi bạn bật màn hình nền. Máy tính không giao diện có shell, tệp và trình duyệt, nhưng không có màn hình. Thẻ **Màn hình** của nó hiển thị trang bot đang mở trong trình duyệt, làm mới mỗi 5 giây, và để trống cho đến khi bot mở một trang.

Trong lúc bot làm việc trên máy tính của mình ở một cuộc chat bạn đang mở, một **con trỏ** mang màu của bot cho thấy nơi bot sắp nhấp hoặc gõ: con trỏ lướt tới vị trí, hiện vòng tròn khi nhấp, và hiện ba chấm khi đang nhập văn bản. Bạn thấy nó trên thẻ Màn hình, trong xem trực tiếp và trên thẻ màn hình nhỏ trong chat. Ứng dụng vẽ con trỏ đè lên hình ảnh; đó không phải con trỏ chuột thật của máy tính, và nó không bao giờ hiển thị nội dung đang được gõ. Con trỏ biến mất khi bot xong việc hoặc khi bạn nắm quyền điều khiển. Khi bật Giảm chuyển động, con trỏ không lướt.

Máy tính **Màn hình nền** có thêm một màn hình thật mà bạn có thể xem và điều khiển trực tiếp, và bot có thể dùng ứng dụng máy tính. Trên máy tính có màn hình nền, trình duyệt của bot chạy thành một cửa sổ nhìn thấy được, nên khi tiếp quản bạn thấy đúng những gì bot thấy.

Để chuyển đổi, chạm **Chuyển sang Màn hình nền** trên thẻ Màn hình, hoặc dùng **Chuyển sang Màn hình nền** hay **Chuyển sang Không giao diện** trong menu **Thêm** của máy tính. Máy tính đang chạy sẽ khởi động lại với cấu hình mới, và tệp được giữ nguyên.

Nếu bot trên máy tính không giao diện nhờ bạn tiếp quản, ví dụ để đăng nhập, Casama sẽ tự chuyển máy tính đó sang cấu hình màn hình nền và mở lại trang hiện tại của bot trong một cửa sổ nhìn thấy được. Lần ngủ tiếp theo sau khi tiếp quản, máy quay về không giao diện, vì màn hình nền dùng nhiều bộ nhớ hơn. Màn hình nền do bạn tự chọn thì vẫn giữ là màn hình nền.

## Bảng máy tính

Mở máy tính của bot theo một trong các cách sau:

- Trong chat trên màn hình rộng, chạm **Hiện máy tính** ở ngoài cùng bên phải tiêu đề. Bảng mở ra bên cạnh chat.
- Trong chat trên điện thoại hoặc cửa sổ hẹp, mở menu **Thêm** và chạm **Máy tính**. Trong lúc bot làm việc trên máy tính của mình, một nút máy tính có chấm báo trực tiếp cũng hiện trên tiêu đề chat.
- Từ **Cài đặt → Nâng cao → Máy tính**, chọn **Quản lý** trong menu của máy tính.

Bảng hiển thị tên và trạng thái máy tính, kèm **Ngủ** hoặc **Đánh thức**, và bốn thẻ: **Màn hình**, **Terminal**, **Tệp** và **Quản lý**. Khi máy tính đang bật, tiêu đề hiển thị các thanh đo nhỏ cho CPU, bộ nhớ và ổ đĩa; ổ đĩa chuyển màu hổ phách ở 80% và đỏ ở 90%, và chạm vào thanh đo sẽ mở **Quản lý**.

Trên màn hình rộng, bạn có thể đổi kích thước bảng bên: kéo cạnh trái của nó. Bảng luôn rộng từ 360 px đến 60% cửa sổ, và chat luôn giữ ít nhất 420 px. Nhấp đúp vào cạnh để đặt lại. Độ rộng được ghi nhớ trên thiết bị này.

### Các trạng thái bạn sẽ thấy

Trạng thái hiển thị được đối chiếu với sandbox mỗi lần ứng dụng liệt kê máy tính, nên máy tính báo **Đang chạy** là thật sự đang chạy. Bảng tự làm mới khi đang hiển thị: mỗi 3 giây trong lúc máy tính đang thức dậy, còn lại mỗi 10 giây, và làm mới lần nữa khi bạn quay lại ứng dụng.

| Trạng thái | Ý nghĩa |
| --- | --- |
| **Đang thiết lập** | Máy tính đang được tạo lần đầu. |
| **Đang khởi động** | Máy đang thức dậy và khôi phục tệp. |
| **Đang chạy** / **Đang nghỉ** | Máy đã thức và sẵn sàng. |
| **Đang chuyển sang ngủ** | Tệp đang được lưu trước khi máy dừng. |
| **Đang ngủ** | Tệp đã được lưu và máy không chạy. Máy sẽ thức dậy khi cần. |
| **Đã dừng** | Máy đã bị dừng. |
| **Lỗi** | Đã xảy ra sự cố. Bảng hiển thị lỗi, và **Thử lại** sẽ thử lại. |

## Ngủ và thức dậy

Máy tính chuyển sang ngủ sau 5 phút không có bot nào làm việc trên đó, không có lệnh nào đang chạy và không ai dùng. Dùng nghĩa là gõ hoặc nhấp trong terminal hay xem trực tiếp khi bạn đang ở trong ứng dụng; xem trực tiếp hay terminal để mở ở nền không được tính. Để chọn thời gian chờ lâu hơn (15, 30 hoặc 60 phút) cho một máy tính, đặt **Tự chuyển sang ngủ sau** trong **Quản lý**. Chờ lâu hơn thì tốn hơn. Khi ngủ, thư mục home (tệp của bạn, workspace của bot và hồ sơ trình duyệt của bot) được lưu vào bộ lưu trữ và máy tính dừng, nên giữ một máy tính đang ngủ không tốn gì.

Máy tự thức dậy vào lần tới bot cần hoặc khi bạn mở xem trực tiếp. Bạn cũng có thể chạm **Đánh thức** trong bảng, hoặc **Ngủ** để cho máy ngủ ngay. Mọi thứ trong thư mục home đều quay lại, kể cả các phiên đăng nhập trong trình duyệt.

### Cập nhật

Khi có hệ thống mới hơn (công cụ mới và bản sửa lỗi), máy tính đang chạy hiển thị **Có bản cập nhật mới** dưới tiêu đề, và menu **⋯** của xem trực tiếp có **Cập nhật máy tính**. Cập nhật sẽ khởi động lại máy tính: tệp của bạn được giữ, các cửa sổ đang mở và chương trình đang chạy sẽ đóng. Bạn chọn thời điểm: **Cập nhật ngay**, hoặc **Để sau** để ẩn thẻ trong một ngày. Nếu bot đang làm việc trên máy tính, hoặc có lệnh vẫn đang chạy, ứng dụng sẽ báo và hỏi trước khi tiếp tục. Máy tính cũng tự cập nhật mỗi lần ngủ rồi thức dậy, nên phần lớn máy không hiện thẻ này lâu. Không có gì cập nhật máy tính khi bạn hoặc bot đang dùng nó.

## Tệp

Thẻ **Tệp** duyệt thư mục home của máy tính. Bạn có thể mở thư mục, đi **Lên một cấp**, **Tải xuống** tệp, **Tải lên** tệp từ thiết bị và **Xóa** tệp. Tệp do bot tạo và tệp bạn tải lên đều hiện ở đây.

Tệp bạn đính kèm trong chat được tải lên `~/workspace/uploads` trên máy tính của bot. Khi bot gửi liên kết tới một tệp bot đã tạo, như `[report.md](workspace/report.md)`, chạm liên kết để xem trước rồi mở, lưu hoặc chia sẻ. Xem [Chat](/guide/chat).

Thẻ **Terminal** mở một shell trên chính máy tính mà bot dùng, để bạn xem và sửa những gì bot đã làm. Chạm **Kết nối** để bắt đầu phiên.

### Tệp đã lưu của không gian làm việc không dùng đến

Nếu không ai dùng không gian làm việc trong 6 tháng, tệp đã lưu của các máy tính đám mây (thư mục home đã lưu và điểm khôi phục) sẽ bị xóa. Bạn nhận email và thông báo đẩy trước 14 ngày và 3 ngày. Máy tính vẫn còn và khởi đầu lại từ đầu, kèm ghi chú cho biết chuyện gì đã xảy ra. Để giữ tệp, hãy tải xuống trước: trên máy tính đang ngủ, mở **Quản lý → Dữ liệu của bạn** và chạm **Tải xuống tệp đã lưu** để nhận tệp `.tar.gz` của thư mục home. Việc này không đánh thức máy tính. Xem [Tài khoản không hoạt động](/guide/privacy#inactive-accounts).

## Trình duyệt và đăng nhập

Trình duyệt của bot giữ hồ sơ trong thư mục home, nên cookie và phiên đăng nhập vẫn còn sau khi ngủ, thức dậy và khôi phục. Đăng nhập một lần là bot luôn giữ đăng nhập.

Một máy tính có một trình duyệt và một màn hình, nên mỗi lúc chỉ một việc dùng chúng. Khi bot làm việc trong hai cuộc chat cùng lúc và cả hai đều cần trình duyệt, việc thứ hai chờ việc thứ nhất tối đa một phút rưỡi; nếu trình duyệt vẫn bận, bot làm tiếp phần không cần trình duyệt, hoặc báo bạn rằng nó đang chờ. Trên máy tính nhóm, điều này cũng áp dụng giữa các bot.

Khi một trang web cần đến bạn, ví dụ CAPTCHA, khóa truy cập hoặc phê duyệt trên điện thoại, bot có thể nhờ bạn tiếp quản. Bạn tự làm trong xem trực tiếp, và không có gì bạn gõ tới được bot. Trên iPhone, iPad, Android, Mac và Linux, bot cũng có thể đề nghị mở trang đó trong [trình duyệt trong ứng dụng](/guide/in-app-browser) của Casama ngay trên thiết bị của bạn. Mã xác minh hai bước thì khác: bot hiện thẻ mã thay vì nhờ tiếp quản (xem [Mã đăng nhập](./connections.md#sign-in-codes)). Xem thêm ở [Nắm quyền điều khiển](#take-control-and-hand-back).

## Quản lý máy tính

Thẻ **Quản lý** là nơi bạn sửa lỗi máy tính, xem chi phí và những gì nó chứa, và đặt thời điểm máy ngủ. Xem thẻ này không bao giờ đánh thức máy tính hay giữ cho máy thức; một số phần chỉ có dữ liệu khi máy đang bật.

| Mục | Chức năng |
| --- | --- |
| **Hoạt động chưa ổn?** | Các cách sửa nên thử theo thứ tự: **Khởi động lại** (khoảng 20 giây, không mất gì), **Đặt lại hệ thống** (hệ thống mới; `~/workspace` được giữ) và **Xóa toàn bộ** (như mới). |
| **Điểm khôi phục** | Bản sao đã lưu của thư mục home. Chạm **Khôi phục** trên một bản, hoặc **Lưu điểm khôi phục ngay**. |
| **Dung lượng** | Những gì chiếm ổ đĩa: tệp của bạn, ứng dụng và công cụ, bộ nhớ đệm, trình duyệt và mục khác. **Giải phóng** chỉ xóa bộ nhớ đệm, không bao giờ xóa tệp, công cụ, cài đặt hay phiên đăng nhập của bạn. |
| **Đang chạy** | Các chương trình trên máy tính, chương trình bận nhất lên đầu. **Dừng** kết thúc một chương trình; các thành phần của chính máy tính không dừng được. |
| **Tự chuyển sang ngủ sau** | 5, 15, 30 hoặc 60 phút không dùng. |
| **Tháng này** | Máy tính đã bật bao lâu, tốn bao nhiêu, và một cột cho mỗi ngày. |
| **Được dùng bởi** | Các bot dùng máy tính này. Trên trang của máy tính cá nhân, danh sách này có tiêu đề **Bot được phép**. |
| **Lịch sử** | Những gì đã xảy ra, viết thành câu: thức dậy, chuyển sang ngủ, khởi động lại, đặt lại, đã lưu điểm khôi phục, và ai đã làm. |
| **Tải xuống tất cả tệp** | Tệp zip của `~/workspace`, tối đa 1 GB. |

Bot luôn giữ máy tính đám mây riêng của mình, kể cả khi bạn cho bot vào máy của bạn. Bật một bot trong **Bot được phép** thì bot cũng có thể làm việc trên máy tính của bạn, nhưng chỉ trong các tác vụ do bạn bắt đầu. Mở bot và chọn **Làm việc trên**: **Tự động** (máy tính của bot, trừ khi tác vụ cần máy của bạn), **Chỉ máy tính của bot** hoặc **Chỉ máy tính của tôi**. Với lựa chọn cuối, máy tính của bạn phải đang bật.

Thao tác đặt lại trước tiên lưu một điểm khôi phục "Trước khi đặt lại" (mặc định bật) và cho biết những gì được giữ và những gì bị xóa. Xóa toàn bộ còn yêu cầu bạn gõ tên máy tính. Việc đặt lại chạy ở nền và hiển thị từng bước; khi xong, **Hoàn tác** sẽ đưa mọi thứ trở lại từ điểm khôi phục đó. Chỉ những người quản lý bot (hoặc quản trị viên, với máy tính nhóm) mới đặt lại được.

Khi máy tính gặp sự cố, chat hiển thị **Khởi động lại** và các cách sửa khác. Bot cũng có thể tự khởi động lại máy tính của mình nếu bị kẹt.

## Điểm khôi phục

Điểm khôi phục (còn gọi là checkpoint) lưu thư mục home của máy tính để bạn có thể hoàn tác một thay đổi. Bot tự động lưu một điểm trước các lệnh phá hủy dữ liệu, như `rm -r` hoặc `rm -f`, `git reset --hard`, `git clean -f`, force push, gỡ cài đặt gói, `dd`, `mkfs` và `truncate -s 0`. Bot cũng có thể chủ động lưu một điểm trước khi làm việc rủi ro.

Mỗi lần lưu sẽ sao chép toàn bộ thư mục home, nên các điểm khôi phục tự động cách nhau ít nhất mười phút, và xa hơn nữa trên máy tính có thư mục home lớn. Lệnh xóa thứ gì đó ngay sau khi vừa lưu một điểm sẽ chạy mà không lưu thêm. Điểm khôi phục do bạn hoặc bot yêu cầu luôn được lưu.

Để khôi phục một điểm:

1. Mở bảng máy tính và vào **Quản lý**.
2. Trong **Điểm khôi phục**, chạm **Khôi phục** bên cạnh điểm bạn muốn.
3. Xác nhận. Các tệp đã thay đổi kể từ lúc đó sẽ bị thay thế.

Checkpoint cũng hiện trong chat và dòng thời gian của lượt chạy, kèm nút **Khôi phục**.

Mỗi máy tính giữ 20 điểm khôi phục gần nhất hoặc các điểm trong 7 ngày, tùy cái nào ít hơn. Điểm cũ hơn bị xóa.

## Xem trực tiếp

Xem trực tiếp truyền màn hình của máy tính có màn hình nền tới ứng dụng qua WebRTC. Mở từ thẻ **Màn hình** (**Mở chế độ xem trực tiếp**, hoặc **Đánh thức và xem trực tiếp** nếu máy đang ngủ), từ **Xem trực tiếp** trong menu của máy tính, hoặc từ yêu cầu trợ giúp của bot. Mở xem trực tiếp sẽ đánh thức máy tính đang ngủ.

Màn hình của máy tính được ưu tiên hiển thị. Một chip trạng thái trên tiêu đề hiện **Trực tiếp**, **Ảnh chụp màn hình**, **Đang kết nối…**, **Đang kết nối lại…** hoặc **Đã tạm dừng**, kèm độ trễ khi đang trực tiếp; chạm vào để xem chi tiết. Trên màn hình rộng, xem trực tiếp phát ngay trong bảng bên. Chạm **Toàn màn hình** để mở rộng và **Thu về bảng bên** để quay lại. Xoay ngang điện thoại để có màn hình lớn hơn: các nút điều khiển chuyển vào dải đen bên cạnh.

Nếu mạng của bạn chặn video trực tiếp, chế độ xem chuyển sang **Ảnh chụp màn hình**, cập nhật khoảng mỗi giây một lần.

Nếu video trực tiếp bị ngắt khi đang phát (máy chủ khởi động lại để cập nhật, hoặc mạng chập chờn), chip hiện **Đang kết nối lại…** và chế độ xem thử lại trong khoảng 45 giây, hiển thị ảnh chụp màn hình trong lúc đó. Nếu không kết nối lại được, chế độ xem giữ ảnh chụp màn hình kèm **Thử lại**. Nếu bạn đang điều khiển, bạn sẽ được trả lại quyền điều khiển.

Sau 5 phút không có thao tác, và không có bot nào làm việc trên máy tính, xem trực tiếp sẽ hỏi **Bạn vẫn đang xem chứ?**. Nếu không có trả lời, nó hiện **Đã tạm dừng để tiết kiệm điện** để máy tính có thể ngủ; **Tiếp tục** sẽ đánh thức lại. Luồng video cũng tạm dừng khi ứng dụng chạy ở nền.

### Thanh điều khiển

Các nút điều khiển nằm trong một thanh ở phía dưới, trong tầm ngón cái. Khi bạn đang xem, thanh cho biết ai đang giữ màn hình và có nút **Tiếp quản**. Khi bạn đang điều khiển:

| Thao tác | Chức năng |
| --- | --- |
| **Bàn phím** | Mở bàn phím của điện thoại. Phím Enter gõ Return trên máy tính. Chỉ trên màn hình cảm ứng. |
| **Chạm lần tới sẽ nhấp chuột phải** | Biến lần chạm tiếp theo của bạn thành nhấp chuột phải. Chỉ trên màn hình cảm ứng. |
| **Dán** | Gửi bộ nhớ tạm của thiết bị tới máy tính và nhấn Ctrl+V. |
| **Sao chép** | Nhấn Ctrl+C trên máy tính và đưa văn bản đã sao chép vào bộ nhớ tạm của thiết bị. |
| **Terminal và tệp** | Cho phép bot tiếp tục dùng terminal và tệp trong lúc bạn giữ màn hình. Tắt cho đến khi bạn bật. |
| **Trả lại** | Trả quyền điều khiển lại cho bot. |

**Thêm** (**⋯**) chứa **Lưu ảnh chụp màn hình**, và **Dạy một tác vụ** khi bạn đang điều khiển.

## Tiếp quản và trả lại

Bất cứ lúc nào bạn cũng có thể lấy chuột và bàn phím từ bot.

1. Trong xem trực tiếp, chạm **Tiếp quản**. Trạng thái đổi thành **Bạn đang điều khiển**.
2. Làm những gì bạn cần, ví dụ đăng nhập.
3. Chạm **Trả lại**. Bạn có thể thêm **Ghi chú cho bot**, ví dụ "Tôi đã đăng nhập, làm tiếp đi".
4. Xác nhận bằng **Trả lại**.

Trong lúc bạn điều khiển, bot tạm dừng. Các thao tác trình duyệt và màn hình của bot phải chờ, các lệnh shell và lệnh tệp cũng vậy. Không có gì bạn gõ hay thấy được gửi tới bot. Khi bạn trả lại, bot đọc ghi chú của bạn và nhìn lại màn hình trước khi tiếp tục. Trong lúc chờ, chat hiện **Đang chờ bạn trả lại màn hình**.

Nếu bot có việc trên terminal hoặc tệp có thể làm trong lúc chờ, hãy chạm **Terminal và tệp** trên thanh điều khiển. Bot sẽ làm tiếp những việc đó, và chat sẽ báo điều này, còn các thao tác trình duyệt và màn hình vẫn chờ bạn. Hãy để tắt khi bạn đang gõ thông tin riêng tư: từ terminal, bot có thể xem màn hình.

Quyền điều khiển tự trả về cho bot sau 15 phút bạn không thao tác. Mỗi lúc chỉ một người được điều khiển. Những người khác thấy **Có người khác đang điều khiển** và chỉ có thể xem.

### Khi bot nhờ giúp

Bot có thể nhờ bạn tiếp quản, ví dụ ở trang đăng nhập hoặc CAPTCHA. Bạn nhận được thông báo, và chat hiện yêu cầu kèm **Tiếp quản**. Xem trực tiếp hiện "Bot hỏi: ..." kèm lý do. Tiếp quản và trả lại như trên, hoặc chạm **Bỏ qua** để từ chối. Yêu cầu không ai trả lời sẽ hết hạn sau 24 giờ.

Ở trang đăng nhập thông thường (email hoặc tên người dùng và mật khẩu), thẻ còn hiện **Chia sẻ đăng nhập**. Chạm vào, nhập thông tin đăng nhập vào thẻ, rồi chạm **Lưu và đăng nhập**. Sau đó bot tự đăng nhập:

- Thông tin đăng nhập được đưa vào kho bảo mật. Bot không bao giờ thấy nó; bot chỉ ghi một chỗ giữ chỗ, được điền vào trên đúng trang web đó và các tên miền con của nó, không bao giờ ở nơi khác.
- **Ghi nhớ cho lần sau** bật sẵn, để bot có thể dùng lại thông tin đăng nhập sau này. Nếu tắt, thông tin đăng nhập sẽ bị xóa khi tác vụ này kết thúc. Thông tin đăng nhập đã lưu được liệt kê cùng các bí mật khác trong cài đặt không gian làm việc, nơi bạn có thể xóa nó.
- Chỉ bot đã hỏi mới dùng được.
- Thông tin đăng nhập bạn chọn ghi nhớ có thể được tìm lại ở tác vụ sau, và chỉ trên trang web đó.
- Nếu sau đó trang web hiện CAPTCHA, trang thử thách hoặc yêu cầu mã, bot vẫn sẽ nhờ bạn tiếp quản.

Google, Apple, Microsoft, ngân hàng và các CAPTCHA thông thường chỉ có **Tiếp quản**: chúng chặn đăng nhập tự động hoặc yêu cầu bước kiểm tra chỉ bạn làm được.

## Thư mục trên máy tính nhóm

Trên máy tính nhóm, mỗi bot làm việc trong thư mục riêng, `~/workspace/bots/<name>`, còn `~/workspace/shared` chứa những gì các bot dùng chung. Cả hai được tạo vào lần đầu bot cần đến.

- Tên thư mục lấy từ tên bot, như `research-bot`, thêm `-2`, `-3` và cứ thế nếu hai bot trùng tên. Tên thư mục được giữ khi bạn đổi tên bot, nên tệp của bot không bị di chuyển.
- Lệnh của bot bắt đầu trong thư mục riêng của bot. Đường dẫn bắt đầu bằng `shared/` hoặc `bots/` trỏ vào workspace, nên bot nào cũng truy cập thư mục chia sẻ theo cùng một cách.
- Đây là quy ước, không phải bức tường. Các bot trên máy tính nhóm dùng chung một người dùng Linux và về mặt kỹ thuật có thể truy cập thư mục của nhau. Hãy cho bot một máy tính riêng khi cần tách biệt thật sự.

### Người dùng màn hình cùng lúc

Máy tính nhóm có một màn hình. **Người dùng màn hình cùng lúc** (1 đến 10, mặc định 1) giới hạn số bot dùng công cụ màn hình cùng một lúc. Khi màn hình đang được dùng, các bot khác tiếp tục làm việc với shell, tệp và trình duyệt. Quản trị viên thay đổi giá trị này từ menu **Thêm** của máy tính nhóm trong **Cài đặt → Nâng cao → Máy tính**.

## Mạng và lưu lượng ra

Trên nhà cung cấp Docker mặc định, máy tính không có đường truy cập trực tiếp ra internet. Mọi lưu lượng đi qua proxy lưu lượng ra của Casama, proxy này:

- Cho phép HTTP và HTTPS đi ra tới các địa chỉ công khai.
- Từ chối địa chỉ riêng, loopback, link-local (kể cả metadata đám mây), CGNAT, multicast và địa chỉ dành riêng. Proxy kiểm tra địa chỉ mà nó thực sự kết nối tới, nên các mẹo DNS không vượt qua được.
- Không có đường đi cho lưu lượng khác. SSH và các giao thức không phải HTTP khác không ra được internet, nên hãy clone kho mã qua HTTPS.
- Áp dụng giới hạn tốc độ kết nối và băng thông cho từng máy tính.

Các máy tính không truy cập được lẫn nhau hay các dịch vụ nội bộ của Casama.

## Dùng máy tính từ CLI

[CLI](/develop/cli) mặc định làm việc với máy tính nhóm, hoặc với máy khác qua `--computer`:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Giới hạn

- Lệnh shell mặc định hết thời gian chờ sau 10 phút; bot có thể xin tới 1 giờ cho một lệnh.
- Thao tác trình duyệt hết thời gian chờ sau 90 giây, và thao tác màn hình hết thời gian chờ sau 60 giây.
- Dung lượng ổ đĩa 10 GB chưa được áp dụng trên nhà cung cấp Docker.
- Mỗi lần lưu, điểm khôi phục lưu toàn bộ thư mục home thay vì chỉ phần đã thay đổi.
- Máy tính cá nhân (máy của chính bạn, qua ứng dụng máy tính) không có thẻ **Quản lý**. Xem [Máy tính của bạn](/guide/companion).
- Bot làm việc chủ yếu dựa trên cây trợ năng của màn hình và ảnh chụp trang. Ảnh chụp màn hình bot chụp được lưu thành tệp, và các mô hình đọc được hình ảnh còn thấy hai ảnh mới nhất trong một lượt chạy.
- Trên E2B và Daytona, máy tính có quyền truy cập internet riêng, nên việc chặn dải địa chỉ riêng của proxy lưu lượng ra không áp dụng ở đó.
- Ứng dụng chưa có cài đặt danh sách cho phép hay chặn tên miền theo từng không gian làm việc.

Về mọi giới hạn thời gian và mức trần trong Casama, xem [Giới hạn](/guide/limits).

## Liên quan

- [Máy tính của bạn](/guide/companion)
- [Trình duyệt trong ứng dụng](/guide/in-app-browser)
- [Dạy bằng cách làm mẫu](/guide/teach)
- [Coding agent](/guide/coding-agents)
- [Máy tính khi tự lưu trữ](/self-hosting/computers)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Giới hạn](/guide/limits)
- [Agent dùng máy tính mà bạn có thể theo dõi và tiếp quản](https://casama.ai/learn/what-is-a-computer-use-agent) (trên casama.ai)
