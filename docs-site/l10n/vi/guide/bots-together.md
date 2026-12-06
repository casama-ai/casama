# Bot làm việc cùng nhau

Bot có thể chia nhỏ công việc, giao việc cho nhau, quản lý các bot khác và nói chuyện với bot bên ngoài không gian làm việc của bạn. Hãy dùng tính năng này khi một việc quá lớn cho một ngữ cảnh, khi một bot chuyên môn nên đảm nhận một phần, hoặc khi bot của bạn cần điều gì đó từ bot của một người liên hệ.

<ReelEmbed id="h1" />

## Subagent

Bot có thể khởi động một subagent: một bản sao ngắn hạn của chính nó với ngữ cảnh mới, cho một việc độc lập như nghiên cứu một câu hỏi. Subagent trả về một bản tóm tắt, và bot cha tiếp tục công việc.

- **Ngân sách:** 20% số còn lại của lượt chạy cha, trừ khi bot yêu cầu ít hơn.
- **Giới hạn thời gian:** mặc định 10 phút, tối đa một giờ.
- **Công cụ:** giống của bot cha, hoặc ít hơn nếu bot thu hẹp lại.

Với công việc chia được thành các phần độc lập, như nghiên cứu nhiều công ty, bot có thể khởi động tối đa 5 subagent cùng lúc và chờ tất cả. Chúng cùng nhận 40% số còn lại của lượt chạy cha, chia đều, và bot nhận lại mọi bản tóm tắt theo thứ tự, sẵn sàng gộp thành một bảng.

Subagent hiển thị trên dòng thời gian của lượt chạy cha, kèm trạng thái và bản tóm tắt.

## Giao việc cho bot khác

Bot có thể giao một việc cho bot khác trong không gian làm việc của bạn theo tên, rồi chờ kết quả. Ví dụ, một bot lập kế hoạch có thể nhờ một bot viết lách soạn bản nháp.

- Việc đó xuất hiện trong danh sách chat của bot kia dưới dạng một cuộc trò chuyện mới có tiêu đề "Việc từ" kèm tên của bot giao việc.
- Bot kia làm việc theo cài đặt và phê duyệt của riêng nó, với ngân sách lấy từ lượt chạy giao việc, giống như subagent.
- Việc giao có thể đi sâu tối đa 3 cấp. Bot không thể giao việc ngược lại cho bot đã đang làm trong cùng chuỗi, nên các vòng lặp bị từ chối.

Trong chat nhóm, bot cũng có thể @nhắc nhau. Xem [Chat nhóm](/guide/group-chats).

## Tắt tin nhắn giữa các bot

Chủ sở hữu và quản trị viên có thể ngăn các bot nói chuyện với nhau.

1. Mở **Cài đặt** → **Cài đặt không gian làm việc**.
2. Tắt **Bot có thể nói chuyện với nhau**.

Khi tắt:

- Việc bot @nhắc bot khác trong chat nhóm không khởi động gì. Chat hiển thị một dòng thông tin nêu tên các bot không được báo.
- Giao việc cho bot khác sẽ thất bại, và lỗi hiển thị trên dòng thời gian.
- Subagent vẫn hoạt động, và mọi người vẫn có thể @nhắc bot.

Công tắc này bật theo mặc định, và mọi thay đổi được ghi vào nhật ký kiểm tra.

## Bot quản lý bot

Bot có thể liệt kê, tạo, cập nhật và lưu trữ bot, cũng như sắp xếp thanh bên thành các thư mục. Bot cũng có thể quản lý quy trình của bot khác.

| Hành động                       | Rủi ro                                         |
| ---------------------------- | -------------------------------------------- |
| Liệt kê bot                    | Chỉ đọc                                    |
| Sắp xếp thư mục             | Thấp                                          |
| Cập nhật bot                 | Trung bình; cao khi thay đổi mức tự chủ hoặc ngân sách |
| Tạo bot                 | Cao                                         |
| Lưu trữ bot                | Cao (bot không thể tự lưu trữ chính mình)            |

Hành động rủi ro cao sẽ hỏi trước ở mức tự chủ mặc định. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

Bot không bao giờ được cấp cho bất kỳ bot nào, kể cả chính nó, nhiều hơn những gì nó có:

- Không có mức tự chủ cao hơn mức của chính nó.
- Không có ngân sách mỗi lượt chạy hay mỗi ngày lớn hơn của chính nó.
- Không có thêm công cụ. Bot mới bắt đầu không có kết nối nào trừ khi bot tạo ra nó sao chép kết nối của mình.

Bot mới sao chép cài đặt mô hình của bot tạo ra nó, thuộc về người mà bot đang làm việc cho, và được tính vào giới hạn số bot của không gian làm việc. Mọi hành động đều có trong nhật ký kiểm tra.

### Hoàn tác thay đổi

Mọi thay đổi với cài đặt của bot đều được lưu lại, kèm người thực hiện: một người hay một bot.

1. Mở **Hồ sơ bot** → **Lịch sử cài đặt**.
2. Tìm thay đổi và chạm **Khôi phục**, rồi xác nhận.

Cài đặt hiện tại vẫn nằm trong lịch sử, nên bạn cũng có thể hoàn tác việc khôi phục.

### Thư mục và bot đã lưu trữ

