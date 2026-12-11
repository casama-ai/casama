# Máy tính của bạn

Ứng dụng Casama cho máy tính trên macOS, Windows và Linux có thể cho những bot bạn chọn mượn máy của bạn. Bot có thể chạy lệnh và sửa tệp trong các thư mục bạn chia sẻ, dùng trình duyệt trên máy của bạn, dùng ứng dụng máy tính và truy cập máy chủ MCP chạy trên máy của bạn. Hãy dùng khi bot cần tệp, ứng dụng hoặc thông tin đăng nhập trên máy của bạn. Bot vẫn giữ [máy tính](/guide/computers) trong sandbox của mình, và máy của bạn là nơi thứ hai bot có thể làm việc.

Mọi việc bot làm trên máy của bạn đều hiện trên màn hình và có thể dừng lại, và không có gì được phép cho đến khi bạn bật lên.

## Bật tính năng

1. Trong ứng dụng máy tính, mở **Cài đặt → Nâng cao → Dùng máy tính này cho bot**.
2. Chạm **Dùng máy tính này cho bot** để ghép nối máy này với tài khoản của bạn. Máy được liệt kê theo tên riêng (ví dụ **Olivers iMac**), mà bạn có thể đổi.
3. Trong **Những việc bot được làm**, chỉ bật những khả năng bạn muốn (xem bên dưới).
4. Trong **Thư mục chia sẻ**, chạm **Thêm thư mục** và chọn từng thư mục bot được truy cập.
5. Trong **Bot được phép**, đánh dấu từng bot được dùng máy tính này.

Công tắc ở trên cùng bật hoặc tắt toàn bộ tính năng mà không hủy ghép nối. Trạng thái hiển thị **Đang bật: bot bạn cho phép có thể dùng máy tính này**, **Đang kết nối…**, **Không kết nối được Casama; đang thử lại** hoặc **Đang tắt**.

Cho phép một bot nghĩa là cho bot mượn máy tính này. Bot vẫn giữ máy tính riêng của mình, và máy này là nơi thứ hai bot cũng có thể làm việc. Bỏ đánh dấu bot sẽ lấy lại máy tính của bạn khỏi bot. Máy tính xuất hiện trong danh sách máy tính của bạn với tên **Thiết bị này**, kèm hệ điều hành (ví dụ `macOS 26.2 · This device`) và những gì bot được dùng trên đó.

## Bot làm việc ở đâu

Với mỗi bot bạn cho phép, bạn chọn nơi bot làm việc cho bạn. Cài đặt này có tên **Làm việc trên**:

- **Tự động** (mặc định): bot tự chọn cho từng bước. Bot dùng máy tính của mình trừ khi tác vụ cần máy của bạn: tệp và dự án trên máy, ứng dụng của bạn, hoặc những thứ bạn đã đăng nhập trên máy tính của mình. Duyệt web, nghiên cứu, việc nháp và mọi thứ bot cài đặt đều ở lại trên máy tính của bot.
- **Chỉ máy tính của bot**: máy tính của bạn hoàn toàn không được dùng.
- **Chỉ máy tính của tôi**: mọi thứ diễn ra trên máy tính của bạn, nên máy phải đang bật. Tệp bạn đính kèm trong chat vẫn được gửi tới máy tính của bot, và bot đọc chúng từ đó.

Để thay đổi, mở bảng máy tính của bot từ chat của bot. Khi bot được phép làm việc trên máy tính của bạn, một thanh ở đầu bảng hiển thị máy tính bạn đang xem và **Làm việc trên**. Chạm vào để chuyển bảng giữa máy tính của bot và máy của bạn (mỗi máy tính của bạn cho biết có đang trực tuyến không). Danh sách đó kết thúc bằng **Làm việc trên**. Bạn cũng có thể đổi trên hồ sơ của bot, ở dòng **Máy tính của bạn** trong **Máy tính**. Chuyển máy tính mà bảng hiển thị chỉ thay đổi thứ bạn xem. **Làm việc trên** mới quyết định bot làm việc ở đâu.

