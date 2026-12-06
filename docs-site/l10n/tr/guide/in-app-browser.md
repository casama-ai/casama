# Botlarınızın telefonunuzda, Mac'inizde veya Linux bilgisayarınızda kullanabileceği bir tarayıcı

Botlarınız zaten kendi bilgisayarlarında web'de geziniyor. iPhone, iPad, Android, Mac (macOS 14 ve sonrası) ve Linux'ta (WebKitGTK 4.1, 2.40 veya daha yenisiyle) siz izlerken Casama'nın içindeki küçük bir tarayıcıyı da kullanabilirler.

<ReelStrip :ids="['a1', 'a11', 'a16', 'b9']" />

## Ne zaman kullanılır

Sıradan araştırmalar ve arka plan rutinleri için botlar, siz başka işler yaparken çalışabilmeleri için kendi bilgisayarlarını kullanmaya devam eder. Casama, işe yaradığında cihazınızın tarayıcısını kullanır veya önerir:

- **Siz isterseniz.** "booking.com'u telefonumda aç", "Mac'imde", "bilgisayarımda" veya "burada" deyin.
- **Bir site oturum açmanızı gerektiriyorsa veya botun bilgisayarını engelliyorsa.** Casama sohbette bir **Tarayıcı seçimi** kartı gösterir: **Bu telefonda / Bu Mac'te / Bu bilgisayarda**, **Chrome tarayıcınızda** (Chrome için Casama çevrimiçiyse) veya **Botunuzun bilgisayarında**, **Bu site için hatırla** seçeneğiyle birlikte. Bir site Casama'nın otomatik olarak tanımadığı bir engelleme sayfası kullansa bile bot bu kartı sunar, böylece karar siz verirsiniz.
- **Bu cihaz için hatırladığınız bir site.** "Bu site için hatırla"yı seçtiğinizde (veya Ayarlar'da bir site eklediğinizde) botlarınız onu sormadan doğrudan orada açar.
- **"Her zaman bu cihaz"ı seçtiyseniz.** Bu durumda bir botun, açık olan bir sohbetinizde açtığı her sayfa bu tarayıcıya gider; böylece yaptığı her şeyi izlersiniz. Kendi bilgisayarı yalnızca siz istediğinizde, bu tarayıcının yapamadığı işler için veya sohbette olmadığınızda kullanılır (rutinler orada çalışmaya devam eder).

## Tarayıcı düğmesi

Bu cihazın tarayıcısı hazır olduğu her yerde, bir botun sohbetinin üst çubuğunda arama düğmesinin yanında bir **küre düğmesi** bulunur. Tarayıcıyı açmak için ona dokunun: bir botun kullandığı sayfa ya da yoksa adres alanlı kendi gezintiniz açılır. **Ayarlar**'daki **Her zaman bu cihaz** ile aynı anahtar olan **Botlar burada gezinir** için ona uzun basın (bilgisayarda sağ tıklayın). Açıkken düğme renklenir.

Aynı sohbet birden fazla cihazda açıksa (örneğin telefonunuzda ve Mac'inizde ya da Linux bilgisayarınızda), Casama uygulama içi tarayıcıyı son mesajınızı gönderdiğiniz cihazda açar.

## Kurulum ve ayarlar

Elle eşleştirme adımı yoktur: desteklenen bir telefonda, Mac'te veya Linux bilgisayarda oturum açtığınız anda tüm botlarınız için hazırdır. Bunu istediğiniz zaman **Ayarlar → Cihaz bağlantıları → Bu telefondaki tarayıcı** (veya **Bu Mac'teki tarayıcı** / **Bu bilgisayardaki tarayıcı**) bölümünden ayarlayabilirsiniz:

- **Bir botun tarayıcıya ihtiyacı olduğunda:** **Her zaman bu cihaz**, **Gerektiğinde sor** (varsayılan), **Her zaman botun bilgisayarı** veya **Bu cihazı tercih et** (yalnızca oturum açmalar ve engellenen siteler).
- **Onu kullanabilecek botlar:** **Tüm botlarınız** (varsayılan) veya tek tek bot seçmek için bunu kapatın.
- **Siteler:** hatırlanan siteleri görün ve kaldırın (**Her zaman**, **Botun bilgisayarı (sorma)** veya **Hiçbir zaman**).
- **Bir sitede oturum açın:** bir siteyi kendiniz açın, oturum açın ve **Botlarımın bu siteyi kullanmasına izin ver**'e dokunun. Kendi gezindiğiniz hiçbir şey hiçbir yere gönderilmez.
- **Tarama verilerini temizle:** bu tarayıcının her sitedeki oturumunu kapatır.

## Bir bot orada çalışırken

- Telefonlarda ve dar pencerelerde sohbetteki küçük bir kart sayfayı gösterir; tam görünüm için ona dokunun. Geniş ekranlarda (tabletler, Mac ve Linux) tarayıcı, sohbetin yanındaki yan panelde **Devral**, **Geri ver** ve **Durdur** simge düğmeleriyle açılır.
- Bir bot sayfayı kullanırken marka renginizde parlayan bir çerçeve sayfayı sarar ve botun imleci nereye tıklayıp yazdığını gösterir. Bot sormak veya devretmek için durduğunda çerçeve sabit bir kehribar rengine döner. (Hareketi Azalt açıkken çerçeve sabit kalır.)
- **Sayfaya dokunun veya tıklayın, bot duraklar.** İşiniz bitince **Geri ver**'e dokunun.
- Gönderen, paylaşan, silen, paylaşıma açan veya oturum açan bir adımdan önce bot sorar. Mesajınız ondan sizi kaydetmesini veya oturum açmasını istediyse ("beni sitegpt.ai'ye kaydet"), bu, yalnızca o çalıştırmada ve bunun için açtığı sitedeki kayıt veya oturum açma düğmesi için onayınız sayılır; diğer her şey yine sorar.
- **Oturum açma:** bir site giriş bilgisi istediğinde bot, **Sayfada giriş yap** (devralır ve kendiniz yazarsınız) veya **Giriş bilgilerini paylaş** (Casama'nın yalnızca o sitenin ana bilgisayarında doldurması için o bot ve site adına kasaya kaydedilir; bot parolayı asla görmez) seçenekleri olan bir oturum açma kartı gösterir. Google, Apple, Microsoft ve PayPal her zaman sayfada kendiniz oturum açmanızı ister.
- Satın almaları ve parola değişikliklerini siz tamamlarsınız: bot durur ve size neyin kaldığını söyler.
- Kart numaralarını kendiniz yazarsınız. **E-posta kodları:** bot sizi kaydederken bir site tek kullanımlık bir kodu e-postayla gönderirse bot onu kendi posta kutusunda, bağlı Gmail veya Outlook hesabınızda ya da sohbette yazdığınız bir kodda bulabilir. Casama onu o çalıştırma sırasında bir kez, kodu gönderen siteye doldurur; kod asla başka bir siteye gitmez ve bot onu asla görmez. Diğer kod alanlarını siz doldurursunuz.
- **Sıra sizde:** bir adım size ihtiyaç duyduğunda bot önce sohbette ne yapılacağını söyler (örneğin "E-postanızdaki kodu kutuya yazın, ardından Geri ver'e dokunun"), sayfa da aynı satırı gösterir ve bot **Geri ver**'i bekler. Her alanı sizden yalnızca bir kez ister.
- Bir bot asla parolaları, kart numaralarını veya kodları görmez. Yanıtlarında kendi hesap e-postanız ve telefonunuz "e-postanız" ve "telefonunuz" olarak görünür.
- **Durdur** onu hemen bitirir.

## Bilmekte fayda var

- **Telefonlar:** o sohbet ekranda açıkken çalışır ve bot çalışırken telefonunuzun ekranını açık tutar. Bağlantınız kısa süreliğine koparsa veya bir anlığına başka bir yere geçerseniz Casama durmadan önce cihazın geri gelmesi için en fazla 30 saniye bekler.
- **Mac ve Linux:** Casama penceresi açıkken, başka bir uygulamanın arkasında olsa bile çalışır. Pencereyi kapatmak, simge durumuna küçültmek veya uygulamadan çıkmak onu durdurur. Mac için **macOS 14 veya sonrası** gerekir; Linux bilgisayarın **WebKitGTK 4.1 (2.40 veya daha yeni)** sürümünü kullanır ve o olmadan da normal şekilde başlar (yüklü değilse Ayarlar → Cihaz bağlantıları, dağıtımınız için kurulum komutunu gösterir). Linux X11'de canlı sayfa yerel bir imleçle satır içinde görünür; Wayland'de görünüm canlı ekran görüntüleri gösterir ve devraldığınızda veya oturum açtığınızda ayrı bir pencere açar.
- **Windows:** kendi oturum açılmış tarayıcınız için [Chrome için Casama](/guide/chrome)'yı kullanın.
- Oturumlar cihazınızda Casama'nın kendi çerez deposunda kalır; Safari ve Chrome oturumları paylaşılmaz.
- Bankacılık, sağlık, parola yöneticisi ve resmi kimlik siteleri, siz bir türü açmadıkça kapalı kalır; açtığınızda da her ziyaret sorar.
- Oturumu kapatmak cihazınızın eşleşmesini otomatik olarak kaldırır. Çalışma alanı yöneticileri özelliği **Çalışma alanı ayarları → Gizlilik** bölümünden kapatabilir.

## İlgili

- [Bilgisayarlar](/guide/computers)
- [Kendi bilgisayarınız](/guide/companion)
- [Chrome için Casama](/guide/chrome)
- [Gizlilik ve güvenlik](/guide/privacy)
