# Ajandan ajana (A2A)

[A2A](https://a2a-protocol.org), yapay zeka ajanlarının birbirine görev devretmesi için açık bir protokoldür. Casama bu protokolü iki yönde de konuşur:

- **Bir botu yayınlayın**; böylece dış ajanlar (başka bir şirketin asistanı, kendi ajan çatınız ya da bir betik) ona görev verebilir.
- **Dış ajanları bir bottan çağırın**; bot onları diğer araçları gibi kullanır.

Casama, A2A sürüm 1.0'ı JSON-RPC bağlaması üzerinden uygular: `/.well-known/agent-card.json` adresinde ajan kartları, `SendMessage`, `GetTask`, `CancelTask` ve `ListTasks` yöntemleri ve metin mesajları. Akış (streaming) ve anlık bildirimler henüz sunulmuyor; ajan kartı da bunu belirtir.

## Bir botu yayınlayın

Yayınlama, siz açana kadar kapalıdır ve iki adımda açılır:

1. **Çalışma alanı için A2A'yı açın.** Bir sahip veya yönetici, çalışma alanı ayarlarında **Ajandan Ajana (A2A)** seçeneğini açar ya da `PATCH /v1/orgs/{id}/settings` ile `a2a_enabled` değerini ayarlar. Bunu daha sonra kapatmak, tüm botların yayınını kaldırır.
2. **Botu yayınlayın.** Botu yöneten biri, botun ayarlarında **A2A ajanı olarak yayınla** seçeneğini açar ya da API'yi çağırır:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   Çalışma alanı anahtarı kapalıyken yayınlamaya çalışmak 409 `a2a_off` yanıtını döndürür. `GET /v1/bots/{id}/a2a` aynı durumu okur. Yayınlama ve yayından kaldırma işlemleri denetim günlüğüne kaydedilir.

### Çalışma alanı API anahtarı oluşturun

Çağıranlar bir **çalışma alanı API anahtarıyla** kimlik doğrular; bunlar [barındırılan MCP uç noktasının](/guide/mcp) kullandığı `ksk_...` anahtarlarının aynısıdır. Bir sahip veya yönetici, çalışma alanı ayarlarında **Yapay zeka uygulamalarını bağla** altında ya da API ile bir anahtar oluşturur:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

Yanıttaki `key` yalnızca bir kez gösterilir. Bir anahtarı `DELETE /v1/orgs/{id}/mcp-keys/{key_id}` ile iptal edin.

Bir anahtar, yalnızca o çalışma alanında, **onu oluşturan kişi olarak davranır**. Yani onunla gönderilen bir görev, o kişiden gelen bir mesaj gibi çalışır: botun olağan onayları, bütçeleri ve eylem kurallarıyla, denetim günlüğüne kaydedilerek ve yalnızca o kişinin kullanabildiği botlarda. Kişi çalışma alanından ayrıldığında anahtarı da çalışmaz.

::: tip
Anahtarları, erişimi çağıranın ulaşması gereken şeylere uyan bir hesaptan oluşturun ve her çağırana kendi anahtarını verin; böylece diğerlerini bozmadan birini iptal edebilirsiniz.
:::

### Ajan kartı

Yayınlanmış bir botun kartı herkese açıktır (gizli hiçbir şey içermez), bu yüzden her A2A istemcisi onu bulabilir:

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

Açıklama, botun talimatlarının başlangıcıdır (en fazla 500 karakter); bu yüzden talimatların ilk satırlarını dışarıdan okuyacakları düşünerek yazın. Yayınlanmamış bir bot 404 yanıtı verir.

## Bir bota görev gönderin

Her çağrı, anahtarın bearer token olarak kullanıldığı, `/a2a/{bot id}` adresine yapılan bir JSON-RPC 2.0 `POST` isteğidir. `A2A-Version` başlığı isteğe bağlıdır; gönderirseniz `1` veya `1.x` olmalıdır.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- Mesajda `role: "ROLE_USER"` ve `text` içeren en az bir parça olmalıdır. Metin parçaları birleştirilir; diğer parça türleri yok sayılır.
- Görev, botla yapılan bir sohbette anahtarın sahibi olan kişi tarafından oluşturulan bir çalıştırmaya dönüşür; bu yüzden uygulamada diğer sohbetler gibi görünür.
- **Varsayılan olarak bekletir.** Çağrı, botun işi bitirmesi veya bir onaya ihtiyaç duyması için 55 saniyeye kadar bekler. Bot hâlâ çalışıyorsa görevi o anki durumuyla alırsınız; `GetTask` ile yoklayın. Görevi hemen geri almak için `params` içinde `"configuration": {"returnImmediately": true}` gönderin.
- **Devam mesajları.** Aynı sohbeti sürdürmek için bir görevin `contextId` değerini (UUID olmalıdır) sonraki mesajınızda gönderin; böylece bot konuştuklarınızı hatırlar. Ya da o görevin sohbetini sürdürmek için bir `taskId` gönderin.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Sonuç, görevin kendisidir. Durum `TASK_STATE_COMPLETED` olduğunda yanıt, `answer` adlı bir yapıt (artifact) olarak ve son durum mesajı olarak gelir.

| Casama çalıştırma durumu | Görev durumu |
| --- | --- |
| Sırada | `TASK_STATE_SUBMITTED` |
| Çalışıyor, onay bekliyor, bir kişinin devralmasını bekliyor | `TASK_STATE_WORKING` |
| Tamamlandı | `TASK_STATE_COMPLETED` |
| Başarısız oldu | `TASK_STATE_FAILED` |
| İptal edildi | `TASK_STATE_CANCELED` |

Bot, sahibinin bir adımı onaylamasını beklerken durum "Waiting for the bot's owner to approve a step." durum mesajıyla `TASK_STATE_WORKING` olarak kalır. Onaylar A2A üzerinden değil, Casama'da verilir.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Çalıştırmayı iptal eder ve görevi `TASK_STATE_CANCELED` olarak döndürür. Zaten bitmiş bir görev `-32002` hatasını döndürür.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

`{"tasks": [...], "nextPageToken": ""}` döndürür: anahtarınızın sahibi olan kişinin bu bota gönderdiği görevler, en yeniden eskiye; isteğe bağlı olarak yalnızca tek bir `contextId` içindekiler. `pageSize` 1 ile 100 arasındadır (varsayılan 50). Başka sayfa yoktur.

### Hatalar

Hatalar JSON-RPC hataları olarak döner:

| Kod | HTTP durumu | Anlamı |
| --- | --- | --- |
| `-32600` | 404 | Bu kimliğe sahip yayınlanmış bir bot yok |
| `-32600` | 401 | Anahtar eksik, iptal edilmiş, yanlış ya da başka bir çalışma alanına ait |
| `-32600` | 403 | Anahtarın sahibi olan kişi bu botu kullanamıyor |
| `-32600` | 200 | Geçerli bir JSON-RPC isteği değil |
| `-32700` | 200 | Gövde JSON değil |
| `-32601` | 200 | Bilinmeyen yöntem |
| `-32602` | 200 | `ROLE_USER` veya metin içermeyen bir mesaj gibi hatalı parametreler |
| `-32001` | 200 | Görev bulunamadı (ya da sizin değil) |
| `-32002` | 200 | Görev zaten bitti ve iptal edilemez |
| `-32009` | 200 | Desteklenmeyen `A2A-Version` |
| `-32603` | 200 | Sunucuda bir şey başarısız oldu |

## Bir bottan dış ajanları çağırın

JSON-RPC arayüzüne sahip bir A2A 1.0 ajan kartı yayınlayan her ajan, başka bir Casama sunucusundaki botlar da dahil olmak üzere botlarınız için bir araca dönüşebilir.

**Uygulamada:** **Yapay zeka ajanı (A2A)** türünde bir bağlantı ekleyin, ajanın adresini veya ajan kartının URL'sini ve gerekiyorsa erişim token'ını girin. Ardından bağlantıyı onu kullanması gereken botlara ekleyin.

**API ile:** `kind: "a2a"` ile bir entegrasyon oluşturun, ardından onu bir bota ekleyin:

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| Alan | Anlamı |
| --- | --- |
| `name` | Küçük harfler, rakamlar ve `_`; bir harfle başlar, en fazla 40 karakter |
| `config.url` | Ajanın adresi (Casama sonuna `/.well-known/agent-card.json` ekler) veya ajan kartının tam URL'si (`.json` ile biter) |
| `secret` | İsteğe bağlı. `Authorization: Bearer <secret>` olarak gönderilir. Kasada saklanır, asla geri döndürülmez. |

Entegrasyonları yalnızca sahipler ve yöneticiler ekler. Casama, bağlantıyı denetlemek için ajan kartını hemen okur.

### Botun elde ettikleri

Ajan kartının açıklamasından ve becerilerinden tanımlanan tek bir araç, `a2a.<name>.send`; girdileri şunlardır:

| Girdi | Anlamı |
| --- | --- |
| `task` | Ne yapılacağı, ajanın ihtiyaç duyduğu her şeyle birlikte (zorunlu) |
| `context_id` | Bu ajanla daha önceki bir sohbeti sürdürür |
| `task_id` | Daha fazla girdi isteyen bir görevi yanıtlar |

Araç görevi gönderir, ardından görev bitene, girdi isteyene ya da 10 dakika geçene kadar her 1,5 saniyede bir kontrol eder. Ajanın yanıtını (yapıtlarını ya da son durum mesajını) ve devam mesajları için `context_id` değerini döndürür; ajan daha fazla girdi istediğinde, başarısız olduğunda veya reddettiğinde bunu belirtir.

Araç **orta risklidir**; bu yüzden varsayılan otonomide bot, örneğin güvenilmeyen içerik okuduktan sonra, onu kullanmadan önce sorabilir. Riskini, diğer bağlantı araçlarında olduğu gibi değiştirebilirsiniz. Bkz. [Otonomi ve onaylar](/guide/autonomy).

### İki Casama sunucusunu bağlayın

Bir sunucudaki botun başka bir sunucudaki botu kullanmasını sağlamak için:

1. Diğer sunucuda botu yayınlayın ve bir çalışma alanı API anahtarı oluşturun.
2. Kendi sunucunuzda, yayınlanan botun adresiyle (`https://other.example.com/a2a/<bot id>`) ve erişim token'ı olarak bu anahtarla bir A2A bağlantısı ekleyin.

Birbirine güvenen iki kişi için [bağlı botlar](/guide/bots-together#linked-bots) daha basittir: her taraf uygulamada davet eder ya da kabul eder; yayınlama veya anahtar gerekmez. Bağlantı da arka planda A2A konuşur, ancak çalışma alanı API anahtarı yerine bağlantıya özel kendi token'ını kullanır; bu yüzden bağlı bir bot, yayınlanmış olsun ya da olmasın aynı `/a2a/{bot id}` adresinden yanıt verir.

## Sınırlar

| Ne | Sınır |
| --- | --- |
| `SendMessage` bekleme süresi | 55 saniye, sonra `GetTask` ile yoklayın |
| `ListTasks` sayfa boyutu | 100 (varsayılan 50) |
| Kart açıklaması | 500 karakter |
| Dış ajan aracının bekleme süresi | 10 dakika |
| Karttan gelen araç açıklaması | 1.024 karakter |
| Mesaj parçaları | Giriş ve çıkışta yalnızca metin |

## İlgili

- [Barındırılan MCP](/guide/mcp): botları dışarıdan kullanmanın diğer yolu, aynı anahtarlarla
- [Bağlantılar](/guide/connections): bağlantı ekleme ve botlara bağlama
- [Otonomi ve onaylar](/guide/autonomy)
- [Birlikte çalışan botlar](/guide/bots-together)
- [HTTP API](/develop/api)
