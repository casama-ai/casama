# Sayfalar

Sayfa, bir botun sizin için yayımladığı küçük bir web sayfasıdır: bir rapor, bir pano, bir takip aracı, bir site veya bir oyun. Bir yanıt sohbet mesajı olmaktansa bakılacak, saklanacak, oynanacak veya paylaşılacak bir şey olarak daha iyiyse bir sayfa isteyin: haftalık satış özeti, proje takip aracı, seyahat planı, kayıt formu, küçük bir tarayıcı oyunu. Sayfalar tarayıcınızda açılır, siz paylaşana kadar gizli kalır ve [Kitaplık](/guide/library) içinde saklanır.

## Bir bottan sayfa isteyin

<ReelStrip :ids="['e1', 'e2']" />

Sohbette sorun; örneğin: "Açık hatalarımızı önem derecesine göre takip eden bir sayfa yap ve her sabah yenile."

Bot sayfayı yazar ve yayımlar. Yanıtta bir sayfa kartı görünür (**Sayfa · Açmak için dokunun**). Sayfayı açmak için ona dokunun. Botun yayımlama adımının altındaki **Kitaplıkta göster**, Kitaplık'ı o botun siteleri ve oyunlarında açar. Daha sonra bir sohbette mevcut bir sayfayı isterseniz bot onu yine dokunarak açılan bir kart olarak verir.

Bottan çalışma alanıyla paylaşması istenmediyse yeni bir sayfa gizlidir.

Bir sayfa kendini bir zamanlamayla yenileyebilir. Bot, düzen aynı kalırken sayfanın verilerini güncelleyen bir rutin bağlar.

Bir sayfayı değiştirmek için bota sorun ya da sayfayı Kitaplık'ta açıp **Değiştir**'e dokunun. Bot düzeni değiştirebilir, yalnızca verileri güncelleyebilir veya kimlerin görebileceğini değiştirebilir. Botlar yalnızca kendi sayfalarını değiştirebilir.

## Siteler ve oyunlar

Kendi resimleri, sesleri, betikleri ve stilleri olan bir site veya oyun için bot, bilgisayarında `index.html` içeren bir klasör oluşturur ve klasörün tamamını yayımlar. "Tarayıcıda oynayabileceğim küçük bir oyun" veya "işletmem için tek sayfalık bir site" isteyin.

- Bir site veya oyun en fazla 300 dosya ve toplam 25 MB olabilir.
- Dosyaları yalnızca Casama'nın sayfa adresinden yüklenir. Başka sitelerden hiçbir şey yüklenemez.
- Kitaplık'ta bir oyunun ana düğmesi **Oyna**'dır; diğer sayfalar **Aç** gösterir.
- Sayfayı tek bir HTML dosyası olarak yeniden yayımlamak dosyalarını kaldırır.

Bir siteyi `crumb-bakery.<sites domain>` gibi insanların yazabileceği bir adreste veya kendi alan adınızda web'e koymak için **Web'de yayımla**'yı kullanın. Bkz. [Siteler ve alan adları](/guide/sites-and-domains).

