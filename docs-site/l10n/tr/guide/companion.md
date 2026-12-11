# Kendi bilgisayarınız

macOS, Windows ve Linux için Casama masaüstü uygulaması, makinenizi seçtiğiniz botlara ödünç verebilir. Botlar paylaştığınız klasörlerde komut çalıştırabilir ve dosya düzenleyebilir, makinenizde bir tarayıcı ve masaüstü uygulamaları kullanabilir ve makinenizde çalışan MCP sunucularına ulaşabilir. Bir botun yerel dosyalarınıza, uygulamalarınıza veya oturumlarınıza ihtiyacı olduğunda kullanın. Botun kendi korumalı [bilgisayarı](/guide/computers) da yerinde kalır; sizinki, onun çalışabileceği ikinci bir yerdir.

Bir botun makinenizde yaptığı her şey ekranda görünür ve durdurulabilir; siz açmadan hiçbir şeye izin verilmez.

## Açın

1. Masaüstü uygulamasında **Ayarlar → Gelişmiş → Botlar için bu bilgisayarı kullan**'ı açın.
2. Bu makineyi hesabınızla eşleştirmek için **Botlar için bu bilgisayarı kullan**'a dokunun. Makine kendi adıyla (örneğin **Olivers iMac**) listelenir; bu adı değiştirebilirsiniz.
3. **Botların yapabilecekleri** altında yalnızca istediğiniz yetenekleri açın (aşağıya bakın).
4. **Paylaşılan klasörler** altında **Klasör ekle**'ye dokunun ve botların ulaşabileceği her klasörü seçin.
5. **İzin verilen botlar** altında bu bilgisayarı kullanabilecek her botu işaretleyin.

En üstteki anahtar, eşleştirmeyi kaldırmadan tüm özelliği açar veya kapatır. Durumu **Açık: izin verdiğiniz botlar bu bilgisayarı kullanabilir**, **Bağlanıyor…**, **Casama'ya ulaşılamıyor; yeniden deneniyor** veya **Kapalı** olarak görünür.

Bir bota izin vermek bu bilgisayarı ona ödünç verir. Botun kendi bilgisayarı da yerinde kalır; bu bilgisayar onun da çalışabileceği ikinci bir yerdir. Botun işaretini kaldırmak bilgisayarınızı ondan yeniden geri alır. Bilgisayar, bilgisayar listelerinizde sistemiyle (örneğin `macOS 26.2 · This device`) ve botların onda neleri kullanabileceğiyle birlikte **Bu cihaz** olarak görünür.

## Bir botun çalıştığı yer

İzin verdiğiniz her bot için sizin adınıza nerede çalışacağını seçersiniz. Bu ayarın adı **Çalıştığı yer**'dir:

- **Otomatik** (varsayılan): bot her adım için seçer. Görev sizinkini gerektirmedikçe kendi bilgisayarını kullanır: yerel dosyalarınız ve projeleriniz, uygulamalarınız veya bilgisayarınızda oturum açtığınız şeyler. Gezinme, araştırma, taslak işler ve yüklediği her şey kendi bilgisayarında kalır.
- **Yalnızca botun bilgisayarı**: bilgisayarınız hiç kullanılmaz.
- **Yalnızca benim bilgisayarım**: her şey bilgisayarınızda olur, bu yüzden bilgisayarınızın açık olması gerekir. Sohbette eklediğiniz dosyalar yine botun kendi bilgisayarına gider ve bot onları oradan okur.

Değiştirmek için botun bilgisayar panelini sohbetinden açın. Bot bilgisayarınızda çalışabildiğinde panelin üstündeki bir çubuk baktığınız bilgisayarı ve **Çalıştığı yer**'i gösterir. Paneli botun bilgisayarı ile sizinki arasında değiştirmek için ona dokunun (bilgisayarlarınızın her biri çevrimiçi olup olmadığını gösterir). Aynı liste **Çalıştığı yer** ile biter. Bunu botun profilinde, **Bilgisayar** altındaki **Bilgisayarınız** satırından da değiştirebilirsiniz. Panelin hangi bilgisayarı gösterdiğini değiştirmek yalnızca neye baktığınızı değiştirir. Botun nerede çalışacağına **Çalıştığı yer** karar verir.

