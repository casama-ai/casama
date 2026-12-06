# Bilgisayarınıza kurun

Casama masaüstü uygulaması, tek tıkla kendi bilgisayarınızda bir sunucu çalıştırabilir. Terminale ihtiyacınız yok. Kişisel lisans, tek bir kişinin kişisel kullanımı için ücretsizdir; iş amaçlı kullanım için bir [işletme lisansı](/self-hosting/licenses) gerekir.

<ReelEmbed id="i3b" />

## Hangi uygulamalar bunu yapabilir

| Uygulama | Bu bilgisayarda çalıştırma |
| --- | --- |
| [casama.ai/download](https://casama.ai/download) adresinden indirilen Mac uygulaması | Evet |
| Windows masaüstü uygulaması | Evet |
| Linux masaüstü uygulaması | Evet |
| Mac App Store | Hayır |
| iPhone, iPad, Android, web | Hayır. Bunlar sunucunuza bağlanır, [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) sayfasına bakın |

## Neye ihtiyacınız var

- **Docker.** Mac'te ya da Windows'ta Docker Desktop (Windows, WSL 2 kullanır) veya Linux'ta Compose v2 ile Docker. Uygulama kurmanıza yardımcı olur.
- **Yaklaşık 10 GB boş disk alanı.** İlk indirme yaklaşık 2,5 GB'tır; açıldıktan sonra imajlar yaklaşık 10 GB yer kaplar. Botlarınızın dosyaları zamanla daha fazla yer kaplar.
- **8 GB ya da daha fazla bellek.** Çalışan her bilgisayar için yaklaşık 2 GB hesaplayın.
- Ücretsiz kişisel lisansınız için **bir Casama hesabı**.
- **Bir model:** kendi sağlayıcı anahtarınız ya da Ollama'daki gibi kendiniz çalıştırdığınız bir model.

## Kurulum

1. Uygulamayı açın. Giriş ekranında **Bu Mac'te çalıştır**'ı seçin (Windows ve Linux'ta **Bu bilgisayarda çalıştır**).
2. **Docker.** Uygulama Docker'ı arar. Yoksa sizi yükleyiciye yönlendirir. Docker çalışmaya başlayınca kurulum devam eder.
3. **Sunucu.** Uygulama en yeni self-host sürümünü indirir, ayarları ve yeni gizli anahtarları yazar, imajları çeker ve sunucuyu başlatır. İlk başlatma birkaç dakika sürer.
4. **Lisans.** Ücretsiz kişisel lisansınızı almak için Casama hesabınızla giriş yapın. İşletme anahtarınız varsa bunun yerine onu girin.
5. **Hesap ve model.** Bu sunucuda kullanacağınız hesabı oluşturun, ardından bir model anahtarı ya da yerel bir model adresi ekleyin.
6. **Telefon (isteğe bağlı).** [Casama Link](/self-hosting/remote-access)'i açın ve kodu telefonunuzla tarayın.

Sunucu yalnızca bu bilgisayarda dinler. İhtiyaç duyduğu bir port doluysa uygulama başka bir port seçer.

Linux'ta Docker çalışıyor ama kullanıcınız onu kullanamıyorsa `sudo usermod -aG docker $USER` komutunu çalıştırın, ardından oturumu kapatıp yeniden açın.

## Bunun yerine terminalden çalıştırın

CLI aynı sürümü kurar:

```sh
casama selfhost install --local
```

Tüm adımlar için [Bir sunucuya kurun](/self-hosting/server) sayfasına bakın.

## Güncel tutun

Uygulama her gün yeni bir sürüm olup olmadığını kontrol eder. **Güncelle** yedek alır, yeni sürümü kurar ve yeni sürüm düzgün başlamazsa eskisine geri döner. [Güncellemeler ve geri alma](/self-hosting/updates) sayfasına bakın.

## İlgili

- [Kendi sunucunuzda barındırma](/self-hosting/)
- [Lisanslar](/self-hosting/licenses)
- [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access)
- [Neler eve gider](/self-hosting/what-goes-home)
- [Sorun giderme](/self-hosting/troubleshooting)
