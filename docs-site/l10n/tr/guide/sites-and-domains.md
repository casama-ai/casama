# Siteler ve alan adları

Bir botun sizin için yaptığı bir site, birine söyleyebileceğiniz bir adreste web'e çıkabilir: tek dokunuşla Casama'nın site alan adında bir ad ya da kendi alan adınız. Ziyaretçiler onu her web sitesi gibi HTTPS üzerinden, oturum açmadan açar.

Site, [sayfalarınızdan](/guide/pages) biridir: [Kitaplığınızdaki](/guide/library) aynı sayfa, aynı sürümler ve değişikliklerle. Onu web'e koymak sayfayı herkese açık yapar.

## Bir siteyi web'e koyun

<ReelEmbed id="e1" />

1. Bir bottan site isteyin; örneğin "Fırınım için iletişim formu olan üç sayfalık bir site yap."
2. Siteyi **Kitaplık**'ta açın ve **Web'de yayımla**'ya dokunun.
3. Adres adını seçin. Siz yazarken tam adres görünür ve Casama boş olup olmadığını kontrol eder.
4. **Yayımla**'ya dokunun.

Adres `https://<name>.<sites domain>` şeklindedir; örneğin `https://crumb-bakery.<sites domain>`. Hemen çalışır. Web'e çıktıktan sonra sitenin ekranı adresi **Kopyala** ve **Aç** ile gösterir; ayrıca:

- **Arama motorlarının bulmasına izin ver**: başta kapalıdır. Kapalıyken arama motorlarından siteyi listelememeleri istenir. Ücretsiz planda kapalı kalır.
- **Kendi alan adınızı kullanın**: sunucu bunu sunuyorsa siteyi çalışma alanınızın sahip olduğu bir alan adına koyar.
- **Yayından kaldır**: siteyi web'den kaldırır. Sayfa gizli olur ve adres sizde kalır; böylece yeniden yayımlamak onu aynı adreste geri getirir.

Bir bot da kendi sayfalarından birini `sites.publish` ile web'e koyabilir. Sayfa herkese açık olacağı için her zaman önce size sorar.

### Adres adları

- 3 ile 40 karakter: a'dan z'ye harfler, rakamlar ve kısa çizgiler; kısa çizgiyle başlayamaz veya bitemez.
- Bazı adlar Casama için ayrılmıştır (`www`, `mail`, `api`, `admin`, `login`, `support` gibi) ve başka bir şirketin oturum açma sayfasına benzeyen adlar (bir banka, bir ödeme şirketi, büyük bir e-posta veya sosyal medya sitesi) kullanılamaz.
- Bir sitenin adresini günde bir kez değiştirebilirsiniz. Eski ad 90 gün saklanır; böylece eski bağlantılar asla başkasının sitesini göstermez. Çalışma alanınız onu daha erken geri alabilir.

### Bir site neler sunar

- Sayfa, `/` adresindeki ana sayfadır. Sitenin diğer dosyaları kendi yollarındadır: `/about.html`, `/img/logo.png`. `/about` bağlantısı `about.html` (veya `about/index.html`) dosyasını açar.
- Sitenin dosyalarındaki bir `404.html`, var olmayan adresler için gösterilir.
- Sitenin kendi dosyaları yoksa `robots.txt` ve `sitemap.xml` sizin için oluşturulur. Arama motorlarına izin verilmezken `robots.txt` onlardan uzak durmalarını ister.
- Formlar, giriş alan bir sitenin her sayfasında çalışır. Yanıtlar asla başka bir sunucuya değil, Casama'ya gider. Bkz. [Giriş alan sayfalar](/guide/pages#pages-that-take-input).
- Bir site yalnızca kendi dosyalarını yükler. Başka sitelerden betikler, stiller, yazı tipleri ve resimler yüklenmez; başka sitelere verilen normal bağlantılar çalışır.
- Sayfalar bir değişiklikten sonraki bir dakika içinde ziyaretçiler için güncellenir.

### Bir bottan iyi bir site isteyin

Botlara web için nasıl site yapılacağı söylenir: tek bir `index.html`, göreli bağlantılar, her sayfada bir başlık ve açıklama, bir `favicon.ico` ve isterseniz kendi `404.html` dosyaları. Google Search Console'a sahipliği kanıtlamak için bottan Google'ın size verdiği meta etiketini veya dosyayı eklemesini isteyin.

### Rozet ve bildirimler

