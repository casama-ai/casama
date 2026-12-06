# Dạy bằng cách làm mẫu

Thay vì viết hướng dẫn, bạn có thể làm mẫu cho bot cách làm một tác vụ. Tự làm một lần trên máy tính desktop của bot trong khi Casama ghi lại từng bước, và bot biến bản ghi thành một [kỹ năng](/guide/skills) dùng lại được. Bạn cũng có thể lưu các bước thành bản phát lại chạy mà không cần mô hình, nhanh hơn và rẻ hơn cho các tác vụ không thay đổi.

## Trước khi bắt đầu

- Bot cần một [máy tính](/guide/computers) desktop. Trên máy tính không có giao diện, hãy dùng **Chuyển sang Màn hình nền** trước.
- Việc dạy diễn ra trong chế độ xem trực tiếp, và chỉ khi bạn đang điều khiển.

## Dạy một tác vụ

1. Mở máy tính của bot và chạm **Mở chế độ xem trực tiếp**.
2. Chạm **Tiếp quản**.
3. Mở **Thêm** (**⋯**) và chạm **Dạy một tác vụ**. Trên máy tính nhóm, chọn **Bot nào nên học tác vụ này?**
4. Biểu ngữ đỏ **Đang ghi** xuất hiện. Hãy làm tác vụ như bình thường. Biểu ngữ hiện bước cuối cùng đã lưu.
5. Nếu bạn gõ thông tin nhạy cảm không nằm trong ô mật khẩu, hãy chạm **Đánh dấu là bí mật** ngay sau khi gõ, đặt **Tên** như `EMPLOYEE_ID`, và chạm **Lưu**.
6. Chạm **Dừng** khi xong.

Sau đó bot viết bản nháp kỹ năng từ bản ghi của bạn trong một cuộc chat mới tên "Teach: draft a skill", và ứng dụng mở màn hình **Kỹ năng mới** trong lúc bot làm ("Đang viết kỹ năng từ bản ghi của bạn…").

## Xem lại và lưu kỹ năng

Màn hình **Kỹ năng mới** hiện bản nháp của bot:

- **Tên (chữ thường, dấu gạch ngang)** và **Mô tả một dòng**,
- **Hướng dẫn**, gồm phần Đầu vào và phần Kiểm tra thành công,
- **Những gì bạn đã làm mẫu**: các bước đã ghi, với bí mật chỉ hiện tên.

Kiểm tra các bước, đầu vào và kiểm tra thành công, rồi chọn:

| Nút | Tác dụng |
| --- | --- |
| **Lưu** | Thêm kỹ năng cho bot. |
| **Lưu và thử** | Thêm kỹ năng và mở một cuộc chat nhờ bot dùng kỹ năng ngay. |
| **Đồng thời lưu thành bản phát lại** | Lưu bản ghi thành cả bản phát lại (xem bên dưới). |
| **Hủy bỏ** | Xóa bản ghi: mọi bước, ảnh chụp nhanh và ảnh chụp màn hình đã ghi được. |

Nếu bot không viết được bản nháp, màn hình sẽ báo. Bạn vẫn có thể tự viết kỹ năng từ các bước đã ghi, hoặc hủy bỏ.

## Những gì được ghi lại

| Bạn làm | Được ghi thành |
| --- | --- |
| Nhấp | Một bước, tại vị trí đó. |
| Gõ | Một bước, cho đến khi bạn nhấp, nhấn phím đặc biệt hoặc dừng 1,5 giây. |
| Cuộn | Gộp thành một bước, giống như khi gõ. |
| Phím đặc biệt và phím tắt | Một bước riêng, như `Tab` hoặc `Ctrl+c`. |

Sau mỗi bước, Casama ghi lại màn hình trông như thế nào: ảnh chụp nhanh trợ năng của desktop (hoặc trình duyệt của bot), địa chỉ của trình duyệt và một ảnh chụp màn hình. Thứ gì không ghi được sẽ bị bỏ qua.

## Quyền riêng tư và bí mật

Chế độ xem trực tiếp thường giữ mọi thao tác của bạn tách khỏi bot. Dạy là ngoại lệ duy nhất, và Casama thể hiện rõ điều đó:

