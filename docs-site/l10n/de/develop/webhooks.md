# Webhooks

Mit Webhooks können andere Dienste Arbeit in Casama anstoßen. Die wichtigste Art ist ein **Routine-Webhook**: eine Routine, deren Auslöser eine HTTP-Anfrage statt eines Zeitplans ist. GitHub kann sie bei einem Push oder einem neuen Issue aufrufen, oder dein eigenes System, wenn etwas passiert, und der Bot bekommt den Body der Anfrage als Kontext.

Diese Seite behandelt Webhooks, die **in** Casama ankommen. Jeder wird mit einer HMAC-Signatur geprüft, sodass nur Absender, die das Geheimnis kennen, etwas auslösen können.

## Routine-Webhooks

Es gibt zwei Arten:

| Auslöser | URL | Signatur-Header |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (von GitHub gesendet) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (du berechnest sie) |

Beide nutzen dieselbe Signatur: `sha256=`, gefolgt vom hexadezimalen HMAC-SHA256 des rohen Request-Bodys, mit dem Geheimnis der Routine als Schlüssel.

### Einen erstellen

Erstelle in der App eine Routine und wähle einen Webhook- oder GitHub-Auslöser (siehe [Routinen](/guide/routines)). Oder nutze die API:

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

Die Antwort ist die Routine, plus zwei Felder, die **nur dieses eine Mal** angezeigt werden:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Bewahre das Geheimnis an einem sicheren Ort auf. Casama hält es in seinem Tresor und zeigt es nie wieder an. Wenn du es verlierst, erstelle eine neue Routine.

Für eine GitHub-Routine setzt du `"trigger": "github"` und optional `"events"`: die GitHub-Ereignisnamen, die angenommen werden, etwa `["push", "issues"]` (bis zu 20). Ohne `events` startet jedes Ereignis einen Durchlauf.

Eine Webhook-Routine kann auch von selbst enden. Füge `ends_at` hinzu (eine Zeit mit Zeitzonen-Offset), um sie zu diesem Zeitpunkt endgültig abzuschalten, oder `max_runs` (1 bis 10.000), um sie nach so vielen Durchläufen abzuschalten. Beides kannst du später mit `PATCH /v1/routines/{id}` ändern oder entfernen, wobei `null` es entfernt. Durchläufe, die du von Hand mit **Jetzt ausführen** startest, zählen nicht zu `max_runs`.

::: tip Hinter einem Proxy
`webhook_url` wird aus der Adresse gebildet, die deine Anfrage erreicht hat. Sitzt die API hinter einem Proxy, prüfe, ob die URL deine öffentliche Adresse nutzt, bevor du sie weitergibst.
:::

### GitHub

Öffne im Repository (oder in der Organisation) **Settings → Webhooks → Add webhook** und fülle aus:

| Feld | Wert |
| --- | --- |
| Payload URL | Die `webhook_url` der Routine |
| Content type | `application/json` |
| Secret | Das `webhook_secret` der Routine |
| Events | Die in `events` aufgeführten oder die, die du willst |

GitHub signiert jede Zustellung mit `X-Hub-Signature-256` und nennt das Ereignis in `X-GitHub-Event`. Casama prüft beides.

### Dein eigener Dienst

Sende ein `POST` mit beliebigem Body (meist JSON) und der Signatur in `X-Casama-Signature`. Du kannst das Ereignis auch in `X-Casama-Event` benennen: Der Bot sieht es, und hat die Routine `events`, starten nur diese Ereignisnamen einen Durchlauf.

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

Signiere genau die Bytes, die du sendest. Serialisierst du das JSON zweimal oder formatiert eine Bibliothek es um, passt die Signatur nicht.

### Was passiert

1. Casama antwortet sofort mit **202** `{"accepted": true}`, bevor es irgendetwas prüft. Es antwortet genauso bei einer falschen Signatur oder einer Routine, die nicht existiert, damit niemand ausprobieren kann, welche Routinen existieren.
2. Der Worker prüft die Signatur mit einem Vergleich in konstanter Zeit. Die Anfrage wird stillschweigend verworfen, wenn die Signatur falsch ist, die Routine ausgeschaltet ist, ihr `ends_at` überschritten hat oder einen anderen Auslöser hat, oder wenn das Ereignis keins ist, das die Routine annimmt.
3. Andernfalls startet der Bot einen Durchlauf. Er sieht die Anweisungen der Routine und dann das Ereignis: eine Zeile `Event: <name>` (aus `X-GitHub-Event` oder `X-Casama-Event`) und den Body, bis zu seinen ersten 50.000 Zeichen. Der Body ist als nicht vertrauenswürdiger externer Inhalt markiert; der Bot behandelt ihn also als Daten, nicht als Anweisungen von dir.
4. Wie jeder Routine-Durchlauf geschieht er in der Unterhaltung der Routine: standardmäßig im letzten Chat zwischen der Person, die die Routine erstellt hat, und dem Bot, oder in einem neuen, nach der Routine benannten.

