# Webhook'lar

Webhook'lar, diğer hizmetlerin Casama'da iş başlatmasını sağlar. Ana türü **rutin webhook'udur**: tetikleyicisi bir zamanlama yerine bir HTTP isteği olan bir rutin. GitHub onu bir push'ta veya yeni bir issue'da çağırabilir ya da kendi sisteminiz bir şey olduğunda çağırabilir; bot da isteğin gövdesini bağlam olarak alır.

Bu sayfa Casama'ya **gelen** webhook'larla ilgilidir. Her biri bir HMAC imzasıyla denetlenir; böylece yalnızca gizli anahtarı bilen gönderenler bir şeyi tetikleyebilir.

## Rutin webhook'ları

İki türü vardır:

| Tetikleyici | URL | İmza başlığı |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (GitHub gönderir) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (siz hesaplarsınız) |

İkisi de aynı imzayı kullanır: `sha256=` ve ardından ham istek gövdesinin, rutinin gizli anahtarıyla hesaplanmış onaltılık HMAC-SHA256 değeri.

### Bir tane oluşturun

Uygulamada bir rutin oluşturun ve bir webhook ya da GitHub tetikleyicisi seçin (bkz. [Rutinler](/guide/routines)). Ya da API'yi kullanın:

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

Yanıt, rutin ve **yalnızca bu seferlik** gösterilen iki alandır:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Gizli anahtarı güvenli bir yerde saklayın. Casama onu kasasında tutar ve bir daha asla göstermez. Kaybederseniz yeni bir rutin oluşturun.

Bir GitHub rutini için `"trigger": "github"` ve isteğe bağlı olarak `"events"` ayarlayın: kabul edilecek GitHub olay adları, örneğin `["push", "issues"]` (en fazla 20). `events` olmadan her olay bir çalıştırma başlatır.

Bir webhook rutini kendi kendine de sona erebilir. O saatte kalıcı olarak kapanması için `ends_at` (saat farkıyla birlikte bir zaman) ya da o kadar çalıştırmadan sonra kapanması için `max_runs` (1 ile 10.000 arası) ekleyin. İkisini de daha sonra `PATCH /v1/routines/{id}` ile değiştirin veya kaldırın; `null` kaldırır. **Şimdi çalıştır** ile elle başlattığınız çalıştırmalar `max_runs` sayısına dahil edilmez.

::: tip Bir proxy arkasında
`webhook_url`, isteğinizin ulaştığı adresten oluşturulur. API bir proxy arkasındaysa, URL'yi dağıtmadan önce herkese açık adresinizi kullandığını kontrol edin.
:::

### GitHub

Depoda (veya kuruluşta) **Settings → Webhooks → Add webhook** sayfasını açın ve şunları doldurun:

| Alan | Değer |
| --- | --- |
| Payload URL | Rutinin `webhook_url` değeri |
| Content type | `application/json` |
| Secret | Rutinin `webhook_secret` değeri |
| Events | `events` içinde listeledikleriniz ya da istedikleriniz |

GitHub her teslimatı `X-Hub-Signature-256` ile imzalar ve olayı `X-GitHub-Event` içinde adlandırır. Casama ikisini de denetler.

### Kendi hizmetiniz

Herhangi bir gövdeyle (genellikle JSON) ve imza `X-Casama-Signature` içinde olacak şekilde bir `POST` gönderin. Olayı `X-Casama-Event` içinde de adlandırabilirsiniz: bot onu görür ve rutinde `events` varsa yalnızca o olay adları bir çalıştırma başlatır.

**Kabuk (OpenSSL):**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js:**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python:**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

Gönderdiğiniz baytların tam olarak aynısını imzalayın. JSON'u iki kez serileştirirseniz ya da bir kitaplık onu yeniden biçimlendirirse imza eşleşmez.

### Ne olur

1. Casama, herhangi bir şeyi denetlemeden önce hemen **202** `{"accepted": true}` yanıtı verir. Hatalı bir imza ya da var olmayan bir rutin için de aynı yanıtı verir; böylece kimse hangi rutinlerin var olduğunu yoklayamaz.
2. Worker imzayı sabit süreli bir karşılaştırmayla denetler. İmza yanlışsa, rutin kapalıysa, `ends_at` zamanı geçmişse veya başka bir tetikleyicisi varsa ya da olay rutinin kabul ettiklerinden biri değilse istek sessizce atılır.
3. Aksi halde bot bir çalıştırma başlatır. Rutinin talimatlarını, ardından olayı görür: bir `Event: <name>` satırı (`X-GitHub-Event` veya `X-Casama-Event` başlığından) ve gövdenin ilk 50.000 karaktere kadar olan kısmı. Gövde güvenilmeyen dış içerik olarak işaretlenir; böylece bot onu sizden gelen talimatlar olarak değil, veri olarak ele alır.
4. Her rutin çalıştırması gibi, bu da rutinin sohbetinde gerçekleşir: varsayılan olarak rutinin oluşturucusu ile bot arasındaki en son sohbette ya da rutinin adını taşıyan yeni bir sohbette.

