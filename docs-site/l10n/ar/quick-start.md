# البدء السريع

سجّل الدخول، وأعطِ بوتك الأول مهمة. نحو 15 دقيقة.

يعمل Casama على Casama Cloud، أو على كمبيوترك أو خادمك الخاص. ويبدأ معظم الأشخاص باستخدام Casama Cloud.

احصل على [Casama Cloud](https://casama.ai/download) في التطبيق أو على [app.casama.ai](https://app.casama.ai)، وانتقل إلى [الخطوة 5](#_5-meet-your-first-bot). ويمكنك أيضًا البدء دون تثبيت أي شيء بمراسلة [@casama_ai_bot](https://t.me/casama_ai_bot) على Telegram، أو إرسال بريد إلكتروني إلى **get@casama.app**، أو مراسلة Casama على [Messenger](https://m.me/1539129842611601). راجع [تطبيقات الدردشة](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. أو شغّل خادمك الخاص

مجاني للاستخدام الشخصي لشخص واحد؛ ويحتاج الاستخدام التجاري إلى [ترخيص](/self-hosting/licenses). اختر واحدًا:

- **على كمبيوترك:** في تطبيق Mac من casama.ai، أو تطبيق Windows أو Linux، اختر **التشغيل على جهاز Mac هذا** (**التشغيل على هذا الكمبيوتر**) في شاشة تسجيل الدخول. راجع [التثبيت على كمبيوترك](/self-hosting/desktop). يغطي الإعداد الخطوات من 2 إلى 4.
- **على خادم:** شغّل `casama selfhost install --domain casama.example.com` (أو `--local`). راجع [التثبيت على خادم](/self-hosting/server).

## 2. ثبّت تطبيقًا

- **التطبيقات**: iOS وiPadOS وAndroid وmacOS وWindows وLinux والويب. على Mac، احصل على التطبيق من [casama.ai/download](https://casama.ai/download) بدلًا من Mac App Store إذا كنت تريد أن تستخدم البوتات جهاز Mac أو أن تشغّل خادمًا عليه؛ راجع [أي تطبيق Mac تختار](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **سطر الأوامر**: `brew install stackwares/tap/casama`، أو نزّل ملفًا تنفيذيًا من [صفحة الإصدارات](https://github.com/casama-ai/casama-releases/releases). راجع [CLI](/develop/cli).

## 3. سجّل الدخول إلى خادمك

**في التطبيق:**

1. اضغط على **هيا بنا**.
2. اضغط على **خيارات أخرى**، ثم على الزر الذي يعرض الخادم الحالي (**الخادم:** متبوعًا بعنوان). أدخل عنوان خادمك (مثل `https://casama.example.com`، أو العنوان الذي طبعه `--local`) واضغط على **اتصال**.
3. اضغط على **المتابعة بالبريد الإلكتروني** ← **استخدام كلمة مرور بدلًا من ذلك** ← **جديد هنا؟ أنشئ حسابًا**، وأدخل بريدًا إلكترونيًا وكلمة مرور.

يصبح أول حساب على الخادم مالكه.

::: info روابط البريد الإلكتروني وGoogle وApple
يحتاج تسجيل الدخول برابط يصلك بالبريد الإلكتروني إلى أن يرسل الخادم بريدًا، ويحتاج تسجيل الدخول عبر Google وApple إلى إعدادهما على الخادم. والخادم الجديد لا يتوفر فيه أي منهما، لذا ابدأ بكلمة مرور. راجع [الإعدادات](/self-hosting/configuration).
:::

**باستخدام CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. إضافة نموذج

تحتاج البوتات إلى نموذج. وفي Casama Cloud يتوفر لها نموذج بالفعل. أما على خادمك الخاص، فافتح **الإعدادات** ← **مفاتيح النماذج** واختر واحدًا مما يلي:

- **المتابعة باستخدام ChatGPT** لاستخدام خطة ChatGPT تدفع ثمنها بالفعل. ويحتاج ذلك إلى تطبيق سطح المكتب، أو إلى `casama credential chatgpt` في CLI.
- **إضافة مفتاح** من أجل OpenRouter أو OpenAI أو Anthropic أو Google أو xAI.
- **إضافة مفتاح** ← **خادم متوافق مع OpenAI** من أجل نموذج محلي يقدّمه Ollama أو LM Studio أو vLLM. استخدم عنوانًا يمكن للخادم الوصول إليه: على الخادم المستضاف ذاتيًا، هذا هو عنوان الشبكة لجهاز النموذج وليس `localhost`، مع السماح به عبر `OUTBOUND_ALLOW_CIDRS` (راجع [الإعدادات](/self-hosting/configuration)). واستدعاءات النموذج المحلي مجانية.

باستخدام CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. تعرّف على أول بوت لك

في أول مرة تسجّل فيها الدخول، يسأل التطبيق **بماذا تناديك البوتات؟**، ثم ينشئ مساحة عمل باسمك وبوتًا شخصيًا اسمه Casama، ويفتح دردشته. هذه هي محادثة **عام** للبوت، حيث تصل الأسئلة السريعة والملخصات واقتراحاته. تبدأ الدردشة فارغة، مع مربعات من أجل **ربط تطبيقاتك** وبعض الطلبات المقترحة للبدء التي يمكنك الضغط عليها. هل تفضّل الإعداد بنفسك؟ اختر **الإعداد يدويًا** أثناء إنشاء مساحة العمل.

رسائل المتابعة مفعّلة في أول بوت لك: يرسل ملخصًا كل صباح، ويبحث خلال اليوم عن أشياء يمكنه المساعدة فيها ويعرضها كاقتراحات تقبلها أو ترفضها. راجع [الإجراءات الروتينية والمشغلات](/guide/routines#check-ins).

باستخدام CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. أعطِه عملًا حقيقيًا

جرّب مهمة تحتاج إلى كمبيوتره:

> اعثر على أطر عمل الويب الخمسة الأكثر حصولًا على النجوم بلغة Rust على GitHub، وقارن أحدث إصداراتها، واحفظ جدولًا في `frameworks.md`.

افتح كمبيوتر البوت لتشاهده وهو يعمل. وعندما يريد فعل شيء خطير، تظهر موافقة في الدردشة وكإشعار. وما يصنعه، مثل الجدول أعلاه والتقارير والصور والمواقع، يُحفظ في [المكتبة](/guide/library).

::: tip هل يعمل؟
Casama مفتوح المصدر. إذا كان مفيدًا لك، فإن منحه [نجمة على GitHub](https://github.com/casama-ai/casama) يساعد الآخرين في العثور عليه.
:::

## الخطوات التالية

- اربط أدواتك: [التطبيقات والحسابات المرتبطة](/guide/connections)
- ضعه على جدول: [الإجراءات الروتينية والمشغلات](/guide/routines)
- حدّد ما يمكنه فعله بمفرده: [الاستقلالية والموافقات](/guide/autonomy)
- ادعُ فريقك: [مساحات العمل والفرق](/guide/workspaces)
- تواصل معه من Slack وTeams وTelegram وغيرها: [تطبيقات الدردشة](/guide/chat-apps)
- استخدمه من أداة البرمجة لديك: [ربط تطبيقات الذكاء الاصطناعي](/guide/mcp)
