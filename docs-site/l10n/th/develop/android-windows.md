# บิลด์ Android บน Windows

วิธีตั้งค่าพีซี Windows (x64) เพื่อรัน ดีบัก และบิลด์รุ่นเผยแพร่ของแอป Casama บน Android (โทรศัพท์และ Wear OS) ด้วยชุดเครื่องมือเดียวกับ Mac ทุกอย่างติดตั้งต่อผู้ใช้ มีเพียงหัวข้อสุดท้ายที่ต้องใช้สิทธิ์ผู้ดูแลระบบ

## ชุดเครื่องมือ

| ส่วนประกอบ | เวอร์ชัน | ตำแหน่ง |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | ที่ติดตั้งอยู่แล้ว ถ้า Android ปิดอยู่ให้รัน `flutter config --enable-android` |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` ใช้เขียน `firebase_ids.xml`) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2 ไฟล์ `gplay-windows-amd64.exe` จาก [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (ตรวจกับ `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | สคริปต์เป็น bash: รันจาก Git Bash |

Gradle 9.5, AGP และ Kotlin มาจาก Gradle wrapper ไม่ต้องติดตั้งเพิ่ม

แพ็กเกจ SDK ตัวห่อ `.bat` จะแยกอาร์กิวเมนต์ที่ `;` จึงให้เขียนพาธของแพ็กเกจด้วย `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

ตัวแปรสภาพแวดล้อมระดับผู้ใช้: `JAVA_HOME` (JDK), `ANDROID_HOME` (SDK) และใน `Path` ให้เพิ่ม `bin` ของ JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay และ Node จากนั้นรัน `flutter config --jdk-dir <JDK>` และ `flutter doctor --android-licenses`

## อีมูเลเตอร์

ใช้อิมเมจ x86_64 (Mac ใช้ arm64) อีมูเลเตอร์รันบน Windows Hypervisor Platform: `emulator -accel-check` ควรแสดง “WHPX … is installed and usable”

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## การเซ็นและการตั้งค่าสำหรับบิลด์รุ่นเผยแพร่

โครงสร้างเดียวกับ Mac: คีย์สโตร์สำหรับอัปโหลดและ `android-key.properties` อยู่ใน `%USERPROFILE%\.config\casama\` (นอกรีโป `storeFile` เป็นพาธเต็มที่ใช้ forward slash) และ `client/android/key.properties` เป็นสำเนาของไฟล์นั้น ทั้งสองมาจากรายการในห้องนิรภัย “Casama · Android upload key (ai.casama.app)” และ “Casama · Android upload keystore file (base64)” ตรวจคีย์ด้วย `keytool` เทียบกับ `UPLOAD_CERT_SHA256` ใน `scripts/release-android.sh` และจำกัดสิทธิ์ไฟล์ให้ผู้ใช้ของคุณเท่านั้น (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`)

`client/config/telemetry.json` คือ JSON ใน “Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)” ส่วน `client/config/maps.json` เก็บ `CASAMA_GOOGLE_MAPS_KEY` และ `CASAMA_MAPTILER_KEY` จากรายการในห้องนิรภัยของแต่ละตัว และ `CASAMA_HERE_MAPS_KEY` ด้วยหากมี

ห้องนิรภัย: `scripts/release-android.sh` หาเซสชัน Bitwarden ได้เฉพาะบน Linux (`bw-session`) และ macOS (Keychain) บน Windows ให้ export `BW_SESSION` ใน Git Bash ก่อนรัน

## ต้องใช้สิทธิ์ผู้ดูแลระบบ (ครั้งเดียว)

- **USB debugging:** ติดตั้งไดรเวอร์ Google USB จาก prompt ที่รันด้วยสิทธิ์ผู้ดูแลระบบ: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`
- **พาธยาว:** ตั้ง `LongPathsEnabled=1` ใต้ `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem` เพื่อให้บิลด์ NDK และ CMake ใน release worktree (`~/.cache/casama-release/android-<build>`) ไม่ชนขีดจำกัด 260 ตัวอักษร
- ไม่บังคับ: Android Studio (`winget install Google.AndroidStudio`) สำหรับดีบักเกอร์และตัวตรวจเลย์เอาต์ และข้อยกเว้นของ Windows Defender สำหรับโฟลเดอร์ที่เช็กเอาต์ SDK และ `%USERPROFILE%\.gradle`

## รันและปล่อยรุ่น

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
