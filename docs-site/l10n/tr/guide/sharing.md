# Şablonlar, paylaşma ve içe aktarma

Bir botu iki şekilde aktarabilirsiniz: herkesin kendi çalışma alanına aktarabileceği bir şablon olarak bir kopyasını paylaşabilir veya çalışma alanınızdaki kişilere botun kendisine erişim verebilirsiniz. Başka bir ajan uygulamasından da bot getirebilirsiniz.

| Şunu yapmak istiyorsanız | Şunu kullanın |
| --- | --- |
| Birine kendi botu olarak kurması için bir botun kopyasını vermek | [Şablon olarak paylaş](#share-a-bot-as-a-template) |
| Ekip arkadaşlarınızın botlarınızdan biriyle sohbet etmesine, onu düzenlemesine veya yönetmesine izin vermek | [Paylaşım](#share-a-bot-with-people) |
| OpenClaw veya Hermes Agent'tan bir ajanı taşımak | [Bir ajan içe aktar](#import-an-agent) |
| Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark veya Instinct'ten bir botu taşımak | [Bir botun kurulumunu yapıştır](#paste-a-bot-s-setup) |
| ChatGPT'nin veya Claude'un sizinle ilgili bildiklerini getirmek | [Hafıza kayıtlarını içe aktar](#import-memories-from-chatgpt-or-claude) |
| Bir botun yaptığı bir sayfayı, resmi, belgeyi veya dosyayı paylaşmak | [Botların yaptıklarını paylaş](#share-what-bots-make) |
| Bir sohbeti paylaşmak | [Bir sohbeti paylaş veya dışa aktar](#share-or-export-a-chat) |

## Bir botu şablon olarak paylaşın

Şablon, bir botun kurulumunun kopyasıdır: talimatları, becerileri, rutinleri ve kullandığı hizmetler. Asla anahtar, gizli bilgi veya oturum içermez.

1. Botun **Bot profili** → **Gelişmiş** → **Şablon olarak paylaş** bölümünü açın.
2. İsteğe bağlı: **Hafıza kayıtlarını dahil et**'i işaretleyin. Paylaştığınız kişilere güvenmiyorsanız kapalı bırakın; çünkü botun sizinle ve işinizle ilgili öğrendiklerini taşır.
3. Nasıl paylaşacağınızı seçin:
   - **Dosya olarak kaydet** bir `.casama-bot.json` dosyası kaydeder.
   - **Bağlantıyı kopyala** bir bağlantı oluşturur ve kopyalar. Bağlantılar 30 gün çalışır.

Botu görebilen herkes onu dosya olarak kaydedebilir. Bağlantı oluşturmak ve hafıza kayıtlarını dahil etmek botu yönetenlere aittir. Her paylaşım denetim kaydına yazılır.

Bir şablonun taşıdıkları:

| Dahil | Asla dahil değil |
| --- | --- |
| Ad, açıklama ve talimatlar | Model anahtarları ve model seçimi |
| Otonomi düzeyi | Gizli bilgiler ve parolalar |
| Yerleşik maskotu | Uygulamalardaki oturumlar (OAuth token'ları) |
| Botun kendi becerileri, dosyalarıyla | Çalışma alanı becerileri |
| Yinelenen rutinleri | Tek seferlik rutinler |
| Kullandığı uygulamalar ve hizmetler, yalnızca adlarıyla | |
| Hafıza kayıtları, yalnızca **Hafıza kayıtlarını dahil et**'i işaretlediyseniz | |

Şablonlar, topluluk şablon deposunun da kabul ettiği açık `casama.bot` biçimini kullanır. Dosya biçimi için bkz. [Bot şablonları](/develop/bot-templates).

## Bir botu içe aktarmak

1. Şablonu açın:
   - **Bir dosya:** **Ekle**'yi (**+** düğmesi) → **Bot içe aktar**'ı seçin, ardından dosyayı seçin.
   - **Bir bağlantı:** açın. Herhangi bir çalışma alanında, Casama'da oturum açmış herkes için çalışır.
2. **Neler geliyor** bölümünü gözden geçirin: talimatlar, beceriler, rutinler, **İçe aktardıktan sonra bağlanacak** uygulamalar ve kaç hafıza kaydı olduğu.
3. **Rutinlerini zamanla** ve **Hafıza kayıtlarını koru** seçeneklerini belirleyin.
4. Kendi sunucunuzda **Model** altında çalışma alanınızdan bir **Model anahtarı** ve bir **Model** seçin. Anahtarın varsayılan modeli doldurulur. Casama Cloud modeli sizin için seçer ve bu adımı atlar.
5. **Bot içe aktar**'ı seçin.

Yeni bot size aittir ve rutinleri sizin saat diliminizde çalışır. Casama uygulamalarda sizin adınıza oturum açamaz; bu yüzden şablon uygulama kullanıyorsa Entegrasyonlar'da hangilerini bağlamanız gerektiğini görürsünüz. İçe aktarma, çalışma alanınızın bot sınırına sayılır.

## Bir botu kişilerle paylaşın

Varsayılan olarak çalışma alanındaki herkes bir botla sohbet edebilir. Kimlerin görebileceğini tam olarak seçmek için onu gizli yapın veya değiştirebilmesi gereken kişileri ekleyin.

1. Botun **Bot profili** → **Paylaşım** bölümünü açın.
2. Botu siz ve listelediğiniz kişiler dışında herkesten gizlemek için **Gizli**'yi açın.
3. **Kişiler** altında çalışma alanı üyelerini ekleyin. Her biri **Sohbet edebilir** ile başlar.
4. Her kişinin erişimini değiştirin veya **×** ile kaldırın.
5. **Kaydet**'i seçin.

| Erişim | Neler yapabilirler |
| --- | --- |
| **Sohbet edebilir** | Botu görebilir ve onunla sohbet edebilir. |
| **Düzenleyebilir** | Ayrıca ayarlarını, hafızasını, bilgisini ve bir botun yöneticilerinin değiştirebildiği diğer şeyleri değiştirebilir. |
| **Yönetebilir** | Ayrıca kimin erişimi olduğunu değiştirebilir. |

Botu oluşturan kişi ve çalışma alanı yöneticileri paylaşımı her zaman değiştirebilir. Yalnızca çalışma alanı üyeleri listelenebilir ve her değişiklik denetim kaydına yazılır. Erişim API üzerinden bütün bir role de (örneğin yönetici veya üstü olan herkese) verilebilir; bu tür kayıtlar **… olan herkes** olarak görünür.

CLI'den `casama bot create --private`, yalnızca sizin görebileceğiniz bir bot oluşturur.

### Birisi için çalışan bir bot yalnızca onun şeylerini kullanır

Birkaç kişi tek bir botu kullandığında bot, işi kim başlattıysa onun adına hareket eder ve yalnızca o kişinin kullanabileceklerini kullanır:

- Birinin kendi bilgisayarındaki yerel araçlar (MCP sunucuları) yalnızca onun çalıştırmalarında sunulur.
- Bilgisayarı birinin kişisel bilgisayarı olan bir bot, onu başkalarının çalıştırmalarında kullanmaz.
- Kişisel parola yöneticileri ve ChatGPT planları da aynı şekilde çalışır.

Bilgi bota veya çalışma alanına aittir; bu yüzden botla sohbet edebilen herkes onu paylaşır.

## Bir ajan içe aktarın

OpenClaw veya Hermes Agent'tan bir ajanı getirin: karakteri, becerileri, zamanlamaları ve hafıza kayıtları. Bot oluşturulmadan önce her şeyi gözden geçirirsiniz; anahtarlar ve ayar dosyaları asla okunmaz.

1. **Ekle**'yi (**+** düğmesi) → **Bir ajan içe aktar**'ı seçin.
2. Masaüstü uygulamasında **Klasörünü seç**'i seçin. Her yerde **Klasörünün ZIP'ini yükle**'yi seçebilirsiniz (ana klasörün tamamının veya yalnızca çalışma alanı klasörünün ZIP'i, ikisi de çalışır).
3. Bulunanları gözden geçirin. **Ad**'ı düzenleyin, karakteri okuyun ve istemediğiniz beceri, rutin veya hafıza kaydının işaretini kaldırın. İçe aktarılmayan dosyalar nedenleriyle listelenir.
4. Kendi sunucunuzda bir **Model anahtarı** ve **Model** seçin. Ardından **Bir ajan içe aktar**'ı seçin.

Neyin neye dönüştüğü:

| Kaynak | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Karakter | `SOUL.md` ve `AGENTS.md`; adı `IDENTITY.md` verir | `SOUL.md`, ayrıca `AGENTS.md` veya `.hermes.md` |
| Bilgiler | `MEMORY.md` | `memories/MEMORY.md` |
| Tercihler | `USER.md` | `memories/USER.md` |
| Bölümler | `memory/` içindeki en yeni 60 günlük not | |
| Beceriler | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Rutinler | `cron/jobs.json` içindeki zamanlanmış işler | `cron/jobs.json` içindeki zamanlanmış işler |

Bu sırada:

- **Asla okunmaz:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, veritabanları, oturumlar, günlükler ve çalıştırma geçmişi.
- **Rutine dönüştürülmez, bir notla belirtilir:** duraklatılmış, tek seferlik, bitmiş ve okunamayan işler. İşler sizin saat diliminizde çalışır.
- **Düzeltilir:** geçersiz beceri adları yeniden adlandırılır; örneğin `Weekly Report`, `weekly-report` olur.
- **Diğer dosyalar** (`HEARTBEAT.md` veya notlar gibi) yeni botun bilgisayarında `~/imported/openclaw/` veya `~/imported/hermes/` konumuna kopyalanabilir. Bunun için **Diğer … dosyalarını kopyala**'yı işaretleyin.

İçe aktarma, şablonla aynı inceleme ve sınırlardan geçer; böylece Casama dışından bot oluşturmanın tek bir yolu olur.

## Bir botun kurulumunu yapıştırın

Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet veya Cowork, Hark Pro, Instinct ya da botu kendini tanımlayabilen başka herhangi bir uygulamadan bir botu getirin. Eski botunuz bir isteme kurulumuyla yanıt verir ve siz yanıtı Casama'ya yapıştırırsınız. Diğer uygulamanın sunucularından hiçbir şey okunmaz.

1. **Ekle**'yi (**+** düğmesi) → **Bir aracı içe aktar** → **Bir botun kurulumunu yapıştır**'ı seçin.
2. Botunuzun şu an nerede olduğunu seçin. İstemi **Kopyala** ile alın ve eski botunuza gönderin.
3. Yanıtının tamamını **2. Yanıtını yapıştırın** altına yapıştırın, ardından **İleri**'yi seçin.
4. Bulunanları gözden geçirin, istemediklerinizin işaretini kaldırın ve **Bir ajan içe aktar**'ı seçin.

İstem sabit bir biçim ister:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

Neyin neye dönüştüğü:

| Yanıtta | Casama'da |
| --- | --- |
| `NAME`, `ABOUT` | Botun adı ve açıklaması |
| `INSTRUCTIONS` | Talimatları |
| `ASK_FIRST` | Talimatlarında bir "Önce bana danış" listesi; "her şey" gibi bir kural her seferinde sormasını sağlar |
| `SCHEDULE` | Rutinler. Zamanlar `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` veya `every 30 minutes` olabilir ve sizin saat diliminizde çalışır |
| `EVENT` | Rutine dönüştürülmez. Bir not en yakın tetikleyiciyi belirtir: Toplantılar, Mesajlar, GitHub veya bir webhook |
| `SKILL` | Beceriler; adımlar becerinin talimatları olur |
| `APP` | İçe aktardıktan sonra bağlanacak uygulamalar olarak gösterilir |
| `MEMORY`, `PREFERENCE` | Hafıza kayıtları |

Bu sırada:

- **Anahtarlar kaldırılır.** Anahtar, token, parola veya kart numarasına benzeyen satırlar herhangi bir şey okunmadan önce atılır ve kaç tane olduğunu belirten bir not eklenir.
- **Markdown sorun değil.** Kalın etiketler, `## Schedules` gibi başlıklar, madde işaretli listeler ve kod blokları çalışır.
- **Her metin çalışır.** Yapıştırılan metin biçime uymazsa, örneğin bir ayarlar sayfasından kopyalanmışsa, tamamı bir notla birlikte botun talimatları olur.
- **Aktarılmayanlar:** diğer uygulamanın bilgisayarı, dosyaları ve oturumları. Botun uygulamalarında Entegrasyonlar'dan yeniden oturum açın.
- **ChatGPT Dots**'ta zamanlama yoktur ve hafıza kayıtlarını tek tek listeleyemezsiniz; bu yüzden Dots'tan içe aktarma çoğunlukla talimatlarından oluşur.
- **Hark Pro**'nun AEA, Birleşik Krallık veya İsviçre'de hafızası yoktur; bu yüzden oradan yapılan bir içe aktarmada hafıza kaydı bulunmaz.
- **Instinct** kısa mesajla çalışır; bu yüzden istemi kısadır ve biçimlendirme olmadan düz satırlar ister. Yanıtı birkaç mesaj hâlinde gelirse hepsini birlikte kutuya yapıştırın.

Şablonla aynı inceleme ve sınırlar geçerlidir.

## ChatGPT veya Claude'dan hafıza kayıtlarını içe aktarın

1. Botun **Hafıza** ekranını açın ve içe aktarma düğmesini seçin.
2. **Kopyala** ile istemi ChatGPT'ye veya Claude'a aktarın, ardından yanıtını **Yanıtı** altına yapıştırın ve **İleri**'yi seçin.
3. Yanlış olanların işaretini kaldırın, ardından **Kaydet**'i seçin.

Bkz. [Hafıza ve bilgi](/guide/memory).

## Botların yaptıklarını paylaşın

Bir botun yaptığı sayfalar, resimler, videolar, sesler, belgeler ve dosyalar [Kitaplık](/guide/library) içinde saklanır ve her biri tek başına paylaşılabilir.

1. Öğeyi Kitaplık'ta açın.
2. **Kimler görebilir** altında **Yalnızca ben**, **Çalışma alanı** veya **Bağlantıya sahip herkes**'i seçin.

**Bağlantıya sahip olan herkes**, herkesin oturum açmadan açabileceği herkese açık bir bağlantı verir. Yeniden herkese açık yapmak yeni bir bağlantı verir ve eski bağlantı çalışmayı bırakır. Bir çalışma alanı günde en fazla 20 yeni herkese açık bağlantı oluşturabilir ve herkese açık her öğede ziyaretçilerin onu bildirebileceği bir bağlantı bulunur. Ayrıntılar için bkz. [Kitaplık](/guide/library).

Bir siteyi kendi adresinde veya kendi alan adınızda web'e koymak için bkz. [Siteler ve alan adları](/guide/sites-and-domains).

## Bir sohbeti paylaşın veya dışa aktarın

[HTTP API](/develop/api) üzerinden şunları yapabilirsiniz:

- **Bir sohbeti** Markdown veya JSON olarak **dışa aktarmak** (`GET /v1/conversations/{id}/export`). Dışa aktarma yalnızca sizin görebildiklerinizi içerir.
- Bir sohbete **salt okunur bir bağlantı paylaşmak** (`public: true` ile `POST /v1/conversations/{id}/share`). Bağlantı sohbeti başlatan kişinin gördüğü gibi gösterir; ekler yalnızca adlarıyla listelenir. Yeniden paylaşmak yeni bir bağlantı verir; `public: false` paylaşımı kapatır. Bir sohbeti yalnızca onu başlatan kişi veya botun yöneticileri paylaşabilir ve bir cihazdan gelen kişisel verileri içeren bir sohbet herkese açık yapılamaz.

Uygulamada henüz bunlar için düğme yok.

## Sınırlar

- Bir şablon en fazla 30 beceri, 20 rutin, 200 hafıza kaydı ve 20.000 karakterlik talimat içerir. Bu sınırları aşan ajan içe aktarmaları bir notla kırpılır.
- Ajan yüklemeleri en fazla 50 MB ve 3.000 dosya olabilir.
- Şablon paylaşım bağlantıları uygulamadan iptal edilemez; 30 gün sonra süreleri dolar.
- Uygulama bir botu yalnızca tek tek üyelerle paylaşır. Rol genelinde erişim için API gerekir (`PUT /v1/bots/{id}/access`).
- Daha yeni OpenClaw sürümleri zamanlanmış işleri okunmayan bir veritabanında tutar; bu yüzden o işler aktarılmaz.
- Diğer dosyalar bir ajan içe aktarıldıktan sonra bir gün saklanır. Yeni botun henüz bilgisayarı yoksa kopyalanamazlar; ona bir bilgisayar verin ve yeniden içe aktarın.

## İlgili

- [Paketler](/guide/packs): birkaç botu becerileri ve rutinleriyle tek bir bağlantıda paylaşın
- [Bot şablonları](/develop/bot-templates)
- [Botlar ve modeller](/guide/bots)
- [Hafıza ve bilgi](/guide/memory)
- [Çalışma alanları ve ekipler](/guide/workspaces)
