# Çalışma alanları ve ekipler

Bir çalışma alanı botlarınızı, bilgisayarlarını, hafızasını, bağlantıları, gizli bilgileri, faturalandırmayı ve birlikte çalıştığınız kişileri barındırır. İş ve ev gibi şeyleri ayrı tutmak veya her ekip için bir tane kullanmak üzere ayrı çalışma alanları kullanın. Çalışma alanları arasında hiçbir şey paylaşılmaz.

## Çalışma alanı oluşturun ve değiştirin

İlk çalışma alanınız ilk oturum açışınızda sizin için adınızla oluşturulur (örneğin "Ana'nın alanı"). Daha sonra **Ayarlar → Hakkınızda** altında adınızı değiştirirseniz Casama'nın verdiği adı hâlâ taşıyan bir çalışma alanı buna uyacak şekilde yeniden adlandırılır. Kendi seçtiğiniz bir ad asla değiştirilmez.

Çalışma alanı değiştirici, büyük ekranlarda kenar çubuğunun üstünde, orta ekranlarda yan rayda ve telefonlarda başlıkta bulunur. Üzerindeki bir nokta, başka bir çalışma alanında bekleyen onaylar veya okunmamış bildirimler olduğunu gösterir.

Oluşturmak için:

1. Çalışma alanı değiştiriciyi açın.
2. **Yeni çalışma alanı**'na dokunun.
3. Bir **Çalışma alanı adı** girin, bir **Simge** ve bir **Renk** seçin ve onaylayın.

Çalışma alanının sahibi olursunuz. Değiştirmek için değiştiriciyi açın ve bir çalışma alanı seçin. Uygulama seçiminizi her cihazda hatırlar.

CLI'den:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Bir çalışma alanını yeniden adlandırmak veya görünümünü değiştirmek için bir sahip veya yönetici **Ayarlar → Çalışma alanı ayarları** bölümünü açar.

## Roller

Her üyenin bir rolü vardır: **Sahip**, **Yönetici** veya **Üye**. Her rol, altındaki rolün yapabildiği her şeyi yapabilir.

| Rol | Neler yapabilir |
| --- | --- |
| **Üye** | Bot oluşturmak ve kendi oluşturduklarını yönetmek; ekip botlarını kullanmak; kullanabildiği botlar için onayları yanıtlamak; kullanımı ve planı görmek; kendi sessiz saatlerini, iki adımlı oturum açmasını ve verilerini yönetmek |
| **Yönetici** | Kişileri (bağlantı, kod veya e-postayla) üye veya yönetici olarak davet etmek; katılma isteklerini onaylamak; çalışma alanını kendi e-posta alan adına açmak; çalışma alanını yeniden adlandırmak ve görünümünü değiştirmek; her ekip botunu yönetmek; çalışma alanı eylem kuralları eklemek; çalıştırma geçmişinin saklanma süresini belirlemek; iki adımlı oturum açmayı zorunlu tutmak; botların birbiriyle konuşması, telefon aramaları, gizli bilgilerin ve hafızanın nerede tutulacağı, yapay zeka uygulaması bağlantıları ve çalışma alanı dosyaları gibi çalışma alanı ayarlarını yönetmek; Casama Cloud'da plan ve kredi satın almak ve Casama Link anahtarları oluşturmak |
| **Sahip** | Yukarıdaki her şey, ayrıca şifrelemeyi açmak ve ödemeleri kurmak |

[Kendi sunucunuzda barındırılan](/self-hosting/) bir sunucuda kişisel lisansın tek bir üyesi vardır. İkinci bir kişiyi davet etmek ve bir çalışma alanını paylaşmak için [işletme lisansı](/self-hosting/licenses) gerekir.

