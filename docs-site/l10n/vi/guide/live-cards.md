# Thẻ trực tiếp: thời tiết, giá cả và nhiều hơn nữa

Hỏi bot về thời tiết, giá cả, tỷ giá hay giờ ở nơi nào đó, bot sẽ trả lời bằng một **thẻ dữ liệu thật** kèm một câu, chứ không phải một đoạn văn chắp vá từ kết quả tìm kiếm. Mỗi thẻ đều ghi số liệu lấy từ đâu và lúc nào, và tự cập nhật trong lúc bạn xem.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Những gì bot hiển thị dưới dạng thẻ

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Hỏi về | Bạn nhận được |
|---|---|
| Thời tiết hiện tại, hôm nay, ngày mai, một ngày trong tuần hoặc cả tuần | Thẻ thời tiết với bầu trời đúng như hiện tại, các giờ sắp tới, khả năng mưa, gió, chỉ số UV và giờ hoàng hôn; chuyển giữa Hiện tại, Hôm nay, Ngày mai và 7 ngày |
| Chất lượng không khí, giờ mặt trời mọc và lặn, mặt trăng | Chất lượng không khí kèm mức và các chất ô nhiễm; thẻ mặt trời và mặt trăng với giờ vàng và tuần trăng |
| Cảnh báo thời tiết (Mỹ) | Các cảnh báo đang có hiệu lực, kèm việc cần làm |
| Một cổ phiếu, chỉ số hoặc đồng tiền mã hóa (AAPL, PSEi, Bitcoin) | Thẻ giá với biểu đồ có thể kéo xem, khoảng thời gian từ 1 ngày đến 5 năm, biên độ trong ngày và trong năm; hỏi nhiều mã cùng lúc sẽ thành danh sách theo dõi |
| Cổ phiếu biến động mạnh, thị trường hôm nay | Mã tăng mạnh nhất, giảm mạnh nhất và giao dịch sôi động nhất; các chỉ số chính, vàng, dầu và bitcoin |
| Đổi tiền (USD sang PHP) | Bộ chuyển đổi có thể nhập số và đảo chiều, kèm xu hướng 30 ngày |
| Giờ ở nơi khác, hoặc giờ họp qua nhiều múi giờ | Đồng hồ thế giới luôn chạy |
| Ngày lễ | Những ngày lễ sắp tới, có đánh dấu kỳ nghỉ dài |
| Động đất, bão và áp thấp | Bản đồ và danh sách, gần nhất xếp trước |
| Một từ, một người, một địa điểm hay một sự vật | Thẻ từ điển (có phát âm) hoặc tóm tắt bách khoa |
| Một cuốn sách | Bìa sách, tác giả, năm xuất bản và điểm đánh giá |
| Giá vé máy bay vào ngày cố định ("chuyến bay rẻ nhất từ Manila đi Tokyo 12–19 tháng 3") | Thẻ giá vé với giá thật, hãng bay, giờ bay và điểm dừng; dải ngày quanh ngày bạn chọn; sắp xếp và lọc (rẻ nhất, nhanh nhất, bay thẳng, thời điểm trong ngày, hãng bay, có hành lý); chạm vào một giá vé để xem mọi chuyến bay và điểm nối chuyến; **Đặt vé** mở trang đặt vé |
| Ngày bay rẻ nhất ("tháng 3 bay đi Tokyo ngày nào rẻ nhất?") | Lịch cả tháng với giá rẻ nhất mỗi ngày, đánh dấu thấp, bình thường hoặc cao; chạm vào một ngày để xem giá vé |
| Nên đi đâu ("tháng 3 từ Manila có thể bay đi đâu dưới ₱8.000?", "những nơi rẻ nhất ở Nhật") | Bản đồ và danh sách những nơi rẻ nhất, mỗi thành phố một giá vé; chạm vào một nơi để xem các ngày |
| Xem đầy đủ một lựa chọn ("cho mình biết thêm về cái thứ hai") | Mọi chuyến bay, điểm nối chuyến giữa chúng, hành lý và những điểm cần xem kỹ |
| Đặt ngay hay chờ thêm ("giá này cho chặng Manila đi Tokyo tháng 3 có tốt không?") | Thẻ xu hướng giá: giá vé rẻ nhất hiện tại, khoảng giá thường thấy của Google Flights cho chuyến đi và vị trí của giá hôm nay trong khoảng đó, cùng diễn biến giá. Tính là một lượt tìm kiếm Google Flights |
| Các mục theo dõi giá của bạn ("các mục theo dõi giá của mình thế nào rồi?") | Mỗi chuyến đi, khách sạn hay sản phẩm đang theo dõi, kèm giá hiện tại, diễn biến giá, mức giá mục tiêu và ngày kết thúc |
| Chỗ ở ("khách sạn ở Shinjuku từ 12 đến 15 tháng 3 dưới ₱8.000") | Thẻ chỗ ở với giá thật từ nhiều trang đặt phòng: ảnh, hạng sao, điểm đánh giá của khách, khoảng cách, trang rẻ nhất và điều kiện của nó; sắp xếp và lọc (rẻ nhất, đánh giá cao nhất, gần nhất, hủy miễn phí, bữa sáng), bản đồ có ghim giá, và so sánh tối đa bốn nơi cạnh nhau |
| Một khách sạn ("Hotel Gracery từ 12 đến 15 tháng 3 giá bao nhiêu?", "cho mình biết thêm về cái thứ hai") | Giá của từng trang đặt phòng kèm điều kiện (hủy miễn phí, bữa sáng, trả tiền tại khách sạn), tiện nghi và bản đồ. Hỏi xem ảnh, đánh giá hoặc những gì ở gần đó thì trang Google của khách sạn sẽ được thêm vào, tính là một lượt tìm kiếm Google |
| Khi nào nên đi ("khi nào đi Tokyo rẻ nhất?") | Giá khách sạn theo tháng cho hạng 3, 4 và 5 sao, đánh dấu tháng rẻ nhất. Đây là dự báo, không phải giá trực tiếp |
| Đồ cần mua ("tai nghe không dây dưới ₱2.000") | Thẻ sản phẩm từ các cửa hàng ở nước bạn: hình ảnh, giá, giảm giá nếu có, điểm đánh giá và cửa hàng; sắp xếp và lọc theo cửa hàng; so sánh tối đa bốn sản phẩm |
| Mua ở đâu rẻ nhất ("cái thứ ba mua ở đâu rẻ nhất?") | Một sản phẩm với giá, phí giao hàng và tổng tiền ở từng cửa hàng, thấp nhất xếp trước, kèm mô tả sản phẩm và nhận xét của người mua |
| Đặt chỗ ở hoặc mua hàng ("đặt cái thứ hai", hoặc **Đặt giúp tôi** trên thẻ khách sạn, **Mua giúp tôi** trên thẻ sản phẩm) | Trước khi trả bất kỳ khoản nào, sẽ có thẻ **Kiểm tra trước khi bot thanh toán** ghi rõ đó là gì, người bán, ngày hoặc số lượng và tổng tiền. Không có khoản nào được thanh toán cho đến khi bạn chạm **Xác nhận và thanh toán**; **Thay đổi** hoặc **Hủy** sẽ dừng lại. Sau đó bot đặt chỗ hoặc mua hàng trong trình duyệt của bot |
| Một lượt đặt chỗ hoặc đơn hàng bot đã tạo, hoặc email xác nhận bot đã đọc | Thẻ **Đặt chỗ của bạn** (trang web, ngày nhận phòng và trả phòng, mã xác nhận để sao chép, số tiền đã trả) hoặc thẻ đơn hàng với mã đơn và trạng thái: đã đặt, đã gửi, đang giao, đã giao |
| Mã vận đơn của bưu kiện | Bưu kiện đang ở đâu, lấy từ DHL hoặc dịch vụ theo dõi nếu máy chủ có; nếu không thì có nút **Theo dõi trên …** dẫn đến trang của hãng vận chuyển, bot cũng có thể mở trang này trong trình duyệt trên máy tính của bot và đọc giúp bạn |
| Tỷ số và bảng xếp hạng (NBA, EPL, LaLiga, F1 và nhiều giải khác) | Các trận hôm nay với tỷ số trực tiếp, hoặc bảng xếp hạng |
| Liên kết công thức nấu ăn, sản phẩm, phim hoặc sự kiện | Thẻ dựng từ chính dữ liệu của trang: nguyên liệu thật của công thức tự điều chỉnh theo số khẩu phần bạn chọn |

