---
description: "Casama nasıl inşa edildi: deponun haritası, bir sohbet mesajının uygulamadan botun bilgisayarına ve geri yolculuğu ve güvenlik sınırlarının nerede olduğu."
---

# Casama nasıl inşa edildi

Bu sayfa, Casama'nın kodunu okumak veya değiştirmek isteyenler içindir. Depoyu haritalar, bir sohbet mesajını uygulamadan bir bilgisayara ve geri izler ve güvenlik sınırlarının nerede olduğunu gösterir. Bir geliştirme makinesi kurmak için [Casama'ya katkıda bulunun](/develop/contributing) sayfasına bakın.

## Parçalar

Bir Casama sunucusu, tek bir Postgres veritabanı etrafındaki küçük bir hizmet kümesidir:

| Hizmet                   | Ne yapar                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | `/v1` altındaki HTTP API, canlı çalıştırma akışı, gelen webhook'lar, A2A ve barındırılan MCP sunucusu |
| **Worker**                | Botları çalıştırır: her çalıştırma, bir çökme veya yeniden başlatmadan sağ çıkan kalıcı bir iş akışıdır                      |
| **Supabase**              | Postgres, Auth, Realtime ve Vault. Her tabloda satır düzeyinde güvenlik vardır                          |
| **Supervisor**            | Bilgisayarları başlatır, durdurur ve onlarla konuşur. Docker soketine sahip tek hizmettir             |
| **Bilgisayarlar**             | Her bilgisayar için bir kapsayıcı, içinde `computerd` ile                                             |
| **Çıkış proxy'si**          | Her bilgisayarın internete çıkış yolu. Özel adresleri engeller                               |
| **TURN aktarıcısı**            | Bir masaüstü bilgisayarın canlı görünümünü taşır                                                     |
| **Sayfa sunucusu**          | Botların yaptığı sayfaları kendi kaynaklarından (origin) sunar                                                   |

API ve worker tek bir TypeScript kod tabanıdır. `MODE=api` HTTP sunar, `MODE=worker` iş akışlarını çalıştırır. Casama Cloud, TypeScript kaynaklarını doğrudan Node.js ile çalıştırır. Kendi sunucunuzda barındırma imajları aynı kodu paketlenmiş ve küçültülmüş olarak içerir.

Kendi sunucunuzda barındırma sürümünün compose dosyası birkaç isteğe bağlı hizmet ekler: [uzaktan erişim](/self-hosting/remote-access) için `connector`, `backup`, web araması için SearXNG, bir PDF oluşturucu, HTTPS için Caddy ve izleme için Prometheus ile Grafana.

## Depo haritası

