# Canlı kartlar: hava durumu, fiyatlar ve daha fazlası

Bir bota hava durumunu, bir fiyatı, döviz kurunu veya bir yerdeki saati sorun; arama sonuçlarından derlenmiş bir paragraf yerine **gerçek verilerden oluşan bir kart** ve bir cümleyle yanıt verir. Her kart rakamlarının nereden ve ne zaman geldiğini söyler ve siz bakarken kendini güncel tutar.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Botların kart olarak gösterdikleri

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Şunu sorun | Şunu alırsınız |
|---|---|
| Şu anki, bugünkü, yarınki, bir hafta içi gününün veya haftanın hava durumu | Gökyüzünün şu anki hâli, önümüzdeki saatler, yağış olasılığı, rüzgâr, UV ve gün batımıyla bir hava durumu kartı; Şimdi, Bugün, Yarın ve 7 gün arasında geçiş yapın |
| Hava kalitesi, gün doğumu ve gün batımı, ay | Seviyesi ve kirleticileriyle hava kalitesi; altın saat ve ayın evresiyle bir güneş ve ay kartı |
| Hava durumu uyarıları (ABD) | Yürürlükteki uyarılar ve ne yapmanız gerektiği |
| Bir hisse, endeks veya coin (AAPL, PSEi, Bitcoin) | Üzerinde gezinebileceğiniz bir grafik, 1 günden 5 yıla aralıklar, günün ve yılın aralığıyla bir fiyat kartı; aynı anda birkaçı bir izleme listesi oluşturur |
| Piyasada öne çıkanlar, bugün piyasa | En çok yükselenler, düşenler ve en işlem görenler; başlıca endeksler, altın, petrol ve bitcoin |
| Para çevirme (USD'den PHP'ye) | Yazıp yönünü değiştirebileceğiniz, 30 günlük eğilimi gösteren bir çevirici |
| Başka yerlerdeki saat veya saat dilimleri arasında bir toplantı saati | İşlemeye devam eden bir dünya saati |
| Resmî tatiller | Uzun hafta sonları işaretli, yaklaşan tatiller |
| Depremler, tayfunlar ve fırtınalar | En yakından başlayan bir harita ve liste |
| Bir kelime, kişi, yer veya şey | Bir sözlük kartı (telaffuzla birlikte) veya bir ansiklopedi özeti |
| Bir kitap | Kapağı, yazarı, yılı ve puanı |
| Belirli tarihlerde uçuş fiyatları ("12–19 Mart Manila'dan Tokyo'ya en ucuz uçuş") | Gerçek fiyatlar, havayolları, saatler ve aktarmalarla bir bilet kartı; tarihinizin etrafındaki günlerden bir şerit; sıralama ve filtreleme (en ucuz, en hızlı, aktarmasız, günün saati, havayolu, bagaj dahil); her uçuşu ve aktarmayı görmek için bir bilete dokunun; **Rezervasyon yap** rezervasyon sayfasını açar |
| Uçmak için en ucuz gün ("Mart'ta Tokyo'ya en ucuz ne zaman?") | Her gün için en ucuz fiyatın düşük, normal veya yüksek olarak işaretlendiği bir aylık takvim; biletlerini görmek için bir güne dokunun |
| Nereye gidilir ("Mart'ta Manila'dan ₱8.000'in altında nereye uçabilirim?", "Japonya'daki en ucuz yerler") | Şehir başına bir bilet olmak üzere en ucuz yerlerin harita ve listesi; tarihlerini görmek için bir yere dokunun |
| Bir seçeneğin tüm ayrıntıları ("ikincisini anlat") | Her uçuş, aralarındaki aktarmalar, bagajlar ve iki kez bakılması gereken her şey |
| Şimdi mi alınmalı, beklenmeli mi ("Mart'ta Manila–Tokyo için bu iyi bir fiyat mı?") | Bir fiyat eğilimi kartı: şu anki en ucuz bilet, Google Flights'ın bu yolculuk için olağan aralığı ve bugünün bu aralıktaki yeri, fiyatın nasıl değiştiği. Bir Google Flights araması sayılır |
| Fiyat takipleriniz ("fiyat takiplerim ne durumda?") | Takip edilen her yolculuk, otel veya ürün; şu anki fiyatı, nasıl değiştiği, hedefi ve ne zaman bittiği |
| Konaklama yerleri ("12–15 Mart Shinjuku'da ₱8.000'in altında oteller") | Pek çok rezervasyon sitesinden gerçek fiyatlarla bir konaklama kartı: fotoğraf, yıldız, misafir puanı, mesafe, en ucuz site ve koşulları; sıralama ve filtreleme (en ucuz, en yüksek puanlı, en yakın, ücretsiz iptal, kahvaltı), fiyat iğneli bir harita ve en fazla dördünü yan yana karşılaştırma |
| Tek bir otel ("12–15 Mart Hotel Gracery ne kadar?", "ikincisini anlat") | Her rezervasyon sitesinin bu otel için fiyatı ve koşulları (ücretsiz iptal, kahvaltı, otelde ödeme), olanakları ve bir harita. Fotoğraf, yorum veya yakındaki yerleri isterseniz Google'ın sayfası eklenir; bu bir Google araması sayılır |
| Ne zaman gidilir ("Tokyo ne zaman en ucuz?") | 3, 4 ve 5 yıldızlı otellerin aylara göre fiyatları, en ucuz ay işaretli. Canlı fiyat değil, bir tahmin |
| Satın alınacak şeyler ("₱2.000'in altında kablosuz kulaklık") | Ülkenizdeki mağazalardan bir ürün kartı: resim, fiyat, varsa indirim, puan ve mağaza; mağazaya göre sıralama ve filtreleme; en fazla dördünü karşılaştırma |
| En ucuz nerede ("üçüncüsü en ucuz nerede?") | Tek bir ürün; her mağazadaki fiyatı, kargo ücreti ve toplamı en düşükten başlayarak, ne olduğu ve alıcıların ne dediğiyle |
| Konaklama ayırtmak veya bir şey satın almak ("ikincisini ayırt" ya da bir otel kartında **Benim için rezervasyon yap**, bir ürün kartında **Benim için satın al**) | Herhangi bir ödeme yapılmadan önce ne olduğunu, satıcıyı, tarihleri veya miktarı ve toplamı gösteren bir **Ödemeden önce kontrol et** kartı. Siz **Onayla**'ya dokunana kadar hiçbir ödeme yapılmaz; **Değiştir** veya **İptal** işlemi durdurur. Ardından bot rezervasyonu veya satın almayı kendi tarayıcısında yapar |
| Botun yaptığı bir rezervasyon veya sipariş ya da okuduğu bir onay e-postası | Bir **Rezervasyonunuz** kartı (site, giriş ve çıkış, kopyalanabilir onay numarası, ödenen tutar) veya numarası ve nerede olduğuyla bir sipariş kartı: sipariş verildi, kargoya verildi, dağıtımda, teslim edildi |
| Bir kargonun takip numarası | Sunucuda varsa DHL'den veya bir takip hizmetinden kargonun nerede olduğu; yoksa taşıyıcının kendi sayfası için **… üzerinden takip et** düğmeleri; bot bu sayfayı bilgisayarının tarayıcısında açıp sizin için okuyabilir de |
| Skorlar ve puan durumları (NBA, EPL, LaLiga, F1 ve daha fazlası) | Canlı skorlarla bugünün maçları veya puan tablosu |
| Bir tarif, ürün, film veya etkinlik bağlantısı | Sayfanın kendi verilerinden bir kart: bir tarifin gerçek malzemeleri seçtiğiniz porsiyona göre ölçeklenir |

