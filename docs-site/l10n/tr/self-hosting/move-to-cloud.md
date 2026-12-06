# Casama Cloud'a geçin

Bir çalışma alanının tamamını kendi sunucunuzdan Casama Cloud'a ya da geri taşıyın. Botlarınız, sohbetleriniz, hafızanız, rutinleriniz, dosyalarınız ve bilgisayarlarınız da birlikte gelir. Neyin değişeceğini söyleyen bir ekranı onaylayana kadar hiçbir şey değişmez ve taşıma bitene kadar eski taraf olduğu gibi kalır.

Yalnızca Casama'nın modellerini istiyor ve sunucunuzu tutmak istiyorsanız bunun yerine [Casama Cloud modelleri](/self-hosting/casama-link-cloud#use-casama-cloud-models) bölümüne bakın.

Çalışma alanını yalnızca sahibi taşıyabilir.

## Casama Cloud'a geçin

1. **Ayarlar**'ı açın ve **Casama Cloud'a taşı**'yı seçin.
2. **Casama Cloud'a taşı**'yı seçin, Casama hesabınızla giriş yapın ve nereye gideceğini seçin:
   - **Yeni bir çalışma alanı**, Casama Cloud'da sizin adınızla boş olarak başlar.
   - **Zaten sahip olduğunuz bir çalışma alanı**, taşınan öğeleri oradakilerin yanına alır. Hiçbir şeyin üzerine yazılmaz ve çakışan adlara "(taşındı)" eklenir. Cloud modelleri için zaten ödeme yapan çalışma alanı iyi bir seçimdir.
3. Kontrol ekranını okuyun. Ücretsizdir, hiçbir şeyi değiştirmez ve 30 saniyeden kısa sürer.
4. **Taşımayı başlat**'ı seçin.
5. İlerlemeyi izleyin ya da uygulamayı kapatın. Taşıma uygulama olmadan devam eder ve bittiğinde ya da size ihtiyaç duyduğunda bir bildirim alırsınız.

Taşıma sunucunuzdan Casama Cloud'a gider, asla telefonunuz üzerinden geçmez.

### Kontrol ekranı

- **Taşınmaya hazır**, boyutu ve yaklaşık ne kadar süreceğini, botlarınızın sona doğru ne kadar duraklayacağını gösterir. Duraklama uzunsa bunu söyler, siz de sakin bir zaman seçebilirsiniz.
- **Birlikte taşınacaklar**, botları, sohbetleri, anıları, rutinleri, dosyaları, bilgisayarları ve kişileri sayar.
- **Sonrasında sizden beklenenler**, diğer tarafta yapacaklarınızı listeler (aşağıya bakın).
- **Bu çalışma alanı oradaki plana sığmıyor**, neyin aşıldığını ve hangi planın uyduğunu gösterir: kişiler, botlar, bilgisayarlar ya da depolama. Casama Cloud'da planı seçin, ardından **Tekrar kontrol et**'i seçin.
- **Önce bu sunucuyu güncelleyin**, sunucunuz taşındığınız sunucudan eskiyse görünür. Onu güncelleyin (`casama selfhost update` ya da masaüstü uygulaması), ardından yeniden kontrol edin.
- **Anahtarlarımı getir** varsayılan olarak açıktır. Aşağıya bakın.

### Taşıma sırasında neler olur

1. **Kopyalama.** Her şey çalışmaya devam ederken dosyalar ve bilgisayarların ana klasörleri kopyalanır.
2. **Duraklatma.** Botlar, rutinler ve kanallar kısa bir süre duraklar ve sohbet salt okunur olur. Son değişiklikler kopyalanır, ardından her şey yeni tarafa geçer. Kişisel bir sunucu için genellikle yaklaşık 2 dakika sürer.
3. **İçe aktarma.** Casama Cloud verileri içeri alır ve uygulama kendiliğinden Cloud'a geçer.

Duraklama sırasında eski sunucunuzun webhook'larını çağıran bir göndericiye daha sonra yeniden denemesi söylenir.

## Neler taşınır, neler taşınmaz

| Birlikte gelir | Sonrasında sizden beklenenler |
| --- | --- |
| Botlar, sohbetler, çalışmalar ve olaylar | Uygulama bağlantıları (Google, Slack ve benzerleri): bunlara yeniden giriş yapın. Sunucunuzun kendi uygulama kayıtlarına aittirler ve taşınamazlar |
| Hafıza (hemen kelimelerle aranabilir; yeniden dizinleme bitene kadar, birkaç dakika boyunca **Hafıza güncelleniyor**) | Bir kişiye bağlı ChatGPT planları: ChatGPT'ye yeniden giriş yapın |
| Rutinler, dosyalar, uygulamalar ve verileri, eklentiler, ayarlar | Kişiler: üyeler e-posta ile Casama hesaplarıyla eşleştirilir. Diğerleri bir e-posta daveti alır ve kabul edene kadar "(davet edildi)" olarak görünür |
| Her bilgisayarın ana klasörü | Bilgisayarlar ana klasörleri geri yüklenmiş olarak sıfırdan başlar. Sisteme kurduğunuz paketler orada olmaz |
| **Anahtarlarımı getir** ile model ve sohbet uygulaması anahtarları | Onaylar, tam erişim ve cihaz erişimi yeni sunucunun varsayılanlarıyla başlar. Bunları her bot için kontrol edin |

Eklentiler ve uygulamalar geldiklerinde galeriden kurulumla aynı kontrollerden geçer.

