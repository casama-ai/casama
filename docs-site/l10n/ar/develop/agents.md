# البناء مع وكلاء الذكاء الاصطناعي

إذا كنت تبني على Casama باستخدام وكيل برمجة مثل Claude Code أو Codex أو Cursor، فأعطه هذه الموارد ليجيب من الوثائق والـ API الحقيقية بدلًا من التخمين. كل خيار مجاني ولا يحتاج إلى حساب Casama.

| المورد | ما يقدمه لوكيلك | الإعداد |
| --- | --- | --- |
| [حزمة الوكيل](#the-agent-kit) | مهارات للمكونات الإضافية وواجهة API وA2A وقوالب البوتات والمعرض ومستودع Casama، إضافة إلى خادم الوثائق | أمر واحد في Claude Code |
| [خادم الوثائق (MCP)](#the-docs-server) | البحث في الوثائق، وقراءة أي صفحة، والبحث عن أي عملية API | عنوان URL واحد |
| [الوثائق بصيغة markdown](#docs-as-markdown) | `llms.txt`، ونسخة markdown من كل صفحة، ومستند OpenAPI | لا شيء |
| [المعرض](#check-the-gallery-first) | مهارات وتطبيقات وإجراءات روتينية وبوتات ومكونات إضافية وأنماط جاهزة لإعادة استخدامها قبل البناء | `gallery_search`، أو JSON عادي |
| [مشاريع البداية](#starter-projects) | مكون إضافي أو مهارة أو بوت أو روتين للانطلاق منه، مع ملف `AGENTS.md` | `casama init` |
| [مدقق المكونات الإضافية](#check-a-plugin) | الفحوص نفسها التي يجريها Casama عند التثبيت | `npx @casama/plugin-check` |
| [عميل TypeScript](/develop/typescript) | استدعاءات محددة الأنواع لكل مسار في الـ API | `npm i @casama/client` |

## حزمة الوكيل

حزمة الوكيل مجموعة من المهارات، واحدة لكل مهمة، إضافة إلى خادم الوثائق. تحتوي كل مهارة على الصيغ والحدود والخطوات الدقيقة لمهمتها، ولا يحمّلها الوكيل إلا عندما تتطلبها المهمة.

| المهارة | الغرض |
| --- | --- |
| `casama-overview` | ما هو Casama، ومفاهيمه، وأين الوثائق، وأي مهارة تُحمَّل بعد ذلك |
| `casama-plugin` | كتابة [مكون إضافي](/develop/plugins) وفحصه ونشره |
| `casama-api` | استدعاء [HTTP API](/develop/api): تسجيل الدخول، والمحادثة مع بوت، ومتابعة عمليات التشغيل، والموافقات، و[webhooks](/develop/webhooks)، وحزم SDK، وواجهة CLI |
| `casama-a2a` | نشر بوت عبر [A2A](/develop/a2a)، أو استدعاء وكيل خارجي |
| `casama-bot-template` | [قوالب البوتات](/develop/bot-templates)، و[الإجراءات الروتينية والمهارات كملفات](/develop/workspace-files) |
| `casama-gallery` | إضافة تطبيقات ومهارات وبوتات جاهزة وأفكار إجراءات روتينية ومكونات إضافية وسمات إلى [المعرض](https://gallery.casama.ai) |
| `casama-sites` | نشر الصفحات [كمواقع](/guide/sites-and-domains) على عناوينها الخاصة، وربط النطاقات، وقراءة سجلات DNS وحالاتها |
| `casama-contribute` | تعديل Casama نفسه. راجع أيضًا [المساهمة في Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex وCursor والأدوات الأخرى:** انسخ المجلدات الموجودة في [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) إلى المكان الذي تقرأ منه أداتك المهارات (في Codex: `~/.codex/skills`)، وأضف خادم الوثائق أدناه.

**بوت Casama:** الحزمة هي أيضًا مكون إضافي لـ Casama. في إعدادات البوت، ضمن **المكونات الإضافية**، الصق `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## خادم الوثائق

`https://api.casama.ai/mcp/docs` خادم MCP (Streamable HTTP) يوفر أدوات الوثائق. لا يحتاج إلى تسجيل دخول ولا يستطيع رؤية أي حساب.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) والأدوات الأخرى التي تقبل JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| الأداة | ما تفعله |
| --- | --- |
| `search_docs` | تبحث في الوثائق بكلمة مفتاحية وتُرجع الأقسام الأكثر تطابقًا |
| `read_doc` | صفحة واحدة بصيغة markdown، أو قسم واحد منها |
| `list_doc_pages` | كل صفحة، مع عنوانها ورابطها |
| `get_api_operation` | تبحث عن عمليات API بالمعرف operationId (`sendMessage`) أو بـ `METHOD /path` (`POST /v1/routines`) أو بكلمات مفتاحية، وتعرض معاملاتها والنص الأساسي للطلب والاستجابات كأنواع |

الخادم المحلي، `npx -y @casama/mcp`، يوفر الأدوات نفسها إضافة إلى `check_plugin` و`gallery_search`، والأدوات التي تعمل مع بوتاتك بعد تسجيل الدخول. ومع `--docs-only` يعمل دون تسجيل دخول. راجع [ربط تطبيقات الذكاء الاصطناعي](/guide/mcp#docs-tools-for-building-on-casama).

يرد الخادم المستضاف ذاتيًا على `/mcp/docs` أيضًا، من الوثائق التي جاءت معه.

## الوثائق بصيغة markdown

| العنوان | المحتوى |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | فهرس لكل صفحة، مع ملخص في سطر واحد ورابط إلى نسخة markdown منها ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | أي صفحة بصيغة markdown: أضف `.md` إلى عنوانها، مثل [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | كل الصفحات في ملف واحد، نحو 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | واجهة HTTP API بصيغة OpenAPI 3.1. ويقدم خادمك نسخته على `/openapi.json`. |

الأزرار أعلى كل صفحة تفعل الشيء نفسه يدويًا: **نسخ الصفحة** ينسخ نسخة markdown منها، و**فتح في Claude** و**فتح في ChatGPT** يبدآن محادثة تقرؤها.

## ابحث في المعرض أولًا

قبل أن يكتب وكيلك مهارة أو بوتًا أو روتينًا أو مكونًا إضافيًا أو نمطًا جديدًا، اطلب منه البحث في [المعرض](https://gallery.casama.ai): ربما صنعه أحد بالفعل، وعناصر المعرض تأتي مفحوصة وجاهزة للإضافة.

- **MCP:** تقبل أداة `gallery_search` في `npx -y @casama/mcp` كلمات عادية، واختياريًا أنواع العناصر المطلوب البحث فيها (`skill` و`app` و`routine` و`bot` و`plugin` و`set` و`theme` و`scheme` و`wallpaper`). وتُرجع أفضل النتائج مع ما يستطيع كل عنصر الوصول إليه وما يحتاج إليه وصفحته.
- **الطرفية:** `casama gallery search "summarize unread email"`، أو ابدأ من بوت أو مكون إضافي بـ `casama init --from-gallery bot/<id>` (أو `plugin/<id>`). راجع [CLI](/develop/cli#the-gallery-gallery).
- **JSON عادي**، دون تسجيل دخول:

| الملف | المحتوى |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | السمات وأنظمة الألوان والخلفيات والمهارات |
| [`apps.json`](https://gallery.casama.ai/apps.json) | التطبيقات التي يمكن للبوتات الاتصال بها |
| [`bots.json`](https://gallery.casama.ai/bots.json) | البوتات الجاهزة |
| [`routines.json`](https://gallery.casama.ai/routines.json) | أفكار الإجراءات الروتينية |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | المكونات الإضافية التي رُوجعت، وكل منها مثبت على commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | مجموعات جاهزة من عناصر تعمل معًا |
| [`authors.json`](https://gallery.casama.ai/authors.json) | المؤلفون وعناصرهم |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | بصمة SHA-256 لكل ملف أعلاه، موقعة بـ Ed25519 في `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | عدد من يستخدمون كل عنصر، وما هو رائج، وكم مرة تكتمل عمليات تشغيله، مفهرسة بـ `<type>/<id>`. الأعداد الصغيرة لا تُعرض. |

لكل عنصر صفحة على `https://gallery.casama.ai/i/<type>/<id>/` فيها زر **فتح في Casama**. صيغ العناصر موجودة في [صيغة كتالوج المعرض](/develop/gallery-format).

والبوتات داخل Casama تفعل الشيء نفسه: عندما يطلب شخص شيئًا ليس لدى البوت مهارة أو تطبيق له، يبحث البوت في المعرض ويعرض نتيجة مطابقة كبطاقة فيها زر **إضافة**.

## مشاريع البداية

تكتب [CLI](/develop/cli) نقطة بداية تجتاز فحوص Casama مسبقًا:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

يتضمن كل منها ملف `AGENTS.md` يخبر وكيل البرمجة بقواعد الصيغة، وكيف يفحص العمل، وأين الوثائق. لا يحتاج `init` إلى تسجيل دخول، ولا يستبدل أي ملف إلا إذا مررت `--force`.

والأمثلة في المستودع فيها هذا الملف أيضًا: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) و[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## فحص مكون إضافي

```sh
npx @casama/plugin-check . --strict
```

يشغّل الشيفرة نفسها التي يشغّلها Casama عندما يثبّت شخص مكونًا إضافيًا، وينتهي بالرمز 1 عندما يرفضه Casama (ومع `--strict`، أيضًا عندما يتخطى أي شيء). يمكن للوكلاء تشغيله بعد كل تغيير وإصلاح ما يبلّغ عنه. في CI، استخدم GitHub Action كما هو موضح في [المكونات الإضافية](/develop/plugins#check-your-plugin).

## نصائح للعمل مع وكيل

- اطلب منه تحميل `casama-overview` أولًا، أو قراءة `llms.txt`، قبل أن يخطط لأي شيء.
- اجعله يبحث في المعرض قبل أن يبني مهارة أو بوتًا أو روتينًا أو مكونًا إضافيًا.
- في العمل على الـ API، اجعله يبحث عن كل عملية بـ `get_api_operation` بدلًا من كتابة نصوص الطلبات من الذاكرة. تتغير الـ API بين الإصدارات، ومستند OpenAPI لا يكذب.
- وجّهه إلى خادمك: يقرأ خادم MCP المحلي `CASAMA_API_URL`، ويصف `/openapi.json` على خادمك بدقة ما يشغّله.
- في المكونات الإضافية، اجعل فحص المكون جزءًا من الدورة: اكتب، افحص، أصلح، ثم نفّذ commit.

## ذو صلة

- [HTTP API](/develop/api)
- [المكونات الإضافية](/develop/plugins)
- [ربط تطبيقات الذكاء الاصطناعي (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [عميل TypeScript](/develop/typescript)