### Bir adımın nerede gerçekleştiğini görün

Sohbette, bilgisayarınızda yapılan bir adım o bilgisayarın adını taşıyan küçük bir etiket taşır. Botun kendi bilgisayarındaki adımların etiketi yoktur. Bilgisayarınızdaki bir şey için onay, başlığında bilgisayarın adını verir, örneğin "Oliver's MacBook Pro üzerinde bir komut çalıştır".

### Yollar ve dosya kopyalama

Bir bot diğer yerdeki bir yolu adlandırırsa adım reddedilir ve bota yolun hangi yerde olduğu söylenir. Bot ardından doğru şekilde yeniden dener. Sizin bir şey yapmanız gerekmez.

Bir bot, kendi bilgisayarı ile sizinki arasında 50 MB'a kadar (bir klasör için 500 dosyaya kadar) tek bir dosya veya klasör kopyalayabilir. Bilgisayarınızdan bir dosya kopyalamak, dosyalarınızın bir araç aracılığıyla makinenizden çıkmasının tek yoludur; bu yüzden **Hareket etmeden önce sor** olarak ayarlanmış botlar için ve varsayılan ayardaki botlar için o sohbette dış içerik (bir web sayfası, bir e-posta) okuduktan sonra önce onay ister.

### Bilgisayarınız kapalıyken

**Otomatik** ayarında bot kendi bilgisayarıyla devam eder ve size neyin beklemesi gerektiğini söyler. Hiçbir şey bozuk görünmez. **Yalnızca benim bilgisayarım** ayarında "bilgisayarınız çevrimdışı" uyarısını alırsınız. Kendi bilgisayarınız planınızın bilgisayar saatlerini asla kullanmaz.

### Kapak kapalıyken bile uyanık tutun

Uykudaki bir bilgisayar, botlar açısından kapalı sayılır. **Ayarlar → Bu bilgisayarı botlar için kullan → Bu bilgisayarı uyanık tut** altında birini seçin:

- **Kapalı** (varsayılan): bilgisayarınız her zamanki gibi uykuya geçer.
- **Prize takılıyken**: prize takılı olduğu sürece kendiliğinden uykuya geçmez. Ekran yine de kapanabilir. Kapağı kapatmak bilgisayarı yine uykuya alır.
- **Kapak kapalıyken** (dizüstü bilgisayarlar): prize takılı olduğu sürece kapak kapalıyken de çalışmaya devam eder.

Bu yalnızca **Bu bilgisayarı kullan** (veya bu bilgisayardaki bir Casama sunucusu) açıkken ve yalnızca şebeke gücündeyken geçerlidir: fişi çekerseniz bilgisayar her zamanki gibi uykuya geçer. Casama'dan çıkın, her şey normale döner.

- **Mac:** **Kapak kapalıyken** seçeneğini ilk kez seçtiğinizde macOS, Casama'nın yardımcısına **Sistem Ayarları → Genel → Giriş Öğeleri** altında izin vermenizi ister. Yardımcı, uykuyu yalnızca Casama çalışırken, Mac prize takılıyken ve aşırı ısınmamışken kapatır. Mac App Store sürümü Mac'inizi botlar için kullanamaz, bu yüzden bu ayar orada yok.
- **Windows:** Casama, güç planınızın prize takılıyken geçerli değerlerini (uykuya geçme süresi, hazırda bekletme süresi, kapak kapatma eylemi) değiştirir ve işi bitince sizin değerlerinizi geri yükler.
- **Linux:** Casama çalıştığı sürece, kapak kapatıldığında da dahil olmak üzere, systemd'den uykuya geçmemesini ister.

Kapalı bir dizüstü bilgisayarı çantada değil, serin kalabileceği bir yerde tutun.

