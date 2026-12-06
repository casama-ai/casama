# Gizlilik ve güvenlik

Sohbetleriniz, hafıza kayıtlarınız ve dosyalarınız size aittir. Bu sayfa verilerinizi nasıl dışa aktaracağınızı, hesabınızı nasıl sileceğinizi, çalıştırma geçmişinin ne kadar süre tutulacağını nasıl belirleyeceğinizi, çalışma alanı içeriğini nasıl şifreleyeceğinizi ve oturumunuzu nasıl koruyacağınızı anlatır. Casama'nın bir modele veya başka bir yere asla göndermediklerini de açıklar.

<ReelEmbed id="g7" />

## Canlı kartlar

Hava durumu, fiyat, kur ve diğer canlı kartlar herkese açık veri hizmetlerinden yalnızca sorgulanan şeyi ister (yaklaşık bir kilometreye yuvarlanmış bir yer, bir hisse kodu, bir para birimi, bir kelime; uçak biletleri için yerler, tarihler ve yolcu sayısı; bir kargo için takip numarası); adınızı, hesabınızı veya sohbetinizi asla istemez. Bir fiyat takibi, bitene kadar yolculuğu ve son fiyatı Casama'nın sunucusunda tutar ve kontroller yalnızca yolculuğu gönderir. Bir bilet kartı bağlantılarının satış ortaklığı bağlantısı olduğunu söylediğinde **Rezervasyon yap** önce satış ortaklığı ağının bağlantısını açar; böylece rezervasyon sitesi açılmadan önce o ağ dokunuşu görür. **Aviasales'te karşılaştır** da aynı şekilde çalışır: satış ortaklığı ağının bağlantısını yolculukla (yerler, tarihler, yolcular ve kabin) açar, ardından Aviasales'i. Kartlar için ana şehriniz (**Ayarlar > Kartlar**) bir adres değil, bir şehirdir. Bkz. [Canlı kartlar](/guide/live-cards).

## Bildirin veya engelleyin

Bir botun yanıtı zararlıysa ona uzun basın (veya bilgisayarda sağ tıklayın) ve **Yanıtı bildir**'i seçin. Ekibinizle paylaşılan bir botu profilinden, bir galeri öğesini sayfasından ve bir kişiyi **Ayarlar > Kişiler** bölümünden de bildirebilirsiniz. Bildirimler, sunucuyu işleten kişilere gider; onlar her birini inceler ve içeriği kaldırabilir veya bir çalışma alanını askıya alabilir.

Bir kişiyi **engellemek** için **Ayarlar > Kişiler** bölümünde ona dokunun. Engellenen kişiler sizi bir çalışma alanına davet edemez; birini bildirmek de onu engeller. Engellemeleri **Ayarlar > Gizlilik > Engellenen kişiler** bölümünde görün ve geri alın.

## Verilerinizi dışa aktarın

1. **Ayarlar**'ı açın ve **Oturum açma ve güvenlik** altında **Gizlilik**'e dokunun.
2. **Verileriniz** altında **Verilerimi dışa aktar**'a dokunun.
3. ZIP dosyasını kaydedin veya paylaşın. Uygulama boyutuyla birlikte **Dışa aktarma hazır** gösterir.

CLI'den:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

Dışa aktarma sizin izinlerinizle oluşturulur; bu yüzden tam olarak sizin görebildiklerinizi içerir. `account.json`, `workspaces.json` ve her çalışma alanı için botlar, sohbetler, mesajlar, ekler, çalıştırmalar ve olayları, onaylar, hafıza kayıtları, beceriler, rutinler, talepler, bilgisayarlar, kontrol noktaları, bağlantılar, kullanım, fatura kayıtları, üyeler ve denetim kaydı için JSON dosyaları içeren bir klasör bulunur.

Gizli değerleri, model anahtarlarını, token karmalarını, cihaz bildirim token'larını, hafıza vektörlerini veya ses kayıtlarını asla içermez. Gizli bilgiler ve anahtarlar yalnızca adlarıyla görünür.

Dışa aktarma, botların [Kitaplık](/guide/library) içinde yaptıklarını (sayfalar, resimler ve saklanan dosyalar gibi) içermez. Bunları Kitaplık'tan açın veya indirin. Tek bir sohbeti saklamak için onu ayrıca Markdown veya JSON olarak dışa aktarın (`GET /v1/conversations/{id}/export`).

## Hesabınızı silin

1. **Ayarlar → Gizlilik** bölümünü açın.
2. **Tehlikeli bölge** altında **Hesabımı sil**'e dokunun.
3. Onaylamak için e-posta adresinizi yazın.

