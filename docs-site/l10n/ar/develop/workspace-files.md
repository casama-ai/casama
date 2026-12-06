# الإجراءات الروتينية والمهارات كملفات

يمكن أن يكون كل روتين ومهارة في مساحة العمل ملف Markdown. صدّرها إلى مجلد، وعدّلها في أي محرر، وراجع التغييرات في طلبات السحب، ثم استوردها مرة أخرى. أو اربط مستودع GitHub ودع Casama يبقي الجانبين متزامنين.

التصدير والاستيراد ومزامنة Git لمالكي مساحة العمل ومسؤوليها، لأن الملفات تغطي كل بوت في مساحة العمل.

## تخطيط المجلد

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

تُسمّى مجلدات البوتات باسم البوت (بأحرف صغيرة، مع شرطات). والمجلد `workspace/` محجوز للمهارات التي تشاركها مساحة العمل كلها.

### casama.json

الفهرس الذي يربط المجلدات بالبوتات:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

عند الاستيراد، يُطابَق المجلد مع بوت حسب `id` في `casama.json`. وإن لم يوجد تطابق هناك (أو لم يوجد `casama.json` أصلًا)، يطابق Casama اسم المجلد مع أسماء البوتات. إعادة تسمية بوت في التطبيق لا تقطع الربط، ما دام `casama.json` يحتفظ بمعرفه.

### ملفات الإجراءات الروتينية