Bot cũng tạo thẻ từ những gì bot biết hoặc tìm được: công thức nấu ăn, so sánh, ưu và nhược điểm, các bước, dòng thời gian, công cụ tính khoản vay, tiết kiệm, tiền tip và đổi đơn vị, xúc xắc và công cụ chọn ngẫu nhiên, bản dịch, danh bạ, câu đố, nhãn dinh dưỡng và đồng hồ đếm ngược. Các thẻ này ghi **Do bot viết; có thể sai sót** trừ khi có nêu nguồn.

Hãy yêu cầu **bản tóm tắt sáng** hoặc **tổng quan chuyến đi**, nhiều thẻ sẽ gộp lại trong một lưới. Bản tóm tắt sáng hằng ngày của bạn mở đầu bằng một lưới như vậy.

Nếu bạn nêu tên một trang web cụ thể hoặc yêu cầu bot dùng trình duyệt của chính bạn (ví dụ "qua Google Flights" hoặc "mở trong trình duyệt của mình"), bot sẽ làm đúng như bạn yêu cầu thay vì dùng thẻ trực tiếp.

## Bạn có thể làm gì với thẻ

- **Làm mới:** thẻ trên màn hình tự cập nhật (thời tiết mỗi nửa giờ, giá mỗi phút khi thị trường mở cửa). Chạm nút làm mới để có dữ liệu mới nhất ngay. Việc này không dùng đến bot hay tín dụng của bạn.
- **Chế độ xem khác:** chạm Hôm nay, Ngày mai hoặc 7 ngày trên thẻ thời tiết, hoặc từ 1D đến 5Y trên thẻ giá.
- **Menu ⋯:** ghim thẻ vào tiện ích (thẻ vẫn tự cập nhật ở đó), sao chép dạng văn bản, chia sẻ dưới dạng ảnh, hoặc báo cáo dữ liệu sai.

