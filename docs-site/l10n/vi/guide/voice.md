# Giọng nói và cuộc gọi

Nói chuyện với bot thay vì gõ. Đọc chính tả tin nhắn, nghe câu trả lời được đọc to, gọi trực tiếp cho bot, và để bot đổ chuông điện thoại của bạn khi có việc cần bạn. Bot cũng có thể tạo âm thanh giọng nói cho bạn, như lời thuyết minh.

Trên Casama Cloud, giọng nói chạy trên khóa riêng của Casama và được trả bằng [tín dụng](/guide/usage#credits) của bạn, nên không cần thêm khóa và không cần chọn nhà cung cấp giọng nói. Nếu bạn hết tín dụng, tính năng đọc chính tả sẽ dùng nhận dạng giọng nói của thiết bị. Phần còn lại của mục này dành cho máy chủ tự lưu trữ, nơi giọng nói chạy trên khóa nhà cung cấp riêng của không gian làm việc (hoặc khóa mà quản trị viên máy chủ thiết lập cho mọi người).

## Bạn cần những khóa nào

Thêm khóa trong **Cài đặt** → **Khóa mô hình** → **Thêm khóa**.

| Tính năng                      | Cần                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Đọc chính tả                    | Khóa OpenRouter, hoặc khóa dùng chung của máy chủ                                      |
| Đọc to                   | Khóa OpenRouter, hoặc khóa dùng chung của máy chủ                                      |
| Âm thanh lời nói do bot tạo ra     | Khóa OpenRouter, hoặc khóa dùng chung của máy chủ                                      |
| Cuộc gọi trực tiếp                   | Một khóa Google AI (Gemini), chỉ dùng cho cuộc gọi. Có sẵn trên Casama Cloud và trên các máy chủ mà quản trị viên đã đặt khóa dùng chung cho toàn máy chủ |
| Bot gọi đến điện thoại của bạn         | Một khóa Google AI cho cuộc gọi, cùng với thông báo đẩy đã được thiết lập trên máy chủ cho iOS và Android |
| Từ đánh thức                    | Không cần khóa: chạy ngay trên thiết bị của bạn                                                     |

Mỗi phút, giây hoặc ký tự giọng nói đều được ghi lại trong [Mức sử dụng](/guide/usage). Khi dùng khóa của riêng bạn, nhà cung cấp sẽ tính phí vào tài khoản của bạn.

## Đọc chính tả tin nhắn

1. Trong một cuộc chat, chạm **Đọc chính tả** trong ô tin nhắn. Lần đầu tiên, hãy cho phép truy cập micrô.
2. Nói xong, chạm **Dừng và chép lời**.
3. Văn bản sẽ xuất hiện trong ô tin nhắn. Sửa lại nếu muốn, rồi gửi.

Tính năng đọc chính tả dùng Whisper Large V3 Turbo trên OpenRouter: khóa OpenRouter của không gian làm việc, hoặc khóa dùng chung của máy chủ khi không gian làm việc không có khóa.

Nếu dịch vụ đọc chính tả lỗi hoặc không khả dụng, ứng dụng sẽ chuyển sang tính năng nhận dạng giọng nói của chính thiết bị, nếu thiết bị có.

## Nghe đọc to câu trả lời

Mở các thao tác của một tin nhắn từ bot và chọn **Đọc to**. Tính năng này dùng Gemini 3.8 Flash-Lite TTS trên OpenRouter, với khóa OpenRouter của không gian làm việc hoặc khóa dùng chung của máy chủ. Âm thanh được lưu theo từng tin nhắn và giọng đọc, nên phát lại sẽ không gọi lại nhà cung cấp.

## Chọn giọng cho bot

Đọc to và cuộc gọi luôn dùng giọng Gemini, còn đọc chính tả luôn dùng Whisper, nên bạn không cần chọn dịch vụ.

1. Mở **Hồ sơ bot** → **Giọng nói**.
2. Nếu muốn, nhập **Voice id**: một trong các giọng có sẵn của Gemini, chẳng hạn Kore hoặc Puck. Để trống thì dùng Kore.
3. Chạm **Lưu**.

## Bot tạo âm thanh lời nói

Hãy nhờ bot làm phần dẫn chuyện, lồng tiếng, đoạn mở đầu podcast hoặc một tin nhắn được đọc bằng giọng nói, và bot có thể tự tạo âm thanh.

- Bot chuyển tối đa 4.000 ký tự thành giọng nói cho mỗi đoạn, bằng một giọng Gemini như Kore, Puck hoặc Charon. Với nội dung dài hơn, bot tạo nhiều đoạn rồi ghép lại trên máy tính của nó.
- Âm thanh phát ngay bên dưới câu trả lời của bot. Âm thanh được lưu trên máy tính của bot nếu bot có máy tính, và được giữ trong [Thư viện](/guide/library).
- Với mức tự chủ mặc định, bot sẽ hỏi bạn trước khi tạo âm thanh.
- Tính năng này dùng cùng dịch vụ giọng nói với đọc to (Gemini 3.8 Flash-Lite TTS trên OpenRouter) và được tính theo cùng cách trong [Mức sử dụng](/guide/usage). Trên Casama Cloud, chi phí được trả bằng tín dụng.

Chưa hỗ trợ nhạc và hiệu ứng âm thanh.

## Gọi trực tiếp cho bot

Cuộc gọi trực tiếp và cuộc gọi điện thoại dùng **Gemini Live**, với khóa Google AI của không gian làm việc, hoặc khóa Google của máy chủ khi không gian làm việc không có khóa. Giọng của bot là một trong các giọng có sẵn của Gemini (mặc định là Kore).

1. Trong một cuộc chat, chạm **Bắt đầu cuộc gọi thoại** (biểu tượng điện thoại ở thanh tiêu đề).
2. Bot nhấc máy và nói trước, giống như ai đó trả lời điện thoại: bot chào, gọi tên bạn nếu biết, và hỏi có thể giúp gì. Sau đó bạn cứ nói. Dùng **Tắt tiếng** và **Cúp máy** như trong một cuộc gọi điện thoại.

Trên Casama Cloud, cuộc gọi đã bao gồm và được trả bằng tín dụng; không gian làm việc đã hết tín dụng sẽ thấy màn hình nâng cấp gói. Trên máy chủ tự lưu trữ không có khóa cho cuộc gọi trực tiếp, màn hình cuộc gọi sẽ báo điều đó, kèm **Lấy khóa miễn phí từ Google** (Google AI Studio) và **Thêm khóa Google AI** (mở **Khóa mô hình** với Google đã được chọn). Chỉ chủ sở hữu và quản trị viên mới có thể thêm khóa.

### Giữ cuộc gọi khi bạn dùng ứng dụng

Cuộc gọi vẫn tiếp tục khi bạn rời màn hình cuộc gọi. Quay lại, chuyển tab, mở cuộc chat khác hay chạm vào một liên kết, cuộc gọi vẫn diễn ra.

- **Trên điện thoại**, cuộc gọi thu nhỏ thành một bong bóng có gương mặt của bot, nổi trên mọi màn hình. Vòng tròn quanh bong bóng nhấp nháy theo giọng bot, và đồng hồ cuộc gọi nằm ngay bên dưới.
  - Kéo bong bóng đến bất cứ đâu. Nó sẽ bám vào cạnh gần nhất và nhớ cạnh đó.
  - Chạm vào để quay lại cuộc gọi.
  - Nhấn giữ để có **Tắt tiếng** và **Kết thúc cuộc gọi**.
  - Biểu tượng micrô gạch chéo nghĩa là bạn đang tắt tiếng. Chấm màu hổ phách nghĩa là bot cần bạn đồng ý điều gì đó.
- **Trên cửa sổ rộng** (Mac, web và máy tính bảng nằm ngang có thanh bên), cuộc gọi thay vào đó được neo ở cuối thanh bên: bot, đồng hồ, **Tắt tiếng** và **Kết thúc cuộc gọi**. Nhấp vào để mở cuộc gọi.
- Màn hình cuộc gọi có nút **Thu nhỏ** ở thanh tiêu đề, có tác dụng giống như quay lại.
- Cuộc chat chứa cuộc gọi hiện một thanh ở trên cùng: "Đang gọi với Ava, chạm để quay lại".
- Khi màn hình cuộc gọi đang mở trên điện thoại, màn hình luôn sáng.

Mỗi lúc bạn chỉ có thể ở trong một cuộc gọi. Gọi cho bot thứ hai sẽ hỏi **Kết thúc cuộc gọi với Ava và gọi Max?**: **Kết thúc và gọi** lưu cuộc gọi đầu và bắt đầu cuộc gọi thứ hai. Gọi lại cùng một bot thì chỉ mở cuộc gọi của bot đó. Nếu một bot gọi đến khi bạn đang trong cuộc gọi, trả lời sẽ kết thúc cuộc gọi hiện tại trước; trên máy tính, nút trả lời của biểu ngữ ghi **Kết thúc và trả lời**.

### Khi bot làm việc trong lúc gọi

Nhờ bot làm việc gì lớn hơn trong cuộc gọi ("đặt lịch nha sĩ", "tìm chuyến bay ngày thứ Sáu") và bot sẽ bắt đầu việc đó như một tác vụ trong cuộc chat, đồng thời vẫn tiếp tục nói chuyện với bạn.

- Một thẻ **Đang xử lý** và một dải bên dưới tên bot ("Đang làm: tìm chuyến bay · 0:42") hiển thị trong lúc tác vụ chạy. Chạm vào dải đó để theo dõi.
- Cuộc gọi không tự cúp vì im lặng khi có tác vụ đang chạy hoặc đang chờ bạn.
- Khi tác vụ xong, thất bại hoặc cần bạn, bot sẽ báo cho bạn, đợi đến khi không ai nói. Nếu cần bạn đồng ý, **Cho phép** và **Để sau** nằm ngay trên thẻ của tác vụ.
- **Xem bot làm việc:** khi tác vụ dùng máy tính của bot, một hình nhỏ trực tiếp của màn hình máy tính hiện lên trong cuộc gọi (bên cạnh cuộc gọi trên cửa sổ rộng). Chạm vào để xem màn hình ở kích thước đầy đủ và tiếp quản; cuộc gọi tiếp tục trong bong bóng, và chạm vào bong bóng sẽ đưa bạn quay lại. Hình nhỏ cập nhật mỗi giây một lần; video chỉ bắt đầu khi bạn mở ở kích thước đầy đủ.
- Nói **"dừng lại"** để dừng những gì bot đã bắt đầu trong cuộc gọi này, hoặc **"cho tôi xem"** để xem màn hình của bot.
- Sau khi bạn cúp máy, thẻ của cuộc gọi liệt kê những gì đã được bắt đầu trong cuộc gọi, mỗi mục có liên kết đến việc bot đã làm.

### Sau cuộc gọi

Cuộc gọi hiện trong cuộc chat dưới dạng một thẻ thay vì một bong bóng cho mỗi câu:

- **Nội dung chính:** bản tóm tắt dài một đến ba câu, do bot viết vài giây sau khi bạn cúp máy. Cuộc gọi dưới 30 giây không có tóm tắt.
- **Bước tiếp theo:** những việc đã được nói là sẽ làm tiếp. **Làm ngay** giao một việc cho bot như một yêu cầu chat bình thường; dấu ✕ sẽ cất việc đó đi. Không có gì bắt đầu cho đến khi bạn chạm.
- **Đã làm trong cuộc gọi:** các tác vụ bot đã bắt đầu và những việc nhanh bot đã làm trong lúc bạn nói, như ghi nhớ một thông tin, đặt lời nhắc hay tra cứu điều gì đó. Chạm vào một mục để mở.
- **Bản ghi lời thoại:** chạm **Bản ghi lời thoại** để đọc từng lời của cuộc gọi ngay trong thẻ. Cuộc gọi dài sẽ mở trong một bảng nơi bạn có thể tìm kiếm và sao chép.
- **Gọi lại** gọi lại cho bot trong cùng cuộc chat, nên bot nhớ những gì hai bên vừa nói. Đây là nút chính khi cuộc gọi bị rớt hoặc bạn lỡ cuộc gọi của bot.
- **⋯** sao chép hoặc chia sẻ toàn bộ cuộc gọi, hoặc xóa cuộc gọi (thẻ và bản ghi lời thoại của nó).

Khi cuộc gọi đang diễn ra, thẻ của nó hiện **Đang gọi** cùng câu nói gần nhất và **Quay lại cuộc gọi**. Cuộc gọi nhỡ từ bot để lại một thẻ ghi lý do bot gọi.

Bản tóm tắt dùng một chút mô hình nhỏ của bot, giống như các gợi ý mở đầu trong một cuộc chat trống. Để tắt cho một bot: cài đặt của bot > **Giọng nói** > **Tóm tắt cuộc gọi**.

### Cuộc gọi khi tắt màn hình

Cuộc gọi vẫn tiếp tục như một cuộc gọi điện thoại khi bạn khóa máy hoặc chuyển ứng dụng.

- **iPhone:** cuộc gọi hiện trong viên thuốc màu xanh lá và trên màn hình khóa, như mọi cuộc gọi khác. Tắt tiếng và kết thúc cuộc gọi từ đó, hoặc bằng nút trên AirPods hay tai nghe. (Ở Trung Quốc đại lục, nơi Apple không cho phép điều này, cuộc gọi vẫn tiếp tục trong nền nhưng không có điều khiển trên màn hình khóa.)
- **Android:** thông báo cuộc gọi hiện bot, thời lượng cuộc gọi, **Tắt tiếng** và **Kết thúc cuộc gọi**. Chạm vào để quay lại cuộc gọi.
- **Màn hình khóa iPhone và Dynamic Island:** cuộc gọi cũng hiện ở đó cùng bot, đồng hồ và việc bot đang làm. Trên iOS 17 trở lên có **Tắt tiếng** và **Kết thúc cuộc gọi**; chạm vào để quay lại cuộc gọi.
- **Thanh menu trên Mac:** thanh menu hiện tên bot và thời lượng cuộc gọi. Menu của nó có cuộc gọi ở trên cùng, với **Tắt tiếng**, **Kết thúc cuộc gọi** và **Hiện cuộc gọi**.
- **Có cuộc gọi khác đến** (cuộc gọi điện thoại, FaceTime, Siri hoặc báo thức): cuộc gọi của bạn được giữ máy. Bot im lặng chờ, và khi bạn quay lại thì bot tiếp tục. Trong lúc đó, đồng hồ hiện "Đang giữ máy".
- **Rút tai nghe** sẽ chuyển cuộc gọi sang loa ngoài; cuộc gọi không dừng.
- **Đổi mạng** (rời Wi-Fi) hiện "Đang kết nối lại" trong giây lát, rồi cuộc gọi tiếp tục.
- **Trên web**, cuộc gọi vẫn tiếp tục trong một tab nền, và tiêu đề của tab hiện "Đang gọi" cùng thời gian.
- Vuốt tắt ứng dụng sẽ kết thúc cuộc gọi. Những gì đã nói đều đã được lưu.

Cuộc gọi trong một cuộc chat có sẵn sẽ biết cuộc chat đó đã diễn ra thế nào: bot nghe vài tin nhắn gần nhất (gõ hoặc nói; tối đa 20 tin, khoảng 600 token, tin dài sẽ bị cắt ngắn) trước khi nhấc máy, nên bạn có thể tiếp tục từ chỗ đã dừng.

### Màn hình cuộc gọi

Bot xuất hiện dưới dạng linh vật đám mây Casama của nó, có hoạt ảnh cho cuộc gọi. Bot không có biểu tượng linh vật sẽ xuất hiện dưới dạng đám mây Casama màu oải hương.

- Khi bạn nói, bot lắng nghe: một nụ cười nhẹ, chớp mắt, liếc nhìn và gật đầu.
- Khi bot nói, miệng nó cử động, nó nhún nhẹ và quả cầu của nó nhấp nháy. Nó to lên một chút theo giọng nói.
- Bot mờ đi khi bạn tắt tiếng, và chuyển sang màu xám nếu cuộc gọi bị rớt.
- Trên điện thoại, cuộc gọi phát qua loa ngoài. Chạm nút âm thanh (**Loa ngoài**) để chuyển sang loa trong (**Điện thoại**). Khi có tai nghe Bluetooth hoặc có dây đang kết nối, nút này liệt kê chúng để bạn chọn.
- **Phụ đề** hiện vài dòng gần nhất của cuộc trò chuyện bên dưới quả cầu. Tắt đi để chỉ còn quả cầu; lựa chọn này được ghi nhớ trên thiết bị.
- Khi bật giảm chuyển động trong cài đặt hệ thống, linh vật sẽ đứng yên.

Những điều cần biết:

- Trước khi dùng một công cụ, bot sẽ nói ra ("Để tôi kiểm tra"), nên cuộc gọi không bị im lặng. Công cụ nào mất hơn khoảng 12 giây sẽ chuyển kết quả sang cuộc chat, và bot sẽ báo cho bạn.
- Mỗi công cụ hiện thành một thẻ phía trên phụ đề, bằng lời dễ hiểu kèm nội dung của nó ("Đang tìm trên web", "thời điểm tốt nhất để thay chậu cho cây dương xỉ"). Thẻ quay vòng khi đang chạy, hiện dấu tích khi xong rồi thu lại. Thẻ nào mất một lúc sẽ đếm số giây.
- Khi một hành động cần bạn đồng ý, thẻ của nó hỏi ngay tại đó: chạm **Cho phép** hoặc **Để sau** mà không cần rời cuộc gọi. Bot nghe câu trả lời của bạn và tiếp tục.
- Bot giữ phần đầu của hình mẫu (1.500 ký tự đầu tiên) và một nhóm nhỏ công cụ phù hợp để nói chuyện: trí nhớ, kiến thức, tìm kiếm web, ghi chú cho bạn, lời nhắc và quy trình, phiếu việc, mức sử dụng và dữ liệu thiết bị của bạn. Mỗi lần dùng công cụ đều chạy với các phê duyệt thông thường của bot. Nếu một hành động cần bạn phê duyệt, bot sẽ báo cho bạn, và bạn phê duyệt trong ứng dụng.
- Với việc lớn hơn, bất cứ việc gì cần máy tính, tệp, trình duyệt hoặc ứng dụng đã kết nối, bot sẽ bắt đầu tác vụ trong cuộc chat và báo cho bạn. Tác vụ chạy trong nền với đầy đủ công cụ của bot, và kết quả xuất hiện trong cuộc trò chuyện. Việc thay đổi hoặc xóa một quy trình và việc theo dõi thay đổi của thứ gì đó cũng đi theo cách này.
- Trong cuộc gọi dài, bot nhớ vài phút gần nhất: sau khoảng năm phút nói chuyện, phần cũ nhất sẽ bị bỏ. Mọi điều đã nói vẫn được lưu vào cuộc chat.
- Để bot dùng các công cụ cụ thể của ứng dụng đã kết nối ngay trong cuộc gọi, chẳng hạn tạo issue trên GitHub trong lúc bạn nói, hãy mở cài đặt của bot → **Giọng nói** → **Công cụ khi gọi** và đánh dấu chúng. Mỗi công cụ bạn thêm đi kèm mọi cuộc gọi, nên làm chi phí mỗi cuộc gọi tăng một chút; chỉ chọn những công cụ bạn sẽ dùng bằng giọng nói.
- Cuộc gọi không có tiếng nói từ cả hai phía trong một phút sẽ tự kết thúc, để cuộc gọi bị quên không tiếp tục chạy. Cuộc gọi vẫn chờ khi một tác vụ nó đã bắt đầu còn đang chạy.
- Mỗi cuộc gọi kéo dài tối đa một giờ. Khoảng một phút trước đó, bot báo cho bạn rằng sắp phải cúp máy; đến đủ một giờ, bot chào tạm biệt, cuộc gọi đóng lại mà không kết nối lại, và bản tóm tắt thông thường xuất hiện trong cuộc chat.
- Với cuộc gọi trả bằng tín dụng của không gian làm việc (hoặc chịu hạn mức hay ngân sách), máy chủ kiểm tra trước khi bắt đầu (và giới hạn mỗi không gian làm việc tối đa 3 cuộc gọi tính phí cùng lúc), rồi theo dõi phần còn lại mỗi 20 giây trong lúc gọi. Khoảng một phút trước khi tín dụng, hạn mức chi tiêu theo ngày hoặc tháng của không gian làm việc, hay ngân sách theo ngày của bot cạn, bot sẽ cảnh báo bạn; khi chạm mức, bot chào tạm biệt ngắn gọn kèm lý do, đóng cuộc gọi gọn gàng mà không kết nối lại, và đăng bản tóm tắt vào cuộc chat. Xem [Khi cuộc gọi trực tiếp kết thúc vì giới hạn](/guide/limits#when-a-live-call-ends-for-a-limit).
- Bot cũng có thể cúp máy: hãy chào tạm biệt hoặc nói "vậy thôi" và bot sẽ chào lại rồi kết thúc cuộc gọi khi đã nói xong. Phiên bản ứng dụng cũ hơn không làm được việc này, nên bot sẽ nhờ bạn chạm **Kết thúc cuộc gọi**.
- Trên Gemini Live, **Mức sử dụng** ghi lại chi phí thực của cuộc gọi, dựa trên số token mà Gemini báo cáo; các cuộc gọi khác được ước tính theo phút.
- Bạn có thể ngắt lời. Khi bạn bắt đầu nói, bot ngừng nói và lắng nghe.
- Bản ghi lời thoại của cuộc gọi được lưu vào cuộc trò chuyện trong lúc bạn nói, từng lượt một, nên không mất gì nếu ứng dụng đóng hoặc bị lỗi. Nếu ứng dụng biến mất giữa cuộc gọi (bị vuốt tắt, hết pin, mất mạng hẳn), máy chủ sẽ kết thúc cuộc gọi sau một phút và ghi lại thời lượng thực.
- Các công cụ màn hình, như nhấp chuột trên màn hình máy tính của bot, không có trong cuộc gọi.

## Bắt đầu cuộc gọi bằng từ đánh thức

Trên máy tính và Android, hãy nói một cụm từ để bắt đầu cuộc gọi trực tiếp với một bot đã chọn.

1. Mở **Cài đặt** → **Từ đánh thức**.
2. Bật **Nghe từ đánh thức**.
3. Đặt **Cụm từ**: hai hoặc ba từ, chẳng hạn "hey casama".
4. Chọn **Gọi bot này**.

Lần đầu tiên, ứng dụng tải về một mô hình mã nguồn mở chạy trên thiết bị, khoảng 18 MB. Việc nghe chỉ diễn ra trên thiết bị của bạn khi Casama đang mở. Không có gì được gửi đi cho đến khi cuộc gọi bắt đầu. Từ đánh thức ngừng nghe khi bạn đang trong cuộc gọi và nghe lại khi cuộc gọi kết thúc.

## Khi bot gọi cho bạn

<ReelEmbed id="c3" />

Bot có thể gọi cho bạn khi có việc đáng để làm phiền bạn và nói chuyện sẽ tốt hơn gửi tin nhắn. Thiết bị của bạn đổ chuông như một cuộc gọi bình thường, kèm tên bot và lý do.

| Thiết bị            | Cách đổ chuông                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | Màn hình cuộc gọi của hệ thống (CallKit), ngay cả khi ứng dụng đã đóng     |
| Android           | Màn hình cuộc gọi toàn màn hình, ngay cả khi ứng dụng đã đóng         |
| Máy tính và web   | Biểu ngữ đổ chuông trên mọi màn hình, với **Trả lời** và **Từ chối** |

Khi bạn trả lời, cuộc gọi trực tiếp mở trong cùng cuộc trò chuyện và bot nói trước. Các quy tắc:

- Chuông đổ trong 45 giây. Nếu bạn không trả lời, bạn sẽ nhận một thông báo kèm lý do.
- Giờ yên lặng của bạn được áp dụng. Trong giờ yên lặng sẽ không có chuông, và bạn nhận một thông báo kèm lý do khi giờ yên lặng kết thúc. Xem [Sự chú ý và thông báo](/guide/attention).
- Mỗi lúc chỉ có một cuộc gọi đổ chuông cho bạn.
- Chuông đổ trên tất cả thiết bị của bạn. Khi bạn trả lời hoặc từ chối trên một thiết bị, các thiết bị khác ngừng đổ chuông. iPhone chỉ ngừng khi Casama đang chạy trong nền; nếu không, chuông sẽ tự hết.
- Trên Android, **Cuộc gọi trên màn hình khóa** hiện trong Cài đặt → Ứng dụng khi Android đã tắt chuông toàn màn hình. Không có nó, cuộc gọi hiện dưới dạng thông báo; **Trả lời** trên thông báo vẫn mở cuộc gọi.
- Bot chỉ có thể gọi cho người mà nó đang làm việc cho.
- Tổng cộng các bot có thể gọi cho bạn tối đa 3 lần mỗi ngày, và cùng một bot phải đợi 30 phút trước khi gọi lại cho bạn. Vượt một trong hai giới hạn thì không có chuông: bạn nhận một thông báo kèm lý do, và bot được cho biết vì sao nó không gọi được.
- Cuộc gọi không đến được thiết bị nào của bạn (không có điện thoại được thiết lập để nhận cuộc gọi, và không có máy tính hay trình duyệt nào đang mở để hiện biểu ngữ) sẽ không tính vào giới hạn nào. Bot được cho biết bạn không có gì được thiết lập để đổ chuông, để nó có thể nói lại với bạn, và bạn vẫn nhận thông báo cuộc gọi nhỡ.
- Chuông và thông báo đến tài khoản đang đăng nhập trên điện thoại. Đăng xuất thì điện thoại đó ngừng nhận cuộc gọi của tài khoản cũ; đăng nhập bằng tài khoản khác thì điện thoại bắt đầu nhận cho tài khoản mới ngay lập tức, không cần khởi động lại ứng dụng.
- Để bot hoàn toàn không gọi cho bạn, hãy mở cài đặt của bot và tắt **Có thể gọi cho tôi**. Khi đó bot sẽ gửi thông báo thay vì gọi.

Chủ sở hữu máy chủ có thể thay đổi giới hạn cuộc gọi và đổ chuông trong bảng quản trị (**Services** → **Call limits**); xem [Cấu hình](/self-hosting/configuration).

### Thiết lập máy chủ để đổ chuông điện thoại

Nếu bạn tự lưu trữ, điện thoại cần thông tin xác thực cho thông báo đẩy trên máy chủ:

| Nền tảng | Cài đặt                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (khóa `.p8`, viết trực tiếp hoặc đường dẫn tệp), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (một tài khoản dịch vụ Firebase, văn bản JSON hoặc đường dẫn tệp)                     |

`APNS_VOIP_TOPIC` mặc định là `ai.casama.app.voip`. Không có những giá trị này, máy tính và web vẫn đổ chuông qua biểu ngữ khi ứng dụng đang mở. Xem [Cấu hình](/self-hosting/configuration).

## Giới hạn

- Cuộc gọi trực tiếp chỉ chạy trên Gemini Live; chưa hỗ trợ các nhà cung cấp giọng nói thời gian thực khác.
- Trên Gemini Live, hãy dùng tai nghe trên máy tính để bàn nếu bot có vẻ nghe thấy chính nó: khả năng khử tiếng vọng tùy thuộc vào thiết bị.
- Từ đánh thức không có trên iOS hay trên web, và trên Android thì chỉ nghe khi ứng dụng đang mở.
- Bot chưa thể gọi đến các số khác, chẳng hạn số của một doanh nghiệp.
- Kết nối với nhà cung cấp tuân theo tài liệu công khai của từng nhà cung cấp và đã được thử nghiệm với các bản giả lập, chưa được thử với mọi nhà cung cấp thật.

## Liên quan

- [Chat](/guide/chat)
- [Sự chú ý và thông báo](/guide/attention)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Mức sử dụng và ngân sách](/guide/usage)
- [Giới hạn](/guide/limits)
- [Ứng dụng chat](/guide/chat-apps)
