# HTTP API

Casama ऐप जो कुछ भी करते हैं, वह एक ही HTTP API से होकर जाता है, और आप भी उसे कॉल कर सकते हैं: शेल स्क्रिप्ट, बैकएंड सर्विस या अपने ऐप से। यह पेज बताता है कि हर रिक्वेस्ट में क्या समान है (ऑथेंटिकेशन, एरर, रेट लिमिट, आइडेम्पोटेंसी) और बॉट के काम को लाइव कैसे फ़ॉलो करें। हर एंडपॉइंट और स्कीमा के लिए [API रेफ़रेंस](/api/) देखें।

रूट `packages/contracts` में Zod स्कीमा के रूप में एक बार परिभाषित हैं, और OpenAPI डॉक्यूमेंट उन्हीं से बनता है। इसलिए रेफ़रेंस, Dart क्लाइंट और सर्वर कभी अलग नहीं पड़ सकते।

## बेस URL और वर्शनिंग

अपने सर्वर का API पता इस्तेमाल करें, जैसे `https://casama.example.com`। हर रूट `/v1` के नीचे है:

```sh
curl https://casama.example.com/v1/config
```

| पाथ | यह क्या है |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | इस सर्वर का OpenAPI 3.1 डॉक्यूमेंट |
| `/docs` | उसी डॉक्यूमेंट से बना इंटरैक्टिव रेफ़रेंस |
| `/healthz` | प्रोसेस चलते रहने तक `{"status":"ok"}` |
| `/readyz` | डेटाबेस और दूसरी निर्भरताएँ जवाब दें तो 200, न दें तो 503 |

`/v1` प्रीफ़िक्स सिर्फ़ ऐसे बदलावों पर बदलता है जो पुराने को तोड़ते हैं। `/v1` के भीतर नए फ़ील्ड, एंडपॉइंट और इवेंट टाइप कभी भी आ सकते हैं, इसलिए जो फ़ील्ड आप नहीं जानते उन्हें अनदेखा करें। सर्वर का वर्शन `GET /v1/config` के `api_version` में और `/openapi.json` के `info.version` में है।

## पब्लिक कॉन्फ़िगरेशन

