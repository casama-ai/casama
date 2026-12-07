# Yapay zeka uygulamalarını Casama'ya bağlayın (MCP)

Casama bir MCP sunucusudur; bu yüzden Claude, ChatGPT, Gemini CLI, Cursor gibi yapay zeka uygulamaları ve diğer MCP istemcileri botlarınızı listeleyebilir, onlara görev verebilir ve sonuçları okuyabilir. Başka bir yapay zeka uygulamasında çalışırken işin bir kısmını kendi bilgisayarı, hafızası ve araçları olan bir Casama botunun yapmasını istediğinizde bunu kullanın.

Bağlanmanın iki yolu var:

| | Barındırılan, URL ile | Yerel, stdio üzerinden |
| --- | --- | --- |
| Adres | `https://<your Casama API>/mcp` (Streamable HTTP) | `@casama/mcp` paketindeki `casama-mcp` komutu |
| En uygun olduğu yer | Yalnızca URL alan uygulamalar: web ve mobil yapay zeka uygulamaları, özel bağlayıcılar | Masaüstü kodlama araçları |
| Oturum açma | OAuth veya bir çalışma alanı API anahtarı | `casama login` oturumunuz veya `CASAMA_TOKEN` |
| Kapsam | Tek bir çalışma alanı | Üyesi olduğunuz tüm çalışma alanları |

İkisi de aynı araçları verir ve botlarınızın onayları, eylem kuralları ve bütçeleri her iki durumda da geçerlidir.

