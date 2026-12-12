# Android-builds op Windows

Zo stel je een Windows-pc (x64) in om de Casama Android-app (telefoon en Wear OS) uit te voeren, te debuggen en als release te bouwen met dezelfde toolchain als de Mac. Alles wordt per gebruiker geïnstalleerd; alleen het laatste gedeelte vraagt om een beheerder.

## Toolchain

| Onderdeel | Versie | Waar |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | je bestaande installatie; `flutter config --enable-android` als Android uit staat |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` schrijft er `firebase_ids.xml` mee) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` van [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (controleer `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | de scripts zijn bash: voer ze uit vanuit Git Bash |

Gradle 9.5, AGP en Kotlin komen uit de Gradle-wrapper; je hoeft niets te installeren.

SDK-pakketten. De `.bat`-wrapper splitst argumenten bij `;`, dus schrijf de pakketpaden met `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Gebruikersomgeving: `JAVA_HOME` (de JDK), `ANDROID_HOME` (de SDK), en op `Path` de `bin` van de JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay en Node. Voer daarna `flutter config --jdk-dir <JDK>` en `flutter doctor --android-licenses` uit.

## Emulators

Gebruik x86_64-images (de Mac gebruikt arm64). De emulator draait op het Windows Hypervisor Platform: `emulator -accel-check` hoort “WHPX … is installed and usable” te zeggen.

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Ondertekening en configuratie voor releasebuilds

Dezelfde opzet als op de Mac: de upload-keystore en `android-key.properties` staan in `%USERPROFILE%\.config\casama\` (buiten de repo; `storeFile` is een absoluut pad met forward slashes), en `client/android/key.properties` is een kopie van dat bestand. Ze komen uit de kluisitems “Casama · Android upload key (ai.casama.app)” en “Casama · Android upload keystore file (base64)”. Controleer de sleutel met `keytool` tegen `UPLOAD_CERT_SHA256` in `scripts/release-android.sh` en beperk de bestanden tot je eigen gebruiker (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` is de JSON uit “Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)”. `client/config/maps.json` bevat `CASAMA_GOOGLE_MAPS_KEY` en `CASAMA_MAPTILER_KEY` uit hun kluisitems, plus `CASAMA_HERE_MAPS_KEY` als je die hebt.

De kluis: `scripts/release-android.sh` vindt alleen op Linux (`bw-session`) en macOS (Sleutelhanger) een Bitwarden-sessie. Exporteer op Windows `BW_SESSION` in Git Bash voordat je het uitvoert.

## Vereist een beheerder (eenmalig)

- **USB-foutopsporing:** installeer het Google USB-stuurprogramma vanuit een verhoogde prompt: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Lange paden:** zet `LongPathsEnabled=1` onder `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, zodat NDK- en CMake-builds in de release-worktree (`~/.cache/casama-release/android-<build>`) de limiet van 260 tekens niet raken.
- Optioneel: Android Studio (`winget install Google.AndroidStudio`) voor de debugger en layout-inspector, en Windows Defender-uitsluitingen voor de checkout, de SDK en `%USERPROFILE%\.gradle`.

## Uitvoeren en releasen

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
