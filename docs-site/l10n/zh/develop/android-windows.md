# 在 Windows 上构建 Android 版

如何配置一台 Windows PC（x64），使用与 Mac 相同的工具链来运行、调试和发布构建 Casama Android 应用（手机和 Wear OS）。所有内容都按用户安装；只有最后一节需要管理员权限。

## 工具链

| 组件 | 版本 | 位置 |
| --- | --- | --- |
| Flutter | 3.50.x（D-212） | 使用你现有的安装；如果 Android 已关闭，运行 `flutter config --enable-android` |
| JDK | Temurin 17（zip） | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24（zip） | `%LOCALAPPDATA%\Programs\nodejs`（`package-android.sh` 用它写入 `firebase_ids.xml`） |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2，来自 [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) 的 `gplay-windows-amd64.exe`（请核对 `checksums.txt`） | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh、Git Bash | | 脚本都是 bash：请在 Git Bash 中运行 |

Gradle 9.5、AGP 和 Kotlin 由 Gradle wrapper 提供，无需安装。

SDK 软件包。`.bat` 包装脚本会在 `;` 处拆分参数，所以软件包路径请用 `/` 书写：

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

用户环境变量：`JAVA_HOME`（JDK）、`ANDROID_HOME`（SDK），并在 `Path` 中加入 JDK 的 `bin`、`platform-tools`、`emulator`、`cmdline-tools\latest\bin`、gplay 和 Node。然后运行 `flutter config --jdk-dir <JDK>` 和 `flutter doctor --android-licenses`。

## 模拟器

使用 x86_64 镜像（Mac 使用 arm64）。模拟器运行在 Windows Hypervisor Platform 上：`emulator -accel-check` 应显示 "WHPX … is installed and usable"。

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## 发布构建的签名与配置

布局与 Mac 相同：上传密钥库和 `android-key.properties` 放在 `%USERPROFILE%\.config\casama\`（在仓库之外；`storeFile` 是使用正斜杠的绝对路径），而 `client/android/key.properties` 是该文件的副本。它们来自保管库条目 "Casama · Android upload key (ai.casama.app)" 和 "Casama · Android upload keystore file (base64)"。用 `keytool` 将密钥与 `scripts/release-android.sh` 中的 `UPLOAD_CERT_SHA256` 进行核对，并将这些文件的权限限制为仅你的用户可访问（`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`）。

`client/config/telemetry.json` 是 "Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)" 中的 JSON。`client/config/maps.json` 包含来自各自保管库条目的 `CASAMA_GOOGLE_MAPS_KEY` 和 `CASAMA_MAPTILER_KEY`，如果你有 `CASAMA_HERE_MAPS_KEY`，也一并加入。

保管库：`scripts/release-android.sh` 只能在 Linux（`bw-session`）和 macOS（钥匙串）上找到 Bitwarden 会话。在 Windows 上，运行它之前请先在 Git Bash 中导出 `BW_SESSION`。

## 需要管理员权限（仅一次）

- **USB 调试：** 在提升权限的命令提示符中安装 Google USB 驱动：`pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`。
- **长路径：** 在 `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem` 下设置 `LongPathsEnabled=1`，这样发布工作树（`~/.cache/casama-release/android-<build>`）中的 NDK 和 CMake 构建就不会触及 260 个字符的限制。
- 可选：安装 Android Studio（`winget install Google.AndroidStudio`）以使用其调试器和布局检查器，并为代码检出目录、SDK 和 `%USERPROFILE%\.gradle` 添加 Windows Defender 排除项。

## 运行与发布

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
