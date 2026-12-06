# Agent-to-agent (A2A)

[A2A](https://a2a-protocol.org) è un protocollo aperto con cui gli agenti IA si passano compiti a vicenda. Casama lo parla in entrambe le direzioni:

- **Pubblica un bot** perché agenti esterni (l'assistente di un'altra azienda, il tuo framework di agenti, uno script) possano affidargli compiti.
- **Chiama agenti esterni** da un bot, come uno strumento che usa al pari degli altri.

Casama implementa A2A versione 1.0 tramite il binding JSON-RPC: schede agente su `/.well-known/agent-card.json`, i metodi `SendMessage`, `GetTask`, `CancelTask` e `ListTasks`, e messaggi di testo. Streaming e notifiche push non sono ancora disponibili; la scheda agente lo indica.

## Pubblica un bot

La pubblicazione è disattivata finché non la attivi, in due passaggi:

1. **Attiva A2A per lo spazio di lavoro.** Un proprietario o un amministratore attiva **Agent-to-Agent (A2A)** nelle impostazioni dello spazio di lavoro, oppure imposta `a2a_enabled` con `PATCH /v1/orgs/{id}/settings`. Se in seguito lo disattivi, tutti i bot smettono di essere pubblicati.
2. **Pubblica il bot.** Chi gestisce il bot attiva **Pubblica come agente A2A** nelle sue impostazioni, oppure chiama l'API:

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

   Pubblicare mentre l'interruttore dello spazio di lavoro è spento risponde 409 `a2a_off`. `GET /v1/bots/{id}/a2a` legge lo stesso stato. Pubblicazioni e ritiri finiscono nel registro di audit.

### Crea una chiave API dello spazio di lavoro

Chi chiama si autentica con una **chiave API dello spazio di lavoro**, le stesse chiavi `ksk_...` usate dall'[endpoint MCP ospitato](/guide/mcp). Un proprietario o un amministratore ne crea una nelle impostazioni dello spazio di lavoro, in **Collega app IA**, oppure con l'API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

La `key` della risposta viene mostrata una sola volta. Revoca una chiave con `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Una chiave **agisce come la persona che l'ha creata**, solo in quello spazio di lavoro. Quindi un compito inviato con la chiave viene eseguito come un messaggio di quella persona: con le solite approvazioni, i budget e le regole d'azione del bot, registrato nel registro di audit, e solo sui bot che quella persona può usare. Una chiave smette di funzionare quando la sua persona lascia lo spazio di lavoro.

::: tip
Crea le chiavi da un account con accessi adatti a ciò che il chiamante deve raggiungere, e dai a ogni chiamante una chiave sua, così puoi revocarne una senza bloccare le altre.
:::

### La scheda agente

La scheda di un bot pubblicato è pubblica (non contiene nulla di segreto), quindi qualsiasi client A2A può trovarla:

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

La descrizione è l'inizio delle istruzioni del bot (fino a 500 caratteri), quindi scrivi le prime righe delle istruzioni pensando a chi legge da fuori. Un bot non pubblicato risponde 404.

## Invia un compito a un bot

Ogni chiamata è un `POST` JSON-RPC 2.0 a `/a2a/{bot id}` con la chiave come bearer token. L'intestazione `A2A-Version` è facoltativa; se la invii, deve essere `1` o `1.x`.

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

- Il messaggio richiede `role: "ROLE_USER"` e almeno una parte con `text`. Le parti di testo vengono unite; gli altri tipi di parti vengono ignorati.
- Il compito diventa un'esecuzione in una conversazione con il bot, creata dalla persona della chiave, quindi compare nell'app come qualsiasi altra chat.
- **Bloccante per impostazione predefinita.** La chiamata attende fino a 55 secondi che il bot finisca o abbia bisogno di un'approvazione. Se sta ancora lavorando, ricevi il compito nel suo stato attuale; interroga `GetTask`. Passa `"configuration": {"returnImmediately": true}` in `params` per riavere subito il compito.
- **Messaggi successivi.** Invia il `contextId` di un compito (deve essere un UUID) nel messaggio successivo per continuare la stessa conversazione, così il bot ricorda di cosa avete parlato. Oppure invia un `taskId` per continuare la conversazione di quel compito.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Il risultato è il compito. La risposta arriva come artifact chiamato `answer` e come messaggio di stato finale, quando lo stato è `TASK_STATE_COMPLETED`.

| Stato dell'esecuzione in Casama | Stato del compito |
| --- | --- |
| In coda | `TASK_STATE_SUBMITTED` |
| In esecuzione, in attesa di approvazione, in attesa che una persona prenda il controllo | `TASK_STATE_WORKING` |
| Completata | `TASK_STATE_COMPLETED` |
| Non riuscita | `TASK_STATE_FAILED` |
| Annullata | `TASK_STATE_CANCELED` |

Mentre il bot aspetta che il suo proprietario approvi un passaggio, lo stato resta `TASK_STATE_WORKING` con il messaggio di stato "Waiting for the bot's owner to approve a step." Le approvazioni avvengono in Casama, non tramite A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Annulla l'esecuzione e restituisce il compito come `TASK_STATE_CANCELED`. Un compito già terminato risponde con l'errore `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Restituisce `{"tasks": [...], "nextPageToken": ""}`: i compiti che la persona della tua chiave ha inviato a questo bot, dal più recente, facoltativamente solo quelli di un `contextId`. `pageSize` va da 1 a 100 (predefinito 50). Non ci sono altre pagine.

### Errori

Gli errori tornano come errori JSON-RPC:

| Codice | Stato HTTP | Significato |
| --- | --- | --- |
| `-32600` | 404 | Nessun bot pubblicato con quell'id |
| `-32600` | 401 | Chiave mancante, revocata o errata, oppure una chiave di un altro spazio di lavoro |
| `-32600` | 403 | La persona della chiave non può usare questo bot |
| `-32600` | 200 | Non è una richiesta JSON-RPC valida |
| `-32700` | 200 | Il corpo non è JSON |
| `-32601` | 200 | Metodo sconosciuto |
| `-32602` | 200 | Parametri errati, ad esempio un messaggio senza `ROLE_USER` o senza testo |
| `-32001` | 200 | Compito non trovato (o non tuo) |
| `-32002` | 200 | Il compito è già terminato e non può essere annullato |
| `-32009` | 200 | `A2A-Version` non supportata |
| `-32603` | 200 | Qualcosa non ha funzionato sul server |

## Chiama agenti esterni da un bot

Qualsiasi agente che pubblica una scheda agente A2A 1.0 con un'interfaccia JSON-RPC può diventare uno strumento per i tuoi bot, compresi i bot su un altro server Casama.

**Nell'app:** aggiungi una connessione di tipo **Agente IA (A2A)**, inserisci l'indirizzo dell'agente o l'URL della sua scheda agente, e il suo token di accesso se ne serve uno. Poi collega la connessione ai bot che devono usarla.

**Con l'API:** crea un'integrazione con `kind: "a2a"`, poi collegala a un bot:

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

| Campo | Significato |
| --- | --- |
| `name` | Lettere minuscole, cifre e `_`, a partire da una lettera, fino a 40 caratteri |
| `config.url` | L'indirizzo dell'agente (Casama aggiunge `/.well-known/agent-card.json`) o l'URL completo della sua scheda agente (che termina con `.json`) |
| `secret` | Facoltativo. Inviato come `Authorization: Bearer <secret>`. Conservato nella cassaforte, mai restituito. |

Solo proprietari e amministratori aggiungono integrazioni. Casama legge subito la scheda agente per verificare la connessione.

### Cosa riceve il bot

Uno strumento, `a2a.<name>.send`, descritto a partire dalla descrizione e dalle competenze della scheda agente, con questi input:

| Input | Significato |
| --- | --- |
| `task` | Cosa fare, con tutto ciò che serve all'agente (obbligatorio) |
| `context_id` | Continua una conversazione precedente con questo agente |
| `task_id` | Rispondi a un compito che ha chiesto altre informazioni |

Lo strumento invia il compito, poi lo controlla ogni 1,5 secondi finché non termina, non ha bisogno di input o non passano 10 minuti. Restituisce la risposta dell'agente (i suoi artifact, o il suo ultimo messaggio di stato) e il `context_id` per i messaggi successivi, e segnala quando l'agente ha bisogno di altre informazioni, non è riuscito o ha rifiutato.

Lo strumento è a **rischio medio**, quindi con l'autonomia predefinita il bot può chiedere prima di usarlo, ad esempio dopo aver letto contenuti non attendibili. Puoi cambiarne il rischio come per qualsiasi strumento di una connessione. Vedi [Autonomia e approvazioni](/guide/autonomy).

### Collega due server Casama

Per far usare a un bot su un server un bot su un altro:

1. Sull'altro server, pubblica il bot e crea una chiave API dello spazio di lavoro.
2. Sul tuo, aggiungi una connessione A2A con l'indirizzo del bot pubblicato (`https://other.example.com/a2a/<bot id>`) e la chiave come token di accesso.

Tra due persone che si fidano l'una dell'altra, i [bot collegati](/guide/bots-together#linked-bots) sono più semplici: ciascuna parte invita o accetta nell'app, senza pubblicazioni né chiavi. Anche un collegamento usa A2A dietro le quinte, con un token proprio per ogni collegamento invece di una chiave API dello spazio di lavoro, quindi un bot collegato risponde allo stesso indirizzo `/a2a/{bot id}`, che sia pubblicato o no.

## Limiti

| Cosa | Limite |
| --- | --- |
| Attesa di `SendMessage` | 55 secondi, poi interroga `GetTask` |
| Dimensione pagina di `ListTasks` | 100 (predefinito 50) |
| Descrizione della scheda | 500 caratteri |
| Attesa dello strumento per agenti esterni | 10 minuti |
| Descrizione dello strumento da una scheda | 1.024 caratteri |
| Parti del messaggio | Solo testo, in entrata e in uscita |

## Vedi anche

- [MCP ospitato](/guide/mcp): l'altro modo per usare i bot dall'esterno, con le stesse chiavi
- [Connessioni](/guide/connections): aggiungi e collega connessioni
- [Autonomia e approvazioni](/guide/autonomy)
- [Bot che lavorano insieme](/guide/bots-together)
- [API HTTP](/develop/api)