Botlar bildiklerinden veya bulduklarından da kart yapar: tarifler, karşılaştırmalar, artılar ve eksiler, adımlar, zaman çizelgeleri, kredi, birikim, bahşiş ve birim hesaplayıcıları, zar ve seçiciler, çeviriler, kişiler, testler, besin değeri etiketleri ve geri sayımlar. Bunlar kaynaklarını belirtmedikçe **Bot tarafından yazıldı; hatalı olabilir** der.

Bir **sabah özeti** veya **bir bakışta yolculuk** isteyin, birkaç kart tek bir ızgarada bir araya gelir. Günlük sabah özetiniz de bununla başlar.

Belirli bir site adı verirseniz veya bottan kendi tarayıcınızı kullanmasını isterseniz (örneğin "Google Flights üzerinden" veya "tarayıcımda aç"), bot canlı kart koymak yerine istediğinizi kullanır.

## Bir kartla neler yapabilirsiniz

- **Yenile:** ekrandaki kartlar kendiliğinden güncellenir (hava durumu yarım saatte bir, fiyatlar piyasalar açıkken her dakika). En güncel hâli hemen görmek için yenile düğmesine dokunun. Bu, botu veya kredilerinizi kullanmaz.
- **Diğer görünümler:** bir hava durumu kartında Bugün, Yarın veya 7 gün; bir fiyatta 1G ile 5Y arasına dokunun.
- **⋯ menüsü:** kartı araç takımlarınıza sabitleyin (orada kendiliğinden güncellenmeye devam eder), metin olarak kopyalayın, resim olarak paylaşın veya hatalı veriyi bildirin.

