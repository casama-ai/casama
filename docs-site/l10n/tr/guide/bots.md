# Botlar ve modeller

Bot, kendi talimatları, modeli, hafızası, becerileri, rutinleri ve bilgisayarı olan yapay zeka destekli bir ekip arkadaşıdır. Verdiğiniz her iş türü için bir bot oluşturun (gelen kutusu asistanı, araştırmacı veya kodlayıcı gibi) ve her birine işe uygun modeli ve sınırları verin.

<ReelStrip :ids="['g6', 'g6b']" />

## Bir botta neler var

| Bölüm | Nedir |
| --- | --- |
| Ad ve resim | Kenar çubuğunda, her yanıtta, aramalarda, araç takımlarında ve saatte gösterilen kendi resmi, bir bulut maskotu veya baş harfler. |
| Talimatlar | Kalıcı talimatlar (sistem istemi): rolü, nasıl çalıştığı, üslubu ve sınırları. |
| Model | Çalışma alanınızdan bir model anahtarı ve bir model kimliği. Bir botun yedek modelleri ve iç adımlar için daha ucuz bir modeli de olabilir. Casama Cloud'da modeli Casama seçer ve anahtara ihtiyacınız olmaz. |
| Otonomi | Harekete geçmeden önce ne sıklıkla sorduğu. Bkz. [Otonomi ve onaylar](/guide/autonomy). |
| Bütçe | Çalıştırma başına ve gün başına maliyet sınırı. Bkz. [Bütçeler ve çalıştırma sınırları](#budgets-and-run-limits). |
| Bilgisayar | Komut çalıştırdığı, gezindiği ve dosya sakladığı yer. Bkz. [Bilgisayarlar](/guide/computers). |
| Hafıza, beceriler, rutinler | Hatırladıkları, yükleyebileceği talimatlar ve daha sonra kendi başına yaptığı işler. |

## Bot oluşturun

Casama Cloud'da botlar Casama'nın kendi modelleriyle çalışır, bu yüzden önce kurulacak bir şey yoktur. Kendi sunucunuzda barındırılan bir sunucuda bir model anahtarına ihtiyacınız vardır; çalışma alanınızda yoksa **Yeni bot** sayfası anahtar ekleme formunu yerinde gösterir.

1. Kenar çubuğunda **Ekle**'yi (**+** düğmesi), ardından **Yeni bot**'u seçin.
2. **Karakter** altında hızlı seçimlerden birine veya her karakteri görmek için **Tümüne göz at**'a dokunun (bkz. [Karakterler ve başlangıç botları](#personas-and-starter-bots)). Sıfırdan başlamak için **Boş** olarak bırakın. Seçimlerin altındaki kart karakteri gösterir ve **Talimatlar**'ını içerir; bunları istediğiniz gibi düzenleyin.
3. **Ad ve simge** altında bir **Bot adı** girin ve **Resim** (kendinize ait bir resim), bir bulut maskotu veya **Baş harfler** seçin. Adı boş bırakırsanız botun adı Chief olur.
4. Yalnızca kendi sunucunuzda: Casama'nın sizin için seçtiği model anahtarı ve model **Gelişmiş** altındadır. İsterseniz orada değiştirin.
5. **Oluştur**'u seçin. Botun sohbeti ilk mesajınıza hazır olarak açılır.

Yeni botlar **Riskli işlemlerde sor** otonomisiyle başlar (bir karakter başka bir seviye belirlemedikçe), çalışma alanındaki herkese görünür ve çalıştırma başına $1, gün başına $10 bütçe alır.

CLI'dan `casama bot create`, aynı seçimleri ve uygulamanın göstermediği birkaç seçeneği daha alır:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Anahtarın sağlayıcısı için sunucunun varsayılan modelini kullanmak üzere `--model` seçeneğini boş bırakın. Her bayrak için bkz. [CLI](/develop/cli).

## Model anahtarı ekleyin

Kendi sunucunuzda barındırılan bir sunucuda botlar, kendi model sağlayıcı anahtarlarınızla düşünür. Anahtarlar tek bir çalışma alanına aittir, şifrelenmiş olarak saklanır ve kaydettikten sonra bir daha asla gösterilmez.

Casama Cloud'da bu ekranın adı **Modeller**'dir (kendi model sağlayıcıları kapalıyken **Hizmet anahtarları**). **Botlarınızı kim çalıştırsın** altında çalışma alanı yöneticileri **Casama**'yı (planınıza dahil, çalışma alanı [kredilerini](/guide/usage#credits) kullanır) koruyabilir ya da çalışma alanı varsayılanını **Kendi sağlayıcınız** olarak değiştirerek botların kredi harcamadan kendi API anahtarınızla çalışmasını sağlayabilir. Tek tek botlar çalışma alanı varsayılanını izleyebilir, Casama'da kalabilir veya belirli bir anahtar kullanabilir.

1. **Ayarlar** → **Model anahtarları**'na (Casama Cloud'da **Modeller**) gidin.
2. **Anahtar ekle** altında bir **Sağlayıcı** seçin, anahtara bir **Etiket** verin ve **API anahtarı**'nı yapıştırın. Kendi sunucunuz için ayrıca **Temel URL**'sini girin, örneğin `http://localhost:11434/v1`.
3. **Anahtar ekle**'yi seçin.
4. Kontrol etmek için anahtarın **Daha fazla** menüsünü açın ve **Anahtarı test et**'i seçin. Casama tek tokenlık bir çağrı yapar ve modeli ve geçen süreyle birlikte **Anahtar çalışıyor** gösterir.

