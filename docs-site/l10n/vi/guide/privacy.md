# Quyền riêng tư và bảo mật

Cuộc chat, ký ức và tệp của bạn thuộc về bạn. Trang này hướng dẫn cách xuất dữ liệu, xóa tài khoản, kiểm soát thời gian lưu lịch sử lượt chạy, mã hóa nội dung không gian làm việc và bảo vệ đăng nhập. Trang cũng giải thích những gì Casama không bao giờ gửi cho mô hình hay bất kỳ nơi nào khác.

<ReelEmbed id="g7" />

## Thẻ trực tiếp

Thẻ thời tiết, giá, tỷ giá và các thẻ trực tiếp khác chỉ hỏi các dịch vụ dữ liệu công cộng đúng thứ cần tra (một địa điểm làm tròn khoảng một km, một mã chứng khoán, một loại tiền, một từ; với giá vé máy bay là địa điểm, ngày và số hành khách; với bưu kiện là mã vận đơn), không bao giờ gửi tên, tài khoản hay cuộc chat của bạn. Mục theo dõi giá lưu chuyến đi và giá gần nhất trên máy chủ Casama cho đến khi kết thúc, và các lần kiểm tra chỉ gửi chuyến đi. Khi thẻ giá vé ghi rằng liên kết là liên kết tiếp thị liên kết, **Đặt vé** sẽ mở liên kết của mạng tiếp thị liên kết trước, nên mạng đó thấy lượt chạm trước khi trang đặt vé mở ra. **So sánh trên Aviasales** cũng vậy: mở liên kết của mạng tiếp thị liên kết kèm chuyến đi (địa điểm, ngày, hành khách và hạng ghế), rồi đến Aviasales. Thành phố chính cho thẻ (**Cài đặt > Thẻ thông tin**) là một thành phố, không phải địa chỉ. Xem [Thẻ trực tiếp](/guide/live-cards).

## Báo cáo hoặc chặn

Nếu câu trả lời của bot có hại, hãy nhấn giữ (hoặc nhấp chuột phải trên máy tính) và chọn **Báo cáo câu trả lời**. Bạn cũng có thể báo cáo một bot được chia sẻ với nhóm từ hồ sơ của bot, một mục Kho mẫu từ trang của nó, và một người từ **Cài đặt > Mọi người**. Báo cáo được gửi đến những người vận hành máy chủ, họ xem xét từng báo cáo và có thể gỡ nội dung hoặc đình chỉ không gian làm việc.

Chạm vào một người trong **Cài đặt > Mọi người** để **Chặn** họ. Người bị chặn không thể mời bạn vào không gian làm việc, và báo cáo ai đó cũng sẽ chặn họ. Xem và bỏ chặn trong **Cài đặt > Quyền riêng tư > Người đã chặn**.

## Xuất dữ liệu

1. Mở **Cài đặt**, và trong **Đăng nhập & bảo mật**, chạm **Quyền riêng tư**.
2. Trong **Dữ liệu của bạn**, chạm **Xuất dữ liệu của tôi**.
3. Lưu hoặc chia sẻ tệp ZIP. Ứng dụng hiện **Bản xuất đã sẵn sàng** kèm dung lượng.

Từ CLI:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

Bản xuất được tạo theo quyền của chính bạn, nên chứa đúng những gì bạn thấy được. Bản xuất gồm `account.json`, `workspaces.json`, và mỗi không gian làm việc một thư mục với các tệp JSON cho bot, cuộc trò chuyện, tin nhắn, tệp đính kèm, lượt chạy và sự kiện của chúng, phê duyệt, ký ức, kỹ năng, quy trình, phiếu việc, máy tính, điểm khôi phục, kết nối, mức sử dụng, hồ sơ thanh toán, thành viên và nhật ký kiểm tra.

Bản xuất không bao giờ chứa giá trị bí mật, khóa mô hình, mã băm token, token thông báo đẩy của thiết bị, vector trí nhớ hay âm thanh giọng nói. Bí mật và khóa chỉ hiện tên.

Bản xuất không gồm những gì bot đã tạo trong [Thư viện](/guide/library), như trang, hình ảnh và tệp đã lưu. Hãy mở hoặc tải chúng xuống từ Thư viện. Để giữ một cuộc chat, hãy xuất riêng cuộc chat đó dưới dạng Markdown hoặc JSON (`GET /v1/conversations/{id}/export`).

## Xóa tài khoản

1. Mở **Cài đặt → Quyền riêng tư**.
2. Trong **Vùng nguy hiểm**, chạm **Xóa tài khoản của tôi**.
3. Nhập email của bạn để xác nhận.

