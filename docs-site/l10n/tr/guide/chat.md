# Bir botla sohbet

Sohbet, bir bota iş verdiğiniz ve işin nasıl yapıldığını gördüğünüz yerdir: yanıtları, attığı her adım, yaptığı dosyalar ve size sorduğu sorular. Her bot kendi konuşmalarını tutar ve bir sohbette öğrendiğini diğerlerinde hatırlayabilir.

## Bir konuşma başlatın

1. Kenar çubuğunda bir bot seçin (telefonda **Sohbetler**'de ona dokunun).
2. Mesaj alanına yazın ve gönderin.

Bir bilgisayarda Casama, en son açık olan sohbeti yazmaya hazır olarak açar.

Bir botu açmak sizi onunla olan **Genel** sohbetinize götürür. Gündelik konuşmalarınızı orada yaparsınız; bot da size oradan ulaşır: sabah özetleri, rutin sonuçları ve öneriler oraya düşer.

Kendine ait bir alan gerektiren işler bir **konu** içinde çalışır:

- Bir önerideki **Yap**, botun işi yaptığı bir konu açar, ardından Genel'e konunun bağlantısıyla tek satırlık bir sonuç gönderir.
- Kendiniz bir konu başlatmak için **Yeni konu**'yu seçin.
- Hareketli konular Genel'in üstünde çipler olarak görünür. Önce **Sizden yanıt bekliyor**, ardından botun üzerinde çalıştıkları gelir.
- **Tüm konular** hepsini listeler. Bir hafta boyunca hareketsiz kalan konular **Daha eski** altına taşınır.
- Bir konunun içindeyken **Genel** çipi sizi geri götürür.

Yeni konular başlıklarını ilk mesajlarından alır. Bir konuyu yeniden adlandırmak veya sabitlemek için sohbetin **Daha fazla** menüsünden (**…**) **Konular**'ı açın ve konunun satırındaki menüyü kullanın: **Yeniden adlandır**, **Sabitle** veya **Sabitlemeyi kaldır**. Sabitlenmiş konular, Genel'den ve sizi bekleyen her şeyden sonra üst sıralarda kalır ve asla **Daha eski** altına taşınmaz. Genel yeniden adlandırılamaz veya sabitlenemez.

Uzun sohbetler hızlı ve ucuz kalır: bir sohbetin geçmişi yaklaşık 16.000 tokenı geçtiğinde bot en son kısmı kelimesi kelimesine, geri kalanını ise özet olarak tutar.

Açık bir sohbet her cihazda canlı kalır. Telefonunuzdan gönderdiğiniz bir mesaj, aynı sohbetin açık olduğu dizüstü bilgisayarınızda botun akarak gelen yanıtıyla birlikte görünür; paylaşılan bir sohbetteki ekip arkadaşı veya ona mesaj gönderen bir rutin için de aynısı geçerlidir. Bot listesi de canlı güncellenir, böylece bir cihazda yapılan bot diğerlerinde görünür.

Masaüstünde ve web'de **Enter** gönderir, **Shift+Enter** yeni satır başlatır. Telefonlarda gönder düğmesini kullanın. Henüz göndermediğiniz bir mesaj, siz gönderene veya oturumu kapatana kadar web'de de taslak olarak saklanır.

## Bot çalışırken

Bot önce ne yapacağını kısa bir satırla söyler, ardından sessizce çalışır; kullandığı her araç (bir komut, bir dosya, tarayıcı, bir web araması) sohbette bir adım olarak görünür. İlkinden sonraki kısa ilerleme satırları, sessiz bir dakika geçmedikçe (veya not uzun olmadıkça) bekletilir; böylece adım listesi ilerlemeyi gösterirken sohbet temiz kalır. Daha uzun çalıştırmalar önceki adımları **Önceki … adımı göster** arkasına daraltır.

- **Durdur** mevcut çalıştırmayı sonlandırır. Mesaj alanı boşken **Gönder**'in yerinde görünür. Durdurulmuş bir istek durdurulmuş kalır: siz yeniden istemedikçe bot onu bir sonraki mesajınızda tekrar ele almaz.
- **Etkinlik** (**Daha fazla** menüsünü açın, ardından **Bot profili** → **Gelişmiş** → **Etkinlik**) botun her çalıştırmasını listeler. Her çalıştırma, her olayı, maliyetini ve tokenlarını içeren bir **Çalıştırma zaman çizelgesi** açar.
- Bir çalıştırma başarısız olursa sohbet nedenini sade bir dille, **Ayrıntılar** ve **Çalıştırma zaman çizelgesini aç** ile birlikte söyler.
- Bir çalıştırma tüm adımlarını veya süresini kullanırsa bot yine de neyi bitirdiğini, onu neyin engellediğini ve ne önerdiğini yanıtlar; yanıtın altında **Devam et** görünür, böylece kaldığı yerden tek dokunuşla devam edebilirsiniz.
- Bir bota başka bir sohbetten ne yaptığını sorun; başka yerdeki işini bilir.

### O çalışırken daha fazlasını gönderin

Beklemeniz gerekmez. Tek botlu bir sohbette, bot çalışırken yazmaya başlayın; **Durdur**, **Gönder**'e dönüşür. Mesajınız süren çalıştırmaya katılır: bot bir sonraki adımından önce, çalışırken gönderildiği işaretlenmiş olarak onu okur ve onu işe katmaya, ona geçmeye ya da önce bitirmeye karar verir. Çalıştırma mesajınızı görmeden biterse mesaj kendi takip çalıştırmasını alır.

Grup sohbetleri farklı çalışır: oradaki her mesaj, uyandırdığı botlar için yeni çalıştırmalar başlatır. Bkz. [Grup sohbetleri](/guide/group-chats).

## Dosya ekleyin

1. **Ekle**'yi, ardından **Dosyalar**, **Fotoğraf kitaplığı** veya **Fotoğraf çek**'i seçin. Masaüstünde ve web'de dosyaları sohbete bırakabilir ya da **Cmd+V** (macOS) veya **Ctrl+V** ile bir resim yapıştırabilirsiniz. Android'de başka bir uygulamadan Casama'ya resim, video veya dosya paylaşabilirsiniz.
2. Dosyalar hemen botun bilgisayarındaki `~/workspace/uploads` klasörüne yüklenir. Gönder, yüklemeler bitene kadar bekler.
3. Mesajınızı yazın ve gönderin.

| Kural | Sınır |
| --- | --- |
| Mesaj başına dosya | 10 |
| Tek bir dosyanın boyutu | 25 MB |
| Görsel modellere de gösterilen resimler | İlk 4 tanesi, her biri en fazla 5 MB |

Her model ekli dosyaların listesini (yol, ad, tür ve boyut) görür ve bunları kendi bilgisayarında açabilir. **Fotoğraf kitaplığı** mobilde ve macOS'ta, **Fotoğraf çek** mobilde kullanılabilir. Bilgisayarı olmayan bir bot ek alamaz. Dosyalar botun varsayılan bilgisayarına, o yoksa kendi bilgisayarına, o da yoksa ekip bilgisayarına gider; asla çalışma alanındaki başka bir bilgisayara gitmez.

## Botun paylaştığı dosyalar

Bir bot bir dosya yaptığında onu botun bilgisayarındaki yoluyla bağlar, örneğin `[report.md](workspace/report.md)`. Bu dosyalar yanıtın altında görünür: görseller (PNG, JPEG, GIF, WebP) küçük resim olarak; belgeler, veriler, kod, arşivler, ses ve video ise dosya kartı olarak, yanıt başına en fazla 8 tane.

Botun oluşturduğu görseller ve videolar, botun bilgisayarı olmasa bile yanıtının altında kendiliğinden görünür. Botun bilgisayarındaki videolar, bilgisayar uyandığında ilk kareyi ve uzunluğunu gösterir; onlara bakmak uyuyan bir bilgisayarı asla uyandırmaz.

Casama, bot hangi anahtarı veya modeli kullanırsa kullansın her görsel ve video isteğini oluşturmadan önce kendisi kontrol eder: reşit olmayanları içeren cinsel içerik, gerçek kişilerin cinsel veya çıplak resimlerini (gönderdiğiniz bir fotoğraftan da dahil) ya da açık şiddet ve vahşet içeren görseller oluşturmaz; bot da size nedenini söyler.

Önizlemeyi açmak için bir dosyaya dokunun, ardından **Aç**, **Kaydet** veya **Paylaş**'ı seçin. Önizlemesi olmayan dosyalar da açılabilir veya kaydedilebilir. Bir botun bilgisayarında yaptığı her şey de **Dosyalar** bölümünde kalır; bkz. [Bilgisayarlar](/guide/computers). Bir yanıtın bağlantı verdiği dosyalar [Kitaplık](/guide/library)'ta da saklanır. Bir botun yanıtı orada olmayan bir dosyaya bağlantı veriyorsa Casama, siz görmeden önce botun yanıtı düzeltmesini sağlar.

## Bilgisayar olmadan resim ve belge düzenleyin

Bir bot, bilgisayarı olmasa bile ya da kendi bilgisayarınızı kullanıp siz hiçbir klasör paylaşmamışken sohbetten bir resim veya belge üzerinde çalışabilir. Yeni kopya yanıtının altında görünür, orijinal olduğu gibi kalır.

- **Resimler:** bir kutuya veya şekle (kare, 16:9, 4:5 vb.) kırpma, yeniden boyutlandırma, döndürme, çevirme, PNG, JPEG ve WebP arasında dönüştürme ya da daha küçük bir dosya yapma. Konum ve kamera ayrıntıları kopyadan kaldırılır.
- **Belgeler:** bir PDF, Word dosyası (.docx), CSV, Markdown, HTML veya metin dosyasının metnini okuma. Taranmış PDF'lerde okunacak metin yoktur.
- **PDF'ler:** PDF'leri ve fotoğrafları tek bir PDF'te birleştirme (makbuzlar, taramalar), sayfaları tutma, yeniden sıralama veya çıkarma, sayfaları döndürme ya da bir PDF'i parçalara bölme.
- **Yeni PDF ve Word dosyaları:** bir şeyi "PDF olarak" veya "Word belgesi olarak" isteyin, bot yazsın: başlıklar, listeler, tablolar, alıntılar, kod ve sohbetteki resimler, sayfa numaralarıyla. Çince, Japonca ve Korece de çalışır.
- **QR kodları:** bir bağlantı, metin veya Wi-Fi ağı için kod oluşturma ya da bir fotoğraftakini okuma.

Her dosya en fazla 50 MB, resimler en fazla yaklaşık 50 megapiksel olabilir. iPhone HEIC fotoğrafları botun bilgisayarını gerektirir. Video değişiklikleri de bilgisayarını gerektirir.

Bir bot, yanıtının altında çalınan seslendirme gibi sesli içerik de oluşturabilir. Bkz. [Ses ve aramalar](/guide/voice#bots-that-make-spoken-audio).

## Etkileşimli kartlar

Seçimler ve kısa formlar için bir bot, sizden yazmanızı istemek yerine sohbette etkileşimli bir kart gösterebilir: düğmeler, seçenek çipleri, birkaç alan. Kurulum görüşmesi ve karşılama sohbeti bunları kullanır.

- Bir düğmeye dokunun ya da alanları doldurup gönderin. Yanıtınız, seçtiklerinizi özetleyen normal bir mesaj olarak gönderilir.
- Bir yanıt listesi harflerle sıralanır (A, B, C…). İki veya daha fazla soru içeren bir kart soruları tek tek sorar: yanıtlayın ve **İleri**'ye ya da **Atla**'ya dokunun; son adımda kartın kendi düğmesi vardır.
- Yanıtlanmış bir kart ileti dizisinde soluk ve **Gönderildi** olarak işaretli kalır.
- Bir bot aynı anda bir kart gösterir ve devam etmeden önce yanıtınızı bekler.
- Bir formun gönder düğmesi, gereken alanlar (bir ad veya geçerli bir e-posta gibi) doğru doldurulana kadar kapalı kalabilir. Neyin eksik olduğunu görmek için üzerine gelin veya uzun basın.
- Bir kart bir harita gösterebilir ya da oynat düğmesiyle bir video veya ses klibi çalabilir.
- Botlar bir kartta şifre veya anahtar istemez, çünkü gönderdiğiniz şey sohbette kalır. Bunun yerine değeri gizli bilgilerinize kaydeden korumalı bir kartla isterler.
- Bir karttaki bağlantılar tarayıcınızda açılır ve yalnızca web adresleri için çalışır.
- Bir kart çizilemezse "Yanıtın bu kısmı gösterilemedi." mesajını görürsünüz.

Kartlar açık A2UI protokolünü kullanır ve uygulama tarafından kendi temasında yerel olarak çizilir. Bir kart göstermek asla onayınızı gerektirmez.

## / ile bir beceri kullanın

Bir botun belirli bir beceriyi izlediğinden emin olmak için onu mesajınıza ekleyin.

1. Boş bir mesaj alanına `/` yazın. Botun etkin becerileri **Beceri ekle** altında görünür.
2. Filtrelemek için yazmaya devam edin, ardından bir beceri seçin. Alanın üstünde bir çip olarak görünür.
3. Mesajınızı yazın ve gönderin.

Bot başlamadan önce becerinin talimatlarını yükler. Bir mesaja en fazla beş beceri ekleyebilirsiniz. Bkz. [Beceriler](/guide/skills).

## Düzenleyin ve yeniden gönderin

Gönderdiğiniz bir mesajı değiştirebilir ve konuşmayı o noktadan yeniden çalıştırabilirsiniz.

1. Mesajınıza uzun basın (veya fareyle sağ tıklayın) ve **Düzenle**'yi seçin.
2. Metni değiştirin ve gönderin. Bot yeni sürümü yanıtlar.

Orijinal sürüm ve yanıtları saklanır. Birden fazla sürümü olan mesajlar, aralarında geçiş yapmak için oklar (**Önceki sürüm**, **Sonraki sürüm**) gösterir. Orijinaldeki ekler ve beceriler de gelir. Modele yalnızca gösterilen sürüm ulaşır.

Düzenleme, tek botlu sohbetlerde kendi mesajlarınızda çalışır; bir çalıştırma sürerken çalışmaz.

## Mesaj eylemleri

Fareyle bir mesajın üzerine gelerek altındaki küçük çubukta eylemlerini görün. Sağ tıklama bunları metin menüsüne ekler. Dokunmatik ekranda bir mesaja uzun basın: siz basılı tutarken balon biraz küçülür, ardından menü açılır.

| Eylem | Ne yapar |
| --- | --- |
| **Kopyala** | Metni kopyalar. |
| **Düzenle** | Yalnızca kendi mesajlarınız; yukarıya bakın. |
| **Sesli oku** | Bir yanıtı botun sesiyle okur. Bkz. [Ses ve aramalar](/guide/voice). |
| **Metni seç** | Bir kısmını seçebilmeniz için metni açar (yalnızca menüde). |
| **Paylaş** | Sisteminizin paylaşım sayfasını açar. |
| **Yeniden oluştur** | Bir botun yanıtında: aynı soruyu yeniden sorar. Eski yanıt, bir düzenlemede olduğu gibi bir ok uzaklıkta kalır. Yalnızca tek botlu sohbetlerde. |
| **Mesajı sil** | Bir mesajı sohbetteki herkes için kaldırır. Etrafındaki mesajlar kalır. |

Yeniden oluştur ve Mesajı sil, bot çalışırken gizlenir. Kendi mesajlarınızı silebilirsiniz; sohbeti başlatan kişi ve botun yöneticileri sohbetteki herhangi bir mesajı silebilir.

## Mesajlar ne zaman gönderildi

Sohbet, günün değiştiği yere küçük bir etiket koyar ("Bugün · 15:42", "Dün · 09:05", "Pzt, 16 Kas · 08:15") ve gün içinde bir saat veya daha uzun bir aradan sonra saati gösterir. Bir mesajın kendi saati menüsündedir: uzun bastığınızda en üstte ya da fareyle üzerine geldiğinizde çubuğun sonunda (tam tarih için saatin üzerine gelin). Ekran okuyucular saati her mesajdan sonra okur.

## Tepkiler

Sizin veya botun herhangi bir mesajına bir emojiyle tepki verin:

- **Dokunma:** bir mesaja uzun basın ve menünün üstündeki 👍 ❤️ 😂 😮 😢 👎 emojilerinden birine ya da herhangi bir emoji için **+**'ya dokunun. ❤️ göndermek için bir mesaja çift dokunun.
- **Fare:** bir mesajın üzerine gelip çubuğundaki gülen yüze tıklayın ya da sağ tıklayıp **Tepki ver**'i seçin.

Her emoji, mesajın altında kaç kişinin tepki verdiğini gösteren bir çip olarak görünür; sizinki çerçevelidir. O tepkiyi eklemek için bir çipe dokunun ya da geri almak için kendinizinkine dokunun. Kimin tepki verdiğini her emoji için bir sekmeyle görmek için bir çipi basılı tutun (fareyle sağ tıklayın); kendinizinkini kaldırmak için oradaki kendi satırınıza dokunun.

Mesaj başına bir tepkiniz olur: başka bir emoji seçmek onun yerini alır. Sohbetteki herkes tepkileri anında, her cihazda görür. Tepkiler bildirim göndermez.

**Bot onları görür.** Bir tepki asla bir çalıştırma başlatmaz; bot o sohbette bir sonraki çalıştığında geçmişi önceki mesajlardaki tepkileri not eder. Bir 👍 veya ❤️ bota bir yanıtın işe yaradığını söyler; bir 👎 veya 😢 bir düzeltme gibi sayılır ve bir beceri kullanan bir yanıtta botun becerinin daha iyi bir sürümünü önermesine yol açabilir (bkz. [Beceriler](/guide/skills)).

**Bot da arada bir tepki verir.** Mesajınız bir duygu taşıdığında (iyi bir haber, bir şaka, nazik bir şey, zor bir şey) bot ona bir emoji koyabilir ve yine de yanıtını yazar. Yalnızca hızlı altı emojiyi değil, uyan herhangi bir emojiyi seçer. "Teşekkürler" gibi yanıt gerektirmeyen bir mesaj yalnızca bir 👍 alabilir. Çoğu mesaj tepki almaz: mesajlarınızdan birine tepki verdikten sonra bot sonraki üç mesajınıza dokunmaz. Bottan tepki vermeyi bırakmasını isteyin, bırakır ve bunu sonraki sohbetler için hatırlar. Bir sohbet uygulamasından gelen sohbetlerde botun tepkisi orada da görünür (bkz. [Sohbet uygulamaları](/guide/chat-apps#reactions)).

## Bir sohbette bulun

**Daha fazla** menüsünü (**…**) açın ve **Sohbette bul**'u seçin ya da **Cmd+F** (macOS) veya **Ctrl+F** tuşlarına basın. Eşleşmeleri görmek için yazın ve aralarında gezinin. Bul, o ana kadar yüklenen mesajlara bakar; daha eskilerini yüklemek için yukarı kaydırın.

## Bir sohbeti silin

1. Sohbette **Daha fazla** menüsünü (**…**) açın ve **Sohbeti sil**'i seçin. Bir sohbeti **Konular**'dan da silebilirsiniz: satırındaki menüyü kullanın. Genel'i silerseniz en son konunuz Genel olur.
2. Bot bu sohbette bir şeyler yaptıysa onay penceresi bunları sayar ve **Burada yapılan N şeyi de sil** seçeneğini sunar. Siz işaretlemedikçe kapalıdır.
3. Onaylayın.

Sohbetin mesajları, fotoğrafları ve dosyaları onu görebilen herkes için silinir. Kullanım kayıtları kalır ve botun sohbetten hatırladığı her şey hafızasında kalır. Tek botlu silinmiş bir sohbet sıfırdan başlar; silinmiş bir grup sohbeti sizi sohbetlerinize geri götürür. Bot bir sohbette çalışırken onu silemezsiniz.

Başlattığınız sohbetleri silebilirsiniz. Bir botu yönetenler onunla olan herhangi bir sohbeti silebilir. Her şeyi bir kerede temizlemek için botun profilini açın ve **Tüm sohbetleri sil**'i seçin; grup sohbetlerine ve botun meşgul olduğu sohbetlere dokunulmaz. Bunun yerine tek bir mesajı kaldırmak için **Mesajı sil**'i kullanın (bkz. [Mesaj eylemleri](#message-actions)).

## Bir sohbeti dışa aktarın veya paylaşın

Bunlar şimdilik [API](/develop/api) üzerinden çalışır; uygulamada henüz bunlar için bir düğme yok.

- **Dışa aktarma:** `GET /v1/conversations/{id}/export`, sohbeti Markdown olarak ya da `?format=json` ile JSON olarak indirir. Her mesajda yazarı, zamanı, metni ve ekli dosyaların adları bulunur. Yalnızca sohbetin gösterilen sürümünü ve yalnızca sizin görebildiklerinizi içerir.
- **Salt okunur bağlantı:** `{"public": true}` ile `POST /v1/conversations/{id}/share`, sohbeti ona sahip olan herkese salt okunur olarak gösteren bir bağlantı döndürür. Ekler paylaşılmaz, adlarıyla listelenir. Yeniden paylaşmak yeni bir bağlantı verir ve eskisini durdurur; `{"public": false}` paylaşımı durdurur.

Yalnızca sohbeti başlatan kişi ve botun yöneticileri onu paylaşabilir. Cihazlarınızdan kişisel veriler içeren özel bir sohbet paylaşılamaz.

## Sohbetinizdeki rutinler

Sohbette bir bottan bir şeyi daha sonra yapmasını istediğinizde ("bir saat sonra hatırlat", "hafta içi her gün 9'da"), size sormadan bir rutin oluşturur. Rutinin sonuçları bir bildirimle aynı sohbete geri gelir. İleti dizisinde, bir rutinin başlattığı çalıştırma sizden gelen bir mesaj yerine **"…" rutini çalıştı** olarak görünür.

Ayarlar'da yapılan rutinler ve sabah özetleri o botla olan **Genel** sohbetinize gönderilir. Bkz. [Rutinler](/guide/routines).

## Arama

Arama, çalışma alanı genelinde mesajları, sohbetleri, anıları, becerileri, rutinleri, talepleri ve dosyaları bulur.

- **Masaüstü ve web:** **Cmd+K** (macOS) veya **Ctrl+K** tuşlarına basın ya da kenar çubuğundaki arama düğmesini kullanın.
- **Telefonlar:** **Sohbetler** başlığındaki, **+**'nın yanındaki arama düğmesi.

Siz yazmadan önce arama nereye gidebileceğinizi önerir: **Son aramalar** (bu cihazda saklanır), son konuştuğunuz botlarla **Kaldığınız yerden devam edin**, sizi bekleyen bir şey varken **Sizden yanıt bekliyor** ve Hızlı sor, Görevler, Beceriler ve Ayarlar için **Git**.

İlk harften itibaren eşleşen botlar ve yerler **En iyi sonuçlar** altında görünür. İki harften itibaren sunucunun sonuçları türe göre gruplanarak onlara katılır. Yalnızca o türü aramak için alanın altındaki bir çipe (**Tümü**, **Sohbetler**, **Anılar**, **Beceriler**, **Rutinler**, **Talepler** veya **Dosyalar**) dokunun; her çip kaç sonuç bulduğunu gösterir. Hiçbir şey eşleşmezse **… botuna "…" hakkında sor**, son konuştuğunuz botla bir Hızlı sor başlatır.

Sonuçlar öğenin kendisini açar: bir mesaj, ona kaydırılmış olarak sohbetini açar; bir anı düzenleyicisini açar; bir rutin listesinde vurgulanır; bir talep kendi sayfasını açar; dosyalar önizlemede açılır. Tablette veya bilgisayarda bir sonucu açmak için ok tuşlarını ve **Enter**'ı, temizlemek veya kapatmak için **Esc**'yi kullanın. Arama yalnızca görebildiğiniz botları ve sohbetleri kapsar.

Dosya araması, uyanık olan en fazla üç bilgisayarda `~/workspace` altındaki adlara ve içeriklere bakar. Uyuyan bilgisayarlar bir arama için uyandırılmaz; dosyalarını dahil etmek için birini başlatın. Bekleyen veri şifrelemesi açıkken arama, şifrelenmiş metindeki tam sözcüklerle değil, başlıklar ve anlamla eşleşir. Bkz. [Gizlilik ve güvenlik](/guide/privacy).

## Kestirmeler

| Kestirme | Nerede | Ne yapar |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | Masaüstü ve web uygulaması | Aramayı açar. |
| **Cmd+F** / **Ctrl+F** | Bir sohbette, masaüstü ve web uygulaması | Sohbette bul. |
| **Cmd+V** / **Ctrl+V** | Bir sohbette, masaüstü ve web uygulaması | Panodan bir resim ekler. |
| **Cmd+Shift+K** ya da **Ctrl+Shift+K** | Masaüstü uygulaması, bilgisayarın her yerinde | **Hızlı sor**'u açar: seçtiğiniz botla yeni bir sohbet başlatan hızlı bir istek. |
| **Bir bota sor**, **Bir rutin çalıştır**, **Benden yanıt bekleyen ne var** | iOS 16 ve macOS 13 veya sonrasında Siri, Spotlight ve Kestirmeler. Gönder, Taslak, Ara ve Bir sohbeti aç için iOS 27 veya macOS 27 gerekir. | Bkz. [Siri](#siri). |
| **Hızlı sor**, **… botuna sor**, **… çalıştır** | Android'de uygulama simgesine uzun basın | Hızlı sor, ilk iki botunuzdan birine sorun veya ilk rutininizi çalıştırın. |

## Siri

**Bir sonraki uygulama güncellemesinde geliyor.** Mağazalardaki uygulamalarda bu Siri eylemleri henüz yok.

iPhone'da veya Mac'te "Casama'ya sor", "Casama'da bir rutin çalıştır" veya "Casama'da beni ne bekliyor" deyin ya da aynı eylemleri Kestirmeler'de ve Spotlight'ta kullanın. Siri önce kilidi açmanızı ister.

iPhone'da Siri, Apple'ın **Kestirmeler** uygulamasının yüklü olmasını gerektirir. Onu sildiyseniz Siri Casama'nın eylemlerini bilmez: App Store'dan yeniden yükleyin. İlk seferde iOS "Casama kestirmeleri Siri ile açılsın mı?" diye sorar: **Aç**'a dokunun.

- **Bir bota sor**, adını söylediğiniz botla ya da son konuştuğunuz botla yeni bir sohbet başlatır (Siri hangisinin yanıt verdiğini söyler) ve uygulamayı açmadan yanıtı okur. Daha uzun süren bir yanıt devam eder: Siri botun hâlâ çalıştığını söyler ve iş bittiğinde bir bildirim alırsınız.
- Yeni Siri'de sormak iki adım sürer: "Casama'ya sor" deyin, Siri'nin ne sormak istediğinizi sormasını bekleyin, ardından sorunuzu söyleyin. Hepsini tek nefeste söylerseniz Siri çoğu zaman kendisi yanıt verir ya da başka bir uygulama kullanır ("bana e-posta gönder …" için Mail).
- **Bir rutin çalıştır** onu hemen başlatır; sonuç, rutin kendi başına çalıştığında olduğu gibi gelir.
- **Benden yanıt bekleyen ne var**, sizi kaç isteğin, devralmanın ve önerinin beklediğini söyler.
- Bot önce onayınıza ihtiyaç duyarsa Siri bunu söyler: uygulamada yanıtlayın.
- Uygulama kilidi veya **Yanıt metnini gizle** açıkken Siri yanıtları sesli okumaz. Bkz. [Gizlilik](/guide/privacy#siri-and-spotlight).

iOS 27 ve macOS 27'de Siri, Apple'ın mesaj ve arama eylemlerini de Casama ile kullanır:

- **Mesaj gönder**: "Casama'da Milo'ya hava durumuna bakmasını söyle" deyin (herhangi bir botun adını kullanın). Siri sözlerinizle bir önizleme, **İptal** ve **Gönder** gösterir. **Gönder**'den sonra Siri gönderildiğini söyler. O botla yeni bir sohbet başlatır. Yanıt uygulamada ve bildirim olarak gelir; Siri onu beklemez. Sesle yalnızca metin gönderilir: fotoğrafları, dosyaları, yerleri ve zamanlanmış gönderimleri uygulamada ekleyin.
- **Mesaj taslağı oluştur**: "Casama'da Milo'ya şunu söyleyen bir mesaj taslağı oluştur: …" deyin. Siri aynı önizlemeyi gösterir. iOS 27'de Siri, **Gönder**'e dokunduğunuzda onu gönderir.
- **Ara**: Casama'nın aramasını o sözcüklerle açmak için "Casama'da faturaları ara" deyin.
- **Bir sohbeti aç**: Siri sohbetlerinizden birini başlığıyla açabilir.
- Bir botu adıyla bulmak için Siri, Casama'nın Spotlight'a koyduğu adları kullanır. Bu yüzden sesle göndermek için **Spotlight ve Siri'de göster**'in açık, uygulama kilidinin kapalı olması gerekir. Uygulama kilidi açıkken Spotlight veya Siri ile hiçbir şey paylaşılmaz ve Siri botlarınızı adlarıyla bulamaz: benzer adlı bir kişiyi seçip bir şeylerin ters gittiğini söyleyebilir.

iOS 18 ve macOS 15 veya sonrasında botlarınız, rutinleriniz ve sohbet başlıklarınız Spotlight'ta görünür. iOS 27 ve macOS 27'de her bot ve sohbet bir kez görünür. Bir bota dokunmak sohbetini, bir rutine dokunmak botunun **Rutinler** ekranını, bir sohbet başlığına dokunmak da o sohbeti açar. **Ayarlar → Gizlilik → Spotlight ve Siri'de göster** bunu kapatır.

## Çevrimdışı

Mobil ve masaüstü uygulamaları size gösterdiklerinin bir kopyasını tutar: çalışma alanlarınız, botlarınız ve açtığınız her sohbetin son 100 mesajı. Sohbetler bu kopyadan anında açılır ve sunucudan yenilenir.

Çevrimdışıyken uygulama yine açılır ve oturumunuz açık kalır. Kayıtlı botlar ve mesajlar görünür kalır; sohbet **Yeniden dene** ile birlikte **Çevrimdışı. Kayıtlı mesajlar gösteriliyor.** gösterir. Etkileşimli kartlar kaydedilmez. Kopya, oturumu kapattığınızda silinir.

## Sınırlar

- Web uygulaması çevrimdışı kopya tutmaz, yalnızca gönderilmemiş taslaklarınızı tutar.
- Düzenleyip yeniden gönderme ve Yeniden oluştur yalnızca tek botlu sohbetlerde çalışır. Grup sohbetlerinde mesajlar tek bir sırada tutulur.
- Başka bir uygulamadan Casama'ya dosya paylaşmak Android'de dosyaları aktarır. iOS'ta yalnızca metin aktarır.
- Dışa aktarma ve salt okunur bağlantılar henüz uygulamada yok; API'yi kullanın.
- `/` ile seçtiğiniz beceriler, bot çalışırken gönderdiğiniz bir mesaja eklenmez.
- Tepkiler aramada, dışa aktarmalarda veya salt okunur bağlantılarda görünmez.
- Bir düzenlemeden önce yapılan bir konuşma özeti (uzun sohbetler büyüdükçe özetlenir) diğer sürümden hâlâ bahsedebilir.
- Siri ifadeleri iOS 16 veya macOS 13 gerektirir; eski sistemler bunları sunmaz. Spotlight, iOS 18 veya macOS 15 gerektirir.
- Siri'nin **Bir bota sor** ve **Mesaj gönder** eylemleri her seferinde yeni bir sohbet başlatır; henüz mevcut bir sohbeti sürdüremez.
- Siri, **Bir bota sor** için yaklaşık 20 saniye yanıt bekler; daha uzun süren yanıtlar bildirim olarak gelir.

## İlgili

- [Botlar ve modeller](/guide/bots)
- [Grup sohbetleri](/guide/group-chats)
- [Beceriler](/guide/skills)
- [Rutinler](/guide/routines)
- [Otonomi ve onaylar](/guide/autonomy)
