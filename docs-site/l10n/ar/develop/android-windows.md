# بناء Android على Windows

كيف تجهّز جهاز كمبيوتر بنظام Windows (x64) لتشغيل تطبيق Casama على Android (الهاتف وWear OS) وتصحيحه وبنائه للإصدار، بسلسلة الأدوات نفسها المستخدمة على Mac. يُثبَّت كل شيء لكل مستخدم؛ القسم الأخير وحده يحتاج إلى مسؤول.

## سلسلة الأدوات

| المكوّن | الإصدار | المكان |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | التثبيت الموجود لديك؛ `flutter config --enable-android` إذا كان Android معطلًا |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (يكتب `package-android.sh` به الملف `firebase_ids.xml`) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2، الملف `gplay-windows-amd64.exe` من [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) (تحقق من `checksums.txt`) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh وGit Bash | | السكربتات مكتوبة بـ bash: شغّلها من Git Bash |

يأتي Gradle 9.5 وAGP وKotlin من Gradle wrapper؛ لا حاجة إلى تثبيت شيء.

حزم SDK. يقسم غلاف `.bat` المعاملات عند `;`، لذا اكتب مسارات الحزم بـ `/`:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

بيئة المستخدم: `JAVA_HOME` (مجلد JDK)، و`ANDROID_HOME` (مجلد SDK)، وفي `Path` مجلد `bin` الخاص بـ JDK، و`platform-tools`، و`emulator`، و`cmdline-tools\latest\bin`، وgplay، وNode. ثم `flutter config --jdk-dir <JDK>` و`flutter doctor --android-licenses`.

## المحاكيات

استخدم صور x86_64 (يستخدم Mac صور arm64). يعمل المحاكي على Windows Hypervisor Platform: يجب أن يقول `emulator -accel-check` «WHPX … is installed and usable».

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## التوقيع والإعداد لبناء الإصدارات

الترتيب نفسه كما على Mac: مخزن مفاتيح الرفع و`android-key.properties` موجودان في `%USERPROFILE%\.config\casama\` (خارج المستودع؛ و`storeFile` مسار مطلق بشرطات مائلة للأمام)، و`client/android/key.properties` نسخة من ذلك الملف. يأتيان من عنصرَي الخزنة «Casama · Android upload key (ai.casama.app)» و«Casama · Android upload keystore file (base64)». تحقق من المفتاح بـ `keytool` مقابل `UPLOAD_CERT_SHA256` في `scripts/release-android.sh`، واقصر الوصول إلى الملفات على مستخدمك (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`).

الملف `client/config/telemetry.json` هو JSON الموجود في «Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)». ويحتوي `client/config/maps.json` على `CASAMA_GOOGLE_MAPS_KEY` و`CASAMA_MAPTILER_KEY` من عناصر الخزنة الخاصة بهما، إضافة إلى `CASAMA_HERE_MAPS_KEY` إن كان لديك.

الخزنة: لا يجد `scripts/release-android.sh` جلسة Bitwarden إلا على Linux (`bw-session`) وmacOS (Keychain). على Windows، صدّر `BW_SESSION` في Git Bash قبل تشغيله.

## يحتاج إلى مسؤول (مرة واحدة)

- **تصحيح USB:** ثبّت برنامج تشغيل Google USB من موجّه أوامر بصلاحيات مرتفعة: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`.
- **المسارات الطويلة:** اضبط `LongPathsEnabled=1` ضمن `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem`، حتى لا تصطدم عمليات بناء NDK وCMake في worktree الإصدار (`~/.cache/casama-release/android-<build>`) بحد 260 حرفًا.
- اختياري: Android Studio (`winget install Google.AndroidStudio`) لمصحح الأخطاء ومفتش التخطيط فيه، واستثناءات Windows Defender لنسخة المستودع وSDK و`%USERPROFILE%\.gradle`.

## التشغيل والإصدار

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
