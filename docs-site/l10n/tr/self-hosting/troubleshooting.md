# Sorun giderme

Kendi Casama sunucunuzu çalıştırırken karşılaşabileceğiniz sorunlar; her biri belirti, neden ve çözüm olarak. Çoğu aynı iki komutla başlar:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Sunucu sahipleri her servisin sağlığını Ayarlar → yönetici konsolu altında da kontrol edebilir.

## Lisans

### "license_required"

**Neden:** Sunucunun henüz lisansı yok, bu yüzden kurulum modunda.

**Çözüm:** Kişisel lisans almak için sunucuya bağlı uygulamada Casama hesabınızla giriş yapın ya da bir işletme anahtarı girin. Kişisel lisans için sunucuda `casama selfhost license personal` komutunu çalıştırın. [Lisanslar](/self-hosting/licenses) sayfasına bakın.

### "license_expired"

**Neden:** Lisansın süresi 14 günden daha önce doldu, bu yüzden yeni bot çalışmaları durur. Verileriniz okumak, dışa aktarmak ve yedeklemek için hâlâ orada.

**Çözüm:** Kişisel ya da deneme anahtarının yenilenebilmesi için sunucunun `api.casama.ai` adresine ulaşabildiğinden emin olun ya da yeni bir anahtar girin.

### "license_seats"

**Neden:** Bir üye daha eklemek daha fazla koltuk gerektirir. Kişisel lisansta tek üye vardır.

**Çözüm:** Yeterli koltuğu olan bir [işletme lisansı](/self-hosting/licenses#business) alın ya da bir üyeyi çıkarın.

### Lisans yenilenmeyi bıraktı

**Neden:** Sunucu `api.casama.ai` adresine ulaşamıyor ya da lisans taşındı: başka bir bilgisayarda kişisel lisans için giriş yaptınız.

**Çözüm:** Giden HTTPS bağlantısını kontrol edin. Bu sunucuyu yeniden kullanmak için üzerinde kişisel lisans alın; lisans geri taşınır.

## Kurulum

### "Docker çalışmıyor (ya da bu kullanıcı onu kullanamıyor)"

**Neden:** Docker daemon çalışmıyor ya da kullanıcınızın onu kullanma izni yok.

**Çözüm:** Docker'ı başlatın (`sudo systemctl start docker` ya da Docker Desktop'ı açın). Linux'ta kullanıcınızı `docker` grubuna ekleyin (`sudo usermod -aG docker $USER`), oturumu kapatıp yeniden açın ve kontrol etmek için `docker info` komutunu çalıştırın.

**Mac uygulamasının rehberli kurulumunda** (Casama'yı bu Mac'te kur), Docker adımı `docker info` yanıt verene kadar bekler. Bir dakikadan uzun beklerse:

- Menü çubuğunda Docker'ın balinasını arayın. Balina hareket etmeyi durdurduğunda Docker hazırdır.
- Docker sizden koşullarını kabul etmenizi isteyen bir pencere gösteriyorsa önce onu tamamlayın. Docker'a giriş yapmak isteğe bağlıdır.
- Terminal'de `docker info` komutunu çalıştırın. Bir sunucu sürümü yazdırırsa uygulamada **Tekrar kontrol et**'e basın. Bir hata yazdırırsa Docker'dan menüsü üzerinden çıkın, yeniden açın ve balinayı bekleyin.
- OrbStack ve Colima da çalışır: onları başlatın ve `docker info` komutunun yanıt verdiğinden emin olun.

### "Docker Compose v2 gerekli"

**Neden:** Yalnızca eski `docker-compose` (v1) kurulu ya da hiç Compose yok.

**Çözüm:** `docker compose version` çalışacak şekilde Docker Compose eklentisini kurun, ardından yükleyiciyi yeniden çalıştırın.

### "İmajlar çekilemedi"

**Neden:** İnternet erişimi yok ya da registry anonim çekmelere hız sınırı uyguladı. Supabase'in imajları, aynı anda yalnızca birkaç anonim çekmeye izin veren `public.ecr.aws` adresinden gelir. Yükleyici zaten aynı anda iki imaj çeker ve beş kez yeniden dener.

**Çözüm:** Birkaç dakika bekleyin ve kurulumu yeniden çalıştırın. İndirmesi biten imajlar korunur.

### "Warning: less than 8 GB of memory" (8 GB'tan az bellek uyarısı)

