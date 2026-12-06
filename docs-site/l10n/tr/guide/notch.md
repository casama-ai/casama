# Çentikte ve menü çubuğunda botlar

Mac'te Casama, önde hangi uygulama olursa olsun, ekranın üstünden sizi haberdar eder: bir botun ilerlemesi kameranın çevresinde (çentikte) ve menü çubuğunda görünür. Casama'nın penceresini açmadan bir isteği yanıtlayabilir, bir botu durdurabilir veya bir bota bir şey sorabilirsiniz.

## Pencereyi kapatma

Casama'nın penceresini kapatmak uygulamayı menü çubuğunda çalışır hâlde tutar; böylece botlarınız size yine ulaşabilir. **Cmd+Q** uygulamadan çıkar. Pencereyi geri getirmek için Dock simgesine, menü çubuğu simgesine veya çentiğe tıklayın.

## Çentik

Bir bot sizin başlattığınız bir iş üzerinde çalışırken çentik büyüyerek botun simgesini ve küçük bir göstergeyi gösterir. Listeyi açmak için üzerine gelin (veya tıklayın):

- **Çalışıyor:** bot, gündelik sözcüklerle ne yaptığı ("Web'de arıyor"), ne kadar süredir uğraştığı ve **Durdur**.
- **Onayınız gerekiyor:** önde başka bir uygulama olsa bile çentik kendiliğinden açılır ve botun ne yapmak istediğini gösterir. **İzin ver** ve **Reddet** orada yanıt verir; yüksek riskli bir istek, önce tamamını okumanız için **Aç** seçeneğini de sunar. Tıklama olmadan hiçbir şey yanıtlanmaz.
- **Devralmanızı istiyor:** **Aç** sizi botun bilgisayarına götürür.
- **Bitti:** iki saniye görünür, ardından çentik dinlenme hâline döner.

Çentik, bir ekip arkadaşınızın rutini gibi başkasının çalıştırmasından size sorulan istekleri de gösterir.

### Çentikten sorun

Çentiği açın ve **Bir bota sorun…** alanına yazın. Mesaj en son sorduğunuz bota gider (yanındaki menüden başkasını seçin), çentik kapanır ve çalıştırma diğerleri gibi çentikte görünür. Bota ulaşılamazsa Casama'nın penceresi mesajınızla açılır.

Dosyalar hakkında bir bota sormak için onları çentiğe sürükleyin: **Bir bota sormak için bırakın**, dosyalar ekli olarak Hızlı soru'yu açar.

### Çentikte sesli arama

Bir botla sesli aramadayken çentik bunu gösterir: botun simgesi, konuşan kişiyle birlikte hareket eden bir ses düzeyi göstergesi ve aramanın ne kadar sürdüğü. **Sessize al** (veya **Sesi aç**) ve **Kapat** için üzerine gelin; bunlar arama ekranının düğmeleriyle aynı işi yapar. Aramayı kapatmak, her zamanki gibi dökümü sohbete kaydeder. Arama penceresini geri getirmek için botun adına tıklayın.

### Çentiği olmayan Mac'ler

Çentiği olmayan bir Mac'te veya harici bir ekranda, bir bot çalışırken ekranın üstünde onun yerine küçük bir hap belirir ve hiçbir şey olmadığında ekrandan kalkar.

## Menü çubuğu

Menü çubuğundaki Casama simgesinde, bir şey size ihtiyaç duyduğunda bir nokta bulunur. Aynı liste ile birlikte **Hızlı soru…**, **Casama'yı aç**, **Ayarlar…** ve **Çık** için tıklayın.

## Windows ve Linux: sistem tepsisi

Windows ve Linux'ta çentik yoktur; bu yüzden sistem tepsisindeki Casama simgesi aynı listeyi taşır. Çalışan her botu ve ne yaptığını aynı düğmelerle görmek için tıklayın: çalışırken **Durdur**, onay istediğinde **İzin ver** ve **Reddet** ile **Aç**. Başkasının çalıştırmasından (bir ekip arkadaşınızın rutini) size sorulan istekler de burada görünür. İpucu en önemli olanı söyler ve Linux'ta botun adı (veya **Sizden yanıt bekliyor**) simgenin yanında görünür. **Casama'yı Aç** ve **Hızlı sor…** en altta yer alır.

GNOME'da simgenin yer alacağı bir sistem tepsisi gerekir. Ubuntu bunu, kapalı olabilen **Ubuntu AppIndicators** uzantısı olarak sunar: Uzantılar uygulamasında açın veya `gnome-extensions enable ubuntu-appindicators@ubuntu.com` komutunu çalıştırın. Standart GNOME (Fedora ve diğerleri) için AppIndicator and KStatusNotifierItem Support uzantısı gerekir. Sistem tepsisi yoksa uygulamanın kenar çubuğundaki **Sizden yanıt bekliyor** aynı listeyi içerir.

## Ayarlar

**Ayarlar → Uygulama** altında, **Oturum açılınca aç**'ın yanında:

| Ayar | Ne yapar |
|---|---|
| **Botları çentikte göster** | Yalnızca menü çubuğu simgesini tutmak için çentiği kapatın. Varsayılan olarak açıktır |
| **Üzerine gelince çentiği aç** | Kapalı: açmak için çentiğe tıklayın. Varsayılan olarak açıktır |

## Gizlilik

- Çentik ekran görüntülerinde, ekran kayıtlarında veya ekran paylaşımında asla görünmez; böylece ekranınıza bakan bir bot kendi isteğini oradan okumaz.
- Yeni izin gerektirmez: erişilebilirlik erişimi, ekran kaydı veya giriş izleme gerekmez.
- Yalnızca tıklamalarla işlem yapar. Diğer uygulamalar düğmelerine basamaz.

## Erişilebilirlik

VoiceOver her satırı (bot, ne yaptığı, ne kadar süredir) ve her düğmeyi okur. **Hareketi Azalt** açıkken hiçbir şey titreşmez; çentik yaylanma yerine kısa bir solmayla açılıp kapanır.
