# Cihaz bağlantıları ve sağlık

Cihaz bağlantıları, botlarınızın telefonunuzdaki veya bilgisayarınızdaki takvim, kişiler ve günlük sağlık özetleri gibi kişisel verileri kullanmasını sağlar. Bir botun programınıza göre plan yapmasını, bir kişiyi aramasını veya her zamankinden az uyuduğunuzu fark etmesini istediğinizde kullanın. Veriler yalnızca size aittir: çalışma alanı yöneticileri bile göremez.

## Bir cihazdan veri paylaşın

1. Cihazda **Ayarlar** → **Gelişmiş** → **Cihaz bağlantıları**'nı açın.
2. Bir veri türünü açın. Sistemin izin istemi yalnızca bu noktada görünür.
3. İsterseniz **Saklama süresi** ve **Yalnızca özel modeller** ayarlarını yapın (aşağıya bakın).

Her tür siz açana kadar kapalıdır. Bir türü açmak henüz hiçbir bota erişim vermez.

## Bir botun okumasına izin verin

Bir bot bir veri türüne ilk ihtiyaç duyduğunda sohbette sorar: "Anna takviminizi kullanmak istiyor". **İzin ver**'e veya **Şimdi değil**'e dokunun. Bot her iki durumda da devam eder.

Bir bota o sormadan önce de izin verebilirsiniz: **Cihaz bağlantıları**'nda **Gelişmiş**'i açın, ardından türün altında **Bir bota izin ver**'e dokunun ve birini seçin. İzin verilen botlar da orada görünür. Bir botu durdurmak için yanındaki **×** işaretine dokunun.

Kurallar:

- Bir bot cihaz verilerinizi yalnızca sizin adınıza hareket eden çalıştırmalarda okur: kendi sohbetleriniz ve kendi rutinleriniz. Aynı botla sohbet eden bir ekip arkadaşınız hiçbir şey almaz.
- Yalnızca erişiminiz olan botlara izin verebilirsiniz.
- Cihazınız son 15 dakika içinde çevrimiçiyse bot önce ondan yeni bir okuma ister ve en fazla 10 saniye bekler. Aksi halde, yaşlarıyla birlikte en son kaydedilmiş özetleri alır.
- Her okuma çalıştırmanın zaman çizelgesinde görünür: hangi tür, kaç öğe, hangi tarihler ve hangi cihazlar.
- Takvim başlıkları ve benzeri metinler başka kişilerden geldiği için cihaz verileri bota güvenilmeyen olarak işaretlenmiş şekilde ulaşır.

## Telefonun izni kapalıyken

Bir bota izin vermek bir anahtardır; telefonunuzun kendi izni başka bir anahtardır. Telefonun izni kapalı olduğu için Casama konumunuzu, takvimlerinizi, kişilerinizi veya sağlık verilerinizi okuyamazsa bot, sistem istemini veya doğru ayarlar sayfasını açan bir düğmeyle bir kart gösterir. Ona başka bir cihazda dokunursanız telefonunuza bir bildirim gelir: tamamlamak için oradan ona dokunun. Ayarlar → İzinler, Casama'nın kullandığınız cihazda kullandığı tüm izinleri listeler.

Üç izin diğerleri gibi çalışmaz:

