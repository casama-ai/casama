# الحزم

الحزمة [مكون إضافي](./plugins.md) يجلب أكثر من مهارات البوت وأدواته: بوتات كاملة، وإجراءات روتينية، وتطبيقات للربط، ومهارات لمساحة العمل، وأنماط، كلها تُجهَّز بتثبيت واحد. ولا تزال مجلدًا واحدًا بصيغة Agent Plugins 1.0 على GitHub. الأجزاء الإضافية موجودة في مجلد `com.casama/` تتجاهله التطبيقات الأخرى التي تقرأ الصيغة، لذا تظل الحزمة تعمل كمكون إضافي عادي في أماكن أخرى.

يجد الناس الحزم على رف **الحزم** في المعرض، أو يلصقون رابط GitHub ضمن **المعرض ← إضافة حزمة من رابط**. قبل تثبيت أي شيء يرون كل بوت ومهارة وروتين وتطبيق ونمط، ويمكنهم إلغاء تحديد ما لا يريدونه، والإجابة عن أسئلة الحزمة، ورؤية ما يمكنها الوصول إليه. ويثبّت Casama بالضبط الـ commit الذي عاينوه.

ابدأ من المثال، [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack)، أو أنشئ هيكلًا لحزمة:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## المجلد

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| الحقل | ما يفعله |
|---|---|
| `format`، `version` | دائمًا `"casama.pack"` و`1`. الإصدار الأحدث ترفضه الخوادم الأقدم بدلًا من أن تسيء قراءته |
| `title` | الاسم الذي يراه الناس، حتى 64 حرفًا. دونه، يُستخدم `name` الخاص بالمكون الإضافي بصيغة مقروءة (`stand-up-kit` ← «Stand up kit»). ويظل `name` الخاص بالمكون الإضافي هوية الحزمة في التحديثات |
| `icon` | اسم أيقونة من Lucide للرف |
| `summary` | سطر واحد، حتى 160 حرفًا |
| `inputs` | حتى 6 أسئلة تُطرح عند التثبيت، بصيغة المعرض (`text`، `number`، `time`، `choice`...). يُملأ `{{key}}` في الشخصيات ومقترحات البدء وتعليمات الإجراءات الروتينية وجداولها بالإجابة؛ وتعطي إجابة `time` أيضًا `{{key.hour}}` و`{{key.minute}}` |
| `needs.apps` | التطبيقات المدمجة أو تطبيقات المعرض التي تعمل الحزمة معها بأفضل شكل؛ ويُطلب من الناس ربطها بعد التثبيت |
| `includes` | حتى 12 عنصرًا من المعرض تُثبَّت معها (`skill`، `app`، `routine`، `bot`، `theme`، `scheme`، `wallpaper`، `plugin`)، أو مكون إضافي آخر عبر `url` و`commit` |
| `workspace_skills` | مهارات من `skills/` تذهب إلى مساحة العمل كلها بدلًا من بوت. والمهارة التي لا يسمّيها أي بوت تذهب إلى مساحة العمل أيضًا |
| `examples` | حتى 3 أشياء يمكن طلبها، تُعرض على الرف |

