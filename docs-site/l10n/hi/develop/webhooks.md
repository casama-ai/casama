# वेबहुक

वेबहुक दूसरी सर्विस को Casama में काम शुरू करने देते हैं। मुख्य प्रकार **रूटीन वेबहुक** है: ऐसा रूटीन जिसका ट्रिगर शेड्यूल की जगह HTTP अनुरोध है। GitHub उसे किसी पुश या नए इश्यू पर बुला सकता है, या आपका अपना सिस्टम कुछ होने पर, और बॉट को अनुरोध की बॉडी संदर्भ के रूप में मिलती है।

यह पेज **Casama में आने वाले** वेबहुक के बारे में है। हर एक HMAC सिग्नेचर से जाँचा जाता है, इसलिए सिर्फ़ वही भेजने वाले कुछ शुरू कर सकते हैं जो सीक्रेट जानते हैं।

## रूटीन वेबहुक

दो प्रकार हैं:

| ट्रिगर | URL | सिग्नेचर हेडर |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (GitHub भेजता है) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (आप खुद निकालते हैं) |

दोनों एक ही सिग्नेचर इस्तेमाल करते हैं: `sha256=` के बाद कच्ची अनुरोध बॉडी का हेक्स HMAC-SHA256, रूटीन के सीक्रेट की कुंजी से।

### एक बनाएँ

ऐप में रूटीन बनाएँ और वेबहुक या GitHub ट्रिगर चुनें ([रूटीन](/guide/routines) देखें)। या API इस्तेमाल करें:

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

जवाब रूटीन है, साथ में दो फ़ील्ड जो **सिर्फ़ इसी एक बार** दिखते हैं:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

सीक्रेट को कहीं सुरक्षित रखें। Casama उसे अपने वॉल्ट में रखता है और दोबारा नहीं दिखाता। खो जाए तो नया रूटीन बनाएँ।

GitHub रूटीन के लिए `"trigger": "github"` सेट करें और चाहें तो `"events"` भी: वे GitHub इवेंट नाम जो मंज़ूर करने हैं, जैसे `["push", "issues"]` (ज़्यादा से ज़्यादा 20)। `events` के बिना हर इवेंट रन शुरू करता है।

वेबहुक रूटीन अपने आप ख़त्म भी हो सकता है। उसे उस समय हमेशा के लिए बंद करने के लिए `ends_at` (ऑफ़सेट के साथ समय) जोड़ें, या उतने रन के बाद बंद करने के लिए `max_runs` (1 से 10,000)। दोनों में से किसी को बाद में `PATCH /v1/routines/{id}` से बदलें या हटाएँ, जहाँ `null` उसे हटाता है। **अभी चलाएँ** से हाथ से शुरू किए रन `max_runs` में नहीं गिने जाते।

::: tip प्रॉक्सी के पीछे
`webhook_url` उस पते से बनता है जहाँ आपका अनुरोध पहुँचा। अगर API प्रॉक्सी के पीछे है, तो URL देने से पहले जाँच लें कि वह आपका पब्लिक पता इस्तेमाल करता है।
:::

### GitHub

रिपॉज़िटरी (या ऑर्गनाइज़ेशन) में **Settings → Webhooks → Add webhook** खोलें और भरें:

| फ़ील्ड | मान |
| --- | --- |
| Payload URL | रूटीन का `webhook_url` |
| Content type | `application/json` |
| Secret | रूटीन का `webhook_secret` |
| Events | जो आपने `events` में बताए, या जो आप चाहते हैं |

GitHub हर डिलीवरी को `X-Hub-Signature-256` से साइन करता है और इवेंट का नाम `X-GitHub-Event` में बताता है। Casama दोनों जाँचता है।

### आपकी अपनी सर्विस

किसी भी बॉडी के साथ `POST` भेजें (JSON आम है) और सिग्नेचर `X-Casama-Signature` में। आप इवेंट का नाम `X-Casama-Event` में भी बता सकते हैं: बॉट उसे देखता है, और रूटीन में `events` हों तो सिर्फ़ वही इवेंट नाम रन शुरू करते हैं।

**शेल (OpenSSL):**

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

जो ठीक-ठीक बाइट भेजते हैं, उन्हीं को साइन करें। अगर आप JSON को दो बार सीरियलाइज़ करें, या कोई लाइब्रेरी उसका फ़ॉर्मैट बदल दे, तो सिग्नेचर मेल नहीं खाएगा।

### क्या होता है

1. Casama कुछ भी जाँचने से पहले तुरंत **202** `{"accepted": true}` जवाब देता है। गलत सिग्नेचर या ऐसे रूटीन के लिए जो है ही नहीं, वह यही जवाब देता है, ताकि कोई यह टटोल न सके कि कौन-से रूटीन मौजूद हैं।
2. वर्कर सिग्नेचर को कॉन्स्टेंट-टाइम तुलना से जाँचता है। अगर सिग्नेचर गलत हो, रूटीन बंद हो, अपने `ends_at` से आगे निकल गया हो या उसका ट्रिगर दूसरा हो, या इवेंट वह न हो जो रूटीन मंज़ूर करता है, तो अनुरोध चुपचाप छोड़ दिया जाता है।
3. नहीं तो बॉट रन शुरू करता है। वह रूटीन के निर्देश देखता है, फिर इवेंट: `Event: <name>` लाइन (`X-GitHub-Event` या `X-Casama-Event` से) और बॉडी, पहले 50,000 अक्षर तक। बॉडी पर बाहरी अविश्वसनीय सामग्री का निशान लगता है, इसलिए बॉट उसे डेटा मानता है, आपके निर्देश नहीं।
4. किसी भी रूटीन रन की तरह यह रूटीन की बातचीत में होता है: डिफ़ॉल्ट रूप से रूटीन बनाने वाले और बॉट के बीच की सबसे नई चैट, या रूटीन के नाम पर नई चैट।

