# Grok Bot'tan Casama'ya geçiş

Bu rehber Grok Bot'un kavramlarını Casama'nınkilerle eşleştirir ve Bot'larınızı taşıma adımlarını anlatır. En hızlı yol, her Bot'un kurulumunu Casama'ya yapıştırmaktır: adı, talimatları, zamanlamaları, becerileri ve uygulamaları aktarılır; siz de uygulamalarında yeniden oturum açarsınız. Bir Bot'u elle de yeniden kurabilirsiniz.

Casama'nın xAI veya Grok Bot ile bir bağlantısı yoktur. Grok Bot, sahibinin ticari markasıdır.

## Neyin neye karşılık geldiği

| Grok Bot'ta | Casama'da | Okuyun |
| --- | --- | --- |
| Bir Bot | Kendi talimatları, modeli, hafızası, becerileri, rutinleri ve bilgisayarı olan bir bot | [Botlar ve modeller](/guide/bots) |
| Tüm Bot'larınızın paylaştığı tek bir bulut bilgisayarı | Her bot için yalıtılmış bir Linux bilgisayarı | [Bilgisayarlar](/guide/computers) |
| Zamanlamalar ve olaylar | Rutinler: bir kez, yinelenen, toplantılar, mesajlar, GitHub veya bir webhook | [Rutinler ve tetikleyiciler](/guide/routines) |
| Şablonlar ve şablon pazarı | Açık galeri, ayrıca Şablon olarak paylaş ve Bot içe aktar | [Şablonlar, paylaşma ve içe aktarma](/guide/sharing) |
| Slack veya Teams'te ekip Bot'ları | Bir bota bağlı sohbet uygulamaları ve kişiler için çalışma alanları | [Sohbet uygulamaları](/guide/chat-apps), [Çalışma alanları ve ekipler](/guide/workspaces) |
| Bir kez kaydettiğiniz bir iş akışı | Göstererek öğretme: işi botun bilgisayarında kaydedin, bir beceriye dönüşsün | [Göstererek öğretme](/guide/teach) |
| "Önce sor" kuralları | Bir botun otonomi düzeyi ve eylem kuralları | [Otonomi ve onaylar](/guide/autonomy) |
| Haftalık kullanım havuzu, ardından token maliyetiyle faturalandırma | Casama Cloud'da çalıştırma ve gün başına bütçeli krediler ya da kendi sunucunuzda kendi model anahtarlarınız | [Kullanım, bütçeler ve planlar](/guide/usage) |

## Başlamadan önce

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Casama'nın nerede çalışacağını seçin.** Casama Cloud'un ücretsiz bir planı vardır ve botlar Casama'nın seçtiği modellerde çalışır. Kendi sunucunuzda kendi model anahtarınızı getirirsiniz ve herhangi bir sağlayıcıyı, bir ChatGPT planını veya yerel modelleri kullanabilirsiniz. Bkz. [kendi sunucunuzda barındırma](/self-hosting/) ve [fiyatlandırma](https://casama.ai/pricing).
2. **Her Bot'un sahip olduklarını toplayın.** Grok Bot'tan her Bot'un talimatlarını, zamanlamalarını, kullandığı uygulamaları ve yanıt verdiği kanalları not edin. Bir Bot'u şablon olarak paylaştıysanız yapılandırması şablon bağlantısındadır.
3. **Kopyaladıklarınızdan gizli bilgileri çıkarın.** Anahtarları veya parolaları talimatlara yapıştırmayın. Casama kimlik bilgilerini ayrı saklar ve bunlar asla bir şablonun içinde taşınmaz.

## Bir Bot'un kurulumunu yapıştırın

1. Casama'da **Ekle**'yi, ardından **Bir aracı içe aktar**'ı, sonra **Bir botun kurulumunu yapıştır**'ı seçin ve **Grok Bot**'u seçin.
2. İstemi **Kopyala** ile alın ve Grok Bot'unuza gönderin. Bot kurulumunu sabit bir biçimde yanıtlar.
3. Yanıtın tamamını Casama'ya yapıştırın ve **İleri**'yi seçin.
4. Adı, talimatları, rutinleri, becerileri ve hafıza kayıtlarını gözden geçirin, istemediklerinizin işaretini kaldırın ve içe aktarın.