| Klasör                  | İçinde ne var                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | API (`src/api`, saat rotaları `src/api/routes/watch.ts` içinde) ve worker (`src/worker`), faturalandırma, Casama Link (`src/link`) ve sayfa sunucusu (`src/pages`) |
| `apps/supervisor`       | Supervisor'ın HTTP API'si ve terminal proxy'si                                                                       |
| `packages/contracts`    | Saatinkiler (`src/watch.ts`, `src/routes/watch.ts`) dahil her rota ve şema (Zod). OpenAPI belgesi ve Dart istemcisi buradan üretilir |
| `packages/agent`        | Ajan çalışma zamanı: çalıştırma döngüsü, bağlam oluşturma, hafıza, araçlar, model ağ geçidi ve entegrasyonlar; saatin sade metinleri ve anlık görüntüleri (`src/watch.ts`) |
| `packages/db`           | Geçişlerden çekilen Drizzle şeması, veritabanı istemcisi, `withUserSession` ve test yardımcıları           |
| `packages/domain`       | G/Ç içermeyen saf mantık: roller, onaylar, bütçeler, sınırlar ve bir saatin hangi risklere izin verebileceği (`src/watch.ts`)     |
| `packages/formats`      | Geliştirici biçimleri ve denetimleri: beceriler, Agent Plugins, paketler, eklenti ve canlı kartlar, galerinin belgeleri, bot resimleri (Apache-2.0) |
| `packages/safety`       | Güvenlik kuralları: onaylar, eylem kuralları, bir botun web sitelerinde asla yapamayacakları, roller, sessiz saatler, gizli bilgilerin karartılması |
| `packages/sandbox`      | Bilgisayar sağlayıcı arayüzü, Docker sağlayıcısı, `computerd` istemcisi ve nesne depoları                    |
| `packages/mcp`          | Kodlama araçlarının botlarınızı yönetmesini sağlayan MCP sunucusu `@casama/mcp`                                               |
| `packages/plugin-check` | Eklenti denetleyicisi `casama-plugin-check`; GitHub Action olarak da çalışır                                              |
| `packages/evals`        | Ajan değerlendirmeleri ve görevleri                                                                                  |
| `packages/observability`| Günlük kaydı, OpenTelemetry ve hata raporlama                                                                         |
| `client`                | iOS, Android, macOS, Windows, Linux ve web için Flutter uygulaması                                                |
| `client/ios/CasamaWatch` | Apple Watch uygulaması (SwiftUI, watchOS 26). Yanındaki `CasamaWatchWidgets`, komplikasyonlarını, Akıllı Gruplama araç takımlarını ve denetimlerini içerir; `Shared`, ikisinin de kullandıklarını (API istemcisi, modeller, anahtar deposu, metinler) içerir |
| `client/wear`           | Wear OS uygulaması: kendi Gradle projesi vardır, bu yüzden telefon derlemeleri onu asla derlemez. Compose ekranları, kutucuklar, komplikasyonlar, bildirimler |
| `client/lib/features/watch` | Saatlerin telefon tarafı: bir saatte oturum açan köprü ve Ayarlar → Saat                           |
| `dart/casama_api`       | Üretilmiş Dart REST istemcisi. Elle düzenlemeyin                                                              |
| `dart/casama_sdk`       | [Dart SDK](/develop/sdk): oturum açma, tipli çalıştırma olayları, çalıştırmaları canlı izleme                                         |
| `dart/cli`              | [`casama` CLI](/develop/cli)                                                                                   |
| `dart/computerd`        | Her bilgisayarın içindeki ve masaüstü yardımcı modunda kendi bilgisayarınızdaki ajan                                 |
| `supabase`              | Geçişler (şemanın doğruluk kaynağı) ve `supabase/tests` içindeki pgTAP testleri. Saat anahtarları `20270207100001_watch_keys.sql` içindedir |
| `infra`                 | Compose dosyaları, bilgisayar imajları, çıkış proxy'si, TURN, uzaktan erişim bağlayıcısı, yedekler, Helm, izleme    |
| `ee`                    | Ayrı bir lisans altındaki kurumsal özellikler: denetim günlüğü dışa aktarma ve SAML çoklu oturum açma                            |
| `skills`                | Her sunucuyla birlikte gelen beceriler                                                                               |
| `gallery`               | Galeri sitesi: temalar, duvar kâğıtları, beceriler, uygulamalar, başlangıç botları, rutin fikirleri ve eklentiler                       |
| `site`                  | casama.ai web sitesi                                                                                              |
| `link-site`             | casama.link'in kendi sayfası: Casama Link adresinin ne olduğu ve nasıl bildirileceği (D-317)                              |
| `docs-site`             | Bu belgeler (VitePress)                                                                                             |
| `deploy`                | Barındırma platformları için tek tıkla dağıtım şablonları                                                                   |
| `examples`              | Örnek bir eklenti ve örnek bir SDK uygulaması                                                                               |
| `scripts`               | Geliştirme, test ve paketleme betikleri. Saat uygulamaları için: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Proje kayıtları: mimari notları ve karar günlüğü                                                          |

## Bir sohbet mesajı, baştan sona

