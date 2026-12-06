# Bilgisayarlar

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Her bot kendi korumalı Linux bilgisayarında çalışır: bir kabuk, sohbetler arasında kalıcı olan bir ana klasör, oturumu açık kalan bir tarayıcı ve masaüstü bilgisayarlarda izleyip kontrol edebileceğiniz bir ekran. Bir bilgisayarda neler olduğunu, nasıl uyuyup uyandığını ve bir botun yardıma ihtiyacı olduğunda nasıl müdahale edeceğinizi anlamak için bu sayfayı kullanın.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Kendi sunucunuzu çalıştırıyorsanız sağlayıcı kurulumu (Docker, gVisor, E2B, Daytona) [Kendi sunucunuzda bilgisayarlar](/self-hosting/computers) sayfasındadır.

<ReelEmbed id="g3" />

## Ekip, özel ve kişisel bilgisayarlar

| Tür | Kim kullanır | Uygulamada şöyle görünür |
| --- | --- | --- |
| Ekip bilgisayarı | Çalışma alanında kendi bilgisayarı olmayan her bot. Çalışma alanı başına bir tane. | **Ekip bilgisayarı** |
| Özel bilgisayar | Tek bir bot. Dosyaları ekip bilgisayarından ayrı kalır. | **{bot} botunun bilgisayarı** |
| Kendi bilgisayarınız | Masaüstü uygulaması aracılığıyla izin verdiğiniz botlar. Onların kendi bilgisayarlarının yerine geçmez, çalışabilecekleri ikinci bir yerdir. Bkz. [Kendi bilgisayarınız](/guide/companion). | **Bu cihaz** |

Ayarı olmayan bir bot, varsa özel bilgisayarını, yoksa ekip bilgisayarını kullanır. Farklı bir bilgisayar seçmek için botun **Bot profili → Bilgisayar** bölümünü açın ve **Otomatik**'i veya belirli bir bilgisayarı seçin. Bu liste yalnızca botun kendi bilgisayarı olabilecek bilgisayarları gösterir. Kendi bilgisayarınız bu listede değildir: botun sizin için nerede çalışacağını seçtiğiniz **Bilgisayarınız** adlı kendi satırı vardır. Bkz. [Bir botun çalıştığı yer](/guide/companion#where-a-bot-works).

Ekip bilgisayarını çalışma alanı yöneticileri yönetir. Bir botu kim yönetiyorsa onun özel bilgisayarını da o yönetir. Botlar çalışma alanları arasında asla bilgisayar paylaşmaz.

## Özel bilgisayar oluşturun

1. **Ayarlar → Gelişmiş → Bilgisayarlar**'ı açın.
2. **Yeni bilgisayar**'a dokunun.
3. **Bot için** altında botu seçin ve bilgisayara bir **Ad** verin.
4. Canlı izleyebileceğiniz bir ekran istiyorsanız **Masaüstü ile**'yi açın. Daha fazla bellek kullanır.
5. **Oluştur**'a dokunun.

