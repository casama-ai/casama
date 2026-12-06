# من وكيل إلى وكيل (A2A)

[A2A](https://a2a-protocol.org) بروتوكول مفتوح يتيح لوكلاء الذكاء الاصطناعي إسناد المهام إلى بعضهم. ويدعمه Casama في الاتجاهين:

- **نشر بوت** لكي يتمكن الوكلاء الخارجيون (مساعد شركة أخرى، أو إطار الوكلاء الخاص بك، أو سكربت) من إسناد المهام إليه.
- **استدعاء وكلاء خارجيين** من بوت، كأداة يستخدمها مثل أي أداة أخرى.

يطبّق Casama الإصدار 1.0 من A2A عبر ربط JSON-RPC: بطاقات الوكلاء على `/.well-known/agent-card.json`، والطرق `SendMessage` و`GetTask` و`CancelTask` و`ListTasks`، والرسائل النصية. البث والإشعارات الفورية غير متاحة بعد، وتذكر بطاقة الوكيل ذلك.

## نشر بوت

النشر متوقف إلى أن تفعّله، وذلك على خطوتين:

1. **تفعيل A2A لمساحة العمل.** يفعّل المالك أو المشرف **من وكيل إلى وكيل (A2A)** في إعدادات مساحة العمل، أو يضبط `a2a_enabled` عبر `PATCH /v1/orgs/{id}/settings`. وإيقافه لاحقًا يلغي نشر كل البوتات.
2. **نشر البوت.** يفعّل شخص يدير البوت **النشر كوكيل A2A** في إعداداته، أو يستدعي واجهة API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   النشر بينما مفتاح مساحة العمل متوقف يُرجع 409 `a2a_off`. ويقرأ `GET /v1/bots/{id}/a2a` الحالة نفسها. ويُسجَّل النشر وإلغاؤه في سجل التدقيق.

### إنشاء مفتاح API لمساحة العمل

يصادق المستدعون باستخدام **مفتاح API لمساحة العمل**، وهي مفاتيح `ksk_...` نفسها التي تستخدمها [نقطة MCP المستضافة](/guide/mcp). ينشئ المالك أو المسؤول مفتاحًا في إعدادات مساحة العمل ضمن **ربط تطبيقات الذكاء الاصطناعي**، أو عبر الـ API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

يظهر `key` في الاستجابة مرة واحدة فقط. لإلغاء مفتاح استخدم `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

يعمل المفتاح **باسم الشخص الذي أنشأه**، وفي مساحة العمل تلك فقط. لذلك تعمل المهمة المرسلة به كرسالة من ذلك الشخص: مع الموافقات والميزانيات وقواعد الإجراءات المعتادة للبوت، وتُسجَّل في سجل التدقيق، وعلى البوتات التي يستطيع ذلك الشخص استخدامها فقط. ويتوقف المفتاح عن العمل عندما يغادر صاحبه مساحة العمل.

::: tip
أنشئ المفاتيح من حساب تناسب صلاحياته ما يجب أن يصل إليه المستدعي، وأعطِ كل مستدعٍ مفتاحه الخاص حتى تتمكن من إلغاء مفتاح دون تعطيل البقية.
:::

### بطاقة الوكيل

بطاقة البوت المنشور عامة (لا تحتوي على أي سر)، لذا يستطيع أي عميل A2A اكتشافها:

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

الوصف هو بداية تعليمات البوت (حتى 500 حرف)، لذا اكتب الأسطر الأولى من تعليماته وأنت تفكر في القراء من الخارج. البوت غير المنشور يُرجع 404.

## إرسال مهمة إلى بوت

كل استدعاء هو طلب `POST` بصيغة JSON-RPC 2.0 إلى `/a2a/{bot id}` مع المفتاح كرمز مميز من نوع bearer. ترويسة `A2A-Version` اختيارية، وإن أرسلتها فيجب أن تكون `1` أو `1.x`.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- تحتاج الرسالة إلى `role: "ROLE_USER"` وإلى جزء واحد على الأقل يحتوي على `text`. تُدمج الأجزاء النصية، وتُتجاهل الأنواع الأخرى من الأجزاء.
- تصبح المهمة عملية تشغيل في محادثة مع البوت، أنشأها صاحب المفتاح، فتظهر في التطبيق مثل أي محادثة أخرى.
- **الانتظار هو الافتراضي.** ينتظر الاستدعاء حتى 55 ثانية لينتهي البوت أو يحتاج إلى موافقة. إذا كان لا يزال يعمل، تحصل على المهمة بحالتها الحالية؛ استعلم عنها بـ `GetTask`. مرّر `"configuration": {"returnImmediately": true}` في `params` لتحصل على المهمة فورًا.
- **المتابعة.** أرسل `contextId` الخاص بمهمة (يجب أن يكون UUID) في رسالتك التالية لمواصلة المحادثة نفسها، فيتذكر البوت ما ناقشتماه. أو أرسل `taskId` لمواصلة محادثة تلك المهمة.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

النتيجة هي المهمة. تصل الإجابة كعنصر (artifact) باسم `answer` وكرسالة الحالة النهائية، بمجرد أن تصبح الحالة `TASK_STATE_COMPLETED`.

| حالة التشغيل في Casama | حالة المهمة |
| --- | --- |
| في الطابور | `TASK_STATE_SUBMITTED` |
| قيد التشغيل، أو بانتظار الموافقة، أو بانتظار أن يتولى شخص التحكم | `TASK_STATE_WORKING` |
| مكتمل | `TASK_STATE_COMPLETED` |
| فشل | `TASK_STATE_FAILED` |
| ملغى | `TASK_STATE_CANCELED` |

بينما ينتظر البوت موافقة مالكه على خطوة، تبقى الحالة `TASK_STATE_WORKING` مع رسالة الحالة «Waiting for the bot's owner to approve a step.» تتم الموافقات في Casama، لا عبر A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

يلغي عملية التشغيل ويُرجع المهمة بالحالة `TASK_STATE_CANCELED`. المهمة التي انتهت بالفعل تُرجع الخطأ `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

يُرجع `{"tasks": [...], "nextPageToken": ""}`: المهام التي أرسلها صاحب مفتاحك إلى هذا البوت، الأحدث أولًا، واختياريًا تلك الموجودة في `contextId` واحد فقط. قيمة `pageSize` من 1 إلى 100 (الافتراضي 50). لا توجد صفحات أخرى.

### الأخطاء

تعود الأخطاء كأخطاء JSON-RPC:

| الرمز | حالة HTTP | المعنى |
| --- | --- | --- |
| `-32600` | 404 | لا يوجد بوت منشور بهذا المعرف |
| `-32600` | 401 | مفتاح مفقود أو ملغى أو خاطئ، أو مفتاح من مساحة عمل أخرى |
| `-32600` | 403 | لا يستطيع صاحب المفتاح استخدام هذا البوت |
| `-32600` | 200 | ليس طلب JSON-RPC صالحًا |
| `-32700` | 200 | النص الأساسي للطلب ليس JSON |
| `-32601` | 200 | طريقة غير معروفة |
| `-32602` | 200 | معاملات غير صحيحة، مثل رسالة بلا `ROLE_USER` أو بلا نص |
| `-32001` | 200 | المهمة غير موجودة (أو ليست لك) |
| `-32002` | 200 | انتهت المهمة بالفعل ولا يمكن إلغاؤها |
| `-32009` | 200 | قيمة `A2A-Version` غير مدعومة |
| `-32603` | 200 | حدث خطأ على الخادم |

## استدعاء وكلاء خارجيين من بوت

أي وكيل ينشر بطاقة وكيل A2A 1.0 بواجهة JSON-RPC يمكن أن يصبح أداة لبوتاتك، بما في ذلك البوتات على خادم Casama آخر.

**في التطبيق:** أضف حسابًا مرتبطًا من نوع **وكيل ذكاء اصطناعي (A2A)**، وأدخل عنوان الوكيل أو عنوان URL لبطاقة الوكيل، ورمز الوصول الخاص به إن كان يحتاج إليه. ثم اربط الحساب المرتبط بالبوتات التي يجب أن تستخدمه.

**عبر الـ API:** أنشئ تكاملًا بالقيمة `kind: "a2a"`، ثم اربطه ببوت:

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| الحقل | المعنى |
| --- | --- |
| `name` | أحرف لاتينية صغيرة وأرقام و`_`، تبدأ بحرف، حتى 40 حرفًا |
| `config.url` | عنوان الوكيل (يضيف Casama المسار `/.well-known/agent-card.json`) أو عنوان URL الكامل لبطاقة الوكيل (ينتهي بـ `.json`) |
| `secret` | اختياري. يُرسل كـ `Authorization: Bearer <secret>`. يُحفظ في الخزنة ولا يُعاد أبدًا. |

المالكون والمسؤولون وحدهم يضيفون التكاملات. يقرأ Casama بطاقة الوكيل فورًا للتحقق من الاتصال.

### ما يحصل عليه البوت

أداة واحدة، `a2a.<name>.send`، يُكتب وصفها من وصف بطاقة الوكيل ومهاراته، بالمدخلات التالية:

| المدخل | المعنى |
| --- | --- |
| `task` | ما المطلوب فعله، مع كل ما يحتاج إليه الوكيل (مطلوب) |
| `context_id` | مواصلة محادثة سابقة مع هذا الوكيل |
| `task_id` | الرد على مهمة طلبت مزيدًا من المدخلات |

ترسل الأداة المهمة، ثم تتحقق منها كل 1.5 ثانية حتى تنتهي أو تحتاج إلى مدخلات أو تمر 10 دقائق. وتُرجع إجابة الوكيل (عناصره artifacts، أو آخر رسالة حالة له) و`context_id` للمتابعة، وتذكر إن كان الوكيل يحتاج إلى مزيد من المدخلات أو فشل أو رفض.

هذه الأداة **متوسطة الخطورة**، لذلك قد يسأل البوت قبل استخدامها مع الاستقلالية الافتراضية، مثلًا بعد أن يقرأ محتوى غير موثوق. يمكنك تغيير خطورتها مثل أي أداة من حساب مرتبط. راجع [الاستقلالية والموافقات](/guide/autonomy).

### ربط خادمَي Casama

للسماح لبوت على خادم باستخدام بوت على خادم آخر:

1. على الخادم الآخر، انشر البوت وأنشئ مفتاح API لمساحة العمل.
2. على خادمك، أضف حسابًا مرتبطًا من نوع A2A بعنوان البوت المنشور (`https://other.example.com/a2a/<bot id>`) والمفتاح كرمز الوصول.

إذا كان الطرفان شخصين يثق كل منهما بالآخر، فإن [البوتات المرتبطة](/guide/bots-together#linked-bots) أبسط: يدعو كل طرف أو يقبل في التطبيق، دون نشر أو مفاتيح. والرابط يستخدم A2A في الخلفية أيضًا، برمز مميز خاص بكل رابط بدلًا من مفتاح API لمساحة العمل، لذلك يرد البوت المرتبط على العنوان نفسه `/a2a/{bot id}` سواء كان منشورًا أم لا.

## الحدود

| العنصر | الحد |
| --- | --- |
| انتظار `SendMessage` | 55 ثانية، ثم الاستعلام بـ `GetTask` |
| حجم صفحة `ListTasks` | 100 (الافتراضي 50) |
| وصف البطاقة | 500 حرف |
| انتظار أداة الوكيل الخارجي | 10 دقائق |
| وصف الأداة من البطاقة | 1,024 حرفًا |
| أجزاء الرسالة | نص فقط، في الإدخال والإخراج |

## ذو صلة

- [MCP المستضاف](/guide/mcp): الطريقة الأخرى لاستخدام البوتات من الخارج، بالمفاتيح نفسها
- [الحسابات المرتبطة](/guide/connections): إضافة الحسابات المرتبطة وربطها
- [الاستقلالية والموافقات](/guide/autonomy)
- [بوتات تعمل معًا](/guide/bots-together)
- [HTTP API](/develop/api)
