# CLI

`casama` Casama का कमांड-लाइन क्लाइंट है। यह किसी भी Casama सर्वर से बात करता है: साइन इन, वर्कस्पेस और उनके लोग, मॉडल कुंजियाँ और बॉट मैनेज करना, बॉट से चैट करना और उसे काम करते देखना, बातचीत, मंज़ूरियाँ, रूटीन, टास्क, निगरानी, मेमोरी, स्किल, प्लगइन, ऐप, सीक्रेट, जानकारी, चैनल, प्रोजेक्ट, लाइब्रेरी और बिलिंग पढ़ना और मैनेज करना, बॉट के कंप्यूटर में पहुँचना, रूटीन और स्किल को फ़ाइलों के रूप में ले जाना, और अपना सर्वर चलाना। हर कमांड स्क्रिप्ट के लिए JSON प्रिंट कर सकता है।

## इंस्टॉल

### Homebrew (macOS और Linux)

```sh
brew install stackwares/tap/casama
```

### रिलीज़ बाइनरी

[GitHub](https://github.com/casama-ai/casama-releases/releases) पर हर CLI रिलीज़ (टैग `cli-v<version>`) में हर प्लेटफ़ॉर्म के लिए नेटिव बाइनरी है, साथ में SHA-256 चेकसम फ़ाइल:

| प्लेटफ़ॉर्म | फ़ाइल |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

बाइनरी अपने-आप में पूरी है: Dart रनटाइम की ज़रूरत नहीं।

### सोर्स से

[Dart SDK](https://dart.dev/get-dart) 3.13 या उसके बाद के वर्शन और रिपॉज़िटरी के क्लोन के साथ:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## कनेक्ट करें और साइन इन करें

जब तक आप उसे कहीं और न दिखाएँ, CLI Casama Cloud (`https://api.casama.ai`) से बात करता है। अपने सर्वर के लिए उसका पता एक बार सेव करें, फिर लॉग इन करें:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` आपका पासवर्ड माँगता है (या `CASAMA_PASSWORD` पढ़ता है)। अगर आपके खाते में टू-स्टेप साइन-इन है, तो वह आपके ऑथेंटिकेटर ऐप से कोड माँगता है (या `--code`, या `CASAMA_2FA_CODE` लेता है)। `--magic-link` के साथ, वह पासवर्ड की जगह आपको वन-टाइम कोड ईमेल करता है और उसे टाइप करने को कहता है। स्क्रिप्ट में कोड से साइन इन दो बार चलाकर करें: `casama login -e <email> --magic-link </dev/null` ईमेल भेजकर रुक जाता है (उसके इनपुट पर कोई कोड नहीं है), फिर `casama login -e <email> --magic-code <code>` दूसरा ईमेल भेजे बिना साइन इन कर देता है।

ज़्यादातर कमांड एक वर्कस्पेस में काम करते हैं। डिफ़ॉल्ट सेट कर दें ताकि हर बार `--org` न देना पड़े:

```sh
casama org list
casama org use acme
```

### सेटिंग कहाँ रहती हैं

| फ़ाइल | इसमें क्या है |
| --- | --- |
| `~/.config/casama/config.json` | सेव किया `api_url` और डिफ़ॉल्ट `org` |
| `~/.config/casama/session.json` | आपका सेशन (एक्सेस और रिफ़्रेश टोकन), जो सिर्फ़ आपके पढ़ने लायक है |

Windows पर फ़ोल्डर `%APPDATA%\casama` है। दूसरा फ़ोल्डर इस्तेमाल करने के लिए `CASAMA_CONFIG_DIR` सेट करें, जैसे हर सर्वर के लिए एक। CLI सेशन खुद रिफ़्रेश करता है; `casama logout` उसे हटा देता है।

API का पता इस क्रम में आता है: `--api`, `CASAMA_API_URL`, सेव किया `api_url`, और आख़िर में `https://api.casama.ai` (Casama Cloud)। `casama config` दिखाता है कि कौन-सा इस्तेमाल हो रहा है।

## ग्लोबल विकल्प

| विकल्प | मतलब |
| --- | --- |
| `--api <url>` | इस कमांड के लिए API बेस URL |
| `--json` | टेक्स्ट की जगह JSON प्रिंट करें ([स्क्रिप्टिंग](#scripting-with-json) देखें) |
| `--version` | CLI का वर्शन प्रिंट करें |
| `-h`, `--help` | किसी भी कमांड की मदद, `casama help <command>` भी |

ग्लोबल विकल्प कमांड से पहले रखें: `casama --json bot list`।

कई कमांड `--org` (`-o`) लेते हैं: वर्कस्पेस का स्लग या ID। इसके बिना वे `casama org use` का डिफ़ॉल्ट इस्तेमाल करते हैं। बॉट को ID या नाम से बुलाया जा सकता है (अक्षरों के केस से फ़र्क़ नहीं पड़ता)।

जो कमांड डिलीट करते हैं, रद्द करते हैं, रीसेट करते हैं या पैसे खर्च करते हैं, वे सिर्फ़ बताते हैं कि वे क्या करेंगे, जब तक आप `--yes` (`-y`) न दें। `--json` के साथ वे `{"would": ..., "confirm": "--yes"}` प्रिंट करते हैं। लंबे टेक्स्ट विकल्प (`--persona`, `--instructions`, `--notes` और ऐसे) टेक्स्ट को फ़ाइल से पढ़ने के लिए `@file` मानते हैं।

## कमांड

### खाता और साइन-इन

| कमांड | यह क्या करता है |
| --- | --- |
| `casama config [--api-url <url>]` | API का पता और कॉन्फ़िग फ़ोल्डर दिखाएँ; `--api-url` के साथ पता सेव करें |
| `casama signup --email <email> [--password <pw>]` | खाता बनाएँ। अगर सर्वर पुष्टि का ईमेल भेजे, तो उसकी पुष्टि करें, फिर लॉग इन करें। |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | लॉग इन करें। `-e`, `--email` का छोटा रूप है। `--code` टू-स्टेप साइन-इन कोड है; `--magic-code` ईमेल से आया वन-टाइम कोड है। |
| `casama logout` | सेव किया सेशन भूल जाएँ |
| `casama whoami` | आपका ईमेल और आपके वर्कस्पेस, हर एक में आपकी भूमिका के साथ |
| `casama pair` | QR कोड दिखाएँ जो इस CLI के सर्वर पर किसी फ़ोन को आपके रूप में साइन इन करता है। यह पाँच मिनट के लिए, एक बार चलता है। इसे शेयर न करें: जो भी इसे स्कैन करेगा, वह आपके रूप में साइन इन हो जाएगा। |
| `casama account export [-o <file.zip>]` | वह सब कुछ जो आप देख सकते हैं JSON फ़ाइलों की ZIP के रूप में डाउनलोड करें (डिफ़ॉल्ट `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | कुछ समय की मोहलत के बाद अपना खाता और वे वर्कस्पेस डिलीट करें जिनके आप अकेले ओनर हैं। जब तक आप `--confirm` न दें, आपसे अपना ईमेल टाइप करने को कहा जाता है। |

`--email` `CASAMA_EMAIL` से और `--password` `CASAMA_PASSWORD` से भी आ सकता है।

`pair` किसी भी सर्वर के साथ चलता है, Casama Cloud के साथ भी। अगर सर्वर सिर्फ़ आपके अपने कंप्यूटर या नेटवर्क पर जवाब देता है, तो `pair` यह बता देता है: कहीं और के फ़ोन के लिए पहले [रिमोट एक्सेस](#self-hosting-selfhost) चाहिए (`casama selfhost remote on`)।

### वर्कस्पेस: `org` और `invite`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama org list` | आपके वर्कस्पेस: स्लग, नाम और भूमिका |
| `casama org create <name> [--slug <slug>]` | वर्कस्पेस बनाएँ; आप उसके ओनर बन जाते हैं |
| `casama org use <slug or id>` | दूसरे कमांड के लिए डिफ़ॉल्ट वर्कस्पेस सेट करें |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | डिफ़ॉल्ट वर्कस्पेस में, या `--org` में किसी को इनवाइट करें (भूमिका का डिफ़ॉल्ट `member` है) |
| `casama invite accept <token>` | इनवाइट टोकन से वर्कस्पेस में जुड़ें |
| `casama org members` | वर्कस्पेस के लोग और उनकी भूमिकाएँ |
| `casama org invites` | बाकी ईमेल इनवाइट |
| `casama org invite-resend <invite id>` | बाकी इनवाइट ईमेल दोबारा भेजें |
| `casama org invite-revoke <invite id> [--yes]` | बाकी इनवाइट रद्द करें |
| `casama org invite-batch <file> [--role member\|admin]` | ईमेल पतों की फ़ाइल से कई लोगों को इनवाइट करें |
| `casama org invite-links` | इनवाइट लिंक जिनसे लोग जुड़ सकते हैं |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | इनवाइट लिंक बनाएँ |
| `casama org invite-link-delete <link id> [--yes]` | इनवाइट लिंक बंद करें |
| `casama org requests` | वे लोग जो ऐसे लिंक से जुड़ने का इंतज़ार कर रहे हैं जिसमें मंज़ूरी चाहिए |
| `casama org request <request id> approve\|deny` | जुड़ने का अनुरोध मंज़ूर या नामंज़ूर करें |
| `casama org rename <new name>` | वर्कस्पेस का नाम बदलें |
| `casama org settings [key=value ...]` | वर्कस्पेस की सेटिंग दिखाएँ, या कुछ बदलें |
| `casama org mcp-keys` | वे कुंजियाँ जिनसे दूसरे टूल MCP के ज़रिए वर्कस्पेस तक पहुँचते हैं |
| `casama org mcp-key-create <name>` | MCP कुंजी बनाएँ। कुंजी एक ही बार दिखती है। |
| `casama org mcp-key-delete <key id> [--yes]` | MCP कुंजी रद्द करें; उसे इस्तेमाल करने वाले टूल काम करना बंद कर देते हैं |
| `casama org git-sync` | वर्कस्पेस फ़ाइलों का Git सिंक दिखाएँ |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | वह Git रिपॉज़िटरी सेट करें या बदलें जिससे वर्कस्पेस की फ़ाइलें सिंक होती हैं |
| `casama org git-sync-run` | अभी Git से सिंक करें |
| `casama org git-sync-off [--yes]` | Git सिंक सेटअप हटाएँ |
| `casama org encryption` | वर्कस्पेस की एन्क्रिप्शन स्थिति दिखाएँ। कुंजी के बदलाव सिर्फ़ API से होते हैं। |

`list`, `create` और `use` को छोड़कर सभी `org` कमांड `--org` लेते हैं। जब सर्वर में कोई ईमेल प्रोवाइडर नहीं होता, तो `org invite` `casama invite accept <token>` वाली लाइन प्रिंट करता है, जिसे आपको खुद उस व्यक्ति को भेजना होता है।

### मॉडल कुंजियाँ: `credential`

मॉडल कुंजियाँ सर्वर के वॉल्ट में रखी जाती हैं और दोबारा कभी नहीं दिखतीं। `key`, `credential` का एलियास है।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | कुंजी जोड़ें। `--key` न होने पर उसे पूछता है (या `CASAMA_MODEL_KEY` पढ़ता है)। `--label` का डिफ़ॉल्ट `Default` है। |
| `casama credential list` | वर्कस्पेस की कुंजियाँ: ID, प्रोवाइडर, लेबल, आख़िरी 4 अक्षर और टेस्ट स्थिति। ChatGPT प्लान इसके बजाय अपना खाता और स्थिति दिखाता है। |
| `casama credential test <id> [--model <model>]` | एक-टोकन की कॉल से कुंजी जाँचें। नाकाम होने पर 1 के साथ बाहर निकलता है। |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | अपना ChatGPT प्लान ब्राउज़र में कनेक्ट करें ताकि आपके बॉट API कुंजी की जगह उस पर चल सकें। प्लान सिर्फ़ आप इस्तेमाल कर सकते हैं। `--no-browser` सिर्फ़ लिंक प्रिंट करता है। |
| `casama credential remove <id>` | कुंजी डिलीट करें (ChatGPT साइन-इन पहले रद्द किया जाता है) |

`add`, `list` और `chatgpt` `--org` लेते हैं। `--provider` इनमें से एक है: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`। `openai_compatible` के लिए `--base-url` दें (जैसे `http://localhost:11434/v1`); कुंजी वैकल्पिक है। `chatgpt` को `credential chatgpt` से कनेक्ट करें, `credential add` से नहीं।

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### बॉट: `bot`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama bot list` | वे बॉट जिन्हें आप इस्तेमाल कर सकते हैं: ID, नाम, स्थिति, मुख्य मॉडल और विज़िबिलिटी |
| `casama bot create <name> --credential <id> [options]` | बॉट बनाएँ |
| `casama bot show <bot>` | बॉट का मॉडल, आज़ादी, बजट, विज़िबिलिटी और पर्सोना |
| `casama bot export <bot> [--out <file>] [--memories]` | बॉट शेयर की जा सकने वाली फ़ाइल के रूप में। इसमें कुंजियाँ नहीं होतीं, और मेमोरी सिर्फ़ `--memories` के साथ। `--out` न दिया हो तो उसे प्रिंट करता है। |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | `bot export` से बनी फ़ाइल से बॉट बनाएँ। मेमोरी और रूटीन साथ आते हैं, जब तक आप उन्हें बंद न करें। |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | ऐसा लिंक बनाएँ जिससे कोई और बॉट की कॉपी जोड़ सके। यह डिफ़ॉल्ट रूप से 30 दिन चलता है (1 से 365)। |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | बॉट के अपने-आप होने वाले फ़ॉलो-अप दिखाएँ, या बदलें: रोज़ के सारांश का समय, कितनी बार स्कैन करना है (1 से 24 घंटे) और रोज़ ज़्यादा से ज़्यादा कितना खर्च करना है (100 तक) |
| `casama bot starters <bot>` | बॉट की खाली चैट के लिए सुझाए गए पहले संदेश |

`bot create` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `-k`, `--credential <id>` | बॉट के मॉडल के लिए मॉडल कुंजी (ज़रूरी) |
| `-m`, `--model <model>` | मुख्य मॉडल। डिफ़ॉल्ट रूप से कुंजी के प्रोवाइडर के लिए सर्वर का डिफ़ॉल्ट, या जब कोई न हो (ChatGPT प्लान, कस्टम एंडपॉइंट), तो कुंजी की सूची का पहला मॉडल। |
| `--fallback <model>` | उसी कुंजी पर फ़ॉलबैक मॉडल; ज़्यादा के लिए क्रम से दोहराएँ |
| `--cheap-model <model>` | सारांश, मेमोरी और फ़ॉलो-अप के लिए सस्ता मॉडल। इसके बिना, सारांश और मेमोरी प्रोवाइडर का छोटा मॉडल इस्तेमाल करते हैं (न मिले तो मुख्य मॉडल) और फ़ॉलो-अप मुख्य मॉडल। |
| `--persona <text>` | निर्देश, या उन्हें फ़ाइल से पढ़ने के लिए `@file.md` |
| `--autonomy <level>` | `ask_always`, `ask_risky` (डिफ़ॉल्ट) या `autonomous` |
| `--private` | बॉट को सिर्फ़ आप देख और इस्तेमाल कर सकते हैं |
| `--run-budget <usd>` | एक रन ज़्यादा से ज़्यादा कितना खर्च कर सकता है |
| `--daily-budget <usd>` | बॉट एक दिन में ज़्यादा से ज़्यादा कितना खर्च कर सकता है |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### चैट: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

संदेश के साथ `chat` उसे भेजता है, रन स्ट्रीम करता है और बाहर निकल जाता है। संदेश के बिना, वह इंटरैक्टिव चैट शुरू करता है; खाली लाइन, `/exit` या `/quit` उसे ख़त्म करता है। हर कॉल नई बातचीत शुरू करती है और उसकी ID प्रिंट करती है; किसी को जारी रखने के लिए `-c <id>` (`--conversation`) दें।

जवाब stdout पर जाता है। टूल स्टेप (`→ tool`, `✓ result`, `✗ error`), मेमोरी, स्किल और लागत का सारांश stderr पर जाते हैं, इसलिए आप सिर्फ़ जवाब को पाइप कर सकते हैं:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

टर्मिनल में रन रद्द करने के लिए Ctrl+C एक बार दबाएँ, बाहर निकलने के लिए दो बार। (Windows पर Ctrl+C रन रद्द किए बिना CLI बंद कर देता है; `casama runs cancel` इस्तेमाल करें।)

### बातचीत: `chats`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama chats list <bot>` | बॉट की बातचीतें, सबसे नई पहले |
| `casama chats show <conversation id> [--limit <n>]` | बातचीत प्रिंट करें: किसने, कब और क्या कहा। `-n`, `--limit` का छोटा रूप है: सिर्फ़ आख़िरी `n` संदेश। |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | बातचीत डाउनलोड करें (डिफ़ॉल्ट Markdown)। `--out` न दिया हो तो प्रिंट करता है। |
| `casama chats rename <conversation id> <title>` | बातचीत को नया शीर्षक दें |
| `casama chats share <conversation id> [--stop]` | पब्लिक, सिर्फ़-पढ़ने वाला लिंक बनाएँ; `--stop` लिंक को काम करना बंद करा देता है |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | भेजा हुआ संदेश बदलें। बातचीत वहीं से अलग शाखा बन जाती है और बॉट फिर से जवाब देता है। |
| `casama chats branch <conversation id> --from <message id>` | उस शाखा पर जाएँ जिसमें कोई संदेश है (संदेश बदलने से बनी) |
| `casama chats message-delete <conversation id> <message id> --yes` | एक संदेश डिलीट करें |
| `casama chats delete <conversation id> --yes` | बातचीत डिलीट करें |
| `casama chats clear <bot> --yes` | बॉट की सारी बातचीतें डिलीट करें |

`list` और `clear` `--org` लेते हैं।

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### रन: `runs`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | रन के इवेंट उसके ख़त्म होने तक स्ट्रीम करें, `seq` के बाद से शुरू करके (डिफ़ॉल्ट 0) |
| `casama runs cancel <run id>` | रन और उसके शुरू किए हेल्पर रन रद्द करें |
| `casama runs show <run id>` | एक रन: स्थिति, बॉट, समय और लागत |
| `casama runs usage <run id>` | रन ने क्या इस्तेमाल किया और उसकी लागत क्या रही |

`runs watch` छूटे हुए इवेंट पकड़ता है, फिर लाइव चलता है, और कनेक्शन टूटने पर अपने-आप दोबारा जुड़ जाता है।

### मंज़ूरियाँ: `approvals`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | बॉट जो मंज़ूरियाँ माँग रहे हैं (डिफ़ॉल्ट `pending`) |
| `casama approvals approve <approval id> [--always]` | बॉट जो करने की माँग कर रहा है, उसकी अनुमति दें; `--always` उस टूल को आगे के लिए भी अनुमति देता है |
| `casama approvals deny <approval id>` | मना करें |

### रूटीन: `routines`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama routines list [--bot <bot>]` | वर्कस्पेस के रूटीन, या किसी एक बॉट के |
| `casama routines show <routine id>` | एक रूटीन: शेड्यूल, स्थिति और निर्देश |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | बॉट के लिए रूटीन बनाएँ |
| `casama routines edit <routine id> [options]` | रूटीन बदलें। सिर्फ़ वही विकल्प बदलते हैं जो आप देते हैं। |
| `casama routines run <routine id> [--watch]` | रूटीन अभी चलाएँ; `-w` रन को उसके ख़त्म होने तक स्ट्रीम करता है |
| `casama routines delete <routine id> --yes` | रूटीन डिलीट करें |

`routines create` और `routines edit` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `--name <name>` | रूटीन का नाम |
| `--schedule <cron>` | Cron शेड्यूल, जैसे `"0 9 * * 1-5"` (कामकाजी दिनों में सुबह 9 बजे) |
| `--at <time>` | इसके बजाय इस समय एक बार चलाएँ, जैसे `2026-12-31T09:00:00Z` |
| `--instructions <text>` | बॉट को क्या करना है, या `@file` |
| `--timezone <zone>` | IANA ज़ोन, जैसे `Europe/Berlin` |
| `--ends-at <date>` | इस तारीख़ के बाद रुकें |
| `--max-runs <n>` | इतने रन के बाद रुकें |
| `--notify`, `--no-notify` | ख़त्म होने पर आपको सूचना दें |
| `--enable`, `--disable` | सिर्फ़ `edit`: रूटीन चालू या बंद करें |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### टास्क: `tasks`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | वर्कस्पेस के टास्क। पूरे हो चुके टास्क तब तक छिपे रहते हैं जब तक आप `--all` न दें। `-s`, `--status` का छोटा रूप है। |
| `casama tasks add <title> [options]` | टास्क जोड़ें |
| `casama tasks edit <id> [options]` | टास्क बदलें। सिर्फ़ वही विकल्प बदलते हैं जो आप देते हैं। |
| `casama tasks done <id>` | टास्क को पूरा हुआ चिह्नित करें |
| `casama tasks comment <id> <text>` | कमेंट जोड़ें |
| `casama tasks comments <id>` | टास्क के कमेंट दिखाएँ |
| `casama tasks delete <id> --yes` | टास्क और उसके कमेंट डिलीट करें |

`tasks add` और `tasks edit` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `--title <title>` | सिर्फ़ `edit`: नया शीर्षक |
| `--bot <bot>` | टास्क इस बॉट को दें (नाम या ID) |
| `--due <date>` | नियत तारीख़, जैसे `2026-12-01` |
| `--notes <text>` | ब्यौरा, या `@file` |
| `--status <status>` | `todo` (`add` का डिफ़ॉल्ट), `in_progress`, `in_review`, `blocked` या `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` या `none` |
| `--label <label>` | सिर्फ़ `add`: एक लेबल; ज़्यादा के लिए दोहराएँ |
| `--done` | सिर्फ़ `edit`: उसे पूरा हुआ चिह्नित करें |

### निगरानी: `watchers`

निगरानी किसी पेज को जाँचती है और उसके बदलने पर बॉट को जगाती है।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama watchers list <bot>` | बॉट की निगरानी |
| `casama watchers add <bot> <url> [options]` | किसी पेज पर नज़र रखें |
| `casama watchers edit <id> --pause\|--resume` | फ़िलहाल जाँचना रोकें, या फिर शुरू करें |
| `casama watchers delete <id> --yes` | निगरानी रोकें और डिलीट करें |

`watchers add` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `--name <name>` | निगरानी का नाम (डिफ़ॉल्ट: पता) |
| `--anchor <text>` | इस टेक्स्ट से आगे की तुलना करें (काम के हिस्से से ठीक पहले का लेबल) |
| `--chars <n>` | एंकर के बाद कितने अक्षरों की तुलना करनी है |
| `--condition <words>` | शब्दों में, कैसा बदलाव बॉट को जगाने लायक माना जाए |
| `--every <minutes>` | इतने मिनट में एक बार जाँचें |
| `--where server\|mine` | `server` पब्लिक पेज पढ़ता है; `mine` आपके अपने ब्राउज़र में साइन इन पेज पढ़ता है |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### मेमोरी: `memory`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | बॉट की मेमोरी, पिन की हुई पहले (`*` से चिह्नित)। `-s`, `--search` का छोटा रूप है। |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | मेमोरी का टेक्स्ट बदलें या उसे पिन करें ताकि वह हमेशा याद रहे |
| `casama memory delete <bot> <memory id> --yes` | बॉट से एक मेमोरी भुलवाएँ |
| `casama memory import <bot> <file or -> [--dry-run]` | `import-prompt` पर किसी दूसरे असिस्टेंट के दिए जवाब से मेमोरी सेव करें; `-` स्टैंडर्ड इनपुट पढ़ता है। `--dry-run` दिखाता है कि क्या सेव होता और कुछ सेव नहीं करता। |
| `casama memory import-prompt` | दूसरे असिस्टेंट (ChatGPT, Claude) में पेस्ट करने के लिए प्रॉम्प्ट प्रिंट करें, ताकि वह बताए कि वह आपके बारे में क्या जानता है |

### उपयोग: `usage`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama usage [--period day\|month]` | दिन या महीने की शुरुआत से हर बॉट की लागत और टोकन (डिफ़ॉल्ट `month`)। कंप्यूटर का वह समय जो किसी बॉट ने नहीं चलाया, अलग लाइन में दिखता है। |

### कंप्यूटर: `computer`

`status` को छोड़कर हर `computer` कमांड एक कंप्यूटर पर काम करता है: `--computer <id>` (`-c`), या छोड़ने पर वर्कस्पेस का टीम कंप्यूटर। सब `--org` लेते हैं।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama computer status` | वर्कस्पेस के कंप्यूटर: ID, नाम, स्थिति, प्रोफ़ाइल और आख़िरी गतिविधि |
| `casama computer start` | कंप्यूटर शुरू करें, या उसे स्लीप से जगाएँ |
| `casama computer stop` | उसकी फ़ाइलें स्टोरेज में सेव करें और उसे स्लीप में डालें |
| `casama computer shell` | उसमें इंटरैक्टिव टर्मिनल खोलें; बाहर निकलने के लिए `exit` टाइप करें |
| `casama computer files ls [path]` | फ़ोल्डर की सूची दिखाएँ |
| `casama computer files get <path> [-O <local file>]` | फ़ाइल stdout पर डाउनलोड करें, या `-O` (`--output`) से किसी फ़ाइल में |
| `casama computer files put <local file> <path>` | फ़ाइल अपलोड करें |
| `casama computer files rm <path>` | फ़ाइल डिलीट करें |
| `casama computer checkpoints` | वापस जाने के पॉइंट, सबसे नए पहले |
| `casama computer restore <checkpoint id>` | किसी रीस्टोर पॉइंट पर लौटें। इससे कंप्यूटर की फ़ाइलें बदल जाती हैं। |
| `casama computer checkpoint [--label <name>]` | अभी वापस जाने का पॉइंट बनाएँ (डिफ़ॉल्ट लेबल `Saved from the CLI`) |
| `casama computer restart` | स्लीप में जाएँ और फिर शुरू करें। फ़ाइलें बनी रहती हैं। |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | फ़ाइलें रखते हुए नए सिस्टम पर रीसेट करें। `--erase` होम फ़ोल्डर भी खाली कर देता है, नए कंप्यूटर की तरह। `--no-checkpoint` न दें तो पहले रीस्टोर पॉइंट सेव होता है। |
| `casama computer update [--force] [--yes]` | अभी नए सिस्टम पर रीस्टार्ट करें। फ़ाइलें बनी रहती हैं; खुली विंडो और प्रोग्राम बंद हो जाते हैं। `--force` कमांड चलते समय भी रीस्टार्ट कर देता है। |
| `casama computer processes` | कंप्यूटर पर चल रहे प्रोग्राम |
| `casama computer kill <pid>` | किसी प्रोग्राम को उसके PID से रोकें (`processes` देखें) |
| `casama computer screenshot [-O <file>]` | स्क्रीन की तस्वीर सेव करें (डिफ़ॉल्ट `screenshot.png`) |
| `casama computer vitals` | अभी CPU, मेमोरी और डिस्क का इस्तेमाल |
| `casama computer storage` | इस्तेमाल हुई डिस्क जगह, श्रेणी के हिसाब से |
| `casama computer storage-clean [--yes]` | कैश और अस्थायी फ़ाइलें हटाकर जगह खाली करें (`~/workspace` कभी नहीं) |
| `casama computer history` | कंप्यूटर के साथ क्या हुआ, सबसे नया पहले |
| `casama computer usage` | इस महीने का कंप्यूटर समय और लागत |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

बॉट का कंप्यूटर क्या है, यह जानने के लिए [कंप्यूटर](/guide/computers) देखें।

### स्किल: `skills`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama skills catalog [query]` | वे स्किल जो आप इंस्टॉल कर सकते हैं; खोजने के लिए शब्द जोड़ें |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | कैटलॉग की स्किल, या GitHub URL से कोई स्किल इंस्टॉल करें। `--bot` सिर्फ़ एक बॉट के लिए इंस्टॉल करता है; `--gallery` का मतलब है कि ID गैलरी की ID है। GitHub की स्किल पहले प्रिव्यू दिखाती है; `--yes` उसे इंस्टॉल करता है। |
| `casama skills stats <skill id>` | स्किल कितनी बार इस्तेमाल होती है और कितनी बार काम करती है |
| `casama skills update <skill id> [--yes]` | स्किल का बाकी अपडेट दिखाएँ; `--yes` उसे लागू करता है |

### प्लगइन: `plugins`

प्लगइन किसी Git रिपॉज़िटरी से स्किल और टूल बॉट पर लगाते हैं। [प्लगइन](/develop/plugins) देखें।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama plugins list --bot <bot>` | बॉट पर इंस्टॉल किए प्लगइन |
| `casama plugins preview <git url> [--commit <sha>]` | प्लगइन क्या इंस्टॉल करेगा और कहाँ तक पहुँच सकता है |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | प्लगइन इंस्टॉल करें। यह पहले प्रिव्यू दिखाता है; `--yes` इंस्टॉल करता है। सिर्फ़ `--secret NAME` मान माँगता है। `--device` उसे आपके अपने कंप्यूटर पर चलाता है। |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | दिखाएँ कि अपडेट क्या बदलता है; `--yes` उसे लागू करता है |
| `casama plugins settings <plugin id> key=value...` | प्लगइन की सेटिंग बदलें |
| `casama plugins remove <plugin id> --yes` | प्लगइन को उसके बॉट से हटाएँ |

### ऐप: `apps`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama apps list [--connected]` | वे ऐप जो आप कनेक्ट कर सकते हैं (Slack, GitHub, ...) और कौन-से कनेक्ट हैं; `--connected` सिर्फ़ आपके कनेक्शन दिखाता है, उनकी ID के साथ |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | ऐप कनेक्ट करें। साइन-इन आपके ब्राउज़र में खुलता है और कमांड उसके लिए 3 मिनट तक इंतज़ार करता है। तरीका डिफ़ॉल्ट रूप से ऐप का सबसे अच्छा तरीका होता है; `--api-key` के बिना वह पूछता है। |
| `casama apps test <connection id \| app id \| name>` | जाँचें कि कनेक्शन काम करता है और उसके टूल की सूची दिखाएँ |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | बदलें कि टूल कितना जोखिम भरा है, ताकि बॉट पहले पूछें; ज़्यादा के लिए `--risk` दोहराएँ |
| `casama apps remove <connection> --yes` | ऐप डिस्कनेक्ट करें |

### सीक्रेट: `secrets`

सीक्रेट वे API कुंजियाँ और पासवर्ड हैं जो बॉट इस्तेमाल कर सकते हैं। CLI उनके मान कभी नहीं दिखाता।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama secrets list` | सीक्रेट के नाम और वे कहाँ इस्तेमाल हो सकते हैं |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | सीक्रेट सेव करें। `--host` वह होस्ट है जहाँ उसे भेजा जा सकता है; ज़्यादा के लिए दोहराएँ। `--bot` उसे किसी बॉट तक सीमित करता है (डिफ़ॉल्ट: सभी); ज़्यादा के लिए दोहराएँ। `--kind totp` टू-स्टेप सीड सेव करता है। `--value` के बिना वह पूछता है, और कुछ भी स्क्रीन पर नहीं दिखता। |
| `casama secrets remove <id \| name> --yes` | सीक्रेट डिलीट करें |
| `casama secrets requests [--all]` | वे सीक्रेट जो बॉट आपसे माँग रहे हैं; `--all` जवाब दिए और एक्सपायर हुए अनुरोध भी शामिल करता है |
| `casama secrets fulfill <request id> [--value <secret>]` | बॉट को वह सीक्रेट दें जो उसने माँगा था। `--value` के बिना वह पूछता है। |
| `casama secrets decline <request id>` | बॉट को मना कर दें |

### जानकारी: `knowledge`

जानकारी के स्रोत वे वेबसाइट, रिपॉज़िटरी और फ़ाइलें हैं जिनमें बॉट खोज सकते हैं।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | वर्कस्पेस के जानकारी स्रोत, या किसी एक बॉट के |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | स्रोत जोड़ें |
| `casama knowledge sync <id>` | स्रोत को अभी दोबारा पढ़ें |
| `casama knowledge remove <id> --yes` | स्रोत और उससे पढ़ी गई चीज़ें डिलीट करें |

`knowledge add` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `-b`, `--bot <bot>` | स्रोत सिर्फ़ एक बॉट को दें (डिफ़ॉल्ट: पूरा वर्कस्पेस) |
| `--url <url>` | पढ़ने के लिए एक वेबसाइट |
| `--max-pages <n>` | वेबसाइट से कितने पेज पढ़ने हैं |
| `--repo <url>` | GitHub रिपॉज़िटरी का URL |
| `--sync-every-hours <n>` | रिपॉज़िटरी को इतने समय बाद दोबारा पढ़ें |
| `-f`, `--file <file>` | अपलोड करने के लिए फ़ाइल; ज़्यादा के लिए दोहराएँ |
| `--integration <id>` | पढ़ने के लिए कनेक्शन ID, `--documents` के साथ इस्तेमाल होती है |
| `--documents <json>` | `{tool, args, title}` की JSON सूची, या `@file` |

### चैनल: `channels`

चैनल वे जगहें हैं जहाँ बॉट तक पहुँचा जा सकता है।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama channels list --bot <bot>` | बॉट के चैनल |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | चैनल जोड़ें। `<kind>` `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` या `jira` होता है। हर विकल्प दोहराया जा सकता है; सिर्फ़ `--secret key` मान माँगता है। Slack के लिए `channels slack` इस्तेमाल करें। |
| `casama channels slack --bot <bot> [--no-browser]` | बॉट को Slack से कनेक्ट करें। यह Slack का इंस्टॉल पेज खोलता है। |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | चैनल का नाम बदलें, अनुमत भेजने वाले बदलें, या उसे चालू या बंद करें |
| `casama channels events <id>` | चैनल में आए और गए हाल के संदेश |
| `casama channels remove <id> --yes` | चैनल डिलीट करें |

### प्रोजेक्ट: `projects`

प्रोजेक्ट का एक लक्ष्य, एक प्लान और माइलस्टोन होते हैं, जिन पर एक लीड बॉट काम करता है।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama projects list` | वर्कस्पेस के प्रोजेक्ट |
| `casama projects show <project id>` | एक प्रोजेक्ट, उसके प्लान और माइलस्टोन के साथ |
| `casama projects create <name> --bot <bot> [options]` | किसी बॉट की अगुवाई वाला प्रोजेक्ट शुरू करें |
| `casama projects edit <project id> [options]` | प्रोजेक्ट बदलें। सिर्फ़ वही विकल्प बदलते हैं जो आप देते हैं। |
| `casama projects approve-plan <project id>` | सुझाए गए प्लान को मंज़ूर करें ताकि बॉट काम शुरू करे |
| `casama projects signoff <project id> <milestone id>` | पूरे हुए माइलस्टोन पर साइन-ऑफ़ करें |

`projects create` और `projects edit` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `--title <title>` | सिर्फ़ `edit`: नया नाम |
| `--status <status>` | सिर्फ़ `edit`: `active`, `paused`, `cancelled` या `done` |
| `--goal <text>` | प्रोजेक्ट किसलिए है, या `@file` |
| `--done <text>` | वह कब पूरा माना जाएगा, या `@file` |
| `--plan <markdown>` | सिर्फ़ `edit`: प्लान, या `@file` |
| `--budget <usd>` | USD में खर्च की सीमा |
| `--deadline <date>` | नियत तारीख़, जैसे `2026-12-31` |
| `--autonomous`, `--no-autonomous` | बॉट को बिना पूछे काम करते रहने दें |

### लाइब्रेरी: `library`

लाइब्रेरी में आपके बॉट की बनाई फ़ाइलें और पेज रहते हैं।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama library list [options]` | बॉट की बनाई फ़ाइलें और पेज |
| `casama library show <id>` | एक फ़ाइल या पेज का ब्यौरा |
| `casama library download <id> [--out <path>]` | फ़ाइल या पेज इस कंप्यूटर पर सेव करें। `-O`, `--out` का छोटा रूप है: फ़ाइल या फ़ोल्डर (डिफ़ॉल्ट: आइटम का नाम, मौजूदा फ़ोल्डर में)। |
| `casama library duplicate <id>` | कॉपी बनाएँ |
| `casama library rename <id> <new title>` | उसे नया शीर्षक दें |
| `casama library delete <id> --yes` | उसे डिलीट करें। उसे 30 दिन तक वापस लाया जा सकता है, फिर वह चला जाता है। |
| `casama library restore <id>` | पिछले 30 दिन में डिलीट की गई चीज़ वापस लाएँ (`list --deleted` देखें) |

`library list` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `--project <id>` | सिर्फ़ यह प्रोजेक्ट |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` या `file` |
| `-s`, `--search <words>` | शीर्षकों में खोजें |
| `--bot <bot>` | सिर्फ़ वह जो इस बॉट ने बनाया |
| `--deleted` | पिछले 30 दिन में जो डिलीट हुआ वह दिखाएँ |
| `--limit <n>` | कितने, 1 से 100 |

### बिलिंग: `billing`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama billing show` | प्लान, अवधि, सीटें और क्रेडिट |
| `casama billing usage` | इस महीने का बिल होने वाला उपयोग और हाल की क्रेडिट एंट्री |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | किसी प्लान के लिए चेकआउट शुरू करें (अवधि का डिफ़ॉल्ट `monthly`)। प्लान बदलने पर बिल बन सकता है, इसलिए `--yes` के बिना वह सिर्फ़ बताता है कि क्या होगा। `--no-browser` न दें तो वह चेकआउट पेज खोलता है। |
| `casama billing portal [--no-browser]` | भुगतान के तरीके और इनवॉइस मैनेज करने का पेज खोलें। `--no-browser` के साथ वह सिर्फ़ लिंक प्रिंट करता है। |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### फ़ाइलों के रूप में रूटीन और स्किल: `files`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama files export <folder>` | वर्कस्पेस के रूटीन और स्किल को फ़ोल्डर में लिखें |
| `casama files import <folder> [--dry-run]` | फ़ोल्डर से रूटीन और स्किल बनाएँ और अपडेट करें। किसी फ़ाइल में एरर हो तो 1 के साथ बाहर निकलता है। |

दोनों वर्कस्पेस एडमिन के लिए हैं। `import` वे फ़ाइलें और फ़ोल्डर छोड़ देता है जिनके नाम `.` से शुरू होते हैं (इसलिए `.git` सुरक्षित है), कभी कुछ डिलीट नहीं करता, और बने हुए के लिए `+`, अपडेट हुए के लिए `~` और एरर के लिए `!` प्रिंट करता है। फ़ॉर्मैट के लिए [फ़ाइलों के रूप में रूटीन और स्किल](/develop/workspace-files) देखें।

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### साइट और डोमेन: `sites` और `domains`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama sites list` | वर्कस्पेस की पब्लिश की गई साइटें |
| `casama sites publish <page id> [--name crumb] [--indexable]` | पेज को `<name>.<sites zone>` पर वेब पर रखें; पेज पब्लिक हो जाता है |
| `casama sites unpublish <page id>` | उसे वेब से हटाएँ; पेज फिर से प्राइवेट हो जाता है |
| `casama domains list` | डोमेन और उनकी स्थितियाँ |
| `casama domains show <domain>` | होस्ट, स्थितियाँ और जोड़े जाने वाले DNS रिकॉर्ड, साथ में कि DNS अभी क्या दिखाता है |
| `casama domains connect <name> [--page <page id>]` | अपना डोमेन कनेक्ट करें (एडमिन) और जोड़े जाने वाले रिकॉर्ड प्रिंट करें |
| `casama domains check <domain>` | DNS और सर्टिफ़िकेट अभी जाँचें |
| `casama domains disconnect <domain>` | उसे डिस्कनेक्ट करें; खरीदा हुआ डोमेन रजिस्टर्ड रहता है |

`<domain>` नाम या ID है। डोमेन खरीदना, रिन्यू करना और उसे कहीं और ले जाना ऐप में होता है। [साइट और डोमेन](/guide/sites-and-domains) देखें।

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### सेल्फ़-होस्टिंग: `selfhost`

`selfhost` Docker Compose से [सेल्फ़-होस्टेड](/self-hosting/) सर्वर इंस्टॉल करता है और चलाता है। इसे सोर्स कोड नहीं चाहिए: `install` रिलीज़ डाउनलोड करता है। बाकी कमांड अपने इंस्टॉल फ़ोल्डर से चलाएँ, या `--dir <path>` (या `CASAMA_SELFHOST_DIR`) से उसकी ओर इशारा करें। `--dir` `selfhost` के ठीक बाद आता है: `casama selfhost --dir /srv/casama status`। रिमोट एक्सेस चालू होने पर `up`, `down`, `status` और `logs` में Casama Link कनेक्टर भी शामिल होता है (उसकी सर्विस `connector` है)।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | सबसे नई रिलीज़ डाउनलोड करें, उसकी सेटिंग और सीक्रेट लिखें, इमेज डाउनलोड करें और सर्वर शुरू करें |
| `casama selfhost update` | बैकअप लें, सबसे नई रिलीज़ इंस्टॉल करें और उसकी सेहत जाँचें; जाँच नाकाम होने पर पिछली इमेज पर लौट जाता है |
| `casama selfhost license` | सर्वर का लाइसेंस देखें, या उसे एक दें। [लाइसेंस](/self-hosting/licenses) देखें |
| `casama selfhost license personal` | अपने Casama खाते से मुफ़्त पर्सनल लाइसेंस पाएँ |
| `casama selfhost cloud-models on [--workspace <name>]` | सर्वर के बॉट को Casama Cloud के मॉडल पर चलाएँ, जिसका भुगतान आपका कोई Casama वर्कस्पेस करे। इसके लिए CLI में सर्वर पर उसके एडमिन के रूप में साइन इन होना चाहिए |
| `casama selfhost cloud-models status` / `off` | सर्वर Casama Cloud के मॉडल इस्तेमाल करता है या नहीं और भुगतान कौन करता है; `off` हर बॉट को उस कुंजी पर लौटा देता है जो वह पहले इस्तेमाल करता था |
| `casama selfhost up` | स्टैक शुरू करें |
| `casama selfhost down` | स्टैक रोकें; डेटा बना रहता है |
| `casama selfhost status` | सर्विस और उनकी सेहत |
| `casama selfhost logs [service...] [-f]` | आख़िरी 200 लॉग लाइनें (डिफ़ॉल्ट सर्विस: `api` और `worker`); `-f` साथ-साथ दिखाता है |
| `casama selfhost backup [options]` | डेटाबेस, उसकी Vault कुंजी, कंप्यूटर आर्काइव, लाइब्रेरी की फ़ाइलें और `.env` का बैकअप टाइमस्टैंप वाले फ़ोल्डर में लें |
| `casama selfhost restore <backup folder> [--identity <key file>]` | बैकअप रीस्टोर करें। इससे मौजूदा डेटा बदल जाता है। |
| `casama selfhost remote on [options]` | अपने कंप्यूटर पर चल रहे सर्वर को Casama Link से ऐसा पता दें जिस तक आपका फ़ोन पहुँच सके: डोमेन नहीं, खुले पोर्ट नहीं। ब्राउज़र में कोड मंज़ूर करें; स्टैक उस पते के साथ रीस्टार्ट होता है। |
| `casama selfhost remote off [-v]` | सिर्फ़ इसी कंप्यूटर पर वापस। लिंक और पता अगली बार के लिए रखे जाते हैं। |
| `casama selfhost remote status` | पता, वह बाहर से जवाब देता है या नहीं, और अगर नहीं, तो कहाँ रुकता है |
| `casama selfhost remote link [options]` | अपने डोमेन वाले सर्वर को Casama Cloud से जोड़ें, ताकि उसकी सूचनाएँ App Store और Google Play के ऐप तक पहुँचें। कोई पता नहीं बनता। |

`remote on` और `remote link` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `--name <name>` | Casama Cloud में इस सर्वर को क्या कहना है (डिफ़ॉल्ट: इस मशीन का नाम) |
| `--relink` | तब भी दोबारा लिंक करें जब इस सर्वर के पास पहले से कुंजी हो |
| `--no-browser` | सिर्फ़ लिंक प्रिंट करें; ब्राउज़र खोलने की कोशिश न करें |
| `-v`, `--verbose` | सर्वर के रीस्टार्ट होते समय इंस्टॉलर का आउटपुट दिखाएँ |
| `--cloud <url>` | Casama Cloud का पता, खुद चलाए जाने वाले क्लाउड के लिए (या `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | सिर्फ़ `remote on`। रिमोट एक्सेस चालू रहने पर आपके इनवाइट किए लोगों को खाता बनाने दें, या साइन-अप बंद करें। छोड़ने पर: नए पते के लिए बंद, और जो पहले से चालू है उसके लिए वैसा ही। |

`remote on` के लिए स्टैक का चलता होना और आपका अपना खाता सर्वर पर पहले से होना ज़रूरी है: रिमोट एक्सेस साइन-अप बंद कर देता है, और तब तक साइन-अप करने वाला पहला खाता सर्वर का ओनर बन जाता है। उसे पहले ऐप में या `casama signup` से बनाएँ। ज़्यादा जानकारी के लिए [अपने फ़ोन पर अपना सर्वर इस्तेमाल करें](/self-hosting/remote-access) देखें।

`install` के विकल्प: `--domain` (अपने आप HTTPS वाला पब्लिक डोमेन) या `--local` (सिर्फ़ यही मशीन, सादा HTTP)। [सर्वर पर इंस्टॉल करें](/self-hosting/server) देखें।

`backup` के विकल्प:

| विकल्प | मतलब |
| --- | --- |
| `--out <folder>` | बैकअप कहाँ जाएँ (डिफ़ॉल्ट `casama-backups`) |
| `--encrypt` | हर फ़ाइल को [age](https://age-encryption.org) से एन्क्रिप्ट करें |
| `--recipient <key>` | एन्क्रिप्ट करने के लिए age की पब्लिक कुंजी (`age1...`) या SSH पब्लिक कुंजी; ज़्यादा के लिए दोहराएँ। `CASAMA_BACKUP_RECIPIENTS` (कॉमा से अलग) से भी पढ़ी जाती है। |
| `--keep <n>` | `--out` में सिर्फ़ सबसे नए `n` बैकअप रखें |
| `--keep-days <n>` | `n` दिन से पुराने बैकअप हटाएँ। `--keep` भी हो तो बैकअप तभी हटता है जब वह दोनों की सीमा से बाहर हो। |

एन्क्रिप्शन के लिए `age` प्रोग्राम इंस्टॉल होना चाहिए। एन्क्रिप्टेड बैकअप को रीस्टोर करने के लिए `--identity` (आपकी age आइडेंटिटी फ़ाइल) चाहिए। Vault कुंजी के बिना भी बैकअप रीस्टोर हो जाता है, लेकिन सेव किए गए सीक्रेट (मॉडल कुंजियाँ, ऐप साइन-इन) दोबारा डालने होंगे, जब तक नई मशीन के पास मूल कुंजी पहले से न हो। बैकअप शेड्यूल और अपग्रेड के लिए [ऑपरेशन्स](/self-hosting/operations) देखें।

### प्रोजेक्ट शुरू करें: `init`

`init` Casama पर कुछ बनाने के लिए प्रोजेक्ट का ढाँचा तैयार करता है, जिसमें एक `AGENTS.md` होती है। वह आपके कोडिंग एजेंट को फ़ॉर्मैट के नियम और सीमाएँ, अपना काम जाँचने का तरीका और डॉक्स कहाँ हैं, यह बताती है। यह ऑफ़लाइन चलता है और इसके लिए साइन-इन नहीं चाहिए।

| कमांड | यह क्या बनाता है |
| --- | --- |
| `casama init plugin [folder]` | एक [Agent Plugins 1.0](/develop/plugins) प्लगइन: `plugin.json`, `server/` में बिना डिपेंडेंसी वाले Node MCP सर्वर के साथ `mcp.json`, `skills/<name>/` में एक स्किल, एक `README.md` और एक GitHub वर्कफ़्लो जो प्लगइन की जाँच चलाता है |
| `casama init pack [folder]` | एक [पैक](/develop/packs): ऊपर वाला प्लगइन और साथ में `com.casama/`, जिसमें एक बॉट, एक साप्ताहिक रूटीन और एक सवाल होता है |
| `casama init skill [folder]` | एक [स्किल](/guide/skills): उसी के नाम का फ़ोल्डर, जिसमें `SKILL.md` है |
| `casama init bot [folder]` | एक [बॉट टेम्पलेट](/develop/bot-templates), `<name>.casama-bot.json`, जिसमें एक नमूना स्किल और रूटीन है |
| `casama init routine [folder]` | `casama files import` के लिए एक [रूटीन फ़ाइल](/develop/workspace-files#routine-files), `<name>.md` |

फ़ोल्डर का डिफ़ॉल्ट मौजूदा फ़ोल्डर है, और नाम का डिफ़ॉल्ट फ़ोल्डर का नाम, छोटे अक्षरों और डैश में (`My Plugin` से `my-plugin` बनता है)। `--name <name>` (`-n`) उसे बदल देता है: प्लगइन या स्किल के लिए वह पहले से मान्य नाम होना चाहिए; बॉट या रूटीन के लिए वह दिखने वाला नाम है, और फ़ाइल का नाम उसी पर रखा जाता है। `init` किसी फ़ाइल को कभी ओवरराइट नहीं करता, जब तक आप `--force` न दें; नहीं तो वह कुछ नहीं लिखता और 1 के साथ बाहर निकलता है। वह लिखी गई फ़ाइलें और आगे क्या करना है, यह प्रिंट करता है।

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

हर `AGENTS.md` में ये लिंक होते हैं: [llms.txt](https://docs.casama.ai/llms.txt), संबंधित पेज का `.md` संस्करण, Claude Code के लिए Casama की agent kit (`/plugin marketplace add casama-ai/casama`, फिर `/plugin install casama-dev@casama`) और `https://api.casama.ai/mcp/docs` पर डॉक्स MCP सर्वर।

### गैलरी से शुरू करें: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` गैलरी के स्टार्टर बॉट को [बॉट टेम्पलेट](/develop/bot-templates) के रूप में लिखता है (`<id>.casama-bot.json` और एक `AGENTS.md`), जिसमें हर सेटअप सवाल का डिफ़ॉल्ट जवाब भरा होता है। `casama init --from-gallery plugin/<id> [folder]` गैलरी के जाँचे हुए प्लगइन का फ़ोल्डर GitHub से उसी कमिट पर कॉपी करता है जिसे गैलरी ने जाँचा था। फ़ोल्डर का डिफ़ॉल्ट आइटम की ID है। बाकी `init` कमांड की तरह वह किसी फ़ाइल को कभी ओवरराइट नहीं करता, जब तक आप `--force` न दें। ID खोजने के लिए `casama gallery search` इस्तेमाल करें।

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### पैक: `packs`

[पैक](/develop/packs) एक ही इंस्टॉल में बॉट, स्किल, रूटीन, ऐप और लुक वर्कस्पेस में ले आते हैं।

| कमांड | यह क्या करता है |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | दिखाता है कि पैक क्या लाता है: बॉट, स्किल, रूटीन, ऐप, लुक, टूल, सवाल, सीक्रेट और वह कहाँ तक पहुँच सकता है |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | उसे इंस्टॉल करता है। लिंक से वही कमिट इंस्टॉल होता है जो प्रिव्यू में दिखा; इस कंप्यूटर का फ़ोल्डर फ़ाइलों के रूप में भेजा जाता है। जब उस वर्कस्पेस में कोई एडमिन पैक मंज़ूर करता है, तब 202 का जवाब आता है |
| `casama packs list` | इंस्टॉल किए पैक |
| `casama packs update <pack id> [--yes] [--take kind:id]` | नया संस्करण अंतर (diff) के रूप में दिखाता है; `--yes` उसे लागू करता है। जो आपने बदला है वह आपका ही रहता है, जब तक `--take` उसका नाम न ले |
| `casama packs remove <pack id> [--delete-bots]` | उसे हटाता है; उसके बॉट और जो आपने बदला है वह तब तक रहता है जब तक आप कुछ और न कहें |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | बॉट को पैक फ़ोल्डर में बदलता है, या 30 दिन का शेयर लिंक बनाता है। जो लाइनें कुंजी जैसी दिखती हैं उनकी सूची दी जाती है; `--ignore-findings` न हो तो `--share` उन्हें मना कर देता है |

सब बाकी वर्कस्पेस कमांड की तरह `--org` लेते हैं।

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### गैलरी: `gallery`

| कमांड | यह क्या करता है |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | [गैलरी](https://gallery.casama.ai) में स्किल, ऐप, रूटीन, बॉट, प्लगइन, सेट और लुक खोजता है। `--type` (`-t`) एक से ज़्यादा बार दिया जा सकता है: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`। हर नतीजे का प्रकार और ID, ब्यौरा और पेज प्रिंट करता है। |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | बिना इंटरनेट वाले सर्वर के लिए गैलरी की कॉपी डाउनलोड करता है: हर कैटलॉग फ़ाइल, `manifest.json`, `manifest.sig` और हर आइटम की फ़ाइलें। |

`mirror` कुछ भी लिखने से पहले हर कैटलॉग फ़ाइल को `manifest.json` के SHA-256 से, और हर आइटम की फ़ाइलों को उसके कैटलॉग रिकॉर्ड के हैश से जाँचता है। पब्लिक कुंजी (`--public-key`, या `CASAMA_GALLERY_PUBLIC_KEY`) देने पर वह `manifest.sig` भी जाँचता है, जो कैटलॉग का Ed25519 सिग्नेचर है, और सिग्नेचर न हो या गलत हो तो मना कर देता है। कुंजी के बिना वह बताता है कि कॉपी का सिग्नेचर नहीं जाँचा गया। `--json-only` आइटम की फ़ाइलें छोड़ देता है। फ़ोल्डर को HTTP पर चलाएँ और सर्वर का `GALLERY_URL` उसके पते पर सेट करें ([कॉन्फ़िगरेशन](/self-hosting/configuration) देखें)।

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

दोनों कमांड को साइन-इन नहीं चाहिए। `--gallery <url>` (या `CASAMA_GALLERY_URL`) इन्हें, और `init --from-gallery` को, उसी बनावट वाले किसी दूसरे कैटलॉग की ओर मोड़ता है।

## JSON से स्क्रिप्टिंग

`--json` के साथ कमांड अपना नतीजा stdout पर JSON में प्रिंट करता है, आम तौर पर API का अपना रिस्पॉन्स बॉडी:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` और `runs watch` हर लाइन में एक रन इवेंट एनवेलप प्रिंट करते हैं (JSON Lines), जिसका रूप [HTTP API के इवेंट](/develop/api#the-event-envelope) जैसा ही है:

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- एरर stderr पर `{"error": "<code>", "message": "..."}` के रूप में जाते हैं। कोड API का प्रॉब्लम कोड होता है जब कोई हो (`forbidden`, `run_finished`, ...), या CLI के अपने कोड में से एक: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error`, और `http_<status>` (जैसे `http_502`: सर्वर ने ऐसा एरर लौटाया जो प्रॉब्लम बॉडी नहीं था, अक्सर प्रॉक्सी या गलत पता)। नए कमांड ये जोड़ते हैं: `file_not_found` (`@file` या फ़ाइल आर्गुमेंट जो मौजूद नहीं है), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` को कोई पता नहीं मिला), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` और `connect_expired` (`apps connect`)। `selfhost` ये जोड़ता है: `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` और `no_account`, और `selfhost remote` Casama Cloud के कोड आगे पहुँचाता है (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...)। `init` `file_exists` जोड़ता है। `gallery` और `init --from-gallery` ये जोड़ते हैं: `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` और `plugin_too_big`।
- प्रॉम्प्ट (पासवर्ड, टू-स्टेप कोड) पहले एनवायरनमेंट वेरिएबल पढ़ते हैं, ताकि स्क्रिप्ट इनपुट के लिए कभी रुकें नहीं: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`।

### एनवायरनमेंट वेरिएबल

| वेरिएबल | किसलिए |
| --- | --- |
| `CASAMA_API_URL` | API का पता, जब `--api` न दिया हो |
| `CASAMA_CONFIG_DIR` | `~/.config/casama` की जगह कॉन्फ़िग फ़ोल्डर |
| `CASAMA_EMAIL` | `login` और `signup` के लिए `--email` |
| `CASAMA_PASSWORD` | `login` और `signup` के लिए पासवर्ड |
| `CASAMA_2FA_CODE` | `login` के लिए टू-स्टेप साइन-इन कोड |
| `CASAMA_MODEL_KEY` | `credential add` के लिए कुंजी |
| `CASAMA_APP_KEY` | `apps connect --method api_key` के लिए API कुंजी, जब `--api-key` न दिया हो |
| `CASAMA_SECRET_VALUE` | `secrets add` और `secrets fulfill` के लिए मान, जब `--value` न दिया हो |
| `CASAMA_SELFHOST_DIR` | `selfhost` के लिए इंस्टॉल फ़ोल्डर |
| `CASAMA_BACKUP_RECIPIENTS` | `selfhost backup --encrypt` के लिए age रेसिपिएंट |
| `CASAMA_CLOUD_URL` | `selfhost remote` के लिए Casama Cloud का पता, जब `--cloud` न दिया हो |
| `CASAMA_GALLERY_URL` | `gallery` और `init --from-gallery` के लिए गैलरी का पता, जब `--gallery` न दिया हो |
| `CASAMA_GALLERY_PUBLIC_KEY` | वह पब्लिक कुंजी जिससे `gallery mirror` `manifest.sig` जाँचता है, जब `--public-key` न दिया हो |

## एग्ज़िट कोड

| कोड | मतलब |
| --- | --- |
| 0 | सफल |
| 1 | कोई एरर (stderr पर प्रिंट), कोई रन जो नाकाम हुआ (`chat`, `runs watch`), कोई कुंजी जो काम नहीं करती (`credential test`), या एरर वाली फ़ाइलें (`files import`) |
| 64 | गलत इस्तेमाल: कोई आर्गुमेंट छूटा है या कोई विकल्प अनजान है |
| 130 | रन के दौरान Ctrl+C दो बार दबाया गया |

ज़्यादातर `selfhost` कमांड उस प्रोग्राम (`docker`) के कोड के साथ बाहर निकलते हैं जिसे उन्होंने चलाया।

## संबंधित

- [HTTP API](/develop/api): CLI जिसे कॉल करता है
- [Dart SDK](/develop/sdk): वह लाइब्रेरी जिस पर CLI बना है
- [फ़ाइलों के रूप में रूटीन और स्किल](/develop/workspace-files)
- [सेल्फ़-होस्टिंग](/self-hosting/)
- [कंप्यूटर](/guide/computers)
