# Kendi sunucunuzda barındırma

::: info Bir sonraki sürümle kullanılabilecek
Kendi sunucunuzda barındırma bir sonraki sürümle geri dönüyor. O sürüm çıkana kadar bu sayfalardaki indirmeler, komutlar ve uygulama düğmeleri henüz kullanılamaz.
:::

Casama, Casama Cloud'da ya da kendi bilgisayarınızda veya sunucunuzda çalışır. Kendi sunucunuzda barındırdığınızda Docker yüklü tek bir makine tüm yığını çalıştırır: Supabase (Postgres, Auth, REST ve Realtime), Casama API ve worker, bot bilgisayarları için sandbox supervisor ve çıkış proxy'si, canlı görünüm için TURN aktarıcısı ve HTTPS için Caddy. Kendi model anahtarlarınızı ya da kendiniz çalıştırdığınız bir modeli getirirsiniz.

## Kişisel ve işletme

| | Kişisel | İşletme |
| --- | --- | --- |
| **Kimin için** | Tek kişi, kişisel kullanım. İş ya da işletme için değil | İş ve şirketler |
| **Fiyat** | Ücretsiz | Aktif kullanıcı başına ayda $29 ya da yıllık faturalandırmayla ayda $24. [Bize ulaşın](mailto:partners@casama.ai) |
| **Nasıl alınır** | Casama hesabınızla giriş yapın | Bir işletme anahtarı. 30 günlük deneme anahtarı [casama.ai/self-hosted](https://casama.ai/self-hosted) adresinden alınır |
| **Kişiler** | Tek üye | Lisanstaki koltuk sayısına kadar aktif kullanıcı |
| **Botlar** | Makinenizin çalıştırabildiği kadar | Makinenizin çalıştırabildiği kadar |
| **Modeller** | Kendi sağlayıcı anahtarlarınız ve yereller dahil OpenAI uyumlu uç noktalar, ücretsiz. Ya da herhangi bir Cloud planıyla [Casama Cloud modelleri](/self-hosting/casama-link-cloud) | Kendi sağlayıcı anahtarlarınız ve OpenAI uyumlu uç noktalar, ücretsiz. Ya da herhangi bir Cloud planıyla [Casama Cloud modelleri](/self-hosting/casama-link-cloud) |
| **Çalışma alanı paylaşımı, SSO, denetim dışa aktarma** | Hayır | İşletme. SSO ve denetim iletme yıllık lisanslarla gelir |

Kişisel lisans, telefonunuz için bir [Casama Link](/self-hosting/remote-access) adresi içerir. Lisans kendini çevrimiçi yeniler. Süresi dolduğunda verileriniz okumanız ve dışa aktarmanız için sizde kalır. [Lisanslar](/self-hosting/licenses) sayfasına bakın.

## Neler açık, neler kapalı

Casama'nın uygulamaları, `computerd`, SDK'lar, CLI ve MCP sunucusu açık kaynaktır (AGPL-3.0 ve Apache-2.0); bir botun neler yapabileceğine karar veren her şey de öyle: güvenlik kuralları, botun bilgisayarı ve ağ koruması. Casama Cloud, açık kaynak olmayan Casama Engine üzerinde çalışır.

Motoru kendiniz çalıştırmak için onu bir lisans altında imzalı konteyner imajları olarak kurarsınız. İmajlar registry girişi gerektirmez. Bilgisayar imajları ve çıkış proxy'si dahil açık kısımlar herkese açık kaynaktan oluşturulur. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) dosyasına bakın.

## İki kurulum yolu

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Bilgisayarınızda](/self-hosting/desktop):** casama.ai'dan indirilen Mac uygulamasında ya da Windows veya Linux masaüstü uygulamasında tek tık.
- **[Bir sunucuda](/self-hosting/server):** GitHub'daki self-host sürümü, `install.sh` ya da `casama selfhost install` ile kurulur.

Ardından [Güncellemeler ve geri alma](/self-hosting/updates), [Neler eve gider](/self-hosting/what-goes-home), [Yapılandırma](/self-hosting/configuration) ve [İşletim](/self-hosting/operations) sayfalarına bakın.

## Neler elde edersiniz

Kurulum bu servisleri Docker Compose ile başlatır (`casama-selfhost` projesi, böylece aynı makinedeki başka bir Casama yığınıyla asla çakışmaz):

