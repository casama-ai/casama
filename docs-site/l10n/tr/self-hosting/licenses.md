# Lisanslar

Kendi sunucunuzda barındırılan bir Casama sunucusu bir lisans anahtarıyla çalışır. Üç türü vardır.

| | Kişisel | Deneme | İşletme |
| --- | --- | --- | --- |
| **Kimin için** | Tek kişi, kişisel kullanım, kendi bilgisayarınızda ya da sunucunuzda | Casama'yı bir işletme için değerlendirmek | İş ve şirketler |
| **Fiyat** | Ücretsiz | Ücretsiz | Aktif kullanıcı başına ayda $29 ya da yıllık faturalandırmayla ayda $24. [Bize ulaşın](mailto:partners@casama.ai) |
| **Nasıl alınır** | Casama hesabınızla giriş yapın | [casama.ai/self-hosted](https://casama.ai/self-hosted) adresinden isteyin; anahtar e-postayla gelir | [partners@casama.ai](mailto:partners@casama.ai) adresine yazın; anahtar e-postayla gelir |
| **Süre** | 30 gün, kendini çevrimiçi yeniler | 30 gün | Anlaşmaya göre |
| **Kişiler** | Tek üye | Anahtar belirler | Koltuk sayısına kadar aktif kullanıcı |

## Kişisel

Kişisel lisans ücretsizdir. Tek bir kişi ve kişisel kullanım içindir; iş ya da işletme için değildir. Kendi bilgisayarınızı ya da kendi sunucunuzu kapsar.

Bir Casama Cloud Pro kullanıcısının sahip olduklarını, Casama Cloud'un modelleri olmadan içerir: tek üye, makinenizin çalıştırabildiği kadar bot, kendi sağlayıcı anahtarlarınız ve OpenAI uyumlu uç noktalar (yereller dahil) ve bir [Casama Link](/self-hosting/remote-access) adresi.

Çalışma alanı paylaşımı, çoklu oturum açma ve denetim dışa aktarma için işletme lisansı gerekir. İkinci bir kişiyi davet etmek bir işletme lisansı ister.

**Almak için**, sunucunuz sorduğunda Casama hesabınızla giriş yapın. Masaüstü uygulamasında bu, kurulumun bir adımıdır. Bir sunucuda, ona bağlı Casama uygulamasını kullanın ya da `casama selfhost license personal` komutunu çalıştırın. Henüz bir Casama hesabınız yoksa aynı adımda oluşturabilirsiniz: kişisel lisans istemek, e-posta adresinizin davet listesini geçmesini sağlar.

## İşletme

Bir işletmenin her aktif kullanıcı için ücretli bir lisansa ihtiyacı vardır: aktif kullanıcı başına ayda $29 ya da yıllık faturalandırmayla ayda $24. Aktif kullanıcı, o ay sunucuyu kullanan bir üyedir. [partners@casama.ai](mailto:partners@casama.ai) adresine yazın. Yıllık bir lisans çoklu oturum açma, denetim günlüğü iletme ve çevrimdışı bir anahtar ekleyebilir.

### Önce deneyin

[casama.ai/self-hosted](https://casama.ai/self-hosted) adresine e-posta adresinizi girin, size 30 günlük bir deneme anahtarı e-postayla gönderelim. Anahtar, ilk yenilendiğinde kendini sunucunuza bağlar.

### Koltuklar

İşletme lisansı aktif kullanıcıları sayar. Tüm koltuklar dolduğunda, daha fazla koltuk alana ya da birini çıkarana kadar üye ekleme `license_seats` ile başarısız olur.

### Çevrimdışı anahtarlar

Yıllık lisansın parçası olan çevrimdışı bir anahtar çevrimiçi yenilenmez. Onu diğer anahtarlar gibi girin. Süresi dolmadan yenisini isteyin.

## Bir anahtar girin

Şunlardan birini yapın:

- Sunucunuza bağlı Casama uygulamasını açın ve işletme anahtarı girmeyi seçin.
- Sunucuda `casama selfhost license` komutunu çalıştırın.
- Onu `.env` dosyasına `CASAMA_LICENSE_KEY` olarak yazın, ardından `casama selfhost up` komutunu çalıştırın.

Bir sunucunun lisansı yokken ona ulaşabilen herkes ilk lisansı girebilir. Ondan sonra yalnızca bir sunucu sahibi değiştirebilir. Uygulamada ya da CLI ile ayarladığınız bir anahtar veritabanında saklanır ve daha yeniyse `.env` içindekinin önüne geçer.

## Yenileme

Kişisel ve deneme anahtarları 30 gün geçerlidir. 20. günden itibaren sunucu bunları arka planda `api.casama.ai` üzerinden yeniler. Bunun için ara sıra giden HTTPS bağlantısı gerekir. Yenileme yalnızca [Neler eve gider](/self-hosting/what-goes-home) sayfasında listelenenleri gönderir.

## Lisansın süresi dolduğunda

Verileriniz asla kilitlenmez. Giriş yapma, okuma, dışa aktarma ve yedeklemeler çalışmaya devam eder.

| Ne zaman | Ne olur |
| --- | --- |
| Süresi dolmadan önce | Her şey çalışır |
| Süresi dolduktan sonraki 14 gün (ek süre) | Her şey çalışır ve bir banner nasıl yenileneceğini söyler |
| Ek süreden sonra | Yeni bot çalışmaları `license_expired` ile durur. Okuma, dışa aktarma ve yedeklemeler çalışmaya devam eder |

Yenileyin ya da yeni bir anahtar girin, botlar yeniden çalışır.

## Yeni bir bilgisayara geçiş

Hesap başına bir kişisel lisans alırsınız. Taşımak için Casama'yı yeni bilgisayara ya da sunucuya kurun ve aynı Casama hesabıyla giriş yapın. Lisans oraya geçer ve eski sunucu onu yenilemeyi bırakır. Eski sunucunun anahtarı süresi dolana kadar geçerlidir, ardından ek süre uygulanır.

Verilerinizi yanınızda götürmek için eski sunucuyu [yedekleyin](/self-hosting/operations#back-up-your-server) ve yenisine geri yükleyin.

## Lisansınızı kontrol edin

Uygulama lisansın durumunu gösterir. `casama selfhost license` bunu terminalde gösterir. Sunucu giriş yapmadan da yanıt verir:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Durumu (`setup`, `active`, `grace` ya da `expired`), sürümü, anahtarın süresinin ne zaman dolacağını, ek sürenin ne zaman biteceğini, üyeleri ve koltukları ve motor sürümünü döndürür.

## Koşullar

Lisans, lisans denetimini kaldırmaya ya da atlatmaya, bir anahtarı paylaşmaya veya motoru başkalarına barındırılan bir hizmet olarak sunmaya izin vermez. Tam koşullar lisansla birlikte gelir ve [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) neyin açık kaynak olduğunu listeler.

## İlgili

- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Güncellemeler ve geri alma](/self-hosting/updates)
- [Neler eve gider](/self-hosting/what-goes-home)
