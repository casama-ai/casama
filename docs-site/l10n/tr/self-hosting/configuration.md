# Yapılandırma

Compose kurulumunun tüm ayarları tek bir dosyada durur: `.env`. Yükleyici onu ilk çalıştırmada oluşturulan gizli anahtarlar ve birkaç varsayılanla yazar. Bu sayfa oraya koyabileceğiniz her ayarı, konulara göre gruplanmış şekilde, varsayılanı ve ne yaptığıyla birlikte listeler.

Yanındaki `images.env`, çalıştırdığınız sürümün imajlarını sabitler; yükleyici ve güncellemeler onu yazar. Compose'un sizin için ayarladığı ayarlar için [Veritabanı ve kimlik doğrulama](#database-and-auth) bölümüne bakın.

## Bir ayarı değiştirin

1. `.env` dosyasını düzenleyin. Her satıra bir `NAME=value` yazın. Boş bir değer ayarlanmamış sayılır.
2. Uygulayın:

   ```sh
   casama selfhost up
   ```

   Ya da CLI olmadan:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose, ayarları değişen her servisi yeniden oluşturur. Tüm Casama servisleri ayarlarını yalnızca başlarken okur, bu yüzden her değişiklik bu adımı gerektirir. `docker compose restart` yeterli değildir: konteynerleri eski ayarlarıyla yeniden başlatır.

::: tip İsteğe bağlı profiller
`casama selfhost up`, uzaktan erişim açıkken eklediği `link` dışında hiçbir Compose profili belirtmez. İzleme, arama, sayfa PDF'leri ya da yedeklemeler için bir ayarı değiştirdiyseniz profili ekleyin: `docker compose ... --profile monitoring up -d`. Docker Compose, `COMPOSE_PROFILES` değerini env dosyasından da okur; bu yüzden `.env` içindeki `COMPOSE_PROFILES=monitoring,web` onları her komutta açık tutar. `--backups` ile kurduysanız `./install.sh` komutunu yeniden çalıştırmak `backup` profilini kendiliğinden ekler.
:::

Bazı ayarlar sunucu tarafından okunur ama paketle gelen compose dosyası tarafından iletilmez. Bunlar, nasıl ekleneceğiyle birlikte [Gelişmiş ayarlar](#advanced-settings) altında listelenir.

## Temel ayarlar ve URL'ler

| Ad                     | Varsayılan                         | Ne yapar                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Yükleyici ayarlar            | Caddy'nin neyi sunduğu: bir alan adı (`casama.example.com`, otomatik HTTPS) ya da `:80` (düz HTTP; `--local` için ya da başka bir proxy'nin arkasında).      |
| `CASAMA_PUBLIC_URL`      | Yükleyici ayarlar            | Herkese açık adres, örneğin `https://casama.example.com`. API, uygulama ve Supabase adresi olarak ve Auth yönlendirmeleri için kullanılır.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | Web uygulaması kendi ana makinesinde sunuluyorsa onun adresi (örneğin `https://app.example.com`). `CASAMA_OPEN_URL` ayarlı değilse e-postalardaki ve davetlerdeki bağlantılar oraya gider. |
| `CASAMA_OPEN_URL`        | (boş)                         | Bağlantıları yüklü uygulamada, o yoksa web uygulamasında açan bir sayfa (Casama Cloud `https://casama.ai/open` kullanır). Boşsa: bağlantılar web uygulamasına gider. |
| `HTTP_PORT`              | `80`                            | Caddy'nin HTTP için dinlediği ana makine portu.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Caddy'nin HTTPS için dinlediği ana makine portu.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Caddy'nin Pages'i nerede sunduğu: kendine ait bir alan adı (`pages.example.com`, otomatik HTTPS) ya da bir port.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | Pages'in herkese açık adresi; botların sayfalarına giden bağlantılarda kullanılır. `CASAMA_PAGES_SITE` ile eşleşecek şekilde ayarlayın.                                        |
| `PAGES_PORT`             | `8790`                          | Caddy'nin Pages için yayınladığı ana makine portu.                                                                                                  |
| `CORS_ORIGINS`           | (boş)                         | API'yi tarayıcıdan çağırmasına izin verilen, virgülle ayrılmış ek web kaynakları. Herkese açık adrese her zaman izin verilir.                       |
| `CHROME_EXTENSION_IDS`   | Casama for Chrome'un kimliği         | API'yi Chrome ya da Edge'den çağırmasına izin verilen eklenti kimlikleri, virgülle ayrılmış. Varsayılan, Casama for Chrome'a izin verir. Kendi derlemenize izin vermek için bir kimlik ekleyin. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Casama for Firefox'un API'yi çağırmasına izin verir. Firefox her kuruluma kendi adresini verdiği için kimlikle listelenemez; `false` onu dışarıda tutar. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | API ve webhook'larda dakika başına istek sayısı; giriş yapmış kullanıcı başına, yoksa IP adresi başına. Casama Link uç noktaları bunun on katını alır. |
| `UPDATE_CHECK_URL`       | (boş: güncelleme denetimi yok)       | Yönetici konsolunun yeni sürümleri nerede denetlediği; GitHub'ın latest-release API'si biçiminde.                                         |
| `CASAMA_IMAGE_SERVER` ve diğer `CASAMA_IMAGE_*` | Sürümden, `images.env` içinde | Her servisin çalıştırdığı tam imaj, digest ile sabitlenmiş. Güncellemeler bunları yeniden yazar. |
| `CASAMA_ENGINE_VERSION`  | Sürümden, `images.env` içinde | Çalıştırdığınız motor sürümü.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Durmakta olan bir API'nin, kapanmadan önce yanıtladığı isteklerin bitmesini ne kadar beklediği.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Bir dağıtım yeni API'yi önce başlatıp devrettiğinde (SIGUSR2), eskisinin sesli aramaları ve telefon aramalarını ne kadar süre taşımaya devam ettiği.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Durmakta olan bir worker'ın her botun üzerinde olduğu adımın bitmesini ne kadar beklediği; çalışmalar sonraki worker'da devam eder.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Caddy'nin HTTP, HTTPS ve Pages portlarının dinlediği adres. `--behind-proxy` ve `--local` bunu `127.0.0.1` yapar; `--lan` ise `0.0.0.0` yapar.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (boş: `X-Forwarded-For`)    | Giriş yapılmamış isteklerdeki hız sınırları için uç noktanızın çağıranın adresiyle ayarladığı bir başlık. Cloudflare arkasında `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (boş: Auth'un varsayılanı)         | Aynısı, Supabase Auth'un çağıran başına giriş sınırları için. Cloudflare arkasında `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Sabit konteyner adlarının ve bot bilgisayarlarının konteynerlerinin, ağlarının ve birimlerinin öneki. Tek makinede iki yığın çalıştırmak için değiştirin. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | Giriş QR kodunun açtığı ve kodu uygulamaya ileten sayfa. Kod `#` işaretinden sonra gelir, bu yüzden sayfa onu hiç almaz.           |

**Kendi alan adında Pages.** Botların web sayfaları ayrı bir kaynaktan sunulur, böylece bir sayfanın betikleri hiçbir zaman Casama ile aynı kaynağı paylaşmaz. Herkese açık bir sunucuda onlara kendi adlarını verin:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Adın DNS kaydını sunucuya yönlendirin; Caddy sertifikasını otomatik olarak alır.

**Kurulumdan sonra adresi değiştirin.** Yükleyiciyi yeniden çalıştırmak adresi değiştirmez. Bunları birlikte düzenleyin, ardından `casama selfhost up` komutunu çalıştırın:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Başka bir proxy'nin arkasında

Bir yük dengeleyici ya da başka bir ters proxy TLS'yi sonlandırıyorsa:

1. Caddy'nin düz HTTP sunması için `CASAMA_SITE=:80` ayarlayın. `./install.sh --behind-proxy --domain <name>` bunu yapar.
2. `CASAMA_PUBLIC_URL` değerini herkese açık `https://` adresinde tutun.
3. Proxy'nizi, WebSocket yükseltmeleri dahil, Caddy'nin HTTP portuna (`HTTP_PORT`) yönlendirin.
4. `HTTP_BIND=127.0.0.1` ayarlayın (yükleyici bunu `--behind-proxy` ile yapar). Docker'ın yayınladığı portlar ana makinenin güvenlik duvarını atlar, bu yüzden `0.0.0.0` sunucunun IP'sine ulaşabilen herkese düz HTTP sunar.
5. Canlı görünüm için 3478 portunu (UDP ve TCP) doğrudan erişilebilir tutun ve `TURN_PUBLIC_HOST` (`--turn-host`) değerini, HTTP proxy'si üzerinden değil yalnızca DNS ile sunucuyu gösteren bir ada ayarlayın. Medya coturn içinde kalır, bu yüzden 49160–49260 aktarıcı aralığının açık olması gerekmez.
6. Proxy aynı makinedeki bir tünelse (örneğin Cloudflare Tunnel), her istek Caddy'ye tünelin kendi adresinden ulaşır. `TRUSTED_CLIENT_IP_HEADER` değerini gerçek adresi taşıyan başlığa ayarlayın (Cloudflare için `cf-connecting-ip`); aksi halde giriş yapmamış tüm çağıranlar tek bir hız sınırını paylaşır.

## Lisans

| Ad | Varsayılan | Ne yapar |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | Self-host compose dosyasında `on` | Lisans denetimlerini açar. |
| `CASAMA_INSTANCE_ID` | Otomatik oluşturulur | Bu sunucu için rastgele bir kimlik. Yükleyici onu bir kez yazar; koruyun. Lisansınız ona bağlıdır. |
| `CASAMA_LICENSE_KEY` | (boş) | Bir lisans anahtarı. Masaüstü uygulaması kişisel anahtarınızı buraya yazar. Daha sonra uygulamada ya da `casama selfhost license` ile ayarlanan bir anahtar veritabanında saklanır ve daha yeniyse geçerli olur. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Sunucunun lisansını yenilediği yer. |

[Lisanslar](/self-hosting/licenses) sayfasına bakın.

## Otomatik oluşturulan gizli anahtarlar

Yükleyici bunları ilk çalıştırmada oluşturur. Tablo güvenli olduğunu söylemedikçe çalışan bir sunucuda bunları düzenlemeyin: bazıları veritabanına ya da birbirlerine işlenmiştir.

| Ad                     | Nedir                                                                     | Değiştirmek güvenli mi?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Postgres ve Supabase servis rollerinin parolası                           | Hayır. Postgres ilk başlatıldığı parolayı korur.              |
| `WORKER_DB_PASSWORD`     | Worker'ın en az yetkili veritabanı rolü olan `casama_worker` için parola       | Evet. `migrate` servisi her başlangıçta onu yeniden ayarlar.                |
| `AUTH_HOOK_SECRET`       | Kayıt kancası için paylaşılan gizli anahtar (`v1,whsec_…`), Auth ve API'de         | Evet; iki yerde de değiştirir, Auth'u ve API'yi yeniden başlatırsanız.      |
| `JWT_SECRET`             | Supabase tokenlarını imzalar                                                          | Hayır. `ANON_KEY` ve `SERVICE_ROLE_KEY` onunla imzalanır.               |
| `ANON_KEY`               | Supabase anon anahtarı (bir JWT)                                                      | Hayır                                                                     |
| `SERVICE_ROLE_KEY`       | Supabase service role anahtarı (bir JWT)                                              | Hayır                                                                     |
| `SECRET_KEY_BASE`        | Supabase Realtime'ın gizli anahtarı                                                     | Hayır                                                                     |
| `REALTIME_ENC_KEY`       | Supabase Realtime'ın şifreleme anahtarı                                             | Hayır                                                                     |
| `SAML_PRIVATE_KEY`       | Supabase Auth'un SAML imzalama anahtarı (RSA, PKCS#1, base64 DER)                     | Hayır                                                                     |
| `SUPERVISOR_TOKEN`       | API ve worker'ın supervisor için tokenı (16+ karakter)                 | Evet, tam bir `casama selfhost up` ile                                   |
| `COMPUTER_TOKEN_SECRET`  | Her bilgisayarın kendi tokenlarını türetir                                             | Hayır. Mevcut bilgisayarlar yanıt vermeyi bırakır.                            |
| `EGRESS_CONTROL_TOKEN`   | Supervisor'ın çıkış proxy'sinin kontrol API'si için tokenı                      | Evet, tam bir `casama selfhost up` ile                                   |
| `INTERNAL_TOKEN`         | API'nin dahili uç noktaları için paylaşılan gizli anahtar (32+ karakter)                | Evet, tam bir `casama selfhost up` ile                                   |
| `TURN_SECRET`            | Kısa ömürlü canlı görünüm kimlik bilgileri için coturn'ün paylaşılan gizli anahtarı (16+ karakter)   | Evet, tam bir `casama selfhost up` ile                                   |
| `SEARXNG_SECRET`         | SearXNG'nin kendi gizli anahtarı (search profili)                                          | Evet, tam bir `casama selfhost up` ile                                   |
| `METRICS_TOKEN`          | `/metrics` için bearer token (16+ karakter)                                   | Evet. Prometheus yeniden başladığında onu alır.                           |
| `GRAFANA_ADMIN_PASSWORD` | Grafana'nın `admin` parolası (monitoring profili)                                | Yalnızca Grafana'nın ilk başlatılmasından önce; sonrasında Grafana'da değiştirin.     |

