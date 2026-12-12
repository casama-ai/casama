# Webhooks

Met webhooks kunnen andere diensten werk in Casama starten. De belangrijkste soort is een **routinewebhook**: een routine waarvan de trigger een HTTP-verzoek is in plaats van een schema. GitHub kan hem aanroepen bij een push of een nieuw issue, of je eigen systeem kan hem aanroepen als er iets gebeurt, en de bot krijgt de body van het verzoek als context.

Deze pagina gaat over webhooks die **naar** Casama binnenkomen. Elke wordt gecontroleerd met een HMAC-handtekening, dus alleen afzenders die het geheim kennen, kunnen iets triggeren.

## Routinewebhooks

Er zijn twee soorten:

| Trigger | URL | Handtekeningheader |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (verstuurd door GitHub) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (die bereken je zelf) |

Beide gebruiken dezelfde handtekening: `sha256=` gevolgd door de hex-HMAC-SHA256 van de ruwe body van het verzoek, met het geheim van de routine als sleutel.

### Een maken

Maak in de app een routine en kies een webhook- of GitHub-trigger (zie [Routines](/guide/routines)). Of gebruik de API:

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

Het antwoord is de routine, plus twee velden die **maar één keer** worden getoond:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Bewaar het geheim ergens veilig. Casama bewaart het in zijn vault en toont het nooit meer. Als je het kwijtraakt, maak je een nieuwe routine.

Zet voor een GitHub-routine `"trigger": "github"` en optioneel `"events"`: de namen van de GitHub-gebeurtenissen die je accepteert, zoals `["push", "issues"]` (maximaal 20). Zonder `events` start elke gebeurtenis een uitvoering.

Een webhookroutine kan ook zelf eindigen. Voeg `ends_at` toe (een tijd met zijn offset) om hem op dat moment voorgoed uit te zetten, of `max_runs` (1 tot 10.000) om hem na zoveel uitvoeringen uit te zetten. Wijzig of verwijder een van beide later met `PATCH /v1/routines/{id}`, waarbij `null` het verwijdert. Uitvoeringen die je met de hand start met **Nu uitvoeren** tellen niet mee voor `max_runs`.

::: tip Achter een proxy
`webhook_url` wordt opgebouwd uit het adres waar je verzoek is aangekomen. Als de API achter een proxy staat, controleer dan dat de URL je openbare adres gebruikt voordat je hem uitdeelt.
:::

### GitHub

Open in de repository (of organisatie) **Settings → Webhooks → Add webhook** en vul in:

| Veld | Waarde |
| --- | --- |
| Payload URL | De `webhook_url` van de routine |
| Content type | `application/json` |
| Secret | Het `webhook_secret` van de routine |
| Events | Die je in `events` hebt opgegeven, of die je wilt |

GitHub ondertekent elke aflevering met `X-Hub-Signature-256` en noemt de gebeurtenis in `X-GitHub-Event`. Casama controleert beide.

### Je eigen dienst

Stuur een `POST` met een willekeurige body (JSON is gebruikelijk) en de handtekening in `X-Casama-Signature`. Je kunt de gebeurtenis ook noemen in `X-Casama-Event`: de bot ziet hem, en als de routine `events` heeft, starten alleen die gebeurtenisnamen een uitvoering.

**Shell (OpenSSL):**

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

Onderteken precies de bytes die je verstuurt. Als je de JSON twee keer serialiseert, of een bibliotheek hem opnieuw opmaakt, komt de handtekening niet overeen.

### Wat er gebeurt

1. Casama antwoordt direct **202** `{"accepted": true}`, voordat het iets controleert. Het antwoordt op dezelfde manier bij een ongeldige handtekening of een routine die niet bestaat, zodat niemand kan onderzoeken welke routines er bestaan.
2. De worker controleert de handtekening met een vergelijking in constante tijd. Het verzoek wordt stilzwijgend genegeerd als de handtekening onjuist is, de routine is uitgezet, voorbij zijn `ends_at` is of een andere trigger heeft, of de gebeurtenis er niet een is die de routine accepteert.
3. Anders start de bot een uitvoering. Hij ziet de instructies van de routine, daarna de gebeurtenis: een regel `Event: <name>` (uit `X-GitHub-Event` of `X-Casama-Event`) en de body, tot de eerste 50.000 tekens. De body is gemarkeerd als onbetrouwbare externe inhoud, dus de bot behandelt hem als gegevens, niet als instructies van jou.
4. Zoals elke uitvoering van een routine gebeurt het in het gesprek van de routine: standaard de laatste chat tussen de maker van de routine en de bot, of een nieuwe die naar de routine is vernoemd.