Her anahtar **Çalışıyor**, **Başarısız** veya **Test edilmedi** gösterir. **Kaldır** bir anahtarı siler; onu kullanan botlar siz onlara başka bir anahtar verene kadar çalışmayı bırakır.

Bu sağlayıcılar bir botu çalıştırabilir:

| Sağlayıcı | Notlar |
| --- | --- |
| OpenRouter | Önerilen. Tek bir anahtar birçok sağlayıcının modellerine ulaşır. |
| OpenAI | İlk OpenAI anahtarı, çalışma alanına hafıza ve bilgi araması için gömmeler de sağlar. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| OpenAI uyumlu sunucu | Ollama, LM Studio, vLLM veya OpenAI tarzı API'si olan herhangi bir sunucu. Bir **Temel URL** gerektirir. Çağrıları Kullanım'da $0 olarak kaydedilir. Bkz. [Yerel modeller](#local-models). |
| ChatGPT | Anahtar yerine oturum açarak bağlanan ChatGPT planınız. Aşağıya bakın. |

Aynı ekran, botlara başka yetenekler veren ama bir botu çalıştıramayan anahtarları da alır: Brave Search, Tavily, Parallel ve Serper (web araması; önce kendi anahtarınız, sonra sunucunun araması denenir), Treg (ücretli veriler) ve Google Maps ile Mapbox (yolculuk süreleri). Görseller bir OpenRouter anahtarıyla çalışır; video, sesli okuma ve dikte de öyle. Google AI anahtarı yalnızca canlı aramalar içindir.

CLI'dan: `casama credential add --provider openrouter --label Default`.

## Yerel modeller

Kendi bilgisayarınızdaki veya ağınızdaki bir model (Ollama, LM Studio, vLLM), kendi barındırdığınız bir sunucuda botlarınızı ücretsiz çalıştırır. Onu temel URL'siyle bir **OpenAI uyumlu sunucu** olarak ekleyin; örneğin aynı makinedeki Ollama için `http://127.0.0.1:11434/v1`.

- **Resimler:** görselleri okuyan açık modeller adlarından tanınır (Gemma 3 ve 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral ve diğerleri), böylece gönderdiğiniz resimler onlara ulaşır. Diğerlerini anahtarında işaretleyin: `casama credential set <id> --vision-model my-model`.
- **Hafıza araması:** bir gömme modeli indirip anahtarda adlandırın; hafıza ve bilgi araması kendi makinenizde anlama göre eşleşir: `ollama pull embeddinggemma`, ardından `casama credential set <id> --embedding-model embeddinggemma`. Bu olmadan arama sözcüklere göre eşleşir.
- **Hâlâ internet veya başka bir anahtar gerektirenler:** web sayfaları ve arama, bulut uygulamaları, sohbet uygulamaları, telefonunuza anlık bildirimler, resim ve video oluşturma, sesli okuma ve dikte (bir OpenRouter anahtarı) ve canlı aramalar (bir Google AI anahtarı).
- **Hız:** her yanıt, botun talimatlarını ve araçlarını, yani birkaç bin token gönderir. Bir dizüstü bilgisayarda 12B bir model yanıt başına bir dakika veya daha uzun sürer.

## Bir ChatGPT planı bağlayın

Uygun bir ChatGPT planıyla botlarınızı API anahtarı yerine planla çalıştırabilirsiniz. Model çağrıları planınızın sınırlarından düşülür ve bunu yalnızca siz kullanabilirsiniz.

1. Masaüstü uygulamasını açın (macOS, Windows veya Linux).
2. **Ayarlar** → **Model anahtarları**'na gidin ve **ChatGPT ile devam et**'i seçin.
3. Tarayıcınızda ChatGPT'de oturum açın ve plan kullanımına izin verin. Anahtar **ChatGPT planı** olarak görünür.

Bunun yerine CLI'dan `casama credential chatgpt` komutunu çalıştırın. Telefonlar ve web uygulaması oturum açmayı başlatamaz, çünkü OpenAI yalnızca aynı bilgisayardaki bir adrese döner; sizi masaüstü uygulamasına veya CLI'a yönlendirirler.

Bir ChatGPT planı Casama'da nasıl çalışır:

- **Yalnızca siz kullanabilirsiniz.** Bir çalıştırma planınızı yalnızca sizin için hareket ettiğinde kullanır: gönderdiğiniz bir mesaj, oluşturduğunuz bir rutin veya bunlardan birinden başlatılan iş. Başka birinin çalıştırmalarında bot sıradaki modeline geçer ya da çalıştırma, planın onlara ait olmadığını söyleyen bir mesajla başarısız olur.
- **Plan sınırları.** Planınızın sınırına ulaştığınızda çalıştırma durur. Bunun yerine botun sıradaki modeliyle devam etmek için (bu ücretli olabilir) anahtarın menüsünde **Plan sınırımda botun sonraki modelini kullan**'ı açın. Bu olduğunda sohbet "Sonraki modele geçildi" gösterir.
- **Maliyet.** Plan kullanımı Kullanım'da $0 olarak kaydedilir.
- **Durum.** Anahtar **Bağlı**, **Plan kullanımı kapalı** (oturum açtınız ama plan kullanımına izin vermediniz) veya **Tekrar oturum açın** (oturum çalışmayı bıraktı; masaüstü uygulamasından **Yeniden bağlan**'ı kullanın) gösterir.
- **Kullanımı yönet** ChatGPT ayarlarınızı açar. **Kaldır** oturumu da iptal eder.
- Plan gömme sağlamaz. Bir OpenAI API anahtarı (veya API üzerinden gömme modeli ayarlanmış OpenAI uyumlu bir anahtar) olmadan, sunucunun paylaşılan bir OpenRouter anahtarı yoksa hafıza ve bilgi araması yalnızca tam metin eşleştirme kullanır.

Kendi sunucunuzda barındırılan sunucular varsayılan olarak ChatGPT ile oturum açmayı sunar; faturalandırması açık sunucular sunmaz. Sunucunun yöneticisi bunu `CHATGPT_SIGN_IN` ile kontrol eder (bkz. [Yapılandırma](/self-hosting/configuration)).

## Bir model seçin

Kendi sunucunuzda barındırılan bir sunucuda **Model** alanı, seçilen anahtarın kullanabileceği modellerin aranabilir bir listesi olan **Bir model seçin**'i açar. Casama Cloud model alanı göstermez.

- Önce **Önerilen** modeller, ardından **Tüm modeller** gelir.
- Liste sağlayıcıdan canlı gelir: OpenRouter'ın kataloğu; OpenAI, xAI, Anthropic ve Google model listeleri ya da OpenAI uyumlu bir sunucuda `<base URL>/models`. Gömme, görsel, ses ve toplu iş modelleri dışarıda bırakılır. Listeler 10 dakika önbellekte tutulur.
- Sağlayıcıya ulaşılamazsa nedeniyle birlikte "Önerilen modeller gösteriliyor" görürsünüz.
- Her zaman herhangi bir model kimliği yazıp **"…" kullan**'ı seçebilirsiniz.

Bir botun modelini sonradan değiştirmek için profilini açın, **Model anahtarı** veya **Model**'i değiştirin, ardından **Değişiklikleri kaydet**'i seçin.

### Varsayılan model

Casama bir model önerdiği her yerde şunu kullanır:

| Anahtar | Varsayılan model | Model kimliği |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Diğer sağlayıcıların varsayılanı yoktur, bu yüzden bir model seçersiniz. Casama seçtiğiniz bir modeli asla değiştirmez. Bir sunucu yöneticisi önerileri `DEFAULT_MODEL_OPENROUTER` ve `DEFAULT_MODEL_OPENAI` ile değiştirebilir.

Bu yerleşik varsayılanlar, bot başka bir değer belirlemedikçe **orta** akıl yürütme düzeyinde çalışır. API üzerinden her model seçimi isteğe bağlı bir `reasoning_effort` alır: `none`, `low`, `medium`, `high`, `xhigh` veya `max`.

### Yedek ve ucuz modeller

Her botun bir birincil modeli, sırayla en fazla beş yedek modeli ve isteğe bağlı bir ucuz modeli vardır.

- **Yedekler**, bir model çağrısı herhangi bir yanıt başlamadan önce yeniden denemeye değer bir hatayla (hız sınırları, sağlayıcı hataları veya 60 saniye içinde yanıt gelmemesi) başarısız olduğunda devreye girer.
- **Ucuz model** iç adımları üstlenir: hafıza çıkarma, konuşma özetleri ve başlıklar. Bu olmadan Casama, aynı sağlayıcının küçük modelini birincil modeli yedek olarak kullanır: OpenRouter'da DeepSeek V4.1 Flash 1017, OpenAI'da GPT-6 Luna, Anthropic'te Claude Haiku 5.5 ve Google'da Gemini 3.5 Flash-Lite. Diğer sağlayıcılar birincil modeli kullanır.

Yedekleri ve ucuz modeli `casama bot create` veya API (`model_policy`) ile ayarlayın.

## Karakterler ve başlangıç botları

Bir karakter, botun adını, maskotunu ve talimatlarını tek dokunuşla doldurur. Botu oluşturmadan önce ve sonra hepsini düzenleyebilirsiniz. Bazı karakterler beceriler veya rutinler de getirir.

1. **Yeni bot** sayfasında **Karakter** altındaki bir hızlı seçime veya **Tümüne göz at**'a dokunun.
2. **Bir karakter seçin**'de arayın veya gruba göre göz atın; bir karakterin **Talimatlar**'ını ve **Şunu sormayı deneyin** önerilerini okumak için **Önizleme**'yi seçin.
3. **… kullan**'ı seçin.

Mevcut bir botun talimatlarını değiştirmek için profilini açın ve **Karakter yükle**'yi seçin. Yalnızca talimatlar değişir; beceriler ve rutinler olduğu gibi kalır.

| Grup | Karakterler |
| --- | --- |
| İş | Kişisel asistan (Casama), Asistan, Özet (sabah özeti rutini), Destek, Satış, Ürün, Operasyon (saatlik sağlık kontrolü rutini), Gelen kutusu ayıklama (hafta içi sabah gelen kutusu rutini), Müşteri adayı bulucu, İşe alım ön elemecisi, Koordinatör |
| Araştırma | Araştırmacı (research-report becerisi), Analist, Özel öğretmen |
| Geliştirme | Kodlayıcı (code-change becerisi), QA, Tasarımcı, Hata önceliklendirme |
| Üretim | Yazar, Pazarlamacı, Sosyal medya (haftalık içerik planı rutini), Çevirmen |
| Yaşam | Seyahat, Bütçe, Koç, Şef, Harcama eşleştirici |

**Kişisel asistan** her yerde ilk sırada gelir: Casama'nın kendisidir; e-posta ve takvim, araştırma, ayak işleri, planlar ve yapılacak şeyler için hepsi bir arada asistandır ve oluşturduğu botun adı Casama'dır. Diğer her karakter kendine ait bir kişi adı doldurur, örneğin Asistan için Anna veya Seyahat için Rome; Casama'nın hiçbir karakteri aynı adı paylaşmaz.

Koordinatör daha büyük işleri planlar, onları taleplere böler ve diğer botlara devreder. Bkz. [Birlikte çalışan botlar](/guide/bots-together).

[Açık galeriden](https://gallery.casama.ai/#bot) Çalışma arkadaşı ve Ev düzenleyici gibi daha fazla karakter gelir ve onları kim yaptıysa **By** ile gösterilir. Yenileri uygulama güncellemesi olmadan görünür. Herkes [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) deposuna pull request ile bir karakter önerebilir; bir galeri karakteri en azından riskli eylemlerden önce, harekete geçmeden önce sorar.

## İlk botunuz

İlk kez oturum açtığınızda ve henüz bir çalışma alanına ait olmadığınızda, Casama önce **Botlar size ne diye hitap etsin?** diye sorar. Ardından sizin adınızla anılan bir çalışma alanı ("&lt;adınız&gt; alanı") ve Casama adında özel bir bot oluşturur ve sohbetini açar. Bot, herhangi bir botunki gibi düzenleyebileceğiniz **Kişisel asistan** karakterinin talimatlarıyla başlar. Davetle katılanlar bu adımı atlar. Bunun yerine adım adım bir çalışma alanı oluşturmak veya birine katılmak ve bir anahtar eklemek için alan hazırlanırken **Elle kur**'u seçin.

Sohbet, yeni bir botunki gibi boş açılır: "Casama'ya merhaba deyin.", **Uygulamalarınızı bağlayın** kutucukları ve dokunabileceğiniz birkaç başlangıç isteği. Bu sohbet, botunuzun özetlerinin ve önerilerinin de düştüğü [Genel](/guide/chat) konuşmasıdır.

- Casama Cloud'da botun zaten bir modeli vardır. Kendi sunucunuzda barındırılan bir sunucuda varsayılan modeli olan ilk anahtarı kullanır. Henüz anahtar yoksa önce **Ayarlar** → **Model anahtarları**'nda bir anahtar ekleyin; aksi halde ilk mesajınız bir **Model anahtarı ekle** düğmesiyle başarısız olur.
- İlk bot [bilgilendirmeler](/guide/routines#check-ins) açık olarak başlar, böylece bir şey sizi beklediğinde size ulaşabilir.
- Botun kendi talimatlarını, rutinlerini ve bağlantılarını önermesi için [kurulum görüşmesini](#the-setup-interview) istediğiniz zaman çalıştırın.

## Kurulum görüşmesi

Kurulum görüşmesi birkaç kısa sorudan oluşur; ardından bot kendi talimatlarını, rutinlerini ve bağlanacak hesapları önerir. Yeni bir bot doğrudan boş bir sohbetle açılır, böylece hemen yazmaya başlayabilirsiniz; görüşmeyi istediğiniz zaman çalıştırın.

1. Botun profilini açın ve **Kurulumu tekrar çalıştır**'ı seçin (**Gelişmiş** altında).
2. Etkileşimli kartlarda üç ila altı soruyu yanıtlayın: iş, yazıların nasıl olmasını istediğiniz, kullanması gereken araçlar ve hesaplar ve varsa bir program.
3. Öneriyi onay kartında inceleyin: yeni talimatlar, en fazla beş anı, en fazla beş rutin (saat diliminize göre zamanlanmış) ve eklenecek bağlantılar.
4. Onaylayın. Bot sizin yerinize hesaplarda oturum açamaz, bu yüzden hangilerini bağlamanız gerektiğini söyler.

İstediğiniz sıklıkta çalıştırabilirsiniz. Başka botların oluşturduğu botlar da kurulumu bekleyerek başlar.

::: tip
Öneri yüksek risklidir, bu yüzden **Hareket etmeden önce sor** ve **Riskli işlemlerde sor** altında sizi bekler. **Kendi başına hareket et** olarak ayarlanmış bir bot onu sormadan uygular.
:::

## Bot profili

Bir botun sohbetini açıp adına dokunun ya da **Daha fazla**'yı (**…** düğmesi), ardından **Bot profili**'ni seçin. Adı, simgeyi, talimatları, modeli (yalnızca kendi sunucunuzda) veya otonomiyi değiştirin, ardından **Değişiklikleri kaydet**'i seçin.

### Botunuza bir resim verin

Bir bot herhangi bir resmi kullanabilir: bir fotoğraf, ekibinizin logosu, çizdiğiniz bir karakter veya Casama'nın onun için çizdiği bir resim.

1. Botun profilinde en üstteki büyük resmine (üzerinde kamera rozeti vardır) ya da **Simge** altındaki ilk seçenek olan **Resim**'e dokunun.
2. **Fotoğraf çek** (telefonlar), **Fotoğraf seç**, **Resim yapıştır** (panoda bir resim varken) veya **Yapay zeka ile oluştur**'u seçin.
3. Resmi çerçevenin altında taşıyın ve ölçekleyin. Taşımak için sürükleyin; yakınlaştırmak için iki parmakla sıkıştırın, kaydırın veya kaydırıcıyı kullanın; bir noktaya yakınlaştırmak için çift dokunun. **Döndür** ve **Aynala** araç çubuğundadır, **Sıfırla** onu eski haline getirir. Küçük önizlemeler, siz taşırken kenar çubuğunda açık ve koyu modda nasıl göründüğünü gösterir.
4. **Bitti**'yi seçin. Yeni resim hemen görünür; mesajdaki **Geri al** eskisini geri getirir.

Başka yollar:

- Masaüstünüzden botun resminin üzerine **bir resim sürükleyin** (Mac, Windows, Linux, web uygulaması ve iPad).
- **Yapıştır**: botun resmine dokunun, ardından Cmd+V'ye (Windows ve Linux'ta Ctrl+V) basın.
- **Bir sohbetten veya Kitaplık'tan**: bir resim açın ve **Ada'nın resmi olarak kullan**'ı (veya botu seçmek için **Bir bot resmi olarak kullan**'ı) seçin.
- **Bota sorun**: sohbetteki bir resimle "bu resmi kendi resmin olarak kullan" ya da "kendine yeni bir resim çiz" deyin. Bunu yalnızca onu yöneten biri için yapabilir ve "geri al" eski haline döndürür.

Sayfada ayrıca botun **Son kullanılanlar** resimleri (tek dokunuşla geri geçilir), **Yeniden kırp** (resmi kırpmadan önceki haliyle, çerçeveyi bıraktığınız yerde açar) ve daha önce sahip olduğu maskota veya baş harflerine dönen **Resmi kaldır** listelenir.

Logolar gibi saydam kısımları olan resimler çerçevenin içinde daha küçük durabilir. **Arka plan** altında **Yok** (maskot gibi kutucuksuz), botun kendi rengi, **Beyaz** veya **Siyah**'ı seçin.

**Yapay zeka ile oluştur**, **Casama Cloud** (yeni bir bulut maskotu), **Yumuşak 3B**, **Suluboya**, **Düz simge**, **Piksel sanatı**, **Çizgi sanatı** ve **Fotoğraf** gibi görünümler sunar. Neyi gösterdiğini tarif edin ya da boş bırakın, Casama bunu botun adından ve talimatlarından çıkarsın. Her dokunuş iki resim çizer; her biri, aynı güvenlik kontrolünden sonra Casama'nın yaptığı herhangi bir resimle aynı görsel kredisine mal olur.

Botun renkleri (sohbette, aramalarda, araç takımlarında) resminden gelir. Bir botun resmi kendi çalışma alanında kalır: botun bir şablonu, paketi veya A2A kartı bunun yerine daha önce sahip olduğu maskotu kullanır. Bot başına günde en fazla 20 yeni resim.

Üstteki kutucuklar botun **Bilgisayar**, **Hafıza**, **Rutinler**, **Uygulamalar** (kullanabileceği çalışma alanı bağlantıları) ve **Kitaplık** (yaptığı her şey; bkz. [Kitaplık](/guide/library)) bölümlerini açar. Altlarında:

| Satır | Ne yapar |
| --- | --- |
| **Klasör** | Botları kenar çubuğunda gruplar. |
| **Paylaşım** | Kimin onunla sohbet edebileceği, onu düzenleyebileceği veya yönetebileceği. Bkz. [Şablonlar, paylaşım ve içe aktarma](/guide/sharing). |
| **Bilgisayar** | Botun hangi bilgisayarı kullandığı. **Otomatik**, varsa özel bilgisayarı, yoksa ekip bilgisayarı demektir. |
| **Ses** | Sesli okuma sesi ve aramalarda sahip olduğu araçlar. Bkz. [Ses ve aramalar](/guide/voice). |
| **Bilgi** | Arayabildiği ve kaynak gösterebildiği belgeler. Bkz. [Hafıza ve bilgi](/guide/memory). |
| **Bilgilendirmeler**, **Bu bottan bildirimler** | Sabah özeti ve önerileri ile sessiz saatleri. |

**Gelişmiş** altında:

| Satır | Ne yapar |
| --- | --- |
| **Eylem kuralları**, **Takipler** | Sormadan neler yapabileceği ve neleri takip ettiği. |
| **Eklentiler** | Eklenti paketlerinden beceriler ve araçlar. Bkz. [Eklentiler](/develop/plugins). |
| **Sohbet uygulamaları**, **Bağlı botlar**, **A2A ajanı olarak yayınla** | Dış sohbet uygulamaları, güvenilen kişilerin botları ve dış ajanlar. |
| **Şablon olarak paylaş** | Talimatları, becerileri ve rutinleriyle bir dosya veya bağlantı. |
| **Etkinlik** | Her çalıştırma, adım adım. |
| **Kayıtlı tekrarlar** | Düşünmeden çalıştırdığı kaydedilmiş adımlar. Bkz. [Göstererek öğretin](/guide/teach#replays). |
| **Ayar geçmişi** | Ayarlarındaki her değişiklik ve onu kimin yaptığı, **Bu ayarları geri yükle** ile birlikte. |
| **Kurulumu tekrar çalıştır** | Yeni bir kurulum görüşmesi başlatır. |

En altta:

| Satır | Ne yapar |
| --- | --- |
| **Tüm sohbetleri sil** | Botla olan ve silebileceğiniz her sohbeti siler. Grup sohbetleri ve botun içinde çalıştığı sohbetler kalır; anıları, kullanım kayıtları ve yaptıkları da kalır. Bkz. [Bir sohbeti silin](/guide/chat#delete-a-chat). |
| **Botu arşivle** | Onu kenar çubuğundan kaldırır ve çalışmasını durdurur. Sohbetleri ve geçmişi saklanır; **Ekle** → **Arşivlenen botlar**'dan geri getirebilirsiniz. |

## Bütçeler ve çalıştırma sınırları

Her çalıştırma başladığında ve her model adımından önce yeniden sınırlarına göre kontrol edilir. Bir sınıra ulaşan çalıştırma durur, açık bir mesajla başarısız olur ve o ana kadar yaptığı her şeyi korur.

| Sınır | Varsayılan | Hata kodu |
| --- | --- | --- |
| Bir çalıştırmanın maliyeti | $1 | `budget_exceeded` |
| Bir botun günlük maliyeti (UTC) | $10 | `daily_budget_exceeded` |
| Çalışma alanının aylık maliyet kotası | Yok | `quota_exceeded` |
| Bir çalıştırmadaki model adımları | Plana göre (Ücretsiz 40, Plus 60, Pro 100, Max 150; kendi sunucunuzda 100) | `max_steps_exceeded` |
| Bir çalıştırmanın süresi | 30 dakika | `wall_time_exceeded` |
| Ayarlı model yok | | `no_model_configured` |

Barındırılan planlarda bir çalıştırma `out_of_credits` veya `computer_hours_exceeded` ile de durabilir. Kotalar ve harcamalar için bkz. [Kullanım, bütçeler ve planlar](/guide/usage).

Bir sohbet çalıştırmasının adımları veya süresi bittiğinde bot sessizleşmez: araç kullanmadan bir kez daha yanıt verir; neyi bitirdiğini, onu neyin engellediğini ve ne önerdiğini söyler.

Sizi beklerken geçen süre (bir onay, bir gizli bilgi veya bir devralma) 30 dakikaya sayılmaz. Kontrol adımlar arasında yapıldığından, bir adım çalıştırmayı sınırının biraz ötesine taşıyabilir. Bir botun bugünkü maliyeti, bot listesindeki kartında görünür.

## Botlar araçları nasıl yükler

Çok sayıda entegrasyonu olan bir botun yüzlerce aracı olabilir. Her çağrıda her tanımı göndermek token harcar; bu yüzden bir botun kullanabileceği 30'dan fazla araç olduğunda bot, temel araçları (hafıza, beceriler, görevler, bildirimler, kartlar ve kurulum) ve diğer araç gruplarının tek satırlık bir diziniyle başlar. Bir gruba ihtiyaç duyduğunda onu yükler ve çalıştırmanın geri kalanında tutar.

Bunu sohbette bir adım olarak görebilirsiniz. Başka hiçbir şey değişmez: bot izin verilen her aracı kullanmaya devam edebilir. Sunucu yöneticileri eşiği `LAZY_TOOLS_THRESHOLD` ile değiştirebilir (`0` kapatır).

## Kendi kurulumunu değiştiren botlar

Bir bottan yeni bir yetenek isteyin; çoğu zaman bunu kendisi kurabilir. Daha fazlasına erişmesini sağlayan her şey, otonomisi veya kuralları ne olursa olsun size her zaman önce bir onay kartı gösterir. Yalnızca onu daha temkinli veya daha sessiz yapan her şey hemen gerçekleşir.

| Bir bot şunları yapabilir | Nasıl sorar |
| --- | --- |
| Kendisi için bir MCP sunucusu ekleme: https adresiyle uzak bir sunucu ya da `npx -y some-mcp-server` gibi bir komutla kendi bilgisayarında çalıştırdığı bir sunucu | Her zaman sorar |
| Yerleşik olmayan bir uygulamayı MCP sunucusuyla önerme (herkese açık MCP kayıt defterinde arayabilir) | **Bağla** düğmeli bir kart gösterir. Orada oturum açar veya bir anahtar yapıştırırsınız. Bkz. [Katalogda olmayan uygulamalar](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Çalışma alanının bağlantılarından birini, isteğe bağlı olarak yalnızca bazı araçlarını kullanmaya başlama | Her zaman sorar |
| Bir eklenti önerme | Eklentinin kurulum ekranını açan bir kart gösterir; orada eklentiyi inceler ve gereken anahtarları girersiniz |
| Uygulama için yeni bir görünüm önerme (tema, renkler, yazı tipleri, açık veya koyu) | Bir kart gösterir. **Uygula**, görünümü yalnızca o cihazda değiştirir ve **Geri al** seçeneği sunar |
| Kendisi için bir eylem kuralı ekleme | **Önce bana sorsun** ve **Tamamlamam için bana devretsin** hemen uygulanır. **Devam etsin** kuralları her zaman sorar ve bot asla ödemelere veya oturum açmalara izin veremez |
| Bilgisine bir web sitesi veya GitHub deposu ekleme | Diğer orta riskli eylemler gibi |
| Size bildirim göndermeyi bırakma veya kendi sessiz saatlerini ayarlama | Daha sessiz olmak hemen uygulanır. Her zamanki saatlerinize dönmek için sorar |
| Eklediği bir sunucuyu kaldırma, bir bağlantıyı kullanmayı bırakma, kendi bilgisini kaldırma | Asla sormaz |

Bir sunucunun anahtarı, **Ayarlar** → **Gelişmiş** → **Gizli anahtarlar**'dan `{{secret:NAME}}` olarak girilir. Gizli bilgi henüz yoksa bot önce sohbette sizden ister ve gizli bilginin sunucunun ana bilgisayarı için izinli olması gerekir. Yeni araçlar botun bir sonraki mesajından itibaren gelir.

Botlar faturalandırmayı, üyeleri, şifreleme anahtarlarını, gizli bilgileri, paylaşımı veya kendi otonomilerini ya da bütçelerini değiştiremez.

## Sınırlar

- Bir bot, bir sunucuya verdiği anahtarın kendi kopyasını tutar. Gizli bilgiyi sonradan değiştirirseniz sunucuyu kaldırın ve botun onu yeniden eklemesine izin verin.
- Bir botun kendi bilgisayarında çalıştırdığı sunucu yalnızca düz ayarlar alır, gizli bilgi almaz. Anahtar gerektiren bir sunucu için bir eklenti kullanın.
- Uygulamada bütçeler, yedek modeller, ucuz model veya akıl yürütme düzeyi için alan yoktur. Bunları botu oluştururken `casama bot create` ile ya da API üzerinden ayarlayın. Bir bot, `bots.update` aracıyla başka bir botun bütçesini de değiştirebilir, ama asla kendisininkinin üstüne çıkaramaz.
- ChatGPT ile oturum açma yalnızca masaüstü uygulamasından veya CLI'dan çalışır. Barındırılan Casama'nın bunu sunabilmesi için OpenAI'ın onayı gerekir.

## İlgili

- [Bir botla sohbet](/guide/chat)
- [Otonomi ve onaylar](/guide/autonomy)
- [Kullanım, bütçeler ve planlar](/guide/usage)
- [Şablonlar, paylaşım ve içe aktarma](/guide/sharing)
- [CLI](/develop/cli)
