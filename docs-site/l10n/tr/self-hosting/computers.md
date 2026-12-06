# Bilgisayar sağlayıcıları

Her botun kendi Linux bilgisayarı olabilir: bir kabuk, dosyalar, bir tarayıcı ve masaüstü imajıyla canlı izleyebileceğiniz bir ekran. Sandbox supervisor'ı bu bilgisayarları bir **sağlayıcı** aracılığıyla oluşturur. Varsayılan sağlayıcı onları sunucunuzda Docker konteynerleri olarak çalıştırır. Bunları E2B, Daytona, Novita, Kubernetes, Incus, Boat ya da Railway üzerinde, Casama Link aracılığıyla Casama Cloud'da ya da masaüstü yardımcı uygulamasıyla kişilerin kendi makinelerinde de çalıştırabilirsiniz.

Bu sayfa her sağlayıcının kurulumunu ve ayarlarını, bilgisayar imajlarını, çıkış proxy'sini, canlı görünüm için TURN aktarıcısını ve kaynak sınırlarını anlatır. Bilgisayarların botlar için ne yaptığını öğrenmek için [Bilgisayarlar](/guide/computers) sayfasına bakın.

## Sağlayıcılar nasıl bir araya gelir

API ve worker tek bir supervisor ile konuşur (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). Supervisor, nesne deposunu ve her bilgisayarın tokenlarını türeten gizli anahtarı tutar; bu yüzden her sağlayıcı onun içinde çalışır:

