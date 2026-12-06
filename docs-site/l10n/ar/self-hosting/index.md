# الاستضافة الذاتية

::: info متاح بدءًا من الإصدار القادم
تعود الاستضافة الذاتية مع الإصدار القادم. وإلى أن يصدر، لا تتوفر بعد التنزيلات والأوامر وأزرار التطبيق الواردة في هذه الصفحات.
:::

يعمل Casama على Casama Cloud، أو على كمبيوترك أو خادمك الخاص. في الاستضافة الذاتية، يشغّل جهاز واحد مع Docker المجموعة كلها: Supabase (Postgres وAuth وREST وRealtime)، وواجهة Casama API وخدمة worker، وخدمة supervisor للبيئات المعزولة ووكيل الخروج لأجهزة كمبيوتر البوتات، ومرحل TURN للعرض المباشر، وCaddy من أجل HTTPS. وتأتي أنت بمفاتيح النماذج الخاصة بك أو بنموذج تشغّله بنفسك.

## الشخصي والتجاري

| | شخصي | تجاري |
| --- | --- | --- |
| **لمن** | شخص واحد، للاستخدام الشخصي. ليس للعمل أو للأعمال التجارية | العمل والشركات |
| **السعر** | مجاني | $29 لكل مستخدم نشط شهريًا، أو $24 شهريًا مع الفوترة السنوية. [تواصل معنا](mailto:partners@casama.ai) |
| **طريقة الحصول عليه** | تسجيل الدخول بحساب Casama | مفتاح تجاري. يأتي مفتاح تجريبي لمدة 30 يومًا من [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **الأشخاص** | عضو واحد | المستخدمون النشطون حتى عدد المقاعد في الترخيص |
| **البوتات** | بقدر ما يستطيع جهازك تشغيله | بقدر ما يستطيع جهازك تشغيله |
| **النماذج** | مفاتيح المزودين الخاصة بك ونقاط النهاية المتوافقة مع OpenAI، بما فيها المحلية، مجانًا. أو [نماذج Casama Cloud](/self-hosting/casama-link-cloud) مع أي خطة Cloud | مفاتيح المزودين الخاصة بك ونقاط النهاية المتوافقة مع OpenAI، مجانًا. أو [نماذج Casama Cloud](/self-hosting/casama-link-cloud) مع أي خطة Cloud |
| **مشاركة مساحة العمل، وتسجيل الدخول الموحد SSO، وتصدير سجل التدقيق** | لا | تجاري. يأتي SSO وإعادة توجيه سجل التدقيق مع التراخيص السنوية |

يتضمن الترخيص الشخصي عنوان [Casama Link](/self-hosting/remote-access) لهاتفك. يتجدد الترخيص تلقائيًا عبر الإنترنت. وعند انتهائه، تظل بياناتك ملكك للقراءة والتصدير. راجع [التراخيص](/self-hosting/licenses).

## ما هو مفتوح المصدر وما هو مغلق

تطبيقات Casama و`computerd` وحزم SDK وCLI وخادم MCP مفتوحة المصدر (AGPL-3.0 وApache-2.0)، وكذلك كل ما يحدد ما يُسمح للبوت بفعله: قواعد الأمان، وكمبيوتر البوت، وحارس الشبكة الخاص به. ويعمل Casama Cloud على Casama Engine، وهو ليس مفتوح المصدر.

لتشغيل المحرك بنفسك، تثبّته كصور حاويات موقّعة بموجب ترخيص. لا تحتاج الصور إلى تسجيل الدخول إلى أي سجل. أما الأجزاء المفتوحة، بما فيها صور أجهزة الكمبيوتر ووكيل الخروج، فتُبنى من المصدر العام. راجع [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## طريقتان للتثبيت

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[على كمبيوترك](/self-hosting/desktop):** نقرة واحدة في تطبيق Mac المنزّل من casama.ai، أو في تطبيق سطح المكتب على Windows أو Linux.
- **[على خادم](/self-hosting/server):** إصدار الاستضافة الذاتية من GitHub، ويُثبّت باستخدام `install.sh` أو `casama selfhost install`.

ثم راجع [التحديثات والتراجع](/self-hosting/updates) و[ما يُرسل إلى Casama](/self-hosting/what-goes-home) و[الإعداد](/self-hosting/configuration) و[التشغيل](/self-hosting/operations).

## ما تحصل عليه

يبدأ التثبيت هذه الخدمات باستخدام Docker Compose (المشروع `casama-selfhost`، فلا يتعارض أبدًا مع مجموعة Casama أخرى على الجهاز نفسه):

| الخدمة         | الوظيفة                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | العنوان العام الوحيد. يحصل على شهادات TLS تلقائيًا ويوجّه الطلبات إلى واجهة API أو Supabase أو تطبيق الويب. |
| `api`           | واجهة Casama API (المنفذ 8787 داخل المجموعة)، بالإضافة إلى الصفحات على المنفذ 8790.                                         |
| `worker`        | تشغّل البوتات: المحادثات والإجراءات الروتينية والذاكرة والحسابات المرتبطة والمهام المجدولة.                                          |
| `db`            | Supabase Postgres 17. تحتفظ بكل البيانات، بما فيها الأسرار المشفرة في Supabase Vault.                         |
| `auth`          | Supabase Auth (الحسابات، وتسجيل الدخول، وتسجيل الدخول بخطوتين، وSAML SSO).                                               |
| `rest`          | PostgREST، تستخدمه التطبيقات للقراءة.                                                                       |
| `realtime`      | Supabase Realtime، الذي يبث تحديثات المحادثات وعمليات التشغيل إلى التطبيقات.                                           |
| `kong`          | بوابة Supabase أمام Auth وREST وRealtime.                                                    |
| `migrate`       | تعمل مرة واحدة عند كل بدء. تنتظر Auth وRealtime، ثم تطبق عمليات ترحيل قاعدة البيانات الخاصة بـ Casama.             |
| `supervisor`    | تنشئ أجهزة كمبيوتر البوتات وتضعها في السكون وتوقظها. الخدمة الوحيدة التي لديها وصول إلى مقبس Docker.                   |
| `egress`        | الطريق الوحيد من أجهزة الكمبيوتر إلى الإنترنت. تحظر العناوين الخاصة وloopback وعناوين بيانات التعريف السحابية.        |
| `turn`          | مرحل coturn للعرض المباشر لأجهزة الكمبيوتر بسطح مكتب.                                                           |

تضيف الملفات الشخصية الاختيارية في Compose المزيد:

| ملف التعريف      | الخدمات                                   | التفعيل عبر                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus وnode-exporter وGrafana      | خيار المثبت `--monitoring`                |
| `search`     | SearXNG، بحث مجاني على الويب للبوتات          | خيار المثبت `--search`                            |
| `backup`     | نسخ احتياطية يومية خارج الموقع                     | خيار المثبت `--backups`                           |
| `link`       | `connector`: نفق Casama Link، عنوان عام بدون نطاق | `casama selfhost remote on`، راجع [استخدام خادمك على هاتفك](/self-hosting/remote-access) |
| `pdf`        | Gotenberg، من أجل **تصدير PDF** في الصفحات     | راجع [ملفات PDF للصفحات](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS، تخزين كائنات متوافق مع S3    | راجع [تخزين الكائنات](/self-hosting/configuration#object-storage) |

مسار الطلب:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

أجهزة كمبيوتر البوتات حاويات Docker باسم `casama-c-<id>`. تعمل بمستخدم غير جذري مع نظام ملفات جذر للقراءة فقط، وبدون صلاحيات Linux، ومع حدود للمعالج والذاكرة والعمليات، وشبكة خاصة طريقها الوحيد للخروج هو وكيل الخروج. راجع [مزودو أجهزة الكمبيوتر](/self-hosting/computers) للتفاصيل ولتشغيل أجهزة الكمبيوتر على E2B وDaytona وKubernetes وغيرها.

## ذو صلة

- [التثبيت على كمبيوترك](/self-hosting/desktop)
- [التثبيت على خادم](/self-hosting/server)
- [التراخيص](/self-hosting/licenses)
- [التحديثات والتراجع](/self-hosting/updates)
- [ما يُرسل إلى Casama](/self-hosting/what-goes-home)
- [الإعداد](/self-hosting/configuration)
- [التشغيل](/self-hosting/operations)
- [مزودو أجهزة الكمبيوتر](/self-hosting/computers)
- [استخدام خادمك على هاتفك](/self-hosting/remote-access)
- [نماذج Casama Cloud وأجهزة الكمبيوتر والرصيد](/self-hosting/casama-link-cloud)
- [النقل إلى Casama Cloud](/self-hosting/move-to-cloud)
- [حل المشكلات](/self-hosting/troubleshooting)
- [البدء السريع](/quick-start)
- [CLI](/develop/cli)
- [وكيل ذكاء اصطناعي مستضاف ذاتيًا باستخدام Docker، خطوة بخطوة](https://casama.ai/learn/how-to-self-host-an-ai-agent) (على casama.ai)
