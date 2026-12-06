# HTTP API

Casama uygulamalarının yaptığı her şey tek bir HTTP API'den geçer ve siz de onu çağırabilirsiniz: bir kabuk betiğinden, bir arka uç hizmetinden ya da kendi uygulamanızdan. Bu sayfa, her isteğin ortak yönlerini (kimlik doğrulama, hatalar, hız sınırları, idempotency) ve bir botun işini canlı olarak nasıl izleyeceğinizi anlatır. Tüm uç noktalar ve şemalar için [API başvurusuna](/api/) bakın.

Rotalar `packages/contracts` içinde Zod şemaları olarak bir kez tanımlanır ve OpenAPI belgesi bunlardan üretilir. Böylece başvuru belgesi, Dart istemcisi ve sunucu birbirinden kopamaz.

## Temel URL ve sürümleme

Sunucunuzun API adresini kullanın, örneğin `https://casama.example.com`. Tüm rotalar `/v1` altındadır:

```sh
curl https://casama.example.com/v1/config
```

| Yol | Nedir |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | Bu sunucunun OpenAPI 3.1 belgesi |
| `/docs` | Bu belgeden oluşturulan etkileşimli bir başvuru |
| `/healthz` | Süreç çalıştığı sürece `{"status":"ok"}` |
| `/readyz` | Veritabanı ve diğer bağımlılıklar yanıt verdiğinde 200, vermediğinde 503 |

`/v1` öneki yalnızca geriye dönük uyumsuz değişikliklerde değişir. `/v1` içinde yeni alanlar, uç noktalar ve olay türleri her an eklenebilir; bu yüzden bilmediğiniz alanları yok sayın. Sunucunun sürümü `GET /v1/config` yanıtındaki `api_version` alanında ve `/openapi.json` içindeki `info.version` alanındadır.

## Herkese açık yapılandırma