**Giá vé máy bay** lấy từ Kiwi.com trước, và từ Google Flights khi Kiwi không có kết quả. Tìm kiếm trên Kiwi là miễn phí. Trên Casama Cloud, một lượt tìm kiếm Google Flights có kết quả tốn **$0.05 tín dụng** và hiện trong mức sử dụng của câu trả lời; mỗi gói có vài lượt mỗi ngày (Miễn phí 3, Plus 20, Pro 50, Max 100). Giá vé được kiểm tra lại trên trang đặt vé trước khi bạn thanh toán, và Casama không bán vé.

Thao tác trên thẻ chuyến bay không phải chờ bot. Chạm vào một ngày khác trên dải ngày của thẻ giá vé, một ngày hoặc mũi tên trên lịch, hay một địa điểm trên thẻ bản đồ, ứng dụng sẽ hỏi thẳng máy chủ. Việc này miễn phí và mất khoảng một giây. Các thao tác này luôn dùng Kiwi.com, không bao giờ dùng Google Flights. **Mở trong trò chuyện** trong bảng sẽ nhờ bot tìm kiếm đó, để bạn có thẻ giá vé có thể theo dõi.

Lịch dùng cho chuyến một chiều, hoặc chuyến khứ hồi có độ dài cố định ("trong 5 đêm"): giá mỗi ngày là giá khởi hành vào ngày đó. Giá trên lịch được giữ tối đa 6 giờ; giá vé của chính ngày đó luôn mới.

Khám phá hoạt động với "bất cứ đâu" (bạn có thể nói chỉ đi nước ngoài, hoặc chỉ trong nước, và đưa ra ngân sách) hoặc với một quốc gia. Không hỗ trợ khu vực như "châu Âu".

Một giá vé có thể kèm cảnh báo: **Vé tách rời** (các hãng bay khác nhau trên một chiều của giá vé Kiwi.com, nên lỡ chuyến nối có thể không được bảo vệ; hãy yêu cầu "không vé tách rời" để loại chúng ra), quá cảnh qua đêm, đổi sân bay, và quá cảnh dưới một giờ hoặc trên 8 giờ.

Khi bạn hỏi chuyến bay mà không nói đi đâu hay khi nào, bot hiện một biểu mẫu ngắn: địa điểm có tra cứu sân bay (hoặc **Mọi nơi**), ngày hoặc **Cả tháng**, hành khách và hạng ghế. **Sửa tìm kiếm** trên bất kỳ thẻ chuyến bay nào mở cùng biểu mẫu đó đã điền sẵn. Bạn cũng có thể yêu cầu ngân sách, chỉ bay hoặc loại trừ một số hãng, thời điểm khởi hành trong ngày, tính sẵn hành lý ký gửi, hoặc thời gian bay dài nhất.

