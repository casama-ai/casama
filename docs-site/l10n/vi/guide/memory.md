# Trí nhớ và kiến thức

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Bot ghi nhớ những điều quan trọng về bạn và công việc của bạn, để bạn không phải nhắc lại: điều bạn nói với bot trong cuộc chat này, bot có thể nhớ lại ở cuộc chat sau. Kiến thức thì khác: đó là tài liệu bạn đưa cho bot, như tệp, trang web hay kho GitHub, mà bot tìm kiếm và trích dẫn khi liên quan.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Trí nhớ | Kiến thức |
| --- | --- | --- |
| Chứa gì | Ghi chú ngắn: thông tin, sở thích, tóm tắt công việc đã làm | Tài liệu của bạn, chia thành các đoạn |
| Đến từ đâu | Bot tự ghi trong lúc bạn chat | Bạn thêm nguồn; Casama đọc chúng |
| Bot dùng thế nào | Các ghi chú liên quan nhất có trong mọi lượt chạy | Bot tìm kiếm khi câu hỏi cần đến, và trích dẫn nguồn |
| Quản lý ở đâu | **Trí nhớ** | **Hồ sơ bot** → **Kiến thức** |

## Bot ghi nhớ những gì

Mỗi bot có trí nhớ riêng; các bot không bao giờ đọc trí nhớ của nhau. Mỗi ký ức thuộc một trong các loại sau:

| Loại | Là gì |
| --- | --- |
| **Thông tin** | Điều đúng về bạn, công việc của bạn hoặc những người bạn làm việc cùng. |
| **Sở thích** | Cách bạn muốn mọi việc được làm, như văn phong hoặc định dạng. |
| **Sự kiện** | Tóm tắt một phần trước đó của cuộc trò chuyện dài. |
| **Tóm tắt** | Tóm tắt công việc đã làm. |

Ký ức được ghi theo ba cách:

- **Sau mỗi lượt chạy**, mô hình giá rẻ của bot đọc lượt trao đổi mới nhất và lưu tối đa 10 thông tin và sở thích lâu dài. Chuyện phiếm và yêu cầu một lần được bỏ qua.
- **Khi bạn yêu cầu**, bot tự lưu một ký ức ("nhớ rằng tôi ở America/Chicago"). Lưu ký ức không bao giờ cần bạn phê duyệt, dù mức tự chủ của bot thế nào.
- **Khi cuộc chat dài**, tin nhắn cũ được tóm tắt khi lịch sử chat vượt khoảng 16.000 token (hoặc 70% cửa sổ ngữ cảnh của mô hình, nếu nhỏ hơn), và bản tóm tắt được lưu thành một sự kiện.

Ký ức mới có nội dung gần giống một ký ức có sẵn sẽ cập nhật ký ức đó thay vì thêm bản sao. Không có embedding, chỉ phát hiện được bản trùng hoàn toàn.

### Bot nhớ lại thế nào

Khi bắt đầu mỗi lượt chạy, bot nhận 8 ký ức liên quan nhất đến tin nhắn của bạn, cộng với mọi ký ức đã ghim. Casama tìm chúng theo cả ý nghĩa lẫn từ ngữ khớp nhau.

Tìm theo ý nghĩa cần embedding. Embedding dùng khóa API OpenAI của không gian làm việc, nếu không có thì dùng khóa OpenRouter chung của máy chủ (như trên Casama Cloud). Không có cả hai, việc nhớ lại chỉ khớp theo từ ngữ. Đăng nhập bằng gói ChatGPT không cung cấp embedding.

## Xem và sửa trí nhớ

1. Mở cuộc chat với bot, chọn **Thêm** (nút **…**) → **Hồ sơ bot**, rồi **Trí nhớ**.
2. Mỗi ký ức có ghi loại. Gõ vào ô tìm kiếm để lọc danh sách: mọi từ bạn gõ đều phải khớp, theo bất kỳ thứ tự nào.
3. Mở menu của một ký ức để:
   - **Ghim** hoặc **Bỏ ghim**: ký ức đã ghim luôn có trong ngữ cảnh của bot.
   - **Sửa**: đổi nội dung. Bot dùng phiên bản mới vào lần tiếp theo khi liên quan.
   - **Xóa**: ký ức bị xóa vĩnh viễn.

