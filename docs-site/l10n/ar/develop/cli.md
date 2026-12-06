# CLI

`casama` هو عميل سطر الأوامر لـ Casama. يتواصل مع أي خادم Casama: سجّل الدخول، وأدر مساحات العمل وأعضاءها، ومفاتيح النماذج والبوتات، وحادث بوتًا وشاهده يعمل، واقرأ وأدر المحادثات والموافقات والإجراءات الروتينية والمهام وعمليات التتبع والذاكرة والمهارات والمكونات الإضافية والتطبيقات والأسرار والمعرفة والقنوات والمشاريع والمكتبة والفوترة، وادخل إلى كمبيوتر البوت، وانقل الإجراءات الروتينية والمهارات كملفات، وشغّل خادمك الخاص. ويمكن لكل أمر طباعة JSON للسكربتات.

## التثبيت

### Homebrew (macOS وLinux)

```sh
brew install stackwares/tap/casama
```

### الملفات التنفيذية للإصدارات

كل إصدار من CLI على [GitHub](https://github.com/casama-ai/casama-releases/releases) (بالوسم `cli-v<version>`) يحتوي على ملف تنفيذي أصلي لكل منصة، وبجانبه ملف بصمة SHA-256:

| المنصة | الملف |
| --- | --- |
| macOS، شريحة Apple | `casama-<version>-darwin-arm64.tar.gz` |
| macOS، Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux، x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux، ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows، x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

الملف التنفيذي مستقل بذاته: لا يحتاج إلى بيئة تشغيل Dart.

### من المصدر

مع [Dart SDK](https://dart.dev/get-dart) بالإصدار 3.13 أو أحدث ونسخة من المستودع:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## الاتصال وتسجيل الدخول

تتواصل CLI مع Casama Cloud (`https://api.casama.ai`) إلى أن توجّهها إلى مكان آخر. لخادمك الخاص، احفظ عنوانه مرة واحدة، ثم سجّل الدخول:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

يطلب `login` كلمة مرورك (أو يقرأ `CASAMA_PASSWORD`). إذا كان حسابك يستخدم تسجيل الدخول بخطوتين، يطلب الرمز من تطبيق المصادقة (أو يأخذ `--code`، أو `CASAMA_2FA_CODE`). ومع `--magic-link`، يرسل إليك رمزًا لمرة واحدة بالبريد ويطلب منك كتابته، بدلًا من استخدام كلمة مرور. في السكربت، سجّل الدخول برمز على مرحلتين: يرسل `casama login -e <email> --magic-link </dev/null` البريد ويتوقف (لا يوجد رمز في مدخلاته)، ثم يسجّل `casama login -e <email> --magic-code <code>` الدخول دون إرسال بريد آخر.

تعمل معظم الأوامر في مساحة عمل واحدة. اضبط مساحة افتراضية حتى لا تضطر إلى تمرير `--org` في كل مرة:

```sh
casama org list
casama org use acme
```

### مكان حفظ الإعدادات

| الملف | المحتوى |
| --- | --- |
| `~/.config/casama/config.json` | قيمة `api_url` المحفوظة و`org` الافتراضية |
| `~/.config/casama/session.json` | جلستك (رموز الوصول والتحديث)، ولا يقرؤها أحد غيرك |

على Windows يكون المجلد `%APPDATA%\casama`. اضبط `CASAMA_CONFIG_DIR` لاستخدام مجلد آخر، مثل مجلد لكل خادم. تحدّث CLI الجلسة بنفسها؛ ويحذفها `casama logout`.

يأتي عنوان الـ API من المصادر التالية بالترتيب: `--api`، و`CASAMA_API_URL`، و`api_url` المحفوظ، وأخيرًا `https://api.casama.ai` (Casama Cloud). ويعرض `casama config` العنوان المستخدم.

## الخيارات العامة

| الخيار | المعنى |
| --- | --- |
| `--api <url>` | عنوان URL الأساسي للـ API لهذا الأمر |
| `--json` | طباعة JSON بدلًا من النص (راجع [البرمجة النصية](#scripting-with-json)) |
| `--version` | طباعة إصدار CLI |
| `-h`، `--help` | المساعدة لأي أمر، وأيضًا `casama help <command>` |

ضع الخيارات العامة قبل الأمر: `casama --json bot list`.

تأخذ أوامر كثيرة `--org` (`-o`): الاسم المختصر لمساحة العمل أو معرفها. ودونه تستخدم المساحة الافتراضية من `casama org use`. ويمكن تسمية البوتات بالمعرف أو بالاسم (دون مراعاة حالة الأحرف).

الأوامر التي تحذف أو تلغي أو تعيد الضبط أو تنفق مالًا تكتفي بذكر ما كانت ستفعله ما لم تمرر `--yes` (`-y`). ومع `--json` تطبع `{"would": ..., "confirm": "--yes"}`. وتقبل خيارات النصوص الطويلة (`--persona` و`--instructions` و`--notes` وما شابهها) الصيغة `@file` لقراءة النص من ملف.

## الأوامر

### الحساب وتسجيل الدخول

| الأمر | ما يفعله |
| --- | --- |
| `casama config [--api-url <url>]` | عرض عنوان الـ API ومجلد الإعدادات؛ ومع `--api-url`، حفظ العنوان |
| `casama signup --email <email> [--password <pw>]` | إنشاء حساب. إذا أرسل الخادم رسالة تأكيد، فأكّدها ثم سجّل الدخول. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | تسجيل الدخول. `-e` اختصار لـ `--email`. و`--code` هو رمز تسجيل الدخول بخطوتين؛ و`--magic-code` هو الرمز لمرة واحدة المرسل بالبريد. |
| `casama logout` | نسيان الجلسة المحفوظة |
| `casama whoami` | بريدك الإلكتروني ومساحات عملك مع دورك في كل منها |
| `casama pair` | عرض رمز QR يسجّل دخول هاتف باسمك، على الخادم الذي تشير إليه CLI هذه. يعمل مرة واحدة، لمدة خمس دقائق. لا تشاركه: من يمسحه يُسجَّل دخوله باسمك. |
| `casama account export [-o <file.zip>]` | تنزيل كل ما يمكنك رؤيته كملف ZIP من ملفات JSON (الافتراضي `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | حذف حسابك ومساحات العمل التي تملكها وحدك، بعد فترة سماح. يطلب منك كتابة بريدك الإلكتروني ما لم تمرر `--confirm`. |

يمكن أن يأتي `--email` أيضًا من `CASAMA_EMAIL`، و`--password` من `CASAMA_PASSWORD`.

يعمل `pair` مع أي خادم، بما في ذلك Casama Cloud. إذا كان الخادم لا يرد إلا على كمبيوترك أو شبكتك، فسيخبرك `pair` بذلك: الهاتف الموجود في مكان آخر يحتاج أولًا إلى [الوصول عن بُعد](#self-hosting-selfhost) (`casama selfhost remote on`).

### مساحات العمل: `org` و`invite`

| الأمر | ما يفعله |
| --- | --- |
| `casama org list` | مساحات عملك: الاسم المختصر والاسم والدور |
| `casama org create <name> [--slug <slug>]` | إنشاء مساحة عمل؛ وتصبح أنت مالكها |
| `casama org use <slug or id>` | ضبط مساحة العمل الافتراضية للأوامر الأخرى |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | دعوة شخص إلى مساحة العمل الافتراضية، أو إلى `--org` (الدور الافتراضي `member`) |
| `casama invite accept <token>` | الانضمام إلى مساحة عمل برمز دعوة |
| `casama org members` | الأشخاص في مساحة العمل وأدوارهم |
| `casama org invites` | دعوات البريد المعلقة |
| `casama org invite-resend <invite id>` | إعادة إرسال بريد دعوة معلقة |
| `casama org invite-revoke <invite id> [--yes]` | إلغاء دعوة معلقة |
| `casama org invite-batch <file> [--role member\|admin]` | دعوة أشخاص كثيرين من ملف عناوين بريد |
| `casama org invite-links` | روابط الدعوة التي يمكن للناس الانضمام بها |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | إنشاء رابط دعوة |
| `casama org invite-link-delete <link id> [--yes]` | تعطيل رابط دعوة |
| `casama org requests` | الأشخاص الذين ينتظرون الانضمام عبر رابط يحتاج إلى موافقة |
| `casama org request <request id> approve\|deny` | الموافقة على طلب انضمام أو رفضه |
| `casama org rename <new name>` | تغيير اسم مساحة العمل |
| `casama org settings [key=value ...]` | عرض إعدادات مساحة العمل، أو تغيير بعضها |
| `casama org mcp-keys` | المفاتيح التي تستخدمها الأدوات الأخرى للوصول إلى مساحة العمل عبر MCP |
| `casama org mcp-key-create <name>` | إنشاء مفتاح MCP. يظهر المفتاح مرة واحدة. |
| `casama org mcp-key-delete <key id> [--yes]` | إلغاء مفتاح MCP؛ وتتوقف الأدوات التي تستخدمه عن العمل |
| `casama org git-sync` | عرض مزامنة Git لملفات مساحة العمل |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | ضبط مستودع Git الذي تتزامن معه ملفات مساحة العمل أو تغييره |
| `casama org git-sync-run` | المزامنة مع Git الآن |
| `casama org git-sync-off [--yes]` | إزالة إعداد مزامنة Git |
| `casama org encryption` | عرض حالة تشفير مساحة العمل. تغييرات المفاتيح عبر الـ API فقط. |

كل أوامر `org` باستثناء `list` و`create` و`use` تأخذ `--org`. عندما لا يملك الخادم مزود بريد، يطبع `org invite` السطر `casama invite accept <token>` لترسله إلى الشخص بنفسك.

### مفاتيح النماذج: `credential`

تُحفظ مفاتيح النماذج في خزنة الخادم ولا تظهر مرة أخرى أبدًا. `key` اسم بديل لـ `credential`.

| الأمر | ما يفعله |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | إضافة مفتاح. يطلبه (أو يقرأ `CASAMA_MODEL_KEY`) عند غياب `--key`. والقيمة الافتراضية لـ `--label` هي `Default`. |
| `casama credential list` | المفاتيح في مساحة العمل: المعرف، والمزود، والتسمية، وآخر 4 أحرف، وحالة الاختبار. وتعرض خطة ChatGPT حسابها وحالتها بدلًا من ذلك. |
| `casama credential test <id> [--model <model>]` | فحص مفتاح باستدعاء من رمز مميز واحد. ينتهي بالرمز 1 إذا فشل. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | ربط خطة ChatGPT في المتصفح لتعمل بوتاتك عليها بدلًا من مفتاح API. لا يستخدم الخطة أحد غيرك. ويكتفي `--no-browser` بطباعة الرابط. |
| `casama credential remove <id>` | حذف مفتاح (يُلغى تسجيل الدخول إلى ChatGPT أولًا) |

تأخذ `add` و`list` و`chatgpt` الخيار `--org`. وقيمة `--provider` إحدى: `openai`، `anthropic`، `google`، `xai`، `openrouter`، `openai_compatible`، `brave_search`، `tavily`، `parallel`، `serper`، `chatgpt`، `treg`، `google_maps`، `mapbox`. مع `openai_compatible`، مرّر `--base-url` (مثل `http://localhost:11434/v1`)؛ والمفتاح اختياري. اربط `chatgpt` بـ `credential chatgpt`، لا بـ `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### البوتات: `bot`

| الأمر | ما يفعله |
| --- | --- |
| `casama bot list` | البوتات التي يمكنك استخدامها: المعرف، والاسم، والحالة، والنموذج الأساسي، ومستوى الظهور |
| `casama bot create <name> --credential <id> [options]` | إنشاء بوت |
| `casama bot show <bot>` | نموذج البوت، واستقلاليته، وميزانيته، ومستوى ظهوره، وشخصيته |
| `casama bot export <bot> [--out <file>] [--memories]` | البوت كملف قابل للمشاركة. لا يحتوي على مفاتيح، ولا يحتوي على الذاكرة إلا مع `--memories`. يطبعه ما لم يُعطَ `--out`. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | إنشاء بوت من ملف أنشأه `bot export`. تأتي الذاكرة والإجراءات الروتينية معه ما لم تعطّلها. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | إنشاء رابط يتيح لشخص آخر إضافة نسخة من البوت. يعمل لمدة 30 يومًا افتراضيًا (من 1 إلى 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | عرض رسائل المتابعة الاستباقية للبوت، أو تغييرها: وقت الموجز اليومي، وعدد مرات الفحص (من 1 إلى 24 ساعة)، وأقصى إنفاق يومي (حتى 100) |
| `casama bot starters <bot>` | الرسائل الأولى المقترحة لمحادثة البوت الفارغة |

خيارات `bot create`:

| الخيار | المعنى |
| --- | --- |
| `-k`، `--credential <id>` | مفتاح النموذج لنماذج البوت (مطلوب) |
| `-m`، `--model <model>` | النموذج الأساسي. الافتراضي هو النموذج الافتراضي للخادم لمزود المفتاح، أو، إن لم يوجد (خطة ChatGPT، أو نقطة نهاية مخصصة)، أول نموذج يسرده المفتاح. |
| `--fallback <model>` | نموذج احتياطي على المفتاح نفسه؛ كرّره لإضافة المزيد، بالترتيب |
| `--cheap-model <model>` | نموذج أرخص للملخصات والذاكرة ورسائل المتابعة. دونه، تستخدم الملخصات والذاكرة النموذج الصغير للمزود (مع الرجوع إلى النموذج الأساسي)، وتستخدم رسائل المتابعة النموذج الأساسي. |
| `--persona <text>` | التعليمات، أو `@file.md` لقراءتها من ملف |
| `--autonomy <level>` | `ask_always`، أو `ask_risky` (الافتراضي)، أو `autonomous` |
| `--private` | لا يستطيع رؤية البوت واستخدامه أحد غيرك |
| `--run-budget <usd>` | أقصى ما يمكن أن تنفقه عملية تشغيل واحدة |
| `--daily-budget <usd>` | أقصى ما يمكن أن ينفقه البوت في يوم |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### المحادثة: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

مع رسالة، يرسلها `chat` ويبث عملية التشغيل ثم ينتهي. ودونها، يبدأ محادثة تفاعلية؛ ينهيها سطر فارغ أو `/exit` أو `/quit`. يبدأ كل استدعاء محادثة جديدة ويطبع معرفها؛ مرّر `-c <id>` (`--conversation`) لمواصلة محادثة.

يذهب الرد إلى stdout. أما خطوات الأدوات (`→ tool` و`✓ result` و`✗ error`) والذاكرة والمهارات وملخص التكلفة فتذهب إلى stderr، لتتمكن من تمرير الإجابة وحدها:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

في الطرفية، اضغط Ctrl+C مرة لإلغاء عملية التشغيل، ومرتين للخروج. (على Windows، يُخرج Ctrl+C من CLI دون إلغاء عملية التشغيل؛ استخدم `casama runs cancel`.)

### المحادثات: `chats`

| الأمر | ما يفعله |
| --- | --- |
| `casama chats list <bot>` | محادثات بوت، الأحدث أولًا |
| `casama chats show <conversation id> [--limit <n>]` | طباعة محادثة: من قال، ومتى، وماذا قيل. `-n` اختصار لـ `--limit`: آخر `n` رسالة فقط. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | تنزيل محادثة (الافتراضي Markdown). يطبعها ما لم يُعطَ `--out`. |
| `casama chats rename <conversation id> <title>` | إعطاء المحادثة عنوانًا جديدًا |
| `casama chats share <conversation id> [--stop]` | إنشاء رابط عام للقراءة فقط؛ ويوقف `--stop` عمل الرابط |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | تعديل رسالة مرسلة. تتفرع المحادثة عندها ويجيب البوت من جديد. |
| `casama chats branch <conversation id> --from <message id>` | الانتقال إلى الفرع الذي يحتوي على رسالة (أنشئ بتعديل رسالة) |
| `casama chats message-delete <conversation id> <message id> --yes` | حذف رسالة واحدة |
| `casama chats delete <conversation id> --yes` | حذف محادثة |
| `casama chats clear <bot> --yes` | حذف كل محادثات بوت |

تأخذ `list` و`clear` الخيار `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### عمليات التشغيل: `runs`

| الأمر | ما يفعله |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | بث أحداث عملية تشغيل حتى تنتهي، بدءًا مما بعد `seq` (الافتراضي 0) |
| `casama runs cancel <run id>` | إلغاء عملية تشغيل وعمليات التشغيل المساعدة التي بدأتها |
| `casama runs show <run id>` | عملية تشغيل واحدة: الحالة، والبوت، والتوقيتات، والتكلفة |
| `casama runs usage <run id>` | ما استخدمته عملية التشغيل وكم كلّفت |

يلحق `runs watch` بالأحداث التي فاتتك، ثم يتابعها مباشرة، ويعيد الاتصال بنفسه إذا انقطع الاتصال.

### الموافقات: `approvals`

| الأمر | ما يفعله |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | الموافقات التي تطلبها البوتات (الافتراضي `pending`) |
| `casama approvals approve <approval id> [--always]` | السماح بما يطلب البوت فعله؛ ويسمح `--always` أيضًا بتلك الأداة من الآن فصاعدًا |
| `casama approvals deny <approval id>` | رفضه |

### الإجراءات الروتينية: `routines`

| الأمر | ما يفعله |
| --- | --- |
| `casama routines list [--bot <bot>]` | الإجراءات الروتينية في مساحة العمل، أو إجراءات بوت واحد |
| `casama routines show <routine id>` | روتين واحد: الجدول، والحالة، والتعليمات |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | إنشاء روتين لبوت |
| `casama routines edit <routine id> [options]` | تغيير روتين. لا يتغير إلا ما تمرره من خيارات. |
| `casama routines run <routine id> [--watch]` | تشغيل روتين الآن؛ ويبث `-w` عملية التشغيل حتى تنتهي |
| `casama routines delete <routine id> --yes` | حذف روتين |

خيارات `routines create` و`routines edit`:

| الخيار | المعنى |
| --- | --- |
| `--name <name>` | اسم الروتين |
| `--schedule <cron>` | جدول cron، مثل `"0 9 * * 1-5"` (أيام العمل في الساعة 9) |
| `--at <time>` | التشغيل مرة واحدة في هذا الوقت بدلًا من ذلك، مثل `2026-12-31T09:00:00Z` |
| `--instructions <text>` | ما يجب أن يفعله البوت، أو `@file` |
| `--timezone <zone>` | منطقة IANA، مثل `Europe/Berlin` |
| `--ends-at <date>` | التوقف بعد هذا التاريخ |
| `--max-runs <n>` | التوقف بعد هذا العدد من عمليات التشغيل |
| `--notify`، `--no-notify` | إشعارك عند انتهائه |
| `--enable`، `--disable` | مع `edit` فقط: تفعيل الروتين أو إيقافه |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### المهام: `tasks`

| الأمر | ما يفعله |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | المهام في مساحة العمل. تُخفى المهام المنجزة ما لم تمرر `--all`. و`-s` اختصار لـ `--status`. |
| `casama tasks add <title> [options]` | إضافة مهمة |
| `casama tasks edit <id> [options]` | تغيير مهمة. لا يتغير إلا ما تمرره من خيارات. |
| `casama tasks done <id>` | وضع علامة «منجزة» على مهمة |
| `casama tasks comment <id> <text>` | إضافة تعليق |
| `casama tasks comments <id>` | عرض تعليقات مهمة |
| `casama tasks delete <id> --yes` | حذف مهمة وتعليقاتها |

خيارات `tasks add` و`tasks edit`:

| الخيار | المعنى |
| --- | --- |
| `--title <title>` | مع `edit` فقط: العنوان الجديد |
| `--bot <bot>` | إسناد المهمة إلى هذا البوت (الاسم أو المعرف) |
| `--due <date>` | تاريخ الاستحقاق، مثل `2026-12-01` |
| `--notes <text>` | التفاصيل، أو `@file` |
| `--status <status>` | `todo` (الافتراضي لـ `add`)، أو `in_progress`، أو `in_review`، أو `blocked`، أو `done` |
| `--priority <level>` | `urgent` أو `high` أو `medium` أو `low` أو `none` |
| `--label <label>` | مع `add` فقط: تسمية؛ كرّره لإضافة المزيد |
| `--done` | مع `edit` فقط: وضع علامة «منجزة» عليها |

### عمليات التتبع: `watchers`

تفحص عملية التتبع صفحة وتوقظ بوتًا عندما تتغير.

| الأمر | ما يفعله |
| --- | --- |
| `casama watchers list <bot>` | عمليات التتبع الخاصة ببوت |
| `casama watchers add <bot> <url> [options]` | تتبع صفحة |
| `casama watchers edit <id> --pause\|--resume` | إيقاف الفحص مؤقتًا، أو استئنافه |
| `casama watchers delete <id> --yes` | إيقاف عملية تتبع وحذفها |

خيارات `watchers add`:

| الخيار | المعنى |
| --- | --- |
| `--name <name>` | اسم لعملية التتبع (الافتراضي: العنوان) |
| `--anchor <text>` | المقارنة بدءًا من هذا النص (تسمية تسبق مباشرة الجزء المهم) |
| `--chars <n>` | عدد الأحرف بعد النص المرجعي التي تُقارن |
| `--condition <words>` | ما يُعد تغييرًا يستحق إيقاظ البوت، بالكلمات |
| `--every <minutes>` | الفحص كل هذا العدد من الدقائق |
| `--where server\|mine` | يقرأ `server` الصفحات العامة؛ ويقرأ `mine` الصفحات التي تتطلب تسجيل الدخول في متصفحك الخاص |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### الذاكرة: `memory`

| الأمر | ما يفعله |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | عناصر ذاكرة بوت، المثبتة أولًا (معلّمة بـ `*`). و`-s` اختصار لـ `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | تغيير نص عنصر في الذاكرة أو تثبيته ليبقى في الذاكرة دائمًا |
| `casama memory delete <bot> <memory id> --yes` | جعل البوت ينسى عنصرًا واحدًا من الذاكرة |
| `casama memory import <bot> <file or -> [--dry-run]` | حفظ عناصر الذاكرة من الإجابة التي قدمها مساعد آخر على `import-prompt`؛ ويقرأ `-` الإدخال القياسي. ويعرض `--dry-run` ما سيُحفظ دون حفظ أي شيء. |
| `casama memory import-prompt` | طباعة طلب للصقه في مساعد آخر (ChatGPT، Claude) ليسرد ما يعرفه عنك |

### الاستخدام: `usage`

| الأمر | ما يفعله |
| --- | --- |
| `casama usage [--period day\|month]` | التكلفة والرموز المميزة لكل بوت منذ بداية اليوم أو الشهر (الافتراضي `month`). ويظهر وقت الكمبيوتر الذي لم يشغّله أي بوت في سطر مستقل. |

### أجهزة الكمبيوتر: `computer`

كل أوامر `computer` باستثناء `status` تعمل على كمبيوتر واحد: `--computer <id>` (`-c`)، أو كمبيوتر الفريق في مساحة العمل عند حذفه. وكلها تأخذ `--org`.

| الأمر | ما يفعله |
| --- | --- |
| `casama computer status` | أجهزة الكمبيوتر في مساحة العمل: المعرف، والاسم، والحالة، والملف التعريفي، وآخر نشاط |
| `casama computer start` | تشغيل الكمبيوتر، أو إيقاظه من السكون |
| `casama computer stop` | حفظ ملفاته في التخزين ووضعه في وضع السكون |
| `casama computer shell` | فتح طرفية تفاعلية فيه؛ اكتب `exit` للخروج |
| `casama computer files ls [path]` | عرض محتوى مجلد |
| `casama computer files get <path> [-O <local file>]` | تنزيل ملف إلى stdout، أو إلى ملف مع `-O` (`--output`) |
| `casama computer files put <local file> <path>` | رفع ملف |
| `casama computer files rm <path>` | حذف ملف |
| `casama computer checkpoints` | نقاط التراجع، الأحدث أولًا |
| `casama computer restore <checkpoint id>` | الرجوع إلى نقطة استعادة. يستبدل هذا ملفات الكمبيوتر. |
| `casama computer checkpoint [--label <name>]` | إنشاء نقطة تراجع الآن (التسمية الافتراضية `Saved from the CLI`) |
| `casama computer restart` | الدخول في السكون ثم التشغيل من جديد. تبقى الملفات. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | إعادة الضبط إلى نظام جديد مع الإبقاء على ملفاتك. ويفرّغ `--erase` أيضًا المجلد الرئيسي، كأنه كمبيوتر جديد. تُحفظ نقطة استعادة أولًا ما لم يُمرَّر `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | إعادة التشغيل على النظام الأحدث الآن. تبقى الملفات؛ وتُغلق النوافذ والبرامج المفتوحة. ويعيد `--force` التشغيل حتى أثناء تنفيذ أمر. |
| `casama computer processes` | البرامج التي تعمل على الكمبيوتر |
| `casama computer kill <pid>` | إيقاف برنامج بمعرف عمليته PID (راجع `processes`) |
| `casama computer screenshot [-O <file>]` | حفظ صورة للشاشة (الافتراضي `screenshot.png`) |
| `casama computer vitals` | استخدام المعالج والذاكرة والقرص الآن |
| `casama computer storage` | مساحة القرص المستخدمة، حسب الفئة |
| `casama computer storage-clean [--yes]` | تحرير مساحة بإزالة ذاكرات التخزين المؤقت والملفات المؤقتة (لا يمس `~/workspace` أبدًا) |
| `casama computer history` | ما حدث للكمبيوتر، الأحدث أولًا |
| `casama computer usage` | وقت الكمبيوتر وتكلفته هذا الشهر |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

راجع [أجهزة الكمبيوتر](/guide/computers) لمعرفة ما هو كمبيوتر البوت.

### المهارات: `skills`

| الأمر | ما يفعله |
| --- | --- |
| `casama skills catalog [query]` | المهارات التي يمكنك تثبيتها؛ أضف كلمات للبحث |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | تثبيت مهارة من الكتالوج، أو مهارة من عنوان URL على GitHub. يثبّت `--bot` لبوت واحد فقط؛ ويعني `--gallery` أن المعرف معرف من المعرض. تعرض مهارة GitHub معاينة أولًا؛ ويثبّتها `--yes`. |
| `casama skills stats <skill id>` | عدد مرات استخدام المهارة وعدد مرات نجاحها |
| `casama skills update <skill id> [--yes]` | عرض التحديث المعلق لمهارة؛ ويطبّقه `--yes` |

### المكونات الإضافية: `plugins`

تضع المكونات الإضافية مهارات وأدوات من مستودع Git على بوت. راجع [المكونات الإضافية](/develop/plugins).

| الأمر | ما يفعله |
| --- | --- |
| `casama plugins list --bot <bot>` | المكونات الإضافية المثبتة على بوت |
| `casama plugins preview <git url> [--commit <sha>]` | ما سيثبّته المكون الإضافي وما يمكنه الوصول إليه |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | تثبيت مكون إضافي. يعرض المعاينة أولًا؛ ويثبّته `--yes`. ويطلب `--secret NAME` دون قيمة إدخال القيمة. ويشغّله `--device` على كمبيوترك الخاص. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | عرض ما يغيّره التحديث؛ ويطبّقه `--yes` |
| `casama plugins settings <plugin id> key=value...` | تغيير إعدادات مكون إضافي |
| `casama plugins remove <plugin id> --yes` | إزالة مكون إضافي من البوت الخاص به |

### التطبيقات: `apps`

| الأمر | ما يفعله |
| --- | --- |
| `casama apps list [--connected]` | التطبيقات التي يمكنك ربطها (Slack، GitHub، ...) والمرتبط منها؛ ويعرض `--connected` حساباتك المرتبطة فقط، مع معرفاتها |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | ربط تطبيق. يُفتح تسجيل الدخول في متصفحك وينتظره الأمر حتى 3 دقائق. الطريقة الافتراضية هي أفضل طريقة يوفرها التطبيق؛ ودون `--api-key` يطلب المفتاح. |
| `casama apps test <connection id \| app id \| name>` | التحقق من أن حسابًا مرتبطًا يعمل وعرض أدواته |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | تغيير مستوى خطورة أداة، لتسأل البوتات أولًا؛ كرّر `--risk` لأدوات أخرى |
| `casama apps remove <connection> --yes` | فصل تطبيق |

### الأسرار: `secrets`

الأسرار هي مفاتيح API وكلمات مرور يمكن للبوتات استخدامها. لا تعرض CLI قيمها أبدًا.

| الأمر | ما يفعله |
| --- | --- |
| `casama secrets list` | أسماء الأسرار وأين يمكن استخدامها |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | حفظ سر. `--host` مضيف يمكن إرسال السر إليه؛ كرّره لإضافة المزيد. ويقصر `--bot` السر على بوت (الافتراضي: الكل)؛ كرّره لإضافة المزيد. ويحفظ `--kind totp` بذرة التحقق بخطوتين. ودون `--value` يطلب القيمة، ولا يظهر أي شيء مما تكتبه. |
| `casama secrets remove <id \| name> --yes` | حذف سر |
| `casama secrets requests [--all]` | الأسرار التي تطلبها البوتات منك؛ ويتضمن `--all` الطلبات المجابة والمنتهية الصلاحية |
| `casama secrets fulfill <request id> [--value <secret>]` | إعطاء البوت السر الذي طلبه. ودون `--value` يطلب القيمة. |
| `casama secrets decline <request id>` | رفض طلب البوت |

### المعرفة: `knowledge`

مصادر المعرفة هي مواقع ويب ومستودعات وملفات يمكن للبوتات البحث فيها.

| الأمر | ما يفعله |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | مصادر المعرفة في مساحة العمل، أو مصادر بوت واحد |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | إضافة مصدر |
| `casama knowledge sync <id>` | قراءة مصدر مرة أخرى الآن |
| `casama knowledge remove <id> --yes` | حذف مصدر وما قُرئ منه |

خيارات `knowledge add`:

| الخيار | المعنى |
| --- | --- |
| `-b`، `--bot <bot>` | إعطاء المصدر لبوت واحد فقط (الافتراضي: مساحة العمل كلها) |
| `--url <url>` | موقع ويب للقراءة |
| `--max-pages <n>` | عدد الصفحات التي تُقرأ من الموقع |
| `--repo <url>` | عنوان URL لمستودع GitHub |
| `--sync-every-hours <n>` | إعادة قراءة المستودع بهذا التكرار |
| `-f`، `--file <file>` | ملف للرفع؛ كرّره لإضافة المزيد |
| `--integration <id>` | معرف حساب مرتبط للقراءة منه، يُستخدم مع `--documents` |
| `--documents <json>` | قائمة JSON من `{tool, args, title}`، أو `@file` |

### القنوات: `channels`

القنوات هي الأماكن التي يمكن الوصول فيها إلى البوت.

| الأمر | ما يفعله |
| --- | --- |
| `casama channels list --bot <bot>` | قنوات بوت |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | إضافة قناة. قيمة `<kind>` هي `telegram` أو `email` أو `sms` أو `slack` أو `whatsapp` أو `messenger` أو `feishu` أو `imessage` أو `teams` أو `discord` أو `linear` أو `jira`. يمكن تكرار كل خيار؛ ويطلب `--secret key` دون قيمة إدخال القيمة. لـ Slack استخدم `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | ربط بوت بـ Slack. يفتح صفحة تثبيت Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | إعادة تسمية قناة، أو استبدال المرسلين المسموح لهم، أو تفعيلها أو إيقافها |
| `casama channels events <id>` | الرسائل الأخيرة الواردة إلى قناة والصادرة منها |
| `casama channels remove <id> --yes` | حذف قناة |

### المشاريع: `projects`

للمشروع هدف وخطة ومراحل يعمل عليها بوت رئيسي.

| الأمر | ما يفعله |
| --- | --- |
| `casama projects list` | مشاريع مساحة العمل |
| `casama projects show <project id>` | مشروع واحد مع خطته ومراحله |
| `casama projects create <name> --bot <bot> [options]` | بدء مشروع يقوده بوت |
| `casama projects edit <project id> [options]` | تغيير مشروع. لا يتغير إلا ما تمرره من خيارات. |
| `casama projects approve-plan <project id>` | الموافقة على الخطة المقترحة ليبدأ البوت العمل |
| `casama projects signoff <project id> <milestone id>` | اعتماد مرحلة مكتملة |

خيارات `projects create` و`projects edit`:

| الخيار | المعنى |
| --- | --- |
| `--title <title>` | مع `edit` فقط: الاسم الجديد |
| `--status <status>` | مع `edit` فقط: `active` أو `paused` أو `cancelled` أو `done` |
| `--goal <text>` | الغرض من المشروع، أو `@file` |
| `--done <text>` | متى يُعد منجزًا، أو `@file` |
| `--plan <markdown>` | مع `edit` فقط: الخطة، أو `@file` |
| `--budget <usd>` | حد الإنفاق بالدولار الأمريكي |
| `--deadline <date>` | تاريخ الاستحقاق، مثل `2026-12-31` |
| `--autonomous`، `--no-autonomous` | السماح للبوت بمواصلة العمل دون أن يسأل |

### المكتبة: `library`

تحتوي المكتبة على الملفات والصفحات التي صنعتها بوتاتك.

| الأمر | ما يفعله |
| --- | --- |
| `casama library list [options]` | الملفات والصفحات التي صنعتها البوتات |
| `casama library show <id>` | تفاصيل ملف أو صفحة واحدة |
| `casama library download <id> [--out <path>]` | حفظ ملف أو صفحة على هذا الكمبيوتر. `-O` اختصار لـ `--out`: ملف أو مجلد (الافتراضي: اسم العنصر، في المجلد الحالي). |
| `casama library duplicate <id>` | إنشاء نسخة |
| `casama library rename <id> <new title>` | إعطاؤه عنوانًا جديدًا |
| `casama library delete <id> --yes` | حذفه. يمكن استعادته خلال 30 يومًا، ثم يختفي نهائيًا. |
| `casama library restore <id>` | استعادة عنصر حُذف خلال آخر 30 يومًا (راجع `list --deleted`) |

خيارات `library list`:

| الخيار | المعنى |
| --- | --- |
| `--project <id>` | هذا المشروع فقط |
| `--kind <kind>` | `page` أو `image` أو `video` أو `audio` أو `document` أو `file` |
| `-s`، `--search <words>` | البحث في العناوين |
| `--bot <bot>` | ما صنعه هذا البوت فقط |
| `--deleted` | عرض ما حُذف خلال آخر 30 يومًا |
| `--limit <n>` | العدد، من 1 إلى 100 |

### الفوترة: `billing`

| الأمر | ما يفعله |
| --- | --- |
| `casama billing show` | الخطة، والفترة، والمقاعد، والرصيد |
| `casama billing usage` | الاستخدام القابل للفوترة هذا الشهر وأحدث قيود الرصيد |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | بدء الدفع لخطة (الفترة الافتراضية `monthly`). قد يترتب على تغيير الخطة دفع مبلغ، لذلك دون `--yes` يكتفي بذكر ما سيحدث. ويفتح صفحة الدفع ما لم يُمرَّر `--no-browser`. |
| `casama billing portal [--no-browser]` | فتح صفحة إدارة طرق الدفع والفواتير. ومع `--no-browser` يكتفي بطباعة الرابط. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### الإجراءات الروتينية والمهارات كملفات: `files`

| الأمر | ما يفعله |
| --- | --- |
| `casama files export <folder>` | كتابة الإجراءات الروتينية والمهارات في مساحة العمل إلى مجلد |
| `casama files import <folder> [--dry-run]` | إنشاء الإجراءات الروتينية والمهارات وتحديثها من مجلد. ينتهي بالرمز 1 إذا كان في أي ملف خطأ. |

كلاهما لمسؤولي مساحة العمل. يتخطى `import` الملفات والمجلدات التي تبدأ أسماؤها بـ `.` (لذا `.git` آمن)، ولا يحذف أي شيء أبدًا، ويطبع `+` لما أُنشئ، و`~` لما حُدّث، و`!` للأخطاء. راجع [الإجراءات الروتينية والمهارات كملفات](/develop/workspace-files) لمعرفة الصيغة.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### المواقع والنطاقات: `sites` و`domains`

| الأمر | ما يفعله |
| --- | --- |
| `casama sites list` | المواقع المنشورة لمساحة العمل |
| `casama sites publish <page id> [--name crumb] [--indexable]` | نشر صفحة على الويب على `<name>.<sites zone>`؛ وتصبح الصفحة عامة |
| `casama sites unpublish <page id>` | إزالتها من الويب؛ وتعود الصفحة خاصة |
| `casama domains list` | النطاقات وحالاتها |
| `casama domains show <domain>` | المضيفات والحالات وسجلات DNS المطلوب إضافتها، مع ما يظهره DNS الآن |
| `casama domains connect <name> [--page <page id>]` | ربط نطاق تملكه (للمسؤولين) وطباعة السجلات المطلوب إضافتها |
| `casama domains check <domain>` | فحص DNS والشهادة الآن |
| `casama domains disconnect <domain>` | فصله؛ ويبقى النطاق المشترى مسجلًا |

`<domain>` اسم أو معرف. شراء النطاق وتجديده ونقله إلى مكان آخر يتم في التطبيق. راجع [المواقع والنطاقات](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### الاستضافة الذاتية: `selfhost`

يثبّت `selfhost` خادمًا [مستضافًا ذاتيًا](/self-hosting/) ويشغّله باستخدام Docker Compose. لا يحتاج إلى الشيفرة المصدرية: ينزّل `install` الإصدار. شغّل الأوامر الأخرى من مجلد التثبيت، أو أشر إليه بـ `--dir <path>` (أو `CASAMA_SELFHOST_DIR`). يأتي `--dir` مباشرة بعد `selfhost`: `casama selfhost --dir /srv/casama status`. عندما يكون الوصول عن بُعد مفعّلًا، تشمل `up` و`down` و`status` و`logs` موصل Casama Link (خدمته `connector`).

| الأمر | ما يفعله |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | تنزيل أحدث إصدار، وكتابة إعداداته وأسراره، وسحب الصور، وتشغيل الخادم |
| `casama selfhost update` | النسخ الاحتياطي، وتثبيت أحدث إصدار، وفحص سلامته؛ ويعود إلى الصور السابقة إذا فشل الفحص |
| `casama selfhost license` | عرض ترخيص الخادم، أو منحه ترخيصًا. راجع [التراخيص](/self-hosting/licenses) |
| `casama selfhost license personal` | الحصول على الترخيص الشخصي المجاني بحساب Casama الخاص بك |
| `casama selfhost cloud-models on [--workspace <name>]` | تشغيل بوتات الخادم على نماذج Casama Cloud، ويدفع تكلفتها إحدى مساحات عملك في Casama. يتطلب أن تكون CLI مسجّلة الدخول إلى الخادم كمسؤول له |
| `casama selfhost cloud-models status` / `off` | هل يستخدم الخادم نماذج Casama Cloud ومن يدفع؛ ويعيد `off` كل بوت إلى المفتاح الذي كان يستخدمه من قبل |
| `casama selfhost up` | تشغيل الحزمة |
| `casama selfhost down` | إيقاف الحزمة؛ وتبقى البيانات |
| `casama selfhost status` | الخدمات وسلامتها |
| `casama selfhost logs [service...] [-f]` | آخر 200 سطر من السجلات (الخدمات الافتراضية: `api` و`worker`)؛ ويتابع `-f` السجلات |
| `casama selfhost backup [options]` | نسخ قاعدة البيانات ومفتاح Vault الخاص بها وأرشيفات أجهزة الكمبيوتر وملفات المكتبة و`.env` احتياطيًا إلى مجلد يحمل ختمًا زمنيًا |
| `casama selfhost restore <backup folder> [--identity <key file>]` | استعادة نسخة احتياطية. يستبدل هذا البيانات الحالية. |
| `casama selfhost remote on [options]` | إعطاء خادم على كمبيوترك الخاص عنوانًا يمكن لهاتفك الوصول إليه، عبر Casama Link: دون نطاق ودون منافذ مفتوحة. وافق على رمز في المتصفح؛ ثم يُعاد تشغيل الخدمات بالعنوان الجديد. |
| `casama selfhost remote off [-v]` | العودة إلى هذا الكمبيوتر فقط. يُحتفظ بالرابط والعنوان للمرة القادمة. |
| `casama selfhost remote status` | العنوان، وهل يرد من الخارج، وإن لم يرد، أين يتوقف |
| `casama selfhost remote link [options]` | ربط خادم له نطاقه الخاص بـ Casama Cloud، لتصل إشعاراته إلى التطبيقات المثبتة من App Store وGoogle Play. لا يُنشأ أي عنوان. |

خيارات `remote on` و`remote link`:

| الخيار | المعنى |
| --- | --- |
| `--name <name>` | اسم هذا الخادم في Casama Cloud (الافتراضي: اسم هذا الجهاز) |
| `--relink` | الربط مرة أخرى حتى لو كان لهذا الخادم مفتاح بالفعل |
| `--no-browser` | طباعة الرابط فقط؛ دون محاولة فتح متصفح |
| `-v`، `--verbose` | عرض مخرجات المثبّت أثناء إعادة تشغيل الخادم |
| `--cloud <url>` | عنوان Casama Cloud، لسحابة تشغّلها بنفسك (أو `CASAMA_CLOUD_URL`) |
| `--invites`، `--no-invites` | مع `remote on` فقط. السماح للأشخاص الذين دعوتهم بإنشاء حساب ما دام الوصول عن بُعد مفعّلًا، أو إغلاق التسجيل. عند حذفه: يُغلق التسجيل للعنوان الجديد، ولا يتغير للعنوان المفعّل بالفعل. |

يتطلب `remote on` أن تكون الحزمة قيد التشغيل وأن يكون حسابك موجودًا على الخادم بالفعل: الوصول عن بُعد يغلق التسجيل، وحتى ذلك الحين يملك الخادمَ أول حساب يُسجَّل. أنشئه أولًا في التطبيق أو بـ `casama signup`. راجع [استخدام خادمك على هاتفك](/self-hosting/remote-access) لمزيد من التفاصيل.

خيارات `install`: `--domain` (نطاق عام مع HTTPS تلقائي) أو `--local` (هذا الجهاز فقط، HTTP عادي). راجع [التثبيت على خادم](/self-hosting/server).

خيارات `backup`:

| الخيار | المعنى |
| --- | --- |
| `--out <folder>` | مكان حفظ النسخ الاحتياطية (الافتراضي `casama-backups`) |
| `--encrypt` | تشفير كل ملف باستخدام [age](https://age-encryption.org) |
| `--recipient <key>` | مفتاح عام لـ age (`age1...`) أو مفتاح SSH عام للتشفير له؛ كرّره لإضافة المزيد. ويُقرأ أيضًا من `CASAMA_BACKUP_RECIPIENTS` (مفصولة بفواصل). |
| `--keep <n>` | الإبقاء على أحدث `n` نسخ احتياطية فقط في `--out` |
| `--keep-days <n>` | إزالة النسخ الاحتياطية الأقدم من `n` يوم. ومع `--keep` أيضًا، لا تُزال النسخة إلا إذا كانت خارج الحدين معًا. |

يتطلب التشفير تثبيت برنامج `age`. وتحتاج النسخة الاحتياطية المشفرة إلى `--identity` (ملف هوية age الخاص بك) لاستعادتها. والنسخة الاحتياطية التي لا تحتوي على مفتاح Vault تُستعاد، لكن يجب إدخال الأسرار المحفوظة (مفاتيح النماذج، وتسجيلات الدخول إلى التطبيقات) مرة أخرى ما لم يكن المفتاح الأصلي موجودًا على الجهاز الجديد. راجع [التشغيل والصيانة](/self-hosting/operations) لجداول النسخ الاحتياطي والترقيات.

### بدء مشروع: `init`

ينشئ `init` هيكل مشروع للبناء على Casama، مع ملف `AGENTS.md` يخبر وكيل البرمجة بقواعد الصيغة وحدودها، وكيف يفحص عمله، وأين الوثائق. يعمل دون اتصال ولا يحتاج إلى تسجيل دخول.

| الأمر | ما ينشئه |
| --- | --- |
| `casama init plugin [folder]` | مكون إضافي بصيغة [Agent Plugins 1.0](/develop/plugins): `plugin.json`، و`mcp.json` مع خادم MCP بلغة Node بلا اعتماديات في `server/`، ومهارة في `skills/<name>/`، و`README.md`، وسير عمل GitHub يشغّل فحص المكون الإضافي |
| `casama init pack [folder]` | [حزمة](/develop/packs): المكون الإضافي أعلاه إضافة إلى `com.casama/` مع بوت وروتين أسبوعي وسؤال واحد |
| `casama init skill [folder]` | [مهارة](/guide/skills) واحدة: المجلد مع ملف `SKILL.md` يحمل اسمه |
| `casama init bot [folder]` | [قالب بوت](/develop/bot-templates)، `<name>.casama-bot.json`، مع مهارة وروتين نموذجيين |
| `casama init routine [folder]` | [ملف روتين](/develop/workspace-files#routine-files)، `<name>.md`، لـ `casama files import` |

المجلد الافتراضي هو المجلد الحالي، والاسم الافتراضي هو اسم المجلد بأحرف صغيرة مع شرطات (`My Plugin` يصبح `my-plugin`). ويضبطه `--name <name>` (`-n`) بدلًا من ذلك: في المكون الإضافي أو المهارة يجب أن يكون اسمًا صالحًا مسبقًا؛ وفي البوت أو الروتين يكون اسم العرض، ويُسمّى الملف به. لا يستبدل `init` أي ملف أبدًا ما لم تمرر `--force`؛ وإلا فلا يكتب شيئًا وينتهي بالرمز 1. ويطبع الملفات التي كتبها وما يجب فعله بعد ذلك.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

يشير كل ملف `AGENTS.md` إلى [llms.txt](https://docs.casama.ai/llms.txt)، ونسخة `.md` من الصفحة ذات الصلة، وعُدّة الوكلاء من Casama لـ Claude Code (`/plugin marketplace add casama-ai/casama`، ثم `/plugin install casama-dev@casama`)، وخادم MCP للوثائق على `https://api.casama.ai/mcp/docs`.

### البدء من المعرض: `init --from-gallery`

يكتب `casama init --from-gallery bot/<id> [folder]` بوتًا جاهزًا من المعرض كـ [قالب بوت](/develop/bot-templates) (`<id>.casama-bot.json` و`AGENTS.md`)، مع ملء كل سؤال إعداد بإجابته الافتراضية. وينسخ `casama init --from-gallery plugin/<id> [folder]` مجلد مكون إضافي راجعه المعرض، عند الـ commit نفسه الذي راجعه المعرض، من GitHub. المجلد الافتراضي هو معرف العنصر. ومثل أوامر `init` الأخرى، لا يستبدل أي ملف أبدًا ما لم تمرر `--force`. اعثر على المعرفات بـ `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### الحزم: `packs`

تجلب [الحزم](/develop/packs) البوتات والمهارات والإجراءات الروتينية والتطبيقات والأنماط إلى مساحة عمل بتثبيت واحد.

| الأمر | ما يفعله |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | يعرض ما تجلبه الحزمة: البوتات، والمهارات، والإجراءات الروتينية، والتطبيقات، والأنماط، والأدوات، والأسئلة، والأسرار، وما يمكنها الوصول إليه |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | يثبّتها. الرابط يثبّت الـ commit الذي تعرضه المعاينة؛ والمجلد الموجود على هذا الكمبيوتر يُرسل كملفات. ويرد بـ 202 عندما يوافق مسؤول على الحزم في مساحة العمل تلك |
| `casama packs list` | الحزم المثبتة |
| `casama packs update <pack id> [--yes] [--take kind:id]` | يعرض الإصدار الأحدث كفروقات؛ ويطبّقه `--yes`. ما عدّلته يبقى لك ما لم يسمّه `--take` |
| `casama packs remove <pack id> [--delete-bots]` | يزيلها؛ وتبقى بوتاتها وما عدّلته ما لم تقل غير ذلك |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | يحوّل البوتات إلى مجلد حزمة، أو إلى رابط مشاركة صالح لمدة 30 يومًا. تُسرد الأسطر التي تبدو كمفاتيح؛ ويرفضها `--share` ما لم يُمرَّر `--ignore-findings` |

كلها تأخذ `--org` مثل أوامر مساحة العمل الأخرى.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### المعرض: `gallery`

| الأمر | ما يفعله |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | يبحث في [المعرض](https://gallery.casama.ai) عن المهارات والتطبيقات والإجراءات الروتينية والبوتات والمكونات الإضافية والمجموعات والأنماط. يمكن إعطاء `--type` (`-t`) أكثر من مرة: `skill`، `app`، `routine`، `bot`، `plugin`، `set`، `theme`، `scheme`، `wallpaper`. ويطبع نوع كل نتيجة ومعرفها ووصفها وصفحتها. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | ينزّل نسخة من المعرض لخادم بلا إنترنت: كل ملفات الكتالوج، و`manifest.json`، و`manifest.sig`، وملفات كل عنصر. |

يتحقق `mirror` من كل ملف كتالوج مقابل بصمة SHA-256 في `manifest.json`، ومن ملفات كل عنصر مقابل البصمة في سجل الكتالوج الخاص به، قبل أن يكتب أي شيء. ومع مفتاح عام (`--public-key`، أو `CASAMA_GALLERY_PUBLIC_KEY`) يتحقق أيضًا من `manifest.sig`، توقيع Ed25519 للكتالوج، ويرفض التوقيع المفقود أو الخاطئ. ودون مفتاح يذكر أن النسخة لم يُتحقق من توقيعها. ويتخطى `--json-only` ملفات العناصر. قدّم المجلد عبر HTTP واضبط `GALLERY_URL` للخادم على عنوانه (راجع [الإعداد](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

لا يحتاج الأمران إلى تسجيل دخول. يوجّههما `--gallery <url>` (أو `CASAMA_GALLERY_URL`)، وكذلك `init --from-gallery`، إلى كتالوج آخر بالترتيب نفسه.

## البرمجة النصية باستخدام JSON

مع `--json`، يطبع الأمر نتيجته بصيغة JSON على stdout، وعادةً تكون النص الأساسي لاستجابة الـ API نفسها:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- يطبع `chat` و`runs watch` غلاف حدث تشغيل واحدًا في كل سطر (JSON Lines)، بالشكل نفسه الذي لـ [أحداث HTTP API](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- تذهب الأخطاء إلى stderr بالشكل `{"error": "<code>", "message": "..."}`. الرمز هو رمز المشكلة من واجهة API عند وجوده (`forbidden`، `run_finished`، ...)، أو أحد رموز CLI الخاصة: `not_logged_in`، `org_required`، `org_not_found`، `bot_not_found`، `no_computer`، `auth_failed`، `two_step_failed`، `network_error`، و`http_<status>` (مثل `http_502`: رد الخادم بخطأ ليس نص مشكلة، وغالبًا يكون السبب وكيلًا أو عنوانًا خاطئًا). وتضيف الأوامر الأحدث `file_not_found` (وسيطة `@file` أو ملف غير موجود)، و`not_found`، و`routine_not_found`، و`app_not_found`، و`connection_not_found`، و`secret_not_found`، و`no_emails` (لم يجد `org invite-batch` أي عناوين)، و`bad_bot_file` (`bot import`)، و`connect_failed` و`connect_timeout` و`connect_expired` (`apps connect`). ويضيف `selfhost` الرموز `not_a_checkout`، `backup_failed`، `identity_required`، `not_a_backup`، `restore_failed`، `not_running` و`no_account`، ويمرر `selfhost remote` رموز Casama Cloud (`plan_limit`، `suspended`، `link_expired`، `unreachable`، ...). ويضيف `init` الرمز `file_exists`. ويضيف `gallery` و`init --from-gallery` الرموز `gallery_unavailable`، `gallery_item_not_found`، `gallery_item_retired`، `manifest_invalid`، `hash_mismatch`، `signature_missing`، `signature_invalid`، `plugin_source` و`plugin_too_big`.
- تقرأ المطالبات (كلمة المرور، ورمز الخطوتين) متغيرات البيئة أولًا، فلا تنتظر السكربتات أي إدخال أبدًا: `CASAMA_EMAIL`، `CASAMA_PASSWORD`، `CASAMA_2FA_CODE`، `CASAMA_MODEL_KEY`.

### متغيرات البيئة

| المتغير | الاستخدام |
| --- | --- |
| `CASAMA_API_URL` | عنوان الـ API، عندما لا يُعطى `--api` |
| `CASAMA_CONFIG_DIR` | مجلد الإعدادات بدلًا من `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` لـ `login` و`signup` |
| `CASAMA_PASSWORD` | كلمة المرور لـ `login` و`signup` |
| `CASAMA_2FA_CODE` | رمز تسجيل الدخول بخطوتين لـ `login` |
| `CASAMA_MODEL_KEY` | المفتاح لـ `credential add` |
| `CASAMA_APP_KEY` | مفتاح API لـ `apps connect --method api_key`، عندما لا يُعطى `--api-key` |
| `CASAMA_SECRET_VALUE` | القيمة لـ `secrets add` و`secrets fulfill`، عندما لا يُعطى `--value` |
| `CASAMA_SELFHOST_DIR` | مجلد التثبيت لـ `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | مستلمو age لـ `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | عنوان Casama Cloud لـ `selfhost remote`، عندما لا يُعطى `--cloud` |
| `CASAMA_GALLERY_URL` | عنوان المعرض لـ `gallery` و`init --from-gallery`، عندما لا يُعطى `--gallery` |
| `CASAMA_GALLERY_PUBLIC_KEY` | المفتاح العام الذي يتحقق به `gallery mirror` من `manifest.sig`، عندما لا يُعطى `--public-key` |

## رموز الخروج

| الرمز | المعنى |
| --- | --- |
| 0 | نجاح |
| 1 | خطأ (يُطبع إلى stderr)، أو عملية تشغيل فشلت (`chat`، `runs watch`)، أو مفتاح لا يعمل (`credential test`)، أو ملفات فيها أخطاء (`files import`) |
| 64 | استخدام خاطئ: وسيطة مفقودة أو خيار غير معروف |
| 130 | ضغطت Ctrl+C مرتين أثناء عملية تشغيل |

تنتهي معظم أوامر `selfhost` برمز البرنامج الذي شغّلته (`docker`).

## ذو صلة

- [HTTP API](/develop/api): ما تستدعيه CLI
- [Dart SDK](/develop/sdk): المكتبة التي بُنيت عليها CLI
- [الإجراءات الروتينية والمهارات كملفات](/develop/workspace-files)
- [الاستضافة الذاتية](/self-hosting/)
- [أجهزة الكمبيوتر](/guide/computers)
