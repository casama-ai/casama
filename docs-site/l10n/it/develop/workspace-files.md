# Routine e competenze come file

Ogni routine e competenza di uno spazio di lavoro può esistere come file Markdown. Esportale in una cartella, modificale con qualsiasi editor, rivedi le modifiche nelle pull request e reimportale. Oppure collega un repository GitHub e lascia che Casama mantenga sincronizzate entrambe le parti.

Esportazione, importazione e sincronizzazione Git sono per i proprietari e gli amministratori dello spazio di lavoro, perché i file riguardano tutti i bot dello spazio di lavoro.

## La struttura delle cartelle

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

Le cartelle dei bot prendono il nome del bot (in minuscolo, con i trattini). `workspace/` è riservata alle competenze condivise da tutto lo spazio di lavoro.

### casama.json

L'indice che collega le cartelle ai bot:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

All'importazione, una cartella corrisponde a un bot tramite l'`id` in `casama.json`. Se lì non c'è corrispondenza (o manca del tutto `casama.json`), Casama confronta il nome della cartella con i nomi dei bot. Rinominare un bot nell'app non rompe il collegamento, purché `casama.json` ne conservi l'id.

### File di routine

`<bot>/routines/<name>.md`: il front matter tra righe `---`, poi le istruzioni.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Campo | Obbligatorio | Significato |
| --- | --- | --- |
| `id` | no | L'id della routine. Casama lo scrive all'esportazione; omettilo per una nuova routine. |
| `name` | sì | Fino a 120 caratteri |
| `schedule` | per gli attivatori `schedule` | Un'espressione cron a 5 campi; `null` per gli altri attivatori |
| `run_at` | per gli attivatori `once` | Quando viene eseguita una routine una tantum, ad esempio `2027-01-15T09:00:00.000Z`. Vedi [Routine una tantum](#one-time-routines). |
| `timezone` | no | Un fuso orario IANA, come `America/Chicago`. Predefinito: `UTC`. |
| `trigger` | no | `schedule` (predefinito), `once`, `webhook`, `github`, `calendar_event`, `message` o `device` |
| `calendar`, `message`, `device` | per quegli attivatori | Le impostazioni dell'attivatore. Vedi [Attivatori di eventi](#event-triggers). |
| `enabled` | no | `true` (predefinito) o `false` |
| `notify` | no | Se avvisarti quando viene eseguita: `true` (predefinito) o `false` |
| `ends_at` | no | Quando la routine si disattiva da sola, oppure `null` per mai. Non per `once`. |
| `max_runs` | no | Quante altre esecuzioni prima che si disattivi da sola (da 1 a 10.000), oppure `null` per nessun limite. Non per `once`. |

Il corpo dopo il front matter sono le istruzioni: obbligatorie, fino a 20.000 caratteri.

#### Routine una tantum

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

L'esportazione scrive l'esecuzione in sospeso come `run_at`, e `null` dopo che la routine è stata eseguita. All'importazione, un `run_at` sposta l'esecuzione; un `run_at` mancante (o `null`) mantiene l'esecuzione in sospeso della routine, quindi modificare le istruzioni non la annulla. Attivare una routine una tantum richiede un `run_at` nel futuro. Cambiare `trigger` tra `schedule` e `once` fa passare la routine da ricorrente a una tantum e viceversa, come nell'app.

#### Attivatori di eventi

Le routine legate a calendario, messaggi e dispositivi conservano le impostazioni sotto una chiave che prende il nome dall'attivatore: `calendar` per `calendar_event`, `message` e `device`. L'esportazione le scrive come una riga di JSON (che è anche YAML); i campi sono gli stessi dei [campi `calendar`, `message` e `device`](/develop/api) dell'API:

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

A mano va bene anche una mappa indentata:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

L'importazione li verifica come fa l'API: una routine sui messaggi richiede almeno un filtro, l'arrivo e l'uscita richiedono un `place`, le routine sulle notifiche richiedono un'`app`, le routine sui file richiedono una `folder`, e l'`integration_id` di una routine sul calendario deve essere un calendario collegato in questo spazio di lavoro (quindi a una routine sul calendario di un altro spazio di lavoro va prima cambiato l'id). La sincronizzazione Git non può creare routine sui dispositivi, perché seguono il telefono o il computer di una persona: importale dall'app o dalla CLI.

#### Quando termina una routine

`ends_at` e `max_runs` funzionano come **Quando termina** nell'app e come `PATCH /v1/routines/{id}`:

- L'esportazione li scrive entrambi per ogni routine tranne `once`, con `null` quando non c'è una fine.
- All'importazione, `null` rimuove la fine e una chiave mancante la lascia com'è (i file creati prima che esistessero le fini non le contengono).
- Un `max_runs` modificato conta a partire dall'importazione, quindi `max_runs: 3` significa altre tre esecuzioni. Uno non modificato continua a contare.
- Una routine non può essere attivata (`enabled: true`) dopo il suo `ends_at` o dopo aver raggiunto le sue `max_runs` esecuzioni. Il file viene segnalato in `errors` e la routine resta disattivata finché il file non sposta la fine, aumenta le esecuzioni o le rimuove. Una routine in pausa può mantenere un `ends_at` passato, così le esportazioni di routine terminate si reimportano così come sono.

::: warning Attivatori webhook e GitHub
Un file non può creare una routine webhook o GitHub, né trasformare una routine in una di queste, perché richiedono un segreto che solo l'app mostra. Creale nell'app o con l'API (vedi [Webhook](/develop/webhooks)); dopodiché, i loro file possono aggiornare il nome, le istruzioni e gli altri campi come per qualsiasi routine.
:::

::: tip Cambiare l'attivatore
Un file può far passare una routine tra `schedule` e `once`. Le routine legate a calendario, messaggi, dispositivi, webhook e GitHub mantengono il loro tipo di attivatore (le loro impostazioni possono cambiare); per cambiare tipo, crea una nuova routine.
:::

### File delle competenze

`<bot>/skills/<name>/SKILL.md` per la competenza di un singolo bot, oppure `workspace/skills/<name>/SKILL.md` per una competenza che hanno tutti i bot dello spazio di lavoro. È un normale `SKILL.md` di [Agent Skills](https://agentskills.io), più `id` ed `enabled` di Casama:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Campo | Obbligatorio | Significato |
| --- | --- | --- |
| `name` | sì | Lettere minuscole, cifre, `-` e `_`, fino a 63 caratteri. Deve corrispondere al nome della cartella. |
| `description` | sì | Quando usare la competenza. Casama conserva i primi 300 caratteri. |
| `id` | no | Scritto all'esportazione |
| `enabled` | no | `true` (predefinito) o `false` |

Il corpo sono le istruzioni della competenza (fino a 50.000 caratteri). Tutti gli altri file nella cartella della competenza la accompagnano, così il bot li trova sul suo computer. I file importati in questo modo non sono contrassegnati come eseguibili, quindi avvia gli script con il loro interprete (`bash scripts/check.sh`, `python3 tool.py`). Vedi [Competenze](/guide/skills).

### Cosa resta fuori

L'esportazione salta le competenze installate dai [plugin](/develop/plugins) (modifica invece il plugin) e le routine degli aggiornamenti, che Casama gestisce per te. I bot archiviati non vengono esportati.

I file di routine non contengono il conteggio delle esecuzioni di una routine (quante volte è stata eseguita rispetto a `max_runs`), il segreto di un webhook né l'elenco degli eventi di una routine GitHub; questi restano come sono.

## Esportazione

**Nell'app:** Impostazioni spazio di lavoro → **Routine e competenze come file** → **Esporta come file** salva uno ZIP.

**Con la CLI:**

```sh
casama files export ./casama-files --org acme
```

**Con l'API:** `POST /v1/orgs/{id}/files/export` restituisce gli stessi file sia come un unico ZIP sia uno per uno, codificati in base64:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## Importazione

**Nell'app:** Impostazioni spazio di lavoro → **Routine e competenze come file** → **Importa file**, scegli uno ZIP, controlla l'anteprima (nuovi, modificati e invariati), poi **Applica**.

**Con la CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

La CLI salta i file e le cartelle il cui nome inizia con `.`, come `.git`.

**Con l'API:** `POST /v1/orgs/{id}/files/import` accetta uno ZIP oppure un elenco di file:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo | Significato |
| --- | --- |
| `zip_base64` | Uno ZIP della cartella, codificato in base64. Va bene anche uno ZIP i cui file stanno tutti in un'unica cartella principale che contiene `casama.json`. |
| `files` | Al posto di uno ZIP: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true` per vedere cosa cambierebbe senza cambiare nulla |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### Come decide l'importazione

- **Corrispondenza.** Una routine corrisponde tramite il suo `id`, altrimenti tramite bot e nome. Una competenza corrisponde tramite bot e nome.
- **Modifiche.** Un file modificato aggiorna la sua routine o competenza; un file nuovo ne crea una. Cambiare una pianificazione o un fuso orario sposta l'esecuzione successiva.
- **Non viene eliminato nulla.** Rimuovere un file e importare lascia al suo posto la routine o la competenza. Eliminala nell'app. (Con la sincronizzazione Git è diverso; vedi sotto.)
- **I file non validi vengono saltati.** Ogni file viene verificato: front matter, cron, fuso orario, nomi, impostazioni dell'attivatore, date di fine (come sopra) e che la cartella di una competenza corrisponda al suo nome. I problemi vengono elencati in `errors`, e gli altri file vengono comunque applicati. La CLI esce con il codice 1 quando ci sono errori.
- **Le competenze dei plugin restano come sono.** Un file per una competenza arrivata da un plugin viene segnalato come errore.

## Sincronizzazione Git

La sincronizzazione Git conserva le routine e le competenze di uno spazio di lavoro in un repository GitHub, in entrambe le direzioni. Modifica una routine nell'app e Casama fa il commit della modifica; fai push di una modifica nel repository e Casama la applica.

### Configurarla

1. **Aggiungi un token GitHub.** Nei segreti dello spazio di lavoro, aggiungi un segreto chiamato `GITHUB_TOKEN`, consentito per l'host `api.github.com`, con un token che possa fare push nel repository e aprire pull request.
2. **Collega il repository.** In Impostazioni spazio di lavoro → **Routine e competenze come file** → **Sincronizzazione Git**, inserisci il repository (`owner/name`), il branch (predefinito `main`) e, facoltativamente, una cartella all'interno del repository. Oppure usa l'API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Aggiungi il webhook.** La prima configurazione restituisce un `webhook_url` e un `webhook_secret`, mostrati solo questa volta. In **Settings → Webhooks** del repository, aggiungi un webhook per gli eventi push con quel payload URL e quel segreto, e il content type `application/json`. Vedi [Webhook della sincronizzazione Git](/develop/webhooks#git-sync-webhook).

Il webhook è facoltativo, ma fa arrivare le modifiche dal repository entro un minuto invece che entro 10 minuti.

### Come funziona la sincronizzazione

Ogni sincronizzazione confronta tre versioni di ogni file: ciò che è stato sincronizzato l'ultima volta, ciò che Casama ha adesso e ciò che il branch ha adesso.

| Modificato in | Risultato |
| --- | --- |
| Solo Casama | Casama fa il commit della modifica sul branch |
| Solo il repository | Casama verifica il file e lo applica. Un file non valido viene segnalato e riprovato una volta corretto. |
| Entrambi | Casama mantiene la propria versione e apre con essa una pull request su un branch `casama/sync-...`. Facendo il merge, le due parti tornano allineate. |

- **Quando.** Le modifiche in Casama si sincronizzano entro circa un minuto. Casama controlla anche il repository ogni 10 minuti, e un webhook di push gli fa fare il controllo al minuto successivo. **Sincronizza ora** nell'app (o `POST /v1/orgs/{id}/git-sync/run`) fa lo stesso.
- **Stesse regole dell'importazione.** La sincronizzazione Git applica i file del repository con i controlli descritti sopra, quindi nemmeno un push può attivare una routine oltre la sua fine o senza più esecuzioni.
- **Eliminazioni.** A differenza dell'importazione, la sincronizzazione Git elimina una routine o una competenza quando rimuovi il suo file dal repository (solo i file che hanno un `id`).
- **Spostamenti.** Cambiare il repository, il branch o la cartella fa ricominciare da capo, come se si sincronizzasse per la prima volta.

`GET /v1/orgs/{id}/git-sync` mostra lo stato: `last_synced_at`, `last_commit`, `last_error` (file non validi e altri problemi) e `open_pr_url` quando una pull request ti aspetta. `has_token` ti dice se il segreto `GITHUB_TOKEN` è presente. `DELETE /v1/orgs/{id}/git-sync` interrompe la sincronizzazione e lascia il repository com'è.

## Limiti

| Cosa | Limite |
| --- | --- |
| Nome della routine | 120 caratteri |
| Istruzioni della routine | 20.000 caratteri |
| Nome della competenza | 63 caratteri |
| Descrizione della competenza | 300 caratteri conservati |
| Corpo della competenza | 50.000 caratteri conservati |
| File nell'elenco `files` di un'importazione tramite API | 5,000 |
| Chi | Proprietari e amministratori dello spazio di lavoro |

## Vedi anche

- [Routine](/guide/routines)
- [Competenze](/guide/skills)
- [Webhook](/develop/webhooks)
- [Formato dei modelli di bot](/develop/bot-templates): un bot come file condivisibile
- [CLI](/develop/cli#routines-and-skills-as-files-files)