### Önceden bilgisayarınızda olan botlar

Bu güncellemeden önce bilgisayarınıza taşınmış botlar, **Otomatik** ayarında kendi bilgisayarlarına geri döndü ve sizinkinde hâlâ izinliler. Bot bunu sohbetinde bir kez söyler. Bilgisayarınızda yaptığı dosyalar hâlâ orada ve kendi bilgisayarındaki dosyalara yeniden ulaşılabilir.

### Bilgisayar saatleri

**Otomatik** ayarındaki bir bot ihtiyaç duyduğunda kendi bilgisayarını başlatır ve bu bilgisayar saatlerini kullanır (Ücretsiz planda ayda 5 saat). **Yalnızca benim bilgisayarım** bunu önler. Bulut bilgisayarları olmayan, kendi barındırdığınız bir sunucuda bilgisayarınız botun sahip olduğu tek yerdir, bu yüzden **Yalnızca benim bilgisayarım** gibi davranır.

### Uygulamada

Herhangi bir cihazınızdan bilgisayarın paneli, uyanık veya uykuda yerine **Bağlı** veya **Çevrimdışı** gösterir. Bağlıyken her 5 saniyede yenilenen bir ekran görüntüsü ve paylaşılan klasörleriniz için **Dosyalar** görürsünüz. Orada dosyaları bot olmadan kendiniz açabilir, oynatabilir ve listeleyebilirsiniz; dosyaları değiştirmek ise yine izin verdiğiniz bir bot gerektirir. Panel yalnızca kendi bilgisayarınızda çalışanları sunar; bu yüzden canlı görünüm, terminal, geri yükleme noktaları veya uyku yoktur. Çevrimdışıyken o bilgisayarda Casama'yı açıp ayarı açmanızı söyler.

Kalıcı olarak durdurmak için ekranın altındaki **Bu bilgisayarı kullanmayı bırak ve eşleştirmeyi kaldır**'a dokunun.

::: tip
Botların bilgisayarınıza ulaşabilmesi için uygulamanın çalışıyor ve çevrimiçi olması gerekir. Bilgisayarınız asla korumalı bir bilgisayar gibi uykuya geçmez. Çevrimdışıyken **Otomatik** ayarındaki bir bot kendi bilgisayarıyla devam eder, **Yalnızca benim bilgisayarım** ayarındaki bir bot ise açık bir hata alır.
:::

## Yetenekler

Her yetenek siz onaylayana kadar kapalıdır.