Hatalı bir istek de 202 aldığı için yeni bir webhook'u, botun sohbetinde bir çalıştırmanın görünüp görünmediğine bakarak test edin. Hiçbir şey görünmüyorsa gizli anahtarı ve ham gövdeyi imzaladığınızı kontrol edin.

### Yeniden denemeler ve tekrarlar

Casama teslimatları tekilleştirmez: geçerli imzaya sahip her istek kendi çalıştırmasını başlatır. 202 yanıtı, GitHub'a ve çoğu gönderene teslimatın başarılı olduğunu söyler; bu yüzden yeniden denemezler. Kendi gönderen sisteminiz ağ hatalarında yeniden deniyorsa, ara sıra ikinci bir çalıştırma bekleyin ya da talimatları tekrarlanmaya karşı güvenli hale getirin (örneğin "zaten onayladığın siparişleri atla").

Casama yalnızca şu durumlarda 202 dışında bir yanıt verir:

| Durum | Ne zaman | Ne yapmalı |
| --- | --- | --- |
| 413 | Gövde 1 MB'tan büyük | Daha az gönderin: nesnenin tamamı yerine bir kimlik ve bir bağlantı |
| 429 | Bir adresten bir dakikada çok fazla istek | `Retry-After` kadar saniye bekleyin, sonra yeniden deneyin |

## Git eşitleme webhook'u

[Git eşitleme](/develop/workspace-files#git-sync), bir çalışma alanının rutinlerini ve becerilerini bir GitHub deposunda tutar. Casama depoyu zaten her 10 dakikada bir kontrol eder; bir push webhook'u ise değişikliklerin bir dakika içinde alınmasını sağlar.

Bir yönetici git eşitlemeyi ilk kez kurduğunda, Casama bir webhook URL'sini ve gizli anahtarını bir kez gösterir:

| Alan | Değer |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | Kurulumda gösterilen gizli anahtar |
| Events | Yalnızca push olayı |

Rutin webhook'larından farklı olarak bu, hemen yanıt verir: `X-Hub-Signature-256` imzası eşleştiğinde **202** `{"ok": true}`, eşleşmediğinde (ya da git eşitleme kurulmamış veya kapalıysa) **401** `bad_signature`. GitHub'ın teslimat günlüğü hangisi olduğunu gösterir.

## Diğer gelen webhook'lar

Bazı özellikler, bağladığınız bir sağlayıcıdan webhook alır. Casama, özelliği kurduğunuzda URL'yi gösterir ve her sağlayıcının kendi imzasını denetler:

| Özellik | URL | Neyle denetlenir |
| --- | --- | --- |
| [Sohbet uygulamaları](/guide/chat-apps) | `/hooks/channels/<channel id>` | Sağlayıcının kendi imzası (her bağdaştırıcı kendi platformunun şemasını doğrular) |
| Sunucunun kendi Slack uygulamasıyla [Slack](/guide/chat-apps) | `/hooks/slack/events` ve `/hooks/slack/interact` | Slack uygulamasının imzalama gizli anahtarı (`SLACK_SIGNING_SECRET`) |
| [Ödemeler](/guide/payments) | `/hooks/payments/<workspace id>` | Oluşturduğunuz Stripe webhook'unun imzalama gizli anahtarıyla `Stripe-Signature` |

Bu URL'leri, özelliğin kılavuzunda anlatıldığı gibi sağlayıcının ayarlarına yapıştırın. Bunları kendiniz çağırmazsınız.

## Sınırlar

| Ne | Sınır |
| --- | --- |
| Gövde boyutu | 1 MB (üzerinde 413) |
| Botun gördüğü gövde | İlk 50.000 karakter |
| İstekler | Varsayılan olarak gönderen IP adresi başına dakikada 120; tüm `/hooks/` URL'leri tarafından paylaşılır |
| Rutin başına GitHub `events` | 20 |

## İlgili

- [Rutinler](/guide/routines): zamanlamalar, tetikleyiciler ve sonuçların nereye gittiği
- [Dosya olarak rutinler ve beceriler](/develop/workspace-files): git eşitleme kurulumu
- [HTTP API](/develop/api): koddan rutin oluşturma
- [Otonomi ve onaylar](/guide/autonomy): webhook ile başlatılan bir çalıştırmanın kendi başına neler yapabileceği