Zamanlamalar rutinlere dönüşür. Olaylar aktarılmaz; her biri için en yakın Casama tetikleyicisini belirten bir not eklenir. Anahtar veya parolaya benzeyen satırlar kaldırılır. Biçim ve neyin neye dönüştüğü için bkz. [Bir botun kurulumunu yapıştırma](/guide/sharing#paste-a-bot-s-setup).

Bot'unuz bu biçimde yanıt vermezse bunun yerine Grok Bot'taki talimatlarını yapıştırın: bunlar yeni botun talimatları olur.

## Botları elle kurma

1. Kenar çubuğunda **Ekle**'yi, ardından **Yeni bot**'u seçin.
2. **Karakter** altında bir başlangıç noktası seçin veya **Boş** olarak bırakın, ardından Grok Bot talimatlarını **Talimatlar**'a yapıştırın. Galeride yaygın işler için [başlangıç botları](https://gallery.casama.ai/#bot) bulunur.
3. Bir ad verin; kendi sunucunuzda **Gelişmiş** altında bir model anahtarı ve model seçin.
4. Harekete geçmeden önce ne sıklıkla soracağını ayarlayın. Yeni botlar **Riskli eylemler için sor** ile başlar.

Temel fark: her botun kendi bilgisayarı vardır. Grok Bot'ta bir kişinin tüm Bot'ları tek bir bilgisayarı, tek bir dosya kümesini ve oturumları paylaşır. Casama'da bir botun bilgisayarı, dosyaları ve oturumları o bota aittir; onu canlı izleyebilir ve devralabilirsiniz. Bir çalışma alanında kendi bilgisayarı olmayan botlar, çalışma alanı başına bir tane olan ekip bilgisayarını kullanır. Bkz. [Bilgisayarlar](/guide/computers).

Her bot için profilinde çalıştırma ve gün başına bir maliyet sınırı belirleyebilirsiniz. Bkz. [Botlar ve modeller](/guide/bots#budgets-and-run-limits).

## Zamanlamalar ve olaylar rutinlere dönüşür

Sohbette bota sorun ("Her hafta içi saat 9:00'da gelen kutumu özetle") ve rutini kendisi oluştursun ya da botun profilini, ardından **Rutinler**'i, sonra **Yeni rutin**'i açın.

- Bir zamanlama **Yinelenen** olur, tek seferlik bir zaman için **Bir kez** olur.
- Bir olay **Toplantılar** veya **Mesajlar** olur ya da **Gelişmiş** altında bir webhook veya GitHub tetikleyicisi olur.
- Bir rutini belirli bir tarihte veya birkaç çalıştırmadan sonra bitecek şekilde ayarlayabilirsiniz.

Casama her Grok Bot olay türü için birebir karşılık vaat etmez. Her birini [Rutinler ve tetikleyiciler](/guide/routines) bölümündeki tetikleyici listesiyle karşılaştırın. Galeride sabah planı veya haftalık değerlendirme gibi rutin [fikirleri](https://gallery.casama.ai/#routine) bulunur.

## Şablonlar galeriye dönüşür

Grok Bot bir Bot'u, başkasının kopya olarak eklediği bir bağlantıyla paylaşır. Casama da aynısını **Bot profili**, ardından **Gelişmiş**, sonra **Şablon olarak paylaş** ile yapar: bir dosya kaydedin veya 30 gün geçerli bir bağlantı kopyalayın. Alıcılar neyin geldiğini görür, ardından içe aktarır. Anahtarlar ve oturumlar asla şablonla gelmez.

Bunun yerine hazır bir bot, rutin, beceri veya uygulamayla başlamak için [galeriye](https://gallery.casama.ai) göz atın. Grok Bot şablonlarının karşılıkları [Grok Bot şablonları ve Casama karşılıkları](https://casama.ai/compare/grok-bot-templates) sayfasında listelenir.

## Slack veya Teams'teki ekip Bot'ları sohbet uygulamalarına dönüşür

Casama'da bir sohbet uygulaması bir botu tek bir mesajlaşma aracına bağlar: Telegram, e-posta, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams veya Discord.

1. Botu açın, ardından **Bot profili**, **Gelişmiş**, **Sohbet uygulamaları**, **Bir sohbet uygulaması bağla**.
2. Slack veya Microsoft Teams'i seçin ve Slack uygulamanızdan veya Azure botunuzdan kimlik bilgilerini yapıştırın. Sohbet uygulaması, araca geri yapıştırmanız için bir webhook adresi gösterir.
3. **İzin verilen gönderenler** altında botla konuşabilecek kişileri ekleyin. Siz ekleyene kadar kimseye yanıt vermez.

Casama sizin için kurmadığından Slack veya Teams uygulamasını kendiniz oluşturursunuz. Her yazışma, çalışma alanındaki kişilerin Casama uygulamasında da gördüğü tek bir sohbet olur. Birkaç kişinin Casama içinde bir botu paylaşması için onları bir [çalışma alanına](/guide/workspaces) davet edin: varsayılan olarak oradaki herkes bir botla sohbet edebilir ve bir botu seçtiğiniz kişilere özel yapabilirsiniz. Roller Sahip, Yönetici ve Üye'dir. Birkaç botu tek bir [grup sohbetine](/guide/group-chats) de koyabilirsiniz.

## Kaydedilen iş akışları öğretmeye dönüşür

Grok Bot bir iş akışını tek bir kayıttan öğrenebilir. Casama da masaüstü bilgisayarı olan bir botta bunu yapabilir:

1. Botun bilgisayarını, ardından **Canlı görünümü aç**'ı, sonra **Kontrolü al**'ı açın.
2. **Diğer**'i, ardından **Bir görev öğret**'i açın ve görevi bir kez yapın. Hassas olan her şeyi gizli olarak işaretleyin.
3. **Durdur**'a dokunun. Bot adımlarınızdan bir beceri taslağı hazırlar; siz de onu gözden geçirir, kaydeder ve denersiniz.

Adımları model olmadan çalışan bir tekrar oynatma olarak da kaydedebilirsiniz. Bkz. [Göstererek öğretme](/guide/teach).

## Bir Bot'un e-posta adresi bir botun e-posta adresine dönüşür

Grok Bot her hesaba, tüm Bot'larının paylaştığı tek bir adres verir. Casama ise her bota kendi adresini verir: botu açın, ardından **Bot profili** → **E-posta adresi**'ne gidin ve bir ad seçin. Sizden gelen posta, botun yanıtladığı bir sohbet mesajı olarak gelir; yabancılardan gelen posta saklanır ama hiçbir şey başlatmaz. Artı işaretli adresler (`ada+shop@`) her işe kendi kanalını verir ve rutinler bu adresleri takip edebilir. Ayrıntılar için [Bir botun e-posta adresi](/guide/bot-email) sayfasına bakın.

## Neler farklı

- **Modeller.** Casama Cloud'da modeli Casama seçer. Kendi sunucunuzda ise bot başına siz seçersiniz.
- **Barındırma.** Grok Bot yalnızca xAI'ın bulutunda çalışır. Casama ise Casama Cloud'da ya da kendi bilgisayarınızda veya sunucunuzda çalışır (kişisel kullanım için ücretsiz; işletmeler için ücretli lisans).
- **Harcama.** Casama her yanıtın maliyetini gösterir ve bir çalıştırma bütçesine ulaştığında durur.
- **Olgunluk.** Casama yenidir ve Grok Bot'tan daha küçük bir topluluğu vardır.

## Sonraki adımlar

- Yan yana fiyatlar: [Grok Bot fiyatlandırması](https://casama.ai/compare/grok-bot-pricing) ve [Grok Bot ücretsiz mi?](https://casama.ai/compare/is-grok-bot-free)
- Tam karşılaştırma: [Casama ve Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