### Xem một bước diễn ra ở đâu

Trong chat, bước được thực hiện trên máy tính của bạn có một thẻ nhỏ mang tên máy tính đó. Bước trên máy tính của bot không có thẻ. Yêu cầu phê duyệt cho việc trên máy tính của bạn nêu tên máy tính trong tiêu đề, ví dụ "Chạy lệnh trên MacBook Pro của Oliver".

### Đường dẫn và sao chép tệp

Nếu bot nêu một đường dẫn nằm ở nơi kia, bước đó bị từ chối và bot được báo đường dẫn nằm ở nơi nào. Sau đó bot thử lại đúng cách. Bạn không cần làm gì cả.

Bot có thể sao chép một tệp hoặc thư mục giữa máy tính của bot và máy của bạn, tối đa 50 MB (và 500 tệp với thư mục). Sao chép tệp ra khỏi máy tính của bạn là cách duy nhất để tệp của bạn rời máy qua một công cụ, nên việc này hỏi trước với bot đặt ở mức **Hỏi trước khi làm**, và với bot ở cài đặt mặc định khi bot đã đọc nội dung bên ngoài (một trang web, một email) trong chat đó.

### Khi máy tính của bạn tắt

Ở chế độ **Tự động**, bot tiếp tục với máy tính của mình và cho bạn biết những gì phải chờ. Không có gì hiển thị là bị hỏng. Ở chế độ **Chỉ máy tính của tôi**, bạn sẽ nhận thông báo "máy tính của bạn đang ngoại tuyến". Máy tính của bạn không bao giờ dùng giờ máy tính trong gói của bạn.

### Giữ máy luôn bật, kể cả khi đóng nắp

Máy tính đang ngủ coi như đã tắt đối với bot. Trong **Cài đặt → Dùng máy tính này cho bot → Giữ máy tính này luôn bật**, hãy chọn:

- **Tắt** (mặc định): máy tính của bạn ngủ như bình thường.
- **Khi cắm sạc**: máy không tự ngủ khi đang cắm sạc. Màn hình vẫn có thể tắt. Đóng nắp thì máy vẫn ngủ.
- **Khi đóng nắp** (laptop): máy vẫn tiếp tục chạy khi đóng nắp, miễn là đang cắm sạc.

Chế độ này chỉ có tác dụng khi **Dùng máy tính này** (hoặc một máy chủ Casama trên máy tính này) đang bật, và chỉ khi dùng điện lưới: rút sạc ra thì máy ngủ như bình thường. Thoát Casama là mọi thứ trở lại như cũ.

- **Mac:** lần đầu bạn chọn **Khi đóng nắp**, macOS sẽ yêu cầu bạn cho phép trình hỗ trợ của Casama trong **Cài đặt hệ thống → Chung → Mục đăng nhập**. Trình hỗ trợ chỉ tắt chế độ ngủ khi Casama đang chạy, Mac đang cắm sạc và máy không quá nóng. Phiên bản Mac App Store không dùng được Mac của bạn cho bot, nên không có cài đặt này.
- **Windows:** Casama đổi các giá trị khi cắm sạc trong gói nguồn của bạn (ngủ sau, ngủ đông sau, hành động khi đóng nắp) và trả lại giá trị của bạn khi dùng xong.
- **Linux:** khi Casama đang chạy, Casama yêu cầu systemd không cho máy ngủ, kể cả khi đóng nắp.

Hãy để laptop đang đóng ở nơi thoáng mát, đừng bỏ trong túi.

### Bot từng ở trên máy tính của bạn trước đây

Các bot từng được chuyển sang máy tính của bạn trước bản cập nhật này đã quay về máy tính của mình, ở chế độ **Tự động**, và vẫn được phép dùng máy của bạn. Bot sẽ báo cho bạn một lần trong chat. Tệp bot đã tạo trên máy tính của bạn vẫn còn đó, và tệp trên máy tính của bot lại truy cập được.