Bir Casama adresindeki her site, bir köşede küçük bir **Casama ile yapıldı · Bildir** bağlantısı gösterir. Ziyaretçiler kimlik avı, kötü amaçlı yazılım veya yasa dışı herhangi bir şeyi Casama'ya bildirmek için **Bildir**'i kullanır. Üç farklı kişi bir siteyi bildirdiğinde site, biri kontrol edene kadar tüm adreslerde aynı anda çevrimdışı olur. Site alan adının kendi sayfası da adrese göre bildirim alır.

## Kendi alan adınızı kullanın

Bir site, `www.crumbbakery.com` gibi çalışma alanınızın sahip olduğu bir alan adında da açılabilir. Çalışma alanı yöneticileri alan adlarını **Ayarlar** → **Alan adları** bölümünden veya bir sitenin ekranından **Kendi alan adınızı kullanın** ile bağlar.

1. **Sahip olduğunuz bir alan adını bağlayın**'a dokunun ve alan adını yazın: `crumbbakery.com`, `www.crumbbakery.com` veya `shop.crumbbakery.com` gibi bir alt alan adı. Göstermesi gereken siteyi seçin.
2. Casama eklenecek DNS kayıtlarını her birinde **Kopyala** ile gösterir. Bunları alan adınızın DNS'inin yönetildiği yere (genellikle onu satın aldığınız şirket) ekleyin. Casama o şirketi tanıyorsa adımlar ona göre yazılır.
3. Casama kendisi kontrol eder: ilk saat boyunca dakikada bir, sonra saatte bir. **Yeniden kontrol et** hemen bakar. Her kaydın yanında Casama'nın onu bulup bulamadığını görürsünüz.
4. Kayıtlar bulununca alan adı sertifikasını alır (genellikle birkaç dakika), ardından **Yayında** gösterir. O andan itibaren sitenin Casama adresini ziyaret edenler alan adınıza yönlendirilir.

### `www` ve yalın alan adı

`crumbbakery.com` veya `www.crumbbakery.com` yazmak ikisini de bağlar. `www` her zaman çalışır: tek bir CNAME kaydıdır. `crumbbakery.com`'un kendisinin siteyi açıp açamayacağı DNS şirketinize bağlıdır:

| DNS'iniz | `crumbbakery.com` için ekleyecekleriniz |
|---|---|
| Cloudflare | Kökte **DNS only** olarak ayarlanmış bir CNAME (Cloudflare onu düzleştirir) ve TXT kaydı |
| Diğerleri | Alan adı kayıt şirketinizde `crumbbakery.com`'dan `https://www.crumbbakery.com`'a **yönlendirmeyi** açın |

Alan adının ekranı hangisinin geçerli olduğunu söyler. Bir ana makine **birincil**'dir; sitenin diğer her ana makinesi ziyaretçileri oraya gönderir. **Birincil yap** bunu değiştirir.

### Bağlı tutma

- Alan adı sitenizi gösterdiği sürece kayıtlar yerinde kalır. Casama günde bir kez hâlâ orada olduklarını kontrol eder. Art arda 7 gün eksik kalırlarsa alan adının **bağlantısı kesilir** ve bir e-posta alırsınız. Kayıtları geri koyun ve **Yeniden kontrol et**'e dokunun.
- Hiç bulunamayan kayıtlardan 7 gün sonra, hiç gelmeyen bir sertifikadan ise 72 saat sonra vazgeçilir; alan adı **İlgilenmeniz gerekiyor** ve nedenini gösterir. **Yeniden kontrol et** baştan başlatır.
- Bir alan adı aynı anda tek bir çalışma alanına aittir. Başka bir çalışma alanı onu bağlamaya başlayıp kayıtları hiç eklemediyse bir saat sonra devralabilirsiniz. Başka bir çalışma alanı onu kanıtladıysa Casama, sizin olduğunu kanıtlamak için eklenecek bir TXT kaydı gösterir ve ardından alan adını taşır.
- **Bağlantıyı kes**, bağlı bir alan adını Casama'dan kaldırır. Kayıtlarını DNS şirketinizden de kaldırın.

Bir bot, kendi sitelerinden birini çalışma alanının zaten sahip olduğu bir alan adına `domains.connect` ile yönlendirebilir. Her zaman önce sorar. Botlar alan adı bağlayamaz, satın alamaz veya taşıyamaz.

## Alan adı satın alın

Casama Cloud'da ücretli bir plandaki çalışma alanı yöneticileri DNS'e dokunmadan bir site için alan adı satın alabilir.

