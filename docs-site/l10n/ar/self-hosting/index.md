# الاستضافة الذاتية

يعمل Casama على Casama Cloud، أو على كمبيوترك أو خادمك الخاص. في الاستضافة الذاتية، يشغّل جهاز واحد عليه Docker المنظومة كاملة: Supabase (Postgres وAuth وREST وRealtime)، وواجهة Casama API وworker، ومشرف بيئة العزل ووكيل الخروج لأجهزة كمبيوتر البوتات، ومرحّل TURN للعرض المباشر، وCaddy لتأمين الاتصال عبر HTTPS. وتستخدم مفاتيح النماذج الخاصة بك، أو نموذجًا تشغّله بنفسك.

## الاستخدام الشخصي والتجاري

| | شخصي | للأعمال |
| --- | --- | --- |
| **لمن** | شخص واحد، للاستخدام الشخصي. ليس للعمل أو الأنشطة التجارية | العمل والشركات |
| **السعر** | مجاني | $29 لكل مستخدم نشط شهريًا، أو $24 شهريًا عند الدفع السنوي. [تواصل معنا](mailto:partners@casama.ai) |
| **طريقة الحصول عليه** | تسجيل الدخول بحساب Casama | مفتاح للأعمال. يمكن الحصول على مفتاح تجريبي لمدة 30 يومًا من [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **الأشخاص** | عضو واحد | المستخدمون النشطون حتى عدد المقاعد في الترخيص |
| **البوتات** | بقدر ما يستطيع جهازك تشغيله | بقدر ما يستطيع جهازك تشغيله |
| **النماذج** | مفاتيح المزودين الخاصة بك ونقاط النهاية المتوافقة مع OpenAI، بما فيها المحلية، مجانًا. أو [نماذج Casama Cloud](/self-hosting/casama-link-cloud) مع أي خطة Cloud | مفاتيح المزودين الخاصة بك ونقاط النهاية المتوافقة مع OpenAI، مجانًا. أو [نماذج Casama Cloud](/self-hosting/casama-link-cloud) مع أي خطة Cloud |
| **مشاركة مساحة العمل وSSO وتصدير سجل التدقيق** | لا | للأعمال. يأتي SSO وتحويل سجل التدقيق مع التراخيص السنوية |

يتضمن الترخيص الشخصي عنوان [Casama Link](/self-hosting/remote-access) لهاتفك. يجدد الترخيص نفسه عبر الإنترنت. وعند انتهاء ترخيص، تبقى بياناتك ملكًا لك لقراءتها وتصديرها. راجع [التراخيص](/self-hosting/licenses).

## ما هو مفتوح وما هو مغلق

تطبيقات Casama و`computerd` وحزم SDK وCLI وخادم MCP مفتوحة المصدر (AGPL-3.0 وApache-2.0)، وكذلك كل ما يحدد ما يُسمح للبوت بفعله: قواعد الأمان، وكمبيوتر البوت، وحارس الشبكة الخاص به. ويعمل Casama Cloud على Casama Engine، وهو ليس مفتوح المصدر.

لتشغيل المحرك بنفسك، تثبّته كصور حاويات موقّعة بموجب ترخيص. لا تحتاج الصور إلى تسجيل دخول إلى أي سجل. أما الأجزاء المفتوحة، ومنها صور أجهزة الكمبيوتر ووكيل الخروج، فتُبنى من الشيفرة المصدرية العامة. راجع [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## طريقتان للتثبيت

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[على كمبيوترك](/self-hosting/desktop):** بنقرة واحدة في تطبيق Mac الذي تنزّله من casama.ai، أو في تطبيق Windows أو Linux لسطح المكتب.
- **[على خادم](/self-hosting/server):** إصدار الاستضافة الذاتية من GitHub، يُثبّت باستخدام `install.sh` أو `casama selfhost install`.

بعد ذلك راجع [التحديثات والتراجع](/self-hosting/updates) و[ما يُرسل إلى Casama](/self-hosting/what-goes-home) و[الإعدادات](/self-hosting/configuration) و[التشغيل](/self-hosting/operations).

## ما تحصل عليه

يشغّل التثبيت هذه الخدمات باستخدام Docker Compose (المشروع `casama-selfhost`، فلا يتعارض أبدًا مع أي مجموعة Casama أخرى على الجهاز نفسه):

| الخدمة         | ما تفعله                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | العنوان العام الوحيد. يحصل على شهادات TLS تلقائيًا ويوجّه الطلبات إلى API أو Supabase أو تطبيق الويب. |
| `api`           | واجهة Casama API (المنفذ 8787 داخل المجموعة)، إضافة إلى الصفحات على المنفذ 8790.                                         |
| `worker`        | يشغّل البوتات: المحادثات، والإجراءات الروتينية، والذاكرة، والحسابات المرتبطة، والمهام المجدولة.                                          |
| `db`            | Supabase Postgres 17. يحفظ كل البيانات، ومنها الأسرار المشفّرة في Supabase Vault.                         |
| `auth`          | Supabase Auth (الحسابات وتسجيل الدخول وتسجيل الدخول بخطوتين وSAML SSO).                                               |
| `rest`          | PostgREST، تستخدمه التطبيقات للقراءة.                                                                       |
| `realtime`      | Supabase Realtime، الذي يبث تحديثات المحادثات والتشغيلات إلى التطبيقات.                                           |
| `kong`          | بوابة Supabase أمام Auth وREST وRealtime.                                                    |
| `migrate`       | يعمل مرة واحدة عند كل بدء تشغيل. ينتظر Auth وRealtime، ثم يطبّق ترحيلات قاعدة بيانات Casama.             |
| `supervisor`    | ينشئ أجهزة كمبيوتر البوتات ويُنيمها ويوقظها. وهو الخدمة الوحيدة التي تملك الوصول إلى مقبس Docker.                   |
| `egress`        | الطريق الوحيد من أجهزة الكمبيوتر إلى الإنترنت. يحظر العناوين الخاصة، وعناوين الحلقة المحلية (loopback)، وعناوين البيانات الوصفية للسحابة.        |
| `turn`          | مرحّل coturn للعرض المباشر لأجهزة كمبيوتر سطح المكتب.                                                           |

تضيف ملفات تعريف Compose الاختيارية المزيد:

| ملف التعريف      | الخدمات                                   | التفعيل عبر                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus وnode-exporter وGrafana      | خيار المثبت `--monitoring`                |
| `search`     | SearXNG، بحث مجاني على الويب للبوتات          | خيار المثبت `--search`                            |
| `backup`     | نسخ احتياطية يومية خارج الموقع                     | خيار المثبت `--backups`                           |
| `link`       | `connector`: نفق Casama Link، عنوان عام دون الحاجة إلى نطاق | `casama selfhost remote on`، راجع [استخدام خادمك على هاتفك](/self-hosting/remote-access) |
| `pdf`        | Gotenberg، لخيار **تصدير PDF** في الصفحات     | راجع [ملفات PDF للصفحات](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS، تخزين كائنات متوافق مع S3    | راجع [تخزين الكائنات](/self-hosting/configuration#object-storage) |

كيف يمر الطلب:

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

أجهزة كمبيوتر البوتات هي حاويات Docker تحمل الأسماء `casama-c-<id>`. تعمل بمستخدم غير جذر مع نظام ملفات جذري للقراءة فقط، ودون أي صلاحيات Linux إضافية، مع حدود للمعالج والذاكرة والعمليات، وعلى شبكة خاصة طريقها الوحيد إلى الخارج هو وكيل الخروج. راجع [مزودو أجهزة الكمبيوتر](/self-hosting/computers) للتفاصيل ولتشغيل أجهزة الكمبيوتر على E2B وDaytona وKubernetes وغيرها.

## ذات صلة

- [التثبيت على كمبيوترك](/self-hosting/desktop)
- [التثبيت على خادم](/self-hosting/server)
- [التراخيص](/self-hosting/licenses)
- [التحديثات والتراجع](/self-hosting/updates)
- [ما يُرسل إلى Casama](/self-hosting/what-goes-home)
- [الإعدادات](/self-hosting/configuration)
- [التشغيل](/self-hosting/operations)
- [مزودو أجهزة الكمبيوتر](/self-hosting/computers)
- [استخدام خادمك على هاتفك](/self-hosting/remote-access)
- [نماذج Casama Cloud وأجهزة الكمبيوتر والرصيد](/self-hosting/casama-link-cloud)
- [النقل إلى Casama Cloud](/self-hosting/move-to-cloud)
- [حل المشكلات](/self-hosting/troubleshooting)
- [البدء السريع](/quick-start)
- [CLI](/develop/cli)
- [بوت ذكاء اصطناعي مستضاف ذاتيًا باستخدام Docker، خطوة بخطوة](https://casama.ai/learn/how-to-self-host-an-ai-agent) (على casama.ai)
