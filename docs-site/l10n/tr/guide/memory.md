# Hafıza ve bilgi

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Botlar sizinle ve işinizle ilgili önemli olanı hatırlar; böylece kendinizi tekrarlamazsınız: bir sohbette bota söylediğiniz bir şeyi bir sonrakinde hatırlayabilir. Bilgi farklıdır: bota verdiğiniz dosyalar, bir web sitesi veya bir GitHub deposu gibi belgelerdir; bot ilgili olduklarında bunlarda arama yapar ve kaynak gösterir.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Hafıza | Bilgi |
| --- | --- | --- |
| Ne içerir | Kısa notlar: bilgiler, tercihler, geçmiş işlerin özetleri | Pasajlara bölünmüş belgeleriniz |
| Nereden gelir | Siz sohbet ederken bot yazar | Siz kaynak eklersiniz; Casama onları okur |
| Bot nasıl kullanır | En ilgili notlar her çalıştırmada yer alır | Bot bir soru gerektirdiğinde arama yapar ve kaynağı gösterir |
| Nereden yönetilir | **Hafıza** | **Bot profili** → **Bilgi** |

## Botlar neleri hatırlar

Her botun kendi hafızası vardır; botlar birbirlerininkini asla okumaz. Bir hafıza kaydı şu türlerden biridir:

| Tür | Nedir |
| --- | --- |
| **Bilgi** | Sizin, işinizin veya birlikte çalıştığınız kişilerin hakkında doğru bir şey. |
| **Tercih** | Bir yazım tarzı veya biçim gibi, işlerin nasıl yapılmasını sevdiğiniz. |
| **Bölüm** | Uzun bir sohbetin daha önceki bir kısmının özeti. |
| **Özet** | Geçmiş işlerin özeti. |

Hafıza kayıtları üç şekilde yazılır:

- **Her çalıştırmadan sonra** botun ucuz modeli son konuşmayı okur ve kalıcı en fazla 10 bilgi ve tercihi kaydeder. Sohbet muhabbeti ve tek seferlik istekler atlanır.
- **Siz istediğinizde** bot bir hafıza kaydını kendisi kaydeder ("America/Chicago saat diliminde olduğumu hatırla"). Botun otonomisi ne olursa olsun, hafıza kaydetmek hiçbir zaman onayınızı gerektirmez.
- **Bir sohbet uzadığında** sohbet geçmişi yaklaşık 16.000 token'ı (veya daha küçükse modelin bağlam penceresinin %70'ini) geçince eski mesajlar özetlenir ve özet bir bölüm olarak kaydedilir.

Var olan bir kayıtla neredeyse aynı şeyi söyleyen yeni bir hafıza kaydı, kopya eklemek yerine onu günceller. Embedding olmadan yalnızca birebir kopyalar yakalanır.

### Botlar nasıl hatırlar

Her çalıştırmanın başında bot, mesajınızla en ilgili 8 hafıza kaydını ve sabitlenmiş tüm kayıtları alır. Casama bunları anlama ve eşleşen kelimelere birlikte bakarak bulur.

