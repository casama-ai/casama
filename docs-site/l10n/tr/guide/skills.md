# Beceriler

Beceri, bir görev gerektirdiğinde botun yüklediği bir talimat kümesidir; örneğin raporlar için kendi yazım tarzınız veya bir elektronik tabloyu temizleme adımları. Beceriler botun kalıcı talimatlarını kısa tutar: bot hangi becerilere sahip olduğunu her zaman bilir ve tam metni yalnızca ihtiyaç duyduğunda okur.

## Beceriler nasıl çalışır

Her çalıştırmada bot, kullanabileceği her etkin becerinin adını ve tek satırlık açıklamasını görür. Bir görev bir açıklamayla eşleşince bot o becerinin tam talimatlarını yükler. Sohbet bunu **… becerisi yüklendi** olarak gösterir. Beceriyle gelen dosyalar botun bilgisayarında `~/skills/<name>/` konumuna kopyalanır; böylece betikleri orada çalışabilir.

Bir beceri ya tüm çalışma alanına aittir ve her bot kullanabilir ya da tek bir bota aittir.

Bir botun bir beceriyi kullandığından emin de olabilirsiniz: mesaj alanına `/` yazın ve beceriyi seçin. Bkz. [Bir botla sohbet etme](/guide/chat).

## Beceri biçimi

