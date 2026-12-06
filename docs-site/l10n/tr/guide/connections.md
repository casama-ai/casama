# Uygulamalar ve bağlantılar

Bağlantılar botlarınıza kendi bilgisayarlarının ötesinde araçlar sağlar: ekibinizin uygulamaları, herhangi bir MCP sunucusu veya OpenAPI kaynağı, bir parola yöneticisinden giriş bilgileri ve sizin için kullandıkları anahtarlar. Her bağlantı şifrelenerek saklanır ve her bot yalnızca ona verdiğiniz bağlantıları alır.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Bir uygulama bağlayın

Casama, kendi barındırılan MCP sunucularını çalıştıran uygulamalardan oluşan bir katalogla gelir; böylece onları aracı olmadan doğrudan bağlarsınız. Sahipler ve yöneticiler çalışma alanı için uygulama bağlar.

1. **Ayarlar** → **Entegrasyonlar**'ı açın. Ekranın adı **Uygulamalar**'dır. Telefonda sekmelerin yanındaki yuvarlak düğme de onu açar.
2. **Göz at** sekmesini seçin, ardından arayın veya kategoriye göre filtreleyin.
3. Bir uygulamaya dokunun. Bağlantı sayfası botların onunla neler yapabileceğini gösterir.
4. Uygulamaya bağlı olarak şu yollardan biriyle bağlayın:
   - Uygulamayla **Devam et**: tek tıklamayla oturum açma. Satıcının oturum açma sayfası açılır: iPhone ve Android'de, işiniz bitince kendiliğinden kapanan sistemin oturum açma sayfasında; bilgisayarlarda ve web'de tarayıcınızda. Orada erişimi onaylayın, sayfa kendiliğinden güncellenir.
   - **API anahtarı**: sayfadaki, satıcının anahtar sayfasına bağlantı veren adımları izleyin. Casama anahtarı kaydettiğinizde test eder.
   - Oturum açma yok: bazı uygulamalar eklediğiniz anda çalışır.
5. **Hangi botlar kullanabilir?** altında botları seçin, ardından **Bitti**'ye dokunun.

Bağlantı artık **Bağlı** sekmesinde görünür. Bir bağlantıyı daha sonra botun ayarlarından da bir bota verebilirsiniz: **Bot profili** → **Bu bot için entegrasyonlar**. Araçları bot bir sonraki çalıştığında görünür.

### Bir sohbetten bağlayın

Ayarlar'a gitmeniz gerekmez. Herhangi bir sohbette bir bota sorun ("Google'ımı bağla", "gelen kutumu okuyabilir misin?"); uygulama henüz bağlı değilse bot, ihtiyaç duyduğu her uygulama için (en fazla dört) bir **Bağla** düğmesi ve tam kataloğu açan **Diğer uygulamalar** içeren bir kart gösterir. Yukarıdaki gibi oturum açmak için bir düğmeye dokunun. Botlar asla sizin yerinize oturum açmaz ve hiçbir yöneticinin önce bir uygulamayı etkinleştirmesi gerekmez.

- "Google" isteyin, bot genellikle Google Takvim ve Gmail'i sunar.
- Çalışma alanında zaten olan uygulamalar düğme almaz. Bot bunun yerine onları kullanır veya kendine ekler.
- Kart galeriden uygulamalar da sunabilir.

### Katalogda olmayan uygulamalar

Bir bot, Casama'da yerleşik olmayan bir uygulamayı da, o uygulamanın bir MCP sunucusu olduğunda sunabilir. Sunucuyu herkese açık MCP kayıt defterinde arar ya da sizin verdiğiniz bir adresi kullanır ve **Bağla** düğmeli aynı kartı gösterir.

1. **Bağla**'ya dokunun. Sayfa sunucunun adresini gösterir ve Casama'nın onu kontrol etmediğini söyler.
2. Oturum açın, bir anahtar yapıştırın veya doğrudan bağlanın. Casama sunucuya hangisine ihtiyacı olduğunu sorar, böylece sizin bilmeniz gerekmez. Tarayıcıyla oturum açan bir sunucu bir anahtar da kabul eder: **Bunun yerine anahtar kullan**'a dokunun.
3. O botun kullanmasını istemediğiniz araçları kapatın, ardından **Bitti**'ye dokunun.

