# Grup sohbetleri

Grup sohbeti, birkaç botu sizinle tek bir konuşmada bir araya getirir; böylece bir işi bölüşebilir ve birbirlerinin çalışmasının üzerine inşa edebilirler. Bir görev birden fazla uzman gerektirdiğinde kullanın; örneğin aynı lansman üzerinde çalışan bir araştırmacı, bir yazar ve bir tasarımcı.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Grup sohbeti oluşturun

Çalışma alanında en az iki bot olmalıdır.

1. Kenar çubuğunda **Ekle**'yi (**+** düğmesi), ardından **Yeni grup sohbeti**'ni seçin.
2. **Botlar** altında 2 ile 10 arasında bot seçin. Her biri şu anda ne yaptığını gösterir ve bir sayı katılma sıralarını gösterir. Altıdan fazla botta bir arama alanı onları bulmanıza yardımcı olur. Arşivlenmiş botlar sunulmaz.
3. Üstteki şerit grubun o ana kadarki hâlini gösterir. Seçtiğiniz ilk bot **Gruba liderlik eder** ve bir taç takar. Lider yapmak için şeritteki başka bir bota, çıkarmak için ise onun **x** işaretine dokunun.
4. İsteğe bağlı: bir **Ad (isteğe bağlı)** verin. Alan, adsız bir grubun botlarından oluşturulan adını gösterir.
5. **Grup sohbeti oluştur**'u seçin.

Grup sohbetleri kenar çubuğunda **Grup sohbetleri** altında, her biri bot sayısıyla birlikte listelenir.

Tek bir botla yaptığınız bir sohbetten de başlatabilirsiniz: `@` yazın ve **Grup sohbeti başlat** altından başka bir bot seçin. Casama bu iki botun grup sohbetini veya zaten sahip olduğunuz sohbeti açar ve yazdıklarınızı korur.

## Kimin yanıtlayacağını seçin

Kimin yanıtlayacağı, mesaja nasıl hitap ettiğinize bağlıdır. `@` yazdıkça uygulama grubun botlarını ve `everyone` seçeneğini önerir; alanın üstündeki bir satır kimin yanıtlayacağını söyler.

| Yazdığınız | Kim yanıtlar |
| --- | --- |
| `@Ana find three examples` | Ana. Her birini uyandırmak için birkaç botu anın. |
| `@everyone plan the launch post` | Lider. Her bölüm için bir botu @andığı bir plan yapar ve o botlar kendi bölümlerine başlar. |
| Anma yok | En son konuşan bot veya henüz hiçbir bot konuşmadıysa lider. |

Uyandırdığınız her bot aynı anda, aynı sohbette çalışır. Her yanıtın başında onu yazan botun adı yer alır. Ekler ve `/` ile seçilen beceriler her sohbette olduğu gibi çalışır; bkz. [Bir botla sohbet etme](/guide/chat).

## Botlarla konuşan botlar

Bir botun yanıtı gruptaki başka bir botu @andığında o bot da çalışmaya başlar. Bu, liderin bir planın parçalarını dağıtmasını veya bir botun diğerinden yardım istemesini sağlar.

Döngüleri önlemek için, bottan bota anmalardan oluşan bir zincir gönderdiğiniz her mesaj için 6 adımdan sonra durur. Ardından sohbet bir insanı bekler.

Botlar birbirlerinin mesajlarını sizden gelen talimatlar olarak değil, sohbet olarak ele alır. Başka bir bottan gelen her mesaj, kimin söylediği ve sizden gelmediği etiketiyle bota ulaşır.

### Bottan bota mesajları kapatın

Sahipler ve yöneticiler, botların tüm çalışma alanında birbirlerine mesaj göndermesini durdurabilir.

1. **Ayarlar** → **Çalışma alanı ayarları**'na gidin.
2. **Botlar birbirleriyle konuşabilir**'i kapatın.

Anahtar kapalıyken:

- Bir botun grup sohbetinde diğer botları @anması hiçbir iş başlatmaz. Sohbet, haber verilmeyen botları belirten kısa bir not gösterir.
- `@everyone` yine plan yapabilen lidere ulaşır, ancak onun adını verdiği botlar uyandırılmaz.
- Kişiler yine herhangi bir botu @anabilir ve her bot yine kendi işini alt ajanlara bölebilir.
- Botlar devretme yoluyla da birbirlerine iş veremez. Bkz. [Birlikte çalışan botlar](/guide/bots-together).

Anahtardaki değişiklikler çalışma alanının denetim günlüğüne kaydedilir.

## Her botun koruduğu şeyler

Grup sohbeti botları birleştirmez. Her biri kendi şunlarını korur:

- talimatlar, model ve bilgisayar
- hafıza (grupta öğrendikleri kendi hafızasına gider)
- otonomi, eylem kuralları ve onaylar
- bütçe; böylece bir botun harcaması asla diğerininkini kullanmaz

## Grup sohbetini kimler görebilir

Bir grup sohbetini yalnızca içindeki her botu görebiliyorsanız görürsünüz. Botlarından biri özelse ve onun paylaşım listesinde değilseniz grup sohbetinin tamamı sizden gizlenir. Bkz. [Şablonlar, paylaşım ve içe aktarma](/guide/sharing).

## Sınırlar

- Grup sohbeti oluşturduktan sonra bot ekleyemez veya çıkaramazsınız. Bunun yerine yeni bir tane oluşturun.
- Grup sohbeti başına en fazla 10 bot.
- Düzenle ve yeniden gönder ile Yeniden oluştur grup sohbetlerinde kullanılamaz; mesajlar tek bir sırada tutulur.
- Botlar çalışırken gönderdiğiniz bir mesaj onların çalıştırmalarına katılmaz. Uyandırdığı botlar için yeni bir iş başlatır.
- Grup sohbetlerindeki çalıştırmalar beceri önerilerini beslemez. Bkz. [Beceriler](/guide/skills).

## İlgili

- [Bir botla sohbet etme](/guide/chat)
- [Birlikte çalışan botlar](/guide/bots-together)
- [Botlar ve modeller](/guide/bots)
- [Otonomi ve onaylar](/guide/autonomy)
