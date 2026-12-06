# Webhook

I webhook permettono ad altri servizi di avviare lavoro in Casama. Il tipo principale è il **webhook di una routine**: una routine il cui attivatore è una richiesta HTTP invece di una pianificazione. GitHub può chiamarlo a ogni push o nuova issue, oppure il tuo sistema può chiamarlo quando succede qualcosa, e il bot riceve il corpo della richiesta come contesto.

Questa pagina riguarda i webhook che arrivano **in** Casama. Ognuno viene verificato con una firma HMAC, quindi solo i mittenti che conoscono il segreto possono avviare qualcosa.

## Webhook delle routine

Ce ne sono di due tipi:

| Attivatore | URL | Intestazione della firma |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (inviata da GitHub) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (la calcoli tu) |

Entrambi usano la stessa firma: `sha256=` seguito dall'HMAC-SHA256 in esadecimale del corpo grezzo della richiesta, con il segreto della routine come chiave.

### Crearne uno

Nell'app, crea una routine e scegli un attivatore webhook o GitHub (vedi [Routine](/guide/routines)). Oppure usa l'API:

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

La risposta è la routine, più due campi mostrati **solo questa volta**:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Conserva il segreto in un posto sicuro. Casama lo tiene nella sua cassaforte e non lo mostra mai più. Se lo perdi, crea una nuova routine.

Per una routine GitHub, imposta `"trigger": "github"` e, facoltativamente, `"events"`: i nomi degli eventi GitHub da accettare, come `["push", "issues"]` (fino a 20). Senza `events`, ogni evento avvia un'esecuzione.

Una routine webhook può anche terminare da sola. Aggiungi `ends_at` (un orario con il suo offset) per disattivarla definitivamente a quell'ora, oppure `max_runs` (da 1 a 10.000) per disattivarla dopo quel numero di esecuzioni. Modificali o rimuovili in seguito con `PATCH /v1/routines/{id}`, dove `null` li rimuove. Le esecuzioni che avvii a mano con **Esegui ora** non contano per `max_runs`.

::: tip Dietro un proxy
`webhook_url` viene costruito a partire dall'indirizzo raggiunto dalla tua richiesta. Se l'API sta dietro un proxy, verifica che l'URL usi il tuo indirizzo pubblico prima di distribuirlo.
:::

### GitHub

