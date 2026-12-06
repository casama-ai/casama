# API HTTP

Tutto ciò che fanno le app di Casama passa da un'unica API HTTP, e puoi chiamarla anche tu: da uno script di shell, da un servizio backend o dalla tua app. Questa pagina spiega cosa hanno in comune tutte le richieste (autenticazione, errori, limiti di frequenza, idempotenza) e come seguire in diretta il lavoro di un bot. Per ogni endpoint e schema, vedi il [riferimento dell'API](/api/).

Le route sono definite una sola volta, come schemi Zod in `packages/contracts`, e il documento OpenAPI viene generato da questi. Così il riferimento, il client Dart e il server non possono andare fuori sincrono.

## URL di base e versioni

Usa l'indirizzo API del tuo server, ad esempio `https://casama.example.com`. Tutte le route stanno sotto `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Percorso | Cos'è |
| --- | --- |
| `/v1/...` | L'API |
| `/openapi.json` | Il documento OpenAPI 3.1 di questo server |
| `/docs` | Un riferimento interattivo generato da quel documento |
| `/healthz` | `{"status":"ok"}` finché il processo è attivo |
| `/readyz` | 200 quando il database e le altre dipendenze rispondono, 503 quando non rispondono |

Il prefisso `/v1` cambia solo per modifiche incompatibili. Dentro `/v1` possono comparire in qualsiasi momento nuovi campi, endpoint e tipi di evento, quindi ignora i campi che non conosci. La versione del server è in `api_version` di `GET /v1/config` e in `info.version` di `/openapi.json`.

## Configurazione pubblica

`GET /v1/config` non richiede l'accesso. Dice a un client tutto ciò che gli serve oltre all'indirizzo dell'API:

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

| Campo | Significato |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Dove e come accedere (vedi sotto) |
| `billing_enabled` | Se su questo server valgono piani e paywall |
| `default_models` | L'id del modello predefinito per ogni fornitore di modelli |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` o `max` |
| `signup_proofs` | Le prove che un nuovo account deve presentare, se ce ne sono: `app_check`, `pow` |
| `chatgpt_sign_in` | Se qui le persone possono collegare un piano ChatGPT |
| `wallpapers_enabled` | Se è disponibile la ricerca di foto per gli sfondi |
| `trace_url_template` | Dove si apre la traccia di un'esecuzione, con `{trace_id}` all'interno, oppure `null` |
| `server_voice` | Le funzioni vocali coperte dalle chiavi del server stesso: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Gli id client Google accettati da Auth, per la schermata di accesso di Google nelle app |
| `sign_in_codes` | Se questo server crea codici da scansionare per accedere (vedi sotto) |
| `signups_open` | `false` quando qui non si possono creare nuovi account, quindi un client dovrebbe offrire solo l'accesso |
| `signups_by_invitation` | Se i nuovi account sono riservati agli indirizzi email invitati da qualcuno su questo server. È `true` anche mentre il filtro di iscrizione di Casama Cloud è attivo |
| `signup_gate` | Solo mentre il filtro di Casama Cloud è attivo: `{ "mode": "invite_only", "waitlist_url": "…" }`. Altrimenti assente |

I campi dopo `default_reasoning_effort` sono facoltativi e su alcuni server possono mancare.

## Autenticazione

L'API accetta un **token di accesso Supabase** (un JWT) come bearer token:

```http
Authorization: Bearer eyJhbGciOi...
```

Lo ottieni accedendo al server Supabase Auth indicato in `/v1/config`. Casama non ha un proprio endpoint di accesso; verifica la firma del token e richiede `aud=authenticated` e `role=authenticated`.

### Accedi con email e password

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

La risposta contiene `access_token`, `refresh_token` ed `expires_in` (secondi). Invia il token di accesso a Casama. Prima che scada, scambia il refresh token con una nuova coppia:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Sono endpoint standard di Supabase Auth, quindi funziona anche qualsiasi libreria client di Supabase. L'[SDK Dart](/develop/sdk) e la [CLI](/develop/cli) gestiscono per te accesso e rinnovo, compresi i codici magic link e l'accesso in due passaggi.