Bir çalışma alanının her zaman en az bir sahibi vardır. Başka birini yalnızca bir sahip sahip yapabilir ve bunun için henüz bir ekran yoktur (bkz. [Sınırlar](#limits)). Gizli botları yalnızca onları oluşturan kişi ve onların paylaştığı kişiler görebilir. Bkz. [Paylaşım](/guide/sharing).

## Kişileri davet edin

Sahipler ve yöneticiler kişileri **Ayarlar → Kişiler** bölümünden davet eder. Çalışma alanı değiştiricide bir kısayol vardır: **Kişileri davet et**. Üyeler de çalışma alanında kimlerin olduğunu görmek için **Kişiler**'i açabilir.

### Davet bağlantısı

Her çalışma alanının tek bir kalıcı davet bağlantısı vardır. Onu açan herkes üye olarak katılabilir.

1. **Ayarlar → Kişiler** bölümünü açın.
2. **Davet bağlantısı** altında **Bağlantıyı kopyala** veya **Paylaş**'a dokunun. Aynı odadaki birini davet etmek veya bilgisayarınızdan telefonunuza geçmek için **QR kodu**'na dokunun ve taramasını sağlayın.

Bağlantı aynı kalır; böylece ihtiyaç duyduğunuzda yeniden kopyalayabilirsiniz. Çalışmasını durdurmak için **Bağlantıyı sıfırla**'ya dokunun. Eski bağlantı hemen durur ve yeni bir bağlantı alırsınız; zaten katılmış kişiler kalır.

Bağlantıyı yarı herkese açık bir yerde paylaşmayı güvenli hâle getirmek için **Kişiler katılmadan önce bana sor**'u açın. Bağlantıyı kullananlar bu durumda katılmak için istekte bulunur ve istekleri **Katılmayı bekleyenler** altında bekler; orada bir sahip veya yönetici **Onayla** veya **Reddet**'e dokunur. Yöneticiler her istek için bir bildirim alır.

### Davet kodu

Bir aramada sesli okumak veya başka bir cihaza yazmak için **Kod al**'a dokunun. `7F3Q-9XWD` gibi kısa bir kod alırsınız. 48 saat çalışır ve nasıl yazıldığı konusunda titiz değildir: küçük harf, boşluk veya sıfır yerine O harfi de çalışır. Kodlar birbirine benzeyen harfleri içermez.

### E-postayla

1. **E-postayla davet et** altında virgülle veya yeni satırla ayrılmış bir veya daha fazla adres yapıştırın.
2. Yönetici olmaları gerekiyorsa **Yönetici olarak davet et**'i açın.
3. **Davet gönder**'e (veya **3 davet gönder**'e) dokunun.

Sonrası sunucunun e-posta gönderip gönderemediğine bağlıdır:

- **E-posta kuruluysa** her kişi bağlantı içeren bir e-posta alır. Bağlantı 7 gün ve yalnızca gönderildiği adres için çalışır.
- **E-posta yoksa** uygulama her kişiyi bağlantısıyla listeler. Bağlantıyı kopyalayın ve kendiniz gönderin.

Kabul edilmemiş davetler **Henüz kabul edilmemiş davetler** altında listelenir. **Yeniden gönder** (7 gün daha geçerli yeni bir bağlantı) veya **Daveti iptal et** için yanındaki menüyü açın.

CLI'den:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### E-posta alan adıyla katılma

Doğrulanmış bir iş e-postasıyla oturum açtıysanız **E-posta alan adıyla katılma** altında **Doğrulanmış @example.com e-postası olan herkes katılabilir**'i açın. O alan adında doğrulanmış adresi olan kişiler bu durumda çalışma alanını davet olmadan görür: yeni kişilere ilk çalışma alanları oluşturulmadan önce sunulur, diğer herkes ise onu çalışma alanı değiştiricideki **Katılabileceğiniz çalışma alanları** altında bulur. Biri bu şekilde katıldığında yöneticiler bir bildirim alır.

Bir çalışma alanını yalnızca kendi alan adınıza açabilirsiniz; gmail.com veya outlook.com gibi paylaşılan alan adlarına asla açamazsınız.

### Özel bağlantılar

**Özel bağlantılar** altında kendi **Rol**'ü (**Üye** veya **Yönetici**), **Süre**'si (1, 7 veya 30 gün ya da **Asla**) ve **Kullanım**'ı (1, 5, 25 veya **Sınırsız**) olan bir bağlantı oluşturun. Hemen kopyalayın veya paylaşın: güvenlik nedeniyle özel bir bağlantı bir daha gösterilmez. Liste her bağlantıyı ve kodu rolü, kullanımları ve **İptal edildi** olup olmadığıyla gösterir; birini durdurmak için **İptal et**'e dokunun.

### Katılma

Bağlantıyı açın. Casama önce çalışma alanını gösterir: adı, sizi kimin davet ettiği, kaç üyesi olduğu ve alacağınız rol. **Katıl**'a (veya bir yönetici yeni kişileri onaylıyorsa **Katılma isteği gönder**'e) dokunun. Katıldıktan sonra çalışma alanının botlarını içeren bir karşılama sayfasına gelirsiniz.

