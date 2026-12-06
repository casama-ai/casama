# Dự án và bảng phiếu việc

**Tác vụ** là bảng phiếu việc dùng chung cho người và bot. Giao một phiếu việc cho bot, bot sẽ bắt đầu làm, báo cáo lại trong bình luận và chuyển phiếu việc sang bước tiếp theo. Một **Dự án** gom một khối công việc lớn hơn lại với nhau: cuộc chat, kế hoạch và việc cần làm, tệp, và mọi thứ bot đã tạo cho dự án.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Dùng phiếu việc cho từng phần việc riêng lẻ. Dùng dự án cho công việc cần nhiều tệp hoặc nhiều buổi làm, như một trò chơi, một trang web hay một loạt báo cáo.

## Bảng phiếu việc

Mở **Tác vụ** trong thanh điều hướng chính. Trên máy tính bảng và máy tính, mỗi trạng thái là một cột; trên điện thoại, phiếu việc là một danh sách được nhóm theo trạng thái:

| Cột | Ý nghĩa |
| --- | --- |
| **Cần làm** | Chưa bắt đầu. |
| **Đang làm** | Một người, hoặc một bot, đang làm. |
| **Đang xem xét** | Bot đã xong và cần một người kiểm tra kết quả. |
| **Bị chặn** | Bị kẹt. Lượt chạy thất bại của bot sẽ nằm ở đây kèm bình luận giải thích lý do. |
| **Xong** | Đã xong. |

Lọc bảng theo **Tất cả**, **Của tôi** hoặc **Bot**, theo **Mức ưu tiên**, và theo dự án bằng bộ chọn dự án (**Tất cả dự án** hoặc một dự án). Để đổi trạng thái của phiếu việc, nhấn giữ rồi kéo sang cột khác; trên điện thoại, nhấn giữ rồi chọn nơi chuyển đến.

## Tạo phiếu việc

1. Trong **Tác vụ**, chạm **Phiếu việc mới**.
2. Nhập **Tiêu đề** và **Chi tiết**.
3. Chọn **Mức ưu tiên**: **Khẩn cấp**, **Cao**, **Trung bình**, **Thấp** hoặc **Không ưu tiên**.
4. Trong **Giao cho**, chọn một bot, hoặc để **Chưa giao**.
5. Bật **Cần xem xét** nếu cần một người kiểm tra công việc của bot trước khi tính là xong.
6. Chạm **Phiếu việc mới**.

Bot cũng có thể tạo, cập nhật, bình luận và liệt kê phiếu việc, nên bạn cũng có thể nhờ bot "lên kế hoạch công việc này trên bảng".

## Khi bot làm một phiếu việc

Giao cho bot, khi bạn tạo phiếu việc, giao lại, hoặc khi một bot khác giao, sẽ khởi động một lượt chạy trong luồng riêng của phiếu việc với bot đó:

1. Phiếu việc chuyển sang **Đang làm**.
2. Bot làm việc và báo cáo trong bình luận của phiếu việc.
3. Khi lượt chạy kết thúc, phiếu việc vẫn đang mở sẽ chuyển sang **Đang xem xét** nếu cần xem xét, nếu không thì sang **Xong**. Câu trả lời của bot được thêm vào dưới dạng bình luận.
4. Nếu lượt chạy thất bại, phiếu việc chuyển sang **Bị chặn**, bot bình luận lý do, và chủ của phiếu việc nhận thông báo.

Bình luận trên phiếu việc của bot sẽ đánh thức bot, nên bạn có thể trả lời câu hỏi của bot hoặc yêu cầu thay đổi ngay tại đó. Kéo phiếu việc giữa các cột bằng tay không bao giờ đánh thức bot.

## Bảng chi tiết phiếu việc

Chạm vào phiếu việc để mở. Từ bảng này bạn có thể:

- đổi **Trạng thái**, **Mức ưu tiên** và bot ở mục **Giao cho**,
- tự nhận việc với **Tôi**,
- bật hoặc tắt **Cần xem xét**,
- đọc và thêm **Bình luận**,
- **Mở luồng của bot** để xem toàn bộ cuộc trò chuyện,
- **Xóa phiếu việc**.

## Dự án

Dự án chỉ cần một tên và một bot. Dự án gồm:

| Phần | Xem ở đâu |
| --- | --- |
| **Cuộc trò chuyện dự án** | Một chủ đề với bot. Những gì bot tạo ở đó thuộc về dự án. |
| **Được tạo trong dự án này** | Trang web, trò chơi, hình ảnh, video, tài liệu và tệp bot đã tạo cho dự án. Chúng cũng có trong [Thư viện](/guide/library). |
| **Kế hoạch** | Ghi chú của bot về những gì đã xong và việc tiếp theo. |
| **Việc cần làm** | Các phiếu việc trên bảng thuộc về dự án. |
| **Tệp** | Một thư mục trên máy tính của bot cho các tệp làm việc như mã nguồn. |