`GET /v1/config` oturum açmayı gerektirmez. Bir istemciye API adresi dışında ihtiyaç duyduğu her şeyi söyler:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| Alan | Anlamı |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Nerede ve nasıl oturum açılacağı (aşağıya bakın) |
| `billing_enabled` | Bu sunucuda planların ve ödeme duvarlarının geçerli olup olmadığı |
| `default_models` | Her model sağlayıcısı için varsayılan model kimliği |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` veya `max` |
| `signup_proofs` | Varsa, yeni bir hesabın taşıması gereken kanıtlar: `app_check`, `pow` |
| `chatgpt_sign_in` | Kişilerin burada bir ChatGPT planı bağlayıp bağlayamayacağı |
| `wallpapers_enabled` | Duvar kâğıdı fotoğraf aramasının kullanılabilir olup olmadığı |
| `trace_url_template` | Bir çalıştırmanın izinin açıldığı yer, içinde `{trace_id}` ile, ya da `null` |
| `server_voice` | Sunucunun kendi anahtarlarının karşıladığı ses özellikleri: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Uygulamalardaki Google'ın kendi oturum açma sayfası için Auth'un kabul ettiği Google istemci kimlikleri |
| `sign_in_codes` | Bu sunucunun taratarak oturum açma kodları üretip üretmediği (aşağıya bakın) |
| `signups_open` | Burada yeni hesap açılamadığında `false`; bu durumda istemci yalnızca oturum açmayı sunmalıdır |
| `signups_by_invitation` | Yeni hesapların yalnızca bu sunucudaki birinin davet ettiği e-posta adreslerine açık olup olmadığı. Casama Cloud'un kayıt kapısı açıkken de `true` olur |
| `signup_gate` | Yalnızca Casama Cloud'un kayıt kapısı devredeyken: `{ "mode": "invite_only", "waitlist_url": "…" }`. Aksi halde yoktur |

`default_reasoning_effort` alanından sonraki alanlar isteğe bağlıdır ve bazı sunucularda bulunmayabilir.

## Kimlik doğrulama

API, bearer token olarak bir **Supabase erişim token'ı** (bir JWT) kabul eder:

```http
Authorization: Bearer eyJhbGciOi...
```

Bunu, `/v1/config` içinde adı geçen Supabase Auth sunucusunda oturum açarak alırsınız. Casama'nın kendi oturum açma uç noktası yoktur; token'ın imzasını doğrular ve `aud=authenticated` ile `role=authenticated` şartını arar.

### E-posta ve parolayla oturum açın

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

Yanıt `access_token`, `refresh_token` ve `expires_in` (saniye) içerir. Erişim token'ını Casama'ya gönderin. Süresi dolmadan önce yenileme token'ını yeni bir çiftle değiştirin:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Bunlar standart Supabase Auth uç noktalarıdır, bu yüzden herhangi bir Supabase istemci kitaplığı da çalışır. [Dart SDK](/develop/sdk) ve [CLI](/develop/cli), sihirli bağlantı kodları ve iki adımlı giriş dahil, oturum açmayı ve yenilemeyi sizin yerinize yapar.

::: tip İki adımlı giriş
Bir çalışma alanı, sahipleri ve yöneticileri için iki adımlı girişi zorunlu tutabilir. Yalnızca parolayla açılan bir oturumdan gelen token diğer her şey için çalışmaya devam eder, ancak o çalışma alanındaki yönetici işlemleri, ikinci bir faktörü doğrulayana kadar (`aal2` oturumu) `mfa_required` koduyla 403 yanıtı verir.
:::

### Çalışma alanı API anahtarları ne olacak?

Çalışma alanı API anahtarları (`ksk_...`, yöneticiler tarafından çalışma alanı ayarlarında oluşturulur) `/v1` üzerinde çalışmaz. Bunlar [barındırılan MCP uç noktası](/guide/mcp) ve [ajandan ajana](/develop/a2a) çağrılar içindir. REST API'yi çağıran betikler için bir kişi olarak oturum açın (ayrı bir hesap iyi iş görür) ve token'ı yukarıda gösterildiği gibi yenileyin.

### Token gerektirmeyen uç noktalar

Birkaç uç nokta bearer token gerektirmez:

- `GET /v1/config`, `GET /v1/app-config` (sahibin [uzak uygulama ayarları](/self-hosting/operations#remote-app-settings)) ve `GET /v1/signup/challenge`
- Katılmadan önce bir davetin neyi açtığını gösteren `GET /v1/join/preview` ve `GET /v1/referral/preview`
- [bekleme listesi rotaları](#the-waitlist-casama-cloud)
- Taranan bir oturum açma kodunu tek kullanımlık bir oturum açma token'ıyla değiştiren `POST /v1/auth/pairing-codes/redeem`
- `/healthz` ve `/readyz`
- `/hooks/` altındaki, bunun yerine imza denetleyen gelen [webhook'lar](/develop/webhooks)

İki WebSocket uç noktası bearer token yerine kendi token'larını taşır: bir bilgisayarın canlı görünümü (`GET /v1/computers/{id}/stream`, `POST /v1/computers/{id}/stream-session` ile alınan token'la) ve masaüstü uygulamasının bilgisayar bağlantısı (`GET /v1/local-computer/connect`).

### Başka bir cihazda kodla oturum açın

`/v1/config` içinde `sign_in_codes` değeri `true` olduğunda, oturum açmış bir istemci `POST /v1/auth/pairing-codes` ile tek kullanımlık bir kod oluşturup onu QR kod olarak gösterebilir. Diğer cihaz taranan kodu `POST /v1/auth/pairing-codes/redeem` adresine gönderir ve karşılığında tek kullanımlık bir oturum açma token'ı alır. Uygulamalar bunu, [Casama Link](/guide/casama-link) üzerinden erişilen bir sunucuda bir telefonda oturum açmak için kullanır.

## Bekleme listesi (Casama Cloud)

Casama Cloud yeni hesapları yalnızca davetle kabul edebilir. Aşağıdaki rotalar yalnızca orada vardır. Kendi sunucunuzda barındırılan bir sunucu gibi bekleme listesi olmayan bir sunucu, bunların her birine 404 `waitlist_off` yanıtı verir. Kayıt kapısı devredeyken `GET /v1/config`, `signup_gate` ve `signups_by_invitation: true` içerir.

Oturum kapalıyken. İlk ikisi çözülmüş bir kayıt bulmacası gerektirir (bkz. `GET /v1/signup/challenge`):

| Rota | Ne yapar | Hatalar |
| --- | --- | --- |
| `POST /v1/waitlist` | Bekleme listesine bir e-posta adresi ekler. E-posta göndermez. Her adres için aynı yanıtı verir | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Bir e-posta adresi için davet kodunu kullanır; adres daha sonra herhangi bir oturum açma yöntemiyle kaydolabilir. `email` ya da bunun yerine bir Apple veya Google kimlik token'ı (aşağıda) alır | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, Apple'ın veya Google'ın anahtarları alınamadığında 503 |
| `GET /v1/invites/preview?code=` | Bir davet kodunun ne olduğunu ve kalan daveti olup olmadığını söyler | 404, 429 |
| `POST /v1/waitlist/leave` | "You're in" e-postasındaki token'la bir adresi bekleme listesinden çıkarır | 400, 404, 429 |

Kod; bir üyenin 6 karakterlik kodu, bir kampanya kodu, "You're in" e-postasındaki tek kullanımlık kod (`XXXX-XXXX`, bir adres daha için geçerli) ya da bir davet bağlantısı olabilir. Yanıttaki `kind`, `personal`, `campaign` veya `one_time` olur.

**Kimlik token'ıyla.** Apple ile Giriş Yap ve Google'ın kendi oturum açma sayfası için `email` yerine kimlik token'ını gönderin; içindeki adres içeri alınır. Apple'ın "E-postamı Gizle" adresi de bu şekilde davet alır. Ardından aynı token'la oturum açın.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

Sunucu, token'ın imzasını Apple'ın veya Google'ın yayımladığı anahtarlara karşı, ayrıca yayıncısını, son kullanma süresini ve hedef kitlesini (Auth'un kabul ettiği istemci kimliklerinden biri: Apple için `APPLE_SIGNIN_APP_ID` ve `APPLE_SIGNIN_SERVICES_ID`, Google için `GOOGLE_AUTH_CLIENT_ID`) denetler. Token bir `nonce` talebi taşıdığında ham nonce'u `token_nonce` olarak gönderin: talep, Auth'un denetlediği gibi onun onaltılık SHA-256 değeri olmalıdır. Google adresinin doğrulanmış olması gerekir.

**Kayıt sırasında.** Bir kayıt, kodu kullanıcı meta verisinde taşıyabilir ve kayıt kancası kodu aynı şekilde, oracıkta kaydın adresi için kullanır. supabase-js veya supabase_flutter ile bu `options.data.invite_code` olur (`data: { "invite_code": "SHOWHN-DEC8" }`). Tükenmiş bir kod adresi bekleme listesine ekler ve kayıt olağan cümleyle reddedilir. E-postayla kayıt yine de `signup_proof` gerektirir ve kanıt, kod kullanılmadan önce denetlenir.

Yalnızca sunucu sahipleri:

| Rota | Ne yapar | Hatalar |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Sayılar, kapı, günlük partinin son günü (`stats.last_batch`) ve bir sayfa kayıt | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Seçilen kayıtları ya da sıradaki N kişiyi içeri alır. Kişiler "You're in" e-postaları gittikçe, asla günün sayısını aşmadan içeri alınır | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Adresleri elle içeri alır | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Bir kaydı kaldırır. Kaldırılan adres artık kaydolamaz | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Kayıt kapısını okur | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Kapıyı açar veya kapatır, açılış saatini ve sayılarını ayarlar. Gönderilmeyen alanlar değerlerini korur. 15 saniye içinde geçerli olur | 400, 401, 403, 404 |

**Günlük toplu kabul.** `daily_admit` 0'dan büyükken, worker günde bir kez `batch_hour_utc` saatinden itibaren (UTC, varsayılan 15) bekleme listesinden en fazla `daily_admit` kişi seçer; bu sayı asla günün "You're in" e-postalarına (`daily_emails_max`) yer kalandan fazla olmaz. Önceki gün yoğunsa o günü atlar ve sunucu sahiplerine bildirim gönderir: bilgisayarlar en yoğun anlarında kendilerine ayrılan belleğin (`COMPUTER_HOST_MEMORY_GB`) 7/9'unu kullandıysa ya da Casama'nın anahtarındaki model harcaması `OPENROUTER_DAILY_CAP_USD` değerinin (varsayılan 50) %60'ını geçtiyse. Sahipler yine de kişileri elle içeri alabilir. | `GET /v1/admin/invite-campaigns` | Kampanya davet kodlarını listeler | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Toplam sayısıyla bir kampanya kodu oluşturur | 400 `bad_code`, 401, 403, 404, kod zaten varsa 409 | | `PATCH /v1/admin/invite-campaigns/{code}` | Bir kodun toplamını, tarihlerini veya adını değiştirir ya da kodu kapatır | 400, 401, 403, 404 |

## Hatalar

Hatalar, `application/problem+json` içerik türüyle ve eşleştirme yapabileceğiniz sabit bir `code` ile [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) sorun ayrıntılarını kullanır:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| Alan | Anlamı |
| --- | --- |
| `code` | Sabit, makinece okunabilir. `title` veya `detail` ile değil, bununla eşleştirin. |
| `status` | Tekrarlanan HTTP durumu |
| `title` | Durumun standart adı |
| `detail` | İnsanlar için bir cümle. Değişebilir. |
| `instance` | İstek yolu |
| `errors` | `validation_failed` için: her hatalı alan için bir kayıt, noktalı `path` değeriyle |

Sık görülen kodlar:

| Durum | Kod | Ne zaman |
| --- | --- | --- |
| 400 | `validation_failed` | Gövde, sorgu veya yol şemayla eşleşmedi |
| 401 | `unauthorized` | Token gerektiren bir rotada bearer token yok |
| 401 | `invalid_token` | Token hatalı biçimlendirilmiş, süresi dolmuş ya da bir kullanıcı token'ı değil |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Bir plan sınırına ulaşıldı (yalnızca faturalandırma açıkken) |
| 402 | `out_of_credits` | Çalışma alanının kredisi bitti, bu yüzden bilgisayar başlamıyor (yalnızca faturalandırma açıkken) |
| 403 | `forbidden` | Oturum açtınız ama bunu yapmaya izniniz yok |
| 403 | `mfa_required` | Çalışma alanı bunun için iki adımlı giriş istiyor |
| 403 | `email_unverified` | Bir bilgisayarı başlatmadan önce e-posta adresinizi doğrulayın |
| 403 | `workspace_suspended` | Sunucu sahibi bu çalışma alanını askıya aldı |
| 403 | `computer_forbidden` | Kişisel bir bilgisayarın dosyaları yalnızca sahibine ve sahibinin izin verdiği botlara açıktır |
| 404 | `not_found` | Böyle bir rota yok |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | Öğe yok ya da siz göremiyorsunuz |
| 409 | `run_finished` | Zaten bitmiş bir çalıştırmayı iptal etmeye çalıştınız |
| 409 | `device_offline` | Kişisel bir bilgisayarın masaüstü uygulaması bağlı değil |
| 409 | `chat_private` | Kişisel cihaz verisi içeren bir sohbet herkese açık paylaşılamaz |
| 422 | `idempotency_key_reused` | `Idempotency-Key` farklı bir istek için kullanıldı |
| 429 | `rate_limited` | Çok fazla istek; bkz. `Retry-After` |
| 429 | `too_many_links` | Çalışma alanı, günlük herkese açık Kitaplık bağlantısı sayısına ulaştı |
| 500 | `internal_error` | Bir sunucu hatası. Daha sonra yeniden deneyin; sunucu bunu günlüğe kaydetti. |
| 503 | `computer_unavailable` | Botun bilgisayarına ulaşılamadı (duruyor, uyanıyor veya yeniden başlıyor). Birazdan yeniden deneyin. |
| 503 | `capacity_full` | Sunucuda şu anda başka bir bilgisayar başlatacak yer yok. Birkaç dakika içinde yeniden deneyin. |

Her yanıt bir `x-request-id` başlığı taşır. Bir isteği kendi günlüklerinizle ilişkilendirmek için kendi `x-request-id` değerinizi gönderin ve bir sorun bildirirken onu da ekleyin.

## Hız sınırları

`/v1/*` ve `/hooks/*` istekleri, oturum açmış kullanıcı başına (token yoksa istemci IP adresi başına) dakika başına sınırlıdır. Varsayılan dakikada 120 istektir; kendi sunucusunu barındıranlar bunu `RATE_LIMIT_PER_MINUTE` ile değiştirir.

Sınır aşıldığında API, `rate_limited` koduyla ve saniye cinsinden bir `Retry-After` başlığıyla 429 yanıtı verir. O kadar bekleyin, sonra yeniden deneyin.

Pencere, API sürecinin belleğinde tutulan sabit bir dakikadır; bu yüzden birden çok API süreci çalıştıran bir sunucu her birini ayrı sayar. Kendi sunucunuzda barındırılan sunucuların çağırdığı `/link/` altındaki [Casama Link](/guide/casama-link) yolları bu sınırın on katını alır.

## Idempotency anahtarları

Ağ hataları olur. Bir `POST`, `PUT`, `PATCH` veya `DELETE` isteğini iki kez yapmadan yeniden denemek için, her işlem için bir kez ürettiğiniz bir değerle (bir UUID iyi iş görür) `Idempotency-Key` başlığı gönderin:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- Sunucu hatası olmayan (durumu 500'ün altında olan) ilk yanıt saklanır ve aynı anahtarla yapılan bir yeniden deneme, `idempotent-replayed: true` başlığıyla aynı durumu ve gövdeyi geri alır.
- Anahtarlar oturum açmış kullanıcıya aittir ve 24 saat saklanır.
- Bir anahtarı farklı bir yöntem veya yol için yeniden kullanmak 422 `idempotency_key_reused` yanıtını döndürür.
- Anahtarlar en fazla 255 karakterdir; daha uzun bir anahtar 400 `validation_failed` yanıtını döndürür. Token içermeyen istekler ve `GET` istekleri bu başlığı yok sayar.

## Listeler ve sayfalama

Çoğu liste uç noktası, görebildiğiniz her şeyi tek bir yanıtta, bir nesneye sarılmış olarak döndürür:

```json
{ "items": [ { "id": "..." } ] }
```

Birkaç liste, her biri kendine uygun şekilde sayfalanır:

| Liste | Nasıl sayfalanır |
| --- | --- |
| Çalıştırma olayları (`GET /v1/runs/{id}/events`) | Sıra numarasıyla: `after_seq` ve `limit` ([aşağıya](#read-events-after-the-fact) bakın) |
| Kitaplık (`GET /v1/creations`) | İmleçle: yanıttaki `next_cursor` değerini `null` olana kadar `cursor` olarak geri gönderin |
| Bir sohbetin mesajları (`GET /v1/conversations/{id}/thread`) | `limit` olmadan tüm dal. `limit` ile (en fazla 500) en yeni mesajlar; bir önceki sayfa için `before=<message id>` ekleyin |

[API başvurusu](/api/), her uç noktanın parametrelerini listeler.

## Çalıştırmalar ve canlı olaylar

Bir mesaj gönderdiğinizde bot bir **çalıştırma** başlatır: mesajınızı okumaktan son yanıtına kadar tek bir iş parçası. Bir çalıştırmanın her adımı bir **olaydır** ve sırayla saklanır. Bunları sonradan okuyabilir ya da çalıştırma sürerken akış olarak alabilirsiniz.

### Olay zarfı

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| Alan | Anlamı |
| --- | --- |
| `v` | Protokol sürümü, şu anda `1` |
| `run_id`, `bot_id` | Hangi çalıştırma, hangi bot |
| `seq` | Her çalıştırma için boşluksuz 1, 2, 3, ... |
| `ts` | Ne zaman olduğu |
| `type` | Olay türü |
| `payload` | `type` değerine bağlıdır |

Bilmediğiniz olay türlerini yok sayın: yenileri sürüm değişikliği olmadan eklenir.

### Olay türleri

Çoğu istemcinin önemsedikleri:

| Tür | Yük | Anlamı |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | Çalıştırma başladı |
| `message.delta` | `message_id`, `text` | Botun yanıtından bir parça; `text` değerini sona ekleyin |
| `message.completed` | `message_id`, `content` | Yanıt tamamlandı; `content`, parçaların tam listesidir |
| `tool.started` | `call_id`, `tool`, `args_redacted` | Bot bir araç kullanmaya başladı |
| `tool.output` | `call_id`, `chunk` | Kabuk komutu gibi çalışmakta olan bir aracın çıktısı |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | Araç bitti |
| `tool.failed` | `call_id`, `error_code`, `message` | Araç başarısız oldu; çalıştırma genellikle devam eder |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | Bot, birinin bir adımı onaylamasını bekliyor |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` veya `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Çalıştırmanın o ana kadarki toplamları |
| `notice` | `code`, `message` | Kişinin çalıştırma hakkında bilmesi gereken bir şey |
| `run.completed` | `final_message_id` | Bitti. Son olay. |
| `run.failed` | `error_code`, `message` | Başarısız oldu. Son olay. |
| `run.cancelled` | `cancelled_by` | İptal edildi. Son olay. |

Görebileceğiniz diğerleri: `secret.requested` ve `secret.resolved` (bot bir gizli anahtar istedi), `takeover.requested` ve `takeover.resolved` (bot bir kişiden bilgisayarını devralmasını istedi), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` ve `subrun.completed` (bir yardımcıya devredilen iş), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (kişinin bilgisayarındaki bir sunucu, kişinin oturum açmasını istiyor), `mcp.question` ve `mcp.question_resolved` (bağlı bir MCP sunucusu kişiye bir şey sordu; `POST /v1/mcp-questions/{id}/answer` ile yanıtlayın), `ui.shown` (sohbetteki etkileşimli bir kart) ve `screen.pointer` (botun kendi bilgisayarının ekranında tıklamak veya yazmak üzere olduğu yer: `width` x `height` boyutundaki bir resimde `x` ve `y`; ekranın üzerine imleç çizmek için adımdan hemen önce gönderilir). [API başvurusu](/api/), her yükü bir şema (`RunEvent`) olarak içerir.

### Olayları sonradan okuyun

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (varsayılan 0), daha yüksek `seq` değerine sahip olayları döndürür. `limit` 1 ile 1000 arasındadır (varsayılan 500). Sayfalamak için `after_seq` değerini aldığınız son `seq` olarak ayarlayıp yeniden çağırın. `run_status`, çalıştırmanın şu anki durumudur: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` veya `cancelled`.

### Olayları canlı akışla alın (SSE)

Bir [sunucu tarafından gönderilen olay](https://html.spec.whatwg.org/multipage/server-sent-events.html) akışı almak için aynı uç noktaya `Accept: text/event-stream` gönderin:

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- Akış önce `after_seq` sonrasındaki tüm saklanan olayları, ardından canlı olayları oldukları anda gönderir.
- Her `run_event`, SSE `id` değeri olarak olayın `seq` değerini taşır.
- Hiçbir şey olmadığında her 15 saniyede bir `ping` olayı gelir. Yok sayın.
- Sunucu, `run.completed`, `run.failed` veya `run.cancelled` sonrasında akışı kapatır. Çalıştırma zaten bitmişse saklanan olayları alırsınız ve ardından akış kapanır.

**Yeniden bağlanma.** Bağlantı koparsa, `Last-Event-ID` başlığını işlediğiniz son `seq` değerine ayarlayarak (ya da `?after_seq=` ile) yeniden bağlanın. Tam olarak kaçırdığınız olayları alırsınız. Olaylar gönderilmeden önce saklanır; bu yüzden `seq` değerini takip ederseniz hiçbir şey kaybolmaz ve hiçbir şey iki kez gönderilmez. Dart SDK'nın `watchRun` yöntemi bunu sizin yerinize, geri çekilme (backoff) ile yapar.

::: details Uygulamalar: Supabase Realtime
Casama uygulaması canlı olayları bunun yerine Supabase Realtime üzerinden (özel konu `run:<run id>`) alır ve boşlukları `GET /v1/runs/{id}/events?after_seq=` ile doldurur. Betikler ve sunucular için SSE daha basit bir seçimdir.
:::

### Onaylar

Bir çalıştırma bir `approval.requested` olayında beklediğinde, erişimi olan bir kişi onu onaylar veya reddeder:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` değeri `approved` veya `denied` olur; bu bot için bu araç hakkında artık sorulmaması için `"always_allow": true` ekleyin. Reddetmek yalnızca o adımı başarısız kılar ve bot devam eder. Yönetici botu onayları (`admin.*` adlı araçlar), bir sunucu sahibinin olağan bir oturumunu gerektirir ve her zaman izin verilecek şekilde ayarlanamaz ([yönetici botu](/guide/workspaces#the-admin-bot)); `GET` ve `PUT /v1/admin/admin-bot`, bunun hangi bot olduğunu okur ve ayarlar. `GET /v1/approvals?org_id=...&status=pending`, bekleyenleri listeler. Riskin neyin sorulacağını nasıl belirlediği için [Otonomi ve onaylar](/guide/autonomy) sayfasına bakın.

### Bir çalıştırmayı iptal edin

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API, çalıştırmayla birlikte 202 yanıtı verir ve worker onu (ve başlattığı tüm yardımcı çalıştırmaları) yaklaşık iki saniye içinde durdurur. Çalıştırma ardından bir `run.cancelled` olayıyla biter. Zaten bitmiş bir çalıştırmayı iptal etmek 409 `run_finished` yanıtını döndürür.

## Kitaplık

Botların yaptığı ve yeniden açabileceğiniz her şey (sayfalar, resimler, videolar, sesler, belgeler ve saklanan dosyalar) bir **eserdir** (creation) ve Kitaplık'ta listelenir. Bir çalışma alanının eserlerini en yeniden eskiye listeleyin:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

`kind` (`page`, `image`, `video`, `audio`, `document` veya `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` ya da `q` içindeki bir arama terimiyle filtreleyin. `sort=opened`, en son açtıklarınızı listeler. `limit` 1 ile 100 arasındadır (varsayılan 40).

Birini `GET /v1/creations/{id}` ile okuyun. Baytları `GET /v1/creations/{id}/content` adresinden (resimler, videolar ve ses; tek bir bayt aralığını destekler), kart resmi `has_cover` true olduğunda `/cover` adresinden ve bir belgenin PDF'i `has_preview` true olduğunda `/preview` adresinden gelir.

Kimlerin görebileceğini `PATCH` ile değiştirin:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` değeri `private`, `workspace` (tüm üyeler) veya `public` (bağlantıya sahip herkes) olur. Herkese açık bağlantı yalnızca bu yanıtta, `public_url` içinde yer alır; öğeyi yeniden herkese açık yapmak yeni bir bağlantı verir ve eskisi çalışmaz hale gelir. Aynı `PATCH` öğeyi yeniden adlandırır (`title`), sabitler (`pinned`) ya da bir projeye taşır (`project_id`). `DELETE` öğeyi hemen gizler; `POST /v1/creations/{id}/restore` ise 30 gün içinde geri getirir.

Herkese açık bir bağlantı, sunucunun sayfa adresinde betik çalıştırmayan, salt okunur bir görüntüleyici açar. Resimler, videolar, sesler ve PDF'ler sayfada gösterilir; diğer tüm dosyalar ise indirilir.

## Bir sohbeti dışa aktarın veya paylaşın

Bir sohbeti Markdown (varsayılan) veya JSON olarak indirin. Yalnızca sizin görebildiklerinizi içerir:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Ona herkese açık, salt okunur bir bağlantı oluşturun:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Sohbeti yalnızca onu başlatan kişi ya da botunu yöneten biri paylaşabilir. Yeniden paylaşmak yeni bir bağlantı verir; `{"public": false}` bağlantıyı kapatır ve `{"url": null}` döndürür. Bir cihazdan gelen kişisel veri içeren sohbet 409 `chat_private` yanıtı verir.

## Tepkiler

Bir mesaja, uygulamadaki gibi tek bir emojiyle tepki verin. Her kişi her mesaja bir tepki verebilir: başka bir emoji sizinkinin yerini alır.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

Aynı yoldaki `DELETE`, tepkinizi geri alır. `GET …/messages/$MESSAGE/reactions`, her tepkiyi kişinin veya botun adı ve resmiyle listeler. `GET /v1/conversations/{id}/thread` içindeki her mesaj, emojiye göre gruplanmış ve en çoktan aza sıralanmış `reactions` taşır; `users` ilk 20 kişiyi içerir.

Bir tepki asla çalıştırma başlatmaz; bot onu sohbette bir sonraki çalışmasında görür. Hatalar: metin tam olarak tek bir emoji değilse 400 `invalid_emoji`, araç adımları ve insanların okumadığı diğer mesajlar için 400 `not_reactable`, 404 `message_not_found` ve dakikada 60 değişiklik aşıldığında 429 `rate_limited`. Bir sohbeti izleyen uygulamalar, onun Realtime konusunda bir `message_reaction` yayını alır.

## Yolunuzu bulun

[API başvurusu](/api/), uç noktaları etiketlere göre gruplar. Ana gruplar:

| Alan | Yollar |
| --- | --- |
| Çalışma alanları, üyeler, davetler, ayarlar | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Botlar ve hafızaları | `/v1/bots`, `/v1/bots/{id}/...` |
| Sohbetler ve çalıştırmalar | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Rutinler, talepler, takipler | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Bilgisayarlar | `/v1/computers`, `/v1/local-devices` |
| Kitaplık ve sayfalar | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Bağlantılar ve model anahtarları | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Beceriler ve eklentiler | `/v1/skills`, `/v1/plugins` |
| Kullanım ve faturalandırma | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Sunucu sahibi | `/v1/admin/...` |

## Adım adım: kabuktan bir botla sohbet edin

Bu bölüm her şeyi `curl` ve `jq` ile bir araya getirir. Sunucuda bir hesabınız ve kullanabildiğiniz bir botunuz olmalıdır.

**1. Oturum açın.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. Çalışma alanınızı ve botunuzu bulun.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Bir sohbet başlatın.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Bir mesaj gönderin.** API, başlattığı çalıştırmayla birlikte 202 yanıtı verir.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

Yanıtta `message_id` ve `conversation_id` de bulunur. Bot bu sohbette zaten çalışıyorsa `joined` değeri `true` olur ve `run_id` o çalıştırmadır: bot mesajınızı bir sonraki adımından önce okur.

**5. Çalıştırmayı akış olarak alın** ve yanıtı geldikçe yazdırın:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. Sonucu kontrol edin.** `GET /v1/runs/{id}`, çalıştırmanın durumunu, token'larını, maliyetini ve varsa hatasını döndürür; `GET /v1/conversations/{id}/thread`, sohbetin mesajlarını en eskiden yeniye döndürür.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Sınırlar

| Ne | Sınır |
| --- | --- |
| İstekler | Varsayılan olarak kullanıcı veya IP adresi başına dakikada 120 (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 karakter; 24 saat saklanır |
| Mesaj `text` alanı | 100.000 karakter |
| Mesaj başına ek | 10 |
| Sayfa başına çalıştırma olayı | 1.000 (varsayılan 500) |
| Sayfa başına Kitaplık öğesi | 100 (varsayılan 40) |
| Sayfa başına sohbet mesajı | 500 |
| Yeni herkese açık Kitaplık bağlantıları | Çalışma alanı başına günde 20 |
| Grup sohbetindeki botlar | 10 |

## İlgili

- [API başvurusu](/api/): tüm uç noktalar ve şemalar
- [Dart SDK](/develop/sdk): oturum açma ve `watchRun` içeren tipli bir istemci
- [CLI](/develop/cli): terminalinizden aynı API
- [Webhook'lar](/develop/webhooks): diğer hizmetlerden rutin başlatın
- [Ajandan ajana (A2A)](/develop/a2a): botları çalışma alanı API anahtarlarıyla çağırın
- [Barındırılan MCP](/guide/mcp): botları yapay zeka uygulamalarından kullanın
