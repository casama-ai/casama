# Сборка Android на Windows

Как настроить ПК с Windows (x64), чтобы запускать, отлаживать и собирать релизные версии приложения Casama для Android (телефон и Wear OS) с теми же инструментами, что и на Mac. Всё устанавливается для одного пользователя; прав администратора требует только последний раздел.

## Инструменты

| Компонент | Версия | Где |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | ваша текущая установка; `flutter config --enable-android`, если Android отключён |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` записывает с ним `firebase_ids.xml`) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` из [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (проверьте `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | скрипты написаны на bash: запускайте их из Git Bash |

Gradle 9.5, AGP и Kotlin берутся из Gradle wrapper; устанавливать ничего не нужно.

Пакеты SDK. Обёртка `.bat` разбивает аргументы по `;`, поэтому пути к пакетам пишите через `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Пользовательская среда: `JAVA_HOME` (JDK), `ANDROID_HOME` (SDK), а в `Path` — `bin` из JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay и Node. Затем `flutter config --jdk-dir <JDK>` и `flutter doctor --android-licenses`.

## Эмуляторы

Используйте образы x86_64 (на Mac — arm64). Эмулятор работает на Windows Hypervisor Platform: `emulator -accel-check` должен сообщить «WHPX … is installed and usable».

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Подпись и настройки для релизных сборок

Устроено так же, как на Mac: хранилище ключей для загрузки и `android-key.properties` лежат в `%USERPROFILE%\.config\casama\` (вне репозитория; `storeFile` — абсолютный путь с прямыми слешами), а `client/android/key.properties` — копия этого файла. Они берутся из элементов хранилища секретов «Casama · Android upload key (ai.casama.app)» и «Casama · Android upload keystore file (base64)». Проверьте ключ через `keytool` по `UPLOAD_CERT_SHA256` в `scripts/release-android.sh` и ограничьте доступ к файлам только вашим пользователем (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` — это JSON из «Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)». В `client/config/maps.json` лежат `CASAMA_GOOGLE_MAPS_KEY` и `CASAMA_MAPTILER_KEY` из соответствующих элементов хранилища секретов, а также `CASAMA_HERE_MAPS_KEY`, если он у вас есть.

Хранилище секретов: `scripts/release-android.sh` находит сессию Bitwarden только в Linux (`bw-session`) и macOS (Keychain). В Windows перед запуском экспортируйте `BW_SESSION` в Git Bash.

## Нужны права администратора (один раз)

- **Отладка по USB:** установите драйвер Google USB из командной строки с повышенными правами: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Длинные пути:** задайте `LongPathsEnabled=1` в `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, чтобы сборки NDK и CMake в релизном worktree (`~/.cache/casama-release/android-<build>`) не упирались в ограничение в 260 символов.
- По желанию: Android Studio (`winget install Google.AndroidStudio`) ради его отладчика и инспектора разметки, а также исключения Защитника Windows для рабочей копии, SDK и `%USERPROFILE%\.gradle`.

## Запуск и релиз

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
