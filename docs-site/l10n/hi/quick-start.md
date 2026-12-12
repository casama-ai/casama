# क्विक स्टार्ट

साइन इन करें और अपने पहले बॉट को एक काम दें। करीब 15 मिनट।

Casama, Casama Cloud पर चलता है, या आपके अपने कंप्यूटर या सर्वर पर। ज़्यादातर लोग Casama Cloud से शुरू करते हैं।

ऐप में या [app.casama.ai](https://app.casama.ai) पर [Casama Cloud](https://casama.ai/download) लें, और सीधे [स्टेप 5](#_5-meet-your-first-bot) पर जाएँ। आप बिना कुछ इंस्टॉल किए भी शुरू कर सकते हैं: Telegram पर [@casama_ai_bot](https://t.me/casama_ai_bot) को मैसेज करें, **get@casama.app** पर ईमेल करें, या [Messenger](https://m.me/1539129842611601) पर Casama को मैसेज करें। देखें [चैट ऐप्स](/guide/chat-apps)।

<ReelEmbed id="k4" />

## 1. या अपना सर्वर खुद चलाएँ

एक व्यक्ति के निजी उपयोग के लिए मुफ़्त; बिज़नेस उपयोग के लिए [लाइसेंस](/self-hosting/licenses) चाहिए। कोई एक चुनें:

- **अपने कंप्यूटर पर:** casama.ai से Mac ऐप में, या Windows या Linux ऐप में, साइन-इन स्क्रीन पर **इस Mac पर चलाएँ** (**इस कंप्यूटर पर चलाएँ**) चुनें। देखें [अपने कंप्यूटर पर इंस्टॉल करें](/self-hosting/desktop)। सेटअप में स्टेप 2 से 4 हो जाते हैं।
- **सर्वर पर:** `casama selfhost install --domain casama.example.com` (या `--local`) चलाएँ। देखें [सर्वर पर इंस्टॉल करें](/self-hosting/server)।

## 2. एक क्लाइंट इंस्टॉल करें

- **ऐप**: iOS, iPadOS, Android, macOS, Windows, Linux और वेब। Mac पर, अगर आप चाहते हैं कि बॉट आपके Mac का इस्तेमाल करें या उस पर सर्वर चलाएँ, तो Mac App Store की जगह [casama.ai/download](https://casama.ai/download) से ऐप लें; देखें [कौन-सा Mac ऐप लें](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store)।
- **CLI**: `brew install stackwares/tap/casama`, या [रिलीज़ पेज](https://github.com/casama-ai/casama-releases/releases) से बाइनरी डाउनलोड करें। देखें [CLI](/develop/cli)।

## 3. अपने सर्वर में साइन इन करें

**ऐप में:**

1. **चलिए शुरू करें** पर टैप करें।
2. **और विकल्प** पर टैप करें, फिर उस बटन पर जो मौजूदा सर्वर दिखाता है (**सर्वर:** और उसके बाद एक पता)। अपने सर्वर का पता डालें (जैसे `https://casama.example.com`, या वह पता जो `--local` ने छापा) और **कनेक्ट करें** पर टैप करें।
3. **ईमेल से जारी रखें** → **इसकी जगह पासवर्ड इस्तेमाल करें** → **नए हैं? खाता बनाएँ** पर टैप करें, और एक ईमेल और पासवर्ड डालें।

सर्वर पर पहला खाता उसका ओनर बन जाता है।

::: info ईमेल लिंक, Google और Apple
ईमेल से आए लिंक से साइन इन करने के लिए सर्वर का ईमेल भेज पाना ज़रूरी है, और Google और Apple से साइन-इन के लिए उन्हें सर्वर पर सेट अप होना चाहिए। नए सर्वर पर दोनों नहीं होते, इसलिए पासवर्ड से शुरू करें। देखें [कॉन्फ़िगरेशन](/self-hosting/configuration)।
:::

**CLI से:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. एक मॉडल जोड़ें

बॉट को एक मॉडल चाहिए। Casama Cloud पर उनके पास पहले से होता है। अपने सर्वर पर **सेटिंग्स** → **मॉडल कुंजियाँ** खोलें और इनमें से कोई एक चुनें:

- **ChatGPT से जारी रखें**, ताकि आप जिस ChatGPT प्लान का पहले से भुगतान करते हैं वही इस्तेमाल हो। इसके लिए डेस्कटॉप ऐप चाहिए, या CLI में `casama credential chatgpt`।
- OpenRouter, OpenAI, Anthropic, Google या xAI के लिए **कुंजी जोड़ें**।
- Ollama, LM Studio या vLLM से चल रहे लोकल मॉडल के लिए **कुंजी जोड़ें** → **OpenAI-संगत सर्वर**। ऐसा पता इस्तेमाल करें जिस तक सर्वर पहुँच सके: सेल्फ़-होस्टेड सर्वर पर वह `localhost` नहीं, बल्कि मॉडल वाली मशीन का नेटवर्क पता होता है, जिसकी इजाज़त `OUTBOUND_ALLOW_CIDRS` से मिलती है (देखें [कॉन्फ़िगरेशन](/self-hosting/configuration))। लोकल मॉडल को किए गए कॉल की कोई लागत नहीं होती।

CLI से:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. अपने पहले बॉट से मिलें

पहली बार साइन इन करने पर ऐप पूछता है **बॉट आपको क्या बुलाएँ?**, फिर आपके नाम पर एक वर्कस्पेस और Casama नाम का एक निजी बॉट बनाता है, और उसकी चैट खोल देता है। यह बॉट की **सामान्य** बातचीत है, जहाँ छोटे सवाल, सारांश और उसके सुझाव आते हैं। चैट खाली शुरू होती है, जिसमें **अपने ऐप जोड़ें** के टाइल और कुछ स्टार्टर अनुरोध होते हैं जिन पर आप टैप कर सकते हैं। सब कुछ खुद सेट करना चाहते हैं? वर्कस्पेस बनते समय **खुद सेट अप करें** चुनें।

आपके पहले बॉट में फ़ॉलो-अप चालू होते हैं: हर सुबह वह एक सारांश भेजता है, और दिन में ऐसी चीज़ें ढूँढता है जिनमें वह मदद कर सके और उन्हें सुझावों के रूप में पेश करता है, जिन्हें आप मंज़ूर कर सकते हैं या हटा सकते हैं। देखें [रूटीन और ट्रिगर](/guide/routines#check-ins)।

CLI से:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. उसे असली काम दें

ऐसा काम आज़माएँ जिसमें उसका कंप्यूटर लगे:

> GitHub पर सबसे ज़्यादा स्टार वाले पाँच Rust वेब फ़्रेमवर्क ढूँढो, उनकी ताज़ा रिलीज़ की तुलना करो, और एक टेबल `frameworks.md` में सहेजो।

उसे काम करते देखने के लिए बॉट का कंप्यूटर खोलें। जब वह कुछ जोखिम भरा करना चाहता है, तो चैट में और नोटिफ़िकेशन के रूप में एक मंज़ूरी आती है। जो कुछ वह बनाता है, जैसे ऊपर की टेबल, रिपोर्ट, तस्वीरें और साइट, वह [लाइब्रेरी](/guide/library) में रखा जाता है।

::: tip क्या यह काम कर रहा है?
Casama ओपन सोर्स है। अगर यह आपके काम का है, तो [GitHub पर एक स्टार](https://github.com/casama-ai/casama) दूसरों को इसे ढूँढने में मदद करता है।
:::

## अगले कदम

- अपने टूल जोड़ें: [ऐप और कनेक्शन](/guide/connections)
- इसे शेड्यूल पर लगाएँ: [रूटीन और ट्रिगर](/guide/routines)
- तय करें कि वह अपने आप क्या कर सकता है: [आज़ादी और मंज़ूरियाँ](/guide/autonomy)
- अपनी टीम को इनवाइट करें: [वर्कस्पेस और टीमें](/guide/workspaces)
- इस तक Slack, Teams, Telegram और बाकी जगहों से पहुँचें: [चैट ऐप्स](/guide/chat-apps)
- इसे अपने कोडिंग टूल से इस्तेमाल करें: [AI ऐप जोड़ें](/guide/mcp)
