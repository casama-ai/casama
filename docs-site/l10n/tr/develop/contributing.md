# Casama'ya katkıda bulunun

Casama açık kaynaktır; hata raporları, belge düzeltmeleri, testler ve özellikler hepsi memnuniyetle karşılanır. Bu sayfa bir geliştirme makinesini çalışır hale getirir, denetimlerin nasıl çalıştırılacağını gösterir ve bir değişikliğin nasıl kabul edildiğini açıklar. Kodun haritası için önce [Casama nasıl inşa edildi](/develop/architecture) sayfasını okuyun.

- Bir hata mı buldunuz? Yeniden oluşturma adımlarıyla birlikte [bir issue açın](https://github.com/casama-ai/casama/issues/new/choose).
- Büyük bir değişiklik mi planlıyorsunuz? Yazmadan önce yaklaşım üzerinde anlaşmak için önce bir [tartışma](https://github.com/casama-ai/casama/discussions) başlatın.
- Bir güvenlik sorunu mu buldunuz? Issue açmayın. [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md) dosyasındaki adımları izleyin.
- Başlamak için küçük bir şey mi istiyorsunuz? Bir [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) arayın ve onu üstlendiğinizi söyleyin.

## Depoda neler var

[`casama-ai/casama`](https://github.com/casama-ai/casama), Casama'nın açık parçalarını içerir: uygulamalar (Apple Watch ve Wear OS uygulamalarıyla birlikte `client/`), tarayıcı uzantısı (`apps/extension`), `computerd`, CLI ve SDK'lar (`dart/`, `packages/client`), MCP sunucusu ve eklenti denetleyicisi, API şemaları (`packages/contracts`), güvenlik kuralları (`packages/safety`), botun bilgisayar imajı ve ağ koruması (`infra/`), Casama üzerinde geliştirme kiti ve bu belgeler. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) her klasörü listeler.

Casama Engine (Casama Cloud'un arkasındaki API, worker, ajan ve veritabanı) açık kaynak değildir ve depoda bulunmaz; bu yüzden ondaki değişiklikler pull request olarak gönderilemez. İhtiyacınızı bir issue'da bize anlatın. Uygulamalar ve CLI, Casama Cloud'a karşı çalışır.

## Gerekenler

| Araç    | Sürüm                                  | Ne için kullanılır                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 veya daha yeni (bkz. `.nvmrc`)               | TypeScript paketleri ve uzantı  |
| pnpm    | 12 (`package.json` içindeki `packageManager`)  | JavaScript bağımlılıkları                    |
| Dart    | 3 (kararlı)                               | CLI, SDK'lar ve `computerd`              |
| Flutter | 3.50                                     | Uygulamalar                                   |

macOS'te: `brew install node pnpm`, ardından Flutter'ı kurun. Ubuntu ve Debian'da: `npm install -g pnpm@12` (ya da `corepack enable`), ardından Flutter. Linux masaüstü uygulaması için derleme paketlerini de kurun:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` isteğe bağlıdır: o olmadan Linux uygulamasından ekran paylaşımında sistem sesi olmaz.

Ardından depoyu klonlayın ve JavaScript bağımlılıklarını kurun:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Uygulamayı çalıştırın

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

İsterseniz `macos` yerine `-d linux`, `-d chrome`, bir iOS simülatörü ya da bir Android emülatörü kullanın. Uygulama ihtiyaç duyduğu diğer her şeyi API'den alır; bu yüzden tek ayar API adresidir. Casama hesabınızla oturum açın. Resmi mağaza derlemelerini Stackwares yapar.

### Harita kartları

Botların sohbette çizdiği haritalar, döşemelerini şu sırayla denenen dört kaynaktan birinden yükler: Google Map Tiles, MapTiler, HERE, ardından OpenStreetMap. Anahtarı olmayan bir kaynak atlanır. Biri başarısız olduğunda (reddedildiğinde, hız sınırına takıldığında, çevrimdışı olduğunda), o uygulama oturumundaki sonraki tüm haritalar bir sonrakine geçer.

Anahtarları uygulamayı derlerken `--dart-define` ile ya da `--dart-define-from-file` seçeneğine verilen bir dosyayla iletin:

| Ayar | Kaynak |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Anahtar olmadan haritalar OpenStreetMap'in herkese açık döşemelerini kullanır. Bir Google anahtarına günlük kota koyun; böylece fazla trafik ücret yerine bir sonraki kaynağa düşen bir ret alır. HERE'de uyarılar var ama kesin bir harcama sınırı yok; bu yüzden kullanımı izlemiyorsanız anahtarını boş bırakın.

## CLI'yi çalıştırın

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Tüm komutlar için [CLI](/develop/cli) sayfasına bakın.

## Belgeleri çalıştırın

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Denetimleri çalıştırın

Push etmeden önce değişikliğinizle ilgili olanları çalıştırın. Deponun CI'ı her pull request'te hepsini çalıştırır.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Tek bir paket için adını kullanın: `pnpm --filter @casama/safety test`. Tek bir uygulama test dosyası için: `(cd client && flutter test test/<file>_test.dart)`.

- **Hiçbir test gerçek bir modeli veya Casama Cloud'u çağırmaz.** Uygulama testleri sahte bir arka uca karşı çalışır; CLI'nin uçtan uca testleri ise `CASAMA_E2E_API` bir sunucuyu göstermedikçe atlanır.
- **Windows'ta ilk `flutter test` dakikalar sürer.** Flutter'ın yerel derleme kancaları (sqlite3, flutter_soloud, cnativeapi ve diğerleri) `PATH` her değiştiğinde yeniden derlenir; bu yüzden PowerShell, Git Bash ve başka bir terminal arasında geçiş yapmak bir kerelik yaklaşık 2,5 dakikaya mal olur. Buna ek olarak, Windows Defender paket önbelleğini tararken ilk derleme 2–3 dakika "loading" aşamasında bekler. Bundan sonra bir test dosyası yaklaşık 15 saniye sürer. Hızlandırmak için testleri tek bir tür kabuktan çalıştırın ve çalışma kopyası, `%LOCALAPPDATA%\Pub\Cache` ve Flutter SDK için Defender dışlamaları ekleyin (yönetici) ya da bunları bir Dev Drive'a koyun.
- **Windows'ta Android derlemeleri:** JDK, SDK, emülatörler ve sürüm araçları [Windows'ta Android derlemeleri](./android-windows.md) sayfasındaki gibi kurulur.

## Her değişiklik için kurallar

1. **Yalnızca açık klasörler.** `LICENSING.md` içinde listelenen klasörleri değiştirin. Kök `package.json`, `pnpm-workspace.yaml`, `pnpm-lock.yaml` ve diğer kök yapılandırma dosyaları eşitleme tarafından yazılır; değişikliğiniz bunlardan birinin değişmesini gerektiriyorsa bunu pull request'te belirtin.
2. **Önce sözleşmeler.** Rotaları ve şemaları `packages/contracts` içinde değiştirin, `pnpm gen` çalıştırın ve yazdıklarını commit edin. Üretilen Dart istemcisini (`dart/casama_api`) asla elle düzenlemeyin.
3. Kodda, günlüklerde, fixture'larda veya test çıktısında **gizli bilgi olmasın**.
4. **Her değişiklikle birlikte testler.** Bir test başarısız olursa nedenini düzeltin; testi atlamayın.
5. **Uygulamadaki metinler** `client/lib/l10n/app_en.arb` dosyasına girer.
6. **Yeni bağımlılıklar** en son uyumlu sürümlerinde ve klasörün lisansıyla uyumlu olmalıdır. Yükseltmeleri ayrı bir commit'e koyun.
7. **Belgeler, anlattıkları davranışla birlikte değişir.** Kullanıcı belgeleri `docs-site/` içinde durur.
8. **Yalnızca dokunduğunuzu biçimlendirin.** Değiştirdiğiniz TypeScript dosyalarında `npx biome check --write <files>`, oluşturduğunuz Dart dosyalarında `dart format <files>` çalıştırın. Mevcut uygulama kodu `dart format` genişliğinde değildir; bu yüzden mevcut Dart dosyalarını elle düzenleyin. Klasörlerin tamamını yeniden biçimlendirmeyin.

## Bir değişiklik gönderin

1. Depoyu fork edin ve `main` dalından bir dal oluşturun.
2. Değişikliğinizi testlerle birlikte küçük, odaklı commit'lerle yapın.
3. Her commit'i imzalayın (sign-off):

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Bu, [Developer Certificate of Origin](https://developercertificate.org/) belgesini onaylayan bir `Signed-off-by` satırı ekler: değişikliği sizin yazdığınızı ya da göndermeye hakkınız olduğunu.
4. `casama-ai/casama` üzerinde bir pull request açın ve şablonu doldurun: neyin değiştiği, neden ve nasıl test ettiğiniz.
5. İlk pull request'inize yorum yazarak tek seferlik [Katkıda Bulunan Lisans Sözleşmesi'ni](https://github.com/casama-ai/casama/blob/main/CLA.md) imzalayın: "I have read the Casama CLA (CLA.md) and I agree to it."

Bir bakımcı, genellikle birkaç gün içinde inceler. Küçük pull request'ler en hızlı incelenir.

**Değişikliğinizi aldığımızda ne olur:** herkese açık depo, Casama'nın özel deposunun bir kopyasıdır ve her seferinde bir eşitleme commit'iyle güncellenir. Bir bakımcı pull request'inizi sizi ortak yazar olarak ekleyerek özel depoya kopyalar ve orada tüm denetimleri çalıştırır. Değişikliğiniz ardından bir sonraki eşitleme commit'iyle gelir ve pull request'inizi o commit'in bağlantısıyla kapatırız. Yani pull request birleştirilmiş değil kapatılmış görünür, ancak değişiklik de katkıdaki adınız da depoya girer.

## Lisanslar

Uygulamalar, `computerd` ve güvenlik kuralları (bir botun ne zaman önce sorması gerektiği, web sitelerinde asla neler yapamayacağı, bir çalışma alanında kimin neler yapabileceği, sessiz saatler ve gizli anahtarların nasıl gizlendiğine dair kurallar), botun bilgisayar imajı ve ağ koruması AGPL-3.0 altındadır. SDK'lar, CLI, MCP sunucusu, eklenti kiti, örnekler ve bu belgeler Apache-2.0 altındadır; böylece Casama üzerinde geliştirdikleriniz herhangi bir lisansı kullanabilir. Casama Cloud, açık kaynak olmayan Casama Engine üzerinde çalışır. Katkınız, değiştirdiğiniz klasörün lisansı altında yayımlanır ve her katkı tek seferlik [Katkıda Bulunan Lisans Sözleşmesi](https://github.com/casama-ai/casama/blob/main/CLA.md) gerektirir. Ayrıntılar [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) dosyasında, fork'lar için Casama adının kullanımı ise [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) dosyasındadır.
