# Sunucunuzu telefonunuzda kullanın (Casama Link)

Kendi Mac'inizdeki ya da PC'nizdeki bir Casama sunucusu normalde yalnızca o bilgisayarda yanıt verir. Casama Link ona telefonunuzun her yerden ulaşabileceği bir `https://` adresi verir; alan adı, yönlendirici ayarı ya da açık port gerekmez. Telefonda bir kodu tarayarak giriş yaparsınız ve bildirimler App Store ve Google Play'deki Casama uygulamalarına ulaşır.

Bu sayfa sizi bilgisayarınızdaki bir sunucudan, telefonunuzun o sunucuya giriş yapmış olmasına kadar götürür; ardından neyin nereye gittiğini, ne kadara mal olduğunu ve nasıl kapatılacağını açıklar. Casama Link, kendi barındırdığınız bir sunucuya Casama Cloud'un bilgisayarlarını ve model kredilerini de verebilir; o kısım ücretlidir ve kendi sayfası vardır: [Bulut modelleri, bilgisayarlar ve krediler](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Başlamadan önce

İhtiyacınız olanlar:

- Masaüstü uygulamasının **Bu Mac'te çalıştır** kurulumuyla başlatılmış ya da `--local` ile kurulmuş **bu bilgisayarda bir sunucu**. [Bilgisayarınıza kurun](/self-hosting/desktop) ve [Bir sunucuya kurun](/self-hosting/server) sayfalarına bakın.
- **O sunucudaki hesabınız.** Uzaktan erişim, kimse kayıt olmamışken açılmayı reddeder; çünkü kayıtları kapatır ve aksi halde ilk hesap adresi ilk bulan kişiye ait olur.
- Bir çalışma alanının sahibi ya da yöneticisi olduğunuz **ücretsiz bir Casama Cloud hesabı**. Bağlantıyı onaylarken bir tane oluşturabilirsiniz: [Kaydolma](/guide/getting-an-invite) sayfasına bakın.
- **Giden 7844 portu, TCP ve UDP.** `connector` konteyneri bu port üzerinden Cloudflare'e bağlanır. Çoğu ev ağı buna izin verir. Bazı şirket ağları ve VPN'ler izin vermez.
- **Adres dağıtan bir Casama Cloud.** CLI ve uygulama `https://api.casama.ai` kullanır. O bulut adres dağıtmıyorsa bağlama "Bu Casama Cloud adres dağıtmıyor." mesajıyla durur.

