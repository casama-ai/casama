# Kendi sunucunuzda barındırma

Casama, Casama Cloud'da ya da kendi bilgisayarınızda veya sunucunuzda çalışır. Kendi sunucunuzda barındırılan kurulumda, Docker yüklü tek bir bilgisayar tüm yığını çalıştırır: Supabase (Postgres, Auth, REST ve Realtime), Casama API'si ve worker, botların bilgisayarları için sandbox supervisor ve çıkış proxy'si, canlı görünüm için TURN aktarıcısı ve HTTPS için Caddy. Model anahtarlarını kendiniz getirirsiniz ya da kendi çalıştırdığınız bir modeli kullanırsınız.

## Personal ve Business

| | Personal | Business |
| --- | --- | --- |
| **Kimler için** | Tek kişi, kişisel kullanım. İş veya ticari amaçlı değil | İş ve şirketler |
| **Fiyat** | Ücretsiz | Etkin kullanıcı başına aylık $29 veya yıllık faturalandırıldığında aylık $24. [Bize ulaşın](mailto:partners@casama.ai) |
| **Nasıl edinirsiniz** | Casama hesabınızla oturum açın | Bir Business anahtarı. 30 günlük deneme anahtarını [casama.ai/self-hosted](https://casama.ai/self-hosted) adresinden isteyebilirsiniz |
| **Kişiler** | Bir üye | Lisanstaki koltuk sayısına kadar aktif kullanıcı |
| **Botlar** | Bilgisayarınızın kaldırabildiği kadar | Bilgisayarınızın kaldırabildiği kadar |
| **Modeller** | Kendi sağlayıcı anahtarlarınız ve yereller dahil OpenAI uyumlu uç noktalar, ücretsiz. Ya da herhangi bir Cloud planıyla [Casama Cloud modelleri](/self-hosting/casama-link-cloud) | Kendi sağlayıcı anahtarlarınız ve OpenAI uyumlu uç noktalar, ücretsiz. Ya da herhangi bir Cloud planıyla [Casama Cloud modelleri](/self-hosting/casama-link-cloud) |
| **Çalışma alanı paylaşımı, SSO, denetim dışa aktarımı** | Hayır | Business. SSO ve denetim iletimi yıllık lisanslarla birlikte gelir |

Personal lisansı, telefonunuz için bir [Casama Link](/self-hosting/remote-access) adresi içerir. Lisans çevrimiçi olarak kendini yeniler. Bir lisansın süresi dolduğunda verileriniz size ait kalır; okuyabilir ve dışa aktarabilirsiniz. Bkz. [Lisanslar](/self-hosting/licenses).

## Nelerin açık, nelerin kapalı olduğu

Casama'nın uygulamaları, `computerd`, SDK'ları, CLI'si ve MCP sunucusu açık kaynaktır (AGPL-3.0 ve Apache-2.0); bir botun neler yapabileceğine karar veren her şey de öyle: güvenlik kuralları, botun bilgisayarı ve ağ koruması. Casama Cloud, açık kaynak olmayan Casama Engine üzerinde çalışır.

Motoru kendiniz çalıştırmak için onu, bir lisansla imzalı kapsayıcı imajları olarak kurarsınız. İmajlar için kayıt defterinde oturum açmanız gerekmez. Bilgisayar imajları ve çıkış proxy'si dahil açık kısımlar, herkese açık kaynaktan derlenir. Bkz. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Kurulumun iki yolu

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Bilgisayarınızda](/self-hosting/desktop):** casama.ai'den indirdiğiniz Mac uygulamasında veya Windows ya da Linux masaüstü uygulamasında tek tık.
- **[Bir sunucuda](/self-hosting/server):** GitHub'daki kendi sunucunuzda barındırma sürümü, `install.sh` veya `casama selfhost install` ile kurulur.

Sonra bkz. [Güncellemeler ve geri alma](/self-hosting/updates), [Neler eve gider](/self-hosting/what-goes-home), [Yapılandırma](/self-hosting/configuration) ve [İşletim](/self-hosting/operations).

## Ne elde edersiniz

Kurulum, şu hizmetleri Docker Compose ile başlatır (proje adı `casama-selfhost`, böylece aynı bilgisayardaki başka bir Casama yığınıyla asla çakışmaz):

| Hizmet         | Ne yapar                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | Tek herkese açık adres. TLS sertifikalarını otomatik alır ve istekleri API'ye, Supabase'e veya web uygulamasına yönlendirir. |
| `api`           | Casama API'si (yığın içinde 8787 portu) ve 8790 portunda sayfalar.                                         |
| `worker`        | Botları çalıştırır: sohbetler, rutinler, hafıza, bağlantılar ve zamanlanmış işler.                                          |
| `db`            | Supabase Postgres 17. Supabase Vault'ta şifrelenmiş sırlar dahil tüm verileri tutar.                         |
| `auth`          | Supabase Auth (hesaplar, oturum açma, iki adımlı oturum açma, SAML SSO).                                               |
| `rest`          | PostgREST, uygulamalar okuma için kullanır.                                                                       |
| `realtime`      | Supabase Realtime, sohbet ve çalışma güncellemelerini uygulamalara aktarır.                                           |
| `kong`          | Auth, REST ve Realtime'ın önündeki Supabase ağ geçidi.                                                    |
| `migrate`       | Her başlangıçta bir kez çalışır. Auth ve Realtime'ı bekler, sonra Casama'nın veritabanı geçişlerini uygular.             |
| `supervisor`    | Botların bilgisayarlarını oluşturur, uyutur ve uyandırır. Docker soketine erişimi olan tek hizmettir.                   |
| `egress`        | Bilgisayarlardan internete giden tek yol. Özel, loopback ve bulut meta veri adreslerini engeller.        |
| `turn`          | Masaüstü bilgisayarların canlı görünümü için bir coturn aktarıcısı.                                                           |

İsteğe bağlı Compose profilleri daha fazlasını ekler:

| Profil      | Hizmetler                                   | Şununla açın                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter ve Grafana      | Yükleyicinin `--monitoring` seçeneği                |
| `search`     | SearXNG, botlar için ücretsiz web araması          | Yükleyicinin `--search` seçeneği                            |
| `backup`     | Günlük sunucu dışı yedeklemeler                     | Yükleyicinin `--backups` seçeneği                           |
| `link`       | `connector`: Casama Link'in tüneli, alan adı gerektirmeyen herkese açık bir adres | `casama selfhost remote on`, bkz. [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, sayfalardaki **PDF dışa aktar** için     | Bkz. [Sayfa PDF'leri](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, S3 uyumlu nesne depolama    | Bkz. [Nesne depolama](/self-hosting/configuration#object-storage) |

Bir isteğin akışı:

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

Botların bilgisayarları, `casama-c-<id>` adlı Docker kapsayıcılarıdır. Root olmayan bir kullanıcıyla çalışırlar; kök dosya sistemi salt okunurdur, Linux yetenekleri yoktur, CPU, bellek ve işlem sınırları vardır ve tek çıkış yolu çıkış proxy'si olan özel bir ağda dururlar. Ayrıntılar ve bilgisayarları E2B, Daytona, Kubernetes ve diğerlerinde çalıştırmak için [Bilgisayar sağlayıcıları](/self-hosting/computers) sayfasına bakın.

## İlgili sayfalar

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
- [Docker ile kendi sunucunuzda yapay zeka botu barındırma, adım adım](https://casama.ai/learn/how-to-self-host-an-ai-agent) (casama.ai'de)