`<bot>/routines/<name>.md`: بيانات تمهيدية بين سطرَي `---`، ثم التعليمات.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| الحقل | مطلوب | المعنى |
| --- | --- | --- |
| `id` | لا | معرف الروتين. يكتبه Casama عند التصدير؛ احذفه للروتين الجديد. |
| `name` | نعم | حتى 120 حرفًا |
| `schedule` | لمشغّلات `schedule` | تعبير cron من 5 حقول؛ و`null` للمشغّلات الأخرى |
| `run_at` | لمشغّلات `once` | وقت تشغيل الروتين لمرة واحدة، مثل `2027-01-15T09:00:00.000Z`. راجع [الإجراءات الروتينية لمرة واحدة](#one-time-routines). |
| `timezone` | لا | منطقة زمنية من IANA، مثل `America/Chicago`. الافتراضي `UTC`. |
| `trigger` | لا | `schedule` (الافتراضي)، أو `once`، أو `webhook`، أو `github`، أو `calendar_event`، أو `message`، أو `device` |
| `calendar`، `message`، `device` | لتلك المشغّلات | إعدادات المشغّل. راجع [مشغّلات الأحداث](#event-triggers). |
| `enabled` | لا | `true` (الافتراضي) أو `false` |
| `notify` | لا | هل يُرسل إليك إشعار عند تشغيله: `true` (الافتراضي) أو `false` |
| `ends_at` | لا | وقت إيقاف الروتين لنفسه، أو `null` لعدم الإيقاف أبدًا. لا يُستخدم مع `once`. |
| `max_runs` | لا | عدد عمليات التشغيل المتبقية قبل أن يوقف نفسه (من 1 إلى 10,000)، أو `null` لعدم وجود حد. لا يُستخدم مع `once`. |

النص الذي يلي البيانات التمهيدية هو التعليمات: مطلوب، حتى 20,000 حرف.

#### الإجراءات الروتينية لمرة واحدة

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

يكتب التصدير عملية التشغيل المعلقة كقيمة `run_at`، و`null` بعد أن يعمل الروتين. عند الاستيراد، تنقل `run_at` موعد التشغيل؛ وغياب `run_at` (أو `null`) يُبقي عملية التشغيل المعلقة للروتين، فلا يلغيها تعديل التعليمات. ويتطلب تفعيل روتين لمرة واحدة قيمة `run_at` في المستقبل. وتغيير `trigger` بين `schedule` و`once` ينقل الروتين بين التكرار والتشغيل مرة واحدة، كما في التطبيق.

#### مشغّلات الأحداث

تحفظ إجراءات التقويم والرسائل والأجهزة الروتينية إعداداتها تحت مفتاح يحمل اسم المشغّل: `calendar` لـ `calendar_event`، و`message`، و`device`. يكتبها التصدير كسطر JSON واحد (وهو أيضًا YAML)؛ والحقول هي نفسها [حقول `calendar` و`message` و`device`](/develop/api) في واجهة API:

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

يدويًا، تعمل أيضًا خريطة بمسافات بادئة:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

يتحقق الاستيراد منها كما تفعل واجهة API: يحتاج روتين الرسائل إلى عامل تصفية واحد على الأقل، ويحتاج الوصول والمغادرة إلى `place`، وتحتاج إجراءات الإشعارات الروتينية إلى `app`، وتحتاج إجراءات الملفات الروتينية إلى `folder`، ويجب أن يكون `integration_id` لروتين التقويم تقويمًا مرتبطًا في مساحة العمل هذه (لذا يحتاج روتين التقويم من مساحة عمل أخرى إلى تغيير معرفه أولًا). لا تستطيع مزامنة Git إنشاء إجراءات الأجهزة الروتينية، لأنها تتبع هاتف شخص واحد أو كمبيوتره: استوردها من التطبيق أو من CLI.

#### عند انتهاء الروتين

يعمل `ends_at` و`max_runs` كما في **موعد الانتهاء** في التطبيق وفي `PATCH /v1/routines/{id}`:

- يكتب التصدير الاثنين لكل روتين عدا `once`، و`null` عندما لا توجد نهاية.
- عند الاستيراد، تزيل `null` النهاية، ويتركها غياب المفتاح كما هي (الملفات الأقدم من ميزة النهايات لا تحملها).
- تُحسب قيمة `max_runs` المتغيرة من وقت الاستيراد، لذا تعني `max_runs: 3` ثلاث عمليات تشغيل إضافية. أما القيمة غير المتغيرة فيستمر عدّها.
- لا يمكن تفعيل روتين (`enabled: true`) بعد تجاوز `ends_at` الخاص به أو بعد أن يعمل عدد مرات `max_runs`. يُبلَّغ عن الملف في `errors` ويبقى الروتين معطلًا إلى أن يؤخر الملف النهاية، أو يرفع عدد عمليات التشغيل، أو يزيلهما. يمكن للروتين الموقوف مؤقتًا أن يحتفظ بقيمة `ends_at` ماضية، لذا تُستورد صادرات الإجراءات الروتينية المنتهية كما هي.

::: warning مشغّلات Webhook وGitHub
لا يمكن لملف إنشاء روتين webhook أو GitHub، أو تحويل روتين إلى أحدهما، لأنهما يحتاجان إلى سر لا يعرضه إلا التطبيق. أنشئهما في التطبيق أو عبر الـ API (راجع [Webhooks](/develop/webhooks))؛ بعد ذلك، يمكن لملفاتهما تحديث الاسم والتعليمات والحقول الأخرى مثل أي روتين.
:::

::: tip تغيير المشغّل
يمكن لملف نقل روتين بين `schedule` و`once`. أما إجراءات التقويم والرسائل والأجهزة وwebhook وGitHub الروتينية فتحتفظ بنوع مشغّلها (يمكن أن تتغير إعداداتها)؛ ولتغيير النوع، أنشئ روتينًا جديدًا.
:::

### ملفات المهارات

`<bot>/skills/<name>/SKILL.md` لمهارة بوت واحد، أو `workspace/skills/<name>/SKILL.md` لمهارة تملكها كل البوتات في مساحة العمل. وهو ملف `SKILL.md` عادي بصيغة [Agent Skills](https://agentskills.io)، إضافة إلى `id` و`enabled` الخاصين بـ Casama:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| الحقل | مطلوب | المعنى |
| --- | --- | --- |
| `name` | نعم | أحرف لاتينية صغيرة وأرقام و`-` و`_`، حتى 63 حرفًا. يجب أن يطابق اسم المجلد. |
| `description` | نعم | متى تُستخدم المهارة. يحتفظ Casama بأول 300 حرف. |
| `id` | لا | يُكتب عند التصدير |
| `enabled` | لا | `true` (الافتراضي) أو `false` |

النص الأساسي هو تعليمات المهارة (حتى 50,000 حرف). كل ملف آخر في مجلد المهارة يذهب معها، فيجده البوت على كمبيوتره. الملفات المستوردة بهذه الطريقة لا تُعلَّم كقابلة للتنفيذ، لذا شغّل السكربتات بمفسّرها (`bash scripts/check.sh`، `python3 tool.py`). راجع [المهارات](/guide/skills).

### ما يُستبعد

يتخطى التصدير المهارات التي ثبّتتها [المكونات الإضافية](/develop/plugins) (غيّر المكون الإضافي بدلًا من ذلك) وإجراءات رسائل المتابعة الروتينية، التي يديرها Casama نيابةً عنك. ولا تُصدَّر البوتات المؤرشفة.

لا تحمل ملفات الإجراءات الروتينية عدد عمليات تشغيل الروتين (عدد المرات التي عمل فيها نحو `max_runs`)، ولا سر webhook، ولا قائمة أحداث روتين GitHub؛ فهذه تبقى كما هي.

## التصدير

**في التطبيق:** إعدادات مساحة العمل ← **الإجراءات الروتينية والمهارات كملفات** ← **التصدير كملفات** يحفظ ملف ZIP.

**عبر CLI:**

```sh
casama files export ./casama-files --org acme
```

**عبر الـ API:** يُرجع `POST /v1/orgs/{id}/files/export` الملفات نفسها كملف ZIP واحد وكلًا على حدة، بترميز base64:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## الاستيراد

**في التطبيق:** إعدادات مساحة العمل ← **الإجراءات الروتينية والمهارات كملفات** ← **استيراد الملفات**، اختر ملف ZIP، وراجع المعاينة (الجديد والمتغير وغير المتغير)، ثم **تطبيق**.

**عبر CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

تتخطى CLI الملفات والمجلدات التي تبدأ أسماؤها بـ `.`، مثل `.git`.

**عبر الـ API:** يأخذ `POST /v1/orgs/{id}/files/import` إما ملف ZIP أو قائمة ملفات:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| الحقل | المعنى |
| --- | --- |
| `zip_base64` | ملف ZIP للمجلد، بترميز base64. ويعمل أيضًا ملف ZIP تقع كل ملفاته في مجلد علوي واحد بداخله `casama.json`. |
| `files` | بدلًا من ZIP: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true` لرؤية ما سيتغير دون تغيير أي شيء |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### كيف يقرر الاستيراد

- **المطابقة.** يُطابَق الروتين حسب `id` الخاص به، وإلا فحسب البوت والاسم. وتُطابَق المهارة حسب البوت والاسم.
- **التغييرات.** الملف المتغير يحدّث الروتين أو المهارة الخاصة به؛ والملف الجديد ينشئ واحدًا. وتغيير الجدول أو المنطقة الزمنية ينقل موعد التشغيل التالي.
- **لا يُحذف شيء.** إزالة ملف ثم الاستيراد يترك الروتين أو المهارة في مكانه. احذفه في التطبيق. (مزامنة Git مختلفة؛ انظر أدناه.)
- **تُتخطى الملفات غير الصالحة.** يُفحص كل ملف: البيانات التمهيدية، وcron، والمنطقة الزمنية، والأسماء، وإعدادات المشغّل، والنهايات (كما سبق)، وتطابق مجلد المهارة مع اسمها. تُسرد المشكلات في `errors`، وتظل الملفات الأخرى تُطبَّق. وتنتهي CLI بالرمز 1 عند وجود أخطاء.
- **تبقى مهارات المكونات الإضافية كما هي.** يُبلَّغ عن ملف لمهارة جاءت من مكون إضافي كخطأ.

## مزامنة Git

تحفظ مزامنة Git الإجراءات الروتينية والمهارات في مساحة عمل داخل مستودع GitHub، في الاتجاهين. عدّل روتينًا في التطبيق فينفّذ Casama commit للتغيير؛ وادفع تغييرًا إلى المستودع فيطبّقه Casama.

### الإعداد

1. **أضف رمز GitHub.** في أسرار مساحة العمل، أضف سرًا باسم `GITHUB_TOKEN`، مسموحًا به للمضيف `api.github.com`، برمز يمكنه الدفع إلى المستودع وفتح طلبات السحب.
2. **اربط المستودع.** في إعدادات مساحة العمل ← **الإجراءات الروتينية والمهارات كملفات** ← **مزامنة Git**، أدخل المستودع (`owner/name`)، والفرع (الافتراضي `main`)، واختياريًا مجلدًا داخل المستودع. أو استخدم واجهة API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **أضف الـ webhook.** يُرجع الإعداد الأول `webhook_url` و`webhook_secret`، ويظهران هذه المرة فقط. في **Settings → Webhooks** الخاصة بالمستودع، أضف webhook لأحداث push بعنوان payload URL والسر هذين، ونوع المحتوى `application/json`. راجع [webhook مزامنة Git](/develop/webhooks#git-sync-webhook).

الـ webhook اختياري، لكنه يجعل التغييرات من المستودع تصل خلال دقيقة بدلًا من 10 دقائق.

### كيف تعمل المزامنة

تقارن كل مزامنة ثلاث نسخ من كل ملف: ما زُومن في المرة السابقة، وما لدى Casama الآن، وما في الفرع الآن.

| تغيّر في | النتيجة |
| --- | --- |
| Casama فقط | ينفّذ Casama commit للتغيير في الفرع |
| المستودع فقط | يفحص Casama الملف ويطبّقه. ويُبلَّغ عن الملف غير الصالح وتُعاد محاولته بمجرد إصلاحه. |
| الاثنين | يحتفظ Casama بنسخته ويفتح بها طلب سحب على فرع `casama/sync-...`. ودمجه يجعل الجانبين متطابقين. |

- **متى.** تتزامن التغييرات في Casama خلال دقيقة تقريبًا. ويتحقق Casama أيضًا من المستودع كل 10 دقائق، ويجعله webhook الدفع يتحقق في الدقيقة التالية. ويفعل **المزامنة الآن** في التطبيق (أو `POST /v1/orgs/{id}/git-sync/run`) الشيء نفسه.
- **القواعد نفسها كالاستيراد.** تطبّق مزامنة Git ملفات المستودع مع الفحوص أعلاه، لذا لا يمكن لعملية push أيضًا تفعيل روتين تجاوز نهايته أو استنفد عمليات تشغيله.
- **الحذف.** على عكس الاستيراد، تحذف مزامنة Git الروتين أو المهارة عندما تزيل ملفه من المستودع (فقط الملفات التي تحمل `id`).
- **النقل.** تغيير المستودع أو الفرع أو المجلد يبدأ من جديد، كأنها المزامنة الأولى.

يعرض `GET /v1/orgs/{id}/git-sync` الحالة: `last_synced_at`، و`last_commit`، و`last_error` (الملفات غير الصالحة والمشكلات الأخرى)، و`open_pr_url` عندما يكون هناك طلب سحب بانتظارك. ويخبرك `has_token` هل سر `GITHUB_TOKEN` موجود. ويوقف `DELETE /v1/orgs/{id}/git-sync` المزامنة ويترك المستودع كما هو.

## الحدود

| العنصر | الحد |
| --- | --- |
| اسم الروتين | 120 حرفًا |
| تعليمات الروتين | 20,000 حرف |
| اسم المهارة | 63 حرفًا |
| وصف المهارة | يُحتفظ بـ 300 حرف |
| نص المهارة | يُحتفظ بـ 50,000 حرف |
| الملفات في قائمة `files` لاستيراد عبر الـ API | 5,000 |
| من يحق له | مالكو مساحة العمل ومسؤولوها |

## ذو صلة

- [الإجراءات الروتينية](/guide/routines)
- [المهارات](/guide/skills)
- [Webhooks](/develop/webhooks)
- [صيغة قالب البوت](/develop/bot-templates): بوت واحد كملف قابل للمشاركة
- [CLI](/develop/cli#routines-and-skills-as-files-files)