`GET /v1/config` के लिए साइन-इन नहीं चाहिए। यह क्लाइंट को API पते के अलावा वह सब बताता है जो उसे चाहिए:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| फ़ील्ड | मतलब |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | कहाँ और कैसे साइन इन करना है (नीचे देखें) |
| `billing_enabled` | इस सर्वर पर प्लान और पेवॉल लागू हैं या नहीं |
| `default_models` | हर मॉडल प्रोवाइडर के लिए डिफ़ॉल्ट मॉडल ID |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` या `max` |
| `signup_proofs` | नए खाते को जो प्रूफ़ साथ रखने हों, अगर कोई हों: `app_check`, `pow` |
| `chatgpt_sign_in` | लोग यहाँ ChatGPT प्लान कनेक्ट कर सकते हैं या नहीं |
| `wallpapers_enabled` | वॉलपेपर फ़ोटो सर्च उपलब्ध है या नहीं |
| `trace_url_template` | जहाँ रन का ट्रेस खुलता है, जिसमें `{trace_id}` होता है, या `null` |
| `server_voice` | वे वॉइस फ़ीचर जिन्हें सर्वर की अपनी कुंजियाँ कवर करती हैं: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | वे Google क्लाइंट ID जिन्हें Auth मानता है, ऐप में Google की अपनी साइन-इन शीट के लिए |
| `sign_in_codes` | यह सर्वर स्कैन-टू-साइन-इन कोड बनाता है या नहीं (नीचे देखें) |
| `signups_open` | जब यहाँ नए खाते नहीं बन सकते तो `false`, इसलिए क्लाइंट को सिर्फ़ साइन-इन दिखाना चाहिए |
| `signups_by_invitation` | नए खाते सिर्फ़ उन ईमेल पतों के लिए हैं या नहीं जिन्हें इस सर्वर पर किसी ने इनवाइट किया है। Casama Cloud का साइन-अप गेट चालू होने पर भी `true` |
| `signup_gate` | सिर्फ़ तब जब Casama Cloud का गेट चालू हो: `{ "mode": "invite_only", "waitlist_url": "…" }`। बाकी समय मौजूद नहीं |

`default_reasoning_effort` के बाद वाले फ़ील्ड वैकल्पिक हैं और कुछ सर्वर पर गायब हो सकते हैं।

## ऑथेंटिकेशन

API बियरर टोकन के रूप में **Supabase एक्सेस टोकन** (एक JWT) मानता है:

```http
Authorization: Bearer eyJhbGciOi...
```

यह `/v1/config` में बताए Supabase Auth सर्वर पर साइन इन करके मिलता है। Casama अपना साइन-इन एंडपॉइंट नहीं चलाता; वह टोकन का सिग्नेचर जाँचता है और `aud=authenticated` और `role=authenticated` माँगता है।

### ईमेल और पासवर्ड से साइन इन करें

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

जवाब में `access_token`, `refresh_token` और `expires_in` (सेकंड में) होते हैं। एक्सेस टोकन Casama को भेजें। उसके ख़त्म होने से पहले, रिफ़्रेश टोकन देकर नया जोड़ा लें:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

ये Supabase Auth के मानक एंडपॉइंट हैं, इसलिए कोई भी Supabase क्लाइंट लाइब्रेरी भी काम करती है। [Dart SDK](/develop/sdk) और [CLI](/develop/cli) साइन-इन और रिफ़्रेश आपके लिए संभालते हैं, मैजिक-लिंक कोड और टू-स्टेप साइन-इन समेत।

::: tip टू-स्टेप साइन-इन
वर्कस्पेस अपने ओनर और एडमिन के लिए टू-स्टेप साइन-इन ज़रूरी कर सकता है। सिर्फ़ पासवर्ड से साइन-इन का टोकन बाकी सब के लिए अब भी काम करता है, पर उस वर्कस्पेस में एडमिन के काम `mfa_required` कोड के साथ 403 देते हैं, जब तक आप दूसरा फ़ैक्टर वेरिफ़ाई न करें (एक `aal2` सेशन)।
:::

### वर्कस्पेस API कुंजियों का क्या?

वर्कस्पेस API कुंजियाँ (`ksk_...`, जो एडमिन वर्कस्पेस सेटिंग्स में बनाते हैं) `/v1` पर काम नहीं करतीं। वे [होस्टेड MCP एंडपॉइंट](/guide/mcp) और [agent-to-agent](/develop/a2a) कॉल के लिए हैं। REST API को कॉल करने वाली स्क्रिप्ट के लिए किसी व्यक्ति के रूप में साइन इन करें (अलग से बनाया खाता अच्छा रहता है) और टोकन को ऊपर दिखाए तरीके से रिफ़्रेश करें।

### बिना टोकन वाले एंडपॉइंट

कुछ एंडपॉइंट को बियरर टोकन नहीं चाहिए:

- `GET /v1/config`, `GET /v1/app-config` (ओनर की [रिमोट ऐप सेटिंग](/self-hosting/operations#remote-app-settings)) और `GET /v1/signup/challenge`
- `GET /v1/join/preview` और `GET /v1/referral/preview`, जो जुड़ने से पहले दिखाते हैं कि इनवाइट क्या खोलता है
- [वेटलिस्ट रूट](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, जो स्कैन किए गए साइन-इन कोड के बदले वन-टाइम साइन-इन टोकन देता है
- `/healthz` और `/readyz`
- `/hooks/` के तहत आने वाले [वेबहुक](/develop/webhooks), जो इसके बजाय सिग्नेचर जाँचते हैं

दो WebSocket एंडपॉइंट बियरर टोकन की जगह अपने टोकन लेकर चलते हैं: कंप्यूटर का लाइव व्यू (`GET /v1/computers/{id}/stream`, `POST /v1/computers/{id}/stream-session` से मिले टोकन के साथ) और डेस्कटॉप ऐप का कंप्यूटर कनेक्शन (`GET /v1/local-computer/connect`)।

### कोड से दूसरे डिवाइस में साइन इन करें

जब `/v1/config` में `sign_in_codes` `true` हो, तो साइन इन किया हुआ क्लाइंट `POST /v1/auth/pairing-codes` से वन-टाइम कोड बना सकता है और उसे QR कोड के रूप में दिखा सकता है। दूसरा डिवाइस स्कैन किया कोड `POST /v1/auth/pairing-codes/redeem` पर भेजता है और बदले में वन-टाइम साइन-इन टोकन पाता है। ऐप इसका इस्तेमाल [Casama Link](/guide/casama-link) से पहुँचे सर्वर में फ़ोन को साइन इन करने के लिए करते हैं।

## वेटलिस्ट (Casama Cloud)

Casama Cloud नए खाते सिर्फ़ इनवाइट से ले सकता है। नीचे के रूट सिर्फ़ वहीं हैं। वेटलिस्ट के बिना सर्वर, जैसे सेल्फ़-होस्टेड, इन सबका जवाब 404 `waitlist_off` से देता है। गेट चालू रहने पर `GET /v1/config` में `signup_gate` और `signups_by_invitation: true` होते हैं।

साइन आउट। पहले दो के लिए साइन-अप पज़ल हल करना ज़रूरी है (`GET /v1/signup/challenge` देखें):

| रूट | यह क्या करता है | एरर |
| --- | --- | --- |
| `POST /v1/waitlist` | वेटलिस्ट में ईमेल पता जोड़ता है। कोई ईमेल नहीं भेजता। हर पते के लिए एक जैसा जवाब देता है | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | किसी ईमेल पते के लिए इनवाइट कोड क्लेम करता है, जिसके बाद वह किसी भी साइन-इन तरीके से साइन अप कर सकता है। `email` लेता है, या उसकी जगह Apple या Google का ID टोकन (नीचे) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, और जब Apple या Google की कुंजियाँ न मिल सकें तब 503 |
| `GET /v1/invites/preview?code=` | बताता है कि इनवाइट कोड क्या है और उसमें कोई इनवाइट बचा है या नहीं | 404, 429 |
| `POST /v1/waitlist/leave` | किसी पते को वेटलिस्ट से हटाता है, उसके “You're in” ईमेल के टोकन के साथ | 400, 404, 429 |

कोड सदस्य का 6 अक्षर का कोड, कैंपेन कोड, “You're in” ईमेल का वन-टाइम कोड (`XXXX-XXXX`, एक और पते के लिए चलता है), या इनवाइट लिंक होता है। जवाब में `kind` `personal`, `campaign` या `one_time` होता है।

**ID टोकन के साथ।** Apple से साइन इन और Google की अपनी साइन-इन शीट के लिए, `email` की जगह ID टोकन भेजें, और उसके अंदर का पता अंदर आने दिया जाता है। इसी तरह Apple के “Hide My Email” पते को इनवाइट मिलता है। फिर उसी टोकन से साइन इन करें।

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

सर्वर टोकन का सिग्नेचर Apple या Google की पब्लिश की गई कुंजियों से, उसका इश्यूअर, उसकी एक्सपायरी और उसका ऑडिएंस (Auth जिन क्लाइंट ID को मानता है उनमें से एक: Apple के लिए `APPLE_SIGNIN_APP_ID` और `APPLE_SIGNIN_SERVICES_ID`, Google के लिए `GOOGLE_AUTH_CLIENT_ID`) जाँचता है। जब टोकन में `nonce` क्लेम हो, तो रॉ नॉन्स को `token_nonce` के रूप में भेजें: क्लेम उसका हेक्स में SHA-256 होना चाहिए, जैसा Auth जाँचता है। Google का पता वेरिफ़ाइड होना चाहिए।

**साइन-अप के समय।** साइन-अप अपने यूज़र मेटाडेटा में कोड ले जा सकता है, और साइन-अप हुक उसे उसी जगह, उसी तरह साइन-अप के पते के लिए क्लेम कर लेता है। supabase-js या supabase_flutter में यह `options.data.invite_code` है (`data: { "invite_code": "SHOWHN-DEC8" }`)। इस्तेमाल हो चुका कोड पते को वेटलिस्ट में डाल देता है और साइन-अप उसी आम वाक्य के साथ मना हो जाता है। ईमेल साइन-अप को फिर भी अपना `signup_proof` चाहिए, और कोड इस्तेमाल होने से पहले प्रूफ़ जाँचा जाता है।

सिर्फ़ इंस्टेंस ओनर के लिए:

| रूट | यह क्या करता है | एरर |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | संख्याएँ, गेट, रोज़ के बैच का आख़िरी दिन (`stats.last_batch`) और एंट्री का एक पेज | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | चुनी हुई एंट्री, या अगले N को अंदर आने देता है। वे तब अंदर आते हैं जब उनके “You're in” ईमेल निकलते हैं, दिन की संख्या से ज़्यादा कभी नहीं | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | पतों को हाथ से अंदर आने देता है | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | एंट्री हटाता है। हटाया गया पता अब साइन अप नहीं कर सकता | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | साइन-अप गेट पढ़ता है | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | गेट चालू या बंद करता है और उसका खुलने का समय और संख्याएँ सेट करता है। छोड़े गए फ़ील्ड अपना मान रखते हैं। 15 सेकंड के भीतर असर होता है | 400, 401, 403, 404 |

**रोज़ का बैच।** `daily_admit` के 0 से ऊपर होने पर, रोज़ `batch_hour_utc` (UTC, डिफ़ॉल्ट 15) से एक बार वर्कर वेटलिस्ट से `daily_admit` तक लोग चुनता है, उससे ज़्यादा कभी नहीं जितनों के लिए दिन के “You're in” ईमेल (`daily_emails_max`) में जगह है। अगर पिछला दिन व्यस्त रहा हो, तो वह उस दिन को छोड़ देता है और इंस्टेंस ओनर को सूचना भेजता है: कंप्यूटर अपने चरम पर उनके लिए रखी मेमोरी (`COMPUTER_HOST_MEMORY_GB`) का 7/9 इस्तेमाल कर चुके थे, या Casama की कुंजी पर मॉडल खर्च `OPENROUTER_DAILY_CAP_USD` (डिफ़ॉल्ट 50) के 60% से ऊपर गया। ओनर फिर भी हाथ से लोगों को अंदर आने दे सकते हैं। | `GET /v1/admin/invite-campaigns` | कैंपेन इनवाइट कोड की सूची देता है | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | कुल संख्या के साथ कैंपेन कोड बनाता है | 400 `bad_code`, 401, 403, 404, कोड पहले से हो तो 409 | | `PATCH /v1/admin/invite-campaigns/{code}` | कोड की कुल संख्या, तारीख़ें या नाम बदलता है, या उसे बंद करता है | 400, 401, 403, 404 |

## एरर

एरर [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) प्रॉब्लम डिटेल इस्तेमाल करते हैं, कंटेंट टाइप `application/problem+json` और एक स्थिर `code` के साथ जिस पर आप मिलान कर सकते हैं:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| फ़ील्ड | मतलब |
| --- | --- |
| `code` | स्थिर, मशीन से पढ़ने लायक। इस पर मिलान करें, `title` या `detail` पर नहीं। |
| `status` | HTTP स्टेटस, दोहराया हुआ |
| `title` | स्टेटस का मानक नाम |
| `detail` | लोगों के लिए एक वाक्य। यह बदल सकता है। |
| `instance` | रिक्वेस्ट का पाथ |
| `errors` | `validation_failed` के लिए: हर गलत फ़ील्ड की एक एंट्री, उसके डॉटेड `path` के साथ |

आम कोड:

| स्टेटस | कोड | कब |
| --- | --- | --- |
| 400 | `validation_failed` | बॉडी, क्वेरी या पाथ स्कीमा से मेल नहीं खाया |
| 401 | `unauthorized` | जिस रूट को बियरर टोकन चाहिए, उस पर टोकन नहीं है |
| 401 | `invalid_token` | टोकन गलत बना है, एक्सपायर हो गया है या यूज़र टोकन नहीं है |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | प्लान की सीमा पूरी हो गई (सिर्फ़ तब जब बिलिंग चालू हो) |
| 402 | `out_of_credits` | वर्कस्पेस के क्रेडिट ख़त्म हो गए, इसलिए कंप्यूटर शुरू नहीं होगा (सिर्फ़ तब जब बिलिंग चालू हो) |
| 403 | `forbidden` | आप साइन इन हैं, पर यह काम करने की अनुमति नहीं है |
| 403 | `mfa_required` | वर्कस्पेस इसके लिए टू-स्टेप साइन-इन माँगता है |
| 403 | `email_unverified` | कंप्यूटर शुरू करने से पहले अपने ईमेल पते की पुष्टि करें |
| 403 | `workspace_suspended` | इंस्टेंस ओनर ने इस वर्कस्पेस को सस्पेंड कर दिया |
| 403 | `computer_forbidden` | पर्सनल कंप्यूटर की फ़ाइलें सिर्फ़ उसके ओनर और उन बॉट के लिए हैं जिन्हें उसने अनुमति दी |
| 404 | `not_found` | ऐसा कोई रूट नहीं है |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | वह चीज़ मौजूद नहीं है या आप उसे देख नहीं सकते |
| 409 | `run_finished` | आपने ऐसा रन रद्द करने की कोशिश की जो पहले ही ख़त्म हो चुका है |
| 409 | `device_offline` | पर्सनल कंप्यूटर का डेस्कटॉप ऐप कनेक्ट नहीं है |
| 409 | `chat_private` | जिस चैट में डिवाइस का निजी डेटा है, उसे सार्वजनिक रूप से साझा नहीं किया जा सकता |
| 422 | `idempotency_key_reused` | `Idempotency-Key` किसी दूसरे अनुरोध के लिए इस्तेमाल हो चुकी है |
| 429 | `rate_limited` | बहुत ज़्यादा अनुरोध; `Retry-After` देखें |
| 429 | `too_many_links` | वर्कस्पेस अपने दिन के पब्लिक लाइब्रेरी लिंक की संख्या बना चुका है |
| 500 | `internal_error` | सर्वर का बग। बाद में फिर कोशिश करें; सर्वर ने उसे लॉग किया है। |
| 503 | `computer_unavailable` | बॉट के कंप्यूटर तक पहुँचा नहीं जा सका (बंद होते, जागते या रीस्टार्ट होते समय)। थोड़ी देर में फिर कोशिश करें। |
| 503 | `capacity_full` | सर्वर के पास अभी एक और कंप्यूटर शुरू करने की जगह नहीं है। कुछ मिनट में फिर कोशिश करें। |

हर जवाब में `x-request-id` हेडर होता है। किसी अनुरोध को अपने लॉग से जोड़ने के लिए अपना `x-request-id` भेजें, और समस्या बताते समय उसे शामिल करें।

## रेट लिमिट

`/v1/*` और `/hooks/*` पर अनुरोध हर साइन-इन यूज़र के हिसाब से (या टोकन के बिना क्लाइंट IP पते के हिसाब से) प्रति मिनट सीमित हैं। डिफ़ॉल्ट 120 अनुरोध प्रति मिनट है; सेल्फ़-होस्ट करने वाले इसे `RATE_LIMIT_PER_MINUTE` से बदल सकते हैं।

सीमा पार होने पर API `rate_limited` कोड और सेकंड में `Retry-After` हेडर के साथ 429 देता है। उतना इंतज़ार करें, फिर दोबारा कोशिश करें।

विंडो एक तय मिनट की है जो API प्रोसेस की मेमोरी में रहती है, इसलिए जो सर्वर कई API प्रोसेस चलाता है, वह हर एक को अलग गिनता है। `/link/` के तहत [Casama Link](/guide/casama-link) पाथ, जिन्हें सेल्फ़-होस्टेड सर्वर कॉल करते हैं, को दस गुना सीमा मिलती है।

## आइडेम्पोटेंसी कुंजियाँ

नेटवर्क एरर होते रहते हैं। किसी `POST`, `PUT`, `PATCH` या `DELETE` को दो बार किए बिना दोहराने के लिए, एक `Idempotency-Key` हेडर भेजें, जिसका मान आप हर काम के लिए एक बार बनाएँ (UUID अच्छा रहता है):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- जो पहला जवाब सर्वर एरर नहीं है (स्टेटस 500 से नीचे) वह सेव हो जाता है, और उसी कुंजी के साथ दोबारा कोशिश करने पर वही स्टेटस और बॉडी वापस मिलती है, `idempotent-replayed: true` हेडर के साथ।
- कुंजियाँ साइन-इन यूज़र की होती हैं और 24 घंटे रखी जाती हैं।
- किसी कुंजी को दूसरे मेथड या पाथ के लिए दोबारा इस्तेमाल करने पर 422 `idempotency_key_reused` मिलता है।
- कुंजियाँ 255 अक्षर तक हो सकती हैं; उससे लंबी पर 400 `validation_failed` मिलता है। बिना टोकन वाले अनुरोध और `GET` अनुरोध हेडर को अनदेखा करते हैं।

## सूचियाँ और पेजिनेशन

ज़्यादातर लिस्ट एंडपॉइंट वह सब कुछ जो आप देख सकते हैं एक ही जवाब में लौटाते हैं, एक ऑब्जेक्ट में लपेटकर:

```json
{ "items": [ { "id": "..." } ] }
```

कुछ सूचियाँ पेजों में बँटी हैं, हर एक अपने हिसाब से:

| सूची | पेज कैसे करें |
| --- | --- |
| रन इवेंट (`GET /v1/runs/{id}/events`) | सीक्वेंस नंबर से: `after_seq` और `limit` ([नीचे](#read-events-after-the-fact) देखें) |
| लाइब्रेरी (`GET /v1/creations`) | कर्सर से: जवाब का `next_cursor` `cursor` के रूप में तब तक वापस दें जब तक वह `null` न हो जाए |
| चैट के संदेश (`GET /v1/conversations/{id}/thread`) | `limit` के बिना, पूरी ब्रांच। `limit` के साथ (500 तक), सबसे नए संदेश; उससे पहले का पेज पाने के लिए `before=<message id>` जोड़ें |

[API रेफ़रेंस](/api/) हर एंडपॉइंट के पैरामीटर बताता है।

## रन और लाइव इवेंट

जब आप संदेश भेजते हैं, तो बॉट एक **रन** शुरू करता है: आपका संदेश पढ़ने से लेकर उसके आख़िरी जवाब तक का एक काम। रन का हर स्टेप एक **इवेंट** है, जो क्रम में सेव होता है। आप उन्हें बाद में पढ़ सकते हैं, या रन के चलते समय स्ट्रीम कर सकते हैं।

### इवेंट का लिफ़ाफ़ा

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| फ़ील्ड | मतलब |
| --- | --- |
| `v` | प्रोटोकॉल वर्शन, अभी `1` |
| `run_id`, `bot_id` | कौन-सा रन, कौन-सा बॉट |
| `seq` | हर रन में 1, 2, 3, ... बिना किसी छेद के |
| `ts` | यह कब हुआ |
| `type` | इवेंट का प्रकार |
| `payload` | `type` पर निर्भर |

जो इवेंट प्रकार आप नहीं जानते, उन्हें अनदेखा करें: नए प्रकार वर्शन बदले बिना जोड़े जाते हैं।

### इवेंट प्रकार

जो ज़्यादातर क्लाइंट के काम के हैं:

| प्रकार | पेलोड | मतलब |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | रन शुरू हुआ |
| `message.delta` | `message_id`, `text` | बॉट के जवाब का एक टुकड़ा; `text` जोड़ते जाएँ |
| `message.completed` | `message_id`, `content` | जवाब पूरा हो गया; `content` पार्ट की पूरी सूची है |
| `tool.started` | `call_id`, `tool`, `args_redacted` | बॉट ने कोई टूल इस्तेमाल करना शुरू किया |
| `tool.output` | `call_id`, `chunk` | चल रहे टूल का आउटपुट, जैसे शेल कमांड का |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | टूल पूरा हुआ |
| `tool.failed` | `call_id`, `error_code`, `message` | टूल नाकाम हुआ; रन आम तौर पर आगे चलता रहता है |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | बॉट किसी स्टेप को मंज़ूर करने के लिए किसी का इंतज़ार कर रहा है |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` या `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | रन के अब तक के कुल आँकड़े |
| `notice` | `code`, `message` | रन के बारे में कुछ ऐसा जो व्यक्ति को पता होना चाहिए |
| `run.completed` | `final_message_id` | पूरा हुआ। आख़िरी इवेंट। |
| `run.failed` | `error_code`, `message` | नाकाम रहा। आख़िरी इवेंट। |
| `run.cancelled` | `cancelled_by` | रद्द किया गया। आख़िरी इवेंट। |

दूसरे जो आपको दिख सकते हैं: `secret.requested` और `secret.resolved` (बॉट ने कोई सीक्रेट माँगा), `takeover.requested` और `takeover.resolved` (बॉट ने किसी व्यक्ति से अपना कंप्यूटर कंट्रोल करने को कहा), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` और `subrun.completed` (किसी हेल्पर को सौंपा गया काम), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (व्यक्ति के कंप्यूटर पर चल रहे सर्वर को उनके साइन इन करने की ज़रूरत है), `mcp.question` और `mcp.question_resolved` (जुड़े हुए MCP सर्वर ने व्यक्ति से कुछ पूछा; `POST /v1/mcp-questions/{id}/answer` से जवाब दें), `ui.shown` (चैट में इंटरैक्टिव कार्ड), और `screen.pointer` (बॉट अपने कंप्यूटर की स्क्रीन पर कहाँ क्लिक या टाइप करने वाला है: `width` गुणा `height` की तस्वीर में `x` और `y`, स्टेप से ठीक पहले भेजा जाता है, स्क्रीन पर कर्सर बनाने के लिए)। [API रेफ़रेंस](/api/) में हर पेलोड स्कीमा (`RunEvent`) के रूप में दिया है।

### इवेंट बाद में पढ़ें

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (डिफ़ॉल्ट 0) ज़्यादा `seq` वाले इवेंट लौटाता है। `limit` 1 से 1000 तक है (डिफ़ॉल्ट 500)। अगला पेज पाने के लिए, `after_seq` को आख़िरी मिले `seq` पर सेट करके फिर कॉल करें। `run_status` रन की अभी की स्थिति है: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` या `cancelled`।

### इवेंट लाइव स्ट्रीम करें (SSE)

[सर्वर-सेंट इवेंट](https://html.spec.whatwg.org/multipage/server-sent-events.html) स्ट्रीम पाने के लिए उसी एंडपॉइंट पर `Accept: text/event-stream` भेजें:

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- स्ट्रीम पहले `after_seq` के बाद के सारे सेव किए इवेंट भेजती है, फिर लाइव इवेंट जैसे-जैसे होते हैं।
- हर `run_event` का SSE `id` उस इवेंट का `seq` होता है।
- जब कुछ नहीं हो रहा, तो हर 15 सेकंड में एक `ping` इवेंट आता है। उसे अनदेखा करें।
- `run.completed`, `run.failed` या `run.cancelled` के बाद सर्वर स्ट्रीम बंद कर देता है। अगर रन पहले ही ख़त्म हो चुका था, तो आपको सेव किए इवेंट मिलते हैं और फिर स्ट्रीम बंद हो जाती है।

**दोबारा कनेक्ट करना।** अगर कनेक्शन टूट जाए, तो `Last-Event-ID` हेडर को आपके संभाले आख़िरी `seq` पर सेट करके (या `?after_seq=` से) दोबारा कनेक्ट करें। आपको ठीक वही इवेंट मिलते हैं जो छूट गए थे। इवेंट भेजे जाने से पहले सेव होते हैं, इसलिए अगर आप `seq` का हिसाब रखें तो कुछ खोता नहीं और कुछ दो बार नहीं भेजा जाता। Dart SDK का `watchRun` यह आपके लिए करता है, बैकऑफ़ के साथ।

::: details ऐप: Supabase Realtime
Casama ऐप लाइव इवेंट इसके बजाय Supabase Realtime (प्राइवेट टॉपिक `run:<run id>`) से पाता है और कमियाँ `GET /v1/runs/{id}/events?after_seq=` से भरता है। स्क्रिप्ट और सर्वर के लिए SSE आसान विकल्प है।
:::

### मंज़ूरियाँ

जब कोई रन `approval.requested` इवेंट पर रुका हो, तो पहुँच वाला व्यक्ति उसे मंज़ूर या नामंज़ूर करता है:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` `approved` या `denied` होता है; इस बॉट के लिए इस टूल के बारे में पूछना बंद करने के लिए `"always_allow": true` जोड़ें। नामंज़ूर करने से सिर्फ़ वही स्टेप नाकाम होता है, और बॉट आगे बढ़ता है। एडमिन बॉट की मंज़ूरियाँ (`admin.*` नाम के टूल) इंस्टेंस ओनर का सामान्य साइन-इन सेशन लेती हैं और हमेशा के लिए अनुमत नहीं हो सकतीं ([एडमिन बॉट](/guide/workspaces#the-admin-bot)); `GET` और `PUT /v1/admin/admin-bot` पढ़ते और सेट करते हैं कि वह कौन-सा बॉट है। `GET /v1/approvals?org_id=...&status=pending` बताता है कि क्या इंतज़ार में है। जोखिम कैसे तय करता है कि क्या पूछा जाए, इसके लिए [आज़ादी और मंज़ूरियाँ](/guide/autonomy) देखें।

### रन रद्द करें

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API रन के साथ 202 देता है, और वर्कर उसे (और उसके शुरू किए किसी भी हेल्पर रन को) लगभग दो सेकंड में रोक देता है। फिर रन `run.cancelled` इवेंट के साथ ख़त्म होता है। जो रन पहले ही ख़त्म हो चुका है, उसे रद्द करने पर 409 `run_finished` मिलता है।

## लाइब्रेरी

बॉट जो कुछ भी बनाते हैं और जिसे आप दोबारा खोल सकते हैं (पेज, तस्वीरें, वीडियो, आवाज़ें, दस्तावेज़ और रखी गई फ़ाइलें) वह एक **क्रिएशन** है, जो लाइब्रेरी में सूचीबद्ध होता है। किसी वर्कस्पेस के क्रिएशन, सबसे नए पहले, सूचीबद्ध करें:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

`kind` (`page`, `image`, `video`, `audio`, `document` या `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` या `q` में खोज शब्द से फ़िल्टर करें। `sort=opened` वह सूची देता है जो आपने सबसे हाल में खोली। `limit` 1 से 100 तक है (डिफ़ॉल्ट 40)।

`GET /v1/creations/{id}` से एक पढ़ें। उसके बाइट `GET /v1/creations/{id}/content` से आते हैं (तस्वीरें, वीडियो और आवाज़; यह एक बाइट रेंज मानता है), उसके कार्ड की तस्वीर `has_cover` के true होने पर `/cover` से, और दस्तावेज़ का PDF `has_preview` के true होने पर `/preview` से।

`PATCH` से बदलें कि उसे कौन देख सकता है:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` `private`, `workspace` (हर सदस्य) या `public` (लिंक वाला कोई भी) होती है। पब्लिक लिंक `public_url` में सिर्फ़ इसी एक जवाब में होता है; दोबारा पब्लिक करने पर नया लिंक मिलता है और पुराना काम करना बंद कर देता है। वही `PATCH` उसका नाम बदलता है (`title`), उसे पिन करता है (`pinned`) या उसे किसी प्रोजेक्ट में रखता है (`project_id`)। `DELETE` उसे तुरंत छिपा देता है, और `POST /v1/creations/{id}/restore` उसे 30 दिन के भीतर वापस ले आता है।

पब्लिक लिंक सर्वर के पेज वाले पते पर बिना स्क्रिप्ट का सिर्फ़-पढ़ने वाला व्यूअर खोलता है। तस्वीरें, वीडियो, आवाज़ें और PDF पेज में दिखते हैं; बाकी कोई भी फ़ाइल उसके बजाय डाउनलोड हो जाती है।

## चैट एक्सपोर्ट या शेयर करें

चैट को Markdown (डिफ़ॉल्ट) या JSON के रूप में डाउनलोड करें। इसमें सिर्फ़ वही होता है जो आप देख सकते हैं:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

उसका पब्लिक, सिर्फ़-पढ़ने वाला लिंक बनाएँ:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

चैट सिर्फ़ वही व्यक्ति शेयर कर सकता है जिसने उसे शुरू किया, या कोई ऐसा जो उसके बॉट को मैनेज करता है। दोबारा शेयर करने पर नया लिंक मिलता है; `{"public": false}` लिंक बंद कर देता है और `{"url": null}` लौटाता है। जिस चैट में किसी डिवाइस का निजी डेटा है, वह 409 `chat_private` देती है।

## रिएक्शन

किसी संदेश पर एक इमोजी से रिएक्ट करें, जैसे ऐप करता है। हर संदेश पर हर व्यक्ति का एक रिएक्शन: दूसरी इमोजी आपकी इमोजी की जगह ले लेती है।

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

उसी पाथ पर `DELETE` आपका रिएक्शन वापस ले लेता है। `GET …/messages/$MESSAGE/reactions` हर रिएक्शन को व्यक्ति या बॉट के नाम और तस्वीर के साथ सूचीबद्ध करता है। `GET /v1/conversations/{id}/thread` का हर संदेश अपने `reactions` इमोजी के हिसाब से समूहित, सबसे ज़्यादा वाले पहले, लेकर आता है; `users` में पहले 20 लोग होते हैं।

रिएक्शन कभी रन शुरू नहीं करता; बॉट उसे अगली बार तब देखता है जब वह चैट में काम करता है। एरर: जब टेक्स्ट ठीक एक इमोजी न हो तब 400 `invalid_emoji`, टूल स्टेप और लोगों के न पढ़े जाने वाले दूसरे संदेशों के लिए 400 `not_reactable`, 404 `message_not_found`, और प्रति मिनट 60 बदलावों के बाद 429 `rate_limited`। चैट देख रहे ऐप को उसके Realtime टॉपिक पर `message_reaction` ब्रॉडकास्ट मिलता है।

## रास्ता खोजें

[API रेफ़रेंस](/api/) एंडपॉइंट को टैग के हिसाब से समूहित करता है। मुख्य समूह:

| क्षेत्र | पाथ |
| --- | --- |
| वर्कस्पेस, सदस्य, इनवाइट, सेटिंग्स | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| बॉट और उनकी मेमोरी | `/v1/bots`, `/v1/bots/{id}/...` |
| चैट और रन | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| रूटीन, टिकट, निगरानी | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| कंप्यूटर | `/v1/computers`, `/v1/local-devices` |
| लाइब्रेरी और पेज | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| कनेक्शन और मॉडल कुंजियाँ | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| स्किल और प्लगइन | `/v1/skills`, `/v1/plugins` |
| उपयोग और बिलिंग | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| इंस्टेंस ओनर | `/v1/admin/...` |

## वॉकथ्रू: शेल से बॉट के साथ चैट करें

यह सब कुछ `curl` और `jq` के साथ जोड़ता है। आपको सर्वर पर एक खाता और एक ऐसा बॉट चाहिए जिसे आप इस्तेमाल कर सकें।

**1. साइन इन करें।**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. अपना वर्कस्पेस और बॉट खोजें।**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. बातचीत शुरू करें।**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. संदेश भेजें।** API शुरू किए गए रन के साथ 202 देता है।

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

जवाब में `message_id` और `conversation_id` भी होते हैं। अगर बॉट इस बातचीत में पहले से काम कर रहा था, तो `joined` `true` होता है और `run_id` वही रन होता है: वह अपने अगले स्टेप से पहले आपका संदेश पढ़ लेता है।

**5. रन स्ट्रीम करें** और जवाब आते ही प्रिंट करें:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. नतीजा जाँचें।** `GET /v1/runs/{id}` रन की स्थिति, टोकन, लागत और कोई भी एरर लौटाता है; `GET /v1/conversations/{id}/thread` बातचीत के संदेश लौटाता है, सबसे पुराने पहले।

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## सीमाएँ

| क्या | सीमा |
| --- | --- |
| अनुरोध | डिफ़ॉल्ट रूप से हर यूज़र या IP पते के लिए 120 प्रति मिनट (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 अक्षर; 24 घंटे रखी जाती है |
| संदेश का `text` | 1,00,000 अक्षर |
| हर संदेश में अटैचमेंट | 10 |
| हर पेज में रन इवेंट | 1,000 (डिफ़ॉल्ट 500) |
| हर पेज में लाइब्रेरी की चीज़ें | 100 (डिफ़ॉल्ट 40) |
| हर पेज में चैट के संदेश | 500 |
| नए पब्लिक लाइब्रेरी लिंक | हर वर्कस्पेस के लिए रोज़ 20 |
| ग्रुप चैट में बॉट | 10 |

## संबंधित

- [API रेफ़रेंस](/api/): हर एंडपॉइंट और स्कीमा
- [Dart SDK](/develop/sdk): साइन-इन और `watchRun` वाला टाइप्ड क्लाइंट
- [CLI](/develop/cli): वही API आपके टर्मिनल से
- [वेबहुक](/develop/webhooks): दूसरी सर्विस से रूटीन शुरू करें
- [Agent-to-agent (A2A)](/develop/a2a): वर्कस्पेस API कुंजियों से बॉट को कॉल करें
- [होस्टेड MCP](/guide/mcp): AI ऐप से बॉट इस्तेमाल करें