### Tự thêm ký ức

1. Trên màn hình **Trí nhớ**, chọn **Thêm ghi nhớ** (nút **+**).
2. Chọn **Thông tin** hoặc **Sở thích** và viết nội dung, ví dụ "Năm tài chính của chúng tôi bắt đầu từ tháng 4".
3. Chọn **Lưu**.

Ký ức được lưu như mọi ký ức bot tự lưu. Chỉ những người quản lý bot mới thêm được ký ức ở đây. Bạn cũng có thể nói với bot trong chat, hoặc nhập ký ức (xem bên dưới).

Từ CLI:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## Giới thiệu về bạn

Trí nhớ của bot thuộc về một bot. **Giới thiệu về bạn** thuộc về bạn, và mọi bot bạn dùng đều đọc nó, trong mọi không gian làm việc. Mở từ thẻ ở đầu **Cài đặt**.

Ảnh hồ sơ của bạn cũng được đặt ở đây: chạm vào ảnh để **Chụp ảnh**, **Chọn ảnh** hoặc **Gỡ ảnh**. Nếu bạn đăng nhập bằng Google, ảnh Google của bạn được sao chép lần đầu, và **Dùng ảnh Google của tôi** sẽ lấy lại ảnh đó. Ảnh của bạn hiện trên ảnh đại diện và trong danh sách thành viên của không gian làm việc.

| Trường | Bot dùng ở đâu |
| --- | --- |
| **Bot nên gọi bạn là gì?** | Ở mọi nơi. Được điền từ tên đăng nhập của bạn, và hỏi một lần trong cuộc chat chào mừng. |
| **Đại từ nhân xưng** (không bắt buộc) | Ở mọi nơi. |
| **Cách tôi thích được trả lời** | Ở mọi nơi, ví dụ "trả lời ngắn, không emoji". |
| **Về tôi** | Chỉ ở nơi được chia sẻ (xem bên dưới). |
| **Điều bot đã học** | Chỉ ở nơi được chia sẻ (xem bên dưới). |

Khi bot biết được điều gì đó về bạn trong chat (công việc, gia đình, nơi chốn, sở thích), bot lưu vào Giới thiệu về bạn thay vì trí nhớ của riêng bot, vốn những người khác dùng bot đó có thể thấy. Cuộc chat hiện **Đã lưu vào hồ sơ của bạn** kèm **Hoàn tác**. Thông tin về công việc, như dự án, khách hàng và công cụ, vẫn ở trong trí nhớ của bot. Bot không lưu thông tin về sức khỏe, tôn giáo, chính trị, xu hướng tính dục hay khó khăn tiền bạc trừ khi bạn yêu cầu bot ghi nhớ. Để bot ngừng lưu thông tin về bạn, hãy tắt **Học về tôi từ trò chuyện**. Bạn có thể tự thêm, sửa, ghim và xóa thông tin, và **Nhập từ ChatGPT hoặc Claude** điền thông tin từ trí nhớ của trợ lý khác.

**Nơi được chia sẻ:** Về tôi và các thông tin bot đã học chỉ được dùng trong không gian làm việc mà bạn là thành viên duy nhất. Trong không gian làm việc nhóm, chúng bị tắt cho đến khi bạn bật **Dùng thông tin tôi đã chia sẻ trong …** cho không gian làm việc đó, và tự tắt khi có người khác tham gia một không gian làm việc của bạn. Chỉ bạn mới thấy được Giới thiệu về bạn. Mục này có trong bản xuất dữ liệu của bạn và bị xóa cùng tài khoản. Khi bạn thuộc một không gian làm việc có bật mã hóa dữ liệu lưu trữ, Giới thiệu về bạn được mã hóa bằng khóa của riêng bạn.

