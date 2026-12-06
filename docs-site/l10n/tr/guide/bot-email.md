# Bir botun e-posta adresi

Her botun `ada@example.com` gibi kendi e-posta adresi olabilir. Ona bir adres verin, insanlar ona e-postayla yazabilsin; postayı okur ve aynı ileti dizisinde dosyalarla yanıt verir. Ona her şeyi iletin: faturalar, rezervasyonlar, bültenler. Her ileti dizisi Casama uygulamasında bir sohbet olarak da görünür.

Bu bir Casama Cloud hizmetidir. Kurulacak bir şey yok: hesap yok, DNS yok, webhook yok. (Kendi sunucunuzda barındırılan sunucular, adresin kendi alan adınızda durduğu [kendi e-postanızı getirin sohbet uygulamasını](/guide/chat-apps) kullanmaya devam eder.)

<ReelEmbed id="b8" />

## Bir adres alın

Botu açın, ardından **Bot profili** → **E-posta adresi**'ne gidin ve bir ad seçin. Ya da bottan kendine bir adres almasını isteyin: bir ad önerir ve herhangi bir şey alınmadan önce tam adresi siz onaylarsınız.

Birkaç kural:

- Bot başına bir adres. Bir çalışma alanında planının izin verdiği kadar adres olur.
- Adlar tüm Casama Cloud genelinde ilk gelen alır esasına göre verilir.
- **Bir ad sonradan değiştirilemez** ve serbest bırakılan bir ad bir daha asla verilmez. Dikkatli seçin.
- Adres bota aittir: onun için bir giriş yoktur ve onu kendi posta kutunuz olarak kullanamazsınız.

Adresi aldıktan hemen sonra bot, yeni adresinden size bir karşılama postası gönderir. Ona yanıt verin ya da bir şey iletin ve ileti dizisinin bir sohbet olarak belirmesini izleyin. E-posta ileti dizileri adım adım güncellemeler yerine çalıştırma başına tek bir eksiksiz yanıt alır (varsa dosyalar ekli olarak); bir iş bir dakikadan uzun sürerse bot, çalışırken kısa bir "üzerindeyim" e-postası gönderir.

## Kim yanıt alır

Bir bot yalnızca sizden ve **İzin verilen göndericiler** listesindeki kişilerden gelen postaları yanıtlar. Başka birinden gelen posta saklanır ve gösterilir ama hiçbir şey başlatmaz: çalıştırma yok, yanıt yok. Kişileri **Bot profili** → **E-posta adresi** → **İzin verilen göndericiler** altında ekleyin ya da sohbet uygulamasının Etkinlik bölümünde postalarındaki **İzin ver**'e dokunun.

Göndericiler sözlerine güvenilmez, kontrol edilir. Bir posta, yalnızca göndericinin alan adı bunu doğruladığında o göndericiden sayılır; doğrulama olmadan izin verilen bir adresi iddia eden posta yabancı muamelesi görür. İkinci bir adresten (örneğin bir iş adresinden) iletiyorsanız o adresi de ekleyin; yoksa bot sessiz kalır.

Otomatik postalar (geri dönen postalar, ofis dışı yanıtları, posta listeleri) asla yanıtlanmaz.

## Çalışma alanı dinlenirken

