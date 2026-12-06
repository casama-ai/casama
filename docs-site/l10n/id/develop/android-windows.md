# Build Android di Windows

Cara menyiapkan PC Windows (x64) untuk menjalankan, men-debug, dan membuat build rilis aplikasi Android Casama (ponsel dan Wear OS) dengan toolchain yang sama seperti di Mac. Semuanya terinstal per pengguna; hanya bagian terakhir yang perlu administrator.

## Toolchain

| Komponen | Versi | Lokasi |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | instalasi yang sudah ada; `flutter config --enable-android` kalau Android nonaktif |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` menulis `firebase_ids.xml` dengannya) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` dari [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (periksa `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | skripnya berupa bash: jalankan dari Git Bash |

Gradle 9.5, AGP, dan Kotlin berasal dari Gradle wrapper; tidak ada yang perlu diinstal.

Paket SDK. Wrapper `.bat` memisahkan argumen di `;`, jadi tulis path paket dengan `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Lingkungan pengguna: `JAVA_HOME` (JDK), `ANDROID_HOME` (SDK), dan di `Path` folder `bin` milik JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay, dan Node. Lalu `flutter config --jdk-dir <JDK>` dan `flutter doctor --android-licenses`.

## Emulator

Gunakan image x86_64 (Mac memakai arm64). Emulator berjalan di Windows Hypervisor Platform: `emulator -accel-check` seharusnya menampilkan "WHPX … is installed and usable".

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Penandatanganan dan konfigurasi untuk build rilis

Tata letaknya sama dengan di Mac: keystore upload dan `android-key.properties` ada di `%USERPROFILE%\.config\casama\` (di luar repo; `storeFile` berupa path absolut dengan garis miring maju), dan `client/android/key.properties` adalah salinan file itu. Keduanya berasal dari item vault "Casama · Android upload key (ai.casama.app)" dan "Casama · Android upload keystore file (base64)". Periksa kunci dengan `keytool` terhadap `UPLOAD_CERT_SHA256` di `scripts/release-android.sh`, dan batasi akses file hanya untuk penggunamu (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` adalah JSON di "Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)". `client/config/maps.json` berisi `CASAMA_GOOGLE_MAPS_KEY` dan `CASAMA_MAPTILER_KEY` dari item vault masing-masing, ditambah `CASAMA_HERE_MAPS_KEY` kalau kamu punya.

Vault: `scripts/release-android.sh` hanya menemukan sesi Bitwarden di Linux (`bw-session`) dan macOS (Keychain). Di Windows, ekspor `BW_SESSION` di Git Bash sebelum menjalankannya.

## Perlu administrator (sekali saja)

- **Debugging USB:** instal Google USB driver dari prompt dengan hak administrator: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Path panjang:** atur `LongPathsEnabled=1` di `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, agar build NDK dan CMake di worktree rilis (`~/.cache/casama-release/android-<build>`) tidak terbentur batas 260 karakter.
- Opsional: Android Studio (`winget install Google.AndroidStudio`) untuk debugger dan layout inspector-nya, serta pengecualian Windows Defender untuk checkout, SDK, dan `%USERPROFILE%\.gradle`.

## Menjalankan dan merilis

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
