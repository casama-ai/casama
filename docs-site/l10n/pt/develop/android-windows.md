# Builds Android no Windows

Como configurar um PC com Windows (x64) para rodar, depurar e gerar builds de release do app Android do Casama (celular e Wear OS) com a mesma cadeia de ferramentas do Mac. Tudo é instalado por usuário; só a última seção precisa de um administrador.

## Cadeia de ferramentas

| Peça | Versão | Onde |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | sua instalação atual; `flutter config --enable-android` se o Android estiver desativado |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (o `package-android.sh` gera o `firebase_ids.xml` com ele) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, `gplay-windows-amd64.exe` de [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (confira o `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | os scripts são bash: rode-os pelo Git Bash |

Gradle 9.5, AGP e Kotlin vêm do Gradle wrapper; não há nada para instalar.

Pacotes do SDK. O wrapper `.bat` divide os argumentos em `;`, então escreva os caminhos dos pacotes com `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

Ambiente do usuário: `JAVA_HOME` (o JDK), `ANDROID_HOME` (o SDK) e, no `Path`, o `bin` do JDK, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, o gplay e o Node. Depois, `flutter config --jdk-dir <JDK>` e `flutter doctor --android-licenses`.

## Emuladores

Use imagens x86_64 (o Mac usa arm64). O emulador roda na Windows Hypervisor Platform: `emulator -accel-check` deve dizer "WHPX … is installed and usable".

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## Assinatura e configuração para builds de release

O mesmo layout do Mac: o keystore de upload e o `android-key.properties` ficam em `%USERPROFILE%\.config\casama\` (fora do repositório; `storeFile` é um caminho absoluto com barras normais), e `client/android/key.properties` é uma cópia desse arquivo. Eles vêm dos itens do cofre "Casama · Android upload key (ai.casama.app)" e "Casama · Android upload keystore file (base64)". Confira a chave com o `keytool` comparando com `UPLOAD_CERT_SHA256` em `scripts/release-android.sh`, e restrinja os arquivos ao seu usuário (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

`client/config/telemetry.json` é o JSON de "Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)". `client/config/maps.json` guarda `CASAMA_GOOGLE_MAPS_KEY` e `CASAMA_MAPTILER_KEY` dos respectivos itens do cofre, mais `CASAMA_HERE_MAPS_KEY` quando você tiver uma.

O cofre: o `scripts/release-android.sh` só encontra uma sessão do Bitwarden no Linux (`bw-session`) e no macOS (Keychain). No Windows, exporte `BW_SESSION` no Git Bash antes de rodá-lo.

## Precisa de um administrador (uma vez)

- **Depuração USB:** instale o driver USB do Google a partir de um prompt elevado: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **Caminhos longos:** defina `LongPathsEnabled=1` em `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`, para que os builds de NDK e CMake na worktree de release (`~/.cache/casama-release/android-<build>`) não esbarrem no limite de 260 caracteres.
- Opcional: o Android Studio (`winget install Google.AndroidStudio`), pelo depurador e pelo inspetor de layout, e exclusões do Windows Defender para o checkout, o SDK e `%USERPROFILE%\.gradle`.

## Rodar e publicar

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