- **Henüz oturum açmadıysanız:** **Katılmak için oturum aç**'a dokunun. Casama daveti hatırlar ve uygulama yeniden başlamış olsa bile oturum açtıktan sonra yeniden gösterir.
- **Bir mesajda kod veya bağlantı aldıysanız:** çalışma alanı değiştiriciyi açın, **Bağlantı veya kodla katıl**'a dokunun ve yapıştırın ya da yazın. Telefonlarda QR kodunu da tarayabilirsiniz. Android'de ve masaüstünde kopyaladığınız bir bağlantı kendiliğinden doldurulur.
- **Bağlantı başka bir sunucu içinse:** uygulama ona geçmeyi önerir.

Daveti oluşturan kişi siz katıldığınızda bir bildirim alır.

**Bağlantıları uygulamada açma.** Uygulama yüklüyse, sunucu uygulamanın bağlantı dosyalarını yayımladıktan sonra bir davet bağlantısı uygulamayı doğrudan açar (bkz. [Yapılandırma](/self-hosting/configuration)). Aksi hâlde bağlantı tarayıcıda **Casama'da aç** içeren bir sayfa açar. Web uygulaması olmayan kendi sunucunuzda bu sayfa API'den gelir.

## Yöneticiler için iki adımlı oturum açmayı zorunlu tutun

Sahipler ve yöneticiler, çalışma alanında yönetici yetkisine sahip herkes için iki adımlı oturum açmayı zorunlu tutabilir.

