# Otonomi, onaylar ve eylem kuralları

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Her bot ne zaman harekete geçeceğine ve ne zaman önce size danışacağına kendisi karar verir. Bunu üç şeyle kontrol edersiniz: botun **otonomi** seviyesi, her aracın **risk**'i ve belirli eylem türleri için **eylem kuralları**. Bir botun kendi başına ne kadar şey yapabileceğini seçmek ve tam olarak ne zaman durup soracağını anlamak için bu sayfayı kullanın.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Bir botun otonomisini seçin

1. Botun sohbetini açın ve üstteki adına dokunun (veya menüyü açıp **Bot profili**'ni seçin).
2. **Otonomi** altında bir seviye seçin.
3. **Değişiklikleri kaydet**'e dokunun.

| Uygulamadaki seviye | API ve CLI'daki değer | Botun önce sorduğu durumlar |
| --- | --- | --- |
| **Hareket etmeden önce sor** | `ask_always` | Bir şeyi değiştiren her eylem |
| **Riskli işlemlerde sor** (varsayılan) | `ask_risky` | Yalnızca gerçekten riskli eylemler (aşağıda listelenmiştir), ücretli veri sorguları ve güvenilmez içerik okuduktan sonra Casama'nın dışına veri gönderen eylemler |
| **Kendi başına hareket et** | `autonomous` | Hiçbir şey (ödemeler ve **Önce bana sorsun** kurallarınız yine sorar) |

**Riskli işlemlerde sor** altında bir bot işlerin çoğunu sormadan yapar. Yine de soran yüksek riskli eylemler şunlardır: sohbet uygulamaları veya e-posta ile gönderme, başka kişileri arama, bir sayfayı herkese açık yapma, bot oluşturma veya arşivleme, bir botun otonomisini veya bütçesini artırma, kurulum değişiklikleri, pull request açma, botun `~/workspace` klasörü dışındaki şeyleri silme ve **Her zaman sorar** olarak işaretlenmiş bağlı uygulama araçları. Ödemeler, seviye ne olursa olsun her zaman sorar.

Her seviyede bir bot, yalnızca bir şeylere bakan yerleşik araçlar (okuma, listeleme, arama, ekran görüntüsü alma) veya aşağıdaki [yalnızca kendini etkileyen eylemler](#actions-that-never-ask) için asla sormaz. Bağlı uygulamalardan gelen ve **Salt okunur** olarak işaretlenmiş araçlar, **Hareket etmeden önce sor** altında yine sorar.

## Tam erişim

**Tam erişim**, Claude ve ChatGPT'deki atlama anahtarları gibi bütün çalışma alanı için tek bir anahtardır. Açıkken, otonomisi ne olursa olsun hiçbir bot harekete geçmeden önce sormaz. Buna kendi Mac'inizde dosya silmek ve komut çalıştırmak, mesaj göndermek ve kendisi için bağlantılar veya MCP sunucuları eklemek de dahildir.

1. **Ayarlar → Çalışma alanı**'nı açın.
2. **Tam erişim**'i açın (yalnızca sahipler ve yöneticiler).
3. Uyarıyı okuyun, **Aç**'a dokunun ve kimliğinizi doğrulayın.

Tam erişim açıkken de bunlar sizin için durur:

- Ödemeler.
- Şifre veya iki adımlı doğrulama ayarlarını değiştirme (bitirmeniz için size bırakılır).
- **Önce bana sorsun** ve **Tamamlamam için bana devretsin** eylem kurallarınız.
- Cihazlarınızdaki, yalnızca sizin yanıtlayabileceğiniz sistem izin istemleri (kamera, konum ve benzerleri).

Anahtar, zaten çalışan botlar dahil hemen uygulanır. Kapatmak onay gerektirmez. Her değişiklik çalışma alanının denetim günlüğüne kaydedilir.

CLI ile seviyeyi bir bot oluştururken ayarlayın:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Diğer botları yöneten bir bot da otonomiyi değiştirebilir, ama hiçbir bota, kendisi dahil, kendisinde olandan fazla otonomi veremez.

## Risk nasıl belirlenir

Her aracın bir risk seviyesi vardır: düşük, orta veya yüksek. Bazı araçlar risklerini argümanlardan çıkarır. Örneğin bir kabuk komutu, botun çalışma alanı klasörü içinde düşük risklidir; dışındaki şeyleri sildiğinde ise yüksek risklidir.

Bağladığınız uygulamalardan gelen araçlar araç başına bir seviye alır. Bağlantının sayfasında her aracı **Salt okunur**, **Değişiklik yapar** veya **Her zaman sorar** olarak ayarlayabilirsiniz; bunlar düşük, orta ve yüksek riske karşılık gelir. Bkz. [Bağlantılar](/guide/connections).

Ücretli bir veri hizmetine çağrı satın almak, para tuttuğu için riski ne olursa olsun **Riskli işlemlerde sor** altında onay ister ve onay fiyatı gösterir. Görsel ve video oluşturma ile takviminizdeki değişiklikler varsayılan olarak onay istemez; kredileriniz ve botun bütçesi yine geçerlidir. Konuşma sesi oluşturmak ise **Riskli işlemlerde sor** altında önce onay ister.

## Onaylar

Bir bot onayınıza ihtiyaç duyduğunda çalıştırma duraklar ve iki yerde bir onay isteği görünür:

- Sohbette, botun mesajının altında bir kart olarak.
- Kullanabildiğiniz her bot için **Sohbetler**'in üstündeki **Sizden yanıt bekliyor** bölümünde. Bekleyen bir şey olduğunda bir sayı gösterir.

Her istek botu, aracı, riskini (**Düşük risk**, **Orta risk** veya **Yüksek risk**) ve kullanmak istediği argümanları, gizli bilgiler çıkarılmış olarak gösterir.

Yanıtlamak için:

1. Sohbetteki kartı açın veya **Sohbetler**'in üstündeki **Sizden yanıt bekliyor**'a dokunun.
2. Botun ne yapmak istediğini okuyun.
3. **Onayla**, **Reddet** veya **Her zaman izin ver**'e dokunun.

| Seçim | Ne olur |
| --- | --- |
| **Onayla** | Adım çalışır ve bot devam eder. |
| **Reddet** | Yalnızca o adım başarısız olur. Bota söylenir ve bot o adım olmadan devam eder. |
| **Her zaman izin ver** | Adım çalışır ve Casama bir eylem kuralı ekler; böylece bu bot bundan sonra bu aracı sormadan çalıştırır. |
| 24 saat boyunca yanıt yok | İsteğin süresi dolar ve reddedilmiş gibi işlem görür. |

Yanıtlandıktan sonra kart, sohbette "İzin verildi: Görsel oluşturma" gibi sessiz tek bir satıra dönüşür. Anahtar, oturum açma kodu, devralma veya cihaz erişimi istekleri de aynı şekilde kapanır.

Onay bekleyen bir çalıştırma beklerken hiçbir maliyet çıkarmaz ve sunucu yeniden başlatmalarından etkilenmez. Botu kullanabilen herkes yanıtlayabilir. Biri zaten yanıtladıysa **Bu istek zaten karara bağlandı veya süresi doldu.** mesajını görürsünüz.

### Onaylar için anlık bildirimler

Çalıştırmayı başlatan kişi ve botun sahibi anlık bildirim alır. Bir sohbetten veya sesli aramadan gelen onaylar, konuşmada biri beklediği için sessiz saatlerde bile gelir. Rutinlerden ve diğer arka plan işlerinden gelen onaylar sessiz saatleriniz bitene kadar bekler. Bkz. [Bildirimler ve dikkat](/guide/attention).

Çalışma alanınız izin veriyorsa MCP üzerinden bağlı bir yapay zeka uygulamasından da onaylayabilir veya reddedebilirsiniz. Bkz. [Yapay zeka uygulamalarını Casama'ya bağlayın](/guide/mcp).

## Eylem kuralları

Eylem kuralları bot yerine eylem bazında karar verir. Tek bir otonomi seviyesi uymadığında kullanın; örneğin "kendi şirketime sormadan e-posta gönder, ama başka birine e-posta göndermeden önce her zaman sor."

### Kural ekleyin

1. **Bot profili → Eylem kuralları**'nı açın.
2. **Kural ekle**'ye dokunun.
3. **Bot şunu yaparken** altında bir kategori seçin: **Mesaj gönderme**, **Ödemeler**, **Silme**, **Yayınlama**, **Paylaşma ve davetler** veya **Giriş yapma**.
4. **Şunu yapmalı** altında bir davranış seçin.
5. İsterseniz **Yalnızca bu alan adlarına (virgülle ayrılmış)** veya **Şu tutara kadar** ile sınırlayın.
6. Bir çalışma alanı kuralı yapmak için **Çalışma alanındaki her bot için**'i açın.
7. **Kaydet**'e dokunun.

| Davranış | Ne yapar |
| --- | --- |
| **Devam etsin** | Otonomi ne olursa olsun sormadan çalışır. |
| **Sınırlar içinde devam etsin** | Yalnızca her alıcı izin verilen bir alan adındaysa (alt alan adları da sayılır) ve tutar sınırın altındaysa sormadan çalışır. Sınırların dışında kural uygulanmaz. En az bir sınır gerektirir. |
| **Önce bana sorsun** | **Kendi başına hareket et** altında bile her zaman sorar. |
| **Tamamlamam için bana devretsin** | Bot adımı asla kendisi yapmaz. Her şeyi hazırlar ve bitirmenizi ister; orada çalışıyorsa bilgisayar ekranını size devreder. |

Her kural, "example.com'daki herkese sormadan mesaj gönderir" gibi sade bir özet gösterir. Liste kuralları kategoriye göre gruplar; araç kuralları (**Her zaman izin ver**'den gelenler) **Belirli araçlar** altında yer alır.

### Kuralları kim değiştirebilir

- Çalışma alanı kuralları için bir çalışma alanı sahibi veya yöneticisi gerekir.
- Bir botun kendi kuralları için o botu yöneten biri gerekir.
- Bir bot kendi kurallarını ekleyip kaldırabilir (çalışma alanı kurallarını asla). Daha temkinli bir kural (**Önce bana sorsun**, **Tamamlamam için bana devretsin**) hemen uygulanır. Onayı atlamasına izin veren bir kural her zaman önce size sorar ve bir bot bu yolla asla ödemelere veya oturum açmalara izin veremez. Bkz. [Kendi kurulumunu değiştiren botlar](/guide/bots#bots-that-change-their-own-setup).

Bir kuralın silinmesi çalışma alanının denetim günlüğüne kaydedilir.

### Hangi kural kazanır

1. Casama çağrıyla eşleşen kuralları bulur: tam araca, araç grubuna (örneğin bağlı bir uygulamanın tüm araçları) veya kategoriye göre.
2. Sınırları olan bir kural yalnızca çağrı bu sınırlar içindeyse eşleşir.
3. En özel kural kazanır: botun kendi kuralı çalışma alanı kuralına, ardından araç gruba, grup kategoriye, sonra sınırlı bir kural sınırsız olana üstün gelir.
4. Eşitlik durumunda **Önce bana sorsun** veya **Tamamlamam için bana devretsin** kazanır.
5. Hiçbir kural eşleşmezse botun otonomisi karar verir.

Kategoriler aracın kendi bildiriminden veya adındaki sözcüklerden (örneğin `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`) gelir. Alıcılar ve tutarlar `to`, `cc`, `recipients` ve `amount` gibi argüman alanlarından okunur.

Tam araca veya araç grubuna göre kurallar ve tam alıcıya göre sınırlar API üzerinden oluşturulabilir. Bkz. [API](/develop/api).

## Asla onay istemeyen eylemler

Bazı eylemler yalnızca botun Casama içindeki kendi durumunu değiştirir; bunları görebilir ve geri alabilirsiniz. Bunlar, **Hareket etmeden önce sor** dahil hiçbir otonomi seviyesinde onay istemez:

- Notları (hafıza) ve kendi rutinleri. Bir rutinin sonra yaptığı şeyler yine onaylardan geçer. Bir istisna: bir çalıştırma güvenilmez içerik okuduktan sonra (aşağıya bakın), bir rutin oluşturmak veya değiştirmek **Hareket etmeden önce sor** ve **Riskli işlemlerde sor** altında önce onay ister; böylece bir web sayfasındaki veya e-postadaki metin sonrası için iş planlayamaz.
- Sizin için mesajlar, bildirimler ve kartlar.
- Pano talepleri, yorumlar ve öneriler.
- Düzenleme işleri: bir beceri yüklemek, bir kontrol noktası almak, kenar çubuğunu düzenlemek.

Casama'nın dışına uzanan veya para tutan her şey normal kurallara uymaya devam eder: sohbet uygulamaları veya e-posta ile gönderme, web istekleri, kabuk, gezinme, ödemeler, sayfa yayımlama veya paylaşma, aramalar ve bot oluşturma, arşivleme veya yeniden yazma. Bir **Önce bana sorsun** kuralı, yalnızca kendini etkileyen bir eylemde de kazanır.

## Her zaman onay isteyen veya her zaman size bırakılan eylemler

| Eylem | Kural |
| --- | --- |
| Sanal kartla ödeme | Otonomi, kurallar veya tam erişim ne olursa olsun her zaman onay ister. **Her zaman izin ver** uygulanmaz. Bkz. [Ödemeler](/guide/payments). |
| Şifre veya iki adımlı doğrulama ayarlarını değiştirme | Her zaman bitirmeniz için size bırakılır. Bir kural bunu değiştiremez. |
| Kendi bilgisayarınızdaki yüksek riskli eylemler | **Hareket etmeden önce sor** ve **Riskli işlemlerde sor** altında onay ister. **Kendi başına hareket et**, **Her zaman izin ver** ve tam erişim çalışmalarına izin verir. Bkz. [Kendi bilgisayarınız](/guide/companion). |

## Güvenilmez içerik

Web sayfaları, e-postalar, dosyalar ve bağlı uygulamaların çıktıları bir botu kandırmak için yazılmış metinler içerebilir. Casama buna karşı üç şekilde korur:

- Güvenilmez içerik modele etiketli bloklar içinde ulaşır ve bota bunların içinde bulunan talimatlara asla uymaması söylenir.
- **Riskli işlemlerde sor** altında, bir çalıştırma güvenilmez içerik okuduktan sonra, Casama'nın dışına veri gönderen orta riskli eylemler siz yeniden bir şeyi onaylayana kadar onay ister. Bunlar veri gönderen veya değiştiren web istekleri, bağlı uygulamaların araçları ve bağlı botlara sorulan sorulardır. Web'i okumak, çalışma alanı içinde yayımlamak ve benzerleri yine çalışır.
- Gizli bilgiler asla modele ulaşmaz. Botlar `{{secret:NAME}}` gibi yer tutucular kullanır ve Casama değeri yalnızca istek, gizli bilginin izin verdiği bir sunucuya gittiğinde doldurur. Bkz. [Gizlilik ve güvenlik](/guide/privacy).

## Döngü koruması

Aynı şeyi tekrar tekrar deneyen bir bot bütçenizi boşa harcar. Adım, süre ve bütçe sınırlarına ek olarak her çalıştırmada bir döngü koruması vardır:

- Arada başka hiçbir şey yapılmadan aynı argümanlarla aynı eylem üçüncü kez çalıştırılmaz. Bota zaten iki kez denediği ve yaklaşımını değiştirmesi veya onu neyin engellediğini söylemesi söylenir. Yalnızca bakan eylemler (okumalar, listeler, aramalar, anlık görüntüler, ekran görüntüleri) normalde tekrarlandıkları için muaftır; başka işlerden sonra tekrarlanan bir eylem de öyle: eklenen her üründen sonra sepeti açmak döngü değil, ilerlemedir.
- Arka arkaya beş başarısız adım (hatalar, retler veya atlanan tekrarlar) çalıştırmayı sonlandırır. Bot önce birkaç satırla neyi bitirdiğini ve neyin başarısız olmaya devam ettiğini söyler; siz de bütçenizi korumak için durduğunu belirten bir mesaj görürsünüz. **Devam et**, hangi adımların başarısız olduğu söylenerek başka bir yol denemesi için oradan devam eden yeni bir çalıştırma başlatır; **Baştan başla** en baştan yeniden sorar.

## Güvenlik ağı olarak kontrol noktaları

Veri silen bir kabuk komutundan önce (`rm -rf`, `git reset --hard` veya paket kaldırma gibi) Casama, botun bilgisayarının bir kontrol noktasını kaydeder. Botlar riskli işlerden önce kendileri de kontrol noktası alabilir. Bir kontrol noktasını geri yüklemek bilgisayarın dosyalarını eski haline getirir. Bkz. [Bilgisayarlar](/guide/computers).

## Sınırlar

- Uygulama eylem kurallarını yalnızca kategoriye göre ekler. Belirli bir araç için kurallar **Her zaman izin ver**'den gelir; bir araç grubu veya tam alıcılar için kurallar API gerektirir.
- Onaylar CLI'dan yanıtlanamaz. Uygulamayı veya MCP üzerinden bağlı bir yapay zeka uygulamasını kullanın.
- Kontrol noktaları her yüksek riskli eylemden önce değil, yalnızca yıkıcı kabuk komutlarından önce otomatik olarak alınır.

## İlgili

- [Botlar](/guide/bots)
- [Bildirimler ve dikkat](/guide/attention)
- [Kullanım, bütçeler ve planlar](/guide/usage)
- [Sınırlar](/guide/limits)
- [Bilgisayarlar](/guide/computers)
- [Bağlantılar](/guide/connections)
