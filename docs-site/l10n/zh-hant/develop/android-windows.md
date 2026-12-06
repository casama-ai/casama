# 在 Windows 上建置 Android

如何設定 Windows PC（x64），以和 Mac 相同的工具鏈執行、偵錯 Casama Android App（手機和 Wear OS），並建置發行版本。所有東西都以使用者身分安裝，只有最後一節需要系統管理員。

## 工具鏈

| 元件 | 版本 | 位置 |
| --- | --- | --- |
| Flutter | 3.50.x（D-212） | 沿用你現有的安裝；若 Android 已關閉，執行 `flutter config --enable-android` |
| JDK | Temurin 17（zip） | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24（zip） | `%LOCALAPPDATA%\Programs\nodejs`（`package-android.sh` 用它寫入 `firebase_ids.xml`） |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2，來自 [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) 的 `gplay-windows-amd64.exe`（請核對 `checksums.txt`） | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh、Git Bash | | 指令碼是 bash：請在 Git Bash 中執行 |

Gradle 9.5、AGP 和 Kotlin 由 Gradle wrapper 提供，不需要另外安裝。

SDK 套件。`.bat` wrapper 會在 `;` 處分割參數，所以套件路徑請用 `/` 書寫：

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

使用者環境變數：`JAVA_HOME`（JDK）、`ANDROID_HOME`（SDK），並在 `Path` 中加入 JDK 的 `bin`、`platform-tools`、`emulator`、`cmdline-tools\latest\bin`、gplay 和 Node。接著執行 `flutter config --jdk-dir <JDK>` 和 `flutter doctor --android-licenses`。

## 模擬器

使用 x86_64 映像檔（Mac 使用 arm64）。模擬器在 Windows Hypervisor Platform 上執行：`emulator -accel-check` 應該顯示「WHPX … is installed and usable」。

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## 發行版本的簽署和設定

配置和 Mac 相同：上傳金鑰庫和 `android-key.properties` 放在 `%USERPROFILE%\.config\casama\`（存放庫之外；`storeFile` 是使用正斜線的絕對路徑），而 `client/android/key.properties` 是該檔案的副本。它們來自保險庫項目「Casama · Android upload key (ai.casama.app)」和「Casama · Android upload keystore file (base64)」。用 `keytool` 核對金鑰是否與 `scripts/release-android.sh` 中的 `UPLOAD_CERT_SHA256` 相符，並將檔案權限限制為只有你的使用者（`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`）。

`client/config/telemetry.json` 是「Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)」中的 JSON。`client/config/maps.json` 存放來自各自保險庫項目的 `CASAMA_GOOGLE_MAPS_KEY` 和 `CASAMA_MAPTILER_KEY`，若你有 `CASAMA_HERE_MAPS_KEY` 也一併放入。

保險庫：`scripts/release-android.sh` 只會在 Linux（`bw-session`）和 macOS（鑰匙圈）上找到 Bitwarden 工作階段。在 Windows 上，請先在 Git Bash 中 export `BW_SESSION` 再執行。

## 需要系統管理員（一次）

- **USB 偵錯：** 從提升權限的命令提示字元安裝 Google USB 驅動程式：`pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`。
- **長路徑：** 在 `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem` 下設定 `LongPathsEnabled=1`，讓發行 worktree（`~/.cache/casama-release/android-<build>`）中的 NDK 和 CMake 建置不會碰到 260 個字元的限制。
- 選用：Android Studio（`winget install Google.AndroidStudio`），可使用其偵錯工具和版面配置檢查器；以及為 checkout、SDK 和 `%USERPROFILE%\.gradle` 設定 Windows Defender 排除項目。

## 執行與發行

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
