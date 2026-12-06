# Kilitli Ekranda botlar

Telefonunuzda bir botla bir şey başlattığınızda ilerlemesi sizi Kilitli Ekrana kadar takip eder (iPhone'da Canlı Etkinlik, Android'de canlı bildirim); böylece telefonu bırakıp yine de nasıl gittiğini görebilirsiniz.

## iPhone: Canlı Etkinlikler

Başlattığınız her çalıştırma bir Canlı Etkinlik alır:

- **Kilitli Ekranda** (ve StandBy'da): bot, gündelik sözcüklerle ne yaptığı ("Web'de arıyor"), ne kadar süredir uğraştığı ve kaç adım attığı. Altında **Durdur** ve **Aç** bulunur.
- **Dynamic Island'da**: botun simgesi ve nasıl gittiğine dair küçük bir işaret, çalışma süresiyle birlikte. Bot, adımı ve düğmeler için dokunup basılı tutun.
- **Onayınız gerekiyor**: etkinlik turuncuya döner ve **İzin ver**, **Reddet** ve **İncele** seçeneklerini sunar. İzin ver ve Reddet, Face ID veya parolanızdan sonra Casama'yı açmadan orada yanıt verir. İncele, isteği tamamını okumanız için Casama'da açar. Yüksek riskli bir istek yalnızca İncele'yi sunar; böylece ayrıntılarını her zaman önce görürsünüz. İsteğin kendi bildirimi yine bir kez titreşir; etkinlik hiçbir zaman ses çıkarmaz.
- **Bitti**: Kilitli Ekranda 15 dakika kalır, sonra kendiliğinden kaybolur. Durdurduğunuz bir çalıştırma hemen kaybolur.

Botun sohbetini açmak için etkinliğe dokunun. **Durdur**, Casama'yı açmadan botu orada durdurur (Face ID gerekmez: durdurmak her zaman güvenlidir). Casama bunu yerinde yapamıyorsa, örneğin telefon yeni yeniden başladığında, açılır ve orada yapar. İzin ver, Reddet ve Durdur için iOS 17 veya sonrası gerekir.

Casama kapalıyken de güncel kalır: sunucu her yeni adımı gönderir (birkaç saniyede en fazla bir) ve bot size ihtiyaç duyduğunda veya bitirdiğinde hemen gönderir. İki dakika boyunca güncelleme gelmezse etkinlik soluklaşır ve **En son durum için Casama'yı açın** der. Casama'yı açtığınızda hâlâ süren çalıştırmalar, iOS'un 8 saat sonra bitirdikleri dahil, etkinliklerini geri alır.

Bu telefonda başlattığınız veya uygulamayı açtığınızda hâlâ süren çalıştırmalar gösterilir. Mac'iniz veya web uygulaması gibi başka bir cihazda başlattığınız çalıştırmalar da öyle: biri başladıktan birkaç saniye sonra sunucu onu telefonunuza da koyar (bkz. [Başka yerde başlattığınız botlar](#bots-you-start-elsewhere)). Rutinler Kilitli Ekranınızı kaplamaz.

### Kapatma

Canlı Etkinlikler bir iPhone ayarıdır: **Ayarlar → Casama → Canlı Etkinlikler**. Kapalıyken uygulama her çalıştırmayı yine Casama içinde gösterir.

## Android: canlı bildirim

Başlattığınız her çalıştırma, bot çalıştığı sürece kalan tek bir bildirim alır:

- **Android 16 ve sonrasında** bir **Canlı Güncelleme** olur: durum çubuğunda çalışma süresini (veya bot sizi beklerken **Sizden yanıt bekliyor**) gösteren bir çip ve bildirim panelinin üstünde ve kilit ekranında bir kart.
- **Eski Android sürümlerinde** veya Casama için Canlı Güncellemeler kapalıyken, bot, adımı ve çalışma süresiyle en üstte kalan sıradan bir bildirimdir. Şimdiye kadarki adımlar için genişletin.
- **Düğmeler:** çalışırken **Durdur** ve **Aç**. Onayınız gerektiğinde: **İzin ver**, **Reddet** ve **İncele** (yüksek riskli bir istek yalnızca İncele'yi sunar). Durdur, İzin ver ve Reddet, telefonun kilidi açıldıktan sonra Casama'yı öne getirmeden çalışır; Casama çalışmıyorsa işlemi bitirebileceğiniz yerde açar.
- **Bitti:** sabitlenmiş olmaktan çıkar ve 15 dakika sonra kendiliğinden temizlenir. Durdurduğunuz bir çalıştırma hemen kaybolur. Kaydırıp kapatırsanız o çalıştırma için bir daha gelmez.

Hiçbir zaman ses çıkarmaz: size haber veren, isteğin kendi bildirimidir. Casama kapalıyken de sunucu sayesinde, iPhone'daki gibi güncel kalır.

**Bot** araç takımı, bir şey çalışırken çalışan botu, adımını ve **Durdur** düğmesini gösterir. Tüm araç takımları için bkz. [Araç takımları ve denetimler](./widgets). Saatte ise bkz. [Apple Watch'ta Casama](./apple-watch) ve [Wear OS'te Casama](./wear-os).

### Kapatma

Bildirime uzun basın veya **Ayarlar → Uygulamalar → Casama → Bildirimler** bölümüne gidin: bu bildirimleri gizlemek için **Çalışan botlar**'ı kapatın ya da sıradan bildirimleri korumak için Canlı Güncellemeler'i kapatın.

## Başka yerde başlattığınız botlar

Mac'inizde, web uygulamasında veya başka bir telefonda bir bot başlatın; birkaç saniye sonra aynı güncellemeler ve aynı Bitti durumuyla bu telefonun Kilitli Ekranında da görünür. Çalıştırmayı zaten gösteren bir telefon ikinci bir tane almaz. iPhone'da bunun için iOS 17.2 veya sonrası gerekir.

Diğer cihazlardaki çalıştırmaları bu telefondan uzak tutmak için Casama'da **Ayarlar → Uygulama → Başka yerde başlattığınız botlar** seçeneğini kapatın. Bu telefonda başlattığınız çalıştırmalar yine görünür. Bir telefonu paylaşıyorsanız, o telefonda en son kim oturum açtıysa onu takip eder ve oturumu kapattığınızda durur.

## Kilitli Ekranda neler görünür

İki telefonda da: botun adı, genel sözcüklerle adımı ve süreler. Neyi aradığı, dosya adları, siteler, mesajlar veya bir isteğin ne hakkında olduğu asla görünmez: bunlar uygulamada kalır. **Gizli Bildirimler** açık olan kendi sunucunuzda botun adı veya adımı bile sunucunuzdan çıkmaz (bkz. [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access#notifications)).
