# Cài đặt trên máy tính của bạn

Ứng dụng Casama trên máy tính có thể chạy máy chủ ngay trên máy tính của bạn chỉ với một lần bấm. Bạn không cần dùng terminal. Giấy phép cá nhân miễn phí cho một người dùng vào mục đích cá nhân; dùng cho công việc cần [giấy phép doanh nghiệp](/self-hosting/licenses).

<ReelEmbed id="i3b" />

## Những ứng dụng làm được việc này

| Ứng dụng | Chạy trên máy tính này |
| --- | --- |
| Mac, tải từ [casama.ai/download](https://casama.ai/download) | Có |
| Ứng dụng Windows | Có |
| Ứng dụng Linux | Có |
| Mac App Store | Không |
| iPhone, iPad, Android, web | Không. Chúng kết nối với máy chủ của bạn, xem [Dùng máy chủ trên điện thoại](/self-hosting/remote-access) |

## Những gì bạn cần

- **Docker.** Docker Desktop trên Mac hoặc Windows (Windows dùng WSL 2), hoặc Docker với Compose v2 trên Linux. Ứng dụng sẽ giúp bạn cài đặt.
- **Khoảng 10 GB dung lượng đĩa trống.** Lần tải đầu khoảng 2,5 GB; tính cả phần giải nén, các image chiếm khoảng 10 GB. Tệp của bot sẽ chiếm thêm theo thời gian.
- **Bộ nhớ từ 8 GB trở lên.** Tính khoảng 2 GB cho mỗi máy tính đang chạy.
- **Một tài khoản Casama**, để nhận giấy phép cá nhân miễn phí.
- **Một mô hình:** khóa nhà cung cấp của riêng bạn, hoặc một mô hình bạn tự chạy, chẳng hạn trong Ollama.

## Thiết lập

1. Mở ứng dụng. Trên màn hình đăng nhập, chọn **Chạy trên máy Mac này** (**Chạy trên máy tính này** trên Windows và Linux).
2. **Docker.** Ứng dụng tìm Docker. Nếu chưa có, ứng dụng sẽ chỉ bạn đến trình cài đặt. Quá trình thiết lập tiếp tục khi Docker đã chạy.
3. **Máy chủ.** Ứng dụng tải bản phát hành tự lưu trữ mới nhất, ghi cài đặt và khóa bí mật mới, kéo các image về và khởi động máy chủ. Lần khởi động đầu tiên mất vài phút.
4. **Giấy phép.** Đăng nhập bằng tài khoản Casama để nhận giấy phép cá nhân miễn phí. Nếu bạn có khóa doanh nghiệp, hãy nhập khóa đó.
5. **Tài khoản và mô hình.** Tạo tài khoản bạn dùng trên máy chủ này, rồi thêm khóa mô hình hoặc địa chỉ mô hình cục bộ.
6. **Điện thoại (tùy chọn).** Bật [Casama Link](/self-hosting/remote-access) và quét mã bằng điện thoại.

Máy chủ chỉ lắng nghe trên máy tính này. Nếu một cổng cần dùng đã bị chiếm, ứng dụng sẽ chọn cổng khác.

Trên Linux, nếu Docker đang chạy nhưng người dùng của bạn không được phép dùng nó, hãy chạy `sudo usermod -aG docker $USER`, rồi đăng xuất và đăng nhập lại.

## Chạy từ terminal thay thế

CLI cài đặt cùng bản phát hành đó:

```sh
casama selfhost install --local
```

Xem [Cài đặt trên máy chủ](/self-hosting/server) để biết từng bước.

## Luôn cập nhật

Ứng dụng kiểm tra bản phát hành mới mỗi ngày. **Cập nhật** sẽ sao lưu, cài phiên bản mới và quay lại phiên bản cũ nếu phiên bản mới không khởi động đúng. Xem [Cập nhật và khôi phục phiên bản](/self-hosting/updates).

## Liên quan

- [Tự lưu trữ](/self-hosting/)
- [Giấy phép](/self-hosting/licenses)
- [Dùng máy chủ trên điện thoại](/self-hosting/remote-access)
- [Những gì gửi về Casama](/self-hosting/what-goes-home)
- [Khắc phục sự cố](/self-hosting/troubleshooting)
