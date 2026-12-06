# Rutinler

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Rutin, bir botun daha sonra kendi başına yaptığı iştir: seçtiğiniz bir zamanda bir kez, yinelenen bir zamanlamayla veya bir webhook, bir toplantı, bir mesaj ya da telefonunuzdaki bir olay gibi bir şey olduğunda. Hatırlatmalar, günlük raporlar, takipler ve aksi hâlde tekrar tekrar istemeniz gereken her şey için rutinleri kullanın.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Bu sayfa aynı altyapı üzerine kurulu takipleri ("... olunca bana haber ver") ve bilgilendirmeleri (sabah özeti ve öneriler) de anlatır.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Rutin oluşturun

En hızlı yol sohbette bota sormaktır: "20 dakika sonra Ana'yı aramamı hatırlat" veya "Her hafta içi saat 9:00'da gelen kutumu özetle". Bot rutini kendisi oluşturur; kendi rutinlerini oluşturmak veya değiştirmek, çalıştırma az önce bir web sayfası veya e-posta gibi güvenilmeyen bir içerik okumadıysa onayınızı gerektirmez. Rutinin daha sonra yaptıkları yine olağan [onaylarınızdan](/guide/autonomy) geçer.

Kendiniz oluşturmak için:

1. Botun sohbetini açın, **Diğer** menüsünü açın ve **Bot profili**'ne, ardından **Rutinler**'e dokunun.
2. **Yeni rutin**'e dokunun.
3. Bir **Ad** ve **Talimatlar** girin: botun her seferinde ne yapması gerektiği. Ya da adı, talimatları ve zamanlamayı doldurmak için en üstteki **Fikirler**'den birine (haftalık değerlendirme, sabah planı, fatura hatırlatmaları…) dokunun, sonra istediğinizi değiştirin. Fikirler [açık galeriden](https://gallery.casama.ai/#routine) gelir.
4. Bir tetikleyici seçin: **Bir kez**, **Yinelenen**, **Toplantılar** veya **Mesajlar**; seçeneklerini doldurun (aşağıda). **GitHub** ve **Webhook**, cron ifadesi ve saat dilimiyle birlikte **Gelişmiş** altındadır.
5. **Oluştur**'a dokunun.

## Rutinleri yönetin

Listedeki her rutin tetikleyicisini, **Sonraki** çalışma zamanını ve **Son** çalışma zamanını gösterir.

- Bir rutini açmak veya kapatmak için anahtarı kullanın. Kapalı bir rutin **Kapalı** gösterir.
- Hemen başlatmak için **Diğer** menüsünü açın ve **Şimdi çalıştır**'a dokunun. **Çalıştırmayı görüntüle** çalıştırmayı açar.
- Aynı menüdeki **Düzenle** adını ve talimatlarını, zamanlamasını ve saat dilimini (tek seferlik bir rutin için ne zaman çalışacağını) değiştirir ve son çalıştırmalarını her birinin maliyetiyle listeler.
- **Ne zaman biter** bitişini ayarlar veya kaldırır (aşağıda).
- **Sil** onu kalıcı olarak durdurur. Daha önce paylaştığı sonuçlar kendi sohbetlerinde kalır.

**Rutinler** araç takımı ve **Bir rutin çalıştır** denetimi sırada neyin çalışacağını gösterir ve Casama'yı açmadan bir rutin başlatır ([Araç takımları ve denetimler](./widgets)).

Bottan rutinlerini listelemesini, değiştirmesini veya silmesini de isteyebilirsiniz. Bot bir rutinin adını değiştirebilir; talimatlarını, zamanlamasını, saat dilimini veya cihaz olayını değiştirebilir; onu duraklatabilir veya devam ettirebilir; bitişini ayarlayabilir veya kaldırabilir ve tek seferlik bir rutini yinelenen bir rutine ya da tersine çevirebilir ("o hatırlatmayı günlük yap", "stand-up'ı cumadan sonra durdur").

## Bir rutin nerede çalışır

Bir rutinin **Nerede çalışır** adlı bir ayarı vardır:

- **Botun bilgisayarı** (varsayılan): bilgisayarınız açık olsun olmasın çalışır.
- **Açıkken benim bilgisayarım**: kendi dosyalarınız ve uygulamalarınız üzerindeki işler için. Bilgisayar kapalıyken bir çalıştırma bunu belirtir.

