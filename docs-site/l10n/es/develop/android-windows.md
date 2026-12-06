# Compilaciones de Android en Windows

Cómo preparar una PC con Windows (x64) para ejecutar, depurar y compilar versiones de lanzamiento de la app de Casama para Android (teléfono y Wear OS) con las mismas herramientas que la Mac. Todo se instala por usuario; solo la última sección necesita un administrador.

## Herramientas

| Pieza | Versión | Dónde |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | tu instalación existente; `flutter config --enable-android` si Android está desactivado |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` escribe `firebase_ids.xml` con él) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` de [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (revisa `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | los scripts son de bash: ejecútalos desde Git Bash |

Gradle 9.5, AGP y Kotlin vienen del wrapper de Gradle; no hay nada que instalar.

Paquetes del SDK. El wrapper `.bat` divide los argumentos en `;`, así que escribe las rutas de los paquetes con `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Entorno del usuario: `JAVA_HOME` (el JDK), `ANDROID_HOME` (el SDK) y, en `Path`, el `bin` del JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay y Node. Después, `flutter config --jdk-dir <JDK>` y `flutter doctor --android-licenses`.

## Emuladores

Usa imágenes x86_64 (la Mac usa arm64). El emulador funciona sobre Windows Hypervisor Platform: `emulator -accel-check` debería decir "WHPX … is installed and usable".

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Firma y configuración para compilaciones de lanzamiento

La misma estructura que en la Mac: el almacén de claves de subida y `android-key.properties` están en `%USERPROFILE%\.config\casama\` (fuera del repositorio; `storeFile` es una ruta absoluta con barras normales), y `client/android/key.properties` es una copia de ese archivo. Vienen de los elementos de la bóveda "Casama · Android upload key (ai.casama.app)" y "Casama · Android upload keystore file (base64)". Comprueba la clave con `keytool` contra `UPLOAD_CERT_SHA256` en `scripts/release-android.sh`, y limita los archivos a tu usuario (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` es el JSON de "Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)". `client/config/maps.json` contiene `CASAMA_GOOGLE_MAPS_KEY` y `CASAMA_MAPTILER_KEY` de sus elementos de la bóveda, más `CASAMA_HERE_MAPS_KEY` si tienes una.

La bóveda: `scripts/release-android.sh` solo encuentra una sesión de Bitwarden en Linux (`bw-session`) y macOS (Llavero). En Windows, exporta `BW_SESSION` en Git Bash antes de ejecutarlo.

## Necesita un administrador (una vez)

- **Depuración por USB:** instala el controlador USB de Google desde un símbolo del sistema con privilegios elevados: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Rutas largas:** define `LongPathsEnabled=1` en `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, para que las compilaciones de NDK y CMake en el worktree de lanzamiento (`~/.cache/casama-release/android-<build>`) no choquen con el límite de 260 caracteres.
- Opcional: Android Studio (`winget install Google.AndroidStudio`) por su depurador y su inspector de diseño, y exclusiones de Windows Defender para el checkout, el SDK y `%USERPROFILE%\.gradle`.

## Ejecutar y publicar

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