::: tip Accesso in due passaggi
Uno spazio di lavoro può richiedere l'accesso in due passaggi ai suoi proprietari e amministratori. Un token ottenuto accedendo solo con la password funziona ancora per tutto il resto, ma le azioni di amministrazione in quello spazio di lavoro rispondono 403 con il codice `mfa_required` finché non verifichi un secondo fattore (una sessione `aal2`).
:::

### E le chiavi API dello spazio di lavoro?

Le chiavi API dello spazio di lavoro (`ksk_...`, create dagli amministratori nelle impostazioni dello spazio di lavoro) non funzionano su `/v1`. Servono per l'[endpoint MCP ospitato](/guide/mcp) e per le chiamate [agent-to-agent](/develop/a2a). Per gli script che chiamano l'API REST, accedi come persona (un account dedicato va benissimo) e rinnova il token come mostrato sopra.

### Endpoint senza token

Alcuni endpoint non richiedono un bearer token:

- `GET /v1/config`, `GET /v1/app-config` (le [impostazioni remote dell'app](/self-hosting/operations#remote-app-settings) del proprietario) e `GET /v1/signup/challenge`
- `GET /v1/join/preview` e `GET /v1/referral/preview`, che mostrano cosa apre un invito prima che tu ti unisca
- le [route della lista d'attesa](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, che scambia un codice di accesso scansionato con un token di accesso monouso
- `/healthz` e `/readyz`
- i [webhook](/develop/webhooks) in entrata sotto `/hooks/`, che invece verificano una firma

Due endpoint WebSocket usano token propri invece di un bearer token: la vista dal vivo di un computer (`GET /v1/computers/{id}/stream`, con il token di `POST /v1/computers/{id}/stream-session`) e la connessione del computer dell'app desktop (`GET /v1/local-computer/connect`).

### Accedi su un altro dispositivo con un codice

Quando `sign_in_codes` è `true` in `/v1/config`, un client che ha effettuato l'accesso può creare un codice monouso con `POST /v1/auth/pairing-codes` e mostrarlo come codice QR. L'altro dispositivo invia il codice scansionato a `POST /v1/auth/pairing-codes/redeem` e riceve in cambio un token di accesso monouso. Le app lo usano per far accedere un telefono a un server raggiunto tramite [Casama Link](/guide/casama-link).

## La lista d'attesa (Casama Cloud)

Casama Cloud può accettare nuovi account solo su invito. Le route qui sotto esistono solo lì. Un server senza lista d'attesa, ad esempio uno self-hosted, risponde a ciascuna con 404 `waitlist_off`. Mentre il filtro è attivo, `GET /v1/config` riporta `signup_gate` e `signups_by_invitation: true`.

Senza accesso. Le prime due richiedono un puzzle di iscrizione risolto (vedi `GET /v1/signup/challenge`):

| Route | Cosa fa | Errori |
| --- | --- | --- |
| `POST /v1/waitlist` | Aggiunge un indirizzo email alla lista d'attesa. Non invia email. Risponde allo stesso modo per ogni indirizzo | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Riscatta un codice di invito per un indirizzo email, che poi può iscriversi con qualsiasi metodo di accesso. Accetta `email`, oppure un ID token di Apple o Google (vedi sotto) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503 quando non è possibile recuperare le chiavi di Apple o Google |
| `GET /v1/invites/preview?code=` | Dice cos'è un codice di invito e se ha ancora inviti disponibili | 404, 429 |
| `POST /v1/waitlist/leave` | Toglie un indirizzo dalla lista d'attesa, con il token della sua email “Ci sei” | 400, 404, 429 |

Un codice è il codice di 6 caratteri di un membro, un codice campagna, il codice monouso di un'email “Ci sei” (`XXXX-XXXX`, valido per un altro indirizzo) o un link di invito. `kind` nella risposta è `personal`, `campaign` o `one_time`.

**Con un ID token.** Per Accedi con Apple e la schermata di accesso di Google, invia l'ID token al posto di `email`, e l'indirizzo che contiene viene ammesso. È così che un indirizzo “Nascondi la mia email” di Apple riceve un invito. Poi accedi con lo stesso token.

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

Il server verifica la firma del token con le chiavi pubblicate da Apple o Google, l'emittente, la scadenza e il destinatario (uno degli id client accettati da Auth: `APPLE_SIGNIN_APP_ID` e `APPLE_SIGNIN_SERVICES_ID` per Apple, `GOOGLE_AUTH_CLIENT_ID` per Google). Quando il token contiene un claim `nonce`, invia il nonce grezzo come `token_nonce`: il claim deve essere il suo SHA-256 in esadecimale, come lo verifica Auth. Un indirizzo Google deve essere verificato.

**All'iscrizione.** Un'iscrizione può portare il codice nei metadati utente, e l'hook di iscrizione lo riscatta subito per l'indirizzo dell'iscrizione, allo stesso modo. Con supabase-js o supabase_flutter è `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Un codice esaurito mette l'indirizzo in lista d'attesa e l'iscrizione viene rifiutata con la frase solita. Un'iscrizione via email richiede comunque il suo `signup_proof`, e la prova viene verificata prima di usare il codice.

Solo proprietari dell'istanza:

| Route | Cosa fa | Errori |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Numeri, il filtro, l'ultimo giorno del lotto giornaliero (`stats.last_batch`) e una pagina di voci | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Ammette le voci scelte, o le prossime N. Vengono ammesse man mano che partono le loro email “Ci sei”, mai più del numero del giorno | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Ammette indirizzi a mano | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Rimuove una voce. Un indirizzo rimosso non può più iscriversi | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Legge il filtro di iscrizione | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Attiva o disattiva il filtro e ne imposta l'orario di apertura e i numeri. I campi omessi mantengono il loro valore. Ha effetto entro 15 secondi | 400, 401, 403, 404 |

**Il lotto giornaliero.** Con `daily_admit` maggiore di 0, una volta al giorno a partire da `batch_hour_utc` (UTC, predefinito 15) il worker sceglie fino a `daily_admit` persone dalla lista d'attesa, mai più di quante ne consentano le email “Ci sei” del giorno (`daily_emails_max`). Salta il giorno e invia una notifica ai proprietari dell'istanza quando il giorno prima è stato intenso: al picco i computer hanno usato 7/9 della memoria riservata a loro (`COMPUTER_HOST_MEMORY_GB`), oppure la spesa in modelli sulla chiave di Casama ha superato il 60% di `OPENROUTER_DAILY_CAP_USD` (predefinito 50). I proprietari possono comunque ammettere persone a mano. | `GET /v1/admin/invite-campaigns` | Elenca i codici di invito delle campagne | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Crea un codice campagna con un totale | 400 `bad_code`, 401, 403, 404, 409 quando il codice esiste | | `PATCH /v1/admin/invite-campaigns/{code}` | Cambia il totale, le date o il nome di un codice, oppure lo disattiva | 400, 401, 403, 404 |

## Errori

Gli errori usano i problem details di [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), con il content type `application/problem+json` e un `code` stabile su cui puoi basarti:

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

| Campo | Significato |
| --- | --- |
| `code` | Stabile, leggibile dalle macchine. Basati su questo, non su `title` o `detail`. |
| `status` | Lo stato HTTP, ripetuto |
| `title` | Il nome standard dello stato |
| `detail` | Una frase per le persone. Può cambiare. |
| `instance` | Il percorso della richiesta |
| `errors` | Per `validation_failed`: una voce per ogni campo errato, con il suo `path` puntato |

Codici comuni:

| Stato | Codice | Quando |
| --- | --- | --- |
| 400 | `validation_failed` | Il corpo, la query o il percorso non corrispondono allo schema |
| 401 | `unauthorized` | Nessun bearer token su una route che lo richiede |
| 401 | `invalid_token` | Il token è malformato, scaduto o non è un token utente |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | È stato raggiunto un limite del piano (solo con la fatturazione attiva) |
| 402 | `out_of_credits` | Lo spazio di lavoro ha finito i crediti, quindi un computer non si avvia (solo con la fatturazione attiva) |
| 403 | `forbidden` | Hai effettuato l'accesso ma non puoi fare questa operazione |
| 403 | `mfa_required` | Per questo lo spazio di lavoro richiede l'accesso in due passaggi |
| 403 | `email_unverified` | Conferma il tuo indirizzo email prima di avviare un computer |
| 403 | `workspace_suspended` | Il proprietario dell'istanza ha sospeso questo spazio di lavoro |
| 403 | `computer_forbidden` | I file di un computer personale sono solo per il suo proprietario e per i bot a cui ha dato il permesso |
| 404 | `not_found` | Route inesistente |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | L'elemento non esiste o non puoi vederlo |
| 409 | `run_finished` | Hai provato ad annullare un'esecuzione già terminata |
| 409 | `device_offline` | L'app desktop di un computer personale non è connessa |
| 409 | `chat_private` | Una chat che contiene dati personali di un dispositivo non può essere condivisa pubblicamente |
| 422 | `idempotency_key_reused` | La `Idempotency-Key` è stata usata per una richiesta diversa |
| 429 | `rate_limited` | Troppe richieste; vedi `Retry-After` |
| 429 | `too_many_links` | Lo spazio di lavoro ha raggiunto il numero giornaliero di link pubblici della Libreria |
| 500 | `internal_error` | Un bug del server. Riprova più tardi; il server l'ha registrato. |
| 503 | `computer_unavailable` | Non è stato possibile raggiungere il computer del bot (in arresto, in riattivazione o in riavvio). Riprova tra poco. |
| 503 | `capacity_full` | Al momento il server non ha spazio per avviare un altro computer. Riprova tra qualche minuto. |

Ogni risposta ha un'intestazione `x-request-id`. Invia il tuo `x-request-id` per collegare una richiesta ai tuoi log, e includilo quando segnali un problema.

## Limiti di frequenza

Le richieste a `/v1/*` e `/hooks/*` sono limitate al minuto, per utente che ha effettuato l'accesso (o per indirizzo IP del client in assenza di token). Il valore predefinito è 120 richieste al minuto; chi fa self-hosting lo cambia con `RATE_LIMIT_PER_MINUTE`.

Oltre il limite, l'API risponde 429 con il codice `rate_limited` e un'intestazione `Retry-After` in secondi. Aspetta quel tempo, poi riprova.

La finestra è un minuto fisso tenuto nella memoria del processo dell'API, quindi un server che esegue più processi dell'API li conta separatamente. I percorsi di [Casama Link](/guide/casama-link) sotto `/link/`, chiamati dai server self-hosted, hanno un limite dieci volte più alto.

## Chiavi di idempotenza

Gli errori di rete capitano. Per ripetere una `POST`, `PUT`, `PATCH` o `DELETE` senza eseguirla due volte, invia un'intestazione `Idempotency-Key` con un valore che generi una sola volta per azione (un UUID va benissimo):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- La prima risposta che non è un errore del server (stato inferiore a 500) viene memorizzata, e un nuovo tentativo con la stessa chiave riceve lo stesso stato e lo stesso corpo, con l'intestazione `idempotent-replayed: true`.
- Le chiavi appartengono all'utente che ha effettuato l'accesso e vengono conservate per 24 ore.
- Riutilizzare una chiave per un metodo o un percorso diverso risponde 422 `idempotency_key_reused`.
- Le chiavi arrivano fino a 255 caratteri; una più lunga risponde 400 `validation_failed`. Le richieste senza token e le richieste `GET` ignorano l'intestazione.

## Elenchi e paginazione

La maggior parte degli endpoint di elenco restituisce in un'unica risposta tutto ciò che puoi vedere, racchiuso in un oggetto:

```json
{ "items": [ { "id": "..." } ] }
```

Alcuni elenchi sono paginati, ciascuno nel modo più adatto:

| Elenco | Come paginare |
| --- | --- |
| Eventi di un'esecuzione (`GET /v1/runs/{id}/events`) | Per numero di sequenza: `after_seq` e `limit` (vedi [sotto](#read-events-after-the-fact)) |
| La Libreria (`GET /v1/creations`) | Per cursore: ripassa il `next_cursor` della risposta come `cursor` finché non è `null` |
| I messaggi di una chat (`GET /v1/conversations/{id}/thread`) | Senza `limit`, l'intero ramo. Con `limit` (fino a 500), i messaggi più recenti; aggiungi `before=<message id>` per la pagina precedente |

Il [riferimento dell'API](/api/) elenca i parametri di ogni endpoint.

## Esecuzioni ed eventi in diretta

Quando invii un messaggio, il bot avvia un'**esecuzione**: un singolo lavoro, dalla lettura del tuo messaggio alla risposta finale. Ogni passaggio di un'esecuzione è un **evento**, memorizzato in ordine. Puoi leggerli a cose fatte, oppure riceverli in streaming mentre l'esecuzione lavora.

### La busta dell'evento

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

| Campo | Significato |
| --- | --- |
| `v` | Versione del protocollo, attualmente `1` |
| `run_id`, `bot_id` | Quale esecuzione, quale bot |
| `seq` | 1, 2, 3, ... per esecuzione, senza buchi |
| `ts` | Quando è successo |
| `type` | Il tipo di evento |
| `payload` | Dipende da `type` |

Ignora i tipi di evento che non conosci: ne vengono aggiunti di nuovi senza cambiare versione.

### Tipi di evento

Quelli che interessano alla maggior parte dei client:

| Tipo | Payload | Significato |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | L'esecuzione è iniziata |
| `message.delta` | `message_id`, `text` | Un pezzo della risposta del bot; accoda `text` |
| `message.completed` | `message_id`, `content` | La risposta è completa; `content` è l'elenco completo delle parti |
| `tool.started` | `call_id`, `tool`, `args_redacted` | Il bot ha iniziato a usare uno strumento |
| `tool.output` | `call_id`, `chunk` | Output di uno strumento in esecuzione, ad esempio un comando di shell |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | Lo strumento ha finito |
| `tool.failed` | `call_id`, `error_code`, `message` | Lo strumento non è riuscito; di solito l'esecuzione continua |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | Il bot aspetta che qualcuno approvi un passaggio |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` o `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Totali progressivi dell'esecuzione |
| `notice` | `code`, `message` | Qualcosa che la persona dovrebbe sapere sull'esecuzione |
| `run.completed` | `final_message_id` | Terminata. L'ultimo evento. |
| `run.failed` | `error_code`, `message` | Non riuscita. L'ultimo evento. |
| `run.cancelled` | `cancelled_by` | Annullata. L'ultimo evento. |

Altri che potresti vedere: `secret.requested` e `secret.resolved` (il bot ha chiesto un segreto), `takeover.requested` e `takeover.resolved` (il bot ha chiesto a una persona di prendere il controllo del suo computer), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` e `subrun.completed` (lavoro affidato a un aiutante), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (un server sul computer della persona ha bisogno che acceda), `mcp.question` e `mcp.question_resolved` (un server MCP collegato ha chiesto qualcosa alla persona; rispondi con `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (una scheda interattiva nella chat) e `screen.pointer` (dove, sullo schermo del proprio computer, il bot sta per cliccare o scrivere: `x` e `y` in un'immagine di `width` per `height`, inviato subito prima del passaggio, per disegnare un cursore sullo schermo). Il [riferimento dell'API](/api/) riporta ogni payload come schema (`RunEvent`).

### Leggere gli eventi a cose fatte

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (predefinito 0) restituisce gli eventi con un `seq` più alto. `limit` va da 1 a 1000 (predefinito 500). Per paginare, richiama con `after_seq` impostato sull'ultimo `seq` ricevuto. `run_status` è lo stato attuale dell'esecuzione: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` o `cancelled`.

### Ricevere gli eventi in diretta (SSE)

Invia `Accept: text/event-stream` allo stesso endpoint per ricevere uno stream di [server-sent event](https://html.spec.whatwg.org/multipage/server-sent-events.html):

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

- Lo stream invia prima tutti gli eventi memorizzati dopo `after_seq`, poi gli eventi in diretta man mano che accadono.
- Ogni `run_event` ha come `id` SSE il `seq` dell'evento.
- Quando non succede nulla, arriva un evento `ping` ogni 15 secondi. Ignoralo.
- Il server chiude lo stream dopo `run.completed`, `run.failed` o `run.cancelled`. Se l'esecuzione era già terminata, ricevi gli eventi memorizzati e poi lo stream si chiude.

**Riconnessione.** Se la connessione cade, riconnettiti con l'intestazione `Last-Event-ID` impostata sull'ultimo `seq` elaborato (oppure `?after_seq=`). Ricevi esattamente gli eventi che ti sei perso. Gli eventi vengono memorizzati prima di essere inviati, quindi se tieni traccia di `seq` non si perde nulla e niente viene inviato due volte. `watchRun` dell'SDK Dart lo fa per te, con backoff.

::: details App: Supabase Realtime
L'app Casama riceve invece gli eventi in diretta tramite Supabase Realtime (topic privato `run:<run id>`) e colma eventuali buchi con `GET /v1/runs/{id}/events?after_seq=`. Per script e server, SSE è la scelta più semplice.
:::

### Approvazioni

Quando un'esecuzione è in attesa su un evento `approval.requested`, una persona con accesso la approva o la rifiuta:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` è `approved` o `denied`; aggiungi `"always_allow": true` per non chiedere più per questo strumento con questo bot. Un rifiuto fa fallire solo quel passaggio, e il bot va avanti. Le approvazioni del bot di amministrazione (strumenti chiamati `admin.*`) richiedono una normale sessione di un proprietario dell'istanza e non possono essere consentite sempre ([il bot di amministrazione](/guide/workspaces#the-admin-bot)); `GET` e `PUT /v1/admin/admin-bot` leggono e impostano quale bot sia. `GET /v1/approvals?org_id=...&status=pending` elenca ciò che è in attesa. Vedi [Autonomia e approvazioni](/guide/autonomy) per capire come il rischio decide cosa chiede conferma.

### Annullare un'esecuzione

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

L'API risponde 202 con l'esecuzione, e il worker la ferma (insieme alle esecuzioni di aiuto che ha avviato) entro circa due secondi. L'esecuzione termina poi con un evento `run.cancelled`. Annullare un'esecuzione già terminata risponde 409 `run_finished`.

## La Libreria

Tutto ciò che i bot creano e che puoi riaprire (pagine, immagini, video, suoni, documenti e file conservati) è una **creazione**, elencata nella Libreria. Elenca le creazioni di uno spazio di lavoro, dalla più recente:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Filtra con `kind` (`page`, `image`, `video`, `audio`, `document` o `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` o un termine di ricerca in `q`. `sort=opened` elenca ciò che hai aperto più di recente. `limit` va da 1 a 100 (predefinito 40).

Leggine una con `GET /v1/creations/{id}`. I suoi byte arrivano da `GET /v1/creations/{id}/content` (immagini, video e suoni; supporta un intervallo di byte), l'immagine della scheda da `/cover` quando `has_cover` è true, e il PDF di un documento da `/preview` quando `has_preview` è true.

Cambia chi può vederla con `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` è `private`, `workspace` (tutti i membri) o `public` (chiunque abbia il link). Il link pubblico è in `public_url` solo in questa risposta; renderla di nuovo pubblica crea un nuovo link e quello vecchio smette di funzionare. Lo stesso `PATCH` la rinomina (`title`), la fissa (`pinned`) o la archivia in un progetto (`project_id`). `DELETE` la nasconde subito, e `POST /v1/creations/{id}/restore` la ripristina entro 30 giorni.

Un link pubblico apre un visualizzatore di sola lettura sull'indirizzo delle pagine del server, senza script. Immagini, video, suoni e PDF si vedono nella pagina; qualsiasi altro file viene invece scaricato.

## Esportare o condividere una chat

Scarica una chat in Markdown (il formato predefinito) o in JSON. Contiene solo ciò che puoi vedere:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Crea un link pubblico di sola lettura:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Solo chi ha avviato la chat, o chi gestisce il suo bot, può condividerla. Condividere di nuovo crea un nuovo link; `{"public": false}` disattiva il link e restituisce `{"url": null}`. Una chat che contiene dati personali di un dispositivo risponde 409 `chat_private`.

## Reazioni

Reagisci a un messaggio con un'emoji, come fa l'app. Una reazione per persona per messaggio: un'altra emoji sostituisce la tua.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` sullo stesso percorso ritira la tua. `GET …/messages/$MESSAGE/reactions` elenca tutte le reazioni con il nome e l'immagine della persona o del bot. Ogni messaggio in `GET /v1/conversations/{id}/thread` riporta le sue `reactions`, raggruppate per emoji, dalla più frequente; `users` contiene le prime 20 persone.

Una reazione non avvia mai un'esecuzione; il bot la vede la prossima volta che lavora nella chat. Errori: 400 `invalid_emoji` quando il testo non è esattamente un'emoji, 400 `not_reactable` per i passaggi degli strumenti e altri messaggi che le persone non leggono, 404 `message_not_found` e 429 `rate_limited` oltre le 60 modifiche al minuto. Le app che seguono una chat ricevono un broadcast `message_reaction` sul suo topic Realtime.

## Orientarsi

Il [riferimento dell'API](/api/) raggruppa gli endpoint per tag. I gruppi principali:

| Area | Percorsi |
| --- | --- |
| Spazi di lavoro, membri, inviti, impostazioni | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| I bot e la loro memoria | `/v1/bots`, `/v1/bots/{id}/...` |
| Chat ed esecuzioni | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Routine, ticket, monitoraggi | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Computer | `/v1/computers`, `/v1/local-devices` |
| La Libreria e le pagine | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Connessioni e chiavi dei modelli | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Competenze e plugin | `/v1/skills`, `/v1/plugins` |
| Utilizzo e fatturazione | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Proprietario dell'istanza | `/v1/admin/...` |

## Esempio guidato: chattare con un bot dalla shell

Qui mettiamo tutto insieme con `curl` e `jq`. Ti servono un account sul server e un bot che puoi usare.

**1. Accedi.**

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

**2. Trova il tuo spazio di lavoro e il tuo bot.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Avvia una conversazione.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Invia un messaggio.** L'API risponde 202 con l'esecuzione che ha avviato.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

La risposta contiene anche `message_id` e `conversation_id`. Se il bot stava già lavorando in questa conversazione, `joined` è `true` e `run_id` è quell'esecuzione: legge il tuo messaggio prima del passaggio successivo.

**5. Segui l'esecuzione in streaming** e stampa la risposta man mano che arriva:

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

**6. Controlla il risultato.** `GET /v1/runs/{id}` restituisce lo stato dell'esecuzione, i token, il costo ed eventuali errori; `GET /v1/conversations/{id}/thread` restituisce i messaggi della conversazione, dal più vecchio.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Limiti

| Cosa | Limite |
| --- | --- |
| Richieste | 120 al minuto per utente o indirizzo IP per impostazione predefinita (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 caratteri; conservata 24 ore |
| `text` del messaggio | 100.000 caratteri |
| Allegati per messaggio | 10 |
| Eventi di esecuzione per pagina | 1.000 (predefinito 500) |
| Elementi della Libreria per pagina | 100 (predefinito 40) |
| Messaggi di chat per pagina | 500 |
| Nuovi link pubblici della Libreria | 20 per spazio di lavoro al giorno |
| Bot in una chat di gruppo | 10 |

## Vedi anche

- [Riferimento dell'API](/api/): ogni endpoint e schema
- [SDK Dart](/develop/sdk): un client tipizzato con accesso e `watchRun`
- [CLI](/develop/cli): la stessa API dal terminale
- [Webhook](/develop/webhooks): avvia routine da altri servizi
- [Agent-to-agent (A2A)](/develop/a2a): chiama i bot con le chiavi API dello spazio di lavoro
- [MCP ospitato](/guide/mcp): usa i bot dalle app IA
