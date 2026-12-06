---
description: "Sık sorulan Casama sorularının yanıtları: botların ne olduğu, fiyatlandırma ve planlar, gizlilik, hangi yapay zeka modellerinin kullanıldığı, kendi sunucunuzda barındırma, uygulamalar ve onaylar."
---

# SSS

## Başlarken

### Casama nedir?

Casama size, siz sohbeti kapattıktan sonra bile çalışmaya devam eden ve bot adı verilen yapay zeka ekip arkadaşları sunar. Her botun kendi talimatları, hafızası, becerileri ve yalıtılmış bir Linux bilgisayarı vardır. Araştırma yapabilir, yazabilir, kod yazabilir, web'de gezinebilir ve görevleri zamanlanmış olarak çalıştırabilir; riskli bir şey yapmadan önce de size sorar.

Casama'yı barındırılan hizmet olan Casama Cloud üzerinden kullanabilir veya tamamını kendi sunucunuzda ücretsiz olarak çalıştırabilirsiniz. Bkz. [Casama nedir?](/introduction).

### Casama klasik bir sohbet yardımcısından nasıl farklıdır?

Klasik bir sohbet yardımcısı siz izlerken bir metin kutusunda yanıt verir. Bir Casama botunun ise kendi bilgisayarı, araçlarınız, hafızası ve çalışma programı vardır; bu yüzden işi kendisi yapar: formu doldurur, e-posta taslağı hazırlar, sayfayı oluşturur ve iş bittiğinde ya da size ihtiyacı olduğunda geri döner.

Siz orada yokken zamanlamalar ve tetikleyicilerle çalışır, sabah özeti ve önerilerle size ilk adımı atar, bağlantılar üzerinden araçlarınızı kullanır ve riskli adımlardan önce size sorar. Ürettikleri [Kitaplık](/guide/library) bölümünde saklanır. İsterseniz istediğiniz modelle kendiniz de çalıştırabilirsiniz.

### İlk botum ilk günden neler yapabilir?

İlk kez giriş yaptığınızda Casama, botların size nasıl hitap etmesi gerektiğini sorar; ardından adınızı taşıyan bir çalışma alanı ile Casama adlı kişisel bir bot oluşturur ve sohbetini açar. Casama Cloud'da botun zaten bir modeli vardır, böylece hemen iş verebilirsiniz. Sohbet, **Uygulamalarınızı bağlayın** kutucukları ve dokunabileceğiniz birkaç başlangıç isteğiyle açılır.

