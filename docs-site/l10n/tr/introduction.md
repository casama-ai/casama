---
description: "Casama nedir: kendi yalıtılmış Linux bilgisayarları, hafızaları ve zamanlamaları olan, riskli her şeyden önce soran açık kaynaklı yapay zeka ekip arkadaşları (botlar)."
---

# Casama nedir

Casama size sohbeti kapattıktan sonra da çalışmaya devam eden, bot adı verilen yapay zeka ekip arkadaşları sunar. Her botun kendi talimatları, hafızası, becerileri ve yalıtılmış bir Linux bilgisayarı vardır. Araştırabilir, yazabilir, kod yazabilir, web'de gezinebilir ve görevleri bir zamanlamayla çalıştırabilir; riskli bir şey yapmadan önce de sorar. Casama Cloud'da kullanın ya da kendi model anahtarlarınızla kendi bilgisayarınızda veya sunucunuzda çalıştırın; botlarınıza her platformdaki uygulamalardan, terminalden, sohbet uygulamalarından veya yapay zeka kodlama araçlarınızdan ulaşın.

Bu sayfa temel fikirleri açıklar. Denemek için [Hızlı başlangıç](/quick-start) bölümüne gidin veya [aranabilir tam özellik dizinine](https://casama.ai/features) göz atın.

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## Temel fikirler

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Çalışma alanları

Bir **çalışma alanı** botlarınızı, sohbetlerinizi, bağlantılarınızı ve model anahtarlarınızı barındırır. Biri kişisel, biri ekibiniz için olmak üzere birkaçına üye olabilirsiniz. Bir çalışma alanındaki herkesin neleri değiştirebileceğini belirleyen bir rolü (sahip, yönetici veya üye) vardır. Bkz. [Çalışma alanları ve ekipler](/guide/workspaces).

### Botlar

**Bot**, şunlara sahip bir ekip arkadaşıdır:

- **Talimatlar**: kim olduğu ve nasıl çalıştığı; sizin yazdığınız, bir karakterden başlatılan veya kısa bir kurulum görüşmesinde botun kendisinin önerdiği.
- **Bir model**: anahtarınız olan herhangi bir model (yerel bir model veya ChatGPT planı dahil); biri kullanılamazsa yedeklerle. Casama Cloud'da modeli Casama seçer.
- **Hafıza**: çalışırken kaydettiği ve sonraki sohbetlerde hatırladığı bilgiler ve tercihler.
- **Beceriler**: sık yaptığı görevler için ilgili olduğunda yüklenen, yeniden kullanılabilir talimatlar.
- **Bir bilgisayar**: dosyalar, kod ve web için kendi yalıtılmış makinesi.
- **Sınırlar**: bir otonomi düzeyi, bütçeler ve kullanabileceği araçlar.

Bkz. [Botlar ve modeller](/guide/bots).

### Sohbetler ve çalıştırmalar

Bir botla bir **sohbette** konuşursunuz. Her botun sizinle **Genel** adlı bir ana sohbeti vardır; kısa sorular, sabah özetleri, rutin sonuçları ve önerileri buraya düşer. Daha büyük işler kendi **konularını** alır; bunlar bittiğinde Genel'e tek satırlık bir sonuç yazar. Bkz. [Bir botla sohbet etme](/guide/chat).

Bir bot bir mesajdan, bir zamanlamadan veya bir webhook'tan gelen bir iş üzerinde her çalıştığında bir **çalıştırma** başlatır. Çalıştırma bir adımlar dizisidir: model düşünür, araçları çağırır, sonuçları okur ve yanıt verir. Her adım çalıştırmanın zaman çizelgesine kaydedilir; böylece botun ne yaptığını, neye mal olduğunu ve nedenini görebilirsiniz. Çalıştırmalar yeniden başlatmalardan etkilenmez: sunucu bir çalıştırmanın ortasında durursa çalıştırma son biten adımından devam eder.

### Araçlar ve risk

Botlar **araçlar** aracılığıyla hareket eder: kabuk komutları, dosyalar, tarayıcı, hafıza, uygulama bağlantıları, MCP sunucuları ve daha fazlası. Her aracın bir risk düzeyi (düşük, orta veya yüksek) vardır. Botun **otonomi** ayarı hangi eylemleri kendi başına yapacağına ve hangilerinin **onayınızı** bekleyeceğine karar verir. Onaylar size uygulamada, anlık bildirimle ve Telegram ile Slack'te sohbetteki düğmeler olarak ulaşır. Bkz. [Otonomi ve onaylar](/guide/autonomy).

### Bilgisayarlar

Her bot bir **bilgisayarda** çalışır: kabuk, dosyalar ve tarayıcı içeren, isteğe bağlı olarak tam bir masaüstü sunan yalıtılmış bir Linux makinesi. Bilgisayarlar boştayken uyur ve her şey yerinde olarak uyanır. Birini canlı izleyebilir, kontrolü alabilir ve yıkıcı bir komuttan önce alınmış bir kontrol noktasını geri yükleyebilirsiniz. Botlar siz izlerken telefonunuzda, Mac'inizde veya Linux bilgisayarınızda doğrudan Casama uygulamasının içinde de web'de gezinebilir ya da masaüstü uygulaması aracılığıyla kendi bilgisayarınızda çalışabilir. Bkz. [Bilgisayarlar](/guide/computers), [Uygulama içi tarayıcı](/guide/in-app-browser) ve [Kendi bilgisayarınız](/guide/companion).

### Rutinler ve bilgilendirmeler

Bir **rutin** sizsiz bir çalıştırma başlatır: bir zamanlamayla, bir webhook geldiğinde, bir toplantıdan önce veya sonra, bir mesaj geldiğinde ya da telefonunuz bir yere vardığınızı söylediğinde. Bir rutin bir tarihte veya belirli sayıda çalıştırmadan sonra durabilir.

**Bilgilendirmeler** bir botun ilk adımı atmasını sağlar. Sabah özeti gönderir, gün içinde bağlı postanıza ve takviminize göz atar ve yapabileceklerini **Yap** ve **Şimdi değil** düğmeleriyle öneriler olarak sunar. İlk botunuzda bunlar açıktır ve acil olmayan bildirimler sessiz saatlerin (varsayılan olarak 22:00 ile 07:00 arası) bitmesini bekler. Bkz. [Rutinler ve tetikleyiciler](/guide/routines) ve [Bildirimler ve dikkat](/guide/attention).

### Kitaplık ve projeler

Bir botun size teslim ettiği her şey (siteler ve oyunlar, raporlar, belgeler, resimler, videolar ve sesler gibi) sürümler, arama ve paylaşım bağlantılarıyla **Kitaplık**'ta saklanır. Bir **proje** bir işi bir arada tutar: sohbetini, planını, yapılacaklarını ve onun için yapılanları. Kitaplık'taki bir site, Casama'nın site alan adında veya kendi alan adınızda, kendi adresinde web'e çıkabilir. Bkz. [Kitaplık](/guide/library), [Projeler ve talepler](/guide/projects) ve [Siteler ve alan adları](/guide/sites-and-domains).

### Uygulamadan uzaktayken

Bir botun ne yaptığını bilmek için Casama'nın penceresinin önünüzde olması gerekmez. Bir yanıt hazır olduğunda anlık bildirim size haber verir. Çalışan bir bot Mac'inizin çentiğinde ve menü çubuğunda, telefonunuzun Kilitli Ekranında ise bir Canlı Etkinlik veya Android canlı bildirimi olarak görünür; orada onu durdurabilir veya bir isteği yanıtlayabilirsiniz. Chrome için Casama botlarınızı bulunduğunuz sayfaya getirir. Bkz. [Bildirimler ve dikkat](/guide/attention), [Çentikte ve menü çubuğunda botlar](/guide/notch), [Kilitli Ekranda botlar](/guide/lock-screen) ve [Chrome için Casama](/guide/chrome).

### Bağlantılar

**Bağlantılar** bir botun diğer araçlarınızı kullanmasını sağlar: GitHub, Notion, Slack ve Google gibi yerleşik uygulamalar, toplantı notu uygulamaları, herhangi bir MCP sunucusu, eklentiler, sohbet uygulamaları, parola yöneticileri ve cihazlarınız. Gizli bilgiler bir kasada saklanır ve modele asla gösterilmez. Bkz. [Uygulamalar ve bağlantılar](/guide/connections).

## Casama'yı çalıştırmanın yolları

| Seçenek | Nedir |
| --- | --- |
| **Kendi sunucunuzda** | Kendi bilgisayarınızda veya sunucunuzda tüm altyapı. Tek bir kişinin kişisel kullanımı için ücretsiz; işletme kullanımı için ücretli lisans. Motor kapalı kaynaktır ve imzalı container imajları olarak kurulur. Bkz. [Kendi sunucunuzda barındırma](/self-hosting/). |
| **Casama Cloud** | [casama.ai](https://casama.ai) adresindeki barındırılan hizmet. Ücretsiz bir plan, ardından kredilerden ödenen Plus (ayda $15), Pro ($49) ve Max ($99). İsteğe bağlıdır. Bkz. [Kullanım, bütçeler ve planlar](/guide/usage). |
| **Casama Link** | Kendi sunucunuzu bir Casama Cloud hesabına bağlar. Ücretsiz: telefonunuzun alan adı veya açık port olmadan ulaşabileceği `https://k7qm2xfd9abc.casama.link` gibi bir adres, QR kodu tarayarak oturum açma ve mağaza uygulamalarında bildirimler. Ücretli: sunucunuz için Casama Cloud'un bilgisayarları ve model kredileri. Bkz. [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) ve [Casama Link](/guide/casama-link). |

## Nerede kullanırsınız

- iOS, iPadOS, Android, macOS, Windows, Linux ve web için **uygulamalar**.
- Terminal ve betikler için **`casama` CLI**. Bkz. [CLI](/develop/cli).
- **Sohbet uygulamaları**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, e-posta ve SMS. Bir bota bir Linear veya Jira issue'su atayın, üzerinde çalışsın. Bkz. [Sohbet uygulamaları](/guide/chat-apps).
- **Ses**: uygulamada canlı aramalar ve telefon aramaları. Bkz. [Ses ve aramalar](/guide/voice).
- MCP üzerinden **yapay zeka uygulamaları ve kodlama araçları**. Bkz. [Yapay zeka uygulamalarını bağlayın](/guide/mcp).
- Kendi yazılımınız için **HTTP API** ve **Dart SDK**. Bkz. [HTTP API](/develop/api).

## Parçalar nasıl birleşir

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- **API** istekleri karşılar, kim olduğunuzu kontrol eder ve işleri sıraya koyar.
- **Worker** botları çalıştırır: modelleri çağırır, araçları çalıştırır ve her adımı kaydeder. Çalıştırmalar kalıcıdır; bu yüzden bir çökme son biten adımdan devam eder.
- **Postgres** her şeyi saklar; her tabloda satır düzeyinde güvenlik vardır, böylece bir çalışma alanı başka birinin verilerini asla okuyamaz. Canlı güncellemeler uygulamalara Realtime üzerinden ulaşır.
- **Sandbox supervisor** bilgisayarları başlatır ve durdurur. Docker'a (veya başka bir bilgisayar sağlayıcısına) erişimi olan tek parçadır. Bilgisayarlar internete yalnızca özel ve bulut meta veri adreslerini engelleyen bir çıkış proxy'si üzerinden ulaşır.

Bütün resim için bkz. [Casama nasıl yapıldı](/develop/architecture).

## Açık kaynak

Casama açık kaynaktır. Casama'nın uygulamaları, `computerd`, SDK'ları, CLI'si ve MCP sunucusu açık kaynaktır (AGPL-3.0 ve Apache-2.0); bir botun neler yapabileceğine karar veren her şey de öyle: güvenlik kuralları, botun bilgisayarı ve ağ koruması. Casama Cloud, açık kaynak olmayan Casama Engine üzerinde çalışır. Kod [GitHub](https://github.com/casama-ai/casama) üzerindedir ve katkılarınızı bekliyoruz.

## İlgili

- [Hızlı başlangıç](/quick-start)
- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Casama'ya katkıda bulunun](/develop/contributing)
- [SSS](/faq)