Bạn bị đăng xuất khỏi mọi nơi ngay lập tức, thiết bị của bạn ngừng nhận thông báo đẩy, và ứng dụng hiện ngày dữ liệu của bạn sẽ bị xóa. Từ CLI:

```sh
casama account delete --confirm ana@example.com
```

### Những gì bị xóa

| Cái gì | Khi nào |
| --- | --- |
| Phiên đăng nhập, thiết bị nhận thông báo đẩy và dữ liệu thiết bị dùng chung của bạn | Ngay lập tức |
| Việc gia hạn các gói bạn trả tiền trên web | Ngay lập tức (xem [Gói trả phí](#paid-plans)) |
| Không gian làm việc mà bạn là chủ sở hữu duy nhất, cùng bot, cuộc chat và máy tính trong đó (kể cả bản chụp nhanh của máy tính) | Sau thời gian ân hạn |
| Tài khoản của bạn | Sau thời gian ân hạn |
| Tư cách thành viên của bạn trong không gian làm việc có chủ sở hữu khác | Sau thời gian ân hạn; không gian làm việc và dữ liệu của nó vẫn được giữ |

Thời gian ân hạn do máy chủ đặt bằng `ACCOUNT_DELETION_GRACE_DAYS` (0 đến 30 ngày, mặc định 7). Màn hình xác nhận hiện ngày chính xác.

::: warning
Không gian làm việc mà bạn là chủ sở hữu duy nhất sẽ bị xóa cùng tài khoản của bạn, kể cả khi người khác đang dùng. Hiện chưa có màn hình để chuyển quyền chủ sở hữu cho người khác, nên hãy nhờ hỗ trợ trước nếu muốn giữ lại không gian làm việc.
:::

### Gói trả phí

- **Gói mua trên web sẽ được hủy giúp bạn.** Điều này áp dụng cho các không gian làm việc chỉ mình bạn sở hữu và mọi gói khác được tính phí vào địa chỉ email của bạn. Gói sẽ không gia hạn, và bản dùng thử miễn phí sẽ không chuyển thành khoản thu phí. Các khoản đã thanh toán không được hoàn tiền. Khoản thanh toán đang thất bại hoặc đang bị giữ sẽ bị hủy ngay.
- **Gói mua trên App Store hoặc Google Play vẫn tiếp tục thu phí cho đến khi bạn hủy ở đó.** Chỉ bạn mới hủy được. Khi xóa tài khoản, bạn sẽ được cho biết những gói nào vẫn gia hạn, kèm liên kết, và email xác nhận cũng nhắc lại điều này: [Gói đăng ký App Store](https://apps.apple.com/account/subscriptions) hoặc [Gói đăng ký Google Play](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Danh sách này chỉ gồm các không gian làm việc chỉ mình bạn sở hữu, nên nếu bạn đã mua gói cho một không gian làm việc dùng chung, hãy kiểm tra cả cửa hàng ứng dụng.

Bạn nhận email xác nhận việc xóa, kèm ngày dữ liệu của bạn sẽ bị xóa.

## Hình ảnh

Ảnh hồ sơ và ảnh của bot được cắt trên thiết bị của bạn. Máy chủ xóa siêu dữ liệu (máy ảnh, nơi chụp ảnh) trước khi lưu, và chỉ phục vụ ảnh qua một địa chỉ thay đổi theo mỗi ảnh mới và chỉ được cấp cho những người thấy được hồ sơ hoặc bot đó. Bot giữ năm ảnh gần nhất và bản chưa cắt của hai ảnh mới nhất (để **Cắt lại**); chúng bị xóa cùng bot. Xem [Đặt ảnh cho bot](/guide/bots#give-your-bot-a-picture).

## Tài khoản không hoạt động

Không gian làm việc không ai dùng trong 30 ngày sẽ chuyển sang trạng thái nghỉ: quy trình, trình theo dõi, lịch đồng bộ và lượt chạy kích hoạt bằng email đều tạm dừng, và không có gì bị xóa. Không gian làm việc thức dậy khi một thành viên mở Casama, ai đó nhắn tin cho bot trong ứng dụng chat đã kết nối, hoặc khóa API của không gian làm việc được dùng. Quy trình tiếp tục từ lần chạy kế tiếp, không chạy bù. Thư gửi đến địa chỉ của bot được tính là có sử dụng khi đến từ người gửi được phép của bot và tên miền của người gửi xác nhận điều đó, cũng là cách kiểm tra quyết định bot có trả lời hay không. Thư từ địa chỉ tài khoản của chính bạn được tính là bạn đang dùng Casama. Thư từ người lạ, hoặc thư chưa được xác nhận, không bao giờ được tính; khi không gian làm việc đang nghỉ, thư vẫn được giữ nhưng không khởi động gì cả.

Hai bước sau đó sẽ xóa dữ liệu. Sau 6 tháng không dùng, các tệp đã lưu trên máy tính của không gian làm việc bị xóa (bản thân máy tính vẫn còn và khởi động lại từ đầu). Sau 12 tháng người đó không dùng Casama (24 tháng nếu từng trả phí), tài khoản bị xóa theo quy trình xóa tài khoản thông thường, kèm 7 ngày ân hạn mà trong đó đăng nhập sẽ hủy việc xóa.

Trên máy chủ tự lưu trữ, mọi bước đều **Tắt** theo mặc định. Chủ sở hữu phiên bản đặt từng bước thành **Tắt**, **Báo cáo** hoặc **Bật** trong **Admin → Overview → Inactive accounts**. **Báo cáo** chỉ đếm những gì sẽ xảy ra, và thẻ hiện các con số. **Admin → Users** hiện trạng thái của từng tài khoản và có công tắc **Keep**. Bước được đặt thành **Bật** chỉ có hiệu lực 14 ngày sau khi chủ sở hữu nhấn **Email everyone about the rule**. Tác vụ chạy hằng ngày lúc 04:05 UTC.

Không gian làm việc trả phí, quyền dùng gói miễn phí còn hiệu lực, tín dụng đã mua chưa hết hạn, tài khoản đang giữ tên miền mua qua Casama, quản trị viên phiên bản, tài khoản được đánh dấu **Keep**, tác giả của các mục Kho mẫu và không gian làm việc có báo cáo nội dung đang mở không bao giờ bị động đến.

## Thời gian lưu lịch sử lượt chạy

Mỗi lượt chạy lưu một dòng thời gian sự kiện: lệnh gọi công cụ, đầu ra và lỗi. Chủ sở hữu và quản trị viên không gian làm việc chọn thời gian lưu.

1. Mở **Cài đặt → Quyền riêng tư**.
2. Trong **Không gian làm việc**, đặt **Giữ lịch sử lượt chạy trong**: 30, 90, 180, 365 hoặc 730 ngày.

Mặc định là 180 ngày. Sự kiện lượt chạy cũ hơn được tự động xóa mỗi ngày. Qua API, bạn có thể đặt bất kỳ giá trị nào từ 7 đến 3650 ngày (`run_event_retention_days`).

Thư gửi đến [địa chỉ email](/guide/bot-email) của bot được lưu như nội dung chat: được niêm phong theo cùng cách, bị xóa cùng không gian làm việc, và không bao giờ dùng cho phân tích. Thư từ người lạ hết hạn sau 30 ngày. Bỏ một địa chỉ sẽ xóa thư của địa chỉ đó sau 30 ngày, và xóa bot, không gian làm việc hoặc tài khoản sẽ xóa thư cùng phần dữ liệu còn lại.

## Mã hóa nội dung không gian làm việc

Chủ sở hữu không gian làm việc có thể mã hóa nội dung trước khi lưu vào cơ sở dữ liệu, bằng một khóa thuộc về không gian làm việc.

1. Mở **Cài đặt → Cài đặt không gian làm việc**.
2. Trong **Mã hóa nội dung**, chạm **Bật** và xác nhận.

Trạng thái hiện **Đang bật: đang mã hóa dữ liệu đã lưu** trong khi nội dung có sẵn được mã hóa trong nền, rồi **Đang bật, dùng khóa của máy chủ** hoặc **Đang bật, dùng AWS KMS**. Tắt tính năng sẽ giải mã mọi thứ theo cùng cách, rồi xóa khóa khi không còn gì dùng đến nó.

Những gì được mã hóa: tin nhắn, chi tiết sự kiện lượt chạy, ký ức, bản tóm tắt cuộc trò chuyện, phiếu việc và bình luận, trang (kèm các phiên bản) và văn bản kiến thức.

Những gì thay đổi khi bật:

- Tìm kiếm theo từ chính xác không còn khớp với văn bản bên trong nội dung đã mã hóa. Tiêu đề và tên vẫn khớp, và tìm kiếm trí nhớ và kiến thức vẫn hoạt động theo ý nghĩa.
- Nếu không gian làm việc bị xóa, khóa của nó bị hủy và nội dung không thể khôi phục.
- Bạn không cần giữ hay sao chép khóa nào. Casama tạo khóa của không gian làm việc và bọc nó bằng khóa của máy chủ.

Để xoay vòng, chạm **Xoay vòng khóa**. Thao tác này bọc lại khóa không gian làm việc bằng khóa hiện tại của máy chủ; nội dung vẫn đọc được và không có gì bị mã hóa lại.

Nếu bạn nghĩ một bản sao cơ sở dữ liệu đã bị lộ, xoay vòng khóa là chưa đủ: ai có bản sao đó và khóa máy chủ cũ vẫn có thể mở được. Thay vào đó, chủ sở hữu có thể thay khóa của không gian làm việc qua API (`POST /v1/orgs/{id}/encryption/replace-key`). Nội dung mới dùng khóa mới ngay lập tức, và nội dung có sẵn được chuyển sang khóa mới trong nền; mọi thứ vẫn đọc được trong lúc đó. Thao tác này cũng thay khóa Giới thiệu về bạn của các thành viên trong không gian làm việc. Trên máy chủ tự lưu trữ, chủ sở hữu phiên bản có thể thay mọi khóa trên máy chủ cùng lúc. Ứng dụng chưa có nút cho việc này.

::: tip Tự lưu trữ
Mã hóa cần `CONTENT_ENCRYPTION_KEY` (32 byte, base64) hoặc khóa AWS KMS trên máy chủ. `install.sh` tạo khóa cho bản cài mới và điền khóa vào bản cài cũ ở lần chạy tiếp theo. Không có khóa, cài đặt sẽ hiện **Không khả dụng: máy chủ này chưa thiết lập khóa mã hóa**. Xem [Cấu hình](/self-hosting/configuration).
:::

## Đăng nhập hai bước

Đăng nhập hai bước yêu cầu mã 6 chữ số từ ứng dụng xác thực mỗi lần bạn đăng nhập.

1. Mở **Cài đặt → Đăng nhập hai bước**.
2. Chạm **Thiết lập ứng dụng xác thực**.
3. Quét mã QR bằng ứng dụng xác thực (như 1Password, Google Authenticator hoặc Authy), hoặc nhập **Khóa thiết lập**.
4. Nhập **Mã 6 chữ số** và chạm **Xác minh**.

Bạn có thể thêm nhiều ứng dụng xác thực với **Thêm ứng dụng xác thực khác**, và đổi tên hoặc gỡ từng ứng dụng. Gỡ ứng dụng xác thực duy nhất sẽ tắt đăng nhập hai bước.

Sau khi bạn nhập mật khẩu, ứng dụng hỏi **Nhập mã** trước mọi thứ khác. CLI cũng hỏi mã, hoặc lấy mã từ `casama login --code` hoặc biến môi trường `CASAMA_2FA_CODE`.

Không gian làm việc có thể yêu cầu chủ sở hữu và quản trị viên đăng nhập hai bước. Xem [Không gian làm việc và nhóm](/guide/workspaces#require-two-step-sign-in-for-admins).

## Khóa truy cập

Khóa truy cập cho bạn đăng nhập bằng Face ID, vân tay hoặc khóa màn hình, không cần mật khẩu hay email.

1. Mở **Cài đặt**, và trong **Đăng nhập & bảo mật**, chạm **Khóa truy cập**.
2. Chạm **Thêm khóa truy cập** và làm theo hướng dẫn của thiết bị.

Mỗi điện thoại, máy tính hoặc trình quản lý mật khẩu giữ khóa truy cập riêng. Thêm khóa khác với **Thêm khóa truy cập khác**, và đổi tên hoặc gỡ từng khóa.

## Khóa ứng dụng

Khóa ứng dụng yêu cầu bạn mở khóa Casama khi mở ứng dụng và sau một thời gian rời đi, để người cầm điện thoại đã mở khóa của bạn hoặc ngồi trước máy tính của bạn không đọc được cuộc chat.

1. Mở **Cài đặt**, và trong **Đăng nhập & bảo mật**, chạm **Khóa ứng dụng**.
2. Bật **Khóa Casama** và xác thực một lần.

Cách mở khóa tùy thuộc vào thiết bị:

| Thiết bị | Mở khóa bằng |
| --- | --- |
| iPhone và iPad | Face ID, Touch ID hoặc mật mã |
| Android (9 trở lên) | Vân tay, khuôn mặt hoặc khóa màn hình |
| Mac | Touch ID hoặc mật khẩu máy Mac |
| Windows | Windows Hello |
| Linux, Android 8, và thiết bị không có khóa màn hình | Mã PIN 6 chữ số do bạn chọn |
| Web | Một trong các [khóa truy cập](#passkeys) của bạn (Casama đề nghị thêm một khóa) |

**Khóa sau** đặt khoảng thời gian Casama được rời đi trước khi hỏi lại: **Ngay lập tức**, 1, 5 hoặc 15 phút, hoặc 1 giờ. Rời đi nghĩa là chạy nền hoặc thu nhỏ, và trên máy tính còn là nằm sau ứng dụng khác hoặc khi máy tính ngủ hay màn hình bị khóa.

Khi khóa đang bật:

- Trình chuyển đổi ứng dụng hiện một lớp che trơn thay vì cuộc chat. Trên Android 13 trở lên, màn hình Gần đây cũng vậy. Trên Android, bạn còn có thể bật **Chặn ảnh chụp màn hình**, giúp Casama không xuất hiện trong ảnh chụp màn hình, bản ghi màn hình và chia sẻ màn hình.
- Phiên đăng nhập được lưu trong chuỗi khóa của thiết bị thay vì tệp cài đặt của ứng dụng.
- Liên kết, nội dung chia sẻ và lượt chạm vào thông báo vẫn mở trang tương ứng, trang này hiện ra sau khi bạn mở khóa. Cuộc gọi vẫn đổ chuông, và màn hình khóa báo khi có cuộc gọi đang chờ.
- Phần khuyết của máy Mac, thanh menu và khay hệ thống trên Windows và Linux không gửi gì hay trả lời yêu cầu. **Cho phép**, **Từ chối** và việc hỏi bot sẽ mở Casama thay vào đó. **Dừng** vẫn hoạt động.
- Cho phép và Từ chối trên Màn hình khóa của điện thoại và trong thông báo vẫn cần Face ID, mật mã hoặc khóa màn hình, như trước đây.
- [Tiện ích](./widgets) chỉ hiện số lượng, tên bot và thời gian, và các nút của tiện ích mở Casama, trừ khi bạn bật **Hiện chi tiết trong tiện ích** trong Cài đặt → Tiện ích. Tiện ích **Canvas** chỉ hiện tên và bot của từng canvas.
- [Đồng hồ](./apple-watch) của bạn chỉ hiện số lượng và tên bot, không hiện nội dung bot viết, cho đến khi bạn bật **Hiện chi tiết trên đồng hồ** trong Cài đặt → Đồng hồ. Đồng hồ có khóa riêng, chỉ trả lời được yêu cầu rủi ro thấp và trung bình, không gì cao hơn; gỡ khóa trong Cài đặt → Đồng hồ.

Nếu không mở khóa được (bạn đã gỡ mật mã của thiết bị, hoặc nhập sai PIN năm lần), hãy chạm **Đăng xuất** trên màn hình khóa và đăng nhập lại. Đăng xuất từ màn hình khóa sẽ tắt khóa trên thiết bị đó. Khóa thuộc về một tài khoản trên một thiết bị: người khác đăng nhập trên cùng thiết bị sẽ bắt đầu với khóa đang tắt.

Khóa bảo vệ Casama trên thiết bị đó. Khóa không mã hóa bản sao ngoại tuyến của cuộc chat trong ứng dụng, và không thay thế khóa màn hình của chính thiết bị.

### Xác nhận thao tác rủi ro

Khi bật **Xác nhận thao tác rủi ro** (mặc định, dù có bật khóa ứng dụng hay không), Casama yêu cầu bạn mở khóa lại trước khi:

- xóa tài khoản hoặc xuất dữ liệu,
- tạo khóa ứng dụng AI, khóa Casama Link hoặc liên kết bot,
- mở cổng thanh toán hoặc thay đổi số chỗ bổ sung,
- xoay vòng khóa mã hóa của không gian làm việc,
- cho phép một yêu cầu rủi ro cao (từ chối thì không bao giờ hỏi),
- điều khiển một máy tính.

Khi thiết bị không có gì để xác thực (không khóa màn hình, không PIN, không khóa truy cập trên web), các thao tác này được thực hiện mà không kiểm tra. Yêu cầu rủi ro cao được cho phép từ phần khuyết của máy Mac hoặc khay hệ thống sẽ mở trong Casama, nên việc kiểm tra diễn ra ở đó.

### Ẩn nội dung trả lời

**Ẩn nội dung trả lời** trên cùng trang khiến thông báo trả lời chỉ cho biết bot nào đã trả lời, không kèm nội dung. Đây cũng là công tắc trong **Cài đặt → Thông báo** và áp dụng cho mọi thiết bị của bạn.

Không gian làm việc có thể bắt buộc khóa ứng dụng. Xem [Không gian làm việc và nhóm](/guide/workspaces#require-the-app-lock).

## Siri và Spotlight

**Có trong bản cập nhật ứng dụng tới.** Ứng dụng trên các cửa hàng chưa có Siri và Spotlight.

Trên iPhone hoặc máy Mac, Siri có thể hỏi bot, chạy quy trình và cho biết việc gì cần bạn (xem [Chat](/guide/chat#siri)). Trên iOS 27 và macOS 27, Siri còn có thể gửi hoặc soạn tin nhắn cho bot, tìm kiếm trong Casama và mở cuộc chat. Những gì Siri đọc lên sẽ rời khỏi Casama: Siri và Apple Intelligence của Apple xử lý câu trả lời của bot như mọi thứ Siri nói. Siri yêu cầu bạn mở khóa thiết bị trước.

- Tin nhắn bạn gửi bằng giọng nói đến bot như mọi tin nhắn bạn gõ.
- Khi bật khóa ứng dụng hoặc **Ẩn nội dung trả lời**, Siri chỉ nói bot nào đã trả lời, không bao giờ nói nội dung. Khi bật khóa ứng dụng, Siri không gửi gì cả: thay vào đó Casama mở ra sau màn hình khóa của nó.
- **Cài đặt → Quyền riêng tư → Hiện trong Spotlight và Siri** (bật theo mặc định) cho phép Spotlight và Siri tìm bot, quy trình và cuộc chat của bạn theo tên trên thiết bị này. Chỉ tên bot, tên quy trình và tiêu đề cuộc chat được đưa vào, không bao giờ có nội dung trong chat. Không có gì được đưa vào khi khóa ứng dụng đang bật, nên Siri không tìm được bot để gửi tin nhắn bằng giọng nói. Danh sách được xóa sạch khi bạn đăng xuất, chuyển không gian làm việc hoặc tắt công tắc.

## Liên kết công khai

Mọi thứ bạn chia sẻ bằng liên kết công khai đều mở được bởi bất kỳ ai có liên kết, không cần đăng nhập. Điều này áp dụng cho mục trong Thư viện, trang và liên kết chat chỉ đọc. Liên kết chat công khai hiện cuộc chat như người bắt đầu đã thấy, và liệt kê tệp đính kèm theo tên mà không cung cấp tệp. Cuộc chat chứa dữ liệu thiết bị cá nhân của bạn không thể công khai.

Với mục trong Thư viện và cuộc chat, công khai lại sẽ tạo liên kết mới, và liên kết cũ ngừng hoạt động. Trang công khai và mục trong Thư viện cho phép bất kỳ ai báo cáo. Sau khi có báo cáo từ ba người khác nhau, mục đó bị ẩn cho đến khi chủ sở hữu phiên bản máy chủ xem xét. Xem [Chia sẻ](/guide/sharing) và [Thư viện](/guide/library).

## Những gì mô hình không bao giờ thấy

- **Bí mật.** Bot nhắc đến bí mật bằng giá trị giữ chỗ như `{{secret:NAME}}`. Casama chỉ điền giá trị thật khi yêu cầu được gửi đến máy chủ mà bí mật cho phép, sau khi mô hình đã viết lệnh gọi. Seed hai bước chỉ tạo ra mã. Các giá trị bí mật đã biết được thay bằng `[secret:NAME]` trước khi bất cứ thứ gì đến mô hình, dòng thời gian lượt chạy hay nhật ký.
- **Khóa mô hình và token kết nối.** Chúng ở trong kho bí mật của máy chủ và được máy chủ dùng, không phải bot.

Xem [Mức tự chủ, phê duyệt và quy tắc hành động](/guide/autonomy#untrusted-content) để biết Casama xử lý nội dung không đáng tin cậy thế nào.

## Truy vết lượt chạy

Mỗi lượt chạy có một trace id, hiện trên dòng thời gian lượt chạy kèm nút **Sao chép**. Nếu máy chủ chạy OpenTelemetry collector, mỗi lượt chạy, bước mô hình và lệnh gọi công cụ trở thành một span với mô hình, số token, chi phí, tên công cụ, mức rủi ro và kết quả. Span không bao giờ mang câu lệnh, tin nhắn, đối số hay kết quả.

Máy chủ tự lưu trữ cũng có thể gửi lệnh gọi mô hình tới Langfuse để gỡ lỗi. Các lệnh gọi này gồm đầu vào và đầu ra của mô hình, đã loại bỏ bí mật và khóa mô hình. Không gian làm việc có thể từ chối bằng cài đặt không gian làm việc `llm_tracing` qua [API](/develop/api).

## Dữ liệu đo từ xa và phân tích sử dụng

- **Usage ping:** tắt theo mặc định. Máy chủ tự lưu trữ chỉ gửi [gia hạn giấy phép](/self-hosting/what-goes-home) trừ khi chủ sở hữu đặt `TELEMETRY=on`. Khi đó, mỗi tuần một lần, máy chủ còn gửi một mã định danh máy chủ (instance id) ngẫu nhiên, phiên bản Casama, và số bot và người dùng hoạt động trong 7 ngày qua. Không gì khác. Admin console cho biết tính năng này có đang bật hay không.
- **Phân tích sản phẩm:** Trên Casama Cloud, ứng dụng và máy chủ chính thức ghi nhận số liệu sử dụng (lượt xem màn hình, các mốc hoàn thành, tổng hợp hoạt động hằng ngày) vào PostHog, và cùng các sự kiện đó (không có tổng hợp theo không gian làm việc) vào Google Analytics 4, để cải thiện ứng dụng. Google Analytics chạy không có id quảng cáo, Google Signals hay cá nhân hóa quảng cáo. Một công tắc áp dụng cho cả hai: bạn có thể từ chối bất cứ lúc nào trong **Cài đặt → Quyền riêng tư → Chia sẻ dữ liệu sử dụng**. Trên máy chủ tự lưu trữ, phân tích sản phẩm bị tắt hoàn toàn trừ khi chủ sở hữu máy chủ chủ động đặt `PRODUCT_ANALYTICS=on` và cung cấp khóa PostHog hoặc Google Analytics (`ANALYTICS_PROVIDERS` chọn dịch vụ nào).
- **Ai được tính:** một người chỉ được nhận diện bằng id tài khoản, chỉ trên Casama Cloud, và chỉ khi công tắc của họ đang bật. Quản trị viên không gian làm việc cũng có thể tắt dữ liệu sử dụng cho cả không gian làm việc trong **Cài đặt → Quyền riêng tư → Dữ liệu sử dụng cho không gian làm việc này**. Công việc tự động (quy trình, trình theo dõi, ứng dụng chat) được tính theo không gian làm việc, không bao giờ tính là một người đang hoạt động. Xóa tài khoản cũng xóa dữ liệu phân tích của bạn.
- **Trên máy chủ của người khác:** ứng dụng chính thức kết nối với máy chủ tự lưu trữ gửi báo cáo sự cố và mỗi ngày một tín hiệu ẩn danh "ứng dụng đã được dùng hôm nay". Không có màn hình, không có sự kiện, không có id tài khoản.
- **Báo cáo lỗi:** Ứng dụng gửi báo cáo sự cố đến một dịch vụ tại một thời điểm: Sentry, PostHog hoặc, trong các ứng dụng chính thức trên iOS, Android, Wear OS và macOS, Firebase Crashlytics (Apple Watch và tiện ích mở rộng trình duyệt dùng Sentry, tiện ích mở rộng còn có thể dùng PostHog). Dịch vụ được dùng có thể thay đổi mà không cần cập nhật ứng dụng; bản thân các báo cáo vẫn như cũ, không có id tài khoản của bạn. Báo cáo không bao giờ chứa nội dung tin nhắn, câu lệnh, bí mật, dữ liệu thiết bị cá nhân, URL trang trình duyệt hay địa chỉ email. Tắt **Chia sẻ dữ liệu sử dụng** (hoặc **Chia sẻ báo cáo sự cố** trên đồng hồ hay trong tiện ích mở rộng trình duyệt) cũng dừng báo cáo sự cố, và xóa các báo cáo Crashlytics chưa gửi. Bản dựng bạn tự tạo không gửi gì trừ khi bạn cấu hình khóa riêng.
- **Các trang web của Casama:** casama.ai, tài liệu này, Kho mẫu và trang của ứng dụng web gửi lỗi script đến Sentry: lỗi, địa chỉ trang không kèm query, và trình duyệt của bạn. Không có gì được tải cho đến khi trang gặp lỗi, không có gì được lưu trên thiết bị của bạn, và không có gì được gửi khi trình duyệt gửi Do Not Track hoặc Global Privacy Control.

## Đo lường quảng cáo của chúng tôi

Casama tự quảng cáo trên Facebook và Instagram của Meta. Casama không bao giờ hiện quảng cáo bên trong Casama. Để biết quảng cáo nào hiệu quả, máy chủ của Casama Cloud báo cho Meta khi một người đến từ một trong các quảng cáo đó đăng ký danh sách chờ, tạo tài khoản, bắt đầu dùng Casama, bắt đầu dùng thử hoặc thanh toán. Toàn bộ quy định có trong [chính sách quyền riêng tư](https://casama.ai/privacy#ads).

- **Meta nhận được gì:** tên và thời điểm của bước, và với thanh toán thì cả số tiền và loại tiền. Với lượt truy cập trang web, còn có click id của quảng cáo (`fbclid`), địa chỉ IP và trình duyệt. Với ứng dụng iPhone, iPad và Android, Meta nhận id ẩn danh của Meta cho ứng dụng cùng thông tin ứng dụng và thiết bị; trên Android còn có install referrer của Google Play và, khi công tắc đang bật, ID quảng cáo qua SDK của Meta; trên iPhone và iPad, mã định danh quảng cáo qua SDK của Meta chỉ sau khi bạn cho phép theo dõi.
- **SDK của Meta** trong ứng dụng iPhone, iPad và Android chỉ báo lượt cài đặt và lượt mở ứng dụng.
- **iPhone và iPad hỏi trước.** Một lần, sau các màn hình thiết lập đầu tiên, ứng dụng hiện lời nhắc theo dõi của Apple. Chỉ sau khi bạn chọn **Cho phép**, SDK của Meta mới chạy và máy chủ mới báo cho Meta về các bước của bạn. Sau khi chọn **Ask App Not to Track** (hoặc không trả lời), không có gì về bạn được gửi tới Meta bằng bất kỳ cách nào. Ứng dụng vẫn báo lượt cài đặt cho SKAdNetwork của Apple, vốn chỉ cung cấp số liệu tổng ẩn danh. Thay đổi câu trả lời trong ứng dụng Cài đặt (Casama → Cho phép theo dõi); **Cài đặt → Quyền riêng tư → Cho phép theo dõi** trong Casama hiện câu trả lời đó.
- **Meta không bao giờ nhận:** tên, địa chỉ email (dù đã băm hay chưa), cuộc chat, tệp, nội dung bot hay không gian làm việc, dữ liệu thiết bị, dữ liệu sức khỏe hay dữ liệu người dùng Google.
- **Khi nào không có gì gửi tới Meta:** ở EEA, Vương quốc Anh và Thụy Sĩ; từ ứng dụng iPhone và iPad khi chưa Cho phép; từ ứng dụng Mac, Windows, Linux, đồng hồ và tiện ích mở rộng trình duyệt; từ máy chủ tự lưu trữ và bản dựng cộng đồng; khi trình duyệt gửi Global Privacy Control hoặc Do Not Track.
- **Công tắc:** **Cài đặt → Quyền riêng tư → Giúp đo lường quảng cáo**, bật theo mặc định ở nơi pháp luật cho phép. Tắt **Chia sẻ dữ liệu sử dụng** cũng tắt công tắc này, và quản trị viên không gian làm việc tắt dữ liệu sử dụng cho không gian làm việc cũng vậy.
- **casama.ai** vẫn không đặt cookie và không chạy script quảng cáo hay theo dõi nào: không có Meta Pixel. Trang web giữ các nhãn đi kèm lượt truy cập (`utm_*`, `fbclid`) và tên máy chủ của trang giới thiệu trong session storage của thẻ, và chuyển chúng đi khi bạn đăng ký danh sách chờ hoặc mở ứng dụng.

## Giới hạn

- Ứng dụng chưa có màn hình để đổi vai trò thành viên, nên chưa thể chuyển quyền chủ sở hữu cho người khác trong ứng dụng trước khi xóa tài khoản.
- Sau khi đã yêu cầu xóa, không thể hoàn tác từ ứng dụng.
- Tùy chọn từ chối `llm_tracing` chưa có công tắc trong ứng dụng.

## Chống lạm dụng gói miễn phí

Casama Cloud giữ mã băm có khóa của địa chỉ email đã chuẩn hóa, tên miền email tùy chỉnh, mã định danh cài đặt ứng dụng và mã định danh tài khoản OAuth để ngăn việc nhận ưu đãi miễn phí nhiều lần và tự giới thiệu chính mình. Casama Cloud giữ địa chỉ IP đã băm và tiền tố mạng tối đa 30 ngày. Mã băm nhận ưu đãi có thể còn lại sau khi xóa tài khoản để ngăn nhận trùng. Máy chủ tự lưu trữ không chạy các bước kiểm tra này của Cloud.

## Thắc mắc về dữ liệu của bạn

Gửi email đến [privacy@casama.ai](mailto:privacy@casama.ai) nếu có thắc mắc hoặc yêu cầu về quyền riêng tư liên quan đến dữ liệu Casama Cloud lưu giữ. Trên máy chủ tự lưu trữ, hãy hỏi người vận hành máy chủ đó.

## Liên quan

- [Không gian làm việc và nhóm](/guide/workspaces)
- [Mức tự chủ, phê duyệt và quy tắc hành động](/guide/autonomy)
- [Trí nhớ](/guide/memory)
- [Cấu hình tự lưu trữ](/self-hosting/configuration)
- [Vận hành](/self-hosting/operations)