Bilgisayarını kullanarak araştırma yapabilir, yazabilir, kod yazıp dosya saklayabilir, sayfalar ve belgeler oluşturabilir; ayrıca "20 dakika sonra Ana'yı aramamı hatırlat" gibi düz bir istekle hatırlatıcılar ve rutinler kurabilir. Bilgilendirmeleri açıktır: her sabah bir özet gönderir ve gün içinde kabul edebileceğiniz veya kapatabileceğiniz öneriler sunar. Bkz. [İlk botunuz](/guide/bots#your-first-bot).

### Hangi cihazlarda kullanabilirim?

iPhone, iPad, Android, Mac, Windows ve Linux uygulamalarının yanı sıra [app.casama.ai](https://app.casama.ai) adresinde bir web uygulaması bulunur. `casama` CLI terminalde ve betiklerde çalışır: `brew install stackwares/tap/casama` komutuyla kurabilir veya [sürümler sayfasından](https://github.com/casama-ai/casama-releases/releases) indirebilirsiniz.

Botlarınıza Slack, Telegram ve WhatsApp gibi sohbet uygulamalarından ve MCP üzerinden yapay zeka kodlama araçlarından da ulaşabilirsiniz. Birkaç özellik masaüstü uygulamasını gerektirir: ChatGPT planıyla giriş yapmak, kendi bilgisayarınızı botlara ödünç vermek ve Mac gerektiren iMessage. Bkz. [Hızlı başlangıç](/quick-start).

### Mac uygulamasını web sitesinden mi yoksa Mac App Store'dan mı indirmeliyim?

App Store'u özellikle tercih etmiyorsanız uygulamayı web sitesinden ([casama.ai/download](https://casama.ai/download)) indirin. Web sitesi sürümü her şeyi yapabilir. Apple'ın App Store'u uygulamaları kendi alanı içinde tutan bir yalıtım (sandbox) zorunlu kılar; bu yüzden App Store sürümü uygulamanın dışına erişen özellikleri içermez:

| | Web sitesinden | Mac App Store |
| --- | --- | --- |
| Sohbet, botlar, ses, araç takımları, bildirimler | Evet | Evet |
| Botların Mac'inizi kullanmasına izin verme (terminal, dosyalar, tarayıcı, masaüstü uygulamaları) | Evet | Hayır |
| Mac'inizdeki kodlama ajanları ve yerel MCP sunucuları | Evet | Hayır |
| Kendi Casama sunucunuzu bu Mac'te çalıştırma (**Bu Mac'te çalıştır**) | Evet | Hayır |
| Hızlı sor özelliğinin ön pencereyi ve seçiminizi okuması | Evet | Hayır |
| Yeni dosyalar için klasörleri takip etme | Evet | Hayır |
| Güncellemeler | Uygulama kendini günceller | App Store üzerinden |
| Ödeme şekli | Web ödemesi | Uygulama içi satın alma (ABD'de web ödeme bağlantısı da vardır) |

Hesabınız, botlarınız ve sohbetleriniz sunucuda yaşar, bu yüzden daha sonra geçiş yapabilirsiniz: diğer sürümü kurup giriş yapmanız yeterlidir. Bir sürümde satın aldığınız plan, onu satın aldığınız mağazada kalır. Planı yönetmek veya iptal etmek için o mağazaya geri dönün (bkz. [Ödemeyi nereden yaparım?](#where-do-i-pay)).

### Casama hangi dilleri destekliyor?

Uygulamalar şimdilik yalnızca İngilizcedir.

### Teknik becerilere ihtiyacım var mı?

Casama Cloud için hayır. Google, Apple veya e-postanızla giriş yapın ve ihtiyacınız olan şeyi bir bota sade bir dille sorun. İstediğinizde kendi rutinlerini kurar ve çoğu uygulama tek bir girişle bağlanır. Bazı sohbet uygulamalarını bağlamak için o uygulamanın geliştirici ayarlarından anahtar kopyalayıp yapıştırmanız gerekir.

Casama'yı kendiniz çalıştırmak biraz daha fazlasını gerektirir: Docker'a ihtiyacınız vardır, ancak masaüstü uygulamaları bunu tek tıkla kurar. Bkz. [Kendi sunucunuzda barındırma](/self-hosting/).

### Casama açık kaynaklı mı?

Evet, kısmen. Casama'nın uygulamaları, `computerd`, SDK'ları, CLI'ı ve MCP sunucusu açık kaynaklıdır (AGPL-3.0 ve Apache-2.0); bir botun neler yapabileceğini belirleyen güvenlik kuralları, botun bilgisayarı ve ağ koruması da öyledir. Casama Cloud, açık kaynak olmayan Casama Engine üzerinde çalışır. Bir AGPL parçasını değiştirip başkalarının kullanımına sunarsanız, değişikliklerinizi de AGPL-3.0 kapsamında paylaşırsınız. Ticari lisans mevcuttur. Kod [GitHub](https://github.com/casama-ai/casama) üzerindedir. Bkz. [Açık kaynak](https://casama.ai/open-source) ve [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Nasıl kaydolurum?

Uygulamayı [casama.ai/download](https://casama.ai/download) adresinden indirin (veya [app.casama.ai](https://app.casama.ai) adresini açın) ve Google, Apple ya da e-postanızla devam edin. Bekleme listesi veya davet gerekmez. Ayrıca Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), e-posta (**get@casama.app**) veya Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)) üzerinden de başlayabilirsiniz. Bkz. [Kaydolma](/guide/getting-an-invite).

### Bir davet kodum var. Şimdi ne yapmalıyım?

Arkadaşınızın davet bağlantısını açın veya kodu e-postanızla birlikte [casama.ai/waitlist](https://casama.ai/waitlist) adresine girin. Ardından aynı adresle kaydolun; adres aynı olduğu sürece Google, Apple ve e-posta bağlantısı sorunsuz çalışır. İlk sohbetinizden sonra hem siz hem de arkadaşınız kredi kazanırsınız. Kodunuzu Telegram'da [@casama_ai_bot](https://t.me/casama_ai_bot) botuna gönderebilir veya **get@casama.app** adresine giden bir e-postanın konu satırına yazabilirsiniz.

## Planlar ve faturalandırma

### Ücretsiz mi?

Kendi sunucunuzda barındırma, tek kişinin kişisel kullanımı için ücretsizdir; bir işletme ücretli [lisans](/self-hosting/licenses) gerektirir. Model sağlayıcınıza ve sunucunuza ödeme yaparsınız. Yerel bir modelin model faturası olmaz. Kendi bilgisayarınızdaki bir sunucuyu telefonunuza getiren [Casama Link](/self-hosting/remote-access) de ücretsizdir.

Barındırılan hizmet olan Casama Cloud'un süresi dolmayan bir Ücretsiz planı vardır: her ay $1 kredi, 3 bot ve 5 saat bilgisayar süresine sahip bir bulut bilgisayarı. Üç ücretli plan daha fazlasını ekler. Bkz. [Kullanım, bütçeler ve planlar](/guide/usage).

### Hangi planlar var ve fiyatları nedir?

Casama Cloud'un dört planı vardır:

- **Ücretsiz**: $0. Aylık $1 kredi, 3 bot, 1 bilgisayar, aylık 5 bilgisayar saati, 1 kişi, 1 GB Kitaplık depolama alanı.
- **Plus**: Aylık $15 veya yıllık $150. Aylık $5 kredi, 10 bot, 2 bilgisayar, 30 bilgisayar saati, 1 kişi, 10 GB.
- **Pro**: Aylık $49 veya yıllık $490. Aylık $15 kredi, sınırsız bot, 5 bilgisayar, 100 bilgisayar saati, 3 kişi, 50 GB.
- **Max**: Aylık $99 veya yıllık $899. Aylık $30 kredi, sınırsız bot, 10 bilgisayar, 300 bilgisayar saati, 10 kişi, 200 GB.

Plus, Pro ve Max haftalık olarak da ödenebilir: sırasıyla $7,99, $19,99 ve $39,99; her hafta aylık kredinin dörtte biri tanımlanır.

Daha büyük planlar daha güçlü bilgisayarlar da alır. Planlar değişebilir, bu yüzden **Ayarlar → Faturalandırma** her zaman güncel planları gösterir. Bkz. [Fiyatlandırma](https://casama.ai/pricing) ve [Planlar](/guide/usage#plans).

### Krediler ne için kullanılır?

Casama Cloud'da bir kredi bir dolara eşittir. Krediler, bir bot her çalıştığında maliyeti olan şeyleri karşılar: yapay zeka modelleri, planınızdaki saatleri aşan bulut bilgisayarı süresi, canlı sesli aramalar, görseller ve videolar, sesli okuma ve dikte, Casama'nın kendi bağlayıcı hesabı üzerinden bağlanan uygulamalar ve her zaman önce sorup fiyatını gösteren ücretli veri sorguları.

Onayınızı bekleyen bir çalıştırma veya uyku modundaki bir bilgisayar hiçbir maliyet oluşturmaz. Casama ya da bir model sağlayıcısı yüzünden başarısız olan bir çalıştırma model kredisi harcamaz. Kendi barındırdığınız bir sunucu kredi kullanmaz: sağlayıcılarınıza doğrudan ödeme yaparsınız.

Krediler çalışma alanına aittir. Bir aya dahil edilen krediler takip eden ayın sonuna kadar, web'den satın alınan kredi paketleri ve ödüller ise 12 ay geçerlidir. App Store veya Google Play'den satın alınan kredi paketlerinin süresi hiç dolmaz. Süresi en yakın olan krediler önce harcanır. Bkz. [Krediler](/guide/usage#credits).

### Kredim biterse ne olur?

Botlar yeni ücretli işler başlatmayı durdurur ve nedenini size bildirir. Siz bir kredi paketi satın almadıkça veya plan değiştirmedikçe hiçbir ücret tahsil edilmez. Ücretli bir planda $10 veya $25 tutarında kredi paketleri satın alabilirsiniz. Ücretsiz planda ödeme ekranı ücretli planları gösterir.

Her planın ayrıca Casama Cloud'un sizin adınıza bir günde harcayabileceği günlük bir sınırı (Ücretsiz planda $0,25, Plus'ta $5, Pro'da $10 ve Max'te $25; UTC gece yarısında sıfırlanır) ve aylık bir bilgisayar saati hakkı vardır. Saatlerin dolması yalnızca botların bilgisayarlarını durdurur; sohbet krediler üzerinden çalışmaya devam eder. Bir çalışma alanının bakiyesi $1 altına düştüğünde, sahipleri en fazla haftada bir kez bildirim alır. Bkz. [Bir çalıştırma sınıra ulaştığında](/guide/usage#when-a-run-hits-a-limit).

### Bir botun harcamasını sınırlayabilir miyim?

Evet. Her botun çalıştırma başına (varsayılan $1) ve günlük (varsayılan $10) bir bütçesi vardır. Bir çalıştırma bütçesine ulaştığında durur ve size bildirir. **Kullanım** ekranı bota, modele, güne ve işin nereden geldiğine göre harcamayı gösterir ve **Ayarlar > Yanıtlarda kullanımı göster** her yanıtın altına maliyetini yazar. Bkz. [Bot bütçeleri](/guide/usage#bot-budgets).

### Ücretsiz deneme var mı?

Daha önce hiç aboneliğiniz olmadıysa, kişi başına bir kez olmak üzere Pro 7 gün ücretsizdir. Ücretsiz deneme sırasında çalışma alanı $2 kredi ve 10 bilgisayar saati alır; ilk ödeme o ayın kredisini $15'a tamamlar.

Kişi başına bir kez, e-posta gelen kutusu başına bir kez demektir; yani aynı gelen kutusundaki hesaplar denemeyi paylaşır ve hesabı silip yeniden kaydolmak denemeyi baştan başlatmaz. Bkz. [Planlar](/guide/usage#plans).

### Çalışma alanıma kişi ekleyebilir miyim?

Pro 3 kişiyi, Max ise 10 kişiyi içerir. Web'de Pro ve Max planları kişi başı aylık $12 (yıllık $120) karşılığında daha fazla kişi ekleyebilir. Ücretsiz ve Plus planları tek kişi yani sahip içindir; dolayısıyla birini davet etmek için Pro veya Max gerekir. Bkz. [Çalışma alanları ve ekipler](/guide/workspaces).

### Ödemeyi nereden yaparım?

Uygulamayı nerede kullandığınıza bağlıdır. iPhone, iPad ve Mac App Store uygulamasında uygulama içi satın alma ile ödersiniz; ABD'de bir web ödeme bağlantısı da vardır. Android'de Google Play üzerinden ödersiniz. Web, Windows, Linux ve web sitesinden indirilen Mac uygulamasında web ödemesini kullanırsınız.

Kredi paketleri web'de tam değeri kadar tutar; App Store ve Google Play'de ise mağazalar bir pay aldığı için biraz daha pahalıdır. Kart bilgileri Apple, Google veya Dodo Payments tarafından işlenir; Casama kart numaranızı hiç görmez. Bkz. [Nereden satın alabilirsiniz](/guide/usage#where-you-can-buy).

### Nasıl iptal ederim?

**Ayarlar → Faturalandırma** bölümünü açıp **Aboneliği Yönet**'e dokunun. Bir mağazadan alınan abonelik o mağazada yönetilir ve iptal edilir: iPhone'da **Ayarlar > Apple Hesabı > Abonelikler** altında, Android'de ise **Play Store > Ödemeler ve abonelikler** altında.

Bir mağaza aboneliğini iptal ettiğinizde, ödenen dönem sonuna kadar erişiminiz sürer. Bkz. [Kullanım, bütçeler ve planlar](/guide/usage#where-you-can-buy).

### İade alabilir miyim?

Hayır. Yasanın veya mağaza kurallarının iade gerektirdiği durumlar dışında ödemeler iade edilmez. Kısmen kullanılmış dönemler, kullanılmamış krediler veya fikir değişikliği için iade yapmıyoruz. İptal etmek bir sonraki yenilemeyi durdurur; mağaza aboneliklerinde erişim ödenen dönemin sonuna kadar sürer.

App Store ve Google Play satın alımları Apple ve Google tarafından faturalandırılır ve iadelere kendi kurallarına göre onlar karar verir. Bir ödeme iade edilir veya ters ibraz yapılırsa, plan ödediği dönem için sona erer ve o ay eklediği krediler geri alınır. İade edilen bir kredi paketi kredilerini geri alır. Bkz. [koşullar](https://casama.ai/terms#paid).

### Planımı düşürürsem ne olur?

Çalışma alanınız her şeyi korur: botlar, sohbetler, dosyalar ve anılar. Planın içerdiğinden daha fazla botunuz olsa bile halihazırda sahip olduğunuz her bot yeni planın kredileriyle çalışmaya devam eder. Planınızdaki sayının altına inene veya planınızı yükseltene kadar yeni bot ekleyemez ya da arşivlenen bir botu geri getiremezsiniz. En eskilerden başlayarak yalnızca yeni planın sayısı kadar bulut bilgisayarı başlatılır ve bilgilendirmeler de aynı şekilde planın bot sayısıyla sınırlanır. Bkz. [Kullanım, bütçeler ve planlar](/guide/usage).

## Hesap ve veriler

### Verilerimi kimler görebilir?

Casama Cloud'da sohbetleriniz, anılarınız ve dosyalarınız Casama'yı sizin için çalıştırmak amacıyla kullanılır. Paylaşılan bir çalışma alanında üyeler içeriği rollerine göre görür. Hakkınızda bilgileriniz, botların sizinle ilgili öğrendiği gerçekler ve cihaz verileriniz size özel kalır. Her tablo satır düzeyinde güvenlik kullanır, böylece bir çalışma alanı başka birinin verilerini okuyamaz ve çalışma alanı sahipleri içerikleri durgun haldeyken şifreleyebilir.

Kendi barındırdığınız bir sunucuda verilerinizi yalnızca sunucunuza erişimi olan kişiler görebilir ve Casama bunları almaz. Sunucu kendiliğinden yalnızca [lisans yenilemesini](/self-hosting/what-goes-home) gönderir; sahibi açmadığı sürece telemetri kapalı kalır. Sunucunuza bağlı resmi uygulamalar yalnızca çökme raporları ve günde bir anonim sinyal gönderir. Bkz. [Gizlilik ve güvenlik](/guide/privacy).

### Verilerim yapay zeka modellerini eğitmek için kullanılıyor mu?

Hayır. Sohbetleriniz, anılarınız ve dosyalarınız Casama'yı sizin için çalıştırmak dışında hiçbir amaçla kullanılmaz. Veri satmıyor veya reklam göstermiyoruz ve kendi anahtarlarınız modele hiç ulaşmaz.

Size yanıt vermek için bir bot, konuşmayı ve ihtiyaç duyduğu bağlamı kendisini çalıştıran modele gönderir. Model sağlayıcılarının aldıkları verilerle ilgili kendi politikaları vardır. Yerel bir model verileri makinenizde tutar. Bkz. [Gizlilik Politikası](https://casama.ai/privacy).

### Verilerim nerede saklanır?

Casama Cloud'da veritabanı ve oturum açma işlemleri Casama'nın kendi sunucularında çalışır; dağıtım, dosya depolama ve saldırılardan korunma için Cloudflare kullanılır. Model istekleri OpenRouter üzerinden, canlı sesli aramalar ve sesli okuma ise Google üzerinden geçer. Casama Filipinler merkezlidir ve bazı sağlayıcılar verileri Amerika Birleşik Devletleri dahil başka ülkelerde işler. Şifrelenmiş yedekler 14 gün saklanır.

Kendi sunucunuzda barındırılan bir sunucuda verileriniz sunucunuzda kalır. Bkz. [Gizlilik Politikası](https://casama.ai/privacy).

### Verilerimi nasıl dışa aktarırım?

**Ayarlar → Gizlilik** bölümünü açıp **Verilerimi Dışa Aktar**'a dokunun veya `casama account export` komutunu çalıştırın. Görebildiğiniz her şeyi içeren JSON dosyalarından oluşan bir ZIP alırsınız: botlar, sohbetler, anılar, beceriler, rutinler, kullanım ve daha fazlası. Gizli bilgiler ve anahtarlar yalnızca adlarıyla görünür.

Dışa aktarma, botların Kitaplık'ta oluşturduklarını içermez; bunları Kitaplık'tan açabilir veya indirebilirsiniz. Tek bir sohbet Markdown veya JSON olarak dışa aktarılabilir. Bkz. [Verilerinizi dışa aktarma](/guide/privacy#export-your-data).

### Hesabımı nasıl silerim?

**Ayarlar → Gizlilik** bölümünü açın ve **Tehlikeli Bölge** altında **Hesabımı Sil**'e dokunun, ardından onaylamak için e-postanızı yazın. Aynı anda her yerde oturumunuz kapatılır ve uygulama verilerinizin silineceği tarihi gösterir. Casama Cloud'da bu süre 7 günlük bir ek sürenin ardından başlar.

Tek sahibi olduğunuz bir çalışma alanı, başka kişiler kullansa bile hesabınızla birlikte silinir. Uygulamada henüz başka birini sahip yapacak bir ekran bulunmadığından, çalışma alanının kalması gerekiyorsa önce yardım isteyin. Bkz. [Hesabınızı silme](/guide/privacy#delete-your-account) ve uygulama olmadan silmek için [casama.ai/delete-account](https://casama.ai/delete-account).

### Casama'yı kullanmayı bırakırsam ne olur?

Kimsenin 30 gün boyunca kullanmadığı bir çalışma alanı dinlenmeye geçer: rutinler ve takipler duraklatılır ve hiçbir şey silinmez. Biri geri döndüğünde yeniden uyanır. 6 ay kullanılmadıktan sonra bulut bilgisayarlarının kayıtlı dosyaları kaldırılır ve Casama'yı kullanmadığınız 12 ayın ardından (daha önce ödeme yaptıysanız 24 ay) hesap silinir. Her adımdan önce bir e-posta ve anlık bildirim alırsınız; ücretli planlara ise asla dokunulmaz. Bkz. [Etkin olmayan hesaplar](/guide/privacy#inactive-accounts).

### Model parolalarımı ve API anahtarlarımı görür mü?

Hayır. Gizli bilgiler bir kasada tutulur ve bir araç onları kullandığı anda bilgisayarın veya isteğin içinde doldurulur. Günlüklerden gizlenirler ve modelin girdisine asla konulmazlar.

### Hesabımı nasıl güvende tutarım?

Bir kimlik doğrulama uygulamasıyla iki adımlı girişi açın; Face ID, parmak izi veya ekran kilidinizle giriş yapmak için bir geçiş anahtarı ekleyin ve Casama açıldığında kilidini açmanızı istemesi için uygulama kilidini etkinleştirin. **Riskli işlemleri onayla** açıkken (varsayılan), Casama hesabınızı silme veya yüksek riskli bir isteğe izin verme gibi işlemlerden önce kilidi tekrar açmanızı ister. Bkz. [İki adımlı giriş](/guide/privacy#two-step-sign-in).

## Botlar, uygulamalar ve sohbet uygulamaları

### Hangi modelleri kullanabilirim?

Casama Cloud'da modelleri sizin için Casama seçer ve çalıştırır, böylece bir anahtara ihtiyacınız olmaz. Modeller kredilerinizden ödenir.

Kendi sunucunuzda anahtarınız olan herhangi bir modeli kullanabilirsiniz: OpenAI, Anthropic, Google, xAI, OpenRouter veya OpenAI uyumlu herhangi bir uç nokta (Ollama, vLLM, LM Studio ve diğerleri). Her bot yedekleriyle birlikte kendi modelini seçer. Bkz. [Botlar ve modeller](/guide/bots).

### ChatGPT planımı kullanabilir miyim?

Evet, kendi sunucunuzda barındırılan bir sunucuda kullanabilirsiniz. Masaüstü uygulamasında **Ayarlar** → **Model anahtarları** bölümünü açıp **ChatGPT ile devam et**'i seçin veya CLI'da `casama credential chatgpt` komutunu çalıştırın. Botların model çağrıları o zaman planınızın sınırlarına sayılır ve bunu yalnızca siz kullanabilirsiniz. Casama Cloud bu seçeneği sunmaz. Bkz. [ChatGPT planı bağlama](/guide/bots#connect-a-chatgpt-plan).

### Tamamen çevrimdışı veya yerel modellerle çalıştırabilir miyim?

Sunucuyu kendi ağınızda çalıştırabilir ve OpenAI uyumlu bir uç nokta üzerinden yerel bir model kullanabilirsiniz; bu çağrılar ücretsizdir. Yerel bir model görselleri okuyabilir ve yerel bir gömme (embedding) modeli hafıza aramasını da makinenizde tutar. Web'de gezinen veya bulut uygulamaları kullanan botlar bu görevler için yine de internet erişimine ihtiyaç duyar. Lisans 30 günde bir çevrimiçi yenilenir; yıllık bir işletme lisansı çevrimdışı bir anahtar içerebilir. Bkz. [Yerel modeller](/guide/bots#local-models).

### Botlar diğer uygulamalarımı nasıl kullanır?

Bağlantılar aracılığıyla. **Ayarlar** → **Bağlantılar** bölümünü açın, katalogdan bir uygulama seçin ve tek bir girişle veya bir API anahtarıyla bağlayın. Ayrıca herhangi bir MCP sunucusunu, 1Password veya Bitwarden gibi bir parola yöneticisindeki oturum bilgilerini ve eklentileri ekleyebilirsiniz.

Her bağlantı şifrelenmiş olarak saklanır ve her bot yalnızca ona verdiğiniz bağlantıları alır. Bkz. [Uygulamalar ve bağlantılar](/guide/connections).

### Bir bot bana WhatsApp, Telegram veya iMessage'da yanıt verebilir mi?

Evet. Casama Cloud'da hiçbir kurulum yapmadan Casama'nın kendi Telegram botuyla ([@casama_ai_bot](https://t.me/casama_ai_bot)), **get@casama.app** adresine e-posta göndererek veya [Messenger](https://m.me/1539129842611601) üzerinden Casama'ya mesaj atarak hemen başlayabilirsiniz. Ayrıca kendi botunuzu Telegram, e-posta, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams ve Discord'a bağlayabilirsiniz ve her konuşma Casama uygulamasında da görünür. Ona bir Linear veya Jira sorunu atadığınızda yorumla yanıt verir.

Bağlı her sohbet uygulaması tek bir bota aittir ve bot yalnızca **İzin verilen gönderenler** listesindeki kişilere yanıt verir. iMessage için Mac'inizin açık olması ve masaüstü uygulamasının çalışması gerekir. WhatsApp ve iMessage'daki grup sohbetleri desteklenmez ve onay düğmeleri yalnızca Telegram ve Slack'te bulunur. Bkz. [Sohbet uygulamaları](/guide/chat-apps).

### Bir bot toplantılarıma katılır mı?

Hayır. Casama aramalarınıza bir bot göndermez. Bir bot, toplantı uygulamanızın zaten aldığı notlardan veya takviminizden yararlanabilir ve kararlar ile yapılacak işleri içeren bir özet kaydedebilir. Bkz. [Toplantı notları](/guide/meetings).

### Bir bot zamanlanmış olarak çalışabilir mi?

Evet. Rutin, bir botun daha sonra kendi başına yaptığı bir iştir: seçtiğiniz bir zamanda bir kez, tekrarlayan bir programla ya da bir webhook, toplantı, mesaj veya telefonunuzdaki bir olay gibi bir durum gerçekleştiğinde. En hızlı yolu sohbette istemektir; örneğin "Hafta içi her gün 09:00'da gelen kutumu özetle". Bir rutin belirli bir tarihte veya belirli sayıda çalıştırmadan sonra durabilir. Bkz. [Rutinler](/guide/routines).

### Her botun kendi bilgisayarı var mı?

Her bot; kabuk (shell), sohbetler arasında korunan bir ana klasör ve oturumu açık kalan bir tarayıcıya sahip yalıtılmış bir Linux bilgisayarında çalışır. Varsayılan olarak botlar çalışma alanının ekip bilgisayarını paylaşır; ayrıca bir bota isteğe bağlı olarak canlı izleyebileceğiniz bir masaüstüne sahip özel bir bilgisayar verebilirsiniz.

Bir bilgisayar yapılacak bir şey olmadığında 5 dakika sonra uyku moduna geçer ve her şeyi korunmuş olarak uyanır; uyuyan bir bilgisayar hiçbir maliyet oluşturmaz. Casama Cloud'da planınız kaç bilgisayarınız olduğunu ve her ay kaç saat çalışabileceklerini belirler. Bkz. [Bilgisayarlar](/guide/computers).

### Bir bot kendi bilgisayarımı kullanabilir mi?

Evet, izin verirseniz. macOS, Windows ve Linux için masaüstü uygulaması, bilgisayarınızı seçtiğiniz botlara ödünç verebilir; botlar paylaştığınız klasörlerde komut çalıştırıp dosya düzenleyebilir ve masaüstü uygulamalarınızı kullanabilir. Bir botun bilgisayarınızda yaptığı her şey ekranda görünür ve durdurulabilir; siz açmadan hiçbir şeye izin verilmez. Bkz. [Kendi bilgisayarınız](/guide/companion).

### Bir bota bilgisayarımda izin vermek onu oraya mı taşır?

Hayır. Bot kendi bilgisayarını korur; sizinki, onun da çalışabileceği ikinci bir yerdir. Varsayılan olarak (**Otomatik**) bir görev dosyalarınızı, uygulamalarınızı veya oturumlarınızı gerektirmedikçe kendi bilgisayarını kullanır. Bunu her bot için **Çalıştığı yer** altından değiştirebilirsiniz. Bkz. [Bir botun çalıştığı yer](/guide/companion#where-a-bot-works).

### Bir bot telefonumda, Mac'imde veya Linux bilgisayarımda gezinebilir mi?

Evet. iPhone, iPad, Android, Mac (macOS 14 ve sonrası) ve Linux'ta (WebKitGTK 4.1 ile) Casama, siz izlerken botlarınızın kullanabileceği küçük bir uygulama içi tarayıcı içerir. Bir site oturumunuzu gerektirdiğinde veya botun bulut bilgisayarını engellediğinde işe yarar. Kontrolü devralmak için sayfaya dokunun ya da tıklayın, işiniz bitince **Geri ver**'e dokunun; istediğiniz zaman **Durdur**'a basabilirsiniz. Bkz. [Uygulama içi tarayıcı](/guide/in-app-browser).

### Botum neden Mac'imde gezinmeyi bıraktı?

Bir bot artık varsayılan olarak kendi bilgisayarında gezinir. Mac'inizdeki ayrı tarayıcı yalnızca bot onu istediğinde veya `localhost:3000` gibi yalnızca Mac'inizin sunduğu bir sayfa için kullanılır. Her seferinde Mac'inizde gezinmek için botu **Yalnızca benim bilgisayarım** olarak ayarlayın. Bkz. [Gezinme](/guide/companion#browsing).

### Bir botla konuşabilir miyim?

Evet. Mesajlarınızı sesle yazdırabilir, yanıtları sesli okutabilir, bir botu canlı arayabilir ve bir şey sizi beklediğinde botun telefonunuzu çaldırmasına izin verebilirsiniz. Casama Cloud'da ses kredilerinizden ödenir, eklemeniz gereken anahtar yoktur. Kendi sunucunuzda ses, çalışma alanınızın sağlayıcı anahtarlarını kullanır. Bkz. [Ses ve aramalar](/guide/voice).

## Güvenlik

### Bir bot istemediğim bir şey yapabilir mi?

Her eylemin bir risk seviyesi vardır ve botun otonomi seviyesi hangi eylemlerin önce onayınızı gerektirdiğini belirler. Gönderme, rezervasyon, ödeme veya silme gibi riskli adımlar varsayılan olarak onayınızı bekler. Eylem kuralları bir eyleme izin verebilir (isteğe bağlı olarak tek bir alan adındaki alıcılar veya en yüksek tutar gibi sınırlar içinde), her zaman sorabilir ya da bitirmeniz için işi size bırakabilir.

Ayrıca bütçe belirleyebilir ve bir çalıştırmayı istediğiniz zaman durdurabilirsiniz. Yıkıcı komutlar önce bir kontrol noktası alır (yakın zamanda alınmış biri de sayılır), böylece bilgisayarı geri alabilirsiniz. Her çalıştırma, her adımın, maliyetinin ve nedeninin yer aldığı bir zaman çizelgesi tutar. Bkz. [Otonomi ve onaylar](/guide/autonomy).

### Bir bot sormadan paramı harcayabilir mi?

Hayır. Botun otonomi ayarı ne olursa olsun ödemeler her zaman onay ister. Model ve bilgisayar maliyetleri botun bütçeleriyle sınırlıdır. Bkz. [Casama botları nasıl güvende tutar](https://casama.ai/security).

### Bir bot bir web sayfasına gizlenmiş talimatlara uyar mı?

Web sayfaları, e-postalar ve dosyalar bir botu kandırmak için yazılmış metinler içerebilir. Casama bu içeriği güvenilmez olarak işaretler ve bota içindeki talimatlara asla uymamasını söyler. Bir bot güvenilmez içerik okuduktan sonra, dışarıya veri gönderen eylemler normalde onay istemeseler bile onay ister. Bkz. [Güvenilmez içerik](/guide/autonomy#untrusted-content).

### Bir botun bilgisayarının ağıma ulaşmasını ne engelliyor?

Bilgisayarlar internete yalnızca özel ve bulut meta veri adreslerini engelleyen bir çıkış proxy'si üzerinden ulaşır; bu yüzden bir botun bilgisayarı ev veya ofis ağınıza ulaşamaz. Bilgisayarlar birbirine veya Casama'nın iç hizmetlerine ulaşamaz. Bkz. [Bilgisayar sağlayıcıları](/self-hosting/computers).

### İnsanların Casama'yı kötüye kullanmasını ne engelliyor?

Bir botun yanıtı zararlıysa üzerine uzun basın ve **Yanıtı bildir**'i seçin. Ayrıca bir botu, bir galeri öğesini veya bir kişiyi bildirebilir, sizi davet edemesinler diye kişileri engelleyebilirsiniz. Bildirimler sunucuyu yöneten kişilere gider; onlar içeriği kaldırabilir veya bir çalışma alanını askıya alabilir.

Her herkese açık sayfada ve Kitaplık öğesinde, görüntüleyenlerin onu bildirebileceği bir bağlantı vardır; üç farklı kişiden bildirim gelince biri inceleyene kadar gizlenir. Bir çalışma alanı günde en fazla 20 yeni herkese açık bağlantı oluşturabilir. Kimlik avı veya kötü amaçlı yazılım için kullanılan Casama Link adresleri kaldırılır. Bkz. [Bildirme veya engelleme](/guide/privacy#report-or-block).

## Kendi sunucunuzda barındırma

### Kendi sunucumda çalıştırabilir miyim?

Evet. Casama, Casama Cloud'da ya da kendi bilgisayarınızda veya sunucunuzda çalışır. casama.ai'den indirilen Mac uygulamasında ya da Windows veya Linux uygulamasında tek tıklama, onu bilgisayarınıza kurar. Bir sunucuya kurmak için kendi sunucunuza kurulum sürümünü kullanın. Bkz. [Kendi sunucunuzda barındırma](/self-hosting/).

### Kendi sunucumda barındırmak ücretsiz mi?

Tek bir kişinin kişisel kullanımı için ücretsizdir; lisansı Casama hesabınızla oturum açarak alırsınız. Ticari kullanım, her aktif kullanıcı için Casama Cloud'dakiyle aynı fiyatta ücretli bir lisans gerektirir: [hello@casama.ai](mailto:hello@casama.ai) adresine yazın. 30 günlük deneme anahtarı [casama.ai/self-hosted](https://casama.ai/self-hosted) adresindedir. Bkz. [Lisanslar](/self-hosting/licenses).

### Kendi sunucunuzda barındırılan motor açık kaynak mı?

Hayır. Casama'nın uygulamaları, `computerd`, SDK'lar, CLI ve MCP sunucusu açık kaynaktır (AGPL-3.0 ve Apache-2.0); bir botun neler yapabileceğine karar veren her şey de öyle: güvenlik kuralları, botun bilgisayarı ve ağ koruması. Casama Cloud, açık kaynak olmayan Casama Engine üzerinde çalışır. Kendi sunucunuzda motoru, bir lisansla imzalı kapsayıcı imajları olarak kurarsınız.

### Kendi sunucumda barındırmak için neye ihtiyacım var?

Bilgisayarınızda veya bir Linux sunucusunda Docker (deneme için bir Mac de olur) ve başkaları bağlanacaksa bir alan adı. Bir sunucu için, aynı anda birkaç bilgisayar çalıştırmak üzere 4 vCPU, 8 GB RAM ve 40 GB disk planlayın; bkz. [Sunucuya kurulum](/self-hosting/server). Terminal kullanmadan kendi bilgisayarınızda denemek için masaüstü uygulamasının oturum açma ekranındaki **Bu Mac'te çalıştır**'ı (veya **Bu bilgisayarda çalıştır**'ı) kullanın. Bkz. [Bilgisayarınıza kurulum](/self-hosting/desktop).

### Bir lisansın süresi dolunca ne olur?

Verileriniz asla kilitlenmez: oturum açma, okuma, dışa aktarma ve yedeklemeler çalışmaya devam eder. 14 günlük ek süreden sonra, yenileyene kadar yeni bot çalıştırmaları durur. Bkz. [Lisanslar](/self-hosting/licenses#when-a-license-runs-out).

### Kendi sunucunuzda barındırılan bir sunucu Casama'ya ne gönderir?

Kendiliğinden yalnızca lisans yenilemesini: lisans anahtarı, sunucunun örnek kimliği ve motor sürümü. Bkz. [Neler geri gönderilir](/self-hosting/what-goes-home).

### Nasıl güncellerim?

Masaüstü uygulamasında **Güncelle**'yi seçin. Bir sunucuda `casama selfhost update` komutunu çalıştırın. İkisi de önce yedek alır ve yeni sürüm düzgün başlamazsa eski sürüme döner. Bkz. [Güncellemeler ve geri alma](/self-hosting/updates).

### Kendi bilgisayarımdaki bir sunucuyu telefonumdan kullanabilir miyim?

Evet. [Casama Link](/self-hosting/remote-access), `--local` ile kurulan bir sunucuya alan adı ve açık port gerekmeden `https://k7qm2xfd9abc.casama.link` gibi bir adres verir. Telefonunuz bir QR kodu tarayarak oturum açar ve bildirimler ona diğer uygulamalarınkiler gibi ulaşır. Telefon trafiği Cloudflare üzerinden bilgisayarınıza gider, asla Casama'nın sunucularından geçmez. Ücretsiz plan dahil her planda ücretsizdir. Evden uzaktayken bir botun bilgisayarını canlı izlemek Plus ve üzeri planlarda vardır.

### Kendi sunucumdan Casama Cloud bilgisayarlarını kullanabilir miyim?

Evet, [Casama Link](/guide/casama-link) ile. Bilgisayar süresi ve model çağrıları bulut çalışma alanının kredilerinden ödenir; botlarınız, sohbetleriniz ve verileriniz sunucunuzda kalır. Bkz. [Bulut bilgisayarlar ve krediler](/self-hosting/casama-link-cloud).

### Casama Cloud ile kendi sunucum arasında geçiş yapabilir miyim?

Evet. Çalışma alanınız eksiksiz dışa aktarılır; botlar, beceriler ve rutinler dosya ve paket olarak paylaşılabilir. Bkz. [Şablonlar, paylaşım ve içe aktarma](/guide/sharing).

## Casama Link ve sayfalar

### Casama Link nedir?

Casama Link, kendi çalıştırdığınız bir Casama sunucusunu bir Casama Cloud çalışma alanına bağlar. İki bölümü vardır; birini veya ikisini birden kullanabilirsiniz. Uzaktan erişim, sunucunuza telefonunuzun ulaşabileceği bir adres, kod tarayarak oturum açma ve mağaza uygulamalarında bildirimler sağlar. Bulut bilgisayarlar ve krediler, botlarınızın Casama Cloud'un bilgisayarlarını ve modellerini kullanmasını sağlar.

Her iki durumda da botlarınız, sohbetleriniz, hafızanız ve dosyalarınız sunucunuzda kalır. Bkz. [Casama Link](/guide/casama-link).

### Casama Link ücretsiz mi?

Uzaktan erişim her planda ücretsizdir: adres, QR koduyla oturum açma ve bildirimler. Sunucuyu çalıştıran bilgisayardan uzaktayken bir botun bilgisayarının canlı görüntüsü Plus ve üzeri planlarda vardır; Ücretsiz planda saniyede yaklaşık bir ekran görüntüsü görürsünüz. Ücretsiz plan ve Plus bir sunucu, Pro üç, Max ise on sunucu bağlar.

Bulut bilgisayarlar ve model çağrıları bulut çalışma alanının kredilerinden faturalandırılır. Bkz. [Plana göre sunucular](/self-hosting/remote-access#servers-per-plan).

### Sayfa nedir?

Sayfa, bir botun sizin için yayımladığı küçük bir web sayfasıdır: bir rapor, bir pano, bir takip aracı, bir site veya bir oyun. Bir yanıt sohbet mesajından çok bakılacak, saklanacak, oynanacak veya paylaşılacak bir şey olarak daha iyiyse bir sayfa isteyin. Sayfalar tarayıcınızda açılır, siz paylaşana kadar gizli kalır, kendini bir programa göre yenileyebilir ve Kitaplık'ta saklanır. Bkz. [Sayfalar](/guide/pages).

### Bir botun yaptığı bir şeyi nasıl paylaşırım?

Onu Kitaplık'ta açın ve **Kimler görebilir** altında **Yalnızca ben**, **Çalışma alanı** veya **Bağlantıya sahip olan herkes**'i seçin. Herkese açık bir bağlantı oturum açmadan herkese açılır ve arama motorlarından gizlenir. Casama Cloud'da paylaşılan sayfalar `share.casama.page` adresinde açılır.

Bir bağlantıyı geri almak için onu **Yalnızca ben** veya **Çalışma alanı** olarak ayarlayın; eski bağlantı çalışmayı bırakır, yeniden herkese açık yapmak ise yeni bir bağlantı verir. Bkz. [Botların yaptıklarını paylaşın](/guide/sharing#share-what-bots-make).

## Casama üzerinde geliştirme

### Bir API var mı?

Evet. Uygulamaların yaptığı her şey, belgelenmiş bir HTTP API'si üzerinden geçer; TypeScript ve Dart için bir CLI ve SDK'lar da vardır. Bkz. [HTTP API](/develop/api) ve [API başvurusu](/api/).

### Botların yapabileceklerini genişletebilir miyim?

Evet: MCP sunucuları bağlayın, [eklentiler](/develop/plugins) yazın (beceriler ve araç sunucuları), botların tamamını rutinleriyle birlikte [paketler](/develop/packs) olarak paylaşın, [bot şablonları](/develop/bot-templates) paylaşın veya [A2A](/develop/a2a) üzerinden başka ajanları çağırın.

### Kodlama ajanım Casama'yı öğrenebilir mi?

Evet. Ona ajan kitini (eklentiler, API ve daha fazlası için beceriler) ve dokümantasyon MCP sunucusunu verin ya da onu [llms.txt](https://docs.casama.ai/llms.txt) dosyasına yönlendirin. Hesap gerekmez. Bkz. [Yapay zeka ajanlarıyla geliştirin](/develop/agents).

### Bir bot işi bir kodlama ajanına devredebilir mi?

Evet. Bir bot, kodlama görevini Claude Code, Codex veya Cursor gibi bir kodlama ajanına devredebilir ve bir özet ile değişen dosyalarla size geri döner. Ajan kendi oturumlarınızla kendi bilgisayarınızda, botun bilgisayarında ya da Cursor'ın bulut ajanlarından biri olarak çalışabilir. Bkz. [Kodlama ajanları](/guide/coding-agents).

### Nasıl katkıda bulunurum?

[Casama'ya katkıda bulunun](/develop/contributing) sayfasını ve kodun haritası için [Casama nasıl yapıldı](/develop/architecture) sayfasını okuyun. Hata bildirimleri, dokümantasyon düzeltmeleri ve kod katkılarının hepsi memnuniyetle karşılanır.

## Yardım alma

### Uygulamada nasıl yardım alırım?

**Ayarlar > Yardım ve destek**'i açın. Casama Cloud'da **Casama Help** hemen yanıt verir: bu kılavuzları bilir ve hesabınızı ve açık olan çalışma alanını kontrol edebilir: planınız ve sınırları, satın almalar, bu ayki kullanım, kredi geçmişi, bağlı uygulamalar ve sohbet kanalları, davetler ve bir botun ayarları, rutinleri ve son hataları. Uygulamanın size göstereceği şeyleri görür ve sohbetlerinizi asla okumaz. Yanıtlar doğrudan ihtiyacınız olan ekrana veya mağaza sayfasına bağlantı verebilir. Bir insanın devralması gerektiğinde sorunu yazar ve siz tek dokunuşla destek ekibimize gönderirsiniz; e-postayla yanıt veririz. Orada istediğiniz zaman **Desteğe ulaş**'ı da seçebilirsiniz.

Aynı sayfa **Destek kimlikleri**'nizi gösterir. Çalışma alanı kimliğiniz aynı zamanda App Store ve Google Play'deki satın alma kimliğinizdir; bir satın alma hakkında sorarsak onu paylaşın.

### Casama Cloud çöktü mü?

[status.casama.ai](https://status.casama.ai), API'nin, web uygulamasının, oturum açmanın ve dokümantasyonun şu anda çalışıp çalışmadığını gösterir; 90 günlük çalışma süresi ve bildiğimiz bir sorun olduğunda bir not içerir. Sunucularımızın dışında çalışır, bu yüzden onlar çöktüğünde de ayakta kalır. Uygulama Casama Cloud'a ulaşamazsa, üstteki çubukta onu açan bir **Durum** düğmesi olur. Kendi sunucunuzda barındırılan bir sunucu için bkz. [Sorun giderme](/self-hosting/troubleshooting).

### Bir fikri veya özellik isteğini nerede paylaşırım?

İki yerde; ikisini de okuyoruz:

- **Uygulamada:** **Ayarlar > Yardım ve destek > Geri bildirim gönder**. Fikir, sevdiğiniz bir şey, sevmediğiniz bir şey veya kafa karıştırıcı bir şey seçin. Bunu yalnızca Casama ekibi görür.
- **Fikir panosunda:** [ideas.casama.ai](https://ideas.casama.ai) fikirleri herkese açık olarak listeler. Oy verin ve yorum yapın, kendi fikirlerinizi paylaşın, nelerin planlandığını, üzerinde çalışıldığını veya yayımlandığını görün. E-postanıza gönderilen bir bağlantıyla oturum açarsınız. Yardım ve destek'teki **Fikir panosu** da onu açar.

Casama üzerinde mi geliştiriyorsunuz (API, eklentiler, kendi sunucunuzda barındırma)? Sorular ve fikirler için [GitHub Discussions](https://github.com/casama-ai/casama/discussions)'ı, hatalar için [Issues](https://github.com/casama-ai/casama/issues)'ı kullanın.

### Casama ekibine nasıl ulaşırım?

| Konu                              | E-posta                                         |
| -------------------------------- | --------------------------------------------- |
| Diğer her şey veya emin değilseniz       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Uygulamalar veya hesabınızla ilgili yardım | [support@casama.ai](mailto:support@casama.ai) |
| Planlar ve faturalar               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Verileriniz ve gizlilik talepleri   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Güvenlik sorunları                  | [security@casama.ai](mailto:security@casama.ai) (bkz. `SECURITY.md`) |

Hepsi [iletişim sayfasında](https://casama.ai/contact).
