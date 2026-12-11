# Sohbet uygulamaları

Sohbet uygulamaları, insanların bir bota zaten kullandıkları mesajlaşma araçlarından ulaşmasını sağlar: Telegram, e-posta, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams ve Discord. Bot aynı ileti dizisinde yanıt verir ve her konuşma Casama uygulamasında da görünür. Linear ve Jira da aynı şekilde çalışır: bir kaydı bota atayın, bot bir yorumla yanıt versin (bkz. [Bir bota Linear veya Jira kaydı verin](#give-a-bot-a-linear-or-jira-issue)).

## Casama'nın Telegram botu

Casama Cloud'da kendinize ait bir Telegram botuna ihtiyacınız yok. Casama herkes için bir tane çalıştırır ve onu tek dokunuşla bağlarsınız:

1. **Ayarlar** → **Sohbet uygulamaları** → **Telegram'ı bağla**'yı açın ya da bir botu açıp **Bot profili** → **Gelişmiş** → **Sohbet uygulamaları** → **Casama'nın Telegram botunu kullan**'a gidin.
2. Telegram açılır. **Başlat**'a basın. Bunu kendi Telegram hesabınızda yapın: bağlantı, onu hangi Telegram açarsa onu size bağlar.
3. Uygulama **Telegram bağlı** gösterir.

Ya da Telegram'dan başlayın: [@casama_ai_bot](https://t.me/casama_ai_bot) botuna Casama hesabınızdaki e-posta adresini gönderin. Casama o adrese bir bağlantı gönderir; bağlantıyı açın ve 15 dakika içinde **Bağla**'ya dokunun. Bot, adresin bir hesabı olsa da olmasa da aynı yanıtı verir.

### Casama'da yeni misiniz?

Telegram'dan kaydolabilirsiniz. Önce uygulamaya ihtiyacınız yok.

1. [@casama_ai_bot](https://t.me/casama_ai_bot) botuna mesaj atın ve e-posta adresinizi gönderin.
2. Bot, adresinize az önce bir bağlantı gönderdiğini söyler. Bağlantı bu Telegram'ı Casama hesabınıza bağlar ya da yeniyseniz bir hesap kurar ve 15 dakika geçerlidir. Bot, adresin bir hesabı olsa da olmasa da aynı şeyi söyler.
3. E-postadaki bağlantıyı açın. Yeniyseniz sayfa ne olacağını gösterir. **Hesabımı kur**'a dokunun.
4. Casama hesabınızı, ilk çalışma alanınızı ("Ana'nın alanı") ve Casama adında ilk botunuzu oluşturur ve bu Telegram'ı size bağlar. Hemen Telegram'da sohbete başlayın.

Yalnızca bağlantıyı açmak hiçbir şeyi değiştirmez, böylece bir posta tarayıcısı hiçbir şey kuramaz. Uygulamaları sonra kullanmak için aynı e-posta adresiyle oturum açın ([casama.ai/download](https://casama.ai/download)).

Casama Cloud'un bekleme listesi açıkken, davetsiz olarak bağlantıya dokunmak adresinizi bunun yerine [bekleme listesine](/guide/getting-an-invite) ekler. Bot size şunu söyler: "Casama bekleme listesindesiniz." İçeri alındığınızda size Telegram'dan mesaj atar. E-postanızı yeniden gönderin, hesabınızı kursun.

Davet kodunuz mu var? Bota mesaj olarak gönderin (bir arkadaşınızın 6 karakterlik kodu, SHOWHN-DEC8 gibi bir kod veya tek kullanımlık bir `XXXX-XXXX` kodu) ya da bir `t.me/casama_ai_bot?start=CODE` bağlantısını açın. Bot "Davet kodu kabul edildi" der. Ardından e-postanızı gönderin. Kod bir gün saklanır. Süresi dolmuş bir kod da sizi bekleme listesinin önlerine yerleştirir.

Bir Telegram hesabından saatte 3, bir adres için günde 3 e-posta isteyebilirsiniz. Tek kullanımlık e-posta adreslerine e-posta gönderilmez.

Bundan sonra:

- Mesajlarınız, uygulamadakiyle aynı sohbet olan botla **Genel** sohbetinize gider; böylece iki yerde de devam edebilirsiniz. Yanıtlar yalnızca Telegram'dan gönderdiğiniz mesajlar için Telegram'a döner.
- Botun onayınıza ihtiyacı olduğunda Telegram'da **Onayla** ve **Reddet** düğmeleri görünür. Telegram'dan başlatılan çalıştırmalar, çalışma alanında Tam erişim açık olsa bile her zaman olduğu gibi onay ister.
- Fotoğraflar, dosyalar ve sesli notlar her iki yönde de çalışır.
- Birden fazla botunuz varsa, bir mesajı bir kezliğine başka bir bota göndermek için mesaja **@Ad** ile başlayın ya da geçiş yapmak için **/bots** gönderin. Her yanıt o zaman botun adıyla başlar.
- **/stop** botun yaptığını durdurur. **/help** komutları listeler. **/disconnect** (veya **Ayarlar** → **Sohbet uygulamaları** → **Telegram bağlantısını kes**) bağlantıyı keser; sohbet geçmişiniz kalır.
- Bir Telegram hesabı bir Casama hesabına aittir. Onu başka bir hesaptan veya çalışma alanından yeniden bağlamak onu taşır.
- Bağlanmamış kişiler yalnızca nasıl bağlanacakları veya kaydolacakları hakkında kısa bir not alır, başka hiçbir şey almaz.

Kendi sunucunuzda barındırılan sunucular, o sunucunun kendi kuralları altında aynı kayıt akışıyla kendi paylaşılan botlarını çalıştırabilir (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` kapatır). @BotFather ile bir bot oluşturun ve `TELEGRAM_HOSTED_BOT_TOKEN` ile `TELEGRAM_HOSTED_WEBHOOK_SECRET` değerlerini (16 veya daha fazla karakterden oluşan herhangi bir rastgele dize) ayarlayın. Bunlar olmadan aşağıdaki gibi her bot için kendi botunuzu bağlayın.

## Casama'ya e-posta gönderin: get@casama.app

Casama Cloud'da e-postayla da başlayabilirsiniz. Herhangi bir posta uygulamasından **get@casama.app** adresine herhangi bir konuda yazın. Yüklenecek bir şey yok.

1. Casama, aynı ileti dizisinde bir kez, **Hesabımı kur** düğmesiyle yanıt verir.
2. Ona dokunun, ardından açılan sayfada **Hesabımı kur**'a dokunun. Casama hesabınızı, ilk çalışma alanınızı ve Casama adında bir bot oluşturur, ardından gönderdiğiniz e-postayı yanıtlar.
3. Bundan sonra istediğiniz zaman get@casama.app adresine yazmanız yeterli. Adresinizden gelen posta, uygulamadakiyle aynı sohbet olan Casama ile Genel sohbetinize gider ve yanıt e-postayla geri gelir. Eklediğiniz dosyalar da gelir, botun yaptığı dosyalar da yanıtına eklenir.

Zaten bir Casama hesabınız mı var? Hesabın e-posta adresinden yazın. Casama bunun yerine bir **Bağla** düğmesiyle yanıt verir; bir kez dokunun, o adres bağlanır.

- **Başka bir bot:** konuya veya ilk satıra onun adıyla başlayın, örneğin `@Max what's on today?`.
- **Onaylar:** bir bot onayınıza ihtiyaç duyduğunda istek uygulamada bekler. E-postayla "evet" diyen bir yanıt hiçbir şeyi onaylamaz.
- **Kim yanıt alır:** Casama yalnızca gönderen alan adının doğruladığı postalara (SPF, DKIM veya DMARC) yanıt verir; otomatik yanıtlara veya posta listelerine asla yanıt vermez ve bir adrese günde en fazla bir (haftada üç) kurulum e-postası gönderir. Kimse Casama'nın yalnızca kendi yazdığı bir adrese posta göndermesini sağlayamaz.
- **Bekleme listesi:** Casama Cloud'un bekleme listesi açıkken dokunmak yeni bir adresi bekleme listesine ekler. İçeri alındığınızda Casama o adrese yeni bir bağlantı gönderir. Sırayı atlamak için ilk postanızın konusuna bir davet kodu yazın.
- **Durdurma:** Casama'nın herhangi bir e-postasına `stop` yanıtı verin ya da adresin bağlantısını kesmek için desteğe yazın.

Barındırılan postası olan kendi sunucunuzdaki sunucular da aynısını sunabilir: `EMAIL_SIGNUP_NAME` (örneğin `get`) ve isteğe bağlı olarak `EMAIL_SIGNUP_DAILY_MAX` (günlük kurulum e-postası, varsayılan 300) ayarlayın.

## WhatsApp (Kişisel Ajan)

WhatsApp'ın yerleşik **Üçüncü Taraf Ajanlar** özelliğini kullanarak kendi WhatsApp hesabınızı bir bota bağlayın ([WhatsApp Yardım](https://faq.whatsapp.com/1022679690578731/)). Meta Business hesabı, telefon numarası kimliği veya herkese açık webhook URL'si gerekmez:

1. WhatsApp'ta **Ayarlar** → **Ajanlar** → **Ajan ekle** yolunu izleyin, ajana bir ad verin (isterseniz fotoğraf da ekleyin) ve **Ekle** düğmesine dokunun. *(Desteklenen ülkelerde kullanılabilir; WhatsApp hesabı başına en fazla 5 ajan.)*
2. Yeni ajanın sohbetini açın, **Sohbet bilgisi** → **API anahtarı** seçeneğine dokunun ve anahtarı kopyalayın.
3. Casama'da botu açın → **Bot profili** → **Gelişmiş** → **Sohbet uygulamaları** → **WhatsApp'a bağlan** yolunu izleyin, API anahtarını yapıştırın ve **WhatsApp'a bağlan** düğmesine dokunun.
4. WhatsApp'ta yeni ajanınıza bir mesaj gönderin.

Bundan sonra:

- Ajanınıza yalnızca siz mesaj gönderebilirsiniz (birebir sohbet; grup yok). Mesajlarınız botun **Genel** sohbetine düşer; yanıtlar yalnızca WhatsApp'tan gönderdiğiniz mesajlar için WhatsApp'a döner.
- Fotoğraflar, ses, videolar ve belgeler iki yönde de çalışır (görseller için en fazla 5 MB, diğer dosyalar için 16 MB).
- Bir adım onayınızı gerektirdiğinde Casama size bir anlık bildirim ve WhatsApp'ta kısa bir not gönderir; böylece onayı uygulamada inceleyebilirsiniz.
- Anahtarı WhatsApp'ta yeniden oluşturursanız veya WhatsApp'ı yeniden yüklerseniz, **Sohbet uygulamaları** bölümünde WhatsApp kanalını açın ve **API anahtarını güncelle** düğmesine dokunun.
- **Gizlilik notu:** üçüncü taraf ajanlarla yapılan sohbetleri, ajan adına Meta yönetir ve bu sohbetler uçtan uca şifreli değildir.

Bunun yerine birden çok müşteriye yönelik bir iş numarası mı gerekiyor? **Sohbet uygulamaları** bölümünde **+** simgesine dokunun, **WhatsApp** seçin ve **Business Cloud API (webhook)** seçeneğine geçin.

## Messenger'da Casama

Casama Cloud'da Casama'nın Facebook Sayfasına Messenger'dan da mesaj atabilirsiniz ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama bir yapay zeka asistanı olduğunu söyler ve e-posta adresinizi sorar.

1. E-posta adresinizi sohbette gönderin. Casama size 15 dakika geçerli bir bağlantı gönderir: yeni bir adres için **Hesabımı kur**, zaten hesabı olan bir adres için **Bağla**. Sohbetteki yanıt her iki durumda da aynıdır.
2. Bağlantının açtığı sayfadaki düğmeye dokunun. Casama gerekirse hesabı oluşturur ve Messenger hesabınızı bağlar.
3. Mesajlarınız bundan sonra botunuzla Genel sohbetinize gider ve yanıtları Messenger'a geri gelir. Fotoğraflar ve dosyalar her iki yönde de çalışır.

- Bir mesajı bir kezliğine başka bir bota göndermek için mesaja **@Ad** ile başlayın.
- Onaylar uygulamada bekler. Bağlantıyı kesmek için **stop** veya **disconnect** gönderin.
- Messenger bir Sayfanın yalnızca son mesajınızdan sonraki 24 saat içinde yanıt vermesine izin verir; bu yüzden bilgilendirmeler ve uyarılar Messenger'a gitmez.
- Bir Messenger hesabı bir Casama hesabına aittir. Onu başka bir hesaptan bağlamak onu taşır.

Kendi barındırdığınız sunucular kendi Sayfa botlarını çalıştırabilir: Messenger ürünüyle bir Meta uygulaması oluşturun, bir Sayfa bağlayın ve `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` ile `MESSENGER_HOSTED_VERIFY_TOKEN` değerlerini (16 veya daha fazla karakterden oluşan herhangi bir rastgele dize) ayarlayın. Uygulamanın webhook'unu, o doğrulama tokenıyla ve `messages` ile `messaging_postbacks` aboneliğiyle `https://<your server>/hooks/messenger/hosted` adresine yönlendirin.

## Nasıl çalışır

- Her sohbet uygulaması tek bir bota bağlıdır.
- Bir bot yalnızca sohbet uygulamasının **İzin verilen göndericiler** listesindeki kişilere yanıt verir. Başka birinden gelen mesajlar yanıt almaz ve sohbet uygulamasının **Etkinlik** bölümüne "Yok sayıldı: izin listesinde değil" olarak kaydedilir.
- Her dış ileti dizisi, uygulama ve gönderen ya da konuyla başlıklandırılmış tek bir Casama konuşması olur, örneğin "Telegram: Ana". O ileti dizisindeki takip mesajları aynı konuşmayı sürdürür.
- Her mesaj bota nereden geldiğini belirten bir önekle ulaşır, örneğin `(Telegram, from Ana)`, ve bir çalıştırma başlatır. Bot çalışmaya başlamadan önce bir şey söylediğinde ("Hemen hallediyorum, şimdi kırpıyorum."), o satır hemen ileti dizisine gider; çalıştırma bitince son yanıtı gelir. E-posta ileti dizileri istisnadır: e-posta yalnızca son ve eksiksiz yanıtı (dosyalar ekli olarak) alır; bir iş 60 saniyeden uzun sürerse ayrıca kısa bir "üzerindeyim" e-postası gelir.
- Bir uygulama aynı mesajı iki kez iletirse (örneğin Slack birkaç saniye sonra yeniden dener), bot ona bir kez yanıt verir.
- Konuşma, sohbet uygulamasını bağlayan kişiye aittir ve çalıştırmalar o kişi adına hareket eder. O kişi bu sohbetleri uygulamada görür.

## Bir sohbet uygulaması bağlayın

Bir sohbet uygulaması bağlamak için botu yönetmeniz gerekir.

1. Botu açın, ardından **Bot profili** → **Gelişmiş** → **Sohbet uygulamaları**'na gidin.
2. **Bir sohbet uygulaması bağla**'ya dokunun.
3. **Uygulama**'yı seçin ve bağlantıya bir **Ad** verin.
4. Uygulamanın geliştirici ayarlarındaki giriş bilgilerini yapıştırın (aşağıdaki tabloya bakın). Şifrelenerek saklanır ve bir daha gösterilmez.
5. **İzin verilen göndericiler** altında her satıra bir tane ekleyin: e-posta adresleri (veya bütün bir alan adı için `*@example.com`), telefon numaraları ya da kullanıcı kimlikleri. Boş bırakıp kişileri sonra ekleyebilirsiniz; o zamana kadar bot kimseye yanıt vermez.
6. **Ekle**'ye dokunun.
7. Casama **Webhook adresi**'ni gösterir. Onu uygulamanın webhook ayarlarına yapıştırın. Telegram istisnadır: Casama onun webhook'unu sizin için ayarlar.

| Uygulama       | Ne yapıştırırsınız                                                                  | Webhook nereye gider                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | @BotFather'dan **Bot tokenı**                                                   | Otomatik ayarlanır                                          |
| E-posta     | **E-posta adresi**, Resend **API anahtarı** ve webhook'un **İmzalama gizli anahtarı**     | Alınan e-postalar için bir Resend gelen webhook'u                |
| SMS       | Twilio **Telefon numarası**, **Hesap SID'si** ve **Kimlik doğrulama tokenı**                     | Twilio'da numaranın gelen mesaj webhook'u            |
| Slack     | **Bot tokenı** ve **İmzalama gizli anahtarı**                                            | `message.im`, `app_mention`, `reaction_added` ve `reaction_removed` olaylarına abone Event Subscriptions istek URL'si |
| WhatsApp  | Cloud API'den **Telefon numarası kimliği**, **Erişim tokenı** ve **Uygulama gizli anahtarı**      | **Doğrulama tokenı** ile Meta webhook geri çağırma URL'si       |
| Messenger | **Sayfa erişim tokenı** ve **Uygulama gizli anahtarı**                                        | **Doğrulama tokenı** ile Meta webhook geri çağırma URL'si       |
| Feishu    | **Uygulama kimliği**, **Uygulama gizli anahtarı**, **Şifreleme anahtarı** ve **Doğrulama tokenı**          | Uygulamanın olay aboneliği istek URL'si                   |
| iMessage  | Hiçbir şey; **Mac**'inizi seçin                                                      | Yok                                                       |
| Microsoft Teams | Azure botunun **Uygulama kimliği** ve istemci gizli anahtarı (**Uygulama gizli anahtarı**)             | Azure botunun mesajlaşma uç noktası                         |
| Discord   | **Uygulama kimliği** (application id), **Açık anahtar** ve **Bot tokenı**                   | Uygulamanın Interactions Endpoint URL'si                |
| Linear    | **Botun izleyicideki kullanıcı kimliği**, bir **API anahtarı** ve webhook'un **İmzalama gizli anahtarı** | Kayıtlar ve yorumlar için bir Linear webhook'u           |
| Jira      | **Site adresi (https://…)**, **Hesap e-postası**, **Botun izleyicideki kullanıcı kimliği**, bir **API anahtarı** (API tokenı) ve webhook'un **İmzalama gizli anahtarı** | Kayıt oluşturuldu, kayıt güncellendi ve yorum oluşturuldu olayları için bir Jira webhook'u |

WhatsApp ve Messenger için Casama, Meta kurulumu için bir **Doğrulama tokenı** oluşturur ve bağlandıktan hemen sonra bir kez gösterir. O anda kopyalayın.

Her uygulamanın istekleri herhangi bir şey olmadan önce kontrol edilir: Telegram'ın gizli tokenı, e-postadaki Svix tarzı imza, SMS'te Twilio'nun imzası, Slack'in imzalı istekleri, Meta'nın `X-Hub-Signature-256` başlığı, Feishu'nun istek imzası, Teams'te Microsoft'un imzalı tokenı, Discord'un Ed25519 imzası, `Linear-Signature` ve Jira'nın `X-Hub-Signature` başlığı. Kontrolden geçemeyen bir istek reddedilir. Feishu'da bir şifreleme anahtarı ayarlanmış olmalıdır; Casama mesajlarının şifresini çözer.

::: tip
Bir göndericinin kimliğinin neye benzediğinden emin değil misiniz? **İzin verilen göndericiler** boşken bağlanın, ardından o kişiden bota mesaj atmasını isteyin. Mesaj **Etkinlik** bölümünde kimliğiyle birlikte yok sayılmış olarak görünür. Onu **İzin verilen göndericiler**'e eklemek için üzerindeki **İzin ver**'e dokunun.
:::

## İzin verilen göndericiler

Eşleştirme tam yapılır ve büyük/küçük harfi yok sayar. `*@example.com`, o alan adındaki herhangi bir e-posta adresiyle eşleşir.

| Uygulama       | Kullanın                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | Kişinin sayısal Telegram kullanıcı kimliği                                  |
| E-posta     | E-posta adresi veya `*@example.com`                                |
| SMS       | Uluslararası biçimde telefon numarası, örneğin `+13125550123`     |
| Slack     | Slack kullanıcı kimliği                                                    |
| WhatsApp  | Meta'nın gönderdiği şekliyle WhatsApp numarası: yalnızca rakamlar, `+` olmadan            |
| Messenger | Sayfaya özgü gönderici kimliği                                            |
| Feishu    | Open id değeri                                                          |
| iMessage  | Mesaj gönderdiği telefon numarası veya e-posta adresi                    |
| Microsoft Teams | Microsoft Entra nesne kimliği                                  |
| Discord   | Discord kullanıcı kimliği                                                  |
| Linear    | Linear kullanıcı kimliği                                                   |
| Jira      | Atlassian hesap kimliği                                             |

Listeyi sonradan değiştirmek için **Sohbet uygulamaları** ekranında sohbet uygulamasına dokunun, **İzin verilen göndericiler**'i düzenleyin ve **Kaydet**'e dokunun.

Kendi e-postanızı getirdiğiniz bir sohbet uygulamasında izin verilen göndericiler Kimden satırına göre eşleştirilir. Resend'in webhook'u gönderici kontrolü sonuçlarını taşımaz; bu yüzden Casama, gövdeyi alırken alınan e-posta API'sinin bildirdiği sonuçları okur ve göndericinin alan adı doğrulanamadığında bot bunu Etkinlik'te söyler. Bir botun [barındırılan adresi](/guide/bot-email) doğrulanmamış postayı yalnızca işaretlemek yerine reddeder.

## İleti dizileri ve yanıtlar

| Uygulama       | Konuşma başına                                         | Yanıt nasıl geri gider                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Sohbet ya da konulu bir gruptaki her konu                   | Aynı sohbette, aynı konuda bir mesaj |
| E-posta     | Gönderen ve konu (`Re:` ve `Fwd:` yok sayılır)           | `Re:` ve ileti dizisi başlıklarıyla bir yanıt e-postası |
| SMS       | Telefon numarası                                                 | Bir kısa mesaj                                |
| Slack     | Slack ileti dizisi                                                 | O ileti dizisinde bir yanıt                        |
| WhatsApp  | Telefon numarası                                                 | Bir WhatsApp mesajı                            |
| Messenger | Gönderen                                                       | Bir Messenger mesajı                           |
| Feishu    | Sohbet                                                         | Aynı sohbette bir mesaj                    |
| iMessage  | Tanıtıcı                                                       | Mac'inizden bir iMessage                     |
| Microsoft Teams | Teams sohbeti veya kanal konuşması                     | Aynı konuşmada bir yanıt              |
| Discord   | Kanal                                                      | `/ask` komutuna bir yanıt ya da 15 dakika sonra kanalda bir mesaj |
| Linear    | Kayıt                                                        | Kayıt üzerinde bir yorum                        |
| Jira      | Kayıt                                                        | Kayıt üzerinde bir yorum                        |

Yanıtlar her uygulamanın kendi biçiminde gönderilir; böylece kalın yazı, bağlantılar, listeler ve kod, ham `**` ve `#` yerine düzgün görünür: Telegram ve e-posta zengin metin alır, Slack ve WhatsApp kendi işaretlerini, Jira kendi belge biçimini; SMS, iMessage, Messenger ve Feishu ise bağlantıları "metin (url)" şeklinde yazılmış temiz düz metin alır. Discord, Teams ve Linear Markdown'ı olduğu gibi gösterir. Uygulamada tablo yoksa tablolar hizalanmış metne dönüşür.

Bot çalışırken Telegram ve Messenger onu yazıyor olarak gösterir. Telegram'da mesajınızdaki 👀 tepkisi mesajın ulaştığını gösterir (Slack da aynısını gözler tepkisiyle alır).

Uzun yanıtlar hiçbir şey kesilmesin diye bir paragraf, satır, cümle veya sözcükten bölünerek parçalar halinde gönderilir. Her parça uygulamanın sınırına sığar: SMS'te 1.600 karakter, Messenger ve Discord'da 2.000, Telegram ve WhatsApp'ta 4.096, Feishu'da 10.000, Teams'te 25.000, Slack'te 39.000, Jira'da 30.000 ve Linear'da 50.000.

## Dosyalar, fotoğraflar ve sesli notlar

Dosyalar, Casama uygulamasında olduğu gibi her iki yönde de gider.

- **Bottan:** bir yanıtın taşıdığı görseller, videolar, ses ve dosyalar metinden sonra sohbete, uygulama destekliyorsa fotoğraf, video ve belge olarak gider. Buna botun yaptığı medya ve yanıtın bağlantı verdiği, botun bilgisayarındaki dosyalar dahildir. Tek bir dosya ve kısa bir yanıtla metin, dosyanın açıklaması olarak gider. Bir yanıt en fazla 10 dosya gönderir.
- **Bir uygulama dosyayı alamadığında** (çok büyük, reddettiği bir tür veya 10'dan fazla), bot bunun yerine dosyanın adı ve boyutuyla birlikte bir bağlantısını gönderir. SMS, 5 MB'a kadar resimleri MMS ile, diğer her şeyi bağlantı olarak gönderir. Teams, 1 MB'a kadar resimleri sohbette gösterir ve diğer dosyaları bağlantı olarak gönderir.
- **Bota:** kişilerin gönderdiği fotoğraflar, dosyalar ve sesli notlar uygulamadaki ekler gibi kaydedilir; böylece bot bir resme bakabilir veya bir PDF okuyabilir. Her dosya en fazla 25 MB olabilir (Telegram'ın botlar için kendi sınırı 20 MB'tır), mesaj başına en fazla 10 dosya; ve bunlar sohbet uygulamasını bağlayan kişinin günlük ek hakkına (300 dosya ve 1 GB) sayılır. Gelemeyen bir dosya da bota hangi dosya olduğunu ve nedenini söyleyen bir not olarak ulaşır. Çıkartmalar, konumlar ve kişiler henüz aktarılmıyor.
- **Sesli notlar**, çalışma alanı yazıya dökebiliyorsa metne de dönüştürülür; böylece bot söylenenleri yanıtlar.
- **Discord'da** bota dosya göndermek için eğik çizgi komutuna isteğe bağlı bir ek seçeneği verin.

Bota hangi sohbet uygulamasında olduğu ve dosyalarının oraya iletildiği söylenir.

**Bağlantılar hakkında:** bir dosya bağlantısı, ona sahip olan herkes için oturum açmadan 7 gün çalışır. Yalnızca oluşturulduğu sohbete gider. Dosyayı Casama'da silmek bağlantılarının çalışmasını durdurur.

Bir yanıt gönderilemezse hata, listedeki sohbet uygulamasında ve onun **Etkinlik** bölümünde görünür.

## Tepkiler

Tepkiler Telegram, Slack ve WhatsApp'ta her iki yönde de gider:

- **Gelen:** izin listesindeki biri sohbet uygulamasındaki bir mesaja tepki verdiğinde tepki, Casama sohbetindeki o mesajda, sohbet uygulamasındaki adıyla görünür. Bot bunu sohbette bir sonraki çalışmasında görür. Orada geri almak Casama'da da geri alır. Bu özellik gelmeden önce gönderilen mesajlara verilen tepkiler eşleştirilmez.
- **Giden:** bot bir mesaja tepki verdiğinde tepki, sohbet uygulamasındaki aynı mesaja eklenir. Telegram yalnızca kendi tepki emoji setine izin verir: 😂, 🤣 olarak ve 😮, 😱 olarak gönderilir; yakını olmayan bir emoji oraya gönderilmez (Casama'da yine görünür).

Her uygulama için notlar:

- **Telegram:** gruplarda tepkiler bota yalnızca bot yönetici olduğunda ulaşır. Tepkiler gelmeden önce bağlanmış sohbet uygulamaları, bir sonraki mesaj geldiğinde geçirilir.
- **Slack:** kendi Slack uygulamanızın `reactions:read` kapsamına ve `reaction_added` ile `reaction_removed` bot olaylarına ihtiyacı vardır. Casama'nın Slack uygulaması bunları ister; onu daha önce yüklemiş çalışma alanlarının yeniden yüklemesi gerekir.
- **WhatsApp:** tepkiler WhatsApp'ın tepki mesajları olarak gelir; kurulacak bir şey yok.

Discord, Messenger, Teams, Feishu, iMessage, e-posta, SMS, Linear ve Jira tepkileri aktarmaz.

## İlk mesajı gönderen botlar

Bir bot, örneğin uzun bir işin bittiğini söylemek için sohbet uygulamalarından biri üzerinden yeni bir mesaj başlatabilir. Yalnızca o sohbet uygulamasının izin listesindeki kişilere mesaj atabilir ve göndermek yüksek riskli bir eylemdir; bu yüzden varsayılan otonomide önce size sorar. Bkz. [Otonomi ve onaylar](/guide/autonomy).

## Mesajlar üzerinde rutinler

Bir rutin, eşleşen bir mesaj geldiğinde başlayabilir. Sohbet uygulamasına, gönderene (`*@example.com` çalışır), konuya veya mesaj metnine göre filtreleyin. Gönderen filtresi olmadan bir rutin yalnızca sohbet uygulamasının izin listesindeki kişileri duyar. Filtreyle, o gönderen listede olmasa da onu duyar: örneğin bir rutin, bir tedarikçinin e-postayla gönderdiği her faturayı dosyalayabilir, oysa tedarikçi botla sohbet edemez. Bir rutini başlatan mesaja ayrıca yanıt verilmez. Rutin sayfasında **Mesajlar**'ı seçin. Bkz. [Rutinler](/guide/routines).

## Sohbette onaylar

Telegram, Slack veya Discord'dan başlatılan bir çalıştırma onayınıza ihtiyaç duyduğunda istek sohbette de **Onayla** ve **Reddet** düğmeleriyle paylaşılır. Bunlara yalnızca sohbet uygulamasının izin listesindeki kişiler basabilir; karar, sohbet uygulamasını bağlayan kişi tarafından verilmiş sayılır ve düğmelerin yerini kimin onayladığı veya reddettiği alır. Her zamanki bildirim ve uygulamadaki kart çalışmaya devam eder. Telegram'da kurulacak bir şey yoktur: Casama düğme basışlarını Telegram'dan kendisi ister. Discord'da basışlar komutlarla aynı Interactions Endpoint URL'sine gelir.

## Slack

Slack'te kişiler bota doğrudan mesaj atabilir veya bir kanalda onu @ ile anabilir. Bot mesajı okumadan önce anma kaldırılır. Mesajdaki gözler tepkisi mesajın ulaştığını gösterir.

Bir Slack ileti dizisinden başlatılan bir çalıştırma onayınıza ihtiyaç duyduğunda istek o ileti dizisinde de **Onayla** ve **Reddet** düğmeleriyle paylaşılır. Bunlara yalnızca sohbet uygulamasının izin listesindeki kişiler basabilir; karar, sohbet uygulamasını bağlayan kişi tarafından verilmiş sayılır ve mesaj sonra kimin onayladığını veya reddettiğini söyler. Her zamanki bildirim ve uygulamadaki kart çalışmaya devam eder. Bunun yerine Casama uygulamasında karar verdiğinizde (veya isteğin süresi dolduğunda) ileti dizisine bunu söyleyen bir satır gelir, örneğin "Oliver tarafından Casama'da onaylandı." Yüksek riskli adımların bir sohbet uygulamasında asla düğmesi olmaz: bunlara Casama'da karar verilir.

Sohbet uygulamaları, bir botun Casama uygulamasında çizdiği kartları gösteremez. Bir botun yanıtında orada bir kart olduğunda sohbet uygulaması onun yerine sözlerini alır: soruyu, harflendirilmiş seçenekleri ve ne yanıt verileceğini.

Düğmeleri kendi Slack uygulamanızla kullanmak için Slack uygulamasının ayarlarında **Interactivity**'yi açın ve istek URL'sini **Webhook adresi** ve ardından `/interact` olarak ayarlayın. Bot tokenına `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` ve `reactions:write` kapsamlarını verin ve `app_mention`, `message.im`, `reaction_added` ile `reaction_removed` bot olaylarına abone olun.

### Casama'nın Slack uygulamasını yükleyin

Bir sunucu kendi Slack uygulamasını çalıştırabilir; böylece kişiler bot tokenı yapıştırmak yerine Slack'i tek tıklamayla bağlar. Sunucuyu çalıştıran kişi Slack uygulamasını kaydeder ve `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` ile `SLACK_SIGNING_SECRET` değerlerini ayarlar. Slack uygulamasının adresleri, sunucunun herkese açık API adresinde şunlardır:

| Slack ayarı              | Adres                |
| -------------------------- | ---------------------- |
| OAuth yönlendirme URL'si         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| Interactivity istek URL'si  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…`, Slack'in oturum açma adresini döndürür. Siz Slack'te onayladıktan sonra sohbet uygulaması, sizi izin listesinde tutarak o bot için oluşturulur. Her Slack çalışma alanı, sunucunun uygulaması üzerinden tek bir Casama botuyla konuşur; kendi botlarınızdan başka biri için yeniden yüklemek onu taşır. Çalışma alanı zaten başka birinin botuyla (başka bir hesap veya bir ekip arkadaşınınki) konuşuyorsa yükleme reddedilir ve hiçbir şey değişmez: önce onlar Slack'i botlarının sohbet uygulamalarından kaldırır. Bu ayarlar olmadan istek, sunucunun Slack uygulaması olmadığını yanıtlar ve siz kendi Slack uygulamanızı yukarıdaki gibi bir bot tokenıyla bağlarsınız. Uygulamada bu, bir botun **Sohbet uygulamaları** ekranının üstündeki **Slack'e ekle**'dir. Hazır bir Slack uygulama bildirimi depoda `infra/slack/` içindedir.

Başta botla yalnızca siz konuşabilirsiniz. Ekip arkadaşlarınızın Slack kullanıcı kimliklerini izin listesine ekleyin ya da sohbet uygulamasını açıp **Bu Slack çalışma alanındaki herkes**'i açın: o zaman o Slack çalışma alanındaki herkes onunla konuşabilir, ama paylaşılan (Slack Connect) bir kanaldaki diğer çalışma alanlarından gelen konuklar konuşamaz. Onay düğmeleri yine yalnızca izin listesindeki kişiler için çalışır.

## Microsoft Teams

Kişiler bota Teams sohbetlerinde ve kanallarında mesaj atar. Bir kanalda onu @ ile anın; bot mesajı okumadan önce anma kaldırılır.

1. Azure'da bir Azure botu ve onun için bir istemci gizli anahtarı oluşturun.
2. Casama'da **Microsoft Teams**'i botun **Uygulama kimliği** ve **Uygulama gizli anahtarı** olarak istemci gizli anahtarıyla bağlayın.
3. **Webhook adresi**'ni Azure botunun mesajlaşma uç noktası olarak yapıştırın ve Teams kanalını Azure botuna ekleyin.

## Discord

### Casama'nın Discord botu

Casama Cloud'da kendinize ait bir Discord uygulamasına ihtiyacınız yok. Casama herkes için bir tane çalıştırır.

1. **Ayarlar** → **Sohbet uygulamaları** → **Discord'u bağla**'yı ya da bir botun **Sohbet uygulamaları** → **Casama'nın Discord botunu kullan** seçeneğini açın.
2. Discord'un oturum açma sayfası tarayıcınızda açılır. Casama'ya izin verin. Bu, Casama'nın komutlarını Discord hesabınıza ekler; botu hiçbir sunucuya eklemez.
3. Casama botu size doğrudan mesaj gönderir. Oraya bir kişiye yanıt verir gibi yanıt verin.

Ya da Discord'dan başlayın: Casama'yı [yükleme bağlantısıyla](https://discord.com/oauth2/authorize?client_id=1575022225692827819) (veya Casama botunun profilindeki **Add App** ile) Discord hesabınıza ekleyin, ardından bota Casama hesabınızdaki e-posta adresini doğrudan mesajla veya `/ask` sorusu olarak gönderin. Casama o adrese bir bağlantı gönderir; bağlantıyı açın ve 15 dakika içinde **Bağla**'ya dokunun. Bot, adresin bir hesabı olsa da olmasa da aynı yanıtı verir.

#### Casama'da yeni misiniz?

Uygulama olmadan Discord'dan kaydolabilirsiniz. Casama botuna e-posta adresinizi aynı şekilde gönderin. Casama'nın size gönderdiği bağlantı hesabınızı kurar: **Hesabımı kur**'a dokunun; Casama hesabınızı, ilk çalışma alanınızı ve Casama adında ilk botunuzu oluşturur ve bu Discord hesabını size bağlar. Casama Cloud'un bekleme listesi açıkken davetsiz bağlantı adresinizi [bekleme listesine](https://casama.ai/waitlist) ekler; içeri alındığınızda Casama size e-posta gönderir, siz de e-postanızı bota yeniden gönderirsiniz. Bot bir Discord hesabına saatte en fazla 3, bir adrese günde en fazla 3 e-posta gönderir ve tek kullanımlık adreslere hiç göndermez.

Mesajlarınız, uygulamadakiyle aynı sohbet olan **Genel** sohbetinize gider. **/ask** komutunu Discord'un herhangi bir yerinde de (bir sunucu, başka bir DM) kullanabilirsiniz: **share** seçeneğini açmadıkça yanıtı yalnızca siz görürsünüz. Bir mesajı bir kezliğine başka bir bota göndermek için mesaja **@Ad** ile başlayın. **/bots** hangi botla konuştuğunuzu seçer, **/stop** yaptığını durdurur, **/help** komutları listeler ve **/disconnect** Discord bağlantısını keser. Bir botun onayınıza ihtiyacı olduğunda DM'de **Onayla** ve **Reddet** düğmeleri görünür. Discord'dan başlatılan çalıştırmalar, çalışma alanında Tam erişim açık olsa bile her zaman onay ister.

Bir Discord hesabı bir Casama hesabına aittir; onu başka bir hesaptan yeniden bağlamak onu taşır. Discord botun size ilk mesajı atmasına izin vermezse (bazen ortak bir sunucu gerektirir), `/ask` yine çalışır ve Casama'yı yükleme bağlantısıyla hesabınıza eklemek botun size ulaşmasını sağlar.

Aynısını kendi sunucunuzda sunmak için bir Discord uygulaması kaydedin (adımlar depoda `infra/discord/` içinde) ve API ile worker'da `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` ve `DISCORD_BOT_TOKEN` değerlerini ayarlayın. Worker, doğrudan mesajlar için bir Gateway bağlantısını açık tutar; birkaç worker varsa yalnızca biri tutar.

### Kendi Discord uygulamanız

Discord sıradan mesajları yalnızca canlı bir bağlantıyı açık tutan botlara iletir; bir webhook sunucusu bunu yapmaz. Bu yüzden kişiler kendi botunuzla, soru için tek bir metin seçeneği olan `/ask` gibi bir eğik çizgi komutuyla konuşur.

1. Discord Developer Portal'da uygulamanın **Application ID** ve **Public key** değerlerini ve botun tokenını kopyalayın.
2. Casama'da **Discord**'u bunlarla **Uygulama kimliği**, **Açık anahtar** ve **Bot tokenı** olarak bağlayın.
3. **Webhook adresi**'ni uygulamanın **Interactions Endpoint URL** alanına yapıştırın.
4. Uygulama için tek bir dize seçeneği olan bir eğik çizgi komutu kaydedin.

Bot çalışırken Discord "düşünüyor…" gösterir. Yanıt 15 dakika içinde hazırsa komutu yanıtlar, değilse kanalda bir mesaj olarak gelir.

## Bir bota Linear veya Jira kaydı verin

Linear veya Jira'yı bir sohbet uygulaması olarak bağlayın; bir bota, bir ekip arkadaşına verir gibi bir kayıt verebilirsiniz.

- Bir kaydı botu temsil eden izleyici kullanıcısına **atayın** ya da atanmış olarak oluşturun. Bot, kaydın başlığı ve açıklamasıyla işe başlar.
- Konuşmayı sürdürmek için botun üzerindeki bir kayda **yorum yapın**. Her kayıt tek bir Casama konuşmasıdır, böylece bot bağlamı korur.
- **Botun yanıtı** kayda yorum olarak eklenir. Botun kendi yaptığı değişiklikler yok sayılır, böylece kendi yorumlarına yanıt vermez.

Kayıt atayan veya yorum yapan kişilerin, Linear kullanıcı kimliği veya Atlassian hesap kimliğiyle **İzin verilen göndericiler** listesinde olması gerekir.

### Linear

1. Bot için bir Linear kullanıcısı oluşturun ve kullanıcı kimliğini kopyalayın. O kullanıcı için kişisel bir **API anahtarı** oluşturun; bot onunla yorum yapar.
2. Linear'ın ayarlarında **Webhook adresi**'ni gösteren, **Issues** ve **Comments** için bir webhook ekleyin ve imzalama gizli anahtarını kopyalayın.
3. Casama'da **Linear**'ı **Botun izleyicideki kullanıcı kimliği**, **API anahtarı** ve **İmzalama gizli anahtarı** ile bağlayın.

### Jira Cloud

1. Bot için bir Atlassian hesabı ve onun için bir API tokenı oluşturun.
2. Casama'da **Jira**'yı **Site adresi (https://…)**, bot hesabının **Hesap e-postası**, **Botun izleyicideki kullanıcı kimliği** olarak hesap kimliği, **API anahtarı** olarak API tokenı ve sizin belirlediğiniz bir **İmzalama gizli anahtarı** ile bağlayın.
3. Jira'nın sistem ayarlarında, kayıt oluşturuldu, kayıt güncellendi ve yorum oluşturuldu olayları için o gizli anahtarla **Webhook adresi**'ne bir webhook ekleyin.

Bot çalışırken kaydın durumunu değiştirmez; işlerin ne durumda olduğunu yorumunda söyler.

Bunun yerine bir botun Linear veya Jira'yı bir araç olarak kullanması için (kayıt arama, yeni kayıt açma) uygulamayı [Uygulamalar ve bağlantılar](/guide/connections) bölümünden bağlayın.

## iMessage

iMessage'ın bot API'si yoktur; bu yüzden işi masaüstü uygulaması aracılığıyla kendi Mac'iniz yapar.

1. Mac'inizde masaüstü uygulamasını açın ve **Botlar için bu bilgisayarı kullan**'ı açın.
2. **Botların yapabilecekleri** altında **Mesajlar (iMessage)**'a izin verin.
3. Mesajlar'ı okuyabilmesi için macOS Sistem Ayarları'nda masaüstü uygulamasına Tam Disk Erişimi verin.
4. Botun **Sohbet uygulamaları** bölümünde **iMessage**'ı bağlayın ve **Mac**'inizi seçin.

Mac'iniz yeni mesajları okur ve yanıtları Mesajlar üzerinden gönderir. Casama yeni mesajları her dakika kontrol eder. İlk kontrol yalnızca bir başlangıç noktası alır, böylece eski mesajlar asla yanıtlanmaz. Yalnızca bire bir mesajlar okunur; grup sohbetlerine dokunulmaz. Onu yalnızca Mac'in sahibi bağlayabilir ve yalnızca o Mac'te izin verilen botlar kullanabilir. Mac'te en son masaüstü uygulaması olduğunda fotoğraflar ve dosyalar her iki yönde de gider; o zamana kadar botun dosyaları bağlantı olarak gelir. Bkz. [Kendi bilgisayarınız](/guide/companion).

## Bir sohbet uygulamasını yönetin

**Sohbet uygulamaları** ekranında:

- Bir sohbet uygulamasını kapatıp açmak için yanındaki anahtarı kullanın.
- **Webhook adresi**'ni görmek, **İzin verilen göndericiler**'i düzenlemek ve **Etkinlik** bölümünü (yanıtlandı, gönderildi, bir rutin başlattı, yok sayıldı veya başarısız oldu) okumak için bir sohbet uygulamasına dokunun. Yok sayılan bir mesajın göndericisini içeri almak için üzerindeki **İzin ver**'e dokunun.
- Kaldırmak için **Bağlantıyı kes**'e dokunun. Kayıtlı giriş bilgileri silinir.

## Sınırlar

- Feishu'nun tek tıklamayla kurulumu yoktur. Slack'te bu yalnızca kendi Slack uygulamasını çalıştıran sunucularda ve şimdilik yalnızca API üzerinden vardır.
- Onay düğmeleri yalnızca Telegram ve Slack'tedir. Başka yerlerde onaylar her zamanki gibi uygulamaya gelir.
- Discord'da bot sıradan mesajları değil, yalnızca eğik çizgi komutunu duyar.
- WhatsApp ve iMessage'da grup sohbetleri desteklenmez.
- iMessage, Mac'inizin açık olmasını ve masaüstü uygulamasının çalışmasını gerektirir.
- Bağdaştırıcılar her sağlayıcının herkese açık dokümantasyonunu izler ve henüz her canlı sağlayıcıya karşı değil, onların yerine geçen test ortamlarına karşı test edilmiştir. Teams ve Discord yalnızca imzalı test istekleriyle test edilmiştir.
- Sunucunuz bir proxy'nin arkasındaysa, imzaların ve webhook adreslerinin herkese açık adresinizi kullanması için `PUBLIC_API_URL` değerini ayarlayın. Bkz. [Yapılandırma](/self-hosting/configuration).

## İlgili

- [Bir botun e-posta adresi](/guide/bot-email)
- [Sohbet](/guide/chat)
- [Rutinler](/guide/routines)
- [Kendi bilgisayarınız](/guide/companion)
- [Otonomi ve onaylar](/guide/autonomy)
- [Ses ve aramalar](/guide/voice)
