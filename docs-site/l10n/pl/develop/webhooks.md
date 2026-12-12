# Webhooki

Webhooki pozwalają innym usługom zlecać pracę w Casama. Głównym rodzajem jest **webhook rutyny**: rutyna, której wyzwalaczem jest żądanie HTTP zamiast harmonogramu. GitHub może go wywołać przy pushu lub nowym zgłoszeniu, a Twój własny system, gdy coś się wydarzy; bot dostaje treść żądania jako kontekst.

Ta strona dotyczy webhooków przychodzących **do** Casama. Każdy jest sprawdzany podpisem HMAC, więc cokolwiek uruchomić mogą tylko nadawcy znający sekret.

## Webhooki rutyn

Są dwa rodzaje:

| Wyzwalacz | URL | Nagłówek podpisu |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (wysyła GitHub) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (obliczasz go sam) |

Oba używają tego samego podpisu: `sha256=` i szesnastkowy HMAC-SHA256 surowej treści żądania, z kluczem w postaci sekretu rutyny.

### Utwórz webhook

W aplikacji utwórz rutynę i wybierz wyzwalacz webhook lub GitHub (zobacz [Rutyny](/guide/routines)). Albo użyj API:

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

Odpowiedzią jest rutyna oraz dwa pola pokazane **tylko ten jeden raz**:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Zapisz sekret w bezpiecznym miejscu. Casama trzyma go w swoim skarbcu i nigdy więcej go nie pokaże. Jeśli go zgubisz, utwórz nową rutynę.

Dla rutyny GitHub ustaw `"trigger": "github"` i opcjonalnie `"events"`: nazwy zdarzeń GitHub do przyjęcia, takie jak `["push", "issues"]` (do 20). Bez `events` każde zdarzenie uruchamia bota.

Rutyna z webhookiem może też zakończyć się sama. Dodaj `ends_at` (czas ze strefą), żeby wyłączyć ją na stałe o tej porze, albo `max_runs` (od 1 do 10 000), żeby wyłączyć ją po tylu uruchomieniach. Zmień lub usuń któreś z nich później przez `PATCH /v1/routines/{id}`, gdzie `null` je usuwa. Uruchomienia, które zaczynasz ręcznie przyciskiem **Uruchom teraz**, nie liczą się do `max_runs`.

::: tip Za serwerem proxy
`webhook_url` jest budowany z adresu, pod który dotarło Twoje żądanie. Jeśli API stoi za serwerem proxy, sprawdź, czy URL używa Twojego adresu publicznego, zanim go komuś przekażesz.
:::

### GitHub

W repozytorium (lub organizacji) otwórz **Settings → Webhooks → Add webhook** i wypełnij:

| Pole | Wartość |
| --- | --- |
| Payload URL | `webhook_url` rutyny |
| Content type | `application/json` |
| Secret | `webhook_secret` rutyny |
| Events | Te wymienione w `events` albo te, które chcesz |

GitHub podpisuje każde dostarczenie nagłówkiem `X-Hub-Signature-256` i podaje zdarzenie w `X-GitHub-Event`. Casama sprawdza oba.

### Twoja własna usługa

Wyślij `POST` z dowolną treścią (zwykle JSON) i podpisem w `X-Casama-Signature`. Możesz też podać zdarzenie w `X-Casama-Event`: bot je widzi, a jeśli rutyna ma `events`, tylko te nazwy zdarzeń uruchamiają bota.

**Powłoka (OpenSSL):**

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

Podpisuj dokładnie te bajty, które wysyłasz. Jeśli zserializujesz JSON dwa razy albo biblioteka go przeformatuje, podpis się nie zgodzi.

### Co się dzieje

1. Casama od razu odpowiada **202** `{"accepted": true}`, zanim cokolwiek sprawdzi. Odpowiada tak samo przy złym podpisie i przy rutynie, która nie istnieje, żeby nikt nie mógł sprawdzać, które rutyny istnieją.
2. Worker sprawdza podpis porównaniem w stałym czasie. Żądanie jest po cichu odrzucane, jeśli podpis jest zły, rutyna jest wyłączona, minął jej `ends_at` albo ma inny wyzwalacz, lub jeśli zdarzenie nie jest takim, które rutyna przyjmuje.
3. W przeciwnym razie bot rozpoczyna uruchomienie. Widzi instrukcje rutyny, potem zdarzenie: linię `Event: <name>` (z `X-GitHub-Event` lub `X-Casama-Event`) i treść, do pierwszych 50 000 znaków. Treść jest oznaczona jako niezaufana zawartość z zewnątrz, więc bot traktuje ją jak dane, a nie jak polecenia od Ciebie.
4. Jak każde uruchomienie rutyny, odbywa się w rozmowie rutyny: domyślnie jest to ostatni czat twórcy rutyny z botem albo nowy, nazwany od rutyny.

