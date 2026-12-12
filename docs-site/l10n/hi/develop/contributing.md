# Casama में योगदान दें

Casama ओपन सोर्स है, और बग रिपोर्ट, डॉक्स के सुधार, टेस्ट और नए फ़ीचर, सबका स्वागत है। यह पेज डेवलपमेंट मशीन तैयार करना, जाँचें चलाना और बदलाव के शामिल होने का तरीका बताता है। कोड का नक्शा देखने के लिए पहले [Casama कैसे बना है](/develop/architecture) पढ़ें।

- कोई बग मिला? उसे दोहराने के चरणों के साथ [इश्यू खोलें](https://github.com/casama-ai/casama/issues/new/choose)।
- कोई बड़ा बदलाव सोच रहे हैं? पहले [चर्चा](https://github.com/casama-ai/casama/discussions) शुरू करें, ताकि कोड लिखने से पहले तरीके पर सहमति बन जाए।
- कोई सुरक्षा समस्या मिली? इश्यू न खोलें। [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md) में बताया तरीका अपनाएँ।
- शुरुआत के लिए कुछ छोटा चाहिए? कोई [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) देखें और बताएँ कि आप उसे ले रहे हैं।

## रिपॉज़िटरी में क्या है

[`casama-ai/casama`](https://github.com/casama-ai/casama) में Casama के खुले हिस्से हैं: ऐप (`client/`, Apple Watch और Wear OS ऐप के साथ), ब्राउज़र एक्सटेंशन (`apps/extension`), `computerd`, CLI और SDK (`dart/`, `packages/client`), MCP सर्वर और प्लगइन चेकर, API स्कीमा (`packages/contracts`), सुरक्षा नियम (`packages/safety`), बॉट की कंप्यूटर इमेज और नेटवर्क गार्ड (`infra/`), Casama पर कुछ बनाने की किट और ये डॉक्स। हर फ़ोल्डर की सूची [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) में है।

Casama Engine (Casama Cloud के पीछे का API, वर्कर, agent और डेटाबेस) ओपन सोर्स नहीं है और रिपॉज़िटरी में नहीं है, इसलिए उसके बदलाव पुल रिक्वेस्ट से नहीं भेजे जा सकते। आपको जो चाहिए, वह इश्यू में बताएँ। ऐप और CLI Casama Cloud के सामने चलते हैं।

## आपको क्या चाहिए

| टूल    | वर्शन                                  | किसलिए                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 या नया (`.nvmrc` देखें)               | TypeScript पैकेज और एक्सटेंशन  |
| pnpm    | 12 (`package.json` में `packageManager`)  | JavaScript डिपेंडेंसी                    |
| Dart    | 3 (स्टेबल)                               | CLI, SDK और `computerd`              |
| Flutter | 3.50                                     | ऐप                                   |

macOS पर: `brew install node pnpm`, फिर Flutter इंस्टॉल करें। Ubuntu और Debian पर: `npm install -g pnpm@12` (या `corepack enable`), फिर Flutter। Linux डेस्कटॉप ऐप के लिए उसके बिल्ड पैकेज भी इंस्टॉल करें:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` वैकल्पिक है: इसके बिना Linux ऐप से स्क्रीन शेयर करने पर सिस्टम ऑडियो नहीं जाता।

फिर रिपॉज़िटरी क्लोन करें और JavaScript डिपेंडेंसी इंस्टॉल करें:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## ऐप चलाएँ

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

चाहें तो `macos` की जगह `-d linux`, `-d chrome`, iOS सिमुलेटर या Android एमुलेटर इस्तेमाल करें। ऐप को बाकी सब कुछ API से मिलता है, इसलिए API का पता ही अकेली सेटिंग है। अपने Casama खाते से साइन इन करें। आधिकारिक स्टोर बिल्ड Stackwares बनाता है।

### मैप कार्ड

चैट में बॉट जो मैप बनाते हैं, वे अपनी टाइलें चार स्रोतों में से एक से लेते हैं, इस क्रम में आज़माए जाते हैं: Google Map Tiles, MapTiler, HERE, फिर OpenStreetMap। जिस स्रोत की कुंजी नहीं है, वह छोड़ दिया जाता है। जब कोई नाकाम हो (मना कर दे, रेट-लिमिट हो, ऑफ़लाइन हो), तो उस ऐप सेशन के बाकी सारे मैप अगले स्रोत पर चले जाते हैं।

कुंजियाँ ऐप बनाते समय `--dart-define` से, या `--dart-define-from-file` को दी गई फ़ाइल से दें:

| सेटिंग | स्रोत |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

कुंजी न हो तो मैप OpenStreetMap की पब्लिक टाइलें इस्तेमाल करते हैं। Google कुंजी पर रोज़ का कोटा लगाएँ, ताकि अतिरिक्त ट्रैफ़िक पर इनकार मिले, जो अगले स्रोत पर चला जाता है, और चार्ज न लगे। HERE में अलर्ट हैं लेकिन खर्च की कोई सख़्त सीमा नहीं, इसलिए उसकी कुंजी तब तक खाली रखें जब तक आप उपयोग पर नज़र न रखें।

## CLI चलाएँ

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

सारे कमांड के लिए [CLI](/develop/cli) देखें।

## डॉक्स चलाएँ

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## जाँचें चलाएँ

पुश करने से पहले वे जाँचें चलाएँ जो आपके बदलाव पर लागू होती हैं। रिपॉज़िटरी का CI हर पुल रिक्वेस्ट पर सब कुछ चलाता है।

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

किसी एक पैकेज के लिए उसका नाम दें: `pnpm --filter @casama/safety test`। ऐप की एक टेस्ट फ़ाइल के लिए: `(cd client && flutter test test/<file>_test.dart)`।

- **कोई टेस्ट असली मॉडल या Casama Cloud को कॉल नहीं करता।** ऐप के टेस्ट नकली बैकएंड पर चलते हैं, और CLI के एंड-टू-एंड टेस्ट तब तक छोड़ दिए जाते हैं जब तक `CASAMA_E2E_API` किसी सर्वर की ओर इशारा न करे।
- **Windows पर पहला `flutter test` कई मिनट लेता है।** Flutter के नेटिव बिल्ड हुक (sqlite3, flutter_soloud, cnativeapi और अन्य) `PATH` बदलते ही दोबारा बनते हैं, इसलिए PowerShell, Git Bash और किसी दूसरे टर्मिनल के बीच बदलने पर एक बार करीब 2.5 मिनट लगते हैं। इसके ऊपर, Windows Defender जब पैकेज कैश स्कैन करता है, तब पहला कंपाइल 2-3 मिनट तक “loading” पर रुका रहता है। उसके बाद एक टेस्ट फ़ाइल में करीब 15 सेकंड लगते हैं। इसे तेज़ करने के लिए टेस्ट एक ही तरह के शेल से चलाएँ और चेकआउट, `%LOCALAPPDATA%\Pub\Cache` और Flutter SDK के लिए Defender एक्सक्लूज़न जोड़ें (एडमिन के रूप में), या उन्हें Dev Drive पर रखें।
- **Windows पर Android बिल्ड:** JDK, SDK, एमुलेटर और रिलीज़ टूलिंग का सेटअप [Windows पर Android बिल्ड](./android-windows.md) के अनुसार है।

## हर बदलाव के नियम

1. **सिर्फ़ खुले फ़ोल्डर।** `LICENSING.md` में दिए फ़ोल्डर ही बदलें। रूट की `package.json`, `pnpm-workspace.yaml`, `pnpm-lock.yaml` और बाकी रूट कॉन्फ़िग फ़ाइलें सिंक लिखता है; अगर आपके बदलाव के लिए इनमें से कोई बदलनी हो, तो पुल रिक्वेस्ट में बताएँ।
2. **पहले कॉन्ट्रैक्ट।** रूट और स्कीमा `packages/contracts` में बदलें, `pnpm gen` चलाएँ और जो वह लिखे उसे कमिट करें। जनरेट किए Dart क्लाइंट (`dart/casama_api`) को हाथ से कभी न बदलें।
3. कोड, लॉग, फ़िक्स्चर या टेस्ट आउटपुट में **कोई सीक्रेट नहीं।**
4. **हर बदलाव के साथ टेस्ट।** कोई टेस्ट फ़ेल हो तो वजह ठीक करें; टेस्ट को छोड़ें नहीं।
5. **ऐप का टेक्स्ट** `client/lib/l10n/app_en.arb` में जाता है।
6. **नई डिपेंडेंसी** अपने नवीनतम संगत संस्करण पर हों, और फ़ोल्डर के लाइसेंस के अनुकूल हों। अपग्रेड अपने अलग कमिट में रखें।
7. **डॉक्स उस व्यवहार के साथ बदलते हैं** जिसका वे वर्णन करते हैं। यूज़र डॉक्स `docs-site/` में हैं।
8. **सिर्फ़ वही फ़ॉर्मैट करें जिसे आप छूते हैं।** जिस TypeScript को आपने बदला उस पर `npx biome check --write <files>` और जो Dart फ़ाइलें आपने बनाईं उन पर `dart format <files>` चलाएँ। मौजूदा ऐप कोड `dart format` की चौड़ाई पर नहीं है, इसलिए मौजूदा Dart फ़ाइलें हाथ से बदलें। पूरे फ़ोल्डर दोबारा फ़ॉर्मैट न करें।

## बदलाव भेजें

1. रिपॉज़िटरी फ़ोर्क करें और `main` से एक ब्रांच बनाएँ।
2. अपना बदलाव छोटे, केंद्रित कमिट में और टेस्ट के साथ करें।
3. हर कमिट पर साइन-ऑफ़ करें:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   इससे एक `Signed-off-by` लाइन जुड़ती है, जो [Developer Certificate of Origin](https://developercertificate.org/) की पुष्टि करती है: कि बदलाव आपने लिखा है या उसे जमा करने का अधिकार आपके पास है।
4. `casama-ai/casama` पर पुल रिक्वेस्ट खोलें और टेम्पलेट भरें: क्या बदला, क्यों बदला और कैसे टेस्ट किया।
5. अपनी पहली पुल रिक्वेस्ट पर यह कमेंट करके एक बार का [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) साइन करें: “I have read the Casama CLA (CLA.md) and I agree to it.”

कोई मेंटेनर उसे आम तौर पर कुछ दिनों में रिव्यू करता है। छोटी पुल रिक्वेस्ट सबसे जल्दी रिव्यू होती हैं।

**हमारे लेने पर क्या होता है:** पब्लिक रिपॉज़िटरी Casama की प्राइवेट रिपॉज़िटरी की कॉपी है, जो एक-एक सिंक कमिट से अपडेट होती है। कोई मेंटेनर आपकी पुल रिक्वेस्ट को प्राइवेट रिपॉज़िटरी में कॉपी करता है, आपको को-ऑथर रखते हुए, और वहाँ पूरी जाँचें चलाता है। फिर आपका बदलाव अगले सिंक कमिट में आ जाता है, और हम उस कमिट के लिंक के साथ आपकी पुल रिक्वेस्ट बंद कर देते हैं। इसलिए पुल रिक्वेस्ट मर्ज नहीं, बंद दिखती है, लेकिन बदलाव और आपका श्रेय रिपॉज़िटरी में पहुँच जाते हैं।

## लाइसेंस

ऐप, `computerd` और सुरक्षा नियम (बॉट को कब पहले पूछना है, वेबसाइट पर वह क्या कभी नहीं कर सकता, वर्कस्पेस में कौन क्या कर सकता है, शांत घंटे और सीक्रेट कैसे छिपाए जाते हैं), बॉट की कंप्यूटर इमेज और नेटवर्क गार्ड AGPL-3.0 के तहत हैं। SDK, CLI, MCP सर्वर, प्लगइन किट, उदाहरण और ये डॉक्स Apache-2.0 के तहत हैं, इसलिए Casama पर आप जो बनाएँ वह कोई भी लाइसेंस इस्तेमाल कर सकता है। Casama Cloud Casama Engine पर चलता है, जो ओपन सोर्स नहीं है। आपका योगदान उस फ़ोल्डर के लाइसेंस के तहत प्रकाशित होता है जिसे आप बदलते हैं, और हर योगदान के लिए एक बार का [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) चाहिए। ब्यौरा [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) में है, और फ़ोर्क में Casama नाम के इस्तेमाल के लिए [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) देखें।
