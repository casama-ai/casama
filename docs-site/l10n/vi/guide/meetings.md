# Ghi chú cuộc họp

Casama không đưa bot vào cuộc gọi của bạn. Thay vào đó, bot làm việc dựa trên ghi chú mà ứng dụng họp của bạn đã ghi, hoặc từ lịch của bạn, và biến chúng thành bản tóm tắt, các quyết định và việc cần làm mà bạn có thể tìm lại sau.

## Kết nối ứng dụng ghi chú

Kết nối ứng dụng ghi âm hoặc chép lời cuộc họp, rồi giao nó cho bot. Các ứng dụng này lấy từ [Kho mẫu mở](https://gallery.casama.ai/#app) và kết nối chỉ với một cú nhấp:

| Ứng dụng | Bot đọc được gì |
| --- | --- |
| Fireflies | Bản chép lời và tóm tắt cuộc họp |
| Granola | Ghi chú và bản chép lời cuộc họp |
| Circleback | Ghi chú cuộc họp và việc cần làm |
| Otter | Bản chép lời và tóm tắt cuộc họp |
| Fathom | Bản ghi âm, ghi chú và tóm tắt |
| tl;dv | Bản ghi âm và ghi chú |
| MeetGeek | Bản ghi âm và tóm tắt |
| Krisp | Ghi chú và bản chép lời cuộc họp |
| Plaud | Bản ghi âm, bản chép lời và tóm tắt |

1. Mở **Cài đặt** → **Tích hợp**, chọn thẻ **Duyệt** và tìm ứng dụng của bạn.
2. Kết nối và chọn những bot được dùng. Xem [Ứng dụng và kết nối](/guide/connections).

Bạn cũng có thể chỉ cần nhờ bot kết nối trong chat; bot sẽ hiện nút **Kết nối**.

Không có ứng dụng ghi chú, bot vẫn có thể làm việc dựa trên sự kiện trong lịch và ghi chú bạn gửi.

## Lưu ghi chú trong ngày vào mỗi tối

Ý tưởng quy trình **Ghi chú cuộc họp** làm việc này cho bạn vào 18:00 mỗi ngày trong tuần:

- Bot thu thập ghi chú trong ngày từ ứng dụng ghi chú đã kết nối, hoặc nếu không có thì từ sự kiện lịch hôm nay và những gì bạn đã gửi cho bot.
- Với mỗi cuộc họp, bot viết bản tóm tắt ba dòng, các quyết định, và việc cần làm kèm người phụ trách và thời hạn.
- Bot lưu mỗi cuộc họp thành một tệp Markdown trong thư mục nhóm, `shared/meetings/`, và gửi liên kết đến các tệp trong câu trả lời.
- Bot hỏi bạn trước khi gửi bất cứ thứ gì cho bất kỳ ai.

Để thiết lập:

1. Mở cuộc chat với bot, mở menu **Thêm** và chạm **Hồ sơ bot**, rồi **Quy trình**.
2. Chạm **Quy trình mới**, rồi **Ghi chú cuộc họp** trong **Ý tưởng**.
3. Đổi hướng dẫn hoặc thời gian nếu muốn, rồi chạm **Tạo**.

Xem [Quy trình](/guide/routines) để biết cách sửa, tạm dừng và kết thúc quy trình.

## Ngay sau mỗi cuộc họp

Quy trình cuộc họp cũng có thể chạy sau khi mỗi cuộc họp kết thúc một khoảng thời gian nhất định, như "5 phút sau mỗi buổi standup kết thúc", để ghi chú sẵn sàng khi cuộc họp còn mới.

Trong ứng dụng, quy trình **Cuộc họp** tính từ lúc cuộc họp bắt đầu (tối đa **15 phút** sau đó). Để tính từ lúc kết thúc, hãy tạo quy trình qua [API](/develop/api) với `anchor: "end"` trên trình kích hoạt lịch:

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Gửi đến `POST /v1/routines`. `offset_minutes` tính từ lúc kết thúc, nên `5` là năm phút sau khi cuộc họp kết thúc. Các bộ lọc lịch khác hoạt động như trong ứng dụng. Xem [Trình kích hoạt cuộc họp](/guide/routines#meeting-triggers).

## Giới hạn

- Casama không có bot họp tham gia và ghi âm cuộc gọi. Hãy dùng ứng dụng ghi chú cho việc đó.
- Tính từ lúc cuộc họp kết thúc chỉ đặt được qua API; ứng dụng chưa hỗ trợ.
- Kết nối với ứng dụng ghi chú làm theo tài liệu công khai của từng nhà cung cấp và chưa phải tất cả đều đã được thử với tài khoản thật.

## Liên quan

- [Quy trình](/guide/routines)
- [Ứng dụng và kết nối](/guide/connections)
- [Máy tính](/guide/computers)
- [Thư viện](/guide/library)