### Giờ máy tính

Bot ở chế độ **Tự động** khởi động máy tính của mình khi cần, và việc đó dùng giờ máy tính (gói Miễn phí có 5 giờ mỗi tháng). **Chỉ máy tính của tôi** tránh được điều đó. Trên máy chủ tự lưu trữ không có máy tính đám mây, máy tính của bạn là nơi duy nhất bot có, nên bot hoạt động như **Chỉ máy tính của tôi**.

### Trong ứng dụng

Từ bất kỳ thiết bị nào của bạn, bảng máy tính hiển thị **Đã kết nối** hoặc **Ngoại tuyến** thay vì đang thức hay đang ngủ. Khi đang kết nối, bạn thấy ảnh chụp màn hình làm mới mỗi 5 giây, và **Tệp** cho các thư mục chia sẻ. Bạn có thể tự mở, phát và liệt kê tệp ở đó mà không cần bot; thay đổi tệp vẫn cần một bot bạn đã cho phép. Bảng chỉ cung cấp những gì hoạt động trên máy tính của bạn, nên không có xem trực tiếp, terminal, điểm khôi phục hay chế độ ngủ. Khi ngoại tuyến, bảng nhắc bạn mở Casama trên máy tính đó và bật cài đặt.

Để dừng hẳn, chạm **Ngừng dùng máy tính này và hủy ghép nối** ở cuối màn hình.

::: tip
Ứng dụng cần đang chạy và trực tuyến để bot truy cập được máy tính của bạn. Máy tính của bạn không bao giờ ngủ như máy tính trong sandbox. Khi máy ngoại tuyến, bot ở chế độ **Tự động** tiếp tục với máy tính của mình, còn bot ở chế độ **Chỉ máy tính của tôi** nhận một lỗi rõ ràng.
:::

## Khả năng

Mỗi khả năng đều tắt cho đến khi bạn chấp thuận.

