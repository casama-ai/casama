# पैक

पैक एक [प्लगइन](./plugins.md) है जो बॉट की स्किल और टूल से ज़्यादा लाता है: पूरे बॉट, रूटीन, कनेक्ट करने वाले ऐप, वर्कस्पेस स्किल और लुक, एक ही इंस्टॉल में सेट होते हैं। यह अब भी GitHub पर एक Agent Plugins 1.0 फ़ोल्डर ही है। अतिरिक्त हिस्से `com.casama/` फ़ोल्डर में रहते हैं, जिसे इस फ़ॉर्मैट को पढ़ने वाले दूसरे ऐप अनदेखा करते हैं, इसलिए पैक कहीं और सादे प्लगइन की तरह चलता रहता है।

लोग पैक गैलरी की **पैक** शेल्फ़ पर पाते हैं, या **गैलरी > लिंक से पैक जोड़ें** में GitHub लिंक पेस्ट करते हैं। कुछ भी इंस्टॉल होने से पहले उन्हें हर बॉट, स्किल, रूटीन, ऐप और लुक दिखता है, जो नहीं चाहिए उसका निशान हटाया जा सकता है, पैक के सवालों के जवाब दिए जा सकते हैं और दिखता है कि वह कहाँ तक पहुँच सकता है। Casama ठीक वही कमिट इंस्टॉल करता है जिसका प्रिव्यू उन्होंने देखा।

उदाहरण [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack) से शुरू करें, या नया ढाँचा बनाएँ:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## फ़ोल्डर

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| फ़ील्ड | यह क्या करता है |
|---|---|
| `format`, `version` | हमेशा `"casama.pack"` और `1`। नया वर्शन पुराने सर्वर ठुकरा देते हैं, गलत नहीं पढ़ते |
| `title` | लोगों को दिखने वाला नाम, ज़्यादा से ज़्यादा 64 अक्षर। इसके बिना, प्लगइन का `name` पढ़ने लायक बनाकर (`stand-up-kit` → “Stand up kit”)। अपडेट के लिए पैक की पहचान प्लगइन का `name` ही रहता है |
| `icon` | शेल्फ़ के लिए Lucide आइकन का नाम |
| `summary` | एक लाइन, ज़्यादा से ज़्यादा 160 अक्षर |
| `inputs` | इंस्टॉल के समय पूछे जाने वाले ज़्यादा से ज़्यादा 6 सवाल, गैलरी के फ़ॉर्मैट में (`text`, `number`, `time`, `choice`...)। पर्सोना, स्टार्टर, रूटीन के निर्देश और शेड्यूल में `{{key}}` जवाब से भरा जाता है; `time` का जवाब `{{key.hour}}` और `{{key.minute}}` भी देता है |
| `needs.apps` | बिल्ट-इन या गैलरी के वे ऐप जिनके साथ पैक सबसे अच्छा चलता है; इंस्टॉल के बाद लोगों से उन्हें कनेक्ट करने को कहा जाता है |
| `includes` | उसके साथ इंस्टॉल होने वाले ज़्यादा से ज़्यादा 12 गैलरी आइटम (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), या `url` और `commit` से कोई दूसरा प्लगइन |
| `workspace_skills` | `skills/` की वे स्किल जो बॉट की जगह पूरे वर्कस्पेस को मिलती हैं। जिस स्किल को कोई बॉट नाम न दे, वह भी वर्कस्पेस को जाती है |
| `examples` | पूछने लायक ज़्यादा से ज़्यादा 3 बातें, जो शेल्फ़ पर दिखती हैं |