Her yerde aynı anda oturumunuz kapatılır, cihazlarınız anlık bildirim almayı bırakır ve uygulama verilerinizin silineceği tarihi gösterir. CLI'den:

```sh
casama account delete --confirm ana@example.com
```

### Neler silinir

| Ne | Ne zaman |
| --- | --- |
| Oturumlarınız, bildirim cihazlarınız ve paylaşılan cihaz verileri | Hemen |
| Web'de ödediğiniz planların yenilemeleri | Hemen (bkz. [Ücretli planlar](#paid-plans)) |
| Tek sahibi olduğunuz çalışma alanları; botları, sohbetleri ve bilgisayarlarıyla (bilgisayar anlık görüntüleri dahil) | Bekleme süresinden sonra |
| Hesabınız | Bekleme süresinden sonra |
| Başka bir sahibi olan çalışma alanlarındaki üyeliğiniz | Bekleme süresinden sonra; çalışma alanı ve verileri kalır |

Bekleme süresi sunucu tarafından `ACCOUNT_DELETION_GRACE_DAYS` ile belirlenir (0 ile 30 gün arası, varsayılan 7). Onay ekranı kesin tarihi gösterir.

::: warning
Tek sahibi olduğunuz bir çalışma alanı, başkaları kullanıyor olsa bile hesabınızla birlikte silinir. Henüz başka birini sahip yapmak için bir ekran yoktur; bu yüzden çalışma alanının kalması gerekiyorsa önce yardım isteyin.
:::

### Ücretli planlar

