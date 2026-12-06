# Plugin

Un plugin dà a un bot nuove competenze e nuovi strumenti con un'unica installazione. Casama legge il formato aperto [Agent Plugins 1.0](https://agent-plugins.org), quindi un plugin è una cartella su GitHub con un `plugin.json` e, facoltativamente, un `mcp.json` (server di strumenti) e una cartella `skills/`. Un plugin scritto per un'altra app che legge il formato funziona anche in Casama.

Le persone installano un plugin incollando il suo link GitHub nelle impostazioni di un bot, in **Plugin**. Vedono cosa aggiunge prima che venga eseguito qualsiasi cosa, e Casama installa esattamente il commit che hanno esaminato.

Un plugin può anche portare in uno spazio di lavoro interi bot, routine, app e stili: questo è un [pacchetto](./packs.md), la stessa cartella con l'aggiunta di una cartella `com.casama/`.

Il modo più rapido per iniziare è l'esempio, [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): una competenza per lo stand-up più un piccolo server di note con un segreto.

## Cosa c'è in un plugin

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` deve essere l'indirizzo 1.0.0 qui sopra. Le altre versioni vengono rifiutate.
- `name`: lettere minuscole, cifre, punti e trattini, fino a 64 caratteri, che iniziano e finiscono con una lettera o una cifra, senza `--` né `..`. Non può cambiare tra una versione e l'altra: un aggiornamento con un nuovo nome viene rifiutato.
- `version`, `description`, `homepage`, `repository` e `license` sono stringhe; `keywords` è un elenco di stringhe; `author` ha solo `name`, `email` e `url`.
- Gli altri campi di primo livello vengono ignorati, con un avviso. Metti le impostazioni specifiche di un'app in `extensions`.

### Competenze

Ogni cartella diretta di `skills/` che contiene un `SKILL.md` è una competenza, nella struttura aperta di [Agent Skills](https://agentskills.io):

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: lettere minuscole, cifre, `-` e `_`, fino a 63 caratteri. Usa il nome della cartella.
- `description` è obbligatorio; Casama conserva i primi 300 caratteri. Il bot lo vede quando sceglie una competenza, quindi indica quando usarla.
- Gli altri file della competenza la accompagnano sul computer del bot (`~/skills/<name>/`), mantenendo il bit di esecuzione. Fino a 60 file, 1 MB ciascuno e 5 MB in totale, con nomi fatti di lettere, cifre, `.`, `_`, `-` e `/`.
- Una competenza non valida viene saltata con un avviso; il resto del plugin si installa comunque.

### Server MCP (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

Due tipi di server:

| Tipo | Dove gira | Campi |
| --- | --- | --- |
| `stdio` | Dentro il computer del bot, avviato da Casama | `command`, `args`, `env`, `cwd` |
| `streamable-http` o `sse` | Il tuo server, chiamato da Casama | `url`, `headers` |

Regole per i server `stdio`:

- `command` è un programma (`node`, `python3`) o un percorso dentro il plugin che inizia con `./` (`./bin/server`). Niente righe di shell, niente spazi.
- `${PLUGIN_ROOT}` (dove si trovano i file del plugin) e `${PLUGIN_DATA}` (una cartella che sopravvive agli aggiornamenti) vengono compilati solo in `args`, nei valori di `env` e in `cwd`. Il server li riceve anche come variabili d'ambiente `PLUGIN_ROOT` e `PLUGIN_DATA`; `env` non può impostare queste due da sé.
- `cwd` resta dentro il plugin o la sua cartella dei dati. Se manca, il server parte in `PLUGIN_ROOT`.

Regole per i server remoti:

- `url` usa https (http semplice solo per `localhost`, `127.x` e `::1`), senza nome utente, password o `#fragment`.
- I nomi delle intestazioni devono essere validi e non ripetuti.

Un server con qualsiasi altro campo, o che viola una regola, viene saltato con un avviso. Un `mcp.json` non valido (non JSON, un altro `$schema`, senza `mcpServers` o con un altro campo di primo livello) disattiva solo i server del plugin; le sue competenze si installano comunque.

## Segreti

Il formato non prevede un modo per dichiarare i segreti, e vieta di metterli in `env` o `headers`. Casama ne aggiunge uno, con una propria estensione:

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: lettere maiuscole, cifre e `_`, a partire da una lettera, fino a 64 caratteri.
- `server`: la chiave di un server in `mcp.json`.
- Per un server `stdio`, `env` indica la variabile d'ambiente in cui va il valore. Per un server remoto, `header` indica l'intestazione, e `format` (facoltativo, deve contenere `{{value}}`) le dà forma.
- `description` viene mostrato a chi installa (primi 300 caratteri). Indica dove trovare il valore.
- Un segreto senza un `name` valido, un `server` noto, o l'`env` o l'`header` di cui ha bisogno il suo server viene ignorato con un avviso.

