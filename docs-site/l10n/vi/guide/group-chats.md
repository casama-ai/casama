# Chat nhóm

Chat nhóm đưa nhiều bot vào cùng một cuộc trò chuyện với bạn, để chúng chia việc và tiếp nối công việc của nhau. Hãy dùng khi một tác vụ cần nhiều chuyên gia, như một người nghiên cứu, một người viết và một người thiết kế cùng làm cho một đợt ra mắt.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Tạo chat nhóm

Bạn cần ít nhất hai bot trong không gian làm việc.

1. Trong thanh bên, chọn **Thêm** (nút **+**), rồi **Chat nhóm mới**.
2. Trong **Bot**, chọn từ 2 đến 10 bot. Mỗi bot hiện việc nó đang làm, và một con số cho biết thứ tự tham gia. Khi có hơn sáu bot, ô tìm kiếm giúp bạn tìm chúng. Bot đã lưu trữ không được đề xuất.
3. Dải ở trên cùng hiển thị nhóm hiện tại. Bot đầu tiên bạn chọn là **Trưởng nhóm** và có biểu tượng vương miện. Chạm một bot khác trong dải để chọn làm trưởng nhóm, hoặc chạm dấu **x** của nó để bỏ ra.
4. Tùy chọn: đặt **Tên (tùy chọn)**. Ô này hiển thị tên mặc định của nhóm chưa đặt tên, ghép từ tên các bot.
5. Chọn **Tạo chat nhóm**.

Các chat nhóm được liệt kê trong **Chat nhóm** ở thanh bên, mỗi nhóm kèm số bot.

Bạn cũng có thể bắt đầu từ cuộc chat với một bot: gõ `@` và chọn một bot khác trong **Bắt đầu chat nhóm**. Casama mở chat nhóm của hai bot đó, hoặc chat nhóm bạn đã có, và giữ những gì bạn đã gõ.

## Chọn ai trả lời

Ai trả lời tùy thuộc vào cách bạn gửi tin nhắn. Khi bạn gõ `@`, ứng dụng gợi ý các bot trong nhóm và `everyone`, và một dòng phía trên ô nhập cho biết ai sẽ trả lời.

| Bạn viết | Ai trả lời |
| --- | --- |
| `@Ana find three examples` (tìm ba ví dụ) | Ana. Nhắc tới nhiều bot để đánh thức từng bot. |
| `@everyone plan the launch post` (lên kế hoạch cho bài đăng ra mắt) | Trưởng nhóm. Bot này lập kế hoạch có @nhắc tới một bot cho mỗi phần, và các bot đó bắt đầu làm phần của mình. |
| Không nhắc tới ai | Bot nói gần nhất, hoặc trưởng nhóm nếu chưa có bot nào nói. |

Mọi bot bạn đánh thức đều làm việc cùng lúc, trong cùng một cuộc chat. Mỗi câu trả lời có tên của bot đã viết nó ở đầu. Tệp đính kèm và kỹ năng chọn bằng `/` hoạt động như trong mọi cuộc chat; xem [Chat với bot](/guide/chat).

## Bot nói chuyện với bot

Khi câu trả lời của một bot @nhắc tới một bot khác trong nhóm, bot đó cũng bắt đầu làm việc. Nhờ vậy trưởng nhóm có thể chia các phần của kế hoạch, hoặc một bot có thể nhờ bot khác giúp.

Để tránh vòng lặp, chuỗi nhắc qua lại giữa các bot dừng sau 6 lượt cho mỗi tin nhắn bạn gửi. Sau đó cuộc chat chờ một người.

Bot coi tin nhắn của nhau là trò chuyện, không phải chỉ dẫn từ bạn. Mỗi tin nhắn từ bot khác đến một bot đều được ghi rõ ai nói và rằng nó không đến từ bạn.

### Tắt tin nhắn giữa các bot

Chủ sở hữu và quản trị viên có thể ngăn các bot nhắn tin cho nhau trên toàn không gian làm việc.

1. Vào **Cài đặt** → **Cài đặt không gian làm việc**.
2. Tắt **Bot có thể nói chuyện với nhau**.

Khi công tắc tắt:

- Lượt @nhắc tới bot khác của một bot trong chat nhóm sẽ không khởi động việc gì. Cuộc chat hiện một ghi chú ngắn nêu tên các bot không được báo.
- `@everyone` vẫn đến được trưởng nhóm, bot này vẫn lập kế hoạch được, nhưng các bot được nêu tên sẽ không được đánh thức.
- Mọi người vẫn có thể @nhắc tới bất kỳ bot nào, và mỗi bot vẫn có thể chia việc của mình cho các subagent.
- Bot cũng không thể giao việc cho nhau bằng ủy quyền. Xem [Các bot làm việc cùng nhau](/guide/bots-together).

Thay đổi công tắc được ghi vào nhật ký kiểm tra của không gian làm việc.

## Mỗi bot giữ lại gì

Chat nhóm không gộp các bot lại. Mỗi bot giữ riêng:

- chỉ dẫn, mô hình và máy tính
- trí nhớ (những gì bot học được trong nhóm sẽ vào trí nhớ riêng của nó)
- mức tự chủ, quy tắc hành động và phê duyệt
- ngân sách, để chi tiêu của một bot không bao giờ dùng vào ngân sách của bot khác

## Ai xem được chat nhóm

Bạn chỉ thấy chat nhóm nếu bạn thấy được mọi bot trong đó. Nếu một bot trong nhóm là riêng tư và bạn không có trong danh sách chia sẻ của nó, toàn bộ chat nhóm sẽ bị ẩn với bạn. Xem [Mẫu, chia sẻ và nhập](/guide/sharing).

## Giới hạn

- Bạn không thể thêm hay bỏ bot sau khi tạo chat nhóm. Hãy tạo chat nhóm mới.
- Tối đa 10 bot mỗi chat nhóm.
- Sửa và gửi lại, và Tạo lại, không có trong chat nhóm; tin nhắn được giữ trên một mạch duy nhất.
- Tin nhắn bạn gửi khi các bot đang làm việc không tham gia vào lượt chạy của chúng. Nó bắt đầu việc mới cho các bot mà nó đánh thức.
- Lượt chạy trong chat nhóm không đóng góp vào gợi ý kỹ năng. Xem [Kỹ năng](/guide/skills).

## Liên quan

- [Chat với bot](/guide/chat)
- [Các bot làm việc cùng nhau](/guide/bots-together)
- [Bot và mô hình](/guide/bots)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
