# Build Android su Windows

Come configurare un PC Windows (x64) per eseguire, fare il debug e creare build di release dell'app Android di Casama (telefono e Wear OS) con la stessa toolchain del Mac. Tutto si installa per utente; solo l'ultima sezione richiede un amministratore.

## Toolchain

| Componente | Versione | Dove |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | l'installazione che hai già; `flutter config --enable-android` se Android è disattivato |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` lo usa per scrivere `firebase_ids.xml`) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` da [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (controlla `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | gli script sono in bash: eseguili da Git Bash |

Gradle 9.5, AGP e Kotlin arrivano dal Gradle wrapper; non c'è nulla da installare.

Pacchetti dell'SDK. Il wrapper `.bat` divide gli argomenti a `;`, quindi scrivi i percorsi dei pacchetti con `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Ambiente utente: `JAVA_HOME` (il JDK), `ANDROID_HOME` (l'SDK) e, in `Path`, la cartella `bin` del JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay e Node. Poi `flutter config --jdk-dir <JDK>` e `flutter doctor --android-licenses`.

## Emulatori

Usa immagini x86_64 (il Mac usa arm64). L'emulatore gira sulla Windows Hypervisor Platform: `emulator -accel-check` dovrebbe dire "WHPX … is installed and usable".

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Firma e configurazione per le build di release

Stessa struttura del Mac: il keystore di upload e `android-key.properties` stanno in `%USERPROFILE%\.config\casama\` (fuori dal repository; `storeFile` è un percorso assoluto con barre normali), e `client/android/key.properties` è una copia di quel file. Provengono dagli elementi della cassaforte "Casama · Android upload key (ai.casama.app)" e "Casama · Android upload keystore file (base64)". Verifica la chiave con `keytool` confrontandola con `UPLOAD_CERT_SHA256` in `scripts/release-android.sh`, e limita i file al tuo utente (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` è il JSON in "Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)". `client/config/maps.json` contiene `CASAMA_GOOGLE_MAPS_KEY` e `CASAMA_MAPTILER_KEY` presi dai rispettivi elementi della cassaforte, più `CASAMA_HERE_MAPS_KEY` se ne hai una.

La cassaforte: `scripts/release-android.sh` trova una sessione Bitwarden solo su Linux (`bw-session`) e macOS (Portachiavi). Su Windows, esporta `BW_SESSION` in Git Bash prima di eseguirlo.

## Richiede un amministratore (una volta)

- **Debug USB:** installa il driver USB di Google da un prompt con privilegi elevati: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Percorsi lunghi:** imposta `LongPathsEnabled=1` in `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, così le build NDK e CMake nel worktree di release (`~/.cache/casama-release/android-<build>`) non incappano nel limite di 260 caratteri.
- Facoltativo: Android Studio (`winget install Google.AndroidStudio`) per il debugger e l'ispettore del layout, ed esclusioni di Windows Defender per il checkout, l'SDK e `%USERPROFILE%\.gradle`.

## Esecuzione e release

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
