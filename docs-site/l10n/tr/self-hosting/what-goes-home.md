# Neler eve gider

Kendi sunucunuzda barındırılan bir Casama'nın bize ne gönderdiği. Sohbetleriniz, dosyalarınız ve hafızanız sunucunuzda kalır.

## Sunucunuz

Masaüstü uygulamasınınki dahil kendi sunucunuzda barındırılan her sunucu, Casama'ya kendiliğinden tek bir şey gönderir: **günlük lisans kontrolü**. Bu kontrol lisans anahtarınızı (Casama hesabınızı ya da şirketinizi adlandırır), sunucunuzun kimliğini, Engine sürümünü ve iki sayıyı taşır: sunucuda kaç üye ve kaç bot olduğu. Asla adları, sohbetleri, dosyaları ya da hafızayı taşımaz. `api.casama.ai` adresine (`CASAMA_LICENSE_SERVER`) gider ve anahtarınızı yeniler. Sunucu çevrimiçi bir anahtar kullandığı sürece kapatılamaz. Çevrimdışı bir işletme anahtarı bu kontrolü yapmaz.

Bir lisans kontrolü çevrimdışı olduğunuz için başarısız olursa anahtarın süresi dolana kadar hiçbir şey değişmez. Casama bir lisansı iptal ederse sonraki kontrol sunucuyu süresi dolmuş duruma getirir: verileriniz okunabilir ve dışa aktarılabilir kalır, yeni bot çalışmaları durur.

Sunucudan giden diğer her şey siz açmadıkça kapalıdır:

- **Kullanım bildirimi:** varsayılan olarak kapalı. `TELEMETRY=on` ile sunucu haftada bir rastgele bir örnek kimliği, Casama sürümünü ve son 7 günde etkin olan bot ve kullanıcı sayısını gönderir.
- **Ürün analitiği ve hata raporları:** kendi anahtarlarınızı ayarlamadıkça kapalı. Onları nereye yönlendirirseniz oraya giderler.
- **`DO_NOT_TRACK=1`** isteğe bağlı her şeyi kapatır.

İşletme sunucuları için bir sağlık sinyali sonraki bir sürümde planlanıyor: sürümler, imaj özetleri, geçiş durumu ve servis sağlığı; asla sohbetler, dosyalar ya da hafıza değil. Varsayılan olarak açık olacak ve tek bir ayarla kapatılabilecek.

## Kullandığınız şeyler

Bunlar Casama ile ya da başkalarıyla yalnızca yaptıkları iş gereği konuşur:

| Özellik | Sunucunuzdan ne çıkar | Kapatma |
| --- | --- | --- |
| Galeri | Herkese açık kataloğu `gallery.casama.ai` adresinden, kullanım sayılarını `api.casama.ai` adresinden indirir. Kurulumlarınız gönderilmez | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | Sunucunun adı, adresi ve bağlantı kontrolleri | Siz açana kadar kapalı |
| Telefon bildirimleri | Mağaza uygulamaları bildirimleri yalnızca Casama'nın bildirim aktarıcısı üzerinden alabilir, bu yüzden telefonunuz için bir bildirim yolda Casama Cloud'dan geçer. Orada hiçbir şey saklanmaz: ne cihaz token'ları ne de metin | Bildirimleri kelimeler olmadan göndermek için özel bildirimleri açın |
| [Casama Cloud modelleri](#casama-cloud-models) | Değiştirdiğiniz botların istemleri ve yanıtları, geçerken | Bir yönetici açana kadar kapalı |
| [Bulut bilgisayarları ve krediler](/self-hosting/casama-link-cloud) | Bilgisayar komutları ve model çağrıları | Bir anahtar ekleyene kadar kapalı |
| [Casama Cloud'a ya da Casama Cloud'dan taşıma](#when-you-move-to-casama-cloud) | Tüm çalışma alanı, bir kez | Yalnızca bir taşıma başlattığınızda |
| Modeller | Konuşmalarınız seçtiğiniz model sağlayıcısına gider. Yerel bir model onları makinenizde tutar | Model seçiminiz |
| Uygulamalar ve web araması | Bir botun bağladığınız servislere gönderdikleri | Bağlantılarınız |

Lisans almak için Casama hesabınızla giriş yapmak, [gizlilik politikamızın](https://casama.ai/privacy) kapsadığı, Casama Cloud'a yapılan normal bir giriştir.

## Casama Cloud modelleri

Bir sunucu yöneticisi **Ayarlar → Modeller → Casama Cloud** altında açana kadar kapalı. Ardından, onu kullanan botlar ve işler için:

- **Geçenler:** bir botun modele gönderdiği mesajlar ve modelin yanıtı Casama Cloud üzerinden model sağlayıcısına gider. Casama bunları saklamaz.
- **Kaydedilenler:** sunucunun adı, model, token sayıları ve maliyet. Bunlar ödeme yapan çalışma alanının Cloud faturasında ve sunucunuzun Kullanım ekranında görünür. Bir kişi için yapılan çağrılar opak bir kimlik taşır, böylece kişi başına günlük bir sınır çalışabilir.
- **Ayrıca gönderilenler:** planın, kalan kullanımın ve koltukların günlük kontrolü ve lisans kontrolünden sunucunun üye sayısı.
- **Evde kalanlar:** botlar, sohbetler, hafıza, dosyalar ve bilgisayarlar. Canlı ses, telefon aramaları ve video gibi kendi anahtarlarınızı kullanan işler asla Casama'ya gitmez.

Bir işletme ya da deneme sunucusunun üyelerine, kendi botlarından biri Casama Cloud üzerinden ilk kez yanıt verdiğinde bir kez haber verilir. Kapatmak bunların hepsini bir anda durdurur. [Casama Cloud modelleri](/self-hosting/casama-link-cloud#use-casama-cloud-models) bölümüne bakın.

## Casama Cloud'a taşıdığınızda

Yalnızca bir taşıma başlattığınızda sunucu çalışma alanını Casama Cloud'a sunucudan sunucuya, bir kez gönderir: botlar, sohbetler ve çalışmalar, hafıza, rutinler, dosyalar, uygulamalar ve verileri, eklentiler, ayarlar ve her bilgisayarın ana klasörü. Model ve sohbet uygulaması anahtarları yalnızca **Anahtarlarımı getir** işaretliyse, yalnızca Casama Cloud'un okuyabileceği şekilde mühürlenmiş olarak gider. Casama Cloud ardından çalışma alanını diğer her çalışma alanı gibi saklar ve öyle faturalandırır. Kendi sunucunuza geri taşımak onu ters yönde gönderir. [Casama Cloud'a taşı](/self-hosting/move-to-cloud) sayfasına bakın.

## Resmi uygulamalar

Sunucunuza bağlı Casama uygulamaları yalnızca çökme raporları ve günde bir kez anonim bir "uygulama bugün kullanıldı" bildirimi gönderir. Ekran yok, olay yok, hesap kimliği yok. **Ayarlar → Gizlilik → Kullanım verilerini paylaş** seçeneğini kapatmak bunları durdurur. [Gizlilik ve güvenlik](/guide/privacy) sayfasına bakın.

## İlgili

- [Lisanslar](/self-hosting/licenses)
- [Casama Cloud'a geçin](/self-hosting/move-to-cloud)
- [Yapılandırma](/self-hosting/configuration#telemetry-and-observability)
- [Gizlilik ve güvenlik](/guide/privacy)
