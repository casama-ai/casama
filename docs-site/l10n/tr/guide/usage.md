# Kullanım, bütçeler ve planlar

Casama her botun modellere, bulut bilgisayarlarına ve diğer ölçülen hizmetlere ne harcadığını izler. Paranın nereye gittiğini görmek, bir botun harcayabileceğini sınırlamak ve Casama Cloud planlarını ve kredilerini anlamak için bu sayfayı kullanın. Kendi sunucunuzda barındırıyorsanız Cloud planları veya ödeme ekranları yoktur: sağlayıcılarınıza doğrudan ödeme yapar ve kendi sınırlarınızı belirlersiniz.

## Kullanımı ve maliyeti görün

1. **Ayarlar**'ı açın. **Kullanım** satırı bu ayın model harcamasını gösterir.
2. **Kullanım**'a dokunun.
3. Bir dönem seçin: **Bugün**, **Bu hafta**, **Bu ay** veya **Bu yıl**.

Rakamlar **Kullanım**'ı her açtığınızda getirilir. Açıkken yeniden getirmek için üstteki yenile düğmesine dokunun veya aşağı çekin.

Casama Cloud'da en üstte bir kredi göstergesi bulunur (bkz. [Krediler](#credits)). Ekran şunları gösterir:

| Bölüm | Ne gösterir |
| --- | --- |
| **Harcama**, **Çalıştırmalar** | Dönemin toplamları, dolar cinsinden |
| **Günlere göre harcama** | Günlük harcama (**Bu yıl**'ı seçtiğinizde aylık) |
| **Bota göre** | Bot başına harcama. **Bir bota bağlı değil**, bot olmadan yapılan kullanımı kapsar. |
| **Modele göre** | Model başına harcama. **Bilgisayarlar ve diğer**, model dışı kullanımı kapsar. |
| **Kaynağa göre** | İşin nereden geldiğine göre harcama ve çalıştırmalar: **Sohbetler**, **Sohbet uygulamaları**, **Rutinler**, **API ve diğer ajanlar** veya **Diğer** (bir çalıştırmaya bağlı olmayan kullanım) |
| **Kişiye göre** | Yalnızca çalışma alanı yöneticileri: işi kimin başlattığına göre harcama ve çalıştırmalar. **Otomatik**, kimsenin doğrudan başlatmadığı işlerdir. |
| **Ölçülen her şey** | **Yapay zeka modelleri** (girdi ve çıktı birlikte), **Bulut bilgisayar süresi**, **Canlı görünüm** ve **Sesli okuma** gibi ölçülen her tür |

### Kullanımı filtreleyin

Dönemin altındaki çipler ekrandaki her rakamı daraltır:

- **Tüm botlar**: tek bir bot (çalışma alanında birden fazla bot varsa gösterilir).
- **Tüm modeller**: tek bir model (birden fazla model kullanıldıysa gösterilir).
- **Tüm kaynaklar**: sohbetler, sohbet uygulamaları, rutinler veya API.
- **Herkes**: **Yalnızca ben** veya yöneticiler için iş başlatan herhangi bir üye.

Filtrelemek için **Bota göre**, **Modele göre**, **Kaynağa göre** veya **Kişiye göre** altındaki bir satıra da dokunabilirsiniz. Filtreler birleşir; örneğin bir botun tek bir modeldeki rutinleri. Her şeyi yeniden görmek için **Temizle**'ye dokunun. Dışa aktarmalar ve **Bunu bir bota sor**, filtrelenmiş rakamları kullanır ve neyin filtrelendiğini söyler.

Bir kopya saklamak için **CSV olarak dışa aktar**'a dokunun. Token sayıları ve **JSON olarak dışa aktar** **Gelişmiş** altındadır.

::: tip
Maliyetler token sayılarından ve yayımlanmış fiyatlardan yapılan tahminlerdir. Son söz model sağlayıcınızın faturasınındır.
:::

CLI'den:

```sh
casama usage --period day    # or month (the default)
```

Toplamı ve her botun maliyetini ve token'larını yazdırır. Makine tarafından okunabilir çıktı için komuttan önce `--json` koyun: `casama --json usage`.

## Her yanıtın maliyetini görün

Sohbet ederken her yanıtın maliyetini görmek için **Ayarlar > Yanıtlarda kullanımı göster**'i açın. Varsayılan olarak kapalıdır ve her cihazda ayrı kaydedilir.

Açıkken her yanıtın son mesajının altında küçük bir satır bulunur; örneğin `$0.0420 · 18.2K tokens · 32s`. Bot çalışırken satır artarak sayar. Botun o yanıt için başlattığı yardımcı çalıştırmaları da içerir. Şunları görmek için satıra dokunun:

- kredilerinizden ne düştüğü, kendi anahtarlarınızın veya ChatGPT planınızın ne harcadığı;
- token'lar, yanıtın ne kadar sürdüğü ve botun kaç adım attığı;
- her model için model girdisi ve çıktısı, bulut bilgisayar süresi ve web aramaları gibi ölçülen her kalem.

O paneldeki **Çalıştırmayı aç**, yanıtın tam zaman çizelgesini gösterir. Sohbeti görebilen herkes maliyetlerini görebilir. Aynı rakamlar `GET /v1/runs/{id}/usage` adresinden gelir.

## Kullanımınızı bir bota sorun

1. **Kullanım** ekranında **Bunu bir bota sor**'a dokunun.
2. **Buna hangi bot baksın?** altında bir bot seçin.

Casama o botla yeni bir sohbet başlatır ve dönemin bir özetini gönderir. Bot canlı rakamları kendisi de kontrol edebilir: her botun, çalışma alanının bir gün, hafta, ay veya yıl için harcamasını bot, model, gün ve ölçülen türe göre bildiren salt okunur bir kullanım aracı vardır. Herhangi bir bota istediğiniz zaman "bu hafta ne harcadık?" diye sorabilirsiniz.

## Bot bütçeleri

Her botun iki harcama sınırı vardır:

| Sınır | Varsayılan | Ulaşıldığında ne olur |
| --- | --- | --- |
| Çalıştırma başına | $1 | Çalıştırma "Bu çalıştırma bütçesine ulaştı" mesajıyla durur |
| Gün başına | $10 | Botun çalıştırmaları durur ve yenileri ertesi güne kadar (UTC gece yarısı) reddedilir |

Bunları CLI ile bir bot oluştururken ayarlayın:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Ya da [API](/develop/api) üzerinden bir bot oluştururken `budget` (`per_run_usd`, `daily_usd`) verin.

Diğer botları yöneten bir bot, oluşturduğu veya düzenlediği botlar için bütçe belirleyebilir, ancak asla kendi bütçesinden yüksek değil. Bir bot bir alt ajana iş devrettiğinde alt ajan, üst çalıştırmanın kalan bütçesinin %20'sini (en az bir sent) alır.

### Her çalıştırmadaki diğer sınırlar

| Sınır | Değer |
| --- | --- |
| Çalıştırma başına adım | Plana göre: Ücretsiz 40, Plus 60, Pro 100, Max 150; kendi sunucunuzda 100 ([bilgilendirmeler](/guide/routines#check-ins) için 8) |
| Çalıştırma başına süre | 30 dakika |
| Tekrarlanan eylemler | Bkz. [döngü koruması](/guide/autonomy#the-loop-guard) |

Bir sohbet çalıştırmasının adımları veya süresi bittiğinde bot neler yaptığını ve neyin kaldığını söyler ve yanıtının altında **Devam et** görünür. Görevi oradan sürdüren yeni bir çalıştırma başlatmak için ona dokunun.

Projelerin kendi bütçesi ve son tarihi vardır. Bkz. [Projeler](/guide/projects). Tüm zaman aşımları, çağrı korumaları ve çalışma alanı sınırları için tek bir yerde bkz. [Sınırlar](/guide/limits).

## Çalışma alanı kotaları

Kendi sunucunuzda sunucu sahibi her çalışma alanını yönetim konsolunda sınırlayabilir:

1. **Ayarlar → Yönetim konsolu → Çalışma alanları** bölümünü açın.
2. Çalışma alanını bulun ve **Kotaları düzenle**'ye dokunun.
3. **Max bot sayısı** ve **Aylık harcama sınırı (USD)** ayarlayın. Sınır olmaması için bir alanı boş bırakın.
4. **Kaydet**'e dokunun.

Aylık sınır, çalışma alanının takvim ayının başından (UTC) itibaren yaptığı harcamayı sayar. Bkz. [Çalışma alanları ve ekipler](/guide/workspaces#the-admin-console).

## Bir çalıştırma sınıra ulaştığında

Sınırlar bir çalıştırma başladığında ve her model adımından önce kontrol edilir. Birine ulaşan bir çalıştırma açık bir mesaj ve sabit bir kodla başarısız olarak biter (canlı aramalar için bkz. [Canlı arama bir sınır yüzünden bittiğinde](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Kod | Anlamı |
| --- | --- |
| `budget_exceeded` | Çalıştırma, çalıştırma başına bütçesine ulaştı |
| `daily_budget_exceeded` | Bot günlük bütçesine ulaştı |
| `quota_exceeded` | Çalışma alanı aylık harcama sınırına ulaştı |
| `out_of_credits` | Bir Casama Cloud çalışma alanının kredisi kalmadı |
| `cloud_daily_cap` | Bir Casama Cloud çalışma alanı planının [günlük sınırına](#daily-limit) ulaştı. UTC gece yarısı sıfırlanır. |
| `computer_hours_exceeded` | Bir Casama Cloud çalışma alanı ayın bilgisayar saatlerini kullandı; bu yüzden bilgisayarı başlayamaz. Sohbet kredilerle çalışmaya devam eder. |
| `plan_limit` | Bir Casama Cloud çalışma alanı, kaç bilgisayarın çalışabileceği gibi bir plan sınırını aştı |
| `max_steps_exceeded` | Çalıştırma tüm adımlarını kullandı |
| `wall_time_exceeded` | Çalıştırmanın süresi bitti |
| `stuck_looping` | Bot aynı şekilde başarısız olmaya devam etti ve durdu. **Devam et** durduğu yerden sürdürür |
| `no_model_configured` | Botun modeli yok. **Bot profili**'nde bir model anahtarı ekleyin ve bir model seçin. |
| `own_provider_required` | Casama'nın modelleri şu anda planınızda kullanılamıyor. **Ayarlar → Modeller** bölümünde kendi model anahtarınızı ekleyin veya planınızı yükseltin. |
| `own_provider_limit` | Kendi model anahtarınız sağlayıcısındaki istek sınırına veya harcama sınırına ulaştı. O sağlayıcıdaki hesabınızı kontrol edin veya anahtarda **Sağlayıcım başarısız olursa Casama'nın modellerini kullan**'ı açın. |

## Casama Cloud planları ve krediler

Casama Cloud'da her çalışma alanının bir planı vardır. Görmek için **Ayarlar → Faturalandırma** bölümünü açın.

- **Planınız**; planı, nasıl faturalandığını (**Web'den faturalanır**, **App Store üzerinden faturalanır** veya **Google Play üzerinden faturalanır**), ne zaman yenilendiğini veya bittiğini, **Krediler** bakiyenizi ve kredi göstergesini gösterir.
- **Planlar** her planın neleri içerdiğini listeler: bot sayısı, aylık bilgisayar saatleri, aylık krediler ve bot e-posta adresleri.
- **Krediler** (yalnızca ücretli planlar) satın alabileceğiniz kredi paketlerini listeler.
- **Ek kişiler** (Pro ve Max, web abonelikleri) planın kendi kişilerinin üzerine kaç kişi için ödeme yapacağınızı ayarlar.
- Kullanım satırı botların bu ay neleri kullandığını ve maliyetini gösterir. Her ücret, geldiği sunucuyla birlikte **Gelişmiş** altındadır.

Planları sahipler ve yöneticiler değiştirebilir ve kredi satın alabilir. Üyeler planı ve kullanımı görür.

### Planlar

| Plan | Fiyat | Aylık krediler | Botlar | Bilgisayarlar (aynı anda çalışan) | Aylık bilgisayar saatleri | Kişiler | Kitaplık depolama alanı |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Ücretsiz** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | Ayda $15 veya yılda $150 | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | Ayda $49 veya yılda $490 | $15 | Sınırsız | 5 (2) | 100 | 3 | 50 GB |
| **Max** | Ayda $99 veya yılda $899 | $30 | Sınırsız | 10 (2) | 300 | 10 | 200 GB |

Her plan botlara [kendi e-posta adreslerini](/guide/bot-email) de verir:

| Plan | Adresler | Günlük posta | Yeni kişilere günlük posta | Adres başına posta kutusu |
| --- | --- | --- | --- | --- |
| **Ücretsiz** | 1 | 20 | yok (size ve izin verdiğiniz kişilere yanıtlar) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro ve Max haftalık olarak da ödenebilir ($7.99, $19.99 ve $39.99). Haftalık bir plan aylık planla aynı sınırlara sahiptir ve ödenen her hafta kredilerinin dörtte birini alır; ücretsiz denemesi yoktur ve ek kişi satılmaz.

Her plan ayrıca botlarının Casama'nın kendi model anahtarında bir günde harcayabileceklerini sınırlar (Ücretsiz planda $0,25, Plus'ta $5, Pro'da $10 ve Max'te $25). Daha büyük planlar daha büyük bilgisayarlar da alır: Ücretsiz ve Plus'ta 1 vCPU ve 1 GB bellek, Pro'da 2, Max'te 4. Planlar değişebilir; bu yüzden **Faturalandırma** her zaman güncel olanları gösterir.

Kitaplık depolama alanı, botların [Kitaplık](/guide/library) içinde sakladıklarını sayar. [Casama Link](/guide/casama-link) ile Ücretsiz ve Plus kendi barındırdığınız bir sunucuyu, Pro üç, Max ise on sunucuyu bağlar; evden uzaktayken canlı görünüm Plus ve üzeri planlarda vardır.

**Aynı anda çalışan:** başka bir bilgisayarı başlatmak, 2 dakikadır kimsenin kullanmadığı birini uyutur. Hepsi kullanımdaysa biri boşalana kadar başlatma reddedilir.

**Pro denemesi:** Hiç aboneliğiniz olmadıysa Pro, kişi başına bir kez, 7 gün ücretsizdir. Deneme süresince çalışma alanı $2 kredi ve 10 bilgisayar saati alır; ilk ödeme o ayın kredisini $15'a tamamlar.

**Kişi başına bir kez**, e-posta gelen kutusu başına bir kez demektir: aynı gelen kutusundaki hesaplar (`you+work@gmail.com` gibi veya noktalı Gmail adresleri) Ücretsiz planın aylık $1'ını, denemeyi ve davet ödüllerini paylaşır; bir hesabı silip yeniden kaydolmak bunları baştan başlatmaz. Ücretsiz planın kredileri, gelen kutusunun ilk hesabının ilk ücretsiz çalışma alanına gider.

Kişi, çalışma alanının bir üyesidir. Ücretsiz ve Plus'ta bir kişi, yani sahip bulunur; bu yüzden birini davet etmek için Pro veya Max gerekir. Web'de Pro ve Max, kişi başına ayda $12 (yılda $120) karşılığında daha fazla kişi ekleyebilir. Bir kişi Casama Cloud'da en fazla beş çalışma alanına sahip olabilir.

### Krediler

Krediler dolardır: 1 kredi = $1. **Kullanım**'ın en üstündeki ve **Faturalandırma** plan kartındaki kredi göstergesi bakiyenizi (örneğin **Krediler: $7.80**), bu ayın kredilerinden ne kadarını kullandığınızı gösteren bir çubuğu ve olağan maliyetinizle bunun kabaca kaç çalıştırma daha ettiğini gösterir. Çubuk %80'de turuncuya, hiçbir şey kalmayınca kırmızıya döner.

**Ayarlar → Faturalandırma** içindeki **Kredi geçmişi**, bakiyenin nereden geldiğini gösterir: aylık krediler, bir kredi paketi, bir davet ödülü veya hoş geldin bonusu, bir iade ya da süresi dolan krediler gibi kullanım dışında eklenen veya düşülen son krediler. Her sohbetin maliyeti burada değil, **Kullanım**'dadır.

Krediler, Casama Cloud'un sizin için çalıştırdığı her şeyi öder: Casama'nın anahtarındaki yapay zeka modelleri, bulut bilgisayar süresi, canlı görünüm, canlı aramalar, resimler ve video, sesli okuma ve dikte ile Casama'nın kendi bağlayıcı hesabı üzerinden bağlanan uygulamalar. Kullanım bakiyeden her dakika düşülür. Kısa bir çalıştırma bile bunların bazılarını kullanabileceği için Casama Cloud'daki her çalıştırma kredi gerektirir.

Krediler bir kişiye değil, çalışma alanına aittir. Çoğu sonsuza kadar geçerli değildir:

| Krediler | Geçerlilik süresi |
| --- | --- |
| Bir ayın dahil edilen kredileri | Sonraki ayın sonu |
| Web'den veya masaüstü uygulamasından satın alınan kredi paketleri ve ödüller | 12 ay |
| App Store'dan veya Google Play'den satın alınan kredi paketleri | Süreleri hiç dolmaz |

Süresi en erken dolan krediler önce harcanır. Ücretsiz planın aylık kredilerini yalnızca en eski Ücretsiz çalışma alanınız alır.

Casama veya bir model sağlayıcısı yüzünden başarısız olan bir çalıştırma model kredisine mal olmaz: model kullanımı silinir ya da önceden düşüldüyse iade edilir. Bilgisayar çalıştığı için bilgisayar süresi yine ücretlendirilir. Bir sınırda duran, döngüye giren veya sizin durdurduğunuz çalıştırmalar her zamanki gibi ücretlendirilir.

Bir çalışma alanının bakiyesi son kullanımdan sonra $1'ın altına düştüğünde sahipleri haftada en fazla bir kez bildirim alır.

### Günlük sınır

Her planın ayrıca Casama Cloud'un sizin için bir günde harcadıklarına bir günlük sınırı vardır: Casama'nın anahtarındaki modeller, canlı aramalar, resimler, sesli okuma ve uygulamalar. Bilgisayar süresi burada sayılmaz; onun kendi aylık saatleri vardır.

| Plan | Günlük sınır |
| --- | --- |
| Ücretsiz | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

Sınır, kredi kalsa bile çalıştırmaları kendiliğinden durdurur. Kredi göstergesinin altında **Bugünün sınırı**, bugün harcananı sınıra göre (örneğin **$0.25 içinden $0.10**) ve ne zaman sıfırlanacağını gösterir. Sınıra ulaşıldığında kırmızıya döner. Gün UTC gece yarısı sıfırlanır. Aşmak için planınızı yükseltin.

### Ödeme ekranları

Bir çalışma alanının planının içerdiği bir şey bittiğinde ödeme ekranı, o an ne yapıyorsanız onun üstünde, nedeniyle (örneğin "Planınız 3 bota izin veriyor. Daha fazlasını eklemek için yükseltin.") ve ücretli planlar yan yana olacak şekilde açılır. Bulunduğunuz yere, örneğin yarısı doldurulmuş bir **Yeni bot** paneline dönmek için kapatın. Üyelerden bir sahibin veya yöneticinin planı yükseltmesini sağlamaları istenir. Bu şu durumlarda olur:

- Kredi bakiyesi sıfır veya altında. Kredi ekleyene veya plan değiştirene kadar yeni çalıştırmalar reddedilir.
- Çalışma alanı ayın bilgisayar saatlerini kullandı ve bir botun bilgisayarına ihtiyacı var. Yalnızca bilgisayar durur; sohbet kredilerle çalışmaya devam eder. **Kullanım**, saatleri kredilerin altında gösterir.
- Başka bir bot veya bilgisayar oluşturmak ya da başka bir üye eklemek planın sınırını aşacak.
- Bir botun işi, Casama'nın modellerindeki günlük sınır gibi başka bir plan sınırına ulaşıyor.

Kredisi biten ücretli bir çalışma alanı bunun yerine, altında **Planları gör** bulunan bir kredi paketleri paneli alır.

Ücretsiz planda **Faturalandırma** ayrıca ödeme ekranını açan bir **Pro'ya yükselt** şeridi gösterir.

### Nereden satın alabilirsiniz

| Uygulamayı kullandığınız yer | Abonelikler | Kredi paketleri |
| --- | --- | --- |
| iPhone, iPad ve Mac App Store uygulaması | Uygulama içi satın alma. ABD'de ayrıca bir web ödeme bağlantısı. | Uygulama içi satın alma |
| Android | Google Play | Google Play |
| Web, Windows, Linux ve web'den indirilen Mac uygulaması | Web ödemesi | Web ödemesi |

Kredi paketleri, ücretli plandaki çalışma alanları için $10 ve $25 kredi olarak gelir. Web'de nominal değerleri kadar tutar. App Store ve Google Play'de mağazalar bir pay aldığı için biraz daha pahalıdır.

Bir aboneliği yönetmek veya iptal etmek için **Aboneliği yönet**'e dokunun. Casama, App Store ve Google Play yenilemelerini bir dönemin süresi dolmadan önce otomatik olarak yeniden kontrol eder; bu yüzden bir yenilemeden veya plan değişikliğinden sonra normalde geri yüklemeniz gerekmez; bir telefona yeniden yüklediyseniz **Satın alımları geri yükle** elle kullanabileceğiniz bir yedek olarak durur. Bir mağaza aboneliğini iptal etmek, ödenen dönemin sonuna kadar erişimi korur; iade ise erişimi sonlandırır.

**Test satın almaları** (TestFlight veya Play lisans test kullanıcıları gibi) planın özelliklerini test sınırlarıyla açar (ayda $3 kredi, günde $1, 1 bilgisayar, 5 bilgisayar saati) ve gerçek ücretsiz denemenizi tüketmez.

### Plan değiştirme ve indirim kodları

Zaten web'den ödüyorsanız ve Casama'da plan değiştirirseniz kartınızdan ücret alınmadan önce bir onay paneli açılır. Panel şimdi alınacak ücreti (vergi dahil), mevcut döneminizin kullanılmayan kısmı için düşülen tutarı, yenileme fiyatını ve bir sonraki fatura tarihini gösterir ve ayarlıysa uygulama kilidinizi ister. **Onayla ve öde**'ye dokunana kadar hiçbir ücret alınmaz.

- **Yeni aboneler** indirim kodunu doğrudan web ödeme sayfasına girebilir.
- **Mevcut web aboneleri**, onaylamadan önce indirimli toplamı ve yenileme koşullarını önizlemek için plan değişikliği onay panelinde **Kodunuz mu var?**'a dokunabilir.
- **Kod alanının göründüğü yerler:** yalnızca web uygulaması, doğrudan indirilen masaüstü sürümleri ve Play dışı Android sürümleri. App Store ve Google Play uygulamaları asla indirim veya hediye kodu alanı göstermez; mağaza aboneleri planlarını değiştirir ve mağaza teklif kodlarını kendi mağazalarında kullanır.

### Arkadaşlarınızı davet edin

Casama Cloud'da herkesin **Ayarlar → Arkadaşlarını davet et** altında kişisel bir davet kodu ve bağlantısı vardır. Bir arkadaşınız kodunuzla kaydolup ilk sohbetini bitirdiğinde ikiniz de kredi olarak $2 ücretsiz kullanım alırsınız. En fazla 20 arkadaş için ödül kazanabilirsiniz. Ödül aynı ekranda **Kazanılan ücretsiz kullanım** altında ve **Ayarlar → Faturalandırma** içindeki **Kredi geçmişi**'nde bir satır olarak görünür. Yeni bir ödülü görmek için üstteki yenile düğmesine dokunun (veya aşağı çekin).

Bağlantınız olmadan kaydolan bir arkadaşınız, kaydolduktan sonraki bir hafta içinde kodunuzu **Arkadaşınızın kodu mu var?** altına yine girebilir. Kendi sunucunuzda davetler gösterilmez.

### Casama'dan ücretsiz planlar

Casama bazen bir çalışma alanına belirli sayıda ay için ücretli bir planı ücretsiz verir: e-postayla veya bir hediye koduyla (`G-XXXXX-XXXXX` ya da bir casama.ai/g/ bağlantısı). Bu durumda **Ayarlar → Faturalandırma** **Casama'dan ücretsiz** ve bitiş tarihini gösterir. Plan, sınırları ve aylık kredileriyle ücretli bir plan gibi çalışır; yönetilecek veya iptal edilecek bir şey yoktur. Ücretsiz plan, sahip olduğunuz bir çalışma alanına verilir: e-postayla verilirse en eskisine, kodla verilirse seçtiğinize.

- **Bir kodu kullanmak** için web uygulamasında veya casama.ai'dan indirilen masaüstü uygulamasında **Ayarlar → Faturalandırma → Hediye kodunuz mu var?** bölümüne gidin ya da bağlantıyı açın. App Store ve Google Play uygulamaları kod kabul etmez, ancak kod kullanıldıktan sonra plan orada da görünür. Bir kişi ömrü boyunca yalnızca bir hediye kodu kullanabilir.
- **Son haftada** bildirim ve e-postayla bir hatırlatma alırsınız; faturalandırma ekranında, plan bitmeden ödemeye başlamak için **Pro'yu koru** (veya planın adı) bulunur. O haftadan önce aynı plan satın alınamaz; başka bir plan alınabilir.
- **Bittiğinde** çalışma alanı Ücretsiz plana döner. Önceden verilen krediler kalır. Ücretsiz bir plan sürerken herhangi bir plan satın almak onun yerini alır.

## Kendi sunucunuzda: Cloud planları yok

<ReelStrip :ids="['g6', 'g6b']" />

Kendi sunucunuzda faturalandırma, siz açmadıkça kapalıdır. **Ayarlar → Faturalandırma** gizlidir ve Cloud plan sınırları uygulanmaz. Sunucunuzun neye izin verdiği [lisansından](/self-hosting/licenses) gelir: kişisel lisans bir üyeyi kapsar. Bot bütçeleri ve sunucu sahibinin belirlediği kotalar yine geçerlidir.

## Sınırlar

- Uygulama henüz bot bütçelerini düzenlemiyor. Bunları oluşturma sırasında CLI veya API ile ayarlayın ya da botları yöneten bir bottan düşürmesini isteyin. Mevcut bir botun bütçesini değiştirmek uygulamada veya CLI'de mümkün değildir.
- `casama usage` yalnızca `day` ve `month` destekler. Haftalar ve yıllar için uygulamayı kullanın.
- Kullanım maliyetleri tahmindir, fatura değildir.
- Fiyatlar yalnızca ABD doları cinsindendir.

## İlgili

- [Sınırlar](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Otonomi, onaylar ve eylem kuralları](/guide/autonomy)
- [Projeler](/guide/projects)
- [Çalışma alanları ve ekipler](/guide/workspaces)
- [Kendi sunucunuzda yapılandırma](/self-hosting/configuration)

## Kayıtlı sıfırlamalar

Bir yönetici çalışma alanınıza tek seferlik bir yeniden doldurma verebilir. Kullanımı, son kullanma süresi ve sunucu sahibi denetimleri için bkz. [Kayıtlı sıfırlamalar](/guide/saved-resets).
