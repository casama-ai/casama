# Galeri katalog biçimi

[Galeri](https://gallery.casama.ai), herkesin [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) deposuna pull request göndererek ekleme yapabileceği bir öğe klasörüdür. Bir denetleyici bu klasörleri, Casama sunucularının, uygulamanın ve web galerisinin okuduğu birkaç JSON dosyasına dönüştürür. Bu sayfa klasörleri, her `item.json` alanını, beceri testlerini, başlangıç setlerini ve denetleyicinin yazdığı dosyaları anlatır. Aynı düzende kurulmuş her klasör geçerli bir katalogdur; böylece kendi kataloğunuzu çalıştırabilirsiniz.

## Klasörler

Her öğe, kimliğiyle (küçük harfler, rakamlar ve tireler) adlandırılmış bir klasördür:

| Tür | Klasör | `item.json` yanındaki dosyalar | Lisanslar |
| --- | --- | --- | --- |
| Tema | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Renk düzeni | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Duvar kâğıdı | `wallpapers/<id>/` | `wallpaper.json`, görseli | CC0-1.0, CC-BY-4.0 |
| Beceri | `skills/<id>/` | `SKILL.md`, kullandığı tüm dosyalar, isteğe bağlı `tests.json` | MIT, Apache-2.0 |
| Uygulama | `apps/<id>/` | `app.json`, isteğe bağlı `logo.svg` | CC0-1.0 |
| Başlangıç botu | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 veya CC-BY-4.0 |
| Rutin fikri | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 veya CC-BY-4.0 |
| Eklenti | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Başlangıç seti | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

Her türün belgeleri (`theme.json`, `app.json`, `bot.json` ve diğerleri) kataloğun [README](https://github.com/stackwares/casama-gallery#readme) dosyasında anlatılır.

### Kapak resimleri

Beceriler, başlangıç botları, rutin fikirleri, eklentiler ve başlangıç setleri, `item.json` yanında isteğe bağlı, boyalı bir kapak (`cover.webp`) taşıyabilir. Gerçek bir WebP görseli, kare, kenarı 256 ile 1024 piksel arasında ve en fazla 80 KB olmalıdır. Kapak yalnızca sunum içindir: öğenin `files`, `sha256` ve `size` alanlarının dışında kalır; bu yüzden kapak eklemek veya değiştirmek öğenin karmasını asla değiştirmez ve güncelleme olarak görünmez. Kapak varsa dizin kaydı `cover` alanını alır (örneğin katalog köküne göre `"sets/founder-kit/cover.webp"`) ve sunucu uygulamaya kataloğun kendi adresinde mutlak bir URL verir. Uygulama kapağı galeri kartlarında ve seçicilerinde gösterir.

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

| Alan | Yapı | Kural |
| --- | --- | --- |
| `name` | dize | 1 ile 60 karakter arası. |
| `author` | `{ name, url?, handle? }` | `name` en fazla 80 karakter, `url` https. `handle` (`[a-z0-9-]`, en fazla 39), yazarın öğelerini tek bir yazar sayfasında gruplar; o olmadan öğeler adın kısa biçimine göre gruplanır. |
| `license` | dize | Yukarıdaki türün lisanslarından biri. |
| `tags` | string[] | En fazla 8; her biri `[a-z0-9-]`, en fazla 24 karakter. |
| `category`, `icon` | dize | Bir becerinin katalog kategorisi (beceriler için zorunlu) ve bir Lucide simge adı. |
| `featured` | boolean | Seçki olarak gösterilir. |
| `pick` | dize | En fazla 140 karakter: neden seçkide olduğu. Yalnızca `featured: true` ile. |
| `retired` | boolean | Listelerde gizlenir; onu ekleyenlerde kalır. |
| `replaced_by` | `{ type, id }` | Kullanımdan kaldırılmış bir öğe için yerine ne kullanılacağı. Var olmalıdır. |
| `version` | tam sayı | 1'den başlar. Öğe, insanların güncellemesi gereken şekilde değiştiğinde artırın. |
| `added` | `YYYY-MM-DD` | **Zorunlu.** Galeriye katıldığı gün. |
| `updated` | `YYYY-MM-DD` | İsteğe bağlı. Varsayılan olarak en yeni değişiklik günlüğü tarihi, yoksa `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | En yeni önce, sürümler azalan sırada, en üstteki `version` ile aynı. `version` 1'in üzerine çıktığında zorunludur. `note` en fazla 160 karakter. `breaking: true`, uygulamanın güncellemeden önce sormasını sağlar. |
| `examples` | string[] | İnsanların deneyebileceği, en fazla 160 karakterlik 1 ile 3 istem. Beceriler, uygulamalar ve botlar. |
| `access` | nesne | Öğenin nelere dokunabileceği. Beceriler, uygulamalar, rutinler, botlar ve eklentiler. Aşağıya bakın. |
| `needs` | `{ apps?, skills? }` | Bir rutinin veya botun önce neye ihtiyacı olduğu. Aşağıya bakın. |
| `inputs` | question[] | Bir rutin veya bot eklendiğinde sorulan en fazla 6 soru. Aşağıya bakın. |
| `remix_of` | `{ type, id }` | Temel aldığı galeri öğesi. Var olmalıdır. |
| `min_app`, `min_server` | `x.y.z` | Onu kullanabilen en düşük uygulama veya sunucu sürümü. Daha eski uygulamalar onu gizler; daha eski sunucular dışarıda bırakır. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Bu günler arasında mevsimlik satırda gösterilir. Yıl sonunu aşabilir (`12-01` ile `01-06` arası). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` ve `writes`: ekleyen kişi için yazılmış, her biri en fazla 40 karakterlik en fazla 8 sade ifade ("files you share", "creates and edits Word files").
- `runs_code` ve `computer`: kod çalıştırıp çalıştırmadığı ve botun bilgisayarına ihtiyaç duyup duymadığı. Betik getiren bir beceri (`.py`, `.sh`, `.js` ve benzeri dosyalar) her zaman ikisini de alır ve `false` demek bir hatadır.
- `credits`: `none`, `low`, `medium` veya `high`; bir çalıştırmanın maliyeti için kabaca bir gösterge.

Bir güncelleme `access` alanını genişlettiğinde (yeni bir okuma veya yazma ya da önceden olmayan kod), uygulama farkı gösterir ve güncellemeden önce sorar.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps`, galeri uygulama kimlikleri ya da yerleşik uygulama kimlikleridir (`gmail`, `google_calendar`, `slack`, `github` ve diğerleri). `skills`, galeri beceri kimlikleridir. Öğeyi kurmak becerileri de kurar ve kişiye her uygulamayı bağlamasında adım adım yol gösterir.

### inputs

Bir rutin veya bot eklendiğinde sorulan sorular. Her yanıt, bir rutinin `instructions_md` alanındaki ya da bir botun `persona` ve `starters` alanlarındaki `{{key}}` yerini doldurur.

| Alan | Kural |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, benzersiz. |
| `label` | 1 ile 60 karakter arası. |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24 saat) veya `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Yalnızca `choice`: her biri en fazla 60 karakterlik 2 ile 8 seçenek. |
| `default` | Zorunlu, 1 ile 120 karakter arası, türe uygun. Form bununla başlar ve inputs öncesindeki sunucular bunu kullanır. |
| `help` | İsteğe bağlı, en fazla 120 karakter. |

`time` adlı bir `time` girdisi bir rutinin zamanlamasını da ayarlayabilir:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Her yer tutucunun bir girdisi olmalı ve her girdi kullanılmalıdır. Yanıtlar `{` veya `}` içeremez.

## Beceri testleri

Bir beceri klasörü 1 ile 5 durum içeren bir `tests.json` barındırabilir:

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

`prompt` en fazla 500 karakter, sade sözcüklerle bir değerlendirme ölçütü olan `expect` ise en fazla 300 karakterdir. Dosya, diğer dosyalar gibi becerinin bir parçasıdır. Casama deposunda `node scripts/gallery-skill-tests.mts`, her istemi beceri yüklenmiş olarak çalıştırır ve bir modelin yanıtı `expect` ölçütüne göre denetlemesini sağlar (`OPENROUTER_API_KEY` gerekir; modelleri `GALLERY_TEST_MODEL` ve `GALLERY_JUDGE_MODEL` seçer). `tested.json` dosyasını yazar:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Mevcut sürümünde testi geçen bir beceri, kaydında `tested: { version, date }` alır; uygulama bunu **İncelenmiş** olarak gösterir.

## Başlangıç setleri

`sets/<id>/set.json`, insanların sık sık birlikte eklediği öğeleri bir araya getirir:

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

`description` en fazla 200 karakter, `icon` bir Lucide adı ve `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` veya `plugin` türünde 2 ile 12 öğe. Her biri galeride olmalı ve kullanımdan kaldırılmamış olmalıdır. Bir setin `tags` değerleri (`item.json` içinde) aynı zamanda ilk kurulumdaki eşleşme sözcükleridir: etiketleri, birinin yapmak istediğini söylediği şeyle ortak sözcük içeren bir set önerilir. Bir sete en az üç etiket verin.

## Listeler

`lists/<id>.json`, Casama'nın yerleşik kopyası yerine okuduğu içeriği tutar (D-372). Bir öğe değildir: klasör veya `item.json` yoktur; yalnızca bir `name`, bir `version`, bir `updated` tarihi ve listenin alanları vardır. Okunamayan bir liste ya da dışarıda bırakılan bir alan yerleşik kopyaya geri döner ve galeri metni uygulamada yalnızca İngilizce gösterilir.

| Dosya | İçerik |
| --- | --- |
| `search-words.json` | `words`: bir galeri aramasının ek olarak eşleştiği sözcükler, `{ "email": ["mail", "inbox"] }`, anahtar başına en fazla 12. Uygulama, botların `gallery.search` aracı ve MCP sunucusu tarafından okunur. |
| `welcome.json` | `focus`: karşılama sohbetinin sabit kimlikli seçenekleri (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`); her biri `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), en fazla 4 `starters` (bot kimlikleri) ve 4 `apps` içerir. |
| `starters.json` | Boş ekran başlangıçları: `library` (en fazla 9 adet `id`, `label`, `prompt`, Lucide `icon`, `hue`), `tasks` ve `support` (en fazla 6 adet `id`, `text`). |
| `app-curation.json` | Yalnızca yerleşik uygulamalar için görüntüleme alanları: `apps` (`id`, isteğe bağlı `name`, `description`, `color`, `featured`), `order` ve `starter_apps` (boş bir sohbet için en fazla 8 kimlik). Oturum açma, kapsamlar ve sunucu adresleri kodda kalır. |

Denetleyici bunları `lists.json` dosyasına `{ type: "list", id, name, version, updated, document }` kayıtları olarak yazar. Sunucular `lists.json` dosyasını yalnızca ana galeriden okur, eklenen bir katalogdan asla okumaz.

Casama'ya yerleşik 26 başlangıç botu da kendi kimlikleriyle `bots/` altında bulunur ve galeri kopyası yerleşik olana göre önceliklidir.

## Paketler

Bir paket, diğer eklentiler gibi listelenir: incelenmiş bir commit'e sabitlenmiş bir `plugins/<id>/plugin.json` kaydı. O commit'teki klasörde bir `com.casama/pack.json` varsa sunucu onu içindekilerle birlikte (klasörden çıkarılır, commit'e göre önbelleğe alınır) **Paketler** rafında gösterir; başlangıç setleri de aynı rafta görünür. Bir dizin paketini kurmak, eklenti kaydının kullanımına ve ödüllerine sayılır. Biçim için [Paketler](/develop/packs) sayfasına bakın.

## Denetleyicinin yazdığı dosyalar

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Dosya | İçerik |
| --- | --- |
| `index.json` | Temalar, renk düzenleri, duvar kâğıtları ve beceriler. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Diğer türler, her biri için bir dosya. |
| `lists.json` | [Listeler](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Bilgilendirme ve kurulum istemleri: `{ schema: 1, items: [{ id, version, text }] }` (bkz. [İstemler](#prompts)). |
| `prompts/versions.json` | Her istemin sürümü ve metninin sha256 değeri; değişen bir metin bir sonraki sürümü alır. |
| `manifest.json` | Yukarıdaki her dosyayı kapsayan `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }`. `created`, katalogdaki en yeni `updated` tarihidir. |
| `manifest.sig` | CI'da `node sign.mjs` ile yazılır, asla commit edilmez. |

`index.json` yalnızca dört özgün türü içerir, çünkü diğer türlerden önceki uygulamalar ve sunucular bunları okuyamaz; her yeni tür kendi dosyasını alır. Her liste dosyası `{ "schema": 1, "items": [...] }` biçimindedir ve her kayıt şöyle görünür:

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

Alanlar yalnızca öğede varsa görünür: `category`, `icon`, `description`, `requires` (bir görünümün uygulamadan neye ihtiyaç duyduğu), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` ve `tested`. `document`, bir kartın veya kurulumun başka bir istek yapmadan ihtiyaç duyduğu şeydir; girdileri olan bir rutin veya bot için varsayılanlar doldurulmuş olur, `template` ise alanları yer tutucularıyla birlikte tutar. `sha256`, klasördeki her dosyayı (sıralanmış yol, uzunluk ve baytlar) kapsar ve kurulumlar bunu denetler.

## Kodlama ajanları

`coding-agents.json`, botların kullanabileceği [kodlama ajanlarının](/guide/coding-agents) listesidir. Onu Casama yazar; dışarıdan gelen pull request'ler reddedilir ve denetleyici onu doğrular ama asla yeniden yazmaz. Bir sunucu onu yalnızca ana galeriden, yalnızca imzalı manifest onu kapsıyorsa okur; aksi halde yerleşik listesini kullanır. Sunucunun okuyamadığı ya da `min_server` değeri sunucudan daha yeni olan bir kayıt atlanır ve o kimliğe sahip yerleşik kayıt korunur.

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

- `command`, `where` içindeki her yer (`my_computer`, `bot_computer`) için bir şablon içerir. Tek yer tutucular tam sözcük olarak `{task}`, `{folder}` ve `{result_file}`'dır; sunucu değerlerini tırnak içine alır. Bir şablondaki her komut `bin` ile başlar; tırnaklar, `;`, `&&`, `||`, `|` ve `2>&1` gibi yönlendirmelere izin verilir; `$`, ters tırnaklar ve diğer yer tutuculara izin verilmez.
- `result`: `json_result`, `marker` (`{result_file}` ile), `json_field:<name>`, `stream_json` veya `tail`.
- İsteğe bağlı: `browser` (`claude` veya `codex`, tarayıcı araçlarının bayrakları), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Claude Code, Codex, Cursor, Pi ve T3 Code dışındaki ajanlar her bilgisayarda bir kez İzin Ver gerektirir.

## İstemler

`prompts/<id>.md`, botların bilgilendirmelerde ve kurulum görüşmesinde izlediği metni tutar (D-374). Bir sunucu `prompts.json` dosyasını her 15 dakikada bir ana kataloğundan okur, asla ek bir kaynaktan okumaz ve eksik ya da denetimi geçemeyen her istem için yerleşik kopyayı kullanır; böylece incelenmiş bir pull request, dağıtım gerekmeden her botun yaptığını değiştirir.

| Kimlik | Ne için kullanılır |
| --- | --- |
| `checkin.brief` | Sabah özeti. |
| `checkin.scan` | Bilgilendirme taramaları. |
| `checkin.setup_scan` | Kurulumdan sonraki ilk taramaya eklenir. |
| `checkin.reason.connection`, `checkin.reason.event` | Bir uygulama bağlantısının veya bir uygulama değişikliğinin başlattığı taramaya eklenir. |
| `setup.guide` | Kurulum görüşmesi. |

Kodun denetlediği kısımlar bu dosyalarda yoktur ve olamaz: özetin açılış satırı ("Write my morning brief for today."), taramanınki ("Check-in scan."), "Quiet day" ve `NOTHING_NEW` yanıtları ve kurulum özetindeki "You're all set.". Sunucu bunları metnin etrafına ekler ve denetleyici bunları içeren bir dosyayı reddeder. Metinler 20 ile 8000 karakter arasındadır.

`node check.mjs`, değişen bir isteme bir sonraki sürümünü verir; `--check`, `prompts.json` veya `versions.json` güncel değilse başarısız olur. Bir istemi değiştiren pull request, istem değerlendirmelerini canlı bir modele karşı çalıştırır (`packages/evals/src/prompts.ts`, `.github/workflows/evals.yml` içindeki `prompts` işi): sakin bir özet yine "Quiet day" ile başlar, boş bir tarama yine `NOTHING_NEW` yanıtını verir ve kurulum görüşmesi yine bir kartla açılır. Bunlar her gece de çalışır. Elle:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## İmzalama

Bir Casama sunucusu, `manifest.json` dosyasının tam baytları üzerindeki base64 Ed25519 imzası olan `manifest.sig` dosyasını kataloğun genel anahtarıyla denetler, ardından okuduğu her JSON dosyasını manifestteki karma değerlerine karşı denetler. Kendi kataloğunuzu imzalamak için:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY`, bir PKCS8 PEM ya da base64 kodlu ham 32 baytlık bir tohumdur; genel anahtar base64 kodlu ham 32 bayttır. Özel anahtarı deponuzda değil, her zaman CI'ınızın gizli anahtarlarında (secrets) saklayın.

## İlgili

- [Bot şablonu biçimi](/develop/bot-templates)
- [Eklentiler](/develop/plugins)
- [Yapay zeka ajanlarıyla geliştirin](/develop/agents): `casama-gallery` becerisi öğeleri sizin yerinize ekler
