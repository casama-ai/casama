# Kết nối thiết bị và sức khỏe

Kết nối thiết bị cho phép bot dùng dữ liệu cá nhân từ điện thoại hoặc máy tính của bạn, như lịch, danh bạ và bản tóm tắt sức khỏe hằng ngày. Hãy dùng khi bạn muốn bot lên kế hoạch theo lịch của bạn, tra một liên hệ, hoặc nhận ra bạn ngủ ít hơn thường lệ. Dữ liệu chỉ thuộc về bạn: ngay cả quản trị viên không gian làm việc cũng không xem được.

## Chia sẻ dữ liệu từ một thiết bị

1. Trên thiết bị, mở **Cài đặt** → **Nâng cao** → **Kết nối thiết bị**.
2. Bật một loại dữ liệu. Hộp thoại xin quyền của hệ thống chỉ xuất hiện vào lúc này.
3. Tùy chọn đặt **Giữ trong** và **Chỉ mô hình riêng tư** (xem bên dưới).

Mỗi loại đều tắt cho đến khi bạn bật. Bật một loại chưa cho bot nào quyền truy cập.

## Cho bot đọc dữ liệu

Lần đầu bot cần một loại dữ liệu, bot sẽ hỏi trong chat: "Anna muốn dùng lịch của bạn". Chạm **Cho phép** hoặc **Để sau**. Dù chọn gì, bot vẫn tiếp tục.

Bạn cũng có thể cho phép bot trước khi bot hỏi: trong **Kết nối thiết bị**, mở **Nâng cao**, rồi trong loại dữ liệu đó chạm **Cho phép một bot** và chọn bot. Các bot được phép cũng hiện ở đó. Chạm **×** bên cạnh một bot để ngừng cho phép.

Các quy tắc:

- Bot chỉ đọc dữ liệu thiết bị của bạn trong các lượt chạy thay mặt bạn: chat của bạn và quy trình của bạn. Đồng đội chat với cùng bot đó sẽ không nhận được gì.
- Bạn chỉ có thể cho phép những bot bạn có quyền truy cập.
- Nếu thiết bị của bạn trực tuyến trong 15 phút gần nhất, bot trước tiên yêu cầu thiết bị đọc mới và chờ tối đa 10 giây. Nếu không, bot nhận các bản tóm tắt được lưu gần nhất, kèm thời điểm của chúng.
- Mỗi lần đọc đều hiện trên dòng thời gian của lượt chạy: loại nào, bao nhiêu mục, những ngày nào và thiết bị nào.
- Dữ liệu thiết bị đến bot với nhãn không đáng tin, vì tiêu đề lịch và các văn bản tương tự đến từ người khác.

## Khi quyền trên điện thoại đang tắt

Cho phép bot là một công tắc; quyền của chính điện thoại là công tắc khác. Nếu Casama không đọc được vị trí, lịch, danh bạ hay sức khỏe của bạn vì quyền trên điện thoại đang tắt, bot sẽ hiện một thẻ có nút mở hộp thoại hệ thống hoặc đúng trang cài đặt. Nếu bạn chạm trên thiết bị khác, điện thoại của bạn sẽ nhận thông báo: chạm vào đó để hoàn tất. Cài đặt → Quyền liệt kê mọi quyền Casama dùng trên thiết bị bạn đang dùng.

Ba quyền hoạt động khác với các quyền còn lại:

