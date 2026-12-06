# Trang web và tên miền

Trang web bot dựng cho bạn có thể lên mạng tại một địa chỉ bạn có thể đọc cho người khác: một tên trên tên miền trang web của Casama chỉ với một lần chạm, hoặc tên miền của riêng bạn. Khách truy cập mở như mọi trang web khác, qua HTTPS, không cần đăng nhập.

Trang web là một trong các [trang](/guide/pages) của bạn: cùng trang đó trong [Thư viện](/guide/library), với cùng các phiên bản và thay đổi. Đưa lên mạng sẽ khiến trang thành công khai.

## Đưa trang web lên mạng

<ReelEmbed id="e1" />

1. Nhờ bot làm một trang web, ví dụ "Làm trang web ba trang cho tiệm bánh của tôi, có biểu mẫu liên hệ."
2. Mở trang web trong **Thư viện** và chạm **Xuất bản lên web**.
3. Chọn tên địa chỉ. Địa chỉ đầy đủ hiện ra khi bạn gõ, và Casama kiểm tra xem tên còn trống không.
4. Chạm **Xuất bản**.

Địa chỉ là `https://<name>.<sites domain>`, ví dụ `https://crumb-bakery.<sites domain>`. Địa chỉ hoạt động ngay. Khi đã lên mạng, màn hình của trang web hiện địa chỉ kèm **Sao chép** và **Mở**, cùng:

- **Cho phép công cụ tìm kiếm tìm thấy**: tắt lúc đầu. Khi tắt, công cụ tìm kiếm được yêu cầu không liệt kê trang web. Ở gói Miễn phí, tùy chọn này luôn tắt.
- **Dùng tên miền của bạn**: đưa trang web lên một tên miền mà không gian làm việc của bạn có, ở nơi máy chủ hỗ trợ.
- **Gỡ xuất bản**: đưa trang web xuống khỏi mạng. Trang chuyển sang riêng tư, và địa chỉ vẫn thuộc về bạn, nên xuất bản lại sẽ đưa trang trở lại cùng địa chỉ đó.

Bot cũng có thể đưa một trang của chính mình lên mạng bằng `sites.publish`. Bot luôn hỏi bạn trước, vì trang sẽ thành công khai.

### Tên địa chỉ

- Từ 3 đến 40 ký tự: chữ cái a đến z, chữ số và dấu gạch nối, không bắt đầu hoặc kết thúc bằng dấu gạch nối.
- Một số tên được giữ cho Casama (như `www`, `mail`, `api`, `admin`, `login`, `support`), và không dùng được những tên trông giống trang đăng nhập của công ty khác (ngân hàng, công ty thanh toán, trang email hay mạng xã hội lớn).
- Bạn có thể đổi địa chỉ trang web mỗi ngày một lần. Tên cũ được giữ 90 ngày, để liên kết cũ không bao giờ hiện trang web của người khác. Không gian làm việc của bạn có thể lấy lại tên đó sớm hơn.

### Trang web phục vụ những gì

