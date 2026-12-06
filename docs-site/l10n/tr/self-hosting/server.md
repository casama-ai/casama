# Sunucuya kurun

Casama'yı Docker ile bir Linux sunucusunda, bir ev sunucusunda ya da bir Mac'te çalıştırın. GitHub'daki self-host sürümü kurulumun ihtiyaç duyduğu her şeyi içerir: bir compose dosyası, Caddy, ağ geçidi ve arama ayarları, `install.sh` ve her imajı sabitleyen `images.env`. GitHub hesabına ya da registry girişine ihtiyacınız yok.

Bir sunucunun herhangi bir iş yapabilmesi için lisansa ihtiyacı vardır. Kişisel lisans ücretsizdir. [Lisanslar](/self-hosting/licenses) sayfasına bakın.

<ReelEmbed id="i3" />

## Gereksinimler

| Ne        | En az                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| İşletim sistemi          | Docker Engine yüklü Linux. Denemeler için Docker Desktop yüklü macOS da çalışır.                                      |
| Docker      | Docker Compose v2 (`docker compose`) ile Docker Engine. Kullanıcınızın `docker` çalıştırabilmesi gerekir.           |
| Araçlar       | `bash`, `openssl`, `curl` ve `tar`                                                                        |
| CPU ve RAM | Aynı anda birkaç bilgisayar için 4 vCPU ve 8 GB RAM. Çalışan bilgisayar başına yaklaşık 2 GB RAM hesaplayın.             |
| Disk        | 40 GB ya da daha fazla. İmajlar yaklaşık 2,5 GB olarak iner ve açıldıktan sonra yaklaşık 10 GB yer kaplar; geri kalanını ana klasörler ve snapshot'lar kullanır.                      |
| Alan adı      | Herkese açık bir sunucu için makineyi gösteren bir DNS adı (örneğin `casama.example.com`).               |
| İnternet    | İmajları indirmek ve lisansı `api.casama.ai` üzerinden yenilemek için giden HTTPS.                           |

Makinenin belleği yaklaşık 8 GB'tan azsa yükleyici uyarır, çünkü bilgisayarlar güvenilir şekilde başlamayabilir.

### Portlar

| Port            | Protokol  | Ne için kullanılır                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP ve Let's Encrypt sertifika kontrolleri                            |
| 443             | TCP       | HTTPS: API ve Supabase                                           |
| 3478            | UDP, TCP  | Canlı görünüm için TURN aktarıcısı                                              |
| 8790            | TCP       | Pages'i kendi alan adı yerine bir portta sunduğunuzda Pages      |
| 127.0.0.1:3001  | TCP       | Grafana (monitoring profili), yalnızca loopback arayüzünde          |