**Neden:** Makinenin belleği, Casama'nın birkaç bilgisayar için ihtiyaç duyduğundan az.

**Çözüm:** Kurulum devam eder ama bilgisayarlar başlamayabilir. Daha büyük bir makine kullanın, `COMPUTER_MEMORY_MB` değerini düşürün ya da bilgisayarları başka bir yerde çalıştırın ([Bilgisayar sağlayıcıları](/self-hosting/computers) sayfasına bakın).

### "API hazır hale gelmedi"

**Neden:** Yığındaki bir şey üç dakika içinde başlayamadı. Olağan şüpheliler: `migrate` servisi, Supabase Auth ya da hatalı bir ayar yüzünden çöken API.

**Çözüm:**

1. Hangi servislerin çalışmadığını kontrol edin: `casama selfhost status`.
2. Günlüklerini okuyun: `casama selfhost logs migrate api auth`.
3. `api` günlüğünde `Invalid environment: <NAME>: ...` görünüyorsa o ayarı `.env` içinde düzeltin ve `casama selfhost up` komutunu çalıştırın.
4. `migrate` günlüğünde `Auth/Realtime schemas did not appear` görünüyorsa sonraki maddeye bakın.

### Geçişler bekliyor, ardından "Auth/Realtime schemas did not appear" ile başarısız oluyor

**Neden:** `migrate`, Casama'nın geçişlerini uygulamadan önce Supabase Auth ve Realtime'ın veritabanı şemalarını oluşturmasını dört dakikaya kadar bekler. Auth ya da Realtime sürekli çöküyorsa şemalar hiç oluşmaz.

**Çözüm:** `casama selfhost logs auth realtime` çıktısını okuyun ve bildirdikleri sorunu düzeltin (sonraki madde en yaygın olanı anlatır). Ardından `casama selfhost up` komutunu çalıştırın; `migrate` yeniden çalışır ve yalnızca henüz uygulamadığı geçişleri uygular (`public.casama_migrations` içinde takip edilir).

### Supabase Auth başlamıyor

**Belirti:** `auth` sürekli yeniden başlıyor; giriş bir ağ geçidi hatasıyla başarısız oluyor.

**Neden:** Genellikle şunlardan biri:

- `SIGNUP_HOOK_URI` düz bir `http://` adresi. Supabase Auth yalnızca `https://` kanca URL'lerini kabul eder (düz http yalnızca localhost ve `host.docker.internal` için) ve aksi halde kanca kapalı olsa bile başlamayı reddeder.
- `SAML_PRIVATE_KEY` PKCS#8 biçiminde. Auth, PKCS#1 gerektirir. Kasım 2026'dan önceki yükleyiciler PKCS#8 yazıyordu.

**Çözüm:** `./install.sh` komutunu yeniden çalıştırın: SAML anahtarını dönüştürür ve `.env` dosyasının geri kalanına dokunmaz. `SIGNUP_HOOK_URI` değerini boş bırakın (yükleyici doldurur) ya da `https://<your domain>/hooks/auth/before-user-created` yapın. Ardından `casama selfhost up` komutunu çalıştırın.

### Yükleyiciyi `--domain` ile yeniden çalıştırdım ama adres değişmedi

**Neden:** `.env` varsa yükleyici onu korur. `--domain`, `--local` ve `--http-port` yalnızca ilk çalıştırmada geçerlidir.