| Servis         | Ne yapar                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | Tek herkese açık adres. TLS sertifikalarını otomatik olarak alır ve istekleri API'ye, Supabase'e ya da web uygulamasına yönlendirir. |
| `api`           | Casama API (yığının içinde 8787 portu), ayrıca 8790 portunda Pages.                                         |
| `worker`        | Botları çalıştırır: sohbetler, rutinler, hafıza, bağlantılar ve zamanlanmış işler.                                          |
| `db`            | Supabase Postgres 17. Supabase Vault'taki şifrelenmiş gizli anahtarlar dahil tüm verileri tutar.                         |
| `auth`          | Supabase Auth (hesaplar, giriş, iki adımlı giriş, SAML SSO).                                               |
| `rest`          | Uygulamaların okuma için kullandığı PostgREST.                                                                       |
| `realtime`      | Sohbet ve çalışma güncellemelerini uygulamalara akış olarak ileten Supabase Realtime.                                           |
| `kong`          | Auth, REST ve Realtime'ın önündeki Supabase ağ geçidi.                                                    |
| `migrate`       | Her başlangıçta bir kez çalışır. Auth ve Realtime'ı bekler, ardından Casama'nın veritabanı geçişlerini uygular.             |
| `supervisor`    | Bot bilgisayarlarını oluşturur, uyutur ve uyandırır. Docker soketine erişimi olan tek servis.                   |
| `egress`        | Bilgisayarlardan internete giden tek yol. Özel, loopback ve bulut meta verisi adreslerini engeller.        |
| `turn`          | Masaüstü bilgisayarların canlı görünümü için bir coturn aktarıcısı.                                                           |

İsteğe bağlı Compose profilleri daha fazlasını ekler:

| Profil      | Servisler                                   | Nasıl açılır                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter ve Grafana      | Yükleyicinin `--monitoring` seçeneği                |
| `search`     | SearXNG, botlar için ücretsiz web araması          | Yükleyicinin `--search` seçeneği                            |
| `backup`     | Günlük sunucu dışı yedeklemeler                     | Yükleyicinin `--backups` seçeneği                           |
| `link`       | `connector`: Casama Link'in tüneli, alan adı gerektirmeyen herkese açık bir adres | `casama selfhost remote on`, [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) sayfasına bakın |
| `pdf`        | Sayfalarda **PDF dışa aktar** için Gotenberg     | [Sayfa PDF'leri](/self-hosting/configuration#page-pdfs) bölümüne bakın |
| `s3`         | SeaweedFS, S3 uyumlu nesne depolama    | [Nesne depolama](/self-hosting/configuration#object-storage) bölümüne bakın |

Bir istek nasıl ilerler:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

Bot bilgisayarları `casama-c-<id>` adlı Docker konteynerleridir. Root olmayan bir kullanıcıyla, salt okunur bir kök dosya sistemiyle, Linux yetenekleri olmadan, CPU, bellek ve işlem sınırlarıyla ve tek çıkış yolu çıkış proxy'si olan özel bir ağla çalışırlar. Ayrıntılar ve bilgisayarları E2B, Daytona, Kubernetes ve diğerlerinde çalıştırmak için [Bilgisayar sağlayıcıları](/self-hosting/computers) sayfasına bakın.

## İlgili

- [Bilgisayarınıza kurun](/self-hosting/desktop)
- [Bir sunucuya kurun](/self-hosting/server)
- [Lisanslar](/self-hosting/licenses)
- [Güncellemeler ve geri alma](/self-hosting/updates)
- [Neler eve gider](/self-hosting/what-goes-home)
- [Yapılandırma](/self-hosting/configuration)
- [İşletim](/self-hosting/operations)
- [Bilgisayar sağlayıcıları](/self-hosting/computers)
- [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access)
- [Casama Cloud modelleri, bilgisayarları ve kredileri](/self-hosting/casama-link-cloud)
- [Casama Cloud'a geçin](/self-hosting/move-to-cloud)
- [Sorun giderme](/self-hosting/troubleshooting)
- [Hızlı başlangıç](/quick-start)
- [CLI](/develop/cli)
- [Docker ile kendi sunucunuzda yapay zeka botu barındırma, adım adım](https://casama.ai/learn/how-to-self-host-an-ai-agent) (casama.ai'da)