Anlama göre eşleştirme embedding gerektirir. Bunlar çalışma alanının OpenAI API anahtarını, o yoksa sunucunun paylaşılan OpenRouter anahtarını (Casama Cloud'da olduğu gibi) kullanır. İkisi de yoksa hatırlama yalnızca kelimeleri eşleştirir. ChatGPT planıyla oturum açmak embedding sağlamaz.

## Hafızayı görüntüleme ve düzenleme

1. Bir botun sohbetini açın, **Diğer** (**…** düğmesi) → **Bot profili**'ni, ardından **Hafıza**'yı seçin.
2. Her hafıza kaydı türünü gösterir. Listeyi filtrelemek için arama alanına yazın: yazdığınız her kelime, herhangi bir sırada eşleşmelidir.
3. Bir hafıza kaydının menüsünü açarak şunları yapabilirsiniz:
   - **Sabitle** veya **Sabitlemeyi kaldır**: sabitlenmiş kayıtlar her zaman botun bağlamındadır.
   - **Düzenle**: metni değiştirin. Bot yeni sürümü bir sonraki ilgili olduğunda kullanır.
   - **Sil**: kayıt kalıcı olarak silinir.

### Kendiniz hafıza kaydı ekleyin

1. **Hafıza** ekranında **Hafıza kaydı ekle**'yi (**+** düğmesi) seçin.
2. **Bilgi** veya **Tercih**'i seçip yazın; örneğin "Mali yılımız nisanda başlar".
3. **Kaydet**'i seçin.

Botun kaydettiği her hafıza kaydı gibi saklanır. Burada yalnızca botu yönetenler kayıt ekleyebilir. Ayrıca sohbette bota söyleyebilir veya hafıza kayıtlarını içe aktarabilirsiniz (aşağıda).

CLI'den:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## Hakkınızda

Bot hafızası tek bir bota aittir. **Hakkınızda** ise size aittir ve kullandığınız her bot, her çalışma alanında onu okur. **Ayarlar**'ın en üstündeki karttan açın.

Profil fotoğrafınız da burada ayarlanır: **Fotoğraf çek**, **Fotoğraf seç** veya **Fotoğrafı kaldır** için ona dokunun. Google ile oturum açtıysanız Google fotoğrafınız ilk seferde kopyalanır ve **Google fotoğrafımı kullan** onu geri getirir. Fotoğrafınız avatarınızda ve çalışma alanının üye listesinde görünür.

| Alan | Botların kullandığı yer |
| --- | --- |
| **Botlar size nasıl hitap etsin?** | Her yerde. Oturum açtığınız addan doldurulur ve karşılama sohbetinde bir kez sorulur. |
| **Zamirler** (isteğe bağlı) | Her yerde. |
| **Yanıtları nasıl severim** | Her yerde; örneğin "kısa yanıtlar, emoji yok". |
| **Hakkımda** | Yalnızca paylaşıldığı yerlerde (aşağıya bakın). |
| **Botların öğrendikleri** | Yalnızca paylaşıldığı yerlerde (aşağıya bakın). |

Bir bot sohbette sizinle ilgili bir şey öğrendiğinde (işiniz, aileniz, yerler, zevkleriniz), bunu o botu kullanan başkalarının görebileceği kendi hafızası yerine Hakkınızda'ya kaydeder. Sohbette **Profilinize kaydedildi** ile birlikte **Geri al** görünür. Projeler, müşteriler ve araçlar gibi işle ilgili bilgiler botun hafızasında kalır. Botlar, hatırlamalarını istemediğiniz sürece sağlık, din, siyaset, cinsellik veya para sıkıntılarını kaydetmez. Botların sizinle ilgili bilgi kaydetmesini durdurmak için **Sohbetlerden beni tanı**'yı kapatın. Bilgileri kendiniz ekleyebilir, düzenleyebilir, sabitleyebilir ve silebilirsiniz; **ChatGPT veya Claude'dan içe aktar** da bunları başka bir asistanın hafızasından doldurur.

**Paylaşıldığı yerler:** Hakkımda ve öğrenilen bilgiler yalnızca tek üyesi sizin olduğunuz çalışma alanlarında kullanılır. Bir ekip çalışma alanında, o çalışma alanı için **… içinde paylaştıklarımı kullan**'ı açana kadar kapalıdırlar ve çalışma alanlarınızdan birine başka biri katıldığında kendiliğinden kapanırlar. Hakkınızda'yı yalnızca siz görebilirsiniz. Veri dışa aktarımınızda yer alır ve hesabınızla birlikte silinir. Bekleyen veri şifrelemesi açık bir çalışma alanına üye olduğunuz sürece Hakkınızda size ait bir anahtarla şifrelenir.

**Yetişkin siteleri:** varsayılan olarak kapalıdır. Hakkınızda'da açın veya bir bot sorduğunda **İzin ver**'i seçin ve 18 yaşında veya daha büyük olduğunuzu onaylayın. Bunun ardından botlar, siz istediğinizde yetişkin web sitelerini açar ve oradakileri resimsiz, metin olarak listeler. Yalnızca web'deki Casama'dan, masaüstü uygulamasından veya doğrudan Android indirmesinden (App Store, Google Play veya Mac App Store uygulamalarından değil) ve yalnızca başka kimsenin okumadığı bir sohbette istediğinizde çalışır. Ayar ne olursa olsun reşit olmayanları, rıza dışı içerikleri veya gerçek özel kişileri içeren hiçbir şey yapılmaz.

## ChatGPT veya Claude'dan hafıza kayıtlarını içe aktarın

ChatGPT veya Claude sizi zaten tanıyorsa bunu buraya taşıyın.

1. Botun **Hafıza** ekranını açın ve içe aktarma düğmesini (**ChatGPT veya Claude'dan hafıza kayıtlarını içe aktar**) seçin.
2. **Kopyala** ile istemi ChatGPT'ye veya Claude'a aktarın, ardından yanıtını **Yanıtı** altına yapıştırın ve **İleri**'yi seçin.
3. Casama yanıtı bilgilere ve tercihlere dönüştürür. Yanlış olanların işaretini kaldırın, ardından **Kaydet**'i seçin.

Yalnızca botu yönetenler hafıza kayıtlarını içe aktarabilir. Ajanların tamamını içe aktarmak için bkz. [Şablonlar, paylaşma ve içe aktarma](/guide/sharing).

## Hafıza nerede tutulur

Varsayılan olarak hafıza Casama veritabanınızda durur. Çalışma alanı sahipleri ve yöneticiler bunun yerine çalışma alanının kendi hesabıyla Honcho veya Supermemory'de tutabilir. Hafıza ekranı, veri dışa aktarımı ve hesap silme her iki durumda da aynı çalışır.

1. **Ayarlar** → **Çalışma alanı ayarları** → **Hafıza nerede tutulur** bölümüne gidin.
2. **Supermemory** veya **Honcho**'yu seçin ve **API anahtarı**'nı yapıştırın.
3. İsteğe bağlı: Honcho için bir **Honcho çalışma alanı** (bu Casama çalışma alanı için oluşturulanı kullanmak üzere boş bırakın). Kendi sunucunuzdaki bir Honcho veya Supermemory için **Sunucu adresi**.
4. Sabitlenenler dahil her botun hafıza kayıtlarını taşımak için **Mevcut hafızayı kopyala**'yı açın.
5. **Kaydet**'i seçin. Casama kaydetmeden önce bağlantıyı kontrol eder.

Geri dönmek için aynı paneli açın ve **Yerleşik hafızayı yeniden kullan**'ı seçin. Sağlayıcıya kaydedilen hafıza kayıtları orada kalır; yerleşik kayıtlar ise hiç kaldırılmamıştır.

::: warning Honcho'da silme
Honcho tek bir mesajı silemez; bu yüzden orada bir hafıza kaydını silmek onu yok etmek yerine gizler. Hesabınızı silmek her botun Honcho oturumunun tamamını siler.
:::

## Bilgi ekleyin

Bota aranacak belgeler verin; onlardan yanıt verir ve kaynağı belirtir.

1. **Bot profili** → **Bilgi**'yi, ardından **Bilgi ekle**'yi açın.
2. Ne ekleyeceğinizi seçin:
   - **Dosyalar**: **Dosya seç**'i seçin ve tek seferde en fazla 50 adet PDF, Word (`.docx`), Markdown, HTML, CSV veya metin dosyası seçin.
   - **Web sitesi**: **Web sitesi adresi**'ni girin. Casama aynı sitede en fazla 50 sayfa okur.
   - **GitHub**: bir depoya ait **GitHub bağlantısı**'nı yapıştırın. Casama deponun en fazla 300 Markdown, metin, HTML ve CSV dosyasını okur.
3. Çalışma alanı sahipleri ve yöneticiler **Çalışma alanındaki her botla paylaş**'ı açabilir.
4. **Ekle**'yi seçin.

Kaynaklar yaklaşık bir dakika içinde okunur. Her biri **Okunmayı bekliyor**, **Okunuyor…**, belge ve pasaj sayısını ya da neden okunamadığını gösterir. Bir kaynağı yeniden okumak için **Şimdi eşitle**'yi, kaldırmak için **Sil**'i kullanın.

PDF'ler sayfa sayfa okunur ve varsa PDF'nin kendi başlığı kullanılır. Taranmış bir PDF'de okunacak metin yoktur; bu yüzden boş eklenmek yerine "Bu PDF'de okunacak metin yok, muhtemelen taranmış bir belge" hatasıyla başarısız olur. Seçilebilir metin içeren bir sürüm yükleyin.

Web sitesi taramaları sitenin `robots.txt` dosyasına uyar ve kendini `CasamaBot` olarak tanıtır. Özel depolar çalışma alanının `GITHUB_TOKEN` gizli bilgisini (`api.github.com` için izinli) kullanır. Bkz. [Uygulamalar ve bağlantılar](/guide/connections).

### Bilgi nasıl güncel kalır

- Yüklenen dosyalar bir kez okunur.
- Web siteleri, depolar ve bağlantı kaynakları 24 saatte bir yenilenir. API üzerinden bir kaynak eklerken 1 ile 168 saat arasında herhangi bir aralık seçebilirsiniz (`sync_every_hours`).
- Yenileme yalnızca değişen pasajları yeniden embedding'e çevirir ve değişmeyen bir kaynak hiç yeniden yazılmaz; bu yüzden nadiren değişen bir sitenin sık yenilenmesi neredeyse hiçbir maliyet getirmez.
- Başarısız olan bir kaynak 6 saat sonra yeniden denenir. Okunamayan tek bir dosya diğerlerini durdurmadan bildirilir.

### Botlar bilgiyi nasıl kullanır

Bir soru gerektirdiğinde bot, hafızadaki aynı anlam ve kelime aramasıyla kendi kaynaklarında ve çalışma alanının paylaşılan kaynaklarında arama yapar. Sonuçlar; belge, belgenin neresi (bir başlık, bir sayfa veya bir CSV'nin satırları) ve bir bağlantıyla numaralı pasajlar olarak döner ve bottan bunlara kaynak göstermesi istenir. Sohbette arama adımı kullandığı kaynakları listeler.

Bir botla sohbet edebilen herkes onun bilgisini paylaşır, çünkü kaynaklar bir kişiye değil bota veya çalışma alanına aittir. Botun kaynaklarını yalnızca botun yöneticileri, paylaşılan kaynakları ise yalnızca yöneticiler değiştirebilir.

## Şifreleme

Bekleyen veri şifrelemesi açıkken hafıza kayıtları ve bilgi pasajları saklanmadan önce şifrelenir. Bu durumda arama, şifreli metindeki birebir kelimelerle değil anlamla eşleştirir. Bkz. [Gizlilik ve güvenlik](/guide/privacy).

## Sınırlar

- **Taranmış PDF'ler** okunamaz: metin tanıma (OCR) desteklenmez.
- **Bağlantı kaynakları** (Notion veya Google Drive gibi bağlı bir uygulamanın döndürdüklerini dizine eklemek) yalnızca API üzerinden çalışır (`kind: connection` ile `POST /v1/knowledge-sources`). Uygulamadaki değişiklikler hemen değil, bir sonraki yenilemede alınır.
- Uygulama bir kaynağın ne sıklıkla yenileneceğini değiştiremez ve aralık, kaynak eklendikten sonra değiştirilemez.
- Uygulama bir web sitesinin sayfa sınırını değiştiremez. API üzerinden `max_pages` 200'e kadar çıkar.
- Honcho ve Supermemory yalnızca birebir aynı hafıza kayıtlarını yakalar, neredeyse aynı olanları değil. Hafıza kayıtları bir sağlayıcıdan yerleşik hafızaya geri taşınamaz.
- Sohbetteki arama kaynakları yanıtın altında ayrı bir liste olarak değil, arama adımında gösterir.

## İlgili

- [Bir botla sohbet etme](/guide/chat)
- [Şablonlar, paylaşma ve içe aktarma](/guide/sharing)
- [Gizlilik ve güvenlik](/guide/privacy)
- [Botlar ve modeller](/guide/bots)