Kod ve diğer çalışma dosyaları botun bilgisayarında kalır. Bilgisayardan daha uzun yaşayacak bir kopya tutmak için bottan klasörü Kitaplığınızda tutmasını isteyin. Bkz. [Projeler](/guide/projects#files-and-code).

## Giriş alan sayfalar

Bir sayfa; kayıt listesi, LCV, geri bildirim formu veya test gibi yanıtlar toplayabilir. Bunu isteyin ve her yanıtla ne yapılması gerektiğini söyleyin: "Cumartesi akşam yemeği için bir LCV sayfası yap ve biri her yanıt verdiğinde bana haber ver."

- Yanıtlar yalnızca sayfanın kendi adresine gider, asla başka bir siteye gitmez.
- Her yanıt en fazla 64 KB olabilir. Herkese açık bir sayfada her ziyaretçi saatte en fazla 20 yanıt gönderebilir.
- Bot, siz istediğinizde yanıtları okur ("şu ana kadar kimler kaydoldu?"). Her yanıtla ne yapacağını söylediyseniz bir rutin her yeni yanıt için bir çalıştırma başlatır. Bkz. [Rutinler](/guide/routines).
- Yanıtları, sayfanın kimin için yapıldıysa o kişi ve botu yönetenler bot aracılığıyla okuyabilir. İçeriğini şifreleyen bir çalışma alanında yanıtlar da diğer içerikler gibi şifrelenir. Bkz. [Gizlilik](/guide/privacy#encrypt-workspace-content).

Botlara bir sayfada asla parola, kart numarası veya başka gizli bilgi istememeleri söylenir. Herkese açık bir sayfadan gelen yanıtları yabancılardan geliyormuş gibi değerlendirin.

Bir sayfa yalnızca bot onu bu şekilde yayımladığında giriş alır. Diğer sayfalar hiçbir şey gönderemez.

## Sayfaları bulma ve açma

- **Tüm sayfalar:** **Kitaplık**'ı açın ve **Siteler ve oyunlar**'ı seçin.
- **Bir botun sayfaları:** **Bot profili** → **Kitaplık**'ı açın.
- **Bir sohbetten:** sayfa kartına dokunun ya da uzun basın (veya sağ tıklayın) ve **Kitaplıkta göster**'i seçin.

Sayfalar tarayıcıda açılır, asla uygulamanın kendi ekranlarında açılmaz:

| Platform | Sayfanın açıldığı yer |
| --- | --- |
| iOS | Uygulama içinde Safari View Controller |
| Android | Uygulama içinde Chrome Custom Tabs |
| macOS, Windows, Linux | Varsayılan tarayıcınız |
| Web | Yeni bir sekme |

Gizli ve çalışma alanı sayfaları için uygulama, 60 saniye boyunca ve yalnızca sizin için çalışan tek kullanımlık bir bağlantı alır. Tarayıcınız ardından o tek sayfaya 30 dakika erişimi korur. Erişim her yüklemede yeniden kontrol edilir; bu yüzden birinin erişimini kaldırmak hemen etkili olur.

## Bir sayfayı paylaşın

Her sayfanın üç görünürlük düzeyinden biri vardır:

| Görünürlük | Kimler açabilir |
| --- | --- |
| **Yalnızca ben** | Sayfanın kimin için yapıldıysa o kişi ve botu yönetenler. |
| **Çalışma alanı** | Botu görebilen herkes. |
| **Bağlantıya sahip herkes** | Oturum açmış olsun olmasın, herkese açık bağlantıya sahip herkes. |

Bir sayfayı herkese açık yapmak için:

1. Sayfayı **Kitaplık**'ta açın, ardından **…** menüsü → **Kimler görebilir** → **Bağlantıya sahip herkes**'i açın.
2. **Herkese açık yap**'ı onaylayın. **Herkese açık bağlantı** görünür ve sizin için kopyalanır.

Herkese açık bağlantılar arama motorlarından gizlenir ve her herkese açık sayfada ziyaretçilerin onu bildirebileceği bir yol bulunur. Bir bağlantıyı geri almak için sayfayı **Yalnızca ben** veya **Çalışma alanı** olarak ayarlayın; eski bağlantı çalışmayı bırakır. Sayfayı yeniden herkese açık yapmak yeni bir bağlantı oluşturur.

Bir bot da sayfa paylaşabilir. Bir sayfayı herkese açık yapmak yüksek riskli, çalışma alanıyla paylaşmak ise orta riskli bir eylemdir. İkisi de botun otonomisine ve varsa **Paylaşım ve davetler** eylem kuralına uyar. Bkz. [Otonomi ve onaylar](/guide/autonomy).

Bir sayfayı açabilen herkes onu dışa aktarabilir. Görünürlüğünü değiştirmek veya silmek ise sayfanın kimin için yapıldıysa o kişiye, botu yönetenlere ve çalışma alanı yöneticilerine aittir. Bir sayfayı herkese açık yapmak veya geri almak denetim kaydına yazılır.

Herkese açık bağlantılar ve içerik bildirme için bkz. [Bir şey paylaşın](/guide/library#share-something).

## PDF olarak dışa aktarın

Sayfayı **Kitaplık**'ta açın, ardından **…** menüsü → **PDF olarak dışa aktar**'ı açın. PDF, sunucunun yazdırdığı aynı sayfadır ve sayfaların açıldığı yerde açılır.

## Bir sayfayı silin

Sayfayı **Kitaplık**'ta açın, ardından **…** menüsü → **Sil**'i açın. Sayfa Kitaplık'tan hemen kalkar ve **Geri al** onu geri getirir. 30 gün sonra kalıcı olarak silinir.

O zamana kadar ona giden herkese açık bir bağlantı çalışmaya ve yenileme rutini çalışmaya devam eder. Bunları hemen durdurmak için silmeden önce sayfayı **Yalnızca ben** olarak ayarlayın ve rutini **Rutinler** içinde kapatın.

## Bir sayfa neler yapabilir, neler yapamaz

Sayfa, bir JSON veri bloğu içeren bir HTML belgesidir; site veya oyun içinse kendi dosyaları da vardır. Aynı sayfa uygulamaya, herkese açık bağlantılara ve PDF dışa aktarımına hizmet eder.

- **Dış istek yok.** Sayfalar başka sitelerden betik, stil, resim veya veri yükleyemez. Tek dosyalık bir sayfa resimlerini ve yazı tiplerini kendi içine gömmelidir; bir site veya oyun bunları kendi dosyalarından yükler. Yalnızca [giriş alan sayfalar](#pages-that-take-input) bir şey gönderebilir, o da yalnızca kendi adreslerine.
- **Casama eylemi yok.** Bir sayfadaki düğmeler Casama'yı veya botu çağıramaz. Gördüğünüze göre işlem yapmak için sohbete dönün.
- **Tema.** Sayfalar uygulamanızın temasını almaz. Botlardan Casama'nın sağladığı açık ve koyu renkleri kullanmaları istenir; böylece sayfalar sisteminizin açık veya koyu moduna uyar.
- **Boyut.** HTML en fazla 2 MB, veriler en fazla 1 MB olabilir. Bir site veya oyunun dosyaları buna ek olarak en fazla 25 MB olabilir.
- **Sürümler.** Casama her sayfanın son 20 sürümünü saklar.
- **Depolama.** Sayfalar Casama Cloud'da çalışma alanının Kitaplık depolama alanına sayılır. Bkz. [Depolama](/guide/library#storage).

## Kendi sunucusunda barındıranlar için

Sayfalar uygulamadan ayrı, kendi adreslerinden sunulur; böylece bir sayfa Casama oturumunuza asla dokunamaz. `PAGES_URL` değerini herkese açık adresine, `PAGES_PORT` değerini ise API sürecinden sunmak için ayarlayın. Bir site veya oyunun dosyaları Kitaplık'ın nesne deposunda tutulur; bkz. [Kendi sunucusunda barındıranlar için Kitaplık](/guide/library#for-self-hosters). PDF dışa aktarımı ayrı bir container'da çalışır: `pdf` Compose profilini açın ve `PDF_RENDERER_URL=http://pdf:3000` ayarlayın. Bkz. [Sayfa PDF'leri](/self-hosting/configuration#page-pdfs).

## Sınırlar

- Kendi sunucunuzda, sunucu yöneticisi `pdf` profilini açana kadar **PDF olarak dışa aktar** başarısız olur.
- Uygulama herkese açık bağlantılara son kullanma tarihi koymaz, eski sürümleri geri yüklemez veya bir sayfanın yanıtlarını listelemez. Son kullanma tarihi ve eski sürümler API üzerinden kullanılabilir (`expires_in_days` ile `PATCH /v1/pages/{id}` ve `POST /v1/pages/{id}/revert`); yanıtları bottan isteyin.
- Siteler bir sunucuda kod çalıştıramaz. Özel alan adları için bkz. [Siteler ve alan adları](/guide/sites-and-domains).
- Bir site yeniden yayımlandığında eski sürümlerinin dosyaları sayfa silinene kadar saklanmaya devam eder.

## İlgili

- [Kitaplık](/guide/library)
- [Bir botla sohbet etme](/guide/chat)
- [Rutinler](/guide/routines)
- [Otonomi ve onaylar](/guide/autonomy)
- [API](/develop/api)
