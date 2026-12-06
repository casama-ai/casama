# Pacchetti

Un pacchetto è un [plugin](./plugins.md) che porta più delle competenze e degli strumenti di un bot: interi bot, routine, app da collegare, competenze dello spazio di lavoro e stili, configurati con un'unica installazione. Resta comunque un'unica cartella Agent Plugins 1.0 su GitHub. Le parti aggiuntive stanno in una cartella `com.casama/` che le altre app che leggono il formato ignorano, quindi altrove un pacchetto continua a funzionare come un semplice plugin.

Le persone trovano i pacchetti nello scaffale **Pacchetti** della galleria, oppure incollano un link GitHub in **Galleria > Aggiungi un pacchetto da un link**. Prima che venga installato qualsiasi cosa, vedono ogni bot, competenza, routine, app e stile, possono deselezionare ciò che non vogliono, rispondono alle domande del pacchetto e vedono a cosa può accedere. Casama installa esattamente il commit di cui hanno visto l'anteprima.

Parti dall'esempio, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), o creane lo scheletro:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## La cartella

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| Campo | Cosa fa |
|---|---|
| `format`, `version` | Sempre `"casama.pack"` e `1`. Una versione più recente viene rifiutata dai server più vecchi, non letta in modo sbagliato |
| `title` | Il nome che vedono le persone, fino a 64 caratteri. Senza, il `name` del plugin reso leggibile (`stand-up-kit` → "Stand up kit"). Il `name` del plugin resta l'identità del pacchetto per gli aggiornamenti |
| `icon` | Il nome di un'icona Lucide per lo scaffale |
| `summary` | Una riga, fino a 160 caratteri |
| `inputs` | Fino a 6 domande poste all'installazione, nel formato della galleria (`text`, `number`, `time`, `choice`...). `{{key}}` in personalità, suggerimenti iniziali, istruzioni e pianificazioni delle routine viene compilato con la risposta; una risposta `time` fornisce anche `{{key.hour}}` e `{{key.minute}}` |
| `needs.apps` | Le app integrate o della galleria con cui il pacchetto funziona meglio; dopo l'installazione viene chiesto di collegarle |
| `includes` | Fino a 12 elementi della galleria installati insieme (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), oppure un altro plugin tramite `url` e `commit` |
| `workspace_skills` | Le competenze di `skills/` che vanno a tutto lo spazio di lavoro invece che a un bot. Anche una competenza che nessun bot nomina va allo spazio di lavoro |
| `examples` | Fino a 3 cose da chiedere, mostrate sullo scaffale |

Un segnaposto senza una domanda corrispondente fa rifiutare il pacchetto; una domanda che non viene usata genera un avviso. I file delle schede (`com.casama/cards/`) non vengono compilati all'installazione: i loro binding `{{result…}}` vengono compilati con il risultato di uno strumento ogni volta che viene eseguito ([Schede per i tuoi strumenti](./plugins.md#cards-for-your-tools)).

### Bot

`com.casama/bots/<id>.json` è il formato dei bot della galleria più ciò che il bot riceve dal pacchetto:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` nomina cartelle in `skills/`, `routines` nomina file in `com.casama/routines/` e `tools` nomina server in `mcp.json`. I bot che nominano strumenti ricevono i server del plugin; quando nessun bot ne nomina, li ricevono tutti i bot del pacchetto.
- `autonomy` è `ask_always` o `ask_risky`. Il bot di un pacchetto non parte mai completamente autonomo: `autonomous` viene abbassato a `ask_risky` con un avviso.
- Le `rules` possono solo restringere ciò che il bot può fare: `ask` (chiedi prima) o `hand_off` (lo fa una persona), con corrispondenza per `tool`, `group` o `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Le regole che consentono vengono saltate. Fino a 20.
- `knowledge` è un massimo di 5 fonti che il bot legge: `website` (un indirizzo `https`, `max_pages` fino a 200, 20 per impostazione predefinita) o `github` (un repository `github.com`). Si sincronizzano ogni giorno, il che costa un po', quindi l'anteprima conta le pagine.

### Routine

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

Una routine gira sul bot che la elenca, altrimenti sul bot scelto dalla persona, altrimenti sul primo bot del pacchetto. Le routine di un pacchetto che Casama non ha verificato partono disattivate.

### App e stili

`com.casama/apps/<id>/app.json` è il formato delle app della galleria più un `name`. L'app di un pacchetto entra nell'elenco delle app di quello spazio di lavoro come `<pack>.<id>`. Un'app non può usare il nome di un'app integrata o della galleria che comunica con un host diverso.

