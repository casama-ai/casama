# Sunucunuzu işletme

Bu sayfa, çalışan bir Casama sunucusundaki günlük işleri anlatır: güncellemeler, yedeklemeler, izleme, günlükler, denetim günlüğü iletme ve ölçekleme. Komutlar, kurulumunuz için `docker compose` komutunu saran [Casama CLI](/develop/cli) aracını kullanır.

## Günlük komutlar

Bunları kurulum klasörünüzden çalıştırın ya da `--dir ~/casama` verin (veya `CASAMA_SELFHOST_DIR` ayarlayın).

| Görev          | Komut                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Durum        | `casama selfhost status`                                                      |
| Günlükler          | `casama selfhost logs -f` (api ve worker) ya da servisleri belirtin: `logs migrate supervisor` |
| Başlatma         | `casama selfhost up`                                                          |
| Durdurma          | `casama selfhost down` (veriler korunur)                                         |
| Güncelleme        | `casama selfhost update`                                                      |
| Lisans       | `casama selfhost license` ([Lisanslar](/self-hosting/licenses) sayfasına bakın)            |
| Yedekleme       | `casama selfhost backup --out /backups`                                       |
| Geri yükleme       | `casama selfhost restore /backups/<timestamp>`                                |
| Telefondan erişim  | `casama selfhost remote status` ([Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) sayfasına bakın) |