العنصر النائب الذي لا يقابله سؤال يؤدي إلى رفض الحزمة؛ والسؤال الذي لا يستخدمه شيء يعطي تحذيرًا. ملفات البطاقات (`com.casama/cards/`) لا تُملأ عند التثبيت: تُملأ روابط `{{result…}}` فيها من نتيجة الأداة في كل مرة تعمل ([بطاقات لأدواتك](./plugins.md#cards-for-your-tools)).

### البوتات

`com.casama/bots/<id>.json` هو صيغة البوت في المعرض إضافة إلى ما يحصل عليه البوت من الحزمة:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- تسمّي `skills` مجلدات ضمن `skills/`، وتسمّي `routines` ملفات ضمن `com.casama/routines/`، وتسمّي `tools` خوادم في `mcp.json`. البوتات التي تسمّي أدوات تحصل على خوادم المكون الإضافي؛ وعندما لا يسمّي أي بوت أيًا منها، تحصل عليها كل بوتات الحزمة.
- قيمة `autonomy` هي `ask_always` أو `ask_risky`. لا يبدأ بوت الحزمة أبدًا مستقلًا بالكامل: تُخفَّض `autonomous` إلى `ask_risky` مع تحذير.
- لا تفعل `rules` سوى تضييق ما يجوز للبوت فعله: `ask` (يسأل أولًا) أو `hand_off` (يتولاه شخص)، وتُطابق حسب `tool` أو `group` أو `category` (`send`، `pay`، `delete`، `publish`، `share`، `sign_in`). وتُتخطى القواعد التي تسمح. حتى 20.
- `knowledge` حتى 5 مصادر يقرؤها البوت: `website` (عنوان `https`، و`max_pages` حتى 200، و20 افتراضيًا) أو `github` (مستودع على `github.com`). تُزامن يوميًا، وهذا يكلّف قليلًا، لذا تحسب المعاينة الصفحات.

### الإجراءات الروتينية

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

يعمل الروتين على البوت الذي يدرجه، وإلا فعلى البوت الذي يختاره الشخص، وإلا فعلى أول بوت في الحزمة. والإجراءات الروتينية من حزمة لم يراجعها Casama تبدأ معطلة.

### التطبيقات والأنماط

`com.casama/apps/<id>/app.json` هو صيغة التطبيق في المعرض إضافة إلى `name`. ينضم تطبيق الحزمة إلى قائمة تطبيقات مساحة العمل تلك باسم `<pack>.<id>`. ولا يمكن للتطبيق استخدام اسم تطبيق مدمج أو تطبيق من المعرض يتواصل مع مضيف مختلف.

الأنماط هي ملفات السمات وأنظمة الألوان والخلفيات في المعرض إضافة إلى `name`. تُعرض على الجهاز بعد التثبيت؛ ولا تغيّر نمط أي شخص من تلقاء نفسها أبدًا.

## ما يمكنها الوصول إليه

تستخلص المعاينة و`plugin-check` ما يلي من الملفات، لا من كلام المؤلف:

- هل تشغّل شيفرة، وعلى كم من أجهزة كمبيوتر البوتات؛
- كل مضيف تتواصل معه خوادمها وتطبيقاتها ومصادر معرفتها؛
- الأسرار والإعدادات التي تطلبها؛
- عدد عمليات التشغيل المجدولة أسبوعيًا التي تُجريها إجراءاتها الروتينية، بالإجابات الافتراضية؛
- عدد مصادر المعرفة والصفحات التي تقرؤها بوتاتها.

التحديث الذي يصل إلى أبعد (مضيفات أو أسرار أو خوادم جديدة) يسأل مرة أخرى قبل التثبيت.

## التثبيت والتحديث والإزالة

- **التثبيت** ينشئ بوتات ومهارات وإجراءات روتينية وحسابات مرتبطة عادية. تخضع البوتات للحدود وسياسة النماذج نفسها التي يخضع لها بوت تنشئه بنفسك. تحتاج مهارات مساحة العمل إلى مشرف؛ ولغيره تُتخطى مع ملاحظة. وتنطبق قواعد المعرض في مساحة العمل (**الإعدادات ← المعرض**): حزمة الدليل حسب إدخال المكون الإضافي (`plugin/<id>`)، والرابط حسب مستودعه (`repo/<owner>:<repo>`)، والملف أو رابط المشاركة حسب اسمه (`pack/<name>`). وعندما تلزم موافقة مشرف، ينتظره الطلب كله.
- **التحديث** يعرض الفروقات لكل بوت ومهارة وروتين وتطبيق ونمط وخادم. ما عدّلته يبقى لك ما لم تختر نسخة الحزمة؛ وما أسقطه الإصدار الأحدث يبقى لديك.
- **الإزالة** تأخذ أدوات الحزمة والعناصر التي لم تغيّرها. وتبقى البوتات ما لم تطلب إزالتها، وكذلك أي شيء عدّلته.

## المشاركة كحزمة

يمكن لأي شخص تحويل البوتات إلى حزمة: **المشاركة كحزمة** في التطبيق، أو `casama packs export`، أو `POST /v1/orgs/{id}/packs/export`. تكتب شخصيات البوتات، ومهاراتها (مع ملفاتها)، وإجراءاتها الروتينية المجدولة، والتطبيقات التي تستخدمها (بالاسم، وليس تسجيلات دخولها أبدًا)، ومكوناتها الإضافية (بالرابط والـ commit)، واختياريًا نمط هذا الجهاز. لا تدخل فيها أبدًا الذاكرة والمحادثات والملفات والأسرار. وقبل المشاركة، يُفحص كل ملف بحثًا عن أشياء تبدو كمفاتيح وعن قيم الأسرار الخاصة بمساحة العمل.

يعمل رابط المشاركة (`POST /v1/orgs/{id}/packs/share`) لمدة 30 يومًا لأي شخص مسجّل الدخول، ويمكن إنهاؤه مبكرًا أو الإبلاغ عنه.

## فحصها

```sh
npx @casama/plugin-check my-kit --strict
```

يطبع بوتات الحزمة ومهاراتها وإجراءاتها الروتينية وتطبيقاتها وأنماطها وقواعدها وأسئلتها ونطاق وصولها، ويفشل عند أي شيء يرفضه Casama. ويشغّل سير عمل GitHub الناتج عن `casama init` الفحص نفسه عند كل push.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | ما تجلبه الحزمة: أعطِ `url` (و`commit`)، أو `gallery_id`، أو `share_token`، أو `files` |
| `POST /v1/packs` | التثبيت: المصدر نفسه إضافة إلى `skip` و`inputs` و`secrets` و`settings` و`bot_id` و`routines_on`. 201 تم التثبيت، و202 بانتظار مشرف |
| `GET /v1/packs?org_id=` | الحزم المثبتة، مع كل عنصر وهل عدّلته |
| `GET`/`POST /v1/packs/{id}/update` | الإصدار الأحدث كفروقات؛ طبّقه بـ `commit` و`take_theirs` و`confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | الإزالة |
| `POST /v1/orgs/{id}/packs/export`، `.../share` | المشاركة كحزمة |
| `GET`/`DELETE /v1/pack-shares/{token}` | معاينة رابط مشاركة؛ وإنهاؤه |
| `GET /v1/gallery/packs` | رف الحزم |

وأيضًا: `casama packs preview|install|list|update|remove|export` في [CLI](./cli.md)، و`client.packs` في [عميل TypeScript](./typescript.md)، و`client.packs` في [Dart SDK](./sdk.md)، و`list_packs` و`preview_pack` و`install_pack` عبر MCP.

## الحدود

5 بوتات، و30 مهارة، و20 روتينًا، و12 تطبيقًا، و12 نمطًا، و12 عنصرًا مضمّنًا، و6 أسئلة، و20 قاعدة، و5 مصادر معرفة لكل بوت؛ وتنطبق حدود المكونات الإضافية (400 ملف، و10 MB) على المجلد كله.
