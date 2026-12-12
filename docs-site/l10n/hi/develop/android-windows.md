# Windows पर Android बिल्ड

Windows PC (x64) को Mac वाले ही टूलचेन के साथ Casama Android ऐप (फ़ोन और Wear OS) चलाने, डिबग करने और रिलीज़-बिल्ड करने के लिए कैसे सेट करें। सब कुछ हर यूज़र के लिए इंस्टॉल होता है; सिर्फ़ आख़िरी सेक्शन के लिए एडमिनिस्ट्रेटर चाहिए।

## टूलचेन

| हिस्सा | वर्शन | कहाँ |
| --- | --- | --- |
| Flutter | 3.50.x (D-212) | आपका मौजूदा इंस्टॉल; Android बंद हो तो `flutter config --enable-android` |
| JDK | Temurin 17 (zip) | `%LOCALAPPDATA%\Programs\jdk-17.*` |
| Android SDK | cmdline-tools `latest` | `%LOCALAPPDATA%\Android\Sdk` |
| Node.js | 24 (zip) | `%LOCALAPPDATA%\Programs\nodejs` (`package-android.sh` इसके साथ `firebase_ids.xml` लिखता है) |
| jq | winget `jqlang.jq` | |
| Bitwarden CLI | winget `Bitwarden.CLI` | |
| gplay | 1.0.2, [tamtom/play-console-cli](https://github.com/tamtom/play-console-cli/releases) से `gplay-windows-amd64.exe` (`checksums.txt` जाँचें) | `%LOCALAPPDATA%\Programs\gplay\gplay.exe` |
| gh, Git Bash | | स्क्रिप्ट bash की हैं: उन्हें Git Bash से चलाएँ |

Gradle 9.5, AGP और Kotlin Gradle wrapper से आते हैं; कुछ इंस्टॉल करने की ज़रूरत नहीं।

SDK पैकेज। `.bat` wrapper आर्ग्युमेंट को `;` पर बाँट देता है, इसलिए पैकेज पाथ `/` के साथ लिखें:

```sh
sdkmanager platform-tools emulator platforms/android-36 platforms/android-37.0 \
  build-tools/35.0.0 build-tools/36.0.0 build-tools/37.0.0 \
  ndk/28.2.13676358 ndk/29.0.14206865 cmake/3.22.1 extras/google/usb_driver \
  system-images/android-37.0/google_apis_playstore/x86_64 \
  system-images/android-37.0/android-wear-signed/x86_64
```

यूज़र एनवायरनमेंट: `JAVA_HOME` (JDK), `ANDROID_HOME` (SDK), और `Path` में JDK का `bin`, `platform-tools`, `emulator`, `cmdline-tools\latest\bin`, gplay और Node। फिर `flutter config --jdk-dir <JDK>` और `flutter doctor --android-licenses`।

## एमुलेटर

x86_64 इमेज इस्तेमाल करें (Mac arm64 इस्तेमाल करता है)। एमुलेटर Windows Hypervisor Platform पर चलता है: `emulator -accel-check` को “WHPX … is installed and usable” कहना चाहिए।

```sh
avdmanager create avd -n Casama_Pixel_10 -d pixel_10 -k "system-images;android-37.0;google_apis_playstore;x86_64"
avdmanager create avd -n Casama_Wear_Small_Round -d wearos_small_round -k "system-images;android-37.0;android-wear-signed;x86_64"
avdmanager create avd -n Casama_Wear_Large_Round -d wearos_large_round -k "system-images;android-37.0;android-wear-signed;x86_64"
flutter emulators --launch Casama_Pixel_10
```

## रिलीज़ बिल्ड के लिए साइनिंग और कॉन्फ़िग

Mac जैसा ही लेआउट: अपलोड कीस्टोर और `android-key.properties` `%USERPROFILE%\.config\casama\` में रहते हैं (रिपॉज़िटरी के बाहर; `storeFile` फ़ॉरवर्ड स्लैश वाला पूरा पाथ है), और `client/android/key.properties` उसी फ़ाइल की कॉपी है। ये वॉल्ट आइटम “Casama · Android upload key (ai.casama.app)” और “Casama · Android upload keystore file (base64)” से आते हैं। कुंजी को `keytool` से `scripts/release-android.sh` के `UPLOAD_CERT_SHA256` के सामने जाँचें, और फ़ाइलों को सिर्फ़ अपने यूज़र तक सीमित करें (`icacls <file> /inheritance:r /grant:r "%USERNAME%:F"`)।

`client/config/telemetry.json` वही JSON है जो “Casama · GitHub Actions secret (CASAMA_TELEMETRY_JSON)” में है। `client/config/maps.json` में उनके वॉल्ट आइटम से `CASAMA_GOOGLE_MAPS_KEY` और `CASAMA_MAPTILER_KEY` रहती हैं, और अगर आपके पास हो तो `CASAMA_HERE_MAPS_KEY` भी।

वॉल्ट: `scripts/release-android.sh` Bitwarden सेशन सिर्फ़ Linux (`bw-session`) और macOS (Keychain) पर ढूँढता है। Windows पर इसे चलाने से पहले Git Bash में `BW_SESSION` एक्सपोर्ट करें।

## एडमिनिस्ट्रेटर चाहिए (एक बार)

- **USB डिबगिंग:** एलिवेटेड प्रॉम्प्ट से Google USB ड्राइवर इंस्टॉल करें: `pnputil /add-driver "%LOCALAPPDATA%\Android\Sdk\extras\google\usb_driver\android_winusb.inf" /install`।
- **लंबे पाथ:** `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem` में `LongPathsEnabled=1` सेट करें, ताकि रिलीज़ वर्कट्री (`~/.cache/casama-release/android-<build>`) में NDK और CMake बिल्ड 260 अक्षरों की सीमा से न टकराएँ।
- वैकल्पिक: Android Studio (`winget install Google.AndroidStudio`) उसके डिबगर और लेआउट इंस्पेक्टर के लिए, और चेकआउट, SDK और `%USERPROFILE%\.gradle` के लिए Windows Defender अपवाद।

## चलाएँ और रिलीज़ करें

```sh
cd client && flutter run -d emulator-5554 --dart-define-from-file=config/firebase.json
scripts/package-wear.sh debug     # Wear OS debug APK, then adb -s <watch> install -r <apk>
scripts/release-android.sh        # dry run; --yes builds and ships (ask first, AGENTS.md)
```
