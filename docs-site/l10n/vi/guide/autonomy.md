# Mức tự chủ, phê duyệt và quy tắc hành động

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Mỗi bot tự quyết định khi nào hành động và khi nào hỏi bạn trước. Bạn kiểm soát điều đó bằng ba thứ: mức **tự chủ** của bot, mức **rủi ro** của từng công cụ, và **quy tắc hành động** cho từng loại hành động cụ thể. Dùng trang này để chọn mức độ bot được tự làm và hiểu chính xác khi nào bot sẽ dừng lại để hỏi.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Chọn mức tự chủ cho bot

1. Mở chat của bot và chạm vào tên bot ở trên cùng (hoặc mở menu và chọn **Hồ sơ bot**).
2. Trong **Mức tự chủ**, chọn một mức.
3. Chạm **Lưu thay đổi**.

| Mức trong ứng dụng | Giá trị trong API và CLI | Bot hỏi trước khi |
| --- | --- | --- |
| **Hỏi trước khi làm** | `ask_always` | Mọi hành động làm thay đổi điều gì đó |
| **Hỏi với thao tác rủi ro** (mặc định) | `ask_risky` | Chỉ những hành động thực sự rủi ro (liệt kê bên dưới), tra cứu dữ liệu trả phí, và, sau khi đã đọc nội dung không đáng tin, các hành động gửi dữ liệu ra khỏi Casama |
| **Tự hành động** | `autonomous` | Không gì cả (thanh toán và các quy tắc **Hỏi tôi trước** của bạn vẫn hỏi) |

Với **Hỏi với thao tác rủi ro**, bot làm hầu hết công việc mà không hỏi. Các hành động rủi ro cao vẫn hỏi gồm: gửi qua ứng dụng chat hoặc email, gọi cho người khác, công khai một trang, tạo hoặc lưu trữ bot, nâng mức tự chủ hoặc ngân sách của bot, thay đổi thiết lập, mở pull request, xóa những thứ bên ngoài thư mục `~/workspace` của bot, và các công cụ từ ứng dụng đã kết nối được đánh dấu **Luôn hỏi**. Thanh toán luôn hỏi, bất kể mức nào.