| Yetenek | Botların yapabilecekleri |
| --- | --- |
| **Komut çalıştır (paylaşılan klasörler içinde)** | Kabuk komutları çalıştırma. Çalışma klasörü paylaşılan bir klasörün içinde olmalıdır. |
| **Paylaşılan klasörlerdeki dosyaları oku ve düzenle** | Yalnızca paylaşılan klasörler içinde dosya okuma, yazma ve arama. |
| **Tarayıcı kullan (sizinkinden ayrı, kendi tarayıcısı)** | Bilgisayarınızda kendine ait bir tarayıcı oturumunu yönetme. Diğer tarayıcı oturumlarınıza asla dokunmaz. Bkz. [Gezinme](#browsing). |
| **Masaüstü uygulamalarını kullan** | Masaüstünüzdeki uygulamaları açma ve kullanma. |
| **Yerel araçlar (MCP)** | Bu bilgisayara eklediğiniz MCP sunucularını çağırma. |
| **Mesajlar (iMessage)** | Yalnızca Mac. Bağlı bir iMessage sohbet uygulaması için iMessage okuma ve gönderme. |

Kendi bilgisayarınızdaki, botun çalışma alanı dışındaki dosyaları silmek gibi yüksek riskli eylemler, **Hareket etmeden önce sor** ve **Riskli işlemlerde sor** altında onayınızı ister. Bot **Kendi başına hareket et** olarak ayarlandığında, o araç için **Her zaman izin ver**'e dokunduğunuzda veya çalışma alanında [tam erişim](/guide/autonomy#full-access) açık olduğunda sormadan çalışırlar.

## Gezinme

Varsayılan olarak bir bot kendi bilgisayarında gezinir. Kendi Chrome'unuz (Chrome için Casama) değişmez. Bilgisayarınızdaki, **Tarayıcı kullan**'ın arkasındaki ayrı tarayıcı yalnızca şu durumlarda kullanılır:

- bot onu adıyla istediğinde, örneğin kendi bilgisayarını dışarıda tutan bir site için, ya da
- bir sayfa yalnızca bilgisayarınız tarafından sunulduğunda (`localhost:3000` gibi bir adres veya ev ağınızdaki bir adres) ve bot o sohbette bilgisayarınızda zaten çalışmışsa, örneğin orada bir geliştirme sunucusu başlattıktan sonra.

**Yalnızca benim bilgisayarım** ayarında tüm gezinme bilgisayarınızdaki o ayrı tarayıcıda olur.

## Paylaşılan klasörler

Botlar yalnızca paylaştığınız klasörlere ulaşabilir. Dosya yolları ve çalışma klasörleri, sembolik bağlantılar çözümlenerek bunlara göre kontrol edilir; böylece bir bağlantı bir botu paylaşılan klasörün dışına yönlendiremez. Bir klasörü yanındaki **x** ile kaldırın.

## Katman ve Durdur

Bir bot bilgisayarınızda işlem yaparken pencerelerinizin üstünde bir çubuk durur: "{bot} botu bu bilgisayarda çalışıyor: {action}". O botun çalıştırmasını hemen iptal etmek için **Durdur**'a dokunun. Bilgisayarınıza yalnızca kendi sohbetleriniz ulaşır: bir ekip arkadaşınızın aynı botla sohbeti asla ulaşmaz. Sistem tepsisi simgesi (Windows ve Linux) çalışan her botu **Durdur**, **İzin ver** ve **Reddet** ile listeler (bkz. [Windows ve Linux: sistem tepsisi](/guide/notch#windows-and-linux-the-tray)). Mac'te bunun yerine çentik ve menü çubuğu gösterir: bkz. [Çentikte ve menü çubuğunda botlar](/guide/notch).

## Yerel MCP sunucuları

Botlar, makinenizde çalışan MCP sunucularını (bir tasarım uygulaması veya bir kodlama ajanı için araçlar gibi) internete açmadan kullanabilir. Tokenlar ve ortam değerleri bilgisayarınızda kalır.

1. **Botların yapabilecekleri** altında **Yerel araçlar (MCP)**'yi açın.
2. **Yerel araçlar (MCP)** altında **Yerel MCP sunucusu ekle**'ye dokunun.
3. Bir **Ad** girin, ardından sunucuya nasıl ulaşılacağını seçin:
   - **Bir komut**: onu başlatan **Komut**, örneğin `npx -y @example/mcp-server`. Paylaşılan bir klasör içinde bir **Çalışma klasörü (isteğe bağlı)** seçebilir ve her satıra bir `KEY=value` olacak şekilde **Ortam** değerleri ekleyebilirsiniz.
   - **Bir adres**: `http://127.0.0.1:3845/mcp` gibi bir **Adres**, ardından nasıl oturum açtığı (aşağıya bakın).
4. **Yerel MCP sunucusu ekle**'ye dokunun.

### Bir adreste oturum açma

**Giriş** altında sunucunun ne istediğini seçin:

- **Yok**: hiçbir şeye ihtiyacı yok.
- **Token**: tokenı yapıştırın. `Authorization: Bearer <token>` olarak gönderilir.
- **Üstbilgi**: `X-API-Key` gibi bir üstbilgi adı ve değeri.
- **Tarayıcı**: Casama, T3 Code'un ve birçok barındırılan sunucunun çalıştığı gibi oturum açıp onaylayabilmeniz için tarayıcınızı açar. Casama oturumu kendisi yeniler. Oturumun süresi dolarsa satır **Giriş gerekiyor** der ve sunucuyu denemeye çalışan bir bot sohbette bir kart gösterir. Satırdaki veya bu bilgisayardaki karttaki **Giriş yap**'a dokunun.

Tokenlar, üstbilgi değerleri ve oturumlar bu bilgisayarda uygulamanın güvenli depolamasında kalır. Çalışma alanınız yalnızca bir sunucunun hangi tür oturum açma kullandığını bilir.

### Ağınızdaki adresler

Bu bilgisayardaki bir adres (`127.0.0.1`, `localhost`, `::1`) olduğu gibi çalışır. Ağınızın başka bir yerindeki bir sunucuyu, örneğin `http://192.168.1.20:8080/mcp`, ya da herhangi bir yerdeki bir `https` adresini de ekleyebilirsiniz. Form önce sizi uyarır: bu bilgisayarı kullanabilen botlar o zaman bu bilgisayar aracılığıyla o sunucuya ulaşabilir. Düz `http` yalnızca yerel ağ adresleri için kabul edilir.

Yalnızca eski HTTP+SSE aktarımını konuşan sunucular (genellikle adresi `/sse` ile biten) da çalışır.

### Diğer uygulamalardan ekleyin

T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex veya Windsurf'te zaten kurduğunuz sunucuları bulmak için **Ekle**'nin yanındaki indirme simgesine (**Diğer uygulamalardan ekle**) dokunun. Eklenecekleri seçin. Bu ayarlar yalnızca `${GITHUB_TOKEN}` gibi bir değere atıfta bulunuyorsa ve o değer ayarlı değilse, onu yazın. İnternetteki sunucular varsayılan olarak seçilmez: bunlar genellikle bir çalışma alanı bağlantısı olarak daha iyidir. T3 Code tarayıcıda oturum açmayla eklenir ve adresi değişirse Casama onu izler.

### Bir sunucudan gelen sorular

Bazı sunucular bir görevin ortasında size, örneğin hangi ortama dağıtım yapılacağı gibi bir şey sorar. Soru, sohbette sunucunun formuyla bir kart olarak görünür. Yanıtınızı **Gönder** ile gönderin ya da **Reddet**'e dokunun. Botun çağrısı en fazla 10 dakika bekler; bundan sonra veya çalıştırma durursa soru kapanır. Yalnızca sohbeti başlatan kişi veya bir çalışma alanı yöneticisi yanıtlayabilir. Yanıtınız sunucuya gider ve saklanmaz. Bu, barındırılan MCP bağlantıları için de çalışır.

Nasıl çalışır:

- Komut tabanlı bir sunucu, bir bot onu ilk kullandığında başlar ve 10 dakika boşta kaldıktan sonra durur.
- Yeni sunucular bu bilgisayarın izin verdiği botlara bağlanır. Onları diğer botlara yalnızca siz bağlayabilirsiniz.
- Bir bot hangi bilgisayarda çalışacak şekilde ayarlanmış olursa olsun aynı şekilde çalışırlar.
- Komut çalışma alanınıza görünür. Ortam değerleri uygulamanın güvenli depolamasında tutulur ve makinenizden asla çıkmaz.
- Bir çağrı varsayılan olarak en fazla 30 dakika çalışabilir ve sunucu ilerleme bildirdiği sürece canlı kalır. İlerleme botun zaman çizelgesinde görünür ve çalıştırmayı iptal etmek çağrıyı da iptal eder.
- Bilgisayarınız çevrimdışıysa bot açık bir hata alır ve sunucu bir dahaki sefere bağlı kalır.
- Bu bilgisayar çevrimiçi olduğu sürece botlar yerel MCP sunucularını telefonlar ve web dahil herhangi bir cihazdan kullanabilir. Sunucu eklemek yalnızca masaüstü uygulamasında çalışır.

Barındırılan MCP sunucuları ve yapay zeka uygulamalarını Casama'ya bağlamak için bkz. [MCP](/guide/mcp).

## Kodlama ajanları

**Kodlama ajanları** bölümü uygulamanın bu bilgisayarda bulduğu kodlama ajanlarını listeler: Claude Code (`claude`), Codex (`codex`), Cursor'ın komut satırı ajanı (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) ve Casama'nın listesindeki diğerleri; liste sunucudan gelir, bu yüzden yeni ajanlar uygulama güncellemesi olmadan görünür. Botlar kodlama görevlerini onlara devredebilir ve bunlar paylaşılan klasörlerinizde kendi oturumlarınızla çalışır.

Kodlama ajanları komut olarak çalışır, bu yüzden **Komut çalıştır**'ın açık olması gerekir. Kapalıysa bu bölümde **Aç**'a dokunun. Yanında **İzin ver** olan bir ajan bu bilgisayarda henüz çalışmamıştır: ona bir kez dokunun, botlar ona görev devredebilsin.

**Özel ajan ekle**, Casama'nın listelemediği bir ajanı ekler: bir ad, `{task}` içeren komut, yanıtının nasıl okunacağı ve bir süre sınırı; ayrıca ondan "pong" yanıtı vermesini isteyen bir **Test et** düğmesi. Kendi ajanlarınız **Sizinki** etiketini gösterir, yalnızca bu bilgisayarda ve yalnızca sizin için çalışır; çalışma alanındaki başka hiç kimse onları göremez veya değiştiremez. Bkz. [Kodlama ajanları](/guide/coding-agents).

## Hızlı sor'da masaüstü bağlamı

**Hızlı sor**'u her yerden açmak için macOS'ta Cmd+Shift+K, Windows ve Linux'ta Ctrl+Shift+K tuşlarına basın. Casama'nın penceresi öne gelmeden hemen önce uygulama neye baktığınızı okur:

- öndeki uygulama ve pencere başlığı,
- seçtiğiniz metin (**Seçili metin**),
- geçerli tarayıcı sekmesinin başlığı ve adresi.

Her bölüm, göndermeden önce kapatabileceğiniz bir çip olarak görünür. Tuttuğunuz bölümler mesajınızdan sonra eklenir. Ekranınızın bir görüntüsünü eklemek için **Ekran görüntüsü ekle**'ye dokunun; görüntü alınırken Casama'nın penceresi kenara çekilir ve görüntü bir sohbet eki gibi botun bilgisayarına yüklenir.

Bağlam yalnızca kestirmeye bastığınızda okunur ve bir kez kullanılır. Eksik araçlar veya izinler hata değil, daha az bağlam anlamına gelir.

| Platform | Nereden okur |
| --- | --- |
| macOS | Uygulama ve pencere için System Events, Erişilebilirlik seçimi ve sekme için Chrome, Arc, Brave, Edge, Vivaldi, Opera veya Safari |
| Windows | Ön plandaki pencere ve seçim için UI Automation |
| Linux | `xdotool` ve birincil seçim |

macOS'ta seçim ve pencere başlığı Erişilebilirlik izni, tarayıcı sekmesi tarayıcıyı denetleme izni (Otomasyon), ekran görüntüleri ise Ekran Kaydı izni gerektirir.

## İzinleri açma

Bir botun, Mac'te Erişilebilirlik veya Ekran Kaydı gibi açmadığınız bir izne ihtiyacı olduğunda sohbette her izin için bir düğme içeren bir kart gösterir. Bir düğmeye dokunun; Casama sistemin istemini gösterir ya da Sistem Ayarları'nda anahtarın bulunduğu sayfayı tam olarak açar. Anahtarı her zaman siz çevirirsiniz; hiçbir şey sizin yerinize bir izni açamaz. Bilgisayar değişikliği görür görmez her satır Açık'a döner. Ekran Kaydı, Casama yeniden başladıktan sonra etkili olur, bu yüzden satırı bir Yeniden başlat düğmesi sunar. Her şey açık olduğunda Devam et, bota işine devam etmesini söyler.

Kart herhangi bir cihazınızdan çalışır: telefonunuzda dokunun, sayfa Mac'inizde açılsın. Şimdi değil, o botun aynı izni o bilgisayarda bir gün boyunca istemesini durdurur. Bulunduğunuz cihazın tüm izinlerini Ayarlar → İzinler'de görebilir ve değiştirebilirsiniz.

## Bilgisayarınızdaki dosyaları arayın

Bir bot bilgisayarınızda çalışırken yalnızca paylaşılan klasörlerinizin içinde dosya arayabilir. macOS'ta Spotlight'ı, Windows'ta Windows Arama dizinini, Linux'ta `locate` (veya `find`) komutunu kullanır. Sonuçlar bot görmeden önce sunucuda paylaşılan klasörlerinize göre yeniden filtrelenir.

## İzlenen klasörler ve etkinlik

**Ayarlar → Gelişmiş → Cihaz bağlantıları** altında iki ilgili özellik bulunur:

- **İzlenen klasörler**: seçtiğiniz bir klasördeki yeni bir dosya, "İndirilenler'deki yeni PDF'leri dosyala" gibi bir rutin başlatabilir. Uygulama dosyanın büyümesi durana kadar bekler ve yarım kalmış indirmeleri ve gizli dosyaları atlar. Yalnızca klasör ve dosya adları paylaşılır. Bkz. [Rutinler](/guide/routines#device-triggers).
- **Bilgisayar etkinliği** (varsayılan olarak kapalı): gün sonu özetleri ve zaman takibi için hangi uygulamaları ne kadar süre kullandığınızın saatlik bir özeti. Asla seçimleri, ekran görüntülerini veya tuş vuruşlarını içermez. Bkz. [Cihazlar](/guide/devices).

## iMessage

iMessage'ın bot API'si yoktur, bu yüzden işi kendi Mac'iniz yapar.

1. Mac'inizde **Ayarlar → Gelişmiş → Botlar için bu bilgisayarı kullan** bölümünde **Mesajlar (iMessage)**'ı açın.
2. Mesajlar geçmişinizi okuyabilmesi için macOS Sistem Ayarları'nda Casama'ya Tam Disk Erişimi verin.
3. Botta bir iMessage sohbet uygulaması bağlayın. Bkz. [Sohbet uygulamaları](/guide/chat-apps).

Casama, Mac'iniz aracılığıyla her dakika yeni mesajları kontrol eder ve yanıtları AppleScript ile gönderir. İlk kontrol yalnızca nereden başlanacağını kaydeder, böylece eski mesajlar asla yanıtlanmaz. Onu yalnızca Mac'in sahibi bağlayabilir ve yalnızca o Mac'te izinli bir bot için.

## Sınırlar

- Kendi bilgisayarınızda canlı görünüm, terminal, kontrol noktaları veya uyku yoktur. Bunlar korumalı bir bilgisayar gerektirir.
- iMessage yalnızca metindir (ek veya görsel yok) ve grup sohbetleri desteklenmez.
- Kodlama ajanları ve yerel MCP sunucuları, masaüstü uygulamasının çalışıyor ve çevrimiçi olmasını gerektirir. **Yalnızca botun bilgisayarı** ayarında bilgisayarınızdaki kodlama ajanları da kullanılmaz.
- Mac'te bu, [casama.ai/download](https://casama.ai/download) adresindeki uygulamayı gerektirir. Mac App Store sürümü, komut çalıştırmaya veya uygulamanın dışında bir tarayıcı başlatmaya izin vermeyen Apple'ın korumalı alanında çalışır; bu yüzden Mac'inizi botlara ödünç veremez. Bkz. [hangi Mac uygulamasını edinmelisiniz](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Henüz yok: Hızlı sor bağlamında Windows tarayıcı sekmesi ve macOS Takvim ile Anımsatıcılar.

## İlgili

- [Bilgisayarlar](/guide/computers)
- [Kodlama ajanları](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Sohbet uygulamaları](/guide/chat-apps)
- [Cihazlar](/guide/devices)