Bağlantı çalışma alanına aittir ve **Ayarlar** → **Entegrasyonlar**'da o bot tarafından **Sohbette ekleyen** olarak görünür. Başta onu yalnızca o bot alır.

- Yalnızca güvendiğiniz bir sunucuyu bağlayın. Herkes bir sunucu çalıştırıp onu herkese açık kayıt defterinde listeleyebilir.
- Sunucu araçları hakkında ne derse desin, araçları her zaman en az orta risk sayılır; bu yüzden onay ayarlarınız geçerlidir.
- Adres kendi anahtarını içerdiğinde bot adresi kartta göstermez ve siz onu sayfaya yazarsınız. Şifrelenerek saklanır ve sohbette asla görünmez.
- Kendi bilgisayarınızda çalışan bir sunucu, ekleme formunu o bilgisayarda doldurulmuş olarak açar. Bkz. [Kendi bilgisayarınız](/guide/companion).
- Uygulamalarda olduğu gibi bir sunucuyu yalnızca sahipler ve yöneticiler bağlayabilir.

### Bir uygulamayı `@` ile anın

Bir botu doğrudan bağlı bir uygulamaya yönlendirmek için herhangi bir sohbette `@` yazın; örneğin *"`@Stripe` faturaları için `@Gmail` hesabına bak."* Casama o uygulamanın araçlarını ilk turda yükler, böylece bot onları aramak için bir adım harcamaz.

- **Doğrudan sohbetler:** yalın bir `@` her zaman bir liste açar. Liste bu bota bağlı uygulamaları (Composio veya Pipedream üzerinden bağlanan tek tek uygulamalar dahil), ardından bağlayabileceğiniz popüler uygulamaları gösterir; böylece uygulaması olmayan bir bot da seçecek bir şey bulur. Çalışma alanı sahipleri ve yöneticileri, çalışma alanının başka bir yerinde zaten bağlı olan uygulamalar için **Bu bota ekle**'yi de görür; iki harf yazdıktan sonra **Bağla** henüz bağlamadığınız katalog uygulamalarını sunar.
- **Doğrudan sohbetten grup sohbeti başlatın:** aynı liste, diğer botlarınızı **Grup sohbeti başlat** altında gösterir. Birini seçin; Casama iki botun grup sohbetini (zaten varsa mevcut olanı) taslağınız ve botun adı içinde olacak şekilde açar. Bkz. [Grup sohbetleri](/guide/group-chats).
- **Grup sohbetleri:** Aynı `@` menüsü önce **Botlar**'ı, ardından grubun botları genelindeki **Uygulamalar**'ı listeler. Bir bot ve bir uygulama aynı adı paylaşıyorsa, istediğinizi seçebilmeniz için iki satır da **Bot** veya **Uygulama** rozetiyle işaretlenir.
- **Yazma alanında:** geçerli olacak bir anma (gruptaki bir bot veya botun sahip olduğu bir uygulama) siz yazarken kalın ve vurgulu görünür. Hiçbir şeyle eşleşmeyen bir `@word` düz metin olarak kalır.
- **Sohbet uygulamaları:** Ad botun bağlı uygulamalarından biriyle eşleştiğinde Telegram, Slack, Teams veya iMessage'dan `@Gmail` veya `@Linear` yazmak da çalışır.
- Mesaj başına en fazla üç uygulama anılabilir. Bağlantı sayfasını açmak için gönderilmiş bir mesajdaki herhangi bir `@App` etiketine dokunun.

### Bir uygulamanın iki hesabı

Aynı uygulamanın ikinci bir hesabını, örneğin bir iş ve bir kişisel Gmail hesabını bağlamak için **Göz at** sekmesinde uygulamaya yeniden dokunun ve diğer hesabı bağlayın. İkinci bağlantı, birincinin adına bir sayı eklenerek adlandırılır, örneğin `gmail_2`, ve kendi araçları (`mcp.gmail_2.…`) vardır; böylece her hesabı farklı botlara verebilirsiniz.

Bu, kendi oturum açma yöntemiyle veya bir API anahtarıyla bağlanan uygulamalar için çalışır. **Composio üzerinden giriş yap** ile bağlanan uygulamalar çalışma alanı başına tek bir Composio bağlantısını paylaşır, bu yüzden her biri tek bir hesap tutar.

### Katalog