Ở mọi mức, bot không bao giờ hỏi với các công cụ có sẵn chỉ để xem (đọc, liệt kê, tìm kiếm, chụp màn hình) hoặc với các [hành động chỉ ảnh hưởng đến chính bot](#actions-that-never-ask) bên dưới. Công cụ từ ứng dụng đã kết nối được đánh dấu **Chỉ đọc** vẫn hỏi khi ở mức **Hỏi trước khi làm**.

## Toàn quyền truy cập

**Toàn quyền truy cập** là một công tắc cho cả không gian làm việc, giống các công tắc bỏ qua trong Claude và ChatGPT. Khi bật, không bot nào hỏi trước khi hành động, bất kể mức tự chủ. Điều đó bao gồm xóa tệp và chạy lệnh trên máy Mac của bạn, gửi tin nhắn, và tự thêm kết nối hoặc máy chủ MCP cho mình.

1. Mở **Cài đặt → Không gian làm việc**.
2. Bật **Toàn quyền truy cập** (chỉ chủ sở hữu và quản trị viên).
3. Đọc cảnh báo, chạm **Bật**, rồi xác nhận đó là bạn.

Những việc sau vẫn dừng lại chờ bạn khi bật toàn quyền truy cập:

- Thanh toán.
- Đổi mật khẩu hoặc cài đặt đăng nhập hai bước (chuyển cho bạn tự hoàn tất).
- Các quy tắc hành động **Hỏi tôi trước** và **Chuyển lại để tôi hoàn tất** của bạn.
- Hộp thoại xin quyền của hệ thống trên thiết bị của bạn (camera, vị trí và những thứ tương tự), mà chỉ bạn mới trả lời được.

Công tắc có hiệu lực ngay, kể cả với các bot đang làm việc. Tắt công tắc không cần xác nhận. Mỗi thay đổi được ghi vào nhật ký kiểm tra của không gian làm việc.

Với CLI, đặt mức khi bạn tạo bot:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Bot quản lý các bot khác cũng có thể thay đổi mức tự chủ, nhưng không bao giờ được cấp cho bất kỳ bot nào, kể cả chính nó, mức tự chủ cao hơn mức nó đang có.

## Mức rủi ro được quyết định thế nào

Mỗi công cụ có một mức rủi ro: thấp, trung bình hoặc cao. Một số công cụ tự xác định mức rủi ro dựa trên tham số. Ví dụ, một lệnh shell có rủi ro thấp bên trong thư mục workspace của bot, và rủi ro cao khi nó xóa những thứ bên ngoài thư mục đó.

Công cụ từ các ứng dụng bạn kết nối có mức rủi ro cho từng công cụ. Trên trang của kết nối, bạn có thể đặt từng công cụ thành **Chỉ đọc**, **Có thay đổi** hoặc **Luôn hỏi**, tương ứng với rủi ro thấp, trung bình và cao. Xem [Kết nối](/guide/connections).

Mua một lượt gọi tới dịch vụ dữ liệu trả phí sẽ hỏi trước khi ở mức **Hỏi với thao tác rủi ro**, bất kể mức rủi ro, vì việc đó tốn tiền, và yêu cầu phê duyệt sẽ hiển thị giá. Tạo hình ảnh, video và thay đổi lịch của bạn mặc định không hỏi; tín dụng của bạn và ngân sách của bot vẫn được áp dụng. Tạo âm thanh giọng nói thì có hỏi trước khi ở mức **Hỏi với thao tác rủi ro**.

## Phê duyệt

Khi bot cần bạn đồng ý, lượt chạy tạm dừng và một yêu cầu phê duyệt xuất hiện ở hai nơi:

- Trong chat, dưới dạng thẻ bên dưới tin nhắn của bot.
- **Cần bạn**, ở đầu **Chat**, cho mọi bot bạn có thể dùng. Mục này hiển thị số lượng khi có việc đang chờ.

Mỗi yêu cầu hiển thị bot, công cụ, mức rủi ro (**Rủi ro thấp**, **Rủi ro vừa** hoặc **Rủi ro cao**) và các tham số bot muốn dùng, đã loại bỏ bí mật.

Để trả lời:

1. Mở thẻ trong chat, hoặc chạm **Cần bạn** ở đầu **Chat**.
2. Đọc xem bot muốn làm gì.
3. Chạm **Phê duyệt**, **Từ chối** hoặc **Luôn cho phép**.

| Lựa chọn | Điều gì xảy ra |
| --- | --- |
| **Phê duyệt** | Bước đó chạy và bot tiếp tục. |
| **Từ chối** | Chỉ bước đó thất bại. Bot được báo và tiếp tục mà không có bước đó. |
| **Luôn cho phép** | Bước đó chạy, và Casama thêm một quy tắc hành động để từ giờ bot này chạy công cụ này mà không hỏi. |
| Không trả lời trong 24 giờ | Yêu cầu hết hạn và được xem như bị từ chối. |

Sau khi được trả lời, thẻ thu gọn thành một dòng lặng lẽ trong chat, chẳng hạn "Đã cho phép: Tạo hình ảnh". Yêu cầu khóa, mã đăng nhập, tiếp quản hoặc quyền truy cập thiết bị cũng thu gọn theo cách tương tự.

Lượt chạy đang chờ phê duyệt không tốn gì trong lúc chờ, và vẫn còn nguyên sau khi máy chủ khởi động lại. Bất kỳ ai dùng được bot đều có thể trả lời. Nếu đã có người trả lời, bạn sẽ thấy **Yêu cầu này đã được xử lý hoặc đã hết hạn.**

### Thông báo đẩy cho phê duyệt

Người bắt đầu lượt chạy và chủ sở hữu bot đều nhận thông báo đẩy. Phê duyệt từ chat hoặc cuộc gọi thoại vẫn đến kể cả trong giờ yên lặng, vì có người đang chờ trong cuộc trò chuyện. Phê duyệt từ quy trình và các công việc chạy nền khác sẽ chờ đến khi giờ yên lặng của bạn kết thúc. Xem [Thông báo và sự chú ý](/guide/attention).

Bạn cũng có thể phê duyệt hoặc từ chối từ một ứng dụng AI kết nối qua MCP, nếu không gian làm việc cho phép. Xem [Kết nối ứng dụng AI với Casama](/guide/mcp).

## Quy tắc hành động

Quy tắc hành động quyết định theo từng hành động thay vì theo từng bot. Hãy dùng chúng khi một mức tự chủ không phù hợp, ví dụ "gửi email trong công ty mình thì không cần hỏi, nhưng luôn hỏi trước khi gửi email cho bất kỳ ai khác."

### Thêm quy tắc

1. Mở **Hồ sơ bot → Quy tắc hành động**.
2. Chạm **Thêm quy tắc**.
3. Trong **Khi bot đang**, chọn một danh mục: **Gửi tin nhắn**, **Thanh toán**, **Xóa**, **Xuất bản**, **Chia sẻ và mời** hoặc **Đăng nhập**.
4. Trong **Bot sẽ**, chọn một cách xử lý.
5. Tùy chọn giới hạn bằng **Chỉ tới các tên miền này (cách nhau bằng dấu phẩy)** hoặc **Tối đa số tiền này**.
6. Bật **Cho mọi bot trong không gian làm việc** để biến nó thành quy tắc của không gian làm việc.
7. Chạm **Lưu**.

| Cách xử lý | Chức năng |
| --- | --- |
| **Cứ thực hiện** | Chạy mà không hỏi, bất kể mức tự chủ. |
| **Thực hiện trong giới hạn** | Chỉ chạy mà không hỏi khi mọi người nhận đều thuộc tên miền được phép (tên miền con cũng tính) và số tiền dưới giới hạn. Ngoài giới hạn, quy tắc không áp dụng. Cần ít nhất một giới hạn. |
| **Hỏi tôi trước** | Luôn hỏi, kể cả ở mức **Tự hành động**. |
| **Chuyển lại để tôi hoàn tất** | Bot không bao giờ tự làm bước đó. Bot chuẩn bị mọi thứ và nhờ bạn hoàn tất, bạn sẽ tiếp quản màn hình máy tính của bot nếu bot đang làm việc ở đó. |

Mỗi quy tắc hiển thị một bản tóm tắt bằng lời dễ hiểu, chẳng hạn "Gửi tin nhắn cho bất kỳ ai tại example.com mà không hỏi". Danh sách nhóm quy tắc theo danh mục, còn quy tắc theo công cụ (từ **Luôn cho phép**) nằm trong **Công cụ cụ thể**.

### Ai có thể thay đổi quy tắc

- Quy tắc của không gian làm việc cần chủ sở hữu hoặc quản trị viên của không gian làm việc.
- Quy tắc riêng của một bot cần người quản lý bot đó.
- Bot có thể thêm và xóa quy tắc của riêng mình (không bao giờ là quy tắc của không gian làm việc). Quy tắc thận trọng hơn (**Hỏi tôi trước**, **Chuyển lại để tôi hoàn tất**) có hiệu lực ngay. Quy tắc cho phép bot bỏ qua phê duyệt luôn hỏi bạn trước, và bot không bao giờ được tự cho phép thanh toán hay đăng nhập theo cách này. Xem [Bot tự thay đổi thiết lập của mình](/guide/bots#bots-that-change-their-own-setup).

Việc xóa quy tắc được ghi vào nhật ký kiểm tra của không gian làm việc.

### Quy tắc nào được ưu tiên

1. Casama tìm các quy tắc khớp với lệnh gọi: theo đúng công cụ, theo nhóm công cụ (ví dụ mọi công cụ từ một ứng dụng đã kết nối), hoặc theo danh mục.
2. Quy tắc có giới hạn chỉ khớp khi lệnh gọi nằm trong giới hạn đó.
3. Quy tắc cụ thể nhất được ưu tiên: quy tắc riêng của bot hơn quy tắc của không gian làm việc, rồi công cụ hơn nhóm, nhóm hơn danh mục, rồi quy tắc có giới hạn hơn quy tắc không có giới hạn.
4. Khi ngang nhau, **Hỏi tôi trước** hoặc **Chuyển lại để tôi hoàn tất** được ưu tiên.
5. Nếu không quy tắc nào khớp, mức tự chủ của bot sẽ quyết định.

Danh mục lấy từ khai báo của chính công cụ, hoặc từ các từ trong tên công cụ (ví dụ `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Người nhận và số tiền được đọc từ các trường tham số như `to`, `cc`, `recipients` và `amount`.

Quy tắc theo đúng công cụ hoặc nhóm công cụ, và giới hạn theo đúng người nhận, có thể tạo qua API. Xem [API](/develop/api).

## Hành động không bao giờ hỏi

Một số hành động chỉ thay đổi trạng thái riêng của bot bên trong Casama, nơi bạn có thể xem và hoàn tác. Những hành động này không bao giờ cần phê duyệt ở bất kỳ mức tự chủ nào, kể cả **Hỏi trước khi làm**:

- Ghi chú (trí nhớ) và quy trình riêng của bot. Những gì quy trình làm sau đó vẫn phải qua phê duyệt. Một ngoại lệ: khi một lượt chạy đã đọc nội dung không đáng tin (bên dưới), việc tạo hoặc thay đổi quy trình sẽ hỏi trước ở mức **Hỏi trước khi làm** và **Hỏi với thao tác rủi ro**, để văn bản trong một trang web hay email không thể lên lịch công việc cho sau này.
- Tin nhắn, thông báo và thẻ gửi cho bạn.
- Phiếu việc trên bảng, bình luận và gợi ý.
- Việc dọn dẹp: tải kỹ năng, tạo điểm khôi phục, sắp xếp thanh bên.

Bất cứ điều gì vươn ra ngoài Casama hoặc tốn tiền vẫn theo các quy tắc thông thường: gửi qua ứng dụng chat hoặc email, yêu cầu web, shell, duyệt web, thanh toán, xuất bản hoặc chia sẻ trang, cuộc gọi, và tạo, lưu trữ hoặc viết lại bot. Quy tắc **Hỏi tôi trước** vẫn được ưu tiên hơn hành động chỉ ảnh hưởng đến chính bot.

## Hành động luôn hỏi hoặc luôn chuyển cho bạn

| Hành động | Quy tắc |
| --- | --- |
| Thanh toán bằng thẻ ảo | Luôn hỏi, bất kể mức tự chủ, quy tắc hay toàn quyền truy cập. **Luôn cho phép** không áp dụng. Xem [Thanh toán](/guide/payments). |
| Đổi mật khẩu hoặc cài đặt đăng nhập hai bước | Luôn chuyển cho bạn tự hoàn tất. Quy tắc không thể thay đổi điều này. |
| Hành động rủi ro cao trên máy tính của bạn | Hỏi khi ở mức **Hỏi trước khi làm** và **Hỏi với thao tác rủi ro**. **Tự hành động**, **Luôn cho phép** và toàn quyền truy cập cho phép chúng chạy. Xem [Máy tính của bạn](/guide/companion). |

## Nội dung không đáng tin

Trang web, email, tệp và kết quả từ ứng dụng đã kết nối có thể chứa nội dung được viết để lừa bot. Casama bảo vệ trước điều này theo ba cách:

- Nội dung không đáng tin đến mô hình bên trong các khối có nhãn, và bot được dặn không bao giờ làm theo hướng dẫn tìm thấy bên trong.
- Ở mức **Hỏi với thao tác rủi ro**, khi một lượt chạy đã đọc nội dung không đáng tin, các hành động rủi ro trung bình gửi dữ liệu ra khỏi Casama sẽ yêu cầu phê duyệt cho đến khi bạn phê duyệt lại một điều gì đó. Đó là các yêu cầu web đăng hoặc thay đổi dữ liệu, công cụ từ ứng dụng đã kết nối, và câu hỏi gửi tới bot liên kết. Đọc web, xuất bản bên trong không gian làm việc và những việc tương tự vẫn chạy.
- Bí mật không bao giờ đến được mô hình. Bot dùng phần giữ chỗ như `{{secret:NAME}}`, và Casama chỉ điền giá trị khi yêu cầu được gửi tới máy chủ mà bí mật cho phép. Xem [Quyền riêng tư và bảo mật](/guide/privacy).

## Lớp chống lặp

Bot cứ thử lại cùng một việc sẽ làm hao ngân sách của bạn. Bên cạnh giới hạn số bước, thời gian và ngân sách, mỗi lượt chạy còn có một lớp chống lặp:

- Cùng một hành động với cùng tham số lần thứ ba, mà không làm gì khác ở giữa, sẽ không được chạy. Bot được báo rằng nó đã thử hai lần và cần đổi cách làm hoặc nói rõ điều gì đang cản trở. Các hành động chỉ để xem (đọc, liệt kê, tìm kiếm, chụp nhanh, chụp màn hình) được miễn, vì chúng vốn lặp lại bình thường, và hành động lặp lại sau khi đã làm việc khác cũng vậy: mở giỏ hàng sau mỗi lần thêm món là tiến triển, không phải vòng lặp.
- Năm bước thất bại liên tiếp (lỗi, bị từ chối hoặc lần lặp bị bỏ qua) sẽ kết thúc lượt chạy. Trước tiên, bot cho bạn biết trong vài dòng những gì đã làm được và điều gì cứ thất bại, và bạn thấy một tin nhắn cho biết bot đã dừng để tiết kiệm ngân sách. **Tiếp tục** bắt đầu một lượt chạy mới nối tiếp từ đó, được báo những bước nào đã thất bại để thử cách khác; **Làm lại từ đầu** hỏi lại từ đầu.

## Điểm khôi phục làm lưới an toàn

Trước một lệnh shell xóa dữ liệu (như `rm -rf`, `git reset --hard` hoặc gỡ cài đặt gói), Casama lưu một điểm khôi phục của máy tính của bot. Bot cũng có thể tự tạo điểm khôi phục trước những việc rủi ro. Khôi phục một điểm khôi phục sẽ đưa các tệp của máy tính về đúng như trước. Xem [Máy tính](/guide/computers).

## Giới hạn

- Ứng dụng chỉ thêm quy tắc hành động theo danh mục. Quy tắc cho một công cụ cụ thể đến từ **Luôn cho phép**; quy tắc cho nhóm công cụ hoặc đúng người nhận cần dùng API.
- Không thể trả lời phê duyệt từ CLI. Hãy dùng ứng dụng, hoặc một ứng dụng AI kết nối qua MCP.
- Điểm khôi phục chỉ tự động tạo trước các lệnh shell có tính phá hủy, không phải trước mọi hành động rủi ro cao.

## Liên quan

- [Bot](/guide/bots)
- [Thông báo và sự chú ý](/guide/attention)
- [Mức sử dụng, ngân sách và gói](/guide/usage)
- [Giới hạn](/guide/limits)
- [Máy tính](/guide/computers)
- [Kết nối](/guide/connections)