- Việc ghi chỉ chạy khi bạn đang giữ quyền điều khiển, và mỗi bước đều kiểm tra lại điều này. Nếu bạn mất quyền điều khiển, việc ghi sẽ dừng.
- Biểu ngữ đỏ **Đang ghi** kèm nút **Dừng** luôn hiện trên màn hình.
- Văn bản gõ vào ô mật khẩu không bao giờ được lưu. Bước đó trở thành giá trị giữ chỗ có tên như `{{secret:PASSWORD}}`, và bot hỏi giá trị khi dùng kỹ năng.
- **Đánh dấu là bí mật** xóa văn bản bạn vừa gõ khỏi bản ghi và biến nó thành một đầu vào bí mật có tên. Bạn chỉ đánh dấu bí mật được trước khi chạm **Dừng**, vì **Dừng** sẽ gửi bản ghi cho mô hình.
- Chỉ bạn mới thấy bản ghi của mình. Việc bắt đầu ghi được lưu vào nhật ký kiểm tra của không gian làm việc.
- Mỗi máy tính chỉ ghi một bản tại một thời điểm.

Bot nhận bản ghi dưới dạng văn bản: các bước được nhóm theo địa chỉ trang, mỗi bước kèm phần đầu ảnh chụp nhanh màn hình sau đó. Ảnh chụp màn hình được giữ cho bạn nhưng không gửi cho mô hình.

## Bản phát lại

Bản phát lại là một chuỗi bước trên trình duyệt hoặc desktop đã ghi, được bot chạy nguyên văn mà không gọi mô hình. Cách này nhanh hơn và rẻ hơn so với để bot tự tìm cách làm mỗi lần. Nếu một bước không còn hoạt động, bot tiếp quản từ bước đó và có thể cập nhật bản phát lại.

Mỗi bước có thể mang:

- **Tham số** cho các giá trị thay đổi giữa các lượt chạy, kèm giá trị mặc định.
- **Bí mật** dưới dạng giá trị giữ chỗ `{{secret:NAME}}`, mỗi bí mật chỉ dùng được cho trang web của nó.
- **Mục tiêu** được tìm theo vai trò và nhãn của phần tử thay vì theo vị trí, để bước vẫn hoạt động khi trang tải lại.
- **Kiểm tra**, như "địa chỉ có chứa..." hoặc "màn hình hiện...".

### Lưu bản phát lại

- **Từ bản ghi dạy:** chạm **Đồng thời lưu thành bản phát lại** trên màn hình **Kỹ năng mới**. Lượt nhấp trở thành lượt nhấp tại vị trí đã ghi, văn bản đã gõ trở thành tham số với nội dung bạn gõ làm giá trị mặc định (bí mật vẫn là giá trị giữ chỗ), và mỗi địa chỉ trang trở thành một bước kiểm tra.
- **Từ cuộc chat:** sau khi bot làm một tác vụ trên trình duyệt hoặc desktop, hãy nhờ bot lưu các bước đã làm thành bản phát lại. Bot lưu các bước kèm mục tiêu, kiểm tra và tham số, và từ chối lưu văn bản thuần gõ vào ô mật khẩu.

### Chạy bản phát lại

1. Mở **Hồ sơ bot → Nâng cao → Bản phát lại** của bot.
2. Chạm **Chạy** trên bản phát lại.
3. Kiểm tra các giá trị sẽ được điền, rồi chạy. Cuộc chat của lượt chạy sẽ mở ra.

Bot cũng có thể tự chạy bản phát lại trong cuộc chat. Mỗi bản phát lại hiện số bước, số lần đã chạy và số lượt chạy cần trợ giúp.

### Khi một bước thất bại

Thiếu phần tử, kiểm tra thất bại hoặc lỗi công cụ sẽ dừng bản phát lại ở bước đó. Bot nhận thông tin dừng ở đâu và vì sao, cùng những gì đã làm xong, rồi tiếp tục từ đó với mô hình. Sau đó bot có thể đề nghị cập nhật bản phát lại. Lượt chạy bản phát lại vẫn phải qua quy tắc phê duyệt của bạn như thường lệ.

Để xóa bản phát lại, dùng **Xóa** trong **Hồ sơ bot → Nâng cao → Bản phát lại**.

## Giới hạn

- Việc dạy cần máy tính desktop và chế độ xem trực tiếp.
- Lượt nhấp ghi từ bản ghi dạy là vị trí trên màn hình, không phải phần tử, nên thường là thứ đầu tiên cần bot trợ giúp khi màn hình thay đổi. Bản phát lại bot lưu từ cuộc chat thì dùng phần tử.
- Ảnh chụp màn hình từ bản ghi chưa được gửi cho mô hình.
- Chưa hỗ trợ mục trình quản lý mật khẩu trong bản phát lại.

## Liên quan

- [Kỹ năng](/guide/skills)
- [Máy tính](/guide/computers)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Quy trình](/guide/routines)