AWS KMS kullanmıyorsanız yükleyici `CONTENT_ENCRYPTION_KEY` anahtarını da oluşturur. [Şifreleme anahtarları](#encryption-keys) bölümüne bakın: diğerleri gibi değiştirilemez.

## Veritabanı ve kimlik doğrulama

Compose bunları API ve worker için oluşturulan gizli anahtarlardan bağlar. Bunları yalnızca özel bir kurulumda kendiniz ayarlayın.

| Ad                        | Varsayılan                       | Ne yapar                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` ya da `worker`. API ve worker aynı imajdır.                                                     |
| `PORT`                      | `8787`                        | API'nin HTTP portu.                                                                                          |
| `NODE_ENV`                  | `development`                 | Üretimde `production` ayarlayın (Compose bunu yapar).                                                                |
| `DATABASE_URL`              | Gerekli                      | API için tam erişimli Postgres URL'si.                                                                    |
| `WORKER_DATABASE_URL`       | Yoksa `DATABASE_URL` kullanılır  | Worker'ın en az yetkili URL'si (`casama_worker`). Compose onu `WORKER_DB_PASSWORD` değerinden oluşturur.               |
| `SUPABASE_URL`              | Gerekli                      | Supabase'in herkese açık adresi. Caddy `/auth/v1` ve benzerlerini yönlendirdiği için Compose `CASAMA_PUBLIC_URL` kullanır.        |
| `SUPABASE_ANON_KEY`         | Gerekli                      | Supabase anon anahtarı. Uygulamalar onu sunucudan alır.                                                            |
| `SUPABASE_JWT_SECRET`       | (boş: JWKS ile doğrulanır)     | Supabase'in HS256 gizli anahtarı. Ayarlanmamışsa tokenlar projenin JWKS'sine göre doğrulanır.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (boş)                       | SAML SSO yönetimi ve giriş kodları (tarayarak giriş) için gereklidir.                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Sunucunun Supabase'e kendisinin nasıl ulaştığı. Herkese açık adres yığının içinden yanıt vermeyebileceği için Compose `http://kong:8000` kullanır. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | Uygulamanın herkese açık adresi. CORS her zaman izin verir.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Bir sayfanın bağlantıları yüklü uygulamaya iletmesi gerektiğinde e-postalardaki, davetlerdeki ve paylaşımlardaki bağlantıların başladığı yer (D-326). Compose `CASAMA_OPEN_URL` kullanır. |
| `PUBLIC_API_URL`            | İsteğin kaynağı          | API'nin herkese açık adresi; OAuth yönlendirmelerinde, telefon araması webhook'larında ve canlı görünümde kullanılır.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Pages'in herkese açık adresi. Compose bunu `CASAMA_PAGES_URL` değerinden ayarlar.                                              |
| `PAGES_PORT`                | (ayarlanmamış: Pages sunulmaz)     | API işleminin Pages'i sunduğu port. Compose yığının içinde `8790` kullanır.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Worker'ın API'nin dahili uç noktalarına nasıl ulaştığı.                                                           |
| `INTERNAL_TOKEN`            | `DATABASE_URL` değerinden türetilir   | Dahili uç noktalar için paylaşılan gizli anahtar. Her zaman rastgele bir değer ayarlayın; sunucu üretimde bu olmadan uyarı verir.  |
| `SERVER_ALARM_TOKEN`        | (ayarlanmamış: rota kapalı)            | `POST /hooks/server-alarm` için bearer token: bir ana makinenin kendi izleme betiği bununla sahibe bir uyarı gönderir.      |
| `SUPERVISOR_URL`            | (ayarlanmamış: bilgisayar yok)         | Sandbox supervisor'ının adresi. Compose `http://casama-selfhost-supervisor:8788` kullanır.                               |
| `SUPERVISOR_TOKEN`          | (ayarlanmamış)                       | Supervisor için token.                                                                                      |

## Sayfa PDF'leri

Bir sayfadaki **PDF dışa aktar**, sayfayı masaüstüsüz Chromium ile yazdırır. Chromium normal bir konteynerin içinde kendi sandbox'ını koruyamaz, bu yüzden hiçbir gizli bilgi tutmayan ve üzerinde yalnızca API'nin bulunduğu özel bir ağda duran kendi konteynerinde (Gotenberg, yaklaşık 500 MB) çalışır: internet yok, veritabanı yok. Sayfalar API'nin gönderdiğinden yazdırılır; dış URL'ler ve diğer dosyalar engellenir.

1. `.env` içindeki `COMPOSE_PROFILES` değerine `pdf` ekleyin (ya da `--profile pdf` verin).
2. Aynı dosyada `PDF_RENDERER_URL=http://pdf:3000` ayarlayın.
3. `docker compose --env-file .env --env-file images.env up -d` komutunu çalıştırın.

| Ad               | Varsayılan                 | Ne yapar                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (boş: PDF dışa aktarma kapalı) | PDF yardımcı konteynerinin adresi. Compose: `http://pdf:3000`. |

### Botların oluşturduğu PDF ve Word dosyaları

Botlar PDF ve Word dosyalarını metinden doğrudan worker'ın içinde, yardımcı konteyner ve bilgisayar olmadan oluşturur. Sunucu imajı Çince, Japonca ve Korece için Noto Sans CJK içerir, bu yüzden kurulacak bir şey yoktur. Worker'ı imajın dışında çalıştırıyorsanız Noto Sans CJK'yı (`NotoSansCJK-Regular.ttc` ve `NotoSansCJK-Bold.ttc`) kurun ve `CJK_FONT_DIR` değerini bunların klasörüne yönlendirin. Bunlar olmadan, bu dilleri içeren PDF'ler açık bir mesajla reddedilir; diğer her şey çalışmaya devam eder.

| Ad           | Varsayılan                          | Ne yapar                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Noto Sans CJK koleksiyonlarının bulunduğu klasör.      |

## Davet bağlantıları

Davet bağlantıları `<PUBLIC_APP_URL>/join/<token>` biçimindedir. Web uygulaması çalışıyorsa daveti o gösterir; çalışmıyorsa Caddy `/join/*` isteklerini API'deki **Casama'da aç** düğmeli küçük bir sayfaya gönderir. Bağlantıların doğrudan yüklü uygulamalarda açılması için uygulama bağlantısı dosyalarını yayınlayın:

| Ad                  | Varsayılan            | Ne yapar                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (boş: dosya yok)   | `/.well-known/apple-app-site-association` için iOS uygulama kimlikleri (`TEAMID.ai.casama.app`, virgülle ayrılmış). |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | `/.well-known/assetlinks.json` için Android paketi.                                              |
| `ANDROID_CERT_SHA256` | (boş: dosya yok)   | Android imzalama sertifikalarının SHA-256 parmak izleri, virgülle ayrılmış.                       |
| `APP_STORE_URL`       | (boş)            | Davet sayfasından bağlantı verilen App Store sayfası.                                                      |
| `PLAY_STORE_URL`      | (boş)            | Davet sayfasından bağlantı verilen Google Play sayfası.                                                    |

Uygulamalar yalnızca içlerine yerleştirilmiş bir alan adının bağlantılarını sahiplenir; bu yüzden kendi alan adınızda bağlantılar davet sayfasını açar. Bu sayfadaki **Casama'da aç** düğmesi uygulamayı açar ve onu sunucunuza yönlendirir.

## E-posta

Supabase Auth giriş bağlantılarını, onayları ve parola sıfırlamalarını SMTP üzerinden gönderir. Casama davetleri aynı SMTP sunucusu üzerinden ya da `RESEND_API_KEY` ayarlıysa Resend üzerinden gönderir. E-posta isteğe bağlıdır: e-posta olmadan kişiler parolayla giriş yapar ve davetler paylaşılacak bir kod döndürür.

| Ad                | Varsayılan                        | Ne yapar                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (boş: Auth e-posta göndermez)   | SMTP sunucunuz.                                                                                     |
| `SMTP_PORT`         | `587`                          | SMTP portu. `465` baştan TLS kullanır; diğer portlar STARTTLS gerektirir.                                  |
| `SMTP_USER`         | (boş)                        | SMTP kullanıcı adı.                                                                                       |
| `SMTP_PASS`         | (boş)                        | SMTP parolası.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (boş)                        | Auth e-postalarının gönderildiği adres.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Yeni hesapları e-posta olmadan onaylar. SMTP çalışmaya başlayınca `false` yapın.                                   |
| `RESEND_API_KEY`    | (boş)                        | Davet e-postaları için SMTP yerine kullanılan Resend anahtarı. İkisi de yoksa davet, paylaşılacak bir kod döndürür.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Casama'nın kendi e-postalarının göndericisi.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (boş)              | SMTP sunucusu ya da `RESEND_API_KEY` başarısız olduğunda Casama'nın kendi e-postalarının yedek olarak kullandığı Resend anahtarı. Auth'un e-postaları yedeğe geçmez. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Yedeğin göndericisi. Alan adının Resend'de doğrulanmış olması gerekir.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Uygulama bir yer istemediğinde Auth'un e-posta bağlantılarının açıldığı yer. Web uygulamanızın adresine ayarlayın.  |
| `EMAIL_TEMPLATE_*`  | Casama'nın markalı şablonları     | Auth'un e-posta şablonlarının URL'leri (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Kendi şablonunuzu kullanmak için birini geçersiz kılın. |

Auth'un e-postalarındaki bağlantılar `<CASAMA_PUBLIC_URL>/auth/v1/verify` adresine gider; Caddy bunu Auth'a iletir.

E-posta onayını ve giriş bağlantılarını açmak için:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Kayıtlar ve izin listeleri

| Ad                     | Varsayılan                          | Ne yapar                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (boş: ilk hesap)       | Yönetici konsolunu alan sunucu sahiplerinin virgülle ayrılmış e-postaları.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true`, Supabase Auth'ta yeni kayıtları kapatır.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (boş: herkes)                  | Yalnızca bu e-postalar ya da alan adları kayıt olabilir, virgülle ayrılmış: `ana@example.com,@example.org` (alan adı için `example.org` de çalışır).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (yükleyici `true` yapar) | `true`, Supabase Auth'un Casama'nın kayıt kancasını çağırmasını sağlar. İzin listesi için gereklidir ve kayıt sırasında lisansın koltuklarını ayırır. |
| `SIGNUP_WAITLIST`        | `auto`                           | Casama Cloud'un bekleme listesi ve davet kapısı. `auto`, yalnızca faturalandırmanın açık olduğu yerde, yani Casama Cloud'da demektir. Kendi barındırdığınız bir sunucu buna dokunmaz ve hiçbir şey değişmez. Sizin kullanacağınız ayarlar `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` ve `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Uygulamaların ve kayıt retlerinin, kişileri bekleme listesine katılmaya ya da kod girmeye yönlendirdiği yer. Yalnızca bekleme listesinin olduğu yerde kullanılır.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Casama Cloud'un OpenRouter anahtarına konan günlük harcama üst sınırı, burada da aynısı. Bekleme listesinin günlük grubu, bu sınırın %60'ını geçen bir günün ardından bir gün atlar. Yalnızca bekleme listesinin olduğu yerde kullanılır. |
| `AUTH_HOOK_SECRET`       | (boş)                          | Kancanın imzalama gizli anahtarı, `v1,whsec_<base64>`. Auth ve API tarafından paylaşılır.                                                              |
| `SIGNUP_HOOK_URI`        | Yükleyici ayarlar             | Auth'un kancayı çağırdığı yer: her kurulum için `http://host.docker.internal:8787/hooks/auth/before-user-created`, yani Docker'ın özel `signup-hook` ağındaki API (bu ağdan önceki sunucular `https://<domain>/hooks/auth/before-user-created` kullanıyordu; `selfhost update` onları taşır). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | Supabase Auth'un girişten sonra kabul ettiği yönlendirme URL'leri, virgülle ayrılmış. Uygulamalar için varsayılanı koruyun: iPhone, Mac ve Android `casama://` üzerinden, Windows ve Linux ise `127.0.0.1` üzerindeki bir dinleyiciye geri döner. |
| `SAML_ENABLED`           | `true`                           | Supabase Auth'ta SAML SSO. Çalışma alanları kimlik sağlayıcılarını API üzerinden kaydeder (bunu içeren bir işletme lisansı gerekir).                    |
| `ABUSE_CONTROLS`         | `auto` (kendi sunucunuzda kapalı)    | `auto`, `on` ya da `off`. Kayıt kanıtları, bilgisayarlar başlamadan önce doğrulanmış e-posta ve çıkış kötüye kullanımında askıya alma. Casama Cloud için tasarlanmıştır.    |
| `EGRESS_ABUSE`           | `off`                            | `on`, çıkış proxy'sinin bilgisayarlardan gelen e-posta ve kripto madenciliği trafiğini reddetmesini ve bildirmesini sağlar.                                          |

Kayıtları ekibinizle sınırlamak için:

1. Bir gizli anahtar oluşturun:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. `.env` dosyasına ekleyin:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. `casama selfhost up` komutunu çalıştırın.

İzin listesi, Google ve Apple dahil her giriş yöntemine uygulanır. Diğerleri "limited to approved email addresses" (yalnızca onaylı e-posta adresleri) mesajını görür. Kanca gizli anahtarı olmayan bir izin listesi herkese izin vermek yerine her kaydı reddeder.

::: warning
`SIGNUP_HOOK_URI` boş, bir `https://` adresi ya da yükleyicinin `http://host.docker.internal:8787/…` adresi olmalıdır. Başka herhangi bir düz `http://` adresi, kanca kapalı olsa bile Supabase Auth'un başlamasını engeller.
:::

## Apple ve Google ile giriş

Giriş ekranı **Apple ile devam et** ve **Google ile devam et** seçeneklerini sunar. Yeni bir sunucuda ikisi de kapalıdır, bu yüzden siz bunları ayarlayana kadar kişiler e-postayla giriş yapar. Bunlar kişilerin Casama'ya girmek için kullandığı hesaplardır. Gmail, Takvim ve Drive için bir Google istemcisi ayrı bir kurulumdur; aşağıda [Entegrasyonlar](#integrations) altında anlatılır.

| Ad                     | Varsayılan | Ne yapar                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true`, Apple ile devam et seçeneğini açar.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (boş) | Virgülle ayrılmış. Önce Services ID, ardından `ai.casama.app` uygulama kimliği. İlki tarayıcı akışıdır. Uygulama kimliği iPhone ve Mac'teki sistem penceresidir.           |
| `APPLE_AUTH_SECRET`      | (boş) | Apple'ın istemci gizli anahtarı, imzalı bir token. Altı ay içinde süresi dolar. Süresi dolmadan aynı anahtardan yenisini oluşturun, yoksa tarayıcıdan giriş başarısız olmaya başlar.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true`, Google ile devam et seçeneğini açar.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (boş) | Google Cloud'daki web istemci kimliği. Kendi uygulama derlemenizin iPhone ve Mac'te Google'ın giriş penceresini kullanmasına izin vermek için, virgülden sonra onun iOS istemci kimliğini ekleyin.           |
| `GOOGLE_AUTH_SECRET`     | (boş) | O istemcinin gizli anahtarı.                                                                                                                                                 |

Apple ve Google, kişileri `https://<your domain>/auth/v1/callback` adresine geri gönderir. Tam olarak bu adresi kaydedin. Apple'da bu, Services ID'nin dönüş URL'sidir. Google'da web istemcisinin yetkili yönlendirme URI'sidir. Apple ve Google Auth'a `CASAMA_PUBLIC_URL` dışında bir adla ulaşıyorsa o tam adresi `AUTH_CALLBACK_URL` içine yazın.

1. Apple Developer hesabında `ai.casama.app` uygulama kimliği için Sign in with Apple'ı açın. Bir Services ID ve bir anahtar oluşturun. `APPLE_AUTH_CLIENT_IDS` içine önce Services ID'yi, ardından `ai.casama.app` değerini yazın.
2. Google Cloud'da bir web OAuth istemcisi oluşturun (iOS ya da Android istemcisi değil) ve kimliğini ve gizli anahtarını kopyalayın.
3. Değerleri `.env` dosyasına ekleyin ve `casama selfhost up` komutunu çalıştırın.

Apple, Sign in with Apple kullanan uygulamalardan, kişi hesabını sildiğinde o kişinin Apple tokenlarını iptal etmelerini ister. Sunucuya aynı Sign in with Apple anahtarını verirseniz bunu yapar: uygulama girişte Apple'ın döndürdüğünü iletir ve hesabı silmek onu Apple'da iptal eder.

| Ad                       | Varsayılan                | Ne yapar                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (boş)                | Sign in with Apple anahtarı: `.p8` dosyasının içeriği ya da bir yol. |
| `APPLE_SIGNIN_KEY_ID`      | (boş)                | Anahtarın kimliği.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (boş)                | Apple ekip kimliğiniz.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | Sistem penceresinin giriş yaptığı uygulama kimliği.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | Tarayıcıdan girişin kullandığı Services ID.                       |

## Geçiş anahtarları

Kişiler Ayarlar → Geçiş anahtarları bölümünde bir geçiş anahtarı ekledikten sonra onunla (Face ID, parmak izi ya da ekran kilidi) giriş yapabilir. Kendi sunucunuzda bu, tarayıcıda alan adınız altında çalışır. App Store ve Google Play uygulamaları `casama.ai` adresine bağlıdır, bu yüzden başka bir sunucuya bağlandıklarında geçiş anahtarlarını gizler.

| Ad                 | Varsayılan               | Ne yapar                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true`, geçiş anahtarlarını açar.                                                               |
| `PASSKEY_RP_ID`      | (boş)               | `https://` olmadan alan adınız, örneğin `casama.example.com`. Açıkken gereklidir.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Herkese açık adresin dışında başka adresler de varsa, web uygulamasının sunulduğu adresler, virgülle ayrılmış. |

Bir geçiş anahtarı kendi alan adına aittir. `PASSKEY_RP_ID` değerini sonradan değiştirmek, herkesin kendi anahtarını yeniden eklemesi demektir.

iPhone ve Mac, Apple'ın sistem penceresini kullanır, bu yüzden istemci kimliği listesinde `ai.casama.app` olması gerekir. Android, Windows, Linux ve web tarayıcıyı açar; gizli anahtar bunun içindir. `ADDITIONAL_REDIRECT_URLS` içinde `casama://app/login-callback` (Android) ve `http://127.0.0.1:*/auth/callback` (Windows ve Linux) değerlerini koruyun. Web uygulaması başka bir adresten sunuluyorsa o adresi de ekleyin.

## Modeller ve AI Gateway

Kişiler kendi model anahtarlarını uygulamada (Ayarlar → Model anahtarları) ya da `casama credential add` ile ekler. OpenAI uyumlu her uç nokta çalışır, yerel bir Ollama da dahil. Bu ayarlar sunucu genelindeki varsayılanları değiştirir.

| Ad                        | Varsayılan            | Ne yapar                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | OpenRouter'daki yeni botlar için varsayılan model.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | OpenAI'daki yeni botlar için varsayılan model.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` ya da `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Bundan fazla aracı olan botlar geri kalanını ihtiyaç anında yükler. `0` bunu kapatır.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (açık)        | `auto`, `on` ya da `off`. Kişilerin API anahtarı yerine ChatGPT planlarını kullanmasını sağlar. Her plan yalnızca sahibine hizmet eder. `auto`, faturalandırma açık değilse açıktır. [Bir ChatGPT planı bağlayın](/guide/bots#connect-a-chatgpt-plan) bölümüne bakın. |
| `RUN_CONCURRENCY`           | `20`               | Bir worker'ın aynı anda kaç çalışma işlediği. [Ölçekleme](/self-hosting/operations#scaling) bölümüne bakın.                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Bu çalışmalardan kaçının aynı anda tek bir çalışma alanına ait olabileceği; diğer çalışmaları sıralarını bekler. `0` sınırı kapatır. |
| `AI_GATEWAY_URL`            | (boş)            | Model çağrılarını Cloudflare AI Gateway üzerinden gönderin: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (boş)            | Kimlik doğrulamalı bir gateway için token; `cf-aig-authorization` olarak gönderilir.                                                              |
| `GOOGLE_AI_API_KEY`         | (boş)            | Sunucu genelinde bir Google AI anahtarı: kendine ait Gemini ya da OpenAI anahtarı olmayan çalışma alanlarındaki canlı aramalar bunu kullanır. Bu aramaların ücretini Google'a siz ödersiniz. |
| `LIVE_CALL_RELAY`           | `on`               | `on` ya da `off`. Faturalandırma açıkken kredilerden ödenen canlı aramalar API (`PUBLIC_API_URL`) üzerinden geçer; API uygulamanın bildirdiğini değil Gemini'nin bildirdiğini faturalandırır. Faturalandırma yoksa ya da `off` ise uygulama doğrudan Gemini ile konuşur. |

`AI_GATEWAY_URL` ayarlıyken OpenAI, Anthropic, Google, xAI ve OpenRouter anahtarlarının çağrıları önbellekleme, günlükler ve hız sınırları için gateway üzerinden geçer. Kendi temel URL'si olan bir kimlik bilgisi onu korur.

**Yerel modeller.** Sunucuda çalışan Ollama'yı kullanmak için sunucunun ona [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress) ile ulaşmasına izin verin, ardından onu worker konteynerinin ulaşabileceği adresle OpenAI uyumlu bir kimlik bilgisi olarak ekleyin. Docker Desktop'ta bu `host.docker.internal` olur:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Linux'ta bunun yerine ana makinenin yerel ağ adresini kullanın (örneğin `http://192.168.1.20:11434/v1`).

Hafıza aramasının da yerelde çalışması için `--embedding-model embeddinggemma` ekleyin (`ollama pull embeddinggemma` sonrasında); görselleri okuyan ama adıyla tanınmayan bir model için de `--vision-model <name>` ekleyin. Ayrıntılar [Yerel modeller](/guide/bots#local-models) bölümünde.

## Nesne depolama

Bilgisayarların ana klasörleri uykuya geçtiklerinde nesne depolamaya arşivlenir ve kontrol noktaları da orada tutulur. Varsayılan olarak supervisor bunları `objects` Docker biriminde saklar; tek bir ana makinede bunun için ek bir şey gerekmez.

S3 uyumlu depolama için (`s3` profilindeki SeaweedFS, Cloudflare R2, AWS S3 ve diğerleri) supervisor şu ayarları okur:

| Ad                    | Varsayılan                | Ne yapar                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (dosya sistemi)           | S3 uyumlu depolama kullanmak için `s3`.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Dosya sistemi deposu için klasör.                                     |
| `S3_BUCKET`             | `s3` ile gerekli     | Bucket adı.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Uç nokta, örneğin `http://casama-s3:8333` ya da `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (boş)                | Bölge, örneğin R2 için `auto`.                                   |
| `S3_ACCESS_KEY_ID`      | (boş)                | Erişim anahtarı. `s3` profili SeaweedFS kullanıcısını da bununla oluşturur.  |
| `S3_SECRET_ACCESS_KEY`  | (boş)                | Gizli anahtar.                                                          |
| `S3_PREFIX`             | (boş)                | Bucket içindeki anahtar öneki.                                        |
| `S3_CREATE_BUCKET`      | (kapalı)                  | `true`, bucket'ı başlangıçta oluşturur.                                  |

::: warning Paketle gelen compose dosyası bunları supervisor'a iletmez
`s3` servisine yalnızca `S3_ACCESS_KEY_ID` ve `S3_SECRET_ACCESS_KEY` ulaşır. Supervisor'ı S3'e geçirmek için ayarları, [Gelişmiş ayarlar](#advanced-settings) bölümünde gösterildiği gibi compose dosyasındaki `supervisor` servisinin `environment:` kısmına ekleyin. Depo değiştirmek mevcut arşivleri taşımaz; bu yüzden bunu bilgisayarlar uykuya geçmeden önce yapın ya da `objects` biriminin içeriğini bucket'a kendiniz kopyalayın.
:::

Aynı ana makinede SeaweedFS ile:

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

Ardından profille başlatın:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` yalnızca `objects` birimini arşivler. S3 ile bucket'ı depolama sağlayıcınızın araçlarıyla yedekleyin.

### Kitaplık'ın dosyaları

API ve worker ikinci bir depo tutar: botların yanıtlarda teslim ettiği ve Kitaplık'ın sürümleriyle birlikte sakladığı dosyalar, ayrıca sohbetlerdeki resimler, videolar ve sesler. Varsayılan olarak bu, `/data/library` konumuna bağlanan `library` Docker birimidir. Bunun yerine S3 uyumlu depolamada tutmak için şunları `.env` dosyasında ayarlayın; Compose bunları API ve worker'a iletir:

| Ad                            | Varsayılan         | Ne yapar                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (dosya sistemi)    | S3 uyumlu depolama kullanmak için `s3`.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Dosya sistemi deposu için klasör.                   |
| `LIBRARY_S3_BUCKET`             | `s3` ile gerekli | Bucket adı.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Uç nokta, örneğin bir R2 adresi.               |
| `LIBRARY_S3_REGION`             | `auto`          | Bölge.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (boş)         | Erişim anahtarı.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (boş)         | Gizli anahtar.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Bucket içindeki anahtar öneki.                      |

Zamanlanmış `backup` konteyneri `library` birimini de içerir (`library.tar.gz`). `casama selfhost backup` içermez; [Sunucunuzu yedekleyin](/self-hosting/operations#back-up-your-server) bölümüne bakın.

## Bilgisayarlar ve sandbox

Bunlar supervisor'a girilir. Barındırılan sağlayıcılar ve ayarları [Bilgisayar sağlayıcıları](/self-hosting/computers) sayfasındadır.

| Ad                 | Varsayılan                 | Ne yapar                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Her yeni bilgisayar için bellek, MB cinsinden. Swap aynı miktarla sınırlıdır. API, boyutu kaydedilmemiş bir bilgisayarı da bu kadar sayar. |
| `COMPUTER_HOST_MEMORY_GB` | Yükleyici ayarlar | Barındırılan tüm bilgisayarların birlikte kullanabileceği bellek, GB cinsinden. Bunu aşan bir başlatma `capacity_full` ile bekler. Yükleyici bunu makinenin belleğinin 4 GB eksiğine ayarlar (en az 2). `0` sınır yok demektir. [Sunucu kapasitesi](/self-hosting/operations#server-capacity) bölümüne bakın. |
| `WARM_POOL_SIZE`     | `0` (kapalı)               | Yeni bir bilgisayarın hemen başlaması için başlatılıp bekletilecek masaüstüsüz bilgisayar sayısı. Yalnızca Docker sağlayıcısı.         |
| `SANDBOX_RUNTIME`    | Yükleyici ayarlar    | Bilgisayarlar için Docker çalışma zamanı: gVisor için `runsc` ya da Docker'ın varsayılanı için boş.                                 |

## Ağ ve çıkış

| Ad                    | Varsayılan           | Ne yapar                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (boş)           | API ve worker'ın çağırabileceği özel ağlar; virgülle ayrılmış CIDR'ler, örneğin `192.168.1.0/24`. Aksi halde özel olan her şey engellenir.     |
| `TURN_PUBLIC_HOST`      | Yükleyici ayarlar | İzleyicilerin TURN aktarıcısına ulaşmak için kullandığı ana makine adı. Alan adı, `--local` için `localhost` ya da `--lan` için yerel ağ adresi.                                                 |
| `TURN_HOST_PORT`        | `3478`            | TURN aktarıcısının yayınlandığı ana makine portu ve izleyicilere verilen port. 3478 doluysa "Casama'yı bu bilgisayarda çalıştır" onu taşır.              |
| `TURN_BIND`             | `0.0.0.0`         | TURN portunun dinlediği adres. `--local` bunu `127.0.0.1` yapar; `--lan` ise `0.0.0.0` yapar.                                                                            |

`OUTBOUND_ALLOW_CIDRS`, sunucunun botlar ve kişiler için yaptığı çağrıları kapsar: Ollama gibi model uç noktaları, Vaultwarden gibi parola yöneticileri, bağlantılar, MCP sunucuları ve hafıza arka uçları. Bilgisayarların neye ulaşabileceğini değiştirmez. Çıkış proxy'si bilgisayarlar için özel, loopback, link-local (bulut meta verisi), CGNAT, multicast ve ayrılmış adresleri her zaman engeller.

## Sesli aramalar ve telefon aramaları

Botların bir çalışma alanının kendi Twilio hesabı üzerinden başka numaraları araması hazır ama şimdilik kapalı. Denemek için sunucuda `PHONE_CALLS=true` ayarlayın (botlar `voice.call` aracını alır) ve uygulamayı `--dart-define=PHONE_CALLS=true` ile derleyin (yöneticiler **Çalışma alanı ayarları** → **Telefon aramaları** bölümünü görür). Twilio `PUBLIC_API_URL` adresine geri çağrı yaptığı için herkese açık bir `https://` adresi gerekir (Compose bunu `CASAMA_PUBLIC_URL` değerine ayarlar).

Aramalar için iPhone'ları PushKit üzerinden çaldırmak ve bir şey değiştiği anda iPhone ve Mac araç takımlarını yenilemek için sunucunun, uygulamanın paketi için bir APNs token anahtarına ihtiyacı vardır:

| Ad            | Varsayılan   | Ne yapar                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (boş)   | APNs token anahtarı: `.p8` dosyasının içeriği.     |
| `APNS_KEY_ID`   | (boş)   | Anahtarın kimliği.                                      |
| `APNS_TEAM_ID`  | (boş)   | Apple ekip kimliğiniz.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | Uygulamanın VoIP push konusu.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | Uygulamanın paket kimliği. Araç takımı push'ları `<bundle id>.push-type.widgets` adresine gider. |

Anahtar yoksa Casama Cloud'a bağlı bir sunucu, araç takımı yenileme push'larını diğer bildirimleri gibi Casama Cloud'un aktarıcısı üzerinden gönderir. Push yalnızca bir şeyin değiştiğini söyler: araç takımı gösterdiği içeriği sonra sunucunuzdan alır. Bağlı değilse ve anahtar yoksa iPhone ve Mac araç takımları yine kendi programlarına göre yenilenir; Android araç takımları `FCM_SERVICE_ACCOUNT` üzerinden yenilenir.

Saat uygulamaları (Apple Watch ve Wear OS) sunucunuza kendilerine ait bir anahtarla ulaşır ve bir saat sunucunuzun adresini öğrenemediği için telefon uygulaması üzerinden giriş yapar. Push'ları aynı aktarıcıdan geçer. [Apple Watch'ta Casama](/guide/apple-watch) sayfasına bakın.

## Push bildirimleri

| Ad                   | Varsayılan   | Ne yapar                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (boş)   | Uygulamaların derlendiği Firebase projesi için tek satırlık bir Firebase service account JSON'u. Ayarlanmamışsa: push yok. |
| `FCM_SENDER_ID`        | (boş)   | O Firebase projesinin numarası (gönderici kimliği). Casama for Chrome push'lara bununla kaydolur; ayarlanmamışsa eklenti, Chrome açıkken her dakika kontrol eder. |

Push yalnızca service account ile aynı Firebase projesiyle derlenmiş uygulamalara ulaşır. Push olmadan da uygulama içi gelen kutusu her bildirimi gösterir.

App Store ve Google Play'deki uygulamalar Casama'nın Firebase projesiyle derlenir, bu yüzden kendi anahtarınız onlara ulaşamaz. Bunun yerine sunucuyu Casama Cloud'a bağlayın; `FCM_SERVICE_ACCOUNT` boş kaldığı sürece bildirimleri ve arama çalmaları ücretsiz olarak oradan geçer: kendi bilgisayarınızdaki bir sunucu için `casama selfhost remote on`, kendi alan adı olan bir sunucu için `casama selfhost remote link`. **Özel bildirimler** açıkken bildirimler metin taşımaz. [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access#notifications) sayfasına bakın.

## Entegrasyonlar

| Ad                          | Varsayılan   | Ne yapar                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (boş)   | Gmail, Takvim ve Drive bağlantıları için Google OAuth istemciniz.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (boş)   | Gizli anahtarı.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (boş)   | Tek girişli Zoho uygulaması (Mail, CRM, Desk, Books) için Zoho OAuth istemciniz. [Bağlantılar](/guide/connections#zoho) sayfasına bakın.                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (boş)   | Gizli anahtarı.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (boş)   | Otomatik kaydı desteklemeyen uygulamalar için OAuth istemcileri, uygulama kimliğine göre JSON olarak: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (boş)   | Sunucu genelinde bir Composio anahtarı. Kendi girişi sunucuda olmayan bir istemci gerektiren uygulamalar (GitHub, Slack, Asana, Google istemcisi olmadan Google'ın uygulamaları ve diğerleri) bu durumda **Composio üzerinden giriş yap** seçeneğini sunar. Yönetici konsolunun Hizmetler sekmesi kişilerin kendi hesaplarına geri geçebilir. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Hizmet sağlayıcıların bir uygulama girişinden sonra kişileri geri gönderdiği yer. Yalnızca sağlayıcıların başka bir adres kullanması gerekiyorsa değiştirin.                                 |
| `SEARXNG_URL`                 | (boş)   | Kendi arama anahtarı (Brave Search, Tavily, Parallel ya da Serper) olmayan çalışma alanlarında web araması için bir SearXNG sunucusu. Ücretsiz: `./install.sh --search` bir tane çalıştırır (`http://searxng:8080`). Ayarlarının JSON sonuçlarına izin vermesi gerekir. Her zaman en son denenir. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | Anahtarı olmayan çalışma alanları için sunucunun kendi web araması, denenme sırasıyla; biri başarısız olduğunda ya da hiçbir şey bulamadığında sıradaki yanıt verir. Adlar: `parallel`, `serper`, `deepseek`, `searxng`. Anahtarı olmayan bir sağlayıcı atlanır. Yanıtlar çalışma alanı başına 6 saat saklanır. |
| `PARALLEL_API_KEY`            | (boş)   | Sunucunun [Parallel](https://parallel.ai) Search anahtarı (1.000 arama başına $1). Ücreti sunucu öder; kullanım her aramanın maliyetini gösterir. |
| `SERPER_API_KEY`              | (boş)   | Sunucunun [Serper](https://serper.dev) anahtarı, Google sonuçları (1.000 arama başına $1). |
| `DEEPSEEK_SEARCH_API_KEY`     | (boş)   | DeepSeek'in Search API'si için bir DeepSeek API anahtarı (1.000 arama başına $0.75). Yalnızca `deepseek`, `SEARCH_PROVIDER_ORDER` içindeyse kullanılır: aramalar bu durumda DeepSeek'in Çin'deki sunucularına gider. |
| `UNSPLASH_ACCESS_KEY`         | (boş)   | Görünüm'de duvar kâğıdı fotoğrafı araması. Bu olmadan uygulama kendi desenlerini ve fotoğraflarını sunar.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | Temaların, renk şemalarının, duvar kâğıtlarının, becerilerin, uygulamaların, başlangıç botlarının, rutin fikirlerinin ve incelenmiş eklentilerin açık galerisi. Kapatmak için `off` yapın; bir fork bunun yerine buraya yönlendirebilir. Galeriye ulaşılamadığında yerleşik görünümler, beceriler, uygulamalar ve botlar kalır. |
| `GITHUB_API_TOKEN`            | (boş)                     | Eklentileri, paketleri ve becerileri GitHub'dan almak için bir GitHub tokenı. Token yoksa GitHub sunucuya saatte 60 API çağrısı izni verir (Casama herkese açık dosyaları raw.githubusercontent.com'dan okur, bu yüzden bir alma işlemi birkaç çağrıdır); token varsa 5.000. Herkese açık depolara (salt okunur) erişimi olan fine-grained bir token yeterlidir. Bir çalışma alanının kendi `GITHUB_TOKEN` gizli değeri yine onun özel depolarını açar. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (boş)                     | Sunucu genelinde paylaşılan bir Telegram botu için @BotFather'dan alınan bot tokenı (Telegram'dan tek dokunuşla bağlanma ve kayıt). [Sohbet uygulamaları](/guide/chat-apps#casama-s-telegram-bot) sayfasına bakın. |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (boş)                  | Barındırılan bot için Telegram webhook çağrılarını doğrulayan rastgele gizli değer (16+ karakter). |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (boş) | Sunucu genelinde paylaşılan bir Discord uygulaması: kişiler bir kez Discord ile giriş yapar, ardından bota DM gönderir ya da `/ask` kullanır. API'de ve worker'da ayarlayın; worker tek bir Gateway bağlantısı tutar. [Sohbet uygulamaları](/guide/chat-apps#casama-s-discord-bot) sayfasına ve `infra/discord/` klasörüne bakın. |
| `DISCORD_SERVER_INVITE_URL` | (boş)                  | Bot, kendisiyle ortak sunucusu olmayan biriyle DM açamadığında sunulan, Discord sunucunuza bir davet. |
| `EMAIL_SIGNUP_NAME`           | (boş)                     | E-postayla başlamak ve sohbet etmek için barındırılan e-posta alan adınızdaki yerel kısım (örneğin `get`). [Casama'ya e-posta gönderin](/guide/chat-apps#email-casama-get-casama-app) bölümüne bakın. |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | `EMAIL_SIGNUP_NAME` adresinden günde gönderilebilecek en fazla kurulum/bağlanma e-postası. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (boş)                     | `/hooks/messenger/hosted` adresindeki sunucu genelinde bir Messenger botu için Facebook Sayfası erişim tokenı. [Messenger'da Casama](/guide/chat-apps#casama-in-messenger) bölümüne bakın. |
| `MESSENGER_HOSTED_APP_SECRET` | (boş)                     | Barındırılan Messenger webhook'larında `X-Hub-Signature-256` imzasını doğrulayan Meta uygulama gizli anahtarı. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (boş)                   | `/hooks/messenger/hosted` üzerindeki Meta webhook el sıkışması için rastgele doğrulama tokenı (16+ karakter). |

Sohbetteki harita kartları sunucu ayarlarını değil, uygulamadaki derleme zamanı anahtarlarını kullanır; [Harita kartları](/develop/contributing#map-cards) bölümüne bakın.

Her OAuth uygulamasında yönlendirme URI'si olarak `https://casama.example.com/oauth/callback` adresini kaydedin. [Bağlantılar](/guide/connections) sayfasına bakın.

### Galeri

Galerinin `GALLERY_URL` dışındaki ayarları. Varsayılanlar neredeyse her sunucuya uyar.

| Ad                   | Varsayılan                                    | Ne yapar |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Galerinin imzalı olması gerekip gerekmediği. `required`: sunucu yalnızca `manifest.sig` imzası herkese açık anahtarla doğrulanan bir kataloğa güvenir, aksi halde galeriyi kullanılamaz olarak gösterir. `optional`: katalogda imza varsa onu doğrular (doğrulanamayan bir imza yine galeriyi kullanılamaz yapar). `off`: hiç doğrulanmaz. Herkese açık anahtar yoksa kapalıdır. |
| `GALLERY_PUBLIC_KEY`   | (boş)                                    | Kataloğun Ed25519 herkese açık anahtarı, ham 32 baytın base64 hali. Boşsa: varsayılan `GALLERY_URL` için Casama'nın kendi anahtarı, başka herhangi bir adres için hiçbiri. Kendi kataloğunuzu imzaladığınızda ayarlayın (onun CI'ında `GALLERY_SIGNING_KEY`). |
| `GALLERY_SOURCES`      | (boş)                                    | Ana kataloğun yanında ek kataloglar, virgülle ayrılmış: `url`, `name=url` ya da `name=url#<base64 public key>`. Öğeleri `team:weekly-review` gibi kimliklerle görünür. Her klasör galerininki gibi düzenlenir ve aynı `node gallery/check.mjs` ile kontrol edilir. Birine ulaşılamazsa yalnızca onun öğeleri eksik kalır. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | Galeri öğelerindeki "120 kişi kullanıyor" sayılarının geldiği yer. Bunlar Casama'nın herkese açık, toplu sayılarıdır (10 kişinin altındaki hiçbir şey gösterilmez). `off` bunları gizler. Sunucunuzun kendi kurulumları hiçbir yere gönderilmez. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | **Galeriye gönder** seçeneğinin pull request açtığı yer (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (boş)                                    | O depoya dal gönderebilen ve pull request açabilen bir GitHub tokenı. Boşsa: bu sunucuda **Galeriye gönder** kapalıdır. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Yalnızca Casama Cloud (faturalandırma açık): gönderdiği öğe belirli sayıda aktif kullanıcıya ulaşan kişiler için krediler, JSON olarak (aktif kullanıcı → kredi). Her öğe her eşiği bir kez kazanır. `off` ödülleri kapatır. Yalnızca onaylanmış e-postası, en az 7 günlük hesabı ve öğeyle başarılı bir çalışması olan kişiler sayılır (öğenin yazarı hiçbir zaman sayılmaz) ve bir katkıda bulunana takvim ayı başına (UTC) en fazla $110 ödenir; kalanı kaydedilir ve sonraki ay ödenir. |

Çevrimdışı bir sunucu yerel bir kopyayı okuyabilir: `GALLERY_URL` değerini, `casama gallery mirror <dir>` ile oluşturduğunuz ve sunduğunuz bir klasöre yönlendirin; bu komut indirirken imzayı doğrular.

## Faturalandırma

Faturalandırma Casama Cloud içindir. Paketle gelen compose dosyası API ve worker için `BILLING_ENABLED=false` ayarlar; bu yüzden Cloud planları, ödeme duvarı ya da kredi sınırları yoktur ve ödeme ayarlarının hiçbiri geçerli olmaz. Sunucunuzun neye izin verdiği [lisansından](/self-hosting/licenses) gelir. `auto` değeri faturalandırmayı izleyen ayarlar kendi sunucunuzdaki davranışlarını korur: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` ve `REFERRALS` kapalı kalır, `CHATGPT_SIGN_IN` açık kalır.

Ücretsiz planlar ve hediye kodları (`scripts/comps.sh`, `/v1/admin/comps` rotaları) da faturalandırmanın parçasıdır: sunucu sahibi açana kadar kapalıdırlar ve faturalandırması olmayan bir sunucunun verecek bir şeyi yoktur. `COMP_LINK_BASE` (varsayılan `https://casama.ai/g`), yeni bir hediye kodunun bağlantısının gösterdiği yerdir.

Bilgisayar süresi, onu çalıştıran için ne tutuyorsa o tutarla kaydedilir: E2B ve Daytona yayınlanmış fiyatlarıyla, Docker ise sunucunun bir payıyla. Fiyatları `COMPUTER_RATES` ile, sağlayıcıya göre JSON olarak (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), vCPU-saat ve GB-saat başına USD cinsinden değiştirin: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. Yönetici konsolunun maliyet tablolarında kaydedilen ücretler `COMPUTER_RATES` değerinden önce gelir (aşağıya bakın).

### Yönetici konsolunda modeller, fiyatlar ve listeler

Sunucu sahibi bunları yönetici konsolunda yeni sürüm ya da yeniden başlatma olmadan değiştirebilir (D-373, D-374). Her biri, kopyalamak için yanında yerleşik değerlerle birlikte JSON olarak açılır; kaydetme her satırı kontrol eder ve neyin yanlış olduğunu listeleyerek değerin tamamını reddeder; her işlem kaydedilen değeri bir dakika içinde alır. Boş bir değer yerleşik değer demektir. Daha yeni ya da daha eski bir sunucunun okuyamadığı bir satır atlanır ve yerine yerleşik değer kullanılır.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Nerede | Ne | Önüne geçtiği |
| --- | --- | --- |
| Hizmetler > Model kataloğu | Sağlayıcı başına varsayılan, küçük, test ve öne çıkan modeller; fiyat ve yetenek satırları (tam bir kimlik ya da bir `pattern` regex'i); OpenRouter modelleri için görsel fiyatları. Fiyatlar milyon token başına USD'dir (görsel fiyatları için görsel başına) ve $1.000 üzerindeki değerleri ($5 görsel başına) reddeder. | Koddaki satırlar. Bir sağlayıcının canlı fiyat listesinin bildirdiği fiyatlar yine bir satırın önüne geçer; `DEFAULT_MODEL_OPENROUTER` ve `DEFAULT_MODEL_OPENAI` yine kataloğun varsayılanının önüne geçer. |
| Fiyatlandırma > Maliyet tabloları | Ses (dakika başına konuşmadan metne, bin karakter başına Gemini konuşması, dakika başına Gemini Live), Gemini Live token fiyatları, sağlayıcıya göre bilgisayar ücretleri, medya (görsel başına, saniye başına video); ayrıca satıştaki alan adı uzantıları ve satın alma üst sınırları (bir çalışma alanının ilk ayında 3, sonrasında ayda 10). | Koddaki değerler; bilgisayarlar için `COMPUTER_RATES`, uzantılar için `CASAMA_DOMAINS_TLDS` (ikisi de hiçbir şey kaydedilmediğinde kullanılır). Onlara geri dönmek için `"domain_tlds": null` kaydedin. |
| Hizmetler > Tarayıcı koruması siteleri | Korumanın varsayılan olarak kapalı türlerine eklenen ana makineler: `banking`, `health`, `passwords`, `government`. | Hiçbir şey: yalnızca eklerler. Koddaki listeler her zaman kontrol edilir ve kişiler bir türü yine geri açabilir. Chrome eklentisi bunları saatte bir `GET /v1/browser-guard` üzerinden okur. |
| Hizmetler > Arama sınırları | Canlı aramalar ve bot çalmaları (D-426): sessiz bir arama kapanmadan önce `silence_seconds` (60; 20–900), `heartbeat_seconds` (15; 5–60), uygulaması heartbeat göndermeyi bırakan bir aramayı sunucu sonlandırmadan önce `abandoned_seconds` (60; 60–900), `max_call_minutes` (60; 5–240), bot kişiyi bir sınırdan önce uyardığında `warning_seconds` (60; 15–300), bir kişinin günde aldığı çalma sayısı `ring_daily_cap` (3; 0–20, 0 botların hiç çalmaması demektir), bir bot aynı kişiyi yeniden çaldırmadan önce `ring_cooldown_minutes` (30; 0–1440). Ayrıca `{"limits": {...}}` ile `GET`/`PUT /v1/admin/call-limits`. | Koddaki varsayılanlar. Aralık dışındaki değerler kaydederken reddedilir; heartbeat en fazla `abandoned_seconds` değerinin üçte biri, uyarı ise en fazla en uzun aramanın yarısı olacak şekilde tutulur. Uygulamalar sessizlik sınırını ve heartbeat'i başlattıkları bir sonraki aramadan itibaren alır. |

Bir fiyatı değiştirmek, zaten faturalandırılmış olanı değil, o andan itibaren kullanımın maliyetini değiştirir. Model anahtarı ekranının sağlayıcıları (hangilerinin sohbet için, hangilerinin diğer anahtarlar olarak, hangi sırayla ve hangi ipucuyla sunulduğu) sunucunun `/v1/config` yanıtından `key_providers` olarak gelir; eski uygulamalar kendi listelerini korur.

Bilgilendirme ve kurulum istemleri yönetici konsolunda değildir: bunlar galeri içeriğidir, incelenmiş pull request ile değiştirilir ve yedek olarak yerleşik metin kullanılır. [Galeri kataloğu biçimi](/develop/gallery-format#prompts) bölümüne bakın.

### Yalnızca Casama Cloud'un kullandığı ayarlar

Sunucu bunları okur ve compose dosyası çoğunu iletir, ama yalnızca `BILLING_ENABLED=true` ile bir işe yararlar. Kendi sunucunuzda boş bırakın.

| Adlar | Ne için |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Web'de, App Store'da ve Google Play'de ödemeler |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Arkadaş davet etme ödülleri |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: içerik üretici kodları ve komisyonlar (faturalandırmayla açık; ödemeler için Tolt) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Kayıt kötüye kullanımına karşı denetimler |
| `CASAMA_LINK_CLOUD` | Diğer sunuculara Casama Link hizmeti vermek (faturalandırma açıkken varsayılan olarak açık) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Bağlı sunucuların model çağrılarının ve bilgisayarlarının nereye gittiği ve neye mal olduğu |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | `CLOUD_MODEL_UPSTREAM_KEY` üzerindeki çağrılara hangi OpenRouter sağlayıcılarının hizmet verdiği. Bir model, fiyatları birkaç kat farklı olan birçok sağlayıcı tarafından satılır ve her biri kendi istem önbelleğini tutar. `price` (varsayılan) önce en ucuzu dener, `throughput` ve `latency` hıza göre sıralar, `off` ise OpenRouter'ın sağlayıcılar arasındaki kendi dağıtımını bırakır. `CLOUD_MODEL_PROVIDERS`, diğerlerinden önce sırayla denenecek, virgülle ayrılmış sağlayıcı etiketleri listesidir (örneğin `wafer,deepinfra/fp8`). Bir çalışma alanının kendi OpenRouter anahtarı bundan etkilenmez |
| `CLOUD_MODEL_CHAT_SORT` | Bir kişinin beklediği sohbetlerin model adımları için farklı bir sıralama (`price`, `throughput` ya da `latency`). Testimizde `throughput` yaklaşık 3 kat fiyata yaklaşık 2,4 kat daha hızlı yanıt verdi. Rutinler, bilgilendirmeler ve arka plan işleri `CLOUD_MODEL_PROVIDER_SORT` değerini korur. Varsayılan olarak ayarlanmamıştır: sohbetler de o sıralamayı kullanır |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | OpenRouter'ın bu sohbet adımlarını sunabileceği hassasiyetler. Ayarlanmamışsa araç çağrılarını test etmediğimiz 4 ve 6 bitlik sunucuları (int4, fp4, mxfp4, nvfp4, fp6) dışarıda bırakır ve hassasiyetini belirtmeyen sunucuları tutar. Virgülle ayrılmış bir liste (örneğin `fp8,bf16`) bunun yerine geçer; `off` hepsine izin verir. Rutinler ve arka plan işleri etkilenmez |
| `CLOUD_MODEL_SMART` | Bir çalışma takıldığında tek bir model çağrısı için daha güçlü bir model: aynı adım art arda iki kez başarısız olduğunda ya da art arda iki adımın kişiye devredilmesi gerektiğinde. Çalışma ardından kendi modeline döner. Bunu yalnızca sunucunun paylaşılan OpenRouter anahtarı ve varsayılan modelle çalışan çalışmalar kullanır; bir çalışma alanının kendi anahtarı ya da seçtiği model asla kullanmaz. Modelin o OpenRouter anahtarında izinli olması gerekir (model izin listesi olan bir anahtar onu reddeder ve çağrı çalışmanın kendi modeline geri döner). Varsayılan olarak ayarlanmamıştır: kapalı |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | Bağlı sunucuların adreslerini ve tünellerini tutan zone ve Cloudflare hesabı |
| `CASAMA_LINK_SIGN_IN_URL` | Bir çalışma alanı yöneticisinin bağlantı kodunu onayladığı yer (varsayılan `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Kendini bildirmeyi bırakan sunucuların tünellerini kaldırma (`off`, `dry-run` ya da `on`; 14 gün sonra) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Sunucu sahiplerinin tünel ve DNS kaydı sayıları hakkında ne zaman uyarılacağı (700 tünel, 200 kayıt) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | Bilgisayardan uzaktayken canlı görünüm için aktarıcı (Cloudflare'in TURN hizmeti) |
| `TREG_API_KEY`, `TREG_RESALE` | Treg üzerinden ücretli veri yeniden satışı |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Yardım ve destek: uygulamadan gelen mesajların gittiği yer (varsayılan support@casama.ai, e-posta ayarlarınızla gönderilir) ve `CLOUD_MODEL_UPSTREAM_KEY` üzerinde çalışan ücretsiz destek asistanı (model, $10 günlük harcama üst sınırı, kişi başına günde 60 mesaj, yenilediği belgeler) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Herkese açık web sayfalarında, giriş yapmamış ziyaretçiler için Casama Yardım: belgelerden yanıt verir, hiçbir hesabı görmez. Üretimde yalnızca Cloudflare Turnstile anahtarlarıyla çalışır, bu yüzden siz ayarlamadıkça kapalıdır. Kendi model anahtarı (yoksa `CLOUD_MODEL_UPSTREAM_KEY`), modeli, günlük harcama üst sınırı ($5), bir ziyaretçi adresinin günde gönderebileceği mesaj sayısı (20) ve onu çağırmasına izin verilen sayfalar |
| `ABUSE_INBOX` | Uygulama içinden gelen bildirimlerin e-postayla gönderildiği yer (varsayılan abuse@casama.ai); bunlar Yönetici konsolu > Raporlar bölümünde de görünür |
| `WEB_RISK_API_KEY` | Web Risk API'si açık bir Google Cloud API anahtarı. Bu durumda herkese açık sayfalar ve siteler yeni olduklarında ya da değiştiklerinde ve sonra her hafta Google'ın kötü amaçlı yazılım ve kimlik avı listelerine göre de kontrol edilir; listelenen bir sayfa, siz onaylayana ya da Yönetici konsolu > Raporlar bölümünden kaldırana kadar bekletilir ("Bu sayfa inceleniyor"). Ayda ilk 100.000 sorgu ücretsizdir (sonra 1.000 sorgu başına $0.50); worker ayda 95.000'de durur. Ayarlanmamışsa: yalnızca yerleşik kimlik avı kalıbı kontrolü çalışır (7 günden yeni bir sayfadaki parola ya da kart alanı veya bir sayfanın başlığında giriş kelimesiyle birlikte büyük bir markanın adı) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | Planlar ve satın almalarla ilgili e-postalar (deneme bitiyor, ödeme başarısız oldu, plan sona erdi, kredi azaldı) ve kısa bir hoş geldin serisi. Hoş geldin ve ipucu e-postaları yalnızca `EMAIL_POSTAL_ADDRESS` ayarlıysa gönderilir ve her birinde tek tıkla abonelikten çıkma vardır |

## Casama Link

Casama Link, sunucunuzu bir Casama Cloud çalışma alanına bağlar. [Casama Link'e genel bakış](/guide/casama-link) sayfasına bakın.

| Ad                | Varsayılan   | Ne yapar                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (boş)   | Casama Cloud'un adresi: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (boş)   | Sunucunun Casama Link anahtarı (`kcc_...`). Boşsa: Casama Link kapalıdır. Sunucu onu bir kez kendi Vault'una kaydeder, sonra oradan okur. |

Casama Cloud modellerinin bu ikisine ihtiyacı yoktur. **Ayarlar → Modeller → Casama Cloud** (ya da `casama selfhost cloud-models on`) anahtarı Vault'a kendisi kaydeder ve sunucuyu asla yeniden başlatmaz. `CASAMA_CLOUD_URL` yoksa sunucu Casama Cloud'un adresi olarak `CASAMA_LICENSE_SERVER` değerini (varsayılan olarak `https://api.casama.ai`) kullanır.

İkisi de ayarlıyken:

- anahtar bildirim gönderebiliyorsa ve `FCM_SERVICE_ACCOUNT` boşsa bildirimler Casama Cloud üzerinden gider;
- anahtarda `computers` kapsamı varsa `casama-cloud` bilgisayar sağlayıcısı kullanılabilir;
- anahtarda `models` kapsamı varsa bir çalışma alanı, temel URL'si `<cloud>/link/v1/models` ve anahtarı Casama Link anahtarı olan bir OpenRouter model anahtarı ekleyebilir.

[Bulut bilgisayarları ve krediler](/self-hosting/casama-link-cloud) sayfasına bakın.

**Uzaktan erişim.** `casama selfhost remote on` (ya da masaüstü uygulamasındaki **Telefonunuzda kullanın**) aşağıdaki ayarları yukarıdaki ikisiyle birlikte yazar, adres ve kayıt ayarlarını da değiştirir. Bunları elle ayarlamayın; [Neler ayarlanır](/self-hosting/remote-access#what-gets-set) bölümüne bakın.

| Ad                     | Varsayılan   | Ne yapar                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: sunucu Casama Link üzerinden herkese açık bir adres tutar, `connector` konteyneri çalışır (Compose profili `link`) ve `turn` konteyneri Casama Cloud'un aktarıcısına yönlendirir. |
| `CASAMA_INSTANCE_ID`     | (boş)   | Bu sunucunun Casama Cloud'daki kimliği. Aynı kimlik aynı adresi alır.    |
| `CASAMA_LOCAL_URL`       | (boş)   | Sunucunun kendi bilgisayarındaki adres; sunucunun kendi uygulaması bunu kullanmaya devam eder. |
| `SIGNUP_INVITED_ONLY`    | (boş)   | `true`: yalnızca bekleyen bir çalışma alanı daveti olan e-posta adresi hesap oluşturabilir. Kayıt kancası gerekir. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Bilgisayardan uzaktayken canlı görünüm için `turn` konteynerinin botların bilgisayarlarını yönlendirdiği yer. Casama Cloud'un aktarıcısıyla eşleşmesi gerekir. |

Compose ayrıca API için `CASAMA_LINK_TOKEN_FILE` (`/link/token`; API'nin connector'ın gizli anahtarını `link` biriminde tuttuğu yer) ve `CONNECTOR_URL` (`http://connector:2000`; connector'ın hazır olma kontrolü) değerlerini ayarlar.

## Siteler ve alan adları

Site, kendine ait bir adreste web'e konan bir sayfadır ([Siteler ve alan adları](/guide/sites-and-domains) sayfasına bakın). Siteler, `PAGES_URL` adresini sunan aynı işlem olan sayfa portu (`PAGES_PORT`, Compose'da 8790) tarafından sunulur ve isteğin ana makine adına göre seçilir.

Bir siteler alan adı ayarlayana kadar site adresleri kapalıdır:

1. Yalnızca siteler için kullanılan bir alan adı seçin, asla uygulamanızın ya da API'nizin alan adını değil: oradaki bir site uygulamanın çerezlerini okuyabilir. Örneğin `sites.example.com` ya da kendine ait bir alan adı.
2. Sayfa portuna bir joker kayıt yönlendirin: `*.sites.example.com` ve `sites.example.com` sunucuya (ya da bunları 8790 portuna ileten tünelinize veya proxy'nize), joker bir sertifikayla. Cloudflare Tunnel arkasında, `http://api:8790` adresine giden tek bir genel giriş kuralı her adresi kapsar.
3. `CASAMA_SITES_ZONE=sites.example.com` ayarlayın ve API'yi yeniden başlatın.

| Ad                | Varsayılan            | Ne yapar                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (boş: siteler kapalı) | Siteler alan adı. Her site `https://<name>.<zone>` alır.            |
| `CASAMA_SITES_SERVER_IPV4` | (boş)     | Kişilerin kendi alan adlarını bağlarken çıplak bir alan adını (`example.com`) yönlendirdiği adres. |
| `CASAMA_SITES_SERVER_IPV6` | (boş)     | Aynısı, IPv6 için.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: çıplak bir alan adının kaydı sunucuyu gösterir ve alan adı `www` adresine yönlendirilir. `aname`: kişilerin DNS sağlayıcısı çıplak alan adında bir CNAME'i düzleştirir (ALIAS/ANAME) ve çıplak alan adı doğrudan sunulur. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare ve Google | Bağlı bir alan adının kayıtlarını kontrol etmek için kullanılan DNS-over-HTTPS çözümleyicileri, virgülle ayrılmış. |

`www`, `mail`, `api` adları ve sunucu için ayrılmış diğer adlar bir site tarafından alınamaz; bağlı alan adları için ayrılan, `d-` ile başlayıp ardından 16 karakter gelen adlar da alınamaz.

### Bağlı alan adları

Sunucunuz herhangi bir ana makine adı için sertifika oluşturabildiğinde kişiler bir siteyi kendi alan adlarına koyabilir. Birini seçin:

- **Kendi uç noktanız** (`CASAMA_SITES_OWN_EDGE=true`): yığının Caddy'si bir ad ilk kez açıldığında, API'ye (`http://api:8787/internal/tls-ask`) sorduktan sonra bir sertifika oluşturur; API yalnızca canlı bir site adresi ya da kanıtı olan bir alan adı ana makinesi için evet der. Aynı ayar Caddy'nin genel sitesini (`sites-edge-true.caddy`) de açar, böylece bu, siteler alan adınızın adreslerini de sunar. 80 ve 443 portlarının Caddy'ye bir tünel üzerinden değil doğrudan ulaşması gerekir. Kişiler `CASAMA_SITES_SERVER_IPV4`/`IPV6` adresine bir `A`/`AAAA` kaydı (ya da sayfa ana makinenize bir CNAME) ve alan adının kendilerine ait olduğunu kanıtlayan bir `TXT` kaydı ekler.
- **Cloudflare for SaaS** (üç `CASAMA_SITES_CF_*` ayarı): Cloudflare, siteler alan adınızın zone'undaki özel ana makine adları için sertifikaları oluşturur ve siz tünel kullanmaya devam edersiniz.

| Ad                      | Varsayılan   | Ne yapar                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: sertifikaları kendi Caddy'niz oluşturur (isteğe bağlı TLS).        |
| `CASAMA_SITES_CF_ZONE_ID` | (boş)   | Siteler alan adının, Cloudflare for SaaS açık olan Cloudflare zone'u.      |
| `CASAMA_SITES_CF_API_TOKEN` | (boş) | Yalnızca o zone üzerinde SSL and Certificates: Edit iznine sahip bir token.            |
| `CASAMA_SITES_CF_API_URL` | Cloudflare'in API'si | Yalnızca testler için.                                                 |

İkisi de yoksa **Kendi alan adınızı kullanın** sunulmaz. Casama üzerinden alan adı satın almak yalnızca Casama Cloud içindir ve bir kayıt kuruluşu hesabı kurmadıkça kendi barındırdığınız sunucularda kapalı kalır (depodaki `docs/DOMAINS-RUNBOOK.md` dosyasına bakın).

## Telemetri ve gözlemlenebilirlik

| Ad                           | Varsayılan                                   | Ne yapar                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on`, haftada bir anonim sayılar gönderir (aşağıya bakın).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Telemetrinin gittiği yer.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (`SENTRY_DSN` ayarlıysa Sentry, değilse `POSTHOG_API_KEY` ayarlıysa PostHog, o da değilse hiçbiri), `sentry`, `posthog` ya da `none`. |
| `SENTRY_DSN`                   | (boş)                                   | Sentry protokolünde bir DSN: sentry.io, kendi barındırdığınız Sentry ya da GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (boş)                                   | Hata raporları için (ve `PRODUCT_ANALYTICS=on` olduğunda ürün analitiği için) PostHog proje anahtarı.                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on`, ürün olaylarını ve günlük özetleri analitik aracınıza gönderir: PostHog, Google Analytics 4 ya da ikisi birden (Casama Cloud bunu açar). En az birinin anahtarları gerekir. Bundan çıkmayı seçen kişiler ve çalışma alanları atlanır. |
| `ANALYTICS_PROVIDERS`          | (anahtarı olan her sağlayıcı)                | Ürün olaylarını hangi sağlayıcıların alacağı: `posthog`, `ga4`, `posthog,ga4` ya da `none`. Anahtarları ayarlı her sağlayıcıyı kullanmak için boş bırakın. |
| `GA4_MEASUREMENT_ID`           | (boş)                                   | Google Analytics 4 (ücretsiz): sunucu olayları için bir web veri akışının ölçüm kimliği (`G-…`).                       |
| `GA4_API_SECRET`               | (boş)                                   | O akış için bir Measurement Protocol API gizli anahtarı (Admin → Data streams → akış → Measurement Protocol API secrets). |
| `GA4_PROPERTY_ID`              | (boş)                                   | İsteğe bağlı. Sayısal GA4 mülk kimliği: aşağıdaki ayarla birlikte, silinen bir hesap GA4'ten de silinir.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (boş)                                   | Bu silmeler için o mülkte Editor yetkisi olan bir Google service account'unun JSON anahtarı.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | Analitik ve hata olaylarındaki `environment` etiketi: `production`, `staging` ya da `development`.                       |
| `INTERNAL_EMAILS`              | (boş)                                   | Kendi hesaplarınızın ve test hesaplarınızın virgülle ayrılmış e-posta adresleri. Bunların olayları dahili olarak işaretlenir (PostHog'da `is_internal`, Google Analytics'te `traffic_type=internal`), böylece onları filtreleyebilirsiniz. Adresler bu hizmetlerin hiçbirine asla gönderilmez. |
| `INTERNAL_EMAIL_DOMAINS`       | (boş)                                   | Aynısı, alan adlarının tamamı için (`example.com`). Eşleşme büyük/küçük harfe duyarlı değildir.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (boş)                                   | İsteğe bağlı. Person yazma kapsamı olan bir PostHog kişisel API anahtarı: bir hesap silindiğinde PostHog'daki kişisi ve olayları da silinir. |
| `POSTHOG_PROJECT_ID`           | (boş)                                   | Yukarıdaki anahtarın ait olduğu PostHog projesi.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | Kişi silme için PostHog'un uygulama adresi (bölgeniz ya da kendi barındırdığınız adres).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | Başka bir bölge ya da kendi barındırdığınız bir PostHog için PostHog'un veri alma adresi.                                               |
| `LOG_LEVEL`                    | `info`                                    | API ve worker'ın günlük ayrıntı düzeyi: `debug`, `info`, `warn` ya da `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (boş)                                   | İzleri bir OpenTelemetry toplayıcısına gönderin.                                                                           |
| `LANGFUSE_BASE_URL`            | (boş)                                   | Langfuse adresi. Üç Langfuse ayarı da varsa çalışmalar LLM izleri gönderir (çalışma alanları bundan çıkabilir).                   |
| `LANGFUSE_PUBLIC_KEY`          | (boş)                                   | Langfuse herkese açık anahtarı.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (boş)                                   | Langfuse gizli anahtarı.                                                                                                 |
| `METRICS_TOKEN`                | Otomatik oluşturulur                                 | `/metrics` adresindeki Prometheus metrikleri için bearer token. Bu olmadan `/metrics` üretimde kapalıdır.                     |

**Telemetri**, siz açmadıkça kapalıdır. `TELEMETRY=on` ile worker haftada bir rastgele bir sunucu kimliği, Casama sürümü ve iki sayı gönderir: son 7 gündeki aktif botlar ve kullanıcılar. Başka hiçbir şey göndermez: ad, e-posta, içerik, anahtar ya da adres yok.

**Ürün analitiği** yalnızca sizin yönlendirdiğiniz yere gider. Her sağlayıcı anahtarları ayarlandığında açılır; `ANALYTICS_PROVIDERS` tek satırda bunlar arasından seçim yapar (örneğin yalnızca Google Analytics kullanmak için `ga4` ya da anahtarları korurken hepsini durdurmak için `none`). GA4 yalnızca bir kişiye bağlı olayları alır: çalışma alanı düzeyindeki olaylar ve günlük özetler PostHog'da kalır. Kendi derlediğiniz uygulamalar yalnızca `client/config/telemetry.json` dosyaları bir sağlayıcı belirtiyorsa analitik gönderir (istemci README dosyasına bakın).

**Hata raporları** gönderilmeden önce temizlenir: istek gövdeleri, başlıklar, çerezler ve kullanıcılar çıkarılır, gizli anahtara benzeyen değerler ve e-postalar karartılır. Kendi derlediğiniz uygulamalar, `client/config/telemetry.json` içinde `CRASHLYTICS_ENABLED=true` ile kendi Firebase Crashlytics'inize de rapor gönderebilir (iOS, Android ve macOS); bu, uygulamanın "Kullanım verilerini ve kilitlenme raporlarını paylaş" anahtarını izler.

### Hangi kilitlenme raporlayıcısı çalışır

Bir uygulama aynı anda tek bir kilitlenme raporlayıcısı çalıştırır (D-417): Sentry, Firebase Crashlytics ya da PostHog hata izleme veya hiçbiri. Aynı anda iki tane, yerel kilitlenme sinyalleri için çekişir ve aynı kilitlenmeyi iki panele böler. Uygulamalarınızın derlemesi neleri çalıştırabileceklerine karar verir: Sentry için `SENTRY_DSN`, PostHog için `POSTHOG_API_KEY` gerekir; Crashlytics için `CRASHLYTICS_ENABLED=true` ve bir Firebase projesi gerekir ve yalnızca iOS, Android ve macOS'ta çalışır; `ERROR_REPORTING=none` ise hepsini devre dışı bırakır.

Hangisinin çalışacağını yeni bir derleme olmadan, Yönetici → Uygulama ayarları altındaki uzak uygulama ayarlarından değiştirebilirsiniz ([Uzak uygulama ayarları](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Anahtarlar `default` ve `ios`, `android`, `macos`, `windows`, `linux` ve `web` platformlarıdır; değerler `sentry`, `crashlytics`, `posthog` ya da `none`. Her açılışta, herhangi bir raporlayıcı başlamadan önce uygulama şunu seçer:

1. son kontrolünde kaydettiği ayarlardan bu platformun değeri, yoksa `default`;
2. bu ayarlı değilse ya da derleme bunu bu platformda çalıştıramıyorsa, derlemenin kendi `ERROR_REPORTING` değeri (`auto`, DSN varsa Sentry, yoksa anahtar varsa PostHog demektir);
3. derleme onu da çalıştıramıyorsa hiçbiri.

`none` kilitlenme raporlarını her zaman kapatır. Bir değişiklik bir uygulamaya yarım saat içinde ulaşır ve uygulama bir sonraki açılışında geçerli olur; ayarı bilmeyen uygulamalar onu yok sayar. "Kullanım verilerini ve kilitlenme raporlarını paylaş" anahtarı seçilen raporlayıcıyı yine de kapatır. PostHog'un ürün analitiği bu ayara bağlı değildir. Resmî derlemeler, ayarlandıkları her raporlayıcıya kilitlenme sembollerini yükler (scripts/upload-symbols.sh), böylece bir geçiş kilitlenmeleri hiçbir zaman okunamaz bırakmaz. Destek ayrıntıları (Ayarlar → Yardım) kullanılan raporlayıcıyı gösterir.

## Yedeklemeler ve uyarılar

Bunları sunucu değil, isteğe bağlı `backup` ve `monitoring` profilleri okur. İşletim sayfasında açıklanırlar.

| Ad | Ne yapar |
| --- | --- |
| `CASAMA_BACKUPS` | `--backups` ile kurduğunuzda `on` olur; böylece yükleyiciyi yeniden çalıştırmak `backup` profilini korur. |
| `BACKUP_*` | `backup` konteynerinin nereye ve ne zaman yükleme yaptığı. [Sunucu dışı yedeklemeler](/self-hosting/operations#off-site-backups) bölümüne bakın. |
| `ALERT_EMAIL` | Alertmanager'ın yukarıdaki SMTP ayarları üzerinden uyarıları e-postayla gönderdiği yer. [Uyarılar](/self-hosting/operations#alerts) bölümüne bakın. |
| `CASAMA_BACKUP_RECIPIENTS` | `casama selfhost backup` tarafından `.env` dosyasından değil, kabuğunuzdan okunur: `--encrypt` için age alıcıları. |

## Gizli anahtar deposu

Botların adlandırılmış gizli anahtarları varsayılan olarak veritabanınızdaki Supabase Vault'ta durur. Bir çalışma alanı yöneticisi bunları bunun yerine çalışma alanı ayarları → **Gizli anahtarların saklandığı yer** altında, bir makine kimliğinin istemci kimliği ve gizli anahtarıyla Infisical'da tutabilir. Bunun için bir sunucu ayarı yoktur. Casama'nın diğer kimlik bilgileri (model anahtarları, bağlantı tokenları) her iki durumda da Vault'ta kalır.

## Şifreleme anahtarları

Bekleyen veri şifrelemesi, Postgres'teki mesaj içeriğini, çalışma olaylarını, anıları, özetleri, talep metinlerini, sayfaları ve bilgileri mühürler. Varsayılan olarak kapalıdır ve sunucunun bir anahtarı olduğunda her çalışma alanı için sahipleri tarafından açılır.

| Ad                               | Varsayılan         | Ne yapar                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (otomatik oluşturulur)     | Çalışma alanı anahtarlarını saran sunucu anahtarı: 32 bayt, base64. KMS ayarlı değilse `install.sh` bir tane oluşturur; yedekleyin. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (boş)         | Döndürme sırasında eski anahtarlar, virgülle ayrılmış.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (boş)         | Bunun yerine AWS KMS kullanın: anahtarın kimliği ya da ARN'si.                                                                       |
| `CONTENT_KMS_REGION`               | (boş)         | KMS anahtarının bölgesi.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (boş)         | KMS için AWS kimlik bilgileri.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (boş)         | KMS için AWS kimlik bilgileri.                                                                                        |
| `AWS_SESSION_TOKEN`                | (boş)         | Geçici kimlik bilgileri için isteğe bağlı oturum tokenı.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (kapalı)    | `on`, sağlık verilerini yalnızca bekleyen veri şifrelemesi açık olan çalışma alanları için saklar.                                         |

::: danger Anahtarı yedekleyin
Anahtar olmadan şifrelenmiş içerik okunamaz. Bir kopyasını sunucudan başka bir yerde tutun.
:::

**Sunucu anahtarını döndürün:**

1. `openssl rand -base64 32` ile yeni bir anahtar oluşturun.
2. Mevcut değeri `CONTENT_ENCRYPTION_KEY_PREVIOUS` içine taşıyın ve yeni anahtarı `CONTENT_ENCRYPTION_KEY` içine yazın.
3. `casama selfhost up` komutunu çalıştırın.
4. En az bir saat bekleyin. Worker'ın saatlik bakımı, hâlâ eski sunucu anahtarını kullanan her çalışma alanı anahtarını yeniden sarar. Sahipler kendi çalışma alanlarını çalışma alanı ayarlarından hemen de döndürebilir.
5. `CONTENT_ENCRYPTION_KEY_PREVIOUS` değerini kaldırın ve `casama selfhost up` komutunu yeniden çalıştırın.

Döndürme, çalışma alanı anahtarlarını ve kişilerin Hakkınızda anahtarlarını yeniden sarar; satırları yeniden yazmaz. Arama mühürlü metnin içine bakamaz: hafıza ve bilgi araması yalnızca şifrelenmeden kalan embedding'leri kullanır.

**Veritabanı sızdıysa:** sunucu anahtarını döndürmek yeterli değildir, çünkü veritabanının bir kopyası ve eski sunucu anahtarı eski veri anahtarlarını yine açar. Veri anahtarlarını da değiştirin:

1. Sunucu anahtarını yukarıdaki gibi döndürün.
2. Sunucu sahibi olarak `POST /v1/admin/encryption/replace-keys` çağrısını yapın. Bu, her çalışma alanının veri anahtarını ve her kişinin Hakkınızda anahtarını değiştirir. Bir çalışma alanı sahibi aynısını tek bir çalışma alanı için `POST /v1/orgs/{id}/encryption/replace-key` ile yapabilir.
3. Worker her satırı arka planda, sütun başına dakikada 500 satır olarak yeni anahtarlarla yeniden şifreler. Satırların şifresi Postgres'te değil, her zaman sunucuda çözülür ve yeniden şifrelenir; satırlar tüm bu süre boyunca normal şekilde okunmaya devam eder. Çalışma alanının şifreleme durumu, bu iş bitene kadar `rekeying: true` gösterir.
4. Eski bir anahtar, son satırı taşındıktan 15 dakika sonra, veritabanında hiçbir yerde onunla şifrelenmiş bir değer kalmadığında silinir.

Sızan kopyadaki içerik, ona sahip olan herkes için okunabilir kalır; anahtarları değiştirmek o andan sonraki her şeyi korur.

## Denetim günlüğü iletme ve kurumsal özellikler

SAML çoklu oturum açma, denetim günlüğü dışa aktarma ve denetim günlüğü iletme, bunları içeren bir işletme lisansı gerektirir (yıllık lisanslar çoklu oturum açmayı ve denetim iletmeyi ekler). Anahtar `CASAMA_LICENSE_KEY` içine yazılır ya da uygulamada girilir; [Lisanslar](/self-hosting/licenses) sayfasına bakın. [Denetim günlüğü iletme](/self-hosting/operations#audit-log-forwarding) bölümüne bakın.

## Gizlilik ve saklama

| Ad                           | Varsayılan   | Ne yapar                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Hesap silme isteği ile kalıcı silme arasındaki gün sayısı (0 ile 30 arası).                                            |

Silinen hesaplar, yalnızca kendilerine ait çalışma alanları ve bilgisayar snapshot'larıyla birlikte kalıcı olarak silinir. Çalışma olayları her çalışma alanının saklama ayarına göre tutulur (varsayılan 180 gün). [Gizlilik](/guide/privacy) sayfasına bakın.

## Gelişmiş ayarlar

Sunucu ve supervisor bunları okur, ama paketle gelen compose dosyası bunları iletmez. Bunları kurulum klasörünüzdeki compose dosyasında servisin `environment:` kısmına ekleyin. Bir güncelleme bu dosyayı değiştirir, bu yüzden değişikliklerinizi not edin. API ve worker en üstteki `x-casama` bloğunu paylaşır:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Ardından değeri `.env` dosyasında ayarlayın ve `casama selfhost up` komutunu çalıştırın. Bir güncelleme compose dosyasını değiştirir, bu yüzden düzenlemenizi sonrasında yeniden uygulayın.

**API ve worker:**

| Ad                       | Varsayılan             | Ne yapar                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | Masaüstü yardımcı uygulaması üzerinden kişilerin kendi makinelerini bot bilgisayarı olarak kullanma.                         |
| `EMBEDDINGS`               | `auto`              | `auto`, çalışma alanının OpenAI anahtarı varsa anıların embedding'lerini onunla oluşturur; `none` yalnızca tam metin araması kullanır. |
| `AI_GATEWAY_PROVIDERS`     | (tümü)               | AI Gateway'i bazı sağlayıcılarla sınırlayın, virgülle ayrılmış: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (boş)             | `{trace_id}` içeren bir iz görüntüleyici bağlantısı; çalışma zaman çizelgelerinde gösterilir.                          |
| `TURN_TLS_PORT`            | (boş)             | Bu portta bir `turns:` adresi de sunar. Paketle gelen aktarıcı TLS sunmaz.              |
| `CONTENT_KMS_ENDPOINT`     | (AWS'ninki)             | Özel bir KMS uç noktası, örneğin bir VPC uç noktası.                                            |
| `MODEL_PRICES_URL`         | OpenRouter'ın model listesi | Çalışmalarda ve bütçelerde gösterilen maliyet için worker'ın model fiyatlarını günde bir kez okuduğu yer. `off` yalnızca yerleşik tabloyu kullanır. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | Canlı aramalar için Gemini Live modeli (bir çalışma alanının Google AI anahtarı olduğunda kullanılır).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Canlı bir aramanın ne zaman kırpıldığı: konuşma tetikleyiciyi geçtiğinde, hedef kalana kadar en eski turları çıkarılır. İki yönlü konuşma dakikada yaklaşık 1.500 tokendır, bu yüzden varsayılanlar yaklaşık beş dakikalık konuşmadan sonra kırpar ve son iki dakikayı tutar. Gemini Live her turu o ana kadarki aramanın tamamı için faturalandırır; bu yüzden düşük sayılar uzun aramaları ucuzlatır, yüksek sayılar ise botun aramanın daha fazlasını hatırlamasını sağlar. Botun talimatları ve araçları sayılmaz; her durumda her turla birlikte gönderilirler. İkisi de en az `1000` olmalı ve hedef tetikleyicinin altında kalmalıdır. |
| `PDF_CHROMIUM_PATH`        | (boş: PDF dışa aktarma kapalı) | API'nin kendi imajındaki bir Chromium ikili dosyası; `PDF_RENDERER_URL` boş olduğunda kullanılır. Chromium normal bir konteynerde sandbox'ını koruyamaz, bu yüzden [yardımcı konteyneri](#page-pdfs) tercih edin. |
| `COMPOSIO_WEBHOOK_SECRET`  | (boş)             | `<PUBLIC_API_URL>/hooks/composio` adresine yapılan bir Composio webhook aboneliğinin imzalama gizli anahtarı. Bununla, Composio'ya bağlı uygulamalardaki yeni e-postalar ve takvim değişiklikleri bir botun bilgilendirme taramasını erken başlatır; bu olmadan taramalar programlarını korur. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (boş: bir bot tokenı yapıştırın) | Botları Slack çalışma alanlarına tek tıkla kurmak için size ait bir Slack uygulaması (manifest `infra/slack/` içinde). Bunlar olmadan kişiler Slack'i bir bot tokenıyla bağlar. [Sohbet uygulamaları](/guide/chat-apps) sayfasına bakın. |

**Supervisor:**

| Ad                   | Varsayılan         | Ne yapar                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | Her yeni bilgisayar için CPU sayısı.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | Makinede boş CPU varken bir bilgisayarın kullanabileceği CPU sayısı; meşgul bir makinedeki payı yine boyutuna göre belirlenir. |
| `DEFAULT_PROVIDER`     | `docker`        | Varsayılanı isteyen bilgisayarlar için sağlayıcı. [Bilgisayar sağlayıcıları](/self-hosting/computers) sayfasına bakın. |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Son izleyici ayrıldıktan sonra canlı görünüm yayıncısının ne kadar süre çalışmaya devam ettiği.               |
| `OBJECT_STORE`, `S3_*` | Dosya sistemi      | [Nesne depolama](#object-storage) bölümüne bakın.                                                    |
| Sağlayıcı ayarları      | (yok)          | [Bilgisayar sağlayıcıları](/self-hosting/computers) sayfasına bakın.                                        |

**Çıkış proxy'si:**

| Ad                    | Varsayılan   | Ne yapar                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (boş)   | Yerleşik özel aralıklara ek olarak bilgisayarlar için engellenecek başka adres aralıkları. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | `EGRESS_ABUSE=on` ile: bir bilgisayarın tek bir ana makineye dakikada açabileceği yeni bağlantı sayısı. Bu aşılırsa proxy 429 (`X-Casama-Egress: flood`) ile yanıt verir ve bir taşma bildirir; bir saat içinde üç taşma çalışma alanını askıya alır. `0` bunu kapatır. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | `EGRESS_ABUSE=on` ile: her bilgisayarın Mbit/s cinsinden yükleme üst sınırı, yaklaşık bir dakikalık ortalama (10 saniyelik bir ani yükleme tam hızda geçer). Bu aşılırsa proxy bağlantıyı kesmek yerine bilgisayardan daha yavaş okur. İndirmeler sınırlanmaz. `0` bunu kapatır. |

**Yalnızca test ve geliştirme için.** Sunucu ayrıca onu sahte hizmetlere yönlendiren ya da model çağrılarını kaydeden adları da okur. Bunları gerçek bir sunucuda asla ayarlamayın: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` ve `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` ile supervisor'ın `EGRESS_PROXY_PORT` ve `NAME_PREFIX` değerleri imajların içinde ya da Compose tarafından ayarlanır; bunlara dokunmayın.

## İlgili

- [Kendi sunucunuzda barındırma](/self-hosting/)
- [İşletim](/self-hosting/operations)
- [Bilgisayar sağlayıcıları](/self-hosting/computers)
- [Sorun giderme](/self-hosting/troubleshooting)
- [Gizlilik](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access)