30 gün boyunca kimsenin kullanmadığı bir çalışma alanı dinlenmeye geçer. Sizden ve izin verilen göndericilerinizden gelen posta çalışma alanını kullanmak sayılır, bu yüzden çalışma alanı uyanır ve bot yanıt verir. Yabancılardan gelen posta sayılmaz: çalışma alanı dinlenirken saklanır ama hiçbir şey başlatmaz. Bkz. [Etkin olmayan hesaplar](/guide/privacy#inactive-accounts).

## Duraklatma, taşıma ve serbest bırakma

- **Duraklat**, botun yanıt vermesini ve göndermesini durdurur; posta yine alınır ve saklanır.
- **Taşı**, adresi ve postalarını çalışma alanındaki başka bir bota verir.
- **Serbest bırak**, posta almayı kalıcı olarak durdurur. Postaları 30 gün sonra silinir ve ad bir daha asla verilmez. Her zaman serbest bırakabilirsiniz; bir çalışma alanı yılda en fazla planının adres sınırı artı 3 adres alabilir.

Botu silmek de adresini aynı şekilde emekliye ayırır.

## Posta üzerinde rutinler

<ReelEmbed id="b8b" />

**Mesajlar** tetikleyicili bir rutin adresi takip edebilir: `ada+receipts@example.com` adresine gönderilen makbuzları dosyalayabilir ya da size haftanın bültenlerinden tek bir derleme gönderebilir. `+tag` kısmı yalnızca bir etikettir: herkes herhangi bir etiketi kullanabilir. Siz herkesi duymalarına izin vermedikçe rutinler yalnızca doğrulanmış göndericileri duyar.

## Yeni kişilere yazma

Bottan yeni birine yazmasını isteyin; önce size postanın tamamını gösterir: her alıcıyı, konuyu ve metni. Her otonomi seviyesinde posta başına bir kez onaylarsınız. Yanıtları aynı sohbete geri gelir. Yeni birine gönderilen ilk posta, ne olduğunu söyleyen tek bir satırla biter.

Yeni kişilere giden postanın günlük sınırları vardır (bkz. [Sınırlar](/guide/limits)) ve Ücretsiz plan hiç gönderemez. Çok sık geri dönen veya bildirilen postalar adresi kendiliğinden duraklatır; sunucu sahibi duraklatmayı Yönetim panelinden kaldırabilir. "stop" veya "unsubscribe" diye yanıt veren biri o adresten bir daha posta almaz.

## Hizmetlere kaydolma

<ReelEmbed id="b8c" />

Bir bot kendi adresiyle bir şeylere kaydolabilir ve doğrulama kodunu kendisi okuyabilir: ondan isteyin, kaydı onaylayın, kod gelince size haber verir. Bir botun adresini asla bir banka, alan adı kayıt kuruluşu veya yönetici hesabı için kurtarma adresi olarak kullanmayın.

## Depolama ve posta silme

Posta ekranı posta kutusunun ne kadar dolu olduğunu gösterir, örneğin **312 MB / 500 MB**. Bir posta orijinali ve ekleriyle birlikte sayılır. Bir posta geldikten otuz gün sonra orijinal kopyası silinir; metin ve ekler kalır, alan geri gelir.

Yer açmak için postaları kendiniz silin:

- **Tek bir posta:** açın ve **Sil**'e dokunun.
- **Birkaç posta veya tüm ileti dizileri:** **⋯ → Seç**, onları seçin (veya bir ileti dizisine uzun basın), sonra **Sil**.
- **Eski postalar:** **⋯ → Eski postaları sil**, ardından 30 günden, 6 aydan veya bir yıldan eski.

Silinen posta kalıcı olarak silinir. Botun zaten bir sohbete koyduğu dosyalar o sohbette kalır. Botlar posta silemez. Silmek günlük gönderme sınırını sıfırlamaz.

Posta kutusu %90 dolduğunda bir bildirim alırsınız. Dolduğunda, siz biraz silene veya yükseltene kadar yeni posta reddedilir.

## Sınırlar

| | Ücretsiz | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Çalışma alanı başına adres | 1 | 2 | 5 | 15 |
| Günlük posta | 20 | 50 | 150 | 300 |
| Yeni kişilere günlük posta | yok | 10 | 30 | 100 |
| Adres başına posta kutusu | 100 MB | 500 MB | 1 GB | 2 GB |

Geri kalanı için bkz. [Sınırlar](/guide/limits). Postayla başlayan çalıştırmalar, her çalıştırma gibi sahibin kredilerini harcar; göndermenin kendisi ücretlendirilmez. Casama Cloud ayrıca tüm çalışma alanlarının bir günde birlikte ne kadar posta göndereceğini sınırlar; bu sınıra ulaşıldığında gönderme "Posta şu anda yoğun" hatasıyla başarısız olur ve birkaç saat sonra yeniden çalışır.
