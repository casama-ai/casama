# Bot şablonu biçimi

Bot şablonu, insanların içe aktarabileceği bir botu tanımlayan tek bir JSON dosyasıdır: talimatları, becerileri, rutinleri ve birlikte çalıştığı hizmetler. Asla anahtar, gizli bilgi veya sohbet taşımaz; bu yüzden herkese açık paylaşmak güvenlidir. Dosyalar `.casama-bot.json` uzantısını kullanır ve biçimin adı `casama.bot`, sürüm 1'dir.

## Şablonlar nereden gelir

- **Uygulamadan dışa aktarın.** Bir botun ayarlarında **Şablon olarak paylaş** dosyayı kaydeder veya bir paylaşım bağlantısı kopyalar. Botun anılarını dahil edip etmeyeceğinizi siz seçersiniz.
- **API'den dışa aktarın.** `GET /v1/bots/{id}/export`, görebildiğiniz herhangi bir botun şablonunu döndürür. Anıları dahil etmek için `?memories=true` ekleyin; bu yalnızca botu yönetenler için geçerli olur.
- **Elle yazın.** Düz JSON'dur; aşağıdaki tam örnek iyi bir başlangıçtır.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Tam bir örnek

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Alanlar

| Alan | Tür | Zorunlu | Kurallar |
| --- | --- | --- | --- |
| `format` | dize | evet | Her zaman `"casama.bot"` |
| `version` | tam sayı | evet | Her zaman `1` |
| `name` | dize | evet | 1 ile 80 karakter arası |
| `description` | dize | hayır | En fazla 300 karakter. Şablonlara göz atan kişiler için tek satırlık bir özet. |
| `persona_md` | dize | evet | Botun talimatları, Markdown olarak. En fazla 20.000 karakter (boş olabilir). |
| `autonomy` | dize | evet | `ask_always`, `ask_risky` veya `autonomous` |
| `avatar` | dize veya null | hayır | Yerleşik bir maskot, `mascot:<name>` ya da `null` |
| `skills` | dizi | hayır | En fazla 30. Bkz. [Beceriler](#skills). |
| `routines` | dizi | hayır | En fazla 20. Bkz. [Rutinler](#routines). |
| `connections` | dizi | hayır | En fazla 30. Bkz. [Bağlantılar](#connections). |
| `memories` | dizi | hayır | En fazla 200. Bkz. [Anılar](#memories). |

İsteğe bağlı listeler dışarıda bırakılabilir; eksik bir liste, hiç öğe olmadığı anlamına gelir.

### `autonomy`

Botun sormadan ne kadarını yapabileceği. Bkz. [Otonomi ve onaylar](/guide/autonomy).

| Değer | Anlamı |
| --- | --- |
| `ask_always` | Yan etkisi olan her eylemden önce sorar |
| `ask_risky` | Varsayılan. Yüksek riskli eylemlerden, ücretli veri sorgularından ve ödemelerden önce, ayrıca dış içerik okuduktan sonra veriyi dışarı gönderen orta riskli bir eylemden önce sorar |
| `autonomous` | Yalnızca kişisel bilgisayarlardaki yüksek riskli eylemlerden önce sorar |

### `avatar`

Yerleşik maskotlardan biri: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` veya `mascot:wow`. `mascot:` ile başlamayan her şey içe aktarılırken atılır; yüklenen resimler ise asla dışa aktarılmaz.

### Beceriler

Botun kendi becerileri, açık [Agent Skills](https://agentskills.io) yapısında. Bkz. [Beceriler](/guide/skills).

| Alan | Tür | Zorunlu | Kurallar |
| --- | --- | --- | --- |
| `name` | dize | evet | Küçük harfler, rakamlar, `-` ve `_`; bir harf veya rakamla başlar; en fazla 63 karakter |
| `description` | dize | evet | 1 ile 300 karakter arası. Bot bir beceri seçerken bunu okur, bu yüzden ne zaman kullanılacağını yazın. |
| `body_md` | dize | evet | Becerinin talimatları, en fazla 50.000 karakter |
| `files` | dizi | hayır | Becerinin kullandığı dosyalar, en fazla 60 |

Her dosya:

| Alan | Tür | Zorunlu | Kurallar |
| --- | --- | --- | --- |
| `path` | dize | evet | Harfler, rakamlar, `.`, `_`, `-` ve `/` içeren, `..` içermeyen göreli bir yol |
| `content_base64` | dize | evet | Dosyanın baytları, base64 ile kodlanmış. Çözüldükten sonra dosya başına en fazla 1 MB. |
| `executable` | boolean | hayır | Çalıştırılabilir bitini korur (varsayılan `false`) |

Bir becerinin dosyaları toplamda en fazla 5 MB olabilir. Bir becerideki betikler yalnızca botun kendi korumalı (sandbox) bilgisayarında çalışır, asla Casama sunucusunda çalışmaz.

### Rutinler

Tekrarlanan zamanlamalar. Bkz. [Rutinler](/guide/routines).

| Alan | Tür | Zorunlu | Kurallar |
| --- | --- | --- | --- |
| `name` | dize | evet | 1 ile 120 karakter arası |
| `instructions_md` | dize | evet | Her seferinde ne yapılacağı, 1 ile 20.000 karakter arası |
| `schedule_cron` | dize | evet | `0 9 * * 1` (pazartesileri 09:00) gibi standart 5 alanlı bir cron ifadesi |

Dosyada saat dilimi yoktur: rutinler, içe aktaran kişinin saat diliminde çalışır. Bitiş (`ends_at` veya `max_runs`) de aktarılmaz; bu yüzden içe aktarılan rutinler biri bir bitiş ayarlayana kadar tekrarlanır.

Dışa aktarma, duraklatılmış olanlar dahil cron zamanlamalı her rutini içerir; botun bilgilendirme ayarlarına ait olan bilgilendirmeler hariç. İçe aktarılan rutinler açık olarak başlar.

### Bağlantılar

Botun birlikte çalıştığı hizmetler; böylece içe aktaran kişi neyi bağlayacağını bilir. Yalnızca adlar: kimlik bilgileri, token'lar veya adresler asla aktarılmaz.

| Alan | Tür | Kurallar |
| --- | --- | --- |
| `kind` | dize | `mcp`, `openapi`, `composio` veya `a2a` gibi bağlantı türü. En fazla 40 karakter. |
| `name` | dize | Bağlantının dışa aktaran çalışma alanındaki adı. En fazla 120 karakter. |

### Anılar

Yalnızca dışa aktaran kişi bunları dahil etmeyi seçtiğinde bulunur.

| Alan | Tür | Kurallar |
| --- | --- | --- |
| `kind` | dize | `fact`, `episode`, `summary` veya `preference` |
| `content` | dize | 1 ile 8.000 karakter arası |

Dışa aktarma, önce sabitlenmiş ve en önemli olanlar olmak üzere en fazla 200 anı içerir.

## Bir şablonda asla bulunmayanlar

Casama bunları asla bir şablona yazmaz ve içe aktarma bunları okumaz:

- model anahtarları, gizli bilgiler, OAuth token'ları veya diğer herhangi bir kimlik bilgisi
- model seçimi (içe aktaran kişi bir anahtar ve model seçer)
- sohbetler ve sohbet geçmişi
- botun bilgisayarındaki dosyalar
- yüklenmiş avatar resimleri
- tüm çalışma alanının paylaştığı beceriler, kapatılmış beceriler ve tekrarlanan bir zamanlamada olmayan rutinler (webhook, tek seferlik ve diğer tetikleyiciler)

## Bir şablonu içe aktarın

Uygulamada **Botlar → Bot içe aktar**'ı açıp dosyayı seçin ya da bir paylaşım bağlantısı açın (`https://<your app>/import/<token>`). Casama talimatları, becerileri, rutinleri, bağlantıları ve anı sayısını önizler; siz de bir model anahtarı ve model seçer, rutinleri ve anıları getirip getirmeyeceğinize karar verirsiniz.

API'den, `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Alan | Zorunlu | Anlamı |
| --- | --- | --- |
| `org_id` | evet | Botun oluşturulacağı çalışma alanı |
| `template` | evet | Şablon dosyasının içeriği |
| `credential_id` | evet | O çalışma alanından bir model anahtarı |
| `model` | evet | Botun o anahtarla kullandığı model kimliği |

Casama Cloud'da ve faturalandırmanın ile Casama'nın kendi model kaynağının açık olduğu her sunucuda, yeni bot bunun yerine sunucunun bulut modelini ve kredilerini kullanır: `credential_id` ve `model` yine zorunludur ama yerlerine başkası konur. | `include_routines` | hayır | Rutinleri oluşturur (varsayılan `true`) | | `include_memories` | hayır | Anıları ekler (varsayılan `true`) |

`201 Created` yanıtı verir:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

İçe aktarmanın yaptıkları:

- **Önce denetler.** Dosya yukarıdaki şemayla eşleşmelidir (`validation_failed` neyin yanlış olduğunu listeler), her becerinin dosyaları sınırlara göre denetlenir ve her rutinin cron zamanlaması doğrulanır. Bir sorun, hiçbir şey oluşturulmadan içe aktarmayı durdurur (`skill_too_large`, `skill_bad_path` veya `invalid_cron`).
- **Yeni bir bot oluşturur**; sahibi sizsinizdir; şablonun adı, talimatları, otonomisi ve maskotuyla, seçtiğiniz anahtar ve modelle. Faturalandırma açıkken planınızın bot sınırına sayılır.
- **Becerileri ekler**; dosyaları ve çalıştırılabilir bitleriyle.
- **Rutinleri ekler** (`include_routines` ise); profilinizin saat diliminde ya da bir saat dilimi ayarlamadıysanız UTC'de.
- **Anıları ekler** (`include_memories` ise).
- **Hiçbir şeyi bağlamaz.** `connections_to_add`, kendiniz bağlamanız gereken hizmetleri listeler; bkz. [Bağlantılar](/guide/connections).

İçe aktarma her zaman yeni bir bot oluşturur; mevcut bir botu asla değiştirmez. Sık görülen hatalar: `forbidden` (o çalışma alanında bot oluşturamazsınız), `credential_not_found` (anahtar o çalışma alanında değil) ve planın bot sınırı.

## OpenClaw veya Hermes Agent'tan bir ajanı dönüştürün

`POST /v1/agent-imports`, bir OpenClaw veya Hermes Agent klasörünü okur ve incelemeniz için bir `casama.bot` şablonu döndürür. Henüz hiçbir şey oluşturulmaz. Klasörü bir ZIP olarak ya da dosya listesi olarak, en fazla 50 MB ve 3.000 dosya olacak şekilde gönderin:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Yanıt alanı | Anlamı |
| --- | --- |
| `id` | Artan dosyaları daha sonra kopyalamak için içe aktarma |
| `kind` | `openclaw` veya `hermes` |
| `template` | `POST /v1/bots/import` için hazır bir `casama.bot` şablonu |
| `sources` | Her beceri, rutin ve anının nereden geldiği; şablondakiyle aynı sırada |
| `leftovers` | Hiçbir şeyle eşlenmeyen dosyalar, boyutlarıyla |
| `skipped` | Hiç okunmayan dosyalar (anahtarlar, ayarlar, oturumlar, günlükler), nedeniyle birlikte |
| `notes` | Duraklatılmış işler veya 20.000 karakteri aşan bir kişilik gibi dışarıda bırakılan veya kırpılanlar |

`template` içinden istemediklerinizi çıkarın, ardından yukarıdaki gibi `POST /v1/bots/import` adresine gönderin. Artanları yeni botun bilgisayarında `~/imported/openclaw/` veya `~/imported/hermes/` klasörüne kopyalamak için `{"bot_id": "..."}` ile `POST /v1/agent-imports/{id}/files` çağrısını yapın (botu yönetenler için). Botun henüz bilgisayarı yokken `409` yanıtı verir. Yüklemeler bir gün saklanır. Her türün neye eşlendiği için [Bir ajanı içe aktarın](/guide/sharing#import-an-agent) sayfasına bakın.

## Grok Bot, Muse, Dots, Duet, Hark veya Instinct'ten yapıştırılan bir kurulumu dönüştürün

`GET /v1/bot-imports/paste/prompt?source=grok_bot`, `{prompt, version}` döndürür: eski bota kendi kurulumunu anlatması için gönderilecek istem. `source` değeri `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` veya `other` olur. Botun yanıtını `POST /v1/bot-imports/paste` adresine gönderin:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

Bir ajan içe aktarmasıyla aynı alanlarla yanıt verir; `kind` kaynağa ayarlanır, `leftovers` ve `skipped` dosyalar olmaz. Hiçbir şey saklanmaz ve `id` yalnızca bir yer tutucudur. 100.000 karaktere kadar metin, model çağrısı yapılmadan okunur. Anahtara benzeyen satırlar önce kaldırılır ve biçime uymayan metin şablonun `persona_md` alanı olur. İçe aktarılacak bir şey olmadığında `400 import_empty` yanıtı verir. Biçim için [Bir botun kurulumunu yapıştırın](/guide/sharing#paste-a-bot-s-setup) sayfasına bakın.

## Paylaşım bağlantıları

`POST /v1/bots/{id}/share` (botu yönetenler için) şablonun bir anlık görüntüsünü kaydeder ve bir bağlantı döndürür:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` 1 ile 365 arasındadır (varsayılan 30) ya da süresi dolmayan bir bağlantı için `null` olur. Aynı Casama sunucusunda, herhangi bir çalışma alanında oturum açmış herkes bağlantıyı açıp anlık görüntüyü önizleyebilir ve içe aktarabilir; `GET /v1/bot-shares/{token}` onu döndürür. Botu daha sonra düzenlediğinizde anlık görüntü değişmez: yenisi için tekrar paylaşın.

## Sınırlar

| Ne | Sınır |
| --- | --- |
| Ad | 80 karakter |
| Açıklama | 300 karakter |
| Talimatlar (`persona_md`) | 20.000 karakter |
| Beceriler | Şablon başına 30 |
| Beceri gövdesi | 50.000 karakter |
| Beceri başına dosya | 60 |
| Dosya boyutu | Her biri 1 MB, beceri başına 5 MB |
| Rutinler | Şablon başına 20 |
| Bağlantılar | Şablon başına 30 |
| Anılar | Şablon başına 200, her biri 8.000 karakter |
| Paylaşım bağlantısının süresi | 1 ile 365 gün ya da süresiz |

## İlgili

- [Botlar](/guide/bots)
- [Beceriler](/guide/skills)
- [Rutinler](/guide/routines)
- [Paylaşım](/guide/sharing)
- [Dosya olarak rutinler ve beceriler](/develop/workspace-files): bir çalışma alanının rutinleri ve becerileri Markdown dosyaları olarak