A chi installa vengono chiesti tutti i segreti prima dell'installazione. I valori vengono conservati nella cassaforte di Casama, mai nelle impostazioni del plugin e mai mostrati al modello, e restano validi anche dopo gli aggiornamenti.

## Impostazioni

I valori che non sono segreti, come il nome di una cartella o una regione, sono impostazioni. Si dichiarano accanto ai segreti, hanno un valore predefinito, si possono modificare in seguito nella pagina del plugin (o con `PATCH /v1/plugins/{id}/settings`) e vengono salvati nelle impostazioni della connessione, non nella cassaforte:

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

Le regole sono le stesse dei segreti: `env` per un server `stdio`, `header` (e un `format` facoltativo) per uno remoto. Fino a 20 impostazioni; un'impostazione non può avere lo stesso nome di un segreto, e i valori sono una riga di al massimo 500 caratteri. Le impostazioni restano valide anche dopo gli aggiornamenti.

## Il computer del bot

I server `stdio` girano dentro il computer Linux isolato del bot, mai sui server di Casama. Scrivili per questo ambiente:

- **Ubuntu 24.04** con **Node.js 24**, **Python 3** (con `pip` e `venv`), bash, git, curl, jq e ripgrep, più Chromium e Playwright. Tutto il resto, includilo nel plugin.
- Gira come utente senza privilegi (`casama`). La cartella home è l'unico posto scrivibile e permanente, più `/tmp`. I tuoi file sono in `~/.casama/plugins/<name>/` e i tuoi dati in `~/.casama/plugin-data/<name>/`.
- **Non viene installato nulla al posto tuo.** Casama copia i file del plugin; non esegue `npm install` o `pip install`. Raccogli il server in un unico file (per Node, `esbuild --bundle --platform=node`) o fai il commit di ciò che gli serve. `npx` funziona, ma scarica il pacchetto al primo avvio, e il server ha **30 secondi** per rispondere a `initialize`.
- **La rete** passa da un proxy di uscita che blocca gli indirizzi privati e quelli dei metadati cloud. I server locali di un plugin non possono raggiungere le reti private, per scelta.
- Il computer va in sospensione dopo 5 minuti di inattività per impostazione predefinita (si può scegliere 15, 30 o 60), e un server inattivo viene fermato dopo 10 minuti; Casama lo riavvia alla chiamata successiva. Conserva lo stato in `PLUGIN_DATA`, non in memoria.
- Scrivi i log su stderr. stdout è il canale MCP (un messaggio JSON-RPC per riga).
- Rendi eseguibili in git i file eseguibili (`git update-index --chmod=+x bin/server`), oppure avviali con `node` o `python3`.

## Sul computer di una persona

Quando chi installa un plugin ha l'app desktop di Casama abbinata con **Strumenti locali (MCP)** attivo, e quel computer è online, può scegliere di eseguire lì i server `stdio` del plugin invece che sul computer del bot (`device_id` su `POST /v1/plugins` o `POST /v1/packs`). I server remoti non cambiano. A quel punto:

- Casama copia il pacchetto in `~/.casama/plugins/<name>/` su quel computer, con i dati in `~/.casama/plugin-data/<name>/`; `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` e i percorsi `./` puntano lì. Queste cartelle sono fuori da quelle che la persona ha condiviso con i bot, quindi i bot non possono modificare il codice.
- Segreti e impostazioni riempiono l'ambiente come sul computer del bot. I comandi girano sul macOS, Windows o Linux della persona con ciò che vi è installato, quindi indica cosa serve al tuo server.
- Solo le esecuzioni che agiscono per quella persona possono usare gli strumenti; nelle chat di chiunque altro non vengono offerti, e il bot spiega perché. Quando il computer è offline, le chiamate lo segnalano.
- Solo quella persona può aggiornare il plugin o cambiarne le impostazioni; chiunque gestisca il bot può rimuoverlo, e così viene rimosso anche dal computer.
- La pagina del plugin mostra "Gira su" con il nome del computer.

## Strumenti e approvazioni

