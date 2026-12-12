# सेल्फ़-होस्टिंग

Casama, Casama Cloud पर चलता है, या आपके अपने कंप्यूटर या सर्वर पर। सेल्फ़-होस्टेड होने पर Docker वाली एक मशीन पूरा स्टैक चलाती है: Supabase (Postgres, Auth, REST और Realtime), Casama API और वर्कर, बॉट के कंप्यूटर के लिए सैंडबॉक्स सुपरवाइज़र और एग्रेस प्रॉक्सी, लाइव व्यू के लिए TURN रिले, और HTTPS के लिए Caddy। आप अपनी मॉडल कुंजियाँ लाते हैं या कोई मॉडल जो आप खुद चलाते हैं।

## पर्सनल और बिज़नेस

| | पर्सनल | बिज़नेस |
| --- | --- | --- |
| **किसके लिए** | एक व्यक्ति, निजी उपयोग। काम या बिज़नेस के लिए नहीं | काम और कंपनियाँ |
| **कीमत** | मुफ़्त | हर सक्रिय यूज़र के लिए $29 प्रति माह, या सालाना बिलिंग पर $24 प्रति माह। [हमसे संपर्क करें](mailto:partners@casama.ai) |
| **कैसे मिलता है** | अपने Casama खाते से साइन इन करें | एक बिज़नेस कुंजी। 30 दिन की ट्रायल कुंजी [casama.ai/self-hosted](https://casama.ai/self-hosted) से मिलती है |
| **लोग** | एक सदस्य | लाइसेंस की सीटों तक सक्रिय यूज़र |
| **बॉट** | जितने आपकी मशीन चला सके | जितने आपकी मशीन चला सके |
| **मॉडल** | आपकी अपनी प्रोवाइडर कुंजियाँ और OpenAI-संगत एंडपॉइंट, लोकल समेत, मुफ़्त। या किसी भी Cloud प्लान के साथ [Casama Cloud मॉडल](/self-hosting/casama-link-cloud) | आपकी अपनी प्रोवाइडर कुंजियाँ और OpenAI-संगत एंडपॉइंट, मुफ़्त। या किसी भी Cloud प्लान के साथ [Casama Cloud मॉडल](/self-hosting/casama-link-cloud) |
| **वर्कस्पेस शेयरिंग, SSO, ऑडिट एक्सपोर्ट** | नहीं | बिज़नेस। SSO और ऑडिट फ़ॉरवर्डिंग सालाना लाइसेंस के साथ आते हैं |

पर्सनल संस्करण में आपके फ़ोन के लिए एक [Casama Link](/self-hosting/remote-access) पता शामिल है। लाइसेंस ऑनलाइन अपने आप रिन्यू होता है। जब कोई खत्म हो जाए, तो आपका डेटा आपका ही रहता है, पढ़ने और एक्सपोर्ट करने के लिए। देखें [लाइसेंस](/self-hosting/licenses)।

## क्या खुला है और क्या बंद

Casama के ऐप, `computerd`, SDK, CLI और MCP सर्वर ओपन सोर्स हैं (AGPL-3.0 और Apache-2.0), और वह सब भी जो तय करता है कि बॉट क्या कर सकता है: सुरक्षा नियम, बॉट का कंप्यूटर और उसका नेटवर्क गार्ड। Casama Cloud, Casama Engine पर चलता है, जो ओपन सोर्स नहीं है।

इंजन को खुद चलाने के लिए आप उसे लाइसेंस के तहत साइन की गई कंटेनर इमेज के रूप में इंस्टॉल करते हैं। इमेज के लिए किसी रजिस्ट्री लॉगिन की ज़रूरत नहीं। खुले हिस्से, कंप्यूटर इमेज और एग्रेस प्रॉक्सी समेत, सार्वजनिक सोर्स से बनते हैं। देखें [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)।

## इंस्टॉल करने के दो तरीके

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[अपने कंप्यूटर पर](/self-hosting/desktop):** casama.ai से डाउनलोड किए Mac ऐप में, या Windows या Linux डेस्कटॉप ऐप में, एक क्लिक।
- **[सर्वर पर](/self-hosting/server):** GitHub से सेल्फ़-होस्ट रिलीज़, `install.sh` या `casama selfhost install` से इंस्टॉल किया हुआ।

फिर देखें [अपडेट और रोलबैक](/self-hosting/updates), [क्या घर लौटता है](/self-hosting/what-goes-home), [कॉन्फ़िगरेशन](/self-hosting/configuration) और [ऑपरेशंस](/self-hosting/operations)।

## आपको क्या मिलता है

इंस्टॉल Docker Compose से ये सेवाएँ शुरू करता है (प्रोजेक्ट `casama-selfhost`, ताकि वह उसी मशीन पर किसी दूसरे Casama स्टैक से कभी न टकराए):

| सेवा         | यह क्या करती है                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | एकमात्र सार्वजनिक पता। TLS सर्टिफ़िकेट अपने आप लेता है और अनुरोधों को API, Supabase या वेब ऐप तक पहुँचाता है। |
| `api`           | Casama API (स्टैक के अंदर पोर्ट 8787), साथ में पोर्ट 8790 पर Pages।                                         |
| `worker`        | बॉट चलाता है: चैट, रूटीन, मेमोरी, कनेक्शन और शेड्यूल किए गए जॉब।                                          |
| `db`            | Supabase Postgres 17। सारा डेटा रखता है, Supabase Vault में एन्क्रिप्ट किए सीक्रेट समेत।                         |
| `auth`          | Supabase Auth (खाते, साइन-इन, दो-चरणीय साइन-इन, SAML SSO)।                                               |
| `rest`          | PostgREST, जिसे ऐप पढ़ने के लिए इस्तेमाल करते हैं।                                                                       |
| `realtime`      | Supabase Realtime, जो ऐप तक चैट और रन के अपडेट स्ट्रीम करता है।                                           |
| `kong`          | Auth, REST और Realtime के आगे Supabase का गेटवे।                                                    |
| `migrate`       | हर शुरुआत पर एक बार चलता है। Auth और Realtime का इंतज़ार करता है, फिर Casama के डेटाबेस माइग्रेशन लागू करता है।             |
| `supervisor`    | बॉट के कंप्यूटर बनाता, सुलाता और जगाता है। Docker सॉकेट तक पहुँच वाली एकमात्र सेवा।                   |
| `egress`        | कंप्यूटर से इंटरनेट तक का एकमात्र रास्ता। निजी, लूपबैक और क्लाउड मेटाडेटा पते ब्लॉक करता है।        |
| `turn`          | डेस्कटॉप कंप्यूटर के लाइव व्यू के लिए एक coturn रिले।                                                           |

वैकल्पिक Compose प्रोफ़ाइल और जोड़ती हैं:

| प्रोफ़ाइल      | सेवाएँ                                   | इससे चालू करें                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter और Grafana      | इंस्टॉलर विकल्प `--monitoring`                |
| `search`     | SearXNG, बॉट के लिए मुफ़्त वेब खोज          | इंस्टॉलर विकल्प `--search`                            |
| `backup`     | रोज़ के ऑफ़-साइट बैकअप                     | इंस्टॉलर विकल्प `--backups`                           |
| `link`       | `connector`: Casama Link की टनल, बिना डोमेन का एक सार्वजनिक पता | `casama selfhost remote on`, देखें [अपना सर्वर फ़ोन पर इस्तेमाल करें](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, पेज पर **PDF निर्यात करें** के लिए     | देखें [पेज PDF](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, S3-संगत ऑब्जेक्ट स्टोरेज    | देखें [ऑब्जेक्ट स्टोरेज](/self-hosting/configuration#object-storage) |

एक अनुरोध कैसे चलता है:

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

बॉट के कंप्यूटर `casama-c-<id>` नाम के Docker कंटेनर हैं। वे नॉन-रूट यूज़र के रूप में चलते हैं, जिनमें रीड-ओनली रूट फ़ाइलसिस्टम है, कोई Linux कैपेबिलिटी नहीं, CPU, मेमोरी और प्रोसेस की सीमाएँ हैं, और एक निजी नेटवर्क जिससे बाहर जाने का एकमात्र रास्ता एग्रेस प्रॉक्सी है। ब्योरे के लिए और E2B, Daytona, Kubernetes व अन्य पर कंप्यूटर चलाने के लिए [कंप्यूटर प्रोवाइडर](/self-hosting/computers) देखें।

## संबंधित

- [अपने कंप्यूटर पर इंस्टॉल करें](/self-hosting/desktop)
- [सर्वर पर इंस्टॉल करें](/self-hosting/server)
- [लाइसेंस](/self-hosting/licenses)
- [अपडेट और रोलबैक](/self-hosting/updates)
- [क्या घर लौटता है](/self-hosting/what-goes-home)
- [कॉन्फ़िगरेशन](/self-hosting/configuration)
- [ऑपरेशंस](/self-hosting/operations)
- [कंप्यूटर प्रोवाइडर](/self-hosting/computers)
- [अपना सर्वर फ़ोन पर इस्तेमाल करें](/self-hosting/remote-access)
- [Casama Cloud मॉडल, कंप्यूटर और क्रेडिट](/self-hosting/casama-link-cloud)
- [Casama Cloud पर जाएँ](/self-hosting/move-to-cloud)
- [समस्या निवारण](/self-hosting/troubleshooting)
- [त्वरित शुरुआत](/quick-start)
- [CLI](/develop/cli)
- [Docker के साथ सेल्फ़-होस्टेड AI एजेंट, चरण दर चरण](https://casama.ai/learn/how-to-self-host-an-ai-agent) (casama.ai पर)