**Uçak bileti fiyatları** önce Kiwi.com'dan, Kiwi'de sonuç yoksa Google Flights'tan gelir. Kiwi araması ücretsizdir. Casama Cloud'da bilet bulan bir Google Flights araması **$0,05 kredi** tutar ve yanıtın kullanımında görünür; her planın günlük birkaç hakkı vardır (Ücretsiz 3, Plus 20, Pro 50, Max 100). Fiyatlar siz ödeme yapmadan önce rezervasyon sitesinde yeniden kontrol edilir ve Casama bilet satmaz.

Bir uçuş kartında gezinmek botu beklemez. Bir bilet kartının şeridinde başka bir güne, bir takvimde bir güne veya oklara ya da harita kartında bir yere dokunun; uygulama sunucuya doğrudan sorar. Ücretsizdir ve yaklaşık bir saniye sürer. Bunlar her zaman Kiwi.com'u kullanır, asla Google Flights'ı kullanmaz. Paneldeki **Sohbette aç**, o aramayı bottan ister; böylece takip edebileceğiniz bir bilet kartı alırsınız.

Takvim tek yön veya belirli uzunlukta bir gidiş-dönüş ("5 gece için") içindir: her günün fiyatı o gün yola çıkmak içindir. Takvimdeki fiyatlar en fazla 6 saat saklanır; günün kendi biletleri ise günceldir.

Keşfetme "herhangi bir yer" için (yalnızca yurt dışı veya yalnızca kendi ülkeniz diyebilir ve bütçe verebilirsiniz) ya da tek bir ülke için çalışır. "Avrupa" gibi bölgeler desteklenmez.

Bir bilette uyarılar olabilir: **Ayrı biletler** (bir Kiwi.com biletinin tek yönünde farklı havayolları; bu yüzden kaçan bir aktarma kapsanmayabilir; bunları dışarıda bırakmak için "ayrı bilet olmasın" deyin), gece aktarması, havalimanı değişikliği ve bir saatten kısa ya da 8 saatten uzun aktarma.

Nereye veya ne zaman demeden uçuş istediğinizde bot kısa bir form gösterir: havalimanı aramalı yerler (veya **Herhangi bir yer**), tarihler veya **Tüm ay**, yolcular ve kabin. Herhangi bir uçuş kartındaki **Aramayı düzenle** aynı formu dolu olarak açar. Ayrıca bütçe, yalnızca belirli havayolları veya onlar hariç, kalkış için günün bir saati, fiyata dahil kayıtlı bagaj ya da en uzun yolculuk süresi de isteyebilirsiniz.

Yanıtı Google Flights verdiğinde bilet kartı, rotanın Google'daki fiyat geçmişini küçük bir grafikle de gösterir.

