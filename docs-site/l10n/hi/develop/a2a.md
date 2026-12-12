# Agent-to-Agent (A2A)

[A2A](https://a2a-protocol.org) एक ओपन प्रोटोकॉल है, जिससे AI एजेंट एक-दूसरे को काम सौंपते हैं। Casama इसे दोनों तरफ़ से बोलता है:

- **बॉट पब्लिश करें**, ताकि बाहर के एजेंट (किसी दूसरी कंपनी का असिस्टेंट, आपका अपना एजेंट फ़्रेमवर्क, कोई स्क्रिप्ट) उसे काम दे सकें।
- **बाहर के एजेंट को कॉल करें**, किसी बॉट से, किसी भी दूसरे टूल की तरह।

Casama A2A वर्शन 1.0 को अपनी JSON-RPC बाइंडिंग पर लागू करता है: `/.well-known/agent-card.json` पर एजेंट कार्ड, `SendMessage`, `GetTask`, `CancelTask` और `ListTasks` मेथड, और टेक्स्ट संदेश। स्ट्रीमिंग और पुश नोटिफ़िकेशन अभी नहीं मिलते; एजेंट कार्ड भी यही बताता है।

## बॉट पब्लिश करें

पब्लिश करना तब तक बंद रहता है जब तक आप दो स्टेप में उसे चालू न करें:

1. **वर्कस्पेस के लिए A2A चालू करें।** ओनर या एडमिन वर्कस्पेस सेटिंग्स में **Agent-to-Agent (A2A)** चालू करता है, या `PATCH /v1/orgs/{id}/settings` से `a2a_enabled` सेट करता है। इसे बाद में बंद करने पर हर बॉट अनपब्लिश हो जाता है।
2. **बॉट पब्लिश करें।** जो व्यक्ति बॉट को मैनेज करता है, वह उसकी सेटिंग्स में **A2A एजेंट के रूप में पब्लिश करें** चालू करता है, या API कॉल करता है:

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

   वर्कस्पेस की स्विच बंद होने पर पब्लिश करने का जवाब 409 `a2a_off` आता है। `GET /v1/bots/{id}/a2a` वही स्थिति पढ़ता है। पब्लिश और अनपब्लिश ऑडिट लॉग में दर्ज होते हैं।

### वर्कस्पेस API कुंजी बनाएँ

कॉल करने वाले **वर्कस्पेस API कुंजी** से ऑथेंटिकेट करते हैं, वही `ksk_...` कुंजियाँ जो [होस्टेड MCP एंडपॉइंट](/guide/mcp) इस्तेमाल करता है। ओनर या एडमिन वर्कस्पेस सेटिंग्स में **AI ऐप्स कनेक्ट करें** के तहत, या API से एक बनाता है:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

जवाब की `key` सिर्फ़ एक बार दिखती है। कुंजी रद्द करने के लिए `DELETE /v1/orgs/{id}/mcp-keys/{key_id}` इस्तेमाल करें।

कुंजी **उस व्यक्ति के रूप में काम करती है जिसने उसे बनाया**, सिर्फ़ उसी वर्कस्पेस में। इसलिए उससे भेजा गया टास्क उस व्यक्ति के संदेश की तरह चलता है: बॉट की सामान्य मंज़ूरियों, बजट और एक्शन नियमों के साथ, ऑडिट लॉग में दर्ज होकर, और सिर्फ़ उन बॉट पर जिन्हें वह व्यक्ति इस्तेमाल कर सकता है। जब वह व्यक्ति वर्कस्पेस छोड़ देता है, तो कुंजी काम करना बंद कर देती है।

::: tip
कुंजियाँ ऐसे खाते से बनाएँ जिसकी पहुँच उतनी हो जितनी कॉल करने वाले को चाहिए, और हर कॉल करने वाले को उसकी अपनी कुंजी दें, ताकि एक को रद्द करने से बाकी न टूटें।
:::

### एजेंट कार्ड

पब्लिश किए गए बॉट का कार्ड पब्लिक होता है (उसमें कुछ भी सीक्रेट नहीं रखा जाता), इसलिए कोई भी A2A क्लाइंट उसे खोज सकता है:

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

डिस्क्रिप्शन बॉट के निर्देशों की शुरुआत होती है (500 अक्षर तक), इसलिए निर्देशों की पहली लाइनें बाहर के पाठकों को ध्यान में रखकर लिखें। जो बॉट पब्लिश नहीं है, वह 404 देता है।

## बॉट को टास्क भेजें

हर कॉल `/a2a/{bot id}` पर एक JSON-RPC 2.0 `POST` है, जिसमें कुंजी बियरर टोकन के रूप में जाती है। `A2A-Version` हेडर वैकल्पिक है; भेजें तो वह `1` या `1.x` होना चाहिए।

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

- संदेश में `role: "ROLE_USER"` और `text` वाला कम से कम एक पार्ट चाहिए। टेक्स्ट पार्ट जोड़ दिए जाते हैं; दूसरी तरह के पार्ट अनदेखे रह जाते हैं।
- टास्क बॉट के साथ एक बातचीत में रन बन जाता है, जिसे कुंजी वाला व्यक्ति बनाता है, इसलिए वह ऐप में किसी भी दूसरी चैट की तरह दिखता है।
- **डिफ़ॉल्ट रूप से ब्लॉकिंग।** कॉल 55 सेकंड तक इंतज़ार करती है कि बॉट काम पूरा करे या उसे मंज़ूरी की ज़रूरत पड़े। अगर वह अब भी काम कर रहा हो, तो आपको टास्क उसकी मौजूदा स्थिति में मिलता है; `GetTask` से पूछते रहें। टास्क तुरंत वापस पाने के लिए `params` में `"configuration": {"returnImmediately": true}` दें।
- **फ़ॉलो-अप।** उसी बातचीत को आगे बढ़ाने के लिए अपने अगले संदेश में किसी टास्क का `contextId` भेजें (यह UUID होना चाहिए), ताकि बॉट को याद रहे कि आपने क्या बात की थी। या उस टास्क की बातचीत आगे बढ़ाने के लिए `taskId` भेजें।

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

नतीजा टास्क ही होता है। स्थिति `TASK_STATE_COMPLETED` होने पर जवाब `answer` नाम के आर्टिफ़ैक्ट और आख़िरी स्टेटस संदेश के रूप में आता है।

| Casama रन की स्थिति | टास्क की स्थिति |
| --- | --- |
| कतार में | `TASK_STATE_SUBMITTED` |
| चल रहा है, मंज़ूरी का इंतज़ार, किसी के कंट्रोल लेने का इंतज़ार | `TASK_STATE_WORKING` |
| पूरा हुआ | `TASK_STATE_COMPLETED` |
| नाकाम | `TASK_STATE_FAILED` |
| रद्द किया गया | `TASK_STATE_CANCELED` |

जब बॉट किसी स्टेप की मंज़ूरी के लिए अपने ओनर का इंतज़ार करता है, तो स्थिति `TASK_STATE_WORKING` ही रहती है और स्टेटस संदेश “Waiting for the bot's owner to approve a step.” होता है। मंज़ूरियाँ Casama में दी जाती हैं, A2A पर नहीं।

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

रन रद्द करता है और टास्क को `TASK_STATE_CANCELED` के रूप में लौटाता है। जो टास्क पहले ही ख़त्म हो चुका है, उस पर एरर `-32002` आता है।

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

`{"tasks": [...], "nextPageToken": ""}` लौटाता है: आपकी कुंजी वाले व्यक्ति ने इस बॉट को जो टास्क भेजे, सबसे नए पहले, चाहें तो सिर्फ़ किसी एक `contextId` वाले। `pageSize` 1 से 100 तक है (डिफ़ॉल्ट 50)। आगे के पेज नहीं होते।

### एरर

एरर JSON-RPC एरर के रूप में आते हैं:

| कोड | HTTP स्टेटस | मतलब |
| --- | --- | --- |
| `-32600` | 404 | इस ID का कोई पब्लिश किया हुआ बॉट नहीं है |
| `-32600` | 401 | कुंजी गायब है, रद्द हो चुकी है या गलत है, या किसी दूसरे वर्कस्पेस की कुंजी है |
| `-32600` | 403 | कुंजी वाला व्यक्ति इस बॉट को इस्तेमाल नहीं कर सकता |
| `-32600` | 200 | मान्य JSON-RPC अनुरोध नहीं है |
| `-32700` | 200 | बॉडी JSON नहीं है |
| `-32601` | 200 | अनजान मेथड |
| `-32602` | 200 | गलत पैरामीटर, जैसे `ROLE_USER` या टेक्स्ट के बिना संदेश |
| `-32001` | 200 | टास्क नहीं मिला (या वह आपका नहीं है) |
| `-32002` | 200 | टास्क पहले ही ख़त्म हो चुका है और रद्द नहीं किया जा सकता |
| `-32009` | 200 | `A2A-Version` समर्थित नहीं है |
| `-32603` | 200 | सर्वर पर कुछ नाकाम हुआ |

## बॉट से बाहर के एजेंट को कॉल करें

JSON-RPC इंटरफ़ेस वाला A2A 1.0 एजेंट कार्ड पब्लिश करने वाला कोई भी एजेंट आपके बॉट के लिए टूल बन सकता है, किसी दूसरे Casama सर्वर के बॉट भी।

**ऐप में:** **AI एजेंट (A2A)** तरह का कनेक्शन जोड़ें, एजेंट का पता या उसके एजेंट कार्ड का URL डालें, और ज़रूरत हो तो उसका एक्सेस टोकन भी। फिर कनेक्शन को उन बॉट से जोड़ें जिन्हें उसे इस्तेमाल करना है।

**API से:** `kind: "a2a"` के साथ एक इंटीग्रेशन बनाएँ, फिर उसे किसी बॉट से जोड़ें:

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

| फ़ील्ड | मतलब |
| --- | --- |
| `name` | छोटे अंग्रेज़ी अक्षर, अंक और `_`, जो अक्षर से शुरू हो, 40 अक्षर तक |
| `config.url` | एजेंट का पता (Casama उसमें `/.well-known/agent-card.json` जोड़ देता है) या उसके एजेंट कार्ड का पूरा URL (`.json` पर ख़त्म) |
| `secret` | वैकल्पिक। `Authorization: Bearer <secret>` के रूप में भेजा जाता है। वॉल्ट में रखा जाता है, कभी लौटाया नहीं जाता। |

इंटीग्रेशन सिर्फ़ ओनर और एडमिन जोड़ सकते हैं। कनेक्शन जाँचने के लिए Casama एजेंट कार्ड तुरंत पढ़ लेता है।

### बॉट को क्या मिलता है

एक टूल, `a2a.<name>.send`, जिसका वर्णन एजेंट कार्ड के डिस्क्रिप्शन और स्किल से बनता है, इन इनपुट के साथ:

| इनपुट | मतलब |
| --- | --- |
| `task` | क्या करना है, वह सब कुछ देकर जो एजेंट को चाहिए (ज़रूरी) |
| `context_id` | इस एजेंट के साथ पहले की बातचीत आगे बढ़ाएँ |
| `task_id` | ऐसे टास्क का जवाब दें जिसने और इनपुट माँगा था |

टूल टास्क भेजता है, फिर हर 1.5 सेकंड में उसे जाँचता है, जब तक वह ख़त्म न हो, इनपुट न माँगे, या 10 मिनट न बीत जाएँ। वह एजेंट का जवाब (उसके आर्टिफ़ैक्ट, या उसका आख़िरी स्टेटस संदेश) और फ़ॉलो-अप के लिए `context_id` लौटाता है, और बताता है कि एजेंट को और इनपुट चाहिए, वह नाकाम रहा या उसने मना कर दिया।

यह टूल **मध्यम जोखिम** वाला है, इसलिए डिफ़ॉल्ट आज़ादी के स्तर पर बॉट इसे इस्तेमाल करने से पहले पूछ सकता है, जैसे अनजान कंटेंट पढ़ने के बाद। इसका जोखिम स्तर किसी भी कनेक्शन के टूल की तरह बदला जा सकता है। [आज़ादी और मंज़ूरियाँ](/guide/autonomy) देखें।

### दो Casama सर्वर जोड़ें

एक सर्वर के बॉट को दूसरे सर्वर का बॉट इस्तेमाल करने देने के लिए:

1. दूसरे सर्वर पर बॉट पब्लिश करें और वर्कस्पेस API कुंजी बनाएँ।
2. अपने सर्वर पर, पब्लिश किए बॉट के पते (`https://other.example.com/a2a/<bot id>`) और एक्सेस टोकन के रूप में कुंजी के साथ A2A कनेक्शन जोड़ें।

जो दो लोग एक-दूसरे पर भरोसा करते हैं, उनके लिए [लिंक किए बॉट](/guide/bots-together#linked-bots) आसान हैं: दोनों तरफ़ ऐप में इनवाइट करें या स्वीकार करें, पब्लिश करने या कुंजियों की ज़रूरत नहीं। लिंक भी अंदर से A2A बोलता है, वर्कस्पेस API कुंजी की जगह अपने हर-लिंक वाले टोकन के साथ, इसलिए लिंक किया बॉट उसी `/a2a/{bot id}` पते पर जवाब देता है, पब्लिश हो या न हो।

## सीमाएँ

| क्या | सीमा |
| --- | --- |
| `SendMessage` का इंतज़ार | 55 सेकंड, फिर `GetTask` से पूछें |
| `ListTasks` का पेज साइज़ | 100 (डिफ़ॉल्ट 50) |
| कार्ड का डिस्क्रिप्शन | 500 अक्षर |
| बाहरी एजेंट टूल का इंतज़ार | 10 मिनट |
| कार्ड से टूल का डिस्क्रिप्शन | 1,024 अक्षर |
| संदेश के पार्ट | सिर्फ़ टेक्स्ट, आने और जाने दोनों में |

## संबंधित

- [होस्टेड MCP](/guide/mcp): बाहर से बॉट इस्तेमाल करने का दूसरा तरीका, उन्हीं कुंजियों के साथ
- [कनेक्शन](/guide/connections): कनेक्शन जोड़ें और बॉट से जोड़ें
- [आज़ादी और मंज़ूरियाँ](/guide/autonomy)
- [साथ काम करते बॉट](/guide/bots-together)
- [HTTP API](/develop/api)
