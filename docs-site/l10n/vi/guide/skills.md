# Kỹ năng

Kỹ năng là một bộ hướng dẫn mà bot nạp khi tác vụ cần đến, như văn phong báo cáo của bạn hay các bước dọn dẹp bảng tính. Kỹ năng giúp hướng dẫn thường trực của bot ngắn gọn: bot luôn biết mình có những kỹ năng nào, và chỉ đọc toàn văn khi cần.

## Kỹ năng hoạt động thế nào

Mỗi lượt chạy, bot thấy tên và mô tả một dòng của từng kỹ năng đang bật mà bot được dùng. Khi tác vụ khớp với một mô tả, bot nạp toàn bộ hướng dẫn của kỹ năng đó. Cuộc chat hiện điều này là **Đã tải kỹ năng …**. Mọi tệp đi kèm kỹ năng được sao chép vào `~/skills/<name>/` trên máy tính của bot, để script của nó chạy được ở đó.

Kỹ năng thuộc về cả không gian làm việc, để mọi bot đều dùng được, hoặc thuộc về một bot.

Bạn cũng có thể buộc bot dùng một kỹ năng: gõ `/` trong ô tin nhắn và chọn kỹ năng đó. Xem [Chat với bot](/guide/chat).

## Định dạng kỹ năng

