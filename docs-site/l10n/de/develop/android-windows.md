# Android-Builds unter Windows

So richtest du einen Windows-PC (x64) ein, um die Casama-Android-App (Smartphone und Wear OS) mit derselben Toolchain wie auf dem Mac auszuführen, zu debuggen und als Release zu bauen. Alles wird pro Benutzer installiert; nur der letzte Abschnitt braucht einen Administrator.

## Toolchain

| Komponente | Version | Ort |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | deine vorhandene Installation; `flutter config --enable-android`, falls Android ausgeschaltet ist |
| JDK | Temurin 17 (ZIP) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (ZIP) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` schreibt damit `firebase_ids.xml`) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` von [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (prüfe `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | die Skripte sind Bash: Führe sie in Git Bash aus |

Gradle 9.5, AGP und Kotlin kommen über den Gradle-Wrapper; nichts zu installieren.

SDK-Pakete. Der `.bat`-Wrapper trennt Argumente bei `;`, also schreib die Paketpfade mit `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Benutzerumgebung: `JAVA_HOME` (das JDK), `ANDROID_HOME` (das SDK) und im `Path` das `bin` des JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay und Node. Danach `flutter config --jdk-dir <JDK>` und `flutter doctor --android-licenses`.

## Emulatoren

Nutze x86_64-Images (der Mac nutzt arm64). Der Emulator läuft auf der Windows-Hypervisor-Plattform: `emulator -accel-check` sollte „WHPX … is installed and usable“ melden.

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Signierung und Konfiguration für Release-Builds

Gleicher Aufbau wie auf dem Mac: Der Upload-Keystore und `android-key.properties` liegen in `%USERPROFILE%\.config\casama\` (außerhalb des Repos; `storeFile` ist ein absoluter Pfad mit Schrägstrichen), und `client/android/key.properties` ist eine Kopie dieser Datei. Sie stammen aus den Tresor-Einträgen „Casama · Android upload key (ai.casama.app)“ und „Casama · Android upload keystore file (base64)“. Prüfe den Schlüssel mit `keytool` gegen `UPLOAD_CERT_SHA256` in `scripts/release-android.sh` und beschränke die Dateien auf deinen Benutzer (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` ist das JSON aus „Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)“. `client/config/maps.json` enthält `CASAMA_GOOGLE_MAPS_KEY` und `CASAMA_MAPTILER_KEY` aus ihren Tresor-Einträgen, dazu `CASAMA_HERE_MAPS_KEY`, falls du einen hast.

Der Tresor: `scripts/release-android.sh` findet eine Bitwarden-Sitzung nur unter Linux (`bw-session`) und macOS (Schlüsselbund). Exportiere unter Windows `BW_SESSION` in Git Bash, bevor du es ausführst.

## Braucht einen Administrator (einmalig)

- **USB-Debugging:** Installiere den Google-USB-Treiber aus einer Eingabeaufforderung mit Administratorrechten: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Lange Pfade:** Setze `LongPathsEnabled=1` unter `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, damit NDK- und CMake-Builds im Release-Worktree (`~/.cache/casama-release/android-<build>`) nicht an die Grenze von 260 Zeichen stoßen.
- Optional: Android Studio (`winget install Google.AndroidStudio`) für seinen Debugger und den Layout Inspector sowie Ausnahmen in Windows Defender für den Checkout, das SDK und `%USERPROFILE%\.gradle`.

## Ausführen und veröffentlichen

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