- **Sức khỏe trên iPhone:** iOS chỉ hiện bảng Sức khỏe một lần và không bao giờ cho ứng dụng biết quyền đọc nào bị từ chối. Sau đó, **Mở Sức khỏe** sẽ mở ứng dụng Sức khỏe: chạm ảnh của bạn, rồi **Ứng dụng**, rồi **Casama**, và bật những gì bot được đọc. Dòng này hiện là đã bật khi Casama đọc được số bước chân của bạn.
- **Sức khỏe trên Android:** ứng dụng trên Google Play chưa có Sức khỏe (xem [Dữ liệu sức khỏe](#health-data)). Trong bản build có tính năng này, dòng này kiểm tra những gì Health Connect thực sự đã cấp, và đề nghị cài Health Connect khi chưa có.
- **Vị trí luôn bật trên iPhone:** dòng này xin quyền **Luôn luôn** ngoài quyền **Khi dùng ứng dụng**. iOS chỉ đề nghị nâng cấp đó một lần; sau đó dòng này mở Cài đặt.

## Mỗi nền tảng chia sẻ gì

| Loại              | iOS | Android | macOS | Windows | Linux | Những gì được chia sẻ                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Lịch          | Có | Có     |       |         |       | Mỗi ngày một bản tóm tắt, từ hôm qua đến 30 ngày tới |
| Danh bạ          | Có | Có     | Có   |         |       | Tên, số điện thoại và địa chỉ email             |
| Dữ liệu sức khỏe       | Có | Có     |       |         |       | Bản tóm tắt hằng ngày và theo buổi tập (xem bên dưới)              |
| Địa điểm            | Có | Có     |       |         |       | Đến và rời các địa điểm đã đặt tên (iOS); địa điểm đã đặt tên bạn đang ở khi Casama đang mở (Android) |
| Thông báo     |     | Có     |       |         |       | Thông báo từ các ứng dụng bạn chọn                     |
| Hoạt động máy tính |     |         | Có   | Có     | Có   | Số phút mỗi ứng dụng và các tiêu đề cửa sổ hàng đầu, theo từng giờ      |

Ứng dụng web không chia sẻ dữ liệu thiết bị. Bản tóm tắt lịch chứa tối đa 100 sự kiện mỗi ngày. Dữ liệu được làm mới khi ứng dụng mở hoặc quay lại phía trước.

Địa điểm và thông báo chủ yếu dùng cho trình kích hoạt thiết bị, như "khi tôi rời chỗ làm". Xem [Quy trình](/guide/routines). Hoạt động máy tính là một phần của ngữ cảnh máy tính. Xem [Máy tính của bạn](/guide/companion).

## Bot thêm sự kiện

Bot có thể thêm sự kiện vào lịch của bạn. Với mức tự chủ mặc định, bot làm việc này mà không hỏi; hãy đặt bot ở mức **Hỏi trước khi làm** nếu bạn muốn duyệt từng sự kiện. Sự kiện được thêm vào lịch mặc định có thể ghi của thiết bị được thấy gần đây nhất. Nếu thiết bị đó không phản hồi trong 20 giây, bot được báo rằng việc này sẽ diễn ra khi thiết bị trực tuyến trở lại.

## Dữ liệu sức khỏe

Sức khỏe kết nối với Apple Health trên iPhone và iPad. Trên Android, tính năng này đọc Health Connect, nhưng ứng dụng trên Google Play tạm thời chưa có và sẽ quay lại trong bản phát hành sau; bản build bạn tự tạo có thể bật nó bằng `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh`. Chỉ chia sẻ bản tóm tắt, không bao giờ chia sẻ số đo thô như chuỗi nhịp tim hay các đoạn giấc ngủ. Máy chủ từ chối mọi thứ khác.

| Bản tóm tắt | Nội dung                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Ngày     | Giờ bắt đầu, kết thúc, số phút ngủ và số phút từng giai đoạn ngủ; số bước; năng lượng hoạt động; số buổi tập; nhịp tim lúc nghỉ; biến thiên nhịp tim; cân nặng |
| Buổi tập | Hoạt động, bắt đầu, kết thúc, số phút, năng lượng, quãng đường và nhịp tim trung bình                                             |

Thiết bị của bạn tự tạo các bản tóm tắt này. Giấc ngủ được tính cho buổi sáng nó kết thúc. Mỗi lần ứng dụng mở hoặc quay lại, dữ liệu 7 ngày gần nhất được tải lên, nên buổi sáng bị lỡ sẽ được bù lại.

**Theo dõi chu kỳ**, **Đường huyết** và **Huyết áp** là các công tắc riêng trong Sức khỏe, mặc định tắt. Quyền hệ thống của chúng chỉ được xin khi bạn bật, và máy chủ loại bỏ chúng trừ khi bạn đã bật.

Khi bot đọc dữ liệu sức khỏe, mỗi ngày được so sánh với 30 ngày trước đó của chính bạn (cần ít nhất 5 ngày trước), bằng lời đơn giản: "thấp hơn mức thường ngày của bạn", "gần mức thường ngày của bạn" hoặc "cao hơn mức thường ngày của bạn". Bot không bao giờ đưa ra lời khuyên y tế.

::: warning Dữ liệu sức khỏe và mã hóa
Trên Casama Cloud, dữ liệu sức khỏe chỉ được lưu khi mã hóa lúc lưu trữ đang bật cho một không gian làm việc bạn sở hữu. Nếu không, việc tải lên bị từ chối với thông báo "Health data needs encryption at rest". Máy chủ tự lưu trữ quyết định bằng `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` hoặc `off`; `auto` yêu cầu mã hóa khi bật tính phí). Xem [Quyền riêng tư và dữ liệu](/guide/privacy).
:::

## Cài đặt quyền riêng tư theo từng loại

| Cài đặt                  | Chức năng                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Giữ trong**             | Thời gian giữ số đo: **Chỉ trực tiếp**, 7, 30 hoặc 90 ngày, hoặc một năm ở nơi đó là mặc định |
| **Chỉ mô hình riêng tư**  | Chỉ những bot mà mọi mô hình đều chạy trên máy này hoặc trong mạng riêng mới đọc được            |

Mặc định là một năm cho lịch, danh bạ và sức khỏe, và 90 ngày cho địa điểm và thông báo. Với **Chỉ trực tiếp**, lần đọc mới được gửi tới bot mà không được lưu.

**Chỉ mô hình riêng tư** tính mọi mô hình trong thiết lập của bot, kể cả mô hình dự phòng. Mỗi mô hình phải dùng khóa có địa chỉ cục bộ hoặc riêng tư, như `localhost`, một dải IP riêng, hoặc tên `.local` hay `.internal`.

## Tắt và quên

- Tắt một loại sẽ xóa các số đo đã lưu của loại đó.
- **Quên thiết bị này**, trong **Thiết bị khác của bạn**, xóa mọi thứ thiết bị đó đã chia sẻ.
- Số đo hết hạn được tự động xóa.
- Bản xuất dữ liệu quyền riêng tư bao gồm thiết bị, số đo và quyền của bot, và xóa tài khoản sẽ xóa dữ liệu thiết bị ngay lập tức.

Mọi số đo của thiết bị được mã hóa lúc lưu trữ bằng khóa của không gian làm việc cũ nhất bạn sở hữu có bật mã hóa, nếu có.

## Giới hạn

- Lời nhắc và ảnh chưa có bộ thu thập trong ứng dụng, nên chúng không xuất hiện trong **Kết nối thiết bị**. Bot xin thêm lời nhắc sẽ không hoàn tất được.
- Lịch trên macOS, Windows và Linux chưa được thu thập.
- Lịch, danh bạ và sức khỏe không được làm mới ở nền. Dữ liệu cập nhật khi bạn mở ứng dụng.
- Chưa phải bộ thu thập nào cũng đã được kiểm tra trên điện thoại thật.

## Liên quan

- [Quy trình](/guide/routines)
- [Máy tính của bạn](/guide/companion)
- [Quyền riêng tư và dữ liệu](/guide/privacy)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
