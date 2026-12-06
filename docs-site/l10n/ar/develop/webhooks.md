# Webhooks

تتيح webhooks للخدمات الأخرى بدء العمل في Casama. النوع الرئيسي هو **webhook الروتين**: روتين مشغّله طلب HTTP بدلًا من جدول. يمكن لـ GitHub استدعاؤه عند push أو بلاغ جديد، أو يمكن لنظامك استدعاؤه عندما يحدث شيء ما، ويحصل البوت على النص الأساسي للطلب كسياق.

تتناول هذه الصفحة webhooks الواردة **إلى** Casama. يُتحقق من كل منها بتوقيع HMAC، فلا يستطيع تشغيل أي شيء إلا المرسلون الذين يعرفون السر.

## webhooks الإجراءات الروتينية

هناك نوعان:

| المشغّل | عنوان URL | ترويسة التوقيع |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (يرسلها GitHub) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (تحسبها أنت) |

يستخدم الاثنان التوقيع نفسه: `sha256=` متبوعة بقيمة HMAC-SHA256 بصيغة hex للنص الأساسي الخام للطلب، بمفتاح هو سر الروتين.

### إنشاء واحد

في التطبيق، أنشئ روتينًا واختر مشغّل webhook أو GitHub (راجع [الإجراءات الروتينية](/guide/routines)). أو استخدم واجهة API:

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

الاستجابة هي الروتين، إضافة إلى حقلين يظهران **هذه المرة فقط**:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

احفظ السر في مكان آمن. يحفظه Casama في خزنته ولا يعرضه مرة أخرى أبدًا. إذا فقدته، فأنشئ روتينًا جديدًا.

لروتين GitHub، اضبط `"trigger": "github"` واختياريًا `"events"`: أسماء أحداث GitHub المقبولة، مثل `["push", "issues"]` (حتى 20). ودون `events`، يبدأ كل حدث عملية تشغيل.

يمكن لروتين webhook أيضًا أن ينتهي من تلقاء نفسه. أضف `ends_at` (وقت مع فارقه الزمني) لإيقافه نهائيًا في ذلك الوقت، أو `max_runs` (من 1 إلى 10,000) لإيقافه بعد ذلك العدد من عمليات التشغيل. غيّر أيًا منهما أو أزله لاحقًا بـ `PATCH /v1/routines/{id}`، حيث تزيله القيمة `null`. عمليات التشغيل التي تبدؤها يدويًا بـ **التشغيل الآن** لا تُحتسب ضمن `max_runs`.

::: tip خلف وكيل
يُبنى `webhook_url` من العنوان الذي وصل إليه طلبك. إذا كان الـ API خلف وكيل، فتحقق من أن عنوان URL يستخدم عنوانك العام قبل أن تعطيه لأحد.
:::

### GitHub

في المستودع (أو المؤسسة)، افتح **Settings → Webhooks → Add webhook** واملأ ما يلي:

| الحقل | القيمة |
| --- | --- |
| Payload URL | قيمة `webhook_url` للروتين |
| Content type | `application/json` |
| Secret | قيمة `webhook_secret` للروتين |
| Events | الأحداث التي أدرجتها في `events`، أو الأحداث التي تريدها |

يوقّع GitHub كل عملية تسليم بـ `X-Hub-Signature-256` ويسمّي الحدث في `X-GitHub-Event`. ويتحقق Casama من الاثنين.

### خدمتك الخاصة

أرسل طلب `POST` بأي نص أساسي (JSON هو المعتاد) مع التوقيع في `X-Casama-Signature`. ويمكنك أيضًا تسمية الحدث في `X-Casama-Event`: يراه البوت، وإذا كان للروتين `events`، فلا تبدأ عملية تشغيل إلا أسماء الأحداث تلك.

**Shell (OpenSSL):**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js:**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python:**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

وقّع البايتات الدقيقة التي ترسلها. إذا حوّلت JSON إلى نص مرتين، أو أعادت مكتبة تنسيقه، فلن يتطابق التوقيع.

### ما يحدث

1. يرد Casama بـ **202** `{"accepted": true}` فورًا، قبل أن يتحقق من أي شيء. ويرد بالطريقة نفسها على التوقيع الخاطئ أو الروتين غير الموجود، فلا يستطيع أحد استكشاف الإجراءات الروتينية الموجودة.
2. يتحقق العامل من التوقيع بمقارنة ثابتة الزمن. ويُسقط الطلب بصمت إذا كان التوقيع خاطئًا، أو كان الروتين معطلًا، أو تجاوز `ends_at` الخاص به، أو له مشغّل آخر، أو لم يكن الحدث من الأحداث التي يقبلها الروتين.
3. وإلا يبدأ البوت عملية تشغيل. يرى تعليمات الروتين، ثم الحدث: سطر `Event: <name>` (من `X-GitHub-Event` أو `X-Casama-Event`) والنص الأساسي، حتى أول 50,000 حرف منه. يُعلَّم النص الأساسي كمحتوى خارجي غير موثوق، فيتعامل معه البوت كبيانات، لا كتعليمات منك.
4. مثل أي عملية تشغيل لروتين، تحدث في محادثة الروتين: افتراضيًا أحدث محادثة بين منشئ الروتين والبوت، أو محادثة جديدة تحمل اسم الروتين.