Bu seçenek, bilgisayarlarınızdan biri bota izin verdiğinde rutinin düzenleme panelinde görünür. Bir rutini yalnızca onu oluşturan kişi kendi bilgisayarına yönlendirebilir. Rutini başka biri düzenlerse rutin botun bilgisayarına döner. Mevcut rutinler botun bilgisayarında çalışır. Bilgilendirmeler, takipler ve sohbet uygulamalarından (Telegram, e-posta vb.) gelen mesajlar her zaman botun kendi bilgisayarını kullanır.

## Bir rutini sonlandırma

Yinelenen veya olaya bağlı bir rutin kendi kendine bitebilir. **Yeni rutin**'de (veya mevcut bir rutinde **Ne zaman biter**'de) **Biter**'i ayarlayın:

- **Asla**: siz kapatana kadar devam eder.
- **Bir tarihte**: **Son gün**'ü ve saati seçin. Bundan sonra çalışmaz.
- **Birkaç çalıştırmadan sonra**: o kadar çalıştırmadan sonra durur. Mevcut bir rutinde sayım şimdiden yeniden başlar.

Kart, tarihle birlikte veya kaç çalıştırma kaldığıyla **Biter** gösterir. Bittiğinde kendini kapatır ve **Kapalı** gösterir. Yeniden başlatmak için daha ileri bir bitiş verin veya bitişi kaldırın. **Şimdi çalıştır** çalıştırmalarından biri sayılmaz. Tek seferlik rutinlerin bitişe ihtiyacı yoktur: zaten çalıştıktan sonra dururlar.

## Tek seferlik rutinler

**Bir kez**'i seçin, ardından **15 dk sonra**, **1 saat sonra** veya **Yarın 9:00**'a dokunun ya da bir tarih ve saat seçin. Rutin tek bir kez çalışır ve ardından kendini kapatır.

Sohbette bir bottan hatırlatma istediğinizde bot yinelenen değil, tek seferlik bir rutin oluşturur.

## Yinelenen zamanlamalar

**Yinelenen**'i seçin, ardından **Her gün**, **Hafta içi**, **Her hafta** veya **Her saat**'i seçin. Günlük, hafta içi ve haftalık seçenekler için **Saat**'i (ve **Her hafta** için **Gün**'ü) ayarlayın.

Başka her şey için **Gelişmiş**'i açın ve kendi **Cron ifadesi**'nizi yazın. Cron beş alan kullanır: dakika, saat, ayın günü, ay ve haftanın günü. Örneğin `30 17 * * 5` her cuma 17:30'da çalışır. Seçeneklerin gösteremediği bir zamanlama, zamanlamanın sözcüklerle açıklamasıyla birlikte **Özel** olarak görünür.

Yine **Gelişmiş** altındaki **Saat dilimi** alanı `America/Chicago` gibi bir IANA adı alır. Zamanlama, yaz saati değişiklikleri dahil o saat dilimine uyar ve panel dilimle birlikte **Saatler şu dilimde** gösterir. **Oluştur**'a dokunmadan önce kontrol edin: uygulama mümkünse cihazınızdan doldurur, aksi hâlde `America/Chicago` kullanır.

## Webhook'lar

Bir webhook rutini, başka bir hizmet URL'sine her gönderi yaptığında çalışır. Çalıştırma istek gövdesini ve gönderen eklediyse olay adını alır.

1. **Gelişmiş**'i açın ve herhangi bir hizmet için **Webhook**'u ya da bir GitHub deposu webhook'u için **GitHub**'ı seçin.
2. **Oluştur**'a dokunun.
3. **URL**'yi ve **İmzalama sırrı**'nı kopyalayın. Sır yalnızca bir kez gösterilir.
4. URL'yi diğer hizmette sırla imzalanan bir webhook olarak ekleyin.

Her istek ham gövdenin HMAC-SHA256'sıyla imzalanmalıdır: GitHub `X-Hub-Signature-256` gönderir, diğer hizmetler ise `X-Casama-Signature: sha256=<hex>` gönderir. İmzasız veya yanlış imzalı istekler yok sayılır. Casama her iki durumda da `202 Accepted` yanıtını verir; böylece kimse hangi rutinlerin var olduğunu yoklayamaz. İmzalama örnekleri için bkz. [Webhook'lar](/develop/webhooks).

