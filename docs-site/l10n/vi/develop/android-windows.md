# Bản dựng Android trên Windows

Cách thiết lập PC Windows (x64) để chạy, gỡ lỗi và dựng bản phát hành ứng dụng Casama cho Android (điện thoại và Wear OS) với cùng bộ công cụ như trên Mac. Mọi thứ cài theo từng người dùng; chỉ phần cuối cần quyền quản trị viên.

## Bộ công cụ

| Thành phần | Phiên bản | Vị trí |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | bản cài sẵn có của bạn; `flutter config --enable-android` nếu Android đang tắt |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` dùng nó để ghi `firebase_ids.xml`) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` từ [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (kiểm tra `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | các script viết bằng bash: hãy chạy chúng từ Git Bash |

Gradle 9.5, AGP và Kotlin đến từ Gradle wrapper; không cần cài gì.

Gói SDK. Wrapper `.bat` tách đối số tại dấu `;`, nên hãy viết đường dẫn gói bằng `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Biến môi trường người dùng: `JAVA_HOME` (JDK), `ANDROID_HOME` (SDK), và thêm vào `Path` các thư mục `bin` của JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay và Node. Sau đó chạy `flutter config --jdk-dir <JDK>` và `flutter doctor --android-licenses`.

## Trình giả lập

Dùng image x86_64 (Mac dùng arm64). Trình giả lập chạy trên Windows Hypervisor Platform: `emulator -accel-check` phải báo "WHPX … is installed and usable".

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Ký và cấu hình cho bản dựng phát hành

Bố cục giống trên Mac: upload keystore và `android-key.properties` nằm trong `%USERPROFILE%\.config\casama\` (ngoài repo; `storeFile` là đường dẫn tuyệt đối dùng dấu gạch chéo xuôi), và `client/android/key.properties` là bản sao của tệp đó. Chúng lấy từ các mục trong kho mật khẩu "Casama · Android upload key (ai.casama.app)" và "Casama · Android upload keystore file (base64)". Kiểm tra khóa bằng `keytool` đối chiếu với `UPLOAD_CERT_SHA256` trong `scripts/release-android.sh`, và giới hạn quyền các tệp cho riêng người dùng của bạn (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` là JSON trong "Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)". `client/config/maps.json` chứa `CASAMA_GOOGLE_MAPS_KEY` và `CASAMA_MAPTILER_KEY` từ các mục tương ứng trong kho mật khẩu, cùng `CASAMA_HERE_MAPS_KEY` nếu bạn có.

Kho mật khẩu: `scripts/release-android.sh` chỉ tìm được phiên Bitwarden trên Linux (`bw-session`) và macOS (Keychain). Trên Windows, hãy export `BW_SESSION` trong Git Bash trước khi chạy.

## Cần quyền quản trị viên (một lần)

- **Gỡ lỗi qua USB:** cài Google USB driver từ cửa sổ lệnh có quyền quản trị: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Đường dẫn dài:** đặt `LongPathsEnabled=1` trong `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, để các bản dựng NDK và CMake trong worktree phát hành (`~/.cache/casama-release/android-<build>`) không vượt giới hạn 260 ký tự.
- Tùy chọn: Android Studio (`winget install Google.AndroidStudio`) để dùng trình gỡ lỗi và layout inspector, cùng các ngoại lệ Windows Defender cho bản checkout, SDK và `%USERPROFILE%\.gradle`.

## Chạy và phát hành

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