चूँकि गलत अनुरोध को भी 202 मिलता है, नए वेबहुक को टेस्ट करने के लिए देखें कि बॉट की चैट में रन दिखता है। कुछ न दिखे तो सीक्रेट जाँचें और यह भी कि आपने कच्ची बॉडी साइन की थी।

### रीट्राई और दोहराव

Casama डिलीवरी में दोहराव नहीं हटाता: सही सिग्नेचर वाला हर अनुरोध अपना रन शुरू करता है। 202 GitHub और ज़्यादातर भेजने वालों को बताता है कि डिलीवरी सफल रही, इसलिए वे उसे दोबारा नहीं भेजते। अगर आपका अपना भेजने वाला नेटवर्क एरर पर रीट्राई करता है, तो कभी-कभार दूसरे रन की उम्मीद रखें, या निर्देशों को दोहराने पर सुरक्षित बनाएँ (जैसे “जिन ऑर्डर की पुष्टि हो चुकी है उन्हें छोड़ दें”)।

Casama 202 के अलावा कुछ और जवाब सिर्फ़ तब देता है जब:

| स्टेटस | कब | क्या करें |
| --- | --- | --- |
| 413 | बॉडी 1 MB से ज़्यादा है | कम भेजें: पूरे ऑब्जेक्ट की जगह एक ID और एक लिंक |
| 429 | एक पते से एक मिनट में बहुत ज़्यादा अनुरोध | `Retry-After` सेकंड रुकें, फिर रीट्राई करें |

## Git सिंक वेबहुक

[Git सिंक](/develop/workspace-files#git-sync) वर्कस्पेस के रूटीन और स्किल को GitHub रिपॉज़िटरी में रखता है। Casama वैसे भी रिपॉज़िटरी हर 10 मिनट में जाँचता है; पुश वेबहुक से वह बदलाव एक मिनट के अंदर उठा लेता है।

जब कोई एडमिन पहली बार Git सिंक सेट करता है, तो Casama एक बार वेबहुक URL और सीक्रेट दिखाता है:

| फ़ील्ड | मान |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | सेटअप पर दिखाया गया सीक्रेट |
| Events | सिर्फ़ पुश इवेंट |

रूटीन वेबहुक के उलट, यह तुरंत जवाब देता है: जब `X-Hub-Signature-256` सिग्नेचर मेल खाए तब **202** `{"ok": true}`, और जब न खाए (या Git सिंक सेट न हो या बंद हो) तब **401** `bad_signature`। GitHub का डिलीवरी लॉग दिखाता है कि कौन-सा।

## दूसरे इनबाउंड वेबहुक

कुछ फ़ीचर उस प्रोवाइडर से वेबहुक पाते हैं जिसे आप कनेक्ट करते हैं। फ़ीचर सेट करते समय Casama URL दिखाता है, और हर प्रोवाइडर का अपना सिग्नेचर जाँचता है:

| फ़ीचर | URL | किससे जाँचा जाता है |
| --- | --- | --- |
| [चैट ऐप](/guide/chat-apps) | `/hooks/channels/<channel id>` | प्रोवाइडर का अपना सिग्नेचर (हर एडैप्टर अपने प्लेटफ़ॉर्म की योजना जाँचता है) |
| [Slack](/guide/chat-apps), सर्वर के अपने Slack ऐप के साथ | `/hooks/slack/events` और `/hooks/slack/interact` | Slack ऐप का साइनिंग सीक्रेट (`SLACK_SIGNING_SECRET`) |
| [भुगतान](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, आपके बनाए Stripe वेबहुक के साइनिंग सीक्रेट के साथ |

इन URL को प्रोवाइडर की सेटिंग में वैसे पेस्ट करें जैसे फ़ीचर की गाइड बताती है। आप इन्हें खुद कॉल नहीं करते।

## सीमाएँ

| क्या | सीमा |
| --- | --- |
| बॉडी का आकार | 1 MB (उससे ऊपर 413) |
| बॉट को दिखने वाली बॉडी | पहले 50,000 अक्षर |
| अनुरोध | डिफ़ॉल्ट रूप से भेजने वाले के IP पते पर प्रति मिनट 120, सभी `/hooks/` URL के लिए साझा |
| हर रूटीन के GitHub `events` | 20 |

## संबंधित

- [रूटीन](/guide/routines): शेड्यूल, ट्रिगर और नतीजे कहाँ जाते हैं
- [फ़ाइलों के रूप में रूटीन और स्किल](/develop/workspace-files): Git सिंक का सेटअप
- [HTTP API](/develop/api): कोड से रूटीन बनाना
- [आज़ादी और मंज़ूरियाँ](/guide/autonomy): वेबहुक से शुरू हुआ रन अपने आप क्या कर सकता है