**Trang web người lớn:** tắt theo mặc định. Bật trong Giới thiệu về bạn, hoặc chọn **Cho phép** khi bot hỏi, và bạn xác nhận mình từ 18 tuổi trở lên. Khi đó bot mở trang web người lớn khi bạn yêu cầu, và liệt kê nội dung dưới dạng văn bản, không có hình ảnh. Tính năng chỉ hoạt động khi bạn yêu cầu từ Casama trên web, ứng dụng máy tính hoặc bản tải Android trực tiếp (không phải ứng dụng trên App Store, Google Play hay Mac App Store), và chỉ trong cuộc chat không ai khác đọc. Dù cài đặt thế nào, tuyệt đối không có nội dung liên quan đến trẻ vị thành niên, nội dung không có sự đồng thuận hay người thật không phải người của công chúng.

## Nhập ký ức từ ChatGPT hoặc Claude

Nếu ChatGPT hoặc Claude đã biết về bạn, hãy mang những điều đó sang.

1. Mở màn hình **Trí nhớ** của bot và chọn nút nhập (**Nhập ký ức từ ChatGPT hoặc Claude**).
2. **Sao chép** câu lệnh vào ChatGPT hoặc Claude, rồi dán câu trả lời vào **Câu trả lời** và chọn **Tiếp theo**.
3. Casama biến câu trả lời thành thông tin và sở thích. Bỏ chọn những gì sai, rồi chọn **Lưu**.

Chỉ những người quản lý bot mới nhập được ký ức. Xem [Mẫu, chia sẻ và nhập](/guide/sharing) để nhập toàn bộ agent.

## Nơi lưu trí nhớ

Mặc định, trí nhớ nằm trong cơ sở dữ liệu Casama của bạn. Chủ sở hữu và quản trị viên không gian làm việc có thể lưu trí nhớ trong Honcho hoặc Supermemory, bằng tài khoản riêng của không gian làm việc. Màn hình trí nhớ, xuất dữ liệu và xóa tài khoản hoạt động như nhau trong cả hai trường hợp.

1. Vào **Cài đặt** → **Cài đặt không gian làm việc** → **Nơi lưu trí nhớ**.
2. Chọn **Supermemory** hoặc **Honcho** và dán **Khóa API**.
3. Không bắt buộc: với Honcho, nhập **Không gian làm việc Honcho** (để trống để dùng không gian làm việc được tạo cho không gian làm việc Casama này). Với Honcho hoặc Supermemory tự lưu trữ, nhập **Địa chỉ máy chủ** của nó.
4. Bật **Sao chép ký ức hiện tại sang** để mang theo ký ức của mọi bot, kể cả ký ức đã ghim.
5. Chọn **Lưu**. Casama kiểm tra kết nối trước khi lưu.

Để quay lại, mở cùng bảng đó và chọn **Dùng lại trí nhớ tích hợp sẵn**. Ký ức đã lưu ở nhà cung cấp vẫn ở đó, và ký ức tích hợp sẵn chưa bao giờ bị xóa.

::: warning Cách Honcho xóa
Honcho không xóa được từng tin nhắn riêng lẻ, nên xóa một ký ức ở đó chỉ ẩn nó đi chứ không xóa hẳn. Xóa tài khoản sẽ xóa toàn bộ phiên Honcho của từng bot.
:::

## Thêm kiến thức

Đưa tài liệu cho bot tìm kiếm, bot sẽ trả lời dựa trên đó và nêu nguồn.

1. Mở **Hồ sơ bot** → **Kiến thức**, rồi **Thêm kiến thức**.
2. Chọn nội dung cần thêm:
   - **Tệp**: chọn **Chọn tệp** và chọn tệp PDF, Word (`.docx`), Markdown, HTML, CSV hoặc văn bản, tối đa 50 tệp mỗi lần.
   - **Trang web**: nhập **Địa chỉ trang web**. Casama đọc tối đa 50 trang trên cùng trang web.
   - **GitHub**: dán **Liên kết GitHub** đến một kho mã. Casama đọc tối đa 300 tệp Markdown, văn bản, HTML và CSV trong đó.
3. Chủ sở hữu và quản trị viên không gian làm việc có thể bật **Chia sẻ với mọi bot trong không gian làm việc**.
4. Chọn **Thêm**.

Nguồn được đọc trong khoảng một phút. Mỗi nguồn hiện **Đang chờ đọc**, **Đang đọc…**, số tài liệu và đoạn, hoặc lý do không đọc được. Dùng **Đồng bộ ngay** để đọc lại một nguồn, hoặc **Xóa** để gỡ nguồn.

