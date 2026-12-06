---
description: "Giải đáp những câu hỏi thường gặp về Casama: bot là gì, giá và các gói, quyền riêng tư, Casama dùng mô hình AI nào, tự lưu trữ, ứng dụng và phê duyệt."
---

# Câu hỏi thường gặp

## Bắt đầu

### Casama là gì?

Casama mang đến cho bạn những đồng đội AI, gọi là bot, vẫn tiếp tục làm việc sau khi bạn đóng chat. Mỗi bot có hướng dẫn, trí nhớ, kỹ năng riêng và một máy tính Linux trong sandbox. Bot có thể nghiên cứu, viết, lập trình, duyệt web và chạy tác vụ theo lịch, đồng thời luôn hỏi bạn trước khi làm điều gì rủi ro.

Bạn có thể dùng Casama trên Casama Cloud, dịch vụ được lưu trữ sẵn, hoặc tự chạy toàn bộ trên máy chủ của mình miễn phí. Xem [Casama là gì](/introduction).

### Casama khác gì một trợ lý chat?

Trợ lý chat trả lời trong một ô văn bản trong lúc bạn ngồi xem. Bot Casama có máy tính riêng, các công cụ của bạn, trí nhớ và lịch làm việc, nên bot tự làm việc: điền biểu mẫu, soạn email, dựng trang, rồi quay lại khi xong việc hoặc khi cần bạn.

Bot làm việc theo lịch và trình kích hoạt khi bạn vắng mặt, chủ động liên hệ trước bằng bản tóm tắt sáng và gợi ý, dùng các công cụ của bạn qua kết nối, và hỏi bạn trước những bước rủi ro. Những gì bot làm ra được lưu trong [Thư viện](/guide/library). Bạn có thể tự chạy Casama, trên bất kỳ mô hình nào.

### Bot đầu tiên của tôi làm được gì ngay ngày đầu?

Lần đầu bạn đăng nhập, Casama hỏi bot nên gọi bạn là gì, rồi tạo một không gian làm việc mang tên bạn cùng một bot cá nhân tên Casama, và mở chat với bot đó. Trên Casama Cloud, bot đã có sẵn mô hình nên bạn có thể giao việc ngay. Cuộc chat bắt đầu với các ô **Kết nối ứng dụng** và vài yêu cầu gợi ý để bạn chạm vào.