- **Docker**, supervisor'ın kendi Docker ana makinesinde çalışır. Varsayılan sağlayıcı olduğunda kurulur.
- **Barındırılan sağlayıcılar** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway), supervisor'daki ayarlarıyla açılır. Her biri içinde `computerd` bulunan Casama'nın kendi bilgisayar imajını başlatır; böylece dosyalar, komutlar, kontrol noktaları, uyku ve uyanma ve canlı görünüm her yerde aynı şekilde çalışır.
- **Casama Cloud** (`casama-cloud`) supervisor'da değil, API ve worker'da kurulur. [Casama Link bilgisayarları](#casama-link-computers) bölümüne bakın.
- **Kişilerin kendi makineleri** (`local`) masaüstü yardımcı uygulaması üzerinden bağlanır. Varsayılan olarak açıktır (`LOCAL_COMPUTERS`). [Kendi bilgisayarınız](/guide/companion) sayfasına bakın.

Her bilgisayar oluşturulduğunda sağlayıcısını kaydeder. Supervisor'daki `DEFAULT_PROVIDER`, varsayılanı (`docker`) isteyen bilgisayarların nereye gideceğine karar verir; uygulamalar da bunu yapar. API üzerinden oluşturulan bir bilgisayar, supervisor'da yapılandırılmış olduğu sürece `provider` alanında başka bir sağlayıcı belirtebilir.

::: warning Ayarlar supervisor'a girilir
Paketle gelen compose dosyası `supervisor` servisine yalnızca Docker ayarlarını iletir. Barındırılan bir sağlayıcıyı kullanmak için ayarlarını kurulum klasörünüzdeki compose dosyasında `services.supervisor.environment` altına ekleyin ([Gelişmiş ayarlar](/self-hosting/configuration#advanced-settings) bölümüne bakın), ardından `casama selfhost up` komutunu çalıştırın.
:::

Her yeni bilgisayarı barındırılan bir sağlayıcıya göndermek için o sağlayıcının ayarlarını ve `DEFAULT_PROVIDER` değerini ayarlayın, örneğin:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Varsayılan barındırılan bir sağlayıcı olduğunda supervisor Docker'ı hiç kurmaz, bu yüzden Docker soketine ihtiyaç duymaz. `DEFAULT_PROVIDER` yapılandırılmamış bir sağlayıcıyı gösteriyorsa supervisor başlamayı reddeder.

## Docker

Varsayılan sağlayıcı. Her bilgisayar, `/home/casama` için kendi birimi ve kendi dahili Docker ağı olan `casama-c-<id>` adlı bir konteynerdir. Supervisor, `computerd`'ye ulaşmak için bu ağa katılır; çıkış proxy'si bilgisayara internet erişimi vermek için ona katılır; TURN aktarıcısı da canlı görünüm için masaüstü bilgisayarlarının ağlarına katılır.

Her konteyner şunlarla çalışır:

- kullanıcı `1000:1000`, salt okunur bir kök dosya sistemi ve 1 GB'lık bellek içi dosya sistemi olarak `/tmp`;
- tüm Linux yetenekleri kaldırılmış ve `no-new-privileges`;
- CPU, bellek (swap aynı miktarla sınırlı) ve 512 işlemlik bir sınır;
- bilgisayara özel kimlik bilgileriyle çıkış proxy'sini gösteren `HTTP_PROXY` ve `HTTPS_PROXY`.

### Linux'ta gVisor

gVisor (`runsc`) ile her bilgisayar, kendisiyle ana makine arasında kullanıcı alanında çalışan bir çekirdek alır. Yükleyici, `docker info` çıktısında `runsc` listeleniyorsa ilk çalıştırmada `SANDBOX_RUNTIME=runsc` ayarını yapar. Sonradan eklemek için gVisor'ı kurun, Docker'a kaydedin, `.env` dosyasında `SANDBOX_RUNTIME=runsc` ayarlayın ve `casama selfhost up` komutunu çalıştırın. Bilgisayarlar bir sonraki başlatılışlarında bunu kullanmaya başlar.

### Docker ayarları

| Ad                      | Compose varsayılanı                         | Ne yapar                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Yükleyici ayarlar                    | Bilgisayarlar için Docker çalışma zamanı (gVisor için `runsc`). Boşsa: Docker'ın varsayılanı.  |
| `COMPUTER_IMAGE_HEADLESS` | `images.env` içindeki `CASAMA_IMAGE_COMPUTER_HEADLESS` | Masaüstüsüz bilgisayarlar için imaj.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `images.env` içindeki `CASAMA_IMAGE_COMPUTER_DESKTOP`  | Masaüstü bilgisayarlar için imaj.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Her yeni bilgisayar için bellek.                                                |
| `COMPUTER_CPUS`           | `1` (Compose tarafından iletilmez)             | Her yeni bilgisayar için CPU sayısı.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | Makinede boş CPU varken bir bilgisayarın kullanabileceği CPU sayısı; makine meşgulken her bilgisayarın payı yine boyutuna göre belirlenir. 2 ile tarayıcı gVisor altında yaklaşık üç kat daha hızlı başlar. |
| `WARM_POOL_SIZE`          | `0`                                     | Başlatılıp bekletilen masaüstüsüz bilgisayarlar. [Ölçekleme](/self-hosting/operations#scaling) bölümüne bakın. |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | Supervisor'ın kullandığı Docker soketi.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Çıkış proxy'sinin konteyner adı.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | Çıkış proxy'sinin kontrol API'si.                                              |
| `EGRESS_CONTROL_TOKEN`    | Otomatik oluşturulur                               | Kontrol API'si için token.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | TURN aktarıcısının konteyner adı.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | Bilgisayar ağlarına katılabilmesi için supervisor'ın kendi konteyner adı.       |
| `COMPUTER_TOKEN_SECRET`   | Otomatik oluşturulur                               | Her bilgisayarın tokenlarını türetir. Çalışan bir sunucuda değiştirmeyin.         |

Compose, çıkış proxy'si, TURN aktarıcısı ve supervisor konteynerlerini `CASAMA_CONTAINER_PREFIX` (varsayılan `casama-selfhost`) önekiyle adlandırır; bot bilgisayarlarının konteynerleri, ağları ve birimleri de bu öneki kullanır (supervisor'da `NAME_PREFIX`). Tek bir Docker ana makinesinde iki Casama yığını çalıştırmak için ikincisine kendi `.env` dosyasında ayrı bir önek ve ayrı portlar verin.

## E2B

Bilgisayarları, Casama'nın imajlarından oluşturulan şablonlardan E2B sandbox'ları olarak çalıştırır.

1. Başlatma komutu `computerd` olacak şekilde masaüstüsüz imajdan (canlı görünüm için masaüstü imajından da) E2B şablonları oluşturun. Onlara `casama-computer-headless` ve `casama-computer-desktop` adlarını verin ya da aşağıdaki adları ayarlayın.
2. Ayarları supervisor'a ekleyin ve `casama selfhost up` komutunu çalıştırın.

| Ad                    | Varsayılan                     | Ne yapar                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (boş)                     | Sağlayıcıyı açar.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | E2B API adresi.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Masaüstüsüz bilgisayarlar için şablon. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Masaüstü bilgisayarlar için şablon.  |

## Daytona

Bilgisayarları, Casama'nın imajlarından oluşturulan Daytona snapshot'larından çalıştırır.

| Ad                         | Varsayılan                         | Ne yapar                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (boş)                         | Sağlayıcıyı açar.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Daytona API adresi.             |
| `DAYTONA_ORGANIZATION_ID`    | (boş)                         | Daytona organizasyonunuz.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Masaüstüsüz bilgisayarlar için snapshot. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Masaüstü bilgisayarlar için snapshot.  |

## Novita

Novita Agent Sandbox, E2B ile uyumludur: şablonları E2B'deki gibi imajlardan oluşturun.

| Ad                       | Varsayılan                            | Ne yapar                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (boş)                            | Sağlayıcıyı açar.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Novita API adresi.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Masaüstüsüz bilgisayarlar için şablon. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Masaüstü bilgisayarlar için şablon.  |

## İmaj tabanlı sağlayıcılar

Kubernetes, Incus, Boat ve Railway bilgisayar imajlarını doğrudan bir registry'den çalıştırır. İki ayarı ortak kullanırlar:

| Ad                    | Varsayılan                                          | Ne yapar                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Masaüstüsüz bilgisayarlar için imaj.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Masaüstü bilgisayarlar için imaj.    |

Kendi imajlarınızı oluşturursanız, bu sağlayıcıların çekebileceği bir registry'ye gönderin ve ikisini de ayarlayın.

### Kubernetes

Bilgisayar başına bir pod; Kubernetes API'si üzerinden bir namespace içinde oluşturulur. Küme içinde supervisor kendi service account'unu kullanır ve pod'lara IP ile ulaşır; küme dışında API sunucusunun pod proxy'sini kullanır.

| Ad                     | Varsayılan                         | Ne yapar                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (boş)                         | Sağlayıcıyı açar: bilgisayar pod'ları için namespace.             |
| `K8S_API_URL`            | Küme içi API sunucusu       | Supervisor küme dışında çalışıyorsa API sunucusunun adresi.   |
| `K8S_TOKEN`              | Pod'un service account token'ı | API sunucusu için bearer token.                                    |
| `K8S_CA_FILE`            | Pod'un service account CA'sı    | API sunucusu için CA sertifikası dosyası.                             |
| `K8S_IMAGE_PULL_SECRET`  | (boş)                         | Bilgisayar pod'ları için imaj çekme secret'ı.                                |
| `K8S_RUNTIME_CLASS`      | (boş)                         | Bilgisayar pod'ları için çalışma zamanı sınıfı, örneğin gVisor ya da Kata.        |

Supervisor'ın o namespace içinde pod'lar üzerinde `create`, `get`, `list` ve `delete` izinlerine ve `pods/proxy` erişimine ihtiyacı vardır.

### Incus

Bilgisayar başına bir konteyner; bir OCI registry'sinden çekilir ve konteynerin IPv4 adresi üzerinden ulaşılır.

| Ad                      | Varsayılan             | Ne yapar                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (boş)             | Sağlayıcıyı açar: Incus API adresi, örneğin `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (boş)             | Bearer token. Ya da bir istemci sertifikası kullanın:                          |
| `INCUS_CLIENT_CERT_FILE`  | (boş)             | İstemci sertifikası dosyası.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (boş)             | İstemci anahtarı dosyası.                                                    |
| `INCUS_CA_FILE`           | (boş)             | Incus sunucusu için CA sertifikası.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | İmajların geldiği registry. İmaj adlarındaki `ghcr.io/` kısmı çıkarılır. |
| `INCUS_PROJECT`           | (boş)             | Incus projesi.                                                       |

### Boat

Bilgisayar başına bir sanal makine. Boat OCI imajlarını çalıştırmaz, bu yüzden sanal makine bilgisayar imajını Docker ile çalıştırır.

| Ad                        | Varsayılan                         | Ne yapar                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (boş)                         | Supervisor için sağlayıcıyı açar.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Boat API adresi.                                                             |
| `BOAT_SANDBOX_TYPE`         | (boş)                         | Boat sandbox türü.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (boş)                         | Sunucu tarafındaki Boat OAuth uygulamasının istemci kimliği (tek tıkla "Boat ile giriş yap" özelliğini açar). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (boş)                         | Sunucu tarafındaki Boat OAuth uygulamasının istemci secret'ı (API/worker sunucusunda tutulur).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Boat OAuth uygulamanızda kayıtlı, isteğe bağlı yönlendirme URI'si geçersiz kılma değeri.             |

Ayarlar → Bilgisayarlar → Sandbox sağlayıcısı altında **Boat ile giriş yap** seçeneğini açmak için Boat'ta bir OAuth uygulaması oluşturun (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` ile ya da Boat panelinde **OAuth apps** altında) ve API ile worker sunucularında `BOAT_OAUTH_CLIENT_ID` ile `BOAT_OAUTH_CLIENT_SECRET` değerlerini ayarlayın. Casama yalnızca ihtiyaç duyduğu en az kapsamları ister (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) ve erişim tokenlarını otomatik olarak yeniler.

### Railway

Bilgisayar başına bir Railway servisi; tek bir proje ve ortam içinde, port başına bir Railway alan adıyla.

| Ad                             | Varsayılan                         | Ne yapar                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (boş)                         | Railway API tokenı. Sonraki ikisiyle birlikte supervisor için sağlayıcıyı açar.  |
| `RAILWAY_PROJECT_ID`             | (boş)                         | Bilgisayar servisleri için proje.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (boş)                         | Bilgisayar servisleri için ortam.                                               |
| `RAILWAY_TOKEN_KIND`             | (hesap)                       | `RAILWAY_TOKEN` bir proje tokenı olduğunda `project`.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (boş)                         | Sunucu tarafındaki Railway OAuth uygulamasının istemci kimliği ("Railway ile giriş yap" özelliğini açar).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (boş)                         | Sunucu tarafındaki Railway OAuth uygulamasının istemci secret'ı (API/worker sunucusunda tutulur).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Railway OAuth uygulamanızda kayıtlı, isteğe bağlı yönlendirme URI'si geçersiz kılma değeri.             |

Tek tıkla **Railway ile giriş yap** için Railway çalışma alanı ayarları → **Developer → New OAuth App** altında `https://<your-api>/oauth/railway/callback` yönlendirme URI'siyle bir Web OAuth uygulaması oluşturun ve `RAILWAY_OAUTH_CLIENT_ID` ile `RAILWAY_OAUTH_CLIENT_SECRET` değerlerini ayarlayın. Casama seçilen projeyi ve onun `production` ortamını otomatik olarak bulur.

### DigitalOcean

| Ad                                | Varsayılan                             | Ne yapar                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (boş)                             | Sunucu tarafındaki DigitalOcean OAuth uygulamasının istemci kimliği ("DigitalOcean ile giriş yap" özelliğini açar). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (boş)                             | Sunucu tarafındaki DigitalOcean OAuth uygulamasının istemci secret'ı (API/worker sunucusunda tutulur). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | DigitalOcean OAuth uygulamanızda kayıtlı, isteğe bağlı yönlendirme URI'si geçersiz kılma değeri.         |

### Barındırılan sağlayıcılarda neler değişir

- **İnternet erişimi.** Barındırılan bilgisayarlar sağlayıcının kendi ağını kullanır, bu yüzden çıkış proxy'sinin özel aralık engellemesi geçerli olmaz.
- **Canlı görünüm** için TURN aktarıcısının internetten erişilebilir olması gerekir. Supervisor, barındırılan bilgisayarlara `TURN_PUBLIC_HOST` ve `TURN_PORT` değerlerini verir.
- **Kaynak sınırları.** `COMPUTER_MEMORY_MB` ve `COMPUTER_CPUS` yalnızca Docker için geçerlidir. Barındırılan sağlayıcılar CPU ve belleği yalnızca kendi boyutu olan bir bilgisayar için ayarlar; aksi halde sağlayıcının varsayılanları geçerli olur.
- **Hazır havuz** yalnızca Docker'da vardır.
- Uykuya geçerken alınan arşivler yine supervisor'ın nesne deposuna gider.

## Casama Link bilgisayarları

API ve worker'da `CASAMA_CLOUD_URL` ve `CASAMA_CLOUD_KEY` ayarlıyken, `casama-cloud` sağlayıcısıyla oluşturulan bilgisayarlar Casama Cloud'da çalışır ve süreleri anahtarı oluşturan Casama Cloud çalışma alanına faturalandırılır. Anahtarın `computers` kapsamına sahip olması gerekir; uzaktan erişim için bağlanarak oluşturulan bir anahtarda bu kapsam yoktur. Bu bilgisayarlar için canlı görünüm ve terminaller kullanılamaz. [Bulut bilgisayarları ve krediler](/self-hosting/casama-link-cloud) ve [Yapılandırma](/self-hosting/configuration#casama-link) sayfalarına bakın.

## İmajlar

Casama'nın, ikisi de `infra/images/computer/` klasöründen oluşturulan iki bilgisayar imajı vardır:

| İmaj                       | İçerik                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, kabuk araçları, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf ve Tesseract |
| `computer-desktop`          | Masaüstüsüz imaja ek olarak bir X sunucusu, bir pencere yöneticisi, erişilebilirlik araçları, bir metin düzenleyici ve canlı görünüm için Neko WebRTC yayıncısı |

Sürüm, iki imajı da `images.env` içinde sabitler ve imajlar herkese açık kaynaktan oluşturulur. Masaüstü imajını yükleyicinin `--with-desktop` seçeneğiyle alın.

Herkese açık depodan kendi imajınızı oluşturmak için:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

İkisi de x86-64 ve ARM64 üzerinde derlenir. `computerd` 7070 portunu dinler; masaüstüsüz imaj onu `CMD ["computerd"]` ile, masaüstü imajı ise `desktop-start` ile başlatır. Bunları kullanmak için `COMPUTER_IMAGE_HEADLESS` ve `COMPUTER_IMAGE_DESKTOP` değerlerini ayarlayın.

Bir güncelleme yeni imajlar getirir. Bir bilgisayar, bir sonraki uyuyup uyanışında yeni imajı kullanmaya başlar. Barındırılan sağlayıcılar için şablonlarınızı, snapshot'larınızı ya da registry imajlarınızı da yeniden oluşturun.

## Çıkış proxy'si

`egress` servisi, Docker bilgisayarlarından internete giden tek yoldur. Bir HTTP ileri proxy'sidir (düz istekler ve `CONNECT`):

- Her bilgisayar kendi kimlik bilgileriyle kimlik doğrular, böylece proxy her bağlantıyı hangi bilgisayarın yaptığını bilir.
- Ana makine adlarını kendisi çözümler ve adreslerden herhangi biri özel, loopback, link-local (bulut meta verisi), CGNAT, multicast ya da ayrılmış bir adresse (IPv4 eşlemeli IPv6 dahil) reddeder. Ardından kontrol ettiği adrese bağlanır; bu da DNS rebinding saldırısını engeller.
- SSH gibi HTTP dışı trafiğin dışarı çıkış yolu yoktur.
- `egress` servisindeki `EGRESS_BLOCKED_CIDRS`, engellenecek ek aralıklar ekler.
- `EGRESS_ABUSE=on` ayrıca giden e-posta portlarını ve kripto madenciliği trafiğini reddeder ve bunları bildirir. Kendi barındırdığınız sunucularda varsayılan olarak kapalıdır.

Bilgisayarlar proxy üzerinden yerel ağınıza ulaşamaz. `OUTBOUND_ALLOW_CIDRS`, bilgisayarların değil API ve worker'ın yerel ağ servislerine ulaşmasını sağlar.

## Canlı görünüm için TURN

Canlı görünüm, bir masaüstü bilgisayarın ekranını `turn` servisi (coturn) üzerinden WebRTC ile yayınlar. İzleyiciler her zaman aktarıcıyı kullanır; medya izleyici ↔ aktarıcı ↔ bilgisayar şeklinde akar, böylece bilgisayara dışarıdan asla ulaşılamaz. Aktarıcı kendi adresi dışındaki her eş adresini reddeder, bu yüzden başka ana makinelere ulaşmak için kullanılamaz.

1. Masaüstü imajını alın (`./install.sh --with-desktop`).
2. Sunucuda 3478 portunu UDP ve TCP için açın. Compose ikisini de yayınlar.
3. `TURN_PUBLIC_HOST` değerinin, izleyicilerin sunucuya çözümleyebileceği bir ad olduğundan emin olun. Yükleyici bunu alan adınıza ya da `--local` için `localhost` değerine ayarlar.

Yayıncı ilk izleyiciyle başlar ve son izleyici ayrıldıktan 60 saniye sonra durur (supervisor'da `STREAM_IDLE_STOP_MS`). Kimlik bilgileri kısa ömürlüdür ve `TURN_SECRET` değerinden türetilir. Paketle gelen aktarıcı TLS sunmaz (5349'da `turns:`), bu yüzden UDP'yi ve 3478 portunu engelleyen ağlardaki izleyiciler bağlanamaz.

Casama Link uzaktan erişimi açıkken, sunucunun kendi bilgisayarında olmayan izleyiciler bu aktarıcıya ulaşamaz. Bunun yerine Casama Cloud'un aktarıcısı için kimlik bilgileri alırlar ve `turn` konteyneri ona fazladan bir portu (3479, yayınlanmaz) iletir; böylece botların bilgisayarları başka bir çıkış yolu olmadan ona ulaşabilir. [Bilgisayardan uzaktayken canlı görünüm](/self-hosting/remote-access#live-view-away-from-the-computer) bölümüne bakın.

## Kaynak sınırları

| Sınır              | Docker varsayılanı                    | Ayarlandığı yer                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Bellek             | 2048 MB (swap da aynı sınırda)     | `COMPUTER_MEMORY_MB`                         |
| CPU'lar               | 1                                 | `COMPUTER_CPUS` (Compose'a ekleyin)          |
| Boştayken CPU'lar    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| İşlemler          | 512                               | Sabit                                        |
| `/tmp`             | Bellekte 1 GB                    | Sabit                                        |
| Paylaşılan bellek      | 512 MB                            | Sabit                                        |
| Uykudan önce boşta kalma  | 5 dakika                         | Sabit                                        |

Ana klasörler, bilgisayar başına bir Docker biriminde durur ve kendilerine ait bir boyut sınırı yoktur; ana makinedeki disk kullanımını takip edin. Ekip bilgisayarlarının tek bir ekranı vardır, bu yüzden aynı anda kaç botun masaüstü araçlarını kullanabileceğini bir çalışma alanı yöneticisi ekip bilgisayarının menüsünden ayarlar (**Aynı anda masaüstü kullanıcıları**).

## İlgili

- [Bilgisayarlar](/guide/computers)
- [Bulut bilgisayarları ve krediler](/self-hosting/casama-link-cloud)
- [Yardımcı uygulama](/guide/companion)
- [Yapılandırma](/self-hosting/configuration)
- [İşletim](/self-hosting/operations)
- [Sorun giderme](/self-hosting/troubleshooting)