1. **Uygulama onu gönderir.** Uygulama `POST /v1/conversations/{id}/messages` çağrısını yapar. Basit okumalar ve düzenlemeler satır düzeyinde güvenlik altında doğrudan Supabase'e gider; iş yapan her şey API'den geçer.
2. **API onu kaydeder.** API, kişinin veritabanı oturumu içinde mesajı kaydeder, sırada bekleyen bir çalıştırma oluşturur ve çalıştırma kimliğini iş akışı kimliği olarak kullanarak bir `agentRun` iş akışını kuyruğa ekler. Hemen çalıştırma kimliğiyle yanıt verir.
3. **Worker onu çalıştırır.** Bir worker iş akışını alır. Çalıştırmaya izin verildiğini (bütçe, kota, kurulu bir model) denetler, anıları hatırlar ve bağlamı oluşturur.
4. **Model yanıt verir.** Model çağrıları, hız sınırlarında, sunucu hatalarında ve zaman aşımlarında bir sonraki modele geçen model ağ geçidinden geçer. Her model çağrısı ve araç çağrısı kendi başına kalıcı bir adımdır; bu yüzden çöken bir worker baştan başlamak yerine son biten adımdan devam eder.
5. **Araçlar bir bilgisayara dokunur.** Bir araç bilgisayara ihtiyaç duyduğunda (`shell.exec`, dosyalar, tarayıcı), worker supervisor'dan botun bilgisayarını başlatmasını veya uyandırmasını ister, ardından komutu içindeki `computerd`'ye gönderir. Bilgisayarın internetten aldığı her şey çıkış proxy'sinden geçer. Bir çalıştırmanın çalışacağı ikinci bir yer olabilir: adına çalıştığı kişinin kendi bilgisayarı, kişi o bota izin verdiğinde (masaüstü uygulaması orada `computerd` çalıştırır ve API ona tünel açar). `packages/agent/src/places.ts` bir çalıştırmanın yerlerini belirler; her bilgisayar aracı çağrısı `where` ile birini adlandırır ya da çalıştırmanın varsayılanını alır ve kişi başka bir seçim yapmadıkça varsayılan her zaman botun kendi bilgisayarıdır.
6. **Onaylar onu duraklatır.** Bir araç çağrısı bir kişinin onayını gerektiriyorsa, çalıştırma `approval.requested` yayar ve ne kadar sürerse sürsün kalıcı olarak bekler.
7. **Olaylar geri akar.** Her adım, tek bir işlemde numaralı bir çalıştırma olayı ekler. Bir veritabanı tetikleyicisi bunu, uygulamanın dinlediği Supabase Realtime'da ve API'nin CLI ile SDK'nın kullandığı `/v1/runs/{id}/events` adresindeki sunucu tarafından gönderilen olay akışına ilettiği Postgres `NOTIFY` üzerinde yayınlar. Olayları kaçıran istemciler sıra numarasıyla yetişir.
8. **Çalıştırma biter.** Worker yanıtı kaydeder, yeni anıları çıkarır, kullanımı kaydeder ve `run.completed` yayar. Bir iptal isteği, akış sırasında yarım saniye içinde ya da bir sonraki adımda fark edilir.

Rutinler, webhook'lar, sohbet uygulamaları, A2A çağrıları ve cihaz tetikleyicileri çalıştırmaları aynı şekilde başlatır: bir çalıştırma oluşturur ve aynı iş akışını kuyruğa eklerler.

## Veri modelinin temelleri

Şema `supabase/migrations` içindedir. İlk karşılaşacağınız tablolar:

- **`organizations`** (çalışma alanları), rol içeren **`memberships`** (sahip, yönetici, üye) ve **`profiles`**. Neredeyse diğer her satır bir `org_id` taşır.
- Talimatları, modeli, otonomi düzeyi ve varsayılan bilgisayarıyla **`bots`**.
- **`conversations`** ve **`messages`**: sohbetler. Bir sohbette birden fazla bot olabilir.
- **`runs`** ve **`run_events`**: bot işinin her parçası için bir çalıştırma ve onun boşluksuz olay günlüğü.
- **`computers`** ve **`checkpoints`**: bir botun bilgisayarı ve kaydedilmiş durumları.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** ve **`model_credentials`**.
- **`creations`**: Kitaplık; bir botun yaptığı her şey (sayfalar, resimler, dosyalar) için bir satır.
- **`usage_ledger`**: her model çağrısı ve bilgisayar süresinin her saniyesi, maliyetiyle birlikte.
- **`watch_keys`**: oturum açmış her saat için bir satır (yalnızca anahtarın parmak izi); oturum açma kodları için **`watch_key_requests`** ve bir kişinin saatlerinin neler yapabileceği için **`watch_prefs`** ile birlikte.

Model anahtarları ve adlandırılmış gizli bilgiler Supabase Vault'ta durur. Tablolar yalnızca onlara bir başvuru tutar.

## Güvenlik sınırları

