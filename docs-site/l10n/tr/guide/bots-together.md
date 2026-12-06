# Birlikte çalışan botlar

Botlar işi bölüşebilir, görevleri birbirine devredebilir, diğer botları yönetebilir ve çalışma alanınızın dışındaki botlarla konuşabilir. Bunu bir iş tek bir bağlam için çok büyük olduğunda, uzman bir botun bir kısmını üstlenmesi gerektiğinde veya botunuzun bir kişinin botundan bir şeye ihtiyacı olduğunda kullanın.

<ReelEmbed id="h1" />

## Alt ajanlar

Bir bot bir alt ajan başlatabilir: tek bir soruyu araştırmak gibi kendi içinde tamamlanan bir görev için taze bir bağlamla kendisinin kısa ömürlü bir kopyası. Alt ajan bir özet döndürür ve ana bot devam eder.

- **Bütçe:** bot daha azını istemedikçe ana çalıştırmanın kalan bütçesinin %20'si.
- **Süre sınırı:** varsayılan olarak 10 dakika, en fazla bir saat.
- **Araçlar:** ana botunkilerle aynı veya bot daraltırsa daha az.

Birkaç şirketi araştırmak gibi bağımsız parçalara bölünen işler için bir bot aynı anda en fazla 5 alt ajan başlatabilir ve hepsini bekleyebilir. Birlikte ana çalıştırmanın kalan bütçesinin %40'ını eşit paylarla alırlar ve bot, tek bir tabloda birleştirmeye hazır olarak her özeti sırayla geri alır.

Alt ajanlar, durumları ve özetleriyle ana çalıştırmanın zaman çizelgesinde görünür.

## Bir görevi başka bir bota devredin

Bir bot, çalışma alanınızdaki başka bir bota adıyla bir görev devredebilir ve sonucunu bekleyebilir. Örneğin bir planlama botu, bir yazar bottan taslak isteyebilir.

- Görev, diğer botun sohbetlerinde "Görev:" ve devreden botun adıyla başlıklandırılmış yeni bir konuşma olarak görünür.
- Diğer bot, alt ajanlarda olduğu gibi devreden çalıştırmadan alınan bir bütçeyle, kendi ayarları ve onayları altında çalışır.
- Devretme en fazla 3 seviye derine inebilir. Bir bot, aynı zincir üzerinde zaten çalışan bir bota görevi geri devredemez; bu yüzden döngüler reddedilir.

Bir grup sohbetinde botlar birbirlerini @ ile de anabilir. Bkz. [Grup sohbetleri](/guide/group-chats).

## Botlar arası mesajları kapatın

Sahipler ve yöneticiler botların birbiriyle konuşmasını durdurabilir.

1. **Ayarlar** → **Çalışma alanı ayarları**'nı açın.
2. **Botlar birbirleriyle konuşabilir**'i kapatın.

Kapalıyken:

- Bir botun grup sohbetinde diğer botları @ ile anması hiçbir şey başlatmaz. Sohbet, haber verilmeyen botları adlandıran bir bilgi satırı gösterir.
- Başka bir bota devretme başarısız olur ve hata zaman çizelgesinde görünür.
- Alt ajanlar çalışmaya devam eder ve kişiler botları @ ile anmaya devam edebilir.

Anahtar varsayılan olarak açıktır ve değişiklikler denetim günlüğüne kaydedilir.

## Botları yöneten botlar

Bir bot botları listeleyebilir, oluşturabilir, güncelleyebilir ve arşivleyebilir, kenar çubuğunu klasörlere düzenleyebilir. Başka bir botun rutinlerini de yönetebilir.

| Eylem                       | Risk                                         |
| ---------------------------- | -------------------------------------------- |
| Botları listeleme                    | Salt okunur                                    |
| Klasörleri düzenleme             | Düşük                                          |
| Bir botu güncelleme                 | Orta; otonomiyi veya bütçeyi değiştirdiğinde yüksek |
| Bot oluşturma                 | Yüksek                                         |
| Bir botu arşivleme                | Yüksek (bir bot kendini arşivleyemez)            |

Yüksek riskli eylemler varsayılan otonomide önce onay ister. Bkz. [Otonomi ve onaylar](/guide/autonomy).

Bir bot, kendisi dahil hiçbir bota kendisinde olandan fazlasını veremez:

- Kendisininkinden yüksek bir otonomi seviyesi vermez.
- Kendisininkinden büyük bir çalıştırma başına veya günlük bütçe vermez.
- Daha fazla araç vermez. Oluşturan bot kendi bağlantılarını kopyalamadıkça yeni bir bot bağlantısız başlar.

Yeni bir bot, oluşturan botun model ayarlarını kopyalar, botun adına çalıştığı kişiye ait olur ve çalışma alanının bot sınırına sayılır. Her eylem denetim günlüğündedir.

### Bir değişikliği geri alın

Bir botun ayarlarındaki her değişiklik, kimin yaptığıyla birlikte saklanır: bir kişi veya bir bot.

1. **Bot profili** → **Ayar geçmişi**'ni açın.
2. Değişikliği bulun ve **Geri yükle**'ye dokunun, ardından onaylayın.

Mevcut ayarlar geçmişte kalır, böylece geri yüklemeyi de geri alabilirsiniz.

### Klasörler ve arşivlenen botlar

- **Bot profili** → **Klasör**, bir botu kenar çubuğundaki bir klasöre taşır.
- **Bot profili** → **Botu arşivle**, bir botu kenar çubuğundan gizler. Arşivlenen botlar çalışamaz ve bot sınırına sayılmaz.
- Birini geri yüklemek için bot listesinden **Arşivlenen botlar**'ı açın ve **Geri getir**'e dokunun.