**Çözüm:** `.env` içindeki adres ayarlarını kendiniz düzenleyin. [Temel ayarlar ve URL'ler](/self-hosting/configuration#core-and-urls) bölümüne bakın.

### Caddy sertifika alamıyor

**Belirti:** Tarayıcı bir TLS hatası gösteriyor; `casama selfhost logs caddy` ACME hataları gösteriyor.

**Neden:** Alan adı henüz sunucuyu göstermiyor ya da 80 ve 443 portlarına internetten ulaşılamıyor.

**Çözüm:** DNS kaydını (`dig +short casama.example.com`) ve güvenlik duvarınızı kontrol edin, ardından `docker compose --env-file .env --env-file images.env restart caddy` komutunu çalıştırın. TLS'yi sonlandıran başka bir proxy'nin arkasındaysanız `CASAMA_SITE=:80` ayarlayın ([Başka bir proxy'nin arkasında](/self-hosting/configuration#behind-another-proxy) bölümüne bakın).

## Sağlık kontrolleri

### Kök sayfa "Casama is running" diyor ama uygulama giriş yapamıyor

**Neden:** Bu not, Caddy'nin çalıştığı ama web uygulamasının kurulu olmadığı anlamına gelir; yalnızca kök sayfaya yanıt verir. Diğer yollar gerçek durumu gösterir.

**Çözüm:** API'yi doğrudan kontrol edin:

```sh
curl -i https://casama.example.com/readyz
```

`"status":"ok"` ile `200`, API'nin ve veritabanının sorunsuz olduğu anlamına gelir. `"degraded"` ile `503`, API'nin veritabanına ulaşamadığı anlamına gelir: `casama selfhost logs db api` çıktısını kontrol edin. "Casama isn't ready yet" ile `502`, Caddy'nin o servise ulaşamadığı anlamına gelir.

## Giriş ve e-posta

### Onay ve giriş e-postaları hiç gelmiyor

**Neden:** Supabase Auth e-postayı yalnızca SMTP üzerinden gönderir ve yeni bir sunucuda SMTP yoktur. Yeni hesaplar otomatik olarak onaylanır (`EMAIL_AUTOCONFIRM=true`), bu yüzden parolalar çalışır ama e-postayla gönderilen giriş bağlantıları, kodlar ve parola sıfırlamaları çalışmaz.

**Çözüm:** `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` ve `SMTP_ADMIN_EMAIL` değerlerini ayarlayın ([E-posta](/self-hosting/configuration#email) bölümüne bakın), ardından `casama selfhost up` çalıştırın. Teslimat sorunlarını `casama selfhost logs auth` içinde kontrol edin.

### E-posta bağlantıları var olmayan bir sayfa açıyor

**Neden:** Eski compose dosyaları Auth'un bağlantılarını `<address>/verify` olarak oluşturuyordu, ama Auth `/auth/v1` altında sunulur. Ya da bağlantılar, web uygulamanızı beklerken API'nin adresine gidiyor.

**Çözüm:** Güncelleyin: paketle gelen compose dosyası artık bağlantıları `<address>/auth/v1/verify` adresine gönderir. Kişilerin bir bağlantıyı açtıktan sonra web uygulamanıza gelmesi için `AUTH_SITE_URL` değerini onun adresine ayarlayın ([E-posta](/self-hosting/configuration#email) bölümüne bakın), ardından `casama selfhost up` çalıştırın.

### Davetler e-posta göndermek yerine bir kod gösteriyor

**Neden:** Ne SMTP (`SMTP_HOST`) ne de Resend (`RESEND_API_KEY`) ayarlı, bu yüzden Casama e-posta gönderemiyor.

**Çözüm:** Kodu kişiyle paylaşın ya da SMTP ayarlarını (veya `RESEND_API_KEY`) ve `EMAIL_FROM` değerini ayarlayın, ardından yeniden başlatın.

### Her kayıt "limited to approved email addresses" mesajıyla reddediliyor

**Neden:** `SIGNUP_ALLOWED_EMAILS` o e-postayı ya da alan adını içermiyor. Hiç kimse kayıt olamıyorsa `AUTH_HOOK_SECRET` eksiktir ya da Auth ile API arasında farklıdır; geçerli bir gizli anahtar olmadan izin listesi herkesi reddeder.

**Çözüm:** Listeyi ve `SIGNUP_HOOK_ENABLED=true` ile `AUTH_HOOK_SECRET=v1,whsec_...` değerlerinin ayarlı olduğunu kontrol edin, ardından `casama selfhost up` çalıştırın.

### Kimsede yönetici konsolu yok

**Neden:** `INSTANCE_ADMIN_EMAILS` ayarlı değilse sunucu sahibi ilk hesaptır. Ayarlıysa yalnızca o e-postalar sahiptir.

**Çözüm:** `INSTANCE_ADMIN_EMAILS=you@example.com` ayarlayın ve `casama selfhost up` komutunu çalıştırın.

## Uygulama sunucuya ulaşamıyor

### Uygulamada ya da CLI'da "Bağlanılamıyor"

**Neden:** Uygulama ya da CLI yanlış adresi gösteriyor veya sunucuya o cihazdan ulaşılamıyor. `--local` sunucular yalnızca çalıştıkları makinede yanıt verir; ağınızdaki diğer cihazlardan ulaşmak için `--lan` ile kurun ([Yerel ağınızdan ulaşın](/self-hosting/server#reach-it-from-your-local-network-lan) bölümüne bakın).

**Çözüm:**

1. Uygulamada **Diğer seçenekler** → **Sunucu** çipine (ya da **Farklı bir sunucu kullan**'a) dokunun ve `https://` dahil adresi kontrol edin.
2. CLI'da `casama config` çıktısını kontrol edin ve `casama config --api-url <address>` ile ayarlayın.
3. Cihazdan bir tarayıcıda `<address>/healthz` adresini açın. `{"status":"ok"}` döndürmelidir.

### Başka bir alan adındaki web uygulaması CORS hataları alıyor

**Neden:** Üretimde API, tarayıcı çağrılarına yalnızca kendi herkese açık adresinden ve `CORS_ORIGINS` içindeki kaynaklardan izin verir.

**Çözüm:** Web uygulamasının kaynağını ekleyin, örneğin `CORS_ORIGINS=https://app.example.com`, ardından `casama selfhost up` çalıştırın. Yerel uygulamaların ve CLI'ın buna ihtiyacı yoktur.

### Botların sayfalarına giden bağlantılar `localhost:8790` adresini gösteriyor

**Neden:** Pages kendi kaynağından sunulur ve `CASAMA_PAGES_URL` varsayılan olarak `http://localhost:8790` değerindedir.

**Çözüm:** Pages'e `CASAMA_PAGES_SITE` ve `CASAMA_PAGES_URL` ile kendi alan adını verin ([Temel ayarlar ve URL'ler](/self-hosting/configuration#core-and-urls) bölümüne bakın).

### OAuth bağlantıları, barındırılan MCP ya da botlar arası çağrılar 502 veya web uygulamasını döndürüyor

**Neden:** Caddy, API'ye yalnızca kurulum klasörünüzdeki `Caddyfile` içinde `@api` eşleştiricisindeki yolları iletir; diğer her şey web uygulamasına gider. Eski Caddyfile'lar `/oauth/*` (uygulama bağlantılarının yönlendirme hedefi), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` ve `/telephony/*` yollarının bazılarını dışarıda bırakıyordu.

**Çözüm:** Güncelleyin (`casama selfhost update`) ya da eksik yolları `@api` eşleştiricisine kendiniz ekleyin, örneğin `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Ardından Caddy'yi yeniden başlatın: `docker compose --env-file .env --env-file images.env restart caddy`.

### Tünel arkasında giriş yapılmamış istekler "rate_limited" alıyor

**Neden:** Aynı makinedeki bir tünelin (örneğin Cloudflare Tunnel) arkasında her istek Caddy'ye tünelin adresinden ulaşır, bu yüzden giriş yapmamış tüm çağıranlar tek bir hız sınırını paylaşır.

**Çözüm:** `TRUSTED_CLIENT_IP_HEADER` değerini çağıranın gerçek adresini taşıyan başlığa ayarlayın (Cloudflare için `cf-connecting-ip`), ardından `casama selfhost up` çalıştırın.

## Bilgisayarlar

### Botlar bilgisayarları olmadığını söylüyor

**Neden:** API ya da worker supervisor'a ulaşamıyor veya supervisor yapılandırılmamış. Yönetici konsolu "Sandbox supervisor: Yapılandırılmadı" ya da sağlıksız gösteriyor.

**Çözüm:** `casama selfhost logs supervisor` çıktısını kontrol edin. Supervisor `SUPERVISOR_TOKEN` (16+ karakter), `COMPUTER_TOKEN_SECRET` ve `EGRESS_CONTROL_TOKEN` olmadan başlamayı reddeder; eksik otomatik ayarları eklemek için `./install.sh` komutunu yeniden çalıştırın. Günlükte `DEFAULT_PROVIDER=<name> isn't configured on this supervisor` görünüyorsa o sağlayıcının ayarlarını ekleyin ya da `DEFAULT_PROVIDER` değerini kaldırın.

### Bir bilgisayar başlamıyor

**Neden:** Yaygın olanlar:

- Bilgisayar imajı eksik. Kurulum masaüstüsüz imajı çeker; masaüstü imajını yalnızca `--with-desktop` ile çeker.
- `SANDBOX_RUNTIME=runsc` ayarlı ama gVisor kurulu değil ya da Docker'a kayıtlı değil.
- Ana makinenin belleği ya da diski dolu.

**Çözüm:**

1. İmajları kontrol edin: `docker images | grep computer-`. Masaüstü imajını `./install.sh --with-desktop` ile alın.
2. `docker info | grep -i runsc` çıktısını kontrol edin. Yoksa `SANDBOX_RUNTIME=` (boş) ayarlayıp `casama selfhost up` çalıştırın ya da gVisor'ı kurun.
3. `free -h` ve `df -h` çıktılarını ve supervisor'ın günlüklerini kontrol edin.

### "Bilgisayara ulaşılamadı"

**Neden:** API bir bilgisayara ulaşamadığında, örneğin bilgisayar durur, yeniden başlar ya da uyanırken veya supervisor çalışmıyorken, `computer_unavailable` ile `503` yanıtı verir. Masaüstü uygulaması bağlı olmayan kişisel bir bilgisayar ise bunun yerine `device_offline` ile `409` yanıtı verir.

**Çözüm:** Biraz bekleyip yeniden deneyin. Sürekli oluyorsa `casama selfhost logs supervisor` ve `docker ps --filter name=casama-c-` çıktılarını kontrol edin.

### Bir bilgisayar bir web sitesine ulaşamıyor

**Neden:** Çıkış proxy'si özel, loopback, link-local, CGNAT ve ayrılmış adresleri, ayrıca `EGRESS_BLOCKED_CIDRS` içindeki her şeyi engeller. HTTP dışı trafiğin (örneğin SSH) dışarı çıkış yolu yoktur.

**Çözüm:** Reddedilen her bağlantıyı günlüğe kaydeden `casama selfhost logs egress` çıktısını kontrol edin. Yerel ağınızdaki servislere bilgisayarlardan ulaşılamaması tasarım gereğidir; `OUTBOUND_ALLOW_CIDRS` yalnızca API ve worker için geçerlidir.

### Botlar ağımdaki Ollama'ya ya da başka bir servise ulaşamıyor

**Neden:** Siz izin vermedikçe sunucunun giden çağrıları özel adresleri engeller. Linux'ta `host.docker.internal` varsayılan olarak konteynerlerin içinde çözümlenmez.

**Çözüm:** `OUTBOUND_ALLOW_CIDRS` değerini ağa ayarlayın (örneğin `192.168.1.0/24`), `casama selfhost up` çalıştırın ve kimlik bilgisinin temel URL'sinde ana makinenin yerel ağ adresini kullanın.

### Eklentilerin sunucuları bilgisayarda başlamıyor

**Belirti:** Yerel (stdio) sunucuları olan bir eklentiyi kurmak başarısız oluyor ya da araçları hiç görünmüyor.

**Neden:** Eklenti sunucuları botun bilgisayarının içinde çalışır ve `computerd` tarafından başlatılır. Hâlâ güncellemenizden önceki bir imajda olan bir bilgisayarda onları çalıştıramayan eski bir `computerd` vardır. Eski imajlardan oluşturulan barındırılan şablonlarda ve snapshot'larda da aynı sorun vardır.

**Çözüm:** Bilgisayar imajlarının sunucunuzla eşleşmesi için `casama selfhost update` çalıştırın, ardından bilgisayarın uyuyup uyanmasını bekleyin ya da onu uygulamadan yeniden başlatın. Barındırılan sağlayıcılar için şablonlarınızı ya da snapshot'larınızı yeni imajlardan yeniden oluşturun.

### Birçok eski bilgisayar konteyneri hâlâ çalışıyor

**Neden:** Supervisor bilgisayarları Compose dışında oluşturur, bu yüzden `casama selfhost down` onlara dokunmaz. Worker boştaki bilgisayarları 5 dakika sonra durdurur, ama yalnızca kendisi çalışırken.

**Çözüm:** Yığını `casama selfhost up` ile yeniden başlatın. Onları görmek için: `docker ps --filter name=casama-c-`.

## Canlı görünüm

### Canlı görünüm "bağlanıyor" durumunda kalıyor

**Neden:** İzleyiciler bilgisayarın ekranına yalnızca 3478 portundaki TURN aktarıcısı üzerinden ulaşır. Bu port genellikle bir güvenlik duvarı tarafından engellenir ya da `TURN_PUBLIC_HOST` izleyicilerin ulaşamadığı bir ana makineyi gösterir (örneğin bir sunucuda `localhost`).

**Çözüm:**

1. Sunucunun güvenlik duvarında ve varsa bulut güvenlik grubunda 3478 portunu UDP ve TCP için açın.
2. `.env` içindeki `TURN_PUBLIC_HOST` değerinin izleyicinin cihazından sunucuya çözümlendiğini kontrol edin.
3. Yönetici konsolundaki "Canlı görünüm aktarıcısı" satırını ve `casama selfhost logs turn` çıktısını kontrol edin.
4. Bilgisayarın masaüstü imajını kullandığından emin olun.

Hem UDP'yi hem de 3478 portunu engelleyen ağlar canlı görünümü kullanamaz: paketle gelen aktarıcı 5349'da TLS sunmaz. Barındırılan sağlayıcılar için aktarıcının internetten erişilebilir olması gerekir.

### Evden uzaktayken canlı görünüm ekran görüntüleri gösteriyor

**Neden:** Sunucu kendi bilgisayarınızda ve ona Casama Link adresi üzerinden ulaştınız. Sunucunun aktarıcısı yönlendiricinizin arkasında durur, bu yüzden evden uzaktayken canlı video Plus ve üzeri planla gelen Casama Cloud'daki bir aktarıcı üzerinden geçer. Bu olmadan ekranı yaklaşık saniyede bir görürsünüz.

**Çözüm:**

1. `casama selfhost remote status` çalıştırın ya da **Ayarlar → Casama Link**'i açın. Bilgisayardan uzaktayken canlı görünümün dahil olup olmadığını söyler.
2. Dahilse ve yine de ekran görüntüleri görüyorsanız, `turn` konteynerinin aktarıcıya yönlendirmeye başlaması için yığını bir kez yeniden başlatın (`casama selfhost up`) ve `casama selfhost logs turn` içinde "forwarding port 3479" satırını kontrol edin.
3. Zaten yayın yapan bir botun bilgisayarı, birisi uzaktan ilk kez izlediğinde aktarıcıyla yeniden başlatılır. Canlı görünümü kapatıp yeniden açın.

## Uzaktan erişim (Casama Link)

Şununla başlayın:

```sh
casama selfhost remote status
```

Bir telefon isteğinin izlediği yolu uzak uçtan geriye doğru kontrol eder: Casama Cloud'daki sunucu kaydınız, bilgisayarınızdaki `connector` ve dış dünyanın gördüğü haliyle adres. Uygulamadaki Casama Link ekranı aynısını **Tekrar kontrol et** ile gösterir.

### "Önce bu sunucuda hesabınızı oluşturun"

**Neden:** Uzaktan erişim kayıtları kapatır ve bir hesap oluşturulana kadar ilk kayıt olan kişi sunucunun sahibi olur.

**Çözüm:** Bilgisayardaki uygulamayı açın, sunucunuzda kayıt olun, ardından uzaktan erişimi açın.

### "Sunucu çalışmıyor"

**Neden:** `remote on` önce sunucunun veritabanındaki hesapları kontrol eder ve yığın çalışmıyordur.

**Çözüm:** `casama selfhost up`, ardından yeniden deneyin.

### "Bu sunucunun zaten herkese açık bir adresi var"

**Neden:** Sunucunun `CASAMA_PUBLIC_URL` değeri bu makine olmayan bir `https://` adresidir: bir alan adı ya da size ait bir tünel. Casama Link adresleri böyle bir adresi olmayan sunucular içindir.

**Çözüm:** Sunucuya ulaşmak için yapılacak bir şey yok. Mağazalardan indirilen uygulamalarda bildirimler için `casama selfhost remote link` çalıştırın.

### "Bu Casama Cloud adres dağıtmıyor"

**Neden:** Sunucunun bağlandığı Casama Cloud (`CASAMA_CLOUD_URL`, `--cloud` ya da `https://api.casama.ai`) Casama Link adreslerini çalıştırmıyor.

**Çözüm:** Verdiğiniz adresi kontrol edin. Kendi çalıştırdığınız bir Casama Cloud için [Yalnızca Casama Cloud'un kullandığı ayarlar](/self-hosting/configuration#settings-only-casama-cloud-uses) altında listelenen `CASAMA_LINK_*` ayarları gerekir.

### "Bu sunucunun Casama Cloud anahtarı adres tutamıyor"

**Neden:** `CASAMA_CLOUD_KEY`, Casama Cloud'un Faturalandırma ekranında oluşturulmuş, bulut bilgisayarları ve krediler için bir anahtardır. `remote_access` kapsamı yoktur.

**Çözüm:** Bağlanarak alınan bir anahtar için `casama selfhost remote on --relink` çalıştırın. Bu eski anahtarın yerini alır; bulut bilgisayarlarını ve kredileri de korumak için dört kapsamın hepsine sahip tek bir anahtar kullanın. [Sunucu başına bir anahtar](/self-hosting/casama-link-cloud#_2-configure-your-server) bölümüne bakın.

### "Kodun süresi onaylanmadan doldu"

**Neden:** Bir bağlantı kodu 15 dakika geçerlidir.

**Çözüm:** Komutu yeniden çalıştırın (ya da yeniden **Telefonunuzda kullanın**'ı seçin) ve yeni kodu onaylayın. Kodu yalnızca Casama Cloud çalışma alanının sahibi ya da yöneticisi onaylayabilir.

### "Planınız 1 sunucu bağlar"

**Neden:** Casama Cloud çalışma alanı, planının izin verdiği kadar sunucuyu zaten bağlamış.

**Çözüm:** O çalışma alanında artık kullanmadığınız bir sunucuyu kaldırın (**Ayarlar → Faturalandırma**, ardından **Sunucuya göre ücretler, Casama Link sunucuları ve anahtarlar**, ardından **Bağlı sunucular**) ya da bu sunucuyu `casama selfhost remote on --relink` ile başka bir çalışma alanına bağlayın.

### Connector bağlı değil

**Belirti:** "Adres kuruldu ama bu sunucunun connector'ı henüz ona ulaşmadı" ya da uygulama "Bu ağ bağlantıyı engelliyor." diyor.

**Neden:** `connector` konteyneri Cloudflare'e giden 7844 portu üzerinden, TCP ve UDP ile ulaşır. Bir VPN, şirket ağı ya da katı bir güvenlik duvarı bunu sıklıkla engeller.

**Çözüm:**

1. `casama selfhost logs connector` neyi denediğini gösterir.
2. VPN'i kapatın ya da giden 7844 portuna izin verin ve bir dakika bekleyin.
3. Günlükler tünel gizli anahtarını beklediğini söylüyorsa `casama selfhost logs api` içinde `casama link:` satırlarını kontrol edin. API gizli anahtarı başlangıçta Casama Cloud'dan alır ve her saat kendini bildirir.

### "Connector çalışmıyor"

**Neden:** `connector` konteyneri yok; genellikle yığın `link` profili olmadan başlatıldığı için.

**Çözüm:** Onu `casama selfhost up` ile başlatın (uzaktan erişim açıkken profili ekler) ya da `./install.sh` komutunu yeniden çalıştırın. Düz Compose ile `--profile link` ekleyin.

### Connector bağlı ama adres yanıt vermiyor

**Neden:** Yeni bir adres bir dakika sürebilir. Bundan sonra sorun genellikle Caddy'nin ya da API'nin çalışmamasıdır.

**Çözüm:** `casama selfhost status`, ardından `casama selfhost logs caddy api`.

### "Bu sunucunun adresi değişti"

**Neden:** Casama Cloud sunucuya `.env` dosyasındakinden farklı bir adres verdi. Sunucu, giriş bağlantılarının ve webhook'larının kullanmadığı bir adres için tüneli çalıştırmaz.

**Çözüm:** Yığının yeni adresle kurulması için `casama selfhost remote on` komutunu yeniden çalıştırın.

### Telefon "Sunucunuz çevrimdışı" ya da "Casama sunucunuza ulaşılamıyor" diyor

**Neden:** "Sunucunuz çevrimdışı", Cloudflare'in yanıt verdiği ama adresin arkasındaki bilgisayarın yanıt vermediği anlamına gelir: bilgisayar uykuda, kapalı ya da internetsiz veya yığın çalışmıyor. "Casama sunucunuza ulaşılamıyor", hiçbir şeyin yanıt vermediği anlamına gelir; bu genellikle telefonun kendisi çevrimdışı olduğu içindir.

**Çözüm:** Bilgisayarı uyandırın ve `casama selfhost status` çıktısını kontrol edin. Uygulama her 10 saniyede bir yeniden kontrol eder ve kendiliğinden yeniden bağlanır. Mac'te Casama Link ekranında **Prize takılıyken bu Mac'i uyanık tut** seçeneğini açın.

### Bilgisayardaki uygulama, bunu açtıktan sonra oturumumu kapattı

**Neden:** Sunucunun kendi bilgisayarındaki uygulama yerel adresi kullanmaya devam etmelidir. Bunun için `.env` içinde `casama selfhost remote on` komutunun ayarladığı `CASAMA_LOCAL_URL` gerekir.

**Çözüm:** `CASAMA_LOCAL_URL` değerinin ayarlı olduğunu (örneğin `http://localhost:8080`) ve uygulamanın sunucusunun herkese açık adres değil bu adres olduğunu kontrol edin.

### Bildirimler telefona gelmiyor

**Neden:** Mağazalardaki uygulamalara yalnızca bağlı sunucular ulaşabilir ve yalnızca sunucunun kendi Firebase anahtarı yoksa: başka bir Firebase projesinden gelen bir `FCM_SERVICE_ACCOUNT` onlara ulaşamaz. Anahtarı Casama Cloud tarafından reddedilen bir sunucu, yeniden başlatılana kadar onun üzerinden göndermeyi bırakır.

**Çözüm:** Casama Link ekranını kontrol edin: orada **Özel bildirimler** sunuluyorsa bildirimler Casama Cloud üzerinden gider. `FCM_SERVICE_ACCOUNT` başka bir projenin anahtarını içeriyorsa onu boşaltın, `casama selfhost up` çalıştırın ve `casama selfhost logs worker` içinde `push relay` satırlarını kontrol edin.

### Uzaktan erişim Casama Cloud tarafından kapatıldı

**Neden:** Sunucu çalışma alanından kaldırıldı, anahtarı iptal edildi ya da adres bir bildirimden sonra askıya alındı.

**Çözüm:** `casama selfhost remote status` hangisi olduğunu söyler. Kaldırıldıysa ya da iptal edildiyse: `casama selfhost remote on --relink` çalıştırın. Askıya alındıysa: `security@casama.ai` adresine yazın.

## Yedeklemeler ve geri yüklemeler

### "age kurulu değil"

**Çözüm:** Yedeklemeyi ya da geri yüklemeyi çalıştıran makineye age kurun (`apt install age` ya da `brew install age`).

### "Bu yedek şifreli; age anahtar dosyanızla --identity verin"

**Çözüm:** Yedeğin şifrelendiği alıcılardan biriyle eşleşen özel anahtarla `casama selfhost restore <folder> --identity backup.key` komutunu çalıştırın. "age could not decrypt ... (wrong identity?)" mesajı anahtarın eşleşmediği anlamına gelir.

### `pg_restore` geri yükleme sırasında birçok uyarı yazdırıyor

**Neden:** Bazı veritabanı nesnelerinin sahibi Supabase'dir ve `pg_restore --clean` bunları kaldırıp yeniden oluşturamaz.

**Çözüm:** Gerek yok: veriler geri yüklendi. Yığın yeniden çalışınca giriş yaparak kontrol edin.

### Yeni bir makinede geri yükledikten sonra giriş ya da şifreli içerik başarısız oluyor

**Neden:** `restore`, `.env` dosyasını geri yüklemez. Yeni bir kurulum yeni anahtarlar oluşturdu, bu yüzden token'lar, JWT gizli anahtarı ya da `CONTENT_ENCRYPTION_KEY` artık verilerle eşleşmiyor.

**Çözüm:** Yedeğin `env` dosyasını `.env` olarak koyun, `./install.sh` komutunu çalıştırın (o dosyayı korur), ardından yeniden geri yükleyin. [Geri yükleme](/self-hosting/operations#restore) bölümüne bakın.

### Geri yüklemeden sonra Kitaplık'taki dosyalar eksik

**Neden:** `casama selfhost backup`, `library` birimini arşivlemez ve `restore`, zamanlanmış yedekleme konteynerinden gelen `library.tar.gz` dosyasını açmaz.

**Çözüm:** `library.tar.gz` dosyasını `library` birimine kendiniz çıkarın, örneğin onu bağlayan tek seferlik bir konteynerle. [Sunucunuzu yedekleyin](/self-hosting/operations#back-up-your-server) bölümüne bakın.

### "... içinde install.sh yok"

**Neden:** `casama selfhost` komutları kurulum klasörünüze ihtiyaç duyar. Önce `--dir` değerine, sonra `CASAMA_SELFHOST_DIR` değerine, sonra geçerli dizine bakarlar.

**Çözüm:** `--dir /path/to/casama` verin ya da `CASAMA_SELFHOST_DIR` ayarlayın.

## İlgili

- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Yapılandırma](/self-hosting/configuration)
- [İşletim](/self-hosting/operations)
- [Bilgisayar sağlayıcıları](/self-hosting/computers)
- [SSS](/faq)
