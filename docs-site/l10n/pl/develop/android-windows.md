# Budowanie Androida na Windows

Jak skonfigurować komputer z Windows (x64) do uruchamiania, debugowania i budowania wersji release aplikacji Casama na Androida (telefon i Wear OS) tym samym zestawem narzędzi co na Macu. Wszystko instaluje się dla użytkownika; administratora wymaga tylko ostatnia sekcja.

## Zestaw narzędzi

| Element | Wersja | Gdzie |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | twoja istniejąca instalacja; `flutter config --enable-android`, jeśli Android jest wyłączony |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` zapisuje za jego pomocą `firebase_ids.xml`) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` z [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (sprawdź `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | skrypty są w bashu: uruchamiaj je z Git Bash |

Gradle 9.5, AGP i Kotlin pochodzą z Gradle wrappera; nie ma nic do instalowania.

Pakiety SDK. Wrapper `.bat` dzieli argumenty na `;`, więc ścieżki pakietów pisz z `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Środowisko użytkownika: `JAVA_HOME` (JDK), `ANDROID_HOME` (SDK), a w `Path` katalogi `bin` JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay i Node. Potem `flutter config --jdk-dir <JDK>` i `flutter doctor --android-licenses`.

## Emulatory

Używaj obrazów x86_64 (Mac używa arm64). Emulator działa na Windows Hypervisor Platform: `emulator -accel-check` powinien pokazać „WHPX … is installed and usable”.

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Podpisywanie i konfiguracja dla wersji release

Ten sam układ co na Macu: keystore z kluczem wysyłania i `android-key.properties` leżą w `%USERPROFILE%\.config\casama\` (poza repozytorium; `storeFile` to ścieżka bezwzględna z ukośnikami prostymi), a `client/android/key.properties` jest kopią tego pliku. Pochodzą z pozycji w sejfie „Casama · Android upload key (ai.casama.app)” i „Casama · Android upload keystore file (base64)”. Sprawdź klucz przez `keytool` względem `UPLOAD_CERT_SHA256` w `scripts/release-android.sh` i ogranicz dostęp do plików do swojego użytkownika (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` to JSON z „Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)”. `client/config/maps.json` zawiera `CASAMA_GOOGLE_MAPS_KEY` i `CASAMA_MAPTILER_KEY` z ich pozycji w sejfie oraz `CASAMA_HERE_MAPS_KEY`, jeśli go masz.

Sejf: `scripts/release-android.sh` znajduje sesję Bitwarden tylko w systemie Linux (`bw-session`) i macOS (Keychain). W Windows wyeksportuj `BW_SESSION` w Git Bash, zanim go uruchomisz.

## Wymaga administratora (jednorazowo)

- **Debugowanie przez USB:** zainstaluj sterownik Google USB z konsoli z podwyższonymi uprawnieniami: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Długie ścieżki:** ustaw `LongPathsEnabled=1` w `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, aby budowanie NDK i CMake w worktree release (`~/.cache/casama-release/android-<build>`) nie natrafiało na limit 260 znaków.
- Opcjonalnie: Android Studio (`winget install Google.AndroidStudio`) dla debuggera i inspektora układu oraz wyjątki Windows Defender dla katalogu projektu, SDK i `%USERPROFILE%\.gradle`.

## Uruchamianie i wydawanie

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
