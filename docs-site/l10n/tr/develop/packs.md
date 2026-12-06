# Paketler

Paket, bir botun becerileri ve araçlarından fazlasını getiren bir [eklentidir](./plugins.md): tüm botlar, rutinler, bağlanacak uygulamalar, çalışma alanı becerileri ve görünümler, tek bir kurulumla hazır. Yine GitHub'daki tek bir Agent Plugins 1.0 klasörüdür. Ek parçalar, biçimi okuyan diğer uygulamaların yok saydığı bir `com.casama/` klasöründe durur; böylece bir paket başka yerlerde düz bir eklenti olarak çalışmaya devam eder.

İnsanlar paketleri galerideki **Paketler** rafında bulur ya da **Galeri > Bağlantıdan paket ekle** altına bir GitHub bağlantısı yapıştırır. Herhangi bir şey kurulmadan önce her botu, beceriyi, rutini, uygulamayı ve görünümü görürler; istemediklerinin işaretini kaldırabilir, paketin sorularını yanıtlayabilir ve nelere erişebileceğini görebilirler. Casama tam olarak önizledikleri commit'i kurar.

Örnekten başlayın, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), ya da bir iskelet oluşturun:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## Klasör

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

| Alan | Ne yapar |
|---|---|
| `format`, `version` | Her zaman `"casama.pack"` ve `1`. Daha yeni bir sürüm, eski sunucular tarafından yanlış okunmaz, reddedilir |
| `title` | İnsanların gördüğü ad, en fazla 64 karakter. Yoksa, eklentinin `name` değerinin okunabilir hali (`stand-up-kit` → "Stand up kit"). Eklentinin `name` değeri güncellemeler için paketin kimliği olarak kalır |
| `icon` | Raf için bir Lucide simge adı |
| `summary` | Tek satır, en fazla 160 karakter |
| `inputs` | Kurulumda sorulan, galerinin biçimindeki (`text`, `number`, `time`, `choice`...) en fazla 6 soru. Karakterlerdeki, başlangıç mesajlarındaki, rutin talimatlarındaki ve zamanlamalardaki `{{key}}` yanıtla doldurulur; bir `time` yanıtı ayrıca `{{key.hour}}` ve `{{key.minute}}` değerlerini verir |
| `needs.apps` | Paketin en iyi birlikte çalıştığı yerleşik veya galeri uygulamaları; kurulumdan sonra kişilerden bunları bağlamaları istenir |
| `includes` | Paketle birlikte kurulan en fazla 12 galeri öğesi (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`) ya da `url` ve `commit` ile başka bir eklenti |
| `workspace_skills` | `skills/` içinden bir bot yerine tüm çalışma alanına giden beceriler. Hiçbir botun adını vermediği bir beceri de çalışma alanına gider |
| `examples` | Rafta gösterilen, sorulabilecek en fazla 3 şey |

Eşleşen sorusu olmayan bir yer tutucu paketin reddedilmesine yol açar; hiçbir yerde kullanılmayan bir soru ise uyarıdır. Kart dosyaları (`com.casama/cards/`) kurulumda doldurulmaz: `{{result…}}` bağlamaları, bir araç her çalıştığında aracın sonucundan doldurulur ([Araçlarınız için kartlar](./plugins.md#cards-for-your-tools)).

### Botlar

`com.casama/bots/<id>.json`, galerinin bot biçimi ve ek olarak botun paketten aldıklarıdır:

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

- `skills`, `skills/` altındaki klasörleri; `routines`, `com.casama/routines/` altındaki dosyaları; `tools` ise `mcp.json` içindeki sunucuları adlandırır. Araçların adını veren botlar eklentinin sunucularını alır; hiçbir bot ad vermezse paketin tüm botları bunları alır.
- `autonomy`, `ask_always` veya `ask_risky` olur. Bir paketin botu asla tam otonom başlamaz: `autonomous`, bir uyarıyla `ask_risky` düzeyine düşürülür.
- `rules` yalnızca botun yapabileceklerini daraltır: `tool`, `group` veya `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`) ile eşleşen `ask` (önce sor) veya `hand_off` (bir kişi yapar). İzin veren kurallar atlanır. En fazla 20.
- `knowledge`, botun okuduğu en fazla 5 kaynaktır: `website` (bir `https` adresi, `max_pages` en fazla 200, varsayılan 20) veya `github` (bir `github.com` deposu). Her gün eşitlenirler ve bu biraz maliyet getirir; bu yüzden önizleme sayfaları sayar.

### Rutinler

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

Bir rutin, onu listeleyen botta; yoksa kişinin seçtiği botta; o da yoksa paketin ilk botunda çalışır. Casama'nın incelemediği bir paketten gelen rutinler kapalı başlar.

### Uygulamalar ve görünümler

`com.casama/apps/<id>/app.json`, galerinin uygulama biçimi ve ek olarak bir `name` alanıdır. Bir paketin uygulaması, o çalışma alanının uygulama listesine `<pack>.<id>` olarak katılır. Bir uygulama, farklı bir sunucuyla konuşan yerleşik veya galeri uygulamasının adını kullanamaz.

Görünümler, galerinin tema, renk düzeni ve duvar kâğıdı dosyaları ve ek olarak bir `name` alanıdır. Kurulumdan sonra cihazda sunulurlar; kendi başlarına asla kimsenin görünümünü değiştirmezler.

## Nelere erişebileceği

Önizleme ve `plugin-check`, yazarın sözüne değil dosyalara bakarak şunları çıkarır:

- kod çalıştırıp çalıştırmadığı ve kaç botun bilgisayarında;
- sunucularının, uygulamalarının ve bilgi kaynaklarının konuştuğu her sunucu;
- istediği gizli anahtarlar ve ayarlar;
- varsayılan yanıtlarla rutinlerinin haftada kaç zamanlanmış çalıştırma yaptığı;
- botlarının kaç bilgi kaynağı ve sayfa okuduğu.

Daha geniş erişim isteyen bir güncelleme (yeni sunucular, gizli anahtarlar veya sunucular) kurulmadan önce yeniden sorar.

## Kurma, güncelleme, kaldırma

- **Kurma**, sıradan botlar, beceriler, rutinler ve bağlantılar oluşturur. Botlar, sizin kendi oluşturduğunuz bir botla aynı sınırlardan ve model ilkesinden geçer. Çalışma alanı becerileri bir yönetici gerektirir; diğer herkes için bir notla atlanır. Çalışma alanının galeri kuralları (**Ayarlar > Galeri**) geçerlidir: bir dizin paketi için eklenti kaydına göre (`plugin/<id>`), bir bağlantı için deposuna göre (`repo/<owner>:<repo>`), bir dosya veya paylaşım bağlantısı için adına göre (`pack/<name>`). Bir yöneticinin onayı gerektiğinde, isteğin tamamı onu bekler.
- **Güncelleme**, her bot, beceri, rutin, uygulama, görünüm ve sunucu için bir fark gösterir. Paketin sürümünü seçmedikçe düzenledikleriniz sizde kalır; daha yeni sürümün çıkardıkları da sizde bırakılır.
- **Kaldırma**, paketin araçlarını ve değiştirmediğiniz öğeleri götürür. Gitmelerini istemedikçe botlar kalır; düzenlediğiniz her şey de öyle.

## Paket olarak paylaş

Herkes botları bir pakete dönüştürebilir: uygulamada **Paket olarak paylaş**, `casama packs export` ya da `POST /v1/orgs/{id}/packs/export`. Botların karakterlerini, becerilerini (dosyalarıyla), zamanlanmış rutinlerini, kullandıkları uygulamaları (adlarıyla, asla oturumlarıyla değil), eklentilerini (bağlantı ve commit ile) ve isteğe bağlı olarak bu cihazın görünümünü yazar. Anılar, sohbetler, dosyalar ve gizli anahtarlar asla dahil edilmez. Paylaşmadan önce her dosya, anahtara benzeyen şeyler ve çalışma alanının kendi gizli anahtarlarının değerleri için taranır.

Bir paylaşım bağlantısı (`POST /v1/orgs/{id}/packs/share`), oturum açmış herkes için 30 gün çalışır; erken sonlandırılabilir veya bildirilebilir.

## Denetleyin

```sh
npx @casama/plugin-check my-kit --strict
```

Paketin botlarını, becerilerini, rutinlerini, uygulamalarını, görünümlerini, kurallarını, sorularını ve erişimini yazdırır; Casama'nın reddedeceği her şeyde başarısız olur. `casama init` ile gelen GitHub iş akışı her push'ta aynı denetimi çalıştırır.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Bir paketin getirdikleri: `url` (ve `commit`), `gallery_id`, `share_token` veya `files` verin |
| `POST /v1/packs` | Kurulum: aynı kaynak ve ek olarak `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 kuruldu, 202 bir yöneticiyi bekliyor |
| `GET /v1/packs?org_id=` | Kurulu paketler; her öğe ve onu düzenleyip düzenlemediğinizle birlikte |
| `GET`/`POST /v1/packs/{id}/update` | Fark olarak daha yeni sürüm; `commit`, `take_theirs`, `confirm_reach` ile uygulayın |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Kaldırma |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Paket olarak paylaş |
| `GET`/`DELETE /v1/pack-shares/{token}` | Bir paylaşım bağlantısının önizlemesi; sonlandırma |
| `GET /v1/gallery/packs` | Paketler rafı |

Ayrıca: [CLI](./cli.md) içinde `casama packs preview|install|list|update|remove|export`, [TypeScript istemcisinde](./typescript.md) `client.packs`, [Dart SDK](./sdk.md) içinde `client.packs` ve MCP üzerinden `list_packs`, `preview_pack` ve `install_pack`.

## Sınırlar

5 bot, 30 beceri, 20 rutin, 12 uygulama, 12 görünüm, 12 dahil edilen öğe, 6 soru, bot başına 20 kural ve 5 bilgi kaynağı; eklenti sınırları (400 dosya, 10 MB) klasörün tamamı için geçerlidir.