Her uygulama kutucuğu nasıl bağlandığını gösterir: **Tek tık**, **API anahtarı**, **Giriş gerekmez** veya **Kurulum gerekiyor**.

**Popüler** satırı gündelik uygulamalarla başlar: Gmail, Google Takvim, Google Drive, Google Dokümanlar, Google E-Tablolar, Notion, Slack ve Zapier (Google uygulamaları yalnızca bu sunucunun Google'a bağlanabildiği yerlerde). Ardından kategoriler şu sırayla gelir:

| Kategori        | Uygulamalar                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Takvim, Drive, Dokümanlar, E-Tablolar, Slaytlar, Kişiler                          |
| Verimlilik    | Notion, Slack, Asana, monday.com, Box, Jira ve Confluence, Zoho, Zoho Mail, Zoho MCP    |
| Veri ve arama   | Exa, Airtable ve TrustMRR                                                                |
| Otomasyon      | Zapier, Composio ve Pipedream                                                            |
| Tasarım          | Figma ve Webflow                                                                         |
| Satış ve destek | HubSpot, Intercom, Zoho CRM ve Zoho Desk                                                 |
| Ödemeler        | Stripe, RevenueCat, Superwall, Adapty ve Zoho Books                                      |
| Geliştirici       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog ve Hugging Face |

Cloudflare Docs oturum açmadan çalışır. Hugging Face, Context7, Exa ve TrustMRR oturum açmadan çalışır ve isteğe bağlı bir API anahtarı da kabul eder.

### Zoho

**Zoho**, Zoho Mail, CRM, Desk ve Books'u tek bir oturum açmayla bağlar: Zoho'da oturum açarsınız, onaylarsınız ve Casama hesabınızda dördünden hangilerinin olduğunu bulur. Botlar yalnızca bunlar için araç alır: posta arama, okuma, gönderme ve dosyalama; CRM kayıtlarını ve notlarını bulma, oluşturma ve güncelleme; Desk taleplerini listeleme, güncelleme ve yanıtlama; Books'ta faturaları, giderleri ve müşterileri listeleme, müşteri oluşturma, fatura taslağı hazırlama ve fatura gönderme. E-posta göndermek, bir müşteriye yanıt vermek ve fatura göndermek her zaman önce size sorar. Hesabınızda uygulamalardan bazıları yoksa Zoho onaylamadan önce sizden "I understand I cannot grant all permissions" kutusunu işaretlemenizi ister; bu beklenen bir durumdur. Her Zoho veri merkezi çalışır (ABD, AB, Hindistan, Avustralya, Japonya, Birleşik Krallık, Kanada, Suudi Arabistan, BAE, Singapur); Çin henüz çalışmıyor. Zoho'nun kendi günlük API sınırları geçerlidir (Zoho Books: ücretsiz planında günde 1.000 çağrı). Erişimi kesmek için bağlantıyı Casama'da kaldırın ya da Zoho hesabınızda **Connected Apps** altında Casama'nın erişimini iptal edin.

Kendi Zoho istemcisi olmayan bir sunucuda aynı dört uygulama, Composio'nun oturum açma yöntemiyle (yöneticisi bir Composio anahtarı eklemiş sunucularda) tek tek **Zoho Mail, Zoho CRM, Zoho Desk ve Zoho Books** olarak görünür.

Kendi barındırdığınız bir sunucuya tek oturum açmalı Zoho uygulamasını vermek için [api-console.zoho.com](https://api-console.zoho.com) adresinde yönlendirme URI'si `<your API address>/oauth/callback` olan bir **Server-based Applications** istemcisi oluşturun. **Settings** altında *Use the same OAuth credentials for all data centers* seçeneğini ve tüm veri merkezlerini açın. Ardından `ZOHO_OAUTH_CLIENT_ID` ve `ZOHO_OAUTH_CLIENT_SECRET` değerlerini ayarlayın.

Diğer herhangi bir Zoho uygulaması için veya Composio olmayan bir sunucuda **Zoho MCP**, bir Zoho hesabıyla ücretsiz olan kendi Zoho MCP sunucunuz üzerinden bağlanır. [mcp.zoho.com](https://mcp.zoho.com) adresini açın, bir sunucu oluşturun ve botun Zoho Mail, CRM, Desk, Projects, Books ve diğer Zoho uygulamalarından kullanabileceği araçları ekleyin. Ardından sunucunun **Connect** sayfasından MCP URL'sini kopyalayıp Casama'ya yapıştırın. URL anahtarınızı içerir, bu yüzden Casama onu gizli bilgi olarak saklar ve bir daha asla göstermez. Bir bot bir Zoho aracını ilk kez kullandığında Zoho, o uygulamada oturum açmak için bir bağlantıyla yanıt verebilir. Botun hangi araçlara sahip olduğunu değiştirmek için sunucuyu mcp.zoho.com'da düzenleyin; erişimi kesmek için anahtarı orada yeniden oluşturun.

Canva ve DeepWiki gibi daha fazla uygulama [açık galeriden](https://gallery.casama.ai/#app) gelir. Aynı listede, aynı kutucuklarla yer alırlar ve yenileri uygulama güncellemesi olmadan görünür.

### Kataloğa bir uygulama ekleyin

Herkes, bir satıcının barındırılan MCP sunucusunu herkesin kataloğu için önerebilir:

1. [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) deposunu fork edin.
2. `apps/` altına `item.json`, `app.json` ve isterseniz satıcının tek renkli `logo.svg` dosyasını içeren bir klasör ekleyin. Galerinin README dosyası her alanı listeler.
3. `node check.mjs` komutunu çalıştırın, ardından bir pull request açın.

Casama birleştirmeden önce sunucuyu satıcının kendi dokümantasyonuna göre kontrol eder. Birleştirildikten sonra uygulama yaklaşık 15 dakika içinde herkes için Bağlantılar'da görünür. Yalnızca satıcının kendisinin çalıştırdığı sunucular kabul edilir; diğer sunucular için [özel bir sunucu](#add-a-custom-server) kullanın.

### Bir uygulama "Kurulum gerekiyor" dediğinde

Bazı satıcılar uygulamaların tek tıklamayla oturum açma için kendilerini kaydetmesine izin vermez. Bunlar için Casama sunucunuzu çalıştıran kişi satıcıya bir kez bir OAuth istemcisi kaydeder. Bağlantı sayfası bunu söyler ve kaydedilecek yönlendirme adresini, yani `<your API address>/oauth/callback` adresini gösterir.

| Uygulama                                          | Sunucunun neye ihtiyacı var                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Takvim, Drive, Dokümanlar, E-Tablolar, Slaytlar, Kişiler | `GOOGLE_OAUTH_CLIENT_ID` ve `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box ve Figma    | `MCP_OAUTH_CLIENTS` içinde bir giriş                           |
| Zoho (Mail, CRM, Desk ve Books bir arada)         | `ZOHO_OAUTH_CLIENT_ID` ve `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Bu yapılana kadar iki başka yol vardır:

- **Sunucunun bir Composio anahtarı varsa** (`COMPOSIO_API_KEY`, Casama Cloud'da olduğu gibi): bu uygulamalar **Composio üzerinden giriş yap** gösterir. Tek tıkla uygulamanın kendisinde oturum açarsınız; Composio bağlantıyı sunucunun hesabında yönetir ve bot uygulamanın araçlarını alır.
- **Composio anahtarı yoksa:** bağlantı sayfası tek tıkla **Composio**, **Pipedream** veya **Zapier** sunar (orada kendi hesabınızla oturum açın); ardından botunuzdan uygulamayı onun üzerinden kullanmasını isteyin.

Satıcılar kullanıcıları yalnızca `https` veya `localhost` adreslerine geri gönderir. `http` üzerinden özel ağ adresindeki bir sunucu (yerel geliştirme) `http://localhost:<port>/oauth/callback` adresini kullanır, bu yüzden oturum açmayı o makinedeki bir tarayıcıda tamamlayın. Başka bir adres kullanmak için `OAUTH_REDIRECT_URL` değerini ayarlayın.

`MCP_OAUTH_CLIENTS`, uygulama kimliğine göre anahtarlanmış bir JSON'dur:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub ayrıca ayrıntılı izinli bir kişisel erişim tokenı da kabul eder, bu yüzden bu kurulum olmadan da çalışır. Sunucu ayarlarının nereye yazıldığı için bkz. [Yapılandırma](/self-hosting/configuration).

## Bir bağlantıyı yönetin

Sayfasını açmak için **Bağlı** sekmesindeki bir bağlantıya dokunun. Oradan şunları yapabilirsiniz:

- Durumunu (**Hazır** veya **İlgi gerekiyor**) görün ve araç listesini de yenileyen **Bağlantıyı test et**'e dokunun.
- Bir oturumun süresi dolduğunda veya iptal edildiğinde **Yeniden bağla**'ya dokunun.
- **Erişimi olan botlar**'ı değiştirin.
- **Araçlar** altında her aracın onay düzeyini ayarlayın:

| Düzey             | Ne olur                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Salt okunur**     | Kendi başına çalışır.                                                                    |
| **Değişiklik yapar** | Varsayılan otonomide kendi başına çalışır, ancak bot güvenilmeyen bir şey okuduktan sonra veri dışarı gönderebileceği için önce sorar. **Hareket etmeden önce sor** altında her seferinde sorar. |
| **Her zaman sorar**   | Her seferinde sizi bekler.                                                           |

- **Bağlantıyı kes**. Botlar araçlarını hemen kaybeder ve kayıtlı giriş bilgileri silinir.

Oturum açılmış bağlantılar, tokenlarının süresi dolmadan kısa süre önce onları otomatik olarak yeniler.

Bir çalıştırmanın zaman çizelgesinde bir bağlantıdan gelen araçlar onun adını taşır, örneğin `mcp.github.create_issue`.

## Google izinleri

Casama, Google'ın kendi MCP sunucularını kullanır ve olabildiğince az izin ister:

| Bağlantı          | Google kapsamları                                               | Bir bot neler yapabilir                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | E-posta arama ve okuma, yanıt taslağı hazırlama, ileti dizilerini etiketleme |
| **Google Takvim** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Programınızı görme, etkinlik oluşturma ve taşıma, boş zaman bulma |
| **Google Drive**    | `drive.file`                                                | Yalnızca sizin seçtiğiniz veya botun oluşturduğu dosyalar        |
| **Google Dokümanlar**     | `documents`                                                 | Belgeleri okuma ve düzenleme                            |
| **Google E-Tablolar**   | `spreadsheets`                                              | E-tabloları okuma ve güncelleme                       |
| **Google Slaytlar**   | `presentations`                                             | Sunuları okuma ve düzenleme                        |
| **Google Kişiler** | `contacts.readonly`, `directory.readonly`                   | Kişileri arama                                     |

Google'ın Gmail sunucusu e-posta gönderemez: bot taslak yazar, siz de onları Gmail'den gönderirsiniz. Her Google uygulaması kendi onayına sahip ayrı bir bağlantıdır.

::: warning Google Geliştirici Önizlemesi
Google'ın MCP sunucuları Geliştirici Önizlemesi aşamasındadır. Araç çağrıları yalnızca sunucunuzun Google Cloud projesi, Google Workspace hesabı gerektiren [Workspace Geliştirici Önizleme Programı](https://developers.google.com/workspace/preview)'na kaydolduğunda çalışır. Google istemcisini kurarken **Use this client for an AI-powered agent** seçeneğini açın, her ürünün API'sini ve MCP API'sini etkinleştirin (örneğin `gmail.googleapis.com` ve `gmailmcp.googleapis.com`) ve yönlendirme adresinizi ekleyin.
:::

Casama Cloud'da Gmail, Google'ın sunucuları genel kullanıma açılana kadar Composio'nun Google oturum açması üzerinden bağlanır.

## Composio ve Pipedream

Composio ve Pipedream sizin için yüzlerce veya binlerce uygulamada oturum açar, böylece o uygulamaların anahtarlarıyla hiç uğraşmazsınız. En hızlı yol katalogdaki **Composio** veya **Pipedream** kutucuğudur: tek tık, oradaki hesabınızla oturum açın; her uygulama bir botun ona ilk ihtiyaç duyduğu anda bağlanır.

Kendi API anahtarınızı veya Pipedream Connect projenizi kullanmayı tercih ederseniz:

1. **Ayarlar** → **Entegrasyonlar** → **Göz at**'ı açın ve **Bağlanmanın diğer yolları** bölümüne kaydırın.
2. **Composio** veya **Pipedream**'e dokunun.
3. Sağlayıcının sitesini açmak için **Ücretsiz anahtar al**'a dokunun, ardından anahtarınızı yapıştırın. Pipedream için **Proje kimliği**, **İstemci kimliği** ve **İstemci gizli anahtarı** gerekir.
4. **Bağla**'ya dokunun.
5. **Uygulama ekle**'ye dokunun, sağlayıcının dizininde arayın ve bir uygulamanın yanındaki **Bağla**'ya dokunun. Sağlayıcının kendi oturum açma sayfası açılır.

Bağlı hesaplar durumlarıyla birlikte görünür: bağlı, beklemede veya hata.

Sunucunun Composio hesabı üzerinden bağlanan uygulamalardaki toplu işler için (çok sayıda e-postayı temizlemek gibi) botlar mümkün olduğunda toplu araçlar kullanır ve bir döngünün fark edilmeden masraf çıkarmaması için tek bir çalıştırmada 40 ücretli uygulama çağrısından sonra durup sorar. Bir sonraki mesajınız yeni bir hak başlatır.

## Özel sunucu ekleyin

Herhangi bir MCP sunucusunu, bir OpenAPI belirtimini veya başka bir yapay zeka ajanını bağlayın.

1. **Ayarlar** → **Entegrasyonlar**'ı açın, ardından **Özel sunucu**'ya dokunun.
2. Bir **Tür** seçin:

| Tür               | Doldurduklarınız                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **MCP sunucusu**     | **Sunucu URL'si** ve isteğe bağlı bir **Yetkilendirme başlığı**                       |
| **OpenAPI**        | **OpenAPI belirtim URL'si**, isteğe bağlı bir **Temel URL** ve isteğe bağlı bir gizli anahtar adı  |
| **Yapay zeka ajanı (A2A)** | **Ajan adresi veya ajan kartı URL'si** ve isteğe bağlı bir **Erişim tokenı**          |
| Composio           | `github, gmail` gibi araç setleri ve bir API anahtarı                              |
| Pipedream Connect  | Proje kimliği, istemci kimliği, istemci gizli anahtarı ve uygulamalar                                  |

3. Bir **Ad** verin: küçük harfler, rakamlar ve alt çizgiler. Araçları onun adını taşır.
4. **Kaydet**'e dokunun, ardından onu sayfasından veya **Bu bot için entegrasyonlar**'dan botlara verin.

MCP sunucuları Streamable HTTP veya eski SSE kullanabilir. OpenAPI için gizli anahtar adı, **Ayarlar** → **Gelişmiş** → **Gizli anahtarlar** bölümündeki bir gizli anahtarı gösterir ve bearer token olarak gönderilir.

Bir bot kendisi için bir MCP sunucusu da ekleyebilir, bkz. [Kendi kurulumunu değiştiren botlar](/guide/bots#bots-that-change-their-own-setup).

Kendi bilgisayarınızda çalışan MCP sunucuları masaüstü uygulamasından eklenir. Bkz. [Kendi bilgisayarınız](/guide/companion). Ajanlar için bkz. [Birlikte çalışan botlar](/guide/bots-together).

## Gizli anahtarlar

Gizli anahtar, bir botun hiç görmeden bir isteğe koyabildiği bir token veya paroladır. Her gizli anahtar yalnızca izin verdiğiniz ana bilgisayarlara gönderilir.

1. **Ayarlar** → **Gelişmiş** → **Gizli anahtarlar**'ı açın ve **Gizli anahtar ekle**'ye dokunun.
2. **Anahtar veya parola**'yı seçin.
3. `GITHUB_TOKEN` gibi büyük harflerle bir **Ad** ve **Değer** girin.
4. **İzin verilen ana bilgisayarlar** altında, gidebileceği yerleri `api.github.com` gibi virgülle ayırarak listeleyin.
5. **Kaydet**'e dokunun.

Botlar bir isteğe `{{secret:GITHUB_TOKEN}}` yazar. Casama gerçek değeri yalnızca istek izin verilen bir ana bilgisayara veya onun alt alan adlarından birine gittiğinde doldurur, aksi halde reddeder. Gizli anahtarlar `http.request` içinde (başlıklarda veya gövdede) kullanılabilir ve `browser.fill` ile web sayfalarına yazılabilir. Doldurulan değerler araç çıktısından temizlenir, böylece asla modele veya zaman çizelgesine ulaşmaz.

Gizli anahtarları sahipler ve yöneticiler ekler. Yöneticiler gizli anahtarları çalışma alanının kendi Infisical projesinde de tutabilir: **Ayarlar** → **Çalışma alanı ayarları** → **Gizli anahtarların saklandığı yer**.

### Bir bot gizli anahtar istediğinde

Bir botun kaydetmediğiniz bir anahtara ihtiyacı varsa onu sohbette isteyebilir. Korumalı bir kart görünür: "Anna'nın bir Stripe anahtarına ihtiyacı var"; kartta anahtarın hangi ana bilgisayarlar için olduğu ve botun gerekçesi yer alır.

1. Değeri maskelenmiş alana yapıştırın. Alan asla öneri yapmaz, otomatik düzeltmez veya öğrenmez.
2. **Kaydet**'e ya da **Reddet**'e dokunun.

Değer doğrudan kasaya gider ve o botla ve o ana bilgisayarlarla sınırlanır. Bot yalnızca gizli anahtarın kaydedildiğini ve nasıl kullanılacağını öğrenir. Çalıştırma bir yanıt için en fazla 24 saat bekler.

Çalıştırmayı başlatan kişi veya bir yönetici yanıt verebilir. Bir bot yalnızca tek bir alan adı altındaki ana bilgisayarlar için isteyebilir, örneğin `api.stripe.com` ve `files.stripe.com`. O adda bir gizli anahtar zaten varsa onu yalnızca bir yönetici değiştirebilir.

## Giriş kodları

Botlar, iki adımlı doğrulama anahtarını tutmadan iki adımlı kod kullanan sitelerde oturum açabilir.

1. **Ayarlar** → **Gelişmiş** → **Gizli anahtarlar** → **Gizli anahtar ekle**'yi açın ve **Giriş kodu**'nu seçin.
2. Sitenin iki adımlı doğrulama anahtarını veya otpauth:// bağlantısını **Kurulum anahtarı, otpauth:// bağlantısı veya şu an gördüğünüz kod** alanına yapıştırın. Telefonda bunun yerine **QR kodu tara**'ya dokunun. Ad siteden önerilir.
3. **İzin verilen ana bilgisayarlar**'ı ekleyin ve **Kaydet**'e dokunun.

Botlar `{{totp:NAME}}` yazar ve araç çalıştığı anda, yalnızca izin verilen ana bilgisayarlarda geçerli kodu alır. Anahtarın kendisi kasadan asla çıkmaz: bir giriş kodunda `{{secret:NAME}}` reddedilir. Bir bot aynı kartla sohbette bir giriş kodu da isteyebilir.

İki adımlı doğrulama isteminde bot asla devralma değil, bir kod kartı gösterir. Kurulum anahtarını (böylece bot sonraki tüm kodları üretebilir) veya şu an gördüğünüz kodu yapıştırın. Bir kod kartı açıkken veya bot oturum açarken gönderilen ve yalnızca 6 ila 8 haneli bir koddan oluşan bir mesaj da onu yanıtlar ve sohbet rakamlar yerine noktalar gösterir. Tek kullanımlık kodlar çalıştırma bitince silinir.

Bir sitenin kayıt sırasında e-postayla gönderdiği kodlar da aynı şekilde çalışır: bot kendi posta kutusuna, bağlı Gmail veya Outlook hesabınıza (çalıştırma başladığından beri o gönderen için tek bir arama) ve sohbete bakar ve yalnızca bir yer tutucu geri alır. Casama kodu yalnızca onu gönderen siteye (`app.sitegpt.ai` için `sitegpt.ai` gibi aynı alan adına), o çalıştırma sırasında bir kez yazar.

Casama zamana dayalı kodları destekler: SHA-1, SHA-256 veya SHA-512, 6 ila 8 hane, 10 ila 300 saniyelik sürelerle.

## Parola yöneticileri

Botlar 1Password veya Bitwarden'daki giriş bilgileriyle oturum açabilir. Hiçbir zaman bir parola görmezler.

1. **Ayarlar** → **Çalışma alanı ayarları** → **Parola yöneticileri**'ni açın.
2. **Parola yöneticisi bağla**'ya dokunun ve birini seçin:
   - **1Password**: **Connect sunucu adresi**'niz ve bir hizmet hesabının **Connect tokenı**.
   - **Bitwarden**: **bw serve adresi**'niz ve isteğe bağlı bir **Erişim tokenı**. Bu, kuruluşunuzun koleksiyonları için Bitwarden'ın Vault Management API'sini kullanır.
3. **Yalnızca ben**'i veya yöneticiyseniz **Tüm çalışma alanı için**'i seçin.
4. **Botların kullanabileceği kasalar** altında kasaları veya koleksiyonları işaretleyin. Siz işaretleyene kadar hiçbiri kullanılamaz.

Casama tokenı kaydetmeden önce kontrol eder ve bir daha asla göstermez.

Botlar giriş bilgilerini nasıl kullanır:

- Bir bot giriş bilgilerini adlarıyla, her birinin siteleri ve tek kullanımlık kodu olup olmadığıyla birlikte listeler.
- `browser.fill` içine `{{login:Name:username}}`, `{{login:Name:password}}` veya `{{login:Name:otp}}` yazar.
- Casama değeri yalnızca sayfa o giriş bilgisinin kendi sitelerinden birinde veya onların alt alan adlarında olduğunda doldurur. Başka her yerde reddeder ve giriş bilgisinin sitelerini söyler.
- Doldurulan değerler çıktıdan temizlenir.

**Yalnızca ben** parola yöneticisi yalnızca sizin adınıza hareket eden çalıştırmalarda, örneğin kendi sohbetlerinizde ve kendi rutinlerinizde çalışır.

## Ücretli veri hizmetleri

Botlar, Treg'in kataloğu üzerinden ücretli veri API'lerine (yerler, e-postalar, SEO ve daha fazlası) tek tek çağrılar satın alabilir.

1. **Ayarlar** → **Model anahtarları** (Casama Cloud'da **Hizmet anahtarları**) → **Anahtar ekle**'yi açın.
2. **Sağlayıcı** olarak **Treg**'i seçin ve Treg anahtarınızı yapıştırın.

Bot kataloğu arar ve her sonuç fiyatını gösterir. Bir çağrı satın almak varsayılan otonomide önce sorar; onay kartında hizmet ve fiyat yer alır, örneğin "çağrı başına $0.0040". Treg sizin hesabınızdan doğrudan, Casama kârı eklenmeden ücret alır ve her çağrı [Kullanım](/guide/usage) bölümünde görünür. Bir çağrı onaylanan fiyattan çok daha fazlaya mal olamaz ve başarısız çağrılar ücretlendirilmez.

## Eklentiler

Bir eklenti, becerileri ve MCP araçlarını GitHub'dan tek bir kurulumda bir araya getirir. Eklemek için **Bot profili** → **Eklentiler**'i açın. Eklenti sunucuları Casama'nın sunucularında değil, her zaman botun bilgisayarında çalışır. Bir tane oluşturmak için bkz. [Eklenti oluşturma](/develop/plugins).

## Sınırlar

- Composio ve Pipedream bağlantıları sağlayıcıların herkese açık API dokümantasyonunu izler ve henüz gerçek hesaplarla denenmemiştir.
- Treg bağlantısı Treg'in herkese açık kılavuzlarını izler ve henüz gerçek bir hesapla denenmemiştir. Casama Cloud kredileriyle veri çağrısı satın alma sunulmaz.
- Galeriden gelen uygulamalar Google'ın oturum açmasını, sunucu sahibinin kaydettiği bir oturum açma istemcisini veya Composio'yu kullanamaz. Bu uygulamalar yerleşiktir.
- Bir çalışma alanı, sohbetlerden eklenen en fazla 25 sunucu tutar. Başka birini eklemek için birini kaldırın.
- Bir sohbette sunulan ve tarayıcıyla oturum açan bir sunucunun yeni uygulamaların kendilerini kaydetmesine izin vermesi gerekir (çoğu izin verir). İzin vermeyen bir sunucu bir anahtarla bağlanır.
- Bitwarden Secrets Manager desteklenmez. Anahtar-değer gizli bilgileri için adlandırılmış gizli anahtarlar kullanın.
- Uygulamada bir gizli anahtar çalışma alanındaki her bot tarafından kullanılabilir. Bir gizli anahtarı belirli botlarla sınırlamak yalnızca API üzerinden mümkündür.

## İlgili

- [Otonomi ve onaylar](/guide/autonomy)
- [Kendi bilgisayarınız](/guide/companion)
- [Birlikte çalışan botlar](/guide/bots-together)
- [Eklenti oluşturma](/develop/plugins)
- [Gizlilik ve veriler](/guide/privacy)