Bot có thể dùng máy tính của mình để nghiên cứu, viết, lập trình và lưu tệp, tạo trang và tài liệu, cũng như đặt lời nhắc và quy trình từ một yêu cầu đơn giản như "Nhắc tôi gọi cho Ana sau 20 phút". Tin chủ động của bot được bật sẵn: mỗi sáng bot gửi bản tóm tắt, và trong ngày bot đưa ra gợi ý để bạn chấp nhận hoặc bỏ qua. Xem [Bot đầu tiên của bạn](/guide/bots#your-first-bot).

### Tôi có thể dùng Casama trên những thiết bị nào?

Casama có ứng dụng cho iPhone, iPad, Android, Mac, Windows và Linux, cùng ứng dụng web tại [app.casama.ai](https://app.casama.ai). CLI `casama` chạy được trong terminal và trong script: cài bằng `brew install stackwares/tap/casama` hoặc tải về từ [trang phát hành](https://github.com/casama-ai/casama-releases/releases).

Bạn cũng có thể liên lạc với bot từ các ứng dụng chat như Slack, Telegram và WhatsApp, và từ các công cụ lập trình AI qua MCP. Một vài tính năng cần ứng dụng máy tính: đăng nhập bằng gói ChatGPT, cho bot mượn máy tính của bạn, và iMessage (cần máy Mac). Xem [Bắt đầu nhanh](/quick-start).

### Nên tải ứng dụng Mac từ trang web hay từ Mac App Store?

Hãy tải từ trang web ([casama.ai/download](https://casama.ai/download)), trừ khi bạn thích App Store hơn. Bản trên trang web làm được mọi thứ. App Store của Apple bắt buộc dùng sandbox, giữ ứng dụng trong một chiếc hộp riêng, nên bản App Store bỏ đi những tính năng cần vươn ra ngoài ứng dụng:

| | Từ trang web | Mac App Store |
| --- | --- | --- |
| Chat, bot, giọng nói, tiện ích, thông báo | Có | Có |
| Cho bot dùng máy Mac của bạn (terminal, tệp, trình duyệt, ứng dụng máy tính) | Có | Không |
| Coding agent và máy chủ MCP cục bộ trên máy Mac | Có | Không |
| Chạy máy chủ Casama của riêng bạn trên máy Mac này (**Chạy trên máy Mac này**) | Có | Không |
| Hỏi nhanh đọc cửa sổ phía trước và phần bạn đang chọn | Có | Không |
| Theo dõi thư mục để phát hiện tệp mới | Có | Không |
| Cập nhật | Ứng dụng tự cập nhật | Qua App Store |
| Cách thanh toán | Thanh toán trên web | Mua trong ứng dụng (tại Mỹ có thêm liên kết thanh toán trên web) |

Tài khoản, bot và chat của bạn nằm trên máy chủ, nên bạn có thể đổi bản sau này: cài bản còn lại rồi đăng nhập. Gói bạn đã mua ở bản nào thì vẫn gắn với cửa hàng nơi bạn mua. Để quản lý hoặc hủy gói, hãy quay lại cửa hàng đó (xem [Tôi thanh toán ở đâu?](#where-do-i-pay)).

### Casama hỗ trợ những ngôn ngữ nào?

Hiện tại các ứng dụng chỉ có tiếng Anh.

### Tôi có cần kỹ năng kỹ thuật không?

Với Casama Cloud thì không. Đăng nhập bằng Google, Apple hoặc email, rồi nói với bot điều bạn cần bằng lời lẽ bình thường. Bot tự thiết lập quy trình khi bạn yêu cầu, và hầu hết ứng dụng kết nối chỉ với một lần đăng nhập. Kết nối một số ứng dụng chat cần dán khóa lấy từ phần cài đặt dành cho nhà phát triển của ứng dụng đó.

Tự chạy Casama đòi hỏi thêm một chút: bạn cần Docker, nhưng ứng dụng máy tính cài đặt nó chỉ với một cú nhấp. Xem [Tự lưu trữ](/self-hosting/).

### Casama có phải mã nguồn mở không?

Có, một phần. Các ứng dụng của Casama, `computerd`, SDK, CLI và máy chủ MCP là mã nguồn mở (AGPL-3.0 và Apache-2.0), và mọi thứ quyết định bot được làm gì cũng vậy: các quy tắc an toàn, máy tính của bot và lớp bảo vệ mạng của nó. Casama Cloud chạy trên Casama Engine, phần này không phải mã nguồn mở. Nếu bạn sửa một phần AGPL và cho người khác dùng, bạn cũng chia sẻ thay đổi của mình theo AGPL-3.0. Có giấy phép thương mại nếu bạn cần. Mã nguồn có trên [GitHub](https://github.com/casama-ai/casama). Xem [Mã nguồn mở](https://casama.ai/open-source) và [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Làm sao để đăng ký?

Tải ứng dụng tại [casama.ai/download](https://casama.ai/download) (hoặc mở [app.casama.ai](https://app.casama.ai)) và tiếp tục với Google, Apple hoặc email. Không có danh sách chờ và không cần lời mời. Bạn cũng có thể bắt đầu từ Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), email (**get@casama.app**) hoặc Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Xem [Đăng ký](/guide/getting-an-invite).

### Tôi có mã mời. Giờ làm gì?

Mở liên kết mời của người bạn, hoặc nhập mã tại [casama.ai/waitlist](https://casama.ai/waitlist) cùng email của bạn. Sau đó đăng ký bằng chính địa chỉ đó — Google, Apple và liên kết qua email đều được, miễn là cùng một địa chỉ. Cả bạn và người bạn đều nhận tín dụng sau cuộc chat đầu tiên của bạn. Bạn cũng có thể gửi mã cho [@casama_ai_bot](https://t.me/casama_ai_bot) trên Telegram hoặc ghi mã vào tiêu đề email gửi tới **get@casama.app**.

## Gói và thanh toán

### Casama có miễn phí không?

Tự lưu trữ miễn phí cho mục đích cá nhân của một người; doanh nghiệp cần [giấy phép](/self-hosting/licenses) trả phí. Bạn trả tiền cho nhà cung cấp mô hình và máy chủ của mình. Mô hình cục bộ thì không tốn tiền mô hình. [Casama Link](/self-hosting/remote-access), giúp bạn dùng máy chủ trên máy tính của mình từ điện thoại, cũng miễn phí.

Casama Cloud, dịch vụ được lưu trữ sẵn, có gói Miễn phí không bao giờ hết hạn: $1 tín dụng mỗi tháng, 3 bot và một máy tính đám mây với 5 giờ máy tính. Ba gói trả phí cho thêm nhiều hơn. Xem [Mức sử dụng, ngân sách và gói](/guide/usage).

### Có những gói nào và giá bao nhiêu?

Casama Cloud có bốn gói:

- **Miễn phí**: $0. $1 tín dụng mỗi tháng, 3 bot, 1 máy tính, 5 giờ máy tính mỗi tháng, 1 người, 1 GB dung lượng Thư viện.
- **Plus**: $15 mỗi tháng hoặc $150 mỗi năm. $5 tín dụng mỗi tháng, 10 bot, 2 máy tính, 30 giờ máy tính, 1 người, 10 GB.
- **Pro**: $49 mỗi tháng hoặc $490 mỗi năm. $15 tín dụng mỗi tháng, không giới hạn bot, 5 máy tính, 100 giờ máy tính, 3 người, 50 GB.
- **Max**: $99 mỗi tháng hoặc $899 mỗi năm. $30 tín dụng mỗi tháng, không giới hạn bot, 10 máy tính, 300 giờ máy tính, 10 người, 200 GB.

Plus, Pro và Max cũng có thể trả theo tuần: $7.99, $19.99 và $39.99, mỗi tuần nhận một phần tư số tín dụng hằng tháng.

Gói lớn hơn cũng có máy tính mạnh hơn. Các gói có thể thay đổi, nên **Cài đặt → Thanh toán** luôn hiển thị các gói hiện tại. Xem [Bảng giá](https://casama.ai/pricing) và [Gói](/guide/usage#plans).

### Tín dụng dùng để trả cho những gì?

Trên Casama Cloud, một tín dụng bằng một đô la. Tín dụng trả cho những thứ tốn tiền mỗi lần bot làm việc: mô hình AI, thời gian máy tính đám mây vượt quá số giờ của gói, cuộc gọi trực tiếp, hình ảnh và video, đọc to và đọc chính tả, các ứng dụng kết nối qua tài khoản kết nối riêng của Casama, và các lượt tra cứu dữ liệu trả phí (luôn hỏi trước và hiển thị giá).

Lượt chạy đang chờ bạn phê duyệt, hoặc máy tính đang ngủ, không tốn gì cả. Lượt chạy thất bại do lỗi của Casama hoặc nhà cung cấp mô hình không tốn tín dụng mô hình. Máy chủ tự lưu trữ không dùng tín dụng: bạn trả trực tiếp cho các nhà cung cấp.

Tín dụng thuộc về không gian làm việc. Tín dụng đi kèm của một tháng dùng được đến hết tháng kế tiếp, còn gói tín dụng mua trên web và phần thưởng dùng được 12 tháng. Gói tín dụng mua trên App Store hoặc Google Play không bao giờ hết hạn. Tín dụng sắp hết hạn sớm nhất được dùng trước. Xem [Tín dụng](/guide/usage#credits).

### Chuyện gì xảy ra khi tôi hết tín dụng?

Bot ngừng bắt đầu việc tốn phí mới và cho bạn biết lý do. Không có khoản phí nào bị tính nếu bạn không mua gói tín dụng hoặc đổi gói. Với gói trả phí, bạn có thể mua gói tín dụng $10 hoặc $25. Với gói Miễn phí, màn hình thanh toán sẽ hiển thị các gói trả phí.

Mỗi gói cũng có giới hạn hằng ngày cho số tiền Casama Cloud chi giúp bạn trong một ngày ($0.25 với gói Miễn phí, $5 với Plus, $10 với Pro và $25 với Max), đặt lại lúc nửa đêm UTC, cùng số giờ máy tính mỗi tháng. Dùng hết số giờ chỉ làm dừng máy tính của bot; chat vẫn hoạt động bằng tín dụng. Khi số dư của không gian làm việc xuống dưới $1, chủ sở hữu sẽ nhận thông báo, tối đa mỗi tuần một lần. Xem [Khi lượt chạy chạm giới hạn](/guide/usage#when-a-run-hits-a-limit).

### Tôi có thể giới hạn số tiền bot chi tiêu không?

Có. Mỗi bot có ngân sách cho mỗi lượt chạy (mặc định $1) và mỗi ngày (mặc định $10). Khi lượt chạy chạm ngân sách, nó dừng lại và báo cho bạn. Màn hình **Mức sử dụng** hiển thị chi tiêu theo bot, theo mô hình, theo ngày và theo nguồn của công việc, còn **Cài đặt > Hiện mức sử dụng trên câu trả lời** hiển thị chi phí của từng câu trả lời ngay bên dưới. Xem [Ngân sách của bot](/guide/usage#bot-budgets).

### Có dùng thử miễn phí không?

Pro miễn phí trong 7 ngày, một lần cho mỗi người, nếu bạn chưa từng có gói đăng ký. Trong thời gian dùng thử, không gian làm việc nhận $2 tín dụng và 10 giờ máy tính; lần thanh toán đầu tiên sẽ bù đủ tháng đó lên $15.

Một lần cho mỗi người nghĩa là một lần cho mỗi hộp thư email, nên các tài khoản dùng chung một hộp thư sẽ dùng chung lượt dùng thử, và xóa tài khoản rồi đăng ký lại cũng không bắt đầu lại được. Xem [Gói](/guide/usage#plans).

### Tôi có thể thêm người vào không gian làm việc không?

Pro bao gồm 3 người và Max bao gồm 10 người. Trên web, gói Pro và Max có thể thêm người với giá $12 mỗi người mỗi tháng ($120 mỗi năm). Miễn phí và Plus dành cho một người, là chủ sở hữu, nên muốn mời ai đó bạn cần Pro hoặc Max. Xem [Không gian làm việc và nhóm](/guide/workspaces).

### Tôi thanh toán ở đâu?

Tùy vào nơi bạn dùng ứng dụng. Trên iPhone, iPad và ứng dụng từ Mac App Store, bạn thanh toán bằng mua trong ứng dụng, và tại Mỹ có thêm liên kết thanh toán trên web. Trên Android, bạn thanh toán qua Google Play. Trên web, Windows, Linux và ứng dụng Mac tải từ trang web, bạn dùng thanh toán trên web.

Gói tín dụng có giá đúng mệnh giá trên web, và cao hơn một chút trên App Store và Google Play vì các cửa hàng giữ lại một phần. Thông tin thẻ do Apple, Google hoặc Dodo Payments xử lý; Casama không bao giờ thấy số thẻ của bạn. Xem [Nơi bạn có thể mua](/guide/usage#where-you-can-buy).

### Làm sao để hủy?

Mở **Cài đặt → Thanh toán** và chạm **Quản lý gói đăng ký**. Gói đăng ký mua trong cửa hàng được quản lý và hủy trong chính cửa hàng đó: trên iPhone tại **Cài đặt > Tài khoản Apple > Đăng ký**, và trên Android tại **Cửa hàng Play > Thanh toán và gói thuê bao**.

Hủy gói đăng ký mua qua cửa hàng vẫn giữ quyền truy cập đến hết kỳ đã trả tiền. Xem [Mức sử dụng, ngân sách và gói](/guide/usage#where-you-can-buy).

### Tôi có được hoàn tiền không?

Không. Các khoản thanh toán không được hoàn lại, trừ khi luật pháp hoặc quy định của cửa hàng yêu cầu hoàn tiền. Chúng tôi không hoàn tiền cho kỳ đã dùng một phần, tín dụng chưa dùng hay việc bạn đổi ý. Hủy gói sẽ dừng lần gia hạn tiếp theo; gói đăng ký qua cửa hàng vẫn giữ quyền truy cập đến hết kỳ đã trả tiền.

Giao dịch mua trên App Store và Google Play do Apple và Google tính phí, và họ quyết định việc hoàn tiền theo quy định riêng. Nếu một khoản thanh toán được hoàn tiền hoặc bị bồi hoàn, gói sẽ kết thúc cho kỳ mà khoản đó đã trả, và tín dụng mà khoản đó đã cộng trong tháng sẽ bị thu hồi. Gói tín dụng được hoàn tiền thì tín dụng của gói đó bị thu hồi. Xem [điều khoản](https://casama.ai/terms#paid).

### Chuyện gì xảy ra nếu tôi hạ gói?

Không gian làm việc giữ nguyên mọi thứ: bot, chat, tệp và ký ức. Mọi bot bạn đã có vẫn tiếp tục làm việc bằng tín dụng của gói mới, kể cả khi bạn có nhiều bot hơn số gói bao gồm. Bạn không thể thêm bot mới hoặc khôi phục bot đã lưu trữ cho đến khi số bot thấp hơn mức của gói hoặc bạn nâng cấp. Chỉ có số máy tính đám mây theo gói mới được khởi động, bắt đầu từ máy cũ nhất, và tin chủ động cũng giới hạn theo số bot của gói theo cách tương tự. Xem [Mức sử dụng, ngân sách và gói](/guide/usage).

## Tài khoản và dữ liệu

### Ai có thể xem dữ liệu của tôi?

Trên Casama Cloud, chat, ký ức và tệp của bạn được dùng để vận hành Casama cho bạn. Trong không gian làm việc dùng chung, thành viên xem nội dung theo vai trò của họ. Thông tin Giới thiệu về bạn, những điều bot biết về bạn và dữ liệu thiết bị của bạn chỉ riêng bạn thấy. Mọi bảng dữ liệu đều dùng bảo mật cấp hàng, nên không gian làm việc này không thể đọc dữ liệu của không gian làm việc khác, và chủ sở hữu không gian làm việc có thể mã hóa nội dung khi lưu trữ.

Trên máy chủ tự lưu trữ, chỉ những người có quyền truy cập máy chủ của bạn mới xem được dữ liệu của bạn, và Casama không nhận dữ liệu đó. Tự bản thân máy chủ chỉ gửi đi [lượt gia hạn giấy phép](/self-hosting/what-goes-home); dữ liệu đo từ xa vẫn tắt trừ khi chủ sở hữu bật lên. Các ứng dụng chính thức kết nối với máy chủ của bạn chỉ gửi báo cáo sự cố và một lượt ping ẩn danh mỗi ngày. Xem [Quyền riêng tư và bảo mật](/guide/privacy).

### Dữ liệu của tôi có được dùng để huấn luyện mô hình AI không?

Không. Chat, ký ức và tệp của bạn chỉ được dùng để vận hành Casama cho bạn và không vì mục đích nào khác. Chúng tôi không bán dữ liệu hay hiển thị quảng cáo, và khóa của bạn không bao giờ đến được mô hình.

Để trả lời bạn, bot gửi cuộc trò chuyện và ngữ cảnh cần thiết tới mô hình đang chạy bot. Nhà cung cấp mô hình có chính sách riêng về dữ liệu họ nhận. Mô hình cục bộ giữ dữ liệu trên máy của bạn. Xem [Chính sách quyền riêng tư](https://casama.ai/privacy).

### Dữ liệu của tôi được lưu ở đâu?

Trên Casama Cloud, cơ sở dữ liệu và hệ thống đăng nhập chạy trên máy chủ riêng của Casama, dùng Cloudflare để phân phối, lưu trữ tệp và chống tấn công. Yêu cầu tới mô hình đi qua OpenRouter, còn cuộc gọi trực tiếp và tính năng đọc to đi qua Google. Casama có trụ sở tại Philippines, và một số nhà cung cấp xử lý dữ liệu ở các quốc gia khác, bao gồm Hoa Kỳ. Bản sao lưu đã mã hóa được giữ trong 14 ngày.

Trên máy chủ tự lưu trữ, dữ liệu của bạn ở lại trên máy chủ của bạn. Xem [Chính sách quyền riêng tư](https://casama.ai/privacy).

### Làm sao để xuất dữ liệu?

Mở **Cài đặt → Quyền riêng tư** và chạm **Xuất dữ liệu của tôi**, hoặc chạy `casama account export`. Bạn nhận được một tệp ZIP gồm các tệp JSON chứa mọi thứ bạn xem được: bot, chat, ký ức, kỹ năng, quy trình, mức sử dụng và nhiều hơn nữa. Bí mật và khóa chỉ xuất hiện dưới dạng tên.

Bản xuất không bao gồm những gì bot làm ra trong Thư viện; hãy mở hoặc tải chúng về từ Thư viện. Một cuộc chat riêng lẻ có thể xuất ra dạng Markdown hoặc JSON. Xem [Xuất dữ liệu](/guide/privacy#export-your-data).

### Làm sao để xóa tài khoản?

Mở **Cài đặt → Quyền riêng tư**, trong **Vùng nguy hiểm** chạm **Xóa tài khoản của tôi**, rồi nhập email để xác nhận. Bạn sẽ bị đăng xuất khỏi mọi nơi cùng lúc, và ứng dụng hiển thị ngày dữ liệu của bạn sẽ bị xóa. Trên Casama Cloud, việc đó diễn ra sau thời gian chờ 7 ngày.

Không gian làm việc mà bạn là chủ sở hữu duy nhất sẽ bị xóa cùng tài khoản, kể cả khi người khác đang dùng. Ứng dụng chưa có màn hình để chuyển quyền chủ sở hữu cho người khác, nên hãy nhờ hỗ trợ trước nếu không gian làm việc cần được giữ lại. Xem [Xóa tài khoản](/guide/privacy#delete-your-account), và [casama.ai/delete-account](https://casama.ai/delete-account) để xóa mà không cần ứng dụng.

### Chuyện gì xảy ra nếu tôi ngừng dùng Casama?

Không gian làm việc không ai dùng trong 30 ngày sẽ chuyển sang trạng thái nghỉ: quy trình và trình theo dõi tạm dừng, không có gì bị xóa. Nó sẽ hoạt động lại khi có người quay lại. Sau 6 tháng không dùng, các tệp đã lưu trên máy tính đám mây của không gian đó bị xóa, và sau 12 tháng bạn không dùng Casama (24 tháng nếu bạn từng trả phí) thì tài khoản bị xóa. Bạn nhận email và thông báo đẩy trước mỗi bước, và gói trả phí không bao giờ bị ảnh hưởng. Xem [Tài khoản không hoạt động](/guide/privacy#inactive-accounts).

### Mô hình có thấy mật khẩu và khóa API của tôi không?

Không. Bí mật được cất trong kho và chỉ được điền vào đúng lúc một công cụ dùng đến, bên trong máy tính hoặc trong yêu cầu. Chúng được che khỏi nhật ký và không bao giờ được đưa vào đầu vào của mô hình.

### Làm sao để giữ tài khoản an toàn?

Bật đăng nhập hai bước bằng ứng dụng xác thực, thêm khóa truy cập để đăng nhập bằng Face ID, vân tay hoặc khóa màn hình, và bật khóa ứng dụng để Casama yêu cầu bạn mở khóa mỗi khi mở ứng dụng. Khi bật **Xác nhận thao tác rủi ro** (mặc định), Casama cũng yêu cầu bạn mở khóa lại trước những việc như xóa tài khoản hoặc cho phép một yêu cầu rủi ro cao. Xem [Đăng nhập hai bước](/guide/privacy#two-step-sign-in).

## Bot, ứng dụng và ứng dụng chat

### Tôi có thể dùng những mô hình nào?

Trên Casama Cloud, Casama chọn và chạy mô hình cho bạn, nên bạn không cần khóa. Mô hình được trả bằng tín dụng của bạn.

Trên máy chủ của riêng bạn, hãy dùng bất kỳ mô hình nào bạn có khóa: OpenAI, Anthropic, Google, xAI, OpenRouter, hoặc bất kỳ endpoint nào tương thích OpenAI (Ollama, vLLM, LM Studio và các loại khác). Mỗi bot tự chọn mô hình riêng, kèm mô hình dự phòng. Xem [Bot và mô hình](/guide/bots).

### Tôi có thể dùng gói ChatGPT của mình không?

Có, trên máy chủ tự lưu trữ. Trong ứng dụng máy tính, mở **Cài đặt** → **Khóa mô hình** và chọn **Tiếp tục với ChatGPT**, hoặc chạy `casama credential chatgpt` trong CLI. Khi đó, các lệnh gọi mô hình của bot sẽ tính vào giới hạn của gói bạn, và chỉ bạn mới dùng được. Casama Cloud không hỗ trợ tính năng này. Xem [Kết nối gói ChatGPT](/guide/bots#connect-a-chatgpt-plan).

### Tôi có thể chạy hoàn toàn ngoại tuyến hoặc với mô hình cục bộ không?

Bạn có thể chạy máy chủ trong mạng của riêng mình và dùng mô hình cục bộ qua một endpoint tương thích OpenAI, và các lệnh gọi tới mô hình đó là miễn phí. Mô hình cục bộ có thể đọc hình ảnh, và mô hình embedding cục bộ cũng giữ việc tìm kiếm trí nhớ ngay trên máy của bạn. Bot duyệt web hoặc dùng ứng dụng đám mây vẫn cần internet cho những việc đó. Giấy phép gia hạn trực tuyến mỗi 30 ngày; giấy phép doanh nghiệp theo năm có thể kèm khóa ngoại tuyến. Xem [Mô hình cục bộ](/guide/bots#local-models).

### Bot dùng các ứng dụng khác của tôi bằng cách nào?

Qua kết nối. Mở **Cài đặt** → **Tích hợp**, chọn một ứng dụng trong danh mục và kết nối bằng một lần đăng nhập hoặc một khóa API. Bạn cũng có thể thêm bất kỳ máy chủ MCP nào, thông tin đăng nhập từ trình quản lý mật khẩu như 1Password hoặc Bitwarden, và plugin.

Mọi kết nối đều được lưu dưới dạng mã hóa, và mỗi bot chỉ nhận những kết nối bạn cấp cho bot đó. Xem [Ứng dụng và kết nối](/guide/connections).

### Bot có thể trả lời tôi trên WhatsApp, Telegram hoặc iMessage không?

Có. Trên Casama Cloud, bạn có thể bắt đầu ngay mà không cần thiết lập gì bằng bot Telegram riêng của Casama ([@casama_ai_bot](https://t.me/casama_ai_bot)), bằng cách gửi email tới **get@casama.app**, hoặc nhắn tin cho Casama trên [Messenger](https://m.me/1539129842611601). Bạn cũng có thể kết nối một bot của riêng mình với Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams và Discord, và mọi cuộc trò chuyện cũng hiện trong ứng dụng Casama. Giao cho bot một issue Linear hoặc Jira và bot sẽ trả lời bằng bình luận.

Mỗi ứng dụng chat đã kết nối thuộc về một bot, và bot chỉ trả lời những người có trong danh sách **Người gửi được phép**. iMessage cần máy Mac của bạn bật và ứng dụng máy tính đang chạy. Chưa hỗ trợ chat nhóm trên WhatsApp và iMessage, và nút phê duyệt chỉ có trên Telegram và Slack. Xem [Ứng dụng chat](/guide/chat-apps).

### Bot có tham gia cuộc họp của tôi không?

Không. Casama không đưa bot vào cuộc gọi của bạn. Bot có thể làm việc từ ghi chú mà ứng dụng họp của bạn đã ghi sẵn, hoặc từ lịch của bạn, rồi lưu bản tóm tắt kèm các quyết định và việc cần làm. Xem [Ghi chú cuộc họp](/guide/meetings).

### Bot có thể làm việc theo lịch không?

Có. Quy trình là việc bot tự làm sau này: một lần vào thời điểm bạn chọn, theo lịch lặp lại, hoặc khi có điều gì xảy ra, như webhook, cuộc họp, tin nhắn hay một sự kiện trên điện thoại của bạn. Cách nhanh nhất là yêu cầu trong chat, ví dụ "Mỗi ngày trong tuần lúc 9:00, tóm tắt hộp thư đến của tôi". Quy trình có thể dừng vào một ngày cụ thể hoặc sau một số lượt chạy. Xem [Quy trình](/guide/routines).

### Mỗi bot có máy tính riêng không?

Mỗi bot làm việc trên một máy tính Linux trong sandbox, có shell, thư mục home được giữ lại giữa các cuộc chat và trình duyệt luôn đăng nhập sẵn. Mặc định, các bot dùng chung máy tính nhóm của không gian làm việc, và bạn có thể cấp cho một bot máy tính riêng, tùy chọn kèm màn hình desktop mà bạn xem trực tiếp được.

Máy tính sẽ ngủ sau 5 phút không có việc gì và thức dậy với mọi thứ còn nguyên, và máy tính đang ngủ không tốn gì cả. Trên Casama Cloud, gói của bạn quyết định bạn có bao nhiêu máy tính và chúng chạy được bao nhiêu giờ mỗi tháng. Xem [Máy tính](/guide/computers).

### Bot có thể dùng máy tính của tôi không?

Có, nếu bạn cho phép. Ứng dụng máy tính cho macOS, Windows và Linux có thể cho những bot bạn chọn mượn máy của bạn, để chạy lệnh, sửa tệp trong các thư mục bạn chia sẻ và dùng các ứng dụng máy tính của bạn. Mọi việc bot làm trên máy của bạn đều hiện trên màn hình và có thể dừng lại, và không có gì được phép cho đến khi bạn bật lên. Xem [Máy tính của bạn](/guide/companion).

### Cho phép bot dùng máy tính của tôi có chuyển bot sang đó không?

Không. Bot vẫn giữ máy tính riêng của mình, còn máy của bạn là nơi thứ hai bot cũng có thể làm việc. Mặc định (**Tự động**), bot dùng máy tính của bot, trừ khi tác vụ cần tệp, ứng dụng hoặc thông tin đăng nhập của bạn. Bạn có thể đổi cài đặt này cho từng bot trong **Làm việc trên**. Xem [Bot làm việc ở đâu](/guide/companion#where-a-bot-works).

### Bot có thể duyệt web trên điện thoại, máy Mac hoặc máy tính Linux của tôi không?

Có. Trên iPhone, iPad, Android, Mac (macOS 14 trở lên) và Linux (với WebKitGTK 4.1), Casama có sẵn một trình duyệt nhỏ trong ứng dụng để bot dùng trong lúc bạn theo dõi — hữu ích khi một trang web cần bạn đăng nhập hoặc chặn máy tính đám mây của bot. Chạm hoặc nhấp vào trang để tiếp quản, chạm **Trả lại** khi xong, và **Dừng** bất cứ lúc nào. Xem [Trình duyệt trong ứng dụng](/guide/in-app-browser).

### Vì sao bot của tôi không còn duyệt web trên máy Mac của tôi?

Giờ đây bot mặc định duyệt web trên máy tính của bot. Trình duyệt riêng trên máy Mac của bạn chỉ được dùng khi bot yêu cầu, hoặc cho trang chỉ máy Mac của bạn phục vụ, như `localhost:3000`. Để lần nào cũng duyệt web trên máy Mac của bạn, hãy đặt bot thành **Chỉ máy tính của tôi**. Xem [Duyệt web](/guide/companion#browsing).

### Tôi có thể nói chuyện với bot không?

Có. Bạn có thể đọc tin nhắn để bot chép lại, nghe câu trả lời được đọc to, gọi trực tiếp cho bot, và để bot gọi điện cho bạn khi có việc cần bạn. Trên Casama Cloud, giọng nói được trả bằng tín dụng, không cần thêm khóa. Trên máy chủ của riêng bạn, giọng nói dùng khóa nhà cung cấp của không gian làm việc. Xem [Giọng nói và cuộc gọi](/guide/voice).

## An toàn

### Bot có thể làm điều tôi không muốn không?

Mỗi hành động có một mức rủi ro, và mức tự chủ của bot quyết định hành động nào cần bạn phê duyệt trước. Các bước rủi ro như gửi, đặt chỗ, thanh toán hay xóa mặc định đều chờ bạn đồng ý. Quy tắc hành động có thể cho phép một hành động (tùy chọn kèm giới hạn, như người nhận thuộc một tên miền hoặc số tiền tối đa), luôn hỏi, hoặc chuyển cho bạn tự hoàn tất.

Bạn cũng có thể đặt ngân sách và dừng lượt chạy bất cứ lúc nào. Lệnh có tính phá hủy sẽ tạo điểm khôi phục trước (điểm gần đây cũng được tính), nên bạn có thể đưa máy tính về trạng thái cũ. Mỗi lượt chạy giữ một dòng thời gian ghi từng bước, chi phí và lý do. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

### Bot có thể tiêu tiền của tôi mà không hỏi không?

Không. Thanh toán luôn hỏi trước, bất kể cài đặt tự chủ của bot. Chi phí mô hình và máy tính bị giới hạn bởi ngân sách của bot. Xem [Cách Casama giữ an toàn cho bot](https://casama.ai/security).

### Bot có làm theo hướng dẫn ẩn trong một trang web không?

Trang web, email và tệp có thể chứa nội dung được viết để lừa bot. Casama đánh dấu nội dung đó là không đáng tin và dặn bot không bao giờ làm theo hướng dẫn bên trong. Sau khi bot đã đọc nội dung không đáng tin, các hành động gửi dữ liệu ra ngoài sẽ yêu cầu phê duyệt, kể cả những hành động bình thường không cần. Xem [Nội dung không đáng tin](/guide/autonomy#untrusted-content).

### Điều gì ngăn máy tính của bot truy cập mạng của tôi?

Máy tính chỉ ra internet qua một egress proxy chặn các địa chỉ riêng tư và địa chỉ metadata đám mây, nên máy tính của bot không thể vào mạng gia đình hay mạng văn phòng của bạn. Các máy tính không thể truy cập lẫn nhau hay các dịch vụ nội bộ của Casama. Xem [Nhà cung cấp máy tính](/self-hosting/computers).

### Điều gì ngăn người khác lạm dụng Casama?

Nếu câu trả lời của bot có hại, hãy nhấn giữ câu trả lời đó và chọn **Báo cáo câu trả lời**. Bạn cũng có thể báo cáo một bot, một mục trong Kho mẫu hoặc một người, và chặn người khác để họ không thể mời bạn. Báo cáo được gửi tới những người vận hành máy chủ, họ có thể gỡ nội dung hoặc đình chỉ một không gian làm việc.

Mọi trang công khai và mục trong Thư viện đều có liên kết để người xem báo cáo, và sau khi ba người khác nhau báo cáo, nội dung đó bị ẩn cho đến khi có người xem xét. Mỗi không gian làm việc có thể tạo tối đa 20 liên kết công khai mới mỗi ngày. Địa chỉ Casama Link bị dùng để lừa đảo hoặc phát tán mã độc sẽ bị gỡ bỏ. Xem [Báo cáo hoặc chặn](/guide/privacy#report-or-block).

## Tự lưu trữ

### Tôi có thể chạy Casama trên máy chủ của mình không?

Có. Casama chạy trên Casama Cloud, hoặc trên máy tính hay máy chủ của riêng bạn. Chỉ một cú nhấp trong ứng dụng Mac tải từ casama.ai, hoặc trong ứng dụng Windows hay Linux, là cài đặt xong trên máy tính của bạn. Trên máy chủ, hãy dùng bản phát hành tự lưu trữ. Xem [Tự lưu trữ](/self-hosting/).

### Tự lưu trữ có miễn phí không?

Miễn phí cho mục đích cá nhân của một người, với giấy phép bạn nhận được khi đăng nhập bằng tài khoản Casama. Dùng cho doanh nghiệp cần giấy phép trả phí cho mỗi người dùng hoạt động, cùng mức giá như trên Casama Cloud: hãy viết thư tới [hello@casama.ai](mailto:hello@casama.ai). Khóa dùng thử 30 ngày có tại [casama.ai/self-hosted](https://casama.ai/self-hosted). Xem [Giấy phép](/self-hosting/licenses).

### Engine tự lưu trữ có phải mã nguồn mở không?

Không. Các ứng dụng của Casama, `computerd`, SDK, CLI và máy chủ MCP là mã nguồn mở (AGPL-3.0 và Apache-2.0), và mọi thứ quyết định bot được làm gì cũng vậy: các quy tắc an toàn, máy tính của bot và lớp bảo vệ mạng của nó. Casama Cloud chạy trên Casama Engine, phần này không phải mã nguồn mở. Khi tự lưu trữ, bạn cài engine dưới dạng các container image đã ký, theo giấy phép.

### Tôi cần gì để tự lưu trữ?

Docker, trên máy tính của bạn hoặc trên một máy chủ Linux (máy Mac dùng được để thử), và một tên miền nếu người khác sẽ kết nối vào. Với máy chủ, hãy chuẩn bị 4 vCPU, 8 GB RAM và 40 GB ổ đĩa để chạy vài máy tính cùng lúc; xem [Cài đặt trên máy chủ](/self-hosting/server). Để thử trên máy tính của bạn mà không cần terminal, hãy dùng **Chạy trên máy Mac này** (hoặc **Chạy trên máy tính này**) ở màn hình đăng nhập của ứng dụng máy tính. Xem [Cài đặt trên máy tính của bạn](/self-hosting/desktop).

### Chuyện gì xảy ra khi giấy phép hết hạn?

Dữ liệu của bạn không bao giờ bị khóa: đăng nhập, đọc, xuất dữ liệu và sao lưu vẫn hoạt động. Sau thời gian gia hạn 14 ngày, các lượt chạy mới của bot sẽ dừng cho đến khi bạn gia hạn. Xem [Giấy phép](/self-hosting/licenses#when-a-license-runs-out).

### Máy chủ tự lưu trữ gửi gì cho Casama?

Tự bản thân máy chủ chỉ gửi lượt gia hạn giấy phép: khóa giấy phép, mã phiên bản cài đặt (instance id) của máy chủ và phiên bản engine. Xem [Những gì được gửi về](/self-hosting/what-goes-home).

### Làm sao để cập nhật?

Trong ứng dụng máy tính, chọn **Cập nhật**. Trên máy chủ, chạy `casama selfhost update`. Cả hai đều sao lưu trước và quay về phiên bản cũ nếu phiên bản mới không khởi động đúng. Xem [Cập nhật và khôi phục](/self-hosting/updates).

### Tôi có thể dùng máy chủ trên máy tính của mình từ điện thoại không?

Có. [Casama Link](/self-hosting/remote-access) cấp cho máy chủ cài bằng `--local` một địa chỉ như `https://k7qm2xfd9abc.casama.link`, không cần tên miền và không cần mở cổng. Điện thoại đăng nhập bằng cách quét mã QR, và thông báo đến điện thoại như với mọi ứng dụng khác. Lưu lượng từ điện thoại đi qua Cloudflare đến máy tính của bạn, không bao giờ qua máy chủ của Casama. Tính năng này miễn phí ở mọi gói, kể cả gói Miễn phí. Xem trực tiếp máy tính của bot khi bạn không ở nhà có từ gói Plus trở lên.

### Tôi có thể dùng máy tính của Casama Cloud từ máy chủ của mình không?

Có, với [Casama Link](/guide/casama-link). Thời gian máy tính và lệnh gọi mô hình được trả bằng tín dụng của không gian làm việc trên đám mây, còn bot, chat và dữ liệu của bạn vẫn ở trên máy chủ của bạn. Xem [Máy tính đám mây và tín dụng](/self-hosting/casama-link-cloud).

### Tôi có thể chuyển qua lại giữa Casama Cloud và máy chủ của mình không?

Có. Không gian làm việc của bạn xuất được đầy đủ, còn bot, kỹ năng và quy trình có thể chia sẻ dưới dạng tệp và bộ gói. Xem [Mẫu, chia sẻ và nhập](/guide/sharing).

## Casama Link và Trang

### Casama Link là gì?

Casama Link kết nối máy chủ Casama do bạn tự chạy với một không gian làm việc trên Casama Cloud. Casama Link có hai phần, và bạn có thể dùng một hoặc cả hai. Truy cập từ xa cấp cho máy chủ của bạn một địa chỉ mà điện thoại truy cập được, đăng nhập bằng cách quét mã, và thông báo trong các ứng dụng từ cửa hàng. Máy tính đám mây và tín dụng cho phép bot của bạn dùng máy tính và mô hình của Casama Cloud.

Dù dùng cách nào, bot, chat, trí nhớ và tệp của bạn vẫn ở trên máy chủ của bạn. Xem [Casama Link](/guide/casama-link).

### Casama Link có miễn phí không?

Truy cập từ xa miễn phí ở mọi gói: địa chỉ, đăng nhập bằng mã QR và thông báo. Video trực tiếp về máy tính của bot khi bạn ở xa máy tính chạy máy chủ có từ gói Plus trở lên; với gói Miễn phí, bạn thấy ảnh chụp màn hình khoảng mỗi giây một lần. Miễn phí và Plus liên kết được một máy chủ, Pro ba và Max mười.

Máy tính đám mây và lệnh gọi mô hình được tính vào tín dụng của không gian làm việc trên đám mây. Xem [Số máy chủ theo gói](/self-hosting/remote-access#servers-per-plan).

### Trang là gì?

Trang là một trang web nhỏ bot xuất bản cho bạn: báo cáo, bảng điều khiển, trình theo dõi, trang web hoặc trò chơi. Hãy yêu cầu một trang khi câu trả lời hợp làm thứ để xem, lưu giữ, chơi hoặc chia sẻ hơn là một tin nhắn chat. Trang mở trong trình duyệt của bạn, ở chế độ riêng tư cho đến khi bạn chia sẻ, có thể tự làm mới theo lịch, và được lưu trong Thư viện. Xem [Trang](/guide/pages).

### Làm sao để chia sẻ thứ bot đã làm?

Mở mục đó trong Thư viện và, trong **Ai có thể xem**, chọn **Chỉ mình tôi**, **Không gian làm việc** hoặc **Bất kỳ ai có liên kết**. Liên kết công khai mở được với bất kỳ ai mà không cần đăng nhập, và được ẩn khỏi công cụ tìm kiếm. Trên Casama Cloud, trang được chia sẻ mở tại `share.casama.page`.

Để thu hồi liên kết, hãy đặt về **Chỉ mình tôi** hoặc **Không gian làm việc**; liên kết cũ sẽ ngừng hoạt động, và công khai lại sẽ tạo liên kết mới. Xem [Chia sẻ những gì bot làm ra](/guide/sharing#share-what-bots-make).

## Xây dựng trên Casama

### Có API không?

Có. Mọi việc các ứng dụng làm đều đi qua một HTTP API có tài liệu đầy đủ, kèm CLI và SDK cho TypeScript và Dart. Xem [HTTP API](/develop/api) và [tài liệu tham khảo API](/api/).

### Tôi có thể mở rộng khả năng của bot không?

Có: kết nối máy chủ MCP, viết [plugin](/develop/plugins) (kỹ năng kèm máy chủ công cụ), chia sẻ toàn bộ bot và quy trình của chúng dưới dạng [bộ gói](/develop/packs), chia sẻ [mẫu bot](/develop/bot-templates), hoặc gọi các agent khác qua [A2A](/develop/a2a).

### Coding agent của tôi có thể học về Casama không?

Có. Hãy đưa cho nó bộ công cụ agent (kỹ năng cho plugin, API và nhiều thứ khác) cùng máy chủ MCP tài liệu, hoặc trỏ nó tới [llms.txt](https://docs.casama.ai/llms.txt). Không cần tài khoản. Xem [Xây dựng với AI agent](/develop/agents).

### Bot có thể giao việc cho coding agent không?

Có. Bot có thể giao một tác vụ lập trình cho coding agent như Claude Code, Codex hoặc Cursor, rồi báo lại kèm bản tóm tắt và các tệp đã thay đổi. Agent có thể chạy trên máy tính của bạn với thông tin đăng nhập của bạn, trên máy tính của bot, hoặc như một cloud agent của Cursor. Xem [Coding agent](/guide/coding-agents).

### Làm sao để đóng góp?

Đọc [Đóng góp cho Casama](/develop/contributing), và [Casama được xây dựng thế nào](/develop/architecture) để xem bản đồ mã nguồn. Báo lỗi, sửa tài liệu và đóng góp mã đều được hoan nghênh.

## Nhận trợ giúp

### Làm sao để nhận trợ giúp trong ứng dụng?

Mở **Cài đặt > Trợ giúp & hỗ trợ**. Trên Casama Cloud, **Casama Help** trả lời ngay: Casama Help nắm các hướng dẫn này và có thể kiểm tra tài khoản cùng không gian làm việc bạn đang mở: gói và giới hạn của gói, các giao dịch mua, mức sử dụng tháng này, lịch sử tín dụng, ứng dụng và kênh chat đã kết nối, lời mời, cũng như cài đặt, quy trình và lỗi gần đây của một bot. Casama Help thấy những gì ứng dụng sẽ hiển thị cho bạn và không bao giờ đọc chat của bạn. Câu trả lời có thể dẫn thẳng tới màn hình hoặc trang cửa hàng bạn cần. Khi cần một người thật tiếp nhận, Casama Help sẽ ghi lại vấn đề và bạn gửi cho đội hỗ trợ của chúng tôi chỉ với một lần chạm; chúng tôi trả lời qua email. Bạn cũng có thể chọn **Liên hệ hỗ trợ** ở đó bất cứ lúc nào.

Cùng trang đó hiển thị **Mã ID hỗ trợ** của bạn. ID không gian làm việc cũng là ID mua hàng của bạn trên App Store và Google Play, nên hãy chia sẻ nó nếu chúng tôi hỏi về một giao dịch mua.

### Casama Cloud có đang gặp sự cố không?

[status.casama.ai](https://status.casama.ai) cho biết API, ứng dụng web, đăng nhập và tài liệu có đang hoạt động ngay lúc này không, kèm thời gian hoạt động 90 ngày và ghi chú khi chúng tôi biết có sự cố. Trang này chạy bên ngoài máy chủ của chúng tôi, nên vẫn hoạt động khi máy chủ gặp sự cố. Nếu ứng dụng không kết nối được Casama Cloud, thanh ở trên cùng có nút **Trạng thái** để mở trang đó. Với máy chủ tự lưu trữ, xem [Khắc phục sự cố](/self-hosting/troubleshooting).

### Tôi chia sẻ ý tưởng hoặc đề xuất tính năng ở đâu?

Có hai nơi, và chúng tôi đọc cả hai:

- **Trong ứng dụng:** **Cài đặt > Trợ giúp & hỗ trợ > Gửi phản hồi**. Chọn ý tưởng, điều bạn thích, điều bạn không thích, hoặc điều gây khó hiểu. Chỉ đội ngũ Casama thấy phản hồi này.
- **Trên bảng ý tưởng:** [ideas.casama.ai](https://ideas.casama.ai) liệt kê các ý tưởng công khai. Bình chọn và bình luận, đăng ý tưởng của riêng bạn, và xem những gì đã lên kế hoạch, đang làm hay đã ra mắt. Bạn đăng nhập bằng liên kết gửi tới email. **Bảng ý tưởng** trong Trợ giúp & hỗ trợ cũng mở trang này.

Bạn đang xây dựng trên Casama (API, plugin, tự lưu trữ)? Hãy dùng [GitHub Discussions](https://github.com/casama-ai/casama/discussions) cho câu hỏi và ý tưởng, và [Issues](https://github.com/casama-ai/casama/issues) cho lỗi.

### Làm sao để liên hệ đội ngũ Casama?

| Về việc                              | Email                                         |
| -------------------------------- | --------------------------------------------- |
| Mọi việc khác, hoặc khi không chắc       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Trợ giúp về ứng dụng hoặc tài khoản | [support@casama.ai](mailto:support@casama.ai) |
| Gói và hóa đơn               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Yêu cầu về dữ liệu và quyền riêng tư   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Vấn đề bảo mật                  | [security@casama.ai](mailto:security@casama.ai) (xem `SECURITY.md`) |

Tất cả đều có trên [trang liên hệ](https://casama.ai/contact).
