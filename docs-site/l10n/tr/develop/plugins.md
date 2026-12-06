# Eklentiler

Bir eklenti, tek bir kurulumla bir bota yeni beceriler ve yeni araçlar kazandırır. Casama açık [Agent Plugins 1.0](https://agent-plugins.org) biçimini okur; yani bir eklenti, GitHub'da bir `plugin.json` ve isteğe bağlı olarak bir `mcp.json` (araç sunucuları) ve bir `skills/` klasörü içeren bir klasördür. Bu biçimi okuyan başka bir uygulama için yazılmış bir eklenti Casama'da da çalışır.

İnsanlar bir eklentiyi, GitHub bağlantısını bir botun ayarlarında **Eklentiler** altına yapıştırarak kurar. Herhangi bir şey çalışmadan önce eklentinin ne eklediğini görürler ve Casama tam olarak inceledikleri commit'i kurar.

Bir eklenti, bir çalışma alanına tüm botları, rutinleri, uygulamaları ve görünümleri de getirebilir: bu bir [pakettir](./packs.md); aynı klasöre bir `com.casama/` klasörü eklenmiş halidir.

En hızlı başlangıç örnektir, [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): bir stand-up becerisi ve tek gizli anahtarlı küçük bir not sunucusu.

## Bir eklentide neler var

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema`, yukarıdaki 1.0.0 adresi olmalıdır. Diğer sürümler reddedilir.
- `name`: küçük harfler, rakamlar, noktalar ve tireler; en fazla 64 karakter; bir harf veya rakamla başlayıp biter; `--` veya `..` içermez. Sürümler arasında değişemez: yeni bir adla gelen güncelleme reddedilir.
- `version`, `description`, `homepage`, `repository` ve `license` dizelerdir; `keywords` bir dize listesidir; `author` yalnızca `name`, `email` ve `url` içerir.
- Diğer üst düzey alanlar bir uyarıyla yok sayılır. Uygulamaya özel ayarları `extensions` altına koyun.

### Beceriler

`skills/` klasörünün `SKILL.md` içeren her doğrudan alt klasörü, açık [Agent Skills](https://agentskills.io) düzeninde bir beceridir:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: küçük harfler, rakamlar, `-` ve `_`; en fazla 63 karakter. Klasörün adını kullanın.
- `description` zorunludur; Casama ilk 300 karakteri tutar. Bot bir beceri seçerken bunu görür, bu yüzden ne zaman kullanılacağını yazın.
- Becerinin diğer dosyaları onunla birlikte botun bilgisayarına (`~/skills/<name>/`) gider ve çalıştırılabilir bitleri korunur. En fazla 60 dosya, her biri 1 MB ve toplamda 5 MB; adları harf, rakam, `.`, `_`, `-` ve `/` karakterlerinden oluşur.
- Bozuk bir beceri bir uyarıyla atlanır; eklentinin geri kalanı yine kurulur.

### MCP sunucuları (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

İki tür sunucu vardır:

| Tür | Nerede çalışır | Alanlar |
| --- | --- | --- |
| `stdio` | Botun bilgisayarının içinde, Casama tarafından başlatılır | `command`, `args`, `env`, `cwd` |
| `streamable-http` veya `sse` | Kendi sunucunuz, Casama tarafından çağrılır | `url`, `headers` |

`stdio` sunucuları için kurallar:

- `command` tek bir programdır (`node`, `python3`) ya da eklentinin içinde `./` ile başlayan bir yoldur (`./bin/server`). Kabuk satırları ve boşluk yok.
- `${PLUGIN_ROOT}` (eklentinin dosyalarının bulunduğu yer) ve `${PLUGIN_DATA}` (güncellemelerden sağ çıkan bir klasör) yalnızca `args`, `env` değerleri ve `cwd` içinde doldurulur. Sunucu bunları ayrıca `PLUGIN_ROOT` ve `PLUGIN_DATA` ortam değişkenleri olarak alır; `env` bu ikisini kendisi ayarlayamaz.
- `cwd`, eklentinin veya veri klasörünün içinde kalır. Verilmezse sunucu `PLUGIN_ROOT` içinde başlar.

Uzak sunucular için kurallar:

- `url` https kullanır (düz http yalnızca `localhost`, `127.x` ve `::1` için); kullanıcı adı, parola veya `#fragment` içermez.
- Başlık adları geçerli olmalı ve tekrarlanmamalıdır.

Başka bir alan içeren ya da bir kuralı çiğneyen sunucu bir uyarıyla atlanır. Bozuk bir `mcp.json` (JSON değil, başka bir `$schema`, `mcpServers` yok ya da başka bir üst düzey alan var) yalnızca eklentinin sunucularını kapatır; becerileri yine kurulur.

## Gizli anahtarlar

Biçimde gizli anahtar tanımlamanın bir yolu yoktur ve bunları `env` veya `headers` içine koymayı yasaklar. Casama kendi uzantısı altında bir yol ekler:

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: büyük harfler, rakamlar ve `_`; bir harfle başlar; en fazla 64 karakter.
- `server`: `mcp.json` içindeki bir sunucunun anahtarı.
- Bir `stdio` sunucusu için `env`, değerin gireceği ortam değişkenini adlandırır. Uzak bir sunucu için `header` başlığı adlandırır ve `format` (isteğe bağlı, `{{value}}` içermelidir) onu biçimlendirir.
- `description`, kurulumu yapan kişiye gösterilir (ilk 300 karakter). Değerin nereden alınacağını yazın.
- Geçerli bir `name`, bilinen bir `server` ya da sunucusunun ihtiyaç duyduğu `env` veya `header` olmayan bir gizli anahtar bir uyarıyla yok sayılır.

Kurulumu yapan kişiye, kurulumdan önce her gizli anahtar sorulur. Değerler Casama'nın kasasında saklanır; asla eklentinin ayarlarında tutulmaz ve asla modele gösterilmez; güncellemelere de aktarılır.

## Ayarlar

Bir klasör adı veya bölge gibi gizli olmayan değerler ayarlardır. Gizli anahtarların yanında tanımlanır, bir varsayılanla doldurulur, daha sonra eklentinin sayfasında (ya da `PATCH /v1/plugins/{id}/settings` ile) düzenlenebilir ve kasada değil, bağlantının ayarlarında saklanır:

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

Kurallar gizli anahtarlarınkiyle aynıdır: `stdio` sunucusu için `env`, uzak sunucu için `header` (ve isteğe bağlı bir `format`). En fazla 20 ayar; bir ayar, bir gizli anahtarla aynı adı paylaşamaz ve değerler en fazla 500 karakterlik tek satırdır. Ayarlar güncellemelere aktarılır.

## Botun bilgisayarı

`stdio` sunucuları, botun korumalı (sandbox) Linux bilgisayarının içinde çalışır, asla Casama'nın sunucularında değil. Onları bu ortama göre yazın:

- **Node.js 24**, **Python 3** (`pip` ve `venv` ile), bash, git, curl, jq ve ripgrep, ayrıca Chromium ve Playwright içeren **Ubuntu 24.04**. Başka ne gerekiyorsa eklentinin içinde gönderin.
- Yetkisiz bir kullanıcı (`casama`) olarak çalışır. Kalıcı ve yazılabilir tek yer ana klasördür, bir de `/tmp`. Dosyalarınız `~/.casama/plugins/<name>/` içinde, verileriniz `~/.casama/plugin-data/<name>/` içindedir.
- **Sizin için hiçbir şey kurulmaz.** Casama eklentinin dosyalarını kopyalar; `npm install` veya `pip install` çalıştırmaz. Sunucunuzu tek bir dosyada paketleyin (Node için `esbuild --bundle --platform=node`) ya da ihtiyaç duyduklarını commit edin. `npx` çalışır ama paketi ilk başlatmada indirir ve sunucunun `initialize` isteğine yanıt vermek için **30 saniyesi** vardır.
- **Ağ trafiği**, özel ve bulut meta veri adreslerini engelleyen bir çıkış proxy'sinden geçer. Bir eklentinin yerel sunucuları, tasarım gereği özel ağlara ulaşamaz.
- Bilgisayar varsayılan olarak 5 dakika boşta kaldıktan sonra uyur (kişiler 15, 30 veya 60 dakikayı seçebilir) ve boşta kalan bir sunucu 10 dakika sonra durdurulur; Casama onu bir sonraki çağrıda yeniden başlatır. Durumu bellekte değil, `PLUGIN_DATA` içinde tutun.
- Günlükleri stderr'e yazın. stdout MCP kanalıdır (satır başına bir JSON-RPC mesajı).
- Çalıştırılabilir dosyaları git'te çalıştırılabilir olarak işaretleyin (`git update-index --chmod=+x bin/server`) ya da onları `node` veya `python3` ile başlatın.

## Bir kişinin kendi bilgisayarında

Eklentiyi kuran kişinin Casama masaüstü uygulaması **Yerel araçlar (MCP)** açık olarak eşleştirilmişse ve o bilgisayar çevrimiçiyse, kişi eklentinin `stdio` sunucularını botun bilgisayarı yerine orada çalıştırmayı seçebilir (`POST /v1/plugins` veya `POST /v1/packs` üzerinde `device_id`). Uzak sunucular bundan etkilenmez. Bu durumda:

- Casama paketi o bilgisayarda `~/.casama/plugins/<name>/` klasörüne, verileri `~/.casama/plugin-data/<name>/` klasörüne kopyalar; `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` ve `./` yolları orada çözümlenir. Bu klasörler kişinin botlarla paylaştığı klasörlerin dışındadır, bu yüzden botlar kodu düzenleyemez.
- Gizli anahtarlar ve ayarlar, ortamı botun bilgisayarında olduğu gibi doldurur. Komutlar, kişinin macOS, Windows veya Linux sisteminde orada kurulu olanlarla çalışır; bu yüzden sunucunuzun nelere ihtiyaç duyduğunu belirtin.
- Araçları yalnızca o kişi adına çalışan çalıştırmalar kullanabilir; başkasının sohbetlerinde sunulmazlar ve bot nedenini söyler. Bilgisayar çevrimdışıyken çağrılar bunu belirtir.
- Eklentiyi yalnızca o kişi güncelleyebilir veya ayarlarını değiştirebilir; botu yöneten herkes onu kaldırabilir ve bu, eklentiyi bilgisayardan da kaldırır.
- Eklentinin sayfasında, bilgisayarın adıyla birlikte "… üzerinde çalışır" yazar.

## Araçlar ve onaylar

Casama her sunucunun araçlarını kurulumda (`stdio` araçlarını listelemek için botun bilgisayarını başlatır) ve her güncellemede yeniden listeler. Her aracın riski MCP açıklamalarından gelir:

| Açıklama | Risk |
| --- | --- |
| `readOnlyHint: true` | düşük |
| `destructiveHint: true` | yüksek |
| hiçbiri | orta |

Botun otonomi ayarı, hangi risklerin önce birinin onayını gerektirdiğine karar verir (bkz. [Otonomi ve onaylar](/guide/autonomy)) ve kişiler, her bağlantıda olduğu gibi herhangi bir aracın riskini değiştirebilir. Dürüstçe açıklayın: sormadan çalışan salt okunur bir araç, eklentiyi kullanmayı keyifli kılar.

## Araçlarınız için kartlar

Bir aracın sonucu normalde kişiye bot aracılığıyla, metin olarak ulaşır. Bir eklenti bunun yerine onu bir kart olarak gösterebilir: araç başına bir dosya, `com.casama/cards/<tool>.json`; uygulamaların zaten çizdiği katalogdan bir kartı adlandırır. Yeni bileşen yok, HTML yok, web görünümü yok: kart, uygulamanın kendi görünümünde yerel olarak çizilir.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** zorunludur ve `1` olur. Daha yeni bir biçim atlanır; böylece daha eski bir Casama metin gösterir.
- **`card`**, katalogdaki bir bileşendir ve dosyanın geri kalanı onun alanlarıdır: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, canlı kartlar (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` ve diğerleri; eklentinizin doldurduğu bir kart, kaynak olarak eklentinizi gösterir ve Casama tarafından yenilenmez), birleşik kartlar (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` ve diğerleri) ya da temel olanlar (`Text`, `Image`, `Video`, …). Alanlar, bir botun `ui.show` aracının aldıklarıdır ([`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts) içinde listelenmiştir; bir botun `ui.catalog` aracıyla okuduğu başvuru). Birkaç temel bileşenden oluşan bir düzen için bunun yerine `"components": [ … ]` verin (düz bir liste, birinde `"id": "root"` olacak şekilde).
- **Bağlamalar.** `{{result.path}}`, aracın sonucunu okur: MCP `structuredContent` değerini ya da yoksa JSON olarak ayrıştırılmış metnini. Yollar `result.a.b` veya `result.items[0].name` biçimindedir. Yalnızca tek bir bağlamadan oluşan bir dize değerin türünü korur (bir sayı, bir liste, `true`); böylece `"labels": "{{result.days}}"` bir grafiğe etiketlerini verir. Değeri olmayan bir bağlama isteğe bağlı bir alanı dışarıda bırakır; başka bir metnin içinde ise boş olur.
- **Listeler.** Bir kartın listesinde (`rows`, `items`, `events`, `messages`, `markers`, …), `"each": "result.items"` içeren bir satır her öğe için bir kez, `{{item.x}}` ve `{{index}}` (0'dan başlar) ile tekrarlanır. `"max"` bunu sınırlar (varsayılan 20, en fazla 60).
- **`when`** (isteğe bağlı) bir yoldur. Kart yalnızca bu yolun bir değeri olduğunda (eksik, boş, `false` veya boş bir liste değilse) gösterilir; aksi halde sonuç metin olarak kalır.
- **Düğmeler**, kartta zaten bulunanlardır ve bir botun kartındaki her düğme gibi kişinin yanıtını mesaj olarak gönderir. Bir kart asla araç çağırmaz; bu yüzden onaylar ve kurallar yine geçerlidir.

Araç çalıştıktan sonra Casama kartı doldurur, doldurulmuş kartı bir botun `ui.show` çağrısını denetlediği gibi denetler ve yanıtın altında gösterir. Bot, önceki gibi düz sonucu ve ek olarak sonucun kart olarak gösterildiğini belirten bir satır alır; böylece onu tekrarlamaz. Kart dolmazsa ya da denetimi geçemezse (zorunlu bir alan eksik, ISO 8601 olmayan bir saat, çok fazla satır), sonuç metin olarak kalır ve neden sunucunun günlüğüne yazılır. Bir kartın bileşeninden önceki uygulamalar onu atlar; bu yüzden botun metin olarak da bir satır söylemesini sağlayın.

Denetleyici, bileşeni katalogda olmayan, dolduramadığı bir bağlama içeren (`{{env.HOME}}`, kapatılmamış bir `{{`, bir `each` satırı dışında `{{item.x}}`) ya da yanlış türde bir alan içeren kartı reddeder. Reddedilen bir kart bir uyarıyla atlanır (eklenti yine kurulur), bu yüzden `plugin-check --strict` bunda başarısız olur; plugin-check ayrıca hangi araçların kartı olduğunu listeler. Kartların metnin ifadesine bağlı kalmaması için araçlarınızdan `structuredContent` döndürün. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit), bir pull request'i Details kartı olarak, bunların bir listesini de Results olarak gösterir.

## Eklentinizi denetleyin

`casama-plugin-check`, Casama'nın kurulumda çalıştırdığı denetimlerin aynısını çalıştırır ve sorunsuz kurulan ama botun bilgisayarında başarısız olacak şeyler için ipuçları ekler (eksik bir dosya, imajda olmayan bir program, çalıştırılabilir olmayan bir betik, commit etmediğiniz dosyalar).

GitHub'da onu eklentinizin iş akışına ekleyin:

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Casama eklentiyi reddedecekse ve (varsayılan `strict: true` ile) herhangi bir şeyi atlayacak ya da yok sayacaksa başarısız olur. Yerelde (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Kodlama ajanları aynı denetimi [Casama MCP sunucusunun](/guide/mcp#docs-tools-for-building-on-casama) `check_plugin` aracıyla çalıştırabilir.

Sonucu JSON olarak almak için `--json`, GitHub Action'ın varsayılan olarak yaptığı gibi Casama'nın bir şeyi atlayacağı veya yok sayacağı durumda da başarısız olmak için `--strict` ekleyin.

## Yayınlayın ve kurun

1. Eklentiyi **herkese açık** bir GitHub deposuna push edin. Deponun tamamı ya da içindeki bir klasör olabilir.
2. Bağlantıyı paylaşın: `https://github.com/you/my-plugin` ya da `https://github.com/you/repo/tree/main/plugins/my-plugin` ile bir klasör veya dal.
3. Casama'da botun ayarları → **Eklentiler** → **Bir eklenti ekle**'yi açın ve bağlantıyı yapıştırın. Casama becerileri, her sunucunun komutunu veya adresini, konuştuğu sunucuları, ihtiyaç duyduğu gizli anahtarları ve varsa uyarıları gösterir, ardından tam olarak o commit'i kurar.

**Eklenti dizini:** bir botun **Bir eklenti ekle** sayfası, [açık galeriden](https://gallery.casama.ai/#plugin) **İncelenmiş eklentiler** listesini de gösterir. Kendinizinkini listelemek için, depo klasörünü ve incelenecek tam commit'i belirten `plugins/<id>/plugin.json` ile [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) deposuna bir pull request açın. Dizinden ekleyenler o commit'i alır; daha yeni bir sürüm, `commit` değerini değiştiren başka bir pull request'tir.

Bir bot sohbette de bir eklenti önerebilir. Kart aynı kurulum sayfasını açar; böylece kişi yine eklentinin ne eklediğini görür ve gizli anahtarlarını girer.

**Güncellemeler:** yeni bir commit push edin. Kişiler eklentinin sayfasında **Güncellemeleri denetle**'ye basar ve güncellemeden önce neyin değiştiğini (eklenen, değişen veya kaldırılan beceriler ve sunucular, yeni sunucular, yeni gizli anahtarlar) görür. Sürümleri etiketleyin ve değişikliğin kolay okunması için `version` değerini güncel tutun.

**Kaldırma**, eklentinin becerilerini, dosyalarını, sunucularını ve gizli anahtarlarını kaldırır.

### API ile kurun

Uygulamadaki adımlar [HTTP API](/develop/api) ile eşleşir; bu, bir eklentiyi bir betikten test etmek için kullanışlıdır. Önce önizleyin; önizleme kurulacak commit'i belirtir:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

Yanıt `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` ve `warnings` alanlarını listeler. O commit'i, her gizli anahtar için bir değerle bir bota kurun:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Uç nokta | Ne yapar |
| --- | --- |
| `GET /v1/plugin-directory` | Galerideki incelenmiş eklentiler, her biri sabitlenmiş commit'iyle |
| `POST /v1/plugins/preview` | Bir GitHub URL'sindeki eklentinin, en son commit'te ya da verdiğiniz `commit` değerinde neler ekleyeceği |
| `POST /v1/plugins` | Bir commit'e sabitlenmiş olarak bir bota kurar |
| `GET /v1/plugins?bot_id=...` | Bir botun eklentileri, her sunucunun durumu ve araçlarıyla |
| `GET /v1/plugins/{id}/update` | En son commit ve neyin değişeceği |
| `POST /v1/plugins/{id}/update` | Bir commit'e günceller (`commit` ve yeni gizli anahtarlar için `secrets`) |
| `DELETE /v1/plugins/{id}` | Kaldırır |

## Sınırlar

- Eklenti başına en fazla 400 dosya ve 10 MB. Sembolik bağlantılar dışarıda bırakılır.
- En fazla 100 kart, her biri 64 KB, bir kartta 60 bileşen.
- Herkese açık GitHub depoları ya da çalışma alanında `api.github.com` için izin verilmiş bir `GITHUB_TOKEN` gizli anahtarı varsa özel depolar.
- Eklentiler tüm çalışma alanı için değil, bot başına kurulur (bir [paket](./packs.md) aynı anda birkaç bot kurabilir).
- `stdio` sunucuları botun bilgisayarında ya da masaüstü uygulaması aracılığıyla kurulumu yapan kişinin kendi bilgisayarında çalışır (bkz. [Bir kişinin kendi bilgisayarında](#on-a-person-s-own-computer)). Aynı bilgisayarda aynı eklentiye sahip iki bot onun klasörünü paylaşır; bu yüzden orada bulunan, en son kurulan veya güncellenen sürümdür.

## İlgili

- [Paketler](./packs.md): botları, rutinleri, uygulamaları ve görünümleri getiren eklentiler
- [Beceriler](/guide/skills)
- [Barındırılan MCP](/guide/mcp)
- [Bilgisayarlar](/guide/computers): `stdio` sunucularının çalıştığı ortam
- [Otonomi ve onaylar](/guide/autonomy)
- [Bağlantılar](/guide/connections)