Khi Google Flights trả lời, thẻ giá vé còn hiện lịch sử giá của Google cho chặng bay dưới dạng biểu đồ nhỏ.

**Bưu kiện** với mã DHL được tra bằng chính dịch vụ của DHL, miễn phí. Với các hãng vận chuyển khác, Casama Cloud hỏi một dịch vụ theo dõi: lượt tra tìm thấy bưu kiện tốn **$0.02 tín dụng**, lượt không tìm thấy thì miễn phí, và hỏi lại trong vòng một giờ hoặc làm mới thẻ không mất gì. Mỗi gói có vài lượt tra tính phí mỗi ngày (Miễn phí 3, Plus 15, Pro 40, Max 80). Khi không dùng được dịch vụ này, thẻ sẽ dẫn đến trang theo dõi của chính hãng vận chuyển.

**Theo dõi giá:** chạm **Theo dõi giá** trên thẻ giá vé, trên thẻ của một khách sạn hoặc một sản phẩm, hoặc nhờ bot theo dõi. Bạn có thể đặt mức giá muốn chờ, hoặc để trống để nhận mọi lần giảm mạnh (từ 10% trở lên). Casama kiểm tra chuyến đi vài giờ một lần, miễn phí, và gửi thông báo cho bạn khi giá giảm, tối đa một lần mỗi ngày. Mục theo dõi dừng sau ngày khởi hành hoặc sau 60 ngày; bạn có thể dừng sớm hơn trên thẻ hoặc trong **Cài đặt > Thẻ thông tin**. Khách sạn và sản phẩm được kiểm tra hai lần mỗi ngày. Sản phẩm được theo dõi trên Shopify, hoặc trên trang riêng của cửa hàng; nếu không đọc được trang đó, thẻ sẽ báo là không thể theo dõi. Mỗi không gian làm việc có thể theo dõi 10 mức giá cùng lúc. Dòng theo dõi trên thẻ và thẻ danh sách theo dõi cho thấy giá vé đã thay đổi thế nào từ khi bạn bắt đầu theo dõi. Mỗi người chỉ thấy các mục theo dõi của riêng mình, kể cả trong cuộc chat chung.

Một số liên kết đặt chỗ có thể là liên kết tiếp thị liên kết. Khi đó, thẻ sẽ ghi rằng Casama có thể nhận hoa hồng; giá bạn trả vẫn như cũ.

Giá từ thị trường chứng khoán bị trễ khoảng 15 phút, và thẻ có ghi rõ điều này. Không có gì trên thẻ là lời khuyên tài chính, và không thẻ nào mua hay bán gì cả.

## Thành phố chính và đơn vị

Mở **Cài đặt > Thẻ thông tin**:

- **Thành phố chính** được dùng khi bạn hỏi mà không nêu địa điểm ("lát nữa có mưa không?"). Chỉ lưu thành phố, không bao giờ lưu địa chỉ của bạn. Nếu chưa đặt, bot dùng thành phố chính của múi giờ bạn.
- **Đơn vị** cho nhiệt độ, gió, lượng mưa và khoảng cách. Cho đến khi bạn chọn, đơn vị sẽ theo múi giờ của bạn.
- **Đỏ là tăng** hiển thị giá tăng bằng màu đỏ, như thị trường ở Trung Quốc, Nhật Bản và Hàn Quốc.
- **Nguồn dữ liệu** liệt kê các dịch vụ đứng sau thẻ, kèm ghi công của từng dịch vụ.

## Quyền riêng tư

Khi thẻ được tạo hoặc làm mới, dịch vụ dữ liệu chỉ nhận đúng thứ cần tra: một địa điểm được làm tròn khoảng một km, một mã chứng khoán, một loại tiền, một từ, một chuyến đi (địa điểm, ngày, số hành khách), một chỗ ở (địa điểm, ngày, số khách) hoặc món bạn đang tìm mua và quốc gia của bạn. Dịch vụ không bao giờ nhận tên, tài khoản hay cuộc chat của bạn. Xem [Quyền riêng tư và bảo mật](/guide/privacy).

## Tự lưu trữ