PDF được đọc từng trang, và tiêu đề riêng của PDF được dùng nếu có. PDF dạng ảnh quét không có văn bản để đọc, nên sẽ thất bại với thông báo "This PDF has no text to read, probably because it's a scan" thay vì được thêm vào mà không có nội dung. Hãy tải lên phiên bản có văn bản chọn được.

Khi thu thập trang web, Casama tuân theo `robots.txt` của trang và tự xưng là `CasamaBot`. Kho mã riêng tư dùng bí mật `GITHUB_TOKEN` của không gian làm việc (được phép cho `api.github.com`). Xem [Ứng dụng và kết nối](/guide/connections).

### Kiến thức được cập nhật thế nào

- Tệp tải lên được đọc một lần.
- Trang web, kho mã và nguồn từ kết nối được làm mới mỗi 24 giờ. Qua API, bạn có thể chọn bất kỳ khoảng thời gian nào từ 1 đến 168 giờ khi thêm nguồn (`sync_every_hours`).
- Mỗi lần làm mới chỉ tạo lại embedding cho các đoạn đã thay đổi, và nguồn không có thay đổi sẽ không bị ghi lại, nên làm mới thường xuyên một trang web ít thay đổi gần như không tốn gì.
- Nguồn bị lỗi sẽ được thử lại sau 6 giờ. Một tệp không đọc được sẽ được báo lỗi mà không làm dừng các tệp còn lại.

### Bot dùng kiến thức thế nào

Khi câu hỏi cần đến, bot tìm trong nguồn của riêng bot và nguồn chung của không gian làm việc, dùng cùng cách tìm theo ý nghĩa và từ ngữ như với trí nhớ. Kết quả trả về là các đoạn được đánh số kèm tài liệu, vị trí trong tài liệu (một tiêu đề, một trang, hoặc các dòng của tệp CSV) và một liên kết, và bot được yêu cầu trích dẫn chúng. Trong chat, bước tìm kiếm liệt kê các nguồn đã dùng.

Mọi người chat được với một bot đều dùng chung kiến thức của bot đó, vì nguồn thuộc về bot hoặc không gian làm việc, không thuộc về một người. Chỉ người quản lý bot mới thay đổi được nguồn của bot, và chỉ quản trị viên mới thay đổi được nguồn chung.

## Mã hóa

Khi bật mã hóa dữ liệu lưu trữ, ký ức và các đoạn kiến thức được mã hóa trước khi lưu. Khi đó tìm kiếm khớp theo ý nghĩa, không theo từ chính xác trong văn bản đã mã hóa. Xem [Quyền riêng tư và bảo mật](/guide/privacy).

## Giới hạn

- **PDF dạng ảnh quét** không đọc được: chưa hỗ trợ nhận dạng chữ (OCR).
- **Nguồn từ kết nối** (lập chỉ mục những gì một ứng dụng đã kết nối như Notion hay Google Drive trả về) chỉ hoạt động qua API (`POST /v1/knowledge-sources` với `kind: connection`). Thay đổi trong ứng dụng đó được cập nhật ở lần làm mới tiếp theo, không phải ngay lập tức.
- Ứng dụng không đổi được tần suất làm mới của nguồn, và không thể đổi khoảng thời gian sau khi đã thêm nguồn.
- Ứng dụng không đổi được giới hạn số trang của trang web. Qua API, `max_pages` lên tới 200.
- Honcho và Supermemory chỉ phát hiện ký ức trùng hoàn toàn, không phát hiện ký ức gần giống. Không thể chuyển ký ức từ nhà cung cấp về lại trí nhớ tích hợp sẵn.
- Tìm kiếm trong chat hiện nguồn ở bước tìm kiếm, không phải dưới dạng danh sách riêng bên dưới câu trả lời.

## Liên quan

- [Chat với bot](/guide/chat)
- [Mẫu, chia sẻ và nhập](/guide/sharing)
- [Quyền riêng tư và bảo mật](/guide/privacy)
- [Bot và mô hình](/guide/bots)
