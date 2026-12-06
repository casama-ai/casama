# Ses ve aramalar

Yazmak yerine botlarınızla konuşun. Mesajları dikte edin, yanıtları sesli okutun, bir botu canlı arayın ve bir şey size ihtiyaç duyduğunda bir botun telefonunuzu çaldırmasına izin verin. Botlar sizin için seslendirme gibi sesli içerikler de oluşturabilir.

Casama Cloud'da ses Casama'nın kendi anahtarlarıyla çalışır ve [kredilerinizden](/guide/usage#credits) ödenir; bu yüzden eklenecek anahtar veya seçilecek ses sağlayıcısı yoktur. Krediniz biterse dikte bunun yerine cihazınızın kendi konuşma tanımasını kullanır. Bu bölümün geri kalanı, sesin çalışma alanınızın kendi sağlayıcı anahtarlarıyla (veya sunucunun yöneticisinin herkes için ayarladığı anahtarlarla) çalıştığı kendi sunucunuz içindir.

## Hangi anahtarlara ihtiyacınız var

Anahtarları **Ayarlar** → **Model anahtarları** → **Anahtar ekle** bölümünden ekleyin.

| Özellik                      | Gerekenler                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Dikte                    | Bir OpenRouter anahtarı veya sunucunun paylaşılan anahtarı                                      |
| Sesli okuma                   | Bir OpenRouter anahtarı veya sunucunun paylaşılan anahtarı                                      |
| Bir botun oluşturduğu sesli içerik     | Bir OpenRouter anahtarı veya sunucunun paylaşılan anahtarı                                      |
| Canlı aramalar                   | Yalnızca aramalar için kullanılan bir Google AI (Gemini) anahtarı. Casama Cloud'da ve yöneticisi sunucu genelinde bir anahtar ayarlamış sunucularda dahildir |
| Botun telefonunuzu çaldırması         | Arama için bir Google AI anahtarı ve sunucuda iOS ve Android için kurulmuş anlık bildirimler |
| Uyandırma kelimesi                    | Anahtar gerekmez: cihazınızda çalışır                                                     |

Sesin her dakikası, saniyesi veya karakteri [Kullanım](/guide/usage) içinde kaydedilir. Kendi anahtarlarınızla sağlayıcı kendi hesabınızı faturalandırır.

## Bir mesajı dikte edin

1. Bir sohbette mesaj kutusundaki **Dikte et**'e dokunun. İlk seferde mikrofon erişimine izin verin.
2. Konuşun, ardından **Durdur ve metne dök**'e dokunun.
3. Metin mesaj kutusuna düşer. İsterseniz düzenleyin, ardından gönderin.

Dikte, OpenRouter'daki Whisper Large V3 Turbo'yu kullanır: çalışma alanının OpenRouter anahtarı veya çalışma alanında yoksa sunucunun paylaşılan anahtarı.

Dikte hizmeti başarısız olursa veya kullanılamıyorsa uygulama, cihazda varsa cihazınızın kendi konuşma tanımasına geçer.

## Bir yanıtı sesli okutun

Bir bot mesajının eylemlerini açın ve **Sesli oku**'yu seçin. Çalışma alanının OpenRouter anahtarı veya sunucunun paylaşılan anahtarıyla OpenRouter'daki Gemini 3.8 Flash-Lite TTS'i kullanır. Ses, mesaj ve ses başına kaydedilir; bu yüzden yeniden oynatmak sağlayıcıyı tekrar çağırmaz.

## Bir botun sesini seçin

Sesli okuma ve aramalar her zaman Gemini seslerini, dikte ise her zaman Whisper'ı kullanır; bu yüzden seçilecek bir hizmet yoktur.

1. **Bot profili** → **Ses** bölümünü açın.
2. İsteğe bağlı olarak bir **Ses kimliği** girin: Kore veya Puck gibi Gemini'nin yerleşik seslerinden biri. Kore için boş bırakın.
3. **Kaydet**'e dokunun.

## Sesli içerik oluşturan botlar

Bir bottan bir anlatım, bir seslendirme, bir podcast girişi veya bir sesle okunmuş bir mesaj isteyin; sesi kendisi oluşturabilir.

- Klip başına en fazla 4.000 karakteri Kore, Puck veya Charon gibi bir Gemini sesiyle konuşmaya dönüştürür. Daha uzun parçalar için birkaç klip oluşturur ve bunları bilgisayarında birleştirir.
- Ses botun yanıtının altında çalar. Botun bilgisayarı varsa orada kaydedilir ve [Kitaplık](/guide/library) içinde saklanır.
- Varsayılan otonomide bot, ses oluşturmadan önce size sorar.
- Sesli okumayla aynı konuşma hizmetini (OpenRouter'da Gemini 3.8 Flash-Lite TTS) kullanır ve [Kullanım](/guide/usage) içinde aynı şekilde sayılır. Casama Cloud'da kredilerden ödenir.

Müzik ve ses efektleri desteklenmez.

## Bir botu canlı arayın

Canlı aramalar ve telefon aramaları, çalışma alanının Google AI anahtarıyla veya çalışma alanında yoksa sunucunun kendi Google anahtarıyla **Gemini Live**'ı kullanır. Botun sesi Gemini'nin yerleşik seslerinden biridir (varsayılan olarak Kore).

1. Bir sohbette **Sesli arama başlat**'a (başlıktaki telefon simgesi) dokunun.
2. Bot telefonu açan biri gibi açar ve önce o konuşur: merhaba der, biliyorsa adınızla hitap eder ve ne yapabileceğini sorar. Ardından konuşun. **Sessize al** ve **Kapat**'ı bir telefon görüşmesindeki gibi kullanın.

Casama Cloud'da aramalar dahildir ve kredilerden ödenir; kredisi kalmayan bir çalışma alanı bunun yerine ödeme ekranını görür. Canlı arama anahtarı olmayan kendi sunucunuzda arama ekranı bunu **Google'dan ücretsiz anahtar alın** (Google AI Studio) ve **Google AI anahtarı ekle** (Google seçili olarak **Model anahtarları**'nı açar) seçenekleriyle belirtir. Anahtarları yalnızca sahipler ve yöneticiler ekleyebilir.

### Uygulamayı kullanırken aramayı sürdürün

Arama ekranından çıktığınızda arama devam eder. Geri gidin, sekme değiştirin, başka bir sohbet açın veya bir bağlantıya dokunun; arama sürer.

- **Telefonlarda** arama, her ekranın üzerinde yüzen, botun yüzünü taşıyan bir baloncuğa küçülür. Çevresindeki halka botun sesiyle titreşir ve aramanın süresi altında görünür.
  - İstediğiniz yere sürükleyin. En yakın kenara yapışır ve hangisi olduğunu hatırlar.
  - Aramaya dönmek için ona dokunun.
  - **Sessize al** ve **Aramayı bitir** için basılı tutun.
  - Üstü çizili mikrofon simgesi sessizde olduğunuzu gösterir. Turuncu bir nokta, botun bir şey için onayınıza ihtiyaç duyduğunu gösterir.
- **Geniş pencerelerde** (Mac, web ve kenar çubuklu yatay tabletler) arama bunun yerine kenar çubuğunun altına yerleşir: bot, süre, **Sessize al** ve **Aramayı bitir**. Aramayı açmak için tıklayın.
- Arama ekranının başlığında, geri gitmekle aynı işi yapan bir **Küçült** düğmesi vardır.
- Aramanın ait olduğu sohbet en üstte bir çubuk gösterir: "Ava ile aramada, dönmek için dokunun".
- Telefonda arama ekranı açıkken ekran açık kalır.

Aynı anda tek bir aramada olabilirsiniz. İkinci bir botu aramak **Ava ile arama bitirilip Max aransın mı?** diye sorar: **Bitir ve ara** ilk aramayı kaydeder ve ikincisini başlatır. Aynı botu yeniden aramak yalnızca onun aramasını açar. Bir arama sırasında bir bot sizi ararsa yanıtlamak önce mevcut aramayı bitirir; masaüstünde şeridin yanıt düğmesi **Bitir ve yanıtla** der.

### Bot bir arama sırasında bir şey üzerinde çalıştığında

Bir aramada daha büyük bir şey isteyin ("dişçiden randevu al", "cuma günü için uçuş bul"); bot bunu sohbette bir görev olarak başlatır ve sizinle konuşmaya devam eder.

- Görev çalıştığı sürece bir **Üzerinde çalışıyor** kartı ve botun adının altında bir şerit ("Üzerinde çalışıyor: uçuş bul · 0:42") kalır. İzlemek için şeride dokunun.
- Bir görev çalışırken veya sizi beklerken arama sessizlik nedeniyle kapanmaz.
- Görev bittiğinde, başarısız olduğunda veya size ihtiyaç duyduğunda bot, kimse konuşmuyorken size söyler. Onayınıza ihtiyaç duyarsa **İzin ver** ve **Şimdi değil** doğrudan kartında bulunur.
- **Çalışırken izleyin:** görev botun bilgisayarını kullandığında aramada ekranının küçük bir canlı görüntüsü belirir (geniş pencerelerde aramanın yanında). Ekranı tam boyutta görmek ve devralmak için ona dokunun; arama baloncukta devam eder ve baloncuğa dokunmak sizi geri getirir. Küçük görüntü saniyede bir güncellenir; video yalnızca tam boyutta açtığınızda başlar.
- Botun bu aramada başlattığı şeyi durdurmak için **"dur"**, ekranını görmek için **"göster"** deyin.
- Aramayı kapattıktan sonra aramanın kartı, aramada başlatılanları her birinin yaptıklarına bağlantıyla listeler.

### Aramadan sonra

Bir arama, sohbetinde her cümle için bir baloncuk yerine tek bir kart olarak görünür:

- **Ne hakkındaydı:** aramayı kapattıktan birkaç saniye sonra botun yazdığı bir ila üç cümlelik bir özet. 30 saniyeden kısa aramalar özet almaz.
- **Sonraki adımlar:** bundan sonra yapılacağı söylenen şeyler. **Yap**, birini normal bir sohbet isteği olarak bota verir; ✕ onu kaldırır. Siz dokunana kadar hiçbir şey başlamaz.
- **Aramada yapılanlar:** botun başlattığı görevler ve siz konuşurken yaptığı küçük işler; örneğin bir bilgiyi hatırlamak, bir hatırlatıcı kurmak veya bir şeye bakmak. Açmak için birine dokunun.
- **Döküm:** aramayı kart içinde kelimesi kelimesine okumak için **Döküm**'e dokunun. Uzun aramalar arama yapıp kopyalayabileceğiniz bir panelde açılır.
- **Geri ara**, botu aynı sohbette yeniden arar; böylece az önce konuştuklarınızı hatırlar. Arama koptuğunda veya botun aramasını kaçırdığınızda ana düğme budur.
- **⋯** aramanın tamamını kopyalar veya paylaşır ya da siler (kartı ve dökümünü).

Arama sürerken kartı, son söylenenle birlikte **Aramada** ve **Aramaya dön** gösterir. Bottan gelen cevapsız bir arama, neden aradığını belirten bir kart bırakır.

Özet, boş bir sohbetteki başlangıç istekleri gibi botun küçük modelinden biraz kullanır. Bir bot için kapatmak için: botun ayarları > **Ses** > **Aramaları özetle**.

### Ekran kapalıyken aramalar

Telefonu kilitlediğinizde veya uygulama değiştirdiğinizde arama bir telefon görüşmesi gibi devam eder.

- **iPhone:** arama her arama gibi yeşil hapta ve kilit ekranında görünür. Oradan veya AirPods ya da kulaklık düğmelerinizle sessize alın ve bitirin. (Apple'ın buna izin vermediği Çin anakarasında arama, kilit ekranı denetimleri olmadan arka planda yine devam eder.)
- **Android:** bir arama bildirimi botu, aramanın süresini, **Sessize al** ve **Aramayı bitir**'i gösterir. Aramaya dönmek için ona dokunun.
- **iPhone kilit ekranı ve Dynamic Island:** arama burada da bot, süre ve botun üzerinde çalıştığı şeyle görünür. iOS 17 ve sonrasında **Sessize al** ve **Aramayı bitir** bulunur; aramaya dönmek için dokunun.
- **Mac menü çubuğu:** menü çubuğu botun adını ve aramanın süresini gösterir. Menüsünün en üstünde **Sessize al**, **Aramayı bitir** ve **Aramayı göster** ile arama bulunur.
- **Başka bir arama gelirse** (bir telefon görüşmesi, FaceTime, Siri veya bir alarm): aramanız beklemeye alınır. Bot sessizce bekler ve siz döndüğünüzde devam eder. Bu sırada süre "Beklemede" gösterir.
- **Kulaklığı çıkarmak** aramayı hoparlöre aktarır; aramayı durdurmaz.
- **Ağ değiştirmek** (Wi-Fi'dan çıkmak) bir an "Yeniden bağlanıyor" gösterir, ardından arama devam eder.
- **Web'de** arama arka plandaki bir sekmede devam eder ve sekmenin başlığı süreyle birlikte "Aramada" gösterir.
- Uygulamayı kaydırıp kapatmak aramayı bitirir. Söylenenler zaten kaydedilmiştir.

Mevcut bir sohbetteki arama o sohbetin nasıl gittiğini bilir: bot açmadan önce son birkaç mesajını (yazılmış veya sesli; en fazla 20, yaklaşık 600 token, uzun olanlar kısaltılır) duyar; böylece kaldığınız yerden devam edebilirsiniz.

### Arama ekranı

Bot, arama için canlandırılmış Casama bulut maskotu olarak görünür. Maskot simgesi olmayan botlar lavanta rengi Casama bulutu olarak görünür.

- Siz konuşurken dinler: hafif bir gülümseme, göz kırpmalar, bakışlar ve bir baş sallama.
- O konuşurken ağzı oynar, biraz zıplar ve küresi titreşir. Sesiyle birlikte hafifçe büyür.
- Sessize aldığınızda soluklaşır, arama koparsa griye döner.
- Telefonlarda aramalar hoparlörden çalar. Ahizeye (**Telefon**) geçmek için ses düğmesine (**Hoparlör**) dokunun. Bluetooth veya kablolu kulaklık bağlıyken seçebilmeniz için onları listeler.
- **Altyazılar**, kürenin altında konuşmanın son birkaç satırını gösterir. Yalnızca küre için kapatın; seçim cihazda hatırlanır.
- Sistem ayarlarınızda hareketi azaltma açıksa maskot hareketsiz durur.

Bilmeniz gerekenler:

- Bot bir araç kullanmadan önce bunu söyler ("Hemen bakayım"); böylece arama sessizleşmez. Yaklaşık 12 saniyeden uzun süren bir araç sonucunu sohbete bırakır ve bot size haber verir.
- Her araç, altyazıların üstünde, ne hakkında olduğunu belirten sade sözcüklerle bir kart olarak görünür ("Web'de arıyor", "eğrelti otunu saksı değiştirmenin en iyi zamanı"). Çalışırken döner, bitince bir onay işareti gösterir ve sonra kapanır. Uzun süren kartlar saniyeleri sayar.
- Bir eylem onayınızı gerektirdiğinde kartı orada sorar: aramadan çıkmadan **İzin ver** veya **Şimdi değil**'e dokunun. Bot yanıtınızı duyar ve devam eder.
- Bot karakterinin başlangıcını (ilk 1.500 karakter) ve konuşmaya uygun küçük bir araç kümesini tutar: hafıza, bilgi, web araması, size notlar, hatırlatıcılar ve rutinler, talepler, kullanım ve cihaz verileriniz. Her araç çağrısı botun normal onaylarıyla çalışır. Bir eylem onayınızı gerektirirse bot size söyler ve siz onu uygulamada onaylarsınız.
- Bilgisayarını, dosyalarını, tarayıcıyı veya bağlı uygulamaları gerektiren daha büyük işler için bot görevi sohbette başlatır ve size söyler. Görev, botun tüm araçlarıyla arka planda çalışır ve sonuç sohbette görünür. Bir rutini değiştirmek veya silmek ve bir şeyi değişiklik için izlemek de aynı şekilde yapılır.
- Uzun bir aramada bot son birkaç dakikayı aklında tutar: yaklaşık beş dakikalık konuşmadan sonra en eski kısım düşer. Söylenen her şey yine sohbete kaydedilir.
- Botun belirli bağlı uygulama araçlarını canlı kullanmasına izin vermek için (örneğin siz konuşurken bir GitHub issue oluşturmak) botun ayarları → **Ses** → **Aramalardaki araçlar** bölümünü açın ve bunları işaretleyin. Eklediğiniz her araç her aramaya dahil olur ve her aramanın maliyetine biraz ekler; yalnızca sesle kullanacaklarınızı seçin.
- İki taraftan da bir dakika boyunca konuşma olmayan bir arama kendiliğinden biter; böylece unutulan bir arama çalışmaya devam etmez. Başlattığı bir görev hâlâ çalışıyorsa bekler.
- Bir arama en fazla bir saat sürer. Yaklaşık bir dakika önce bot yakında kapatması gerekeceğini söyler; bir saat dolunca vedalaşır, arama yeniden bağlanmadan kapanır ve olağan özet sohbete düşer.
- Çalışma alanınızın kredilerinden ödenen (veya kotalara ya da bütçelere tabi) bir aramada sunucu başlamadan önce kontrol eder (ve bir çalışma alanını aynı anda en fazla 3 açık ücretli aramayla sınırlar), ardından arama sırasında 20 saniyede bir kalan payı izler. Krediler, çalışma alanının günlük veya aylık harcama sınırı ya da botun günlük bütçesi bitmeden yaklaşık bir dakika önce bot sizi uyarır; sınıra ulaşıldığında nedenini açıklayan kısa bir veda eder, yeniden bağlanmadan düzgünce kapatır ve özeti sohbete gönderir. Bkz. [Canlı arama bir sınır yüzünden bittiğinde](/guide/limits#when-a-live-call-ends-for-a-limit).
- Bot da aramayı kapatabilir: hoşça kal veya "bu kadar" deyin, bot vedalaşır ve konuşmasını bitirince aramayı sonlandırır. Eski bir uygulama sürümü bunu yapamaz; bu yüzden bot sizden **Aramayı bitir**'e dokunmanızı ister.
- Gemini Live'da **Kullanım**, Gemini'nin bildirdiği token sayılarından aramanın gerçek maliyetini kaydeder; diğer aramalar dakika başına tahmin edilir.
- Sözünü kesebilirsiniz. Konuşmaya başladığınızda bot konuşmayı bırakır ve dinler.
- Aramanın dökümü siz konuşurken her konuşma sırasında sohbete kaydedilir; böylece uygulama kapanırsa veya çökerse hiçbir şey kaybolmaz. Uygulama arama ortasında giderse (kaydırılıp kapatılırsa, şarjı biterse, ağ tamamen giderse) sunucu bir dakika sonra aramayı bitirir ve gerçek süresini kaydeder.
- Botun masaüstünde tıklamak gibi ekran araçları arama sırasında sunulmaz.

## Uyandırma sözcüğüyle arama başlatın

Masaüstünde ve Android'de, seçtiğiniz bir botla canlı arama başlatmak için bir ifade söyleyin.

1. **Ayarlar** → **Uyandırma sözcüğü** bölümünü açın.
2. **Uyandırma sözcüğünü dinle**'yi açın.
3. **İfade**'yi ayarlayın: "hey casama" gibi iki veya üç sözcük.
4. **Bu botu ara**'yı seçin.

İlk seferde uygulama yaklaşık 18 MB'lık açık kaynaklı bir cihaz içi model indirir. Dinleme yalnızca Casama açıkken ve yalnızca cihazınızda yapılır. Arama başlayana kadar hiçbir şey hiçbir yere gönderilmez. Uyandırma sözcüğü siz aramadayken dinlemeyi bırakır ve arama bitince yeniden başlar.

## Bir bot sizi aradığında

<ReelEmbed id="c3" />

Bir bot, bir şey sizi rahatsız etmeye değdiğinde ve konuşmak bir mesajdan daha iyiyse sizi arayabilir. Cihazınız, botun adı ve nedeniyle normal bir arama gibi çalar.

| Cihaz            | Nasıl çalar                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | Uygulama kapalıyken bile sistem arama ekranı (CallKit)     |
| Android           | Uygulama kapalıyken bile tam ekran bir arama ekranı         |
| Masaüstü ve web   | Her ekranın üzerinde **Yanıtla** ve **Reddet** içeren bir çalma şeridi |

Yanıtladığınızda canlı arama aynı sohbette açılır ve önce bot konuşur. Kurallar:

- 45 saniye çalar. Yanıtlamazsanız nedenini içeren bir bildirim alırsınız.
- Sessiz saatleriniz geçerlidir. Sessiz saatlerde hiçbir şey çalmaz; bunlar bitince nedenini içeren bir bildirim alırsınız. Bkz. [Dikkat ve bildirimler](/guide/attention).
- Aynı anda sizin için yalnızca bir arama çalar.
- Tüm cihazlarınızda çalar. Birinde yanıtladığınızda veya reddettiğinizde diğerleri çalmayı bırakır. Bir iPhone yalnızca Casama arka planda çalışırken durur; aksi hâlde çalması kendiliğinden biter.
- Android'de, Android tam ekran çalmaları kapattığında **Kilit ekranında aramalar** Ayarlar → Uygulama bölümünde görünür. Bu olmadan arama bir bildirim olarak görünür; üzerindeki **Yanıtla** yine aramayı açar.
- Bot yalnızca adına çalıştığı kişiyi arayabilir.
- Botlar sizi toplamda günde en fazla 3 kez arayabilir ve aynı bot sizi yeniden aramadan önce 30 dakika bekler. Bu sınırlardan birini aşınca hiçbir şey çalmaz: nedenini içeren tek bir bildirim alırsınız ve bota neden arayamadığı söylenir.
- Hiçbir cihazınıza ulaşmayan bir çağrı (aramalar için kurulmuş telefon yok ve şerit için açık bilgisayar veya tarayıcı yok) iki sınıra da sayılmaz. Bota sizi çaldıracak hiçbir şeyin kurulu olmadığı söylenir; böylece bunu belirtebilir ve siz yine cevapsız arama bildirimi alırsınız.
- Çağrılar ve bildirimler telefonda oturum açmış hesaba gider. Oturumu kapatın, o telefon eski hesabın aramalarını almayı bırakır; başka biri olarak oturum açın, uygulamayı yeniden başlatmadan hemen yeni hesaba ulaşmaya başlar.
- Bir botun sizi hiç aramamasını sağlamak için botun ayarlarını açın ve **Beni arayabilir**'i kapatın. Bot bunun yerine bir bildirim gönderir.

Sunucunun sahibi arama ve çağrı sınırlarını yönetim konsolunda (**Hizmetler** → **Arama sınırları**) değiştirebilir; bkz. [Yapılandırma](/self-hosting/configuration).

### Telefon çaldırmak için sunucu kurulumu

Kendi sunucunuzda barındırıyorsanız telefonlar için sunucuda anlık bildirim kimlik bilgileri gerekir:

| Platform | Ayarlar                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (`.p8` anahtarı, satır içi veya dosya yolu), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (bir Firebase hizmet hesabı, JSON metni veya dosya yolu)                     |

`APNS_VOIP_TOPIC` varsayılan olarak `ai.casama.app.voip` değerini alır. Bunlar olmadan masaüstü ve web, uygulama açıkken yine şerit üzerinden çalar. Bkz. [Yapılandırma](/self-hosting/configuration).

## Sınırlar

- Canlı aramalar yalnızca Gemini Live üzerinde çalışır; diğer gerçek zamanlı ses sağlayıcıları desteklenmez.
- Gemini Live'da bot kendini duyuyor gibi görünüyorsa masaüstü bilgisayarlarda kulaklık kullanın: yankı engelleme cihaza bağlıdır.
- Uyandırma sözcüğü iOS'te veya web'de kullanılamaz; Android'de ise yalnızca uygulama açıkken dinler.
- Botlar henüz bir işletme gibi başka numaraları arayamaz.
- Sağlayıcı bağlantıları her sağlayıcının herkese açık dokümanlarını izler ve henüz her canlı sağlayıcıyla değil, benzetimlerle test edilmiştir.

## İlgili

- [Sohbet](/guide/chat)
- [Dikkat ve bildirimler](/guide/attention)
- [Otonomi ve onaylar](/guide/autonomy)
- [Kullanım ve bütçeler](/guide/usage)
- [Sınırlar](/guide/limits)
- [Sohbet uygulamaları](/guide/chat-apps)