1. **Ayarlar** → **Alan adları** bölümünde **Alan adı bul**'a dokunun ve bir ad veya birkaç kelime yazın. Casama sattığı her uzantıda (.com .net .org .co .io .app .dev .xyz .me .info) adları ilk yılın fiyatı ve yenileme fiyatıyla gösterir. Alınmış ve premium adlar gri görünür.
2. **Satın al**'a dokunun. İlk seferde kayıt sahibinin bilgilerini doldurun: alan adının adına kaydedildiği kişi veya işletme. E-posta, hesabınızın e-postası olarak başlar. [Alan adı koşullarını](/guide/domain-terms) kabul ettiğinizi işaretleyin.
3. Ödemeyi tarayıcıda yapın. **Otomatik yenile** açıkken ödeme, yenilemeler için ödeme yönteminizi de saklar; sonraki satın almalar tarayıcı adımı olmadan bu yöntemden ücretlendirilir.
4. Casama alan adını kaydeder, DNS'ini ayarlar ve onu seçtiğiniz siteye yönlendirir. Sizin bir şey eklemenize gerek kalmadan birkaç dakika içinde yayına girer.

Bilmeniz gerekenler:

- **Fiyatlar vergi hariçtir**; ödeme sağlayıcısı geçerli olduğu yerlerde vergi ekler. Yenileme fiyatı, kayıt şirketinin o günkü maliyetinden hesaplanır ve alan adının ekranında ve bir ay önce gelen bildirimde gösterilir.
- **Bir alan adı kaydedildikten sonra satış kesinleşir.** Ödemesi yapılmış bir alan adı kaydedilemezse (başkası önce aldıysa, fiyatı arttıysa veya kayıt şirketi reddettiyse) Casama size kendiliğinden tam iade yapar ve bunu size bildirir.
- **Kayıt sahibinin e-postasını onaylayın.** Kayıt şirketi 15 gün içinde kayıt sahibinin adresine bir e-posta gönderir; açın ve onaylayın. Alan adı kuralları bunu zorunlu kılar ve onay yapılana kadar alan adı çalışmaz. Onaylanana kadar alan adının ekranı bu adımı gösterir.
- Bir alan adı her seferinde bir yıllığına kaydedilir ve her yıl yenilenir. Kayıt bilgileri gizlidir: kayıt şirketi bunları herkese açık sorgulamalardan ücretsiz olarak gizler.
- Bir çalışma alanı ilk 30 gününde 3, sonrasında ayda 10 alan adı satın alabilir. Yepyeni bir çalışma alanının ilk satın alımı kaydedilmeden önce Casama tarafından kontrol edilir; bu birkaç saat sürebilir.
- Satın alma ve yenileme web'de, masaüstü uygulamasında ve ABD App Store'undaki iPhone, iPad ve Mac uygulamalarında görünür. Android uygulamasında ve diğer ülkelerdeki App Store uygulamalarında alan adlarınızı görebilir, bağlayabilir, yönetebilir ve otomatik yenilemeyi kapatabilirsiniz; satın almak veya yenilemek için web'deki Casama'yı ya da masaüstü uygulamasını kullanın.

Botlar `domains.search` ile adları ve fiyatları sorgulayabilir; yanıtları **Alan adı bul**'a bağlantı verir. Yalnızca bir kişi alan adı satın alabilir.

## Satın alınan alan adını koruyun

Satın alınan bir alan adıyla ilgili her şey **Ayarlar** → **Alan adları** içindeki ekranındadır.

### Yenileme

- **Otomatik yenile** (varsayılan olarak açık), alan adının süresi dolmadan yaklaşık iki hafta önce, o günün yenileme fiyatından satın alma sırasında kaydedilen ödeme yöntemini ücretlendirir. Ücretlendirme başarısız olursa Casama size haber verir ve 10, 7 ve 3 gün önce yeniden dener.
- Bir ay önce (fiyatla ve ücretlendirilip ücretlendirilmeyeceğiyle), bir hafta önce ve bir gün önce bir bildirim ve bir e-posta alırsınız. Bunlar sahip olduğunuz bir şeyle ilgili zorunlu bildirimlerdir; bu yüzden diğer e-postalar kapalıyken de gelir.
- **Şimdi yenile** istediğiniz zaman tarayıcıda bir yıllığına yeniler. Erken yenilemek asla gün kaybettirmez: yıl, geçerli son kullanma tarihine eklenir.
- **Otomatik yenile** kapalıyken de her bildirimi alırsınız ve hiçbir ücret alınmaz.

### Süresi dolarsa

- Son kullanma tarihinde alan adı ve üzerindeki site çalışmayı bırakır.
- Sonraki 25 gün boyunca **Şimdi yenile** ile normal fiyattan yenilenebilir. 3 ve 20 gün sonra bir hatırlatma alırsınız.
- Bundan sonra kayıt şirketi alan adını geri alır. Bir süre daha, destek ekibine yazarak ve bir geri yükleme ücreti karşılığında geri yüklenebilir; bu garanti değildir.