Casama elenca gli strumenti di ogni server all'installazione (avvia il computer del bot per elencare gli strumenti `stdio`) e di nuovo a ogni aggiornamento. Il rischio di ogni strumento viene dalle sue annotazioni MCP:

| Annotazione | Rischio |
| --- | --- |
| `readOnlyHint: true` | basso |
| `destructiveHint: true` | alto |
| nessuna delle due | medio |

L'impostazione di autonomia del bot decide quali rischi richiedono prima l'approvazione di qualcuno (vedi [Autonomia e approvazioni](/guide/autonomy)), e le persone possono cambiare il rischio di qualsiasi strumento, come per qualsiasi connessione. Annota con onestà: uno strumento di sola lettura che funziona senza chiedere rende un plugin piacevole da usare.

## Schede per i tuoi strumenti

Il risultato di uno strumento di solito arriva alla persona tramite il bot, come testo. Un plugin può invece mostrarlo come scheda: un file per strumento, `com.casama/cards/<tool>.json`, che indica una scheda del catalogo che le app sanno già disegnare. Niente nuovi widget, niente HTML e niente web view: la scheda viene disegnata in modo nativo, con lo stile dell'app.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** è obbligatorio e vale `1`. Un formato più recente viene saltato, quindi una versione meno recente di Casama mostra il testo.
- **`card`** è un componente del catalogo, e il resto del file sono i suoi campi: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, le schede live (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` e le altre; una scheda compilata dal tuo plugin indica il tuo plugin come fonte e non viene aggiornata da Casama), le schede composte (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` e le altre) o quelle di base (`Text`, `Image`, `Video`, …). I campi sono quelli accettati dallo strumento `ui.show` di un bot (elencati in [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), il riferimento che un bot legge con il suo strumento `ui.catalog`). Per un layout di più componenti di base, indica invece `"components": [ … ]` (un elenco piatto, con un elemento `"id": "root"`).
- **Binding.** `{{result.path}}` legge il risultato dello strumento: il suo `structuredContent` MCP, oppure il suo testo interpretato come JSON. I percorsi sono `result.a.b` o `result.items[0].name`. Una stringa composta da un solo binding mantiene il tipo del valore (un numero, un elenco, `true`), quindi `"labels": "{{result.days}}"` dà a un grafico le sue etichette. Un binding senza valore omette un campo facoltativo; dentro altro testo diventa vuoto.
- **Elenchi.** In un elenco di una scheda (`rows`, `items`, `events`, `messages`, `markers`, …), una riga con `"each": "result.items"` si ripete una volta per elemento, con `{{item.x}}` e `{{index}}` (da 0). `"max"` pone un limite (predefinito 20, al massimo 60).
- **`when`** (facoltativo) è un percorso. La scheda compare solo quando ha un valore (non mancante, vuoto, `false` o un elenco vuoto); altrimenti il risultato resta testo.
- **I pulsanti** sono quelli che la scheda ha già e, come ogni pulsante nella scheda di un bot, inviano la risposta della persona come messaggio. Una scheda non chiama mai uno strumento, quindi approvazioni e regole valgono comunque.

Dopo l'esecuzione dello strumento, Casama compila la scheda, la verifica come verifica `ui.show` di un bot e la mostra sotto la risposta. Il bot riceve il risultato semplice come prima, più una riga che dice che è stato mostrato come scheda, così non lo ripete. Se la scheda non si compila o non supera la verifica (manca un campo obbligatorio, un orario non è in ISO 8601, ci sono troppe righe), il risultato resta testo e il motivo finisce nel log del server. Le app precedenti al componente di una scheda la saltano, quindi fai dire al bot anche una riga di testo.

Lo strumento di verifica rifiuta una scheda il cui componente non è nel catalogo, un binding che non riesce a compilare (`{{env.HOME}}`, un `{{` non chiuso, `{{item.x}}` fuori da una riga `each`) o un campo del tipo sbagliato. Una scheda rifiutata viene saltata con un avviso (il plugin si installa comunque), quindi `plugin-check --strict` fallisce; plugin-check elenca anche quali strumenti hanno delle schede. Restituisci `structuredContent` dai tuoi strumenti, così le schede non dipendono dalla formulazione del testo. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) mostra una pull request come scheda Details e un elenco di pull request come Results.

## Verifica il tuo plugin

`casama-plugin-check` esegue gli stessi controlli che Casama esegue all'installazione, e aggiunge suggerimenti per cose che si installano senza problemi ma non funzionerebbero sul computer del bot (un file mancante, un programma che l'immagine non ha, uno script non eseguibile, file di cui non hai fatto il commit).