Ponieważ zły request też dostaje 202, przetestuj nowy webhook, sprawdzając, czy w czacie bota pojawia się uruchomienie. Jeśli nic się nie pojawia, sprawdź sekret i to, czy podpisałeś surową treść.

### Ponowienia i duplikaty

Casama nie deduplikuje dostarczeń: każde żądanie z poprawnym podpisem rozpoczyna własne uruchomienie. 202 mówi GitHubowi i większości nadawców, że dostarczenie się udało, więc nie ponowią go. Jeśli Twój nadawca ponawia po błędach sieci, spodziewaj się czasem drugiego uruchomienia albo napisz instrukcje tak, by były bezpieczne przy powtórzeniu (na przykład „pomiń zamówienia, które już potwierdzono”).

Casama odpowiada czymś innym niż 202 tylko wtedy, gdy:

| Status | Kiedy | Co zrobić |
| --- | --- | --- |
| 413 | Treść ma ponad 1 MB | Wyślij mniej: identyfikator i link zamiast całego obiektu |
| 429 | Zbyt wiele żądań z jednego adresu w ciągu minuty | Odczekaj liczbę sekund z `Retry-After`, potem ponów |

## Webhook synchronizacji z Git

[Synchronizacja z Git](/develop/workspace-files#git-sync) utrzymuje rutyny i umiejętności przestrzeni roboczej w repozytorium GitHub. Casama i tak sprawdza repozytorium co 10 minut; webhook push sprawia, że zmiany są podejmowane w ciągu minuty.

Gdy administrator po raz pierwszy konfiguruje synchronizację z Git, Casama jednorazowo pokazuje adres webhooka i sekret:

| Pole | Wartość |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | Sekret pokazany podczas konfiguracji |
| Events | Tylko zdarzenie push |

W odróżnieniu od webhooków rutyn ten odpowiada od razu: **202** `{"ok": true}`, gdy podpis `X-Hub-Signature-256` się zgadza, i **401** `bad_signature`, gdy nie (albo synchronizacja z Git nie jest skonfigurowana lub jest wyłączona). Które z nich, pokazuje dziennik dostarczeń GitHub.

## Inne webhooki przychodzące

Niektóre funkcje odbierają webhooki od podłączonego dostawcy. Casama pokazuje adres URL, gdy konfigurujesz funkcję, i sprawdza podpis każdego dostawcy:

| Funkcja | URL | Sprawdzany przez |
| --- | --- | --- |
| [Aplikacje do czatu](/guide/chat-apps) | `/hooks/channels/<channel id>` | Własny podpis dostawcy (każdy adapter weryfikuje schemat swojej platformy) |
| [Slack](/guide/chat-apps), z własną aplikacją Slack serwera | `/hooks/slack/events` i `/hooks/slack/interact` | Sekret podpisujący aplikacji Slack (`SLACK_SIGNING_SECRET`) |
| [Płatności](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, z sekretem podpisującym utworzonego przez Ciebie webhooka Stripe |

Wklej te adresy URL w ustawieniach dostawcy, tak jak opisuje to przewodnik danej funkcji. Sam ich nie wywołujesz.

## Limity

| Co | Limit |
| --- | --- |
| Rozmiar treści | 1 MB (powyżej: 413) |
| Treść widoczna dla bota | Pierwsze 50 000 znaków |
| Żądania | Domyślnie 120 na minutę na adres IP nadawcy, wspólne dla wszystkich adresów `/hooks/` |
| `events` GitHub na rutynę | 20 |

## Powiązane

- [Rutyny](/guide/routines): harmonogramy, wyzwalacze i miejsca, do których trafiają wyniki
- [Rutyny i umiejętności jako pliki](/develop/workspace-files): konfiguracja synchronizacji z Git
- [API HTTP](/develop/api): tworzenie rutyn z kodu
- [Autonomia i zatwierdzenia](/guide/autonomy): co uruchomienie wystartowane webhookiem może robić samodzielnie
