# Projeler ve talep panosu

**Görevler**, kişiler ve botlar için paylaşılan bir talep panosudur. Bir talebi bir bota atayın; bot çalışmaya başlar, yorumlarda rapor verir ve talebi ilerletir. Bir **proje** daha büyük bir işi bir arada tutar: sohbetini, planını ve yapılacaklarını, dosyalarını ve bir botun onun için yaptığı her şeyi.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Tek parça işler için talepleri kullanın. Bir oyun, bir site veya bir rapor dizisi gibi birkaç dosya veya birkaç oturum gerektiren işler için bir proje kullanın.

## Talep panosu

Ana gezinmede **Görevler**'i açın. Tabletlerde ve bilgisayarlarda her durum için bir sütun vardır; telefonlarda talepler duruma göre gruplanmış bir liste olarak görünür:

| Sütun | Anlamı |
| --- | --- |
| **Yapılacak** | Başlanmadı. |
| **Devam ediyor** | Biri veya bir bot üzerinde çalışıyor. |
| **İncelemede** | Bir bot bitirdi ve sonucu bir kişinin kontrol etmesi gerekiyor. |
| **Engellendi** | Takıldı. Başarısız bir bot çalıştırması nedenini söyleyen bir yorumla buraya düşer. |
| **Bitti** | Tamamlandı. |

Panoyu **Tümü**, **Bana ait** veya **Botlar** ile, **Öncelik**'e göre ve proje seçiciyle projeye göre (**Tüm projeler** veya tek bir proje) filtreleyin. Bir talebin durumunu değiştirmek için ona uzun basıp başka bir sütuna sürükleyin; telefonda uzun basıp nereye taşınacağını seçin.

## Talep oluşturun

1. **Görevler**'de **Yeni talep**'e dokunun.
2. Bir **Başlık** ve **Ayrıntılar** girin.
3. Bir **Öncelik** seçin: **Acil**, **Yüksek**, **Orta**, **Düşük** veya **Öncelik yok**.
4. **Atanan** altında bir bot seçin veya **Atanmamış** olarak bırakın.
5. Botun işinin tamamlanmış sayılmadan önce bir kişi tarafından kontrol edilmesi gerekiyorsa **İnceleme gerekli**'yi açın.
6. **Yeni talep**'e dokunun.

Botlar da talep oluşturabilir, güncelleyebilir, taleplere yorum yapabilir ve onları listeleyebilir; bu yüzden bir bottan "bu işi panoda planla" diye de isteyebilirsiniz.

## Bir bot bir talep üzerinde çalıştığında

Bir botu atamak (bir talep oluştururken, yeniden atarken veya başka bir bot atadığında), talebin botla olan kendi yazışmasında bir çalıştırma başlatır:

1. Talep **Devam ediyor**'a geçer.
2. Bot üzerinde çalışır ve talebin yorumlarında rapor verir.
3. Çalıştırma bittiğinde hâlâ açık olan bir talep, inceleme gerekiyorsa **İncelemede**'ye, aksi hâlde **Tamamlandı**'ya geçer. Botun yanıtı yorum olarak eklenir.
4. Çalıştırma başarısız olursa talep **Engellendi**'ye geçer, bot nedenini yorum olarak yazar ve talebin sahibi bir bildirim alır.

Bir botun talebine yorum yapmak botu uyandırır; böylece sorularını yanıtlayabilir veya orada değişiklik isteyebilirsiniz. Talepleri sütunlar arasında elle taşımak botu asla uyandırmaz.

## Talep paneli

Açmak için bir talebe dokunun. Panelden şunları yapabilirsiniz:

- **Durum**, **Öncelik** ve **Atanan** botu değiştirmek,
- **Ben** ile işi kendinize atamak,
- **İnceleme gerekli**'yi açmak veya kapatmak,
- **Yorumlar**'ı okumak ve eklemek,
- Konuşmanın tamamını görmek için **Botun yazışmasını açmak**,
- **Talebi sil**.

## Projeler

Bir proje için yalnızca bir ad ve bir bot gerekir. Şunları içerir:

| Bölüm | Nerede görürsünüz |
| --- | --- |
| **Proje sohbeti** | Botla bir konu. Botun orada yaptıkları projeye aittir. |
| **Bu projede yapılanlar** | Botun proje için yaptığı siteler, oyunlar, resimler, videolar, belgeler ve dosyalar. Bunlar [Kitaplık](/guide/library) içinde de bulunur. |
| **Plan** | Botun neyin bittiği ve sırada ne olduğuna dair notları. |
| **Yapılacaklar** | Panodaki projeye ait talepler. |
| **Dosyalar** | Botun bilgisayarında kod gibi çalışma dosyaları için tek bir klasör. |