- **Web'den satın alınan planlar sizin için iptal edilir.** Bu, yalnızca sizin sahip olduğunuz çalışma alanlarını ve e-posta adresinize faturalanan diğer planları kapsar. Plan yenilenmez ve ücretsiz deneme ücretli bir aboneliğe dönüşmez. Önceden yapılmış ödemeler iade edilmez. Hâlâ başarısız olan veya beklemede olan bir ödeme hemen iptal edilir.
- **App Store'dan veya Google Play'den satın alınan planlar, siz orada iptal edene kadar ücret almaya devam eder.** Bunları yalnızca siz iptal edebilirsiniz. Hesabınızı silerken hangilerinin hâlâ yenilendiği bir bağlantıyla size söylenir ve onay e-postası bunu tekrarlar: [App Store abonelikleri](https://apps.apple.com/account/subscriptions) veya [Google Play abonelikleri](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Bu liste yalnızca sizin sahip olduğunuz çalışma alanlarını kapsar; bu yüzden paylaşılan bir çalışma alanı için plan satın aldıysanız mağazanızı da kontrol edin.

Silme işlemini onaylayan ve verilerinizin silineceği tarihi belirten bir e-posta alırsınız.

## Resimler

Profil fotoğrafları ve botların resimleri cihazınızda kırpılır. Sunucu bunları saklamadan önce meta verilerini (kamera, fotoğrafın çekildiği yer) kaldırır ve yalnızca her yeni resimde değişen ve yalnızca profili veya botu görebilen kişilere verilen bir adresten sunar. Bir bot son beş resmini ve en yeni ikisinin kırpılmamış kopyalarını (**Yeniden kırp** için) saklar; bunlar botla birlikte silinir. Bkz. [Botunuza bir resim verin](/guide/bots#give-your-bot-a-picture).

## Etkin olmayan hesaplar

30 gün boyunca kimsenin kullanmadığı bir çalışma alanı dinlenmeye geçer: rutinleri, takipleri, planlanmış eşitlemeleri ve e-postayla tetiklenen çalıştırmaları duraklar, hiçbir şey silinmez. Bir üye Casama'yı açtığında, biri bağlı bir sohbet uygulamasında bota mesaj gönderdiğinde veya çalışma alanı API anahtarı kullanıldığında uyanır. Rutinler telafi çalıştırması olmadan bir sonraki zamanlarından devam eder. Bir botun adresine gelen posta, botun izin verilen gönderenlerinden geliyorsa ve gönderenin alan adı bunu doğruluyorsa kullanım sayılır; bu, botun yanıt verip vermeyeceğine karar veren kontrolün aynısıdır. Kendi hesabınızın adresinden gelen posta, sizin Casama'yı kullandığınız anlamına gelir. Yabancılardan gelen veya doğrulanmamış posta asla sayılmaz; çalışma alanı dinlenirken saklanır ama hiçbir şey başlatmaz.

Sonraki iki adım veri kaldırır. 6 ay kullanılmadıktan sonra çalışma alanının bilgisayarlarının kayıtlı dosyaları kaldırılır (bilgisayarın kendisi kalır ve sıfırdan başlar). Kişi 12 ay Casama'yı kullanmadıktan sonra (hiç ödeme yaptıysa 24 ay) hesap normal hesap silme süreciyle kaldırılır; ardından oturum açmanın silmeyi iptal ettiği 7 günlük bir bekleme süresi gelir.

Kendi sunucunuzda her şey varsayılan olarak **Kapalı**'dır. Sunucu sahibi her adımı **Yönetim → Genel bakış → Etkin olmayan hesaplar** bölümünde **Kapalı**, **Raporla** veya **Açık** olarak ayarlar. **Raporla** yalnızca neler olacağını sayar ve kart rakamları gösterir. **Yönetim → Kullanıcılar** her hesabın durumunu gösterir ve bir **Koru** anahtarı içerir. **Açık** olarak ayarlanan bir adım, sahip **Kural hakkında herkese e-posta gönder**'e bastıktan ancak 14 gün sonra uygulanır. İş her gün UTC 04:05'te çalışır.

Ücretli çalışma alanlarına, etkin ücretsiz plan haklarına, süresi dolmamış satın alınmış kredilere, Casama üzerinden satın alınmış bir alan adına sahip hesaplara, sunucu yöneticilerine, **Koru** olarak işaretlenmiş hesaplara, galeri öğelerinin yazarlarına ve açık bir içerik bildirimi olan çalışma alanlarına asla dokunulmaz.

## Çalıştırma geçmişinin saklanması

Her çalıştırma bir olay zaman çizelgesi tutar: araç çağrıları, çıktılar ve hatalar. Ne kadar süre tutulacağını çalışma alanı sahipleri ve yöneticiler seçer.

1. **Ayarlar → Gizlilik** bölümünü açın.
2. **Çalışma alanı** altında **Çalıştırma geçmişini sakla**'yı ayarlayın: 30, 90, 180, 365 veya 730 gün.

Varsayılan 180 gündür. Daha eski çalıştırma olayları her gün otomatik olarak silinir. API üzerinden 7 ile 3650 gün arasında herhangi bir değer ayarlayabilirsiniz (`run_event_retention_days`).

Bir botun [e-posta adresine](/guide/bot-email) gelen posta sohbet içeriği gibi saklanır: aynı şekilde mühürlenir, çalışma alanıyla birlikte silinir ve asla analiz için kullanılmaz. Yabancılardan gelen postaların süresi 30 gün sonra dolar. Bir adresi bırakmak postalarını 30 gün sonra siler; botu, çalışma alanını veya hesabı silmek de onları diğer verilerle birlikte siler.

## Çalışma alanı içeriğini şifreleyin

Çalışma alanı sahipleri, çalışma alanına ait bir anahtarla içeriği veritabanında saklanmadan önce şifreleyebilir.

1. **Ayarlar → Çalışma alanı ayarları** bölümünü açın.
2. **İçeriği şifrele** altında **Aç**'a dokunun ve onaylayın.

Mevcut içerik arka planda şifrelenirken durum **Açılıyor: zaten saklananlar şifreleniyor** gösterir, ardından **Açık, sunucunun anahtarıyla** veya **Açık, AWS KMS ile** gösterir. Kapatmak her şeyin şifresini aynı şekilde çözer, ardından artık hiçbir şey kullanmadığında anahtarı siler.

Şifrelenenler: mesajlar, çalıştırma olayı ayrıntıları, hafıza kayıtları, sohbet özetleri, talepler ve yorumları, sayfalar (sürümleriyle) ve bilgi metinleri.

Açıkken neler değişir:

- Birebir kelime araması artık şifreli içerikteki metinle eşleşmez. Başlıklar ve adlar yine eşleşir; hafıza ve bilgi araması da anlama göre çalışmaya devam eder.
- Çalışma alanı silinirse anahtarı yok edilir ve içerik kurtarılamaz.
- Herhangi bir anahtarı saklamanız veya kopyalamanız gerekmez. Casama çalışma alanının anahtarını oluşturur ve sunucunun anahtarıyla sarar.

Döndürmek için **Anahtarı döndür**'e dokunun. Bu, çalışma alanı anahtarını sunucunun mevcut anahtarıyla yeniden sarar; içerik okunabilir kalır ve hiçbir şey yeniden şifrelenmez.

Veritabanının bir kopyasının sızdığını düşünüyorsanız anahtarı döndürmek yetmez: kopyaya ve eski sunucu anahtarına sahip olan biri onu yine açabilir. Bunun yerine bir sahip çalışma alanının anahtarını API üzerinden değiştirebilir (`POST /v1/orgs/{id}/encryption/replace-key`). Yeni içerik yeni anahtarı hemen kullanır, mevcut içerik ise arka planda ona taşınır; bu sırada her şey okunabilir kalır. Bu işlem çalışma alanı üyelerinin Hakkınızda anahtarlarını da değiştirir. Kendi sunucunuzda sunucu sahibi sunucudaki tüm anahtarları tek seferde değiştirebilir. Uygulamada bunun için henüz bir düğme yoktur.

::: tip Kendi sunucunuzda barındırma
Şifreleme için sunucuda `CONTENT_ENCRYPTION_KEY` (32 bayt, base64) veya bir AWS KMS anahtarı gerekir. `install.sh` yeni kurulumlar için anahtarı oluşturur, eski kurulumlarda ise bir sonraki çalıştırılışında doldurur. Anahtar yoksa ayar **Kullanılamıyor: bu sunucuda şifreleme anahtarı ayarlanmamış** der. Bkz. [Yapılandırma](/self-hosting/configuration).
:::

## İki adımlı oturum açma

İki adımlı oturum açma, her oturum açışınızda bir doğrulama uygulamasından 6 haneli bir kod ister.

1. **Ayarlar → İki adımlı oturum açma** bölümünü açın.
2. **Bir doğrulama uygulaması kur**'a dokunun.
3. QR kodunu bir doğrulama uygulamasıyla (1Password, Google Authenticator veya Authy gibi) tarayın ya da **Kurulum anahtarı**'nı yazın.
4. **6 haneli kod**'u girin ve **Doğrula**'ya dokunun.

**Başka bir doğrulama uygulaması ekle** ile birden fazla doğrulama uygulaması ekleyebilir, her birini yeniden adlandırabilir veya kaldırabilirsiniz. Tek doğrulama uygulamanızı kaldırmak iki adımlı oturum açmayı kapatır.

Parolanızı girdikten sonra uygulama, başka bir şeyden önce **Kodunuzu girin** diye sorar. CLI de kodu sorar veya `casama login --code` ya da `CASAMA_2FA_CODE` ortam değişkeninden alır.

Çalışma alanları, sahipler ve yöneticiler için iki adımlı oturum açmayı zorunlu tutabilir. Bkz. [Çalışma alanları ve ekipler](/guide/workspaces#require-two-step-sign-in-for-admins).

## Geçiş anahtarları

Geçiş anahtarı, parola veya e-posta olmadan Face ID, parmak izi veya ekran kilidinizle oturum açmanızı sağlar.

1. **Ayarlar**'ı açın ve **Oturum açma ve güvenlik** altında **Geçiş anahtarları**'na dokunun.
2. **Geçiş anahtarı ekle**'ye dokunun ve cihazınızın yönergelerini izleyin.

Her telefon, bilgisayar veya parola yöneticisi kendi geçiş anahtarını tutar. **Başka geçiş anahtarı ekle** ile daha fazlasını ekleyin; her birini yeniden adlandırın veya kaldırın.

## Uygulama kilidi

Uygulama kilidi, Casama açıldığında ve bir süre uzak kaldıktan sonra kilidini açmanızı ister; böylece kilidi açık telefonunuzu tutan veya bilgisayarınızın başına oturan biri sohbetlerinizi okuyamaz.

1. **Ayarlar**'ı açın ve **Oturum açma ve güvenlik** altında **Uygulama kilidi**'ne dokunun.
2. **Casama'yı kilitle**'yi açın ve doğrulamayı bir kez geçin.

Kilidi neyin açtığı cihaza bağlıdır:

| Cihaz | Kilit açma yöntemi |
| --- | --- |
| iPhone ve iPad | Face ID, Touch ID veya parolanız |
| Android (9 ve sonrası) | Parmak iziniz, yüzünüz veya ekran kilidiniz |
| Mac | Touch ID veya Mac'inizin parolası |
| Windows | Windows Hello |
| Linux, Android 8 ve ekran kilidi olmayan cihazlar | Seçtiğiniz 6 haneli bir PIN |
| Web | [Geçiş anahtarlarınızdan](#passkeys) biri (Casama bir tane eklemeyi önerir) |

**Şu süreden sonra kilitle**, Casama yeniden sormadan önce ne kadar süre uzakta kalabileceğini belirler: **Hemen**, 1, 5 veya 15 dakika ya da 1 saat. Uzakta olmak, arka planda veya simge durumunda olmak demektir; bilgisayarda ayrıca diğer uygulamaların arkasında kalmak ya da bilgisayar uyurken veya ekranı kilitliyken de geçerlidir.

Kilit açıkken:

- Uygulama değiştirici sohbetleriniz yerine düz bir kapak gösterir. Android 13 ve sonrasında Son kullanılanlar da öyle yapar. Android'de ayrıca Casama'yı ekran görüntülerinin, ekran kayıtlarının ve ekran paylaşımının dışında tutan **Ekran görüntülerini engelle**'yi açabilirsiniz.
- Oturumunuz uygulamanın ayar dosyası yerine cihazın anahtar zincirinde tutulur.
- Bağlantılar, paylaşımlar ve bildirim dokunuşları yine sayfalarını açar; sayfa siz kilidi açınca görünür. Aramalar yine çalar ve kilit ekranı bekleyen bir arama olduğunu söyler.
- Mac'in çentiği, menü çubuğu ve Windows ile Linux'taki sistem tepsisi hiçbir şey göndermez veya istekleri yanıtlamaz. **İzin ver**, **Reddet** ve bir bota soru sormak bunun yerine Casama'yı açar. **Durdur** yine çalışır.
- Telefonun Kilitli Ekranında ve bildirimlerde İzin ver ve Reddet, eskisi gibi yine Face ID, parolanız veya ekran kilidi gerektirir.
- [Araç takımları](./widgets) yalnızca sayıları, bot adlarını ve saatleri gösterir; Ayarlar → Araç takımları bölümünde **Araç takımlarında ayrıntıları göster**'i açmadığınız sürece düğmeleri Casama'yı açar. Bir **Tuval** araç takımı yalnızca her tuvalin adını ve botunu gösterir.
- [Saatiniz](./apple-watch), Ayarlar → Saat bölümünde **Saatte ayrıntıları göster**'i açana kadar botların yazdıklarını değil, yalnızca sayıları ve bot adlarını gösterir. Saatin kendine ait bir anahtarı vardır; düşük ve orta riskli istekleri yanıtlayabilir, daha üstünü yanıtlayamaz; bu anahtarı Ayarlar → Saat bölümünden kaldırın.

Kilit açılamıyorsa (cihazın parolasını kaldırdıysanız veya PIN'i beş kez yanlış girdiyseniz) kilit ekranında **Oturumu kapat**'a dokunun ve yeniden oturum açın. Kilit ekranından oturumu kapatmak o cihazda kilidi kapatır. Kilit tek bir cihazdaki tek bir hesaba aittir: aynı cihazda oturum açan başka biri kilit kapalı olarak başlar.

Kilit o cihazdaki Casama'yı kapsar. Uygulamanın sohbetlerinizin çevrimdışı kopyasını şifrelemez ve cihazınızın kendi ekran kilidinin yerini tutmaz.

### Riskli eylemleri onaylama

**Riskli eylemleri onayla** açıkken (varsayılan; uygulama kilidi açık olsun olmasın) Casama şunlardan önce kilidi yeniden açmanızı ister:

- hesabınızı silmek veya verilerinizi dışa aktarmak,
- bir yapay zeka uygulaması anahtarı, Casama Link anahtarı veya bot bağlantısı oluşturmak,
- faturalandırma portalını açmak veya ek koltukları değiştirmek,
- çalışma alanının şifreleme anahtarını döndürmek,
- yüksek riskli bir isteğe izin vermek (reddetmek hiçbir zaman sormaz),
- bir bilgisayarın kontrolünü almak.

Cihazda sorulacak bir şey yoksa (ekran kilidi, PIN veya web'de geçiş anahtarı yoksa) bunlar kontrol olmadan gerçekleşir. Mac'in çentiğinden veya sistem tepsisinden izin verilen yüksek riskli bir istek Casama'da açılır; böylece kontrol orada yapılır.

### Yanıt metnini gizle

Aynı sayfadaki **Yanıt metnini gizle**, yanıt bildirimlerinin hangi botun yanıt verdiğini sözlerini göstermeden söylemesini sağlar. **Ayarlar → Bildirimler** bölümündeki anahtarın aynısıdır ve tüm cihazlarınıza uygulanır.

Çalışma alanları uygulama kilidini zorunlu tutabilir. Bkz. [Çalışma alanları ve ekipler](/guide/workspaces#require-the-app-lock).

## Siri ve Spotlight

**Bir sonraki uygulama güncellemesiyle geliyor.** Mağazalardaki uygulamalarda henüz Siri ve Spotlight yok.

iPhone'da veya Mac'te Siri bir bota soru sorabilir, bir rutin çalıştırabilir ve sizi neyin beklediğini söyleyebilir (bkz. [Sohbet](/guide/chat#siri)). iOS 27 ve macOS 27'de ayrıca bir bota mesaj gönderebilir veya taslak yazabilir, Casama'da arama yapabilir ve bir sohbet açabilir. Siri'nin sesli okuduğu şey Casama'dan çıkar: Apple'ın Siri ve Apple Intelligence hizmetleri botun yanıtını Siri'nin söylediği her şey gibi işler. Siri önce cihazın kilidini açmanızı ister.

- Sesle gönderdiğiniz bir mesaj, yazdığınız her mesaj gibi bota gider.
- Uygulama kilidi veya **Yanıt metnini gizle** açıkken Siri hangi botun yanıt verdiğini söyler, ne dediğini asla söylemez. Uygulama kilidi açıkken Siri hiçbir şey göndermez: bunun yerine Casama kilit ekranının arkasında açılır.
- **Ayarlar → Gizlilik → Spotlight ve Siri'de göster** (varsayılan olarak açık), Spotlight'ın ve Siri'nin bu cihazda botlarınızı, rutinlerinizi ve sohbetlerinizi adlarıyla bulmasını sağlar. Yalnızca bot adları, rutin adları ve sohbet başlıkları eklenir, bir sohbette söylenenler asla eklenmez. Uygulama kilidi açıkken hiçbir şey eklenmez; bu yüzden Siri sesle mesaj göndermek için botlarınızı bulamaz. Oturumu kapattığınızda, çalışma alanı değiştirdiğinizde veya anahtarı kapattığınızda liste boşaltılır.

## Herkese açık bağlantılar

Herkese açık bir bağlantıyla paylaştığınız her şey, bağlantıya sahip herkes tarafından oturum açmadan açılabilir. Buna Kitaplık öğeleri, sayfalar ve salt okunur sohbet bağlantıları dahildir. Herkese açık bir sohbet bağlantısı sohbeti başlatan kişinin gördüğü gibi gösterir ve ekleri sunmadan adlarıyla listeler. Kişisel cihaz verilerinizi içeren bir sohbet herkese açık yapılamaz.

Kitaplık öğeleri ve sohbetler için bir şeyi yeniden herkese açık yapmak yeni bir bağlantı verir ve eski bağlantı çalışmayı bırakır. Herkese açık sayfalar ve Kitaplık öğeleri herkesin onları bildirmesine izin verir. Üç farklı kişiden bildirim gelince öğe, sunucunun sahibi inceleyene kadar gizlenir. Bkz. [Paylaşım](/guide/sharing) ve [Kitaplık](/guide/library).

## Modellerin asla görmedikleri

- **Gizli bilgiler.** Botlar gizli bilgilere `{{secret:NAME}}` gibi yer tutucularla başvurur. Casama gerçek değeri yalnızca model çağrıyı yazdıktan sonra, istek gizli bilginin izin verdiği bir sunucuya gittiğinde doldurur. İki adımlı doğrulama tohumları yalnızca kod üretir. Bilinen gizli değerler, herhangi bir şey modele, çalıştırma zaman çizelgesine veya günlüklere ulaşmadan önce `[secret:NAME]` ile değiştirilir.
- **Model anahtarları ve bağlantı token'ları.** Bunlar sunucunun kasasında kalır ve bot tarafından değil, sunucu tarafından kullanılır.

Casama'nın güvenilmeyen içeriği nasıl ele aldığı için bkz. [Otonomi, onaylar ve eylem kuralları](/guide/autonomy#untrusted-content).

## Çalıştırma izleme

Her çalıştırma, çalıştırma zaman çizelgesinde **Kopyala** ile gösterilen bir izleme kimliği alır. Sunucu bir OpenTelemetry toplayıcısı çalıştırıyorsa her çalıştırma, model adımı ve araç çağrısı; model, token sayıları, maliyet, araç adı, risk ve sonuçla birlikte bir span olur. Span'ler asla istem, mesaj, argüman veya sonuç taşımaz.

Kendi sunucunuz, hata ayıklama için model çağrılarını Langfuse'a da gönderebilir. Bunlar, gizli bilgiler ve model anahtarları çıkarılmış olarak model girdisini ve çıktısını içerir. Çalışma alanları [API](/develop/api) üzerinden `llm_tracing` çalışma alanı ayarıyla bunun dışında kalabilir.

## Telemetri ve kullanım analizi

- **Kullanım sinyali:** varsayılan olarak kapalıdır. Kendi sunucunuz, sahibi `TELEMETRY=on` ayarlamadıkça yalnızca [lisans yenilemesini](/self-hosting/what-goes-home) gönderir. Bu ayarlanırsa haftada bir kez ayrıca rastgele bir sunucu kimliği, Casama sürümü ve son 7 günde etkin olan bot ve kullanıcı sayısını gönderir. Başka hiçbir şey göndermez. Yönetim konsolu açık olup olmadığını gösterir.
- **Ürün analizi:** Casama Cloud'da resmî uygulama ve sunucu, uygulamayı geliştirmek için kullanım ölçümlerini (ekran görüntülemeleri, kilometre taşlarının tamamlanması, günlük etkinlik özetleri) PostHog'a, aynı olayları ise (çalışma alanı özetleri olmadan) Google Analytics 4'e kaydeder. Google Analytics reklam kimlikleri, Google Signals veya reklam kişiselleştirmesi olmadan çalışır. Tek bir anahtar ikisini de kapsar: istediğiniz zaman **Ayarlar → Gizlilik → Kullanım verilerini paylaş** bölümünden çıkabilirsiniz. Kendi sunucunuzda ürün analizi, sunucu sahibi açıkça `PRODUCT_ANALYTICS=on` ayarlayıp PostHog veya Google Analytics anahtarları sağlamadıkça tamamen kapalıdır (`ANALYTICS_PROVIDERS` hangisinin kullanılacağını seçer).
- **Kim sayılır:** bir kişi yalnızca hesap kimliğiyle, yalnızca Casama Cloud'da ve yalnızca anahtarı açıkken tanımlanır. Çalışma alanı yöneticileri de **Ayarlar → Gizlilik → Bu çalışma alanı için kullanım verileri** bölümünden bütün bir çalışma alanı için kullanım verilerini kapatabilir. Otomatik işler (rutinler, takipler, sohbet uygulamaları) çalışma alanı başına sayılır, asla etkin bir kişi olarak sayılmaz. Hesabınızı silmek analiz verilerinizi de siler.
- **Başkasının sunucusunda:** kendi sunucusunda barındırılan bir sunucuya bağlı resmî uygulama, çökme raporlarını ve günde bir kez anonim bir "uygulama bugün kullanıldı" sinyalini gönderir. Ekran yok, olay yok, hesap kimliği yok.
- **Hata raporları:** Bir uygulama çökme raporlarını aynı anda tek bir hizmete gönderir: Sentry, PostHog ya da resmî iOS, Android, Wear OS ve macOS uygulamalarında Firebase Crashlytics (Apple Watch ve tarayıcı uzantısı Sentry kullanır, uzantıda PostHog da kullanılabilir). Hangisinin kullanılacağı bir uygulama güncellemesi olmadan değişebilir; raporların kendisi aynı kalır ve hesap kimliğinizi içermez. Raporlar asla mesaj metni, istem, gizli bilgi, kişisel cihaz verisi, tarayıcı sayfası URL'si veya e-posta adresi taşımaz. **Kullanım verilerini paylaş**'ı (veya saatinizde ya da tarayıcı uzantısında **Çökme raporlarını paylaş**'ı) kapatmak çökme raporlarını da durdurur ve henüz gönderilmemiş Crashlytics raporlarını siler. Kendi derlediğiniz sürümler, kendi anahtarlarınızı yapılandırmadığınız sürece hiçbir şey göndermez.
- **Casama'nın web siteleri:** casama.ai, bu dokümanlar, galeri ve web uygulamasının sayfası betik hatalarını Sentry'ye gönderir: hata, sorgu kısmı olmadan sayfa adresi ve tarayıcınız. Bir sayfa bozulana kadar hiçbir şey yüklenmez, cihazınızda hiçbir şey saklanmaz ve tarayıcınız Do Not Track veya Global Privacy Control gönderdiğinde hiçbir şey gönderilmez.

## Reklamlarımızı ölçme

Casama kendi reklamını Meta'nın Facebook ve Instagram'ında yapar. Casama, Casama içinde asla reklam göstermez. Hangi reklamların işe yaradığını öğrenmek için Casama Cloud'un sunucusu, bu reklamlardan birinden gelen biri bekleme listesine katıldığında, hesap oluşturduğunda, Casama'yı kullanmaya başladığında, deneme başlattığında veya ödeme yaptığında Meta'ya bildirir. Kuralların tamamı [gizlilik politikasında](https://casama.ai/privacy#ads) yer alır.

- **Meta'nın aldıkları:** adımın adı ve zamanı, ödeme içinse tutarı ve para birimi. Web sitesi ziyareti için ayrıca reklamın tıklama kimliği (`fbclid`), IP adresi ve tarayıcı. iPhone, iPad ve Android uygulamaları için Meta'nın uygulamaya ait anonim kimliği ile uygulama ve cihaz bilgileri; Android'de ayrıca Google Play'in yükleme yönlendiricisi ve anahtar açıkken Meta'nın SDK'sı üzerinden reklam kimliği; iPhone ve iPad'de, reklam tanımlayıcısı yalnızca siz izlemeye izin verdikten sonra Meta'nın SDK'sı üzerinden.
- iPhone, iPad ve Android uygulamalarındaki **Meta'nın SDK'sı** yalnızca yüklemeleri ve uygulama açılışlarını bildirir.
- **iPhone ve iPad önce sorar.** İlk kurulum ekranlarından sonra uygulama bir kez Apple'ın izleme sorusunu gösterir. Meta'nın SDK'sı yalnızca **İzin Ver**'den sonra çalışır ve sunucu ancak o zaman adımlarınızı Meta'ya bildirir. **Uygulamadan İzlememesini İste**'den sonra (veya yanıt vermezseniz) sizinle ilgili hiçbir şey hiçbir yoldan Meta'ya gitmez. Uygulama yine de yüklemesini yalnızca anonim toplamlar veren Apple'ın SKAdNetwork'üne bildirir. Yanıtı Ayarlar uygulamasından değiştirin (Casama → İzlemeye İzin Ver); Casama'daki **Ayarlar → Gizlilik → İzlemeye izin ver** bunu gösterir.
- **Meta'nın asla almadıkları:** adlar, e-posta adresleri (karma hâlinde olsun olmasın), sohbetler, dosyalar, bot veya çalışma alanı içeriği, cihaz verileri, sağlık verileri veya Google kullanıcı verileri.
- **Meta'ya hiçbir şey gitmediği durumlar:** AEA, Birleşik Krallık ve İsviçre'de; İzin Ver olmadan iPhone ve iPad uygulamasından; Mac, Windows, Linux ve saat uygulamalarından ve tarayıcı uzantısından; kendi sunucusunda barındırılan sunuculardan ve topluluk sürümlerinden; bir tarayıcı Global Privacy Control veya Do Not Track gönderdiğinde.
- **Anahtar:** **Ayarlar → Gizlilik → Reklamlarımızı ölçmeye yardım et**, yasaların izin verdiği yerlerde varsayılan olarak açıktır. **Kullanım verilerini paylaş**'ı kapatmak bunu da kapatır; bir çalışma alanı yöneticisinin çalışma alanı için kullanım verilerini kapatması da öyle.
- **casama.ai** yine çerez yerleştirmez ve reklam veya izleme betiği çalıştırmaz: Meta Pixel yoktur. Site, bir ziyaretin geldiği etiketleri (`utm_*`, `fbclid`) ve yönlendiren sitenin ana makine adını sekmenin oturum depolamasında tutar ve bekleme listesine katıldığınızda veya uygulamayı açtığınızda bunları iletir.

## Sınırlar

- Uygulamada üye rollerini değiştirecek bir ekran yoktur; bu yüzden hesabınızı silmeden önce başka birini sahip yapmak uygulamada henüz mümkün değildir.
- Bir silme işlemi istendikten sonra uygulamadan geri alınamaz.
- `llm_tracing` dışında kalma seçeneğinin uygulamada bir anahtarı yoktur.

## Ücretsiz katmanın kötüye kullanımını önleme

Casama Cloud, aynı ücretsiz hakkın tekrar tekrar alınmasını ve kişinin kendi kendini davet etmesini önlemek için normalleştirilmiş e-posta adreslerinin, özel e-posta alan adlarının, uygulama yükleme tanımlayıcılarının ve OAuth hesap tanımlayıcılarının anahtarlı karmalarını tutar. Karma hâlindeki IP adreslerini ve ağ öneklerini en fazla 30 gün tutar. Talep karmaları, yinelenen talepleri önlemek için hesap silindikten sonra da kalabilir. Kendi sunucusunda barındırılan sunucular bu Cloud kontrollerini çalıştırmaz.

## Verilerinizle ilgili sorular

Casama Cloud'un tuttuğu verilerle ilgili gizlilik soruları veya talepleri için [privacy@casama.ai](mailto:privacy@casama.ai) adresine e-posta gönderin. Kendi sunucusunda barındırılan bir sunucuda, onu kim işletiyorsa ona sorun.

## İlgili

- [Çalışma alanları ve ekipler](/guide/workspaces)
- [Otonomi, onaylar ve eylem kuralları](/guide/autonomy)
- [Hafıza](/guide/memory)
- [Kendi sunucunuzda yapılandırma](/self-hosting/configuration)
- [İşletim](/self-hosting/operations)
