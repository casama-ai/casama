---
description: "Wear OS'te Casama: Pixel Watch veya Galaxy Watch'tan botlarınızı yanıtlayın, onlara sesle soru sorun ve kimin çalıştığını görün. Wear OS 3 veya sonrası gerekir."
---

# Wear OS'te Casama

Saat uygulaması bileğinizden botlarınızı yanıtlamanızı, onlara sesle bir şey sormanızı ve kimin çalıştığını görmenizi sağlar. Kendi oturumunu açar, telefonunuz erişim dışındayken de çalışmaya devam eder ve uzun olan her şeyi telefona bırakır.

Wear OS 3 veya sonrasını gerektirir (Pixel Watch veya Galaxy Watch gibi 2021 ya da daha yeni bir saat). Apple Watch için bkz. [Apple Watch'ta Casama](./apple-watch).

## Neler yapabilirsiniz

| Ekran | Ne yapar |
|---|---|
| **Şimdi** | İlk ekran. Önce **Sizden yanıt bekliyor**, ardından çalışan her bot adımı ve bir saatle, sonra sırada ne çalışacağı. Bekleyen bir şey yoksa: **Her şey yolunda**. |
| **Sizden yanıt bekliyor** | Bir isteği **İzin ver** veya **Reddet** ile, bir öneriyi **Yap** veya **Şimdi değil** ile yanıtlayın. |
| **Sor** | Dinlemeyi açar. Bir şey söyleyin, bot yanıt verir. |
| **Botlar** | En fazla sekiz bot ve her birinin durumu. Son sohbetini görmek için birine dokunun. |
| **Sırada** | Çalışacakları sırayla rutinler, her biri **Şimdi çalıştır** ile. |
| **Özet** | Bu sabahın özeti, **Sesli oku** ile. |
| **Ayarlar** | Kimin oturum açtığı, **Sor**'un kullandığı bot ve aşağıdaki gizlilik anahtarları. |

Bir yanıt düz metin olarak, yaklaşık bir veya iki ekrana kadar görünür. Daha uzun bir yanıt "Telefonda devam ediyor" ile biter. Bir kart, bir sayfa, bir dosya veya bir resim **Telefonda aç** ile tek bir satır olarak görünür. Herhangi bir ekranı kapatmak için sağa kaydırın.

**Telefonda aç**, o ekranı telefonunuzdaki Casama'da açar. Casama orada açık değilse bunun yerine telefonda bir bildirim bırakır; aynı yere gitmek için ona dokunun.

## Oturum açın

**Telefonunuzdan.** Telefonda Casama'da oturum açıkken saatte Casama'yı açın. Telefon saatin oturumunu sizin için açar ve ikisi de bunu belirtir. Telefon uygulaması çalışmıyorsa saat "Bitirmek için telefonunuzda Casama'yı açın" der; on beş dakika içinde açın veya saatte **Yeniden dene**'ye dokunun. [Uygulama kilidi](./privacy) açıkken telefon, saatin oturumunu açmadan önce sorar.

Yeni bir saat telefona kendisi sorar. Oturumu kapatılmış bir saat sormaz: geri istediğinizde saatte **Oturum aç**'a dokunun.

**Kodla.** Saatte **Kodla oturum aç**'ı seçin. Saat on dakika geçerli bir kod gösterir. Telefonunuzdaki veya bilgisayarınızdaki Casama'da **Ayarlar → Saat → Bir saatte kodla oturum aç** bölümünü açın, kodu yazın, hangi saatin istediğini kontrol edin ve **Oturumunu aç**'a dokunun. Bu, Casama Cloud ile çalışır. [Kendi sunucunuzda barındırılan](/self-hosting/) bir sunucu, saatin oturumunu telefon üzerinden açar.

Saat parolanızı asla tutmaz. Kendine ait bir anahtar oluşturur, bunu saatte şifreli olarak saklar ve saatten yalnızca anahtarın parmak izi çıkar.

## Bir isteği yanıtlayın

Bir bot onayınıza ihtiyaç duyduğunda saat **İzin ver** ve **Reddet** içeren kendi bildirimini gösterir. Bir saatin neye izin verebileceğine sunucu karar verir:

| İstek | Saatte |
|---|---|
| Düşük risk | Tek dokunuşla **İzin ver** veya **Reddet** |
| Orta risk | Neyin gönderileceğini veya değişeceğini gösterdikten sonra **İzin vermek için basılı tutun** veya **Reddet** |
| Yüksek risk veya bir ödeme | **Telefonda incele** veya **Reddet** |
| Bir devralma, bir parola, bağlı bir uygulamadan gelen bir soru, yeni bir beceri | **Telefonda aç** |

**Her zaman izin ver** saatte yoktur: bir botun o andan itibaren nasıl davranacağını değiştirir ve bu telefona aittir. **Reddet** her zaman çalışır. Başka birinin zaten yanıtladığı bir istek "Zaten yanıtlandı" der. TalkBack ile **İzin vermek için basılı tutun**, onaylama sorusu içeren bir dokunuşa dönüşür.

Bir öneride **Yap** onu başlatır. Başlayamazsa öneri kalır: kredi kalmadıysa saat "Kredi bitti" der, başka bir nedenle ise Casama'nın nedenini söylediği **Telefonda aç**'ı sunar.

Bir saatin neye izin verebileceğini **Ayarlar → Saat → Saatten izin ver** bölümünde seçin: **Düşük ve orta risk** (varsayılan), **Yalnızca düşük risk** veya **Asla**.

Saat uygulamasının kendi bildirimleri olunca Casama sisteme telefonun kopyasını saatte göstermemesini söyler; böylece bir istek bir kez görünür. Saatte Casama bildirimlerini kapatırsanız telefonun kopyaları saatte yeniden görünür.

Saat tek bir çalışma alanında, telefonunuzda seçili olanda oturum açar. Diğer çalışma alanlarınızdan birinden gelen bir istek, öneri veya yanıt yine saatte görünür, ancak yalnızca **Telefonda aç** ile ve başka düğme olmadan: onu telefonda yanıtlayın.

Bekleyen şeyler saatin gösterebileceğinden fazlaysa (yeni bir beceri, bağlı bir uygulamadan gelen bir soru), **Sizden yanıt bekliyor** listesi telefonunuzda kaç tane daha olduğunu söyler.

## Sesle sorun

**Sor**'a dokunun ve konuşun. Kısa bir sessizlikten sonra veya siz dokunduğunuzda dinlemeyi bırakır. Duyduğu şey bir an **Geri al** ile görünür, sonra kaybolur. Kendi başlangıç istekleriniz mikrofonun altındadır; **Bunun yerine yaz** saatin ses ve klavye girişini açar.

Her soru, telefondaki hızlı soru gibi yeni bir sohbet başlatır. Bir bildirimde veya bir botun yanıtında **Yanıtla**, o sohbeti sürdürür. Saat çevrimdışıysa soru veya yanıt saklanır ve bağlantı gelince gönderilir; ekran bunu belirtir. Hiçbir şey duyulmadıysa "Anlayamadım" der ve hiçbir şey göndermez. Sunucunun kabul etmediği saklanan bir soru kaldırılır ve saat hangisi olduğunu söyler.

Dikte ve **Sesli oku** telefonla aynı ses hizmetini kullanır ve aynı tutar. Canlı arama olan **Konuş** yine telefonda başlar: bilekte arama henüz yapılmadı.

## Kutucuklar ve komplikasyonlar

**Kutucuklar.** Eklemek için saat kadranından sola kaydırın ve **+**'ya dokunun:

| Kutucuk | Gösterir | Düğme |
|---|---|---|
| **Sizden yanıt bekliyor** | Sayı ve ilk istek | Düşük risk için **İzin ver**, yalnızca telefonun yanıtlayabildikleri için **Telefonda aç**, aksi hâlde **İncele** |
| **Sor** | Bir botun yüzü ve iki başlangıç isteği | **Konuş** |
| **Sırada** | Sonraki rutin ve ondan sonraki | **Şimdi çalıştır** |
| **Bot** | Tek bir bot, durumu ve son satırı | **Sor** |

**Komplikasyonlar.** Eklemek için saat kadranına dokunup basılı tutun:

- **Sizden yanıt bekliyor**: sayı (kısa metin) veya ilk istek (uzun metin).
- **Krediler**: bu dönemin ne kadarını kullandığınız.
- **Sor**: bir botun yüzü; ona sormak için dokunun.

Telefonunuzdaki Casama'da **Ayarlar → Saat**, her birinin nasıl ekleneceğini gösterir.

Saatten başlattığınız bir bot da çalışırken saat kadranında görünür ve bitince kaybolur. Wear OS 7'de bu bir Canlı Güncelleme'dir.

Kutucuklar ve komplikasyonlar bir zamanlayıcıyla ve saat uygulaması her çalıştığında yenilenir. Yenilenemeyen biri ne kadar eski olduğunu söyler. Wear Widgets henüz yapılmadı; kutucuklar desteklenen her saatte çalışır. Sunucu henüz bir kutucuğa veya komplikasyona yenileme göndermiyor.

## Gizlilik

- Bileğiniz aşağıdayken sayılar, bot adları ve saatler kalır, sözleriniz gizlenir. Bu, saatin **Ayarlar**'ındaki **Bileğim aşağıdayken ayrıntıları gizle** seçeneğidir ve varsayılan olarak açıktır.
- Telefonunuzdaki Casama'da **Saatte ayrıntıları göster** (**Ayarlar → Saat**), botların yazdıklarını tüm saatlerde kapatır: saat bu durumda yalnızca sayıları ve bot adlarını gösterir. Uygulama kilidi açıkken siz açana kadar kapalıdır.
- **Yanıt metnini gizle** (Ayarlar → Bildirimler), yanıt metnini telefonda olduğu gibi saatte de gizler.
- Bir kayıttan hiçbir şey saatte tutulmaz. Saat gösterdiği son özeti ve son sohbeti tutar ve oturumunu kapattığınızda ikisini de siler.

## Bir saati kaldırın

Telefonunuzdaki Casama'da **Ayarlar → Saat** bölümünü açın, saati **Oturum açmış saatler** altında bulun ve **Kaldır**'a dokunun. Saatin oturumu hemen kapanır. Saatte **Bu saatte oturumu kapat**'a dokunabilir veya telefonda Casama'dan çıkış yapabilirsiniz. Kaldırılan bir saatin kutucukları ve komplikasyonları "Oturum açmak için Casama'yı açın" der. Saatte **Oturum aç**'a dokunana kadar oturumu kapalı kalır.

## Kendi sunucunuzda barındırma

Saat kendi sunucunuzla konuşur; bu yüzden sunucuya saatten erişilebilmelidir. Evden uzaktayken bir [Casama Link](./casama-link) adresi kullanın. Bir saat sunucunun adresini kendi başına öğrenemeyeceği için oturumu telefon üzerinden açın. Adres `https` ile başlamalı ya da ev ağınızda düz `http` olmalıdır (`localhost`, bir `.local` adı veya `192.168.1.10` gibi bir adres); başka bir adresle saat oturum açmak yerine sunucunuza ulaşamadığını söyler. Anlık bildirimler, telefonda olduğu gibi Casama Cloud'un aktarıcısından geçer; gizli bildirimler açıkken hiçbir sözcük taşımazlar ve saat geri kalanını kendisi getirir.

## Sınırlar

- Saat, uygulamanın tamamı değildir. Bot ayarları, Kitaplık ve faturalandırma yoktur.
- Saat onayları henüz bütün bir çalışma alanı için kapatılamaz. Herkes kendininkini ayarlar.
- Bu yeni bir özelliktir: henüz her saatte denenmedi.

## İlgili

- [Apple Watch'ta Casama](./apple-watch)
- [Araç takımları ve denetimler](./widgets)
- [Kilitli Ekranda botlar](./lock-screen)
- [Bildirimler ve dikkat](./attention)