Thẻ trực tiếp hoạt động mà không cần khóa: thời tiết, tỷ giá, tiền mã hóa, động đất, bão, ngày lễ và tra cứu đều lấy từ các dịch vụ công cộng miễn phí. Máy chủ có thu phí người dùng cần khóa riêng cho một vài dịch vụ, vì một số dịch vụ miễn phí chỉ dành cho mục đích phi thương mại. Xem `LIVE_*` trong `.env.example`.

Giá vé máy bay hoạt động mà không cần khóa, qua máy chủ MCP của Kiwi.com. Để thêm Google Flights, đặt `LIVE_SERPAPI_KEY` (khóa SerpApi) và giữ `LIVE_SERPAPI_MONTHLY_CAP` dưới mức gói SerpApi của bạn; `LIVE_FARES=off` tắt giá vé. Theo dõi giá không cần thêm gì; chỉ dùng Kiwi.com. Để kiếm tiền từ lượt đặt chỗ, đặt `LIVE_FARES_AFFILIATE_URL` thành liên kết của mạng tiếp thị liên kết của bạn, với `{url}` ở chỗ đặt trang đặt vé (`LIVE_FARES_AFFILIATE_HOSTS` liệt kê các trang đặt vé được áp dụng, mặc định `kiwi.com`). Để có nút **So sánh trên Aviasales** dưới mỗi thẻ giá vé, đặt `LIVE_FARES_COMPARE_URL` thành liên kết tiếp thị liên kết của bạn, với `{url}` ở chỗ đặt trang tìm kiếm Aviasales, ví dụ một liên kết Travelpayouts `https://tp.media/r?marker=…&trs=…&p=4114&u={url}`.

Giá khách sạn hoạt động mà không cần khóa, qua máy chủ MCP của trivago, còn giá sản phẩm qua danh mục của Shopify. Khi đặt `LIVE_SERPAPI_KEY`, Google Hotels trả lời khi trivago không có kết quả, và Google Shopping trả lời các tìm kiếm sản phẩm trước tiên (đây là nguồn duy nhất có mọi cửa hàng của một quốc gia); mỗi lượt tìm kiếm Google được tính vào `LIVE_SERPAPI_MONTHLY_CAP` và, trên máy chủ có thu phí, tốn tín dụng của không gian làm việc như một lượt tìm kiếm Google Flights. `LIVE_STAYS=off` và `LIVE_PRODUCTS=off` tắt các tính năng này; `LIVE_STAYS_ORDER` và `LIVE_PRODUCTS_ORDER` đặt thứ tự (`trivago`, `google`, `shopify`). Shopify yêu cầu cho biết ai đang gọi: `LIVE_SHOPIFY_PROFILE_URL` trỏ đến một tệp công khai nêu điều đó (mặc định là tệp của Casama). Theo dõi giá khách sạn và sản phẩm chỉ dùng các nguồn miễn phí. Để kiếm tiền từ liên kết, đặt `LIVE_STAYS_COMPARE_URL` (liên kết **Compare on Booking.com**, một liên kết tiếp thị liên kết có `{url}`) hoặc `LIVE_PRODUCTS_AFFILIATE` (liên kết cửa hàng theo tên miền, dạng JSON); thẻ nào có liên kết như vậy sẽ ghi rõ.

Lịch, thẻ địa điểm, dải ngày và các thao tác chạm trên chúng cần Kiwi.com (mặc định). Máy chủ đặt `LIVE_FARES_ORDER=serpapi` chỉ giữ thẻ giá vé và phần chi tiết của nó. Không cần cấu hình gì thêm.

Theo dõi bưu kiện hoạt động mà không cần khóa: thẻ dẫn đến trang theo dõi của hãng vận chuyển. Để có trạng thái trực tiếp, đặt `LIVE_DHL_KEY` (Shipment Tracking API miễn phí của DHL từ developer.dhl.com, 250 lượt gọi mỗi ngày, cho mã DHL), `LIVE_SHIP24_KEY` (Ship24, mọi hãng vận chuyển; gói miễn phí có 100 lượt gọi mỗi tháng, nên giữ `LIVE_SHIP24_MONTHLY_CAP` dưới mức gói của bạn) hoặc `LIVE_17TRACK_KEY` (17TRACK, trả phí, mọi hãng vận chuyển). Bot cũng có thể đề xuất máy chủ MCP theo dõi miễn phí của AfterShip để dùng cá nhân.