- Trang là trang chủ, tại `/`. Các tệp khác của trang web nằm ở đường dẫn riêng: `/about.html`, `/img/logo.png`. Liên kết đến `/about` mở `about.html` (hoặc `about/index.html`).
- Tệp `404.html` trong các tệp của trang web được hiện cho những địa chỉ không tồn tại.
- `robots.txt` và `sitemap.xml` được tạo sẵn cho bạn trừ khi trang web có tệp riêng. Khi chưa cho phép công cụ tìm kiếm, `robots.txt` yêu cầu chúng tránh xa.
- Biểu mẫu hoạt động trên mọi trang của trang web nhận dữ liệu nhập. Câu trả lời gửi đến Casama, không bao giờ đến máy chủ khác. Xem [Trang nhận dữ liệu nhập](/guide/pages#pages-that-take-input).
- Trang web chỉ tải tệp của chính nó. Script, kiểu dáng, phông chữ và hình ảnh từ trang web khác không tải được; liên kết thông thường đến trang web khác vẫn hoạt động.
- Trang được cập nhật cho khách truy cập trong vòng một phút sau khi thay đổi.

### Nhờ bot làm trang web tốt

Bot được hướng dẫn cách dựng trang web cho mạng: một tệp `index.html`, liên kết tương đối, tiêu đề và mô tả trên mọi trang, một tệp `favicon.ico`, và `404.html` riêng nếu bạn muốn. Để chứng minh quyền sở hữu với Google Search Console, hãy nhờ bot thêm thẻ meta hoặc tệp mà Google đưa cho bạn.

### Huy hiệu và báo cáo

Mọi trang web trên địa chỉ Casama đều hiện một liên kết nhỏ **Made with Casama · Report** ở góc. Khách truy cập dùng **Report** để báo cho Casama về lừa đảo, phần mềm độc hại hoặc bất cứ điều gì bất hợp pháp. Khi ba người khác nhau báo cáo một trang web, trang đó ngừng hoạt động trên mọi địa chỉ cùng lúc cho đến khi có người kiểm tra. Trang riêng của tên miền trang web cũng nhận báo cáo theo địa chỉ.

## Dùng tên miền của bạn

Trang web cũng có thể mở tại một tên miền mà không gian làm việc của bạn sở hữu, như `www.crumbbakery.com`. Quản trị viên không gian làm việc kết nối tên miền trong **Cài đặt** → **Tên miền**, hoặc từ màn hình của trang web bằng **Dùng tên miền của bạn**.

1. Chạm **Kết nối tên miền bạn sở hữu** và gõ tên miền: `crumbbakery.com`, `www.crumbbakery.com` hoặc tên miền phụ như `shop.crumbbakery.com`. Chọn trang web mà tên miền sẽ hiện.
2. Casama hiện các bản ghi DNS cần thêm, mỗi bản ghi có nút **Sao chép**. Thêm chúng ở nơi quản lý DNS của tên miền (thường là công ty bạn đã mua tên miền). Khi Casama biết công ty đó, các bước sẽ được viết riêng cho công ty đó.
3. Casama tự kiểm tra: mỗi phút trong giờ đầu tiên, sau đó mỗi giờ. **Kiểm tra lại** kiểm tra ngay. Cạnh mỗi bản ghi, bạn thấy Casama đã tìm thấy nó hay chưa.
4. Khi đã tìm thấy các bản ghi, tên miền được cấp chứng chỉ (thường mất vài phút), rồi hiện **Đang hoạt động**. Từ đó trở đi, khách truy cập địa chỉ Casama của trang web sẽ được chuyển đến tên miền của bạn.

### `www` và tên miền gốc

Gõ `crumbbakery.com` hoặc `www.crumbbakery.com` đều kết nối cả hai. `www` luôn hoạt động: đó là một bản ghi CNAME. Việc `crumbbakery.com` có mở được trang web hay không tùy thuộc vào công ty DNS của bạn:

| DNS của bạn | Những gì bạn thêm cho `crumbbakery.com` |
|---|---|
| Cloudflare | Một CNAME ở gốc (Cloudflare làm phẳng nó), đặt thành **DNS only**, cùng bản ghi TXT |
| Mọi nơi khác | Bật **chuyển tiếp** từ `crumbbakery.com` đến `https://www.crumbbakery.com` tại nhà đăng ký tên miền của bạn |

Màn hình tên miền cho biết trường hợp nào áp dụng. Một máy chủ là **Chính**; mọi máy chủ khác của trang web chuyển khách truy cập đến đó. **Đặt làm chính** để thay đổi.

### Duy trì kết nối

- Các bản ghi phải được giữ nguyên chừng nào tên miền còn hiện trang web của bạn. Casama kiểm tra mỗi ngày một lần xem chúng còn không. Nếu thiếu 7 ngày liên tiếp, tên miền sẽ chuyển sang **Đã ngắt kết nối**, và bạn nhận email. Hãy thêm lại các bản ghi và chạm **Kiểm tra lại**.
- Bản ghi không bao giờ tìm thấy sẽ bị bỏ sau 7 ngày, và chứng chỉ không bao giờ được cấp sẽ bị bỏ sau 72 giờ; tên miền hiện **Cần chú ý** kèm lý do. **Kiểm tra lại** sẽ bắt đầu lại từ đầu.
- Mỗi tên miền chỉ thuộc về một không gian làm việc tại một thời điểm. Nếu không gian làm việc khác đã bắt đầu kết nối nhưng chưa từng thêm bản ghi, bạn có thể tiếp nhận sau một giờ. Nếu không gian làm việc khác đã chứng minh quyền sở hữu, Casama hiện một bản ghi TXT để bạn thêm nhằm chứng minh tên miền là của bạn, rồi chuyển nó sang.
- **Ngắt kết nối** gỡ tên miền đã kết nối khỏi Casama. Hãy xóa cả các bản ghi ở công ty DNS của bạn.

Bot có thể hướng một trang web của chính mình đến tên miền mà không gian làm việc đã có bằng `domains.connect`. Bot luôn hỏi trước. Bot không thể kết nối, mua hay chuyển tên miền.

## Mua tên miền

Trên Casama Cloud, quản trị viên không gian làm việc dùng gói trả phí có thể mua tên miền cho trang web mà không cần đụng đến DNS.

1. Trong **Cài đặt** → **Tên miền**, chạm **Tìm tên miền** và gõ một tên hoặc vài từ. Casama hiện các tên trên từng đuôi tên miền đang bán (.com .net .org .co .io .app .dev .xyz .me .info), kèm giá năm đầu và giá gia hạn. Tên đã có người dùng và tên cao cấp được làm mờ.
2. Chạm **Mua**. Lần đầu tiên, điền thông tin người đăng ký: cá nhân hoặc doanh nghiệp đứng tên tên miền. Email mặc định là email tài khoản của bạn. Đánh dấu chấp nhận [điều khoản tên miền](/guide/domain-terms).
3. Thanh toán trong trình duyệt. Khi bật **Tự động gia hạn**, lần thanh toán này cũng lưu phương thức thanh toán để gia hạn, và các lần mua sau sẽ được trừ vào đó mà không cần qua trình duyệt.
4. Casama đăng ký tên miền, thiết lập DNS và hướng tên miền đến trang web bạn đã chọn. Tên miền hoạt động sau vài phút, bạn không cần thêm gì.

Những điều cần biết:

- **Giá chưa gồm thuế**; nhà cung cấp thanh toán sẽ cộng thuế ở nơi áp dụng. Giá gia hạn được tính từ chi phí của nhà đăng ký vào ngày đó và hiện trên màn hình của tên miền cũng như trong thông báo một tháng trước.
- **Không hoàn tiền sau khi tên miền đã được đăng ký.** Nếu một tên miền đã thanh toán không đăng ký được (người khác đã lấy trước, giá đã tăng, hoặc nhà đăng ký từ chối), Casama tự hoàn tiền đầy đủ cho bạn và báo cho bạn biết.
- **Xác nhận email người đăng ký.** Trong vòng 15 ngày, nhà đăng ký gửi email đến địa chỉ của người đăng ký; hãy mở và xác nhận. Quy định về tên miền yêu cầu điều này, và tên miền sẽ ngừng hoạt động cho đến khi hoàn tất. Màn hình của tên miền hiện bước này cho đến khi xong.
- Tên miền được đăng ký mỗi lần một năm và gia hạn hằng năm. Thông tin đăng ký được giữ kín: nhà đăng ký ẩn chúng khỏi tra cứu công khai miễn phí.
- Một không gian làm việc có thể mua 3 tên miền trong 30 ngày đầu và 10 tên miền mỗi tháng sau đó. Lần mua đầu tiên của một không gian làm việc hoàn toàn mới sẽ được Casama kiểm tra trước khi đăng ký, có thể mất vài giờ.
- Mua và gia hạn có trên web, ứng dụng máy tính, và ứng dụng iPhone, iPad và Mac trên App Store Mỹ. Trong ứng dụng Android, và ứng dụng App Store ở nơi khác, bạn có thể xem, kết nối và quản lý tên miền, và tắt tự động gia hạn; hãy mua hoặc gia hạn từ Casama trên web hoặc ứng dụng máy tính.

Bot có thể tra tên và giá bằng `domains.search`, và câu trả lời của bot có liên kết đến **Tìm tên miền**. Chỉ con người mới mua được tên miền.

## Giữ tên miền đã mua

Mọi thứ về tên miền đã mua đều có trên màn hình của nó trong **Cài đặt** → **Tên miền**.

### Gia hạn

- **Tự động gia hạn** (bật theo mặc định) trừ tiền vào phương thức thanh toán đã lưu khi mua, khoảng hai tuần trước khi tên miền hết hạn, theo giá gia hạn của ngày hôm đó. Nếu trừ tiền thất bại, Casama báo cho bạn và thử lại vào 10, 7 và 3 ngày trước.
- Bạn nhận thông báo và email một tháng trước (kèm giá và việc có bị trừ tiền hay không), một tuần trước và một ngày trước. Đây là thông báo bắt buộc về tài sản của bạn, nên vẫn được gửi kể cả khi các email khác đã tắt.
- **Gia hạn ngay** gia hạn thêm một năm bất cứ lúc nào, trong trình duyệt. Gia hạn sớm không bao giờ mất ngày: một năm được cộng vào ngày hết hạn hiện tại.
- Khi tắt **Tự động gia hạn**, bạn vẫn nhận mọi thông báo và không bị trừ tiền.

### Nếu tên miền hết hạn

- Vào ngày hết hạn, tên miền ngừng hoạt động, và trang web trên đó cũng vậy.
- Trong 25 ngày sau đó, bạn vẫn gia hạn được với giá thông thường bằng **Gia hạn ngay**. Bạn nhận lời nhắc 3 ngày và 20 ngày sau đó.
- Sau đó nhà đăng ký sẽ thu hồi tên miền. Có thể vẫn khôi phục được trong một thời gian, với phí khôi phục, bằng cách liên hệ hỗ trợ; điều này không được đảm bảo.

### Bản ghi DNS

**Bản ghi DNS** hiện các bản ghi của tên miền, đọc trực tiếp từ nhà đăng ký. Thêm, sửa hoặc xóa bản ghi A, AAAA, CNAME, MX, TXT và SRV: cho email ở nhà cung cấp khác (MX, SPF, DKIM, DMARC), tên miền phụ trỏ đi nơi khác, hoặc bản ghi xác minh trang web. Các bản ghi mà trang web Casama của bạn dùng được đánh dấu và khóa; ngắt kết nối trang web mới gỡ được chúng.

Hiện trang web khác trên tên miền phụ (`shop.bakery.com`) không cần bản ghi nào: chỉ cần kết nối, Casama sẽ tự thêm bản ghi.

### Thông tin liên hệ và email người đăng ký

**Thông tin liên hệ** thay đổi thông tin người đăng ký cho mọi tên miền mà không gian làm việc đã mua. Email đã thay đổi phải được xác nhận lại: nhà đăng ký gửi email đến địa chỉ mới. Cho đến khi email người đăng ký được xác nhận, màn hình của tên miền hiện bước này kèm **Gửi lại**, và Casama nhắc bạn vào 3, 7 và 12 ngày sau khi mua.

### Chuyển tên miền sang nhà đăng ký khác

1. Trên màn hình của tên miền, chạm **Chuyển sang nhà đăng ký khác**. Tên miền mới không thể chuyển trong 60 ngày sau khi mua (quy định về tên miền); màn hình cho biết ngày cụ thể.
2. Chủ sở hữu không gian làm việc gõ tên miền để xác nhận. Bạn có thể được yêu cầu đăng nhập lại.
3. Casama mở khóa tên miền và hiện mã chuyển một lần. Đưa mã đó cho nhà đăng ký mới. Chủ sở hữu nhận email báo đã cấp mã, còn quản trị viên nhận thông báo.
4. **Khóa lại** sẽ khóa lại nếu bạn đổi ý; Casama tự khóa lại sau 14 ngày nếu chưa bắt đầu chuyển.

Khi chuyển xong, tên miền hiện là đã kết nối: trang web vẫn hoạt động chừng nào DNS của tên miền ở nhà đăng ký mới vẫn trỏ về đây.

### Xóa không gian làm việc có tên miền đã mua

Tên miền vẫn được đăng ký cho người đăng ký đến khi hết hạn, nhưng ngừng gia hạn và trang web trên đó ngừng hoạt động. Người đăng ký nhận một email thông báo, và có thể nhờ bộ phận hỗ trợ cấp mã chuyển để chuyển tên miền đi.

## Giới hạn

| | Miễn phí | Plus | Pro | Max |
|---|---|---|---|---|
| Trang web đang hoạt động | 1 | 3 | 10 | 50 |
| Tên miền (đã kết nối hoặc đã mua) | 0 | 1 | 5 | 20 |
| Công cụ tìm kiếm được liệt kê trang web | Không | Có | Có | Có |

Khi đã chạm giới hạn, hãy gỡ xuất bản một trang web trước khi xuất bản trang khác, hoặc nâng cấp. Máy chủ tự lưu trữ không có giới hạn.

Nếu gói của bạn thay đổi và không gian làm việc có nhiều tên miền hơn mức gói bao gồm, không có gì thay đổi trong 14 ngày; bạn được báo vào ngày đầu tiên và ngày thứ mười. Sau đó các tên miền mới nhất vượt giới hạn sẽ **Đã tạm dừng**: khách truy cập được chuyển đến địa chỉ Casama riêng của trang web, địa chỉ này vẫn hoạt động. Không có gì bị xóa, và nâng cấp sẽ đưa chúng trở lại trong vòng một giờ.

Trang web ngừng phục vụ ngay khi trang được đặt riêng tư, bị xóa khỏi Thư viện, bị gỡ sau báo cáo, hoặc khi không gian làm việc bị đình chỉ. Hoàn tác việc xóa sẽ đưa trang web trở lại.

## Ai có thể xuất bản

Bất kỳ ai thay đổi được trang: người mà trang được tạo cho và những người quản lý bot. Trên Casama Cloud, bạn cần đã xác nhận địa chỉ email.

## Máy chủ tự lưu trữ

Địa chỉ trang web bị tắt cho đến khi máy chủ có tên miền trang web, và tên miền đã kết nối cần máy chủ tạo chứng chỉ cho chúng. Xem [Cấu hình](/self-hosting/configuration#sites-and-domains). Trên máy chủ tự lưu trữ, bản ghi TXT luôn bắt buộc.