**Kargolar**, DHL numaraları için DHL'nin kendi hizmetiyle ücretsiz sorgulanır. Diğer taşıyıcılar için Casama Cloud bir takip hizmetine sorar: kargoyu bulan bir sorgu **$0.02 kredi** tutar, hiçbir şey bulamayan sorgu ücretsizdir; bir saat içinde yeniden sormak veya kartı yenilemek de ücret almaz. Her planın günlük birkaç ücretli sorgu hakkı vardır (Ücretsiz 3, Plus 15, Pro 40, Max 80). Bu kullanılamadığında kart, taşıyıcının kendi takip sayfasına bağlantı verir.

**Fiyat takibi:** bir bilet kartında, tek bir otelin kartında veya tek bir ürünün kartında **Fiyatı takip et**'e dokunun ya da bottan takip etmesini isteyin. Beklenecek bir fiyat belirleyebilir veya her büyük düşüş (%10 veya daha fazla) için boş bırakabilirsiniz. Casama yolculuğu birkaç saatte bir ücretsiz kontrol eder ve fiyat düştüğünde size günde en fazla bir kez bildirim gönderir. Takip, kalkış tarihinden sonra veya 60 gün içinde biter; daha erken durdurmak için kartı veya **Ayarlar > Kartlar** bölümünü kullanın. Oteller ve ürünler günde iki kez kontrol edilir. Bir ürün Shopify'da veya mağazasının kendi sayfasında takip edilir; o sayfa okunamıyorsa kart takip edilemeyeceğini söyler. Bir çalışma alanı aynı anda 10 fiyatı takip edebilir. Kartın takip satırı ve takipler kartı, takibe başladığınızdan beri biletin nasıl değiştiğini gösterir. Her kişi, paylaşılan bir sohbette de, yalnızca kendi takiplerini görür.

Bazı rezervasyon bağlantıları satış ortaklığı bağlantısı olabilir. Öyleyse kart, Casama'nın komisyon kazanabileceğini söyler; ödediğiniz fiyat aynıdır.

Borsa fiyatları yaklaşık 15 dakika gecikmelidir ve kartlar bunu belirtir. Karttaki hiçbir şey yatırım tavsiyesi değildir ve hiçbir kart alım satım yapmaz.

## Ana şehir ve birimler

**Ayarlar > Kartlar** bölümünü açın:

- **Ana şehir**, bir yer adı vermeden sorduğunuzda kullanılır ("sonra yağmur yağacak mı?"). Yalnızca şehir saklanır, adresiniz asla. Ana şehir yoksa botlar saat diliminizin ana şehrini kullanır.
- Sıcaklık, rüzgâr, yağış ve mesafe için **Birimler**. Siz seçene kadar saat diliminize göre belirlenir.
- **Kırmızı yükseliş demek**, Çin, Japonya ve Kore piyasalarındaki gibi yükselen fiyatları kırmızıyla gösterir.
- **Veri kaynakları**, kartların arkasındaki hizmetleri ve künyelerini listeler.

## Gizlilik

Bir kart oluşturulduğunda veya yenilendiğinde veri hizmeti yalnızca sorgulanan şeyi alır: yaklaşık bir kilometreye yuvarlanmış bir yer, bir hisse kodu, bir para birimi, bir kelime, bir yolculuk (yerler, tarihler, kaç yolcu), bir konaklama (yer, tarihler, misafirler) veya ne aradığınız ve ülkeniz. Adınızı, hesabınızı veya sohbetinizi asla almaz. Bkz. [Gizlilik ve güvenlik](/guide/privacy).

## Kendi sunucunuzda barındırma

Canlı kartlar anahtar olmadan çalışır: hava durumu, kurlar, kripto, depremler, fırtınalar, tatiller ve başvuru bilgileri ücretsiz kamu hizmetlerinden gelir. Kişileri faturalandıran sunucuların bunların birkaçı için kendi anahtarları gerekir, çünkü bazı ücretsiz hizmetler yalnızca ticari olmayan kullanım içindir. Bkz. `.env.example` içindeki `LIVE_*`.