Casama açık Agent Skills düzenini kullanır; bu yüzden onu okuyan başka uygulamalar için yazılmış beceriler burada da çalışır. Bir beceri, bir `SKILL.md` dosyası ve isteğe bağlı olarak başka dosyalar içeren bir klasördür:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` ön bilgiyle (front matter) başlar, ardından Markdown olarak talimatlar gelir:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Alan veya kural | Gereksinim |
| --- | --- |
| `name` | Küçük harfler, rakamlar, `-` ve `_`; bir harf veya rakamla başlar, en fazla 63 karakter. |
| `description` | Tek satır. Botlar becerinin ne zaman uygulanacağına karar vermek için bunu okur; bu yüzden ne zaman kullanılacağını söyleyin. |
| Ek dosyalar | Her biri 1 MB ve toplamda 5 MB olmak üzere en fazla 60 dosya. |
| Betikler | Yalnızca botun bilgisayarında çalışır, asla sunucuda çalışmaz. |

## Beceri oluşturun

1. **Ayarlar** → **Beceriler**'e gidin ve **Yeni beceri**'yi seçin.
2. **Ad (küçük harf, tire)**, **Tek satırlık açıklama** ve **Talimatlar (Markdown)** alanlarını doldurun.
3. **Kaydet**'i seçin.

Burada yapılan beceriler tüm çalışma alanına aittir. Bir beceriyi silmeden her bot için kapatmak üzere yanındaki anahtarı kullanın. Bir beceriyi değiştirmek veya kaldırmak için onu seçin, ardından **Kaydet** veya **Beceriyi sil**'i seçin.

Bot izlerken görevi bir kez yaparak da ona bir beceri öğretebilirsiniz. Bkz. [Göstererek öğretme](/guide/teach).

## Katalogdan yükleyin

Casama yedi kategoride hazır becerilerden oluşan bir katalogla gelir: İş (toplantı notları, toplantı hazırlığı, haftalık rapor, e-posta taslakları, gelen kutusu ayıklama, karar notları, günlük özet, özellik tanımları, PDF, Word ve PowerPoint), Yazı (redaksiyon, ton değiştirme, sosyal medya gönderileri, makale taslakları), Araştırma (araştırma özetleri, karşılaştırmalar, doğruluk kontrolleri, belge özetleri, iddialar üzerinde ikinci bir inceleme, rekabet özetleri), Veri (temizleme betiğiyle CSV temizliği, elektronik tablo formülleri, grafikler, Excel, bir HTML panosu), Para (bütçe incelemeleri, fatura kontrolleri), Geliştirme (kod incelemesi, hata raporları, SQL, web uygulaması kontrolleri, sistematik hata ayıklama) ve Yaşam (yolculuklar, yemekler, hediyeler, antrenmanlar, bir konuyu öğretme).

Katalog [açık galeriden](https://gallery.casama.ai/#skill) gelir; bu yüzden yeni ve geliştirilmiş beceriler uygulama güncellemesi olmadan gelir ve herkes bir pull request ile beceri önerebilir. Galeriye ulaşılamadığında Casama ile gelen kopya gösterilir.

1. **Ayarlar** → **Beceriler**'e gidin ve **Beceri kataloğu**'nu seçin. Katalog kendi sayfası olarak açılır.
2. Arayın veya kategoriye göre filtreleyin. Tam talimatlarını okumak için bir beceri seçin.
3. **Yükle**'yi seçin, ardından **Tüm çalışma alanı**'nı veya tek bir botu seçin. Henüz bot yoksa doğrudan tüm çalışma alanı için yüklenir. Yüklü beceriler bir onay işareti gösterir.

Çalışma alanı sahipleri ve yöneticiler tüm çalışma alanı için yükleyebilir. Bir botu yönetenler o bot için yükleyebilir.

## GitHub'dan içe aktarın

1. **Ayarlar** → **Beceriler**'e gidin ve **GitHub'dan içe aktar**'ı seçin.
2. `SKILL.md` içeren bir klasörün bağlantısını yapıştırın, ardından **Önizle**'yi seçin.
3. `SKILL.md` dosyasını ve klasördeki her dosyayı gözden geçirin. İkili dosyalar bu şekilde işaretlenir.
4. **Şunun için yükle** altında **Tüm çalışma alanı**'nı veya tek bir botu seçin, ardından **Yükle**'yi seçin.

Casama tam olarak önizlediğiniz commit'i yükler; böylece incelemenizden sonra gönderilen bir değişiklik asla gizlice girmez. Beceri deposuyla etiketlenir.

Özel depolar, `api.github.com` için izin verilmiş `GITHUB_TOKEN` adlı bir çalışma alanı gizli bilgisi gerektirir. Bkz. [Uygulamalar ve bağlantılar](/guide/connections).

### Bir GitHub becerisini güncelleyin

1. **Ayarlar** → **Beceriler** bölümünde beceride **Güncellemeleri denetle**'yi seçin.
2. Daha yeni bir commit varsa `SKILL.md` dosyasındaki satır satır değişiklikleri ve **Eklenen**, **Değişen** ve **Kaldırılan** dosyaları gözden geçirin.
3. **Güncelle**'yi seçin. Aksi hâlde **Zaten güncel.** görürsünüz.

## Botların yazdığı beceriler

Bir bot kendisi için bir beceri kaydedebilir, örneğin siz ona bir görevi adım adım gösterdikten sonra, ve kaydettiği becerileri geliştirebilir. Bir botun kaydettiği beceriler o bota aittir ve **Bir bot tarafından kaydedildi** gösterir.

- Bir bot yalnızca kendi becerilerini değiştirebilir. Çalışma alanı becerilerini yöneticiler değiştirir.
- Bir beceriyi kaydetmek veya değiştirmek orta riskli bir eylemdir. Onayınızı gerektirdiğinde (bkz. [Otonomi ve onaylar](/guide/autonomy)) onay kartı yeni bir beceri için `SKILL.md` dosyasının tamamını, bir değişiklik için ise satır satır farkı gösterir.

## Botun kendi işinden beceri fikirleri

Botlar çalıştırmalarının nasıl gittiğinden de öğrenir ve onaylamanız için beceri önerir.

- **Yeni bir beceri.** Bir bot en az iki araç kullanarak ve hiçbir beceri kullanmadan bir görevi başardığında ve benzer görevleri daha önce en az iki kez başarıyla yaptıysa, bu çalıştırmalardan en fazla dördünden bir beceri yazar: bir ad, bir açıklama, adımlar ve kullandığı araçlar. Her fikri bir kez önerir.
- **Daha iyi bir beceri.** Bir beceri kullanan bir çalıştırma başarısız olduğunda, bir sonraki mesajınızda botu düzelttiğinizde ("hayır…", "aslında…", "bu yanlış") veya yanıtına 👎, 😢 ya da başka bir mutsuz emojiyle tepki verdiğinizde bot beceriyi yeniden yazar ve neyin değiştiğini söyler. Bir yanıta 👍 veya ❤️ vermek işe yaradığı anlamına gelir; bu yüzden ardından gelen bir "hayır" o yanıtın düzeltmesi olarak alınmaz.

Fikirleri incelemek için:

1. Bir bildirim alırsınız. **Sohbetler**'in en üstündeki **Sizden yanıt bekliyor**'a dokunun. Fikirler kart olarak görünür; örneğin "Anna bir beceri öneriyor: weekly-report" veya "Anna weekly-report becerisini geliştirmeyi öneriyor".
2. Adımları, **Kullandığı** araçları veya satır satır değişikliği okuyun.
3. **Beceriyi kaydet** veya **Değişikliği uygula**'yı ya da **Kapat**'ı seçin.

Fikirler botun sahibini bekler. Sormadan uygulamak için botun `skills.create` veya `skills.update` eylemine izin veren bir eylem kuralı ekleyin. Bkz. [Otonomi ve onaylar](/guide/autonomy).

Eklenti becerileri asla bu şekilde değiştirilmez.

## Bir becerinin nasıl gittiğini görün

**Ayarlar** → **Beceriler** bölümünde, bir becerinin kaç kez kullanıldığını, ne sıklıkla iyi gittiğini, başarısızlıkları, düzeltmeleri, son sorunu ve **Önceki sürümler**'i görmek için beceride **Nasıl gidiyor**'u seçin. Bir beceride bir kişinin veya botun yaptığı her değişiklik eski metni saklar.

## Dosya olarak beceriler

Her beceri (ve rutin) Markdown dosyaları olarak dışa aktarılabilir, her yerde düzenlenip geri içe aktarılabilir veya bir GitHub deposuyla eşitlenebilir. Bkz. [Çalışma alanı dosyaları](/develop/workspace-files).

## Sınırlar

- Beceri fikirleri sohbette bir kart olarak değil, **Sizden yanıt bekliyor** altında ve bir bildirim olarak görünür.
- Öğrenme yalnızca özellik sunucunuza geldikten sonraki çalıştırmaları sayar; daha eski geçmiş sayılmaz.
- Grup sohbetlerindeki çalıştırmalar beceri fikirlerine yol açmaz.
- Embedding olmadan (bir OpenAI API anahtarı veya sunucunun paylaşılan OpenRouter anahtarı) benzer çalıştırmalar yalnızca ortak kelimelerle eşleştirilir.
- Eklentilerden gelen beceriler eklentiyle birlikte yönetilir. Bkz. [Eklentiler](/develop/plugins).

## İlgili

- [Bir botla sohbet etme](/guide/chat)
- [Göstererek öğretme](/guide/teach)
- [Çalışma alanı dosyaları](/develop/workspace-files)
- [Eklentiler](/develop/plugins)
- [Otonomi ve onaylar](/guide/autonomy)
