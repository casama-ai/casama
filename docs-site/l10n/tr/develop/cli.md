# CLI

`casama`, Casama'nın komut satırı istemcisidir. Herhangi bir Casama sunucusuyla konuşur: oturum açın; çalışma alanlarını ve kişilerini, model anahtarlarını ve botları yönetin; bir botla sohbet edip çalışmasını izleyin; sohbetleri, onayları, rutinleri, görevleri, takipleri, hafızayı, becerileri, eklentileri, uygulamaları, gizli anahtarları, bilgi kaynaklarını, kanalları, projeleri, Kitaplık'ı ve faturalandırmayı okuyun ve yönetin; bir botun bilgisayarına erişin; rutinleri ve becerileri dosya olarak taşıyın ve kendi sunucunuzu çalıştırın. Her komut betikler için JSON yazdırabilir.

## Kurulum

### Homebrew (macOS ve Linux)

```sh
brew install stackwares/tap/casama
```

### Sürüm ikili dosyaları

[GitHub](https://github.com/casama-ai/casama-releases/releases) üzerindeki her CLI sürümünde (`cli-v<version>` etiketli) her platform için yerel bir ikili dosya ve yanında bir SHA-256 sağlama toplamı dosyası bulunur:

| Platform | Dosya |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

İkili dosya kendi kendine yeterlidir: Dart çalışma zamanı gerekmez.

### Kaynaktan

[Dart SDK](https://dart.dev/get-dart) 3.13 veya üstü ve deponun bir klonuyla:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Bağlanın ve oturum açın

CLI, siz başka bir yeri gösterene kadar Casama Cloud (`https://api.casama.ai`) ile konuşur. Kendi sunucunuz için adresini bir kez kaydedin, ardından giriş yapın:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` parolanızı sorar (ya da `CASAMA_PASSWORD` değerini okur). Hesabınızda iki adımlı giriş varsa kimlik doğrulayıcı uygulamanızdaki kodu sorar (ya da `--code` veya `CASAMA_2FA_CODE` alır). `--magic-link` ile parola yerine size tek kullanımlık bir kod e-postalar ve onu yazmanızı ister. Bir betikte, kodla iki çalıştırmada oturum açın: `casama login -e <email> --magic-link </dev/null` e-postayı gönderir ve durur (girdisinde kod yoktur), ardından `casama login -e <email> --magic-code <code>` başka bir e-posta göndermeden oturum açar.

Çoğu komut tek bir çalışma alanında çalışır. Her seferinde `--org` vermek zorunda kalmamak için bir varsayılan ayarlayın:

```sh
casama org list
casama org use acme
```

### Ayarlar nerede durur

| Dosya | İçinde ne var |
| --- | --- |
| `~/.config/casama/config.json` | Kaydedilen `api_url` ve varsayılan `org` |
| `~/.config/casama/session.json` | Oturumunuz (erişim ve yenileme token'ları), yalnızca sizin okuyabileceğiniz şekilde |

Windows'ta klasör `%APPDATA%\casama` olur. Başka bir klasör kullanmak için, örneğin her sunucu için bir tane, `CASAMA_CONFIG_DIR` ayarlayın. CLI oturumu kendisi yeniler; `casama logout` oturumu siler.

API adresi sırasıyla şuralardan gelir: `--api`, `CASAMA_API_URL`, kaydedilen `api_url` ve son olarak `https://api.casama.ai` (Casama Cloud). `casama config`, kullanımdakini gösterir.

## Genel seçenekler

| Seçenek | Anlamı |
| --- | --- |
| `--api <url>` | Bu komut için API temel URL'si |
| `--json` | Metin yerine JSON yazdırır (bkz. [Betik yazma](#scripting-with-json)) |
| `--version` | CLI'nin sürümünü yazdırır |
| `-h`, `--help` | Herhangi bir komut için yardım; `casama help <command>` da olur |

Genel seçenekleri komuttan önce yazın: `casama --json bot list`.

Birçok komut `--org` (`-o`) alır: bir çalışma alanı kısa adı veya kimliği. Bu olmadan `casama org use` ile ayarlanan varsayılanı kullanırlar. Botlar kimlikle ya da adla (büyük/küçük harf duyarsız) belirtilebilir.

Silen, iptal eden, sıfırlayan veya para harcayan komutlar, `--yes` (`-y`) vermediğiniz sürece yalnızca ne yapacaklarını söyler. `--json` ile `{"would": ..., "confirm": "--yes"}` yazdırırlar. Uzun metin seçenekleri (`--persona`, `--instructions`, `--notes` ve benzerleri), metni bir dosyadan okumak için `@file` kabul eder.

## Komutlar

### Hesap ve oturum açma

| Komut | Ne yapar |
| --- | --- |
| `casama config [--api-url <url>]` | API adresini ve yapılandırma klasörünü gösterir; `--api-url` ile adresi kaydeder |
| `casama signup --email <email> [--password <pw>]` | Bir hesap oluşturur. Sunucu bir onay e-postası gönderirse onu onaylayın, ardından giriş yapın. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Giriş yapar. `-e`, `--email` için kısaltmadır. `--code` iki adımlı giriş kodudur; `--magic-code` e-postayla gelen tek kullanımlık koddur. |
| `casama logout` | Saklanan oturumu unutur |
| `casama whoami` | E-postanız ve her birindeki rolünüzle çalışma alanlarınız |
| `casama pair` | Bu CLI'nin gösterdiği sunucuda bir telefonda sizin adınıza oturum açan bir QR kod gösterir. Beş dakika boyunca bir kez çalışır. Paylaşmayın: onu tarayan herkes sizin adınıza oturum açar. |
| `casama account export [-o <file.zip>]` | Görebildiğiniz her şeyi JSON dosyalarından oluşan bir ZIP olarak indirir (varsayılan `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Bir bekleme süresinin ardından hesabınızı ve tek sahibi olduğunuz çalışma alanlarını siler. `--confirm` vermediğiniz sürece e-postanızı yazmanızı ister. |

`--email`, `CASAMA_EMAIL` değerinden; `--password` ise `CASAMA_PASSWORD` değerinden de gelebilir.

`pair`, Casama Cloud dahil her sunucuyla çalışır. Sunucu yalnızca kendi bilgisayarınızda veya ağınızda yanıt veriyorsa `pair` bunu söyler: başka bir yerdeki telefonun önce [uzaktan erişime](#self-hosting-selfhost) ihtiyacı vardır (`casama selfhost remote on`).

### Çalışma alanları: `org` ve `invite`

| Komut | Ne yapar |
| --- | --- |
| `casama org list` | Çalışma alanlarınız: kısa ad, ad ve rol |
| `casama org create <name> [--slug <slug>]` | Bir çalışma alanı oluşturur; sahibi siz olursunuz |
| `casama org use <slug or id>` | Diğer komutlar için varsayılan çalışma alanını ayarlar |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Birini varsayılan çalışma alanına ya da `--org` ile belirtilene davet eder (rol varsayılan olarak `member`) |
| `casama invite accept <token>` | Bir davet token'ıyla bir çalışma alanına katılır |
| `casama org members` | Çalışma alanındaki kişiler ve rolleri |
| `casama org invites` | Bekleyen e-posta davetleri |
| `casama org invite-resend <invite id>` | Bekleyen bir davet e-postasını yeniden gönderir |
| `casama org invite-revoke <invite id> [--yes]` | Bekleyen bir daveti iptal eder |
| `casama org invite-batch <file> [--role member\|admin]` | E-posta adreslerinden oluşan bir dosyadan birçok kişiyi davet eder |
| `casama org invite-links` | Kişilerin katılabileceği davet bağlantıları |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Bir davet bağlantısı oluşturur |
| `casama org invite-link-delete <link id> [--yes]` | Bir davet bağlantısını kapatır |
| `casama org requests` | Onay gerektiren bir bağlantı üzerinden katılmayı bekleyen kişiler |
| `casama org request <request id> approve\|deny` | Bir katılma isteğini onaylar veya reddeder |
| `casama org rename <new name>` | Çalışma alanının adını değiştirir |
| `casama org settings [key=value ...]` | Çalışma alanı ayarlarını gösterir ya da bazılarını değiştirir |
| `casama org mcp-keys` | Diğer araçların çalışma alanına MCP üzerinden ulaşmak için kullandığı anahtarlar |
| `casama org mcp-key-create <name>` | Bir MCP anahtarı oluşturur. Anahtar bir kez gösterilir. |
| `casama org mcp-key-delete <key id> [--yes]` | Bir MCP anahtarını iptal eder; onu kullanan araçlar çalışmayı bırakır |
| `casama org git-sync` | Çalışma alanı dosyalarının Git eşitlemesini gösterir |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Çalışma alanı dosyalarının eşitlendiği Git deposunu ayarlar veya değiştirir |
| `casama org git-sync-run` | Şimdi Git ile eşitler |
| `casama org git-sync-off [--yes]` | Git eşitleme kurulumunu kaldırır |
| `casama org encryption` | Çalışma alanının şifreleme durumunu gösterir. Anahtar değişiklikleri yalnızca API üzerinden yapılır. |

`list`, `create` ve `use` dışındaki tüm `org` komutları `--org` alır. Sunucuda e-posta sağlayıcısı olmadığında `org invite`, kişiye sizin göndermeniz için `casama invite accept <token>` satırını yazdırır.

### Model anahtarları: `credential`

Model anahtarları sunucunun kasasında saklanır ve bir daha asla gösterilmez. `key`, `credential` için bir takma addır.

| Komut | Ne yapar |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Bir anahtar ekler. `--key` yoksa anahtarı sorar (ya da `CASAMA_MODEL_KEY` değerini okur). `--label` varsayılan olarak `Default` olur. |
| `casama credential list` | Çalışma alanındaki anahtarlar: kimlik, sağlayıcı, etiket, son 4 karakter ve test durumu. Bir ChatGPT planı bunların yerine hesabını ve durumunu gösterir. |
| `casama credential test <id> [--model <model>]` | Bir anahtarı tek token'lık bir çağrıyla denetler. Başarısız olursa 1 koduyla çıkar. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Botlarınızın API anahtarı yerine onunla çalışabilmesi için ChatGPT planınızı tarayıcıda bağlar. Planı yalnızca siz kullanabilirsiniz. `--no-browser` yalnızca bağlantıyı yazdırır. |
| `casama credential remove <id>` | Bir anahtarı siler (ChatGPT oturumu önce iptal edilir) |

`add`, `list` ve `chatgpt`, `--org` alır. `--provider` şunlardan biridir: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. `openai_compatible` için `--base-url` verin (örneğin `http://localhost:11434/v1`); anahtar isteğe bağlıdır. `chatgpt` sağlayıcısını `credential add` ile değil, `credential chatgpt` ile bağlayın.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Botlar: `bot`

| Komut | Ne yapar |
| --- | --- |
| `casama bot list` | Kullanabildiğiniz botlar: kimlik, ad, durum, birincil model ve görünürlük |
| `casama bot create <name> --credential <id> [options]` | Bir bot oluşturur |
| `casama bot show <bot>` | Bir botun modeli, otonomisi, bütçesi, görünürlüğü ve karakteri |
| `casama bot export <bot> [--out <file>] [--memories]` | Botu paylaşılabilir bir dosya olarak verir. Anahtar içermez; anılar yalnızca `--memories` ile eklenir. `--out` verilmezse dosyayı yazdırır. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | `bot export` ile yapılmış bir dosyadan bot oluşturur. Kapatmadığınız sürece anılar ve rutinler de gelir. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Başka birinin botun bir kopyasını eklemesini sağlayan bir bağlantı oluşturur. Varsayılan olarak 30 gün çalışır (1 ile 365 arası). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Botun proaktif bilgilendirmelerini gösterir ya da değiştirir: günlük özet saati, ne sıklıkla tarama yapılacağı (1 ile 24 saat arası) ve günde en fazla ne kadar harcanacağı (en fazla 100) |
| `casama bot starters <bot>` | Botun boş sohbeti için önerilen ilk mesajlar |

`bot create` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `-k`, `--credential <id>` | Botun modelleri için model anahtarı (zorunlu) |
| `-m`, `--model <model>` | Birincil model. Varsayılan olarak sunucunun, anahtarın sağlayıcısı için belirlediği varsayılandır; yoksa (bir ChatGPT planı, özel bir uç nokta) anahtarın listelediği ilk modeldir. |
| `--fallback <model>` | Aynı anahtardaki bir yedek model; daha fazlası için sırayla tekrarlayın |
| `--cheap-model <model>` | Özetler, hafıza ve bilgilendirmeler için daha ucuz bir model. Bu olmadan özetler ve hafıza sağlayıcının küçük modelini (yoksa birincil modeli), bilgilendirmeler ise birincil modeli kullanır. |
| `--persona <text>` | Talimatlar ya da bunları bir dosyadan okumak için `@file.md` |
| `--autonomy <level>` | `ask_always`, `ask_risky` (varsayılan) veya `autonomous` |
| `--private` | Botu yalnızca siz görebilir ve kullanabilirsiniz |
| `--run-budget <usd>` | Tek bir çalıştırmanın harcayabileceği en yüksek tutar |
| `--daily-budget <usd>` | Botun bir günde harcayabileceği en yüksek tutar |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Sohbet: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Bir mesajla, `chat` onu gönderir, çalıştırmayı akış olarak gösterir ve çıkar. Mesaj olmadan etkileşimli bir sohbet başlatır; boş bir satır, `/exit` veya `/quit` sohbeti bitirir. Her çağrı yeni bir sohbet başlatır ve kimliğini yazdırır; birini sürdürmek için `-c <id>` (`--conversation`) verin.

Yanıt stdout'a gider. Araç adımları (`→ tool`, `✓ result`, `✗ error`), anılar, beceriler ve maliyet özeti stderr'e gider; böylece yalnızca yanıtı başka bir komuta aktarabilirsiniz:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

Bir terminalde, çalıştırmayı iptal etmek için Ctrl+C'ye bir kez, çıkmak için iki kez basın. (Windows'ta Ctrl+C, çalıştırmayı iptal etmeden CLI'den çıkar; `casama runs cancel` kullanın.)

### Sohbetler: `chats`

| Komut | Ne yapar |
| --- | --- |
| `casama chats list <bot>` | Bir botun sohbetleri, en yeniden eskiye |
| `casama chats show <conversation id> [--limit <n>]` | Bir sohbeti yazdırır: kim, ne zaman ve ne söyledi. `-n`, `--limit` için kısaltmadır: yalnızca en son `n` mesaj. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Bir sohbeti indirir (varsayılan Markdown). `--out` verilmezse yazdırır. |
| `casama chats rename <conversation id> <title>` | Bir sohbete yeni bir başlık verir |
| `casama chats share <conversation id> [--stop]` | Herkese açık, salt okunur bir bağlantı oluşturur; `--stop` bağlantıyı çalışmaz hale getirir |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Gönderilmiş bir mesajı düzenler. Sohbet o noktada dallanır ve bot yeniden yanıt verir. |
| `casama chats branch <conversation id> --from <message id>` | Bir mesajı içeren dala geçer (bir mesaj düzenlenerek oluşturulan) |
| `casama chats message-delete <conversation id> <message id> --yes` | Tek bir mesajı siler |
| `casama chats delete <conversation id> --yes` | Bir sohbeti siler |
| `casama chats clear <bot> --yes` | Bir botun tüm sohbetlerini siler |

`list` ve `clear`, `--org` alır.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Çalıştırmalar: `runs`

| Komut | Ne yapar |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Bir çalıştırmanın olaylarını, `seq` değerinden (varsayılan 0) sonrasından başlayarak, çalıştırma bitene kadar akış olarak gösterir |
| `casama runs cancel <run id>` | Bir çalıştırmayı ve başlattığı yardımcı çalıştırmaları iptal eder |
| `casama runs show <run id>` | Tek bir çalıştırma: durum, bot, süreler ve maliyet |
| `casama runs usage <run id>` | Bir çalıştırmanın neyi kullandığı ve maliyeti |

`runs watch` kaçırdığınız olayları yakalar, ardından canlı izler ve bağlantı koparsa kendiliğinden yeniden bağlanır.

### Onaylar: `approvals`

| Komut | Ne yapar |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Botların istediği onaylar (varsayılan `pending`) |
| `casama approvals approve <approval id> [--always]` | Bir botun yapmak istediği şeye izin verir; `--always` bundan sonra o araca da izin verir |
| `casama approvals deny <approval id>` | Reddeder |

### Rutinler: `routines`

| Komut | Ne yapar |
| --- | --- |
| `casama routines list [--bot <bot>]` | Çalışma alanındaki rutinler ya da tek bir botunkiler |
| `casama routines show <routine id>` | Tek bir rutin: zamanlama, durum ve talimatlar |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Bir bot için rutin oluşturur |
| `casama routines edit <routine id> [options]` | Bir rutini değiştirir. Yalnızca verdiğiniz seçenekler değişir. |
| `casama routines run <routine id> [--watch]` | Bir rutini şimdi çalıştırır; `-w` çalıştırmayı bitene kadar akış olarak gösterir |
| `casama routines delete <routine id> --yes` | Bir rutini siler |

`routines create` ve `routines edit` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `--name <name>` | Rutin adı |
| `--schedule <cron>` | `"0 9 * * 1-5"` (hafta içi saat 9'da) gibi bir cron zamanlaması |
| `--at <time>` | Bunun yerine bu saatte bir kez çalıştırır, örneğin `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Botun ne yapması gerektiği ya da `@file` |
| `--timezone <zone>` | `Europe/Berlin` gibi bir IANA saat dilimi |
| `--ends-at <date>` | Bu tarihten sonra durur |
| `--max-runs <n>` | Bu kadar çalıştırmadan sonra durur |
| `--notify`, `--no-notify` | Bittiğinde size bildirir |
| `--enable`, `--disable` | Yalnızca `edit`: rutini açar veya kapatır |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Görevler: `tasks`

| Komut | Ne yapar |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Çalışma alanındaki görevler. `--all` vermediğiniz sürece tamamlanan görevler gizlenir. `-s`, `--status` için kısaltmadır. |
| `casama tasks add <title> [options]` | Bir görev ekler |
| `casama tasks edit <id> [options]` | Bir görevi değiştirir. Yalnızca verdiğiniz seçenekler değişir. |
| `casama tasks done <id>` | Bir görevi tamamlandı olarak işaretler |
| `casama tasks comment <id> <text>` | Bir yorum ekler |
| `casama tasks comments <id>` | Bir görevin yorumlarını gösterir |
| `casama tasks delete <id> --yes` | Bir görevi ve yorumlarını siler |

`tasks add` ve `tasks edit` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `--title <title>` | Yalnızca `edit`: yeni başlık |
| `--bot <bot>` | Görevi bu bota verir (ad veya kimlik) |
| `--due <date>` | `2026-12-01` gibi bir bitiş tarihi |
| `--notes <text>` | Ayrıntılar ya da `@file` |
| `--status <status>` | `todo` (`add` için varsayılan), `in_progress`, `in_review`, `blocked` veya `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` veya `none` |
| `--label <label>` | Yalnızca `add`: bir etiket; daha fazlası için tekrarlayın |
| `--done` | Yalnızca `edit`: tamamlandı olarak işaretler |

### Takipler: `watchers`

Bir takip, bir sayfayı kontrol eder ve sayfa değiştiğinde bir botu uyandırır.

| Komut | Ne yapar |
| --- | --- |
| `casama watchers list <bot>` | Bir botun takipleri |
| `casama watchers add <bot> <url> [options]` | Bir sayfayı takip eder |
| `casama watchers edit <id> --pause\|--resume` | Kontrolü şimdilik durdurur ya da yeniden başlatır |
| `casama watchers delete <id> --yes` | Bir takibi durdurur ve siler |

`watchers add` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `--name <name>` | Takip için bir ad (varsayılan: adres) |
| `--anchor <text>` | Karşılaştırmayı bu metinden itibaren yapar (önemli kısmın hemen önündeki bir etiket) |
| `--chars <n>` | Çapadan sonra kaç karakterin karşılaştırılacağı |
| `--condition <words>` | Botu uyandırmaya değer bir değişikliğin ne olduğu, sözcüklerle |
| `--every <minutes>` | Bu kadar dakikada bir kontrol eder |
| `--where server\|mine` | `server` herkese açık sayfaları okur; `mine` oturum açılmış sayfaları kendi tarayıcınızda okur |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Hafıza: `memory`

| Komut | Ne yapar |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | Bir botun anıları, önce sabitlenmiş olanlar (`*` ile işaretli). `-s`, `--search` için kısaltmadır. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Bir anının metnini değiştirir ya da her zaman hatırlanması için onu sabitler |
| `casama memory delete <bot> <memory id> --yes` | Bir botun tek bir anıyı unutmasını sağlar |
| `casama memory import <bot> <file or -> [--dry-run]` | Başka bir asistanın `import-prompt` istemine verdiği yanıttan anıları kaydeder; `-` standart girdiyi okur. `--dry-run` neyin kaydedileceğini gösterir ve hiçbir şey kaydetmez. |
| `casama memory import-prompt` | Başka bir asistana (ChatGPT, Claude) yapıştırmak için, sizin hakkınızda bildiklerini listelemesini sağlayan bir istem yazdırır |

### Kullanım: `usage`

| Komut | Ne yapar |
| --- | --- |
| `casama usage [--period day\|month]` | Günün veya ayın başından bu yana bota göre maliyet ve token'lar (varsayılan `month`). Hiçbir botun çalıştırmadığı bilgisayar süresi ayrı bir satırda gösterilir. |

### Bilgisayarlar: `computer`

`status` dışındaki her `computer` komutu tek bir bilgisayar üzerinde çalışır: `--computer <id>` (`-c`) ya da bunu vermezseniz çalışma alanının ekip bilgisayarı. Hepsi `--org` alır.

| Komut | Ne yapar |
| --- | --- |
| `casama computer status` | Çalışma alanındaki bilgisayarlar: kimlik, ad, durum, profil ve son etkinlik |
| `casama computer start` | Bilgisayarı başlatır ya da uykudan uyandırır |
| `casama computer stop` | Dosyalarını depolamaya kaydeder ve bilgisayarı uyutur |
| `casama computer shell` | Bilgisayarda etkileşimli bir terminal açar; çıkmak için `exit` yazın |
| `casama computer files ls [path]` | Bir klasörü listeler |
| `casama computer files get <path> [-O <local file>]` | Bir dosyayı stdout'a ya da `-O` (`--output`) ile bir dosyaya indirir |
| `casama computer files put <local file> <path>` | Bir dosya yükler |
| `casama computer files rm <path>` | Bir dosyayı siler |
| `casama computer checkpoints` | Geri alma noktaları, en yeniden eskiye |
| `casama computer restore <checkpoint id>` | Bir kontrol noktasına geri döner. Bu, bilgisayarın dosyalarının yerini alır. |
| `casama computer checkpoint [--label <name>]` | Şimdi bir geri alma noktası oluşturur (varsayılan etiket `Saved from the CLI`) |
| `casama computer restart` | Uyutup yeniden başlatır. Dosyalar korunur. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Dosyalarınızı koruyarak temiz bir sisteme sıfırlar. `--erase` ana klasörü de boşaltır, yeni bir bilgisayar gibi. `--no-checkpoint` verilmedikçe önce bir geri yükleme noktası kaydedilir. |
| `casama computer update [--force] [--yes]` | Şimdi daha yeni sistemle yeniden başlatır. Dosyalar korunur; açık pencereler ve programlar kapanır. `--force`, bir komut çalışırken bile yeniden başlatır. |
| `casama computer processes` | Bilgisayarda çalışan programlar |
| `casama computer kill <pid>` | Bir programı PID'siyle durdurur (bkz. `processes`) |
| `casama computer screenshot [-O <file>]` | Ekranın bir resmini kaydeder (varsayılan `screenshot.png`) |
| `casama computer vitals` | Şu anki CPU, bellek ve disk kullanımı |
| `casama computer storage` | Kategoriye göre kullanılan disk alanı |
| `casama computer storage-clean [--yes]` | Önbellekleri ve geçici dosyaları kaldırarak yer açar (`~/workspace` asla silinmez) |
| `casama computer history` | Bilgisayarda neler olduğu, en yeniden eskiye |
| `casama computer usage` | Bu ayki bilgisayar süresi ve maliyeti |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Bir botun bilgisayarının ne olduğu için [Bilgisayarlar](/guide/computers) sayfasına bakın.

### Beceriler: `skills`

| Komut | Ne yapar |
| --- | --- |
| `casama skills catalog [query]` | Kurabileceğiniz beceriler; aramak için sözcük ekleyin |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Katalogdan bir beceriyi ya da bir GitHub URL'sindeki beceriyi kurar. `--bot` yalnızca tek bir bot için kurar; `--gallery`, kimliğin bir galeri kimliği olduğu anlamına gelir. Bir GitHub becerisi önce önizleme gösterir; `--yes` onu kurar. |
| `casama skills stats <skill id>` | Bir becerinin ne sıklıkla kullanıldığı ve ne sıklıkla işe yaradığı |
| `casama skills update <skill id> [--yes]` | Bir becerinin bekleyen güncellemesini gösterir; `--yes` onu uygular |

### Eklentiler: `plugins`

Eklentiler, bir Git deposundaki becerileri ve araçları bir bota ekler. Bkz. [Eklentiler](/develop/plugins).

| Komut | Ne yapar |
| --- | --- |
| `casama plugins list --bot <bot>` | Bir bota kurulu eklentiler |
| `casama plugins preview <git url> [--commit <sha>]` | Bir eklentinin ne kuracağı ve nelere erişebileceği |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Bir eklenti kurar. Önce önizlemeyi gösterir; `--yes` kurar. Yalnızca `--secret NAME` verilirse değeri sorar. `--device` onu kendi bilgisayarınızda çalıştırır. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Bir güncellemenin neyi değiştirdiğini gösterir; `--yes` onu uygular |
| `casama plugins settings <plugin id> key=value...` | Bir eklentinin ayarlarını değiştirir |
| `casama plugins remove <plugin id> --yes` | Bir eklentiyi botundan kaldırır |

### Uygulamalar: `apps`

| Komut | Ne yapar |
| --- | --- |
| `casama apps list [--connected]` | Bağlayabileceğiniz uygulamalar (Slack, GitHub, ...) ve hangilerinin bağlı olduğu; `--connected` yalnızca bağlantılarınızı kimlikleriyle gösterir |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Bir uygulamayı bağlar. Oturum açma tarayıcınızda açılır ve komut bunun için 3 dakikaya kadar bekler. Yöntem varsayılan olarak uygulamanın sunduğu en iyisidir; `--api-key` yoksa sorar. |
| `casama apps test <connection id \| app id \| name>` | Bir bağlantının çalıştığını denetler ve araçlarını listeler |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Bir aracın ne kadar riskli olduğunu değiştirir, böylece botlar önce sorar; daha fazlası için `--risk` seçeneğini tekrarlayın |
| `casama apps remove <connection> --yes` | Bir uygulamanın bağlantısını keser |

### Gizli anahtarlar: `secrets`

Gizli anahtarlar, botların kullanabileceği API anahtarları ve parolalardır. CLI bunların değerlerini asla göstermez.

| Komut | Ne yapar |
| --- | --- |
| `casama secrets list` | Gizli anahtar adları ve nerelerde kullanılabilecekleri |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Bir gizli anahtar kaydeder. `--host`, gönderilebileceği bir sunucudur; daha fazlası için tekrarlayın. `--bot` onu bir botla sınırlar (varsayılan: tümü); daha fazlası için tekrarlayın. `--kind totp` iki adımlı giriş için bir tohum kaydeder. `--value` yoksa sorar ve yazdığınız hiçbir şey ekrana yansımaz. |
| `casama secrets remove <id \| name> --yes` | Bir gizli anahtarı siler |
| `casama secrets requests [--all]` | Botların sizden istediği gizli anahtarlar; `--all` yanıtlanmış ve süresi dolmuş istekleri de içerir |
| `casama secrets fulfill <request id> [--value <secret>]` | Bir bota istediği gizli anahtarı verir. `--value` yoksa sorar. |
| `casama secrets decline <request id>` | Bota hayır der |

### Bilgi: `knowledge`

Bilgi kaynakları, botların arama yapabildiği web siteleri, depolar ve dosyalardır.

| Komut | Ne yapar |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Çalışma alanının bilgi kaynakları ya da tek bir botunkiler |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Bir kaynak ekler |
| `casama knowledge sync <id>` | Bir kaynağı şimdi yeniden okur |
| `casama knowledge remove <id> --yes` | Bir kaynağı ve ondan okunanları siler |

`knowledge add` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `-b`, `--bot <bot>` | Kaynağı yalnızca tek bir bota verir (varsayılan: tüm çalışma alanı) |
| `--url <url>` | Okunacak bir web sitesi |
| `--max-pages <n>` | Web sitesinden okunacak sayfa sayısı |
| `--repo <url>` | Bir GitHub deposu URL'si |
| `--sync-every-hours <n>` | Depoyu bu sıklıkla yeniden okur |
| `-f`, `--file <file>` | Yüklenecek bir dosya; daha fazlası için tekrarlayın |
| `--integration <id>` | Okunacak bir bağlantı kimliği; `--documents` ile kullanılır |
| `--documents <json>` | `{tool, args, title}` öğelerinden oluşan bir JSON listesi ya da `@file` |

### Kanallar: `channels`

Kanallar, bir bota ulaşılabilen yerlerdir.

| Komut | Ne yapar |
| --- | --- |
| `casama channels list --bot <bot>` | Bir botun kanalları |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Bir kanal ekler. `<kind>` değeri `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` veya `jira` olur. Her seçenek tekrarlanabilir; yalnızca `--secret key` verilirse değeri sorar. Slack için `channels slack` kullanın. |
| `casama channels slack --bot <bot> [--no-browser]` | Bir botu Slack'e bağlar. Slack kurulum sayfasını açar. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Bir kanalı yeniden adlandırır, izin verilen gönderenleri değiştirir ya da kanalı açar veya kapatır |
| `casama channels events <id>` | Bir kanala gelen ve kanaldan giden son mesajlar |
| `casama channels remove <id> --yes` | Bir kanalı siler |

### Projeler: `projects`

Bir projenin, lider bir botun üzerinde çalıştığı bir hedefi, planı ve kilometre taşları vardır.

| Komut | Ne yapar |
| --- | --- |
| `casama projects list` | Çalışma alanının projeleri |
| `casama projects show <project id>` | Planı ve kilometre taşlarıyla tek bir proje |
| `casama projects create <name> --bot <bot> [options]` | Bir botun yönettiği bir proje başlatır |
| `casama projects edit <project id> [options]` | Bir projeyi değiştirir. Yalnızca verdiğiniz seçenekler değişir. |
| `casama projects approve-plan <project id>` | Botun işe başlaması için önerilen planı onaylar |
| `casama projects signoff <project id> <milestone id>` | Tamamlanan bir kilometre taşını onaylayıp kapatır |

`projects create` ve `projects edit` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `--title <title>` | Yalnızca `edit`: yeni ad |
| `--status <status>` | Yalnızca `edit`: `active`, `paused`, `cancelled` veya `done` |
| `--goal <text>` | Projenin amacı ya da `@file` |
| `--done <text>` | Ne zaman tamamlanmış sayılacağı ya da `@file` |
| `--plan <markdown>` | Yalnızca `edit`: plan ya da `@file` |
| `--budget <usd>` | USD cinsinden harcama sınırı |
| `--deadline <date>` | `2026-12-31` gibi bir bitiş tarihi |
| `--autonomous`, `--no-autonomous` | Botun sormadan çalışmaya devam etmesine izin verir |

### Kitaplık: `library`

Kitaplık, botlarınızın yaptığı dosyaları ve sayfaları tutar.

| Komut | Ne yapar |
| --- | --- |
| `casama library list [options]` | Botların yaptığı dosyalar ve sayfalar |
| `casama library show <id>` | Tek bir dosyanın veya sayfanın ayrıntıları |
| `casama library download <id> [--out <path>]` | Bir dosyayı veya sayfayı bu bilgisayara kaydeder. `-O`, `--out` için kısaltmadır: bir dosya veya klasör (varsayılan: öğenin adı, geçerli klasörde). |
| `casama library duplicate <id>` | Bir kopya oluşturur |
| `casama library rename <id> <new title>` | Ona yeni bir başlık verir |
| `casama library delete <id> --yes` | Siler. 30 gün boyunca geri yüklenebilir, sonra kalıcı olarak silinir. |
| `casama library restore <id>` | Son 30 günde silinen bir şeyi geri getirir (bkz. `list --deleted`) |

`library list` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `--project <id>` | Yalnızca bu proje |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` veya `file` |
| `-s`, `--search <words>` | Başlıklarda arar |
| `--bot <bot>` | Yalnızca bu botun yaptıkları |
| `--deleted` | Son 30 günde silinenleri gösterir |
| `--limit <n>` | Kaç tane, 1 ile 100 arası |

### Faturalandırma: `billing`

| Komut | Ne yapar |
| --- | --- |
| `casama billing show` | Plan, dönem, koltuklar ve krediler |
| `casama billing usage` | Bu ayın faturalandırılabilir kullanımı ve son kredi kayıtları |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Bir plan için ödeme işlemini başlatır (dönem varsayılan olarak `monthly`). Plan değişikliği size fatura çıkarabilir; bu yüzden `--yes` olmadan yalnızca ne olacağını söyler. `--no-browser` verilmedikçe ödeme sayfasını açar. |
| `casama billing portal [--no-browser]` | Ödeme yöntemlerini ve faturaları yönetme sayfasını açar. `--no-browser` ile yalnızca bağlantıyı yazdırır. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Dosya olarak rutinler ve beceriler: `files`

| Komut | Ne yapar |
| --- | --- |
| `casama files export <folder>` | Çalışma alanının rutinlerini ve becerilerini bir klasöre yazar |
| `casama files import <folder> [--dry-run]` | Bir klasörden rutinler ve beceriler oluşturur ve günceller. Herhangi bir dosyada hata varsa 1 koduyla çıkar. |

İkisi de çalışma alanı yöneticileri içindir. `import`, adları `.` ile başlayan dosya ve klasörleri atlar (yani `.git` güvendedir), hiçbir şeyi silmez ve oluşturulanlar için `+`, güncellenenler için `~`, hatalar için `!` yazdırır. Biçim için [Dosya olarak rutinler ve beceriler](/develop/workspace-files) sayfasına bakın.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Siteler ve alan adları: `sites` ve `domains`

| Komut | Ne yapar |
| --- | --- |
| `casama sites list` | Çalışma alanının yayınlanmış siteleri |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Bir sayfayı `<name>.<sites zone>` adresinde web'e koyar; sayfa herkese açık olur |
| `casama sites unpublish <page id>` | Sayfayı web'den kaldırır; sayfa yeniden özel olur |
| `casama domains list` | Alan adları ve durumları |
| `casama domains show <domain>` | Sunucular, durumlar ve eklenecek DNS kayıtları; DNS'in şu an ne gösterdiğiyle birlikte |
| `casama domains connect <name> [--page <page id>]` | Sahip olduğunuz bir alan adını bağlar (yöneticiler) ve eklenecek kayıtları yazdırır |
| `casama domains check <domain>` | DNS'i ve sertifikayı şimdi denetler |
| `casama domains disconnect <domain>` | Bağlantıyı keser; satın alınmış bir alan adı kayıtlı kalır |

`<domain>` bir ad veya kimliktir. Bir alan adını satın alma, yenileme ve başka yere taşıma uygulamadan yapılır. Bkz. [Siteler ve alan adları](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Kendi sunucunuzda barındırma: `selfhost`

`selfhost`, Docker Compose ile [kendi sunucunuzda barındırılan](/self-hosting/) bir sunucu kurar ve çalıştırır. Kaynak kod gerektirmez: `install` sürümü indirir. Diğer komutları kurulum klasörünüzden çalıştırın ya da `--dir <path>` (veya `CASAMA_SELFHOST_DIR`) ile o klasörü gösterin. `--dir`, hemen `selfhost` sözcüğünden sonra gelir: `casama selfhost --dir /srv/casama status`. Uzaktan erişim açıkken `up`, `down`, `status` ve `logs`, Casama Link bağlayıcısını da kapsar (hizmetinin adı `connector`).

| Komut | Ne yapar |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | En yeni sürümü indirir, ayarlarını ve gizli anahtarlarını yazar, imajları çeker ve sunucuyu başlatır |
| `casama selfhost update` | Yedek alır, en yeni sürümü kurar ve sağlığını denetler; denetim başarısız olursa önceki imajlara geri döner |
| `casama selfhost license` | Sunucunun lisansını görün ya da ona bir lisans verin. Bkz. [Lisanslar](/self-hosting/licenses) |
| `casama selfhost license personal` | Casama hesabınızla ücretsiz kişisel lisansı alır |
| `casama selfhost cloud-models on [--workspace <name>]` | Sunucunun botlarını, Casama çalışma alanlarınızdan birinin ödediği Casama Cloud modelleriyle çalıştırır. CLI'nin sunucuda yönetici olarak oturum açmış olması gerekir |
| `casama selfhost cloud-models status` / `off` | Sunucunun Casama Cloud modellerini kullanıp kullanmadığı ve kimin ödediği; `off`, her botu daha önce kullandığı anahtara geri döndürür |
| `casama selfhost up` | Yığını başlatır |
| `casama selfhost down` | Yığını durdurur; veriler korunur |
| `casama selfhost status` | Hizmetler ve sağlık durumları |
| `casama selfhost logs [service...] [-f]` | Son 200 günlük satırı (varsayılan hizmetler: `api` ve `worker`); `-f` canlı izler |
| `casama selfhost backup [options]` | Veritabanını, Vault anahtarını, bilgisayar arşivlerini, Kitaplık dosyalarını ve `.env` dosyasını zaman damgalı bir klasöre yedekler |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Bir yedeği geri yükler. Bu, mevcut verilerin yerini alır. |
| `casama selfhost remote on [options]` | Kendi bilgisayarınızdaki bir sunucuya, Casama Link üzerinden telefonunuzun ulaşabileceği bir adres verir: alan adı yok, açık port yok. Bir tarayıcıda bir kodu onaylayın; yığın bu adresle yeniden başlar. |
| `casama selfhost remote off [-v]` | Yeniden yalnızca bu bilgisayar. Bağlantı ve adres bir sonraki sefer için saklanır. |
| `casama selfhost remote status` | Adres, dışarıdan yanıt verip vermediği ve vermiyorsa nerede takıldığı |
| `casama selfhost remote link [options]` | Kendi alan adı olan bir sunucuyu Casama Cloud'a bağlar; böylece bildirimleri App Store ve Google Play'deki uygulamalara ulaşır. Adres oluşturulmaz. |

`remote on` ve `remote link` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `--name <name>` | Bu sunucunun Casama Cloud'daki adı (varsayılan: bu makinenin adı) |
| `--relink` | Bu sunucunun zaten bir anahtarı olsa bile yeniden bağlar |
| `--no-browser` | Yalnızca bağlantıyı yazdırır; tarayıcı açmayı denemez |
| `-v`, `--verbose` | Sunucu yeniden başlarken yükleyicinin çıktısını gösterir |
| `--cloud <url>` | Kendi çalıştırdığınız bir bulut için Casama Cloud adresi (ya da `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Yalnızca `remote on`. Uzaktan erişim açıkken davet ettiğiniz kişilerin hesap açmasına izin verir ya da kayıtları kapatır. Verilmezse: yeni bir adres için kapalı, zaten açık olan bir adres için değişmez. |

`remote on`, yığının çalışıyor olmasını ve kendi hesabınızın sunucuda zaten bulunmasını gerektirir: uzaktan erişim kayıtları kapatır ve o zamana kadar kaydolan ilk hesap sunucunun sahibi olur. Hesabı önce uygulamada ya da `casama signup` ile oluşturun. Daha fazlası için [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) sayfasına bakın.

`install` seçenekleri: `--domain` (otomatik HTTPS ile herkese açık alan adı) veya `--local` (yalnızca bu makine, düz HTTP). Bkz. [Bir sunucuya kurun](/self-hosting/server).

`backup` seçenekleri:

| Seçenek | Anlamı |
| --- | --- |
| `--out <folder>` | Yedeklerin gideceği yer (varsayılan `casama-backups`) |
| `--encrypt` | Her dosyayı [age](https://age-encryption.org) ile şifreler |
| `--recipient <key>` | Şifrelemede kullanılacak bir age genel anahtarı (`age1...`) veya SSH genel anahtarı; daha fazlası için tekrarlayın. `CASAMA_BACKUP_RECIPIENTS` değerinden de (virgülle ayrılmış) okunur. |
| `--keep <n>` | `--out` içinde yalnızca en yeni `n` yedeği tutar |
| `--keep-days <n>` | `n` günden eski yedekleri kaldırır. `--keep` ile birlikte kullanıldığında bir yedek ancak ikisinin de dışında kalırsa silinir. |

Şifreleme için `age` programının kurulu olması gerekir. Şifreli bir yedeği geri yüklemek için `--identity` (age kimlik dosyanız) gerekir. Vault anahtarı olmayan bir yedek geri yüklenir, ancak yeni makinede özgün anahtar zaten yoksa kayıtlı gizli anahtarların (model anahtarları, uygulama oturumları) yeniden girilmesi gerekir. Yedekleme zamanlamaları ve yükseltmeler için [İşletim](/self-hosting/operations) sayfasına bakın.

### Bir proje başlatın: `init`

`init`, Casama üzerinde geliştirmek için bir proje iskeleti oluşturur; kodlama ajanınıza biçimin kurallarını ve sınırlarını, işini nasıl denetleyeceğini ve belgelerin nerede olduğunu anlatan bir `AGENTS.md` ile birlikte. Çevrimdışı çalışır ve oturum açmayı gerektirmez.

| Komut | Ne oluşturur |
| --- | --- |
| `casama init plugin [folder]` | Bir [Agent Plugins 1.0](/develop/plugins) eklentisi: `plugin.json`, `server/` içinde bağımlılığı olmayan bir Node MCP sunucusuyla `mcp.json`, `skills/<name>/` içinde bir beceri, bir `README.md` ve eklenti denetimini çalıştıran bir GitHub iş akışı |
| `casama init pack [folder]` | Bir [paket](/develop/packs): yukarıdaki eklenti ve ek olarak bir bot, haftalık bir rutin ve bir soru içeren `com.casama/` |
| `casama init skill [folder]` | Tek bir [beceri](/guide/skills): adını taşıyan bir `SKILL.md` ile klasör |
| `casama init bot [folder]` | Örnek bir beceri ve rutin içeren bir [bot şablonu](/develop/bot-templates), `<name>.casama-bot.json` |
| `casama init routine [folder]` | `casama files import` için bir [rutin dosyası](/develop/workspace-files#routine-files), `<name>.md` |

Klasör varsayılan olarak geçerli klasördür; ad ise klasörün adının küçük harfli ve tireli halidir (`My Plugin`, `my-plugin` olur). `--name <name>` (`-n`) bunun yerine adı belirler: bir eklenti veya beceri için zaten geçerli bir ad olmalıdır; bir bot veya rutin için görünen addır ve dosya buna göre adlandırılır. `init`, `--force` vermediğiniz sürece hiçbir dosyanın üzerine yazmaz; aksi halde hiçbir şey yazmaz ve 1 koduyla çıkar. Yazdığı dosyaları ve sonra ne yapılacağını yazdırır.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Her `AGENTS.md`, [llms.txt](https://docs.casama.ai/llms.txt) dosyasını, ilgili sayfanın `.md` sürümünü, Claude Code için Casama'nın ajan kitini (`/plugin marketplace add casama-ai/casama`, ardından `/plugin install casama-dev@casama`) ve `https://api.casama.ai/mcp/docs` adresindeki belge MCP sunucusunu gösterir.

### Galeriden başlayın: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]`, galerideki bir başlangıç botunu, her kurulum sorusu varsayılan yanıtıyla doldurulmuş olarak bir [bot şablonu](/develop/bot-templates) (`<id>.casama-bot.json` ve bir `AGENTS.md`) şeklinde yazar. `casama init --from-gallery plugin/<id> [folder]`, incelenmiş bir galeri eklentisinin klasörünü, galerinin incelediği commit'teki haliyle GitHub'dan kopyalar. Klasör varsayılan olarak öğenin kimliğidir. Diğer `init` komutları gibi, `--force` vermediğiniz sürece hiçbir dosyanın üzerine yazmaz. Kimlikleri `casama gallery search` ile bulun.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Paketler: `packs`

[Paketler](/develop/packs), botları, becerileri, rutinleri, uygulamaları ve görünümleri tek bir kurulumla bir çalışma alanına getirir.

| Komut | Ne yapar |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Bir paketin getirdiklerini gösterir: botlar, beceriler, rutinler, uygulamalar, görünümler, araçlar, sorular, gizli anahtarlar ve nelere erişebileceği |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Paketi kurar. Bir bağlantı, önizlemesinin gösterdiği commit'i kurar; bu bilgisayardaki bir klasör dosya olarak gönderilir. O çalışma alanında paketleri bir yönetici onaylıyorsa 202 yanıtı verir |
| `casama packs list` | Kurulu paketler |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Daha yeni sürümü fark olarak gösterir; `--yes` onu uygular. Düzenledikleriniz, `--take` onları belirtmedikçe sizde kalır |
| `casama packs remove <pack id> [--delete-bots]` | Paketi kaldırır; aksini söylemediğiniz sürece botları ve düzenledikleriniz kalır |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Botları bir paket klasörüne ya da 30 günlük bir paylaşım bağlantısına dönüştürür. Anahtara benzeyen satırlar listelenir; `--share`, `--ignore-findings` verilmedikçe bunları reddeder |

Diğer çalışma alanı komutları gibi hepsi `--org` alır.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### Galeri: `gallery`

| Komut | Ne yapar |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | [Galeride](https://gallery.casama.ai) beceri, uygulama, rutin, bot, eklenti, set ve görünüm arar. `--type` (`-t`) birden fazla kez verilebilir: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Her eşleşmenin türünü ve kimliğini, açıklamasını ve sayfasını yazdırır. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | İnternet erişimi olmayan bir sunucu için galerinin bir kopyasını indirir: tüm katalog dosyaları, `manifest.json`, `manifest.sig` ve her öğenin dosyaları. |

`mirror`, herhangi bir şey yazmadan önce her katalog dosyasını `manifest.json` içindeki SHA-256 değerine, her öğenin dosyalarını da katalog kaydındaki karma değerine karşı denetler. Bir genel anahtarla (`--public-key` ya da `CASAMA_GALLERY_PUBLIC_KEY`) kataloğun Ed25519 imzası olan `manifest.sig` dosyasını da denetler ve eksik ya da yanlış bir imzayı reddeder. Anahtar olmadan, kopyanın imzasının denetlenmediğini söyler. `--json-only`, öğe dosyalarını atlar. Klasörü HTTP üzerinden sunun ve sunucunun `GALLERY_URL` değerini onun adresine ayarlayın (bkz. [Yapılandırma](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

İki komut da oturum açmayı gerektirmez. `--gallery <url>` (ya da `CASAMA_GALLERY_URL`), bu komutları ve `init --from-gallery` komutunu aynı düzende kurulmuş başka bir kataloğa yönlendirir.

## JSON ile betik yazma

`--json` ile bir komut, sonucunu stdout'a JSON olarak yazdırır; bu genellikle API'nin kendi yanıt gövdesidir:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` ve `runs watch`, satır başına bir çalıştırma olayı zarfı yazdırır (JSON Lines); [HTTP API'nin olaylarıyla](/develop/api#the-event-envelope) aynı yapıdadır:

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Hatalar stderr'e `{"error": "<code>", "message": "..."}` olarak gider. Kod, varsa API'nin sorun kodudur (`forbidden`, `run_finished`, ...) ya da CLI'nin kendi kodlarından biridir: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` ve `http_<status>` (örneğin `http_502`: sunucu, sorun gövdesi olmayan bir hatayla yanıt verdi; çoğunlukla bir proxy ya da yanlış bir adres). Yeni komutlar şunları ekler: `file_not_found` (var olmayan bir `@file` veya dosya bağımsız değişkeni), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` hiç adres bulamadı), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` ve `connect_expired` (`apps connect`). `selfhost`, `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` ve `no_account` kodlarını ekler; `selfhost remote` ise Casama Cloud'un kodlarını (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...) aynen iletir. `init`, `file_exists` kodunu ekler. `gallery` ve `init --from-gallery`, `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` ve `plugin_too_big` kodlarını ekler.
- İstemler (parola, iki adımlı giriş kodu) önce ortam değişkenlerini okur; böylece betikler asla girdi beklemez: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Ortam değişkenleri

| Değişken | Ne için kullanılır |
| --- | --- |
| `CASAMA_API_URL` | `--api` verilmediğinde API adresi |
| `CASAMA_CONFIG_DIR` | `~/.config/casama` yerine kullanılacak yapılandırma klasörü |
| `CASAMA_EMAIL` | `login` ve `signup` için `--email` |
| `CASAMA_PASSWORD` | `login` ve `signup` için parola |
| `CASAMA_2FA_CODE` | `login` için iki adımlı giriş kodu |
| `CASAMA_MODEL_KEY` | `credential add` için anahtar |
| `CASAMA_APP_KEY` | `--api-key` verilmediğinde `apps connect --method api_key` için API anahtarı |
| `CASAMA_SECRET_VALUE` | `--value` verilmediğinde `secrets add` ve `secrets fulfill` için değer |
| `CASAMA_SELFHOST_DIR` | `selfhost` için kurulum klasörü |
| `CASAMA_BACKUP_RECIPIENTS` | `selfhost backup --encrypt` için age alıcıları |
| `CASAMA_CLOUD_URL` | `--cloud` verilmediğinde `selfhost remote` için Casama Cloud adresi |
| `CASAMA_GALLERY_URL` | `--gallery` verilmediğinde `gallery` ve `init --from-gallery` için galeri adresi |
| `CASAMA_GALLERY_PUBLIC_KEY` | `--public-key` verilmediğinde `gallery mirror` komutunun `manifest.sig` dosyasını denetlemek için kullandığı genel anahtar |

## Çıkış kodları

| Kod | Anlamı |
| --- | --- |
| 0 | Başarılı |
| 1 | Bir hata (stderr'e yazdırılır), başarısız olan bir çalıştırma (`chat`, `runs watch`), başarısız olan bir anahtar (`credential test`) ya da hatalı dosyalar (`files import`) |
| 64 | Yanlış kullanım: eksik bir bağımsız değişken veya bilinmeyen bir seçenek |
| 130 | Bir çalıştırma sırasında Ctrl+C'ye iki kez bastınız |

Çoğu `selfhost` komutu, çalıştırdığı programın (`docker`) koduyla çıkar.

## İlgili

- [HTTP API](/develop/api): CLI'nin çağırdığı
- [Dart SDK](/develop/sdk): CLI'nin üzerine kurulduğu kitaplık
- [Dosya olarak rutinler ve beceriler](/develop/workspace-files)
- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Bilgisayarlar](/guide/computers)
