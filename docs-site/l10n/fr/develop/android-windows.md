# Builds Android sous Windows

Comment configurer un PC Windows (x64) pour lancer, déboguer et compiler en release l'app Android de Casama (téléphone et Wear OS) avec la même chaîne d'outils que sur le Mac. Tout s'installe par utilisateur ; seule la dernière section nécessite un administrateur.

## Chaîne d'outils

| Composant | Version | Emplacement |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | votre installation existante ; `flutter config --enable-android` si Android est désactivé |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| SDK Android | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` s'en sert pour écrire `firebase_ids.xml`) |
| jq | winget `jqlang.jq` | |
| CLI Bitwarden | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` depuis [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (vérifiez `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | les scripts sont en bash : lancez-les depuis Git Bash |

Gradle 9.5, AGP et Kotlin viennent du wrapper Gradle ; rien à installer.

Paquets du SDK. Le wrapper `.bat` découpe les arguments au niveau de `;`, alors écrivez les chemins des paquets avec `/` :

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Environnement utilisateur : `JAVA_HOME` (le JDK), `ANDROID_HOME` (le SDK), et dans `Path` le `bin` du JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay et Node. Puis `flutter config --jdk-dir <JDK>` et `flutter doctor --android-licenses`.

## Émulateurs

Utilisez des images x86_64 (le Mac utilise arm64). L'émulateur tourne sur la Windows Hypervisor Platform : `emulator -accel-check` doit afficher « WHPX … is installed and usable ».

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Signature et configuration des builds de release

Même organisation que sur le Mac : le keystore d'upload et `android-key.properties` se trouvent dans `%USERPROFILE%\.config\casama\` (hors du dépôt ; `storeFile` est un chemin absolu avec des barres obliques), et `client/android/key.properties` est une copie de ce fichier. Ils proviennent des éléments du coffre « Casama · Android upload key (ai.casama.app) » et « Casama · Android upload keystore file (base64) ». Vérifiez la clé avec `keytool` par rapport à `UPLOAD_CERT_SHA256` dans `scripts/release-android.sh`, et limitez l'accès aux fichiers à votre utilisateur (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` est le JSON de « Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON) ». `client/config/maps.json` contient `CASAMA_GOOGLE_MAPS_KEY` et `CASAMA_MAPTILER_KEY` issus de leurs éléments du coffre, plus `CASAMA_HERE_MAPS_KEY` si vous en avez une.

Le coffre : `scripts/release-android.sh` ne trouve une session Bitwarden que sous Linux (`bw-session`) et macOS (Trousseau). Sous Windows, exportez `BW_SESSION` dans Git Bash avant de le lancer.

## Nécessite un administrateur (une seule fois)

- **Débogage USB :** installez le pilote USB Google depuis une invite élevée : `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Chemins longs :** définissez `LongPathsEnabled=1` sous `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, pour que les builds NDK et CMake dans le worktree de release (`~/.cache/casama-release/android-<build>`) ne butent pas sur la limite de 260 caractères.
- Facultatif : Android Studio (`winget install Google.AndroidStudio`) pour son débogueur et son inspecteur de mise en page, et des exclusions Windows Defender pour le checkout, le SDK et `%USERPROFILE%\.gradle`.

## Lancer et publier

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