Casama üzerine bir şey mi geliştiriyorsunuz? [Doküman araçları](#docs-tools-for-building-on-casama), bir kodlama ajanının bu dokümanlarda ve API başvurusunda oturum açmadan arama yapmasını sağlar.

Bu sayfa, Casama'yı kullanan yapay zeka uygulamaları hakkındadır. Botlarınızın diğer MCP sunucularını araç olarak kullanması için bkz. [Bağlantılar](/guide/connections).

<ReelEmbed id="i1" />

## Adresinizi bulun

1. **Ayarlar → Çalışma alanı ayarları** bölümünü ve ardından **Gelişmiş**'i açın.
2. **Yapay zeka uygulamalarını bağla** altında adresi kopyalayın.

Adres, API'nizin adresinin sonuna `/mcp` eklenmiş hâlidir; örneğin `https://api.example.com/mcp`. Kendi sunucusunda barındıranlar duyurulan adresi `PUBLIC_API_URL` ile ayarlayabilir; aksi hâlde Casama isteğin geldiği adresi kullanır.

## Casama'yı yapay zeka uygulamanıza ekleyin

Casama Cloud'da adres `https://api.casama.ai/mcp` şeklindedir. Kendi sunucunuzda [adresinizi](#find-your-address) kullanın. Aşağıdaki her uygulama OAuth ile oturum açar: [OAuth ile barındırılan](#hosted-with-oauth-recommended) bölümündeki gibi Casama'da çalışma alanını seçip **İzin ver**'e dokunursunuz.

| Uygulama | Nereye eklenir |
| --- | --- |
| Claude (claude.ai ve masaüstü uygulaması) | **Settings → Connectors → Add custom connector**. Bir ad (Casama) ve adresi verin, ardından **Connect**. |
| ChatGPT | **Settings → Apps → Advanced settings** altında geliştirici modunu açın, ardından adres ve OAuth oturum açmayla bir uygulama oluşturun. |
| Gemini (Gemini uygulaması) | Gemini uygulamasının ayarlarında **Developer Mode**'u açın, ardından adresle uzak bir MCP sunucusu ekleyin. Bkz. [Casama'yı Gemini'de kullanın](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini` veya `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Ardından `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`, ardından oturum açmak için `/mcp`. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Adresi `~/.cursor/mcp.json` dosyasındaki `mcpServers` altına `"url"` olarak ekleyin. |

Bu uygulamalar güncellendikçe menü adları değişir; "connectors", "apps" veya "MCP servers" gibi seçeneklere bakın. OAuth ile oturum açamayan uygulamalar bir [API anahtarı](#hosted-with-an-api-key) kullanabilir.

Şuna benzer bir istekle deneyin:

- "Casama botlarımı listele."
- "Araştırma botumdan beş kişilik bir fırın için üç CRM'yi karşılaştırıp bana bir tablo vermesini iste."
- "Casama botlarımdan herhangi birinin onayımı bekleyen adımı var mı?"

## OAuth ile barındırılan (önerilen)

1. Yapay zeka uygulamanızda özel bir bağlayıcı veya uzak MCP sunucusu ekleyin ve adresi verin:

   ```text
   https://api.example.com/mcp
   ```

2. Uygulama Casama'nın oturum açma sayfasını kendisi bulur, kendini kaydeder ve Casama'yı tarayıcınızda açar.
3. Uygulamanın Casama'yı kullanmak istediğini söyleyen ekranda **Çalışma alanı**'nı seçin ve **İzin ver**'e (veya **Reddet**'e) dokunun.
4. **Bitti. Yapay zeka uygulamasına dönebilirsiniz.** mesajını gördüğünüzde uygulamaya dönün.

Uygulama yalnızca o çalışma alanında, sizin adınıza hareket eder. Erişim token'ı bir saat geçerlidir. Uygulama bunu, 60 gün geçerli olan ve her kullanıldığında yenisiyle değiştirilen bir yenileme token'ıyla yeniler. Bağlantılar çalışma alanının denetim kaydına yazılır.

## API anahtarıyla barındırılan

OAuth desteklemeyen uygulamalar veya betikler için bir anahtar kullanın. Anahtarları sahipler ve yöneticiler oluşturur.

1. **Ayarlar → Çalışma alanı ayarları → Gelişmiş → Yapay zeka uygulamalarını bağla** bölümünü açın.
2. **Yeni API anahtarı**'na dokunun, bir **Ad** girin ve **Oluştur**'a dokunun.
3. Anahtarı kopyalayın (`ksk_` ile başlar). Bir daha gösterilmez.

Anahtar, yalnızca o çalışma alanında, onu oluşturan kişi adına hareket eder. İstediğiniz zaman orada iptal edin. O kişi çalışma alanından ayrılırsa anahtar veya OAuth bağlantısı da çalışmayı bırakır.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Özel başlıklarla Streamable HTTP destekleyen her istemci aynı şekilde çalışır.

## Yerel, stdio üzerinden

Yerel sunucu bilgisayarınızda çalışır ve Casama CLI ile aynı oturumu kullanır. `@casama/mcp`, resmî MCP Registry'de de `ai.casama/casama` olarak listelenir; böylece kayıt defterine göz atan araçlar onu oradan ekleyebilir.

1. CLI ile oturum açın:

   ```sh
   casama login
   ```

2. Sunucuyu aracınıza ekleyin. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   JSON yapılandırması alan her araç:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Ortam değişkeni | Ne yapar |
| --- | --- |
| `CASAMA_API_URL` | Casama API'niz. Varsayılan: `casama config` içindeki adres, yoksa `https://api.casama.ai`. |
| `CASAMA_TOKEN` | CLI'nin kayıtlı oturumu yerine kullanılacak bir erişim token'ı |
| `CASAMA_CONFIG_DIR` | CLI'nin kayıtlı oturumunun ve yapılandırmasının bulunacağı yer |
| `CASAMA_DOCS_URL` | Doküman araçlarının dokümanları okuduğu yer. Varsayılan: `https://docs.casama.ai` |

CLI oturumuyla sunucu, oturumunuzu gerektiğinde yeniler. Bkz. [CLI](/develop/cli).

## Araçlar

**Okur**, aracın yalnızca okuduğu anlamına gelir. **Değiştirir**, Casama'da bir şeyi değiştirebileceği; **Eylem yapar** ise Casama dışında eylemlere yol açabileceği anlamına gelir. Her araç hangisi olduğunu yapay zeka uygulamasına söyler; böylece uygulamalar değiştiren veya eylem yapan bir aracı çağırmadan önce size sorabilir.

| Araç | Tür | Ne yapar |
| --- | --- | --- |
| `list_workspaces` | Okur | Üyesi olduğunuz çalışma alanları ve rolünüz |
| `list_bots` | Okur | Bir çalışma alanındaki botlar ve durumları. İsteğe bağlı olarak bir çalışma alanı kısa adı, adı veya kimliği alır. |
| `ask_bot` | Eylem yapar | Bir bota (ad veya kimlikle) mesaj gönderir ve çalıştırmanın bitmesini, başarısız olmasını veya onay gerektirmesini bekler. Yanıtı, kullanılan araçları, maliyeti ve sohbet ile çalıştırma kimliklerini döndürür. Bir yazışmayı sürdürmek için `conversation_id`, daha kısa beklemek için `wait_seconds` (5–120) verin: hâlâ çalışan bir bot bu durumda çalıştırma kimliğiyle "hâlâ çalışıyor" yanıtını verir ve bittiğinde bir bildirim alırsınız. Bot bilgisayarını ve bağlı uygulamaları kullanabilir; riskli adımlar onay bekler. |
| `get_run` | Okur | Bir çalıştırmanın durumu, maliyeti ve son olayları: araç çağrıları, çıktılar ve hatalar |
| `react_to_message` | Değiştirir | Bir mesaja tek bir emojiyle tepki verir veya tepkinizi geri alır (`remove`). `message_id` olmadan sohbetteki botun son yanıtına tepki verir. 👍 veya 👎, bota yanıtın işe yarayıp yaramadığını söyler. |
| `what_needs_me` | Okur | Sizi bekleyenler: onaylar, devralmalar ve öneriler; her biri Casama'da açan bir bağlantıyla |
| `list_approvals` | Okur | Bir çalışma alanında onay bekleyen eylemler |
| `decide_approval` | Eylem yapar | Bekleyen bir eylemi onaylar veya reddeder. Bot hemen devam eder ya da adımı atlar. Gemini asla karar vermez: bunun yerine onayın bağlantısını alır ([neden](#use-casama-in-gemini)). |
| `list_routines` | Okur | Botlarınızın rutinleri, zamanlamaları ve bir sonraki çalıştırmalarıyla. İsteğe bağlı olarak bir bot alır. |
| `run_routine` | Eylem yapar | Bir rutini ad veya kimlikle hemen başlatır. Bir dakika içindeki yeniden denemenin onu iki kez başlatmaması için `request_id` verin. Sonuç, planlanmış bir çalıştırmanınki gibi Casama'ya gelir. |
| `list_sites` | Okur | Kendi adreslerinde web'de yayımlanan sayfalar, alan adları ve durumlarıyla |
| `list_domains`, `get_domain` | Okur | Bağlanan ve satın alınan alan adları: her birinin gösterdiği site, durumu, eklenecek DNS kayıtları ve DNS'in şu an gösterdikleri |
| `check_domain` | Değiştirir | Bir alan adının DNS'ini ve sertifikasını hemen kontrol eder (yöneticiler) |
| `connect_domain` | Değiştirir | Çalışma alanının sahip olduğu bir alan adını, isteğe bağlı olarak yayımlanmış bir siteye bağlar; eklenecek kayıtları yanıt olarak verir (yöneticiler) |
| `search_domains` | Okur | Uygunluk ve fiyatlarıyla alan adları. Yalnızca bir kişi, uygulamada satın alabilir. |
| `list_packs` | Okur | Çalışma alanında kurulu paketler |
| `preview_pack` | Okur | GitHub'dan veya eklenti dizininden bir paketin neler ekleyeceği ve kurulacak commit |
| `install_pack` | Değiştirir | Önizlenen commit'teki bir paketi kurar. Gizli bilgiler MCP üzerinden değil, her zaman uygulamada eklenir. |

İki sunucuda da [doküman araçları](#docs-tools-for-building-on-casama) bulunur; yerel sunucuda ayrıca `check_plugin` ve `gallery_search` vardır.

`ask_bot`, `wait_seconds` vermediğiniz sürece en fazla 10 dakika bekler. Bot onay gerektirirse sonuç `waiting_approval` der; onu Casama uygulamasında ya da çalışma alanınız izin veriyorsa `decide_approval` ile onaylayın.

## Casama üzerine geliştirme için doküman araçları

Casama üzerine geliştirme yapanlar ve onların kodlama ajanları için `https://api.casama.ai/mcp/docs` adresinde yalnızca dokümanlara ayrılmış bir sunucu vardır. Oturum açma gerektirmez ve hiçbir hesabı göremez. Kendi sunucunuzda barındırılan bir sunucuda da `/mcp/docs` adresinde, o sunucuyla gelen dokümanları okuyan bir tane bulunur.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Araç | Ne yapar |
| --- | --- |
| `search_docs` | Bu dokümanlarda anahtar kelimeyle arar ve en iyi eşleşen bölümleri adresleriyle döndürür |
| `read_doc` | Yol (`/develop/plugins`) veya adresle tek bir sayfayı markdown olarak verir. Tek bir bölüm için `section` verin. |
| `list_doc_pages` | Tüm sayfalar, başlıkları ve adresleriyle |
| `get_api_operation` | [HTTP API](/develop/api) içinde operationId (`sendMessage`), `METHOD /path` veya anahtar kelimelerle arama yapar; parametreleri, istek gövdesini ve yanıtları tür olarak gösterir |
| `check_plugin` | Yalnızca yerel sunucu: bir [eklenti](/develop/plugins) klasörünü, Casama'nın kurulumda yaptığı gibi kontrol eder |
| `gallery_search` | Yalnızca yerel sunucu: hazır beceriler, uygulamalar, rutinler, botlar, eklentiler, başlangıç setleri ve görünümler için [galeride](https://gallery.casama.ai) arama yapar; böylece bir ajan sıfırdan yapmadan önce hazır olanı kullanır |

Yerel sunucuda da bu araçlar vardır. Yalnızca bunları, oturum açmadan çalıştırmak için:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Ajanların Casama'yı öğrenebileceği diğer yollar için bkz. [Yapay zeka ajanlarıyla geliştirme](/develop/agents).

## Yapay zeka uygulamalarından onaylara izin verme

Varsayılan olarak bağlı uygulamalar botlarınızın eylemlerini onaylayamaz veya reddedemez; böylece bir bot, kendi riskli adımını onu isteyen uygulamaya onaylatamaz.

Bunu değiştirmek için bir sahip veya yönetici **Ayarlar → Çalışma alanı ayarları → Gelişmiş → Yapay zeka uygulamalarını bağla** bölümünü açar ve **Yapay zeka uygulamalarından onaylara izin ver**'i açar.

| Bağlantı | `decide_approval` kullanabilir mi |
| --- | --- |
| OAuth veya API anahtarı | Yalnızca **Yapay zeka uygulamalarından onaylara izin ver** açıkken |
| Kendi oturumunuzla yerel stdio | Evet, uygulamadaki gibi |
| Gemini (Google'ın Bağlı Uygulamalar oturum açması) | Asla. Casama'daki onaya giden bir bağlantı alır |

Her iki durumda da yüksek riskli bir adım yine durur ve bir karar bekler. Bkz. [Otonomi, onaylar ve eylem kuralları](/guide/autonomy).

## Casama'yı Gemini'de kullanın

Gemini, yukarıdaki uygulamalar gibi Casama'da OAuth ile oturum açar. Google'ın oturum açması kendi Bağlı Uygulamalar adresleri (`oauth-redirect.googleusercontent.com`) üzerinden döner ve Casama, **İzin ver** ekranında Gemini'yi bilinen bir uygulama olarak gösterir. Bugün Casama'yı Gemini uygulamasının **Developer Mode** özelliğiyle kendiniz ekleyebilirsiniz:

1. Gemini uygulamasının ayarlarında Developer Mode'u açın.
2. `https://api.casama.ai/mcp` (veya [kendi adresiniz](#find-your-address)) adresiyle uzak bir MCP sunucusu ekleyin.
3. Gemini sorduğunda Casama'da oturum açın, çalışma alanını seçin ve **İzin ver**'e dokunun.

Sonra örneğin şunu sorun:

- "@Casama Research'e lansman listesinde ne kaldığını sor"
- "@Casama beni bekleyen ne var?"
- "Casama'da sabah özetimi çalıştır"

Onaylar Casama'da kalır. Gemini sizi bekleyenleri listeleyebilir, ancak [Yapay zeka uygulamalarından onaylara izin ver](#allow-approvals-from-ai-apps) açık olsa bile `decide_approval` Gemini için asla karar vermez: onayı inceleyeceğiniz Casama'da açan bir bağlantıyla yanıt verir. Gemini'nin bağlantısı, diğer uygulamalar gibi [bağlı uygulamalar](#see-and-disconnect-connected-apps) altında kesilir.

## Bağlı bir uygulama neleri görebilir

Bağlı bir uygulama, tek bir çalışma alanında, sizin adınıza ve yalnızca yukarıdaki [araçlar](#tools) aracılığıyla hareket eder. Casama uygulamasıyla aynı kurallardan geçer; bu yüzden yalnızca sizin orada erişebildiklerinize erişir. Hiçbir araç bağlantılarınızın gizli bilgilerini okumaz, bir şey satın almaz veya faturalandırmayı değiştirmez; `decide_approval` ise bir sahip veya yönetici [izin vermedikçe](#allow-approvals-from-ai-apps) reddedilir. Uygulamanın okuduklarıyla ne yaptığı, o uygulamanın kendi gizlilik politikasına tabidir. Bkz. [Gizlilik ve güvenlik](/guide/privacy) ve [casama.ai/privacy](https://casama.ai/privacy).

## Bağlı uygulamaları görme ve bağlantılarını kesme

**Ayarlar → Çalışma alanı ayarları** bölümünü açın, **Gelişmiş**'i açın ve **Bağlı yapay zeka uygulamaları**'nı bulun. Oturum açarak bağladığınız her uygulamayı, en son ne zaman kullanıldığıyla listeler. Sahipler ve yöneticiler çalışma alanındaki herkesin bağlı uygulamalarını, her birini kimin bağladığıyla birlikte görür.

Bir uygulamanın yanındaki **Bağlantıyı kes**'e dokunun. Çalışma alanına erişimini hemen kaybeder: sonraki isteği reddedilir ve oturumunu yenileyemez. Yeniden kullanmak için uygulamadan tekrar bağlayın. Casama'yı uygulamanın içinden kaldırmak da erişimini sonlandırır.

Bir API anahtarı, **Yapay zeka uygulamalarını bağla** bölümünde iptal edildiği anda çalışmayı bırakır; çalışma alanından ayrılmak da ona kurduğunuz her bağlantıyı keser. Sorularınız için: [support@casama.ai](mailto:support@casama.ai).

## Sınırlar

- Yerel sunucu Node.js 20 veya sonrasını gerektirir.
- OAuth bağlantıları ve API anahtarları iki adımlı oturum açma sayılmaz. Yöneticiler için iki adımlı oturum açma zorunlu olan bir çalışma alanında yalnızca üye erişimi alırlar.
- **Yapay zeka uygulamalarını bağla** bölümü yalnızca sahiplere ve yöneticilere gösterilir.
- OAuth oturum açma yalnızca yönlendirme adresi `https` veya `localhost` olan uygulamaları kabul eder.

## Dizinler

Casama, [resmî MCP kayıt defterinde](https://registry.modelcontextprotocol.io/) `ai.casama/casama` olarak ve oradan okuyan dizinlerde yer alır:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## İlgili

- [Bağlantılar](/guide/connections)
- [Otonomi, onaylar ve eylem kuralları](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Yapay zeka ajanlarıyla geliştirme](/develop/agents)
- [Dış ajanlarla konuşma (A2A)](/develop/a2a)