### Anahtarlarımı getir

**Anahtarlarımı getir** açıkken model anahtarlarınız ve sohbet uygulaması anahtarlarınız (Telegram, Slack ve diğerleri) sunucudan sunucuya, yalnızca yeni sunucunun okuyabileceği şekilde mühürlenerek gider. Bir Telegram botunun anahtarı da gelirse bot yeni yerine yönlendirilir. Kapalıyken anahtarları diğer tarafta yeniden eklersiniz. Kontrol ekranı kaç anahtarın gideceğini söyler.

## Duraklama

Tipik bir kişisel sunucu için duraklama 5 dakikadan kısadır ve kontrol ekranı önce gerçek sayıyı söyler. Duraklama sürerken botlar, rutinler ve kanallar bekler, sohbet salt okunurdur. Bu sırada webhook'larınızı çağıran bir gönderici "daha sonra yeniden deneyin" yanıtı alır ve yeniden dener. Hiçbir şey iki kez çalışmaz: geçişten sonra rutinlerinizi ve kanallarınızı yalnızca bir sunucu çalıştırır.

## Sonrasında eski sunucu

- "Bu çalışma alanı taşındı" mesajı ve Casama Cloud'a giriş yapmak ya da **Eski kopyayı görüntüle** için bir düğmeyle **salt okunur** hale gelir.
- Rutinleri, kanalları ve Casama Cloud modelleri kapanır.
- 30 gün boyunca, çalışmaya devam ettiği sürece **gelen webhook'ları Casama Cloud'a iletir**. Fırsat bulduğunuzda her göndericiye yeni webhook adresini verin; kontrol listesi bunları listeler.
- Ona giriş yapmış diğer cihazlar, tek dokunuşla geçiş seçeneğiyle **Bu çalışma alanı taşındı** mesajını görür.
- 30 gün sonra onu kaldırın. Masaüstü uygulamasında bu tek bir dokunuştur.
- Taşımalardan haberi olmayacak kadar eski uygulamalar yine de düz bir mesaj gösterir: "Bu çalışma alanı taşındı. Uygulamayı güncelleyin ya da casama.ai'da giriş yapın".

Bir çalışma alanı bir kez taşınır. Aynı taşımayı yeniden başlatmak bir kopya oluşturmak yerine zaten ne zaman taşındığını söyler.

## Bir şeyler ters gittiğinde

Bir taşıma durursa ekran **Taşıma durdu** ve "Burada hiçbir şey değişmedi: bu çalışma alanı çalışmaya devam ediyor." der. Eski sunucunuz kendi başına devam eder, diğer taraftaki yarım kalmış kopya kaldırılır ve hiçbir ücret alınmaz. **Yeniden dene**'yi seçin: kaldığı yerden devam eder ve zaten gelmiş olanları korur. Taşıma kodunun süresi dolduysa yeni bir kod ister.

## Kendi sunucuma taşı

Casama Cloud'dan ayrılmak ya da kendi iki sunucusu arasında taşımak isteyenler için.

1. Çalışma alanını alacak sunucuda **Ayarlar**'ı açın ve **Buraya bir çalışma alanı getir**'i seçin. Ekran sunucunun adresini ve bir taşıma kodunu gösterir. Kod, gösterilen saate kadar bir kez çalışır. Henüz sunucunuz yok mu? Sunucu kurabilen masaüstü uygulamalarında (casama.ai'dan indirilen Mac uygulaması, Windows ve Linux) önce **Casama sunucusunu yükle**'yi seçin. Mac App Store, iOS, Android ve web uygulamaları yalnızca zaten çalışan bir sunucunun adresini kabul eder.
2. Taşıdığınız çalışma alanında **Ayarlar**'ı açın ve **Kendi sunucuma taşı**'yı seçin.
3. Adresi ve taşıma kodunu girin, ardından **Kontrol et**'i seçin.
4. Kontrol ekranını yukarıdaki gibi okuyun, ardından **Taşımayı başlat**'ı seçin.

Aynı kontrol, duraklama ve geçiş ters yönde çalışır. Ardından:

- Casama Cloud çalışma alanı 30 gün boyunca salt okunur olur, ardından olağan silme ek süresi uygulanır. [Gizlilik ve güvenlik](/guide/privacy) sayfasına bakın.

## Abonelikler

Planlar oldukları yerde kalır. Bir taşıma asla bir ödemeyi taşımaz.

- **Casama Cloud'a taşırken:** botlarınız çalışma alanının Cloud planıyla çalışır. Eski sunucu için bir işletme lisansı ödediyseniz artık ihtiyacınız kalmadığında onu iptal edin. [Lisanslar](/self-hosting/licenses) sayfasına bakın.
- **Kendi sunucunuza geri taşırken:** Casama Cloud planınız yenilenmeye devam eder. Son ekranda **Planı yönet**'i seçin ve her şey yerine oturduğunda planı iptal edin. Sunucunuzda Casama'nın modellerini istiyorsanız planı tutun ve Casama Cloud modellerini açın.
- **Bir uygulama mağazasından satın alınan planlar** Casama tarafından iptal edilemez. **Planı yönet** mağazanın abonelik sayfasını açar.

## İlgili

- [Casama Cloud modelleri, bilgisayarları ve kredileri](/self-hosting/casama-link-cloud)
- [Neler eve gider](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Lisanslar](/self-hosting/licenses)
- [Güncellemeler ve geri alma](/self-hosting/updates)
- [İşletim](/self-hosting/operations)
