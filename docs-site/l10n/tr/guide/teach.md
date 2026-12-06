# Göstererek öğretme

Talimat yazmak yerine bir bota bir görevi nasıl yapacağını gösterebilirsiniz. Casama her adımı kaydederken görevi botun masaüstü bilgisayarında bir kez kendiniz yapın; bot kaydı yeniden kullanabileceği bir [beceriye](/guide/skills) dönüştürür. Adımları model olmadan çalışan bir kayıtlı tekrar olarak da kaydedebilirsiniz; bu, değişmeyen görevler için daha hızlı ve daha ucuzdur.

## Başlamadan önce

- Botun bir masaüstü [bilgisayarına](/guide/computers) ihtiyacı vardır. Ekransız (headless) bir bilgisayarda önce **Masaüstüne geç**'i kullanın.
- Öğretme canlı görünümde ve yalnızca kontrol sizdeyken yapılır.

## Bir görev öğretin

1. Botun bilgisayarını açın ve **Canlı görünümü aç**'a dokunun.
2. **Kontrolü al**'a dokunun.
3. **Diğer**'i (**⋯**) açın ve **Bir görev öğret**'e dokunun. Bir ekip bilgisayarında **Bunu hangi bot öğrenmeli?** seçimini yapın.
4. Kırmızı bir **Kaydediliyor** şeridi görünür. Görevi normalde yaptığınız gibi yapın. Şerit kaydettiği son adımı gösterir.
5. Parola alanı olmayan bir yere hassas bir şey yazarsanız yazdıktan hemen sonra **Gizli olarak işaretle**'ye dokunun, ona `EMPLOYEE_ID` gibi bir **Ad** verin ve **Kaydet**'e dokunun.
6. Bitirdiğinizde **Durdur**'a dokunun.

Bot ardından "Öğret: bir beceri taslağı hazırla" adlı yeni bir sohbette kaydınızdan bir beceri taslağı yazar ve uygulama, bot çalışırken **Yeni beceri** ekranını açar ("Kaydınızdan bir beceri yazılıyor…").

## Beceriyi gözden geçirin ve kaydedin

**Yeni beceri** ekranı botun taslağını gösterir:

- **Ad (küçük harf, tire)** ve **Tek satırlık açıklama**,
- Girdiler bölümü ve Başarı kontrolleri bölümü dahil **Talimatlar**,
- **Gösterdikleriniz**: kaydedilen adımlar; gizli bilgiler yalnızca adlarıyla gösterilir.

Adımları, girdileri ve başarı kontrollerini kontrol edin, ardından seçin:

| Düğme | Ne yapar |
| --- | --- |
| **Kaydet** | Beceriyi bota ekler. |
| **Kaydet ve dene** | Beceriyi ekler ve bottan onu şimdi kullanmasını isteyen bir sohbet açar. |
| **Tekrar oynatma olarak da kaydet** | Kaydı bir tekrar oynatma olarak da kaydeder (aşağıya bakın). |
| **Vazgeç** | Kaydı siler: yakaladığı her adımı, anlık görüntüyü ve ekran görüntüsünü. |

Bot bir taslak yazamadıysa ekran bunu söyler. Beceriyi kaydedilen adımlardan yine kendiniz yazabilir veya kaydı silebilirsiniz.

## Neler kaydedilir

| Siz yaptığınızda | Kaydedilen |
| --- | --- |
| Tıklama | O konumda tek bir adım. |
| Yazma | Siz tıklayana, özel bir tuşa basana veya 1,5 saniye duraklayana kadar tek bir adım. |
| Kaydırma | Yazma gibi tek bir adımda gruplanır. |
| Özel tuşlar ve kısayollar | `Tab` veya `Ctrl+c` gibi kendi adımları. |

Her adımdan sonra Casama ekranın nasıl göründüğünü yakalar: masaüstünün (veya botun tarayıcısının) erişilebilirlik anlık görüntüsü, tarayıcının adresi ve bir ekran görüntüsü. Yakalayamadığı her şey atlanır.

## Gizlilik ve gizli bilgiler

Canlı görünüm normalde yaptığınız her şeyi bottan uzak tutar. Öğretme tek istisnadır ve Casama bunu açıkça belli eder:

