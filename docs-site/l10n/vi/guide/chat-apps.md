# Ứng dụng chat

Ứng dụng chat cho phép mọi người liên lạc với bot từ các công cụ nhắn tin họ vẫn dùng: Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams và Discord. Bot trả lời trong cùng chuỗi tin nhắn, và mọi cuộc trò chuyện cũng hiện trong ứng dụng Casama. Linear và Jira hoạt động theo cách tương tự: giao một issue cho bot và bot sẽ trả lời bằng bình luận (xem [Giao issue Linear hoặc Jira cho bot](#give-a-bot-a-linear-or-jira-issue)).

## Bot Telegram của Casama

Trên Casama Cloud, bạn không cần bot Telegram của riêng mình. Casama vận hành một bot cho tất cả mọi người, và bạn kết nối chỉ với một lần chạm:

1. Mở **Cài đặt** → **Ứng dụng chat** → **Kết nối Telegram**, hoặc mở một bot, rồi **Hồ sơ bot** → **Nâng cao** → **Ứng dụng chat** → **Dùng bot Telegram của Casama**.
2. Telegram sẽ mở. Nhấn **Bắt đầu**. Hãy làm việc này trên tài khoản Telegram của chính bạn: liên kết sẽ kết nối với bạn bất kỳ tài khoản Telegram nào mở nó.
3. Ứng dụng hiển thị **Đã kết nối Telegram**.

Hoặc bắt đầu trong Telegram: nhắn cho [@casama_ai_bot](https://t.me/casama_ai_bot) địa chỉ email của tài khoản Casama. Casama gửi một liên kết tới địa chỉ đó; mở liên kết và chạm **Kết nối** trong vòng 15 phút. Bot trả lời giống nhau dù địa chỉ đó có tài khoản hay không.

### Mới dùng Casama?

Bạn có thể đăng ký từ Telegram. Không cần cài ứng dụng trước.

1. Nhắn cho [@casama_ai_bot](https://t.me/casama_ai_bot) và gửi địa chỉ email của bạn.
2. Bot báo rằng vừa gửi một liên kết tới địa chỉ email của bạn. Liên kết này kết nối Telegram này với tài khoản Casama của bạn, hoặc tạo tài khoản nếu bạn là người mới, và có hiệu lực trong 15 phút. Bot trả lời giống nhau dù địa chỉ đó có tài khoản hay không.
3. Mở liên kết trong email. Nếu bạn là người mới, trang sẽ cho biết điều gì sắp diễn ra. Chạm **Thiết lập tài khoản của tôi**.
4. Casama tạo tài khoản của bạn, một không gian làm việc đầu tiên ("Ana's space") và một bot đầu tiên tên Casama, rồi kết nối Telegram này với bạn. Bắt đầu chat trong Telegram ngay.

Chỉ mở liên kết thôi thì không thay đổi gì, nên trình quét thư không thể tự thiết lập gì cả. Để dùng ứng dụng sau này, hãy đăng nhập bằng cùng địa chỉ email ([casama.ai/download](https://casama.ai/download)).

Khi danh sách chờ của Casama Cloud đang bật, chạm vào liên kết mà không có lời mời sẽ đưa địa chỉ của bạn vào [danh sách chờ](/guide/getting-an-invite). Bot sẽ báo: "Bạn đã ở trong danh sách chờ của Casama." Khi bạn được vào, bot sẽ nhắn cho bạn trong Telegram. Gửi lại email và bot sẽ thiết lập tài khoản cho bạn.

Có mã mời? Gửi mã cho bot dưới dạng tin nhắn (mã 6 ký tự của một người bạn, mã như SHOWHN-DEC8, hoặc mã dùng một lần `XXXX-XXXX`), hoặc mở liên kết `t.me/casama_ai_bot?start=CODE`. Bot sẽ báo "Đã chấp nhận mã mời". Sau đó gửi email của bạn. Mã được giữ trong một ngày. Mã đã hết hạn vẫn đưa bạn lên gần đầu danh sách chờ.

Bạn có thể yêu cầu 3 email mỗi giờ từ một tài khoản Telegram và 3 email mỗi ngày cho một địa chỉ. Địa chỉ email dùng một lần sẽ không nhận được email.

Sau đó:

- Tin nhắn của bạn được gửi tới chat **Chung** với bot, cùng chat như trong ứng dụng, nên bạn có thể tiếp tục ở bất kỳ nơi nào. Câu trả lời chỉ quay về Telegram với những tin nhắn bạn gửi từ Telegram.
- Nút **Phê duyệt** và **Từ chối** xuất hiện trong Telegram khi bot cần bạn đồng ý. Lượt chạy bắt đầu từ Telegram luôn hỏi như bình thường, kể cả khi không gian làm việc đang bật Toàn quyền truy cập.
- Ảnh, tệp và tin nhắn thoại hoạt động theo cả hai chiều.
- Khi có nhiều bot, bắt đầu tin nhắn bằng **@Name** để gửi một lần cho bot khác, hoặc gửi **/bots** để chuyển bot. Mỗi câu trả lời sau đó bắt đầu bằng tên của bot.
- **/stop** dừng việc bot đang làm. **/help** liệt kê các lệnh. **/disconnect** (hoặc **Cài đặt** → **Ứng dụng chat** → **Ngắt kết nối Telegram**) sẽ ngắt kết nối; lịch sử chat vẫn được giữ.
- Một tài khoản Telegram thuộc về một tài khoản Casama. Kết nối lại từ tài khoản hoặc không gian làm việc khác sẽ chuyển nó sang đó.
- Những người chưa kết nối chỉ nhận một ghi chú ngắn về cách kết nối hoặc đăng ký, không có gì khác.

Máy chủ tự lưu trữ có thể chạy bot dùng chung của riêng mình, với cùng quy trình đăng ký theo quy định riêng của máy chủ đó (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` để tắt). Tạo bot bằng @BotFather và đặt `TELEGRAM_HOSTED_BOT_TOKEN` cùng `TELEGRAM_HOSTED_WEBHOOK_SECRET` (bất kỳ chuỗi ngẫu nhiên nào dài từ 16 ký tự trở lên). Nếu không có chúng, hãy kết nối bot của riêng bạn cho từng bot như bên dưới.

## Gửi email cho Casama: get@casama.app

Trên Casama Cloud, bạn cũng có thể bắt đầu bằng email. Viết tới **get@casama.app** về bất cứ điều gì, từ bất kỳ ứng dụng thư nào. Không cần cài đặt gì.

1. Casama trả lời một lần, trong cùng chuỗi thư, kèm nút **Thiết lập tài khoản của tôi**.
2. Chạm vào nút đó, rồi chạm **Thiết lập tài khoản của tôi** trên trang vừa mở. Casama tạo tài khoản của bạn, một không gian làm việc đầu tiên và một bot tên Casama, rồi trả lời email bạn đã gửi.
3. Sau đó, cứ viết tới get@casama.app bất cứ lúc nào. Thư từ địa chỉ của bạn được gửi tới chat Chung với Casama, cùng chat như trong ứng dụng, và câu trả lời quay về qua email. Tệp bạn đính kèm sẽ đi cùng, và tệp bot tạo ra được đính kèm vào câu trả lời.

Đã có tài khoản Casama? Hãy viết từ địa chỉ email của tài khoản đó. Khi đó Casama trả lời kèm nút **Kết nối**; chạm một lần là địa chỉ đó được kết nối.

- **Bot khác:** bắt đầu tiêu đề hoặc dòng đầu tiên bằng tên của bot, như `@Max what's on today?`.
- **Phê duyệt:** khi bot cần bạn đồng ý, yêu cầu sẽ chờ trong ứng dụng. Trả lời "yes" qua email không phê duyệt gì cả.
- **Ai được trả lời:** Casama chỉ trả lời thư có tên miền gửi xác nhận điều đó (SPF, DKIM hoặc DMARC), không bao giờ trả lời thư tự động hay danh sách thư, và gửi tối đa một email thiết lập mỗi ngày (ba email mỗi tuần) tới một địa chỉ. Không ai có thể khiến Casama gửi thư tới một địa chỉ mà họ chỉ gõ vào.
- **Danh sách chờ:** khi danh sách chờ của Casama Cloud đang bật, lần chạm sẽ đưa địa chỉ mới vào danh sách chờ. Casama gửi email kèm liên kết mới khi bạn được vào. Ghi mã mời vào tiêu đề thư đầu tiên để không phải xếp hàng.
- **Dừng:** trả lời `stop` cho bất kỳ email nào của Casama, hoặc viết cho bộ phận hỗ trợ để ngắt kết nối địa chỉ.

Máy chủ tự lưu trữ có dịch vụ thư lưu trữ sẵn có thể cung cấp điều tương tự: đặt `EMAIL_SIGNUP_NAME` (ví dụ `get`) và tùy chọn `EMAIL_SIGNUP_DAILY_MAX` (số email thiết lập mỗi ngày, mặc định 300).

## WhatsApp (Agent cá nhân)

Kết nối tài khoản WhatsApp của bạn với bot bằng tính năng **Agent bên thứ ba** có sẵn trong WhatsApp ([Trợ giúp WhatsApp](https://faq.whatsapp.com/1022679690578731/)). Bạn không cần tài khoản Meta Business, ID số điện thoại hay URL webhook công khai:

1. Trong WhatsApp, vào **Cài đặt** → **Agent** → **Thêm agent**, đặt tên cho agent (và thêm ảnh nếu muốn), rồi chạm **Thêm**. *(Có ở các quốc gia được hỗ trợ; tối đa 5 agent cho mỗi tài khoản WhatsApp.)*
2. Mở cuộc trò chuyện với agent mới, chạm **Thông tin cuộc trò chuyện** → **Khóa API**, rồi sao chép khóa.
3. Trong Casama, mở bot → **Hồ sơ bot** → **Nâng cao** → **Ứng dụng chat** → **Kết nối WhatsApp**, dán khóa API, rồi chạm **Kết nối WhatsApp**.
4. Nhắn tin cho agent mới trong WhatsApp.

Sau đó:

- Chỉ bạn mới nhắn tin được cho agent (trò chuyện 1:1, không có nhóm). Tin nhắn của bạn vào chat **Chung** của bot, và câu trả lời chỉ quay về WhatsApp với những tin nhắn bạn gửi từ WhatsApp.
- Ảnh, âm thanh, video và tài liệu đều gửi được theo cả hai chiều (tối đa 5 MB cho ảnh, 16 MB cho các tệp khác).
- Khi một bước cần bạn phê duyệt, Casama gửi cho bạn một thông báo đẩy và một ghi chú ngắn trong WhatsApp để bạn xem lại trong ứng dụng.
- Nếu bạn tạo lại khóa trong WhatsApp hoặc cài lại WhatsApp, hãy mở kênh WhatsApp trong **Ứng dụng chat** và chạm **Cập nhật khóa API**.
- **Lưu ý về quyền riêng tư:** Meta quản lý thay agent các cuộc trò chuyện với agent bên thứ ba, và những cuộc trò chuyện này không được mã hóa đầu cuối.

Cần số doanh nghiệp cho nhiều khách hàng? Chạm **+** trong **Ứng dụng chat**, chọn **WhatsApp**, rồi chuyển sang **Business Cloud API (webhook)**.

## Casama trong Messenger

Trên Casama Cloud, bạn cũng có thể nhắn tin cho Trang Facebook của Casama trong Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama cho biết đây là trợ lý AI và hỏi địa chỉ email của bạn.

1. Gửi địa chỉ email trong chat. Casama gửi cho bạn một liên kết có hiệu lực 15 phút: **Thiết lập tài khoản của tôi** với địa chỉ mới, **Kết nối** với địa chỉ đã có tài khoản. Câu trả lời trong chat giống nhau trong cả hai trường hợp.
2. Chạm vào nút trên trang mà liên kết mở ra. Casama tạo tài khoản nếu cần và kết nối tài khoản Messenger của bạn.
3. Sau đó, tin nhắn của bạn được gửi tới chat Chung với bot, và câu trả lời của bot quay về trong Messenger. Ảnh và tệp hoạt động theo cả hai chiều.

- Bắt đầu tin nhắn bằng **@Name** để gửi một lần cho bot khác.
- Phê duyệt chờ trong ứng dụng. Gửi **stop** hoặc **disconnect** để ngắt kết nối.
- Messenger chỉ cho phép Trang trả lời trong vòng 24 giờ kể từ tin nhắn cuối cùng của bạn, nên tin chủ động và cảnh báo không được gửi tới Messenger.
- Một tài khoản Messenger thuộc về một tài khoản Casama. Kết nối từ tài khoản khác sẽ chuyển nó sang đó.

Máy chủ tự lưu trữ có thể chạy bot Trang của riêng mình: tạo một ứng dụng Meta có sản phẩm Messenger, kết nối một Trang, và đặt `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` và `MESSENGER_HOSTED_VERIFY_TOKEN` (bất kỳ chuỗi ngẫu nhiên nào dài từ 16 ký tự trở lên). Trỏ webhook của ứng dụng tới `https://<your server>/hooks/messenger/hosted` với token xác minh đó, đăng ký nhận `messages` và `messaging_postbacks`.

## Cách hoạt động

- Mỗi ứng dụng chat được kết nối với một bot.
- Bot chỉ trả lời những người trong danh sách **Người gửi được phép** của ứng dụng chat. Tin nhắn từ bất kỳ ai khác không được trả lời và được ghi trong **Hoạt động** của ứng dụng chat là "Đã bỏ qua: không có trong danh sách cho phép".
- Mỗi chuỗi tin nhắn bên ngoài trở thành một cuộc trò chuyện Casama, có tiêu đề gồm tên ứng dụng và người gửi hoặc chủ đề, như "Telegram: Ana". Các tin nhắn tiếp theo trong chuỗi đó tiếp tục cùng cuộc trò chuyện.
- Mỗi tin nhắn đến bot kèm tiền tố cho biết nguồn gốc, như `(Telegram, from Ana)`, và bắt đầu một lượt chạy. Khi bot nói gì đó trước khi bắt đầu làm việc ("Đang làm đây, mình cắt ảnh ngay."), dòng đó được gửi vào chuỗi tin nhắn ngay; khi lượt chạy kết thúc, câu trả lời cuối cùng sẽ theo sau. Chuỗi email là ngoại lệ: email chỉ nhận câu trả lời hoàn chỉnh cuối cùng (kèm tệp đính kèm), cùng một email ngắn kiểu "đang xử lý" nếu công việc chạy lâu hơn 60 giây.
- Nếu một ứng dụng gửi cùng một tin nhắn hai lần (ví dụ Slack thử lại sau vài giây), bot chỉ trả lời một lần.
- Cuộc trò chuyện thuộc về người đã kết nối ứng dụng chat, và lượt chạy hành động thay cho người đó. Người đó thấy các chat này trong ứng dụng.

## Kết nối ứng dụng chat

Bạn cần có quyền quản lý bot để kết nối ứng dụng chat.

1. Mở bot, rồi **Hồ sơ bot** → **Nâng cao** → **Ứng dụng chat**.
2. Chạm **Kết nối ứng dụng chat**.
3. Chọn **Ứng dụng** và đặt **Tên** cho kết nối.
4. Dán thông tin xác thực từ phần cài đặt dành cho nhà phát triển của ứng dụng (xem bảng bên dưới). Chúng được lưu dưới dạng mã hóa và không bao giờ hiển thị lại.
5. Trong **Người gửi được phép**, thêm mỗi dòng một mục: địa chỉ email (hoặc `*@example.com` cho cả một tên miền), số điện thoại, hoặc ID người dùng. Bạn có thể để trống và thêm người sau; cho đến lúc đó bot không trả lời ai cả.
6. Chạm **Thêm**.
7. Casama hiển thị **Địa chỉ webhook**. Dán địa chỉ này vào phần cài đặt webhook của ứng dụng. Telegram là ngoại lệ: Casama tự đặt webhook cho bạn.

| Ứng dụng       | Bạn dán gì                                                                  | Webhook đặt ở đâu                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Token của bot** từ @BotFather                                                   | Tự động đặt                                          |
| Email     | **Địa chỉ email**, **Khóa API** của Resend, và **Mã bí mật ký** của webhook     | Một webhook inbound của Resend cho email nhận được                |
| SMS       | **Số điện thoại**, **Account SID** và **Auth token** của Twilio                     | Webhook tin nhắn đến của số điện thoại trong Twilio            |
| Slack     | **Token của bot** và **Mã bí mật ký**                                            | Request URL của Event Subscriptions, đăng ký nhận `message.im`, `app_mention`, `reaction_added` và `reaction_removed` |
| WhatsApp  | **Phone number ID**, **Access token** và **App secret** từ Cloud API      | Callback URL của webhook Meta, kèm **Token xác minh**       |
| Messenger | **Token truy cập trang** và **App secret**                                        | Callback URL của webhook Meta, kèm **Token xác minh**       |
| Feishu    | **App ID**, **App secret**, **Khóa mã hóa** và **Token xác minh**          | Request URL đăng ký sự kiện của ứng dụng                   |
| iMessage  | Không cần gì; chọn **Mac** của bạn                                                      | Không có                                                       |
| Microsoft Teams | **App ID** và client secret (**App secret**) của bot Azure             | Messaging endpoint của bot Azure                         |
| Discord   | **App ID** (application id), **Khóa công khai** và **Token của bot**                   | Interactions Endpoint URL của ứng dụng                |
| Linear    | **ID người dùng của bot trong trình theo dõi**, một **Khóa API** và **Mã bí mật ký** của webhook | Một webhook Linear cho issue và bình luận           |
| Jira      | **Địa chỉ trang web (https://…)**, **Email tài khoản**, **ID người dùng của bot trong trình theo dõi**, một **Khóa API** (API token) và **Mã bí mật ký** của webhook | Một webhook Jira cho các sự kiện tạo issue, cập nhật issue và tạo bình luận |

Với WhatsApp và Messenger, Casama tạo một **Token xác minh** cho phần thiết lập của Meta và chỉ hiển thị một lần, ngay sau khi bạn kết nối. Hãy sao chép ngay lúc đó.

Yêu cầu từ mỗi ứng dụng đều được kiểm tra trước khi có bất cứ điều gì xảy ra: secret token của Telegram, chữ ký kiểu Svix trên email, chữ ký của Twilio trên SMS, yêu cầu có chữ ký của Slack, `X-Hub-Signature-256` của Meta, chữ ký yêu cầu của Feishu, token có chữ ký của Microsoft trên Teams, chữ ký Ed25519 của Discord, `Linear-Signature` và `X-Hub-Signature` của Jira. Yêu cầu không qua được kiểm tra sẽ bị từ chối. Feishu phải được đặt khóa mã hóa; Casama sẽ giải mã tin nhắn của Feishu.

::: tip
Không chắc ID của người gửi trông thế nào? Kết nối khi để trống **Người gửi được phép**, rồi nhờ họ nhắn tin cho bot. Tin nhắn sẽ hiện trong **Hoạt động** dưới dạng bị bỏ qua, kèm ID của họ. Chạm **Cho phép** trên tin nhắn đó để thêm họ vào **Người gửi được phép**.
:::

## Người gửi được phép

Việc so khớp là chính xác và không phân biệt chữ hoa chữ thường. `*@example.com` khớp với mọi địa chỉ email thuộc tên miền đó.

| Ứng dụng       | Dùng                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | ID người dùng Telegram dạng số của người đó                                  |
| Email     | Địa chỉ email của họ, hoặc `*@example.com`                                |
| SMS       | Số điện thoại của họ theo định dạng quốc tế, như `+13125550123`     |
| Slack     | ID người dùng Slack của họ                                                    |
| WhatsApp  | Số WhatsApp của họ theo cách Meta gửi: chỉ gồm chữ số, không có `+`            |
| Messenger | ID người gửi theo phạm vi trang của họ                                            |
| Feishu    | Open id của họ                                                          |
| iMessage  | Số điện thoại hoặc địa chỉ email họ dùng để nhắn tin                    |
| Microsoft Teams | Object id Microsoft Entra của họ                                  |
| Discord   | ID người dùng Discord của họ                                                  |
| Linear    | ID người dùng Linear của họ                                                   |
| Jira      | Account id Atlassian của họ                                             |

Để đổi danh sách sau này, chạm vào ứng dụng chat trên màn hình **Ứng dụng chat**, sửa **Người gửi được phép** và chạm **Lưu**.

Với ứng dụng chat email tự mang, người gửi được phép được so khớp theo dòng From. Webhook của Resend không kèm kết quả kiểm tra người gửi, nên Casama đọc kết quả mà API nhận email của Resend báo khi lấy nội dung thư, và bot ghi trong Hoạt động khi không xác nhận được tên miền của người gửi. [Địa chỉ lưu trữ sẵn](/guide/bot-email) của bot thì từ chối thư chưa được xác nhận thay vì chỉ đánh dấu.

## Chuỗi tin nhắn và câu trả lời

| Ứng dụng       | Mỗi cuộc trò chuyện theo                                         | Câu trả lời được gửi lại thế nào                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Chat, hoặc từng chủ đề trong nhóm có chủ đề                   | Một tin nhắn trong cùng chat, cùng chủ đề |
| Email     | Người gửi cộng tiêu đề (bỏ qua `Re:` và `Fwd:`)           | Một email trả lời có `Re:` và header nối chuỗi thư |
| SMS       | Số điện thoại                                                 | Một tin nhắn văn bản                                |
| Slack     | Chuỗi tin nhắn Slack                                                 | Một câu trả lời trong chuỗi đó                        |
| WhatsApp  | Số điện thoại                                                 | Một tin nhắn WhatsApp                            |
| Messenger | Người gửi                                                       | Một tin nhắn Messenger                           |
| Feishu    | Chat                                                         | Một tin nhắn trong cùng chat                    |
| iMessage  | Định danh                                                       | Một iMessage từ máy Mac của bạn                     |
| Microsoft Teams | Cuộc trò chuyện trong chat hoặc kênh Teams                     | Một câu trả lời trong cùng cuộc trò chuyện              |
| Discord   | Kênh                                                      | Một câu trả lời cho lệnh `/ask`, hoặc một tin nhắn trong kênh sau 15 phút |
| Linear    | Issue                                                        | Một bình luận trên issue                        |
| Jira      | Issue                                                        | Một bình luận trên issue                        |

Câu trả lời được gửi theo định dạng riêng của từng ứng dụng, nên chữ đậm, liên kết, danh sách và mã hiển thị đúng thay vì ký tự `**` và `#` thô: Telegram và email nhận văn bản định dạng, Slack và WhatsApp nhận ký hiệu riêng của chúng, Jira nhận định dạng tài liệu của Jira, còn SMS, iMessage, Messenger và Feishu nhận văn bản thuần gọn gàng với liên kết viết dạng "văn bản (url)". Discord, Teams và Linear hiển thị Markdown nguyên dạng. Bảng được chuyển thành văn bản căn chỉnh ở những ứng dụng không hỗ trợ bảng.

Trong lúc bot làm việc, Telegram và Messenger hiển thị bot đang gõ. Trong Telegram, biểu cảm 👀 trên tin nhắn của bạn cho biết tin nhắn đã đến (Slack cũng tương tự với biểu cảm đôi mắt).

Câu trả lời dài được gửi thành nhiều phần, ngắt ở đoạn, dòng, câu hoặc từ, nên không có gì bị cắt mất. Mỗi phần vừa với giới hạn của ứng dụng: 1.600 ký tự trên SMS, 2.000 trên Messenger và Discord, 4.096 trên Telegram và WhatsApp, 10.000 trên Feishu, 25.000 trên Teams, 39.000 trên Slack, 30.000 trên Jira và 50.000 trên Linear.

## Tệp, ảnh và tin nhắn thoại

Tệp được gửi theo cả hai chiều, giống như trong ứng dụng Casama.

- **Từ bot:** hình ảnh, video, âm thanh và tệp đi kèm câu trả lời được đưa vào chat sau phần văn bản, dưới dạng ảnh, video và tài liệu ở những ứng dụng hỗ trợ. Điều này bao gồm nội dung đa phương tiện bot tạo ra và tệp trên máy tính của bot mà câu trả lời liên kết tới. Với một tệp và câu trả lời ngắn, văn bản được dùng làm chú thích của tệp. Mỗi câu trả lời gửi tối đa 10 tệp.
- **Khi ứng dụng không nhận được tệp** (quá lớn, loại tệp bị từ chối, hoặc hơn 10 tệp), bot sẽ gửi liên kết tới tệp đó, kèm tên và kích thước. SMS gửi ảnh tối đa 5 MB qua MMS và mọi thứ khác dưới dạng liên kết. Teams hiển thị ảnh tối đa 1 MB trong chat và gửi các tệp khác dưới dạng liên kết.
- **Đến bot:** ảnh, tệp và tin nhắn thoại mọi người gửi được lưu như tệp đính kèm trong ứng dụng, để bot có thể xem ảnh hoặc đọc PDF. Mỗi tệp tối đa 25 MB (giới hạn riêng của Telegram cho bot là 20 MB), tối đa 10 tệp mỗi tin nhắn, và được tính vào hạn mức tệp đính kèm hằng ngày (300 tệp và 1 GB) của người đã kết nối ứng dụng chat. Tệp không gửi qua được vẫn đến bot dưới dạng ghi chú cho biết tệp nào và lý do. Nhãn dán, vị trí và danh bạ chưa được chuyển tiếp.
- **Tin nhắn thoại** cũng được chuyển thành văn bản khi không gian làm việc có thể chép lời, để bot trả lời đúng điều đã nói.
- **Trên Discord**, thêm cho slash command một tùy chọn đính kèm không bắt buộc để gửi tệp cho bot.

Bot được báo đang ở ứng dụng chat nào, và tệp của bot sẽ được gửi tới đó.

**Về liên kết:** liên kết tệp dùng được với bất kỳ ai có nó, không cần đăng nhập, trong 7 ngày. Liên kết chỉ được gửi tới đúng chat mà nó được tạo ra. Xóa tệp trong Casama sẽ làm các liên kết của tệp ngừng hoạt động.

Nếu không gửi được câu trả lời, lỗi sẽ hiện trên ứng dụng chat trong danh sách và trong **Hoạt động** của ứng dụng đó.

## Biểu cảm

Biểu cảm hoạt động theo cả hai chiều trên Telegram, Slack và WhatsApp:

- **Chiều vào:** khi một người trong danh sách được phép bày tỏ biểu cảm với một tin nhắn trong ứng dụng chat, biểu cảm đó hiện trên tin nhắn tương ứng trong chat Casama, dưới tên của họ trong ứng dụng chat. Bot thấy biểu cảm vào lần tới làm việc trong chat. Gỡ biểu cảm ở đó cũng gỡ trong Casama. Biểu cảm với tin nhắn gửi trước khi có tính năng này không được khớp.
- **Chiều ra:** khi bot bày tỏ biểu cảm với một tin nhắn, biểu cảm được thêm vào cùng tin nhắn trong ứng dụng chat. Telegram chỉ cho phép bộ emoji biểu cảm riêng: 😂 được gửi thành 🤣 và 😮 thành 😱, còn emoji không có gì gần giống sẽ không được gửi tới đó (vẫn hiện trong Casama).

Ghi chú cho từng ứng dụng:

- **Telegram:** trong nhóm, biểu cảm chỉ đến được bot khi bot là quản trị viên. Ứng dụng chat kết nối trước khi có tính năng biểu cảm sẽ được chuyển đổi vào lần tới có tin nhắn đến.
- **Slack:** ứng dụng Slack của riêng bạn cần scope `reactions:read` và các bot event `reaction_added` và `reaction_removed`. Ứng dụng Slack của Casama có yêu cầu các quyền này; không gian làm việc đã cài trước đó cần cài lại.
- **WhatsApp:** biểu cảm đến dưới dạng tin nhắn biểu cảm của WhatsApp; không cần thiết lập gì.

Discord, Messenger, Teams, Feishu, iMessage, email, SMS, Linear và Jira không chuyển tiếp biểu cảm.

## Bot nhắn trước

Bot có thể bắt đầu một tin nhắn mới qua một trong các ứng dụng chat của mình, ví dụ để báo bạn rằng một việc dài đã xong. Bot chỉ nhắn được cho những người trong danh sách được phép của ứng dụng chat đó, và gửi tin là hành động rủi ro cao, nên ở mức tự chủ mặc định bot sẽ hỏi bạn trước. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

## Quy trình theo tin nhắn

Quy trình có thể bắt đầu khi có tin nhắn phù hợp đến. Lọc theo ứng dụng chat, người gửi (dùng được `*@example.com`), tiêu đề hoặc nội dung tin nhắn. Nếu không lọc theo người gửi, quy trình chỉ nghe những người trong danh sách được phép của ứng dụng chat. Nếu có, quy trình cũng nghe người gửi đó dù họ không có trong danh sách: ví dụ, một quy trình có thể lưu mọi hóa đơn mà nhà cung cấp gửi qua email, dù nhà cung cấp đó không chat được với bot. Tin nhắn đã khởi động quy trình sẽ không được trả lời thêm. Trong bảng quy trình, chọn **Tin nhắn**. Xem [Quy trình](/guide/routines).

## Phê duyệt trong chat

Khi lượt chạy bắt đầu từ Telegram, Slack hoặc Discord cần bạn phê duyệt, yêu cầu cũng được đăng trong chat kèm nút **Phê duyệt** và **Từ chối**. Chỉ những người trong danh sách được phép của ứng dụng chat mới nhấn được; quyết định được tính là của người đã kết nối ứng dụng chat, và các nút được thay bằng thông tin ai đã phê duyệt hoặc từ chối. Thông báo thông thường và thẻ trong ứng dụng vẫn hoạt động. Trên Telegram không cần thiết lập gì: Casama tự yêu cầu Telegram gửi các lần nhấn nút. Trên Discord, các lần nhấn đến cùng Interactions Endpoint URL với các lệnh.

## Slack

Trong Slack, mọi người có thể nhắn trực tiếp cho bot hoặc @nhắc bot trong một kênh. Phần nhắc tên được bỏ đi trước khi bot đọc tin nhắn. Biểu cảm đôi mắt trên tin nhắn cho biết tin nhắn đã đến.

Khi lượt chạy bắt đầu từ một chuỗi tin nhắn Slack cần bạn phê duyệt, yêu cầu cũng được đăng trong chuỗi đó kèm nút **Phê duyệt** và **Từ chối**. Chỉ những người trong danh sách được phép của ứng dụng chat mới nhấn được; quyết định được tính là của người đã kết nối ứng dụng chat, và tin nhắn sau đó cho biết ai đã phê duyệt hoặc từ chối. Thông báo thông thường và thẻ trong ứng dụng vẫn hoạt động. Khi bạn quyết định trong ứng dụng Casama (hoặc yêu cầu hết thời gian), chuỗi tin nhắn sẽ nhận một dòng cho biết điều đó, chẳng hạn "Approved in Casama by Oliver." Các bước rủi ro cao không bao giờ có nút trong ứng dụng chat: chúng được quyết định trong Casama.

Ứng dụng chat không hiển thị được các thẻ mà bot vẽ trong ứng dụng Casama. Khi câu trả lời của bot có thẻ, ứng dụng chat sẽ nhận phần chữ thay thế: câu hỏi, các lựa chọn đánh chữ cái, và cách trả lời.

Để dùng các nút với ứng dụng Slack của riêng bạn, bật **Interactivity** trong cài đặt ứng dụng Slack và đặt request URL thành **Địa chỉ webhook** kèm theo `/interact`. Cấp cho bot token các scope `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` và `reactions:write`, và đăng ký các bot event `app_mention`, `message.im`, `reaction_added` và `reaction_removed`.

### Cài ứng dụng Slack của Casama

Máy chủ có thể chạy ứng dụng Slack của riêng mình, để mọi người kết nối Slack chỉ với một cú nhấp thay vì dán bot token. Người vận hành máy chủ đăng ký ứng dụng Slack và đặt `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` và `SLACK_SIGNING_SECRET`. Các địa chỉ của ứng dụng Slack, trên địa chỉ API công khai của máy chủ, là:

| Cài đặt Slack              | Địa chỉ                |
| -------------------------- | ---------------------- |
| OAuth redirect URL         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| Interactivity request URL  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` trả về địa chỉ đăng nhập của Slack. Sau khi bạn chấp thuận trong Slack, ứng dụng chat được tạo cho bot đó, với bạn trong danh sách được phép. Mỗi không gian làm việc Slack nói chuyện với một bot Casama qua ứng dụng của máy chủ; cài lại cho một bot khác của bạn sẽ chuyển nó sang bot đó. Nếu không gian làm việc Slack đã nói chuyện với bot của người khác (tài khoản khác, hoặc của đồng đội), việc cài đặt bị từ chối và không có gì thay đổi: họ phải gỡ Slack khỏi ứng dụng chat của bot họ trước. Nếu không có các cài đặt đó, yêu cầu sẽ trả lời rằng máy chủ không có ứng dụng Slack, và bạn kết nối ứng dụng Slack của riêng mình bằng bot token như trên. Trong ứng dụng, đó là nút **Thêm vào Slack** ở đầu mục **Ứng dụng chat** của bot. Manifest ứng dụng Slack dựng sẵn nằm trong `infra/slack/` của kho mã.

Ban đầu chỉ bạn mới được nói chuyện với bot. Thêm ID người dùng Slack của đồng đội vào danh sách được phép, hoặc mở ứng dụng chat và bật **Mọi người trong không gian làm việc Slack này**: khi đó mọi người trong không gian làm việc Slack đó đều nói chuyện được với bot, nhưng khách từ không gian làm việc khác trong kênh dùng chung (Slack Connect) thì không. Nút phê duyệt vẫn chỉ hoạt động với những người trong danh sách được phép.

## Microsoft Teams

Mọi người nhắn tin cho bot trong chat và kênh Teams. Trong kênh, hãy @nhắc bot; phần nhắc tên được bỏ đi trước khi bot đọc tin nhắn.

1. Trong Azure, tạo một Azure bot và một client secret cho nó.
2. Trong Casama, kết nối **Microsoft Teams** bằng **App ID** của bot và client secret làm **App secret**.
3. Dán **Địa chỉ webhook** làm messaging endpoint của Azure bot, và thêm kênh Teams vào Azure bot.

## Discord

### Bot Discord của Casama

Trên Casama Cloud, bạn không cần ứng dụng Discord của riêng mình. Casama vận hành một ứng dụng cho tất cả mọi người.

1. Mở **Cài đặt** → **Ứng dụng chat** → **Kết nối Discord**, hoặc **Ứng dụng chat** của một bot → **Dùng bot Discord của Casama**.
2. Trang đăng nhập Discord mở trong trình duyệt. Cho phép Casama. Việc này thêm các lệnh của Casama vào tài khoản Discord của bạn; nó không thêm bot vào máy chủ Discord nào.
3. Bot Casama sẽ gửi cho bạn một tin nhắn trực tiếp. Trả lời ở đó như khi nói chuyện với một người.

Hoặc bắt đầu trong Discord: thêm Casama vào tài khoản Discord bằng [liên kết cài đặt](https://discord.com/oauth2/authorize?client_id=1575022225692827819) (hoặc **Add App** trên hồ sơ của bot Casama), rồi gửi cho bot địa chỉ email của tài khoản Casama, trong tin nhắn trực tiếp hoặc làm câu hỏi của `/ask`. Casama gửi một liên kết tới địa chỉ đó; mở liên kết và chạm **Kết nối** trong vòng 15 phút. Bot trả lời giống nhau dù địa chỉ đó có tài khoản hay không.

#### Mới dùng Casama?

Bạn có thể đăng ký từ Discord mà không cần ứng dụng. Gửi địa chỉ email cho bot Casama theo cách tương tự. Liên kết Casama gửi qua email sẽ thiết lập tài khoản cho bạn: chạm **Thiết lập tài khoản của tôi** và Casama tạo tài khoản, một không gian làm việc đầu tiên và một bot đầu tiên tên Casama, rồi kết nối tài khoản Discord này với bạn. Khi danh sách chờ của Casama Cloud đang bật, liên kết không kèm lời mời sẽ thêm địa chỉ của bạn vào [danh sách chờ](https://casama.ai/waitlist); Casama gửi email khi bạn được vào, và khi đó bạn gửi lại email cho bot. Bot gửi tối đa 3 email mỗi giờ tới một tài khoản Discord và 3 email mỗi ngày tới một địa chỉ, và không gửi tới địa chỉ dùng một lần.

Tin nhắn của bạn được gửi tới chat **Chung**, cùng chat như trong ứng dụng. Bạn cũng có thể dùng **/ask** ở bất cứ đâu trong Discord (một máy chủ, một DM khác): chỉ bạn thấy câu trả lời trừ khi bạn bật tùy chọn **share** của lệnh. Bắt đầu tin nhắn bằng **@Name** để gửi một lần cho bot khác. **/bots** chọn bot bạn nói chuyện, **/stop** dừng việc bot đang làm, **/help** liệt kê các lệnh và **/disconnect** ngắt kết nối Discord. Khi bot cần bạn đồng ý, nút **Phê duyệt** và **Từ chối** sẽ hiện trong DM. Lượt chạy bắt đầu từ Discord luôn hỏi, kể cả khi không gian làm việc đang bật Toàn quyền truy cập.

Một tài khoản Discord thuộc về một tài khoản Casama; kết nối lại từ tài khoản khác sẽ chuyển nó sang đó. Nếu Discord không cho bot nhắn tin cho bạn trước (đôi khi cần có chung một máy chủ Discord), `/ask` vẫn hoạt động, và thêm Casama vào tài khoản của bạn bằng liên kết cài đặt sẽ giúp bot liên lạc được với bạn.

Để cung cấp điều tương tự trên máy chủ của riêng bạn, hãy đăng ký một ứng dụng Discord (các bước có trong `infra/discord/` của kho mã) và đặt `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` và `DISCORD_BOT_TOKEN` trên API và worker. Worker giữ một kết nối Gateway mở cho tin nhắn trực tiếp; khi có nhiều worker, chỉ một worker giữ kết nối đó.

### Ứng dụng Discord của riêng bạn

Discord chỉ gửi tin nhắn thông thường tới bot giữ một kết nối trực tiếp luôn mở, điều mà máy chủ webhook không làm. Vì vậy, mọi người nói chuyện với bot của riêng bạn qua một slash command, như `/ask`, với một tùy chọn văn bản cho câu hỏi.

1. Trong Discord Developer Portal, sao chép **Application ID** và **Public key** của ứng dụng, cùng token của bot.
2. Trong Casama, kết nối **Discord** bằng các giá trị đó làm **App ID**, **Khóa công khai** và **Token của bot**.
3. Dán **Địa chỉ webhook** làm **Interactions Endpoint URL** của ứng dụng.
4. Đăng ký một slash command cho ứng dụng với một tùy chọn kiểu chuỗi.

Discord hiển thị "thinking…" trong lúc bot làm việc. Câu trả lời sẽ phản hồi lệnh nếu sẵn sàng trong vòng 15 phút, nếu không sẽ đến dưới dạng tin nhắn trong kênh.

## Giao issue Linear hoặc Jira cho bot

Kết nối Linear hoặc Jira như một ứng dụng chat và bạn có thể giao cho bot một issue như giao cho đồng đội.

- **Giao issue** cho người dùng trong trình theo dõi đại diện cho bot, hoặc tạo issue đã giao sẵn. Bot bắt đầu làm việc với tiêu đề và mô tả của issue.
- **Bình luận** trên issue bot đang giữ để tiếp tục cuộc trò chuyện. Mỗi issue là một cuộc trò chuyện Casama, nên bot giữ được ngữ cảnh.
- **Câu trả lời của bot** được đăng thành bình luận trên issue. Các thay đổi do chính bot thực hiện bị bỏ qua, nên bot không trả lời bình luận của chính mình.

Người giao issue hoặc bình luận cần có trong danh sách **Người gửi được phép**, theo ID người dùng Linear hoặc account id Atlassian của họ.

### Linear

1. Tạo một người dùng Linear cho bot và sao chép ID người dùng của nó. Tạo một **Khóa API** cá nhân cho người dùng đó; bot bình luận bằng khóa này.
2. Trong cài đặt của Linear, thêm một webhook cho **Issues** và **Comments** trỏ tới **Địa chỉ webhook**, và sao chép signing secret của nó.
3. Trong Casama, kết nối **Linear** bằng **ID người dùng của bot trong trình theo dõi**, **Khóa API** và **Mã bí mật ký**.

### Jira Cloud

1. Tạo một tài khoản Atlassian cho bot và một API token cho tài khoản đó.
2. Trong Casama, kết nối **Jira** bằng **Địa chỉ trang web (https://…)** của bạn, **Email tài khoản** của tài khoản bot, account id của nó làm **ID người dùng của bot trong trình theo dõi**, API token làm **Khóa API**, và một **Mã bí mật ký** do bạn tự đặt.
3. Trong cài đặt hệ thống của Jira, thêm một webhook tới **Địa chỉ webhook** với mã bí mật đó, cho các sự kiện tạo issue, cập nhật issue và tạo bình luận.

Bot không chuyển trạng thái của issue trong lúc làm việc; bot cho biết tiến độ trong bình luận.

Để bot dùng Linear hoặc Jira như một công cụ (tìm issue, tạo issue mới), hãy kết nối ứng dụng từ [Ứng dụng và kết nối](/guide/connections).

## iMessage

iMessage không có API cho bot, nên chính máy Mac của bạn làm việc này qua ứng dụng máy tính.

1. Trên máy Mac, mở ứng dụng máy tính và bật **Dùng máy tính này cho bot**.
2. Trong **Những việc bot được làm**, cho phép **Tin nhắn (iMessage)**.
3. Cấp Quyền truy cập đầy đủ vào ổ đĩa cho ứng dụng máy tính trong Cài đặt hệ thống của macOS, để ứng dụng đọc được Tin nhắn.
4. Trong **Ứng dụng chat** của bot, kết nối **iMessage** và chọn **Mac** của bạn.

Máy Mac của bạn đọc tin nhắn mới và gửi câu trả lời qua Tin nhắn. Casama kiểm tra tin nhắn mới mỗi phút. Lần kiểm tra đầu tiên chỉ lấy mốc bắt đầu, nên tin nhắn cũ không bao giờ được trả lời. Chỉ tin nhắn một-một được đọc; chat nhóm được bỏ qua. Chỉ chủ sở hữu máy Mac mới kết nối được, và chỉ những bot được phép trên máy Mac đó mới dùng được. Ảnh và tệp đi theo cả hai chiều khi máy Mac có ứng dụng máy tính mới nhất; trước đó, tệp của bot đến dưới dạng liên kết. Xem [Máy tính của bạn](/guide/companion).

## Quản lý ứng dụng chat

Trên màn hình **Ứng dụng chat**:

- Dùng công tắc bên cạnh ứng dụng chat để tắt và bật.
- Chạm vào một ứng dụng chat để xem **Địa chỉ webhook**, sửa **Người gửi được phép**, và đọc **Hoạt động** của nó: đã trả lời, đã gửi, đã khởi động quy trình, đã bỏ qua hoặc thất bại. Chạm **Cho phép** trên tin nhắn bị bỏ qua để cho người gửi đó vào.
- Chạm **Ngắt kết nối** để gỡ bỏ. Thông tin xác thực đã lưu sẽ bị xóa.

## Giới hạn

- Feishu chưa có cài đặt một cú nhấp. Slack chỉ có trên máy chủ chạy ứng dụng Slack của riêng mình, và hiện chỉ qua API.
- Nút phê duyệt chỉ có trên Telegram và Slack. Ở nơi khác, phê duyệt đến trong ứng dụng như bình thường.
- Trên Discord, bot chỉ nghe slash command của mình, không nghe tin nhắn thông thường.
- Chưa hỗ trợ chat nhóm trên WhatsApp và iMessage.
- iMessage cần máy Mac của bạn bật, với ứng dụng máy tính đang chạy.
- Các bộ chuyển đổi tuân theo tài liệu công khai của từng nhà cung cấp và đã được thử nghiệm với bản giả lập, chưa thử với mọi nhà cung cấp thật. Teams và Discord mới chỉ được thử với các yêu cầu thử nghiệm có chữ ký.
- Nếu máy chủ của bạn nằm sau proxy, hãy đặt `PUBLIC_API_URL` để chữ ký và địa chỉ webhook dùng địa chỉ công khai của bạn. Xem [Cấu hình](/self-hosting/configuration).

## Liên quan

- [Địa chỉ email của bot](/guide/bot-email)
- [Chat](/guide/chat)
- [Quy trình](/guide/routines)
- [Máy tính của bạn](/guide/companion)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Giọng nói và cuộc gọi](/guide/voice)