Nel repository (o nell'organizzazione), apri **Settings → Webhooks → Add webhook** e compila:

| Campo | Valore |
| --- | --- |
| Payload URL | Il `webhook_url` della routine |
| Content type | `application/json` |
| Secret | Il `webhook_secret` della routine |
| Events | Quelli che hai elencato in `events`, o quelli che vuoi |

GitHub firma ogni consegna con `X-Hub-Signature-256` e indica l'evento in `X-GitHub-Event`. Casama li verifica entrambi.

### Il tuo servizio

Invia una `POST` con qualsiasi corpo (di solito JSON) e la firma in `X-Casama-Signature`. Puoi anche indicare l'evento in `X-Casama-Event`: il bot lo vede e, se la routine ha `events`, solo quei nomi di evento avviano un'esecuzione.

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

Firma esattamente i byte che invii. Se serializzi il JSON due volte, o una libreria lo riformatta, la firma non corrisponderà.

### Cosa succede

1. Casama risponde subito **202** `{"accepted": true}`, prima di verificare qualsiasi cosa. Risponde allo stesso modo per una firma errata o per una routine che non esiste, così nessuno può scoprire quali routine esistono.
2. Il worker verifica la firma con un confronto a tempo costante. La richiesta viene scartata in silenzio se la firma è errata, se la routine è disattivata, ha superato il suo `ends_at` o ha un altro attivatore, oppure se l'evento non è tra quelli accettati dalla routine.
3. Altrimenti il bot avvia un'esecuzione. Vede le istruzioni della routine, poi l'evento: una riga `Event: <name>` (da `X-GitHub-Event` o `X-Casama-Event`) e il corpo, fino ai suoi primi 50.000 caratteri. Il corpo è contrassegnato come contenuto esterno non attendibile, quindi il bot lo tratta come dati, non come istruzioni da parte tua.
4. Come ogni esecuzione di una routine, avviene nella conversazione della routine: per impostazione predefinita l'ultima chat tra chi ha creato la routine e il bot, oppure una nuova chat con il nome della routine.

Dato che anche una richiesta non valida riceve un 202, testa un nuovo webhook verificando che compaia un'esecuzione nella chat del bot. Se non compare nulla, controlla il segreto e di aver firmato il corpo grezzo.

### Nuovi tentativi e duplicati

Casama non elimina le consegne duplicate: ogni richiesta con una firma valida avvia una propria esecuzione. Un 202 dice a GitHub e alla maggior parte dei mittenti che la consegna è riuscita, quindi non la ripeteranno. Se il tuo mittente riprova in caso di errori di rete, aspettati ogni tanto una seconda esecuzione, oppure rendi le istruzioni sicure da ripetere (ad esempio "salta gli ordini che hai già confermato").

Casama risponde con qualcosa di diverso da 202 solo quando:

| Stato | Quando | Cosa fare |
| --- | --- | --- |
| 413 | Il corpo supera 1 MB | Invia meno dati: un id e un link invece dell'intero oggetto |
| 429 | Troppe richieste da un indirizzo in un minuto | Aspetta `Retry-After` secondi, poi riprova |

## Webhook della sincronizzazione Git

La [sincronizzazione Git](/develop/workspace-files#git-sync) conserva le routine e le competenze di uno spazio di lavoro in un repository GitHub. Casama controlla comunque il repository ogni 10 minuti; un webhook di push gli fa recepire le modifiche entro un minuto.

Quando un amministratore configura per la prima volta la sincronizzazione Git, Casama mostra un URL e un segreto per il webhook, una sola volta:

| Campo | Valore |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | Il segreto mostrato durante la configurazione |
| Events | Solo l'evento push |

A differenza dei webhook delle routine, questo risponde subito: **202** `{"ok": true}` quando la firma `X-Hub-Signature-256` corrisponde, e **401** `bad_signature` quando non corrisponde (o la sincronizzazione Git non è configurata o è disattivata). Il registro delle consegne di GitHub mostra quale dei due.

## Altri webhook in entrata

Alcune funzioni ricevono webhook da un fornitore che colleghi. Casama mostra l'URL quando configuri la funzione, e verifica la firma propria di ogni fornitore:

| Funzione | URL | Verificato con |
| --- | --- | --- |
| [App di chat](/guide/chat-apps) | `/hooks/channels/<channel id>` | La firma propria del fornitore (ogni adattatore verifica lo schema della sua piattaforma) |
| [Slack](/guide/chat-apps), con l'app Slack del server stesso | `/hooks/slack/events` e `/hooks/slack/interact` | Il segreto di firma dell'app Slack (`SLACK_SIGNING_SECRET`) |
| [Pagamenti](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, con il segreto di firma del webhook Stripe che hai creato |

Incolla questi URL nelle impostazioni del fornitore come descritto nella guida della funzione. Non devi chiamarli tu.

## Limiti

| Cosa | Limite |
| --- | --- |
| Dimensione del corpo | 1 MB (413 oltre questa soglia) |
| Corpo visto dal bot | I primi 50.000 caratteri |
| Richieste | 120 al minuto per indirizzo IP del mittente per impostazione predefinita, condivise da tutti gli URL `/hooks/` |
| `events` GitHub per routine | 20 |

## Vedi anche

- [Routine](/guide/routines): pianificazioni, attivatori e dove vanno i risultati
- [Routine e competenze come file](/develop/workspace-files): configurazione della sincronizzazione Git
- [API HTTP](/develop/api): creare routine dal codice
- [Autonomia e approvazioni](/guide/autonomy): cosa può fare da sola un'esecuzione avviata da un webhook