- Kayıt yalnızca kontrol sizdeyken çalışır ve her adım bunu yeniden kontrol eder. Kontrolü kaybederseniz kayıt durur.
- **Durdur** düğmeli kırmızı **Kaydediliyor** şeridi tüm süre boyunca ekranda kalır.
- Bir parola alanına yazılan metin asla saklanmaz. Adım `{{secret:PASSWORD}}` gibi adlandırılmış bir yer tutucuya dönüşür ve bot beceriyi kullanırken değeri sorar.
- **Gizli olarak işaretle**, en son yazdığınız metni kayıttan siler ve onu adlandırılmış bir gizli girdiye dönüştürür. Gizli bilgileri yalnızca **Durdur**'dan önce işaretleyebilirsiniz, çünkü **Durdur** kaydı modele gönderir.
- Kayıtlarınızı yalnızca siz görebilirsiniz. Bir kaydı başlatmak çalışma alanının denetim kaydına yazılır.
- Bilgisayar başına aynı anda tek bir kayıt.

Bot kaydı metin olarak alır: sayfa adresine göre gruplanmış adımlar ve her birinin ardından ekran anlık görüntüsünün başlangıcı. Ekran görüntüleri sizin için saklanır ama modele gönderilmez.

## Kayıtlı tekrarlar

Tekrar oynatma, botun modeli çağırmadan olduğu gibi çalıştırdığı kayıtlı bir tarayıcı veya masaüstü adımları kümesidir. Botun görevi her seferinde baştan çözmesinden daha hızlı ve daha ucuzdur. Bir adım artık çalışmıyorsa bot o adımdan devralır ve tekrar oynatmayı güncelleyebilir.

Her adım şunları taşıyabilir:

- Çalıştırmalar arasında değişen değerler için varsayılanlarıyla **Parametreler**.
- Her biri ait olduğu siteyle sınırlı `{{secret:NAME}}` yer tutucuları olarak **Gizli bilgiler**.
- Konuma göre değil bir öğenin rolüne ve etiketine göre bulunan **Hedefler**; böylece adım sayfa yeniden yüklendiğinde de çalışır.
- "adres şunu içeriyor..." veya "ekran şunu gösteriyor..." gibi **Kontroller**.

### Kayıtlı tekrar oluşturun

- **Bir öğretme kaydından:** **Yeni beceri** ekranında **Tekrar oynatma olarak da kaydet**'e dokunun. Tıklamalar kaydedilen konumdaki tıklamalara, yazılan metin ise varsayılanı yazdığınız şey olan bir parametreye dönüşür (gizli bilgiler yer tutucu olarak kalır) ve her sayfa adresi bir kontrol olur.
- **Bir sohbetten:** bot bir tarayıcı veya masaüstü görevini yaptıktan sonra ondan attığı adımları tekrar oynatma olarak kaydetmesini isteyin. Adımları hedefler, kontroller ve parametrelerle kaydeder ve parola alanlarına yazılan düz metni saklamayı reddeder.

### Kayıtlı tekrarı çalıştırın

1. Botun **Bot profili → Gelişmiş → Tekrar oynatmalar** bölümünü açın.
2. Tekrar oynatmada **Çalıştır**'a dokunun.
3. Doldurduğu değerleri kontrol edin, ardından çalıştırın. Çalıştırmanın sohbeti açılır.

Bot bir sohbet sırasında bir tekrar oynatmayı kendisi de çalıştırabilir. Her tekrar oynatma kaç adımı olduğunu, kaç kez çalıştığını ve kaç çalıştırmanın yardıma ihtiyaç duyduğunu gösterir.

### Bir adım başarısız olduğunda

Eksik bir öğe, başarısız bir kontrol veya bir araç hatası tekrar oynatmayı o adımda durdurur. Bot nerede ve neden durduğunu ve daha önce nelerin yapıldığını alır ve oradan modelle devam eder. Ardından tekrar oynatmayı güncellemeyi önerebilir. Bir tekrar oynatma çalıştırması yine her zamanki gibi onay kurallarınızdan geçer.

Bir tekrar oynatmayı silmek için **Bot profili → Gelişmiş → Tekrar oynatmalar** içindeki **Sil**'i kullanın.

## Sınırlar

- Öğretme için bir masaüstü bilgisayar ve canlı görünüm gerekir.
- Bir öğretme kaydından kaydedilen tıklamalar öğeler değil ekran konumlarıdır; bu yüzden bir ekran değiştiğinde genellikle botun yardımına ilk ihtiyaç duyan şey bunlardır. Botun bir sohbetten kaydettiği tekrar oynatmalar ise öğeleri kullanır.
- Bir kayıttaki ekran görüntüleri henüz modele gönderilmiyor.
- Tekrar oynatmalarda parola yöneticisi öğeleri henüz desteklenmiyor.

## İlgili

- [Beceriler](/guide/skills)
- [Bilgisayarlar](/guide/computers)
- [Otonomi ve onaylar](/guide/autonomy)
- [Rutinler](/guide/routines)
