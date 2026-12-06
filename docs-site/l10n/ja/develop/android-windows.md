# WindowsでのAndroidビルド

Windows PC（x64）で、Macと同じツールチェーンを使ってCasamaのAndroidアプリ（スマートフォンとWear OS）を実行、デバッグ、リリースビルドできるように設定する方法です。すべてユーザー単位でインストールし、管理者権限が必要なのは最後のセクションだけです。

## ツールチェーン

| 構成要素 | バージョン | 場所 |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | 既存のインストール。Androidが無効なら`flutter config --enable-android` |
| JDK | Temurin 17（zip） | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24（zip） | `%LOCALAPPDATA%\Programs\nodejs`（`package-android.sh`がこれを使って`firebase_ids.xml`を書き出します） |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2、[tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases)の`gplay-windows-amd64.exe`（`checksums.txt`を確認） | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh、Git Bash | | スクリプトはbashなので、Git Bashから実行します |

Gradle 9.5、AGP、KotlinはGradleラッパーから入るので、インストールは不要です。

SDKパッケージ。`.bat`ラッパーは引数を`;`で区切るので、パッケージのパスは`/`で書きます：

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

ユーザー環境変数：`JAVA_HOME`（JDK）、`ANDROID_HOME`（SDK）、そして`Path`にJDKの`bin`、`platform-tools`、`emulator`、`cmdline-tools\latest\bin`、gplay、Nodeを追加します。次に`flutter config --jdk-dir <JDK>`と`flutter doctor --android-licenses`を実行します。

## エミュレーター

x86_64イメージを使います（Macはarm64）。エミュレーターはWindows Hypervisor Platform上で動きます。`emulator -accel-check`で「WHPX … is installed and usable」と表示されるはずです。

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## リリースビルドの署名と設定

Macと同じ構成です。アップロード用キーストアと`android-key.properties`は`%USERPROFILE%\.config\casama\`（リポジトリの外。`storeFile`はスラッシュ区切りの絶対パス）に置き、`client/android/key.properties`はそのファイルのコピーです。これらは保管庫の項目「Casama · Android upload key (ai.casama.app)」と「Casama · Android upload keystore file (base64)」から取得します。`keytool`でキーを`scripts/release-android.sh`の`UPLOAD_CERT_SHA256`と照合し、ファイルは自分のユーザーだけがアクセスできるようにします（`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`）。

`client/config/telemetry.json`は「Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)」のJSONです。`client/config/maps.json`には、それぞれの保管庫の項目から取得した`CASAMA_GOOGLE_MAPS_KEY`と`CASAMA_MAPTILER_KEY`、あれば`CASAMA_HERE_MAPS_KEY`も入れます。

保管庫：`scripts/release-android.sh`がBitwardenのセッションを見つけられるのは、Linux（`bw-session`）とmacOS（キーチェーン）だけです。Windowsでは、実行する前にGit Bashで`BW_SESSION`をexportしてください。

## 管理者権限が必要な作業（初回のみ）

- **USBデバッグ：** 管理者権限のプロンプトからGoogle USBドライバーをインストールします：`pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`。
- **長いパス：** `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`で`LongPathsEnabled=1`を設定し、リリース用ワークツリー（`~/.cache/casama-release/android-<build>`）でのNDKやCMakeのビルドが260文字の制限に引っかからないようにします。
- 任意：デバッガーとレイアウトインスペクターを使うならAndroid Studio（`winget install Google.AndroidStudio`）、またチェックアウト、SDK、`%USERPROFILE%\.gradle`をWindows Defenderの除外対象に追加します。

## 実行とリリース

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