Her bilgisayarın kartı makinenin ne olduğunu söyler: kime ait olduğu, sistemi ve boyutu (örneğin `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), durduğunda dosyaları saklanıyorsa bir **Kaydedildi** etiketi ve en son ne zaman kullanıldığı. Aynı listede her bilgisayarın **Daha fazla** menüsü **Yönet**, **Yeniden başlat**, **Sıfırla…**, **Canlı görünüm** (masaüstü bilgisayarlar), **Masaüstüne geç** veya **Masaüstüsüz moda geç**, **Yeniden adlandır** ve **Sil** seçeneklerini sunar. Bir bilgisayarı silmek dosyalarını, anlık görüntülerini ve geri yükleme noktalarını da siler. Ekip bilgisayarında **Sil** seçeneği yoktur.

## Bir bilgisayarda neler var

Her bilgisayar Casama'nın Ubuntu 24.04 tabanlı imajından başlar:

| Alan | Dahil olanlar |
| --- | --- |
| Kabuk ve araçlar | bash, git, curl, wget, jq, ripgrep, zip ve unzip, nano, vim, OpenSSH istemcisi, ffmpeg, derleme araçları |
| Diller | Node.js 24, pip ve venv ile Python 3 |
| Belgeler | PDF, Word, Excel ve PowerPoint becerileri için LibreOffice, pandoc, Poppler, qpdf ve Tesseract |
| Tarayıcı | Bot tarafından agent-browser aracılığıyla yönetilen Chromium |
| Yalnızca masaüstü bilgisayarlar | Görev çubuğu olan bir masaüstü (**Tarayıcı**, **Terminal**, **Metin düzenleyici**), botun uygulamaları kullanabilmesi için erişilebilirlik araçları ve canlı görünüm yayıncısı |

Bot `casama` adlı ayrıcalıksız bir kullanıcı olarak çalışır ve ana klasörü kalıcı olan tek yerdir. Varsayılan Docker sağlayıcısında dosya sisteminin geri kalanı salt okunurdur; bu yüzden ek araçları ana klasöre yükleyin: `pip install` kullanıcı için yükler, `npm install -g` ise `~/.npm-global` altına yükler. `/tmp`, bilgisayar uyuduğunda temizlenen 1 GB'lık geçici bir alandır.

Varsayılan olarak Docker sağlayıcısındaki bir bilgisayar 1 CPU ve 1 GB bellek alır. Sunucunuzun operatörü bu varsayılanları değiştirebilir.

Casama Cloud'da planınız her bilgisayarın boyutunu ve aynı anda kaç tanesinin çalışabileceğini belirler:

| Plan | Her bilgisayarın boyutu | Aynı anda çalışan |
| --- | --- | --- |
| **Ücretsiz** | 1 CPU, 1 GB | 1 |
| **Plus** | 1 CPU, 1 GB | 1 |
| **Pro** | 2 CPU, 2 GB | 2 |
| **Max** | 4 CPU, 4 GB | 2 |

Sınırdayken bir şey başka bir bilgisayara ihtiyaç duyarsa Casama, 2 dakikadır kimsenin kullanmadığı bir bilgisayarı uyutur. Çalışan her bilgisayar kullanımdaysa yenisi başlamaz ve uygulama daha büyük bir plan önerir. Bkz. [Kullanım ve planlar](/guide/usage). Kendi barındırdığınız sunucularda böyle sınırlar yoktur.

## Masaüstüsüz ve masaüstü bilgisayarlar

Siz masaüstünü açmadıkça yeni bilgisayarlar **Masaüstüsüz**'dür. Masaüstüsüz bir bilgisayarda bir kabuk, dosyalar ve bir tarayıcı vardır ama ekran yoktur. **Ekran** sekmesi botun açık tarayıcı sayfasını her 5 saniyede yenileyerek gösterir ve bot bir sayfa açana kadar boş kalır.

Bir bot, açık olan bir sohbette bilgisayarında çalışırken botun renginde bir **imleç** nereye tıklamak veya yazmak üzere olduğunu gösterir: o noktaya kayar, bir tıklamada halka çizer ve metin girilirken üç nokta gösterir. Bunu Ekran sekmesinde, canlı görünümde ve sohbetteki küçük ekran kartında görürsünüz. Uygulama onu görüntünün üzerine çizer; bilgisayarın gerçek fare imleci değildir ve neyin yazıldığını asla göstermez. Bot bitirdiğinde veya siz kontrolü aldığınızda kaybolur. Hareketi Azalt açıkken kaymaz.

**Masaüstü** bilgisayar, canlı izleyebileceğiniz ve kontrol edebileceğiniz gerçek bir ekran ekler ve bot masaüstü uygulamalarını kullanabilir. Masaüstü bilgisayarda botun tarayıcısı görünür bir pencere olarak çalışır; böylece devraldığınızda tam olarak botun gördüğünü görürsünüz.

Geçiş yapmak için Ekran sekmesinde **Masaüstüne geç**'e dokunun ya da bilgisayarın **Daha fazla** menüsünde **Masaüstüne geç** veya **Masaüstüsüz moda geç**'i kullanın. Çalışan bir bilgisayar yeni profille yeniden başlar ve dosyaları korunur.

Masaüstüsüz bir bilgisayardaki bir bot sizden, örneğin oturum açmak için devralmanızı isterse Casama o bilgisayarı sizin için masaüstü profiline geçirir ve botun geçerli sayfasını görünür bir pencerede yeniden açar. Devralmadan sonraki ilk uykusunda, masaüstü daha fazla bellek kullandığı için masaüstüsüz moda döner. Kendiniz seçtiğiniz bir masaüstü, masaüstü olarak kalır.

## Bilgisayar paneli

Bir botun bilgisayarını şu yollardan biriyle açın:

- Geniş ekranda bir sohbette başlığın en sağındaki **Bilgisayarı göster**'e dokunun. Panel sohbetin yanında açılır.
- Telefonda veya dar bir pencerede bir sohbette **Daha fazla** menüsünü açın ve **Bilgisayar**'a dokunun. Bot bilgisayarında çalışırken sohbet başlığında canlı noktalı bir bilgisayar düğmesi de görünür.
- **Ayarlar → Gelişmiş → Bilgisayarlar**'dan bir bilgisayarın menüsünde **Yönet**'i seçin.

Panel bilgisayarın adını ve durumunu **Uyut** veya **Uyandır** ile birlikte gösterir ve dört sekmesi vardır: **Ekran**, **Terminal**, **Dosyalar** ve **Yönet**. Bilgisayar açıkken başlıkta küçük CPU, bellek ve disk göstergeleri görünür; disk %80'de kehribar, %90'da kırmızı olur ve bir göstergeye dokunmak **Yönet**'i açar.

Geniş ekranlarda yan paneli yeniden boyutlandırabilirsiniz: sol kenarını sürükleyin. 360 px ile pencerenin %60'ı arasında kalır ve sohbet her zaman en az 420 px tutar. Sıfırlamak için kenara çift tıklayın. Genişlik bu cihazda hatırlanır.

### Göreceğiniz durumlar

Gösterilen durum, uygulama bilgisayarları her listelediğinde korumalı alana göre kontrol edilir; böylece **Çalışıyor** diyen bir bilgisayar gerçekten çalışıyordur. Panel görünür olduğu sürece kendini yeniler: bilgisayar uyanırken her 3 saniyede, aksi halde her 10 saniyede ve uygulamaya döndüğünüzde yeniden.

| Durum | Anlamı |
| --- | --- |
| **Kuruluyor** | Bilgisayar ilk kez oluşturuluyor. |
| **Başlatılıyor** | Uyanıyor ve dosyalarını geri yüklüyor. |
| **Çalışıyor** / **Boşta** | Uyanık ve hazır. |
| **Uyku moduna geçiyor** | Durmadan önce dosyaları kaydediliyor. |
| **Uyku modunda** | Dosyaları kaydedildi ve çalışmıyor. Gerektiğinde uyanır. |
| **Durduruldu** | Durduruldu. |
| **Hata** | Bir şeyler ters gitti. Panel hatayı gösterir ve **Yeniden dene** yeniden dener. |

## Uyku ve uyanma

Bir bilgisayar, üzerinde çalışan bir bot, çalışan bir komut ve onu kullanan biri olmadan 5 dakika geçince uykuya geçer. Kullanmak, uygulamadayken terminalde veya canlı görünümde yazmak ya da tıklamak demektir; arka planda açık bırakılan bir canlı görünüm veya terminal sayılmaz. Bir bilgisayar için daha uzun bir bekleme süresi (15, 30 veya 60 dakika) seçmek için **Yönet** altında **Şu kadar süre sonra uyur:** ayarını yapın. Daha uzun bekleme daha pahalıdır. Uyku, ana klasörü (dosyalarınız, botun çalışma alanı ve tarayıcı profili) depolamaya kaydeder ve bilgisayarı durdurur; böylece uyuyan bir bilgisayarı tutmanın hiçbir maliyeti olmaz.

Bir bot ona bir sonraki ihtiyaç duyduğunda veya siz canlı görünümü açtığınızda kendiliğinden uyanır. Paneldeki **Uyandır**'a da dokunabilir ya da hemen uyutmak için **Uyut**'a dokunabilirsiniz. Tarayıcı oturumları dahil ana klasördeki her şey geri gelir.

### Güncellemeler

Daha yeni bir sistem (yeni araçlar ve düzeltmeler) hazır olduğunda çalışan bir bilgisayar başlığının altında **Güncelleme mevcut** gösterir ve canlı görünümün **⋯** menüsünde **Bilgisayarı güncelle** bulunur. Güncellemek bilgisayarı yeniden başlatır: dosyalarınız kalır, açık pencereler ve çalışan programlar kapanır. Anı siz seçersiniz: **Şimdi güncelle** ya da kartı bir gün gizlemek için **Daha sonra**. Bilgisayarda bir bot çalışıyorsa veya bir komut hâlâ çalışıyorsa uygulama bunu söyler ve devam etmeden önce sorar. Bir bilgisayar her uyuyup uyandığında kendiliğinden de güncellenir, bu yüzden çoğu kartı uzun süre göstermez. Siz veya bir bot kullanırken hiçbir şey bir bilgisayarı güncellemez.

## Dosyalar

**Dosyalar** sekmesi bilgisayarın ana klasörüne göz atar. Klasörleri açabilir, **Yukarı** ile üst klasöre gidebilir, **İndir** ile bir dosyayı indirebilir, **Yükle** ile cihazınızdan dosya yükleyebilir ve **Sil** ile dosyaları silebilirsiniz. Botlarınızın yaptığı dosyalar da yüklediğiniz dosyalar da burada görünür.

Bir sohbette eklediğiniz dosyalar botun bilgisayarındaki `~/workspace/uploads` klasörüne yüklenir. Bir bot yaptığı bir dosyaya bağlantı verdiğinde, örneğin `[report.md](workspace/report.md)`, önizlemek ve açmak, kaydetmek veya paylaşmak için bağlantıya dokunun. Bkz. [Sohbet](/guide/chat).

**Terminal** sekmesi, botların kullandığı aynı bilgisayarda bir kabuk açar; böylece ne yaptıklarını görüp düzeltebilirsiniz. Bir oturum başlatmak için **Bağlan**'a dokunun.

### Kullanılmayan bir çalışma alanının kayıtlı dosyaları

Çalışma alanını 6 ay boyunca kimse kullanmazsa bulut bilgisayarlarının kayıtlı dosyaları (kayıtlı ana klasör ve geri yükleme noktaları) kaldırılır. 14 gün ve 3 gün önce bir e-posta ve anlık bildirim alırsınız. Bilgisayar kalır ve ne olduğunu söyleyen bir notla sıfırdan başlar. Dosyalarınızı korumak için önce indirin: uyuyan bir bilgisayarda **Yönet → Verileriniz**'i açın ve ana klasörün `.tar.gz` dosyası için **Kayıtlı dosyaları indir**'e dokunun. Bu bilgisayarı uyandırmaz. Bkz. [Etkin olmayan hesaplar](/guide/privacy#inactive-accounts).

## Tarayıcı ve oturumlar

Botun tarayıcısı profilini ana klasörde tutar, böylece çerezler ve oturumlar uyku, uyanma ve geri yüklemelerden sonra da kalır. Bir kez oturum açın, bot oturumu açık kalsın.

Bir bilgisayarda bir tarayıcı ve bir ekran vardır, bu yüzden bunları aynı anda tek bir iş kullanır. Bot aynı anda iki sohbette çalışıyorsa ve ikisi de tarayıcıya ihtiyaç duyuyorsa ikincisi ilkini en fazla bir buçuk dakika bekler; tarayıcı hâlâ kullanımdaysa bot ona ihtiyaç duymayan işlerle devam eder ya da size beklediğini söyler. Ekip bilgisayarında aynı durum botlar arasında da geçerlidir.

Bir site size ihtiyaç duyduğunda, örneğin bir CAPTCHA, bir geçiş anahtarı veya telefonunuzda bir onay gerektiğinde bot sizden devralmanızı isteyebilir. Bunu canlı görünümde kendiniz yaparsınız ve yazdığınız hiçbir şey bota ulaşmaz. iPhone, iPad, Android, Mac ve Linux'ta bir bot, siteyi doğrudan cihazınızda Casama'nın [uygulama içi tarayıcısında](/guide/in-app-browser) açmayı da teklif edebilir. İki adımlı kod farklıdır: bot bunun yerine bir kod kartı gösterir, asla devralma istemez (bkz. [Oturum açma kodları](./connections.md#sign-in-codes)). Daha fazlası için [Kontrolü alın](#take-control-and-hand-back).

## Bir bilgisayarı yönetin

**Yönet** sekmesi bir bilgisayarı düzelttiğiniz, neye mal olduğunu ve neler barındırdığını gördüğünüz ve ne zaman uyuyacağını ayarladığınız yerdir. Ona bakmak bilgisayarı asla uyandırmaz veya uyanık tutmaz; bazı bölümler yalnızca bilgisayar açıkken dolar.

| Bölüm | Ne yapar |
| --- | --- |
| **Düzgün çalışmıyor mu?** | Sırayla denenecek düzeltmeler: **Yeniden başlat** (yaklaşık 20 saniye, hiçbir şey kaybolmaz), **Sistemi sıfırla** (yeni bir sistem; `~/workspace` kalır) ve **Her şeyi sil** (yeni gibi). |
| **Geri yükleme noktaları** | Ana klasörün kayıtlı kopyaları. Birindeki **Geri yükle**'ye ya da **Şimdi geri yükleme noktası kaydet**'e dokunun. |
| **Depolama** | Diski neyin doldurduğu: dosyalarınız, uygulamalar ve araçlar, önbellekler, tarayıcı ve diğer. **Yer aç** yalnızca önbellekleri kaldırır; dosyalarınızı, araçlarınızı, ayarlarınızı veya oturumlarınızı asla kaldırmaz. |
| **Şu anda çalışanlar** | Bilgisayardaki programlar, en yoğun olan önce. **Durdur** birini sonlandırır; bilgisayarın kendi bileşenleri durdurulamaz. |
| **Şu kadar süre sonra uyur:** | Kullanılmadan geçen 5, 15, 30 veya 60 dakika. |
| **Bu ay** | Bilgisayarın ne kadar süre açık kaldığı, neye mal olduğu ve gün başına bir çubuk. |
| **Kullananlar** | Bu bilgisayarı kullanan botlar. Kişisel bir bilgisayarın sayfasında aynı listenin başlığı **İzin verilen botlar**'dır. |
| **Geçmiş** | Neler olduğu, cümlelerle: uyandı, uykuya geçti, yeniden başladı, sıfırlandı, geri yükleme noktası kaydedildi ve bunu kimin yaptığı. |
| **Tüm dosyaları indir** | `~/workspace` klasörünün en fazla 1 GB'lık bir zip dosyası. |

Bir bot, siz onu kendi bilgisayarınıza alsanız bile kendi bulut bilgisayarını korur. **İzin verilen botlar** altında bir botu açın; o da bilgisayarınızda çalışabilir, ama yalnızca sizin başlattığınız görevlerde. Botu açın ve **Çalıştığı yer**'i seçin: **Otomatik** (bir görev sizinkini gerektirmedikçe kendi bilgisayarı), **Yalnızca botun bilgisayarı** veya **Yalnızca benim bilgisayarım**. Sonuncusu için bilgisayarınızın açık olması gerekir.

Sıfırlama önce bir "Sıfırlamadan önce" geri yükleme noktası kaydeder (varsayılan olarak açık) ve neyin tutulup neyin kaldırılacağını gösterir. Silme işlemi ayrıca bilgisayarın adını yazmanızı ister. Sıfırlama arka planda çalışır ve adımlarını gösterir; bittiğinde **Geri al**, her şeyi o geri yükleme noktasından geri getirir. Yalnızca botu yönetenler (ekip bilgisayarı için yöneticiler) onu sıfırlayabilir.

Bir bilgisayar bozulduğunda sohbet **Yeniden başlat**'ı ve diğer düzeltmeleri gösterir. Bir bot takılırsa kendi bilgisayarını da yeniden başlatabilir.

## Geri yükleme noktaları

Geri yükleme noktası (kontrol noktası da denir), bir değişikliği geri alabilmeniz için bilgisayarın ana klasörünü kaydeder. Bot, `rm -r` veya `rm -f`, `git reset --hard`, `git clean -f`, zorla push, paket kaldırma, `dd`, `mkfs` ve `truncate -s 0` gibi veri yok eden komutlardan önce otomatik olarak bir tane kaydeder. Botlar riskli işlerden önce bilerek de bir tane kaydedebilir.

Bir geri yükleme noktası kaydetmek tüm ana klasörü kopyalar; bu yüzden otomatik geri yükleme noktaları arasında en az on dakika olur, ana klasörü büyük olan bir bilgisayarda daha da fazla. Bir nokta kaydedildikten kısa süre sonra bir şey silen komut, yenisi kaydedilmeden çalışır. Sizin veya botun istediği geri yükleme noktaları her zaman kaydedilir.

Birini geri yüklemek için:

1. Bilgisayar panelini açın ve **Yönet**'e gidin.
2. **Geri yükleme noktaları** altında istediğinizin yanındaki **Geri yükle**'ye dokunun.
3. Onaylayın. O zamandan beri değişen dosyaların yerine eskileri konur.

Kontrol noktaları sohbette ve çalıştırma zaman çizelgesinde de bir **Geri yükle** düğmesiyle görünür.

Her bilgisayar son 20 geri yükleme noktasını veya son 7 günün noktalarını (hangisi daha azsa) tutar. Daha eskiler silinir.

## Canlı görünüm

Canlı görünüm, bir masaüstü bilgisayarın ekranını WebRTC üzerinden uygulamaya aktarır. **Ekran** sekmesinden (**Canlı Görünümü Aç** veya uyuyorsa **Uyandır ve canlı izle**), bir bilgisayarın menüsündeki **Canlı görünüm**'den ya da bir botun yardım isteğinden açın. Açmak uyuyan bir bilgisayarı uyandırır.

Önce bilgisayarın ekranı gelir. Başlıktaki bir durum çipi **Canlı**, **Ekran görüntüleri**, **Bağlanıyor…**, **Yeniden bağlanıyor…** veya **Duraklatıldı** gösterir; canlıyken gecikmeyi de gösterir; ayrıntılar için ona dokunun. Geniş ekranlarda canlı görünüm doğrudan yan panelin içinde oynar. Genişletmek için **Tam ekran**'a, geri dönmek için **Yan panele dön**'e dokunun. Daha büyük bir ekran için telefonu yan çevirin: denetimler yanındaki siyah şeritlere taşınır.

Ağınız canlı videoyu engelliyorsa görünüm, yaklaşık saniyede bir güncellenen **Ekran görüntüleri**'ne geri döner.

Canlı video oynarken kesilirse (sunucunun bir güncelleme için yeniden başlaması veya bir ağ aksaklığı), çip **Yeniden bağlanıyor…** gösterir ve görünüm, bu arada ekran görüntüleri göstererek yaklaşık 45 saniye boyunca yeniden dener. Geri dönemezse **Yeniden dene** ile ekran görüntülerinde kalır. Kontrol sizdeyse onu geri alırsınız.

5 dakika boyunca giriş olmadan ve bilgisayarda çalışan bir bot yokken canlı görünüm **Hâlâ izliyor musunuz?** diye sorar. Yanıt gelmezse bilgisayarın uyuyabilmesi için **Güç tasarrufu için duraklatıldı** gösterir; **Sürdür** onu yeniden uyandırır. Uygulama arka plandayken yayın da duraklar.

### Dok

Denetimler en alttaki, başparmağınızın ulaşabileceği bir dokta durur. Siz izlerken ekranın kimde olduğunu ve **Kontrolü al**'ı gösterir. Kontrol sizdeyken:

| Eylem | Ne yapar |
| --- | --- |
| **Klavye** | Telefonunuzun klavyesini açar. Enter, bilgisayarda Return yazar. Yalnızca dokunmatik ekranlar. |
| **Sonraki dokunuşta sağ tık** | Bir sonraki dokunuşunuzu sağ tıklama yapar. Yalnızca dokunmatik ekranlar. |
| **Yapıştır** | Cihazınızın panosunu bilgisayara gönderir ve Ctrl+V'ye basar. |
| **Kopyala** | Bilgisayarda Ctrl+C'ye basar ve kopyalanan metni cihazınızın panosuna koyar. |
| **Terminal ve dosyalar** | Ekran sizdeyken botun terminalini ve dosyalarını kullanmaya devam etmesine izin verir. Siz açana kadar kapalıdır. |
| **Geri ver** | Kontrolü bota geri verir. |

**Daha fazla** (**⋯**), **Ekran görüntüsünü kaydet**'i ve kontrol sizdeyken **Bir görev öğret**'i içerir.

## Kontrolü alın ve geri verin

Fareyi ve klavyeyi istediğiniz zaman bottan alabilirsiniz.

1. Canlı görünümde **Kontrolü al**'a dokunun. Durum **Kontrol sizde** olarak değişir.
2. Yapmanız gerekeni yapın, örneğin oturum açın.
3. **Geri ver**'e dokunun. İsterseniz bir **Bot için not** ekleyin, örneğin "Oturum açtım, devam et".
4. **Geri ver** ile onaylayın.

Kontrol sizdeyken bot duraklatılır. Tarayıcı ve masaüstü eylemleri bekler; kabuk ve dosya komutları da öyle. Yazdığınız veya gördüğünüz hiçbir şey bota gönderilmez. Kontrolü geri verdiğinizde bot notunuzu okur ve devam etmeden önce ekrana yeniden bakar. Beklerken sohbet **Ekranı geri vermeniz bekleniyor** der.

Botun bu arada yapabileceği terminal veya dosya işleri varsa dokta **Terminal ve dosyalar**'a dokunun. Bot bunlarla devam eder ve sohbet bunu söyler; tarayıcı ve masaüstü eylemleri ise sizi beklemeye devam eder. Özel bir şey yazarken bunu kapalı bırakın: bir bot terminalden ekrana bakabilir.

Sizden 15 dakika boyunca giriş gelmezse kontrol kendiliğinden bota döner. Kontrol aynı anda yalnızca bir kişide olabilir. Diğerleri **Başka biri kontrol ediyor** görür ve yalnızca izleyebilir.

### Bir bot yardım istediğinde

Bir bot, örneğin bir oturum açma sayfasında veya bir CAPTCHA'da sizden devralmanızı isteyebilir. Bir bildirim alırsınız ve sohbet isteği **Kontrolü al** ile gösterir. Canlı görünüm nedeniyle birlikte "Bot şunu istiyor: ..." gösterir. Yukarıdaki gibi kontrolü alın ve geri verin ya da reddetmek için **Kapat**'a dokunun. Kimsenin yanıtlamadığı bir isteğin süresi 24 saat sonra dolar.

Sıradan bir oturum açma sayfasında (bir e-posta veya kullanıcı adı ve bir şifre) kart **Giriş bilgilerini paylaş**'ı da gösterir. Ona dokunun, giriş bilgilerini karta yazın ve **Kaydet ve giriş yap**'a dokunun. Bot ardından kendisi oturum açar:

- Giriş bilgileri kasaya gider. Bot onları asla görmez; yalnızca o sitede ve alt alan adlarında doldurulan, asla başka bir yerde doldurulmayan bir yer tutucu yazar.
- **Bir dahaki sefere hatırla** başta açıktır, böylece bot giriş bilgilerini daha sonra yeniden kullanabilir. Kapatırsanız giriş bilgileri bu görev bitince silinir. Kayıtlı giriş bilgileri çalışma alanı ayarlarında diğer gizli bilgilerinizle birlikte listelenir; onları oradan silebilirsiniz.
- Onu yalnızca isteyen bot kullanabilir.
- Hatırlamayı seçtiğiniz giriş bilgileri daha sonraki bir görevde, yalnızca o sitede yeniden bulunabilir.
- Site daha sonra bir CAPTCHA, bir doğrulama sayfası gösterirse veya bir kod isterse bot sonunda yine sizden devralmanızı ister.

Google, Apple, Microsoft, bankalar ve düz CAPTCHA'lar yalnızca **Kontrolü al**'ı sunar: otomatik oturum açmaları engellerler veya yalnızca sizin yapabileceğiniz kontroller isterler.

## Ekip bilgisayarı klasörleri

Ekip bilgisayarında her bot kendi klasöründe, `~/workspace/bots/<name>` içinde çalışır; `~/workspace/shared` ise botların paylaştıklarını tutar. İkisi de bot onlara ilk ihtiyaç duyduğunda oluşturulur.

- Klasör adı, `research-bot` gibi botun adından gelir; iki bot çakışırsa `-2`, `-3` vb. eklenir. Botu yeniden adlandırdığınızda korunur, böylece dosyaları taşınmaz.
- Botun komutları kendi klasöründe başlar. `shared/` veya `bots/` ile başlayan yollar çalışma alanını gösterir, böylece her bot paylaşılan klasöre aynı şekilde ulaşır.
- Bu bir duvar değil, bir kuraldır. Ekip bilgisayarındaki botlar tek bir Linux kullanıcısını paylaşır ve teknik olarak birbirlerinin klasörlerine ulaşabilir. Gerçek bir ayrım gerektiğinde bir bota özel bir bilgisayar verin.

### Aynı anda masaüstü kullanıcıları

Ekip bilgisayarında tek bir ekran vardır. **Aynı anda masaüstü kullanıcıları** (1 ile 10 arası, varsayılan 1) aynı anda kaç botun masaüstü araçlarını kullanacağını sınırlar. Ekran kullanımdayken diğer botlar kabuk, dosyalar ve tarayıcıyla çalışmaya devam eder. Yöneticiler bunu **Ayarlar → Gelişmiş → Bilgisayarlar** bölümünde ekip bilgisayarının **Daha fazla** menüsünden değiştirir.

## Ağ ve çıkış trafiği

Varsayılan Docker sağlayıcısında bir bilgisayarın internete doğrudan bir yolu yoktur. Tüm trafiği Casama'nın çıkış proxy'sinden geçer; bu proxy:

- Herkese açık adreslere giden HTTP ve HTTPS trafiğine izin verir.
- Özel, geri döngü, bağlantı yerel (bulut meta verileri dahil), CGNAT, çok noktaya yayın ve ayrılmış adresleri reddeder. Gerçekte bağlandığı adresi kontrol eder, bu yüzden DNS hileleri onu atlatamaz.
- Diğer trafik için bir yolu yoktur. SSH ve HTTP olmayan diğer protokoller internete ulaşamaz, bu yüzden depoları HTTPS üzerinden klonlayın.
- Bilgisayar başına bağlantı ve bant genişliği hız sınırları uygular.

Bilgisayarlar birbirine veya Casama'nın iç hizmetlerine ulaşamaz.

## Bilgisayarları CLI'dan kullanın

[CLI](/develop/cli) varsayılan olarak ekip bilgisayarıyla, `--computer` ile ise başka bir bilgisayarla çalışır:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Sınırlar

- Kabuk komutları varsayılan olarak 10 dakika sonra zaman aşımına uğrar; bir bot bir komut için en fazla 1 saat isteyebilir.
- Tarayıcı eylemleri 90 saniye, masaüstü eylemleri 60 saniye sonra zaman aşımına uğrar.
- 10 GB disk boyutu Docker sağlayıcısında henüz uygulanmıyor.
- Geri yükleme noktaları her seferinde yalnızca değişenleri değil, tüm ana klasörü kaydeder.
- Kişisel bilgisayarlarda (masaüstü uygulaması aracılığıyla kendi bilgisayarınız) **Yönet** sekmesi yoktur. Bkz. [Kendi bilgisayarınız](/guide/companion).
- Botlar çoğunlukla ekranın erişilebilirlik ağacından ve sayfa anlık görüntülerinden çalışır. Aldıkları ekran görüntüleri dosya olarak kaydedilir ve görselleri okuyan modeller bir çalıştırmadaki en yeni ikisini de görür.
- E2B ve Daytona'da bilgisayarların kendi internet erişimi vardır, bu yüzden çıkış proxy'sinin özel aralık engellemesi orada geçerli değildir.
- Uygulamada çalışma alanı başına alan adı izin veya engelleme listeleri için bir ayar yoktur.

Casama genelindeki tüm zaman aşımları ve sınırlar için bkz. [Sınırlar](/guide/limits).

## İlgili

- [Kendi bilgisayarınız](/guide/companion)
- [Uygulama içi tarayıcı](/guide/in-app-browser)
- [Göstererek öğretin](/guide/teach)
- [Kodlama ajanları](/guide/coding-agents)
- [Kendi sunucunuzda bilgisayarlar](/self-hosting/computers)
- [Otonomi ve onaylar](/guide/autonomy)
- [Sınırlar](/guide/limits)
- [İzleyebileceğiniz ve devralabileceğiniz bilgisayar kullanan ajanlar](https://casama.ai/learn/what-is-a-computer-use-agent) (casama.ai'de)