जिस प्लेसहोल्डर का कोई सवाल न हो, वह पैक को ठुकरा देता है; जिस सवाल को कोई इस्तेमाल न करे, वह चेतावनी है। कार्ड फ़ाइलें (`com.casama/cards/`) इंस्टॉल पर नहीं भरी जातीं: उनकी `{{result…}}` बाइंडिंग टूल के नतीजे से हर बार उसके चलने पर भरी जाती हैं ([आपके टूल के लिए कार्ड](./plugins.md#cards-for-your-tools))।

### बॉट

`com.casama/bots/<id>.json` गैलरी का बॉट फ़ॉर्मैट है, साथ में वह जो बॉट को पैक से मिलता है:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` `skills/` के फ़ोल्डरों के नाम लेती है, `routines` `com.casama/routines/` की फ़ाइलों के, और `tools` `mcp.json` के सर्वरों के। जो बॉट टूल का नाम लेते हैं, उन्हें प्लगइन के सर्वर मिलते हैं; जब कोई बॉट कोई नाम न ले, तो पैक के हर बॉट को वे मिलते हैं।
- `autonomy` `ask_always` या `ask_risky` होती है। पैक का बॉट कभी पूरी तरह स्वायत्त नहीं शुरू होता: `autonomous` को चेतावनी के साथ `ask_risky` कर दिया जाता है।
- `rules` सिर्फ़ यह सीमित करते हैं कि बॉट क्या कर सकता है: `ask` (पहले पूछे) या `hand_off` (कोई व्यक्ति करे), जो `tool`, `group` या `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`) से मिलाए जाते हैं। जो नियम अनुमति देते हैं वे छोड़ दिए जाते हैं। ज़्यादा से ज़्यादा 20।
- `knowledge` बॉट के पढ़ने के ज़्यादा से ज़्यादा 5 स्रोत हैं: `website` (एक `https` पता, `max_pages` ज़्यादा से ज़्यादा 200, डिफ़ॉल्ट 20) या `github` (एक `github.com` रिपॉज़िटरी)। वे रोज़ सिंक होते हैं, जिसमें थोड़ी लागत लगती है, इसलिए प्रिव्यू पेज गिनकर बताता है।

### रूटीन

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

रूटीन उस बॉट पर चलता है जो उसे सूचीबद्ध करता है, नहीं तो उस पर जो व्यक्ति चुने, नहीं तो पैक के पहले बॉट पर। जिस पैक को Casama ने रिव्यू नहीं किया, उसके रूटीन बंद शुरू होते हैं।

### ऐप और लुक

`com.casama/apps/<id>/app.json` गैलरी का ऐप फ़ॉर्मैट है, साथ में एक `name`। पैक का ऐप उस वर्कस्पेस की ऐप सूची में `<pack>.<id>` के रूप में जुड़ता है। कोई ऐप किसी ऐसे बिल्ट-इन या गैलरी ऐप का नाम इस्तेमाल नहीं कर सकता जो किसी और होस्ट से बात करता है।

लुक गैलरी की थीम, स्कीम और वॉलपेपर फ़ाइलें हैं, साथ में एक `name`। इंस्टॉल के बाद वे डिवाइस पर पेश किए जाते हैं; वे किसी का लुक अपने आप कभी नहीं बदलते।

## वह कहाँ तक पहुँच सकता है

प्रिव्यू और `plugin-check` लेखक के कहे से नहीं, फ़ाइलों से यह निकालते हैं:

- क्या वह कोड चलाता है, और कितने बॉट के कंप्यूटर पर;
- हर वह होस्ट जिससे उसके सर्वर, ऐप और जानकारी बात करते हैं;
- वे सीक्रेट और सेटिंग जो वह माँगता है;
- डिफ़ॉल्ट जवाबों के साथ उसके रूटीन एक हफ़्ते में कितने शेड्यूल्ड रन बनाते हैं;
- उसके बॉट कितने जानकारी स्रोत और पेज पढ़ते हैं।

जो अपडेट ज़्यादा दूर तक पहुँचता है (नए होस्ट, सीक्रेट या सर्वर), वह इंस्टॉल से पहले फिर पूछता है।

## इंस्टॉल, अपडेट, हटाना

- **इंस्टॉल** करने से सामान्य बॉट, स्किल, रूटीन और कनेक्शन बनते हैं। बॉट उन्हीं सीमाओं और मॉडल नीति से गुज़रते हैं जिनसे आपका बनाया बॉट गुज़रता है। वर्कस्पेस स्किल के लिए एडमिन चाहिए; किसी और के लिए वे नोट के साथ छोड़ दी जाती हैं। वर्कस्पेस के गैलरी नियम (**सेटिंग्स > गैलरी**) लागू होते हैं: डायरेक्टरी पैक पर उसकी प्लगइन एंट्री (`plugin/<id>`) से, लिंक पर उसकी रिपॉज़िटरी (`repo/<owner>:<repo>`) से, फ़ाइल या शेयर लिंक पर उसके नाम (`pack/<name>`) से। जब एडमिन की मंज़ूरी चाहिए हो, तो पूरा अनुरोध उनके लिए रुका रहता है।
- **अपडेट** करने पर हर बॉट, स्किल, रूटीन, ऐप, लुक और सर्वर का अंतर दिखता है। जो आपने बदला वह आपका ही रहता है, जब तक आप पैक का वर्शन न चुनें; जो नए वर्शन ने छोड़ा, वह आपके पास रहता है।
- **हटाने** पर पैक के टूल और वे आइटम जाते हैं जो आपने नहीं बदले। बॉट तब तक रहते हैं जब तक आप उन्हें हटाने को न कहें, और जो आपने बदला वह भी रहता है।

## पैक के रूप में शेयर करें

कोई भी बॉट को पैक में बदल सकता है: ऐप में **पैक के रूप में शेयर करें**, `casama packs export`, या `POST /v1/orgs/{id}/packs/export`। यह बॉट के पर्सोना, स्किल (उनकी फ़ाइलों के साथ), शेड्यूल्ड रूटीन, उनके इस्तेमाल किए ऐप (नाम से, साइन-इन कभी नहीं), उनके प्लगइन (लिंक और कमिट से) और, चाहें तो, इस डिवाइस का लुक लिखता है। मेमोरी, चैट, फ़ाइलें और सीक्रेट कभी इसमें नहीं जाते। शेयर करने से पहले हर फ़ाइल को उन चीज़ों के लिए स्कैन किया जाता है जो कुंजी जैसी दिखती हैं और वर्कस्पेस के अपने सीक्रेट मानों के लिए।

शेयर लिंक (`POST /v1/orgs/{id}/packs/share`) साइन इन किसी भी व्यक्ति के लिए 30 दिन तक चलता है, और उसे समय से पहले ख़त्म या रिपोर्ट किया जा सकता है।

## जाँचें

```sh
npx @casama/plugin-check my-kit --strict
```

यह पैक के बॉट, स्किल, रूटीन, ऐप, लुक, नियम, सवाल और पहुँच प्रिंट करता है, और जो भी Casama ठुकराता, उस पर फ़ेल होता है। `casama init` का GitHub वर्कफ़्लो हर पुश पर यही जाँच चलाता है।

## API

| | |
|---|---|
| `POST /v1/packs/preview` | पैक क्या लाता है: `url` (और `commit`), `gallery_id`, `share_token` या `files` दें |
| `POST /v1/packs` | इंस्टॉल: वही स्रोत और साथ में `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`। 201 इंस्टॉल हुआ, 202 एडमिन के इंतज़ार में |
| `GET /v1/packs?org_id=` | इंस्टॉल किए पैक, हर आइटम के साथ और यह कि आपने उसे बदला या नहीं |
| `GET`/`POST /v1/packs/{id}/update` | नया वर्शन अंतर के रूप में; उसे `commit`, `take_theirs`, `confirm_reach` से लागू करें |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | हटाएँ |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | पैक के रूप में शेयर करें |
| `GET`/`DELETE /v1/pack-shares/{token}` | शेयर लिंक का प्रिव्यू; उसे ख़त्म करें |
| `GET /v1/gallery/packs` | पैक शेल्फ़ |

इनके अलावा: [CLI](./cli.md) में `casama packs preview|install|list|update|remove|export`, [TypeScript क्लाइंट](./typescript.md) में `client.packs`, [Dart SDK](./sdk.md) में `client.packs`, और MCP पर `list_packs`, `preview_pack` और `install_pack`।

## सीमाएँ

हर बॉट के लिए 5 बॉट, 30 स्किल, 20 रूटीन, 12 ऐप, 12 लुक, 12 includes, 6 सवाल, 20 नियम और 5 जानकारी स्रोत; प्लगइन की सीमाएँ (400 फ़ाइलें, 10 MB) पूरे फ़ोल्डर पर लागू होती हैं।