- **Çalışma alanı yalıtımını Postgres sağlar.** API her isteği `withUserSession` içinde çalıştırır; bu da işlemi, çağıranın JWT talepleriyle `authenticated` rolüne geçirir. `is_member`, `has_role` ve `can_access_bot` gibi yardımcılar üzerine kurulu satır düzeyinde güvenlik ilkeleri, o kişinin neyi görebileceğine karar verir. Bir rotadaki hata başka bir çalışma alanının satırlarını okuyamaz.
- **Worker bir süper kullanıcı değildir.** Açıkça tanımlanmış tablo başına ilkelere sahip kendi veritabanı rolüyle bağlanır ve satır düzeyinde güvenliği aşmasının hiçbir yolu yoktur. Yeni tablolar ona `public.allow_worker` ile erişim verir.
- **Gizli bilgiler asla modele ulaşmaz.** Anahtarlar API üzerinden Vault'a yazılır ve asla geri döndürülmez. Araçlar `{{secret:NAME}}` yazar ve worker değeri yalnızca hedef sunucu o gizli bilginin izin listesindeyse yerine koyar. Her olay, mesaj ve araç sonucu, çalıştırmanın gizli bilgilerini bilen bir karartıcıdan geçer.
- **Güvenilmeyen içerik işaretlenir.** Web sayfaları, dosyalar ve araç çıktıları modelin bağlamında güvenilmeyen olarak sarılır; araçlardan giden HTTP istekleri DNS çözümlemesinden sonra özel, loopback ve bulut meta veri adreslerini reddeder.
- **Bilgisayarlar sıkı kilitlidir.** Her bilgisayar, kendi iç ağında; 1000 numaralı kullanıcı olarak, salt okunur bir kök dosya sistemiyle, tüm Linux yetenekleri kaldırılmış, `no-new-privileges` ve bir süreç sınırıyla çalışır. Tek çıkış yolu, bilgisayara özel kimlik bilgileriyle çıkış proxy'sidir. Docker soketini yalnızca supervisor tutar.
- **Casama Cloud'un kayıt kapısı tek bir yerdedir.** Supabase Auth'un "before user created" kancası, yeni bir hesabı yalnızca `waitlist_entries` içindeki bir adres için (günlük toplu kabulle, bir davet koduyla ya da elle içeri alınmış) ya da geçerli bir çalışma alanı davetiyle ve boş bir koltukla içeri alan bir kural içerir. Kampanya kodları `invite_campaigns` içindedir, açma/kapama anahtarı `signup_gate` ayarıdır ve bir worker döngüsü "You're in" e-postalarını gönderip kayıtları kendi girdilerine bağlar. Yalnızca faturalandırmanın açık olduğu yerde bulunur; bu yüzden kendi sunucunuzda barındırılan bir sunucu onunla hiç karşılaşmaz.
- **Riskli eylemler bir kişiyi gerektirir.** `packages/safety` içindeki onay kuralları; botun otonomi düzeyini, her aracın riskini ve kalıcı "her zaman izin ver" izinlerini birleştirir.
- **Bir kişinin kendi bilgisayarı ödünç verilir, asla atanmaz.** Bir botun bilgisayarı her zaman çalışma alanının bulut bilgisayarlarından biridir (bir veritabanı tetikleyicisi `bots.default_computer_id` değerini kişisel bilgisayarlardan uzak tutar). Bir kişinin bilgisayarı yalnızca o kişi adına çalışan çalıştırmalarda, yalnızca izin listesindeki botlar için bir yerdir ve arka plan çalıştırmalarında (sohbet uygulamaları, takipler, webhook'lar) asla değildir; bir rutin ona yalnızca oluşturucusu öyle ayarladıysa ulaşır. Tünel izin listesini her çağrıda yeniden denetler.
- **Bot sayfaları kendi kaynaklarını (origin) alır.** Botların yayınladığı sayfalar, katı bir içerik güvenliği ilkesiyle ayrı bir adresten sunulur; bu yüzden bir sayfa uygulamanın oturumuna ulaşamaz.
- **İçerik, çalışma alanı başına bekleme sırasında şifrelenebilir**; anahtarlar yerel olarak ya da AWS KMS ile sarılır.

## Üretilen kod

`packages/contracts`, API için tek kaynaktır. `pnpm gen`, `packages/contracts/openapi.json` dosyasını yazar ([API başvurusu](/api/) olarak sunulur) ve `dart/casama_api` ile SDK'nın üretilen dosyalarını yeniden üretir. `pnpm --filter @casama/db pull`, Drizzle şemasını veritabanından yeniden üretir. Üretilen herhangi bir dosya güncel değilse CI başarısız olur.

## İşler neden böyle

Depodaki `docs/DECISIONS.md`, her tasarım kararını gerekçesiyle birlikte, `D-001` ile başlayan numaralarla kaydeder. `docs/ARCHITECTURE.md`, her özelliğin arkasındaki dosyalarla birlikte ayrıntılı, mevcut durumu yansıtan haritadır. Bilinçli yapılmış görünen bir şeyi değiştirmeden önce ikisinde de arama yapın.