Tercih ederseniz çoğu düz Compose komutlarına karşılık gelir. Kurulum klasörünüzden çalıştırın:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` yığını durdurur ama çalışan bot bilgisayarlarına dokunmaz, çünkü supervisor bunları Compose dışında oluşturur. Bir sonraki `up` sonrasında worker, 5 dakika boşta kalan bilgisayarları arşivler ve durdurur.

::: danger Birimleri silmeyin
`docker compose down -v` veritabanını, bilgisayar arşivlerini ve sertifikaları siler. CLI hiçbir zaman `-v` vermez.
:::

## Sağlayıcı kullanımı

Sunucu sahipleri, sunucunun herhangi bir dönemde neye ne harcadığını görmek için **Admin → Costs** (maliyetler) sekmesini açabilir: hizmete göre, sunucunun kendi anahtarlarının her birine göre (değeri değil, ayarın adıyla gösterilir), uygulamaya ya da MCP sunucusuna göre, özelliğe, modele ve çalışma alanına göre; ayrıca bunu CSV olarak dışa aktarabilir. Sayılar ölçülen, sayılan, sabit ya da tahmini olarak işaretlenir; günler UTC'dir. Bir sağlayıcının kendi kullanımını bildirdiği yerde (OpenRouter bunu anahtar başına yapar) sekme o rakamı sunucununkinin yanında gösterir.

Sunucu sahipleri, sağlayıcı kotalarını, ön ödemeli bakiyeleri ve yenileme tarihlerini görmek için **Yönetici → Sağlayıcılar**'ı açabilir. Satın alınan kredileri ve yenileme tarihlerini kendi hesaplarınıza göre ayarlayın. Sayılan kullanım izleme kurulduğunda başlar; daha önce yapılan çağrıları geri getiremez.

**Bilinmiyor** değeri, kontrolün başarısız olduğu anlamına gelir. Sağlayıcının hâlâ kredisi olduğu anlamına gelmez. İzleme kimlik bilgisi olmayan bir sağlayıcının bakiye bildirebilmesi için önce kurulum gerekir. Kredi satın almak ve sağlayıcı planlarını değiştirmek, sağlayıcının faturalandırma sayfasında yapılan işlemler olmaya devam eder.

Kullanım okuyucuları, mümkün olan yerlerde ayrı izleme kimlik bilgileri kullanır:

| Sağlayıcı | Ayarlar |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | Mevcut `DEEPSEEK_SEARCH_API_KEY` |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Mevcut kayıt kuruluşu kimlik bilgileri |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Kimlik bilgilerini gizli anahtar deponuzda tutun. MapTiler service tokenları hesaba tam erişim verir; birini vermeden önce bu kapsamı göz önünde bulundurun. Google Maps izlemesi faturalandırılan tile yöntemini filtrelemelidir; oturum ya da görünüm alanı isteklerini saymak tile kullanımını olduğundan fazla gösterir. Okuyucu varsayılan olarak doğrulanmış `maps_api.tas.TileService.GetTileMedia` tile yöntemini kullanır.

`VENDOR_ALERT_EMAILS` değerini virgülle ayrılmış uyarı alıcılarına ayarlayın. Bu olmadan uyarılar `INSTANCE_ADMIN_EMAILS` adreslerine, o liste boşsa sunucudaki ilk hesaba gider. E-posta teslimi yapılandırılmış işlem e-postası göndericisini ve yedeğini kullanır. Sayımlar bu sunucu üzerinden yapılan çağrıları kapsar; Supabase Auth'un doğrudan yaptığı ZeptoMail gönderimleri hariçtir.

## Güncelleme

```sh
casama selfhost update
```

Yedek alır, yeni sürümün imajlarını çeker, veritabanı geçişlerini uygular, yeni sürümü başlatır ve sağlığını kontrol eder. Kontrol başarısız olursa daha önce çalıştırdığınız imajlara geri döner. [Güncellemeler ve geri alma](/self-hosting/updates) sayfasına bakın.

**Güncelleme sırasında kişiler neyi fark eder.** Çok az şey. API yeniden başlarken Caddy yeni istekleri bekletir (30 saniyeye kadar) ve API yanıt verdiğinde iletir; böylece uygulama hata göstermek yerine bir an bekler; yalnızca bu saniyelerde gönderilen 4 MiB üzerindeki bir yükleme başarısız olur. Durmakta olan API yanıtladığı isteklerin bitmesine izin verir (`API_DRAIN_SECONDS`) ve canlı görünümlere, terminallere, masaüstü uygulamalarına ve sesli aramalara yeniden başladığını bildirir; böylece kendiliğinden yeniden bağlanırlar. Worker her botun üzerinde olduğu adımı bitirir (`WORKER_DRAIN_SECONDS`) ve yeni worker her çalışmayı oradan devam ettirir. Kod altında değiştiğinde birini bekleyen bir çalışma, aynı sohbetteki yeni bir çalışma tarafından devralınır. Twilio üzerinden yapılan telefon aramaları API yeniden başladığında sona erer.

Notlar:

- Geçişler her başlangıçta tek seferlik `migrate` servisinde otomatik olarak, her biri bir kez ve sırayla çalışır. `public.casama_migrations` içinde takip edilirler.
- Çalışan bilgisayarlar başladıkları imajı korur. Uyku, bir bilgisayarın ana klasörünü arşivler ve konteynerini kaldırır; uyanma ise mevcut imajdan yeni bir konteyner oluşturur. Böylece her bilgisayar bir sonraki uyuyup uyanışında ya da yeniden başlayışında yeni imajı dosyaları, oturumları ve ayarlarıyla birlikte alır. İçerideki araçlar da (agent-browser, Playwright ve diğerleri) bu şekilde güncel kalır: imajlarda sabitlenirler ve yeni bir sürümle gelirler, asla çalışan bilgisayarların içindeki güncellemelerle değil. 5 dakika boyunca hiç boşta kalmayan bir bilgisayar, yeniden başlayana kadar eski imajı korur. Eski imajdaki hazır havuz bilgisayarları bir dakika içinde değiştirilir.
- Çalışmalar yeniden başlatmalardan etkilenmez. Bir onayı, bir anahtarı ya da devralmayı bekleyen çalışmalar güncellemeden sonra yeniden devam eder ve beklemede geçen süre çalışmanın 30 dakikalık sınırına sayılmaz. Kaydedilen adımları yeni kodla artık eşleşmeyen bir çalışma "Bu beklerken Casama güncellendi" mesajıyla sona erer. Worker durduğunda çalışmakta olan bir işlem körü körüne tekrarlanmaz: sorgular ve düşük riskli araçlar yeniden çalışır, diğer her şey bota çalışırken Casama'nın yeniden başladığını söyler, böylece bot önce kontrol eder. İş akışı bittikten iki dakika sonra hâlâ çalışıyor olarak işaretli olan bir çalışma başarısız olarak işaretlenir.
- Uzaktan erişim açıkken güncelleme `connector` servisini çalışır durumda tutar: `.env` dosyasından `CASAMA_REMOTE_ACCESS` değerini okur.

### İmajlar

Her sürüm imajlarını `images.env` içinde digest ile sabitler. İmajlar herkese açıktır, cosign ile imzalanmıştır, `linux/amd64` ve `linux/arm64` için derlenmiştir ve registry girişi gerektirmez:

| İmaj | Nedir |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | API ve worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | Sandbox supervisor (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Veritabanı geçişleri (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | Bilgisayarların internete giden tek yolu |
| `ghcr.io/casama-ai/turn` | Canlı görünüm aktarıcısı |
| `ghcr.io/casama-ai/connector` | Casama Link'in connector'ı (uzaktan erişim) |
| `ghcr.io/casama-ai/backup` | Zamanlanmış yedekleme konteyneri |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Bot bilgisayarları |

Her biri sürümün versiyonuyla (örneğin `2026.11.26-c20edba`) ve `latest` ile etiketlenir.

## Sunucunuzu yedekleyin

```sh
casama selfhost backup --out /backups
```

Her çalıştırma, zaman damgalı bir klasör yazar; örneğin `/backups/2026-11-11T09-30-00`. İçinde şunlar bulunur:

| Dosya              | İçerik                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | Veritabanının tamamı (`pg_dump` özel biçimi)                    |
| `objects.tar.gz`  | `objects` birimindeki bilgisayar arşivleri ve kontrol noktaları     |
| `library.tar.gz`  | `library` biriminden Kitaplık'ta saklanan dosyalar ile sohbetlerdeki resimler, videolar ve sesler (boşsa dahil edilmez) |
| `env`             | Tüm anahtarlarıyla birlikte `.env` dosyasının bir kopyası                               |
| `vault-key`       | Veritabanının Vault kök anahtarı. Dökümdeki kayıtlı gizli değerler (model anahtarları, uygulama oturumları) bu olmadan başka bir makinede okunamaz |

`--out` varsayılan olarak geçerli dizindeki `casama-backups` klasörüdür. S3 nesne depolamayla arşivler yalnızca yerel birimleri kapsar, bu yüzden bucket'ı sağlayıcınızın araçlarıyla yedekleyin.

`library.tar.gz`, zamanlanmış [sunucu dışı yedeklemenin](#off-site-backups) yazdığı dosyanın aynısıdır, bu yüzden `casama selfhost restore` ikisini de kabul eder. Bu dosya eklenmeden önce alınan yedekler, eskisi gibi Kitaplık'ın dosyaları olmadan geri yüklenir.

### Yedekleri şifreleyin ve belirli sayıda tutun

Yedekler sunucunuzun tüm anahtarlarını içerir, bu yüzden makineden çıkmadan önce şifreleyin. Casama [age](https://age-encryption.org) kullanır.

1. age'i kurun (`apt install age` ya da `brew install age`).
2. Başka bir makinede bir anahtar çifti oluşturun:

   ```sh
   age-keygen -o backup.key
   ```

   Herkese açık anahtarı (`age1...`) yazdırır. `backup.key` dosyasını sunucunun dışında tutun.

3. Şifreleme ve saklama ile yedekleyin:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Seçenek                 | Ne yapar                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Yedek klasörlerinin gittiği yer (varsayılan `casama-backups`).                                               |
| `--encrypt`            | Her dosyayı age ile şifreler (`postgres.dump.age` vb.) ve şifrelenmemiş hali kaldırır.             |
| `--recipient <key>`    | Şifrelemede kullanılacak bir age herkese açık anahtarı (`age1...`) ya da SSH herkese açık anahtarı. Daha fazlası için tekrarlayın.                    |
| `--keep <n>`           | `--out` içinde yalnızca en yeni n yedeği tutar.                                                         |
| `--keep-days <n>`      | n günden eski yedekleri kaldırır. `--keep` ile birlikte, bir yedek yalnızca ikisinin de dışında kalıyorsa silinir.    |

`CASAMA_BACKUP_RECIPIENTS` (virgülle ayrılmış), `--recipient` yerine kullanılabilir. Saklama yalnızca CLI'ın kendisinin yazdığı zaman damgalı klasörleri kaldırır.

### Yedeklemeleri zamanlayın

Yedeklemeyi cron ile her gün çalıştırın ve klasörü makinenin dışına kopyalayın. Örneğin, Docker çalıştırabilen bir kullanıcının crontab'ında:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Ardından `/backups` klasörünü her zamanki aracınızla başka bir depolamaya senkronize edin.

### Sunucu dışı yedeklemeler

Yükleyicinin `--backups` seçeneği, bunu cron olmadan her gün yapan bir `backup` konteyneri başlatır. Veritabanının, Kitaplık'ın dosyalarının ve isteğe bağlı olarak bilgisayar arşivlerinin dökümünü alır, her dosyayı age ile şifreler ve klasörü S3 uyumlu herhangi bir bucket'a yükler (Cloudflare R2, AWS S3, Backblaze B2, MinIO). `.env` ve Vault anahtarı (`vault-key`) yalnızca `BACKUP_AGE_RECIPIENTS` ayarlıysa dahil edilir, bu yüzden onu ayarlayın: Vault anahtarı olmadan başka bir makinede yapılan geri yükleme tüm kayıtlı gizli değerleri kaybeder. Şifreleme başarısız olursa klasör silinir ve hiçbir şey yüklenmez.

| Ayar | Ne yapar |
| --- | --- |
| `BACKUP_S3_BUCKET` | Bucket adı. Boşsa yedekler yalnızca yerel `backups` biriminde tutulur. |
| `BACKUP_S3_ENDPOINT` | R2 için `https://<account>.r2.cloudflarestorage.com`. AWS için boş. |
| `BACKUP_S3_REGION` | R2 için `auto`. AWS için bucket'ın bölgesi. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | Bucket'ın anahtarı. |
| `BACKUP_S3_PREFIX` | Bucket içindeki klasör (varsayılan `casama`). |
| `BACKUP_TIME` | UTC cinsinden `HH:MM` (varsayılan `03:30`). |
| `BACKUP_KEEP_DAYS` | Bu kadar günden eski yedekleri siler (varsayılan `30`). |
| `BACKUP_AGE_RECIPIENTS` | Virgülle ayrılmış age herkese açık anahtarları (`age1…`) ya da SSH herkese açık anahtarları. |
| `BACKUP_OBJECTS` | Bilgisayar arşivlerini dahil etmek için `true` (bucket'ta artımlı, aşağıya bakın). |
| `BACKUP_PING_URL` | Her başarıdan sonra çağrılır. Bir başarısızlıktan sonra sonuna `/fail` eklenir. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Bilgisayar arşivleri bucket'ta artımlıdır.** Bir arşiv yazıldıktan sonra asla değişmez, bu yüzden her biri kendi başına şifrelenerek `<prefix>/objects/` konumuna bir kez yüklenir. Her gecenin klasöründe bunun yerine o gece var olan arşivlerin adlarını içeren `objects-manifest.txt` bulunur. Sunucuda silinen bir arşiv `<prefix>/objects-deleted/<date>/` konumuna taşınır ve `BACKUP_KEEP_DAYS` sonrasında silinir; böylece saklanan her gece yine eksiksiz bir araya getirilebilir. Bucket olmadan her yerel yedek tam bir `objects.tar.gz` tutar.

Birini geri okumak için `fetch`, bir geceyi [Geri yükleme](#restore) işleminin kabul ettiği bir klasöre indirir. age anahtarınızla her dosyanın şifresini çözer ve bilgisayar arşivlerini `objects.tar.gz` içine paketler:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Bir dökümü elle kontrol etmek için: `age -d -i backup.key -o postgres.dump postgres.dump.age`, ardından `pg_restore --list postgres.dump`.

### Geri yükleme

`restore` mevcut verileri yedekle değiştirir.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

API'yi ve worker'ı durdurur, yedeğin Vault anahtarını yerine koyar ve onu yüklemek için veritabanını yeniden başlatır, veritabanını veritabanının yönetici kullanıcısı olarak `pg_restore --clean` ile geri yükler (böylece giriş hesapları ve kayıtlı gizli değerler sahipleriyle birlikte geri gelir), bilgisayar arşivlerini `objects` birimine ve Kitaplık'ın dosyalarını (`library.tar.gz`, iki yedek türünden de) `library` birimine açar ve yığını yeniden başlatır.

Yedekten bu yana sunucunun [şifreleme anahtarları](/self-hosting/configuration#encryption-keys) değiştiyse yedeğin `CONTENT_ENCRYPTION_KEY` değerini geri koyun (ya da `CONTENT_ENCRYPTION_KEY_PREVIOUS` içinde tutun); aksi halde mühürlü içerik okunamaz kalır.

`vault-key` eklenmeden önce alınan bir yedekte anahtar yoktur. Alındığı makineye sorunsuz geri yüklenir; yeni bir makinede kayıtlı gizli değerlerin (model anahtarları, uygulama oturumları) yeniden girilmesi gerekir.

`restore`, `.env` dosyasına dokunmaz. Yeni bir makineye geri yüklemek için:

1. Yeni makineye aynı sürümü kurun ([Bir sunucuya kurun](/self-hosting/server) sayfasına bakın).
2. Yedeğin `env` dosyasını `.env` olarak kopyalayın (şifreliyse önce `age -d -i backup.key -o .env env.age` ile şifresini çözün).
3. Kurulum klasöründe `./install.sh` komutunu çalıştırın. Bu komut o `.env` dosyasını korur, böylece yeni yığın aynı anahtarları kullanır. Lisansınız yeni makineyle birlikte taşınır: [Yeni bir bilgisayara geçiş](/self-hosting/licenses#moving-to-a-new-computer) bölümüne bakın.
4. `casama selfhost restore <backup-folder>` komutunu çalıştırın.

::: warning Geri yüklemelerinizi test edin
Yedek veritabanını, bilgisayar arşivlerini ve `.env` dosyasını içerir. Diğer Docker birimlerini içermez (örneğin veritabanının kendi yapılandırmasını tutan `db-config` ya da Caddy'nin sertifikaları). Ara sıra yedek bir makineye geri yükleyin ve giriş yapabildiğinizi, botların kayıtlı model anahtarlarıyla yanıt verdiğini ve bir bilgisayarın dosyalarıyla uyandığını kontrol edin.
:::

## İzleme

`monitoring` profili Prometheus, node-exporter ve bir Grafana paneli ekler.

1. Açın:

   ```sh
   ./install.sh --monitoring
   ```

   Ya da profili çalışan bir yığına ekleyin:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana sunucuda `127.0.0.1:3001` adresini dinler. Bilgisayarınızdan bir SSH tüneli açın:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. `http://localhost:3001` adresini açın ve `.env` içindeki `GRAFANA_ADMIN_PASSWORD` ile `admin` olarak giriş yapın. **Casama overview** paneli zaten hazırdır.

Prometheus 30 günlük veri tutar ve ana makinede yayınlanmaz. Yığının içinde API'nin `/metrics` adresini `METRICS_TOKEN` ile, ana makine metrikleri için de node-exporter'ı tarar.

### Metrikler

API, Prometheus metriklerini `/metrics` adresinde bir bearer token (`METRICS_TOKEN`) ile sunar. Caddy `/metrics` adresini yönlendirmez, bu yüzden yalnızca yığının içinden erişilebilir. Değerler her taramada Postgres'ten hesaplanır.

| Metrik                                  | Neyi ölçer                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Son 15 dakikada oluşturulan çalışmalar, duruma göre          |
| `casama_run_failure_ratio_15m`          | Biten çalışmalar içinde başarısız olanlar, son 15 dakika       |
| `casama_time_to_first_token_seconds`    | Çalışmanın başlangıcından ilk model tokenına kadar, p50 ve p95, son saat  |
| `casama_computer_start_seconds`         | Bilgisayar başlatma ya da uyanma süresi, p50 ve p95, son saat     |
| `casama_computers`                      | Duruma göre bilgisayarlar                                      |
| `casama_cost_per_run_usd`               | Tamamlanan çalışmaların ortalama maliyeti, son saat               |
| `casama_queue_depth`                    | Kuyruğa göre sıradaki ve çalışan iş akışları                  |
| `casama_http_requests_total`            | Duruma göre API yanıtları                                 |
| `casama_http_request_seconds_sum`, `_count` | Toplam API yanıt süresi ve süresi ölçülen yanıtlar         |

### Uyarılar

Profilin uyarı kuralları:

| Uyarı                          | Ne zaman tetiklenir                                                         | Önem derecesi |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | 15 dakika içinde çalışmaların %5'inden fazlası başarısız oldu (en az 20'si bitti), 5 dakika boyunca | page     |
| `CasamaSandboxMemoryHigh`      | Bir ana makine 10 dakika boyunca %85 bellek kullanımının üzerinde                          | page     |
| `CasamaTimeToFirstTokenSlow`   | İlk tokena kadar geçen p95 süre 15 dakika boyunca 3 saniyenin üzerinde          | warn     |
| `CasamaQueueBacklog`           | 10 dakika boyunca 200'den fazla çalışma bekliyor                     | warn     |
| `CasamaApiDown`                | Prometheus 2 dakika boyunca API'yi tarayamıyor                      | page     |
| `CasamaDiskFilling`            | Bir disk 15 dakika boyunca %85'ten fazla dolu                             | page     |

Profil Alertmanager'ı içerir. `.env` içinde `ALERT_EMAIL` ayarlayın; uyarılar giriş e-postalarıyla aynı SMTP sunucusu üzerinden (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, `SMTP_ADMIN_EMAIL` adresinden gönderilir) oraya e-postayla gönderilir. `ALERT_EMAIL` olmadan uyarılar yalnızca Prometheus'ta görünür.

### Sunucuyu ayakta tutan sınırlar

- **Bot bilgisayarlarının belleği:** yükleyici, henüz ayarlanmamışsa `COMPUTER_HOST_MEMORY_GB` değerini makinenin belleğinin 4 GB eksiğine (en az 2 GB) ayarlar. Bu aşıldığında bir bilgisayar, veritabanını aç bırakmak yerine `capacity_full` ile başlamayı bekler. Sayıyı `.env` içinde değiştirin; boyutu kaydedilmemiş bir bilgisayar `COMPUTER_MEMORY_MB` (varsayılan 2.048) olarak sayılır. [Sunucu kapasitesi](#server-capacity) bölümüne bakın.
- **Günlükler:** her Casama konteyneri en fazla 20 MB'lık 5 günlük dosyası, her bot bilgisayarı ise 10 MB'lık 3 dosya tutar.
- **Worker'ın sağlığı:** worker konteyneri, dakikalık tik'i 3 dakikadır çalışmadıysa sağlıksız sayılır; `casama selfhost status` bunu gösterir.
- **Bilgisayar başına disk:** sıradan Docker depolamasında sınırlanmaz. Kesin bir sınır, sandbox ana makinesinde XFS proje kotaları gerektirir; `CasamaDiskFilling` disk dolmadan önce uyarır.

### Sunucu kapasitesi

Worker ana makineyi her 5 dakikada bir ölçer: boş bellek, yük, disk kullanımı ve çalışan bot bilgisayarlarının kullandığı bellek. Ölçümler 90 gün saklanır.

**Ayarlar → Admin console** (yönetici konsolu) altında **Server capacity** (sunucu kapasitesi) kartı, bilgisayarların belleğini `COMPUTER_HOST_MEMORY_GB` değerine göre, boş belleği, diski ve yükü, 30 gündeki günlük zirveyi, reddedilen bilgisayar başlatmalarını ve mevcut eğilimle dolmasına kaç hafta kaldığını gösterir. Bir bütçe yoksa "Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room." der.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

Sunucu sahipleri (`INSTANCE_ADMIN_EMAILS`, yoksa ilk hesap) uyarıları uygulamanın gelen kutusunda, push ile ve e-postayla (Resend ya da SMTP) alır; her tür günde en fazla bir kez:

| Uyarı          | Ne zaman                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Erken uyarı  | Bilgisayarların günlük zirvesi son 7 günün 3'ünde bütçenin %60'ının üzerindeydi |
| Dolu           | Bütçe dolu olduğu için bir bilgisayar başlatma reddedildi                 |
| Düşük bellek     | Ana makinenin boş belleği 10 dakika boyunca 1,5 GB'ın altında                             |
| Disk           | Disk %80'den fazla dolu                                                |

Bu uyarılar için izleme profili gerekmez. Bunlar için push, sunucunun kendi `FCM_SERVICE_ACCOUNT` değerini gerektirir; Casama Link ile bağlı ama bu değeri olmayan bir sunucuda uyarılar yalnızca gelen kutusuna ve e-postaya ulaşır.

### Yönetici konsolu

Sunucu sahipleri **Ayarlar → Admin console** (yönetici konsolu) altında bir sağlık özeti görür: veritabanı, worker, sandbox supervisor, canlı görünüm aktarıcısı, kişisel bilgisayarlar, e-posta, hata raporlama, lisans ve telemetri; her birinin yapılandırılıp yapılandırılmadığı ve sağlıklı olup olmadığı, ayrıca [Sunucu kapasitesi](#server-capacity) kartı.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

**Usage margin** (kullanım marjı) kartı, kendi anahtarları için kredi ücreti alan bir sunucu içindir (`BILLING_ENABLED`). 7, 30 ya da 90 gün boyunca alınan ücreti, sağlayıcıların sunucudan aldığı ücreti (OpenRouter'ın %5,5'lik ücreti dahil) ve marjı gösterir. Bunları türe göre ve ilk 20 çalışma alanı için ayrıntılı gösterir. Bilgisayar süresi `COMPUTER_RATES` içindeki sağlayıcı ücretinden sayılır (kendi Docker ana makinenizde bunu makinenin size maliyetine ayarlayın; Admin → Pricing yalnızca çalışma alanlarından alınan ücreti değiştirir). Sunucunun kendi sağlayıcılarındaki web araması ve başarısız çalışmalar için geri verilen kullanım, karşılığında ücret alınmasa da maliyet olarak sayılır. Kaydedilmiş bir maliyeti olmadan ücretlendirilen her şey (eski satırlar) ayrı listelenir ve marja katılmaz. Aynı sayılar `GET /v1/admin/margin?days=30` üzerinden de gelir.

**Ayarlar > Yanıtlarda kullanımı göster** açıkken, bir sunucu sahibinin yanıt dökümü o yanıt için sunucunun maliyetini ve marjı da her satırda gösterir. Bu sayıları başka kimse görmez: API bunları dışarıda bırakır ve üyeler kullanım tablosunun maliyet sütununu okuyamaz.

### Karar modelleri

Bir karar modeli metin yazmaz; kısa evet-hayır kontrollerini bir saniyenin çok altında yanıtlar ve Casama kendi kurallarının yanında ona da danışabilir (D-454). Her kullanım siz ayarlayana kadar **kapalıdır** ve kapalıyken ya da gölge modundayken hiç kimse için hiçbir şey değişmez. Sunucunun paylaşılan OpenRouter anahtarına (`CLOUD_MODEL_UPSTREAM_KEY`) ihtiyaç duyar; anahtar yoksa kapalı kalır.

| Kullanım | Açıkken ne yapar |
|---|---|
| `scan_gate` | Yeni e-postalar, takvim ve pano öğeleri açıkça söylemeye değer hiçbir şey içermediğinde bilgilendirme taramasını model olmadan bitirir (bot başına art arda en fazla 3 kez) |
| `reply_check` | Kısa bir çalışmanın yanıtı, yaptığından fazlasını iddia ediyor gibi görünüyorsa onu mevcut "yaptığından fazlasını iddia ediyor mu" kontrolüne gönderir; açıkça hatırlanacak bir şey yoksa hafıza adımını atlar; net bir "bu yanlış" ifadesini beceri öğrenimi için düzeltme olarak sayar |
| `push_score` | Kişinin şu anda istemesi olası olmayan normal bir öneriyi bir sonraki özete kadar bekletir. Acil olanlar hiçbir zaman bekletilmez |
| `tool_gate` | Kişinin istediğiyle eşleşmeyen giden bir işlemi onay isteğine dönüştürür. Yalnızca onay isteği ekler ve Tam erişime dokunmaz |
| `long_run` | Kendini tekrarlayıp duran bir çalışmaya elindekini erkenden teslim etmesini söyler |
| `effort` | Basit bir sohbet mesajının düşük çabayla düşünmesine izin verir |
| `watcher_gate` | Koşulunu açıkça karşılamayan bir takip değişikliği için çalışma başlatmaz |

Her kullanım `off`, `shadow` (gölge modellere sorulur ve yanıtları gerçekte olanın yanına kaydedilir, ama hiçbir şey bunlara göre işlem yapmaz) ya da `on` (seçilen modelin emin olduğu yanıtlar işleme dönüşür) olur. Bunları `GET` ve `PUT /v1/admin/decisions` ile ayarlayın (yalnızca sahip); `GET /v1/admin/decisions/results?days=14`, model başına ve 0,05 ile 0,95 arasındaki her eşik için, kaç tanesinde işlem yapılacağını ve bunlardan kaçının yanlış olacağını gösterir. Kayıt, yanıtları içerik olarak değil sayı olarak 90 gün tutar.

Kullandığınız her modeli önce OpenRouter anahtarınızdaki izin listelerine ekleyin. Gölge çağrılar çalışma alanlarına hiçbir maliyet olmadan kaydedilir; açık olan bir kullanımın çağrıları, `BILLING_ENABLED` ayarlıyken diğer arka plan çağrıları gibi ücretlendirilir.

### Kullanıcı yorumları

**Ayarlar → Admin console → Testimonials** (kullanıcı yorumları) altında sunucu sahibi, gerçek kişilerin sunucunun hizmeti hakkındaki kısa alıntılarını, her biri için kişinin onay verdiği metinle kelimesi kelimesine birlikte tutar. Bir alıntı yalnızca **Live** (yayında) olduğunda ve yalnızca seçtiğiniz yerlerde görünür: uygulamadaki giriş ekranı ve planlar ekranı (en az iki yayındaki alıntı gerekir, yoksa hiçbiri görünmez) ve herkese açık `GET /v1/testimonials` ile oluşturduğunuz herhangi bir web sitesi (giriş gerekmez, bir saat önbelleğe alınır; alıntıyı, gösterilen adı ve unvanı, yıldızları, nereden geldiğini ve bir etiketi döndürür; e-postaları, hesapları ya da onay kaydını asla döndürmez).

- Onay metni olmadan ya da metni `[PLACEHOLDER` ile başlarken bir alıntı yayına giremez.
- **Geri çekildi** alıntıyı kaldırır ve onay kaydını tutar (uygulamadaki kopya bir gün içinde yenilenir); Sil onu kalıcı olarak kaldırır. Geri çekilmiş bir alıntı yalnızca yeni bir onayla geri gelir, hesabı silinirken asla gelmez. Bir hesabı silmek ona bağlı alıntıları hemen geri çeker.
- Bir alıntı karşılığında bir şey verilen herkes (ücretsiz aylar, yorumla bağlantılı bir indirim) "İndirim aldı" gibi bir etiket alır.
- Uygulama iyi bir anın ardından kişilere "Casama'yı beğeniyor musunuz? Bize bir cümleyle anlatın." diye de sorabilir. [Uzak uygulama ayarları](#remote-app-settings) içindeki `testimonial_ask` uzak bayrağını açana kadar kapalıdır. Kişilerin gönderdikleri taslak olarak gelir (kişi başına her 90 günde bir) ve asla kendiliğinden görünmez.

### Uzak uygulama ayarları

Ayarlar → Admin console → **App settings** (uygulama ayarları) altında sunucu sahibi, yüklü her uygulamayı yeni sürüm olmadan değiştirebilir. Ayarlar JSON biçimindedir:

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: bir platformda bundan eski uygulamalar, uygulama yerine **Casama'yı güncelleme zamanı** ekranını, o platformun `update_urls` adresine giden bir **Güncelle** düğmesiyle gösterir. Platformlar: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }`, yeniden `null` olana kadar her uygulamayı bu mesajla kaplar.
- `announcements`: en fazla 10 banner. Her birinde bir `id`, bir `title`, isteğe bağlı `body`, `url`, `level` (`info` ya da `warning`), bir zaman aralığı, `platforms` ve `min_version` / `max_version` bulunur. Kapatılan bir banner o cihazda kapalı kalır.
- `flags`: uygulamanın adıyla okuduğu açma/kapama anahtarları.
- `links` (D-372): uygulamanın açtığı bir bağlantıyı adıyla değiştirir. Değerler `https://` olmalıdır; dışarıda bıraktığınız bir ad uygulamanın kendi bağlantısını korur. Adlar: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64` ve tanıtım filmi (D-459): `intro_video` (16:9 film), `intro_video_vertical` (dik tutulan telefonlar için 9:16 kurgu; bu yoksa telefonlar `intro_video` oynatır) ve `intro_video_youtube` / `intro_video_youtube_vertical` (oynatıcıdaki **YouTube'da izle**). `.mp4`, `.m4v`, `.mov`, `.webm` ya da `.m3u8` ile biten bir film bağlantısı uygulamanın kendi oynatıcısında oynar; YouTube sayfası gibi diğer bağlantılar tarayıcıda açılır. `false` olarak ayarlanan `intro_video` bayrağı yeni sohbetlerdeki film satırını gizler.
- `prompts` (D-372): Chrome eklentisinin hazır istemleri, adlarıyla: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (sağ tık menüsü) ve `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (bir metin kutusunda yazarken). En fazla 40 tane, her biri 1 ile 1.000 karakter arası.
- `quick_reactions` (D-372): bir mesaja tepki verirken ilk sunulan 1 ile 8 arası emoji.
- `crash_reporter` (D-417): uygulamaların çalıştırdığı tek kilitlenme raporlayıcısı; `sentry`, `crashlytics`, `posthog` ya da `none`, `default` olarak ve platform başına, örneğin `{ "default": "sentry", "android": "crashlytics" }`. Uygulamalar bunu bir sonraki açılışlarında alır. [Hangi kilitlenme raporlayıcısı çalışır](/self-hosting/configuration#which-crash-reporter-runs) bölümüne bakın.

Sunucu gönderdiklerine `names` (araç çağrısı uygulamaları ve DNS sağlayıcıları için görünen adlar) ekler; bu sizin ayarladığınız bir şey değildir. Eski uygulamalar bilmedikleri her alanı yok sayar.

Uygulama ayarlarının yanındaki **E-posta metinleri** (D-372), hoş geldin e-postalarının (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) ve galeri özetinin (`gallery_digest`) metinlerini değiştirir: her tür için isteğe bağlı `subject`, `preheader` (`{count}` bir özetteki yeni öğe sayısıdır), `title`, `intro` ("Merhaba …," selamlamasından sonra 1 ile 8 paragraf) ve `button`. Sayfa yerleşik metinlerle açılır; kaldırdığınız bir alan onlara geri döner. Bağlantılar, selamlama, bir özetin öğe listesi ve faturalandırma ile alan adı e-postaları Casama'nın yazdığı gibi kalır.

Uygulamalar ayarları giriş yapmadan (`GET /v1/app-config`), her yarım saatte bir ve her ön plana geldiklerinde okur ve çevrimdışıyken kullanmak için son kopyayı tutar.

### Sağlık uç noktaları

| Uç nokta    | Neyi kontrol eder                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | API işlemi yanıt veriyor. Ayaktayken her zaman `200`.               |
| `/readyz`   | API veritabanına ulaşabiliyor. Aksi halde `"degraded"` ile `503`. |

Supervisor'ın yığının içinde, 8788 portunda kendi `/healthz` adresi vardır.

## Günlükler

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` her servisin son 200 satırını gösterir; `-f` takip eder. API, worker, supervisor ve çıkış proxy'si her biri bir olay içeren JSON satırları yazar. Çıkış proxy'si bir bilgisayarın yaptığı her giden bağlantıyı günlüğe kaydeder.

Compose dışında çalışan bot bilgisayarlarını görmek için:

```sh
docker ps --filter name=casama-c-
```

API ve worker'ın ayrıntı düzeyini `LOG_LEVEL` ile ayarlayın ([Telemetri ve gözlemlenebilirlik](/self-hosting/configuration#telemetry-and-observability) bölümüne bakın). Çalışma düzeyindeki izler için Langfuse ya da bir OpenTelemetry toplayıcısı kullanın ([Telemetri ve gözlemlenebilirlik](/self-hosting/configuration#telemetry-and-observability) bölümüne bakın).

## Denetim günlüğü iletme

Denetim günlüğü iletme, her çalışma alanının denetim günlüğünü kendi sistemlerinize akış olarak gönderir. Bu bir işletme özelliğidir: `audit_forwarding` içeren bir lisans anahtarı gerekir. Yoksa uç noktalar `402` ile yanıt verir.

Çalışma alanı sahipleri ve yöneticileri ileticileri API üzerinden `/v1/orgs/{id}/audit-forwarders` adresinde yönetir (listelemek için `GET`, eklemek için `POST`, kaldırmak için `DELETE /{forwarder_id}`). Her iletici tek bir hedefe gönderir:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Gerekli: imzalama gizli anahtarı                                     |
| `otlp`    | `url` (Casama `<url>/v1/logs` adresine gönderir)                          | İsteğe bağlı: ek başlıkların JSON'u, örneğin bir kimlik doğrulama tokenı       |
| `s3`      | `bucket`; isteğe bağlı `endpoint`, `region` (varsayılan `us-east-1`), `prefix` (varsayılan `casama-audit`) | Gerekli: `{"access_key_id":"...","secret_access_key":"..."}` |

Örneğin, imzalı bir webhook:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN`, giriş yapmış bir yöneticinin erişim tokenıdır ([API](/develop/api) sayfasına bakın). Şimdiden başlamak yerine tüm geçmişi göndermek için `"from":"start"` ekleyin.

Teslimat nasıl çalışır:

- Worker her dakika bir tur çalıştırır ve yeni satırları sırayla, en fazla 500'lük gruplar halinde gönderir.
- **Webhook:** `X-Casama-Signature: t=<unix>,v1=<hex>` başlığıyla JSON `{forwarder_id, events}`; başlık, `<t>.<body>` değerinin gizli anahtarınızla HMAC-SHA256'sıdır.
- **OTLP:** her satır, `service.name=casama` altında, `casama.audit` kapsamıyla bir günlük kaydına dönüşür.
- **S3:** grup başına `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl` konumunda path-style bir JSON Lines nesnesi; böylece AWS S3, R2 ve MinIO çalışır.
- Teslimat en az bir kez yapılır. Başarısız bir grup yerinde kalır (ileticinin `last_error` alanı nedenini söyler) ve bir sonraki turda yeniden gönderilir.

Gizli anahtarlar Supabase Vault'ta saklanır.

## Ölçekleme

**Worker eşzamanlılığı.** `RUN_CONCURRENCY` (varsayılan `20`), bir worker'ın aynı anda kaç çalışma işlediğidir. Daha büyük bir makinede artırın, ardından `casama selfhost up` komutunu çalıştırın. Worker en fazla `RUN_CONCURRENCY + 5` veritabanı bağlantısı açar. Ne zaman daha fazlasına ihtiyacınız olduğunu görmek için `casama_queue_depth` değerini ve `CasamaQueueBacklog` uyarısını izleyin.

**Bilgisayar boyutu.** `COMPUTER_MEMORY_MB` (varsayılan `2048`), her yeni bilgisayarın belleğini ayarlar. Her bilgisayar ayrıca 1 CPU, 512 işlem, 1 GB'lık bir `/tmp` ve 512 MB paylaşılan bellek alır. Ana makine belleğini, yığının kendisine ek olarak çalışan bilgisayar başına yaklaşık 2 GB olarak planlayın.

**Hazır havuz.** `WARM_POOL_SIZE`, o kadar masaüstüsüz bilgisayarı başlatılmış ve atanmamış halde tutar; böylece yeni bir bilgisayar açılmayı beklemek yerine saniyeler içinde başlar. Varsayılan boyuttaki yeni bir bilgisayar bunlardan birini alır ve havuz her alımdan sonra ve her dakika yeniden dolar. Masaüstü ve özel boyutlu bilgisayarlar her zaman sıfırdan başlar. Havuzdaki her bilgisayar beklerken bellek kullanır. Yalnızca Docker sağlayıcısıyla çalışır.

**Boştaki bilgisayarlar.** Worker, etkinlik olmadan geçen 5 dakikanın ardından bilgisayarları uyku moduna alır; böylece yalnızca kullanımdaki bilgisayarlar bellek ve CPU kullanır. Açık terminaller, çalışan komutlar ve canlı izleyiciler bir bilgisayarı uyanık tutar. Docker sağlayıcısında uyuyan bir bilgisayar ana klasörünü 24 saat boyunca diskte tutar (`COMPUTER_WARM_HOURS`), böylece birkaç saniyede uyanır; bundan sonra ya da diskin boş alanı %25'in altındaysa daha erken, ana klasörü nesne depolamaya arşivlenir ve kaldırılır. Boş alan %10'un altındaysa uykuya geçişler hemen arşivlenir. `COMPUTER_WARM_SLEEP=off`, eskisi gibi her uykuda arşivler.

### Bilgisayarları ayrı bir ana makinede çalıştırın

Herkese açık bir sunucuda, güvenilmeyen kodu ve Docker soketini verilerinizin bulunduğu makineden uzak tutun. Supervisor, çıkış proxy'si ve TURN aktarıcısı bilgisayar ana makinesinde birlikte çalışmalıdır: supervisor, proxy'yi ve aktarıcıyı konteyner adıyla her bilgisayarın ağına bağlar.

1. Bilgisayar ana makinesinde aynı sürümü açın ve uygulama ana makinesinden `.env` ve `images.env` dosyalarını kopyalayın.
2. Bilgisayar ana makinesindeki compose dosyasında, supervisor'ın portunu yalnızca özel arayüzde yayınlayın; örneğin `services.supervisor` altında:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Yalnızca bu servisleri çekin ve başlatın:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. İki ana makinede de `TURN_PUBLIC_HOST` değerini bilgisayar ana makinesini gösteren bir ada ayarlayın ve orada 3478 portunu (UDP ve TCP) açın.
5. Uygulama ana makinesinde compose dosyası, paylaşılan `x-casama` bloğunda `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` ayarlar. Bunu bilgisayar ana makinesinin özel adresine (`http://10.0.0.2:8788`) değiştirin, ardından yerel `supervisor`, `egress` ve `turn` servislerini durdurup kaldırın.
6. İki ana makineyi özel bir ağ ya da WireGuard üzerinden bağlayın. Supervisor her çağrıda `SUPERVISOR_TOKEN` değerini kontrol eder, ama internetten asla erişilebilir olmamalıdır.

Bilgisayarlar başka bir ana makinedeyken arşivleri o ana makinenin `objects` biriminde durur. Onu orada yedekleyin ya da iki ana makinenin de aynı depoyu görmesi için [S3 nesne depolamaya](/self-hosting/configuration#object-storage) geçin. Bellek uyarılarını almak için bilgisayar ana makinesinin node-exporter'ını Prometheus ayarlarınıza ekleyin.

## Kubernetes

Sonraki bir sürüm için bir Helm chart planlanıyor. Bugün kendi barındırdığınız bir sunucu Docker Compose üzerinde çalışır.

## Etkin olmayan hesaplar

**Yönetici → Genel bakış → Etkin olmayan hesaplar**, kullanılmayan hesap kuralının her adımını **Kapalı**, **Rapor** ya da **Açık** olarak ayarlar. Varsayılan olarak her şey **Kapalı**dır. **Rapor** yalnızca ne olacağını sayar. **Açık**, **Kural hakkında herkese e-posta gönder**'e bastıktan 14 gün sonra işlem yapar. İş her gün 04:05 UTC'de çalışır. Günlük bir bilgisayar arşivi taraması da yarım kalmış yüklemeleri ve hiçbir yerden başvurulmayan arşivleri kaldırır; deponun yarısından fazlasını silecekse çalışmayı reddeder. Kural için [Etkin olmayan hesaplar](/guide/privacy#inactive-accounts) bölümüne bakın.

## İlgili

- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Yapılandırma](/self-hosting/configuration)
- [Bilgisayar sağlayıcıları](/self-hosting/computers)
- [Sorun giderme](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