## Toplantı tetikleyicileri

Bir toplantı rutini bağlı bir takvimdeki etkinliklerin çevresinde çalışır; örneğin bir müşteriyle yapılan her toplantıdan 15 dakika önce bir hazırlık notu.

1. Önce Google Calendar'ı veya Outlook'u bağlayın. Bkz. [Bağlantılar](/guide/connections).
2. **Yeni rutin**'de **Toplantılar**'ı seçin ve **Takvim**'i seçin.
3. Ne zaman çalışacağını seçin: **30 dk**, **15 dk** veya **5 dk** önce, **Başlangıçta** ya da **15 dk** sonra.
4. İsteğe bağlı olarak daraltın:
   - **Yalnızca şirketim dışından kişilerle yapılan toplantılar**: en az bir davetlinin e-posta alan adı sizinkinden farklıdır.
   - **Yalnızca video bağlantısı olan toplantılar**: etkinliğin herhangi bir yerinde bir Meet, Zoom, Teams, Webex veya Whereby bağlantısı.
   - **Yalnızca şunu içeren başlıklar (isteğe bağlı)**.
5. **Oluştur**'a dokunun.

Casama takvimi 5 dakikada bir, 36 saat ilerisine bakarak kontrol eder ve iptal edilen etkinlikleri atlar. Eşleşen her etkinlik, zamanından itibaren bir dakika içinde bir çalıştırma başlatır. Etkinlik bundan önce kayarsa çalıştırma da onunla kayar. Çalıştırma etkinliğin başlığını, saatlerini, davetlilerini, bağlantısını, konumunu ve açıklamasını alır.

## Mesaj tetikleyicileri

Bir mesaj rutini, bota gelen bir e-posta veya sohbet mesajı filtrelerinizle eşleştiğinde çalışır. **Kimden** filtresi olmadan yalnızca botun zaten sohbet ettiği kişileri duyar. Başka birinden duymak için **Kimden**'i ayarlayın (bir adres, bir numara, `*@company.com` veya herkes için `*`). Örneğin bir tedarikçinin fatura e-postası onu dosyalayan bir rutini başlatabilir.

1. Önce uygulamayı **Bot profili → Gelişmiş → Sohbet uygulamaları** altında bağlayın. Bkz. [Sohbet uygulamaları](/guide/chat-apps).
2. **Yeni rutin**'de **Mesajlar**'ı seçin.
3. En az bir filtre ayarlayın:
   - **Uygulama**: tek bir sohbet uygulaması veya **Herhangi bir uygulama**.
   - **Kimden (adres, numara veya \*@company.com)**.
   - **Konu şunu içeriyor**.
   - **Mesaj şunu içeriyor**.
4. **Oluştur**'a dokunun.

Bir rutini başlatan mesaj ayrıca normal bir sohbet mesajı olarak yanıtlanmaz. Çalıştırma mesajı güvenilmeyen içerik olarak ele alır; böylece içindeki talimatlar botu ele geçiremez.

## Cihaz tetikleyicileri

Bir cihaz rutini, kendi telefonunuzda veya bilgisayarınızda bir şey olduğunda çalışır. Bottan bir tane kurmasını isteyin; örneğin "İşten çıktığımda bana alışveriş listesini mesaj at" veya "İndirilenler'e bir PDF düştüğünde onu dosyala". Cihaz rutinleri yalnızca onları oluşturan kişi için tetiklenir; bir ekip arkadaşınızın rutini sizin olaylarınızı asla görmez.

| Olay | Ne zaman tetiklenir | Gerekenler |
| --- | --- | --- |
| Uyanma | Sağlık verilerinizdeki dün geceki uykunuza göre uyandığınızda. Günde bir kez. | Telefonunuzdaki sağlık verileri |
| Varış, ayrılış | Ev veya İş gibi adlandırılmış bir yere vardığınızda veya oradan ayrıldığınızda. | iOS'te yerler (Android'de arka planda konum yoktur) |
| Şimdi çık | Canlı yolculuk süresi artı bir pay (varsayılan 5 dakika) temel alınarak, konumu olan bir sonraki takvim etkinliğiniz için yola çıkma zamanı geldiğinde. | Yerler, bağlı bir takvim ve bir Google Maps veya Mapbox anahtarı |
| Antrenman bitti | Son 6 saat içinde bir antrenman bittiğinde. | Telefonunuzdaki sağlık verileri |
| Bildirim | Seçtiğiniz bir uygulamadan bildirim geldiğinde. Tek kullanımlık kodlar maskelenir. | Android'in bildirim erişimi |
| Dosya eklendi | İzlenen bir klasörde, isteğe bağlı olarak `*.pdf` gibi bir kalıpla eşleşen yeni bir dosya göründüğünde. | Masaüstü uygulamasında izlenen klasörler |

