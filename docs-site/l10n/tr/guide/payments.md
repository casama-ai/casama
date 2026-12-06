# Onaylı ödemeler

Bir bot sizin adınıza bir satıcıya ödeme yapabilir; örneğin bir web sitesinde siparişi tamamlamak için, her seferinde sizin onayladığınız tek kullanımlık bir sanal kartla. Kartlar çalışma alanınızın kendi Stripe Issuing hesabından gelir ve bot kart numarasını asla görmez.

## Ödemeleri kurun

Ödemeleri çalışma alanı sahipleri bir kez bağlar.

1. Stripe'ta hesabınızda Issuing olduğundan emin olun.
2. Casama'da **Ayarlar** → **Çalışma alanı ayarları** → **Ödemeler** bölümünü açın.
3. **Stripe gizli anahtarınızı (Issuing ile)** girin.
4. Stripe'ta, `issuing_authorization.request` ve `issuing_authorization.created` olayları için **Stripe webhook'unu buraya yönlendirin** altında gösterilen adrese işaret eden bir webhook ekleyin. **Webhook imzalama sırrı**'nı Casama'ya yapıştırın.
5. Kart sahibi bilgilerini doldurun: **Kartlardaki ad**, e-posta, adres ve ülke.
6. Sınırları ayarlayın (aşağıya bakın), ardından **Kaydet**'e dokunun.

Casama kaydetmeden önce anahtarı kontrol eder, anahtarı ve imzalama sırrını şifreli olarak saklar ve Stripe hesabınızda kart sahibini oluşturur.

## Harcama sınırları

| Sınır                                 | Varsayılan | Neyi sınırlar                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Aylık çalışma alanı sınırı (USD)**   | $500    | Bu ay tüm botlarda onaylanan tutarlar   |
| **Bot başına aylık sınır (USD)**     | $200    | Bu ay her bot için onaylanan tutarlar      |

Sınırlar, içinde bulunulan takvim ayında oluşturulan ve kullanılan kartların tutarlarını sayar. Bir sınırı aşacak bir istek, herhangi bir kart oluşturulmadan reddedilir. **Ödemeler** satırı bu ay ne kadar harcandığını gösterir.

## Bir ödeme nasıl işler

1. Bot satıcı, tutar, para birimi ve nedenle birlikte ödeme yapmak ister.
2. "$89.50 için" gibi tutarı ve satıcıyı gösteren bir onay kartı alırsınız. Onaylayın veya reddedin.
3. Onayladığınızda Casama o tek satın alma için bir sanal kart oluşturur.
4. Bot ödeme formunu doldurur. Kart bilgilerini değil yer tutucuları alır; gerçek numarayı, son kullanma tarihini ve güvenlik kodunu sayfaya Casama doldurur.
5. Satıcı karttan çekim yaptığında Stripe, Casama'dan bunu gerçek zamanlı olarak onaylamasını ister. Casama yalnızca doğru çekimi onaylar, ardından kartı iptal eder.

::: warning Ödemeler her zaman sorar
Botun otonomi düzeyi, "her zaman izin ver" izinleri veya eylem kuralları ne olursa olsun her ödeme önce size sorar. Bir ödeme onayında "her zaman izin ver"i seçmenin hiçbir etkisi yoktur.
:::

## Kart kuralları

Her kart:

- **Tek kullanımlıktır.** İlk onaylanan çekimden sonra kart iptal edilir.
- Vergi veya küçük farkları karşılamak için **tutarın %5 fazlasıyla sınırlıdır**.
- **Bir saatle sınırlıdır.** Kullanılmayan kartlar otomatik olarak iptal edilir.
- **Satıcıya bağlıdır.** Bir çekim yalnızca onaylanan satıcının adındaki ayırt edici bir kelime çekimin satıcı adında geçiyorsa, para birimi eşleşiyorsa, tutar %5 içinde kalıyorsa ve kart hâlâ geçerliyse onaylanır.

Bazı satın almalara asla izin verilmez ve hiçbir kural bunu gevşetemez. Casama bunları satıcıya ve nedene göre, herhangi bir kart oluşturulmadan reddeder:

- Menkul kıymetler, hisse senetleri ve aracı kurumlar
- Kripto
- Hediye kartları ve ön ödemeli kartlar
- Para transferleri ve havaleler
- Bireylere ödeme yapmak için kullanılan ödeme uygulamaları

Ek bir güvence olarak her kart şu satıcı kategorilerini de engeller: menkul kıymet aracıları, havale emirleri, ön ödemeli değer ve hediye kartı yüklemeleri, havaleler, finans kuruluşları, nakit ödemeler ve kumar.

## Kart bilgilerini gizli tutma

Bot yalnızca yer tutucularla çalışır. Casama bunları yalnızca şu durumlarda doldurur:

- bir web formu doldurmak veya bir HTTP isteği yapmak gibi gizli bilgi kabul eden araçlarda,
- aynı çalıştırma için oluşturulmuş kart için, kart hâlâ geçerliyken.

Doldurulan değerler araç çıktısından temizlenir; böylece kart bilgileri asla modele, zaman çizelgesine veya günlüklere ulaşmaz.

## Ödemeleri inceleyin

Çalışma alanı ayarlarındaki **Ödemeler** bölümü en son beş kartı; tutarı, satıcısı, durumu ve nedeniyle listeler. Durumlar arasında oluşturuldu, kullanıldı, reddedildi, süresi doldu ve iptal edildi bulunur.

## Sınırlar

- Ödemeler yalnızca kendi Stripe Issuing hesabınızla çalışır. Casama Cloud'da Casama'nın oluşturduğu kartlar sunulmaz.
- Ödemeleri yalnızca sahipler kurabilir ve sınırları değiştirebilir.
- Bot başına sınır her bota uygulanır. Henüz bir bota farklı bir sınır verecek bir ayar yoktur.
- Aylık sınırlar ABD doları olarak belirlenir ve her kartın istenen tutarıyla döviz çevirisi yapılmadan karşılaştırılır.
- Stripe bağlantısı Stripe'ın herkese açık API dokümanlarını izler ve canlı bir Issuing hesabıyla değil, henüz bir benzetimle test edilmiştir.

## İlgili

- [Otonomi ve onaylar](/guide/autonomy)
- [Uygulamalar ve bağlantılar](/guide/connections)
- [Kullanım ve bütçeler](/guide/usage)
- [Gizlilik ve veriler](/guide/privacy)