### DNS kayıtları

**DNS kayıtları**, kayıt şirketinden canlı okunan alan adı kayıtlarını gösterir. A, AAAA, CNAME, MX, TXT ve SRV kayıtlarını ekleyin, değiştirin veya silin: başka bir sağlayıcıdaki e-posta için (MX, SPF, DKIM, DMARC), başka bir yere yönlendirilen bir alt alan adı için veya bir site doğrulama kaydı için. Casama sitenizin kullandığı kayıtlar işaretlenir ve kilitlenir; bunları kaldıran, sitenin bağlantısını kesmektir.

Bir alt alan adında (`shop.bakery.com`) başka bir site göstermek kayıt gerektirmez: bağlayın, Casama kaydını kendisi ekler.

### İletişim bilgileri ve kayıt sahibinin e-postası

**İletişim bilgileri**, çalışma alanının satın aldığı her alan adı için kayıt sahibinin bilgilerini değiştirir. Değiştirilen bir e-postanın yeniden onaylanması gerekir: kayıt şirketi yeni adrese bir e-posta gönderir. Kayıt sahibinin e-postası onaylanana kadar alan adının ekranı bu adımı **Yeniden gönder** ile gösterir ve Casama size satın almadan 3, 7 ve 12 gün sonra hatırlatır.

### Bir alan adını başka bir kayıt şirketine taşıma

1. Alan adının ekranında **Başka bir kayıt şirketine taşı**'ya dokunun. Yeni bir alan adı satın alındıktan sonraki 60 gün boyunca taşınamaz (bir alan adı kuralı); ekran tarihi gösterir.
2. Çalışma alanı sahibi onaylamak için alan adını yazar. Yeniden oturum açmanız istenebilir.
3. Casama alan adının kilidini açar ve aktarım kodunu bir kez gösterir. Bunu yeni kayıt şirketine verin. Sahip bir kodun verildiğine dair bir e-posta, yöneticiler ise bir bildirim alır.
4. Fikrinizi değiştirirseniz **Yeniden kilitle** kilidi geri koyar; 14 gün içinde aktarım başlamazsa Casama alan adını yeniden kilitler.

Taşıma bittiğinde alan adı bağlı olarak görünür: yeni kayıt şirketindeki DNS hâlâ buraya yönlendirdiği sürece site yayında kalır.

### Satın alınmış alan adları olan bir çalışma alanını silme

Alan adları süreleri dolana kadar kayıt sahibine kayıtlı kalır, ancak yenilenmez ve siteleri çevrimdışı olur. Kayıt sahibi bunu bildiren tek bir e-posta alır ve alan adlarını taşımak için destek ekibinden aktarım kodunu isteyebilir.

## Sınırlar

| | Ücretsiz | Plus | Pro | Max |
|---|---|---|---|---|
| Yayındaki siteler | 1 | 3 | 10 | 50 |
| Alan adları (bağlı veya satın alınmış) | 0 | 1 | 5 | 20 |
| Arama motorları siteyi listeleyebilir | Hayır | Evet | Evet | Evet |

Sınırdayken başka bir site yayımlamadan önce bir sitenin yayınını kaldırın veya planınızı yükseltin. Kendi sunucunuzda sınır yoktur.

Planınız değişir ve çalışma alanınızda planın içerdiğinden fazla alan adı olursa 14 gün boyunca hiçbir şey değişmez; bunu ilk gün ve onuncu gün öğrenirsiniz. Ardından sınırı aşan en yeni alan adları **duraklatılır**: ziyaretçiler sitenin çalışmaya devam eden kendi Casama adresine gönderilir. Hiçbir şey silinmez ve planı yükseltmek onları bir saat içinde geri getirir.

Bir site; sayfası gizli yapıldığında, Kitaplık'tan silindiğinde, bildirimler sonrasında kaldırıldığında veya çalışma alanı askıya alındığında hemen yayını durdurur. Bir silmeyi geri almak onu geri getirir.

## Kimler yayımlayabilir

Sayfayı değiştirebilen herkes: sayfanın kimin için yapıldıysa o kişi ve botu yönetenler. Casama Cloud'da e-posta adresinizi onaylamış olmanız gerekir.

## Kendi sunucunuzda barındırılan sunucular

Sunucunun bir site alan adı olana kadar site adresleri kapalıdır; bağlı alan adları ise sunucunun onlar için sertifika oluşturmasını gerektirir. Bkz. [Yapılandırma](/self-hosting/configuration#sites-and-domains). Kendi sunucunuzda TXT kaydı her zaman gereklidir.