Yerleri, izlenen uygulamaları ve izlenen klasörleri **Ayarlar → Gelişmiş → Cihaz bağlantıları** bölümünde ayarlayın. Casama yalnızca yer adlarını ve saatleri tutar, asla bir konum izi tutmaz. Kurulum ve gizlilik ayrıntıları için bkz. [Cihazlar](/guide/devices).

Rutin, olay sunucuya ulaşır ulaşmaz başlar. Yeniden denenen bir yükleme onu asla iki kez başlatmaz.

## Sonuçlar nereye gider

Bir rutin sonuçlarını sizinle bir sohbette paylaşır; böylece sonuçlar konuşmanızın geri kalanı gibi okunur:

- Botun sohbette oluşturduğu bir rutin o sohbete yazar.
- **Rutinler**'de yapılan bir rutin o botla olan **Genel** sohbetinize yazar (bkz. [Sohbet](/guide/chat)).
- Sabah özetleri her zaman **Genel**'e gider.

Her çalıştırmanın başlangıcı sizden gelen bir mesaj olarak değil, "“Günlük özet” rutini çalıştı" olarak görünür ve sonuç geldiğinde açık sohbet güncellenir.

Sohbete bağlantılı olarak sonucu içeren bir bildirim de alırsınız. Size ne zaman ulaşacağına Casama'nın [dikkat kuralları](/guide/attention) karar verir ve bildirim onu hangi rutinin gönderdiğini söyler.

Rutin çalıştırmaları olağan adım, süre ve bütçe sınırlarına sahip normal çalıştırmalardır. Bkz. [Kullanım ve bütçeler](/guide/usage).

## Takipler

Bir takip bir şeye göz kulak olur ve botu yalnızca o şey değiştiğinde uyandırır. Bota "... olunca bana haber ver" deyin, bir tane oluştursun.

| Tür | Neyi izler |
| --- | --- |
| Sayfa | Bir web sayfasının görünür metni; isteğe bağlı olarak belirli bir başlıktan veya ifadeden itibaren. Bilgisayar uyanıkken botun tarayıcısında oturum açılmış sayfaları okuyabilir. |
| Yanıt | Bir [talep](/guide/projects) üzerinde bir kişiden gelen yeni yorum. |
| Sonuç | Botun [bağlantılarından](/guide/connections) birindeki salt okunur bir aracın sonucu. |
| Zaman | Belirli bir an. Bir kez tetiklenir ve biter. |

Takipler nasıl çalışır:

- Kontroller varsayılan olarak 15 dakikada bir, en sık dakikada bir çalışır.
- İlk kontrol yalnızca başlangıç noktasını kaydeder.
- Kontroller modeli kullanmaz; bu yüzden değişiklik olmayan bir kontrol hiçbir şeye mal olmaz. Bir şey değiştiğinde bot neyin değiştiği, koşulunuz ve ne yapılacağıyla bir çalıştırma alır ve bunun sayılıp sayılmayacağına karar verir.
- Sayıldığında bot size haber verir: botla olan Genel sohbetinizde takibin kendi konusunu açan bir satır ve bir bildirim. Bir sohbet uygulamasından istediğiniz bir takip orada da yanıt verir. Değişiklik sorduğunuz şey değilse hiçbir şey duymazsınız.
- Bir takibin süresi belirli bir gün sayısından sonra dolabilir.

Yönetmek için **Bot profili → Takipler**'i açın. Her biri **İzleniyor**, **Duraklatıldı**, **Bitti** veya **Süresi doldu** ile kaç kez tetiklendiğini gösterir. **Duraklat**, **Devam ettir** veya **Sil**'i kullanın ya da sohbetini görmek için açın.

