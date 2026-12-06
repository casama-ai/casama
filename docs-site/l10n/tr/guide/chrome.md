# Chrome için Casama

Chrome için Casama, tarayıcınızı Casama botlarınıza bağlar. Bir bota bulunduğunuz sayfa hakkında sorun, ona saklaması veya üzerinde çalışması için bir şeyler gönderin ve botlarınızın ihtiyaçlarını uygulamayı açmadan yanıtlayın. Chrome'da ve Chrome Web Mağazası'ndan yükleme yapan tarayıcılarda (Brave, Arc, Vivaldi, Opera) çalışır. [Edge ve Firefox](#edge-and-firefox) için de sunulur.

Bir sayfayı yalnızca siz istediğinizde okur: sayfa hakkında bir mesaj başlattığınızda, bir çipi açtığınızda, menüsünü veya bir kestirmeyi kullandığınızda ya da sayfayı kaydettiğinizde. Sekme değiştirmek yalnızca çipleri yeni sekmenin adresi ve başlığıyla günceller. Arka planda hiçbir şey okunmaz ve siz gönderene veya kaydedene kadar hiçbir şey tarayıcınızdan çıkmaz.

## Yükleyin ve oturum açın

1. **Casama**'yı [Chrome Web Mağazası](https://casama.ai/get/chrome)'ndan (Microsoft Edge'de [Edge Eklentileri](https://casama.ai/get/edge)'nden) yükleyin, ardından yapboz parçası menüsünden araç çubuğuna sabitleyin.
2. Uzantının Ayarları açılır. Neler gönderdiğini okuyun ve **Kabul et ve devam et**'e dokunun.
3. Sayfaları nerede okuyabileceğini seçin (bkz. [Site erişimi](#site-access)). **Tüm sitelerde** önerilir.
4. Üç yoldan biriyle oturum açın:
   - **Web uygulamasıyla**: [app.casama.ai](https://app.casama.ai) adresinde **Başka bir cihazda giriş yap**'ı açın ve **Chrome'u bağla**'ya dokunun. Web uygulaması oturumu uzantıya devreder.
   - **Bir oturum açma bağlantısıyla**: uygulamada **Başka bir cihazda giriş yap**'a dokunun, bağlantıyı kopyalayın ve uzantıya yapıştırın.
   - **E-postayla gönderilen bir kodla**: e-posta adresinizi, ardından altı haneli kodu yazın.

Kendi sunucunuzda barındırılan bir sunucuyu kullanmak için oturum açmadan önce sunucunun yanındaki **Değiştir**'e dokunun ve adresini girin. Daha sonra **Hesap** menüsünden daha fazla hesap ve sunucu ekleyebilir, çalışma alanları arasında da oradan geçiş yapabilirsiniz.

## Yan panel

Yan paneli açmak için araç çubuğundaki Casama düğmesine tıklayın veya <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> tuşlarına basın. Dört sekmesi vardır.

### Sohbet

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

En üstte bir bot veya grup sohbeti ve bir konuşma seçin, yazın ve <kbd>Enter</kbd>'a basın. Çalışma alanları arasında doğrudan panel başlığından da geçiş yapabilirsiniz. Yanıt, daraltılabilir bir araç zaman çizelgesiyle (botun hangi bilgisayar yerini kullandığı dahil), zengin ve canlı veri kartlarıyla (hava durumu, fiyat takipli uçuşlar, konaklamalar, ürünler, kargolar, grafikler, tablolar, kontrol listeleri, siparişler ve daha fazlası) ve satır içi Devralma / Giriş bilgilerini paylaş, gizli bilgi ve sohbet içi MCP kartlarıyla akarak gelir. **Durdur** bir yanıtı sonlandırır. Bir yanıtın altında **Kopyala** onu kopyalar, **Sesli oku** onu çalar (bir Durdur düğmesiyle) ve mesajları **Düzenle**, **Yeniden oluştur**, **Dal**, **Sil** veya **Bildir** ile yönetebilirsiniz. Altı emojiden biriyle tepki vermek için bir mesajın üzerine gelip gülen yüze tıklayın; eklemek için bir tepki çipine, geri almak için kendinizinkine tıklayın (bkz. [Tepkiler](/guide/chat#reactions)). Bir bot bulut bilgisayar ekranını kullanırken sohbetin üstünde, hareketli bir bot imleci olan daraltılabilir bir **Ekran kartı** görünür.

Kutunun üstündeki çipler mesajınızla birlikte neyin gideceğini gösterir:

| Çip | Ne gönderir | Varsayılan olarak açık |
|---|---|---|
| **Sayfa** | Sekmenin adresi ve başlığı | Evet |
| **Seçim** | Seçtiğiniz metin, en fazla 8.000 karakter | Evet |
| **Sayfa metni** | Sayfanın okunabilir metni, en fazla 60.000 karakter. Bir PDF'te **PDF metni**, bir YouTube videosunda ise videoda nerede olduğunuzla birlikte **Döküm** olur | Hayır |
| **Ekran görüntüsü** | Sekmede görünenler | Hayır |

Bu mesaj için açmak veya kapatmak üzere bir çipe dokunun; varsayılanları Ayarlar'dan değiştirin. Yazmaya başladığınızda her çip boyutunu gösterir, çünkü uzun bir sayfa bir botun okuması için çoktur ve daha fazla kredi harcar. Bir şey seçtiyseniz seçim çipi de o zaman görünür.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

**Ekle** ile, bir resim yapıştırarak ya da sayfadaki dosyaları veya görselleri panele bırakarak dosya ekleyin. **Bölge**, yalnızca o kısmı göndermek için sayfanın üzerine bir kutu sürüklemenizi sağlar. **Mikrofon** söylediklerinizi yazıya döker (Ayarlar mikrofon iznini bir kez ister).

Gönderdiğiniz her mesajın altında **Ne gönderildi**, onunla birlikte tam olarak neyin gittiğini listeler ve uygulamadaki çalıştırmanın zaman çizelgesine bağlantı verir.

Kutuda daha fazlası:

- [Sayfa komutlarınız](#page-commands) ve botun becerileri için **/** yazın; kutuyu doldurmak için birini seçin.
- Bağlı bir uygulamayı (`@App`), bir botu (grup sohbetlerinde `@Bot`) anmak ya da mesaja açık başka bir sekmeyi veya sekme grubunu eklemek için **@** yazın. Chrome, Casama'nın sekmelerinizin başlıklarını görmesine izin vermek için bir kez sorar; bir sekme yalnızca siz seçtiğinizde okunur.
- **İşaretle**, "bu" demek için bir tabloya, bir düğmeye veya sayfanın bir kısmına tıklamanızı sağlar.
- Metin seçtiğinizde ve Chrome'un yerleşik yapay zeka modeli bilgisayarınızdaysa **Bu bilgisayarda** Özetle, Açıkla ve Çevir seçeneklerini sunar. Yanıt bilgisayarınızda üretilir ve hiçbir şey gönderilmez. Model olmadan bunlar görünmez.
- **Uzun sayfaların daha azını gönder** (Ayarlar'da varsayılan olarak açık), uzun bir sayfayı gönderilmeden önce bilgisayarınızda sorunuzla eşleşen kısımlara indirir. Bunu yaptığında "Ne gönderildi" bunu söyler.

Üstteki **Ara**, siz sayfaya bakarken botla canlı bir arama başlatır. Bot sayfanın adresini ve başlığını bilir (Sayfa çipi açıkken) ve söylenenler, telefonu kapattığınızda konuşmaya kaydedilir.

Hakkında sohbet ettiğiniz veya vurguladığınız bir sayfaya döndüğünüzde **Bu sayfa daha önce** bunu belirtir. Bu sohbetleri ve vurguları listelemek için **Göster**'e dokunun; panel ancak o zaman sunucunuza sorar.

### Gelen kutusu

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

**Tümü**, **Sizden yanıt bekliyor**, **Özetler** veya **Güncellemeler**'e göre filtreleyin. En üstte bugünün özeti, ardından sizi bekleyen her şey yer alır: devralma istekleri (**Giriş bilgilerini paylaş** ile), onay bekleyen adımlar (gizlenmiş argüman önizlemeleri ve bilgisayar yeri rozetleriyle: **Onayla**, **Reddet** veya **Her zaman izin ver**), botların istediği gizli bilgiler, beceri önerileri, öneriler (son kullanma süresi ve **Bir daha önerme** ile), okunma durumuyla güncellemeler ve **Durdur** ile süren çalıştırmalar. Araç çubuğu düğmesinin rozeti bekleyenleri sayar.

### Kitaplık

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Sayfayı [Kitaplık](/guide/library)'a **Markdown**, **PDF** veya **Ekran görüntüsü** olarak, birini seçerseniz bir projeye kaydedin. PDF, sayfa metninin temiz ve okunabilir bir kopyasıdır; resimler bağlantı olarak kalır. Oluşturduklarınıza arama, tür filtreleri (**Görseller**, **Belgeler**, **Notlar**, **Dosyalar**), kapak küçük resimleri ve silme ile göz atın; satır içinde işaretleyebileceğiniz görevleri açın. Bunun altında sayfayı bir bota gönderin: **Sayfayı bilgiye ekle**, **Tüm siteyi ekle** veya **Görev oluştur**. Çevrimdışıyken yapılan kayıtlar bekler ve bağlantı gelince gider.

### Daha fazla

**Bu sayfa:** **Sayfayı çevir** (Chrome yapabildiğinde bilgisayarınızda yerinde; yapamadığında bot sohbette çevirir), bilgisayarınızın sesiyle **Sayfayı sesli oku**, **Bu sayfanın bir kısmını takip et** (fiyat gibi bir kısma tıklayın, değiştiğinde bot size haber versin; sunucunuz herkese açık sayfaları çerezleriniz olmadan kontrol eder, bu yüzden oturum gerektiren bir sayfa bu şekilde takip edilemez; bir takip 90 gün sonra kendiliğinden durur, aynı anda en fazla 25 takibiniz olabilir ve yaptıklarınızı botun takiplerinden duraklatabilir veya durdurabilirsiniz), **Daha sonra benim için oku** (bot onu bir sonraki özetinizde özetler) ve **Bu sekmeleri gönder** (bulunduğunuz sekme grubu veya bu penceredeki sekmeler bir sonraki mesajınızla gider).

Bunun altında: konuşmalarınızda arayın, rutinleri çalıştırın veya duraklatın, bir botun bulut bilgisayarını izleyin (**Canlı görünüm**: burada **Takip et**, masaüstü bilgisayarlarda isteğe bağlı canlı WebRTC videosuyla küçük bir pencereye **Ayır** ya da **Casama'da devral**), kredilerinizi, günlük sınır geri sayımını, tek tıklamayla **Sıfırlamayı kullan**'ı, bilgisayar saatlerini ve bağlı kendi sağlayıcı anahtarlarınızı görün ve Ayarlar'ı açın.

Sohbet kutusundaki **Kaydet**, bulunduğunuz sekmeyi sesiyle birlikte en fazla iki dakika kaydeder (durdurmak için yeniden basın). Kayıt sırasında Chrome sekmenin paylaşıldığını gösterir; video bir sonraki mesajınızla gider. Paneli kapatmak kaydı durdurur.

## Sayfalarda

Site erişimi tüm sitelerde veya seçtiğiniz sitelerde açıkken Casama sayfalara birkaç şey ekleyebilir. Her birinin Ayarlar'da **Sayfalarda** altında kendi anahtarı vardır ve hiçbiri siz dokunana kadar hiçbir şey okumaz.

- **Seçim çubuğu** (siz açana kadar kapalı): metin seçin, küçük bir çubuk Sor, Açıkla, Özetle, Çevir, Vurgula ve ilk sayfa komutlarınızı sunar.
- **Yazma düğmesi** (siz açana kadar kapalı): bir metin kutusunda yuvarlak **C** düğmesi Taslak, Yeniden yaz, Kısalt ve Benim üslubumla yanıtla seçeneklerini sunar. Botun metni, kontrol edip kendiniz göndermeniz için kutuya yerleştirilir. Bir metin kutusunda <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> da aynısını yapar.
- **Site yardımcıları**: YouTube videolarında (özet, bölümler), Gmail ileti dizilerinde (özet, yanıt taslağı), GitHub pull request'lerinde ve issue'larında (özet, inceleme notları), arama sonuçlarında (bir yanıt), X, LinkedIn ve Reddit'teki uzun ileti dizilerinde ve alışveriş sayfalarında (karşılaştırma, fiyat takibi). Bir site sayfasını, yardımcının yerini bulamayacağı şekilde değiştirirse yardımcı kendini gizler.
- **Vurgular**: seçim çubuğundaki **Vurgula** metni saklar. Bir sonraki ziyaretinizde yeniden görünür ve okuduğunuz bir şey hakkında sorduğunuzda botlarınız onu bulabilir.

## Sayfa komutları

Paneldeki **/** ile çalıştırdığınız kayıtlı istemler, örneğin "tldr: Bu sayfayı ekibim için üç maddede özetle". Bunları Ayarlar'da **Sayfa komutları** altında ekleyip silin. Hesabınızda saklanırlar, böylece oturum açtığınız her tarayıcıda bulunurlar.

Sağ tıklama menüsünde ayrıca **Bu bağlantının dosyasını botun bilgisayarına gönder** (yalnızca herkese açık dosyalar, o botun kendi bilgisayarına), **Benim için oku (bir sonraki özetimde)** ve **Bu sayfanın bir kısmını değişikliklere karşı takip et** bulunur.

## Sağ tıklama, kestirmeler ve adres çubuğu

**Casama** eylemleri için bir seçime, bağlantıya, görsele veya sayfaya sağ tıklayın: bir seçim hakkında sorun, açıklayın, özetleyin, çevirin veya yeniden yazın; onu hatırlayın; bir notu, bağlantıyı, görseli veya sayfayı Kitaplık'a kaydedin; sayfayı bir botun bilgisine ekleyin; bir görev oluşturun.

| Kestirme | Ne yapar |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> tuşları | Yan paneli açar |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> tuşları | Seçim hakkında sorar |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> tuşları | Sayfanın bir kısmının ekran görüntüsünü alır |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> tuşları | Sayfayı Kitaplık'a kaydeder |

Bunları `chrome://extensions/shortcuts` adresinden değiştirin.

En son kullandığınız bota sormak için adres çubuğuna `ca`, bir boşluk ve ardından sorunuzu yazın.

## Bildirimler

Bir botun size ihtiyacı olduğunda veya işini bitirdiğinde Chrome bir bildirim gösterir. Bir onayın doğrudan üzerinde **Onayla** ve **Reddet** düğmeleri vardır; paneli açmak için başka herhangi bir yerine tıklayın. Bildirimleri uzantının Ayarlar'ından kapatın. Tarayıcınız Ayarlar'daki cihaz listesinde görünür; oradaki **Tüm cihazlardan çıkış yap** her tarayıcının ve cihazın oturumunu bir kerede kapatır.

## Site erişimi

Chrome bir uzantının bir sekmeyi yalnızca izninizle okumasına izin verir. Ayarlar'da birini seçin:

- **Tüm sitelerde** (önerilir): panel sizi sekmeden sekmeye izler ve siz istediğinizde bulunduğunuz sekmeyi okuyabilir.
- **Seçtiğiniz sitelerde**: aynısı, ama yalnızca listelediğiniz sitelerde.
- **Tıkladığınızda**: uzantı bir sekmeyi yalnızca siz düğmesine tıkladıktan ya da orada menüsünü veya bir kestirmeyi kullandıktan sonra okuyabilir. Okuyamadığında panel **Bu sitede izin ver** gösterir.

Ne seçerseniz seçin, yalnızca siz istediğinizde okur.

## Asla okumadığı sayfalar

- Kendi sunucunuzda barındırıyorsanız kendi sunucunuzun adresi dahil, Casama'nın kendi sayfaları.
- Şifre veya kart alanı olan her sayfa. Ekran görüntüleri ve kayıtlar da bunları atlar.
- Varsayılan olarak bankacılık ve ödeme, sağlık, parola yöneticisi ve resmi kimlik siteleri.
- Ayarlar'daki **asla listenizde** bulunan, her satıra bir tane yazılmış siteler.

Bunlarda çipler neden hiçbir şey gönderilmediğini söyler.

## Gizlilik

Gönderdiğiniz şey, her mesaj gibi Casama sunucunuzdaki konuşmanın bir parçası olur. Uzantı oturumunuzu ve ayarlarınızı yalnızca bu tarayıcıda tutar ve bunları asla diğer bilgisayarlarınızla eşitlemez. Bkz. [Gizlilik ve güvenlik](/guide/privacy) ve [gizlilik politikası](https://casama.ai/privacy#chrome).

## Tarayıcınızdaki botlar

Seçtiğiniz botlar, sitelerinizde zaten oturum açmış olduğunuz bu tarayıcıda sayfa açabilir ve işlem yapabilir; böylece şifrelerinize asla ihtiyaç duymazlar.

**Eşleştirin.** Panelde **Daha fazla**'yı açın, **Tarayıcınız** altında botları seçin ve **Botların bu tarayıcıyı kullanmasına izin ver**'e basın. Tarayıcı daha sonra uygulamada Ayarlar, Cihaz bağlantıları altında görünür; eşleştirmeyi oradan da kaldırabilirsiniz. Bir çalışma alanı sahibi bunu çalışma alanı ayarlarından herkes için kapatabilir.

**Bir bot hangi tarayıcıyı kullanır.** Uzantıdan başlattığınız bir sohbet, tarayıcınız çevrimiçiyken onu kullanır; diğer sohbetler botun kendi bilgisayarını kullanır. Sizinkini istemek için "tarayıcımda" deyin. Bir rutin veya sayfa takibi tarayıcınızı kullanacak şekilde ve tarayıcınız çevrimdışıyken onu bekleyecek (veya botun bilgisayarını kullanacak) şekilde ayarlanabilir. Bir rutini yalnızca onu yapan kişi kendi tarayıcısına yönlendirebilir: başka biri onu düzenlerse botun bilgisayarına geri döner. Bir sayfa takibi kendi başına çalışır, bu yüzden yalnızca **Her zaman izin ver** olarak ayarladığınız siteleri okur ve asla sormaz.

**Ne görürsünüz.**

- Her bot, adını taşıyan ve siz gezinirken genellikle daraltılmış duran kendi sekme grubunda çalışır. Yalnızca o gruptaki sekmeleri görür: paylaşmak için bir sekmeyi içeri sürükleyin, geri almak için dışarı sürükleyin.
- Bir botun çalıştığı sekmenin renkli bir çerçevesi ve **Durdur** içeren bir şeridi vardır.
- Chrome, Casama'nın bu tarayıcıda hata ayıklamayı başlattığını söyleyen bir çubuk gösterir. Botlar bu şekilde tıklar ve yazar. Çubuğun **İptal** düğmesi botu da durdurur.
- Panelin **Daha fazla** sekmesi, her botun adımlarını ilerledikçe **Durdur** ile birlikte listeler.

**Devralma.** Sekmede tıklayın veya yazın, bot duraklar ("Kontrolü devraldınız"). İşiniz bitince şeritte veya panelde **Geri ver**'e basın.

**Önce size sorulanlar.** Küçük bir Casama penceresi (ve bir bildirim) şunlardan önce sorar:

- bir bot bir siteyi ilk kez kullandığında: **Bu seferlik izin ver**, **Her zaman izin ver** veya **Hiçbir zaman**;
- gönderen, silen, yayımlayan, paylaşan veya oturum açan bir tıklama ya da bunu yapan bir formun Enter tuşu;
- arama kutusu dışındaki bir metin kutusunda Enter'a (veya Ctrl ya da Cmd ile Enter'a) basmak, çünkü sohbet ve yorum kutuları bu şekilde gönderir;
- bir sitede okuduğu metni başka bir siteye yazmak;
- bir sayfanın yükleme alanına dosya koymak.

5 dakika içinde yanıt gelmezse hayır sayılır.

**Botların asla yapmadıkları.** Satın almalar, parola değişiklikleri, parola alanları, kart numaraları ve tek kullanımlık kodlar size bırakılır: bot durur ve geriye ne kaldığını söyler. Casama'nın kendi sayfaları her zaman kapalıdır, böylece bir bot kendi adımlarını onaylayamaz. Bankacılık ve ödeme, sağlık, parola yöneticisi ve resmi kimlik siteleri de kapalıdır; botların bir türü kullanmak için sormasına **Ayarlar**'da **Tarayıcınız** altından izin verebilirsiniz; orada sormadan kullanabilecekleri siteleri ve asla kullanamayacakları siteleri de listelersiniz. Hiç kullanılmayacak siteler listeniz botlar için de geçerlidir. Bir sayfanın insanlardan gizlediği metin (görünmez, sayfa dışında, çok küçük) botun okuduklarının dışında bırakılır.

**Yapabileceği diğer şeyler.** Sayfayı okuma, formları doldurma (Hakkınızda, hafıza veya bir dosyadan), tabloları bir CSV'ye kopyalama, oturumunuzla dosyaları Kitaplık'a indirme, Kitaplık dosyalarını yükleme alanlarına koyma, sayfa iletişim kutularını yanıtlama ve geliştiriciler için sekmenin konsolunu ve ağ isteklerini okuma.

**Durdurma.** Bunlardan herhangi biri botun tarayıcınızdaki işini hemen durdurur ve görevini iptal eder: şeritteki **Durdur**, paneldeki **Durdur**, Chrome'un **İptal** düğmesi, botun sekme grubunu kapatmak veya eşleştirmeyi kaldırmak. Tarayıcı bağlantısını kaybederse süren adım sona erer ve bot bağlantı geri gelince devam eder.

**Göstererek öğretin.** **Tarayıcınız** altında bir bot seçin ve **Bu sekmede öğret**'e basın, ardından görevi bir kez yapın. Casama açtığınız sayfaları adresleriyle, tıkladıklarınızı ve yazdıklarınızı (parolaları asla kaydetmez) kaydeder ve bir beceri yazar; **Beceriyi kaydet** onu saklar. Adımlar tarayıcınızda model olmadan yeniden oynatılır.

**Yöneticiler için.** Chrome'un kurumsal politikaları, Chrome için Casama için `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` ve `ExtensionDisabled` ayarlayabilir.

İstem enjeksiyonu: bir sayfa bir botu bir şeye ikna etmeye çalışabilir. Yukarıdaki sorular, gizli metin filtresi ve engellenen yerler bunu çok daha zorlaştırır ama imkânsız hale getirmez; bu yüzden önemli sitelerde bir botun ne yaptığına göz kulak olun.

## Cihaz olarak bu tarayıcı

İzin verdiğiniz botlar her yerden bu tarayıcıya birkaç şey sorabilir: Telegram, telefonunuz, bir rutin. Her biri siz **Ayarlar**'da **Cihaz olarak bu tarayıcı** altından açana kadar kapalıdır ve Chrome iznini o zaman ister.

- **Öndeki sekme:** "neye bakıyorum?" için. Adresi, başlığı, seçiminiz ve site erişimiyle metni. Yalnızca bir bot sorduğunda okunur, asla saklanmaz. Windows ve Linux'ta masaüstü uygulamasının hızlı sorusu da hangi sekmede olduğunuzu bilmek için bunu kullanır.
- **Geçmiş ve yer işaretleri:** "geçen hafta okuduğum makale" için. Yalnızca aramayla eşleşen sayfalar gider, en fazla 50; asla saklanmaz.
- **Rutin başlatma:** bir rutin, adını verdiği bir siteyi açtığınızda, bir indirme bittiğinde veya bir yer işareti eklediğinizde başlayabilir. Yalnızca bu olaylar gönderilir ve yalnızca rutinlerinizden biri bunlarla başladığında. Bankacılık, sağlık, parola yöneticisi ve resmi kimlik siteleri ile Casama'nın kendi siteleri asla rutin başlatmaz.
- **Etkinlik özeti:** gün sonu özetleri için saat başına, site başına dakikalar (yalnızca site adları, asla sayfalar veya başlıklar). 30 gün saklanır.

Hangi botların sorabileceği uygulamada Ayarlar, Cihaz bağlantıları altındadır; orada bir botun sormasını durdurabilirsiniz. **Yalnızca özel modeller**, bu tarayıcının paylaştıklarını ve panelden gönderdiğiniz sayfa içeriğini yalnızca modellerinin tamamı özel olarak çalışan botlara gönderir; aksi halde yapabildiği yerde Chrome'un yerleşik modeli bu bilgisayarda yanıt verir ("Hiçbir şey gönderilmedi") ya da hiçbir şey gönderilmez.

**Yer işaretlerinizi getirin**, yer işaretlerinizi (ve okuma listenizi) bir kez, başlıklar ve adreslerden oluşan tek bir liste olarak bir botun bilgisine koyar. Bundan sonra hiçbir şey eşitlenmez.

Çalışma alanınızda varsa **Altyazılardan toplantı notları**: bir Google Meet görüşmesinde, diğerlerine söyledikten sonra panelin **Daha fazla** sekmesini açın ve **Altyazılardan not al**'a basın (Meet sohbetine yapıştırmak için bir not vardır). Çalışırken ekranınızda bir şerit görünür. Önce Meet'te altyazıları açın: notlar onlardan gelir ve hiçbir ses kaydedilmez. **Durdur ve not yaz** dökümü bota gönderir; **Göndermeden durdur** hiçbir şey göndermez. Başkalarının söylediklerini kaydetmek, bulunduğunuz yerde onların iznini gerektirebilir.

## Tarayıcınızdaki kodlama ajanları

Bir bot bilgisayarınızda Claude Code veya Codex çalıştırdığında ve bu tarayıcı eşleştirilmiş olup o bota izin veriyorsa, kodlama ajanı işini kontrol etmek için tarayıcınızda sayfalar açabilir; `http://localhost:3000` gibi yerel adresler dahil. Botun sekme grubunda botla aynı kurallar altında çalışır: aynı sorular, engellenen siteler ve Durdur. Erişimi, botun görevi bitince sona erer.

## Edge ve Firefox

**Edge**: **Casama**'yı [Edge Eklentileri](https://casama.ai/get/edge)'nden yükleyin. Yan panel ve bu sayfadaki her şeyle aynı uzantıdır. İki farkı var: Edge'de uzantılar için anlık bildirim hizmeti yoktur, bu yüzden onay bildirimleri hemen değil bir dakika içinde gelir ve diğer haberler (bir rutinin sonucu, bir botun mesajı) bildirim olmadan panelde ve araç çubuğu rozetinde görünür; ayrıca bilgisayarınızdaki hızlı yanıtlar, Edge'inizde varsa Edge'in kendi yerleşik modelini kullanır.

**Firefox** (140 veya daha yenisi): **Casama**'yı Firefox Eklentileri'nden yükleyin. Sayfalar hakkında sormayı, kaydetmeyi, sayfa komutlarını, sağ tıklama menüsünü, kestirmeleri ve Gelen kutusunu kapsar. [Tarayıcınızdaki botlar](#bots-in-your-browser) (Firefox'ta bunun için bir arayüz yok), [cihaz olarak bu tarayıcı](#this-browser-as-a-device), sekme kaydetme, toplantı notları veya [sayfalardaki](#on-pages) yardımcılar (seçim çubuğu, yazma düğmesi, site yardımcıları ve vurgular) yoktur: Firefox, uzantının oturumunu sayfalarda çalışan betiklerin erişiminden uzak tutamaz. Ayrıca:

- Panel, Firefox'un kenar çubuğudur. Araç çubuğu düğmesi ve <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> onu açar.
- Bir oturum açma bağlantısıyla veya e-postayla gönderilen bir kodla oturum açın. **Chrome'u bağla** adımı yoktur: Firefox bir web sayfasının oturumu uzantıya devretmesine izin vermez.
- Onay bildirimlerinde **Onayla** ve **Reddet** düğmeleri yoktur. Birine tıklamak onayı web uygulamasında açar ve bildirimler bir dakika içinde gelir. Diğer haberler kenar çubuğunda ve rozette görünür.
- **Sesli oku** kenar çubuğunda çalar, bu yüzden kenar çubuğunu kapattığınızda durur.
- Yükleme sırasında Firefox, uzantının Casama sunucunuza ne gönderdiğini gösterir: oturumunuz, mesajlarınız ve gönderdiğiniz sayfa içeriği. Yer işaretlerini getirmek ayrıca izin ister.