Uçak bileti fiyatları Kiwi.com'un MCP sunucusu üzerinden anahtarsız çalışır. Google Flights'ı eklemek için `LIVE_SERPAPI_KEY` (bir SerpApi anahtarı) ayarlayın ve `LIVE_SERPAPI_MONTHLY_CAP` değerini SerpApi planınızın altında tutun; `LIVE_FARES=off` bilet fiyatlarını kapatır. Fiyat takipleri ek bir şey gerektirmez; yalnızca Kiwi.com'u kullanır. Rezervasyonlardan kazanç elde etmek için `LIVE_FARES_AFFILIATE_URL` değerini, rezervasyon sayfasının geleceği yerde `{url}` bulunan satış ortaklığı ağınızın bağlantısına ayarlayın (`LIVE_FARES_AFFILIATE_HOSTS` hangi rezervasyon sitelerine uygulanacağını listeler, varsayılan `kiwi.com`). Her bilet kartının altında bir **Aviasales'te karşılaştır** düğmesi için `LIVE_FARES_COMPARE_URL` değerini, Aviasales arama sayfasının geleceği yerde `{url}` bulunan satış ortaklığı bağlantınıza ayarlayın; örneğin bir Travelpayouts `https://tp.media/r?marker=…&trs=…&p=4114&u={url}` bağlantısı.

Otel fiyatları trivago'nun MCP sunucusu üzerinden, ürün fiyatları ise Shopify'ın kataloğu üzerinden anahtarsız çalışır. `LIVE_SERPAPI_KEY` ayarlıysa trivago yanıt veremediğinde Google Hotels yanıt verir; ürün aramalarını ise önce Google Shopping yanıtlar (bir ülkenin tüm mağazalarını içeren tek kaynak odur); her Google araması `LIVE_SERPAPI_MONTHLY_CAP` sınırına sayılır ve faturalandıran sunucularda, bir Google Flights araması gibi çalışma alanına kredi harcatır. `LIVE_STAYS=off` ve `LIVE_PRODUCTS=off` bunları kapatır; `LIVE_STAYS_ORDER` ve `LIVE_PRODUCTS_ORDER` sırayı belirler (`trivago`, `google`, `shopify`). Shopify kimin aradığını sorar: `LIVE_SHOPIFY_PROFILE_URL` bunu belirten herkese açık bir dosyayı gösterir (varsayılan olarak Casama'nınki). Otel ve ürün fiyat takipleri yalnızca ücretsiz kaynakları kullanır. Bağlantılardan kazanç elde etmek için `LIVE_STAYS_COMPARE_URL` (bir **Booking.com'da karşılaştır** bağlantısı, `{url}` içeren bir satış ortaklığı bağlantısı) veya `LIVE_PRODUCTS_AFFILIATE` (alan adına göre mağaza bağlantıları, JSON olarak) ayarlayın; böyle bir bağlantısı olan kartlar bunu belirtir.

Takvim, yerler kartı, gün şeridi ve bunlara dokunmak Kiwi.com'u (varsayılan) gerektirir. `LIVE_FARES_ORDER=serpapi` olarak ayarlanmış bir sunucu yalnızca bilet kartını ve ayrıntılarını tutar. Yapılandırılacak yeni bir şey yok.

Kargo takibi anahtarsız çalışır: kart, taşıyıcının takip sayfasına bağlantı verir. Canlı durum için `LIVE_DHL_KEY` (developer.dhl.com'dan DHL'nin ücretsiz Shipment Tracking API'si, günde 250 çağrı, DHL numaraları için), `LIVE_SHIP24_KEY` (Ship24, her taşıyıcı; ücretsiz planı ayda 100 çağrıdır, bu yüzden `LIVE_SHIP24_MONTHLY_CAP` değerini planınızın altında tutun) veya `LIVE_17TRACK_KEY` (17TRACK, ücretli, her taşıyıcı) ayarlayın. Botlar kişisel kullanım için AfterShip'in ücretsiz takip MCP sunucusunu da önerebilir.
