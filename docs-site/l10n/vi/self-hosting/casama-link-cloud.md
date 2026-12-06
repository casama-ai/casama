# Mô hình, máy tính và tín dụng của Casama Cloud

Chạy máy chủ Casama của riêng bạn, và để Casama Cloud trả tiền cho các lệnh gọi mô hình, lưu trữ máy tính của bot, hoặc cả hai. Bot, cuộc trò chuyện, trí nhớ và tệp của bạn vẫn nằm trên máy chủ của bạn.

Có hai cách:

- **[Cách một công tắc](#use-casama-cloud-models):** bật **Casama Cloud** trong **Cài đặt → Mô hình**. Không cần sao chép khóa. Nửa đầu của trang này.
- **[Cách dùng khóa thủ công](#the-manual-way-a-casama-link-key):** tự tạo khóa Casama Link. Bạn cần nó cho máy tính đám mây, và nó vẫn dùng được cho mô hình. Nửa sau của trang.

Đây là phần trả phí của Casama Link. Phần miễn phí, gồm một địa chỉ mà điện thoại của bạn truy cập được cùng với thông báo, nằm ở [Dùng máy chủ trên điện thoại](/self-hosting/remote-access). Xem [Tổng quan về Casama Link](/guide/casama-link) để biết hai phần này kết hợp với nhau thế nào.

Bạn muốn ngừng tự chạy máy chủ? Xem [Chuyển sang Casama Cloud](/self-hosting/move-to-cloud).

## Dùng mô hình Casama Cloud

Chỉ một công tắc là bot của bạn dùng mô hình của Casama, trả phí bằng một gói Casama Cloud. Bạn có thể bật hoặc tắt bất cứ lúc nào.

1. Mở **Cài đặt → Mô hình** và chọn **Casama Cloud**. Chỉ quản trị viên của máy chủ mới thấy công tắc này. Những người khác thấy ai đang trả phí.
2. Đăng nhập bằng tài khoản Casama. Nếu bạn đã đăng nhập cho giấy phép trước đó, bước này được bỏ qua.
3. Chọn bên trả phí. Chọn một không gian làm việc Casama Cloud mà bạn sở hữu hoặc quản lý. Nếu chưa có, chọn **Tạo ngay**.
4. Chọn một gói, trừ khi không gian làm việc đã có gói đáp ứng việc này. Hoặc chọn **Dùng thử trước**.
5. Kiểm tra màn hình xem lại, rồi chọn **Bật Casama Cloud**.

Từ terminal, cho máy chủ không mở ứng dụng nào:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` đăng nhập vào Casama Cloud bằng tài khoản của bạn và trao cho máy chủ một mã dùng một lần, nên thông tin đăng nhập Cloud của bạn không bao giờ đến máy chủ. CLI cũng phải được đăng nhập vào máy chủ với tư cách quản trị viên. Xem [CLI](/develop/cli).

### Ai trả phí

Không gian làm việc Casama Cloud bạn chọn sẽ trả phí, không bao giờ là giấy phép của bạn. Giấy phép cá nhân, dùng thử hay doanh nghiệp đều không liên quan. Gói, hạn mức đi kèm và giới hạn mỗi ngày của không gian làm việc được dùng chung với mọi thứ khác nó dùng trên Cloud, và với mọi máy chủ mà nó trả phí. Không có giá riêng cho việc tự lưu trữ. Gói Miễn phí của Cloud không được tính: cần một gói trả phí hoặc tín dụng đã mua.

### Hạn mức miễn phí để dùng thử

**Dùng thử trước** cho khoảng $0.50 hạn mức miễn phí, một lần cho mỗi tài khoản Casama: vài trăm tin nhắn. Không cần mua gì. Khi dùng hết, màn hình sẽ yêu cầu bạn chọn một gói.

### Những gì được kiểm tra

Mỗi lệnh gọi được kiểm tra trên Casama Cloud trước khi chạy:

- **Gói.** Không gian làm việc có gói trả phí, tín dụng đã mua, hoặc còn hạn mức miễn phí.
- **Suất thành viên.** Trên máy chủ doanh nghiệp hoặc dùng thử, những người dùng máy chủ được tính như suất trên Cloud. Vượt quá số suất của gói, mỗi người thêm được tính theo giá người thêm của Cloud. Màn hình xem lại cho biết chi phí đó trước khi bạn xác nhận.
- **Giới hạn mỗi ngày.** Cloud và mọi máy chủ mà không gian làm việc trả phí dùng chung một giới hạn mỗi ngày, nên dùng ở hai nơi cũng không thể chi vượt giới hạn.
- **Tín dụng** đủ cho lệnh gọi.

### Thanh toán

Các lệnh gọi được tính theo giá Casama Cloud áp dụng, trừ vào hạn mức đi kèm của không gian làm việc trước, rồi đến tín dụng. Các lệnh gọi này hiện trên màn hình **Thanh toán** của không gian làm việc dưới tên máy chủ của bạn, và trên màn hình **Mức sử dụng** của máy chủ cùng hạn mức đi kèm còn lại và mức chi hôm nay so với giới hạn.

### Màn hình xem lại chuyển đổi những gì

- **Trò chuyện và công việc nền** được chuyển cho các bot bạn chọn. Mặc định là các bot chưa có khóa hoạt động. Mỗi bot cho thấy mô hình đã dùng trước đây và mô hình dùng bây giờ, và cảnh báo khi mô hình mới có thể trả lời ngắn hơn hoặc kém cẩn thận hơn. Nếu chưa chắc, hãy thử một bot trước.
- **Tìm kiếm trí nhớ, hình ảnh, đọc to và đọc chính tả** chỉ chuyển khi không có khóa API nào của bạn đảm nhận việc đó. Trí nhớ là một lựa chọn riêng: nó lập chỉ mục lại ở chế độ nền, và trong lúc đó tìm kiếm vẫn hoạt động theo từ khóa.
- **Giọng nói trực tiếp, cuộc gọi điện thoại và video** vẫn dùng khóa API của bạn.

Casama chọn mô hình cho từng việc, và mô hình có thể thay đổi khi có mô hình tốt hơn. Bạn không cần cập nhật gì.

### Thành viên trên máy chủ doanh nghiệp hoặc dùng thử

Quản trị viên chọn ai được dùng Casama Cloud (mọi người, hoặc những người được chọn) và có thể đặt giới hạn mỗi ngày cho từng người. Mọi người thấy **Casama Cloud, do bên này trả phí:** kèm tên không gian làm việc trên mô hình của bot, và nhận thông báo vào lần đầu một bot của họ trả lời qua đó.

### Khóa riêng làm phương án dự phòng

Bật **Nếu Casama Cloud hết hạn mức hoặc không kết nối được, hãy dùng khóa API của tôi** để bot trả lời bằng khóa của bạn khi Cloud không thể. Mỗi câu trả lời như vậy đều ghi rõ là từ khóa của bạn. Tùy chọn này tắt theo mặc định và chỉ hiện khi bạn có khóa hoạt động. Dự phòng theo chiều ngược lại (khóa của bạn lỗi, Cloud trả lời) có thể đặt trong **Khi Casama Cloud không trả lời được**.

### Tắt đi

Chọn **Tắt** trên cùng màn hình. Màn hình liệt kê từng bot và khóa mà bot quay lại dùng: khóa trước đó nếu vẫn hoạt động, nếu không thì khóa mặc định của không gian làm việc, nếu không nữa thì **Cần có khóa**. Xác nhận, và mô hình Casama Cloud dừng ngay. Không có gì khác thay đổi, và bạn có thể bật lại bất cứ lúc nào.

### Khi bị dừng

Không có gì thất bại trong im lặng. Bot trả lời một lần bằng lời dễ hiểu, còn quy trình sẽ chờ và tự chạy tiếp khi nguyên nhân được khắc phục. Trong lúc chờ, máy chủ kiểm tra Casama Cloud mỗi 15 phút.

| Chuyện gì đã xảy ra | Mọi người thấy gì | Cần làm gì |
| --- | --- | --- |
| Hết hạn mức đi kèm hoặc tín dụng | “Casama Cloud đã hết hạn mức cho tháng này.” | **Nạp thêm**, hoặc **Dùng khóa API của tôi** |
| Đã chạm giới hạn mỗi ngày | “Đã dùng hết giới hạn Casama Cloud hôm nay.” Kèm thời điểm đặt lại | Chờ, hoặc **Dùng khóa API của tôi** |
| Không có gói trả phí | “Casama Cloud cần có một gói trên” không gian làm việc | **Xem các gói** |
| Gói đã kết thúc | “Gói Casama Cloud trên” không gian làm việc “đã kết thúc.” Bạn nhận thông báo trước 3 ngày và 1 ngày | **Gia hạn**, hoặc **Dùng khóa API của tôi** |
| Gói không đủ cho tất cả mọi người | “Gói trên” không gian làm việc “không đủ cho tất cả mọi người dùng Casama Cloud ở đây.” | Quản trị viên: thêm suất hoặc đổi gói |
| Một người đã chạm giới hạn | “Bạn đã chạm giới hạn Casama Cloud hôm nay trên máy chủ này.” | **Hỏi quản trị viên**, hoặc chờ đặt lại |
| Một người không được phép | “Quản trị viên chưa bật Casama Cloud cho bạn.” | **Hỏi quản trị viên** |
| Máy chủ bị ngắt kết nối, hoặc khóa bị thu hồi | “Casama Cloud đã bị ngắt kết nối khỏi máy chủ này.” | Quản trị viên: **Kết nối lại** |
| Không kết nối được Casama Cloud | Máy chủ âm thầm thử lại ba lần, rồi báo “Hiện không kết nối được Casama Cloud. Đang thử lại.” | **Dùng khóa API của tôi**, hoặc chờ |
| Giấy phép máy chủ đã hết hạn | Màn hình giấy phép, như thường lệ | Gia hạn giấy phép |

Khi bật dự phòng, mỗi trường hợp trên sẽ được trả lời bằng khóa của bạn thay thế, và thông báo điều đó mỗi ngày một lần. Trước khi chạm giới hạn, ở mức 80% hạn mức đi kèm hoặc giới hạn mỗi ngày, bạn nhận một biểu ngữ và một thông báo với **Nạp thêm** hoặc **Dùng khóa API của tôi**.

Những gì gửi đến Casama Cloud: xem [Những gì gửi về Casama](/self-hosting/what-goes-home#casama-cloud-models).

## Cách thủ công: khóa Casama Link

Dùng khóa bạn tự tạo cho máy tính đám mây, hoặc cho mô hình trên máy chủ không có ứng dụng để bật công tắc. Cách thanh toán giống như trên.

### 1. Tạo khóa trong Casama Cloud

Bạn cần là chủ sở hữu hoặc quản trị viên của không gian làm việc trên đám mây.

1. Trong ứng dụng Casama Cloud, mở **Cài đặt → Thanh toán**.
2. Mở **Phí theo máy chủ, máy chủ Casama Link và khóa**.
3. Trong **Casama Link**, chọn **Khóa Casama Link mới**.
4. Nhập **Tên máy chủ**, ví dụ `home-server`, rồi chọn **Tạo**.
5. Sao chép khóa. Khóa bắt đầu bằng `kcc_` và chỉ hiện một lần.

Khóa tạo từ ứng dụng có thể dùng cả máy tính và mô hình. Qua API, bạn có thể chọn những gì khóa được làm bằng `scopes` trên `POST /v1/orgs/{id}/link/keys`:

| Phạm vi           | Cho phép máy chủ                                  | Tiêu tín dụng |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Tạo và dùng máy tính trên Casama Cloud         | Có            |
| `models`        | Gọi mô hình qua Casama Cloud                 | Có            |
| `remote_access` | Giữ một địa chỉ `casama.link`                     | Không             |
| `push`          | Gửi thông báo đến ứng dụng trên các cửa hàng             | Không             |

Khóa tạo bằng cách liên kết (`casama selfhost remote on`, hoặc **Dùng trên điện thoại** trong ứng dụng) chỉ có `remote_access` và `push`.

### 2. Cấu hình máy chủ

Thêm cả hai giá trị vào `.env`:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Sau đó chạy `casama selfhost up`. API và worker giờ có thêm nhà cung cấp máy tính tên là `casama-cloud`.

::: tip Mỗi máy chủ một khóa
Mỗi máy chủ giữ một `CASAMA_CLOUD_KEY`. Để dùng cùng lúc máy tính hoặc tín dụng đám mây và truy cập từ xa, hãy tạo khóa qua API với cả bốn phạm vi, đặt khóa vào `.env`, rồi chạy `casama selfhost remote on`, lệnh này giữ nguyên khóa đã có thể giữ địa chỉ. Liên kết lại sẽ thay khóa bằng một khóa không thể tiêu tín dụng.
:::

### 3. Dùng máy tính đám mây

Tạo máy tính với nhà cung cấp `casama-cloud` qua API:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

Máy tính chạy trên Casama Cloud, và bot dùng nó như mọi máy tính khác: shell, tệp, trình duyệt, ngủ và đánh thức. Nếu máy chủ không có `CASAMA_CLOUD_KEY`, yêu cầu sẽ thất bại với `link_cloud_off`. Nếu khóa thiếu phạm vi `computers`, Casama Cloud từ chối với `computers_unavailable`. Xem [API](/develop/api) và [Máy tính](/guide/computers).

### 4. Dùng khóa cho mô hình

Khi khóa đã có trong `.env`, máy chủ sẽ đọc nó khi cần. Nếu bạn đã dùng cách một công tắc, hãy bỏ qua bước này: máy chủ đã có khóa. Để dùng khóa như một khóa mô hình thông thường, hãy thêm một khóa mô hình OpenRouter trỏ đến Casama Cloud, với khóa Casama Link làm khóa API:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Sau đó chọn khóa đó và một mô hình trong cài đặt của bot. Casama Cloud chuyển các lệnh gọi đến nhà cung cấp mô hình của chính nó (mặc định là OpenRouter) và tính phí theo chi phí mà nhà cung cấp đó báo cáo. Mỗi lệnh gọi có thể yêu cầu tối đa 32.768 token đầu ra (vượt quá sẽ bị cắt xuống mức đó), và cần đủ tín dụng cho prompt và phần đầu ra đó. Lệnh gọi dạng stream mà bạn dừng sớm sẽ được tính phí cho prompt và phần đã tạo ra, kể cả phần suy luận.

### Thanh toán cho máy tính và khóa

| Mục                | Cách tính phí                                              |
| ------------------- | ------------------------------------------------------------ |
| Thời gian máy tính đám mây | Theo giờ, từ lúc tạo hoặc đánh thức đến lúc ngủ hoặc xóa          |
| Lệnh gọi mô hình         | Chi phí nhà cung cấp báo cáo, cộng phần phụ phí của Casama Cloud     |

Mức sử dụng hiện trên màn hình **Thanh toán** của không gian làm việc đám mây với tên máy chủ của bạn, và được trừ vào tín dụng của nó. Khi hết tín dụng, việc tạo máy tính mới, đánh thức, chạy lệnh và gọi mô hình bị từ chối với `out_of_credits` cho đến khi nạp thêm tín dụng. Lệnh gọi mô hình cũng dừng trong ngày khi không gian làm việc chạm giới hạn tín dụng mô hình mỗi ngày. Xem [Mức sử dụng, ngân sách và gói](/guide/usage).

Máy tính đám mây tuân theo gói của không gian làm việc đám mây, được tính chung với các máy tính do chính nó lưu trữ: số máy tính được có và chạy cùng lúc (`plan_limit`), số giờ máy tính trong tháng (`computer_hours_exceeded`), và kích thước máy tính (kích thước lớn hơn được yêu cầu sẽ bị giảm xuống mức của gói). Khi không gian làm việc hết tín dụng hoặc giờ máy tính, Casama Cloud tự cho các máy tính đang chạy ngủ, và lần đánh thức tiếp theo sẽ khôi phục chúng từ trạng thái ngủ đó.

### Thu hồi khóa

1. Trong Casama Cloud, mở **Cài đặt → Thanh toán**, rồi **Phí theo máy chủ, máy chủ Casama Link và khóa**.
2. Trong **Casama Link**, chọn biểu tượng xóa bên cạnh máy chủ.
3. Xác nhận **Thu hồi**.

Máy chủ đó ngừng dùng máy tính và tín dụng đám mây ngay lập tức. Nếu khóa cũng giữ một địa chỉ, địa chỉ đó cũng bị xóa.

### Giới hạn

- Xem trực tiếp và terminal cho máy tính đám mây không khả dụng qua Casama Link. Bot vẫn có thể dùng máy tính.
- Ứng dụng không có tùy chọn chọn nhà cung cấp `casama-cloud` khi tạo máy tính. Hãy dùng API.
- Máy tính đám mây thuộc về không gian làm việc đám mây đã tạo ra nó đầu tiên. Các không gian làm việc đám mây khác không thể dùng nó.

## Liên quan

- [Chuyển sang Casama Cloud](/self-hosting/move-to-cloud)
- [Những gì gửi về Casama](/self-hosting/what-goes-home)
- [Tổng quan về Casama Link](/guide/casama-link)
- [Dùng máy chủ trên điện thoại](/self-hosting/remote-access)
- [Nhà cung cấp máy tính](/self-hosting/computers#casama-link-computers)
- [Cấu hình](/self-hosting/configuration#casama-link)
- [Mức sử dụng, ngân sách và gói](/guide/usage)
- [CLI](/develop/cli)