Gli stili sono i file di tema, combinazione di colori e sfondo della galleria più un `name`. Vengono proposti sul dispositivo dopo l'installazione; non cambiano mai da soli lo stile di nessuno.

## A cosa può accedere

L'anteprima e `plugin-check` ricavano dai file, e non dalla parola dell'autore:

- se esegue codice, e sui computer di quanti bot;
- ogni host con cui comunicano i suoi server, le sue app e le sue fonti di conoscenza;
- i segreti e le impostazioni che chiede;
- quante esecuzioni pianificate a settimana fanno le sue routine, con le risposte predefinite;
- quante fonti di conoscenza e pagine leggono i suoi bot.

Un aggiornamento che arriva più lontano (nuovi host, segreti o server) chiede di nuovo conferma prima di installarsi.

## Installare, aggiornare, rimuovere

- **L'installazione** crea normali bot, competenze, routine e connessioni. I bot passano dagli stessi limiti e dalla stessa politica sui modelli di un bot creato da te. Le competenze dello spazio di lavoro richiedono un amministratore; per chiunque altro vengono saltate con una nota. Valgono le regole della galleria dello spazio di lavoro (**Impostazioni > Galleria**): un pacchetto dell'elenco in base alla sua voce del plugin (`plugin/<id>`), un link in base al suo repository (`repo/<owner>:<repo>`), un file o un link di condivisione in base al suo nome (`pack/<name>`). Quando serve l'approvazione di un amministratore, l'intera richiesta resta in attesa.
- **L'aggiornamento** mostra un diff di ogni bot, competenza, routine, app, stile e server. Ciò che hai modificato resta tuo, a meno che tu non scelga la versione del pacchetto; ciò che la versione più recente ha eliminato resta a te.
- **La rimozione** porta via gli strumenti del pacchetto e gli elementi che non hai modificato. I bot restano, a meno che tu non chieda di toglierli, e lo stesso vale per tutto ciò che hai modificato.

## Condividi come pacchetto

Chiunque può trasformare dei bot in un pacchetto: **Condividi come pacchetto** nell'app, `casama packs export` oppure `POST /v1/orgs/{id}/packs/export`. Scrive le personalità dei bot, le competenze (con i loro file), le routine pianificate, le app che usano (per nome, mai i loro accessi), i loro plugin (per link e commit) e, facoltativamente, lo stile di questo dispositivo. Ricordi, chat, file e segreti non vengono mai inclusi. Prima della condivisione, ogni file viene analizzato in cerca di cose che sembrano chiavi e dei valori segreti dello spazio di lavoro stesso.

Un link di condivisione (`POST /v1/orgs/{id}/packs/share`) funziona per 30 giorni per chiunque abbia effettuato l'accesso, e può essere chiuso prima o segnalato.

## Verificalo

```sh
npx @casama/plugin-check my-kit --strict
```

Stampa bot, competenze, routine, app, stili, regole, domande e portata del pacchetto, e fallisce su tutto ciò che Casama rifiuterebbe. Il workflow GitHub creato da `casama init` esegue la stessa verifica a ogni push.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Cosa porta un pacchetto: indica `url` (e `commit`), `gallery_id`, `share_token` o `files` |
| `POST /v1/packs` | Installazione: la stessa fonte più `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 installato, 202 in attesa di un amministratore |
| `GET /v1/packs?org_id=` | I pacchetti installati, con ogni elemento e se l'hai modificato |
| `GET`/`POST /v1/packs/{id}/update` | La versione più recente come diff; applicala con `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Rimozione |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Condividi come pacchetto |
| `GET`/`DELETE /v1/pack-shares/{token}` | L'anteprima di un link di condivisione; chiudilo |
| `GET /v1/gallery/packs` | Lo scaffale Pacchetti |

Inoltre: `casama packs preview|install|list|update|remove|export` nella [CLI](./cli.md), `client.packs` nel [client TypeScript](./typescript.md), `client.packs` nell'[SDK Dart](./sdk.md), e `list_packs`, `preview_pack` e `install_pack` tramite MCP.

## Limiti

5 bot, 30 competenze, 20 routine, 12 app, 12 stili, 12 inclusioni, 6 domande, 20 regole e 5 fonti di conoscenza per bot; i limiti dei plugin (400 file, 10 MB) valgono per l'intera cartella.
