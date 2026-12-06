# Windows에서 Android 빌드하기

Mac과 같은 도구 체인으로 Casama Android 앱(휴대폰과 Wear OS)을 실행, 디버그, 릴리스 빌드하도록 Windows PC(x64)를 설정하는 방법이에요. 모든 것이 사용자별로 설치되고, 마지막 섹션만 관리자 권한이 필요해요.

## 도구 체인

| 구성 요소 | 버전 | 위치 |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | 기존 설치본. Android가 꺼져 있으면 `flutter config --enable-android` |
| JDK | Temurin 17(zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24(zip) | `%LOCALAPPDATA%\Programs\nodejs`(`package-android.sh`가 이것으로 `firebase_ids.xml`을 만들어요) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases)의 `gplay-windows-amd64.exe`(`checksums.txt`로 확인하세요) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | 스크립트는 bash예요. Git Bash에서 실행하세요 |

Gradle 9.5, AGP, Kotlin은 Gradle 래퍼가 가져와요. 따로 설치할 필요가 없어요.

SDK 패키지. `.bat` 래퍼는 `;`에서 인수를 나누므로 패키지 경로를 `/`로 쓰세요.

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

사용자 환경 변수: `JAVA_HOME`(JDK), `ANDROID_HOME`(SDK), 그리고 `Path`에 JDK의 `bin`, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay, Node를 추가하세요. 그다음 `flutter config --jdk-dir <JDK>`와 `flutter doctor --android-licenses`를 실행하세요.

## 에뮬레이터

x86_64 이미지를 쓰세요(Mac은 arm64를 써요). 에뮬레이터는 Windows Hypervisor Platform에서 실행돼요. `emulator -accel-check`가 "WHPX … is installed and usable"이라고 나와야 해요.

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## 릴리스 빌드용 서명과 설정

Mac과 구성이 같아요. 업로드 키스토어와 `android-key.properties`는 `%USERPROFILE%\.config\casama\`에 있고(저장소 밖이며, `storeFile`은 슬래시를 쓴 절대 경로예요), `client/android/key.properties`는 그 파일의 사본이에요. 이 파일들은 보관함 항목 "Casama · Android upload key (ai.casama.app)"와 "Casama · Android upload keystore file (base64)"에서 가져와요. `scripts/release-android.sh`의 `UPLOAD_CERT_SHA256`과 `keytool`로 키를 대조하고, 파일 접근을 내 사용자로 제한하세요(`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json`은 "Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)"에 있는 JSON이에요. `client/config/maps.json`에는 각 보관함 항목의 `CASAMA_GOOGLE_MAPS_KEY`와 `CASAMA_MAPTILER_KEY`, 그리고 있다면 `CASAMA_HERE_MAPS_KEY`가 들어가요.

보관함: `scripts/release-android.sh`는 Linux(`bw-session`)와 macOS(키체인)에서만 Bitwarden 세션을 찾아요. Windows에서는 실행하기 전에 Git Bash에서 `BW_SESSION`을 export하세요.

## 관리자 권한 필요(한 번만)

- **USB 디버깅:** 관리자 권한 프롬프트에서 Google USB 드라이버를 설치하세요: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **긴 경로:** `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`에서 `LongPathsEnabled=1`을 설정하세요. 그래야 릴리스 작업 트리(`~/.cache/casama-release/android-<build>`)의 NDK와 CMake 빌드가 260자 제한에 걸리지 않아요.
- 선택 사항: 디버거와 레이아웃 검사기를 쓰려면 Android Studio(`winget install Google.AndroidStudio`)를 설치하고, 체크아웃 폴더, SDK, `%USERPROFILE%\.gradle`을 Windows Defender 예외에 추가하세요.

## 실행과 릴리스

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
