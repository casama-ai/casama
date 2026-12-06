# Dùng máy chủ trên điện thoại (Casama Link)

Máy chủ Casama trên máy Mac hoặc PC của bạn thường chỉ phản hồi trên chính máy tính đó. Casama Link cho nó một địa chỉ `https://` mà điện thoại của bạn truy cập được từ bất cứ đâu, không cần tên miền, không cần cài đặt router và không cần mở cổng. Bạn đăng nhập trên điện thoại bằng cách quét mã, và thông báo đến được ứng dụng Casama từ App Store và Google Play.

Trang này hướng dẫn bạn từ một máy chủ trên máy tính đến khi điện thoại đã đăng nhập vào nó, rồi giải thích dữ liệu đi đâu, chi phí bao nhiêu và cách tắt. Casama Link cũng có thể cung cấp cho máy chủ tự lưu trữ máy tính và tín dụng mô hình của Casama Cloud; phần đó có tính phí và có trang riêng: [Mô hình đám mây, máy tính và tín dụng](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Trước khi bắt đầu

Bạn cần:

- **Một máy chủ trên máy tính này**, được khởi động bằng bước thiết lập **Chạy trên máy Mac này** của ứng dụng máy tính hoặc cài đặt với `--local`. Xem [Cài trên máy tính của bạn](/self-hosting/desktop) và [Cài trên máy chủ](/self-hosting/server).
- **Tài khoản của bạn trên máy chủ đó.** Truy cập từ xa từ chối bật khi chưa ai đăng ký, vì nó đóng việc đăng ký và nếu không, tài khoản đầu tiên sẽ thuộc về bất kỳ ai tìm thấy địa chỉ trước.
- **Một tài khoản Casama Cloud miễn phí** mà bạn là chủ sở hữu hoặc quản trị viên của một không gian làm việc. Bạn có thể tạo tài khoản ngay khi phê duyệt liên kết: xem [Đăng ký](/guide/getting-an-invite).
- **Cổng ra 7844, TCP và UDP.** Container `connector` kết nối ra Cloudflare qua cổng này. Hầu hết mạng gia đình đều cho phép. Một số mạng công ty và VPN thì không.
- **Một Casama Cloud có cấp địa chỉ.** CLI và ứng dụng dùng `https://api.casama.ai`. Nếu cloud đó không cấp địa chỉ, việc liên kết dừng với “This Casama Cloud does not give out addresses.”

Máy chủ đã có tên miền `https://` riêng thì không cần địa chỉ. Nó vẫn có thể [liên kết chỉ để nhận thông báo](#link-without-an-address).

## Thiết lập

### 1. Bật truy cập từ xa

**Trong ứng dụng máy tính**, trên máy tính đang chạy máy chủ:

1. Mở **Cài đặt**, rồi **Casama Link** (trong mục Kết nối). Dòng này chỉ hiện với chủ sở hữu instance của máy chủ.
2. Chọn **Dùng trên điện thoại**.
3. Trình duyệt mở trang **Liên kết máy chủ** của Casama Cloud. Đăng nhập nếu được yêu cầu, kiểm tra rằng trang hiện cùng mã với ứng dụng, chọn không gian làm việc rồi chọn **Liên kết**.
4. Ứng dụng lần lượt đi qua **Liên kết máy chủ này**, **Nhận địa chỉ**, **Khởi động lại máy chủ** và **Kết nối**. Việc khởi động lại mất khoảng một phút.
5. Khi xong, ứng dụng hiện mã QR cho điện thoại của bạn.

Nút **Dùng trên điện thoại** chỉ xuất hiện khi ứng dụng được kết nối với máy chủ do chính nó cài đặt. Với máy chủ bạn cài theo cách khác, màn hình hiện lệnh bên dưới.

**Trong terminal**, từ thư mục cài đặt của máy chủ:

```sh
casama selfhost remote on
```

Lệnh in ra một mã và một liên kết, và mở liên kết trong trình duyệt. Phê duyệt mã ở đó (mã có hiệu lực 15 phút). Sau đó lệnh nhận địa chỉ, khởi động lại stack với địa chỉ đó, chờ connector tối đa ba phút, và in ra địa chỉ.

| Tùy chọn            | Tác dụng                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Tên gọi máy chủ này trong Casama Cloud. Mặc định: tên của máy.              |
| `--invites`       | Cho phép những người bạn mời qua email tạo tài khoản. Xem [Ai có thể đăng ký](#who-can-sign-up). |
| `--no-invites`    | Đóng đăng ký lại.                                                               |
| `--relink`        | Liên kết lại ngay cả khi máy chủ đã có khóa, ví dụ sau khi khóa bị thu hồi.         |
| `--no-browser`    | Chỉ in liên kết. Hữu ích khi dùng qua SSH.                                               |
| `--cloud <url>`   | Dùng một Casama Cloud khác (mặc định `CASAMA_CLOUD_URL`, sau đó là `https://api.casama.ai`). |
| `-v`, `--verbose` | Hiện đầu ra của trình cài đặt trong lúc máy chủ khởi động lại.                              |

Kiểm tra bất cứ lúc nào:

```sh
casama selfhost remote status
```

Lệnh cho biết địa chỉ có phản hồi từ bên ngoài không và, nếu không, nó dừng ở đâu: bản ghi của Casama Cloud, connector, hay chính địa chỉ đó.

### 2. Bật đăng nhập hai bước

Địa chỉ có thể được truy cập từ toàn bộ internet. Hãy bật đăng nhập hai bước cho tài khoản của bạn trong **Cài đặt → Đăng nhập hai bước**, để mật khẩu bị đoán ra cũng không đủ. Màn hình Casama Link sẽ nhắc bạn cho đến khi bạn bật.

### 3. Đăng nhập trên điện thoại

1. Cài Casama từ App Store hoặc Google Play.
2. Quét mã:
   - bằng camera của điện thoại, rồi mở liên kết, hoặc
   - trên màn hình đăng nhập của ứng dụng, chọn **Quét mã từ máy tính**.
3. Ứng dụng hỏi **Sign in to** địa chỉ máy chủ của bạn. Chọn **Đăng nhập**.

Mã chứa địa chỉ máy chủ và một mã đăng nhập dùng một lần. Mã chỉ dùng được một lần, trong năm phút, và hiện mã mới sẽ vô hiệu mã cũ. Bất kỳ ai quét mã đều được đăng nhập với tư cách là bạn, nên đừng chia sẻ ảnh chụp mã. Mỗi lần mã được dùng, tài khoản của bạn nhận thông báo “New sign-in”. Nếu tài khoản có đăng nhập hai bước, điện thoại vẫn yêu cầu bước thứ hai.

Để hiện lại mã:

- trong ứng dụng: **Cài đặt → Đăng nhập trên thiết bị khác**, hoặc **Hiện mã đăng nhập** trên màn hình Casama Link, hoặc
- trong terminal đã đăng nhập CLI: `casama pair`.

Cả hai cách đều hoạt động trên mọi máy chủ Casama, kể cả Casama Cloud. Bạn cũng có thể tự nhập địa chỉ: trên màn hình đăng nhập của điện thoại, chọn **Tùy chọn khác**, rồi **Máy chủ**.

### 4. Giữ máy tính luôn thức

Điện thoại chỉ kết nối được với máy chủ khi máy tính đang bật, đang thức và có mạng. Trên Mac, hãy bật **Giữ máy Mac này thức khi cắm sạc** trên màn hình Casama Link. Tùy chọn này giữ Mac thức khi Casama đang mở và đang cắm sạc. Trên các hệ thống khác, hãy thay đổi cài đặt nguồn của máy tính.

## Cách hoạt động

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **Liên kết.** Máy chủ của bạn yêu cầu Casama Cloud cấp một mã. Chủ sở hữu hoặc quản trị viên không gian làm việc phê duyệt mã, và máy chủ nhận một khóa (`kcc_…`) một lần. Khóa đó có thể giữ địa chỉ và gửi thông báo. Nó không thể tiêu tín dụng của không gian làm việc.
2. **Địa chỉ.** Casama Cloud tạo một Cloudflare tunnel cho máy chủ của bạn và hai tên trên `casama.link`: `https://<12 random characters>.casama.link` cho ứng dụng, và cùng tên đó thêm `-p` cho [Pages](/guide/pages) của bot, vốn nằm trên origin riêng.
3. **Connector.** Container `connector` (`cloudflared` của Cloudflare, đã ghim phiên bản) giữ tunnel mở. Nó chỉ kết nối ra ngoài, và không có gì trên máy tính của bạn được công bố ra mạng. API lấy khóa bí mật của tunnel từ Casama Cloud và chuyển cho connector qua một volume Docker riêng.
4. **Lưu lượng từ điện thoại** đi đến lớp biên của Cloudflare rồi xuống tunnel đến máy tính của bạn. Nó không bao giờ đi qua máy chủ của Casama.
5. **Báo trạng thái.** Mỗi giờ, máy chủ báo cho Casama Cloud rằng nó vẫn ở đó. Nếu tunnel của Cloudflare được tạo lại, máy chủ lấy khóa bí mật mới. Nếu connector mất kết nối năm phút, máy chủ yêu cầu tunnel lại. Mất liên lạc với Casama Cloud không bao giờ làm sập một địa chỉ đang hoạt động: khóa bí mật đã lưu giữ cho connector tiếp tục chạy.
6. **Ứng dụng trên chính máy tính của máy chủ** tiếp tục dùng địa chỉ cục bộ (`CASAMA_LOCAL_URL`, ví dụ `http://localhost:8080`). Nó vẫn đăng nhập và hoạt động mà không cần internet. Chỉ các thiết bị khác mới dùng địa chỉ công khai.

### Ai thấy được gì

| Thành phần                     | Ai có thể xem                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Cuộc trò chuyện, tệp và lệnh gọi API của bạn | Máy chủ của bạn, và Cloudflare trong lúc truyền: TLS kết thúc tại lớp biên của Cloudflare, như mọi trang web đi qua proxy Cloudflare, và tunnel đến máy tính của bạn được mã hóa lại. Máy chủ của Casama không bao giờ truyền hay lưu trữ dữ liệu này. |
| Mã đăng nhập            | Chỉ máy chủ của bạn. Mã nằm trong phần liên kết sau `#`, phần mà trình duyệt không gửi đến `casama.ai`, và điện thoại dùng mã đó tại máy chủ của bạn. Casama Cloud không thể đăng nhập vào máy chủ của bạn. |
| Thông báo            | Casama Cloud chuyển chúng cho Firebase và Apple, kèm nội dung văn bản, trừ khi bật **Thông báo riêng tư**. Casama Cloud không lưu nội dung hay token thiết bị. |
| Video trực tiếp từ xa     | Relay chuyển video mà nó không đọc được: WebRTC mã hóa video giữa máy tính của bot và điện thoại của bạn. |
| Bản ghi về máy chủ của bạn     | Casama Cloud lưu không gian làm việc mà máy chủ liên kết, tên và id của máy chủ, địa chỉ, nền tảng và phiên bản mà máy chủ báo cáo, và lần cuối máy chủ báo trạng thái. |

Những gì Casama Cloud có thể làm: Casama Cloud vận hành các tunnel và tên `casama.link` trong tài khoản Cloudflare của chính mình, nên có thể gỡ một địa chỉ xuống hoặc trỏ nó sang nơi khác. Casama Cloud không thể đọc những gì đi qua tunnel. Nếu bạn không muốn có bên thứ ba nào trên đường truyền, hãy cho máy chủ tên miền riêng hoặc dùng mạng riêng như VPN.

## Ai có thể đăng ký

Bật truy cập từ xa sẽ đặt `DISABLE_SIGNUP=true`, vì bất kỳ ai biết địa chỉ đều có thể vào màn hình đăng nhập. Người đã có tài khoản vẫn đăng nhập như trước; ứng dụng báo cho những người khác “Máy chủ này không nhận tài khoản mới.”

Để cho thêm người vào, hãy bật **Cho phép người được mời đăng ký** trên màn hình Casama Link (hoặc chạy `casama selfhost remote on --invites`). Khi đó, chỉ địa chỉ email có lời mời đang chờ vào một không gian làm việc trên máy chủ của bạn mới tạo được tài khoản. Hook đăng ký của máy chủ kiểm tra điều này trước khi tạo tài khoản, và từ chối đăng ký nếu không thể kiểm tra. Máy chủ khởi động lại để thay đổi cài đặt này.

## Thông báo

Ứng dụng từ App Store và Google Play chỉ nhận thông báo gửi bằng khóa Firebase của chính Casama, và chuông cuộc gọi trên iPhone bằng khóa Apple của chính Casama. Vì vậy, máy chủ đã liên kết mà không có khóa Firebase riêng (`FCM_SERVICE_ACCOUNT`) sẽ chuyển thông báo và chuông cuộc gọi cho Casama Cloud để gửi tiếp.

**Thông báo riêng tư** (trên màn hình Casama Link, chỉ chủ sở hữu instance) giữ nội dung văn bản trên máy chủ của bạn. Khi đó, điện thoại hiện “Hoạt động mới”, chuông cuộc gọi hiện “Casama” thay cho tên bot, và ứng dụng tải phần còn lại từ máy chủ khi bạn mở. Công tắc có hiệu lực trong vài giây, không cần khởi động lại.

Tiến độ của bot trên Màn hình khóa (Hoạt động trực tiếp trên iPhone, hoặc thông báo trực tiếp trên Android) cũng đi theo cách đó, nên vẫn cập nhật khi ứng dụng đã đóng. Khi bật Thông báo riêng tư, Casama Cloud chỉ nhận biết bot đang làm việc, đang cần bạn hay đã xong: điện thoại hiện các trạng thái đó bằng lời của chính nó, không có tên bot hay bước đang làm. Máy chủ hoàn toàn không gửi push được vẫn cập nhật Màn hình khóa khi ứng dụng đang mở.

Không có liên kết, máy chủ tự lưu trữ vẫn đưa thông báo vào hộp thư trong ứng dụng; chỉ là không thể gửi push đến ứng dụng trên các cửa hàng.

## Xem trực tiếp khi không ở cạnh máy tính

Xem trực tiếp màn hình desktop của bot là video đi qua relay. Relay riêng của máy chủ chỉ lắng nghe trên máy tính của bạn, nên:

| Nơi bạn xem                           | Bạn nhận được gì                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| Trên máy tính chạy máy chủ       | Video trực tiếp, như mọi khi. Không cần internet.                         |
| Ở bất kỳ nơi nào khác, gói Casama Cloud từ Plus trở lên | Video trực tiếp qua relay của Casama Cloud, và bạn có thể điều khiển. |
| Ở bất kỳ nơi nào khác, gói Miễn phí                   | Màn hình dưới dạng ảnh chụp, khoảng mỗi giây một ảnh.                    |

“Bất kỳ nơi nào khác” bao gồm cả điện thoại trên cùng mạng Wi-Fi: điện thoại cũng kết nối với máy chủ qua địa chỉ công khai. Gói được tính là gói của không gian làm việc Casama Cloud mà máy chủ liên kết. Màn hình Casama Link (**Xem trực tiếp từ xa**) và `casama selfhost remote status` cho biết trường hợp nào áp dụng.

Cách kết nối với relay: điện thoại của bạn kết nối trực tiếp với nó. Máy tính của bot không có đường ra internet nào ngoài proxy egress, nên khi bật truy cập từ xa, container `turn` chuyển tiếp thêm một cổng (3479, không bao giờ công bố) đến relay đó và không đi đâu khác. Relay chỉ chấp nhận thông tin đăng nhập ngắn hạn mà máy chủ của bạn nhận từ Casama Cloud. Chúng có hiệu lực tối đa 12 giờ, và mỗi máy chủ chỉ có thể yêu cầu tối đa 24 lần mỗi ngày.

## Khi điện thoại không kết nối được với máy chủ

Nếu máy chủ ngừng phản hồi khi ứng dụng đang mở, một thanh trên ứng dụng sẽ hiện **Không kết nối được máy chủ Casama**, hoặc **Máy chủ của bạn đang ngoại tuyến** khi Cloudflare phản hồi nhưng máy tính của bạn thì không (máy tính đang ngủ, đã tắt hoặc mất internet). Ứng dụng kiểm tra lại mỗi 10 giây và khi bạn mở lại ứng dụng, và tự tải lại khi máy chủ phản hồi. **Thử lại** kiểm tra ngay lập tức.

## Số máy chủ theo gói

Một không gian làm việc Casama Cloud có thể liên kết cùng lúc số máy chủ sau:

| Gói | Máy chủ | Video trực tiếp khi không ở cạnh máy tính |
| ---- | ------- | --------------------------------- |
| Miễn phí | 1       | Không (ảnh chụp màn hình)                  |
| Plus | 1       | Có                               |
| Pro  | 3       | Có                               |
| Max  | 10      | Có                               |

Địa chỉ, đăng nhập bằng mã QR và thông báo đều miễn phí trên mọi gói. Xem [Mức sử dụng, ngân sách và gói](/guide/usage).

## Giới hạn

- Mỗi lượt tải lên qua địa chỉ giới hạn 100 MB, và phản hồi phải bắt đầu trong vòng 100 giây. Đây là giới hạn của Cloudflare.
- Địa chỉ là ngẫu nhiên, nhưng không phải bí mật. Hãy coi máy chủ là công khai: mật khẩu mạnh và đăng nhập hai bước.
- Thông báo qua Casama Cloud giới hạn ở 2.000 thiết bị mỗi giờ cho mỗi máy chủ.
- Máy chủ không báo trạng thái trong 14 ngày có thể bị cất tunnel. Địa chỉ vẫn giữ nguyên, và tunnel quay lại trong vòng một phút sau khi máy chủ khởi động lại.
- Địa chỉ bạn đã tắt, hoặc máy chủ đã bị gỡ, vẫn được giữ tên trong 90 ngày.
- Địa chỉ dùng cho lừa đảo hoặc phần mềm độc hại sẽ bị gỡ. Báo cáo tại [casama.link](https://casama.link/#report) hoặc gửi đến `security@casama.ai`.

## Tắt đi

Trong ứng dụng: **Cài đặt → Casama Link → Tắt**. Trong terminal:

```sh
casama selfhost remote off
```

Địa chỉ ngừng phản hồi, connector dừng, và máy chủ quay lại chỉ phản hồi trên máy tính này. Mọi cài đặt mà truy cập từ xa đã thay đổi đều trở về như cũ, kể cả đăng ký. Máy chủ vẫn được liên kết: bật lại sẽ cho nó cùng địa chỉ cũ.

Để hủy liên kết hoàn toàn, hãy gỡ máy chủ trong không gian làm việc Casama Cloud: **Cài đặt → Thanh toán**, mở **Phí theo máy chủ, máy chủ Casama Link và khóa**, tìm nó trong **Máy chủ đã liên kết** và chọn **Gỡ**. Việc này giải phóng chỗ của nó trên gói, kể cả khi máy chủ đang ngoại tuyến hoặc không còn nữa.

## Liên kết không cần địa chỉ

Máy chủ trên tên miền riêng đã có địa chỉ, nhưng nếu không có khóa Firebase riêng thì không thể gửi thông báo đến ứng dụng trên các cửa hàng. Hãy liên kết nó với Casama Cloud chỉ để nhận thông báo và chuông cuộc gọi:

```sh
casama selfhost remote link
```

Lệnh hiện một mã để phê duyệt, lưu khóa và khởi động lại máy chủ. Không có gì thay đổi về việc ai có thể truy cập máy chủ: không địa chỉ, không tunnel, và đăng ký vẫn giữ nguyên. **Thông báo riêng tư** hoạt động theo cùng cách. `remote link` nhận `--name`, `--cloud`, `--relink`, `--no-browser` và `--verbose`.

## Những gì được đặt

`casama selfhost remote on` và ứng dụng máy tính ghi các giá trị sau vào `.env`, rồi chạy lại trình cài đặt, trình này khởi động container `connector` (profile Compose `link`). Bạn không cần phải tự sửa chúng.

| Tên                     | Nội dung                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` hoặc `off`. `on` khởi động connector và bộ chuyển tiếp relay.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | Liên kết đến Casama Cloud. Khóa đã liên kết giữ một địa chỉ và gửi thông báo. Nó không thể tiêu tiền. |
| `CASAMA_INSTANCE_ID`     | ID của máy chủ này tại Casama Cloud. Cùng ID sẽ nhận lại cùng địa chỉ.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | Địa chỉ công khai, và địa chỉ cho trang của bot.               |
| `CASAMA_LOCAL_URL`       | Địa chỉ trên máy tính này, mà ứng dụng trên máy đó tiếp tục dùng.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Ai có thể tạo tài khoản. Xem [Ai có thể đăng ký](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, để giới hạn tốc độ tính theo bên gọi thật. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | Các giá trị trước đó, để khi tắt sẽ khôi phục chính xác.            |

`casama selfhost up`, `down` và `logs` tự thêm profile `link` khi truy cập từ xa đang bật.

## Khắc phục sự cố

Bắt đầu với `casama selfhost remote status`, rồi xem [Truy cập từ xa](/self-hosting/troubleshooting#remote-access-casama-link) trong Khắc phục sự cố. Trang đó đi theo đường đi của yêu cầu: điện thoại, Cloudflare, connector và Casama Cloud.

## Liên quan

- [Tổng quan về Casama Link](/guide/casama-link)
- [Máy tính và tín dụng đám mây](/self-hosting/casama-link-cloud)
- [Tự lưu trữ](/self-hosting/)
- [Cấu hình](/self-hosting/configuration#casama-link)
- [Khắc phục sự cố](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
