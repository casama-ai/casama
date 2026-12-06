# Casama Cloud modelleri, bilgisayarları ve kredileri

Kendi Casama sunucunuzu çalıştırın; model çağrılarının ücretini Casama Cloud ödesin, botların bilgisayarlarını barındırsın ya da ikisini birden yapsın. Botlarınız, sohbetleriniz, hafızanız ve dosyalarınız sizin sunucunuzda kalır.

İki yol var:

- **[Tek anahtarlı yol](#use-casama-cloud-models):** **Ayarlar → Modeller** altında **Casama Cloud**'u açın. Kopyalanacak anahtar yok. Bu sayfanın ilk yarısı.
- **[Elle anahtar yolu](#the-manual-way-a-casama-link-key):** bir Casama Link anahtarını elle oluşturun. Bulut bilgisayarları için buna ihtiyacınız var; modeller için de çalışmaya devam eder. İkinci yarı.

Bu, Casama Link'in ücretli yarısıdır. Ücretsiz yarısı, yani telefonunuzun ulaşabileceği bir adres ve bildirimler, [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) sayfasında. İkisinin nasıl birlikte çalıştığı için [Casama Link'e genel bakış](/guide/casama-link) sayfasına bakın.

Sunucu çalıştırmayı bırakmak mı istiyorsunuz? [Casama Cloud'a geçin](/self-hosting/move-to-cloud) sayfasına bakın.

## Casama Cloud modellerini kullanın

Tek bir anahtar, botlarınızın Casama'nın modellerini kullanmasını sağlar; ücreti bir Casama Cloud planı öder. İstediğiniz zaman açıp kapatabilirsiniz.

1. **Ayarlar → Modeller**'i açın ve **Casama Cloud**'u seçin. Bu anahtarı yalnızca sunucunun yöneticileri görür. Diğer kişiler kimin ödediğini görür.
2. Casama hesabınızla giriş yapın. Lisansınız için zaten giriş yaptıysanız bu adım atlanır.
3. Kimin ödeyeceğini seçin. Sahibi olduğunuz ya da yönettiğiniz bir Casama Cloud çalışma alanı seçin. Hiç yoksa **Oluştur**'u seçin.
4. Çalışma alanında bunu kapsayan bir plan yoksa bir plan seçin. Ya da **Önce deneyin**'i seçin.
5. Gözden geçirme ekranını kontrol edin, ardından **Casama Cloud'u aç**'ı seçin.

Uygulaması açık olmayan bir sunucu için terminalden:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on`, hesabınızla Casama Cloud'a giriş yapar ve sunucuya tek kullanımlık bir kod verir; böylece Cloud oturumunuz sunucuya hiç ulaşmaz. CLI'ın da sunucuya yöneticisi olarak giriş yapmış olması gerekir. [CLI](/develop/cli) sayfasına bakın.

### Kim öder

Ücreti her zaman seçtiğiniz Casama Cloud çalışma alanı öder, lisansınız asla ödemez. Kişisel, deneme ya da işletme lisansının bunda bir payı yoktur. Çalışma alanının planı, dahil edilen kullanımı ve günlük sınırı, Cloud'da kullandığı her şeyle ve ödediği her sunucuyla paylaşılır. Kendi sunucunuzda barındırma için ayrı bir fiyat yoktur. Ücretsiz Cloud planları sayılmaz: ücretli bir plan ya da satın alınmış kredi gerekir.

### Denemek için ücretsiz kullanım

**Önce deneyin**, her Casama hesabı için bir kez, yaklaşık $0.50 tutarında ücretsiz kullanım verir: birkaç yüz mesaj. Satın alma gerekmez. Bittiğinde ekran sizden bir plan seçmenizi ister.

### Neler kontrol edilir

Her çağrı çalışmadan önce Casama Cloud'da kontrol edilir:

- **Plan.** Çalışma alanının ücretli bir planı, satın alınmış kredisi ya da kalan ücretsiz kullanımı vardır.
- **Koltuklar.** İşletme ya da deneme sunucusunda, sunucuyu kullanan kişiler Cloud'daki koltuklar gibi sayılır. Planın koltuklarının üstündeki her ek kişi, Cloud'un ek kişi fiyatından faturalandırılır. Gözden geçirme ekranı, onaylamadan önce bunun maliyetini söyler.
- **Günlük sınır.** Cloud ve çalışma alanının ödediği her sunucu tek bir günlük sınırı paylaşır; bu yüzden iki yerde kullanmak sınırdan fazla harcama yapamaz.
- **Krediler** çağrı için yeterlidir.

### Faturalandırma

Çağrılar, Casama Cloud'un uyguladığı fiyattan faturalandırılır; önce çalışma alanının dahil edilen kullanımından, sonra kredilerinden düşülür. Aynı çağrılar, çalışma alanının **Faturalandırma** ekranında sunucunuzun adı altında ve sunucunuzun **Kullanım** ekranında kalan dahil edilen kullanımla ve bugünkü harcamanın sınıra göre durumuyla birlikte görünür.

### Gözden geçirme ekranı neleri değiştirir

- **Sohbet ve arka plan işleri**, seçtiğiniz botlar için değişir. Varsayılan olarak bunlar çalışan bir anahtarı olmayan botlardır. Her bot önce neyi kullandığını ve şimdi neyi kullandığını gösterir; yeni model daha kısa ya da daha az özenli yanıt verebilecekse sizi uyarır. Emin değilseniz önce tek bir botla deneyin.
- **Hafıza araması, görseller, sesli okuma ve dikte** yalnızca kendi anahtarlarınızdan hiçbiri o işi karşılamıyorsa değişir. Hafıza ek bir seçenektir: arka planda yeniden dizinlenir ve bu sürede arama kelimelerle çalışmaya devam eder.
- **Canlı ses, telefon aramaları ve video** kendi anahtarlarınızı kullanmaya devam eder.

Her iş için modeli Casama seçer ve daha iyileri çıktıkça bu değişebilir. Sizin tarafınızda güncellenecek bir şey yok.

### İşletme ya da deneme sunucusundaki üyeler

Yöneticiler Casama Cloud'u kimlerin kullanabileceğini seçer (herkes ya da seçilen kişiler) ve kişi başına günlük sınır koyabilir. Kişiler bir botun modelinde **Casama Cloud, ödeyen:** ve çalışma alanının adını görür; botlarından biri ilk kez bunun üzerinden yanıt verdiğinde bir bildirim alır.

### Yedek olarak kendi anahtarınız

Cloud yanıt veremediğinde botlarınızın kendi anahtarınızla yanıt vermesi için **Casama Cloud tükenirse veya ulaşılamazsa kendi anahtarımı kullan** seçeneğini açın. Bu şekilde verilen her yanıt kendi anahtarınızdan geldiğini söyler. Varsayılan olarak kapalıdır ve yalnızca çalışan bir anahtarınız olduğunda görünür. Ters yöndeki yedek (kendi anahtarınız başarısız olur, Cloud yanıt verir) **Casama Cloud yanıt veremediğinde** altında ayarlanabilir.

### Kapatın

Aynı ekranda **Kapat**'ı seçin. Ekran her botu ve geri döneceği anahtarı listeler: hâlâ çalışıyorsa önceki anahtarı, yoksa çalışma alanının varsayılan anahtarı, o da yoksa **Bir anahtar gerekiyor**. Onaylayın; Casama Cloud modelleri hemen durur. Başka hiçbir şey değişmez ve istediğiniz zaman yeniden açabilirsiniz.

### Durduğunda

Hiçbir şey sessizce başarısız olmaz. Botlar bir kez sade bir dille yanıt verir; rutinler bekler ve sorun çözüldüğünde kendiliğinden devam eder. Sunucu beklerken her 15 dakikada bir Casama Cloud'u kontrol eder.

| Ne oldu | Kişiler ne görür | Ne yapmalı |
| --- | --- | --- |
| Dahil edilen kullanım ya da krediler bitti | "Casama Cloud'un bu ayki kullanımı tükendi." | **Bakiye yükle** ya da **Kendi anahtarımı kullan** |
| Günlük sınıra ulaşıldı | "Bugünkü Casama Cloud sınırı doldu." Ne zaman sıfırlanacağını da söyler | Bekleyin ya da **Kendi anahtarımı kullan** |
| Ücretli plan yok | "Casama Cloud için" çalışma alanında "bir plan gerekir" | **Planları gör** |
| Plan sona erdi | Çalışma alanındaki "Casama Cloud planı sona erdi." 3 gün ve 1 gün önceden bildirim alırsınız | **Yenile** ya da **Kendi anahtarımı kullan** |
| Plan herkesi kapsamıyor | Çalışma alanındaki "plan burada Casama Cloud kullanan herkesi kapsamıyor." | Yönetici: koltuk ekleyin ya da planı değiştirin |
| Bir kişi sınırına ulaştı | "Bu sunucuda bugünkü Casama Cloud sınırına ulaştınız." | **Bir yöneticiye sor** ya da sıfırlanmasını bekleyin |
| Bir kişiye izin verilmemiş | "Yöneticiniz sizin için Casama Cloud'u açmadı." | **Bir yöneticiye sor** |
| Sunucunun bağlantısı kesildi ya da anahtar iptal edildi | "Casama Cloud bağlantısı bu sunucudan kesildi." | Yönetici: **Yeniden bağla** |
| Casama Cloud'a ulaşılamıyor | Sunucu sessizce üç kez dener, ardından "Casama Cloud'a şu anda ulaşılamıyor. Yeniden deneniyor." | **Kendi anahtarımı kullan** ya da bekleyin |
| Sunucu lisansının süresi doldu | Her zamanki gibi lisans ekranı | Lisansı yenileyin |

Yedek açıkken bunların her biri bunun yerine kendi anahtarınızla yanıtlanır ve bunu günde bir kez belirtir. Bir sınıra ulaşmadan önce, dahil edilen kullanımın ya da günlük sınırın %80'inde, **Bakiye yükle** ya da **Kendi anahtarımı kullan** seçenekleriyle bir banner ve bir bildirim alırsınız.

Casama Cloud'a neyin gittiği için [Neler eve gider](/self-hosting/what-goes-home#casama-cloud-models) sayfasına bakın.

## Elle yol: bir Casama Link anahtarı

Bulut bilgisayarları için ya da düğmeyi açacak bir uygulaması olmayan bir sunucudaki modeller için elle oluşturduğunuz bir anahtarı kullanın. Faturalandırması yukarıdakiyle aynıdır.

### 1. Casama Cloud'da bir anahtar oluşturun

Bulut çalışma alanının sahibi ya da yöneticisi olmanız gerekir.

1. Casama Cloud uygulamasında **Ayarlar → Faturalandırma**'yı açın.
2. **Sunucuya göre ücretler, Casama Link sunucuları ve anahtarlar**'ı açın.
3. **Casama Link** altında **Yeni Casama Link anahtarı**'nı seçin.
4. `home-server` gibi bir **Sunucu adı** girin ve **Oluştur**'u seçin.
5. Anahtarı kopyalayın. `kcc_` ile başlar ve yalnızca bir kez gösterilir.

Uygulamadan oluşturulan bir anahtar hem bilgisayarları hem modelleri kullanabilir. API üzerinden, bir anahtarın neler yapabileceğini `POST /v1/orgs/{id}/link/keys` üzerindeki `scopes` ile seçebilirsiniz:

| Kapsam           | Sunucunun yapabildiği                                  | Kredi harcar |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Casama Cloud'da bilgisayar oluşturmak ve kullanmak         | Evet            |
| `models`        | Modelleri Casama Cloud üzerinden çağırmak                 | Evet            |
| `remote_access` | Bir `casama.link` adresi tutmak                     | Hayır             |
| `push`          | Mağaza uygulamalarına bildirim göndermek             | Hayır             |

Bağlanarak oluşturulan bir anahtar (`casama selfhost remote on` ya da uygulamada **Telefonunuzda kullanın**) yalnızca `remote_access` ve `push` kapsamlarına sahiptir.

### 2. Sunucunuzu yapılandırın

İki değeri de `.env` dosyasına ekleyin:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Ardından `casama selfhost up` komutunu çalıştırın. API ve worker artık `casama-cloud` adlı bir bilgisayar sağlayıcısı sunar.

::: tip Sunucu başına bir anahtar
Bir sunucu tek bir `CASAMA_CLOUD_KEY` tutar. Bulut bilgisayarlarını ya da kredileri uzaktan erişimle birlikte kullanmak için anahtarı API üzerinden dört kapsamın hepsiyle oluşturun, `.env` dosyasına yazın, ardından `casama selfhost remote on` komutunu çalıştırın; bu komut zaten adres tutabilen bir anahtarı korur. Yeniden bağlanmak, anahtarı kredi harcayamayan bir anahtarla değiştirir.
:::

### 3. Bulut bilgisayarlarını kullanın

API üzerinden `casama-cloud` sağlayıcısıyla bir bilgisayar oluşturun:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

Bilgisayar Casama Cloud'da çalışır ve botlar onu diğer bilgisayarlar gibi kullanır: kabuk, dosyalar, tarayıcı, uyku ve uyanma. Sunucuda `CASAMA_CLOUD_KEY` yoksa istek `link_cloud_off` ile başarısız olur. Anahtarda `computers` kapsamı yoksa Casama Cloud isteği `computers_unavailable` ile reddeder. [API](/develop/api) ve [Bilgisayarlar](/guide/computers) sayfalarına bakın.

### 4. Anahtarı modeller için kullanın

Anahtar `.env` dosyasındayken sunucu ihtiyaç duyduğunda onu okur. Tek anahtarlı yolu kullandıysanız bu adımı atlayın: sunucunun zaten bir anahtarı var. Anahtarı bunun yerine sıradan bir model anahtarı olarak kullanmak için Casama Cloud'u gösteren bir OpenRouter model anahtarı ekleyin ve API anahtarı olarak Casama Link anahtarını girin:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Ardından bir botun ayarlarında o anahtarı ve bir model seçin. Casama Cloud çağrıları kendi model sağlayıcısına (varsayılan olarak OpenRouter) iletir ve o sağlayıcının bildirdiği maliyeti faturalandırır. Tek bir çağrı en fazla 32.768 çıktı tokenı isteyebilir (fazlası bu sayıya indirilir) ve istemi ile bu çıktı için yeterli kredi gerekir. Erken durdurduğunuz akışlı bir çağrı, istemi ve o ana kadar üretilen çıktı (akıl yürütme dahil) için faturalandırılır.

### Bilgisayarlar ve anahtarlar için faturalandırma

| Ne                | Nasıl faturalandırılır                                              |
| ------------------- | ------------------------------------------------------------ |
| Bulut bilgisayarı süresi | Saatlik; oluşturma ya da uyanmadan uyku ya da silmeye kadar          |
| Model çağrıları         | Sağlayıcının bildirdiği maliyet, Casama Cloud'un kâr payıyla     |

Kullanım, bulut çalışma alanının **Faturalandırma** ekranında sunucunuzun adıyla görünür ve kredilerinden düşülür. Krediler bittiğinde yeni bilgisayarlar, uyandırmalar, komutlar ve model çağrıları kredi eklenene kadar `out_of_credits` ile reddedilir. Çalışma alanı model kredileri için günlük sınırına ulaştığında model çağrıları o gün için de durur. [Kullanım, bütçeler ve planlar](/guide/usage) sayfasına bakın.

Bulut bilgisayarları, bulut çalışma alanının planına uyar ve onun kendi barındırılan bilgisayarlarıyla birlikte sayılır: kaç bilgisayarı olabileceği ve aynı anda kaçını çalıştırabileceği (`plan_limit`), aylık bilgisayar saatleri (`computer_hours_exceeded`) ve bilgisayar boyutu (daha büyük bir boyut istenirse planınkine indirilir). Çalışma alanının kredileri ya da bilgisayar saatleri bittiğinde Casama Cloud çalışan bilgisayarlarını kendisi uyku moduna alır ve bir sonraki uyandırma onları o uykudan geri getirir.

### Bir anahtarı iptal edin

1. Casama Cloud'da **Ayarlar → Faturalandırma**'yı, ardından **Sunucuya göre ücretler, Casama Link sunucuları ve anahtarlar**'ı açın.
2. **Casama Link** altında, sunucunun yanındaki silme simgesini seçin.
3. **İptal et** ile onaylayın.

O sunucu bulut bilgisayarlarını ve kredileri kullanmayı hemen bırakır. Anahtar bir adres de tutuyorsa adres de kaldırılır.

### Sınırlar

- Bulut bilgisayarları için canlı görünüm ve terminaller Casama Link üzerinden kullanılamaz. Botlar bilgisayarı yine de kullanabilir.
- Uygulamada bilgisayar oluştururken `casama-cloud` sağlayıcısını seçme seçeneği yok. API'yi kullanın.
- Bir bulut bilgisayarı, onu ilk oluşturan bulut çalışma alanına aittir. Diğer bulut çalışma alanları onu kullanamaz.

## İlgili

- [Casama Cloud'a geçin](/self-hosting/move-to-cloud)
- [Neler eve gider](/self-hosting/what-goes-home)
- [Casama Link'e genel bakış](/guide/casama-link)
- [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access)
- [Bilgisayar sağlayıcıları](/self-hosting/computers#casama-link-computers)
- [Yapılandırma](/self-hosting/configuration#casama-link)
- [Kullanım, bütçeler ve planlar](/guide/usage)
- [CLI](/develop/cli)
