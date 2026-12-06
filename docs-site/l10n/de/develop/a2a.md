# Agent-zu-Agent (A2A)

[A2A](https://a2a-protocol.org) ist ein offenes Protokoll, mit dem KI-Agenten einander Aufgaben übergeben. Casama spricht es in beide Richtungen:

- **Einen Bot veröffentlichen**, damit externe Agenten (der Assistent einer anderen Firma, dein eigenes Agent-Framework, ein Skript) ihm Aufgaben geben können.
- **Externe Agenten aufrufen** – aus einem Bot heraus, als Tool, das er wie jedes andere nutzt.

Casama implementiert A2A in Version 1.0 über das JSON-RPC-Binding: Agent-Cards unter `/.well-known/agent-card.json`, die Methoden `SendMessage`, `GetTask`, `CancelTask` und `ListTasks` sowie Textnachrichten. Streaming und Push-Benachrichtigungen gibt es noch nicht; die Agent-Card weist darauf hin.

## Einen Bot veröffentlichen

Veröffentlichen ist aus, bis du es einschaltest – in zwei Schritten:

1. **A2A für den Workspace einschalten.** Ein Inhaber oder Admin schaltet **Agent-zu-Agent (A2A)** in den Workspace-Einstellungen ein oder setzt `a2a_enabled` mit `PATCH /v1/orgs/{id}/settings`. Wird es später ausgeschaltet, ist kein Bot mehr veröffentlicht.
2. **Den Bot veröffentlichen.** Jemand, der den Bot verwaltet, schaltet in seinen Einstellungen **Als A2A-Agent veröffentlichen** ein oder ruft die API auf:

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

   Wer veröffentlicht, während der Workspace-Schalter aus ist, bekommt 409 `a2a_off`. `GET /v1/bots/{id}/a2a` liest denselben Status. Veröffentlichen und Zurückziehen werden im Audit-Log festgehalten.

### Workspace-API-Schlüssel erstellen

Aufrufer authentifizieren sich mit einem **Workspace-API-Schlüssel**, denselben `ksk_...`-Schlüsseln, die auch der [gehostete MCP-Endpunkt](/guide/mcp) nutzt. Ein Inhaber oder Admin erstellt einen in den Workspace-Einstellungen unter **KI-Apps verbinden** oder über die API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

Der `key` in der Antwort wird nur einmal angezeigt. Einen Schlüssel widerrufst du mit `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Ein Schlüssel **handelt als die Person, die ihn erstellt hat**, und zwar nur in diesem Workspace. Eine damit gesendete Aufgabe läuft also wie eine Nachricht dieser Person: mit den üblichen Freigaben, Budgets und Aktionsregeln des Bots, festgehalten im Audit-Log, und nur bei Bots, die diese Person nutzen kann. Ein Schlüssel funktioniert nicht mehr, sobald seine Person den Workspace verlässt.

::: tip
Erstelle Schlüssel mit einem Konto, dessen Zugriff zu dem passt, was der Aufrufer erreichen soll, und gib jedem Aufrufer einen eigenen Schlüssel, damit du einen widerrufen kannst, ohne die anderen kaputtzumachen.
:::

### Die Agent-Card

Die Card eines veröffentlichten Bots ist öffentlich (sie enthält nichts Geheimes), damit jeder A2A-Client sie finden kann:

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

Die Beschreibung ist der Anfang der Anweisungen des Bots (bis zu 500 Zeichen). Schreib die ersten Zeilen seiner Anweisungen also mit Blick auf externe Leser. Ein nicht veröffentlichter Bot antwortet mit 404.

## Einem Bot eine Aufgabe senden

Jeder Aufruf ist ein JSON-RPC-2.0-`POST` an `/a2a/{bot id}` mit dem Schlüssel als Bearer-Token. Der Header `A2A-Version` ist optional; wenn du ihn sendest, muss er `1` oder `1.x` sein.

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

- Die Nachricht braucht `role: "ROLE_USER"` und mindestens einen Teil mit `text`. Textteile werden zusammengefügt, andere Arten von Teilen ignoriert.
- Die Aufgabe wird zu einem Durchlauf in einer Unterhaltung mit dem Bot, angelegt von der Person des Schlüssels, und erscheint deshalb in der App wie jeder andere Chat.
- **Standardmäßig blockierend.** Der Aufruf wartet bis zu 55 Sekunden, bis der Bot fertig ist oder eine Freigabe braucht. Arbeitet er dann noch, bekommst du die Aufgabe im aktuellen Zustand; frag danach `GetTask` ab. Übergib `"configuration": {"returnImmediately": true}` in `params`, um die Aufgabe sofort zurückzubekommen.
- **Folgenachrichten.** Sende die `contextId` einer Aufgabe (sie muss eine UUID sein) in deiner nächsten Nachricht mit, um dieselbe Unterhaltung fortzusetzen, damit sich der Bot an das Besprochene erinnert. Oder sende eine `taskId`, um die Unterhaltung dieser Aufgabe fortzusetzen.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Das Ergebnis ist die Aufgabe. Die Antwort kommt als Artefakt namens `answer` und als letzte Statusnachricht, sobald der Zustand `TASK_STATE_COMPLETED` ist.

| Durchlaufstatus in Casama | Aufgabenzustand |
| --- | --- |
| In der Warteschlange | `TASK_STATE_SUBMITTED` |
| Läuft, wartet auf Freigabe, wartet darauf, dass eine Person übernimmt | `TASK_STATE_WORKING` |
| Abgeschlossen | `TASK_STATE_COMPLETED` |
| Fehlgeschlagen | `TASK_STATE_FAILED` |
| Abgebrochen | `TASK_STATE_CANCELED` |

Solange der Bot darauf wartet, dass sein Inhaber einen Schritt freigibt, bleibt der Zustand `TASK_STATE_WORKING` mit der Statusnachricht „Waiting for the bot's owner to approve a step.“ Freigaben passieren in Casama, nicht über A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Bricht den Durchlauf ab und gibt die Aufgabe als `TASK_STATE_CANCELED` zurück. Eine bereits beendete Aufgabe antwortet mit dem Fehler `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Gibt `{"tasks": [...], "nextPageToken": ""}` zurück: die Aufgaben, die die Person deines Schlüssels an diesen Bot gesendet hat, die neuesten zuerst, auf Wunsch nur die aus einer `contextId`. `pageSize` liegt zwischen 1 und 100 (Standard 50). Weitere Seiten gibt es nicht.

### Fehler

Fehler kommen als JSON-RPC-Fehler zurück:

| Code | HTTP-Status | Bedeutung |
| --- | --- | --- |
| `-32600` | 404 | Kein veröffentlichter Bot mit dieser ID |
| `-32600` | 401 | Fehlender, widerrufener oder falscher Schlüssel oder ein Schlüssel aus einem anderen Workspace |
| `-32600` | 403 | Die Person des Schlüssels kann diesen Bot nicht nutzen |
| `-32600` | 200 | Keine gültige JSON-RPC-Anfrage |
| `-32700` | 200 | Der Body ist kein JSON |
| `-32601` | 200 | Unbekannte Methode |
| `-32602` | 200 | Ungültige Parameter, etwa eine Nachricht ohne `ROLE_USER` oder ohne Text |
| `-32001` | 200 | Aufgabe nicht gefunden (oder nicht deine) |
| `-32002` | 200 | Die Aufgabe ist bereits beendet und kann nicht abgebrochen werden |
| `-32009` | 200 | Nicht unterstützte `A2A-Version` |
| `-32603` | 200 | Auf dem Server ist etwas fehlgeschlagen |

## Externe Agenten aus einem Bot aufrufen

Jeder Agent, der eine A2A-1.0-Agent-Card mit JSON-RPC-Schnittstelle veröffentlicht, kann ein Tool für deine Bots werden – auch Bots auf einem anderen Casama-Server.

**In der App:** Füge eine Verbindung vom Typ **KI-Agent (A2A)** hinzu und gib die Adresse des Agenten oder die URL seiner Agent-Card ein, dazu sein Zugriffstoken, falls er eins braucht. Hänge die Verbindung dann an die Bots, die sie nutzen sollen.

**Mit der API:** Erstelle eine Integration mit `kind: "a2a"` und hänge sie an einen Bot:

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

| Feld | Bedeutung |
| --- | --- |
| `name` | Kleinbuchstaben, Ziffern und `_`, beginnend mit einem Buchstaben, bis zu 40 Zeichen |
| `config.url` | Die Adresse des Agenten (Casama hängt `/.well-known/agent-card.json` an) oder die vollständige URL seiner Agent-Card (endet auf `.json`) |
| `secret` | Optional. Wird als `Authorization: Bearer <secret>` gesendet. Im Tresor gespeichert, nie zurückgegeben. |

Nur Inhaber und Admins fügen Integrationen hinzu. Casama liest die Agent-Card sofort, um die Verbindung zu prüfen.

### Was der Bot bekommt

Ein Tool, `a2a.<name>.send`, beschrieben anhand der Beschreibung und der Skills aus der Agent-Card, mit diesen Eingaben:

| Eingabe | Bedeutung |
| --- | --- |
| `task` | Was zu tun ist, mit allem, was der Agent braucht (Pflicht) |
| `context_id` | Eine frühere Unterhaltung mit diesem Agenten fortsetzen |
| `task_id` | Eine Aufgabe beantworten, die nach weiteren Angaben gefragt hat |

Das Tool sendet die Aufgabe und prüft sie dann alle 1,5 Sekunden, bis sie fertig ist, Eingaben braucht oder 10 Minuten vergangen sind. Es gibt die Antwort des Agenten zurück (seine Artefakte oder seine letzte Statusnachricht) und die `context_id` für Folgenachrichten, und es meldet, wenn der Agent weitere Angaben braucht, fehlgeschlagen ist oder abgelehnt hat.

Das Tool hat **mittleres Risiko**. Mit der Standard-Autonomie fragt der Bot also unter Umständen nach, bevor er es nutzt, zum Beispiel nachdem er nicht vertrauenswürdige Inhalte gelesen hat. Das Risiko kannst du wie bei jedem Tool einer Verbindung ändern. Siehe [Autonomie und Freigaben](/guide/autonomy).

### Zwei Casama-Server verbinden

So nutzt ein Bot auf einem Server einen Bot auf einem anderen:

1. Veröffentliche auf dem anderen Server den Bot und erstelle einen Workspace-API-Schlüssel.
2. Füge auf deinem Server eine A2A-Verbindung mit der Adresse des veröffentlichten Bots (`https://other.example.com/a2a/<bot id>`) und dem Schlüssel als Zugriffstoken hinzu.

Für zwei Personen, die einander vertrauen, sind [verknüpfte Bots](/guide/bots-together#linked-bots) einfacher: Jede Seite lädt in der App ein oder nimmt an, ohne Veröffentlichen und ohne Schlüssel. Auch eine Verknüpfung spricht unter der Haube A2A, mit einem eigenen Token pro Verknüpfung statt eines Workspace-API-Schlüssels. Ein verknüpfter Bot antwortet deshalb unter derselben Adresse `/a2a/{bot id}`, egal ob er veröffentlicht ist oder nicht.

## Limits

| Was | Limit |
| --- | --- |
| Wartezeit bei `SendMessage` | 55 Sekunden, danach `GetTask` abfragen |
| Seitengröße bei `ListTasks` | 100 (Standard 50) |
| Beschreibung in der Card | 500 Zeichen |
| Wartezeit des Tools für externe Agenten | 10 Minuten |
| Tool-Beschreibung aus einer Card | 1.024 Zeichen |
| Nachrichtenteile | Nur Text, in beide Richtungen |

## Siehe auch

- [Gehostetes MCP](/guide/mcp): der andere Weg, Bots von außen zu nutzen, mit denselben Schlüsseln
- [Verbindungen](/guide/connections): Verbindungen hinzufügen und anhängen
- [Autonomie und Freigaben](/guide/autonomy)
- [Bots, die zusammenarbeiten](/guide/bots-together)
- [HTTP-API](/develop/api)