Zaten kendi `https://` alan adı olan bir sunucunun adrese ihtiyacı yoktur. Yine de [yalnızca bildirimler için bağlanabilir](#link-without-an-address).

## Kurulum

### 1. Uzaktan erişimi açın

Sunucuyu çalıştıran bilgisayarda, **masaüstü uygulamasında**:

1. **Ayarlar**'ı, ardından **Casama Link**'i açın (Bağlantılar altında). Bu satır yalnızca sunucunun sahibine görünür.
2. **Telefonunuzda kullanın**'ı seçin.
3. Tarayıcınız Casama Cloud'un **Sunucu bağla** sayfasını açar. İstenirse giriş yapın, uygulamadakiyle aynı kodu gösterdiğini kontrol edin, çalışma alanını seçin ve **Bağla**'yı seçin.
4. Uygulama sırasıyla **Bu sunucuyu bağla**, **Bir adres al**, **Sunucuyu yeniden başlat** ve **Bağla** adımlarından geçer. Yeniden başlatma yaklaşık bir dakika sürer.
5. İşlem bittiğinde uygulama telefonunuz için bir QR kodu gösterir.

**Telefonunuzda kullanın** düğmesi yalnızca uygulama kendi kurduğu sunucuya bağlıyken görünür. Başka bir yolla kurduğunuz bir sunucu için ekran aşağıdaki komutu gösterir.

**Bir terminalde**, sunucunun kurulum klasöründen:

```sh
casama selfhost remote on
```

Bir kod ve bir bağlantı yazdırır ve bağlantıyı tarayıcıda açar. Kodu orada onaylayın (15 dakika geçerlidir). Komut ardından adresi alır, yığını bu adresle yeniden başlatır, connector için üç dakikaya kadar bekler ve adresi yazdırır.

| Seçenek            | Ne yapar                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Bu sunucunun Casama Cloud'da ne olarak adlandırılacağı. Varsayılan: makinenin adı.              |
| `--invites`       | E-postayla davet ettiğiniz kişilerin hesap oluşturmasına izin verir. [Kimler kayıt olabilir](#who-can-sign-up) bölümüne bakın. |
| `--no-invites`    | Kayıtları yeniden kapatır.                                                               |
| `--relink`        | Sunucunun bir anahtarı olsa bile, örneğin iptal edildikten sonra, yeniden bağlar.         |
| `--no-browser`    | Yalnızca bağlantıyı yazdırır. SSH üzerinden kullanışlıdır.                                               |
| `--cloud <url>`   | Başka bir Casama Cloud kullanır (varsayılan `CASAMA_CLOUD_URL`, ardından `https://api.casama.ai`). |
| `-v`, `--verbose` | Sunucu yeniden başlarken yükleyicinin çıktısını gösterir.                              |

İstediğiniz zaman kontrol edin:

```sh
casama selfhost remote status
```

Adresin dışarıdan yanıt verip vermediğini ve vermiyorsa nerede takıldığını söyler: Casama Cloud'un kaydı, connector ya da adresin kendisi.

### 2. İki adımlı girişi açın

Adrese tüm internetten ulaşılabilir. Tahmin edilen bir parolanın yetmemesi için hesabınızda **Ayarlar → İki adımlı giriş** bölümünden iki adımlı girişi açın. Siz açana kadar Casama Link ekranı size hatırlatır.

### 3. Telefonunuzda giriş yapın

1. Casama'yı App Store'dan ya da Google Play'den yükleyin.
2. Kodu tarayın:
   - telefonun kamerasıyla, ardından bağlantıyı açın ya da
   - uygulamanın giriş ekranında **Bilgisayarınızdan bir kod tarayın**'ı seçin.
3. Uygulama, sunucunuzun adresine **giriş yapılsın mı** diye sorar. **Giriş yap**'ı seçin.

Kod, sunucunun adresini ve tek kullanımlık bir giriş kodunu içerir. Beş dakika boyunca bir kez çalışır ve yeni bir kod göstermek eskisini geçersiz kılar. Kodu tarayan herkes sizin adınıza giriş yapar, bu yüzden fotoğrafını paylaşmayın. Bir kod her kullanıldığında hesabınız "Yeni giriş" bildirimi alır. Hesabınızda iki adımlı giriş varsa telefon yine de ikinci adımı ister.

Kodu yeniden göstermek için:

- uygulamada: **Ayarlar → Başka bir cihazda giriş yap** ya da Casama Link ekranındaki **Giriş kodunu göster** veya
- CLI'ın giriş yapmış olduğu bir terminalde: `casama pair`.

İkisi de Casama Cloud dahil her Casama sunucusunda çalışır. Adresi elle de yazabilirsiniz: telefonun giriş ekranında **Diğer seçenekler**'i, ardından **Sunucu**'yu seçin.

### 4. Bilgisayarı uyanık tutun

Telefonlar sunucuya yalnızca bilgisayar açık, uyanık ve çevrimiçiyken ulaşır. Mac'te Casama Link ekranındaki **Prize takılıyken bu Mac'i uyanık tut** seçeneğini açın. Bu, Casama açıkken ve şarj aleti takılıyken Mac'i uyanık tutar. Diğer sistemlerde bilgisayarın kendi güç ayarlarını değiştirin.

## Nasıl çalışır

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **Bağlama.** Sunucunuz Casama Cloud'dan bir kod ister. Bir çalışma alanı sahibi ya da yöneticisi onu onaylar ve sunucu bir anahtarı (`kcc_…`) bir kez alır. Bu anahtar bir adres tutabilir ve bildirim gönderebilir. Çalışma alanının kredilerini harcayamaz.
2. **Adres.** Casama Cloud sunucunuz için bir Cloudflare tüneli ve `casama.link` üzerinde iki ad oluşturur: uygulama için `https://<12 random characters>.casama.link` ve botların kendi kaynaklarında kalan [Sayfaları](/guide/pages) için sonuna `-p` eklenmiş aynı ad.
3. **Connector.** `connector` konteyneri (Cloudflare'in sabitlenmiş `cloudflared` sürümü) tüneli açık tutar. Yalnızca dışarıya bağlanır ve bilgisayarınızdaki hiçbir şey ağa yayınlanmaz. API tünelin gizli anahtarını Casama Cloud'dan alır ve özel bir Docker birimi üzerinden connector'a iletir.
4. **Telefonunuzun trafiği** Cloudflare'in uç sunucularına, oradan da tünel üzerinden bilgisayarınıza gider. Asla Casama'nın sunucularından geçmez.
5. **Bağlantı kontrolleri.** Sunucu her saat Casama Cloud'a orada olduğunu bildirir. Cloudflare'in tüneli yeniden oluşturulduysa sunucu yeni gizli anahtarı alır. Connector beş dakika bağlantısız kalırsa sunucu tüneli yeniden ister. Casama Cloud ile bağlantının kopması çalışan bir adresi asla düşürmez: saklanan gizli anahtar connector'ı çalışır durumda tutar.
6. **Sunucunun kendi bilgisayarındaki uygulama** yerel adresi (`CASAMA_LOCAL_URL`, örneğin `http://localhost:8080`) kullanmaya devam eder. Giriş yapmış kalır ve internet olmadan da çalışır. Herkese açık adresi yalnızca diğer cihazlar kullanır.

### Kim neyi görebilir

| Parça                     | Kimler görebilir                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Sohbetleriniz, dosyalarınız ve API çağrılarınız | Sunucunuz ve iletim sırasında Cloudflare: Cloudflare proxy'si kullanan her sitede olduğu gibi TLS Cloudflare'in uç noktasında sonlanır ve bilgisayarınıza giden tünel yeniden şifrelenir. Casama'nın sunucuları bunları asla taşımaz ya da saklamaz. |
| Giriş kodları            | Yalnızca sunucunuz. Kod, bağlantının `#` işaretinden sonraki kısmındadır; tarayıcılar bu kısmı `casama.ai` adresine göndermez ve telefon kodu sunucunuzda kullanır. Casama Cloud sunucunuza giriş yapamaz. |
| Bildirimler            | **Özel bildirimler** açık değilse Casama Cloud bildirimleri metinleriyle birlikte Firebase'e ve Apple'a iletir. Metni ya da cihaz tokenlarını saklamaz. |
| Uzaktan canlı video     | Aktarıcı okuyamadığı videoyu iletir: WebRTC videoyu botun bilgisayarı ile telefonunuz arasında şifreler. |
| Sunucunuzun kaydı     | Casama Cloud, sunucunun bağlı olduğu çalışma alanını, adını ve kimliğini, adresini, bildirdiği platformu ve sürümü ve en son ne zaman kendini bildirdiğini tutar. |

Casama Cloud'un yapabildikleri: tünelleri ve `casama.link` adlarını kendi Cloudflare hesabında çalıştırır, bu yüzden bir adresi kaldırabilir ya da başka bir yere yönlendirebilir. Tünelden geçenleri okuyamaz. Yolda hiçbir üçüncü taraf olmasını istemiyorsanız sunucuya kendi alan adınızı verin ya da bunun yerine VPN gibi özel bir ağ kullanın.

## Kimler kayıt olabilir

Uzaktan erişimi açmak `DISABLE_SIGNUP=true` ayarlar, çünkü adresi öğrenen herkes giriş ekranına ulaşabilir. Zaten hesabı olan kişiler eskisi gibi giriş yapar; uygulama diğer herkese "Bu sunucu yeni hesap kabul etmiyor." der.

Daha fazla kişiyi içeri almak için Casama Link ekranında **Davet edilen kişilerin kaydolmasına izin ver** seçeneğini açın (ya da `casama selfhost remote on --invites` çalıştırın). Bu durumda yalnızca sunucunuzdaki bir çalışma alanına bekleyen daveti olan bir e-posta adresi hesap oluşturabilir. Sunucunun kayıt kancası bunu hesap oluşturulmadan önce kontrol eder ve kontrol çalışamazsa kaydı reddeder. Bu ayarı değiştirmek için sunucu yeniden başlar.

## Bildirimler

App Store ve Google Play'deki uygulamalar yalnızca Casama'nın kendi Firebase anahtarıyla gönderilen bildirimleri, iPhone'da da yalnızca Casama'nın kendi Apple anahtarıyla gönderilen arama çalmalarını kabul eder. Bu yüzden kendine ait Firebase anahtarı (`FCM_SERVICE_ACCOUNT`) olmayan bağlı bir sunucu, bildirimlerini ve arama çalmalarını Casama Cloud'a verir, Casama Cloud da bunları iletir.

**Özel bildirimler** (Casama Link ekranında, yalnızca sunucu sahibi) metni sunucunuzda tutar. Telefon bu durumda "Yeni etkinlik" gösterir, arama çalmalarında botun adı yerine "Casama" görünür ve uygulama siz açtığınızda geri kalanını sunucunuzdan yükler. Ayar yeniden başlatma gerektirmeden saniyeler içinde etkili olur.

Bir botun Kilitli Ekran'daki ilerlemesi (iPhone'da Canlı Etkinlik ya da Android'in canlı bildirimi) de aynı yolu izler, böylece uygulama kapalıyken de güncel kalır. Özel bildirimler açıkken Casama Cloud yalnızca botun çalıştığını, size ihtiyaç duyduğunu ya da bitirdiğini alır: telefon bunları botun adı ya da adımı olmadan kendi sözcükleriyle gösterir. Hiç push gönderemeyen bir sunucu, uygulama açıkken Kilitli Ekran'ı yine günceller.

Bağlantı olmadan da kendi barındırdığınız bir sunucu uygulama içi gelen kutusunu doldurur; yalnızca mağaza uygulamalarına push gönderemez.

## Bilgisayardan uzaktayken canlı görünüm

Bir botun masaüstünün canlı görünümü, bir aktarıcı üzerinden geçen videodur. Sunucunuzun kendi aktarıcısı yalnızca bilgisayarınızda dinler, bu yüzden:

| Nereden izlediğiniz                           | Ne elde edersiniz                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| Sunucuyu çalıştıran bilgisayarda       | Her zamanki gibi canlı video. İnternet gerekmez.                         |
| Başka herhangi bir yerde, Casama Cloud Plus ve üzeri plan | Casama Cloud'un aktarıcısı üzerinden canlı video; kontrolü de alabilirsiniz. |
| Başka herhangi bir yerde, Ücretsiz plan                   | Ekran, yaklaşık saniyede bir ekran görüntüsü olarak.                    |

"Başka herhangi bir yer", aynı Wi-Fi'daki bir telefonu da kapsar: o da sunucuya herkese açık adres üzerinden ulaşır. Plan, sunucunun bağlı olduğu Casama Cloud çalışma alanının planıdır. Casama Link ekranı (**Buradan uzaktayken canlı görünüm**) ve `casama selfhost remote status` hangisinin geçerli olduğunu söyler.

Aktarıcıya nasıl ulaşılır: telefonunuz ona doğrudan bağlanır. Bir botun bilgisayarının çıkış proxy'si dışında internete giden yolu yoktur; bu yüzden uzaktan erişim açıkken `turn` konteyneri fazladan bir portu (3479, asla yayınlanmaz) yalnızca o aktarıcıya iletir. Aktarıcı yalnızca sunucunuzun Casama Cloud'dan aldığı kısa ömürlü kimlik bilgilerini kabul eder. Bunlar en fazla 12 saat geçerlidir ve bir sunucu bunları günde en fazla 24 kez isteyebilir.

## Telefon sunucuya ulaşamadığında

Uygulama açıkken sunucu yanıt vermeyi bırakırsa uygulamanın üstündeki bir çubuk **Casama sunucunuza ulaşılamıyor** der; Cloudflare yanıt verdiği ama bilgisayarınız vermediği durumda (bilgisayar uykuda, kapalı ya da internetsiz) **Sunucunuz çevrimdışı** der. Uygulama her 10 saniyede bir ve siz onu yeniden ön plana getirdiğinizde tekrar kontrol eder, sunucu yanıt verince kendiliğinden yeniden yüklenir. **Yeniden dene** hemen kontrol eder.

## Plan başına sunucu

Bir Casama Cloud çalışma alanı aynı anda şu kadar sunucu bağlayabilir:

| Plan | Sunucu | Bilgisayardan uzaktayken canlı video |
| ---- | ------- | --------------------------------- |
| Ücretsiz | 1       | Hayır (ekran görüntüleri)                  |
| Plus | 1       | Evet                               |
| Pro  | 3       | Evet                               |
| Max  | 10      | Evet                               |

Adres, QR koduyla giriş ve bildirimler her planda ücretsizdir. [Kullanım, bütçeler ve planlar](/guide/usage) sayfasına bakın.

## Sınırlar

- Adres üzerinden yüklemeler her biri 100 MB ile sınırlıdır ve bir yanıtın 100 saniye içinde başlaması gerekir. Bunlar Cloudflare'in sınırlarıdır.
- Adres rastgeledir ama gizli değildir. Sunucuya herkese açık bir sunucu gibi davranın: iyi bir parola ve iki adımlı giriş.
- Casama Cloud üzerinden giden bildirimler sunucu başına saatte 2.000 cihazla sınırlıdır.
- 14 gündür kendini bildirmeyen bir sunucunun tüneli kaldırılabilir. Adres kalır ve sunucu yeniden başladıktan sonra bir dakika içinde tünel geri gelir.
- Kapattığınız bir adres ya da kaldırılan bir sunucu, adını 90 gün boyunca ayrılmış tutar.
- Kimlik avı ya da kötü amaçlı yazılım için kullanılan adresler kaldırılır. Böyle bir adresi [casama.link](https://casama.link/#report) adresinden ya da `security@casama.ai` adresine bildirin.

## Kapatın

Uygulamada: **Ayarlar → Casama Link → Kapat**. Bir terminalde:

```sh
casama selfhost remote off
```

Adres yanıt vermeyi bırakır, connector durur ve sunucu yeniden yalnızca bu bilgisayarda yanıt verir. Uzaktan erişimin değiştirdiği her ayar, kayıtlar dahil, eski haline döner. Sunucu bağlı kalır: yeniden açmak ona aynı adresi verir.

Bağlantıyı tamamen kaldırmak için sunucuyu Casama Cloud çalışma alanınızdan kaldırın: **Ayarlar → Faturalandırma**, **Sunucuya göre ücretler, Casama Link sunucuları ve anahtarlar**'ı açın, sunucuyu **Bağlı sunucular** altında bulun ve **Kaldır**'ı seçin. Bu, sunucu çevrimdışı ya da yok olsa bile plandaki yerini boşaltır.

## Adres olmadan bağlanma

Kendi alan adındaki bir sunucunun zaten bir adresi vardır, ama kendine ait bir Firebase anahtarı olmadan mağaza uygulamalarına bildirim gönderemez. Onu yalnızca bildirimler ve arama çalmaları için Casama Cloud'a bağlayın:

```sh
casama selfhost remote link
```

Onaylanacak bir kod gösterir, anahtarı kaydeder ve sunucuyu yeniden başlatır. Sunucuya kimlerin ulaşabileceğiyle ilgili hiçbir şey değişmez: adres yok, tünel yok ve kayıtlar olduğu gibi kalır. **Özel bildirimler** aynı şekilde çalışır. `remote link`, `--name`, `--cloud`, `--relink`, `--no-browser` ve `--verbose` seçeneklerini kabul eder.

## Neler ayarlanır

`casama selfhost remote on` ve masaüstü uygulaması bunları `.env` dosyasına yazar, ardından `connector` konteynerini (Compose profili `link`) başlatan yükleyiciyi yeniden çalıştırır. Bunları elle düzenlemeniz gerekmez.

| Ad                     | Ne tutar                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` ya da `off`. `on`, connector'ı ve aktarıcı yönlendiricisini başlatır.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | Casama Cloud'a bağlantı. Bağlanarak alınan bir anahtar bir adres tutar ve bildirim gönderir. Para harcayamaz. |
| `CASAMA_INSTANCE_ID`     | Bu sunucunun Casama Cloud'daki kimliği. Aynı kimlik aynı adresi geri alır.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | Herkese açık adres ve botların sayfaları için olan adres.               |
| `CASAMA_LOCAL_URL`       | Bu bilgisayardaki adres; bilgisayarın kendi uygulaması bunu kullanmaya devam eder.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Kimlerin hesap oluşturabileceği. [Kimler kayıt olabilir](#who-can-sign-up) bölümüne bakın. |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`; böylece hız sınırları gerçek çağıranı sayar. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | Önceki değerler; böylece kapatmak onları tam olarak geri getirir.            |

`casama selfhost up`, `down` ve `logs`, uzaktan erişim açıkken `link` profilini kendiliğinden ekler.

## Sorun giderme

`casama selfhost remote status` ile başlayın, ardından Sorun giderme sayfasındaki [Uzaktan erişim](/self-hosting/troubleshooting#remote-access-casama-link) bölümüne bakın. Bölüm isteğin yolunu izler: telefon, Cloudflare, connector ve Casama Cloud.

## İlgili

- [Casama Link'e genel bakış](/guide/casama-link)
- [Bulut bilgisayarları ve krediler](/self-hosting/casama-link-cloud)
- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Yapılandırma](/self-hosting/configuration#casama-link)
- [Sorun giderme](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