1. Önce kendiniz için iki adımlı oturum açmayı kurun. Bkz. [Gizlilik ve güvenlik](/guide/privacy#two-step-sign-in).
2. **Ayarlar → İki adımlı oturum açma** bölümünü açın.
3. **Çalışma alanı** altında **Sahipler ve yöneticiler için iki adımlı oturum açmayı zorunlu tut**'u açın.

Bunu yalnızca kodunuzla oturum açtığınız bir oturumdan açabilirsiniz; böylece kendinizi dışarıda bırakamazsınız. Açıldıktan sonra:

- Kodla oturum açmamış sahipler ve yöneticiler yalnızca üye erişimini korur. Ayarlar onlara iki adımlı oturum açmayı kurmalarını veya koduyla yeniden oturum açmalarını söyler.
- Üyeler etkilenmez.

## Uygulama kilidini zorunlu tutun

Sahipler ve yöneticiler, Casama'yı çalışma alanıyla açan her cihazda [uygulama kilidini](/guide/privacy#app-lock) zorunlu tutabilir.

1. Önce kendi cihazınızda uygulama kilidini açın.
2. **Ayarlar → Uygulama kilidi** bölümünü açın.
3. **Çalışma alanı** altında **Uygulama kilidini zorunlu tut**'u açın.

Açıldıktan sonra cihazında kilit açık olmayan bir üye, her şeyden önce **Uygulama kilidini aç**'ı görür ve çalışma alanında olduğu sürece kilidi kapatamaz. Web'deki üyeler bir geçiş anahtarına ihtiyaç duyar; bu yüzden zorunluluk açıkken geçiş anahtarı olmayan bir sunucu tarayıcıdan kullanılamaz.

Zorunluluk uygulama tarafından kontrol edilir. Bir üyenin kendi cihazlarını kilitli tutar; API'yi veya eski bir uygulamayı kullanan birini durduramaz.

## Kurumsal çoklu oturum açma (SAML)

SAML çoklu oturum açma bir işletme özelliğidir. Bunu içeren bir lisans (yıllık işletme lisansı; kendi sunucunuzda anahtar `CASAMA_LICENSE_KEY` içine veya uygulamaya girilir) ve kendi sunucunuzda barındırırken kimlik doğrulama hizmetinde SAML etkinleştirilmiş `SUPABASE_SERVICE_ROLE_KEY` gerekir. Geçerli bir anahtar olmadan kurumsal uç noktalar `402 license_required` yanıtını verir; Casama'nın geri kalanı her zamanki gibi çalışır.

Sahipler ve yöneticiler bunu API üzerinden kurar:

1. Her e-posta alan adı için bir doğrulama kaydı alın: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Dönen TXT kaydını (`casama-verification=...`) o alan adının DNS'ine ekleyin.
3. Kimlik sağlayıcınızı meta veri URL'si (veya XML'i) ve alan adlarınızla kaydedin:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Kişiler oturum açma ekranında **SSO ile devam et**'e dokunup iş e-postalarını girerek oturum açar. Casama onları kimlik sağlayıcınıza yönlendirir.

`GET /v1/orgs/{id}/sso` kurulumu gösterir, `DELETE` ise kaldırır. Bir alan adı yalnızca bir çalışma alanının SSO'suna ait olabilir.

Aynı lisansla sahipler ve yöneticiler çalışma alanının denetim kaydını CSV veya JSON olarak da indirebilir (isteğe bağlı `from`, `to` ve `format=json` ile `GET /v1/orgs/{id}/audit-log/export`; varsayılan olarak son 90 gün).

## Yönetim konsolu

Kendi sunucunuzda sunucu sahibinin tüm sunucu için bir yönetim konsolu vardır. Sunucu sahibi, `INSTANCE_ADMIN_EMAILS` içinde listelenen herkes ya da bu ayarlanmamışsa kaydolan ilk kişidir.

**Ayarlar → Yönetim konsolu** bölümünü açın. Konsol kısa bir boşta kalma süresinden sonra (geri sayım çipinde gösterilir) kendini kilitler ve her seferinde tek bir yöntemle açılır: cihazınızın ekran kilidi (Face ID, parmak izi veya imzalı Mac sürümlerinde Touch ID / Mac parolası dahil), geçiş anahtarı, PIN, parola veya e-posta kodu.

