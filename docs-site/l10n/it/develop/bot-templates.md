# Formato dei modelli di bot

Un modello di bot è un unico file JSON che descrive un bot che le persone possono importare: le sue istruzioni, competenze, routine e i servizi con cui lavora. Non contiene mai chiavi, segreti o chat, quindi si può condividere pubblicamente senza rischi. I file usano l'estensione `.casama-bot.json`, e il formato si chiama `casama.bot`, versione 1.

## Da dove vengono i modelli

- **Esportali dall'app.** Nelle impostazioni di un bot, **Condividi come modello** salva il file o copia un link di condivisione. Scegli tu se includere i ricordi del bot.
- **Esportali dall'API.** `GET /v1/bots/{id}/export` restituisce il modello di qualsiasi bot che puoi vedere. Aggiungi `?memories=true` per includere i ricordi; ha effetto solo per chi gestisce il bot.
- **Scrivine uno a mano.** È semplice JSON; l'esempio completo qui sotto è un buon punto di partenza.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Un esempio completo

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Campi

| Campo | Tipo | Obbligatorio | Regole |
| --- | --- | --- | --- |
| `format` | stringa | sì | Sempre `"casama.bot"` |
| `version` | intero | sì | Sempre `1` |
| `name` | stringa | sì | Da 1 a 80 caratteri |
| `description` | stringa | no | Fino a 300 caratteri. Un riassunto di una riga per chi sfoglia i modelli. |
| `persona_md` | stringa | sì | Le istruzioni del bot, in Markdown. Fino a 20.000 caratteri (può essere vuoto). |
| `autonomy` | stringa | sì | `ask_always`, `ask_risky` o `autonomous` |
| `avatar` | stringa o null | no | Una mascotte integrata, `mascot:<name>`, oppure `null` |
| `skills` | array | no | Fino a 30. Vedi [Competenze](#skills). |
| `routines` | array | no | Fino a 20. Vedi [Routine](#routines). |
| `connections` | array | no | Fino a 30. Vedi [Connessioni](#connections). |
| `memories` | array | no | Fino a 200. Vedi [Ricordi](#memories). |

Gli elenchi facoltativi si possono omettere; un elenco mancante equivale a nessuno.

### `autonomy`

Quanto il bot può fare senza chiedere. Vedi [Autonomia e approvazioni](/guide/autonomy).

| Valore | Significato |
| --- | --- |
| `ask_always` | Chiede prima di qualsiasi azione con effetti collaterali |
| `ask_risky` | Il valore predefinito. Chiede prima delle azioni ad alto rischio, delle ricerche di dati a pagamento e dei pagamenti, e prima di un'azione a medio rischio che invia dati all'esterno dopo aver letto contenuti esterni |
| `autonomous` | Chiede solo prima delle azioni ad alto rischio sui computer personali |

### `avatar`

Una delle mascotte integrate: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` o `mascot:wow`. Tutto ciò che non inizia con `mascot:` viene scartato all'importazione, e le immagini caricate non vengono mai esportate.

### Competenze

Le competenze proprie del bot, nella forma aperta di [Agent Skills](https://agentskills.io). Vedi [Competenze](/guide/skills).

| Campo | Tipo | Obbligatorio | Regole |
| --- | --- | --- | --- |
| `name` | stringa | sì | Lettere minuscole, cifre, `-` e `_`, a partire da una lettera o da una cifra; fino a 63 caratteri |
| `description` | stringa | sì | Da 1 a 300 caratteri. Il bot la legge quando sceglie una competenza, quindi indica quando usarla. |
| `body_md` | stringa | sì | Le istruzioni della competenza, fino a 50.000 caratteri |
| `files` | array | no | I file usati dalla competenza, fino a 60 |

Ogni file:

| Campo | Tipo | Obbligatorio | Regole |
| --- | --- | --- | --- |
| `path` | stringa | sì | Un percorso relativo fatto di lettere, cifre, `.`, `_`, `-` e `/`, senza `..` |
| `content_base64` | stringa | sì | I byte del file, codificati in base64. Fino a 1 MB per file una volta decodificato. |
| `executable` | booleano | no | Mantiene il bit di esecuzione (predefinito `false`) |

I file di una competenza possono arrivare in totale a 5 MB. Gli script di una competenza girano solo sul computer isolato del bot, mai sul server Casama.

### Routine

Pianificazioni ricorrenti. Vedi [Routine](/guide/routines).

| Campo | Tipo | Obbligatorio | Regole |
| --- | --- | --- | --- |
| `name` | stringa | sì | Da 1 a 120 caratteri |
| `instructions_md` | stringa | sì | Cosa fare ogni volta, da 1 a 20.000 caratteri |
| `schedule_cron` | stringa | sì | Un'espressione cron standard a 5 campi, come `0 9 * * 1` (il lunedì alle 9:00) |

Nel file non c'è un fuso orario: le routine girano nel fuso orario di chi le importa. Nemmeno una fine (`ends_at` o `max_runs`) viene trasferita, quindi le routine importate si ripetono finché qualcuno non ne imposta una.

Un'esportazione include ogni routine con una pianificazione cron, anche quelle in pausa, tranne gli aggiornamenti, che fanno parte delle impostazioni degli aggiornamenti del bot. Le routine importate partono attive.

### Connessioni

I servizi con cui lavora il bot, così chi lo importa sa cosa collegare. Solo i nomi: credenziali, token e indirizzi non vengono mai trasferiti.

| Campo | Tipo | Regole |
| --- | --- | --- |
| `kind` | stringa | Il tipo di connessione, ad esempio `mcp`, `openapi`, `composio` o `a2a`. Fino a 40 caratteri. |
| `name` | stringa | Il nome della connessione nello spazio di lavoro che esporta. Fino a 120 caratteri. |

### Ricordi

Presenti solo se chi esporta ha scelto di includerli.

| Campo | Tipo | Regole |
| --- | --- | --- |
| `kind` | stringa | `fact`, `episode`, `summary` o `preference` |
| `content` | stringa | Da 1 a 8.000 caratteri |

Un'esportazione include fino a 200 ricordi, prima quelli fissati e i più importanti.

## Mai in un modello

Casama non scrive mai questi elementi in un modello, e l'importazione non li legge:

- chiavi dei modelli, segreti, token OAuth o qualsiasi altra credenziale
- la scelta del modello (chi importa sceglie una chiave e un modello)
- chat e cronologia delle conversazioni
- file dal computer del bot
- immagini avatar caricate
- competenze condivise da tutto lo spazio di lavoro, competenze disattivate e routine senza una pianificazione ricorrente (webhook, una tantum e altri attivatori)

## Importa un modello

Nell'app, apri **Bot → Importa un bot** e scegli il file, oppure apri un link di condivisione (`https://<your app>/import/<token>`). Casama mostra un'anteprima di istruzioni, competenze, routine, connessioni e numero di ricordi, e tu scegli una chiave e un modello, e se portare con te routine e ricordi.

Dall'API, `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo | Obbligatorio | Significato |
| --- | --- | --- |
| `org_id` | sì | Lo spazio di lavoro in cui creare il bot |
| `template` | sì | Il contenuto del file del modello |
| `credential_id` | sì | Una chiave del modello di quello spazio di lavoro |
| `model` | sì | L'id del modello che il bot usa con quella chiave |

Su Casama Cloud, e su qualsiasi server in cui siano attivi la fatturazione e il fornitore di modelli di Casama stesso, il nuovo bot usa invece il modello cloud e i crediti del server: `credential_id` e `model` restano obbligatori ma vengono sostituiti. | `include_routines` | no | Crea le routine (predefinito `true`) | | `include_memories` | no | Aggiunge i ricordi (predefinito `true`) |

Risponde `201 Created`:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

Cosa fa l'importazione:

- **Prima controlla.** Il file deve rispettare lo schema qui sopra (`validation_failed` elenca cosa non va), i file di ogni competenza vengono confrontati con i limiti e la pianificazione cron di ogni routine viene convalidata. Un problema interrompe l'importazione senza creare nulla (`skill_too_large`, `skill_bad_path` o `invalid_cron`).
- **Crea un nuovo bot** di tua proprietà, con nome, istruzioni, autonomia e mascotte del modello, e la chiave e il modello che hai scelto. Conta nel limite di bot del tuo piano quando la fatturazione è attiva.
- **Aggiunge le competenze** con i loro file e bit di esecuzione.
- **Aggiunge le routine** (se `include_routines`) nel fuso orario del tuo profilo, o in UTC se non ne hai impostato uno.
- **Aggiunge i ricordi** (se `include_memories`).
- **Non collega nulla.** `connections_to_add` elenca i servizi da collegare tu stesso; vedi [Connessioni](/guide/connections).

L'importazione crea sempre un nuovo bot; non modifica mai uno esistente. Errori comuni: `forbidden` (non puoi creare bot in quello spazio di lavoro), `credential_not_found` (la chiave non è in quello spazio di lavoro) e il limite di bot del piano.

## Convertire un agente da OpenClaw o Hermes Agent

`POST /v1/agent-imports` legge una cartella di OpenClaw o Hermes Agent e restituisce un modello `casama.bot` da rivedere. Non viene ancora creato nulla. Invia la cartella come ZIP o come elenco di file, fino a 50 MB e 3.000 file:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo della risposta | Significato |
| --- | --- |
| `id` | L'importazione, per copiare in seguito i file rimasti |
| `kind` | `openclaw` o `hermes` |
| `template` | Un modello `casama.bot`, pronto per `POST /v1/bots/import` |
| `sources` | Da dove viene ogni competenza, routine e ricordo, nello stesso ordine del modello |
| `leftovers` | I file che non corrispondono a nulla, con la loro dimensione |
| `skipped` | I file che non sono mai stati letti (chiavi, impostazioni, sessioni, log), con il motivo |
| `notes` | Cosa è stato omesso o accorciato, ad esempio lavori in pausa o una personalità oltre i 20.000 caratteri |

Togli da `template` ciò che non vuoi, poi invialo a `POST /v1/bots/import` come sopra. Per copiare i file rimasti in `~/imported/openclaw/` o `~/imported/hermes/` sul computer del nuovo bot, chiama `POST /v1/agent-imports/{id}/files` con `{"bot_id": "..."}` (per chi gestisce il bot). Risponde `409` finché il bot non ha ancora un computer. I caricamenti vengono conservati per un giorno. Vedi [Importare un agente](/guide/sharing#import-an-agent) per sapere a cosa corrisponde ogni tipo.

## Convertire una configurazione incollata da Grok Bot, Muse, Dots, Duet, Hark o Instinct

`GET /v1/bot-imports/paste/prompt?source=grok_bot` restituisce `{prompt, version}`: il prompt da inviare al vecchio bot perché descriva la propria configurazione. `source` è `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` o `other`. Invia la risposta del bot a `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

Risponde con gli stessi campi di un'importazione di agenti, con `kind` impostato sulla fonte, senza `leftovers` e senza file `skipped`. Non viene salvato nulla, e `id` è solo un segnaposto. Un testo fino a 100.000 caratteri viene letto senza chiamare alcun modello. Le righe che sembrano chiavi vengono rimosse per prime, e il testo che non segue il formato diventa il `persona_md` del modello. Risponde `400 import_empty` quando non c'è nulla da importare. Vedi [Incollare la configurazione di un bot](/guide/sharing#paste-a-bot-s-setup) per il formato.

## Link di condivisione

`POST /v1/bots/{id}/share` (per chi gestisce il bot) salva un'istantanea del modello e restituisce un link:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` va da 1 a 365 (predefinito 30), oppure `null` per un link che non scade. Chiunque abbia effettuato l'accesso allo stesso server Casama, in qualsiasi spazio di lavoro, può aprire il link per vedere l'anteprima e importare l'istantanea; `GET /v1/bot-shares/{token}` la restituisce. L'istantanea non cambia quando modifichi il bot in seguito: condividi di nuovo per averne una aggiornata.

## Limiti

| Cosa | Limite |
| --- | --- |
| Nome | 80 caratteri |
| Descrizione | 300 caratteri |
| Istruzioni (`persona_md`) | 20.000 caratteri |
| Competenze | 30 per modello |
| Corpo della competenza | 50.000 caratteri |
| File per competenza | 60 |
| Dimensione dei file | 1 MB ciascuno, 5 MB per competenza |
| Routine | 20 per modello |
| Connessioni | 30 per modello |
| Ricordi | 200 per modello, 8.000 caratteri ciascuno |
| Scadenza del link di condivisione | Da 1 a 365 giorni, o mai |

## Vedi anche

- [Bot](/guide/bots)
- [Competenze](/guide/skills)
- [Routine](/guide/routines)
- [Condivisione](/guide/sharing)
- [Routine e competenze come file](/develop/workspace-files): le routine e le competenze di uno spazio di lavoro come file Markdown
