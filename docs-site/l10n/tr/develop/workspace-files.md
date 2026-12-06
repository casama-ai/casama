# Dosya olarak rutinler ve beceriler

Bir çalışma alanındaki her rutin ve beceri bir Markdown dosyası olarak yaşayabilir. Onları bir klasöre dışa aktarın, herhangi bir düzenleyicide düzenleyin, değişiklikleri pull request'lerde inceleyin ve geri içe aktarın. Ya da bir GitHub deposu bağlayın ve iki tarafı Casama'nın eşitlemesine bırakın.

Dosyalar çalışma alanındaki her botu kapsadığı için dışa aktarma, içe aktarma ve git eşitleme çalışma alanı sahipleri ve yöneticileri içindir.

## Klasör düzeni

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

Bot klasörleri botun adıyla (küçük harfli, tireli) adlandırılır. `workspace/`, tüm çalışma alanının paylaştığı beceriler için ayrılmıştır.

### casama.json

Klasörleri botlara bağlayan dizin:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

İçe aktarmada bir klasör, `casama.json` içindeki `id` ile bir botla eşleşir. Orada bir eşleşme yoksa (ya da hiç `casama.json` yoksa), Casama klasör adını bot adlarıyla eşleştirir. Uygulamada bir botu yeniden adlandırmak, `casama.json` kimliğini koruduğu sürece bağlantıyı bozmaz.

### Rutin dosyaları