Bölümler **Para**, **Kişiler** ve **Sistem** altında gruplanır (geniş ekranlarda dikkat rozetli bir yan liste, telefonlarda bir genel bakış ana sayfası; doğrudan bir bölüme atlamak için **Cmd+K** / **Ctrl+K**'ye basın):

| Grup | Bölümler ve neler yapabilirsiniz |
| --- | --- |
| **Genel bakış** | Botlar, **Çalışan bilgisayarlar** ve **Çevrimiçi kişisel bilgisayarlar** gibi toplamlar; ilgilenilmesi gereken öğeler; etkin olmayan hesap denetimleri; sunucu kapasitesi; Casama sürümü ve güncelleme bildirimleri |
| **Büyüme** | 7, 30 veya 90 gün boyunca günlük kayıtlar ve etkin kişiler, türe göre bot çalıştırmaları ve başarısızlıklar, yeni kişilerin ilk adımları (bot oluşturdu, mesaj gönderdi, işe yarar bir sonuç aldı, geri döndü), haftalık geri dönen gruplar, ücretli aboneler ve liste fiyatından aylık gelir, çalıştırmaların neden başarısız olduğu ve yanıt hızı. **Kullanıcılar**'da **Ekip olarak say** işaretli hesaplar (ve sunucunun sahipleri) dahil edilmez |
| **Para** | **Fiyatlandırma** (plan adları, fiyatlar, sınırlar, mağaza ürünleri, kredi paketleri ve ödeme ekranı varsayılanları), **Maliyetler** (CSV dışa aktarımıyla hizmete, anahtara, uygulamaya, modele ve çalışma alanına göre harcama), **Sağlayıcılar** (sağlayıcı bakiyeleri, kotalar ve yenileme tarihleri), **Sıfırlamalar** ([kayıtlı sıfırlamalar](/guide/saved-resets)), **Ücretsiz planlar** (ücretsiz verilen planlar ve hediye kodları) ve **Alan adları** (alan adı siparişleri ve yenilemeleri) |
| **Kişiler** | **Kullanıcılar** (hesaplar, çalışma alanları, son oturum açma, etkin olmama durumu, **Koru** ve **Ekip olarak say**), **Çalışma alanları** (üyeler, botlar, **Kotaları düzenle**, **Askıya al** / **Askıyı kaldır**), **Bekleme listesi** (sıra ve davetler), **Destek** (açık talepler), **Bildirimler** (içerik bildirimleri) ve **Kötüye kullanım** (şüpheli etkinlik) |
| **Sistem** | **Hizmetler** (isteğe bağlı hizmetlerin durumu, en düşük sürümler, bakım, duyurular, özellik bayrakları ve bağlantılar için **Uygulama ayarları**, karşılama ve özet metinleri için **E-posta metinleri** ve arama sınırları) |

Güncelleme bildirimleri yalnızca sunucu `UPDATE_CHECK_URL` ayarladığında görünür; aksi hâlde sunucu asla güncelleme kontrol etmez.

### Yönetici botu

Sunucu sahibi, kendi botlarından birinin sunucuyu bir sohbetten yönetmeye yardım etmesine izin verebilir: hesaplara ve bekleme listesine bakmak, kişileri içeri almak, hesapları yasaklamak ve yasağı kaldırmak, çalışma alanlarını askıya almak veya askıyı kaldırmak, [kayıtlı sıfırlamaları](./saved-resets.md) yönetmek ve ücretsiz planlar vermek. Bot yalnızca önerir; botun otonomisi, Tam erişim veya eylem kuralları ne derse desin **her değişiklik uygulamada sahibin onayını bekler**.

Yalnızca şunların hepsi doğru olduğunda çalışır:

- `INSTANCE_ADMIN_EMAILS` ayarlıdır ("kaydolan ilk kişi" yedeği sayılmaz) ve sahibin e-postası onaylanmıştır;
- sahip bunu o bot için açmıştır (`{"enabled": true, "bot_id": "..."}` ile `PUT /v1/admin/admin-bot` veya `scripts/admin-bot.sh on BOT_ID`);
- botun çalışma alanındaki herkes bir sunucu sahibidir;
- sohbet, sahibin Casama uygulamasında botla yaptığı kendi bire bir sohbetidir: rutin, bilgilendirme, grup sohbeti, arama veya Telegram ya da Slack gibi bir sohbet uygulaması değil.

Yönetici onayları bir saatten, araç takımından, bildirimden, sohbet uygulamasından veya MCP istemcisinden yanıtlanamaz ve "her zaman izin ver" yapılamaz. Her eylem çalışırken onayını yeniden kontrol eder; eylem başına en fazla 25 kişi ve saatte 60 eylem. Her eylem denetim kaydında `admin_bot.<action>` olarak yer alır.

Bir yasak oturum açmayı durdurur, kişinin oturumlarını sonlandırır ve yalnızca onun sahip olduğu çalışma alanlarını askıya alır. Paylaştığı çalışma alanları diğer herkes için çalışmaya devam eder. Yasağı kaldırmak yasağı ve bu askıya almaları kaldırır.

Kayıtlı sıfırlamalar için bot sormadan şunları gösterebilir: açık olup olmadıkları ve her kampanya sayılarıyla, tek bir çalışma alanının sıfırlamaları ve geçmişi, günlük ve bir dağıtımın kime ulaşacağı ve neye mal olabileceğinin önizlemesi. Her değişiklik önce bir onay kartı gösterir: kayıtlı sıfırlamaları ve sınırlarını açmak veya kapatmak, bir kampanya oluşturmak (her zaman toplam bütçeyle), bir kampanyayı düzenlemek, zamanlamak, duraklatmak, devam ettirmek, iptal etmek veya silmek, bir çalışma alanına sıfırlama vermek ve bir sıfırlamayı geri almak ya da kullanımını geri çevirmek. Bunlar Yönetim → Sıfırlamalar ile aynı kurallara uyar ve kayıtlı sıfırlama günlüğü onaylayan sahibi belirtir.

Ücretsiz planlar için (Casama Cloud) bot sormadan anahtarı, süren ücretsiz planları ve hediye kodlarını listeleyebilir. Plan vermek, süresini uzatmak, sonlandırmak, hediye kodu oluşturmak ve bir kodu devre dışı bırakmak veya yeniden etkinleştirmek, her biri önce bir onay kartı gösterir. Yeni bir hediye kodu, sahibin kendi sohbetindeki sonuçta bir kez görünür.

## Kimlerin kaydolabileceğini sınırlayın

Kendi sunucunuzda kayıtları kapatabilir veya yalnızca belirli kişilere izin verebilirsiniz:

- `DISABLE_SIGNUP=true`, ilk hesaplar oluşturulduktan sonra sunucuyu yalnızca davetle kullanılır hâle getirir.
- `SIGNUP_ALLOWED_EMAILS` yalnızca listelenen e-postalara veya alan adlarına izin verir (örneğin `ana@example.com,@example.com`). Google dahil her oturum açma yöntemine uygulanır. Kayıt kancasının kurulmasını gerektirir; o olmadan kayıtlar herkese açılmak yerine reddedilir.

Bkz. [Yapılandırma](/self-hosting/configuration).

## Sınırlar

- **Kişiler** üyeleri listeler, ancak birinin rolünü değiştirmek, bir üyeyi çıkarmak veya bir çalışma alanından ayrılmak henüz uygulamada veya CLI'de mümkün değildir.
- E-posta alan adıyla katılma, doğrulanmış bir e-posta adresi gerektirir ve yalnızca üye kabul eder.
- Hatalı davetler kişi başına (oturum kapalıyken adres başına) 10 dakikada 10 denemeyle sınırlıdır.
- Casama Cloud'da planın koltukları bir çalışma alanında kaç kişi olabileceğini sınırlar. Ücretsiz ve Plus'ta tek koltuk, yani sahip bulunur; Pro ve Max daha fazlasını satın alabilir. Bkz. [Kullanım, bütçeler ve planlar](/guide/usage#plans).
- Casama Cloud'da bir kişi en fazla beş çalışma alanına sahip olabilir.
- SSO ile oturum açmak kimseyi bir çalışma alanına eklemez. Kişileri her zamanki gibi davet edin.
- SSO kurulumu ve denetim kaydı dışa aktarımının uygulamada ekranı yoktur; API'yi kullanın.

## İlgili

- [Gizlilik ve güvenlik](/guide/privacy)
- [Paylaşım](/guide/sharing)
- [Kullanım, bütçeler ve planlar](/guide/usage)
- [Kendi sunucunuzda yapılandırma](/self-hosting/configuration)
- [API](/develop/api)
