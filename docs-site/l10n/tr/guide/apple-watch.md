---
description: "Apple Watch'ta Casama: botlarınızı yanıtlayın, onlara sesle bir şey sorun ve kimin çalıştığını görün. watchOS 26 gerektirir ve iPhone'unuz yakında olmadan da çalışır."
---

# Apple Watch'ta Casama

Saat uygulaması botlarınızı yanıtlamanızı, onlara sesle bir şey sormanızı ve kimin çalıştığını bileğinizden görmenizi sağlar. Kendi oturumunu açar, iPhone'unuz erişim dışındayken de çalışmaya devam eder ve uzun olan her şeyi telefona bırakır.

watchOS 26 veya sonrasını gerektirir. Wear OS saatler için bkz. [Wear OS'ta Casama](./wear-os).

## Neler yapabilirsiniz

| Ekran | Ne yapar |
|---|---|
| **Şimdi** | İlk ekran. Önce **Sizden yanıt bekliyor**, ardından çalışan her bot, adımı ve bir saatle, sonra sırada ne çalışacağı. Bekleyen bir şey yoksa: **Her şey yolunda**. |
| **Sizden yanıt bekliyor** | Bir isteği **İzin ver** veya **Reddet** ile, bir öneriyi **Yap** veya **Şimdi değil** ile yanıtlayın. |
| **Sor** | Dinlemeyi açar. Bir şey söyleyin, bot yanıt versin. |
| **Botlar** | En fazla sekiz bot ve her birinin durumu. En son sohbetini görmek için birine dokunun. |
| **Sıradaki** | Çalışma sırasına göre rutinler, her biri **Şimdi çalıştır** ile. |
| **Özet** | Bu sabahın özeti, **Sesli oku** ile. |
| **Ayarlar** | Kimin oturum açtığı, **Sor**'un kullandığı bot ve aşağıdaki gizlilik anahtarları. |

Bir yanıt, yaklaşık bir iki ekranlık düz metin olarak görünür. Daha uzun bir yanıt "iPhone'da devam ediyor" ile biter. Bir kart, sayfa, dosya veya resim, **iPhone'da aç** ile tek bir satır olarak görünür.

**iPhone'da aç**, uygulama önünüzde açıksa onu telefondaki Casama'da açar. Değilse telefonunuza, dokunduğunuzda onu açan bir bildirim bırakır.

## Oturum aç

**iPhone'unuzdan.** iPhone'da Casama'da oturum açıkken saatte Casama'yı açın. Telefon saatin oturumunu sizin için açar ve ikisi de bunu bildirir. iPhone uygulaması çalışmıyorsa veya telefonda henüz kimse oturum açmamışsa saat "Bitirmek için iPhone'unuzda Casama'yı açın" der ve siz açınca oturum açar. [Uygulama kilidi](./privacy) açıksa iPhone, saatin oturumunu açmadan önce sorar. Orada hayır derseniz saat, siz **Yeniden dene**'ye dokunana kadar bekler.

**Kodla.** Saatte **Kodla oturum aç**'ı seçin. On dakika geçerli bir kod gösterir. Telefonunuzdaki veya bilgisayarınızdaki Casama'da **Ayarlar → Saat → Bir saatte kodla oturum aç**'ı açın, kodu yazın, hangi saatin istediğini kontrol edin ve **Oturumunu aç**'a dokunun. Bu, Casama Cloud ile çalışır. [Kendi sunucunuzda barındırılan](/self-hosting/) bir sunucu, saatin oturumunu iPhone üzerinden açar.

Saat şifrenizi asla tutmaz. Kendine ait bir anahtar oluşturur ve dışarı yalnızca anahtarın parmak izi çıkar.

## Bir isteği yanıtlayın

Bir bot onayınıza ihtiyaç duyduğunda bileğinize **İzin ver** ve **Reddet** içeren bir bildirim gelir. Bir saatin neye izin verebileceğine sunucu karar verir:

| İstek | Saatte |
|---|---|
| Düşük risk | Tek dokunuşla **İzin ver** veya **Reddet** |
| Orta risk | Neyin gönderileceğini veya değişeceğini gösterdikten sonra **İzin vermek için basılı tut** veya **Reddet** |
| Yüksek risk veya bir ödeme | **iPhone'da incele** veya **Reddet** |
| Devralma, bir parola, bağlı bir uygulamadan gelen soru, yeni bir beceri | **iPhone'da aç** |

**Her zaman izin ver** saatte yoktur: bir botun bundan sonraki davranışını değiştirir, bu da telefonda yapılacak bir iştir. **Reddet** her zaman çalışır. Başka birinin zaten yanıtladığı bir istek "Zaten yanıtlandı" der.

Saat tek bir çalışma alanında, iPhone'unuzun bulunduğu çalışma alanında oturum açar. Başka bir çalışma alanınızdan gelen bildirim de bileğinize ulaşır ama düğmesiz gelir: başka bir çalışma alanında olduğunu söyler ve **iPhone'da aç** sizi oraya götürür. Telefonda çalışma alanını değiştirin, saat de onu izler.

Bir bildirimden verdiğiniz yanıt iletilemezse (bağlantı yok, sunucu sorunu), istek saatte açılır ve nedenini söyler; böylece yeniden deneyebilirsiniz.

**Sizden yanıt bekliyor**, saatin yanıtlayabileceklerini listeler. Gösterebileceğinden fazlası bekliyorsa (yeni bir beceri, bağlı bir uygulamadan gelen soru), telefonunuzda kaç tane daha olduğunu söyler.

Çift Dokunma özellikli bir saatte, parmaklarınızı birleştirmek düşük riskli bir istekte **İzin ver**'e basar. VoiceOver ile **İzin vermek için basılı tut**, onaylamanızı isteyen bir soruyla birlikte dokunmaya dönüşür.

İzin vermek için saatin bileğinizde ve kilidinin açık olması gerekir. Parolası olmayan bir saat okuyabilir ve reddedebilir ama izin veremez.

Bir saatin ne kadarına izin verebileceğini **Ayarlar → Saat → Saatten izin ver** bölümünde seçin: **Düşük ve orta risk** (varsayılan), **Yalnızca düşük risk** veya **Hiçbir zaman**.

## Sesle sorun

**Sor**'a dokunun ve konuşun. Kısa bir sessizlikten sonra ya da dokunduğunuzda dinlemeyi bırakır. Duyduğu şey **Geri al** ile kısa bir süre görünür, sonra kaybolur. Kendi başlangıç ifadeleriniz mikrofonun altındadır; **Bunun yerine yaz** saatin klavyesini, Karalama'yı ve dikteyi açar.

Telefondaki hızlı soru gibi, her soru yeni bir sohbet başlatır. Bir botun yanıtındaki **Yanıtla** o sohbeti sürdürür. Saat çevrimdışıysa soru saklanır ve bağlantı gelince gönderilir; ekran da bunu söyler. Sunucu saklanan bir soruyu birkaç denemeden sonra alamazsa saat onu bırakır ve size söyler.

Dikte ve **Sesli oku**, telefonla aynı ses hizmetini kullanır ve aynı ücrete tabidir. Canlı arama olan **Konuş** yine telefonda başlar: bilekte arama henüz yapılmadı.

## Saat kadranında

Bir kadrana ekleyebileceğiniz **komplikasyonlar**:

| Şekil | Komplikasyon | Gösterir |
|---|---|---|
| Satır içi | **Casama** | "2 yanıt bekliyor", yoksa sıradaki rutin, o da yoksa "Her şey yolunda" |
| Dairesel | **Sizden yanıt bekliyor** | Sayı |
| Dairesel | **Sor** | Bir botun yüzü; ona sormak için dokunun |
| Dairesel | **Krediler** | Bu dönemin ne kadarını kullandığınız |
| Köşe | **Sizden yanıt bekliyor** | Sayı |
| Dikdörtgen | **Sizden yanıt bekliyor** | Kimin neye ihtiyacı olduğu; düşük riskli bir istek için yerinde **İzin ver**, geri kalanı için **İncele** |
| Dikdörtgen | **Bot** | Tek bir bot, durumu ve adımı |
| Dikdörtgen | **Sıradaki** | Sıradaki rutin ve bir geri sayım |

**Akıllı Gruplama.** Kadranda Digital Crown'u çevirin. Bir şey beklerken **Sizden yanıt bekliyor**, başlattığınız bir bot çalışırken **Çalışıyor**, bir rutinden kısa süre önce **Sıradaki** ve özet geldikten sonra **Özet** öne çıkar.

**Denetimler** (Denetim Merkezi, Akıllı Gruplama ve Apple Watch Ultra'daki Eylem düğmesi): **Casama'ya Sor**, **Bir botla konuş**, **Bir rutin çalıştır**.

**Siri.** "Casama'ya sor", "Casama'da sabah özetimi çalıştır" (bir rutinin adıyla) veya "Casama'da beni ne bekliyor" deyin.

iPhone'unuzdaki Casama'da **Ayarlar → Saat**, her birinin nasıl ekleneceğini gösterir. Saat kadranınıza dokunup basılı tutun, **Düzenle**'ye dokunun, ardından Casama'yı seçin.

Komplikasyonlar saatin kendi programına göre ve saat uygulaması her çalıştığında yenilenir. Yarım saat boyunca yenilenemeyen bir komplikasyon, bildiğini şimdiki durummuş gibi göstermeyi bırakır: büyük olan ne kadar eski olduğunu söyler ("9:12 itibarıyla") ve çalışan saatini ve **İzin ver** düğmesini kaldırır; küçük olan Casama işaretini gösterir. Sunucu henüz bir saat kadranına yenileme göndermiyor.

## Gizlilik

- Bileğiniz aşağıdayken sayılar, bot adları ve saatler kalır; sözleriniz gizlenir. Bu, saatin **Ayarlar**'ındaki **Bileğim aşağıdayken ayrıntıları gizle** seçeneğidir ve varsayılan olarak açıktır.
- iPhone'unuzdaki Casama'da **Saatte ayrıntıları göster** (**Ayarlar → Saat**), botların yazdıklarını her saatte kapatır: saat o zaman yalnızca sayıları ve bot adlarını gösterir. Uygulama kilidi açıkken siz açana kadar kapalıdır. Kapalıyken saatte açılan bir bildirim, sözler olmadan botu ve "Onayınızı bekliyor" ifadesini gösterir. iPhone'unuzun saate ilettiği bir bildirimin ilk görünümü, sistem tarafından telefondaki kopyadan çizilir; bu yüzden iPhone'da da bildirim önizlemelerini gizleyin.
- **Yanıt metnini gizle** (Ayarlar → Bildirimler), telefonda olduğu gibi saatte de yanıt metnini gizler.
- Bir kayıttan hiçbir şey saatte saklanmaz. Saat son özeti ve gösterdiği son sohbeti tutar; oturumunu kapattığınızda ikisini de siler.

## Bir saati kaldırın

iPhone'unuzdaki Casama'da **Ayarlar → Saat**'i açın, saati **Oturum açılmış saatler** altında bulun ve **Kaldır**'a dokunun. Saatin oturumu hemen kapanır. Saatte **Bu saatten oturumu kapat**'a dokunabilir ya da telefonda Casama'dan çıkış yapabilirsiniz. Kaldırılmış bir saatin komplikasyonları "Oturum açmak için Casama'yı açın" der. Oturumu kapatılmış bir saat, üzerinde **Oturum aç**'a dokunana kadar kapalı kalır.

## Kendi sunucunuzda barındırma

Saat kendi sunucunuzla konuşur, bu yüzden sunucuya saatten ulaşılabilmelidir. Evden uzaktayken bir [Casama Link](./casama-link) adresi kullanın. Bir saat sunucunun adresini kendi başına öğrenemediği için oturumu iPhone üzerinden açın. Saat https gerektirir; ev ağınızdaki bir sunucu (`192.168.1.20` gibi bir adres, bir `.local` adı veya yalın bir ad) bunun istisnasıdır, ona http üzerinden de ulaşır. Anlık bildirimler, telefonda olduğu gibi Casama Cloud'un aktarıcısından geçer; özel bildirimler açıkken içlerinde hiçbir söz olmaz ve saat gerisini kendisi alır.

## Sınırlar

- Saat, uygulamanın tamamı değildir. Bot ayarları, Kitaplık ve faturalandırma yoktur.
- Saat onayları henüz bütün bir çalışma alanı için kapatılamaz. Herkes kendi ayarını yapar.
- watchOS 10 veya önceki sürümde kalan bir Apple Watch yalnızca yansıtılan bildirimleri alır, fazlasını değil.
- Bu yeni bir özellik: henüz her saatte denenmedi.

## İlgili

- [Wear OS'ta Casama](./wear-os)
- [Araç takımları ve denetimler](./widgets)
- [Kilitli Ekran'da botlar](./lock-screen)
- [Bildirimler ve dikkat](./attention)
