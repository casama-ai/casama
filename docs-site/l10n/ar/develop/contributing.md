# المساهمة في Casama

Casama مفتوح المصدر، ونرحب ببلاغات الأخطاء وتصحيحات الوثائق والاختبارات والميزات. تشرح هذه الصفحة كيف تجهّز جهازًا للتطوير، وكيف تشغّل الفحوص، وكيف يُقبل التغيير. لخريطة الشيفرة، اقرأ أولًا [كيف بُني Casama](/develop/architecture).

- وجدت خطأ؟ [افتح بلاغًا](https://github.com/casama-ai/casama/issues/new/choose) مع خطوات إعادة إنتاجه.
- تخطط لتغيير كبير؟ ابدأ [نقاشًا](https://github.com/casama-ai/casama/discussions) أولًا، لتتفقوا على النهج قبل أن تكتبه.
- وجدت مشكلة أمنية؟ لا تفتح بلاغًا. اتبع [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- تريد شيئًا صغيرًا لتبدأ به؟ ابحث عن [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) وأخبرنا أنك ستتولاه.

## محتوى المستودع

يحتوي [`casama-ai/casama`](https://github.com/casama-ai/casama) على الأجزاء المفتوحة من Casama: التطبيقات (`client/`، مع تطبيقَي Apple Watch وWear OS)، وإضافة المتصفح (`apps/extension`)، و`computerd`، وCLI وحزم SDK (`dart/`، `packages/client`)، وخادم MCP ومدقق المكونات الإضافية، ومخططات واجهة API (`packages/contracts`)، وقواعد الأمان (`packages/safety`)، وصورة كمبيوتر البوت وحارس الشبكة (`infra/`)، وعُدّة البناء على Casama، وهذه الوثائق. ويسرد [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) كل مجلد.

محرك Casama (Casama Engine: الـ API والعامل والوكيل وقاعدة البيانات خلف Casama Cloud) ليس مفتوح المصدر وليس في المستودع، لذا لا يمكن إرسال تغييرات عليه كطلبات سحب. أخبرنا بما تحتاج إليه في بلاغ. تعمل التطبيقات وCLI مع Casama Cloud.

## ما تحتاج إليه

| الأداة    | الإصدار                                  | الاستخدام                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 أو أحدث (راجع `.nvmrc`)               | حزم TypeScript والإضافة  |
| pnpm    | 12 (`packageManager` في `package.json`)  | اعتماديات JavaScript                    |
| Dart    | 3 (المستقر)                               | CLI وحزم SDK و`computerd`              |
| Flutter | 3.50                                     | التطبيقات                                   |

على macOS: `brew install node pnpm`، ثم ثبّت Flutter. على Ubuntu وDebian: `npm install -g pnpm@12` (أو `corepack enable`)، ثم Flutter. لتطبيق سطح المكتب على Linux، ثبّت أيضًا حزم البناء الخاصة به:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` اختياري: دونه، لا يتضمن مشاركة الشاشة من تطبيق Linux صوت النظام.

ثم انسخ المستودع وثبّت اعتماديات JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## تشغيل التطبيق

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

استخدم `-d linux` أو `-d chrome` أو محاكي iOS أو محاكي Android بدلًا من `macos` إن أردت. يحصل التطبيق على كل ما يحتاج إليه من الـ API، لذا عنوان الـ API هو الإعداد الوحيد. سجّل الدخول بحساب Casama الخاص بك. أما إصدارات المتاجر الرسمية فتصنعها Stackwares.

### بطاقات الخرائط

تحمّل الخرائط التي ترسمها البوتات في المحادثة مربعاتها من أحد أربعة مصادر، تُجرّب بهذا الترتيب: Google Map Tiles، ثم MapTiler، ثم HERE، ثم OpenStreetMap. يُتخطى المصدر الذي ليس له مفتاح. وعندما يفشل مصدر (رفض، أو تجاوز حد المعدل، أو عدم اتصال)، تنتقل كل الخرائط اللاحقة في جلسة التطبيق تلك إلى المصدر التالي.

مرّر المفاتيح عند بناء التطبيق، بـ `--dart-define` أو بملف يُعطى لـ `--dart-define-from-file`:

| الإعداد | المصدر |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

دون مفاتيح، تستخدم الخرائط مربعات OpenStreetMap العامة. ضع حصة يومية على مفتاح Google حتى تحصل الزيارات الزائدة على رفض، فتنتقل إلى المصدر التالي، لا على رسوم. لدى HERE تنبيهات لكن دون حد صارم للإنفاق، لذا اترك مفتاحه فارغًا ما لم تراقب الاستخدام.

## تشغيل CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

راجع [CLI](/develop/cli) لكل الأوامر.

## تشغيل الوثائق

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## تشغيل الفحوص

شغّل ما ينطبق على تغييرك قبل الدفع. ويشغّل CI في المستودع كل ذلك على كل طلب سحب.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

لحزمة واحدة، استخدم اسمها: `pnpm --filter @casama/safety test`. ولملف اختبار واحد للتطبيق: `(cd client && flutter test test/<file>_test.dart)`.

- **لا يستدعي أي اختبار نموذجًا حقيقيًا أو Casama Cloud.** تعمل اختبارات التطبيق مع واجهة خلفية وهمية، وتُتخطى اختبارات CLI الشاملة ما لم يشر `CASAMA_E2E_API` إلى خادم.
- **على Windows، يستغرق أول `flutter test` عدة دقائق.** تُعاد عمليات البناء الأصلية في Flutter (sqlite3 وflutter_soloud وcnativeapi وغيرها) كلما تغير `PATH`، لذا يكلّف التنقل بين PowerShell وGit Bash وطرفية أخرى نحو 2.5 دقيقة مرة واحدة. وفوق ذلك، يبقى أول تجميع عند «loading» لمدة 2–3 دقائق بينما يفحص Windows Defender ذاكرة الحزم المؤقتة. بعد ذلك يستغرق ملف الاختبار نحو 15 ثانية. لتسريع ذلك، شغّل الاختبارات من نوع واحد من الطرفيات وأضف استثناءات Defender (بصلاحيات المسؤول) لنسخة المستودع و`%LOCALAPPDATA%\Pub\Cache` وFlutter SDK، أو ضعها على Dev Drive.
- **بناء Android على Windows:** يُجهَّز JDK وSDK والمحاكيات وأدوات الإصدار كما في [بناء Android على Windows](./android-windows.md).

## قواعد لكل تغيير

1. **المجلدات المفتوحة فقط.** غيّر المجلدات المذكورة في `LICENSING.md`. يكتب نظام المزامنة الملف `package.json` في الجذر و`pnpm-workspace.yaml` و`pnpm-lock.yaml` وملفات الإعداد الأخرى في الجذر؛ إذا احتاج تغييرك إلى تعديل أحدها، فاذكر ذلك في طلب السحب.
2. **العقود أولًا.** غيّر المسارات والمخططات في `packages/contracts`، وشغّل `pnpm gen`، ونفّذ commit لما يكتبه. لا تعدّل عميل Dart المولَّد (`dart/casama_api`) يدويًا أبدًا.
3. **لا أسرار** في الشيفرة أو السجلات أو بيانات الاختبار أو مخرجات الاختبارات.
4. **اختبارات مع كل تغيير.** إذا فشل اختبار، فأصلح السبب؛ لا تتخطَّ الاختبار.
5. **النصوص في التطبيق** توضع في `client/lib/l10n/app_en.arb`.
6. **الاعتماديات الجديدة** بأحدث إصدار متوافق، ومتوافقة مع ترخيص المجلد. ضع الترقيات في commit مستقل.
7. **تتغير الوثائق مع السلوك** الذي تصفه. وثائق المستخدمين موجودة في `docs-site/`.
8. **نسّق ما تلمسه فقط.** شغّل `npx biome check --write <files>` على شيفرة TypeScript التي غيّرتها و`dart format <files>` على ملفات Dart التي أنشأتها. شيفرة التطبيق الحالية ليست بعرض `dart format`، لذا عدّل ملفات Dart الموجودة يدويًا. لا تعِد تنسيق مجلدات كاملة.

## إرسال تغيير

1. انسخ المستودع (fork) وأنشئ فرعًا من `main`.
2. أجرِ تغييرك في commits صغيرة ومركّزة، مع اختبارات.
3. وقّع كل commit:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   يضيف هذا سطر `Signed-off-by` يشهد على [شهادة منشأ المطوّر](https://developercertificate.org/): أنك كتبت التغيير أو أن لك الحق في تقديمه.
4. افتح طلب سحب على `casama-ai/casama` واملأ القالب: ما الذي تغيّر، ولماذا، وكيف اختبرته.
5. وقّع [اتفاقية ترخيص المساهم](https://github.com/casama-ai/casama/blob/main/CLA.md) مرة واحدة بالتعليق على أول طلب سحب لك: «I have read the Casama CLA (CLA.md) and I agree to it.»

يراجعه أحد المشرفين، عادةً خلال أيام قليلة. وطلبات السحب الصغيرة تُراجع أسرع.

**ما يحدث عندما نقبله:** المستودع العام نسخة من مستودع Casama الخاص، يُحدَّث بـ commit مزامنة واحد في كل مرة. ينسخ أحد المشرفين طلب السحب الخاص بك إلى المستودع الخاص، وأنت مؤلف مشارك، ويشغّل الفحوص الكاملة هناك. ثم يصل تغييرك في commit المزامنة التالي، ونغلق طلب السحب برابط إلى ذلك الـ commit. لذا يظهر طلب السحب مغلقًا لا مدموجًا، لكن التغيير ونسبته إليك يصلان إلى المستودع.

## التراخيص

التطبيقات و`computerd` وقواعد الأمان (قواعد متى يجب على البوت أن يسأل أولًا، وما لا يجوز له فعله أبدًا على المواقع، ومن يحق له فعل ماذا في مساحة العمل، وساعات الهدوء، وكيف تُخفى الأسرار)، وصورة كمبيوتر البوت، وحارس الشبكة، كلها بترخيص AGPL-3.0. أما حزم SDK وCLI وخادم MCP وعُدّة المكونات الإضافية والأمثلة وهذه الوثائق فبترخيص Apache-2.0، لذا يمكن لما تبنيه على Casama أن يستخدم أي ترخيص. يعمل Casama Cloud على Casama Engine، وهو ليس مفتوح المصدر. تُنشر مساهمتك بترخيص المجلد الذي تغيّره، وكل مساهمة تحتاج إلى [اتفاقية ترخيص المساهم](https://github.com/casama-ai/casama/blob/main/CLA.md) لمرة واحدة. يحتوي [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) على التفاصيل، ويغطي [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) استخدام اسم Casama في النسخ المشتقة.
