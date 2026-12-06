# صيغة كتالوج المعرض

[المعرض](https://gallery.casama.ai) مجلد من العناصر يمكن لأي شخص الإضافة إليه بطلب سحب إلى [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). يحوّل المدقق هذه المجلدات إلى بضعة ملفات JSON تقرؤها خوادم Casama والتطبيق والمعرض على الويب. تصف هذه الصفحة المجلدات، وكل حقل في `item.json`، واختبارات المهارات، والمجموعات الجاهزة، والملفات التي يكتبها المدقق. وأي مجلد بالترتيب نفسه كتالوج صالح، لذا يمكنك تشغيل كتالوجك الخاص.

## المجلدات

كل عنصر مجلد يحمل اسم معرفه (أحرف لاتينية صغيرة وأرقام وشرطات):

| النوع | المجلد | الملفات بجانب `item.json` | التراخيص |
| --- | --- | --- | --- |
| سمة | `themes/<id>/` | `theme.json` | CC0-1.0، CC-BY-4.0 |
| نظام ألوان | `schemes/<id>/` | `scheme.json` | CC0-1.0، CC-BY-4.0 |
| خلفية | `wallpapers/<id>/` | `wallpaper.json`، وصورتها | CC0-1.0، CC-BY-4.0 |
| مهارة | `skills/<id>/` | `SKILL.md`، وأي ملفات تستخدمها، و`tests.json` اختياري | MIT، Apache-2.0 |
| تطبيق | `apps/<id>/` | `app.json`، و`logo.svg` اختياري | CC0-1.0 |
| بوت جاهز | `bots/<id>/` | `bot.json` | MIT، Apache-2.0، CC0-1.0، CC-BY-4.0 |
| فكرة روتين | `routines/<id>/` | `routine.json` | MIT، Apache-2.0، CC0-1.0، CC-BY-4.0 |
| مكون إضافي | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| مجموعة جاهزة | `sets/<id>/` | `set.json` | CC0-1.0، CC-BY-4.0 |

المستندات الخاصة بكل نوع (`theme.json` و`app.json` و`bot.json` وغيرها) موصوفة في [README](https://github.com/stackwares/casama-gallery#readme) الخاص بالكتالوج.

### صور الغلاف

يمكن أن تحمل المهارات والبوتات الجاهزة وأفكار الإجراءات الروتينية والمكونات الإضافية والمجموعات الجاهزة غلافًا مرسومًا اختياريًا، `cover.webp`، بجانب `item.json`. يجب أن يكون صورة WebP حقيقية، مربعة، طول ضلعها من 256 إلى 1024 px، وحجمها 80 KB على الأكثر. الغلاف للعرض فقط: يبقى خارج `files` و`sha256` و`size` الخاصة بالعنصر، لذا لا تؤدي إضافته أو تغييره أبدًا إلى تغيير بصمة العنصر أو الظهور كتحديث. وعند وجوده، يحصل سجل الفهرس على `cover` (مثل `"sets/founder-kit/cover.webp"`، نسبة إلى جذر الكتالوج)، ويسلّم الخادم التطبيق عنوان URL مطلقًا على عنوان الكتالوج نفسه. ويعرضه التطبيق على بطاقات المعرض وفي أدوات الاختيار.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| الحقل | الشكل | القاعدة |
| --- | --- | --- |
| `name` | string | من 1 إلى 60 حرفًا. |
| `author` | `{ name, url?, handle? }` | `name` حتى 80 حرفًا، و`url` بـ https. ويجمع `handle` (`[a-z0-9-]`، حتى 39) عناصر المؤلف في صفحة مؤلف واحدة؛ ودونه تُجمع العناصر حسب اسم مختصر مشتق من الاسم. |
| `license` | string | أحد تراخيص النوع المذكورة أعلاه. |
| `tags` | string[] | حتى 8، كل منها `[a-z0-9-]` حتى 24 حرفًا. |
| `category`، `icon` | string | فئة المهارة في الكتالوج (مطلوبة للمهارات) واسم أيقونة من Lucide. |
| `featured` | boolean | يُعرض كاختيار مميز. |
| `pick` | string | حتى 140 حرفًا: سبب اختياره. فقط مع `featured: true`. |
| `retired` | boolean | مخفي من القوائم؛ ويحتفظ به من أضافوه. |
| `replaced_by` | `{ type, id }` | للعنصر المتقاعد، ما يُستخدم بدلًا منه. يجب أن يكون موجودًا. |
| `version` | integer | يبدأ من 1. ارفعه عندما يتغير العنصر بطريقة ينبغي للناس التحديث إليها. |
| `added` | `YYYY-MM-DD` | **مطلوب.** يوم انضمامه إلى المعرض. |
| `updated` | `YYYY-MM-DD` | اختياري. الافتراضي أحدث تاريخ في سجل التغييرات، وإلا `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | الأحدث أولًا، بإصدارات تنازلية، والأعلى يساوي `version`. مطلوب بمجرد أن يتجاوز `version` القيمة 1. و`note` حتى 160 حرفًا. ويجعل `breaking: true` التطبيق يسأل قبل التحديث. |
| `examples` | string[] | من 1 إلى 3 طلبات حتى 160 حرفًا يمكن للناس تجربتها. للمهارات والتطبيقات والبوتات. |
| `access` | object | ما يمكن للعنصر الوصول إليه. للمهارات والتطبيقات والإجراءات الروتينية والبوتات والمكونات الإضافية. انظر أدناه. |
| `needs` | `{ apps?, skills? }` | ما يحتاج إليه الروتين أو البوت أولًا. انظر أدناه. |
| `inputs` | question[] | حتى 6 أسئلة تُطرح عند إضافة روتين أو بوت. انظر أدناه. |
| `remix_of` | `{ type, id }` | عنصر المعرض الذي بُني عليه. يجب أن يكون موجودًا. |
| `min_app`، `min_server` | `x.y.z` | أقدم إصدار للتطبيق أو الخادم يمكنه استخدامه. التطبيقات الأقدم تخفيه؛ والخوادم الأقدم تستبعده. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | يُعرض في صف المواسم بين هذين اليومين. يمكن أن يمتد عبر نهاية السنة (`12-01` إلى `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` و`writes`: حتى 8 عبارات بسيطة لا تتجاوز كل منها 40 حرفًا، مكتوبة للشخص الذي يضيف العنصر («files you share»، «creates and edits Word files»).
- `runs_code` و`computer`: هل يشغّل شيفرة ويحتاج إلى كمبيوتر البوت. المهارة التي تجلب سكربتات (ملفات `.py` و`.sh` و`.js` وما شابهها) تحصل دائمًا على الاثنين، وقول `false` خطأ.
- `credits`: `none` أو `low` أو `medium` أو `high`، تقدير تقريبي لتكلفة عملية التشغيل.

عندما يوسّع تحديث `access` (قراءة أو كتابة جديدة، أو شيفرة حيث لم توجد)، يعرض التطبيق الفرق ويسأل قبل التحديث.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` معرفات تطبيقات من المعرض أو معرفات تطبيقات مدمجة (`gmail` و`google_calendar` و`slack` و`github` وغيرها). و`skills` معرفات مهارات من المعرض. تثبيت العنصر يثبّت المهارات أيضًا، ويرشد الشخص خلال ربط كل تطبيق.

### inputs

أسئلة تُطرح عند إضافة روتين أو بوت. تملأ كل إجابة `{{key}}` في `instructions_md` للروتين أو في `persona` و`starters` للبوت.

| الحقل | القاعدة |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`، فريد. |
| `label` | من 1 إلى 60 حرفًا. |
| `type` | `text` أو `choice` أو `time` (`HH:MM`، بنظام 24 ساعة) أو `timezone` (`Europe/Berlin`، `UTC`). |
| `options` | مع `choice` فقط: من 2 إلى 8 خيارات لا يتجاوز كل منها 60 حرفًا. |
| `default` | مطلوب، من 1 إلى 120 حرفًا، ومناسب للنوع. يبدأ النموذج به، وتستخدمه الخوادم الأقدم من ميزة الأسئلة. |
| `help` | اختياري، حتى 120 حرفًا. |

يمكن لسؤال من النوع `time` باسم `time` أن يضبط أيضًا جدول الروتين:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

يحتاج كل عنصر نائب إلى سؤال، ويجب استخدام كل سؤال. لا يمكن أن تحتوي الإجابات على `{` أو `}`.

## اختبارات المهارات

يمكن أن يحتوي مجلد المهارة على `tests.json` بحالة اختبار من 1 إلى 5:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` حتى 500 حرف، و`expect`، وهو معيار تقييم بكلمات بسيطة، حتى 300. الملف جزء من المهارة مثل أي ملف آخر. في مستودع Casama، يشغّل `node scripts/gallery-skill-tests.mts` كل موجّه مع تحميل المهارة، ويجعل نموذجًا يقيّم الإجابة مقابل `expect` (يحتاج إلى `OPENROUTER_API_KEY`؛ ويختار `GALLERY_TEST_MODEL` و`GALLERY_JUDGE_MODEL` النموذجين). ويكتب `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

المهارة التي نجحت في إصدارها الحالي تحصل على `tested: { version, date }` في سجلها، ويعرضها التطبيق كـ **تمت المراجعة**.

## المجموعات الجاهزة

يجمع `sets/<id>/set.json` عناصر يضيفها الناس معًا غالبًا:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` حتى 200 حرف، و`icon` اسم من Lucide، ومن 2 إلى 12 عنصرًا من النوع `app` أو `skill` أو `routine` أو `bot` أو `theme` أو `scheme` أو `wallpaper` أو `plugin`. يجب أن يكون كل منها في المعرض وغير مسحوب منه. ووسوم المجموعة `tags` (في `item.json`) هي أيضًا كلمات المطابقة الخاصة بها في الإعداد الأولي: تُقترح المجموعة التي تشترك وسومها في كلمات مع ما يقول الشخص إنه يريد فعله. أعطِ المجموعة ثلاثة وسوم على الأقل.

## القوائم

يحتوي `lists/<id>.json` على محتوى يقرؤه Casama بدلًا من نسخته المدمجة (D-372). وهو ليس عنصرًا: لا مجلد ولا `item.json`، بل مجرد `name` و`version` وتاريخ `updated` وحقول القائمة. القائمة التي يتعذر قراءتها، أو الحقل المحذوف، يرجع إلى النسخة المدمجة، ولا تظهر نصوص المعرض في التطبيق إلا بالإنجليزية.

| الملف | المحتوى |
| --- | --- |
| `search-words.json` | `words`: كلمات إضافية يطابقها البحث في المعرض أيضًا، `{ "email": ["mail", "inbox"] }`، حتى 12 لكل مفتاح. يقرؤه التطبيق و`gallery.search` الخاصة بالبوتات وخادم MCP. |
| `welcome.json` | `focus`: خيارات محادثة الترحيب حسب معرف ثابت (`email_calendar`، `work_projects`، `coding`، `research`، `sales`، `errands`، `health`، `other`)، لكل منها `label` و`intro` و`first_task` (`label`، `placeholder`، `prefix`)، وحتى 4 `starters` (معرفات بوتات) و4 `apps`. |
| `starters.json` | مقترحات البدء للشاشات الفارغة: `library` (حتى 9 من `id` و`label` و`prompt` و`icon` من Lucide و`hue`)، و`tasks` و`support` (حتى 6 من `id` و`text`). |
| `app-curation.json` | حقول العرض للتطبيقات المدمجة فقط: `apps` (`id`، و`name` و`description` و`color` و`featured` الاختيارية)، و`order`، و`starter_apps` (حتى 8 معرفات لمحادثة فارغة). تسجيل الدخول والنطاقات وعناوين الخوادم تبقى في الشيفرة. |

يكتبها المدقق في `lists.json` كسجلات `{ type: "list", id, name, version, updated, document }`. تقرأ الخوادم `lists.json` من المعرض الرئيسي فقط، ولا تقرؤه أبدًا من كتالوج مضاف.

البوتات الجاهزة الـ 26 المدمجة في Casama موجودة أيضًا في `bots/` بمعرفاتها الخاصة، ونسخة المعرض تتقدم على النسخة المدمجة.

## الحزم

تُدرج الحزمة مثل أي مكون إضافي: إدخال `plugins/<id>/plugin.json` مثبت على commit تمت مراجعته. عندما يحتوي المجلد عند ذلك الـ commit على `com.casama/pack.json`، يعرضها الخادم على رف **الحزم** مع محتوياتها (تُستخلص من المجلد وتُخزّن مؤقتًا حسب الـ commit)، وتظهر المجموعات الجاهزة على الرف نفسه. ويُحتسب تثبيت حزمة من الدليل ضمن استخدام إدخال المكون الإضافي ومكافآته. راجع [الحزم](/develop/packs) لمعرفة الصيغة.

## الملفات التي يكتبها المدقق

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| الملف | المحتوى |
| --- | --- |
| `index.json` | السمات وأنظمة الألوان والخلفيات والمهارات. |
| `apps.json`، `bots.json`، `routines.json`، `plugins.json`، `sets.json` | الأنواع الأخرى، ملف لكل منها. |
| `lists.json` | [القوائم](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | طلبات رسائل المتابعة والإعداد: `{ schema: 1, items: [{ id, version, text }] }` (راجع [الطلبات](#prompts)). |
| `prompts/versions.json` | إصدار كل طلب وبصمة sha256 لنصه؛ والنص الذي يتغير يحصل على الإصدار التالي. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` لكل الملفات أعلاه. و`created` هو أحدث تاريخ `updated` في الكتالوج. |
| `manifest.sig` | يُكتب في CI بواسطة `node sign.mjs`، ولا يُضاف إلى المستودع أبدًا. |

لا يحتوي `index.json` إلا على الأنواع الأربعة الأصلية، لأن التطبيقات والخوادم الأقدم من الأنواع الأخرى لا تستطيع قراءتها؛ وكل نوع جديد يحصل على ملفه الخاص. كل ملف قائمة بالشكل `{ "schema": 1, "items": [...] }`، وكل سجل يبدو هكذا:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

لا تظهر الحقول إلا عندما تكون للعنصر: `category`، `icon`، `description`، `requires` (ما يحتاج إليه النمط من التطبيق)، `changelog`، `pick`، `examples`، `access`، `needs`، `inputs`، `remix_of`، `replaced_by`، `min_app`، `min_server`، `season` و`tested`. و`document` هو ما تحتاج إليه البطاقة أو التثبيت دون طلب آخر؛ وفي الروتين أو البوت الذي له أسئلة تكون القيم الافتراضية مملوءة فيه، ويحتفظ `template` بالحقول مع عناصرها النائبة. وتغطي `sha256` كل ملف في المجلد (المسار المرتب، والطول، والبايتات)، وتتحقق منها عمليات التثبيت.

## وكلاء البرمجة

`coding-agents.json` هي قائمة [وكلاء البرمجة](/guide/coding-agents) التي يمكن للبوتات استخدامها. يكتبها Casama؛ وتُرفض طلبات السحب من الخارج، ويتحقق منها المدقق لكنه لا يعيد كتابتها أبدًا. لا يقرؤها الخادم إلا من المعرض الرئيسي، وفقط عندما يغطيها البيان الموقّع، وإلا يستخدم قائمته المدمجة. والإدخال الذي لا يستطيع الخادم قراءته، أو الذي له `min_server` أحدث منه، يُتخطى ويُحتفظ بالإدخال المدمج الذي له المعرف نفسه.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- لـ `command` قالب واحد لكل مكان في `where` (`my_computer`، `bot_computer`). العناصر النائبة الوحيدة هي `{task}` و`{folder}` و`{result_file}`، ككلمات كاملة؛ ويضع الخادم قيمها بين علامات اقتباس. يبدأ كل أمر في القالب بـ `bin`؛ ويُسمح بعلامات الاقتباس و`;` و`&&` و`||` و`|` وإعادة التوجيه مثل `2>&1`، بينما لا يُسمح بـ `$` وعلامات backtick والعناصر النائبة الأخرى.
- `result`: `json_result`، أو `marker` (مع `{result_file}`)، أو `json_field:<name>`، أو `stream_json`، أو `tail`.
- اختياري: `browser` (`claude` أو `codex`، مجموعة خيارات أدوات المتصفح)، `commits_for_agent`، `needs_folder`، `install`، `key_name`، `hint`، `exit_messages`، `min_server`.
- الوكلاء غير Claude Code وCodex وCursor وPi وT3 Code يحتاجون إلى سماح واحد على كل كمبيوتر.

## الطلبات

يحتوي `prompts/<id>.md` على النص الذي تتبعه البوتات في رسائل المتابعة ومقابلة الإعداد (D-374). يقرأ الخادم `prompts.json` من كتالوجه الرئيسي كل 15 دقيقة، ولا يقرؤه أبدًا من مصدر إضافي، ويستخدم النسخة المدمجة لأي طلب مفقود أو يفشل في فحصه، لذا يغيّر طلب السحب الذي تمت مراجعته ما يفعله كل بوت دون نشر.

| المعرف | الاستخدام |
| --- | --- |
| `checkin.brief` | الموجز الصباحي. |
| `checkin.scan` | فحوص رسائل المتابعة. |
| `checkin.setup_scan` | يُضاف إلى أول فحص بعد الإعداد. |
| `checkin.reason.connection`، `checkin.reason.event` | يُضاف إلى فحص بدأه ربط تطبيق أو تغيير في تطبيق. |
| `setup.guide` | مقابلة الإعداد. |

الأجزاء التي تتحقق منها الشيفرة ليست في هذه الملفات ولا يمكن أن تكون: السطر الافتتاحي للموجز («Write my morning brief for today.»)، وسطر الفحص («Check-in scan.»)، وردّا «Quiet day» و`NOTHING_NEW`، وعبارة «You're all set.» في ملخص الإعداد. يضيفها الخادم حول النص، ويرفض المدقق أي ملف يحتوي عليها. طول النصوص من 20 إلى 8000 حرف.

يعطي `node check.mjs` الموجّه الذي تغيّر إصداره التالي؛ ويفشل `--check` عندما يكون `prompts.json` أو `versions.json` قديمًا. طلب السحب الذي يغيّر موجّهًا يشغّل تقييمات الموجّهات مقابل نموذج حي (`packages/evals/src/prompts.ts`، والمهمة `prompts` في `.github/workflows/evals.yml`): يظل الموجز الهادئ يبدأ بـ «Quiet day»، ويظل الفحص الفارغ يرد بـ `NOTHING_NEW`، وتظل مقابلة الإعداد تبدأ ببطاقة. وتعمل كل ليلة أيضًا. يدويًا:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## التوقيع

يتحقق خادم Casama من `manifest.sig`، وهو توقيع Ed25519 بترميز base64 على البايتات الدقيقة لـ `manifest.json`، بالمفتاح العام للكتالوج، ثم يتحقق من كل ملف JSON يقرؤه مقابل البصمات في البيان. لتوقيع كتالوجك الخاص:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` هو PEM بصيغة PKCS8 أو بذرة خام من 32 بايت بترميز base64؛ والمفتاح العام هو 32 بايت خام بترميز base64. احتفظ بالمفتاح الخاص في أسرار CI، ولا تضعه أبدًا في المستودع.

## ذو صلة

- [صيغة قالب البوت](/develop/bot-templates)
- [المكونات الإضافية](/develop/plugins)
- [البناء مع وكلاء الذكاء الاصطناعي](/develop/agents): تضيف مهارة `casama-gallery` العناصر نيابةً عنك
