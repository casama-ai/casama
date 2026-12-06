# Mức sử dụng, ngân sách và gói

Casama theo dõi số tiền mỗi bot chi cho mô hình, máy tính đám mây và các dịch vụ tính phí theo mức dùng khác. Dùng trang này để xem tiền đi đâu, đặt mức trần chi tiêu cho bot, và hiểu về gói và tín dụng Casama Cloud. Nếu bạn tự lưu trữ, sẽ không có gói Cloud hay màn hình trả phí: bạn trả trực tiếp cho nhà cung cấp và tự đặt giới hạn.

## Xem mức sử dụng và chi phí

1. Mở **Cài đặt**. Dòng **Mức sử dụng** hiện chi tiêu cho mô hình trong tháng này.
2. Chạm **Mức sử dụng**.
3. Chọn khoảng thời gian: **Hôm nay**, **Tuần này**, **Tháng này** hoặc **Năm nay**.

Số liệu được tải mỗi lần bạn mở **Mức sử dụng**. Để tải lại khi đang mở, chạm nút làm mới ở trên cùng hoặc kéo xuống.

Trên Casama Cloud, đồng hồ đo tín dụng nằm ở trên cùng (xem [Tín dụng](#credits)). Màn hình hiện:

| Mục | Hiện gì |
| --- | --- |
| **Chi tiêu**, **Số lượt chạy** | Tổng của khoảng thời gian, bằng đô la |
| **Chi tiêu theo ngày** | Chi tiêu mỗi ngày (mỗi tháng khi bạn chọn **Năm nay**) |
| **Theo bot** | Chi tiêu theo từng bot. **Không gắn với bot nào** gồm mức sử dụng không thuộc bot nào. |
| **Theo mô hình** | Chi tiêu theo từng mô hình. **Máy tính và mục khác** gồm mức sử dụng không phải mô hình. |
| **Theo nguồn** | Chi tiêu và số lượt chạy theo nơi công việc bắt nguồn: **Chat**, **Ứng dụng chat**, **Quy trình**, **API và các agent khác**, hoặc **Khác** (mức sử dụng không gắn với lượt chạy) |
| **Theo từng người** | Chỉ quản trị viên không gian làm việc: chi tiêu và số lượt chạy theo người bắt đầu công việc. **Tự động** là công việc không ai trực tiếp bắt đầu. |
| **Mọi thứ đều được đo lường** | Từng loại được đo lường, như **Mô hình AI** (gồm cả đầu vào và đầu ra), **Thời gian máy tính đám mây**, **Xem trực tiếp** và **Đọc to** |

### Lọc mức sử dụng

Dưới khoảng thời gian, các chip thu hẹp mọi con số trên màn hình:

- **Tất cả bot**: một bot (hiện khi không gian làm việc có hơn một bot).
- **Tất cả mô hình**: một mô hình (hiện khi đã dùng hơn một mô hình).
- **Tất cả nguồn**: chat, ứng dụng chat, quy trình hoặc API.
- **Mọi người**: **Chỉ mình tôi**, hoặc, với quản trị viên, bất kỳ thành viên nào đã bắt đầu công việc.

Bạn cũng có thể chạm vào một dòng trong **Theo bot**, **Theo mô hình**, **Theo nguồn** hoặc **Theo từng người** để lọc theo dòng đó. Các bộ lọc cộng dồn, ví dụ các quy trình của một bot trên một mô hình. Chạm **Xóa** để xem lại mọi thứ. Bản xuất và **Hỏi bot về điều này** dùng số liệu đã lọc và ghi rõ đã lọc theo gì.

Để giữ bản sao, chạm **Xuất CSV**. Số token và **Xuất JSON** nằm trong **Nâng cao**.

::: tip
Chi phí là ước tính từ số token và bảng giá công bố. Hóa đơn của nhà cung cấp mô hình là con số cuối cùng.
:::

Từ CLI:

```sh
casama usage --period day    # or month (the default)
```

Lệnh in tổng và chi phí cùng số token của từng bot. Để có đầu ra máy đọc được, đặt `--json` trước lệnh: `casama --json usage`.

## Xem chi phí của từng câu trả lời

Để xem chi phí của từng câu trả lời trong lúc chat, bật **Cài đặt > Hiện mức sử dụng trên câu trả lời**. Mặc định tắt và được lưu trên từng thiết bị.

Khi bật, một dòng nhỏ nằm dưới tin nhắn cuối của mỗi câu trả lời, ví dụ `$0.0420 · 18.2K tokens · 32s`. Trong lúc bot làm việc, dòng này đếm tăng dần. Nó bao gồm cả các lượt chạy phụ mà bot đã khởi động cho câu trả lời đó. Chạm vào dòng để xem:

- phần lấy từ tín dụng của bạn, và phần khóa riêng hoặc gói ChatGPT của bạn đã chi;
- số token, thời gian trả lời, và số bước bot đã làm;
- từng mục được đo lường, như đầu vào và đầu ra cho từng mô hình, thời gian máy tính đám mây và lượt tìm kiếm web.

**Mở lượt chạy** từ bảng đó hiện toàn bộ dòng thời gian của câu trả lời. Ai thấy được cuộc chat thì cũng thấy được chi phí của nó. Các con số tương tự có từ `GET /v1/runs/{id}/usage`.

## Hỏi bot về mức sử dụng

1. Trên màn hình **Mức sử dụng**, chạm **Hỏi bot về điều này**.
2. Trong **Bot nào nên xem mục này?**, chọn một bot.

Casama bắt đầu cuộc chat mới với bot đó và gửi bản tóm tắt của khoảng thời gian. Bot cũng tự kiểm tra được số liệu trực tiếp: mỗi bot đều có công cụ mức sử dụng chỉ đọc, báo chi tiêu của không gian làm việc theo ngày, tuần, tháng hoặc năm, theo bot, mô hình, ngày và loại được đo lường. Bạn có thể hỏi bất kỳ bot nào "tuần này chúng ta đã chi bao nhiêu?" bất cứ lúc nào.

## Ngân sách của bot

Mỗi bot có hai giới hạn chi tiêu:

| Giới hạn | Mặc định | Điều gì xảy ra khi chạm giới hạn |
| --- | --- | --- |
| Mỗi lượt chạy | $1 | Lượt chạy dừng với thông báo "This run reached its budget" |
| Mỗi ngày | $10 | Các lượt chạy của bot dừng, và lượt mới bị từ chối cho đến ngày hôm sau (nửa đêm UTC) |

Đặt các giới hạn khi tạo bot bằng CLI:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Hoặc truyền `budget` (`per_run_usd`, `daily_usd`) khi tạo bot qua [API](/develop/api).

Bot quản lý các bot khác có thể đặt ngân sách cho bot mà nó tạo hoặc sửa, nhưng không bao giờ cao hơn ngân sách của chính nó. Khi bot giao việc cho subagent, subagent nhận 20% phần còn lại của lượt chạy cha (ít nhất một cent).

### Các giới hạn khác trên mọi lượt chạy

| Giới hạn | Giá trị |
| --- | --- |
| Số bước mỗi lượt chạy | Theo gói: Miễn phí 40, Plus 60, Pro 100, Max 150; 100 khi tự lưu trữ (8 cho [tin chủ động](/guide/routines#check-ins)) |
| Thời gian mỗi lượt chạy | 30 phút |
| Hành động lặp lại | Xem [chốt chặn vòng lặp](/guide/autonomy#the-loop-guard) |

Khi lượt chạy chat hết bước hoặc hết thời gian, bot cho bạn biết đã làm được gì và còn lại gì, và nút **Tiếp tục** hiện dưới câu trả lời. Chạm vào để bắt đầu lượt chạy mới tiếp tục tác vụ từ đó.

Dự án có ngân sách và hạn chót riêng. Xem [Dự án](/guide/projects). Để xem mọi thời gian chờ, chốt chặn cuộc gọi và giới hạn không gian làm việc ở một nơi, xem [Giới hạn](/guide/limits).

## Hạn mức không gian làm việc

Trên máy chủ tự lưu trữ, chủ sở hữu phiên bản có thể giới hạn từng không gian làm việc trong admin console:

1. Mở **Cài đặt → Admin console → Không gian làm việc**.
2. Tìm không gian làm việc và chạm **Sửa hạn mức**.
3. Đặt **Max bots** và **Giới hạn chi tiêu tháng (USD)**. Để trống một trường nếu không giới hạn.
4. Chạm **Lưu**.

Giới hạn tháng tính chi tiêu của không gian làm việc từ đầu tháng dương lịch (UTC). Xem [Không gian làm việc và nhóm](/guide/workspaces#the-admin-console).

## Khi lượt chạy chạm giới hạn

Giới hạn được kiểm tra khi lượt chạy bắt đầu và trước mỗi bước mô hình. Lượt chạy chạm giới hạn sẽ kết thúc ở trạng thái thất bại với thông báo rõ ràng và một mã cố định (với cuộc gọi trực tiếp, xem [Khi cuộc gọi trực tiếp kết thúc vì chạm giới hạn](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Mã | Ý nghĩa |
| --- | --- |
| `budget_exceeded` | Lượt chạy đã chạm ngân sách mỗi lượt chạy |
| `daily_budget_exceeded` | Bot đã chạm ngân sách mỗi ngày |
| `quota_exceeded` | Không gian làm việc đã chạm giới hạn chi tiêu hằng tháng |
| `out_of_credits` | Không gian làm việc Casama Cloud đã hết tín dụng |
| `cloud_daily_cap` | Không gian làm việc Casama Cloud đã chạm [giới hạn mỗi ngày](#daily-limit) của gói. Giới hạn đặt lại lúc nửa đêm UTC. |
| `computer_hours_exceeded` | Không gian làm việc Casama Cloud đã dùng hết giờ máy tính của tháng, nên máy tính không khởi động được. Chat vẫn hoạt động bằng tín dụng. |
| `plan_limit` | Không gian làm việc Casama Cloud vượt một giới hạn của gói, như số máy tính được chạy |
| `max_steps_exceeded` | Lượt chạy đã dùng hết số bước |
| `wall_time_exceeded` | Lượt chạy đã hết thời gian |
| `stuck_looping` | Bot liên tục thất bại theo cùng một cách và đã dừng. **Tiếp tục** sẽ làm tiếp từ chỗ đã dừng |
| `no_model_configured` | Bot chưa có mô hình. Thêm khóa mô hình và chọn mô hình trong **Hồ sơ bot**. |
| `own_provider_required` | Các mô hình của Casama hiện không khả dụng trên gói của bạn. Hãy thêm khóa mô hình riêng trong **Cài đặt → Mô hình** hoặc nâng cấp gói. |
| `own_provider_limit` | Khóa mô hình riêng của bạn đã chạm giới hạn tốc độ hoặc mức trần chi tiêu ở nhà cung cấp. Hãy kiểm tra tài khoản của bạn ở nhà cung cấp đó, hoặc bật **Nếu nhà cung cấp của tôi gặp lỗi, hãy dùng mô hình của Casama** trên khóa. |

## Gói và tín dụng Casama Cloud

Trên Casama Cloud, mỗi không gian làm việc có một gói. Mở **Cài đặt → Thanh toán** để xem.

- **Gói của bạn** hiện gói, cách tính phí (**Thanh toán trên web**, **Thanh toán qua App Store** hoặc **Thanh toán qua Google Play**), khi nào gia hạn hoặc kết thúc, số dư **Tín dụng** và đồng hồ đo tín dụng.
- **Các gói** liệt kê những gì mỗi gói bao gồm: số bot, giờ máy tính mỗi tháng, tín dụng mỗi tháng và địa chỉ email của bot.
- **Tín dụng** (chỉ gói trả phí) liệt kê các gói tín dụng bạn có thể mua.
- **Thêm người** (Pro và Max, gói đăng ký trên web) đặt số người bạn trả tiền thêm ngoài số người của gói.
- Dòng mức sử dụng cho biết bot đã dùng gì trong tháng này và tốn bao nhiêu. Từng khoản phí, kèm máy chủ phát sinh, nằm trong **Nâng cao**.

Chủ sở hữu và quản trị viên có thể đổi gói và mua tín dụng. Thành viên thấy được gói và mức sử dụng.

### Các gói

| Gói | Giá | Tín dụng mỗi tháng | Bot | Máy tính (chạy cùng lúc) | Giờ máy tính mỗi tháng | Thành viên | Dung lượng Thư viện |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Miễn phí** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | $15 mỗi tháng hoặc $150 mỗi năm | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | $49 mỗi tháng hoặc $490 mỗi năm | $15 | Không giới hạn | 5 (2) | 100 | 3 | 50 GB |
| **Max** | $99 mỗi tháng hoặc $899 mỗi năm | $30 | Không giới hạn | 10 (2) | 300 | 10 | 200 GB |

Mỗi gói cũng cho bot [địa chỉ email riêng](/guide/bot-email):

| Gói | Địa chỉ | Thư mỗi ngày | Thư gửi người mới mỗi ngày | Dung lượng hộp thư mỗi địa chỉ |
| --- | --- | --- | --- | --- |
| **Miễn phí** | 1 | 20 | không có (trả lời bạn và những người bạn cho phép) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro và Max cũng có thể trả theo tuần ($7.99, $19.99 và $39.99). Gói tuần có cùng giới hạn với gói tháng và nhận một phần tư tín dụng của gói tháng mỗi tuần đã trả; gói tuần không có dùng thử miễn phí, và không bán thêm người.

Mỗi gói cũng giới hạn số tiền bot được chi cho khóa mô hình của chính Casama trong một ngày ($0.25 với Miễn phí, $5 với Plus, $10 với Pro và $25 với Max). Gói lớn hơn cũng có máy tính lớn hơn: 1 vCPU và 1 GB bộ nhớ với Miễn phí và Plus, 2 với Pro và 4 với Max. Gói có thể thay đổi, nên **Thanh toán** luôn hiện các gói hiện hành.

Dung lượng Thư viện tính những gì bot lưu trong [Thư viện](/guide/library). Với [Casama Link](/guide/casama-link), Miễn phí và Plus kết nối được một máy chủ tự lưu trữ, Pro ba và Max mười, và xem trực tiếp khi không ở nhà có từ gói Plus trở lên.

**Chạy cùng lúc:** khởi động thêm một máy tính sẽ cho một máy không ai dùng trong 2 phút đi ngủ. Nếu tất cả đều đang được dùng, việc khởi động bị từ chối cho đến khi có máy rảnh.

**Dùng thử Pro:** Gói Pro được dùng thử miễn phí 7 ngày, mỗi người một lần nếu bạn chưa từng có gói đăng ký nào. Trong thời gian dùng thử, không gian làm việc nhận $2 tín dụng và 10 giờ máy tính; lần thanh toán đầu tiên sẽ bù thêm cho đủ mức $15 của tháng đó.

**Mỗi người một lần** nghĩa là mỗi hộp thư email một lần: các tài khoản trên cùng hộp thư (như `you+work@gmail.com`, hoặc Gmail có dấu chấm) dùng chung $1 mỗi tháng của gói Miễn phí, bản dùng thử và phần thưởng mời bạn bè, và xóa tài khoản rồi đăng ký lại không làm chúng bắt đầu lại. Tín dụng của gói Miễn phí được cấp cho không gian làm việc miễn phí đầu tiên của tài khoản đầu tiên trên hộp thư đó.

Một người là một thành viên của không gian làm việc. Miễn phí và Plus có một người, là chủ sở hữu, nên muốn mời ai đó cần Pro hoặc Max. Trên web, Pro và Max có thể thêm người với giá $12 mỗi người mỗi tháng ($120 mỗi năm). Một người có thể sở hữu tối đa năm không gian làm việc trên Casama Cloud.

### Tín dụng

Tín dụng là đô la: 1 tín dụng = $1. Đồng hồ đo tín dụng ở đầu **Mức sử dụng** và trên thẻ gói trong **Thanh toán** hiện số dư của bạn (ví dụ **Tín dụng: $7.80**), một thanh cho biết bạn đã dùng bao nhiêu tín dụng của tháng này, và khoảng bao nhiêu lượt chạy nữa với mức chi phí thường lệ của bạn. Thanh chuyển màu hổ phách ở 80% và màu đỏ khi đã hết.

**Lịch sử tín dụng** trong **Cài đặt → Thanh toán** cho biết số dư đến từ đâu: các khoản tín dụng gần nhất được cộng hoặc trừ ngoài mức sử dụng, như tín dụng hằng tháng, gói tín dụng, phần thưởng mời bạn bè hoặc quà chào mừng, hoàn tiền, hoặc tín dụng đã hết hạn. Chi phí của từng cuộc chat nằm trong **Mức sử dụng**, không phải ở đây.

Tín dụng trả cho mọi thứ Casama Cloud chạy cho bạn: mô hình AI trên khóa của Casama, thời gian máy tính đám mây, xem trực tiếp, cuộc gọi trực tiếp, hình ảnh và video, đọc to và đọc chính tả, và các ứng dụng kết nối qua tài khoản trình kết nối riêng của Casama. Mức sử dụng được trừ vào số dư mỗi phút. Mọi lượt chạy trên Casama Cloud đều cần tín dụng, vì ngay cả lượt chạy ngắn cũng có thể dùng một vài thứ trong số này.

Tín dụng thuộc về không gian làm việc, không thuộc về một người. Phần lớn tín dụng có thời hạn:

| Tín dụng | Có hiệu lực đến |
| --- | --- |
| Tín dụng đi kèm của một tháng | Cuối tháng tiếp theo |
| Gói tín dụng mua trên web hoặc trong ứng dụng máy tính, và phần thưởng | 12 tháng |
| Gói tín dụng mua trên App Store hoặc Google Play | Không bao giờ hết hạn |

Tín dụng sắp hết hạn sớm nhất được dùng trước. Chỉ không gian làm việc Miễn phí cũ nhất của bạn nhận tín dụng hằng tháng của gói Miễn phí.

Lượt chạy thất bại do Casama hoặc nhà cung cấp mô hình không tốn tín dụng mô hình: mức sử dụng mô hình được miễn, hoặc được hoàn lại nếu đã bị trừ. Thời gian máy tính vẫn bị tính phí, vì máy tính đã chạy. Lượt chạy dừng vì chạm giới hạn, bị lặp, hoặc do bạn tự dừng vẫn bị tính phí như thường.

Khi số dư của không gian làm việc giảm xuống dưới $1 sau lần sử dụng gần đây, chủ sở hữu nhận thông báo, tối đa một lần mỗi tuần.

### Giới hạn mỗi ngày

Mỗi gói cũng có giới hạn mỗi ngày về số tiền Casama Cloud chi cho bạn trong một ngày: mô hình trên khóa của Casama, cuộc gọi trực tiếp, hình ảnh, đọc to và ứng dụng. Thời gian máy tính không tính ở đây; nó có số giờ hằng tháng riêng.

| Gói | Giới hạn mỗi ngày |
| --- | --- |
| Miễn phí | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

Giới hạn tự dừng lượt chạy, kể cả khi vẫn còn tín dụng. Dưới đồng hồ đo tín dụng, **Giới hạn hôm nay** hiện số tiền đã chi hôm nay so với giới hạn (ví dụ **$0.10 / $0.25**) và thời điểm đặt lại. Nó chuyển màu đỏ khi chạm giới hạn. Ngày được đặt lại lúc nửa đêm UTC. Để vượt giới hạn, hãy nâng cấp.

### Màn hình trả phí

Khi không gian làm việc dùng hết một thứ mà gói bao gồm, màn hình trả phí mở ra trên bất cứ thứ gì bạn đang làm, kèm lý do (ví dụ "Your plan allows 3 bots. Upgrade to add more.") và các gói trả phí đặt cạnh nhau. Đóng nó để quay lại chỗ cũ, như bảng **Bot mới** đang điền dở. Thành viên được yêu cầu nhờ chủ sở hữu hoặc quản trị viên nâng cấp. Điều này xảy ra khi:

- Số dư tín dụng bằng hoặc dưới không. Lượt chạy mới bị từ chối cho đến khi bạn thêm tín dụng hoặc đổi gói.
- Không gian làm việc đã dùng hết giờ máy tính của tháng và bot cần máy tính. Chỉ máy tính dừng; chat vẫn hoạt động bằng tín dụng. **Mức sử dụng** hiện số giờ dưới phần tín dụng.
- Tạo thêm bot hoặc máy tính, hoặc thêm thành viên, sẽ vượt giới hạn của gói.
- Công việc của bot chạm một giới hạn khác của gói, như giới hạn mỗi ngày trên mô hình của Casama.

Không gian làm việc trả phí bị hết tín dụng sẽ nhận một bảng gói tín dụng thay vào đó, với **Xem các gói** bên dưới.

Ở gói Miễn phí, **Thanh toán** còn hiện biểu ngữ **Nâng cấp lên Pro** để mở màn hình trả phí.

### Mua ở đâu

| Nơi bạn dùng ứng dụng | Gói đăng ký | Gói tín dụng |
| --- | --- | --- |
| iPhone, iPad và ứng dụng trên Mac App Store | Mua trong ứng dụng. Ở Mỹ, có thêm liên kết thanh toán trên web. | Mua trong ứng dụng |
| Android | Google Play | Google Play |
| Web, Windows, Linux và ứng dụng Mac tải từ web | Thanh toán trên web | Thanh toán trên web |

Gói tín dụng có loại $10 và $25 tín dụng, dành cho không gian làm việc dùng gói trả phí. Trên web, giá bằng mệnh giá. Trên App Store và Google Play, giá cao hơn một chút, vì các cửa hàng giữ lại một phần.

Để quản lý hoặc hủy gói đăng ký, chạm **Quản lý gói đăng ký**. Casama tự động kiểm tra lại việc gia hạn trên App Store và Google Play trước khi một kỳ hết hạn, nên thông thường bạn không cần khôi phục sau khi gia hạn hoặc đổi gói; **Khôi phục giao dịch mua** vẫn có sẵn làm phương án thủ công nếu bạn cài lại ứng dụng trên điện thoại. Hủy gói đăng ký trên cửa hàng vẫn giữ quyền truy cập đến hết kỳ đã trả; hoàn tiền sẽ chấm dứt quyền truy cập.

**Giao dịch mua thử nghiệm** (như TestFlight hoặc người kiểm thử giấy phép Play) bật các tính năng của gói với giới hạn dành cho người kiểm thử ($3 tín dụng mỗi tháng, $1 mỗi ngày, 1 máy tính, 5 giờ máy tính) và không dùng mất lượt dùng thử miễn phí thật của bạn.

### Đổi gói và mã giảm giá

Nếu bạn đang trả phí trên web và đổi gói trong Casama, một bảng xác nhận sẽ mở ra trước khi thẻ của bạn bị trừ tiền. Bảng cho biết số tiền trừ ngay (gồm thuế), khoản khấu trừ cho phần chưa dùng của kỳ hiện tại, giá gia hạn và ngày thanh toán tiếp theo, và yêu cầu khóa ứng dụng nếu đã đặt. Không có gì bị trừ tiền cho đến khi bạn chạm **Xác nhận và thanh toán**.

- **Người đăng ký mới** có thể nhập mã giảm giá ngay trên trang thanh toán web.
- **Người đăng ký trên web hiện tại** có thể chạm **Có mã giảm giá?** trên bảng xác nhận đổi gói để xem trước tổng tiền sau giảm giá và điều kiện gia hạn trước khi xác nhận.
- **Ô nhập mã xuất hiện ở đâu:** chỉ trong ứng dụng web, bản dựng máy tính tải trực tiếp, và bản dựng Android không qua Play. Ứng dụng trên App Store và Google Play không bao giờ hiện ô nhập mã giảm giá hay mã quà tặng; người đăng ký qua cửa hàng đổi gói và đổi mã ưu đãi của cửa hàng ngay trong cửa hàng đó.

### Mời bạn bè

Trên Casama Cloud, mỗi người đều có mã mời và liên kết cá nhân trong **Cài đặt → Mời bạn bè**. Khi một người bạn đăng ký bằng mã của bạn và hoàn thành cuộc chat đầu tiên, mỗi người nhận $2 sử dụng miễn phí dưới dạng tín dụng. Bạn có thể nhận thưởng cho tối đa 20 người bạn. Phần thưởng hiện trong **Hạn mức miễn phí đã nhận** trên cùng màn hình, và thành một dòng trong **Lịch sử tín dụng** ở **Cài đặt → Thanh toán**. Chạm nút làm mới ở trên cùng (hoặc kéo xuống) để thấy phần thưởng mới.

Người bạn đã đăng ký mà không qua liên kết của bạn vẫn có thể nhập mã của bạn trong **Có mã của bạn bè?**, trong vòng một tuần sau khi đăng ký. Máy chủ tự lưu trữ không hiện lời mời.

### Gói miễn phí từ Casama

Casama đôi khi tặng một không gian làm việc gói trả phí miễn phí trong một số tháng nhất định: qua email, hoặc bằng mã quà tặng (`G-XXXXX-XXXXX`, hoặc liên kết casama.ai/g/). Khi đó **Cài đặt → Thanh toán** ghi **Miễn phí từ Casama** kèm ngày kết thúc. Gói hoạt động như gói trả phí, với các giới hạn và tín dụng hằng tháng của gói đó; không có gì cần quản lý hay hủy. Gói miễn phí được áp dụng cho một không gian làm việc bạn sở hữu: nếu qua email, là không gian làm việc cũ nhất; nếu bằng mã, là không gian làm việc bạn chọn.

- **Đổi mã** trong ứng dụng web hoặc ứng dụng máy tính tải từ casama.ai: **Cài đặt → Thanh toán → Có mã quà tặng?**, hoặc mở liên kết. Ứng dụng trên App Store và Google Play không nhận mã, nhưng gói sẽ hiện ở đó sau khi đã đổi. Mỗi người chỉ đổi được một mã quà tặng, mãi mãi.
- **Trong tuần cuối**, bạn nhận một lời nhắc, qua thông báo đẩy và email, và nút **Giữ gói Pro** (hoặc tên gói) trên màn hình thanh toán để bắt đầu trả phí trước khi gói kết thúc. Trước tuần đó, không thể mua cùng gói; có thể mua gói khác.
- **Khi kết thúc**, không gian làm việc quay về gói Miễn phí. Tín dụng đã nhận vẫn được giữ. Mua bất kỳ gói nào trong thời gian gói miễn phí sẽ thay thế gói đó.

## Tự lưu trữ: không có gói Cloud

<ReelStrip :ids="['g6', 'g6b']" />

Thanh toán bị tắt trên máy chủ tự lưu trữ trừ khi bạn bật. **Cài đặt → Thanh toán** bị ẩn, và giới hạn gói Cloud không áp dụng. Những gì máy chủ của bạn cho phép đến từ [giấy phép](/self-hosting/licenses) của nó: giấy phép cá nhân dành cho một thành viên. Ngân sách bot và mọi hạn mức do chủ sở hữu phiên bản đặt vẫn áp dụng.

## Giới hạn

- Ứng dụng chưa sửa được ngân sách của bot. Hãy đặt khi tạo bằng CLI hoặc API, hoặc nhờ một bot quản lý bot giảm ngân sách. Chưa thể đổi ngân sách của bot có sẵn trong ứng dụng hay CLI.
- `casama usage` chỉ hỗ trợ `day` và `month`. Dùng ứng dụng để xem theo tuần và năm.
- Chi phí sử dụng là ước tính, không phải hóa đơn.
- Giá chỉ tính bằng đô la Mỹ.

## Liên quan

- [Giới hạn](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Mức tự chủ, phê duyệt và quy tắc hành động](/guide/autonomy)
- [Dự án](/guide/projects)
- [Không gian làm việc và nhóm](/guide/workspaces)
- [Cấu hình tự lưu trữ](/self-hosting/configuration)

## Lượt đặt lại đã lưu

Quản trị viên có thể tặng không gian làm việc của bạn một lượt nạp lại. Xem [Lượt đặt lại đã lưu](/guide/saved-resets) để biết cách dùng, thời hạn và các điều khiển dành cho chủ sở hữu phiên bản.
