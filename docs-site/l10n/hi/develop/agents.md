# AI एजेंट के साथ बनाएँ

अगर आप Claude Code, Codex या Cursor जैसे कोडिंग एजेंट के साथ Casama पर कुछ बना रहे हैं, तो उसे ये दें, ताकि वह अंदाज़े की जगह असली डॉक्स और API से जवाब दे सके। हर विकल्प मुफ़्त है और उसके लिए Casama खाता नहीं चाहिए।

| क्या | आपके एजेंट को क्या मिलता है | सेटअप |
| --- | --- | --- |
| [एजेंट किट](#the-agent-kit) | प्लगइन, API, A2A, बॉट टेम्पलेट, गैलरी और Casama रिपॉज़िटरी के लिए स्किल, साथ में डॉक्स सर्वर | Claude Code में एक कमांड |
| [डॉक्स सर्वर (MCP)](#the-docs-server) | डॉक्स खोजें, कोई भी पेज पढ़ें, कोई भी API ऑपरेशन देखें | एक URL |
| [मार्कडाउन में डॉक्स](#docs-as-markdown) | `llms.txt`, हर पेज की मार्कडाउन कॉपी, OpenAPI डॉक्यूमेंट | कुछ नहीं |
| [गैलरी](#check-the-gallery-first) | बनाने से पहले दोबारा इस्तेमाल करने लायक तैयार स्किल, ऐप, रूटीन, बॉट, प्लगइन और लुक | `gallery_search`, या सादा JSON |
| [स्टार्टर प्रोजेक्ट](#starter-projects) | शुरू करने के लिए प्लगइन, स्किल, बॉट या रूटीन, `AGENTS.md` के साथ | `casama init` |
| [प्लगइन चेकर](#check-a-plugin) | वही जाँचें जो Casama इंस्टॉल के समय चलाता है | `npx @casama/plugin-check` |
| [TypeScript क्लाइंट](/develop/typescript) | हर API रूट के लिए टाइप वाली कॉल | `npm i @casama/client` |

## एजेंट किट

एजेंट किट स्किल का एक सेट है, हर काम के लिए एक, साथ में डॉक्स सर्वर। स्किल में अपने काम के सटीक फ़ॉर्मैट, सीमाएँ और स्टेप होते हैं, और एजेंट उसे तभी लोड करता है जब काम को उसकी ज़रूरत हो।

| स्किल | किसलिए |
| --- | --- |
| `casama-overview` | Casama क्या है, उसके कॉन्सेप्ट, डॉक्स कहाँ हैं, और अगली कौन-सी स्किल लोड करनी है |
| `casama-plugin` | [प्लगइन](/develop/plugins) लिखना, जाँचना और पब्लिश करना |
| `casama-api` | [HTTP API](/develop/api) कॉल करना: साइन इन, बॉट से चैट, रन देखना, मंज़ूरियाँ, [वेबहुक](/develop/webhooks), SDK और CLI |
| `casama-a2a` | बॉट को [A2A](/develop/a2a) पर पब्लिश करना, या बाहर के एजेंट को कॉल करना |
| `casama-bot-template` | [बॉट टेम्पलेट](/develop/bot-templates), और [फ़ाइलों के रूप में रूटीन और स्किल](/develop/workspace-files) |
| `casama-gallery` | [गैलरी](https://gallery.casama.ai) में ऐप, स्किल, तैयार बॉट, रूटीन आइडिया, प्लगइन और थीम जोड़ना |
| `casama-sites` | पेज को उनके अपने पते पर [साइट](/guide/sites-and-domains) के रूप में पब्लिश करना, डोमेन जोड़ना, DNS रिकॉर्ड और स्थितियाँ पढ़ना |
| `casama-contribute` | खुद Casama में बदलाव करना। [Casama में योगदान दें](/develop/contributing) भी देखें। |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor और दूसरे टूल:** [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) के फ़ोल्डर वहाँ कॉपी करें जहाँ आपका टूल स्किल पढ़ता है (Codex के लिए `~/.codex/skills`), और नीचे दिया डॉक्स सर्वर जोड़ें।

**Casama बॉट:** यह किट एक Casama प्लगइन भी है। बॉट की सेटिंग्स में **प्लगइन** के तहत `https://github.com/casama-ai/casama/tree/main/agent-kit` पेस्ट करें।

## डॉक्स सर्वर

`https://api.casama.ai/mcp/docs` डॉक्स टूल वाला MCP सर्वर (Streamable HTTP) है। इसके लिए साइन-इन नहीं चाहिए और यह कोई भी खाता नहीं देख सकता।

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) और JSON लेने वाले दूसरे टूल:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| टूल | यह क्या करता है |
| --- | --- |
| `search_docs` | कीवर्ड से डॉक्स खोजता है और सबसे अच्छे मेल वाले सेक्शन लौटाता है |
| `read_doc` | एक पेज मार्कडाउन में, या उसका एक सेक्शन |
| `list_doc_pages` | हर पेज, उसके शीर्षक और पते के साथ |
| `get_api_operation` | operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) या कीवर्ड से API ऑपरेशन खोजता है, और उनके पैरामीटर, रिक्वेस्ट बॉडी और जवाब टाइप के रूप में दिखाता है |

लोकल सर्वर, `npx -y @casama/mcp`, में यही टूल हैं, साथ में `check_plugin` और `gallery_search`, और साइन इन करने के बाद आपके बॉट के साथ काम करने वाले टूल। `--docs-only` के साथ यह बिना साइन-इन के चलता है। [AI ऐप्स कनेक्ट करें](/guide/mcp#docs-tools-for-building-on-casama) देखें।

सेल्फ़-होस्टेड सर्वर भी `/mcp/docs` पर जवाब देता है, उन डॉक्स से जो उसके साथ आए थे।

## मार्कडाउन में डॉक्स

| पता | इसमें क्या मिलता है |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | हर पेज का इंडेक्स, एक लाइन के सारांश और उसके मार्कडाउन के लिंक के साथ ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | कोई भी पेज मार्कडाउन में: उसके पते में `.md` जोड़ें, जैसे [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | हर पेज एक ही फ़ाइल में, लगभग 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | HTTP API, OpenAPI 3.1 के रूप में। आपका अपना सर्वर अपना वर्शन `/openapi.json` पर देता है। |

हर पेज के ऊपर के बटन यही हाथ से करते हैं: **पेज कॉपी करें** उसका मार्कडाउन कॉपी करता है, और **Claude में खोलें** व **ChatGPT में खोलें** ऐसी चैट शुरू करते हैं जो उसे पढ़ती है।

## पहले गैलरी देखें

आपका एजेंट नई स्किल, बॉट, रूटीन, प्लगइन या लुक लिखे, उससे पहले उसे [गैलरी](https://gallery.casama.ai) में देखने को कहें: हो सकता है किसी ने उसे पहले ही बना दिया हो, और गैलरी की चीज़ जाँची हुई और जोड़ने के लिए तैयार मिलती है।

- **MCP:** `npx -y @casama/mcp` का `gallery_search` टूल सादे शब्द लेता है और, चाहें तो खोजने के लिए तरह-तरह की चीज़ें (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`)। वह सबसे अच्छे मेल लौटाता है, यह बताते हुए कि हर एक क्या एक्सेस कर सकता है, उसे क्या चाहिए और उसका पेज कौन-सा है।
- **टर्मिनल:** `casama gallery search "summarize unread email"`, या `casama init --from-gallery bot/<id>` (या `plugin/<id>`) से किसी बॉट या प्लगइन से शुरू करें। [CLI](/develop/cli#the-gallery-gallery) देखें।
- **सादा JSON**, साइन-इन के बिना:

| फ़ाइल | इसमें क्या है |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | थीम, कलर स्कीम, वॉलपेपर और स्किल |
| [`apps.json`](https://gallery.casama.ai/apps.json) | वे ऐप जिनसे बॉट कनेक्ट हो सकते हैं |
| [`bots.json`](https://gallery.casama.ai/bots.json) | तैयार बॉट |
| [`routines.json`](https://gallery.casama.ai/routines.json) | रूटीन आइडिया |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | जाँचे हुए प्लगइन, हर एक किसी कमिट पर पिन किया हुआ |
| [`sets.json`](https://gallery.casama.ai/sets.json) | साथ चलने वाली चीज़ों के तैयार सेट |
| [`authors.json`](https://gallery.casama.ai/authors.json) | लेखक और उनकी चीज़ें |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | ऊपर की हर फ़ाइल का SHA-256, `manifest.sig` में Ed25519 से साइन किया हुआ |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | हर चीज़ को कितने लोग इस्तेमाल करते हैं, क्या ट्रेंड कर रहा है और उसके रन कितनी बार पूरे होते हैं, `<type>/<id>` के हिसाब से। छोटी संख्याएँ छोड़ दी जाती हैं। |

हर चीज़ का एक पेज `https://gallery.casama.ai/i/<type>/<id>/` पर है, जिसमें **Casama में खोलें** बटन है। चीज़ों के फ़ॉर्मैट [गैलरी कैटलॉग फ़ॉर्मैट](/develop/gallery-format) में हैं।

Casama के अंदर बॉट भी यही करते हैं: जब कोई ऐसी चीज़ माँगे जिसकी स्किल या ऐप बॉट के पास नहीं है, तो बॉट गैलरी में खोजता है और मेल को **जोड़ें** बटन वाले कार्ड के रूप में सुझाता है।

## स्टार्टर प्रोजेक्ट

[CLI](/develop/cli) ऐसा शुरुआती बिंदु लिखता है जो Casama की जाँचें पहले से पास करता है:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

हर एक में एक `AGENTS.md` होती है, जो आपके कोडिंग एजेंट को फ़ॉर्मैट के नियम, काम जाँचने का तरीका और डॉक्स कहाँ हैं, यह बताती है। `init` के लिए साइन-इन नहीं चाहिए और वह किसी फ़ाइल को कभी ओवरराइट नहीं करता, जब तक आप `--force` न दें।

रिपॉज़िटरी के उदाहरणों में भी एक है: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) और [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample)।

## प्लगइन जाँचें

```sh
npx @casama/plugin-check . --strict
```

यह वही कोड चलाता है जो Casama किसी के प्लगइन इंस्टॉल करने पर चलाता है, और जब Casama उसे मना कर देता, तब 1 पर बाहर निकलता है (`--strict` के साथ, तब भी जब वह कुछ छोड़ देता)। एजेंट इसे हर बदलाव के बाद चला सकते हैं और जो यह बताए उसे ठीक कर सकते हैं। CI में GitHub Action इस्तेमाल करें, जैसा [प्लगइन](/develop/plugins#check-your-plugin) में बताया गया है।

## एजेंट के साथ काम करने के सुझाव

- उससे कहें कि कुछ भी प्लान करने से पहले `casama-overview` लोड करे, या `llms.txt` पढ़े।
- स्किल, बॉट, रूटीन या प्लगइन बनाने से पहले उससे गैलरी में खोजने को कहें।
- API के काम के लिए, उससे कहें कि रिक्वेस्ट बॉडी याद से लिखने के बजाय हर ऑपरेशन `get_api_operation` से देखे। API वर्शन के साथ बदलती है; OpenAPI डॉक्यूमेंट झूठ नहीं बोलता।
- उसे अपने सर्वर की ओर इशारा करें: लोकल MCP सर्वर `CASAMA_API_URL` पढ़ता है, और आपके सर्वर पर `/openapi.json` ठीक वही बताता है जो वह चला रहा है।
- प्लगइन के लिए, प्लगइन चेक को चक्र में रखें: लिखें, जाँचें, ठीक करें, फिर कमिट करें।

## संबंधित

- [HTTP API](/develop/api)
- [प्लगइन](/develop/plugins)
- [AI ऐप्स कनेक्ट करें (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [TypeScript क्लाइंट](/develop/typescript)
