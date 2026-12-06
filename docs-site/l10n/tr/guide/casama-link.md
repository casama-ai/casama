# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link, kendi çalıştırdığınız bir Casama sunucusunu bir Casama Cloud çalışma alanına bağlar. Eskiden adı Casama Connect, ücretli bölümünün adı ise Cloud Connect'ti.

İki bölümü vardır. Birini veya ikisini birden kullanabilirsiniz.

| Bölüm | Sunucunuza ne sağlar | Maliyet | Nereden başlamalı |
| --- | --- | --- | --- |
| **Uzaktan erişim** | Telefonunuzun alan adı veya açık port olmadan ulaşabileceği bir `https://….casama.link` adresi, kod tarayarak oturum açma ve App Store ile Google Play'deki uygulamalarda bildirimler | Her planda ücretsiz. Bilgisayardan uzaktayken canlı video Plus ve üzerinde gelir. | [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) |
| **Bulut bilgisayarlar ve krediler** | Casama Cloud'da çalışan bot bilgisayarları ve Casama Cloud kredilerinden ödenen model çağrıları | Bulut çalışma alanına faturalandırılır | [Bulut bilgisayarlar ve krediler](/self-hosting/casama-link-cloud) |

Casama Link bir Casama Cloud hesabı gerektirir. Bkz. [Kaydolma](/guide/getting-an-invite).

Her iki durumda da botlarınız, sohbetleriniz, hafızanız ve dosyalarınız sunucunuzda kalır. Casama Cloud bağlı sunucunun bir kaydını (adı, adresi ve en son ne zaman bağlandığı) tutar ve kullandığınız bölümün ihtiyaç duyduklarını iletir: uzaktan erişim için bildirimler, ücretli bölüm için bilgisayar komutları ve model çağrıları.

<ReelEmbed id="i2" />

## Hangisine ihtiyacım var?

- **Sunucum Mac'imde veya PC'mde çalışıyor ve onu telefonumdan kullanmak istiyorum.** Uzaktan erişim. `casama selfhost remote on` komutunu çalıştırın ya da masaüstü uygulamasında **Ayarlar → Casama Link** altında **Telefonunuzda kullanın**'ı seçin.
- **Sunucumun kendi alan adı var ama bildirimler mağaza uygulamalarına ulaşmıyor.** Yalnızca uzaktan erişimin bildirim bölümü: `casama selfhost remote link`. Bkz. [Adres olmadan bağlama](/self-hosting/remote-access#link-without-an-address).
- **Bot bilgisayarlarını barındırmak veya model anahtarlarını yönetmek istemiyorum.** Bulut bilgisayarlar ve krediler.
- **Sunucumun makinesi bot bilgisayarlarını çalıştıramıyor.** Bulut bilgisayarlar, botlarına çalışacak bir yer sağlar. Bkz. [Bulut bilgisayarlar ve krediler](/self-hosting/casama-link-cloud).

## Anahtarlar

Her bağlı sunucu `CASAMA_CLOUD_KEY` içinde bir anahtar (`kcc_…`) tutar. Anahtarın neler yapabileceği nasıl oluşturulduğuna bağlıdır:

| Oluşturan | Neler yapabilir | Kredi harcar mı |
| --- | --- | --- |
| Bağlama (`casama selfhost remote on` veya `remote link` ya da masaüstü uygulaması) | Adres tutma, bildirim gönderme | Hayır |
| Casama Cloud'un Faturalandırma ekranındaki **Yeni Casama Link anahtarı** | Bulut bilgisayarlar, model kredileri | Evet |
| API (`scopes` ile `POST /v1/orgs/{id}/link/keys`) | Dördünün herhangi bir karışımı | Bilgisayarları veya modelleri içeriyorsa |

Çalışma alanı sahipleri ve yöneticileri bağlı sunucularını ve anahtarlarını Casama Cloud'da **Ayarlar → Faturalandırma** altında, **Sunucuya göre ücretler, Casama Link sunucuları ve anahtarlar** bölümünde görür. Bir anahtarı iptal etmek, o sunucunun anahtarı kullanmasını hemen durdurur ve varsa adresini kaldırır.

## İlgili

- [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access)
- [Bulut bilgisayarlar ve krediler](/self-hosting/casama-link-cloud)
- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Kullanım, bütçeler ve planlar](/guide/usage)
- [Gizlilik ve güvenlik](/guide/privacy)
