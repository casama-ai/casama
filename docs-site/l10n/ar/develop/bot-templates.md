# صيغة قالب البوت

قالب البوت ملف JSON واحد يصف بوتًا يمكن للناس استيراده: تعليماته ومهاراته وإجراءاته الروتينية والخدمات التي يعمل معها. ولا يحمل أبدًا مفاتيح أو أسرارًا أو محادثات، لذا من الآمن مشاركته علنًا. تستخدم الملفات الامتداد `.casama-bot.json`، وتسمى الصيغة `casama.bot`، الإصدار 1.

## مصادر القوالب

- **التصدير من التطبيق.** في إعدادات البوت، يحفظ **المشاركة كقالب** الملف أو ينسخ رابط مشاركة. وتختار ما إذا كنت تريد تضمين ذاكرة البوت.
- **التصدير من الـ API.** يُرجع `GET /v1/bots/{id}/export` القالب لأي بوت يمكنك رؤيته. أضف `?memories=true` لتضمين عناصر الذاكرة؛ ولا يسري ذلك إلا لمن يديرون البوت.
- **كتابته يدويًا.** إنه JSON عادي؛ والمثال الكامل أدناه بداية جيدة.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## مثال كامل

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## الحقول

| الحقل | النوع | مطلوب | القواعد |
| --- | --- | --- | --- |
| `format` | string | نعم | دائمًا `"casama.bot"` |
| `version` | integer | نعم | دائمًا `1` |
| `name` | string | نعم | من 1 إلى 80 حرفًا |
| `description` | string | لا | حتى 300 حرف. ملخص في سطر واحد لمن يتصفحون القوالب. |
| `persona_md` | string | نعم | تعليمات البوت، بصيغة Markdown. حتى 20,000 حرف (يمكن أن تكون فارغة). |
| `autonomy` | string | نعم | `ask_always` أو `ask_risky` أو `autonomous` |
| `avatar` | string أو null | لا | تميمة مدمجة، `mascot:<name>`، أو `null` |
| `skills` | array | لا | حتى 30. راجع [المهارات](#skills). |
| `routines` | array | لا | حتى 20. راجع [الإجراءات الروتينية](#routines). |
| `connections` | array | لا | حتى 30. راجع [الحسابات المرتبطة](#connections). |
| `memories` | array | لا | حتى 200. راجع [الذاكرة](#memories). |

يمكن حذف القوائم الاختيارية؛ والقائمة الغائبة تعني عدم وجود عناصر.

### `autonomy`

مقدار ما يمكن للبوت فعله دون أن يسأل. راجع [الاستقلالية والموافقات](/guide/autonomy).

| القيمة | المعنى |
| --- | --- |
| `ask_always` | يسأل قبل أي إجراء له آثار جانبية |
| `ask_risky` | الافتراضي. يسأل قبل الإجراءات عالية الخطورة، وعمليات البحث المدفوعة عن البيانات، والمدفوعات، وقبل إجراء متوسط الخطورة يرسل بيانات إلى الخارج بعد قراءة محتوى خارجي |
| `autonomous` | لا يسأل إلا قبل الإجراءات عالية الخطورة على أجهزة الكمبيوتر الشخصية |

### `avatar`

إحدى التمائم المدمجة: `mascot:cool` أو `mascot:focused` أو `mascot:giggly` أو `mascot:lovey` أو `mascot:shy` أو `mascot:sleepy` أو `mascot:starry` أو `mascot:thinker` أو `mascot:winky` أو `mascot:wow`. أي قيمة لا تبدأ بـ `mascot:` تُحذف عند الاستيراد، والصور المرفوعة لا تُصدَّر أبدًا.

### المهارات

مهارات البوت الخاصة، بصيغة [Agent Skills](https://agentskills.io) المفتوحة. راجع [المهارات](/guide/skills).

| الحقل | النوع | مطلوب | القواعد |
| --- | --- | --- | --- |
| `name` | string | نعم | أحرف لاتينية صغيرة وأرقام و`-` و`_`، تبدأ بحرف أو رقم؛ حتى 63 حرفًا |
| `description` | string | نعم | من 1 إلى 300 حرف. يقرؤه البوت عند اختيار مهارة، لذا اذكر متى تُستخدم. |
| `body_md` | string | نعم | تعليمات المهارة، حتى 50,000 حرف |
| `files` | array | لا | الملفات التي تستخدمها المهارة، حتى 60 ملفًا |

كل ملف:

| الحقل | النوع | مطلوب | القواعد |
| --- | --- | --- | --- |
| `path` | string | نعم | مسار نسبي من أحرف وأرقام و`.` و`_` و`-` و`/`، دون `..` |
| `content_base64` | string | نعم | بيانات الملف بترميز base64. حتى 1 MB لكل ملف بعد فك الترميز. |
| `executable` | boolean | لا | الإبقاء على صلاحية التنفيذ (الافتراضي `false`) |

يمكن أن يصل مجموع ملفات المهارة إلى 5 MB. ولا تعمل السكربتات الموجودة في المهارة إلا على كمبيوتر البوت المعزول الخاص به، ولا تعمل أبدًا على خادم Casama.

### الإجراءات الروتينية

جداول متكررة. راجع [الإجراءات الروتينية](/guide/routines).

| الحقل | النوع | مطلوب | القواعد |
| --- | --- | --- | --- |
| `name` | string | نعم | من 1 إلى 120 حرفًا |
| `instructions_md` | string | نعم | ما يجب فعله في كل مرة، من 1 إلى 20,000 حرف |
| `schedule_cron` | string | نعم | تعبير cron قياسي من 5 حقول، مثل `0 9 * * 1` (أيام الاثنين في الساعة 9:00) |

لا توجد منطقة زمنية في الملف: تعمل الإجراءات الروتينية بالمنطقة الزمنية للشخص الذي يستوردها. ولا تنتقل النهاية (`ends_at` أو `max_runs`) أيضًا، لذا تتكرر الإجراءات الروتينية المستوردة إلى أن يضبط أحد نهاية لها.

يتضمن التصدير كل روتين له جدول cron، حتى الموقوف منها، باستثناء رسائل المتابعة، التي تنتمي إلى إعدادات رسائل المتابعة الخاصة بالبوت. وتبدأ الإجراءات الروتينية المستوردة مفعّلة.

### الحسابات المرتبطة

الخدمات التي يعمل معها البوت، ليعرف من يستورده ما الذي يجب ربطه. الأسماء فقط: لا تنتقل أبدًا بيانات تسجيل دخول أو رموز مميزة أو عناوين.

| الحقل | النوع | القواعد |
| --- | --- | --- |
| `kind` | string | نوع الحساب المرتبط، مثل `mcp` أو `openapi` أو `composio` أو `a2a`. حتى 40 حرفًا. |
| `name` | string | اسم الحساب المرتبط في مساحة العمل المصدِّرة. حتى 120 حرفًا. |

### الذاكرة

موجودة فقط عندما يختار الشخص المصدِّر تضمينها.

| الحقل | النوع | القواعد |
| --- | --- | --- |
| `kind` | string | `fact` أو `episode` أو `summary` أو `preference` |
| `content` | string | من 1 إلى 8,000 حرف |

يتضمن التصدير حتى 200 عنصر في الذاكرة، المثبتة والأهم أولًا.

## ما لا يكون في القالب أبدًا

لا يكتب Casama هذه العناصر في القالب أبدًا، ولا يقرؤها الاستيراد:

- مفاتيح النماذج، أو الأسرار، أو رموز OAuth، أو أي بيانات تسجيل دخول أخرى
- اختيار النموذج (يختار الشخص المستورد مفتاحًا ونموذجًا)
- المحادثات وسجلها
- الملفات من كمبيوتر البوت
- صور الملف الشخصي المرفوعة
- المهارات التي تشاركها مساحة العمل كلها، والمهارات المعطلة، والإجراءات الروتينية التي ليست على جدول متكرر (webhook، ومرة واحدة، ومشغّلات أخرى)

## استيراد قالب

في التطبيق، افتح **البوتات ← استيراد بوت** واختر الملف، أو افتح رابط مشاركة (`https://<your app>/import/<token>`). يعرض Casama معاينة للتعليمات والمهارات والإجراءات الروتينية والحسابات المرتبطة وعدد عناصر الذاكرة، وتختار أنت مفتاح نموذج ونموذجًا، وهل تريد جلب الإجراءات الروتينية والذاكرة.

من واجهة API، `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| الحقل | مطلوب | المعنى |
| --- | --- | --- |
| `org_id` | نعم | مساحة العمل التي يُنشأ فيها البوت |
| `template` | نعم | محتوى ملف القالب |
| `credential_id` | نعم | مفتاح نموذج من مساحة العمل تلك |
| `model` | نعم | معرف النموذج الذي يستخدمه البوت مع ذلك المفتاح |

على Casama Cloud، وعلى أي خادم تكون فيه الفوترة ومزود النماذج الخاص بـ Casama مفعّلين، يستخدم البوت الجديد النموذج السحابي للخادم ورصيده بدلًا من ذلك: يظل `credential_id` و`model` مطلوبين لكنهما يُستبدلان. | `include_routines` | لا | إنشاء الإجراءات الروتينية (الافتراضي `true`) | | `include_memories` | لا | إضافة عناصر الذاكرة (الافتراضي `true`) |

يرد بـ `201 Created`:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

ما يفعله الاستيراد:

- **يتحقق أولًا.** يجب أن يطابق الملف المخطط أعلاه (يسرد `validation_failed` ما هو خاطئ)، وتُفحص ملفات كل مهارة مقابل الحدود، ويُتحقق من جدول cron لكل روتين. أي مشكلة توقف الاستيراد دون إنشاء أي شيء (`skill_too_large` أو `skill_bad_path` أو `invalid_cron`).
- **ينشئ بوتًا جديدًا** تملكه أنت، باسم القالب وتعليماته واستقلاليته وتميمته، وبالمفتاح والنموذج اللذين اخترتهما. ويُحتسب ضمن حد البوتات في خطتك عندما تكون الفوترة مفعّلة.
- **يضيف المهارات** مع ملفاتها وصلاحيات التنفيذ.
- **يضيف الإجراءات الروتينية** (إذا كان `include_routines`) بالمنطقة الزمنية في ملفك الشخصي، أو UTC إذا لم تضبط واحدة.
- **يضيف عناصر الذاكرة** (إذا كان `include_memories`).
- **لا يربط أي شيء.** يسرد `connections_to_add` الخدمات التي عليك ربطها بنفسك؛ راجع [الحسابات المرتبطة](/guide/connections).

الاستيراد ينشئ دائمًا بوتًا جديدًا؛ ولا يغيّر بوتًا موجودًا أبدًا. الأخطاء الشائعة: `forbidden` (لا يمكنك إنشاء بوتات في مساحة العمل تلك)، و`credential_not_found` (المفتاح ليس في مساحة العمل تلك)، وحد البوتات في الخطة.

## تحويل وكيل من OpenClaw أو Hermes Agent

يقرأ `POST /v1/agent-imports` مجلد OpenClaw أو Hermes Agent ويُرجع قالب `casama.bot` لتراجعه. لا يُنشأ أي شيء بعد. أرسل المجلد كملف ZIP أو كقائمة ملفات، حتى 50 MB و3,000 ملف:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| حقل الاستجابة | المعنى |
| --- | --- |
| `id` | الاستيراد، لنسخ الملفات المتبقية لاحقًا |
| `kind` | `openclaw` أو `hermes` |
| `template` | قالب `casama.bot`، جاهز لـ `POST /v1/bots/import` |
| `sources` | مصدر كل مهارة وروتين وعنصر في الذاكرة، بترتيب القالب نفسه |
| `leftovers` | الملفات التي لم تُطابَق مع أي شيء، مع حجمها |
| `skipped` | الملفات التي لم تُقرأ أبدًا (المفاتيح، والإعدادات، والجلسات، والسجلات)، مع السبب |
| `notes` | ما حُذف أو قُصّ، مثل المهام الموقوفة أو شخصية تتجاوز 20,000 حرف |

احذف من `template` ما لا تريده، ثم أرسله إلى `POST /v1/bots/import` كما سبق. لنسخ الملفات المتبقية إلى `~/imported/openclaw/` أو `~/imported/hermes/` على كمبيوتر البوت الجديد، استدعِ `POST /v1/agent-imports/{id}/files` مع `{"bot_id": "..."}` (لمن يديرون البوت). ويرد بـ `409` ما دام البوت بلا كمبيوتر بعد. تُحفظ الملفات المرفوعة لمدة يوم. راجع [استيراد وكيل](/guide/sharing#import-an-agent) لمعرفة ما يقابله كل نوع.

## تحويل إعداد ملصوق من Grok Bot أو Muse أو Dots أو Duet أو Hark أو Instinct

يُرجع `GET /v1/bot-imports/paste/prompt?source=grok_bot` القيمة `{prompt, version}`: الطلب الذي يُرسل إلى البوت القديم ليصف إعداده بنفسه. قيمة `source` هي `grok_bot` أو `muse` أو `dots` أو `duet` أو `hark` أو `instinct` أو `other`. أرسل رد البوت إلى `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

يرد بالحقول نفسها التي يرد بها استيراد الوكيل، مع ضبط `kind` على المصدر، ودون `leftovers` ودون ملفات `skipped`. لا يُحفظ أي شيء، و`id` مجرد عنصر نائب. يُقرأ النص حتى 100,000 حرف دون استدعاء أي نموذج. تُزال أولًا الأسطر التي تبدو كمفاتيح، والنص الذي لا يتبع الصيغة يصبح `persona_md` للقالب. ويرد بـ `400 import_empty` عندما لا يوجد ما يُستورد. راجع [لصق إعداد بوت](/guide/sharing#paste-a-bot-s-setup) لمعرفة الصيغة.

## روابط المشاركة

يحفظ `POST /v1/bots/{id}/share` (لمن يديرون البوت) لقطة من القالب ويُرجع رابطًا:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

قيمة `expires_in_days` من 1 إلى 365 (الافتراضي 30)، أو `null` لرابط لا تنتهي صلاحيته. يستطيع أي شخص مسجّل الدخول إلى خادم Casama نفسه، في أي مساحة عمل، فتح الرابط لمعاينة اللقطة واستيرادها؛ ويُرجعها `GET /v1/bot-shares/{token}`. لا تتغير اللقطة عندما تعدّل البوت لاحقًا: شارك مرة أخرى للحصول على لقطة جديدة.

## الحدود

| العنصر | الحد |
| --- | --- |
| الاسم | 80 حرفًا |
| الوصف | 300 حرف |
| التعليمات (`persona_md`) | 20,000 حرف |
| المهارات | 30 لكل قالب |
| نص المهارة | 50,000 حرف |
| الملفات لكل مهارة | 60 |
| حجم الملف | 1 MB لكل ملف، و5 MB لكل مهارة |
| الإجراءات الروتينية | 20 لكل قالب |
| الحسابات المرتبطة | 30 لكل قالب |
| الذاكرة | 200 لكل قالب، و8,000 حرف لكل عنصر |
| انتهاء صلاحية رابط المشاركة | من 1 إلى 365 يومًا، أو أبدًا |

## ذو صلة

- [البوتات](/guide/bots)
- [المهارات](/guide/skills)
- [الإجراءات الروتينية](/guide/routines)
- [المشاركة](/guide/sharing)
- [الإجراءات الروتينية والمهارات كملفات](/develop/workspace-files): الإجراءات الروتينية والمهارات في مساحة عمل كملفات Markdown