Casama dùng cấu trúc mở Agent Skills, nên kỹ năng viết cho các ứng dụng khác đọc cấu trúc này cũng dùng được ở đây. Kỹ năng là một thư mục có tệp `SKILL.md` và, tùy chọn, các tệp khác:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` bắt đầu bằng front matter, rồi đến hướng dẫn viết bằng Markdown:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Trường hoặc quy tắc | Yêu cầu |
| --- | --- |
| `name` | Chữ thường, chữ số, `-` và `_`, bắt đầu bằng chữ cái hoặc chữ số, tối đa 63 ký tự. |
| `description` | Một dòng. Bot đọc dòng này để quyết định khi nào áp dụng kỹ năng, nên hãy nói rõ khi nào dùng. |
| Tệp bổ sung | Tối đa 60 tệp, mỗi tệp 1 MB và tổng cộng 5 MB. |
| Script | Chỉ chạy trên máy tính của bot, không bao giờ trên máy chủ. |

## Tạo kỹ năng

1. Vào **Cài đặt** → **Kỹ năng** và chọn **Kỹ năng mới**.
2. Điền **Tên (chữ thường, dấu gạch ngang)**, **Mô tả một dòng** và **Hướng dẫn (Markdown)**.
3. Chọn **Lưu**.

Kỹ năng tạo ở đây thuộc về cả không gian làm việc. Dùng công tắc cạnh kỹ năng để tắt kỹ năng cho mọi bot mà không cần xóa. Để thay đổi hoặc gỡ kỹ năng, chọn kỹ năng, rồi **Lưu** hoặc **Xóa kỹ năng**.

Bạn cũng có thể dạy bot một kỹ năng bằng cách làm tác vụ một lần trong khi bot quan sát. Xem [Dạy bằng cách làm mẫu](/guide/teach).

## Cài đặt từ danh mục

Casama đi kèm một danh mục kỹ năng có sẵn thuộc bảy nhóm: Công việc (ghi chú cuộc họp, chuẩn bị họp, báo cáo tuần, soạn email, phân loại Hộp thư đến, bản ghi nhớ quyết định, bản tin hằng ngày, đặc tả tính năng, PDF, Word và PowerPoint), Viết (soát lỗi, viết lại theo giọng văn, bài đăng mạng xã hội, dàn ý bài viết), Nghiên cứu (bản tóm tắt nghiên cứu, so sánh, kiểm chứng thông tin, tóm tắt tài liệu, rà soát lại các nhận định, bản tóm tắt cạnh tranh), Dữ liệu (dọn dẹp CSV kèm script dọn dẹp, công thức bảng tính, biểu đồ, Excel, bảng điều khiển HTML), Tiền bạc (rà soát ngân sách, kiểm tra hóa đơn), Lập trình (review mã, báo cáo lỗi, SQL, kiểm tra ứng dụng web, gỡ lỗi có hệ thống) và Cuộc sống (chuyến đi, bữa ăn, quà tặng, tập luyện, dạy một chủ đề).

Danh mục lấy từ [Kho mẫu mở](https://gallery.casama.ai/#skill), nên kỹ năng mới và được cải tiến đến mà không cần cập nhật ứng dụng, và bất kỳ ai cũng có thể đề xuất kỹ năng qua pull request. Khi không truy cập được Kho mẫu, bản sao đi kèm Casama sẽ được hiển thị.

1. Vào **Cài đặt** → **Kỹ năng** và chọn **Danh mục kỹ năng**. Danh mục mở thành một trang riêng.
2. Tìm kiếm, hoặc lọc theo nhóm. Chọn một kỹ năng để đọc toàn bộ hướng dẫn.
3. Chọn **Cài đặt**, rồi chọn **Toàn không gian làm việc** hoặc một bot. Khi chưa có bot nào, kỹ năng được cài ngay cho toàn không gian làm việc. Kỹ năng đã cài hiện dấu tích.

Chủ sở hữu và quản trị viên không gian làm việc có thể cài cho toàn không gian làm việc. Người quản lý bot có thể cài cho bot đó.

## Nhập từ GitHub

1. Vào **Cài đặt** → **Kỹ năng** và chọn **Nhập từ GitHub**.
2. Dán liên kết đến thư mục có chứa `SKILL.md`, rồi chọn **Xem trước**.
3. Xem lại `SKILL.md` và mọi tệp trong thư mục. Tệp nhị phân được đánh dấu riêng.
4. Trong **Cài đặt cho**, chọn **Toàn không gian làm việc** hoặc một bot, rồi chọn **Cài đặt**.

Casama cài đúng commit bạn đã xem trước, nên thay đổi được đẩy lên sau khi bạn xem lại không bao giờ lọt vào được. Kỹ năng được gắn nhãn theo kho mã của nó.

Kho mã riêng tư cần bí mật không gian làm việc tên `GITHUB_TOKEN` được phép cho `api.github.com`. Xem [Ứng dụng và kết nối](/guide/connections).

### Cập nhật kỹ năng từ GitHub

1. Trong **Cài đặt** → **Kỹ năng**, chọn **Kiểm tra cập nhật** trên kỹ năng.
2. Nếu có commit mới hơn, xem lại từng dòng thay đổi của `SKILL.md` và các tệp **Đã thêm**, **Đã đổi** và **Đã gỡ**.
3. Chọn **Cập nhật**. Nếu không, bạn sẽ thấy **Đã ở bản mới nhất.**

## Kỹ năng do bot viết

Bot có thể tự lưu kỹ năng cho mình, ví dụ sau khi bạn hướng dẫn bot làm một tác vụ, và cải thiện các kỹ năng đã lưu. Kỹ năng do bot lưu thuộc về bot đó và hiện **Được bot lưu**.

- Bot chỉ thay đổi được kỹ năng của chính mình. Kỹ năng của không gian làm việc do quản trị viên thay đổi.
- Lưu hoặc thay đổi kỹ năng là hành động rủi ro trung bình. Khi cần bạn phê duyệt (xem [Mức tự chủ và phê duyệt](/guide/autonomy)), thẻ phê duyệt hiện toàn bộ `SKILL.md` với kỹ năng mới, hoặc bản so sánh từng dòng với thay đổi.

## Ý tưởng kỹ năng từ chính công việc của bot

Bot cũng học từ cách các lượt chạy diễn ra và gợi ý kỹ năng để bạn phê duyệt.

- **Kỹ năng mới.** Khi bot làm thành công một tác vụ dùng ít nhất hai công cụ mà không có kỹ năng, và trước đó đã làm thành công các tác vụ tương tự ít nhất hai lần, bot viết một kỹ năng từ tối đa bốn lượt chạy đó: tên, mô tả, các bước và các công cụ đã dùng. Mỗi ý tưởng chỉ được gợi ý một lần.
- **Kỹ năng tốt hơn.** Khi một lượt chạy dùng kỹ năng bị thất bại, bạn sửa bot trong tin nhắn tiếp theo ("không…", "thật ra…", "sai rồi"), hoặc bạn bày tỏ cảm xúc với câu trả lời bằng 👎, 😢 hay một emoji không vui khác, bot sẽ viết lại kỹ năng và cho biết đã thay đổi gì. 👍 hoặc ❤️ trên câu trả lời nghĩa là nó hiệu quả, nên một câu "không" sau đó không được coi là sửa câu trả lời đó.

Để xem lại các ý tưởng:

1. Bạn nhận thông báo. Chạm **Cần bạn** ở đầu **Chat**. Ý tưởng hiện dưới dạng thẻ, ví dụ "Anna gợi ý một kỹ năng: weekly-report" hoặc "Anna gợi ý cải thiện weekly-report".
2. Đọc các bước, các công cụ mà bot **Dùng**, hoặc thay đổi từng dòng.
3. Chọn **Lưu kỹ năng** hoặc **Áp dụng thay đổi**, hoặc **Bỏ qua**.

Ý tưởng chờ chủ sở hữu của bot. Để áp dụng mà không cần hỏi, hãy thêm quy tắc hành động cho phép `skills.create` hoặc `skills.update` của bot. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

Kỹ năng từ plugin không bao giờ bị thay đổi theo cách này.

## Xem hiệu quả của kỹ năng

Trong **Cài đặt** → **Kỹ năng**, chọn **Hiệu quả hoạt động** trên một kỹ năng để xem số lần được dùng, tần suất thành công, số lần thất bại, số lần bị sửa, vấn đề gần nhất, và **Các phiên bản trước**. Mọi thay đổi với kỹ năng, dù do người hay bot thực hiện, đều giữ lại văn bản cũ.

## Kỹ năng dưới dạng tệp

Mọi kỹ năng (và quy trình) đều có thể xuất thành tệp Markdown, sửa ở bất cứ đâu rồi nhập lại, hoặc đồng bộ với một kho GitHub. Xem [Tệp không gian làm việc](/develop/workspace-files).

## Giới hạn

- Ý tưởng kỹ năng xuất hiện trong **Cần bạn** và dưới dạng thông báo, không phải thẻ trong chat.
- Việc học chỉ tính các lượt chạy từ khi tính năng có trên máy chủ của bạn; lịch sử cũ hơn không được tính.
- Lượt chạy trong cuộc chat nhóm không tạo ra ý tưởng kỹ năng.
- Không có embedding (khóa API OpenAI, hoặc khóa OpenRouter chung của máy chủ), các lượt chạy tương tự chỉ được so khớp theo từ ngữ chung.
- Kỹ năng từ plugin được quản lý cùng plugin. Xem [Plugin](/develop/plugins).

## Liên quan

- [Chat với bot](/guide/chat)
- [Dạy bằng cách làm mẫu](/guide/teach)
- [Tệp không gian làm việc](/develop/workspace-files)
- [Plugin](/develop/plugins)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
