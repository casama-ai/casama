# Yapay zeka ajanlarıyla geliştirin

Casama üzerinde Claude Code, Codex veya Cursor gibi bir kodlama ajanıyla geliştiriyorsanız, ona bunları verin; tahmin yürütmek yerine gerçek belgelerden ve API'den yanıt versin. Tüm seçenekler ücretsizdir ve Casama hesabı gerektirmez.

| Ne | Ajanınıza sağladığı | Kurulum |
| --- | --- | --- |
| [Ajan kiti](#the-agent-kit) | Eklentiler, API, A2A, bot şablonları, galeri ve Casama deposu için beceriler, ayrıca belge sunucusu | Claude Code'da tek bir komut |
| [Belge sunucusu (MCP)](#the-docs-server) | Belgelerde arama, herhangi bir sayfayı okuma, herhangi bir API işlemine bakma | Tek bir URL |
| [Markdown olarak belgeler](#docs-as-markdown) | `llms.txt`, her sayfanın markdown kopyası, OpenAPI belgesi | Hiçbir şey |
| [Galeri](#check-the-gallery-first) | Geliştirmeye başlamadan önce yeniden kullanabileceğiniz hazır beceriler, uygulamalar, rutinler, botlar, eklentiler ve görünümler | `gallery_search` veya düz JSON |
| [Başlangıç projeleri](#starter-projects) | Başlangıç noktası olarak bir eklenti, beceri, bot veya rutin; bir `AGENTS.md` ile birlikte | `casama init` |
| [Eklenti denetleyicisi](#check-a-plugin) | Casama'nın kurulumda çalıştırdığı denetimlerin aynısı | `npx @casama/plugin-check` |
| [TypeScript istemcisi](/develop/typescript) | Her API rotası için tipli çağrılar | `npm i @casama/client` |

## Ajan kiti

Ajan kiti, her iş için bir tane olmak üzere bir dizi beceri ve belge sunucusundan oluşur. Bir beceri, işinin tam biçimlerini, sınırlarını ve adımlarını içerir; ajan onu yalnızca görev gerektirdiğinde yükler.

| Beceri | Ne için |
| --- | --- |
| `casama-overview` | Casama nedir, kavramları, belgelerin nerede olduğu ve sırada hangi becerinin yükleneceği |
| `casama-plugin` | Bir [eklenti](/develop/plugins) yazma, denetleme ve yayınlama |
| `casama-api` | [HTTP API'yi](/develop/api) çağırma: oturum açma, bir botla sohbet etme, çalıştırmaları izleme, onaylar, [webhook'lar](/develop/webhooks), SDK'lar ve CLI |
| `casama-a2a` | Bir botu [A2A](/develop/a2a) üzerinden yayınlama veya bir dış ajanı çağırma |
| `casama-bot-template` | [Bot şablonları](/develop/bot-templates) ile [dosya olarak rutinler ve beceriler](/develop/workspace-files) |
| `casama-gallery` | [Galeriye](https://gallery.casama.ai) uygulama, beceri, başlangıç botu, rutin fikri, eklenti ve tema ekleme |
| `casama-sites` | Sayfaları kendi adreslerinde [site](/guide/sites-and-domains) olarak yayınlama, alan adı bağlama, DNS kayıtlarını ve durumları okuma |
| `casama-contribute` | Casama'nın kendisini değiştirme. Ayrıca bkz. [Casama'ya katkıda bulunun](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor ve diğer araçlar:** [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) içindeki klasörleri aracınızın becerileri okuduğu yere kopyalayın (Codex için `~/.codex/skills`) ve aşağıdaki belge sunucusunu ekleyin.

**Bir Casama botu:** kit aynı zamanda bir Casama eklentisidir. Bir botun ayarlarında, **Eklentiler** altında `https://github.com/casama-ai/casama/tree/main/agent-kit` adresini yapıştırın.

## Belge sunucusu

`https://api.casama.ai/mcp/docs`, belge araçlarını sunan bir MCP sunucusudur (Streamable HTTP). Oturum açmayı gerektirmez ve hiçbir hesabı göremez.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) ve JSON alan diğer araçlar:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Araç | Ne yapar |
| --- | --- |
| `search_docs` | Belgelerde anahtar kelimeyle arar ve en iyi eşleşen bölümleri döndürür |
| `read_doc` | Bir sayfayı ya da bir bölümünü markdown olarak verir |
| `list_doc_pages` | Her sayfa, başlığı ve adresiyle |
| `get_api_operation` | API işlemlerini operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) veya anahtar kelimelerle bulur; parametrelerini, istek gövdesini ve yanıtlarını tipler olarak gösterir |

Yerel sunucu `npx -y @casama/mcp`, aynı araçlara ek olarak `check_plugin` ve `gallery_search` araçlarını ve oturum açtığınızda botlarınızla çalışan araçları da sunar. `--docs-only` ile oturum açmadan çalışır. Bkz. [Yapay zeka uygulamalarını bağlayın](/guide/mcp#docs-tools-for-building-on-casama).

Kendi sunucunuzda barındırılan bir sunucu da, kendisiyle birlikte gelen belgelerden `/mcp/docs` adresinde yanıt verir.

## Markdown olarak belgeler

| Adres | İçinde ne var |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Her sayfanın tek satırlık özeti ve markdown bağlantısıyla bir dizini ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Markdown olarak herhangi bir sayfa: adresine `.md` ekleyin, örneğin [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Tek dosyada tüm sayfalar, yaklaşık 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | OpenAPI 3.1 olarak HTTP API. Kendi sunucunuz kendi sürümünü `/openapi.json` adresinde sunar. |

Her sayfanın üstündeki düğmeler aynısını elle yapar: **Sayfayı kopyala** sayfanın markdown'ını kopyalar; **Claude'da aç** ve **ChatGPT'de aç** onu okuyan bir sohbet başlatır.

## Önce galeriye bakın

Ajanınız yeni bir beceri, bot, rutin, eklenti veya görünüm yazmadan önce [galeriye](https://gallery.casama.ai) baksın: belki biri onu zaten yapmıştır ve galerideki bir öğe denetlenmiş ve eklenmeye hazır gelir.

- **MCP:** `npx -y @casama/mcp` içindeki `gallery_search` aracı düz sözcükler ve isteğe bağlı olarak aranacak türleri (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`) alır. En iyi eşleşmeleri; her birinin neye erişebildiği, neye ihtiyaç duyduğu ve sayfasıyla birlikte döndürür.
- **Terminal:** `casama gallery search "summarize unread email"` ya da `casama init --from-gallery bot/<id>` (veya `plugin/<id>`) ile bir bottan veya eklentiden başlayın. Bkz. [CLI](/develop/cli#the-gallery-gallery).
- **Düz JSON**, oturum açmadan:

| Dosya | İçinde ne var |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Temalar, renk şemaları, duvar kâğıtları ve beceriler |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Botların bağlanabildiği uygulamalar |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Başlangıç botları |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Rutin fikirleri |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | İncelenmiş eklentiler, her biri bir commit'e sabitlenmiş |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Birlikte işe yarayan öğelerden oluşan başlangıç setleri |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Yazarlar ve öğeleri |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | Yukarıdaki her dosyanın SHA-256 değeri, `manifest.sig` içinde Ed25519 ile imzalanmış |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Her öğeyi kaç kişinin kullandığı, neyin popüler olduğu ve çalıştırmalarının ne sıklıkla tamamlandığı; `<type>/<id>` anahtarıyla. Küçük sayılar dışarıda bırakılır. |

Her öğenin `https://gallery.casama.ai/i/<type>/<id>/` adresinde, **Casama'da aç** düğmesi olan bir sayfası vardır. Öğe biçimleri [Galeri katalog biçimi](/develop/gallery-format) sayfasındadır.

Casama içindeki botlar da aynısını yapar: biri bir botun becerisi veya uygulaması olmayan bir şey istediğinde bot galeride arar ve bir eşleşmeyi **Ekle** düğmeli bir kart olarak önerir.

## Başlangıç projeleri

[CLI](/develop/cli), Casama'nın denetimlerinden zaten geçen bir başlangıç noktası yazar:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Her biri, kodlama ajanınıza biçimin kurallarını, işin nasıl denetleneceğini ve belgelerin nerede olduğunu anlatan bir `AGENTS.md` içerir. `init` oturum açmayı gerektirmez ve `--force` vermediğiniz sürece hiçbir dosyanın üzerine yazmaz.

Depodaki örneklerde de birer tane vardır: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) ve [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Bir eklentiyi denetleyin

```sh
npx @casama/plugin-check . --strict
```

Biri bir eklenti kurduğunda Casama'nın çalıştırdığı kodu çalıştırır ve Casama eklentiyi reddedecekse 1 koduyla çıkar (`--strict` ile, herhangi bir şeyi atlayacaksa da). Ajanlar onu her değişiklikten sonra çalıştırıp bildirdiklerini düzeltebilir. CI'da, [Eklentiler](/develop/plugins#check-your-plugin) sayfasında anlatıldığı gibi GitHub Action'ı kullanın.

## Bir ajanla çalışmak için ipuçları

- Herhangi bir şeyi planlamadan önce ondan önce `casama-overview` becerisini yüklemesini ya da `llms.txt` dosyasını okumasını isteyin.
- Bir beceri, bot, rutin veya eklenti geliştirmeden önce galeride aramasını sağlayın.
- API işlerinde, istek gövdelerini ezberden yazmak yerine her işleme `get_api_operation` ile bakmasını sağlayın. API sürümler arasında değişir; OpenAPI belgesi yalan söylemez.
- Onu kendi sunucunuza yönlendirin: yerel MCP sunucusu `CASAMA_API_URL` değerini okur ve sunucunuzdaki `/openapi.json`, tam olarak neyi çalıştırdığını açıklar.
- Eklentilerde, eklenti denetimini döngüye koyun: yaz, denetle, düzelt, sonra commit et.

## İlgili

- [HTTP API](/develop/api)
- [Eklentiler](/develop/plugins)
- [Yapay zeka uygulamalarını bağlayın (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [TypeScript istemcisi](/develop/typescript)
