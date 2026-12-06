# Cập nhật và khôi phục phiên bản

Một bản phát hành tự lưu trữ mới ra cùng với các bản cập nhật máy chủ của Casama Cloud, để máy chủ tự lưu trữ có thể chạy đúng những gì Cloud chạy. Mỗi bản phát hành ghim từng image theo digest của nó.

## Trong ứng dụng máy tính

Ứng dụng kiểm tra bản phát hành mới mỗi ngày. Khi có, hãy chọn **Cập nhật**. Ứng dụng sẽ:

1. Sao lưu máy chủ.
2. Kéo các image mới.
3. Áp dụng migration cơ sở dữ liệu và khởi động phiên bản mới.
4. Chờ máy chủ báo rằng nó hoạt động tốt.

Nếu kiểm tra tình trạng thất bại, ứng dụng quay về các image bạn đã chạy trước đó.

## Trên máy chủ

```sh
casama selfhost update
```

Lệnh này làm tương tự: sao lưu, kéo image, migration, khởi động, kiểm tra tình trạng, và quay về các image trước đó nếu kiểm tra thất bại. Cài đặt trong `.env` và dữ liệu của bạn được giữ nguyên.

Nếu bạn cài thủ công và không dùng CLI, hãy sao lưu trước, rồi giải nén bản phát hành mới hơn đè lên thư mục cài đặt và chạy lại `./install.sh`. Nó giữ `.env`. Cách này không tự quay về phiên bản cũ.

Lượt chạy vẫn tiếp tục sau khi khởi động lại. Lượt chạy đang chờ phê duyệt, khóa hoặc tiếp quản sẽ tiếp tục, và thời gian chờ không tính vào giới hạn thời gian của lượt chạy.

## Sau khi cập nhật

- Kiểm tra máy chủ bằng `casama selfhost status` và bảng điều khiển quản trị.
- Máy tính nhận image máy tính mới, cùng tệp và thông tin đăng nhập của chúng, vào lần tiếp theo chúng ngủ rồi thức dậy hoặc khởi động lại.

## Nếu bản cập nhật đã bị khôi phục về trước

Máy chủ của bạn lại chạy phiên bản trước đó. Việc khôi phục phiên bản đưa lại các image trước đó, không phải cơ sở dữ liệu: những thay đổi cơ sở dữ liệu mà bản cập nhật đã thực hiện vẫn còn. Nếu phiên bản trước không khởi động được trên đó, hãy khôi phục bản sao lưu được tạo trước khi cập nhật (bên dưới). Đọc log, sửa những gì chúng báo, và thử lại:

```sh
casama selfhost logs migrate api worker
```

Bản sao lưu được tạo trước khi cập nhật vẫn nằm trên đĩa. Để đưa cả dữ liệu trở lại, xem [Khôi phục](/self-hosting/operations#restore).

## Phiên bản

Một phiên bản có dạng `2026.11.26-c20edba`: ngày và commit được dùng để dựng nó. `images.env` trong thư mục cài đặt ghi lại phiên bản bạn đang chạy, dưới dạng `CASAMA_ENGINE_VERSION`. Bản phát hành mới nhất được liệt kê tại `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Liên quan

- [Vận hành](/self-hosting/operations)
- [Giấy phép](/self-hosting/licenses)
- [Khắc phục sự cố](/self-hosting/troubleshooting)