Bạn có thể làm dự án theo hai cách:

- **Cùng nhau, trong cuộc chat của dự án.** Mọi dự án mới đều bắt đầu như vậy. Không có gì xảy ra nếu bạn không yêu cầu.
- **Tự bot làm.** Bot soạn kế hoạch để bạn phê duyệt, rồi làm theo từng phiên cho đến khi đạt mục tiêu. Xem [Để bot tự làm việc này](#let-the-bot-work-on-it-by-itself).

### Bắt đầu dự án

Có ba cách:

- **Từ một chủ đề.** Trong một chủ đề, mở menu **…** của cuộc chat và chạm **Chuyển thành dự án**. Chủ đề trở thành cuộc chat của dự án, và những gì bot đã tạo ở đó được xếp vào dự án. Chủ đề Chung không thể thành dự án.
- **Từ danh sách.** Trong **Tác vụ**, mở bộ chọn dự án và chạm **Quản lý dự án**, rồi **Dự án mới**. Nhập **Tên**, chọn **Bot trưởng** và chạm **Tạo dự án**. Dự án có một chủ đề mới làm cuộc chat.
- **Nhờ bot.** Yêu cầu bot tạo ("bắt đầu một dự án cho việc này"), hoặc để bot tự bắt đầu khi công việc rõ ràng cần nhiều tệp. Trong một chủ đề, chủ đề đó trở thành cuộc chat của dự án. Trong Chung, chỉ những gì bot tạo trong câu trả lời đó được xếp vào dự án.

Để đặt **Ảnh bìa** vẽ tay cho dự án, chọn một ảnh trong **Dự án mới** hoặc trong **Ảnh bìa** trên màn hình dự án (**Không** để gỡ). Ảnh bìa hiện trong danh sách dự án, trên thẻ Thư viện của dự án và ở đầu màn hình dự án.

### Tìm dự án

- **Thư viện** có hàng **Dự án** ở đầu, mỗi dự án một thẻ. Chạm vào thẻ để mở dự án, hoặc **Xem tất cả** để xem danh sách.
- Chủ đề là cuộc chat của dự án sẽ hiện chip **Dự án** ở đầu, và **Mở dự án** trong menu **…**.
- Mục trong Thư viện hiện dự án mà nó thuộc về. Chạm vào để mở dự án.

Dự án không phải là thư mục: những gì thuộc về dự án vẫn hiện trong lưới chính của Thư viện. Để chỉ xem đồ của một dự án, mở dự án và chạm **Xem tất cả** cạnh **Được tạo trong dự án này**.

### Chuyển nội dung vào hoặc ra khỏi dự án

Nội dung tự được xếp: mọi thứ bot tạo trong cuộc chat của dự án, hoặc khi đang làm dự án, đều thuộc về dự án đó. Để đổi bằng tay, mở nội dung trong **Thư viện**, mở menu **…** và chạm **Chuyển vào dự án**. Chọn một dự án, hoặc **Không thuộc dự án nào** để đưa ra.

### Tệp và mã nguồn

Bot giữ các tệp làm việc của dự án trong một thư mục trên máy tính của bot. **Tệp** trên màn hình dự án mở thư mục đó. Thư mục trống cho đến khi bot lưu gì đó vào.

Mã nguồn và các tệp làm việc khác ở lại trên máy tính. Chúng vào Thư viện khi bot gửi liên kết đến một tệp trong câu trả lời, hoặc lưu thư mục thành một tệp zip có nhãn **Nguồn** (hãy nhờ bot nếu bot chưa làm). Lưu lại lần nữa sẽ tạo phiên bản mới của cùng mục đó. Thư viện do máy chủ lưu giữ, nên bản sao đó vẫn còn khi máy tính được đặt lại. Xem [Tệp từ máy tính của bot](/guide/library#files-from-the-bot-s-computer).

### Hoàn thành dự án

Với dự án bạn làm cùng bot, chạm **Đánh dấu đã xong**. Chạm **Mở lại** để tiếp tục.

### Để bot tự làm việc này

Bật công tắc **Để Anna tự làm việc này** (có tên bot của bạn) trên màn hình dự án, hoặc trong bảng **Dự án mới**. Công tắc yêu cầu:

1. **Mục tiêu**,
2. **Hoàn thành khi**: cách bạn biết dự án đã xong (không bắt buộc),
3. **Ngân sách** bằng đô la (không bắt buộc).

Chạm **Bắt đầu lập kế hoạch**. Bot soạn kế hoạch trong cuộc chat dự án: các cột mốc kèm phiếu việc, ai nên làm từng việc, cột mốc nào cần bạn phê duyệt, và một bản kế hoạch viết. Bạn nhận thông báo khi kế hoạch sẵn sàng. Trước khi bạn phê duyệt, nhờ bot lập kế hoạch lại sẽ thay các phiếu việc đã đề xuất. Không có gì bắt đầu trước khi bạn phê duyệt.

Tắt công tắc để quay lại làm cùng nhau. Không có gì tự bắt đầu thêm; phiên đang chạy sẽ làm cho xong. Bật lại sau đó sẽ tiếp tục theo kế hoạch bạn đã phê duyệt.

### Phê duyệt và theo dõi

Màn hình dự án hiện:

- trạng thái (**Đang lập kế hoạch**, **Đang hoạt động**, **Đã tạm dừng**, **Bị chặn**, **Xong** hoặc **Đã hủy**) và, nếu có, lý do,
- **Phê duyệt kế hoạch**, khi có kế hoạch đang chờ bạn,
- **Tạm dừng** hoặc **Tiếp tục**,
- **Được tạo trong dự án này**,
- **Mục tiêu**, và chi tiêu so với **Ngân sách**,
- **Cột mốc**, với số phiếu việc đã xong trên tổng số và **Phê duyệt hoàn thành** ở nơi có cột mốc đang chờ bạn,
- **Kế hoạch**, **Phiếu việc** và **Dòng thời gian** của mọi lượt chạy,
- **Tệp**,
- **Cuộc trò chuyện dự án**, mở cuộc trò chuyện với bot trưởng.

Chạm **Phê duyệt kế hoạch** để dự án bắt đầu hoạt động.

### Dự án tự chạy thế nào

Khi kế hoạch đã được phê duyệt, mỗi phút Casama kiểm tra mọi dự án đang hoạt động ở chế độ tự làm. Khi dự án chưa có gì đang chạy, Casama làm việc tiếp theo:

1. **Tạm dừng** nếu dự án đã chạm ngân sách hoặc quá hạn chót. Bạn nhận một ghi chú trong cuộc chat dự án và một thông báo.
2. **Đóng các cột mốc đã xong.** Cột mốc cần phê duyệt sẽ chờ bạn chạm **Phê duyệt hoàn thành**.
3. **Bắt đầu một phiên** cho tối đa 10 phiếu việc sẵn sàng trong cột mốc hiện tại, ưu tiên cao nhất trước. Trong một phiên, bot trưởng làm các phiếu việc hoặc giao cho bot khác, cập nhật trạng thái và cập nhật kế hoạch.
4. **Tổng kết.** Khi mọi phiếu việc đã xong, một phiên cuối kiểm tra tiêu chí hoàn thành và đánh dấu dự án **Xong**. Nếu chưa đạt tiêu chí, dự án chuyển sang **Bị chặn** để bạn quyết định.

Bot trưởng cũng có thể tạm dừng dự án và hỏi bạn; bạn nhận thông báo và dự án hiện **Bị chặn** cho đến khi bạn trả lời trong cuộc chat dự án và chạm **Tiếp tục**.

Các phiên là lượt chạy bình thường, nên áp dụng giới hạn bước và thời gian như thường lệ. Mọi lượt chạy của dự án đều được tính vào chi tiêu của dự án: các phiên, lượt chạy phiếu việc, việc bot giao cho bot khác, và tin nhắn của chính bạn trong cuộc chat dự án. Tiến độ được lưu trong cơ sở dữ liệu, nên dự án tiếp tục từ chỗ đã dừng sau khi máy chủ khởi động lại.

## Ai làm được gì

- Dự án tạo từ danh sách được mọi người trong không gian làm việc nhìn thấy.
- Dự án hình thành từ cuộc chat của riêng bạn (tạo từ một chủ đề, hoặc do bot bắt đầu ở đó) được bạn và những người mở được cuộc chat đó nhìn thấy.
- Phiếu việc nằm trên bảng dùng chung, nên mọi người trong không gian làm việc đều thấy việc cần làm của dự án.
- Chủ của dự án, quản trị viên không gian làm việc và những người quản lý bot trưởng có thể phê duyệt kế hoạch, phê duyệt hoàn thành cột mốc, tạm dừng, tiếp tục, kết thúc dự án và bật hoặc tắt chế độ tự làm.

## Giới hạn

- Ứng dụng chưa đặt được hạn chót, đổi tên hay hủy dự án. Cả ba đều có qua [API](/develop/api) (`PATCH /v1/projects/{id}`), API này cũng thay đổi được ngân sách và kế hoạch.
- Mỗi dự án có một bot trưởng, và cuộc chat của dự án là với bot đó.
- Nhãn và hạn chót của phiếu việc có trong API nhưng không hiện trên bảng.

## Liên quan

- [Thư viện](/guide/library)
- [Quy trình](/guide/routines)
- [Bot làm việc cùng nhau](/guide/bots-together)
- [Mức sử dụng và ngân sách](/guide/usage)
- [Chat nhóm](/guide/group-chats)
- [API](/develop/api)