`<bot>/routines/<name>.md`: `---` satırları arasında ön bilgi (front matter), ardından talimatlar.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Alan | Zorunlu | Anlamı |
| --- | --- | --- |
| `id` | hayır | Rutinin kimliği. Casama onu dışa aktarmada yazar; yeni bir rutin için dışarıda bırakın. |
| `name` | evet | En fazla 120 karakter |
| `schedule` | `schedule` tetikleyicileri için | 5 alanlı bir cron ifadesi; diğer tetikleyiciler için `null` |
| `run_at` | `once` tetikleyicileri için | Tek seferlik bir rutinin ne zaman çalışacağı, örneğin `2027-01-15T09:00:00.000Z`. Bkz. [Tek seferlik rutinler](#one-time-routines). |
| `timezone` | hayır | `America/Chicago` gibi bir IANA saat dilimi. Varsayılan `UTC`. |
| `trigger` | hayır | `schedule` (varsayılan), `once`, `webhook`, `github`, `calendar_event`, `message` veya `device` |
| `calendar`, `message`, `device` | bu tetikleyiciler için | Tetikleyicinin ayarları. Bkz. [Olay tetikleyicileri](#event-triggers). |
| `enabled` | hayır | `true` (varsayılan) veya `false` |
| `notify` | hayır | Rutin çalıştığında size bildirilip bildirilmeyeceği: `true` (varsayılan) veya `false` |
| `ends_at` | hayır | Rutinin kendini ne zaman kapatacağı ya da hiç kapatmaması için `null`. `once` için geçerli değildir. |
| `max_runs` | hayır | Kendini kapatmadan önce kaç çalıştırma daha yapacağı (1 ile 10.000 arası) ya da sınırsız için `null`. `once` için geçerli değildir. |

Ön bilgiden sonraki gövde talimatlardır: zorunludur, en fazla 20.000 karakter.

#### Tek seferlik rutinler

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

Dışa aktarma, bekleyen çalıştırmayı `run_at` olarak, rutin çalıştıktan sonra ise `null` olarak yazar. İçe aktarmada bir `run_at` çalıştırmayı taşır; eksik bir `run_at` (ya da `null`) rutinin bekleyen çalıştırmasını korur; böylece talimatları düzenlemek onu iptal etmez. Tek seferlik bir rutini açmak, gelecekte bir `run_at` gerektirir. `trigger` değerini `schedule` ile `once` arasında değiştirmek, rutini uygulamada olduğu gibi tekrarlanan ve bir kez çalışan arasında değiştirir.

#### Olay tetikleyicileri

Takvim, mesaj ve cihaz rutinleri ayarlarını tetikleyicinin adını taşıyan bir anahtar altında tutar: `calendar_event` için `calendar`, `message` ve `device`. Dışa aktarma bunları tek satırlık JSON olarak yazar (bu aynı zamanda YAML'dır); alanlar API'nin [`calendar`, `message` ve `device` alanlarıyla](/develop/api) aynıdır:

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

Elle yazarken girintili bir eşleme de çalışır:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

İçe aktarma bunları API'nin yaptığı gibi denetler: bir mesaj rutininin en az bir filtreye, varma ve ayrılma tetikleyicilerinin bir `place` değerine, bildirim rutinlerinin bir `app` değerine, dosya rutinlerinin bir `folder` değerine ihtiyacı vardır; bir takvim rutininin `integration_id` değeri de bu çalışma alanında bağlı bir takvim olmalıdır (yani başka bir çalışma alanından gelen bir takvim rutininin kimliğinin önce değiştirilmesi gerekir). Git eşitleme cihaz rutinleri oluşturamaz, çünkü bunlar tek bir kişinin telefonunu veya bilgisayarını takip eder: bunları uygulamadan ya da CLI'den içe aktarın.

#### Bir rutin sona erdiğinde

`ends_at` ve `max_runs`, uygulamadaki **Ne zaman biteceği** ayarında ve `PATCH /v1/routines/{id}` içinde olduğu gibi çalışır:

- Dışa aktarma, `once` dışındaki her rutin için ikisini de yazar; bitiş yoksa `null` yazar.
- İçe aktarmada `null` bitişi kaldırır; eksik bir anahtar ise onu olduğu gibi bırakır (bitişler var olmadan önceki dosyalar bunları taşımaz).
- Değişen bir `max_runs` içe aktarmadan itibaren sayılır; yani `max_runs: 3` üç çalıştırma daha demektir. Değişmeyen bir değer saymaya devam eder.
- Bir rutin, `ends_at` zamanı geçtikten ya da `max_runs` kez çalıştıktan sonra açılamaz (`enabled: true`). Dosya `errors` içinde bildirilir ve dosya bitişi ileri almadıkça, çalıştırma sayısını artırmadıkça ya da bunları kaldırmadıkça rutin kapalı kalır. Duraklatılmış bir rutin geçmiş bir `ends_at` değerini koruyabilir; böylece sona ermiş rutinlerin dışa aktarımları olduğu gibi geri içe aktarılır.

::: warning Webhook ve GitHub tetikleyicileri
Bir dosya webhook veya GitHub rutini oluşturamaz ya da bir rutini bunlardan birine çeviremez, çünkü bunlar yalnızca uygulamanın gösterdiği bir gizli anahtar gerektirir. Bunları uygulamada ya da API ile oluşturun (bkz. [Webhook'lar](/develop/webhooks)); ardından dosyaları, diğer rutinler gibi adı, talimatları ve diğer alanları güncelleyebilir.
:::

::: tip Tetikleyiciyi değiştirme
Bir dosya, bir rutini `schedule` ile `once` arasında değiştirebilir. Takvim, mesaj, cihaz, webhook ve GitHub rutinleri tetikleyici türlerini korur (ayarları değişebilir); türü değiştirmek için yeni bir rutin oluşturun.
:::

### Beceri dosyaları

Tek bir botun becerisi için `<bot>/skills/<name>/SKILL.md`, çalışma alanındaki her botun sahip olduğu bir beceri için `workspace/skills/<name>/SKILL.md`. Normal bir [Agent Skills](https://agentskills.io) `SKILL.md` dosyasıdır; ek olarak Casama'nın `id` ve `enabled` alanlarını içerir:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Alan | Zorunlu | Anlamı |
| --- | --- | --- |
| `name` | evet | Küçük harfler, rakamlar, `-` ve `_`; en fazla 63 karakter. Klasörün adıyla eşleşmelidir. |
| `description` | evet | Becerinin ne zaman kullanılacağı. Casama ilk 300 karakteri tutar. |
| `id` | hayır | Dışa aktarmada yazılır |
| `enabled` | hayır | `true` (varsayılan) veya `false` |

Gövde, becerinin talimatlarıdır (en fazla 50.000 karakter). Becerinin klasöründeki diğer tüm dosyalar onunla birlikte gider; böylece bot onları bilgisayarında bulur. Bu yolla içe aktarılan dosyalar çalıştırılabilir olarak işaretlenmez; bu yüzden betikleri yorumlayıcılarıyla başlatın (`bash scripts/check.sh`, `python3 tool.py`). Bkz. [Beceriler](/guide/skills).

### Dışarıda kalanlar

Dışa aktarma, [eklentilerin](/develop/plugins) kurduğu becerileri (bunun yerine eklentiyi değiştirin) ve Casama'nın sizin için yönettiği bilgilendirme rutinlerini atlar. Arşivlenmiş botlar dışa aktarılmaz.

Rutin dosyaları, bir rutinin çalıştırma sayısını (`max_runs` için kaç kez çalıştığını), bir webhook'un gizli anahtarını veya bir GitHub rutininin olay listesini taşımaz; bunlar olduğu gibi kalır.

## Dışa aktarma

**Uygulamada:** Çalışma alanı ayarları → **Dosya olarak rutinler ve beceriler** → **Dosya olarak dışa aktar** bir ZIP kaydeder.

**CLI ile:**

```sh
casama files export ./casama-files --org acme
```

**API ile:** `POST /v1/orgs/{id}/files/export`, aynı dosyaları hem tek bir ZIP olarak hem de tek tek, base64 ile kodlanmış olarak döndürür:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## İçe aktarma

**Uygulamada:** Çalışma alanı ayarları → **Dosya olarak rutinler ve beceriler** → **Dosyaları içe aktar**'ı açın, bir ZIP seçin, önizlemeyi (yeni, değişen ve değişmeyen) inceleyin, ardından **Uygula**'ya basın.

**CLI ile:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

CLI, adları `.` ile başlayan dosya ve klasörleri (örneğin `.git`) atlar.

**API ile:** `POST /v1/orgs/{id}/files/import`, bir ZIP ya da bir dosya listesi alır:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Alan | Anlamı |
| --- | --- |
| `zip_base64` | Klasörün base64 ile kodlanmış bir ZIP'i. Tüm dosyaları, içinde `casama.json` bulunan tek bir üst klasörde duran bir ZIP de çalışır. |
| `files` | ZIP yerine: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | Hiçbir şeyi değiştirmeden neyin değişeceğini görmek için `true` |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### İçe aktarma nasıl karar verir

- **Eşleştirme.** Bir rutin `id` değeriyle, yoksa bot ve adla eşleşir. Bir beceri bot ve adla eşleşir.
- **Değişiklikler.** Değişen bir dosya rutinini veya becerisini günceller; yeni bir dosya yenisini oluşturur. Bir zamanlamayı veya saat dilimini değiştirmek bir sonraki çalıştırmayı taşır.
- **Hiçbir şey silinmez.** Bir dosyayı kaldırıp içe aktarmak rutini veya beceriyi yerinde bırakır. Onu uygulamada silin. (Git eşitleme farklıdır; aşağıya bakın.)
- **Hatalı dosyalar atlanır.** Her dosya denetlenir: ön bilgi, cron, saat dilimi, adlar, tetikleyici ayarları, bitişler (yukarıdaki gibi) ve bir becerinin klasörünün adıyla eşleşmesi. Sorunlar `errors` içinde listelenir ve diğer dosyalar yine uygulanır. Hata olduğunda CLI 1 koduyla çıkar.
- **Eklenti becerileri olduğu gibi kalır.** Bir eklentiden gelen bir beceriye ait dosya hata olarak bildirilir.

## Git eşitleme

Git eşitleme, bir çalışma alanının rutinlerini ve becerilerini iki yönlü olarak bir GitHub deposunda tutar. Uygulamada bir rutini düzenleyin, Casama değişikliği commit eder; depoya bir değişiklik push edin, Casama onu uygular.

### Kurulum

1. **Bir GitHub token'ı ekleyin.** Çalışma alanı gizli anahtarlarına, `api.github.com` sunucusu için izin verilmiş, depoya push edebilen ve pull request açabilen bir token içeren `GITHUB_TOKEN` adlı bir gizli anahtar ekleyin.
2. **Depoyu bağlayın.** Çalışma alanı ayarları → **Dosya olarak rutinler ve beceriler** → **Git eşitleme** içinde depoyu (`owner/name`), dalı (varsayılan `main`) ve isteğe bağlı olarak depo içindeki bir klasörü girin. Ya da API'yi kullanın:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Webhook'u ekleyin.** İlk kurulum, yalnızca bu seferlik gösterilen bir `webhook_url` ve bir `webhook_secret` döndürür. Deponun **Settings → Webhooks** sayfasında, bu payload URL'si ve gizli anahtarla, `application/json` içerik türüyle push olayları için bir webhook ekleyin. Bkz. [Git eşitleme webhook'u](/develop/webhooks#git-sync-webhook).

Webhook isteğe bağlıdır ancak depodaki değişikliklerin 10 dakika yerine bir dakika içinde gelmesini sağlar.

### Eşitleme nasıl çalışır

Her eşitleme, her dosyanın üç sürümünü karşılaştırır: son seferde eşitlenen, Casama'da şu an olan ve dalda şu an olan.

| Değiştiği yer | Sonuç |
| --- | --- |
| Yalnızca Casama | Casama değişikliği dala commit eder |
| Yalnızca depo | Casama dosyayı denetler ve uygular. Hatalı bir dosya bildirilir ve düzeltildiğinde yeniden denenir. |
| İkisi de | Casama kendi sürümünü korur ve onunla bir `casama/sync-...` dalında bir pull request açar. Onu birleştirmek iki tarafı uzlaştırır. |

- **Ne zaman.** Casama'daki değişiklikler yaklaşık bir dakika içinde eşitlenir. Casama ayrıca depoyu her 10 dakikada bir kontrol eder ve bir push webhook'u, bir sonraki dakikada kontrol etmesini sağlar. Uygulamadaki **Şimdi eşitle** (ya da `POST /v1/orgs/{id}/git-sync/run`) de aynısını yapar.
- **İçe aktarmayla aynı kurallar.** Git eşitleme, deponun dosyalarını yukarıdaki denetimlerle uygular; bu yüzden bir push da bir rutini bitişi geçmişken ya da çalıştırma hakkı bitmişken açamaz.
- **Silmeler.** İçe aktarmadan farklı olarak git eşitleme, dosyasını depodan kaldırdığınızda bir rutini veya beceriyi siler (yalnızca `id` taşıyan dosyalar).
- **Taşıma.** Depoyu, dalı veya klasörü değiştirmek, ilk kez eşitleniyormuş gibi baştan başlatır.

`GET /v1/orgs/{id}/git-sync` durumu gösterir: `last_synced_at`, `last_commit`, `last_error` (hatalı dosyalar ve diğer sorunlar) ve sizi bekleyen bir pull request olduğunda `open_pr_url`. `has_token`, `GITHUB_TOKEN` gizli anahtarının yerinde olup olmadığını söyler. `DELETE /v1/orgs/{id}/git-sync` eşitlemeyi durdurur ve depoyu olduğu gibi bırakır.

## Sınırlar

| Ne | Sınır |
| --- | --- |
| Rutin adı | 120 karakter |
| Rutin talimatları | 20.000 karakter |
| Beceri adı | 63 karakter |
| Beceri açıklaması | 300 karakter tutulur |
| Beceri gövdesi | 50.000 karakter tutulur |
| Bir API içe aktarmasının `files` listesindeki dosyalar | 5,000 |
| Kim | Çalışma alanı sahipleri ve yöneticileri |

## İlgili

- [Rutinler](/guide/routines)
- [Beceriler](/guide/skills)
- [Webhook'lar](/develop/webhooks)
- [Bot şablonu biçimi](/develop/bot-templates): paylaşılabilir bir dosya olarak tek bir bot
- [CLI](/develop/cli#routines-and-skills-as-files-files)