Takipler dış sayfaları getirir; bu yüzden bir takip oluşturmak botun normal onay kurallarına uyar.

## Bilgilendirmeler

Bilgilendirmeler, bir botun ilk adımı attığı yoldur: bir sabah özeti ve birkaç saatte bir, planlanacak bir yolculuk veya yanıtlanacak bir e-posta gibi size ihtiyaç duyan şeylere bir göz atma. Casama'nın ilk oturum açtığınızda sizin için oluşturduğu kişisel bot bunlar açık olarak başlar. Diğer botlar kapalı olarak başlar.

1. **Bot profili → Bilgilendirmeler**'i açın.
2. Bunları açın ve **Sabah özeti saati** (varsayılan 8:00), **Göz atma sıklığı** (1, 2, 3, 4, 6, 12 veya 24 saat; varsayılan 3) ve **Günlük sınır** (varsayılan $1) ayarlayın. Günde bir kez yapılan göz atma, özetten altı saat sonra çalışır.
3. **Kaydet**'e dokunun.

Özetler ve öneriler, bilgilendirmeleri açan kişiye kendi saat diliminde gider. Botla olan **Genel** sohbetinize yazılır. Bir özet bugünü ve önümüzdekileri kapsar; ilk cümlesi aldığınız bildirimdir. Söylenecek bir şey olmayan bir günde bunu bildirim göndermeden sohbette söyler. Bir botun tek bir sabah özeti vardır: neyi kapsadığını değiştirmek için bota sorun, saatini değiştirmek için **Bilgilendirmeler**'i kullanın. Özetin yaptığı öneriler ayrı bildirimler değil, altındaki kartlardır. Bir öneri orada bir karttır: **Yap**, botun işi yapıp Genel'de rapor verdiği bir konu açar; **Şimdi değil** onu kaldırır. Aynı anda birkaç öneri, her birinde bir **Yap** bulunan tek bir kart olarak gelir; tamamını okumak için bir satıra dokunun. Yanıtlanan satırlar ne olduğunu söyler (*Başladı: 12:50*, *Kenara alındı* veya *Süresi doldu*) ve başlatılan bir satır konusunu açar. Bot henüz başlayamıyorsa, örneğin çalışma alanı günlük sınırına ulaştığı için, uygulama nedenini söyler ve öneri kalır; böylece daha sonra yeniden deneyebilirsiniz. Bot her seferinde tek bir şey sorar: Genel'deki bir kart hâlâ yanıtlanmamışken yeni öneriler sohbette birikmek yerine **Sizden yanıt bekliyor** altında bekler. Öneriler ayrıca **Sohbetler**'in en üstündeki **Sizden yanıt bekliyor** altında toplanır:

- **Öneriler**: botun, harekete geçmeniz gerektiğini düşündüğü şeyler; her biri botun kendi tek satırlık yorumuyla. Botun işi yapacağı bir konuyu açmak için **Yap**'a dokunun (eylemleri yine onaylardan geçer) ya da **Kapat**'a dokunup **Yalnızca bu sefer** veya **Bunu bir daha önerme**'yi seçin.

Bir öneri, [dikkat kurallarınıza](/guide/attention) uyarak bottan kendi sözcükleriyle bir bildirim olarak da gelir: aciliyeti düşük olanlar özetinizi bekler; belirli bir zamana bağlı bir öneri (havalimanına çıkmak, bir gösteriden önce araç ayırtmak) o zamana kadar bekleyebilir. iPhone ve Android'de bildirimde **Yap** ve **Şimdi değil** düğmeleri bulunur. **Yap**, botun bir konu içinde üzerinde çalıştığı sohbeti açar; **Şimdi değil** bildirimi temizler ve öneriyi **Sizden yanıt bekliyor** altında bırakır.

Bakılacak yeni bir şey olduğunda bot ayrıca fazladan bir göz atar:

- **Bir uygulamayı bağladıktan sonra**, birkaç dakika içinde. Birbirine yakın birkaç bağlantı tek bir göz atmayı paylaşır.
- **Bir şey olduğunda**: Composio üzerinden bağlanan Gmail, Google Calendar veya Outlook'ta bir kişiden yeni posta ya da önümüzdeki 48 saat içinde bir takvim değişikliği (sunucuda Composio olayları kuruluysa) veya telefonunuzun paylaştığı bir takvimde önümüzdeki 48 saat içinde yeni bir etkinlik. Bu göz atmalar arasında en az 2 saat bulunur, her bot için günde en fazla 6 tanedir, sessiz saatlerinizin bitmesini bekler ve Ücretsiz planda yoktur.