Herkese açık bir sunucu için güvenlik duvarınızda 80, 443 ve 3478 (UDP ve TCP) portlarını açın. `--local` ile hiçbir şeyin başka makinelerden erişilebilir olması gerekmez. `--lan` ile HTTP portunu (ve canlı görünüm için 3478'i) yalnızca yerel ağınıza açın. Bir `--local` sunucusunu alan adı ya da açık port olmadan telefonunuzdan kullanmak için [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) sayfasına bakın.

### Alan adı ve TLS

`--domain` ile Caddy ilk başladığında o ad için bir sertifika ister. Kurmadan önce şunlardan emin olun:

- alan adının A (ya da AAAA) kaydı sunucuyu gösteriyor ve
- 80 ve 443 portlarına internetten ulaşılabiliyor.

Makinenin önünde TLS'yi zaten başka bir proxy sonlandırıyorsa [Başka bir proxy'nin arkasında](/self-hosting/configuration#behind-another-proxy) bölümüne bakın.

## CLI ile kurun

[`casama` CLI](/develop/cli) aracını kurun, ardından bunlardan birini çalıştırın:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

Komut en yeni sürümü indirir, doğrular, yeni gizli anahtarlarla `.env` dosyasını ve sabitlenmiş imajlarla `images.env` dosyasını yazar, imajları çeker, yığını başlatır ve yanıt vermesini bekler. Herhangi bir kaynak kodun kopyasına ihtiyacınız yok.

### Yerel ağınızdan ulaşın (`--lan`)

Bir `--local` sunucusu yalnızca çalıştığı makinede yanıt verir. Aynı ağdaki diğer cihazlardan (bir telefon, başka bir bilgisayar) kullanmak için `--lan` ile kurun ya da mevcut bir `--local` kurulumunda `--lan` ile yeniden çalıştırın:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

Sunucu bu durumda her ağ arayüzünde dinler ve adresi `http://<LAN address>[:port]` olur; komut bittiğinde bu adresi yazdırır. Bu adresi diğer cihazlardaki uygulamaya girin. Anahtarlarınız ve verileriniz olduğu gibi kalır.

::: warning Düz HTTP
`--lan`, yerel ağınızda düz HTTP sunar: aynı ağdaki herkes giriş sayfasına ulaşabilir ve trafik şifrelenmez. Güvendiğiniz bir ağda kullanın. Diğer her durum için bir alan adı (`--domain`) ya da [uzaktan erişim](/self-hosting/remote-access) kullanın.
:::

`--lan` bir CLI seçeneğidir. `--domain` ile birlikte kullanılamaz ve zaten https adresi olan bir sunucuyu reddeder.

## install.sh ile kurun

En yeni sürüm her zaman tek bir dosyada listelenir: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Bu dosya sürümü, paketin adresini (`bundle_url`) ve SHA-256 değerini (`bundle_sha256`) belirtir.

1. Manifest'i okuyun:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. `bundle_url` adresindeki `casama-selfhost-<version>.tar.gz` adlı dosyayı indirin:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Bunun `bundle_sha256` ile aynı değeri yazdırdığını kontrol edin:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Açın, yeni klasöre girin ve yükleyiciyi çalıştırın:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

O klasörü saklayın. İçindeki `.env` sunucunuzun anahtarlarını tutar, `images.env` ise çalıştırdığınız sürümü kaydeder.

::: warning `.env` dosyasını yedekleyin
`.env`, bekleyen veri şifrelemesi için sunucu anahtarını (`CONTENT_ENCRYPTION_KEY`, AWS KMS ayarlı değilse) ve sunucunuzun kimliğini içerir. Şifrelenmiş veriler anahtar olmadan okunamaz.
:::

| Seçenek | Ne yapar |
| --- | --- |
| `--domain <name>` | Otomatik HTTPS ile `https://<name>` adresinde herkese açık bir sunucu |
| `--local` | Yalnızca bu makine, düz HTTP üzerinden |
| `--http-port <n>` | HTTP için ana makine portu (varsayılan `80`) |
| `--license-key <key>` | Başlangıç için bir lisans anahtarı. Anahtar olmadan sunucu kurulum modunda başlar |
| `--with-desktop` | Canlı görünüm için gereken masaüstü bilgisayar imajını da çeker. Daha büyüktür |
| `--monitoring` | Prometheus ve Grafana ekler |
| `--search` | Botların arama anahtarı olmadan web'de arama yapabilmesi için SearXNG ekler |
| `--backups` | Günlük şifreli sunucu dışı yedekleme ekler. [İşletim](/self-hosting/operations#off-site-backups) sayfasına bakın |
| `--behind-proxy` | TLS bir tünelde ya da başka bir proxy'de sonlanır. `--domain` gerektirir |
| `--turn-host <name>` | `--domain` değerinden farklıysa canlı görünüm için kullanılan ad ya da IP |
| `--admin-email <list>` | Virgülle ayrılmış sunucu yöneticisi e-postaları |
| `--settings <file>` | Bir dosyadaki `KEY=VALUE` satırlarını `.env` dosyasıyla birleştirir |
| `--no-start` | Başlatmadan `.env` dosyasını yazar ve imajları çeker |

`./install.sh --help` de bunları listeler. Yeniden çalıştırmak `.env` dosyasını korur, böylece verileriniz, anahtarlarınız ve sunucu kimliğiniz kalır.

### `--local` ve `--domain` karşılaştırması

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Adres             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Yok                                    | Otomatik (Caddy üzerinden Let's Encrypt)       |
| Kimler ulaşabilir    | Bu makine                            | Alan adına ulaşabilen herkes               |
| Kayıt izin listesi   | Kullanılabilir (kanca Docker'ın ağı üzerinden çalışır) | Kullanılabilir                             |
| Canlı görünüm TURN ana makinesi | `localhost`                             | Alan adı                                    |

## İmajları doğrulayın

Her imaj [cosign](https://docs.sigstore.dev) ile imzalanmıştır. `images.env` her birini digest ile sabitler, böylece yığın tam olarak sürümün listelediğini çalıştırır.

## İlk giriş ve sunucu sahibi

Yeni bir sunucuda oluşturulan ilk hesap **sunucu sahibi** olur. Sahipler Ayarlar altında yönetici konsolunu alır; orada her servisin sağlığını görebilir, çalışma alanlarını yönetebilir ve güncellemeleri kontrol edebilirler.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

Yönetici konsolu beş dakika etkinlik olmadığında, uygulama arka plana geçtiğinde ve konsoldan ayrıldığınızda kilitlenir. **Şimdi kilitle** onu hemen kilitler. Kilidi hesap parolanızla ya da e-postayla gönderilen tek kullanımlık bir kodla açın (e-postayla kod göndermek SMTP gerektirir); iki adımlı girişi olan bir hesap kimlik doğrulayıcı kodunu da girer. Uygulamanın geri kalanı giriş yapmış kalır. Yönetici değişiklikleri, en fazla 45 saniyede bir, yeni bir girişle onaylamanızı ister.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Parolanızın yanı sıra konsolun kilidini açmanın ve bir değişikliği onaylamanın üç yolu daha vardır:

- iPhone, iPad ve Android uygulamalarında ve casama.ai'dan ya da Mac App Store'dan indirilen Mac uygulamasında **Screen lock** (ekran kilidi). Bir geçiş anahtarıyla ya da parolanızla kilidi açtıktan sonra uygulama bunu kurmayı önerir (ya da **Admin → Security** bölümünü kullanın). Cihaz, güvenli çipinde yalnızca Face ID, Touch ID, parmak izi ya da cihazın şifresi veya parolasından sonra çalışan bir anahtar oluşturur; bu anahtar sunucunuzdan gelen tek kullanımlık bir sınamayı imzalar, sunucu da bunu anahtarın herkese açık yarısıyla doğrular. Özel anahtar cihazdan asla çıkmaz. Cihazlar **Admin → Security** altında listelenir ve oradan kaldırılabilir. Apple imzası olmadan kendi derlediğiniz bir Mac uygulaması böyle bir anahtarı tutamaz, bu yüzden bu seçeneği sunmaz.
- Uygulamanın geçiş anahtarlarınızı kullanabildiği yerlerde (web ve geçiş anahtarları `casama.ai` için olan sunuculardaki iPhone ve Android uygulamaları) **Geçiş anahtarıyla doğrula**: tek bir Face ID, parmak izi ya da cihaz şifresi istemi.
- **Admin → Security** altında ayarlanan 6 haneli **bir yönetici PIN'i**. Cihazda değil, sunucunuzda tuzlanmış bir hash olarak tutulur ve yalnızca zaten giriş yapmış bir cihazı onaylar. Tahmin edilmesi kolay PIN'ler (000000, 123456, 121212 ve benzerleri) reddedilir. Art arda beş yanlış PIN onu kapatır ve size e-posta gönderir; sonrasında yeni bir PIN ayarlayın. PIN'i ayarlamak, değiştirmek ya da kaldırmak veya bir telefon eklemek, zaten kurulmuş bir telefonda Face ID, bir geçiş anahtarı ya da parolanızı gerektirir; asla PIN'i değil.

Bunların her biri, kimlik doğrulayıcısı olan bir hesapta da iki adım yerine geçer. Sunucu kontrolü giriş yaptığınız oturuma kaydeder (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` ve `/v1/admin/checks/pin`) ve bu, yalnızca o oturum için yeni bir giriş gibi sayılır. Yedek yöntem parolanızdır; hesapta iki adımlı giriş varsa ardından kimlik doğrulayıcı kodu gelir.

API, bundan bağımsız olarak yönetici okumaları için son beş dakika içinde, değişiklikler için son bir dakika içinde yapılmış bir giriş ister; hesapta kimlik doğrulayıcı varsa iki adımlı kodu da ister. Token yenileme bu süreleri uzatmaz, bu yüzden etkin bir konsol bile ara sıra yeniden doğrulama ister. Aynı bir dakikalık kontrol, yönetici botunun işlemlerini onaylamak, sunucu sahibi olarak tarayarak giriş kodu oluşturmak ve bir galeri isteğini değiştirmek için de geçerlidir. API ve CLI çağıranları `admin_reauthentication_required` ya da `admin_confirmation_required` (HTTP 403) aldıklarında yeniden kimlik doğrulamalıdır. Özel kimlik doğrulama kancaları imzalı `amr` kimlik doğrulama yöntemlerini ve zaman damgalarını ve `aal` talebini korumalıdır; token yeni verilmiş olsa bile eksik kanıt reddedilir. Ayarlar'da konsolu bulmak için kullanılan, yalnızca sahibe açık genel bakış sıradan oturumla kullanılabilir olmaya devam eder; toplam sunucu sayıları kilit açılmadan da görünür kalır.

1. Casama uygulamasını açın ve sunucunuza yönlendirin (sonraki bölüme bakın).
2. E-posta ve parolayla bir hesap oluşturun.
3. Lisansınızı alın: [Lisansınızı alın](#get-your-license) bölümüne bakın.
4. Bir model anahtarı (ya da yerel bir model uç noktası) ekleyin ve ilk botunuzu oluşturun.

Yeni bir sunucu e-posta göndermez, bu yüzden parolayla başlayın: e-postayla gönderilen giriş bağlantıları [SMTP](/self-hosting/configuration#email) gerektirir. E-posta onayını açana kadar yeni hesaplar otomatik olarak onaylanır.

Bunun yerine sahipleri açıkça belirtmek için kurulum klasörünüzdeki `.env` dosyasında `INSTANCE_ADMIN_EMAILS` değerini virgülle ayrılmış bir e-posta listesine ayarlayın, ardından `casama selfhost up` komutunu çalıştırın.

## Lisansınızı alın

Lisansı olana kadar yeni bir sunucu kurulum modundadır: giriş yapabilir, durumunu kontrol edebilir ve lisans girebilirsiniz. Başka hiçbir şey henüz çalışmaz.

- **Kişisel:** sunucunuza bağlı Casama uygulamasını açın ve ücretsiz kişisel lisansınızı istediğinde Casama hesabınızla giriş yapın ya da sunucuda `casama selfhost license personal` komutunu çalıştırın.
- **İşletme ya da deneme:** size gönderilen anahtarı girin.

[Lisanslar](/self-hosting/licenses) sayfasına bakın.

## Uygulamaları ve CLI'ı bağlayın

**Uygulamada** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. Giriş ekranında **Diğer seçenekler**'e dokunun.
2. Mevcut sunucuyu gösteren **Sunucu** çipine dokunun.
3. Sunucunuzun adresini girin, örneğin `https://casama.example.com`, ve **Bağlan**'a dokunun.

Uygulama adresi hatırlar. Bir sunucuya ulaşamazsa hata ekranı **Farklı bir sunucu kullan** seçeneğini de sunar.

**CLI ile:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Adresi tek bir komut için genel `--api` seçeneğiyle de verebilir (`casama --api https://casama.example.com login --email you@example.com`) ya da `CASAMA_API_URL` ayarlayabilirsiniz.

## Üretim için sağlamlaştırma

### Bilgisayarlar için gVisor kullanın

gVisor (`runsc`), her bilgisayara kendi çekirdek sınırını verir. Onu Linux ana makinesine kurun ve Docker'a kaydedin (gVisor belgelerine bakın), ardından Docker'ın onu listelediğini kontrol edin:

```sh
docker info | grep -i runsc
```

İlk kurulum onu otomatik olarak alır. Mevcut bir kurulumda kendiniz ayarlayın:

1. Kurulum klasörünüzdeki `.env` dosyasında `SANDBOX_RUNTIME=runsc` ayarlayın.
2. `casama selfhost up` komutunu çalıştırın.

Yeni bilgisayarlar gVisor altında başlar. Çalışan bilgisayarlar uyuyup uyanana kadar çalışma zamanlarını korur.

gVisor olmadan bilgisayarlar Docker'ın varsayılan çalışma zamanını (runc) diğer denetimlerle birlikte kullanır: root olmayan bir kullanıcı, salt okunur bir kök dosya sistemi, yeteneksiz çalışma, `no-new-privileges`, bilgisayar başına ağlar, çıkış proxy'si ve kaynak sınırları.

### Bilgisayarları ikinci bir ana makinede çalıştırın

Herkese açık sunucularda güvenilmeyen kodu ve Docker soketini verilerinizi tutan makineden uzak tutun. Supervisor'ı, çıkış proxy'sini ve TURN aktarıcısını ikinci bir ana makinede çalıştırın ve API ile worker'ı özel bir ağ ya da WireGuard üzerinden ona yönlendirin. [Bilgisayarları ayrı bir ana makinede çalıştırın](/self-hosting/operations#run-computers-on-a-separate-host) bölümüne bakın.

### Güvenlik duvarı

- Gelen trafikte yalnızca 80/tcp, 443/tcp ve 3478'e (UDP ve TCP) izin verin. 8790/tcp'ye yalnızca Pages'i bir portta sunuyorsanız izin verin.
- Grafana'yı loopback arayüzünde tutun ve ona bir SSH tüneli üzerinden ulaşın.
- Supervisor'ı (8788), API'nin dahili portunu (8787) ya da Postgres'i asla internete açmayın.
- Docker'ın yayınladığı portlar bazı ana makine güvenlik duvarlarını (örneğin ufw) atlar. Başka bir makineden yalnızca yukarıdaki portların yanıt verdiğini kontrol edin.

### Diğer kontroller

- Botların sayfalarının hiçbir zaman Casama ile aynı kaynağı paylaşmaması için Pages'i kendi alan adından sunun. [Pages](/self-hosting/configuration#core-and-urls) bölümüne bakın.
- E-posta onayını açın ve [SMTP](/self-hosting/configuration#email) kurun.
- Kimlerin kayıt olabileceğini `DISABLE_SIGNUP` ya da [kayıt izin listesi](/self-hosting/configuration#sign-ups-and-allowlists) ile sınırlayın.
- [Şifreli yedeklemeler](/self-hosting/operations#back-up-your-server) kurun ve bunları makinenin dışına kopyalayın.
- Çalışma alanı içeriği için [bekleyen veri şifrelemesini](/self-hosting/configuration#encryption-keys) değerlendirin.
- `COMPUTER_HOST_MEMORY_GB` değerini makinenin kaldırabileceği bir sayıda tutun. [Sunucu kapasitesi](/self-hosting/operations#server-capacity) bölümüne bakın.

## Bu sürümde yok

Kubernetes için bir Helm chart sonraki bir sürümde planlanıyor. Bugün sunucu kurulumu Docker Compose ile yapılır.

## İlgili

- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Lisanslar](/self-hosting/licenses)
- [Güncellemeler ve geri alma](/self-hosting/updates)
- [Yapılandırma](/self-hosting/configuration)
- [İşletim](/self-hosting/operations)
- [Sorun giderme](/self-hosting/troubleshooting)