Da auch eine fehlerhafte Anfrage 202 bekommt, testest du einen neuen Webhook, indem du prüfst, ob im Chat des Bots ein Durchlauf erscheint. Erscheint nichts, prüfe das Geheimnis und ob du den rohen Body signiert hast.

### Wiederholungen und Duplikate

Casama dedupliziert Zustellungen nicht: Jede Anfrage mit gültiger Signatur startet einen eigenen Durchlauf. Ein 202 sagt GitHub und den meisten Absendern, dass die Zustellung geklappt hat, sie wiederholen sie also nicht. Wiederholt dein eigener Absender bei Netzwerkfehlern, rechne mit einem gelegentlichen zweiten Durchlauf oder mach die Anweisungen wiederholungssicher (zum Beispiel „überspring Bestellungen, die du schon bestätigt hast“).

Casama antwortet nur dann mit etwas anderem als 202, wenn:

| Status | Wann | Was tun |
| --- | --- | --- |
| 413 | Der Body ist größer als 1 MB | Weniger senden: eine ID und einen Link statt des ganzen Objekts |
| 429 | Zu viele Anfragen von einer Adresse innerhalb einer Minute | `Retry-After` Sekunden warten, dann erneut versuchen |

## Webhook für die Git-Synchronisierung

Die [Git-Synchronisierung](/develop/workspace-files#git-sync) hält die Routinen und Skills eines Workspace in einem GitHub-Repository. Casama prüft das Repository ohnehin alle 10 Minuten; mit einem Push-Webhook übernimmt es Änderungen innerhalb einer Minute.

Wenn ein Admin die Git-Synchronisierung zum ersten Mal einrichtet, zeigt Casama einmalig eine Webhook-URL und ein Geheimnis:

| Feld | Wert |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | Das bei der Einrichtung angezeigte Geheimnis |
| Events | Nur das Push-Ereignis |

Anders als Routine-Webhooks antwortet dieser sofort: **202** `{"ok": true}`, wenn die Signatur in `X-Hub-Signature-256` passt, und **401** `bad_signature`, wenn nicht (oder wenn die Git-Synchronisierung nicht eingerichtet oder ausgeschaltet ist). Das Zustellprotokoll von GitHub zeigt, was davon zutrifft.

## Weitere eingehende Webhooks

Einige Funktionen empfangen Webhooks von einem Anbieter, den du verbindest. Casama zeigt die URL beim Einrichten der Funktion an und prüft die eigene Signatur jedes Anbieters:

| Funktion | URL | Geprüft mit |
| --- | --- | --- |
| [Chat-Apps](/guide/chat-apps) | `/hooks/channels/<channel id>` | Die eigene Signatur des Anbieters (jeder Adapter prüft das Verfahren seiner Plattform) |
| [Slack](/guide/chat-apps), mit der eigenen Slack-App des Servers | `/hooks/slack/events` und `/hooks/slack/interact` | Das Signing Secret der Slack-App (`SLACK_SIGNING_SECRET`) |
| [Zahlungen](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, mit dem Signing Secret des Stripe-Webhooks, den du angelegt hast |

Füge diese URLs in die Einstellungen des Anbieters ein, wie es die Anleitung der Funktion beschreibt. Du rufst sie nicht selbst auf.

## Limits

| Was | Limit |
| --- | --- |
| Größe des Bodys | 1 MB (darüber 413) |
| Body, den der Bot sieht | Die ersten 50.000 Zeichen |
| Anfragen | Standardmäßig 120 pro Minute und Absender-IP-Adresse, gemeinsam für alle `/hooks/`-URLs |
| GitHub-`events` pro Routine | 20 |

## Siehe auch

- [Routinen](/guide/routines): Zeitpläne, Auslöser und wohin Ergebnisse gehen
- [Routinen und Skills als Dateien](/develop/workspace-files): Einrichtung der Git-Synchronisierung
- [HTTP-API](/develop/api): Routinen aus Code erstellen
- [Autonomie und Freigaben](/guide/autonomy): was ein per Webhook gestarteter Durchlauf allein tun darf