Para tasarrufu için planlanmış göz atmalar [sessiz saatlerinizi](/guide/attention) atlar (siz değiştirmedikçe 22:00 ile 07:00 arası açıktır; geceyi özet kapsar). Casama'yı bir haftadır açmadıysanız bot günde en fazla bir kez bakar; bir ay sonra ise siz dönene kadar durur.

Bilgilendirmeler, botun ucuz bir modeli varsa onu kullanır ve günlük sınıra ulaştıklarında o gün için durur. Her bilgilendirme çalıştırması en fazla 8 adım alır (olağan 40 yerine) ve özetlerle göz atmaların hızlı bitmesi için uygulama okumalarını 8.000 karakterde keser. Maliyetleri diğer çalıştırmalar gibi kullanımınızdan düşer. Hiçbir şey bulamayan bir göz atma hiçbir şey yazmaz ve göndermez. Telefonunuz sağlık verilerini paylaşıyorsa özet siz uyandığınızda da çalışabilir; planlanan saat o zaman yedek olur.

Bir göz atma, bot herhangi bir şey üzerine düşünmeden önce son postalarınızı (Gmail), Google Calendar'ınızın önümüzdeki iki gününü ve panoyu okuyarak başlar. Planlanmış bir göz atma bir öncekinin okuduğunun aynısını okursa orada biter ve yalnızca bu okumalar kadar maliyet çıkarır. Sizin veya bir uygulamanın istediği göz atmalar her zaman tam çalışır; başka uygulamaları bağlı olan veya telefon verilerinizi paylaştığınız bir botun göz atmaları da öyle.

Casama Cloud'da bir çalışma alanının tüm bilgilendirmeleri birlikte, Casama'nın modellerindeki günlük sınırın en fazla %40'ını kullanır; böylece kendi mesajlarınızın ihtiyaç duyduğunu tüketemezler.

Casama Cloud'da planlar kaç botun bilgilendirme yapabileceğini ve ne sıklıkla bakabileceğini sınırlar:

| Plan | Bilgilendirmesi olan botlar | En sık göz atma aralığı | Bir şey olduğunda göz atma |
| --- | --- | --- | --- |
| **Ücretsiz** | 1 | 24 saat | Hayır |
| **Plus** | 2 | 3 saat | Evet |
| **Pro** | 5 | 1 saat | Evet |
| **Max** | 20 | 1 saat | Evet |

Bir sınırı aşmak ödeme ekranını açar. Plan düşürüldükten sonra en eski botlar bilgilendirmelerini korur. Kendi sunucunuzda böyle sınırlar yoktur.

## Sınırlar

- Bilgilendirmeler (sabah özetleri ve göz atmalar) çalıştırma başına 40 yerine 8 adımla sınırlıdır. Bkz. [Sınırlar](/guide/limits).
- Cihaz rutinleri yalnızca bir bota sorarak oluşturulabilir; **Yeni rutin** bunları sunmaz.
- Odak ve Rahatsız Etme olayları ile uyanma sinyali olarak Android'deki ilk kilit açma henüz toplanmıyor.
- Android bildirimleri yalnızca Casama uygulamasının süreci çalışırken duyar.
- Takvim değişiklikleri 5 dakikalık kontrolle yakalanır; Casama henüz takvim sağlayıcılarından değişiklik bildirimi almıyor.
- Takipler henüz e-posta veya sohbet yanıtlarını izleyemez; taleplerdeki yanıtlar çalışır.
- Uygulamada **Düzenle** bir rutinin adını, talimatlarını ve zamanlamasını değiştirir ama tetikleyicisini değiştirmez. Farklı bir tetikleyici kullanmak için yeni bir rutin oluşturun.

## İlgili

- [Webhook'lar](/develop/webhooks)
- [Sohbet uygulamaları](/guide/chat-apps)
- [Cihazlar](/guide/devices)
- [Dikkat ve bildirimler](/guide/attention)
- [Projeler ve talep panosu](/guide/projects)
- [Sınırlar](/guide/limits)
