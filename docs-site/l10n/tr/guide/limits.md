# Sınırlar

Casama'daki tüm varsayılan sınırlar, zaman aşımları, bütçeler ve üst sınırlar; bir çalıştırma veya arama bunlara ulaştığında ne olduğu ve bunları değiştirip değiştiremeyeceğiniz. Bir arka plan veya sohbet çalıştırması bir sınırda sona erdiğinde ne olduğu için bkz. [Bir çalıştırma bir sınıra ulaştığında](/guide/usage#when-a-run-hits-a-limit); canlı aramalar için bkz. [Canlı bir arama bir sınır nedeniyle sona erdiğinde](#when-a-live-call-ends-for-a-limit).

## Çalıştırmalar, bilgilendirmeler ve bütçeler

| Sınır | Varsayılan | Ulaşıldığında | Değiştirebilir misiniz? | Ayrıntılar |
| --- | --- | --- | --- | --- |
| Çalıştırma başına adım | Plana göre: Ücretsiz 40, Plus 60, Pro 100, Max 150; kendi sunucunuzda barındırıldığında 100 | Bot nereye kadar geldiğini söyler ve çalıştırma `max_steps_exceeded` ile sona erer; devam etmek için **Devam et**'e dokunun | Planınızla | [Kullanım](/guide/usage#other-limits-on-every-run) |
| Bilgilendirme başına adım (özetler ve göz atmalar) | 8 (artı uygulama okuması başına 8.000 karakter) | Bilgilendirme `max_steps_exceeded` ile sona erer; uzun uygulama sonuçları kırpılır | Hayır (sabit) | [Rutinler](/guide/routines#check-ins) |
| Çalıştırma başına süre | 30 dakika | Çalıştırma `wall_time_exceeded` ile sona erer | Hayır (sabit) | [Kullanım](/guide/usage#other-limits-on-every-run) |
| Botun çalıştırma başına bütçesi | $1 | Çalıştırma `budget_exceeded` ile sona erer | Evet (CLI, API veya botları yöneten bir bot) | [Kullanım](/guide/usage#bot-budgets) |
| Botun günlük bütçesi | $10 (UTC günü) | Etkin çalıştırmalar durur ve UTC gece yarısına kadar yeni çalıştırmalar reddedilir (`daily_budget_exceeded`) | Evet (CLI, API veya botları yöneten bir bot) | [Kullanım](/guide/usage#bot-budgets) |
| Çalıştırma başına ücretli uygulama çağrısı (sunucunun Composio hesabı) | 40 çağrı | Sonraki çağrılar durur ve bot devam etmeden önce sorar; bir sonraki mesajınız yeni bir hak alır. Toplu işler toplu araçları kullanır | Hayır (sabit) | [Bağlantılar](/guide/connections#composio-and-pipedream) |
| Alt ajan bütçesi ve süresi | Üst botun kalan bütçesinin %20'si (en az $0.01); varsayılan 10 dk (en fazla 1 sa) | Alt ajan durur ve durumunu üst bota bildirir | Üst bot daha az bütçe isteyebilir veya süreyi en fazla 1 saate ayarlayabilir | [Birlikte çalışan botlar](/guide/bots-together#subagents) |
| Paralel alt ajanlar | Aynı anda en fazla 5 (kalan bütçenin %40'ını paylaşarak) | Bot daha fazlasını başlatmadan önce grubun bitmesini bekler | Hayır (sabit) | [Birlikte çalışan botlar](/guide/bots-together#subagents) |
| Bottan bota devretme derinliği | 3 düzey derinlik | Daha derin devretmeler veya zincirde zaten bulunan bir bota geri dönen döngüler reddedilir | Hayır (sabit) | [Botlar birlikte](/guide/bots-together#hand-a-task-to-another-bot) |
| Döngü koruması | Art arda 3. aynı değiştirici adım engellenir; art arda 5 başarısız adım çalıştırmayı bitirir | Çalıştırma `stuck_looping` ile durur, neler yaptığını söyler ve Devam et seçeneği sunar | Hayır (sabit) | [Otonomi](/guide/autonomy#the-loop-guard) |
| Bekleyen onay veya ekranı devralma | 24 saat | İstek süresi dolar ve reddedilmiş ya da kapatılmış sayılır | Hayır (sabit) | [Otonomi](/guide/autonomy#approvals) |
| Bağlı yapay zeka uygulaması (`ask_bot`) ve harici A2A ajanı bekleme süresi | 10 dakika | Çağıran taraf `waiting_approval` veya bir zaman aşımı durumu alır | Hayır (sabit) | [MCP](/guide/mcp), [Botlar birlikte](/guide/bots-together) |
| Çalışma alanı başına eş zamanlı çalıştırma | 5 etkin çalıştırma (çalışan süreç başına 20) | Fazla çalıştırmalar bir yer açılana kadar sırada bekler | Kendi sunucunuzda: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Yapılandırma](/self-hosting/configuration#models-and-ai-gateway) |

## Araçlar, kodlama ajanları ve bilgisayarlar

| Sınır | Varsayılan | Sınıra ulaşınca | Değiştirebilir misiniz? | Ayrıntılar |
| --- | --- | --- | --- | --- |
| Kabuk komutu zaman aşımı | 10 dakika (bot 1 saate kadar isteyebilir) | Komut durdurulur ve çalıştırmaya bir zaman aşımı hatası döner | Bot komut başına 3.600 sn'ye kadar süre verebilir | [Bilgisayarlar](/guide/computers#limits) |
| Tarayıcı işlemi zaman aşımı | 90 saniye | Adım bir tarayıcı hatasıyla başarısız olur | Hayır (sabit) | [Bilgisayarlar](/guide/computers#the-browser-and-sign-ins) |
| Sohbetler arası tarayıcı kilidi bekleme süresi | 90 saniye | İkinci sohbet/bot tarayıcı olmadan devam eder veya beklediğini size söyler | Hayır (sabit) | [Bilgisayarlar](/guide/computers#the-browser-and-sign-ins) |
| Masaüstü işlemi zaman aşımı | 60 saniye | Adım bir masaüstü hatasıyla başarısız olur | Hayır (sabit) | [Bilgisayarlar](/guide/computers#limits) |
| Kodlama ajanı çalıştırması | Bir bilgisayarda 30 dk; bulutta 60 dk | Ajan süreci veya bulut görevi durdurulur | Bot veya özel ajan 1–120 dk arası ayarlayabilir | [Kodlama ajanları](/guide/coding-agents#options-the-bot-can-set) |
| Kodlama aracı yardımcı komutları (kurulum, git diff) | 2 dakika | Yardımcı adım bir zaman aşımı hatasıyla başarısız olur | Hayır (sabit) | [Kodlama ajanları](/guide/coding-agents#limits) |
| Bilgisayarın boşta uyuması | 5 dakika kullanılmazsa | Ana klasör kaydedilir ve bilgisayar durur | Evet, bilgisayar başına: 5, 15, 30 veya 60 dk | [Bilgisayarlar](/guide/computers#sleep-and-wake) |
| Canlı görünümün kendiliğinden duraklaması | 5 dakika boyunca giriş veya bot çalışması olmazsa | **Hâlâ izliyor musunuz?** diye sorar, sonra bilgisayar uyuyabilsin diye yayını duraklatır | Hayır (sabit) | [Bilgisayarlar](/guide/computers#live-view) |
| Canlı görünümde kontrolü geri verme | 15 dakika boyunca giriş olmazsa | Kontrol kendiliğinden bota geri döner | Hayır (sabit) | [Bilgisayarlar](/guide/computers#take-control-and-hand-back) |
| Canlı görünümün yeniden bağlanması | ~45 saniye | **Yeniden dene** düğmesiyle ekran görüntülerine geçer | Hayır (sabit) | [Bilgisayarlar](/guide/computers#live-view) |
| Geri yükleme noktaları | Otomatik olanlar 10 dk arayla; son 20 nokta veya 7 gün saklanır | Hızlı silmelerde ek otomatik noktalar atlanır; en eski noktalar silinir | Bot veya kişi istediği zaman elle geri yükleme noktası kaydedebilir | [Bilgisayarlar](/guide/computers#restore-points) |
| Tüm dosyaları zip olarak indirme | 1 GB (`~/workspace`) | Daha büyük klasörler tek bir indirmede zip yapılamaz | Hayır (sabit) | [Bilgisayarlar](/guide/computers#manage-a-computer) |
| Yerel yardımcı uygulama komut / soru zaman aşımı | Yanıtınız için 10 dakika bekleme | Sorunun süresi dolar ve reddedilmiş sayılır | Hayır (sabit) | [Kendi bilgisayarınız](/guide/companion) |

## Ses, canlı aramalar ve bot çağrıları

Kendi sunucusunu barındıran sunucu sahipleri arama ve çalma sınırlarını **Yönetim konsolu → Hizmetler → Arama sınırları** bölümünden (veya `GET`/`PUT /v1/admin/call-limits` ile) değiştirebilir.

| Sınır | Varsayılan | Sınıra ulaşınca | Değiştirebilir misiniz? | Ayrıntılar |
| --- | --- | --- | --- | --- |
| Sessiz aramayı kapatma | 60 saniye konuşma olmazsa | Uygulama aramayı kapatır (bir görev çalışırken veya arama beklemedeyken duraklar) | Yönetim konsolu: `silence_seconds` (20–900 sn) | [Ses](/guide/voice#the-call-screen) |
| En uzun canlı arama | 60 dakika | Bot bitmeden önce uyarır, vedalaşır ve arama kapanır | Yönetim konsolu: `max_call_minutes` (5–240 dk) | [Ses](/guide/voice#the-call-screen) |
| Sınır öncesi uyarı | Süre veya harcama sınırından ~60 saniye önce | Bot toparlamadan önce tek kısa bir cümleyle uyarır | Yönetim konsolu: `warning_seconds` (15–300 sn, en fazla arama süresinin yarısı) | [Ses](/guide/voice#the-call-screen) |
| Terk edilmiş arama temizliği | 60 saniye boyunca uygulamadan sinyal gelmezse | Sunucu aramayı bitirir ve faturalandırmayı kapatır (`heartbeat_seconds` 15 sn, 5–60 sn) | Yönetim konsolu: `abandoned_seconds` (60–900 sn) | [Ses](/guide/voice#the-call-screen) |
| Çalışma alanı başına eş zamanlı ücretli canlı arama | 3 açık arama | Yeni arama `429 too_many_calls` ile reddedilir | Hayır (sabit) | [Ses](/guide/voice) |
| Canlı arama başlangıç rezervi (Casama Cloud) | En az 2 dakikalık kredi | Arama bağlanmadan önce reddedilir (`out_of_credits`) | Kredi ekleyin veya planınızı yükseltin | [Ses](/guide/voice) |
| Bot çağrısı zaman aşımı | 45 saniye | Çalmayı durdurur ve cevapsız arama bildirimi gönderir | Hayır (sabit) | [Ses](/guide/voice#when-a-bot-calls-you) |
| Botların günlük çağrı sınırı | Tüm botlarda günde 3 çağrı | Çalmayı durdurur, bildirim gönderir ve bota nedenini söyler. Hiçbir cihaza ulaşmayan çağrılar sayılmaz | Yönetim konsolu: `ring_daily_cap` (0–20; `0` çağrıları kapatır) | [Ses](/guide/voice#when-a-bot-calls-you) |
| Bot başına çağrı bekleme süresi | Çağrılar arasında 30 dakika | Aynı bot tekrar aramadan önce bekler; bunun yerine bildirim gönderir. Hiçbir cihaza ulaşmayan çağrılar sayılmaz | Yönetim konsolu: `ring_cooldown_minutes` (0–1440 dk) | [Ses](/guide/voice#when-a-bot-calls-you) |
| Sesli aramada araç devri | ~12 saniye | Daha uzun süren araçlar sohbete geçer ve bot hazır olunca size haber verir | Hayır (sabit) | [Ses](/guide/voice#the-call-screen) |
| Arama bağlamı ve karakter | Talimatların ilk 1.500 karakteri; en fazla 20 önceki konuşma sırası (~600 token); ~5 dk'lık kayan canlı pencere | En eski canlı konuşma sıraları kırpılır (8.000 → 3.000 token); her şey sohbette kayıtlı kalır | Kendi sunucunuzda: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Ses](/guide/voice#the-call-screen), [Yapılandırma](/self-hosting/configuration#advanced-settings) |
| Sesli okuma klibi | 4.000 karakter | Daha uzun yanıtlar sınıra kadar okunur | Hayır (sabit) | [Ses](/guide/voice) |

## Canlı arama bir sınır yüzünden bittiğinde

Sohbet ve rutin çalıştırmalarının aksine ([Bir çalıştırma sınıra ulaştığında](/guide/usage#when-a-run-hits-a-limit) bölümündeki başarısız çalıştırma koduyla hemen biterler), canlı arama cümlenin ortasında kesilmemeniz için düzgünce toparlamaya çalışır.

### Arama başlamadan önce

Casama Cloud'da (veya faturalandırma/kota uygulayan herhangi bir sunucuda) arama başlatılırken oturum açılmadan önce kalan pay kontrol edilir. Bir sınıra zaten ulaşıldıysa arama başlamaz:

- **Kredi bitti** (`out_of_credits`): çalışma alanında 2 dakikadan az arama rezervi kaldı; uygulama kredi veya ödeme ekranını açar.
- **Planın günlük sınırı** (`cloud_daily_cap`): Casama Cloud çalışma alanı günlük model/ses harcama sınırına ulaştı (UTC gece yarısı sıfırlanır).
- **Çalışma alanı aylık kotası** (`quota_exceeded`): kendi sunucunuzdaki çalışma alanı aylık harcama sınırına ulaştı.
- **Botun günlük bütçesi** (`daily_budget_exceeded`): bot, UTC günü için günlük bütçesine ulaştı.
- **Çok fazla açık arama** (`too_many_calls`): çalışma alanında zaten 3 ücretli arama etkin.

### Arama sırasında

Aktarılan aramalarda (Casama Cloud veya `LIVE_CALL_RELAY=on` ile kendi sunucunuzda) sunucu kalan süreyi ve payı her 20 saniyede bir kontrol eder:

1. **Uyarı (~60 saniye kala):** Bot, aramanın sınırına ulaşmak üzere olduğunu size tek kısa bir cümleyle söylemesi için bir istem alır.
2. **Vedalaşma ve düzgün kapanış:** Sınıra ulaşıldığında (veya 20 saniyeden az pay kaldığında) bot, nedenini açıklayan ve önceden başlamış her şeyin sohbette devam ettiğini belirten 1–2 cümlelik kısa bir veda eder. Oynatma bitince (en fazla 30 saniye) sunucu aramayı düzgünce kapatır (uygulama kendiliğinden yeniden bağlanmaz), kullanımı hesaplar ve arama özeti kartını sohbete gönderir.

| Bitiş nedeni (`end_reason`) | Arama neden bitti |
| --- | --- |
| `max_length` | En uzun arama sınırına ulaşıldı (varsayılan olarak 60 dakika) |
| `credits` | Çalışma alanının kredisi bitti |
| `daily_cap` | Casama Cloud planı günlük harcama sınırına ulaştı (UTC gece yarısı sıfırlanır) |
| `quota` | Çalışma alanı aylık harcama kotasına ulaştı |
| `bot_budget` | Bot günlük bütçesine ulaştı (UTC gece yarısı sıfırlanır) |
| `silent` | Sessiz aramada boşta kapatma (60 sn boyunca konuşma veya çalışan görev yok) ya da terk edilmiş arama temizliği (60 sn boyunca uygulamadan sinyal yok) |
| `hung_up` | Aramayı siz (veya onun yerini alan başka bir arama) bitirdiniz |

Kendi Google AI anahtarınızla doğrudan Gemini'ye bağlanan aramalarda (`LIVE_CALL_RELAY=off`) sunucu ses yolunda olmadığı için boştaki sessizlikte kapatmayı ve en uzun arama toparlamasını uygulamanın kendisi uygular; bağlantısı kopan uygulamaları ise sunucunun terk edilmiş arama temizliği ele alır.

## Bildirimler, çalışma alanları ve Casama Cloud planları

| Sınır | Varsayılan | Sınıra ulaşınca | Değiştirebilir misiniz? | Ayrıntılar |
| --- | --- | --- | --- | --- |
| Proaktif, acil olmayan bildirimler | Bot başına günde 5 (kullanıcının saat dilimine göre; özet hariç) | Fazladan normal öncelikli bildirimler bir sonraki sabah özeti için gelen kutunuzda bekler | Hayır (acil bildirimler ve yanıtlar sayılmaz) | [Dikkat](/guide/attention#attention-rules-when-youre-busy) |
| Sessiz saatler | 22:00 ile 07:00 arası | Acil olmayan bildirimler ve planlanmış bilgilendirmeler sessiz saatler bitene kadar bekler | Evet, Ayarlar'da veya bot başına | [Dikkat](/guide/attention#set-quiet-hours) |
| Bilgilendirmelerin günlük sınırdaki payı (Casama Cloud) | Tüm bilgilendirmelerde %40 | Kendi sohbetlerinize pay kalsın diye bilgilendirmeler o gün için durur | Hayır (sabit) | [Rutinler](/guide/routines#check-ins) |
| Çalışma alanı davet kodları ve bağlantıları | Kod: 48 saat; e-posta daveti: 7 gün; özel bağlantı: 1, 7, 30 gün veya süresiz (1, 5, 25 veya sınırsız kullanım) | Süresi dolmuş davetler reddedilir; hatalı davet denemeleri 10 dakikada 10 denemeden sonra kilitlenir | Yöneticiler özel bağlantılarda süreyi/kullanım sayısını seçer | [Çalışma alanları](/guide/workspaces#invite-people) |
| Kişi başına Casama Cloud çalışma alanı | En fazla 5 sahip olunan çalışma alanı | Yeni çalışma alanı oluşturma engellenir | Hayır (sabit) | [Kullanım](/guide/usage#plans) |
| Arkadaş davet ödülleri | En fazla 20 ödüllü arkadaş (her biri $2 kredi); kod, kayıttan sonraki 7 gün içinde girilmeli | Fazladan davetler kredi ödülü kazandırmaz | Hayır (sabit) | [Kullanım](/guide/usage#invite-friends) |
| Kendi sunucunuzdaki çalışma alanı kotaları | Ayarlanmadıkça sınırsız | Aylık harcamayı aşan yeni botları veya çalıştırmaları engeller (`quota_exceeded`) | Yönetim konsolu → **Çalışma alanları** → **Kotaları düzenle** | [Kullanım](/guide/usage#workspace-quotas) |
| Bot e-posta adresleri | Çalışma alanı başına Ücretsiz 1, Plus 2, Pro 5, Max 15; yılda alınabilecek adres: bu sayı artı 3 | Yeni bir adres almak engellenir | Planınızı yükseltin veya birini bırakın | [Bir botun e-posta adresi](/guide/bot-email) |
| Botun gönderdiği e-postalar | Günde Ücretsiz 20, Plus 50, Pro 150, Max 300; yeni kişilere Ücretsiz planda hiç, diğerlerinde 10, 30, 100 | Gönderim o gün için durur. Gönderilen postaları silmek sayacı sıfırlamaz | Hayır (sabit) | [Bir botun e-posta adresi](/guide/bot-email#writing-to-new-people) |
| Botun posta kutusu boyutu | Adres başına Ücretsiz 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB; her postanın aslı ve dosyaları sayılır | %90'da bir uyarı gelir; kutu dolunca yeni postalar "mailbox full" ile reddedilir | Eski postaları silin veya planınızı yükseltin | [Bir botun e-posta adresi](/guide/bot-email#limits) |
| Yabancılardan gelen postaların saklanması | 30 gün | Otomatik olarak silinir | Hayır (sabit) | [Bir botun e-posta adresi](/guide/bot-email) |
| Bir postanın aslı (`.eml`) | 30 gün | Otomatik olarak silinir; metin ve dosyalar kalır | Hayır (sabit) | [Bir botun e-posta adresi](/guide/bot-email#storage-and-deleting-mail) |

### Casama Cloud plan sınırları

| Plan | Botlar | Bilgisayarlar (aynı anda çalışan) | Bilgisayar saati / ay | Günlük model ve ses sınırı | Kişiler | Kitaplık depolama alanı | Casama Link sunucuları |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Ücretsiz** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Sınırsız | 5 (2) | 100 | $10 | 3 (+ücretli ekler) | 50 GB | 3 |
| **Max** | Sınırsız | 10 (2) | 300 | $25 | 10 (+ücretli ekler) | 200 GB | 10 |

Planların tüm kuralları, deneme hakları ve bilgilendirme sıklığı sınırları için [Casama Cloud planları ve krediler](/guide/usage#casama-cloud-plans-and-credits) bölümüne bakın.

## İlgili

- [Kullanım, bütçeler ve planlar](/guide/usage)
- [Ses ve aramalar](/guide/voice)
- [Bilgisayarlar](/guide/computers)
- [Kodlama ajanları](/guide/coding-agents)
- [Rutinler ve tetikleyiciler](/guide/routines)
- [Otonomi ve onaylar](/guide/autonomy)
- [Kendi sunucunuzda yapılandırma](/self-hosting/configuration)