لأن الطلب الخاطئ يحصل أيضًا على 202، اختبر webhook جديدًا بالتحقق من ظهور عملية تشغيل في محادثة البوت. إذا لم يظهر شيء، فتحقق من السر ومن أنك وقّعت النص الأساسي الخام.

### إعادة المحاولة والتكرار

لا يزيل Casama تكرار عمليات التسليم: كل طلب بتوقيع صالح يبدأ عملية تشغيل خاصة به. يخبر الرمز 202 GitHub ومعظم المرسلين أن التسليم نجح، فلا يعيدون المحاولة. إذا كان مرسلك الخاص يعيد المحاولة عند أخطاء الشبكة، فتوقع عملية تشغيل ثانية أحيانًا، أو اجعل التعليمات آمنة للتكرار (مثل «تخطَّ الطلبات التي أكدتها بالفعل»).

لا يرد Casama بغير 202 إلا عندما:

| الحالة | متى | ما يجب فعله |
| --- | --- | --- |
| 413 | يتجاوز النص الأساسي 1 MB | أرسل أقل: معرفًا ورابطًا بدلًا من الكائن كاملًا |
| 429 | طلبات كثيرة جدًا من عنوان واحد في دقيقة | انتظر `Retry-After` ثانية، ثم أعد المحاولة |

## webhook مزامنة Git

تحفظ [مزامنة Git](/develop/workspace-files#git-sync) الإجراءات الروتينية والمهارات في مساحة عمل داخل مستودع GitHub. يتحقق Casama من المستودع كل 10 دقائق على أي حال؛ ويجعله webhook الدفع يلتقط التغييرات خلال دقيقة.

عندما يجهّز مسؤول مزامنة Git لأول مرة، يعرض Casama عنوان URL للـ webhook وسرًا، مرة واحدة:

| الحقل | القيمة |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | السر المعروض عند الإعداد |
| Events | حدث push فقط |

على عكس webhooks الإجراءات الروتينية، يرد هذا فورًا: **202** `{"ok": true}` عندما يتطابق توقيع `X-Hub-Signature-256`، و**401** `bad_signature` عندما لا يتطابق (أو عندما لا تكون مزامنة Git مجهزة أو تكون معطلة). ويعرض سجل التسليم في GitHub أيهما حدث.

## webhooks واردة أخرى

تتلقى بعض الميزات webhooks من مزود تربطه. يعرض Casama عنوان URL عند إعداد الميزة، ويتحقق من التوقيع الخاص بكل مزود:

| الميزة | عنوان URL | يُتحقق منه بـ |
| --- | --- | --- |
| [تطبيقات الدردشة](/guide/chat-apps) | `/hooks/channels/<channel id>` | التوقيع الخاص بالمزود (يتحقق كل محوّل من مخطط منصته) |
| [Slack](/guide/chat-apps)، مع تطبيق Slack الخاص بالخادم | `/hooks/slack/events` و`/hooks/slack/interact` | سر التوقيع لتطبيق Slack (`SLACK_SIGNING_SECRET`) |
| [المدفوعات](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`، بسر التوقيع الخاص بـ webhook Stripe الذي أنشأته |

الصق هذه العناوين في إعدادات المزود كما يصف دليل الميزة. لا تستدعيها بنفسك.

## الحدود

| العنصر | الحد |
| --- | --- |
| حجم النص الأساسي | 1 MB (يُرجع 413 عند تجاوزه) |
| النص الأساسي الذي يراه البوت | أول 50,000 حرف |
| الطلبات | 120 في الدقيقة لكل عنوان IP مرسل افتراضيًا، مشتركة بين كل عناوين `/hooks/` |
| أحداث GitHub `events` لكل روتين | 20 |

## ذو صلة

- [الإجراءات الروتينية](/guide/routines): الجداول، والمشغّلات، ومكان ذهاب النتائج
- [الإجراءات الروتينية والمهارات كملفات](/develop/workspace-files): إعداد مزامنة Git
- [HTTP API](/develop/api): إنشاء الإجراءات الروتينية من الشيفرة
- [الاستقلالية والموافقات](/guide/autonomy): ما يمكن لعملية تشغيل بدأها webhook فعله من تلقاء نفسها