- **iPhone'da Sağlık:** iOS, Sağlık sayfasını yalnızca bir kez gösterir ve bir uygulamaya hangi okumaların reddedildiğini asla söylemez. Bundan sonra **Sağlık uygulamasını aç**, Sağlık uygulamasını açar: resminize, ardından **Uygulamalar**'a, sonra **Casama**'ya dokunun ve botlarınızın neleri okuyabileceğini açın. Casama adımlarınızı okuyabildiğinde satır açık olarak görünür.
- **Android'de Sağlık:** Google Play'deki uygulamada henüz Sağlık yok (bkz. [Sağlık verileri](#health-data)). Bununla yapılmış bir derlemede satır, Health Connect'in gerçekte neye izin verdiğini kontrol eder ve eksikse Health Connect'i yüklemeyi önerir.
- **iPhone'da her zaman konum:** satır, **Kullanırken**'in üzerine **Her zaman** izni ister. iOS bu yükseltmeyi bir kez sunar; sonrasında satır Ayarlar'ı açar.

## Her platformun paylaştıkları

| Tür              | iOS | Android | macOS | Windows | Linux | Paylaşılanlar                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Takvim          | Evet | Evet     |       |         |       | Dünden 30 gün sonrasına kadar günde bir özet |
| Kişiler          | Evet | Evet     | Evet   |         |       | Adlar, telefon numaraları ve e-posta adresleri             |
| Sağlık verileri       | Evet | Evet     |       |         |       | Günlük ve antrenman özetleri (aşağıya bakın)              |
| Yerler            | Evet | Evet     |       |         |       | Adlandırılmış yerlere varış ve oradan ayrılış (iOS); Casama açıkken hangi adlandırılmış yerde olduğunuz (Android) |
| Bildirimler     |     | Evet     |       |         |       | Seçtiğiniz uygulamalardan gelen bildirimler                     |
| Bilgisayar etkinliği |     |         | Evet   | Evet     | Evet   | Saat başına uygulama başına dakika ve en çok kullanılan pencere başlıkları      |

Web uygulaması cihaz verisi paylaşmaz. Takvim özetleri günde en fazla 100 etkinlik tutar. Veriler uygulama açıldığında veya ön plana döndüğünde yenilenir.

Yerler ve bildirimler çoğunlukla "işten çıktığımda" gibi cihaz tetikleyicilerini çalıştırır. Bkz. [Rutinler](/guide/routines). Bilgisayar etkinliği masaüstü bağlamının bir parçasıdır. Bkz. [Kendi bilgisayarınız](/guide/companion).

## Etkinlik ekleyen botlar

Bir bot takviminize etkinlik ekleyebilir. Varsayılan otonomide bunu sormadan yapar; her birini onaylamak istiyorsanız botu **Hareket etmeden önce sor** olarak ayarlayın. Etkinlik, en son görülen cihazın varsayılan yazılabilir takvimine gider. O cihaz 20 saniye içinde yanıt vermezse bota, cihaz bir sonraki çevrimiçi olduğunda bunun gerçekleşeceği söylenir.

## Sağlık verileri

Sağlık, iPhone ve iPad'de Apple Sağlık'ı bağlar. Android'de Health Connect'i okur, ancak Google Play'deki uygulama bunu şimdilik dışarıda bırakır ve sonraki bir sürümde geri gelir; kendiniz yaptığınız bir derleme bunu `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh` ile açar. Yalnızca özetleri paylaşır, nabız serisi veya uyku bölümleri gibi ham okumaları asla paylaşmaz. Sunucu başka her şeyi reddeder.

| Özet | Neleri tutar                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Gün     | Uyku başlangıcı, bitişi, dakikası ve evre dakikaları; adımlar; aktif enerji; antrenman sayısı; dinlenme nabzı; nabız değişkenliği; kilo |
| Antrenman | Etkinlik, başlangıç, bitiş, dakika, enerji, mesafe ve ortalama nabız                                             |

Cihazınız bu özetleri kendisi oluşturur. Uyku, bittiği sabaha sayılır. Yüklemeler uygulama her açıldığında veya geri döndüğünde son 7 günü kapsar, böylece kaçırılan bir sabah telafi edilir.

**Döngü takibi**, **Kan şekeri** ve **Kan basıncı**, Sağlık altında varsayılan olarak kapalı olan ayrı anahtarlardır. Sistem izinleri yalnızca onları açtığınızda istenir ve siz açmadıysanız sunucu onları atar.

Bir bot sağlık verilerini okuduğunda her gün, sizin önceki 30 gününüzle (en az 5 önceki günle) sade bir dille karşılaştırılır: "her zamankinden düşük", "her zamanki gibi" veya "her zamankinden yüksek". Botlar asla tıbbi tavsiye vermez.

::: warning Sağlık verileri ve şifreleme
Casama Cloud'da sağlık verileri yalnızca sahibi olduğunuz bir çalışma alanında bekleyen veri şifrelemesi açıkken saklanır. Aksi halde yükleme "Health data needs encryption at rest" ile reddedilir. Kendi sunucunuzda barındırılan sunucular bunu `HEALTH_REQUIRES_ENCRYPTION` ile belirler (`auto`, `on` veya `off`; `auto`, faturalandırma açıkken bunu zorunlu kılar). Bkz. [Gizlilik ve veriler](/guide/privacy).
:::

## Tür başına gizlilik ayarları

| Ayar                  | Ne yapar                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Saklama süresi**             | Okumaların ne kadar süre tutulacağı: **Yalnızca canlı**, 7, 30 veya 90 gün ya da varsayılanın bu olduğu yerlerde bir yıl |
| **Yalnızca özel modeller**  | Bunu yalnızca tüm modelleri bu makinede veya özel bir ağda çalışan botlar okuyabilir            |

Varsayılanlar takvim, kişiler ve sağlık için bir yıl, yerler ve bildirimler için 90 gündür. **Yalnızca canlı** ile yeni bir okuma saklanmadan bota gider.

**Yalnızca özel modeller**, yedekler dahil botun kurulumundaki her modeli sayar. Her biri, adresi yerel veya özel olan bir anahtar kullanmalıdır; örneğin `localhost`, özel bir IP aralığı veya bir `.local` ya da `.internal` adı.

## Kapatın ve unutun

- Bir türü kapatmak, onun kayıtlı okumalarını siler.
- **Diğer cihazlarınız** altındaki **Bu cihazı unut**, o cihazın paylaştığı her şeyi siler.
- Süresi dolan okumalar otomatik olarak silinir.
- Bir gizlilik dışa aktarımı cihazlarınızı, okumalarınızı ve bot izinlerinizi içerir; hesabınızı silmek de cihaz verilerini hemen kaldırır.

Her cihaz okuması, varsa, sahibi olduğunuz ve şifrelemesi açık olan en eski çalışma alanının anahtarıyla bekleyen veri olarak şifrelenir.

## Sınırlar

- Hatırlatıcılar ve fotoğraflar için uygulamada henüz bir toplayıcı yok, bu yüzden **Cihaz bağlantıları**'nda görünmezler. Hatırlatıcı eklemek isteyen bir bot bunu tamamlayamaz.
- macOS, Windows ve Linux'ta takvim henüz toplanmıyor.
- Takvim, kişiler ve sağlık için arka planda yenileme yoktur. Veriler uygulamayı açtığınızda güncellenir.
- Toplayıcıların hepsi henüz gerçek telefonlarda denenmedi.

## İlgili

- [Rutinler](/guide/routines)
- [Kendi bilgisayarınız](/guide/companion)
- [Gizlilik ve veriler](/guide/privacy)
- [Otonomi ve onaylar](/guide/autonomy)
