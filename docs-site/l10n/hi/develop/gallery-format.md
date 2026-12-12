# गैलरी कैटलॉग का फ़ॉर्मैट

[गैलरी](https://gallery.casama.ai) आइटम का एक फ़ोल्डर है जिसमें कोई भी [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) पर पुल रिक्वेस्ट से कुछ जोड़ सकता है। एक चेकर फ़ोल्डरों को कुछ JSON फ़ाइलों में बदलता है, जिन्हें Casama सर्वर, ऐप और वेब गैलरी पढ़ते हैं। यह पेज फ़ोल्डरों, `item.json` के हर फ़ील्ड, स्किल टेस्ट, स्टार्टर सेट और चेकर की लिखी फ़ाइलों का वर्णन करता है। इसी तरह बना कोई भी फ़ोल्डर मान्य कैटलॉग है, इसलिए आप अपना भी चला सकते हैं।

## फ़ोल्डर

हर आइटम एक फ़ोल्डर है जिसका नाम उसकी ID है (छोटे अक्षर, अंक और डैश):

| प्रकार | फ़ोल्डर | `item.json` के साथ की फ़ाइलें | लाइसेंस |
| --- | --- | --- | --- |
| थीम | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| कलर स्कीम | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| वॉलपेपर | `wallpapers/<id>/` | `wallpaper.json`, उसकी तस्वीर | CC0-1.0, CC-BY-4.0 |
| स्किल | `skills/<id>/` | `SKILL.md`, उसकी इस्तेमाल की कोई भी फ़ाइल, वैकल्पिक `tests.json` | MIT, Apache-2.0 |
| ऐप | `apps/<id>/` | `app.json`, वैकल्पिक `logo.svg` | CC0-1.0 |
| स्टार्टर बॉट | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 या CC-BY-4.0 |
| रूटीन आइडिया | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 या CC-BY-4.0 |
| प्लगइन | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| स्टार्टर सेट | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

हर प्रकार के दस्तावेज़ (`theme.json`, `app.json`, `bot.json` और बाकी) का वर्णन कैटलॉग के [README](https://github.com/stackwares/casama-gallery#readme) में है।

### कवर चित्र

स्किल, स्टार्टर बॉट, रूटीन आइडिया, प्लगइन और स्टार्टर सेट `item.json` के पास एक वैकल्पिक पेंट किया हुआ कवर, `cover.webp`, रख सकते हैं। वह असली WebP तस्वीर होनी चाहिए, चौकोर, हर तरफ़ 256 से 1024 px और ज़्यादा से ज़्यादा 80 KB की। कवर सिर्फ़ दिखावट के लिए है: वह आइटम के `files`, `sha256` और `size` से बाहर रहता है, इसलिए उसे जोड़ने या बदलने से आइटम का हैश नहीं बदलता और वह अपडेट के रूप में नहीं दिखता। जब वह हो, तो इंडेक्स रिकॉर्ड में `cover` आ जाता है (जैसे `"sets/founder-kit/cover.webp"`, कैटलॉग रूट के सापेक्ष), और सर्वर ऐप को कैटलॉग के अपने पते पर एक पूरा URL देता है। ऐप उसे गैलरी कार्ड और अपने पिकर में दिखाता है।

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| फ़ील्ड | स्वरूप | नियम |
| --- | --- | --- |
| `name` | स्ट्रिंग | 1 से 60 अक्षर। |
| `author` | `{ name, url?, handle? }` | `name` ज़्यादा से ज़्यादा 80 अक्षर, `url` https। `handle` (`[a-z0-9-]`, ज़्यादा से ज़्यादा 39) लेखक के आइटम एक लेखक पेज पर इकट्ठा करता है; उसके बिना आइटम नाम के स्लग से इकट्ठा होते हैं। |
| `license` | स्ट्रिंग | ऊपर दिए उस प्रकार के लाइसेंस में से एक। |
| `tags` | string[] | ज़्यादा से ज़्यादा 8, हर एक `[a-z0-9-]` और ज़्यादा से ज़्यादा 24 अक्षर का। |
| `category`, `icon` | स्ट्रिंग | स्किल की कैटलॉग श्रेणी (स्किल के लिए ज़रूरी) और Lucide आइकन का नाम। |
| `featured` | बूलियन | पसंद के रूप में दिखाया जाता है। |
| `pick` | स्ट्रिंग | ज़्यादा से ज़्यादा 140 अक्षर: यह पसंद क्यों है। सिर्फ़ `featured: true` के साथ। |
| `retired` | बूलियन | सूचियों से छिपा हुआ; जिन्होंने उसे जोड़ा था, उनके पास वह बना रहता है। |
| `replaced_by` | `{ type, id }` | हटाए गए आइटम की जगह क्या इस्तेमाल हो। यह मौजूद होना चाहिए। |
| `version` | पूर्णांक | 1 से शुरू होता है। जब आइटम में ऐसा बदलाव हो जिसके लिए लोगों को अपडेट करना चाहिए, तब इसे बढ़ाएँ। |
| `added` | `YYYY-MM-DD` | **ज़रूरी।** जिस दिन वह गैलरी में आया। |
| `updated` | `YYYY-MM-DD` | वैकल्पिक। डिफ़ॉल्ट सबसे नई चेंजलॉग तारीख़ है, नहीं तो `added`। |
| `changelog` | `[{ version, date, note, breaking? }]` | सबसे नया पहले, वर्शन घटते क्रम में, और सबसे ऊपर वाला `version` के बराबर। `version` 1 से ऊपर होने पर ज़रूरी। `note` ज़्यादा से ज़्यादा 160 अक्षर। `breaking: true` होने पर ऐप अपडेट से पहले पूछता है। |
| `examples` | string[] | 1 से 3 प्रॉम्प्ट, ज़्यादा से ज़्यादा 160 अक्षर के, जिन्हें लोग आज़मा सकें। स्किल, ऐप और बॉट के लिए। |
| `access` | ऑब्जेक्ट | आइटम किस चीज़ को छू सकता है। स्किल, ऐप, रूटीन, बॉट और प्लगइन के लिए। नीचे देखें। |
| `needs` | `{ apps?, skills? }` | रूटीन या बॉट को पहले क्या चाहिए। नीचे देखें। |
| `inputs` | question[] | रूटीन या बॉट जोड़ते समय पूछे जाने वाले ज़्यादा से ज़्यादा 6 सवाल। नीचे देखें। |
| `remix_of` | `{ type, id }` | वह गैलरी आइटम जिस पर यह आधारित है। यह मौजूद होना चाहिए। |
| `min_app`, `min_server` | `x.y.z` | वह सबसे पुराना ऐप या सर्वर वर्शन जो उसे इस्तेमाल कर सकता है। पुराने ऐप उसे छिपा देते हैं; पुराने सर्वर उसे छोड़ देते हैं। |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | इन दिनों के बीच मौसमी पंक्ति में दिखता है। साल के अंत को पार कर सकता है (`12-01` से `01-06`)। |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` और `writes`: ज़्यादा से ज़्यादा 8 सादे वाक्यांश, हर एक ज़्यादा से ज़्यादा 40 अक्षर का, उस व्यक्ति के लिए लिखा जो उसे जोड़ रहा है (“आपकी शेयर की गई फ़ाइलें”, “Word फ़ाइलें बनाता और बदलता है”)।
- `runs_code` और `computer`: क्या वह कोड चलाता है और उसे बॉट का कंप्यूटर चाहिए। जो स्किल स्क्रिप्ट लाती है (`.py`, `.sh`, `.js` और ऐसी फ़ाइलें), उसे दोनों हमेशा मिलते हैं, और `false` लिखना एरर है।
- `credits`: `none`, `low`, `medium` या `high`, यानी एक रन की लागत का मोटा अंदाज़ा।

जब कोई अपडेट `access` बढ़ाता है (कोई नया पढ़ना या लिखना, या जहाँ कोड नहीं था वहाँ कोड), तो ऐप अंतर दिखाता है और अपडेट से पहले पूछता है।

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` गैलरी ऐप की ID या बिल्ट-इन ऐप की ID होते हैं (`gmail`, `google_calendar`, `slack`, `github` और बाकी)। `skills` गैलरी स्किल की ID होते हैं। आइटम इंस्टॉल करने पर स्किल भी इंस्टॉल होती हैं, और हर ऐप कनेक्ट करने के चरण दिखाए जाते हैं।

### inputs

रूटीन या बॉट जोड़ते समय पूछे जाने वाले सवाल। हर जवाब रूटीन के `instructions_md` में या बॉट के `persona` और `starters` में `{{key}}` की जगह भरता है।

| फ़ील्ड | नियम |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, अनोखा। |
| `label` | 1 से 60 अक्षर। |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24 घंटे) या `timezone` (`Europe/Berlin`, `UTC`)। |
| `options` | सिर्फ़ `choice` के लिए: 2 से 8 विकल्प, हर एक ज़्यादा से ज़्यादा 60 अक्षर का। |
| `default` | ज़रूरी, 1 से 120 अक्षर, प्रकार के अनुसार। फ़ॉर्म इसी से शुरू होता है, और इनपुट से पहले के सर्वर इसे इस्तेमाल करते हैं। |
| `help` | वैकल्पिक, ज़्यादा से ज़्यादा 120 अक्षर। |

`time` नाम वाला `time` इनपुट रूटीन का शेड्यूल भी तय कर सकता है:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

हर प्लेसहोल्डर के लिए एक इनपुट चाहिए, और हर इनपुट इस्तेमाल होना चाहिए। जवाबों में `{` या `}` नहीं हो सकते।

## स्किल टेस्ट

स्किल फ़ोल्डर में 1 से 5 केस वाली `tests.json` हो सकती है:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` ज़्यादा से ज़्यादा 500 अक्षर का और `expect`, सादे शब्दों में रूब्रिक, ज़्यादा से ज़्यादा 300 अक्षर का होता है। फ़ाइल बाकी फ़ाइलों की तरह स्किल का हिस्सा है। Casama रिपॉज़िटरी में `node scripts/gallery-skill-tests.mts` हर प्रॉम्प्ट को स्किल लोड करके चलाता है और एक मॉडल से जवाब को `expect` के सामने जँचवाता है (इसके लिए `OPENROUTER_API_KEY` चाहिए; `GALLERY_TEST_MODEL` और `GALLERY_JUDGE_MODEL` मॉडल चुनते हैं)। यह `tested.json` लिखता है:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

जो स्किल अपने मौजूदा वर्शन पर पास हुई, उसके रिकॉर्ड में `tested: { version, date }` आ जाता है, जिसे ऐप **समीक्षित** के रूप में दिखाता है।

## स्टार्टर सेट

`sets/<id>/set.json` वे आइटम बंडल करती है जिन्हें लोग अक्सर साथ जोड़ते हैं:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` ज़्यादा से ज़्यादा 200 अक्षर, `icon` एक Lucide नाम, और `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` या `plugin` प्रकार के 2 से 12 आइटम। हर एक गैलरी में होना चाहिए और हटाया हुआ नहीं होना चाहिए। सेट के `tags` (`item.json` में) ऑनबोर्डिंग में उसके मिलान वाले शब्द भी होते हैं: जिस सेट के टैग उन शब्दों से मिलते हैं जो कोई अपना काम बताते हुए कहता है, वह सुझाया जाता है। सेट को कम से कम तीन टैग दें।

## सूचियाँ

`lists/<id>.json` में वह सामग्री है जिसे Casama अपनी बिल्ट-इन कॉपी की जगह पढ़ता है (D-372)। यह आइटम नहीं है: न फ़ोल्डर, न `item.json`, सिर्फ़ एक `name`, एक `version`, एक `updated` तारीख़ और सूची के फ़ील्ड। जो सूची पढ़ी न जा सके, या कोई छूटा फ़ील्ड, बिल्ट-इन कॉपी पर लौट जाता है, और गैलरी का टेक्स्ट ऐप में सिर्फ़ अंग्रेज़ी में दिखता है।

| फ़ाइल | क्या रखती है |
| --- | --- |
| `search-words.json` | `words`: अतिरिक्त शब्द जिनसे गैलरी खोज भी मिलान करती है, `{ "email": ["mail", "inbox"] }`, हर कुंजी के लिए ज़्यादा से ज़्यादा 12। ऐप, बॉट के `gallery.search` और MCP सर्वर इसे पढ़ते हैं। |
| `welcome.json` | `focus`: वेलकम चैट के विकल्प, तय ID के हिसाब से (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), हर एक में `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), ज़्यादा से ज़्यादा 4 `starters` (बॉट ID) और 4 `apps`। |
| `starters.json` | खाली स्क्रीन के स्टार्टर: `library` (`id`, `label`, `prompt`, Lucide `icon`, `hue` में से ज़्यादा से ज़्यादा 9), `tasks` और `support` (`id`, `text` में से ज़्यादा से ज़्यादा 6)। |
| `app-curation.json` | सिर्फ़ बिल्ट-इन ऐप के दिखने वाले फ़ील्ड: `apps` (`id`, वैकल्पिक `name`, `description`, `color`, `featured`), `order`, और `starter_apps` (खाली चैट के लिए ज़्यादा से ज़्यादा 8 ID)। साइन-इन, स्कोप और सर्वर के पते कोड में ही रहते हैं। |

चेकर इन्हें `lists.json` में `{ type: "list", id, name, version, updated, document }` रिकॉर्ड के रूप में लिखता है। सर्वर `lists.json` सिर्फ़ मुख्य गैलरी से पढ़ते हैं, जोड़े गए किसी कैटलॉग से कभी नहीं।

Casama में बने 26 स्टार्टर बॉट भी `bots/` में अपनी ID के साथ हैं, और गैलरी की कॉपी बिल्ट-इन कॉपी पर भारी पड़ती है।

## पैक

पैक किसी भी प्लगइन की तरह सूचीबद्ध होता है: जाँचे हुए कमिट से बँधी एक `plugins/<id>/plugin.json` एंट्री। जब उस कमिट के फ़ोल्डर में `com.casama/pack.json` हो, तो सर्वर उसे **पैक** शेल्फ़ पर दिखाता है और बताता है कि उसमें क्या है (फ़ोल्डर से निकाला जाता है, कमिट के हिसाब से कैश होता है), और स्टार्टर सेट उसी शेल्फ़ पर दिखते हैं। डायरेक्टरी पैक इंस्टॉल करना प्लगइन एंट्री के उपयोग और रिवॉर्ड में गिना जाता है। फ़ॉर्मैट के लिए [पैक](/develop/packs) देखें।

## चेकर की लिखी फ़ाइलें

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| फ़ाइल | क्या रखती है |
| --- | --- |
| `index.json` | थीम, कलर स्कीम, वॉलपेपर और स्किल। |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | बाकी प्रकार, हर एक की अपनी फ़ाइल। |
| `lists.json` | [सूचियाँ](#lists)। |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`। |
| `prompts.json` | फ़ॉलो-अप और सेटअप प्रॉम्प्ट: `{ schema: 1, items: [{ id, version, text }] }` ([प्रॉम्प्ट](#prompts) देखें)। |
| `prompts/versions.json` | हर प्रॉम्प्ट का वर्शन और उसके टेक्स्ट का sha256; बदले टेक्स्ट को अगला वर्शन मिलता है। |
| `manifest.json` | ऊपर की हर फ़ाइल पर `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }`। `created` कैटलॉग की सबसे नई `updated` तारीख़ है। |
| `manifest.sig` | CI में `node sign.mjs` से लिखी जाती है, कभी कमिट नहीं होती। |

`index.json` में सिर्फ़ चार मूल प्रकार रहते हैं, क्योंकि दूसरे प्रकारों से पहले के ऐप और सर्वर उन्हें पढ़ नहीं सकते; हर नए प्रकार की अपनी फ़ाइल होती है। हर सूची फ़ाइल `{ "schema": 1, "items": [...] }` होती है, और हर रिकॉर्ड ऐसा दिखता है:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

फ़ील्ड तभी आते हैं जब आइटम में वे हों: `category`, `icon`, `description`, `requires` (लुक को ऐप से क्या चाहिए), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` और `tested`। `document` वह है जो कार्ड या इंस्टॉल को दूसरे अनुरोध के बिना चाहिए; इनपुट वाले रूटीन या बॉट के लिए उसमें डिफ़ॉल्ट भरे होते हैं, और `template` फ़ील्ड को उनके प्लेसहोल्डर के साथ रखता है। `sha256` फ़ोल्डर की हर फ़ाइल को कवर करता है (क्रमबद्ध पाथ, लंबाई और बाइट), और इंस्टॉल उसे जाँचते हैं।

## कोडिंग एजेंट

`coding-agents.json` उन [कोडिंग एजेंट](/guide/coding-agents) की सूची है जिन्हें बॉट इस्तेमाल कर सकते हैं। इसे Casama लिखता है; बाहर से आई पुल रिक्वेस्ट ठुकरा दी जाती हैं, और चेकर इसे जाँचता है पर कभी दोबारा नहीं लिखता। सर्वर इसे सिर्फ़ मुख्य गैलरी से पढ़ता है, और तभी जब साइन किया मैनिफ़ेस्ट इसे कवर करे, नहीं तो अपनी बिल्ट-इन सूची इस्तेमाल करता है। जो एंट्री सर्वर न पढ़ सके, या जिसका `min_server` सर्वर से नया हो, छोड़ दी जाती है और उसी ID की बिल्ट-इन एंट्री रखी जाती है।

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` में `where` की हर जगह (`my_computer`, `bot_computer`) के लिए एक टेम्पलेट होता है। प्लेसहोल्डर सिर्फ़ `{task}`, `{folder}` और `{result_file}` हैं, पूरे शब्द के रूप में; सर्वर उनके मान को कोट करता है। टेम्पलेट का हर कमांड `bin` से शुरू होता है; कोट, `;`, `&&`, `||`, `|` और `2>&1` जैसे रीडायरेक्शन की अनुमति है, जबकि `$`, बैकटिक और दूसरे प्लेसहोल्डर की नहीं।
- `result`: `json_result`, `marker` (`{result_file}` के साथ), `json_field:<name>`, `stream_json` या `tail`।
- वैकल्पिक: `browser` (`claude` या `codex`, ब्राउज़र टूल के फ़्लैग), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`।
- Claude Code, Codex, Cursor, Pi और T3 Code के अलावा बाकी कोडिंग एजेंट के लिए हर कंप्यूटर पर एक बार “Allow” करना पड़ता है।

## प्रॉम्प्ट

`prompts/<id>.md` में वह टेक्स्ट है जिसे बॉट फ़ॉलो-अप और सेटअप इंटरव्यू के लिए मानते हैं (D-374)। सर्वर `prompts.json` हर 15 मिनट में अपने मुख्य कैटलॉग से पढ़ता है, किसी अतिरिक्त स्रोत से कभी नहीं, और जो प्रॉम्प्ट छूटा हो या अपनी जाँच में फ़ेल हो उसके लिए बिल्ट-इन कॉपी इस्तेमाल करता है, इसलिए रिव्यू की गई एक पुल रिक्वेस्ट बिना डिप्लॉय के हर बॉट का बर्ताव बदल देती है।

| ID | किसलिए |
| --- | --- |
| `checkin.brief` | सुबह का सारांश। |
| `checkin.scan` | फ़ॉलो-अप स्कैन। |
| `checkin.setup_scan` | सेटअप के बाद के पहले स्कैन में जोड़ा जाता है। |
| `checkin.reason.connection`, `checkin.reason.event` | उस स्कैन में जोड़ा जाता है जिसे किसी ऐप कनेक्शन या ऐप के बदलाव ने शुरू किया। |
| `setup.guide` | सेटअप इंटरव्यू। |

जिन हिस्सों को कोड जाँचता है, वे इन फ़ाइलों में नहीं हैं और नहीं हो सकते: सारांश की शुरुआती लाइन (“Write my morning brief for today.”), स्कैन की (“Check-in scan.”), “Quiet day” और `NOTHING_NEW` जवाब और सेटअप सारांश का “You're all set.”। सर्वर उन्हें टेक्स्ट के आसपास जोड़ता है, और चेकर उन्हें रखने वाली फ़ाइल ठुकरा देता है। टेक्स्ट 20 से 8000 अक्षर के होते हैं।

`node check.mjs` बदले हुए प्रॉम्प्ट को अगला वर्शन देता है; `prompts.json` या `versions.json` पुरानी हो तो `--check` फ़ेल होता है। जो पुल रिक्वेस्ट किसी प्रॉम्प्ट को बदलती है, वह प्रॉम्प्ट evals को असली मॉडल पर चलाती है (`packages/evals/src/prompts.ts`, `.github/workflows/evals.yml` का `prompts` जॉब): शांत दिन का सारांश अब भी “Quiet day” से शुरू होता है, खाली स्कैन अब भी `NOTHING_NEW` जवाब देता है, और सेटअप इंटरव्यू अब भी कार्ड से खुलता है। ये हर रात भी चलते हैं। हाथ से:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## साइनिंग

Casama सर्वर `manifest.sig` को, जो `manifest.json` के ठीक-ठीक बाइट पर base64 Ed25519 सिग्नेचर है, कैटलॉग की पब्लिक कुंजी से जाँचता है, फिर जो भी JSON फ़ाइल पढ़ता है उसे मैनिफ़ेस्ट के हैश से जाँचता है। अपना कैटलॉग साइन करने के लिए:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` PKCS8 PEM या base64 में 32 बाइट का कच्चा सीड होता है; पब्लिक कुंजी base64 में 32 कच्चे बाइट हैं। निजी कुंजी अपने CI के सीक्रेट में रखें, रिपॉज़िटरी में कभी नहीं।

## संबंधित

- [बॉट टेम्पलेट का फ़ॉर्मैट](/develop/bot-templates)
- [प्लगइन](/develop/plugins)
- [AI असिस्टेंट के साथ बनाएँ](/develop/agents): `casama-gallery` स्किल आपके लिए आइटम जोड़ती है
