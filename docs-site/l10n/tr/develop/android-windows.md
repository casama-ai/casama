# Windows'ta Android derlemeleri

Casama Android uygulamasını (telefon ve Wear OS) Mac'tekiyle aynı araç zinciriyle çalıştırmak, hata ayıklamak ve sürüm derlemesi almak için bir Windows PC'nin (x64) nasıl kurulacağı. Her şey kullanıcı başına kurulur; yalnızca son bölüm yönetici gerektirir.

## Araç zinciri

| Parça | Sürüm | Konum |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | mevcut kurulumunuz; Android kapalıysa `flutter config --enable-android` |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh`, `firebase_ids.xml` dosyasını onunla yazar) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) adresinden `gplay-windows-amd64.exe` (`checksums.txt` ile doğrulayın) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | betikler bash ile yazılmıştır: onları Git Bash'ten çalıştırın |

Gradle 9.5, AGP ve Kotlin, Gradle wrapper'dan gelir; kurulacak bir şey yok.

SDK paketleri. `.bat` sarmalayıcısı bağımsız değişkenleri `;` karakterinden böler, bu yüzden paket yollarını `/` ile yazın:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Kullanıcı ortamı: `JAVA_HOME` (JDK), `ANDROID_HOME` (SDK) ve `Path` üzerinde JDK'nın `bin` klasörü, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay ve Node. Ardından `flutter config --jdk-dir <JDK>` ve `flutter doctor --android-licenses` komutlarını çalıştırın.

## Emülatörler

x86_64 imajlarını kullanın (Mac arm64 kullanır). Emülatör Windows Hypervisor Platform üzerinde çalışır: `emulator -accel-check` komutu "WHPX … is installed and usable" demelidir.

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Sürüm derlemeleri için imzalama ve yapılandırma

Düzen Mac'tekiyle aynıdır: yükleme anahtar deposu ve `android-key.properties`, `%USERPROFILE%\.config\casama\` içinde durur (deponun dışında; `storeFile` eğik çizgilerle yazılmış mutlak bir yoldur) ve `client/android/key.properties` bu dosyanın bir kopyasıdır. Bunlar kasadaki "Casama · Android upload key (ai.casama.app)" ve "Casama · Android upload keystore file (base64)" öğelerinden gelir. Anahtarı `keytool` ile `scripts/release-android.sh` içindeki `UPLOAD_CERT_SHA256` değerine karşı denetleyin ve dosyaları yalnızca kendi kullanıcınızla sınırlayın (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json`, "Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)" içindeki JSON'dur. `client/config/maps.json`, kasa öğelerinden gelen `CASAMA_GOOGLE_MAPS_KEY` ve `CASAMA_MAPTILER_KEY` değerlerini, varsa `CASAMA_HERE_MAPS_KEY` değerini de içerir.

Kasa: `scripts/release-android.sh` bir Bitwarden oturumunu yalnızca Linux'ta (`bw-session`) ve macOS'te (Anahtar Zinciri) bulur. Windows'ta, çalıştırmadan önce Git Bash'te `BW_SESSION` değerini dışa aktarın.

## Yönetici gerektirenler (bir kez)

- **USB hata ayıklama:** Google USB sürücüsünü yönetici yetkili bir komut isteminden kurun: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Uzun yollar:** `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem` altında `LongPathsEnabled=1` ayarlayın; böylece sürüm çalışma ağacındaki (`~/.cache/casama-release/android-<build>`) NDK ve CMake derlemeleri 260 karakter sınırına takılmaz.
- İsteğe bağlı: hata ayıklayıcısı ve düzen denetçisi için Android Studio (`winget install Google.AndroidStudio`) ile çalışma kopyası, SDK ve `%USERPROFILE%\.gradle` için Windows Defender dışlamaları.

## Çalıştırma ve sürüm çıkarma

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