Bir proje üzerinde iki şekilde çalışabilirsiniz:

- **Birlikte, sohbetinde.** Her yeni proje böyle başlar. Siz istemedikçe hiçbir şey olmaz.
- **Kendi başına.** Bot onaylamanız için bir plan taslağı hazırlar, ardından hedefe ulaşılana kadar oturumlar hâlinde çalışır. Bkz. [Botun kendi başına çalışmasına izin verin](#let-the-bot-work-on-it-by-itself).

### Bir proje başlatın

Üç yolu var:

- **Bir konudan.** Bir konuda sohbetin **…** menüsünü açın ve **Bunu proje yap**'a dokunun. Konu projenin sohbeti olur ve botun orada daha önce yaptıkları projeye dosyalanır. Genel bir projeye dönüştürülemez.
- **Listeden.** **Görevler**'de proje seçiciyi açın ve **Projeleri yönet**'e, ardından **Yeni proje**'ye dokunun. Bir **Ad** girin, **Lider bot**'u seçin ve **Proje oluştur**'a dokunun. Proje, sohbeti olarak yeni bir konu alır.
- **Bota sorarak.** Bir proje isteyin ("bunun için bir proje başlat") veya iş açıkça birkaç dosya gerektirdiğinde botun bir proje başlatmasına izin verin. Bir konuda, konu projenin sohbeti olur. Genel'de yalnızca botun o yanıtta yaptıkları projeye dosyalanır.

Bir projeye resimli bir **Kapak** vermek için **Yeni proje**'de veya proje ekranında **Kapak** altında bir tane seçin (**Yok** kaldırır). Kapak proje listesinde, Kitaplık kartında ve proje ekranının üstünde görünür.

### Bir proje bulun

- **Kitaplık**'ın en üstünde her proje için bir kart içeren bir **Projeler** satırı bulunur. Projeyi açmak için bir karta, listeyi görmek için **Tümünü gör**'e dokunun.
- Bir projenin sohbeti olan bir konu, en üstte bir **Proje** çipi ve **…** menüsünde **Projeyi aç** gösterir.
- Kitaplık'taki bir öğe ait olduğu projeyi gösterir. Projeyi açmak için ona dokunun.

Proje bir klasör değildir: ona ait olanlar Kitaplık'ın ana ızgarasında da görünmeye devam eder. Yalnızca bir projenin öğelerini görmek için projeyi açın ve **Bu projede yapılanlar**'ın yanındaki **Tümünü gör**'e dokunun.

### Bir öğeyi projeye taşıyın veya projeden çıkarın

Öğeler kendiliğinden dosyalanır: bir botun bir projenin sohbetinde veya bir proje üzerinde çalışırken yaptığı her şey o projeye aittir. Bunu elle değiştirmek için öğeyi **Kitaplık**'ta açın, **…** menüsünü açın ve **Projeye taşı**'ya dokunun. Bir proje seçin veya çıkarmak için **Proje yok**'u seçin.

### Dosyalar ve kod

Bot bir projenin çalışma dosyalarını bilgisayarındaki tek bir klasörde tutar. Proje ekranındaki **Dosyalar** o klasörü açar. Bot oraya bir şey kaydedene kadar boştur.

Kod ve diğer çalışma dosyaları bilgisayarda kalır. Bot bir yanıtta birine bağlantı verdiğinde veya klasörü **Kaynak** etiketli tek bir zip olarak sakladığında (saklamadıysa isteyin) Kitaplık'a ulaşırlar. Yeniden saklamak aynı öğenin yeni bir sürümünü oluşturur. Kitaplık sunucu tarafından tutulur; bu yüzden o kopya bilgisayar sıfırlansa da kalır. Bkz. [Botun bilgisayarından dosyalar](/guide/library#files-from-the-bot-s-computer).

### Bir projeyi bitirin

Birlikte çalıştığınız bir projede **Bitti olarak işaretle**'ye dokunun. Yeniden ele almak için **Yeniden aç**'a dokunun.

### Botun kendi başına çalışmasına izin verin

Proje ekranında veya **Yeni proje** panelinde **Anna kendi başına çalışsın** anahtarını (botunuzun adını taşır) açın. Şunları sorar:

1. **Hedef**,
2. **Bitmiş sayılır**: projenin bittiğini nasıl anlayacağınız (isteğe bağlı),
3. dolar cinsinden bir **Bütçe** (isteğe bağlı).

**Planlamaya başla**'ya dokunun. Bot proje sohbetinde bir plan taslağı hazırlar: talepleri içeren kilometre taşları, her birini kimin yapması gerektiği, hangi kilometre taşlarının onayınızı gerektirdiği ve yazılı bir plan. Hazır olduğunda bir bildirim alırsınız. Onaylayana kadar bottan yeniden planlamasını istemek önerilen taleplerin yerini alır. Siz onaylamadan hiçbir şey başlamaz.

Birlikte çalışmaya dönmek için anahtarı kapatın. Kendiliğinden başka bir şey başlamaz; zaten çalışan bir oturum biter. Daha sonra yeniden açmak, onayladığınız planla devam eder.

### Onaylayın ve takip edin

Proje ekranı şunları gösterir:

- durum (**Planlanıyor**, **Etkin**, **Duraklatıldı**, **Engellendi**, **Bitti** veya **İptal edildi**) ve varsa nedeni,
- bir plan sizi beklerken **Planı onayla**,
- **Duraklat** veya **Devam ettir**,
- **Bu projede yapılanlar**,
- **Hedef** ve **Bütçe**'ye karşı harcama,
- **Kilometre taşları**; her birinde tamamlanan talep sayısı ve toplamı, sizi bekleyen yerlerde de **Onayla** düğmesi,
- **Plan**, **Talepler** ve her çalıştırmanın **Zaman çizelgesi**,
- **Dosyalar**,
- lider botla konuşmayı açan **Proje sohbeti**.

Projeyi etkin hâle getirmek için **Planı onayla**'ya dokunun.

### Bir proje kendi başına nasıl çalışır

Plan onaylandıktan sonra Casama, kendi başına çalışan her etkin projeyi dakikada bir kontrol eder. Proje için zaten çalışan bir şey yoksa sıradaki işi yapar:

1. Proje bütçesine ulaştıysa veya son tarihini geçtiyse **duraklatır**. Proje sohbetinde bir not ve bir bildirim alırsınız.
2. **Biten kilometre taşlarını kapatır.** Onay gerektiren bir kilometre taşı, sizin **Onay ver**'e dokunmanızı bekler.
3. Geçerli kilometre taşındaki en fazla 10 hazır talep için, en yüksek öncelikliden başlayarak **Oturum başlat**. Bir oturumda lider bot talepler üzerinde çalışır veya onları diğer botlara dağıtır, durumları güncel tutar ve planı günceller.
4. **Toparlar.** Her talep bittiğinde son bir oturum bitiş ölçütlerini kontrol eder ve projeyi **Tamamlandı** olarak işaretler. Ölçütler karşılanmazsa proje, karar vermeniz için **Engellendi** olur.

Lider bot projeyi duraklatıp size bir soru da sorabilir; bir bildirim alırsınız ve siz proje sohbetinde yanıt verip **Devam ettir**'e dokunana kadar proje **Engellendi** gösterir.

Oturumlar normal çalıştırmalardır; bu yüzden olağan adım ve süre sınırları geçerlidir. Proje için yapılan her çalıştırma harcamasına sayılır: oturumlar, talep çalıştırmaları, bir botun devrettiği işler ve proje sohbetindeki kendi mesajlarınız. İlerleme veritabanında tutulur; böylece bir proje sunucu yeniden başlatıldıktan sonra kaldığı yerden devam eder.

## Kim ne yapabilir

- Listeden oluşturulan bir projeyi çalışma alanındaki herkes görür.
- Kendi sohbetinizden doğan bir projeyi (bir konudan oluşturulan veya orada bir botun başlattığı) siz ve o sohbeti açabilen kişiler görür.
- Talepler paylaşılan panodadır; bu yüzden çalışma alanındaki herkes bir projenin yapılacaklarını görür.
- Projenin sahibi, çalışma alanı yöneticileri ve lider botu yönetenler planı onaylayabilir, kilometre taşlarına onay verebilir, projeyi duraklatabilir, devam ettirebilir, bitirebilir ve kendi başına çalışmayı açıp kapatabilir.

## Sınırlar

- Uygulama henüz bir projenin son tarihini belirleyemez, adını değiştiremez veya onu iptal edemez. Üçü de [API](/develop/api) üzerinden (`PATCH /v1/projects/{id}`) yapılabilir; bütçe ve plan da buradan değiştirilir.
- Bir projenin tek bir lider botu vardır ve sohbeti o botladır.
- Talep etiketleri ve bitiş tarihleri API'de vardır ama panoda gösterilmez.

## İlgili

- [Kitaplık](/guide/library)
- [Rutinler](/guide/routines)
- [Birlikte çalışan botlar](/guide/bots-together)
- [Kullanım ve bütçeler](/guide/usage)
- [Grup sohbetleri](/guide/group-chats)
- [API](/develop/api)