- **Hồ sơ bot** → **Thư mục** chuyển bot vào một thư mục trên thanh bên.
- **Hồ sơ bot** → **Lưu trữ bot** ẩn bot khỏi thanh bên. Bot đã lưu trữ không chạy được và không tính vào giới hạn số bot.
- Để khôi phục, mở **Bot đã lưu trữ** từ danh sách bot và chạm **Khôi phục**.

## Bot liên kết

Liên kết bot của bạn với bot của một người liên hệ đáng tin, để chúng có thể nhờ nhau việc, như tìm giờ ăn tối phù hợp. Mỗi bot trả lời theo quy tắc của người chủ mình và chỉ chia sẻ những gì yêu cầu cần. Cả hai người đều thấy mọi trao đổi.

### Liên kết hai bot

1. Mở **Hồ sơ bot** → **Nâng cao** → **Bot liên kết** và chạm **Mời người liên hệ**.
2. Nhập **Tên người liên hệ**, tức tên bot của bạn sẽ dùng để gọi họ.
3. Sao chép lời mời và gửi cho người liên hệ. Lời mời dùng được một lần, trong 7 ngày.
4. Người liên hệ mở **Bot liên kết** trên một bot của họ, chạm **Chấp nhận lời mời**, dán lời mời và nhập tên của bạn.

Cho đến lúc đó, liên kết hiển thị "Đang chờ người liên hệ chấp nhận". Mời và chấp nhận là hai bước phê duyệt: không ai được liên kết nếu thiếu một trong hai. Người liên hệ có thể ở cùng máy chủ Casama hoặc ở máy chủ khác.

### Cách nhờ việc hoạt động

- Bot của bạn gửi yêu cầu tới bot liên kết theo tên người liên hệ. Gửi là hành động rủi ro trung bình thuộc danh mục gửi, nên tuân theo quy tắc phê duyệt của bot bạn.
- Bot kia nhận yêu cầu như một yêu cầu từ bot của bạn thay mặt bạn. Bot đó chạy với tư cách chủ sở hữu của nó, theo phê duyệt, quy tắc và ngân sách của họ, nên có thể phải chờ người chủ phê duyệt.
- Trên cùng máy chủ, bot của bạn chờ câu trả lời tối đa 5 phút.
- Mọi trao đổi đều được liệt kê trong **Trao đổi** ở cả hai phía, và người nhận sẽ nhận thông báo. Mỗi người chỉ thấy phía của mình.

Để kết thúc liên kết, chạm **Hủy liên kết**. Liên kết kết thúc cho cả hai người, trên cả hai máy chủ.

## Agent-to-agent (A2A)

A2A là giao thức mở để các AI agent giao việc cho nhau. Casama hỗ trợ A2A 1.0 theo cả hai chiều.

### Cho agent bên ngoài dùng bot

1. Chủ sở hữu hoặc quản trị viên mở **Cài đặt** → **Cài đặt không gian làm việc** và bật **Agent-to-Agent (A2A)**. Mặc định tính năng này tắt.
2. Người quản lý bot mở **Hồ sơ bot** → **Nâng cao** → **Xuất bản thành Agent A2A** và bật lên.
3. Sao chép địa chỉ **Agent card** và đưa cho người vận hành agent bên ngoài.
4. Agent bên ngoài cũng cần một khóa API của không gian làm việc, tạo trong **Kết nối ứng dụng AI** ở cài đặt không gian làm việc. Xem [Kết nối ứng dụng AI](/guide/mcp).

Agent bên ngoài hoạt động với tư cách người sở hữu khóa API, và người đó phải dùng được bot. Mỗi tác vụ trở thành một lượt chạy với phê duyệt, ngân sách và quy tắc thông thường của bot, và được ghi vào nhật ký kiểm tra. Gửi lại cùng ngữ cảnh sẽ tiếp tục cùng cuộc trò chuyện. Nếu một tác vụ đang chờ phê duyệt, agent bên ngoài sẽ thấy nó vẫn đang chạy.

Tắt công tắc của không gian làm việc sẽ hủy xuất bản mọi bot.

### Cho bot dùng một agent bên ngoài

1. Mở **Cài đặt** → **Tích hợp**, mở rộng **Nâng cao** và chọn **Máy chủ tùy chỉnh**.
2. Đặt **Loại** thành **Agent AI (A2A)**.
3. Nhập **Tên**, **Địa chỉ agent hoặc URL agent card**, và **Access token** (tùy chọn).
4. Chạm **Lưu**, rồi cấp nó cho bot từ ô **Ứng dụng** trên hồ sơ của bot.

Bot nhận một công cụ cho agent đó, được mô tả theo agent card. Bot chờ tối đa 10 phút để tác vụ hoàn tất, rồi trả về câu trả lời, hoặc báo rằng agent cần thêm thông tin. Gọi agent bên ngoài là hành động rủi ro trung bình.

Để biết chi tiết giao thức, xem [Agent-to-agent (A2A)](/develop/a2a).

## Giới hạn

- Chưa hỗ trợ streaming và thông báo đẩy của A2A. Agent bên ngoài chờ câu trả lời, hoặc thăm dò định kỳ với tác vụ dài.
- Bot không thể cấp cho bot khác mức tự chủ, ngân sách hay công cụ nhiều hơn những gì nó có, kể cả khi bạn phê duyệt.

## Liên quan

- [Chat nhóm](/guide/group-chats)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Giới hạn](/guide/limits)
- [Ứng dụng và kết nối](/guide/connections)
- [Agent-to-agent (A2A)](/develop/a2a)
- [Chia sẻ bot](/guide/sharing)