| Khả năng | Bot làm được gì |
| --- | --- |
| **Chạy lệnh (trong thư mục chia sẻ)** | Chạy lệnh shell. Thư mục làm việc phải nằm trong một thư mục chia sẻ. |
| **Đọc và sửa tệp trong thư mục chia sẻ** | Đọc, ghi và tìm kiếm tệp, chỉ bên trong thư mục chia sẻ. |
| **Dùng trình duyệt (riêng biệt với trình duyệt của bạn)** | Điều khiển một phiên trình duyệt riêng trên máy tính của bạn. Nó không bao giờ đụng đến các phiên trình duyệt khác của bạn. Xem [Duyệt web](#browsing). |
| **Dùng ứng dụng máy tính** | Mở và thao tác các ứng dụng trên màn hình máy tính của bạn. |
| **Công cụ cục bộ (MCP)** | Gọi các máy chủ MCP bạn thêm trên máy tính này. |
| **Tin nhắn (iMessage)** | Chỉ trên Mac. Đọc và gửi iMessage cho ứng dụng chat iMessage đã kết nối. |

Hành động rủi ro cao trên máy tính của bạn, như xóa tệp bên ngoài workspace của bot, sẽ yêu cầu bạn phê duyệt ở mức **Hỏi trước khi làm** và **Hỏi với thao tác rủi ro**. Chúng chạy mà không hỏi khi bot được đặt ở mức **Tự hành động**, khi bạn đã chạm **Luôn cho phép** cho công cụ đó, hoặc khi không gian làm việc bật [toàn quyền truy cập](/guide/autonomy#full-access).

## Duyệt web

Mặc định, bot duyệt web trên máy tính của mình. Chrome của bạn (Casama cho Chrome) không bị thay đổi. Trình duyệt riêng trên máy tính của bạn, tức trình duyệt đứng sau **Dùng trình duyệt**, chỉ được dùng khi:

- bot yêu cầu đích danh, ví dụ với một trang web chặn máy tính của bot, hoặc
- một trang chỉ do máy tính của bạn phục vụ (địa chỉ như `localhost:3000`, hoặc trong mạng gia đình của bạn) và bot đã từng làm việc trên máy tính của bạn trong chat đó, ví dụ sau khi khởi động một dev server ở đó.

Với **Chỉ máy tính của tôi**, mọi hoạt động duyệt web diễn ra trong trình duyệt riêng đó trên máy tính của bạn.

## Thư mục chia sẻ

Bot chỉ truy cập được các thư mục bạn chia sẻ. Đường dẫn tệp và thư mục làm việc được kiểm tra theo các thư mục đó, có phân giải liên kết tượng trưng, nên một liên kết không thể đưa bot ra ngoài thư mục chia sẻ. Gỡ một thư mục bằng dấu **x** bên cạnh.

## Lớp phủ và nút Dừng

Trong lúc bot thao tác trên máy tính của bạn, một thanh luôn nằm trên các cửa sổ: "{bot} is working on this computer: {action}". Chạm **Dừng** để hủy ngay lượt chạy của bot đó. Chỉ chat của chính bạn mới đến được máy tính của bạn: chat của đồng đội với cùng bot đó thì không bao giờ. Biểu tượng khay hệ thống (Windows và Linux) liệt kê mọi bot đang làm việc, kèm **Dừng**, **Cho phép** và **Từ chối** (xem [Windows và Linux: khay hệ thống](/guide/notch#windows-and-linux-the-tray)). Trên Mac, notch và thanh menu hiển thị thay thế: xem [Bot trong notch và thanh menu](/guide/notch).

## Máy chủ MCP cục bộ

Bot có thể dùng các máy chủ MCP chạy trên máy của bạn, như công cụ cho một ứng dụng thiết kế hoặc một coding agent, mà không phải công khai chúng ra internet. Token và giá trị môi trường ở lại trên máy tính của bạn.

1. Bật **Công cụ cục bộ (MCP)** trong **Những việc bot được làm**.
2. Trong **Công cụ cục bộ (MCP)**, chạm **Thêm máy chủ MCP cục bộ**.
3. Nhập **Tên**, rồi chọn cách truy cập máy chủ:
   - **Một câu lệnh**: **Câu lệnh** khởi động máy chủ, ví dụ `npx -y @example/mcp-server`. Bạn có thể chọn **Thư mục làm việc (tùy chọn)** bên trong một thư mục chia sẻ và thêm giá trị **Môi trường**, mỗi dòng một `KEY=value`.
   - **Một địa chỉ**: một **Địa chỉ** như `http://127.0.0.1:3845/mcp`, rồi chọn cách đăng nhập (xem bên dưới).
4. Chạm **Thêm máy chủ MCP cục bộ**.

### Đăng nhập vào một địa chỉ

Trong **Đăng nhập**, chọn thứ máy chủ yêu cầu:

- **Không**: không cần gì.
- **Token**: dán token. Token được gửi dưới dạng `Authorization: Bearer <token>`.
- **Tiêu đề (Header)**: tên và giá trị header, như `X-API-Key`.
- **Trình duyệt**: Casama mở trình duyệt để bạn đăng nhập và chấp thuận, giống cách T3 Code và nhiều máy chủ lưu trữ sẵn hoạt động. Casama tự làm mới phiên đăng nhập. Nếu phiên hết hạn, dòng đó sẽ hiện **Cần đăng nhập** và bot thử dùng máy chủ sẽ hiển thị một thẻ trong chat. Chạm **Đăng nhập** trên dòng đó, hoặc trên thẻ trên máy tính này.

Token, giá trị header và phiên đăng nhập ở lại trong kho lưu trữ bảo mật của ứng dụng trên máy tính này. Không gian làm việc của bạn chỉ biết máy chủ dùng loại đăng nhập nào.

### Địa chỉ trong mạng của bạn

Địa chỉ trên máy tính này (`127.0.0.1`, `localhost`, `::1`) dùng được ngay. Bạn cũng có thể thêm một máy chủ ở nơi khác trong mạng, như `http://192.168.1.20:8080/mcp`, hoặc một địa chỉ `https` ở bất cứ đâu. Biểu mẫu sẽ cảnh báo bạn trước: những bot được dùng máy tính này khi đó có thể truy cập máy chủ đó qua máy này. `http` thường chỉ được chấp nhận với địa chỉ mạng cục bộ.

Máy chủ chỉ hỗ trợ giao thức truyền HTTP+SSE cũ (thường có địa chỉ kết thúc bằng `/sse`) cũng hoạt động.

### Thêm từ ứng dụng khác

Chạm biểu tượng tải xuống (**Thêm từ ứng dụng khác**) bên cạnh **Thêm** để tìm các máy chủ bạn đã thiết lập trong T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex hoặc Windsurf. Chọn những máy chủ muốn thêm. Nếu cài đặt đó chỉ tham chiếu tới một giá trị, như `${GITHUB_TOKEN}`, và giá trị đó chưa được đặt, hãy nhập vào. Máy chủ trên internet không được chọn sẵn: chúng thường phù hợp hơn khi làm kết nối của không gian làm việc. T3 Code được thêm với đăng nhập qua trình duyệt, và nếu địa chỉ của nó thay đổi, Casama sẽ cập nhật theo.

### Câu hỏi từ máy chủ

Một số máy chủ hỏi bạn điều gì đó giữa chừng tác vụ, ví dụ triển khai lên môi trường nào. Câu hỏi hiện thành một thẻ trong chat với biểu mẫu của máy chủ. Chạm **Gửi** để gửi câu trả lời hoặc **Từ chối**. Lệnh gọi của bot chờ tối đa 10 phút; sau đó, hoặc nếu lượt chạy dừng, câu hỏi sẽ đóng. Chỉ người bắt đầu chat hoặc quản trị viên không gian làm việc mới trả lời được. Câu trả lời của bạn được gửi tới máy chủ và không được lưu lại. Tính năng này cũng hoạt động với kết nối MCP được lưu trữ sẵn.

Cách hoạt động:

- Máy chủ chạy bằng câu lệnh khởi động vào lần đầu bot dùng nó và dừng sau 10 phút không hoạt động.
- Máy chủ mới được gắn với những bot mà máy tính này cho phép. Chỉ bạn mới gắn được chúng cho bot khác.
- Chúng hoạt động như nhau bất kể bot được đặt làm việc trên máy tính nào.
- Không gian làm việc của bạn thấy được câu lệnh. Giá trị môi trường được giữ trong kho lưu trữ bảo mật của ứng dụng và không bao giờ rời khỏi máy của bạn.
- Mặc định, một lệnh gọi có thể chạy tới 30 phút và tiếp tục chạy chừng nào máy chủ còn báo tiến độ. Tiến độ hiện trong dòng thời gian của bot, và hủy lượt chạy sẽ hủy lệnh gọi.
- Nếu máy tính của bạn ngoại tuyến, bot nhận một lỗi rõ ràng và máy chủ vẫn được kết nối cho lần sau.
- Bot có thể dùng máy chủ MCP cục bộ từ mọi thiết bị, kể cả điện thoại và web, miễn là máy tính này đang trực tuyến. Chỉ có thể thêm máy chủ trong ứng dụng máy tính.

Về máy chủ MCP được lưu trữ sẵn và việc kết nối ứng dụng AI với Casama, xem [MCP](/guide/mcp).

## Coding agent

Mục **Coding agent** liệt kê các coding agent mà ứng dụng tìm thấy trên máy tính này: Claude Code (`claude`), Codex (`codex`), agent dòng lệnh của Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) và mọi agent khác trong danh sách của Casama. Danh sách này lấy từ máy chủ, nên agent mới xuất hiện mà không cần cập nhật ứng dụng. Bot có thể giao tác vụ lập trình cho chúng, và chúng chạy với thông tin đăng nhập của chính bạn trong các thư mục chia sẻ.

Coding agent chạy dưới dạng câu lệnh, nên cần bật **Chạy lệnh**. Nếu đang tắt, hãy chạm **Bật** trong mục này. Agent có nút **Cho phép** bên cạnh là agent chưa từng chạy trên máy tính này: chạm một lần là bot có thể giao tác vụ cho nó.

**Thêm tùy chỉnh** thêm một agent mà Casama không liệt kê: tên, câu lệnh có `{task}`, cách đọc câu trả lời và giới hạn thời gian, cùng nút **Kiểm tra** yêu cầu agent trả lời "pong". Agent của riêng bạn có nhãn **Của bạn**, chỉ chạy trên máy tính này và chỉ cho bạn, và không ai khác trong không gian làm việc xem hay thay đổi được. Xem [Coding agent](/guide/coding-agents).

## Ngữ cảnh máy tính trong Hỏi nhanh

Nhấn Cmd+Shift+K trên macOS hoặc Ctrl+Shift+K trên Windows và Linux để mở **Hỏi nhanh** từ bất cứ đâu. Ngay trước khi cửa sổ Casama hiện lên, ứng dụng đọc thứ bạn đang xem:

- ứng dụng và tiêu đề cửa sổ ở phía trước,
- đoạn văn bản bạn đã chọn (**Văn bản đã chọn**),
- tiêu đề và địa chỉ của thẻ trình duyệt hiện tại.

Mỗi phần hiện thành một chip mà bạn có thể tắt trước khi gửi. Các phần bạn giữ lại được thêm vào sau tin nhắn của bạn. Chạm **Thêm ảnh chụp màn hình** để kèm ảnh màn hình; cửa sổ Casama tạm tránh sang một bên trong lúc chụp, và ảnh được tải lên máy tính của bot như một tệp đính kèm trong chat.

Ngữ cảnh chỉ được đọc khi bạn nhấn phím tắt và chỉ dùng một lần. Thiếu công cụ hoặc quyền thì ngữ cảnh ít hơn, chứ không gây lỗi.

| Nền tảng | Đọc từ đâu |
| --- | --- |
| macOS | System Events cho ứng dụng và cửa sổ, vùng chọn qua Trợ năng (Accessibility), và Chrome, Arc, Brave, Edge, Vivaldi, Opera hoặc Safari cho thẻ trình duyệt |
| Windows | Cửa sổ đang ở phía trước, và UI Automation cho vùng chọn |
| Linux | `xdotool` và vùng chọn chính (primary selection) |

Trên macOS, vùng chọn và tiêu đề cửa sổ cần quyền Trợ năng, thẻ trình duyệt cần quyền điều khiển trình duyệt (Tự động hóa), và ảnh chụp màn hình cần quyền Ghi màn hình.

## Bật quyền

Khi bot cần một quyền bạn chưa bật, như Trợ năng hoặc Ghi màn hình trên Mac, bot hiện một thẻ trong chat với một nút cho từng quyền. Chạm một nút và Casama hiện hộp thoại của hệ thống, hoặc mở đúng trang trong Cài đặt hệ thống có công tắc đó. Bạn luôn tự bật công tắc; không gì có thể bật quyền thay bạn. Mỗi dòng chuyển sang Bật ngay khi máy tính nhận thấy thay đổi. Ghi màn hình có hiệu lực sau khi Casama khởi động lại, nên dòng của nó có nút Khởi động lại. Khi mọi thứ đã bật, Tiếp tục sẽ báo bot làm tiếp.

Thẻ hoạt động từ mọi thiết bị của bạn: chạm trên điện thoại và trang sẽ mở trên Mac. Để sau khiến bot đó không hỏi lại cùng quyền trên máy tính đó trong một ngày. Bạn có thể xem và thay đổi mọi quyền của thiết bị đang dùng trong Cài đặt → Quyền.

## Tìm tệp trên máy tính của bạn

Khi bot làm việc trên máy tính của bạn, bot có thể tìm tệp, chỉ bên trong các thư mục chia sẻ. Bot dùng Spotlight trên macOS, chỉ mục Windows Search trên Windows, và `locate` (hoặc `find`) trên Linux. Kết quả được lọc lại theo thư mục chia sẻ trên máy chủ trước khi bot thấy.

## Thư mục được theo dõi và hoạt động

Hai tính năng liên quan nằm trong **Cài đặt → Nâng cao → Kết nối thiết bị**:

- **Thư mục được theo dõi**: một tệp mới trong thư mục bạn chọn có thể khởi động một quy trình, như "sắp xếp các PDF mới trong Downloads". Ứng dụng chờ đến khi tệp ngừng lớn thêm và bỏ qua các tệp tải dở và tệp ẩn. Chỉ tên thư mục và tên tệp được chia sẻ. Xem [Quy trình](/guide/routines#device-triggers).
- **Hoạt động máy tính** (mặc định tắt): bản tóm tắt hằng giờ về những ứng dụng bạn đã dùng và trong bao lâu, để tổng kết cuối ngày và theo dõi thời gian. Không bao giờ bao gồm vùng chọn, ảnh chụp màn hình hay phím bấm. Xem [Thiết bị](/guide/devices).

## iMessage

iMessage không có API cho bot, nên chính Mac của bạn đảm nhận việc này.

1. Trên Mac, trong **Cài đặt → Nâng cao → Dùng máy tính này cho bot**, bật **Tin nhắn (iMessage)**.
2. Cấp cho Casama quyền Truy cập toàn bộ ổ đĩa trong Cài đặt hệ thống của macOS, để Casama đọc được lịch sử Tin nhắn của bạn.
3. Kết nối ứng dụng chat iMessage trên bot. Xem [Ứng dụng chat](/guide/chat-apps).

Casama kiểm tra tin nhắn mới mỗi phút qua Mac của bạn và gửi trả lời bằng AppleScript. Lần kiểm tra đầu tiên chỉ ghi lại điểm bắt đầu, nên tin nhắn cũ không bao giờ được trả lời. Chỉ chủ sở hữu Mac mới kết nối được, và chỉ cho bot được phép trên Mac đó.

## Giới hạn

- Máy tính của bạn không có xem trực tiếp, terminal, điểm khôi phục hay chế độ ngủ. Những tính năng đó cần một máy tính trong sandbox.
- iMessage chỉ hỗ trợ văn bản (không có tệp đính kèm hay hình ảnh), và chưa hỗ trợ chat nhóm.
- Coding agent và máy chủ MCP cục bộ cần ứng dụng máy tính đang chạy và trực tuyến. Với **Chỉ máy tính của bot**, coding agent trên máy tính của bạn cũng không được dùng.
- Trên Mac, tính năng này cần ứng dụng từ [casama.ai/download](https://casama.ai/download). Phiên bản Mac App Store chạy trong sandbox của Apple, vốn không cho chạy lệnh hay mở trình duyệt bên ngoài ứng dụng, nên không thể cho bot mượn Mac của bạn. Xem [nên tải ứng dụng Mac nào](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Chưa có: thẻ trình duyệt trên Windows trong ngữ cảnh Hỏi nhanh, cùng Lịch và Lời nhắc của macOS.

## Liên quan

- [Máy tính](/guide/computers)
- [Coding agent](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Ứng dụng chat](/guide/chat-apps)
- [Thiết bị](/guide/devices)