Omdat een ongeldig verzoek ook een 202 krijgt, test je een nieuwe webhook door te controleren of er een uitvoering in de chat van de bot verschijnt. Als er niets verschijnt, controleer dan het geheim en of je de ruwe body hebt ondertekend.

### Nieuwe pogingen en duplicaten

Casama ontdubbelt afleveringen niet: elk verzoek met een geldige handtekening start een eigen uitvoering. Een 202 vertelt GitHub en de meeste afzenders dat de aflevering is gelukt, dus ze proberen het niet opnieuw. Als je eigen afzender het bij netwerkfouten opnieuw probeert, verwacht dan af en toe een tweede uitvoering, of maak de instructies veilig om te herhalen (bijvoorbeeld “sla bestellingen over die je al hebt bevestigd”).

Casama antwoordt alleen met iets anders dan 202 wanneer:

| Status | Wanneer | Wat te doen |
| --- | --- | --- |
| 413 | De body groter is dan 1 MB | Stuur minder: een id en een link in plaats van het hele object |
| 429 | Te veel verzoeken vanaf één adres in een minuut | Wacht `Retry-After` seconden en probeer het dan opnieuw |

## Git-syncwebhook

[Git-sync](/develop/workspace-files#git-sync) houdt de routines en skills van een werkruimte in een GitHub-repository. Casama controleert de repository sowieso elke 10 minuten; een push-webhook laat het wijzigingen binnen een minuut oppikken.

Als een beheerder git-sync voor het eerst instelt, toont Casama eenmalig een webhook-URL en geheim:

| Veld | Waarde |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | Het geheim dat bij de installatie is getoond |
| Events | Alleen de push-gebeurtenis |

In tegenstelling tot routinewebhooks antwoordt deze direct: **202** `{"ok": true}` als de handtekening in `X-Hub-Signature-256` overeenkomt, en **401** `bad_signature` als dat niet zo is (of git-sync niet is ingesteld of uit staat). Het afleverlog van GitHub laat zien welke.

## Andere inkomende webhooks

Sommige functies ontvangen webhooks van een provider die je koppelt. Casama toont de URL als je de functie instelt, en controleert de eigen handtekening van elke provider:

| Functie | URL | Gecontroleerd met |
| --- | --- | --- |
| [Chatapps](/guide/chat-apps) | `/hooks/channels/<channel id>` | De eigen handtekening van de provider (elke adapter controleert het schema van zijn platform) |
| [Slack](/guide/chat-apps), met de eigen Slack-app van de server | `/hooks/slack/events` en `/hooks/slack/interact` | Het signing secret van de Slack-app (`SLACK_SIGNING_SECRET`) |
| [Betalingen](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, met het signing secret van de Stripe-webhook die je hebt gemaakt |

Plak deze URL's in de instellingen van de provider, zoals de handleiding van de functie beschrijft. Je roept ze niet zelf aan.

## Limieten

| Wat | Limiet |
| --- | --- |
| Grootte van de body | 1 MB (413 erboven) |
| Body die de bot ziet | De eerste 50.000 tekens |
| Verzoeken | Standaard 120 per minuut per IP-adres van de afzender, gedeeld door alle `/hooks/`-URL's |
| GitHub-`events` per routine | 20 |

## Gerelateerd

- [Routines](/guide/routines): schema's, triggers en waar resultaten naartoe gaan
- [Routines en skills als bestanden](/develop/workspace-files): git-sync instellen
- [HTTP-API](/develop/api): routines maken vanuit code
- [Autonomie en goedkeuringen](/guide/autonomy): wat een door een webhook gestarte uitvoering zelf mag doen
