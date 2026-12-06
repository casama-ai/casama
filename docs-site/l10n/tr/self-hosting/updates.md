# Güncellemeler ve geri alma

Casama Cloud'un sunucu güncellemeleriyle birlikte yeni bir kendi sunucunuzda barındırma sürümü çıkar, böylece kendi sunucunuzda barındırılan bir sunucu Cloud'un çalıştırdığını çalıştırabilir. Bir sürüm her imajı özetine (digest) göre sabitler.

## Masaüstü uygulamasında

Uygulama her gün yeni bir sürüm olup olmadığını kontrol eder. Varsa **Güncelle**'yi seçin. Uygulama:

1. Sunucuyu yedekler.
2. Yeni imajları çeker.
3. Veritabanı geçişlerini uygular ve yeni sürümü başlatır.
4. Sunucunun sağlıklı olduğunu bildirmesini bekler.

Sağlık kontrolü başarısız olursa uygulama daha önce çalıştırdığınız imajlara geri döner.

## Bir sunucuda

```sh
casama selfhost update
```

Aynısını yapar: yedekleme, çekme, geçiş, başlatma, sağlık kontrolü ve kontrol başarısız olursa önceki imajlara geri dönme. `.env` içindeki ayarlarınız ve verileriniz korunur.

Elle kurduysanız ve CLI'ı kullanmıyorsanız önce yedekleyin, ardından yeni sürümü kurulum klasörünüzün üzerine açın ve `./install.sh` komutunu yeniden çalıştırın. `.env` dosyasını korur. Bu yol eski sürüme kendiliğinden geri dönmez.

Çalışmalar yeniden başlatmadan etkilenmez. Bir onay, bir anahtar ya da devralma bekleyen çalışmalar kaldıkları yerden devam eder ve beklemede geçen süre bir çalışmanın süre sınırına sayılmaz.

## Güncellemeden sonra

- Sunucuyu `casama selfhost status` ile ve yönetici konsolundan kontrol edin.
- Bilgisayarlar yeni bilgisayar imajlarını, dosyaları ve oturumlarıyla birlikte, bir sonraki uyuyup uyanışlarında ya da yeniden başlatıldıklarında alır.

## Bir güncelleme geri alındıysa

Sunucunuz yeniden önceki sürümü çalıştırır. Geri alma, veritabanını değil önceki imajları geri koyar: güncellemenin veritabanında zaten yaptığı değişiklikler kalır. Önceki sürüm bunlarla başlamazsa güncellemeden önce alınan yedeği geri yükleyin (aşağıda). Günlükleri okuyun, bildirdiklerini düzeltin ve yeniden deneyin:

```sh
casama selfhost logs migrate api worker
```

Güncellemeden önce alınan yedek diskte kalır. Verileri de geri koymak için [Geri yükleme](/self-hosting/operations#restore) bölümüne bakın.

## Sürümler

Bir sürüm `2026.11.26-c20edba` gibi görünür: tarih ve derlendiği commit. Kurulum klasörünüzdeki `images.env`, çalıştırdığınız sürümü `CASAMA_ENGINE_VERSION` olarak kaydeder. En yeni sürüm `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json` adresinde listelenir.

## İlgili

- [İşletim](/self-hosting/operations)
- [Lisanslar](/self-hosting/licenses)
- [Sorun giderme](/self-hosting/troubleshooting)