Su GitHub, aggiungilo al workflow del tuo plugin:

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Fallisce quando Casama rifiuterebbe il plugin e (con il valore predefinito `strict: true`) quando salterebbe o ignorerebbe qualcosa. In locale (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Gli agenti di coding possono eseguire la stessa verifica con lo strumento `check_plugin` del [server MCP di Casama](/guide/mcp#docs-tools-for-building-on-casama).

Aggiungi `--json` per avere il risultato in JSON, e `--strict` per fallire anche quando Casama salterebbe o ignorerebbe qualcosa, come fa la GitHub Action per impostazione predefinita.

## Pubblicare e installare

1. Pubblica il plugin in un repository GitHub **pubblico**. Può essere l'intero repository o una sua cartella.
2. Condividi il link: `https://github.com/you/my-plugin`, oppure una cartella o un branch con `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. In Casama, apri le impostazioni del bot → **Plugin** → **Aggiungi un plugin** e incolla il link. Casama mostra le competenze, il comando o l'indirizzo di ogni server, gli host con cui comunica, i segreti di cui ha bisogno ed eventuali avvisi, poi installa esattamente quel commit.

**L'elenco dei plugin:** il foglio **Aggiungi un plugin** di un bot mostra anche i **Plugin verificati** della [galleria aperta](https://gallery.casama.ai/#plugin). Per aggiungere il tuo, apri una pull request a [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) con `plugins/<id>/plugin.json` che indica la cartella del repository e il commit esatto da verificare. Chi lo aggiunge dall'elenco riceve quel commit; una versione più recente richiede un'altra pull request che cambia `commit`.

Un bot può anche suggerire un plugin in chat. La scheda apre lo stesso foglio di installazione, quindi la persona vede comunque cosa aggiunge e inserisce i suoi segreti.

**Aggiornamenti:** pubblica un nuovo commit. Le persone premono **Cerca aggiornamenti** nella pagina del plugin e vedono cosa è cambiato (competenze e server aggiunti, modificati o rimossi, nuovi host, nuovi segreti) prima di aggiornare. Tagga le release e tieni aggiornato `version`, così la modifica è facile da leggere.

**La disinstallazione** rimuove competenze, file, server e segreti del plugin.

### Installare con l'API

I passaggi dell'app corrispondono all'[API HTTP](/develop/api), comoda per testare un plugin da uno script. Prima l'anteprima; l'anteprima indica il commit da installare:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

La risposta elenca `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` e `warnings`. Installa quel commit per un bot, con un valore per ogni segreto:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpoint | Cosa fa |
| --- | --- |
| `GET /v1/plugin-directory` | I plugin verificati della galleria, ciascuno con il suo commit fissato |
| `POST /v1/plugins/preview` | Cosa aggiungerebbe un plugin a un URL GitHub, all'ultimo commit o al `commit` che passi |
| `POST /v1/plugins` | Lo installa per un bot, fissato a un commit |
| `GET /v1/plugins?bot_id=...` | I plugin di un bot, con lo stato e gli strumenti di ogni server |
| `GET /v1/plugins/{id}/update` | L'ultimo commit e cosa cambierebbe |
| `POST /v1/plugins/{id}/update` | Aggiorna a un commit (`commit`, più `secrets` per quelli nuovi) |
| `DELETE /v1/plugins/{id}` | Disinstalla |

## Limiti

- Fino a 400 file e 10 MB per plugin. I link simbolici vengono esclusi.
- Fino a 100 schede, 64 KB ciascuna, 60 componenti in una scheda.
- Repository GitHub pubblici, o privati quando lo spazio di lavoro ha un segreto `GITHUB_TOKEN` consentito per `api.github.com`.
- I plugin si installano per bot, non per un intero spazio di lavoro (un [pacchetto](./packs.md) può configurare più bot alla volta).
- I server `stdio` girano sul computer del bot, oppure sul computer di chi installa tramite l'app desktop (vedi [Sul computer di una persona](#on-a-person-s-own-computer)). Due bot con lo stesso plugin su un computer ne condividono la cartella, quindi lì c'è l'ultima versione installata o aggiornata.

## Vedi anche

- [Pacchetti](./packs.md): plugin che portano bot, routine, app e stili
- [Competenze](/guide/skills)
- [MCP ospitato](/guide/mcp)
- [Computer](/guide/computers): l'ambiente in cui girano i server `stdio`
- [Autonomia e approvazioni](/guide/autonomy)
- [Connessioni](/guide/connections)