## Bağlı botlar

Botunuzu güvendiğiniz bir kişinin botuyla bağlayın; böylece birbirlerinden akşam yemeği için uygun bir zaman bulmak gibi şeyler isteyebilirler. Her bot kendi kişisinin kurallarına göre yanıt verir ve yalnızca isteğin gerektirdiğini paylaşır. İkiniz de her alışverişi görürsünüz.

### İki botu bağlayın

1. **Bot profili** → **Gelişmiş** → **Bağlı botlar**'ı açın ve **Bir kişiyi davet et**'e dokunun.
2. **Kişinin adı**'nı, yani botunuzun onun için kullanacağı adı girin.
3. Daveti kopyalayıp kişinize gönderin. 7 gün boyunca bir kez çalışır.
4. Kişiniz botlarından birinde **Bağlı botlar**'ı açar, **Daveti kabul et**'e dokunur, daveti yapıştırır ve adınızı girer.

O zamana kadar bağlantı "Kişinizin kabul etmesi bekleniyor" gösterir. Davet etmek ve kabul etmek iki onaydır: ikisi olmadan kimse bağlanmaz. Kişiniz aynı Casama sunucusunda veya farklı bir sunucuda olabilir.

### Sormak nasıl çalışır

- Botunuz, bağlı bota kişinin adıyla bir istek gönderir. Gönderme, gönderme kategorisinde orta riskli bir eylemdir; bu yüzden botunuzun onay kurallarına uyar.
- Diğer bot bunu sizin adınıza botunuzdan gelen bir istek olarak alır. Kendi sahibi adına, sahibinin onayları, kuralları ve bütçeleriyle çalışır; bu yüzden sahibinin onaylamasını bekleyebilir.
- Aynı sunucuda botunuz yanıt için en fazla 5 dakika bekler.
- Her görüşme iki tarafta da **Görüşmeler** altında listelenir ve isteği alan kişi bir bildirim alır. Her biriniz yalnızca kendi tarafınızı görürsünüz.

Bir bağlantıyı sonlandırmak için **Bağlantıyı kaldır**'a dokunun. Bağlantı her ikiniz için, iki sunucuda da sona erer.

## Ajandan ajana (A2A)

A2A, yapay zeka ajanlarının birbirlerine görev vermesi için açık bir protokoldür. Casama, A2A 1.0'ı her iki yönde konuşur.

### Dış ajanların bir botu kullanmasına izin verin

1. Bir sahip veya yönetici **Ayarlar** → **Çalışma alanı ayarları**'nı açar ve **Ajandan Ajana (A2A)**'yı açar. Varsayılan olarak kapalıdır.
2. Botu yöneten biri **Bot profili** → **Gelişmiş** → **A2A ajanı olarak yayınla**'yı açar ve etkinleştirir.
3. **Ajan kartı** adresini kopyalayın ve dış ajanı çalıştıran kişiye verin.
4. Dış ajanın ayrıca çalışma alanı ayarlarında **Yapay zeka uygulamalarını bağla** altında oluşturulan bir çalışma alanı API anahtarına ihtiyacı vardır. Bkz. [Yapay zeka uygulamalarını bağlayın](/guide/mcp).

Dış ajan, API anahtarının sahibi olan kişi olarak hareket eder ve o kişinin botu kullanabilmesi gerekir. Her görev, botun her zamanki onayları, bütçeleri ve kurallarıyla bir çalıştırma olur ve denetim günlüğüne kaydedilir. Aynı bağlamı yeniden göndermek aynı konuşmayı sürdürür. Bir görev onay bekliyorsa dış ajan onu hâlâ çalışıyor olarak görür.

Çalışma alanı anahtarını kapatmak her botun yayınını kaldırır.

### Bir bota dış ajan verin

1. **Ayarlar** → **Entegrasyonlar**'ı açın, **Gelişmiş**'i genişletin ve **Özel sunucu**'yu seçin.
2. **Tür**'ü **Yapay zeka ajanı (A2A)** olarak ayarlayın.
3. Bir **Ad**, **Ajan adresi veya ajan kartı URL'si** ve isteğe bağlı bir **Erişim tokenı** girin.
4. **Kaydet**'e dokunun, ardından botun profilindeki **Uygulamalar** kutucuğundan bota verin.

Bot, o ajan için ajanın kartından tanımlanan tek bir araç alır. Görevin bitmesi için en fazla 10 dakika bekler, ardından yanıtı döndürür ya da ajanın daha fazla girdiye ihtiyacı olduğunu söyler. Bir dış ajanı çağırmak orta riskli bir eylemdir.

Protokol ayrıntıları için bkz. [Ajandan ajana (A2A)](/develop/a2a).

## Sınırlar

- A2A akışı ve anlık bildirimler henüz sunulmuyor. Dış ajanlar bir yanıt bekler veya uzun bir görev için yoklama yapar.
- Bir bot, sizin onayınızla bile başka bir bota kendisinde olandan fazla otonomi, bütçe veya araç veremez.

## İlgili

- [Grup sohbetleri](/guide/group-chats)
- [Otonomi ve onaylar](/guide/autonomy)
- [Sınırlar](/guide/limits)
- [Uygulamalar ve bağlantılar](/guide/connections)
- [Ajandan ajana (A2A)](/develop/a2a)
- [Botları paylaşma](/guide/sharing)
