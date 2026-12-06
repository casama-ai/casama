# Formato del catalogo della galleria

La [galleria](https://gallery.casama.ai) è una cartella di elementi a cui chiunque può aggiungerne altri con una pull request a [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Uno strumento di verifica trasforma le cartelle in alcuni file JSON letti dai server Casama, dall'app e dalla galleria web. Questa pagina descrive le cartelle, ogni campo di `item.json`, i test delle competenze, i kit iniziali e i file scritti dallo strumento di verifica. Qualsiasi cartella organizzata allo stesso modo è un catalogo valido, quindi puoi gestirne uno tuo.

## Cartelle

Ogni elemento è una cartella con il nome del suo id (lettere minuscole, cifre e trattini):

| Tipo | Cartella | File accanto a `item.json` | Licenze |
| --- | --- | --- | --- |
| Tema | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Combinazione di colori | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Sfondo | `wallpapers/<id>/` | `wallpaper.json`, la sua immagine | CC0-1.0, CC-BY-4.0 |
| Competenza | `skills/<id>/` | `SKILL.md`, i file che usa, `tests.json` facoltativo | MIT, Apache-2.0 |
| App | `apps/<id>/` | `app.json`, `logo.svg` facoltativo | CC0-1.0 |
| Bot iniziale | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 o CC-BY-4.0 |
| Idea di routine | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 o CC-BY-4.0 |
| Plugin | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Kit iniziale | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

I documenti di ogni tipo (`theme.json`, `app.json`, `bot.json` e gli altri) sono descritti nel [README](https://github.com/stackwares/casama-gallery#readme) del catalogo.

### Immagini di copertina

Competenze, bot iniziali, idee di routine, plugin e kit iniziali possono avere una copertina dipinta facoltativa, `cover.webp`, accanto a `item.json`. Deve essere una vera immagine WebP, quadrata, da 256 a 1024 px di lato e al massimo 80 KB. La copertina serve solo alla presentazione: resta fuori da `files`, `sha256` e `size` dell'elemento, quindi aggiungerne o cambiarne una non cambia mai l'hash dell'elemento né compare come aggiornamento. Quando c'è, il record dell'indice riceve `cover` (ad esempio `"sets/founder-kit/cover.webp"`, relativo alla radice del catalogo), e il server passa all'app un URL assoluto sull'indirizzo del catalogo stesso. L'app la mostra sulle schede della galleria e nei suoi selettori.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Campo | Forma | Regola |
| --- | --- | --- |
| `name` | stringa | Da 1 a 60 caratteri. |
| `author` | `{ name, url?, handle? }` | `name` fino a 80 caratteri, `url` in https. `handle` (`[a-z0-9-]`, fino a 39) raggruppa gli elementi dell'autore in un'unica pagina autore; senza, gli elementi vengono raggruppati in base a uno slug del nome. |
| `license` | stringa | Una delle licenze del tipo indicate sopra. |
| `tags` | string[] | Fino a 8, ciascuno `[a-z0-9-]` fino a 24 caratteri. |
| `category`, `icon` | stringa | La categoria del catalogo di una competenza (obbligatoria per le competenze) e il nome di un'icona Lucide. |
| `featured` | booleano | Mostrato tra i consigliati. |
| `pick` | stringa | Fino a 140 caratteri: perché è consigliato. Solo con `featured: true`. |
| `retired` | booleano | Nascosto dagli elenchi; chi l'ha già aggiunto lo mantiene. |
| `replaced_by` | `{ type, id }` | Per un elemento ritirato, cosa usare al suo posto. Deve esistere. |
| `version` | intero | Parte da 1. Aumentalo quando l'elemento cambia in un modo per cui le persone dovrebbero aggiornare. |
| `added` | `YYYY-MM-DD` | **Obbligatorio.** Il giorno in cui è entrato nella galleria. |
| `updated` | `YYYY-MM-DD` | Facoltativo. Predefinito: la data più recente del changelog, altrimenti `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Dal più recente, con versioni decrescenti, e quella in cima uguale a `version`. Obbligatorio quando `version` supera 1. `note` fino a 160 caratteri. `breaking: true` fa chiedere conferma all'app prima di aggiornare. |
| `examples` | string[] | Da 1 a 3 prompt, fino a 160 caratteri, che le persone possono provare. Competenze, app e bot. |
| `access` | oggetto | Cosa può toccare l'elemento. Competenze, app, routine, bot e plugin. Vedi sotto. |
| `needs` | `{ apps?, skills? }` | Ciò di cui una routine o un bot ha bisogno prima. Vedi sotto. |
| `inputs` | question[] | Fino a 6 domande poste quando si aggiunge una routine o un bot. Vedi sotto. |
| `remix_of` | `{ type, id }` | L'elemento della galleria da cui deriva. Deve esistere. |
| `min_app`, `min_server` | `x.y.z` | La versione minima dell'app o del server che può usarlo. Le app più vecchie lo nascondono; i server più vecchi lo omettono. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Mostrato nella riga stagionale tra questi giorni. Può scavalcare la fine dell'anno (da `12-01` a `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` e `writes`: fino a 8 frasi semplici di al massimo 40 caratteri ciascuna, scritte per chi lo aggiunge ("files you share", "creates and edits Word files").
- `runs_code` e `computer`: se esegue codice e se ha bisogno del computer del bot. Una competenza che porta script (file `.py`, `.sh`, `.js` e simili) li ha sempre entrambi, e indicare `false` è un errore.
- `credits`: `none`, `low`, `medium` o `high`, un'indicazione approssimativa di quanto costa un'esecuzione.

Quando un aggiornamento amplia `access` (una nuova lettura o scrittura, o del codice dove prima non c'era), l'app mostra la differenza e chiede conferma prima di aggiornare.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` sono id di app della galleria o id di app integrate (`gmail`, `google_calendar`, `slack`, `github` e le altre). `skills` sono id di competenze della galleria. Installare l'elemento installa anche le competenze, e guida la persona nel collegamento di ogni app.

### inputs

Le domande poste quando si aggiunge una routine o un bot. Ogni risposta compila `{{key}}` nelle `instructions_md` di una routine o nella `persona` e negli `starters` di un bot.

| Campo | Regola |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, univoca. |
| `label` | Da 1 a 60 caratteri. |
| `type` | `text`, `choice`, `time` (`HH:MM`, formato 24 ore) o `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Solo `choice`: da 2 a 8 opzioni di al massimo 60 caratteri. |
| `default` | Obbligatorio, da 1 a 120 caratteri, adatto al tipo. Il modulo parte da questo valore, e lo usano i server precedenti agli input. |
| `help` | Facoltativo, fino a 120 caratteri. |

Un input `time` chiamato `time` può anche impostare la pianificazione di una routine:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Ogni segnaposto ha bisogno di un input, e ogni input deve essere usato. Le risposte non possono contenere `{` o `}`.

## Test delle competenze

La cartella di una competenza può contenere `tests.json` con da 1 a 5 casi:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` arriva fino a 500 caratteri e `expect`, un criterio di valutazione a parole, fino a 300. Il file fa parte della competenza come qualsiasi altro. Nel repository di Casama, `node scripts/gallery-skill-tests.mts` esegue ogni prompt con la competenza caricata e fa verificare la risposta a un modello rispetto a `expect` (serve `OPENROUTER_API_KEY`; `GALLERY_TEST_MODEL` e `GALLERY_JUDGE_MODEL` scelgono i modelli). Scrive `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Una competenza che ha superato i test nella versione attuale riceve `tested: { version, date }` nel suo record, che l'app mostra come **Verificato**.

## Kit iniziali

`sets/<id>/set.json` raggruppa elementi che le persone aggiungono spesso insieme:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` fino a 200 caratteri, `icon` un nome Lucide, e da 2 a 12 elementi di tipo `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` o `plugin`. Ognuno deve essere nella galleria e non ritirato. I `tags` di un kit (in `item.json`) sono anche le sue parole di corrispondenza durante l'onboarding: viene suggerito un kit i cui tag hanno parole in comune con ciò che qualcuno dice di voler fare. Dai a ogni kit almeno tre tag.

## Elenchi

`lists/<id>.json` contiene contenuti che Casama legge al posto della sua copia integrata (D-372). Non è un elemento: nessuna cartella né `item.json`, solo un `name`, una `version`, una data `updated` e i campi dell'elenco. Un elenco che non si riesce a leggere, o un campo omesso, ripiega sulla copia integrata, e i testi della galleria compaiono nell'app solo in inglese.

| File | Contiene |
| --- | --- |
| `search-words.json` | `words`: parole aggiuntive che una ricerca nella galleria fa corrispondere, `{ "email": ["mail", "inbox"] }`, fino a 12 per chiave. Letto dall'app, da `gallery.search` dei bot e dal server MCP. |
| `welcome.json` | `focus`: le scelte della chat di benvenuto per id fisso (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), ciascuna con `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), fino a 4 `starters` (id di bot) e 4 `apps`. |
| `starters.json` | Suggerimenti per le schermate vuote: `library` (fino a 9 elementi con `id`, `label`, `prompt`, `icon` Lucide, `hue`), `tasks` e `support` (fino a 6 elementi con `id`, `text`). |
| `app-curation.json` | Campi di visualizzazione solo per le app integrate: `apps` (`id`, `name` facoltativo, `description`, `color`, `featured`), `order` e `starter_apps` (fino a 8 id per una chat vuota). Accesso, scope e indirizzi dei server restano nel codice. |

Lo strumento di verifica li scrive in `lists.json` come record `{ type: "list", id, name, version, updated, document }`. I server leggono `lists.json` solo dalla galleria principale, mai da un catalogo aggiunto.

I 26 bot iniziali integrati in Casama si trovano anche in `bots/` con i loro id, e la copia della galleria prevale su quella integrata.

## Pacchetti

Un pacchetto è elencato come qualsiasi plugin: una voce `plugins/<id>/plugin.json` fissata a un commit verificato. Quando la cartella a quel commit contiene un `com.casama/pack.json`, il server lo mostra nello scaffale **Pacchetti** con ciò che contiene (ricavato dalla cartella, in cache per commit), e i kit iniziali compaiono sullo stesso scaffale. Installare un pacchetto dell'elenco conta per l'utilizzo e le ricompense della voce del plugin. Vedi [Pacchetti](/develop/packs) per il formato.

## I file scritti dallo strumento di verifica

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| File | Contiene |
| --- | --- |
| `index.json` | Temi, combinazioni di colori, sfondi e competenze. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Gli altri tipi, un file ciascuno. |
| `lists.json` | Gli [elenchi](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | I prompt degli aggiornamenti e della configurazione: `{ schema: 1, items: [{ id, version, text }] }` (vedi [Prompt](#prompts)). |
| `prompts/versions.json` | La versione di ogni prompt e lo sha256 del suo testo; un testo modificato riceve la versione successiva. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` su tutti i file qui sopra. `created` è la data `updated` più recente del catalogo. |
| `manifest.sig` | Scritto in CI da `node sign.mjs`, mai incluso in un commit. |

`index.json` contiene sempre e solo i quattro tipi originali, perché le app e i server precedenti agli altri tipi non possono leggerli; ogni nuovo tipo ha un file proprio. Ogni file di elenco è `{ "schema": 1, "items": [...] }`, e ogni record ha questo aspetto:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

I campi compaiono solo quando l'elemento li ha: `category`, `icon`, `description`, `requires` (ciò di cui uno stile ha bisogno dall'app), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` e `tested`. `document` è ciò che serve a una scheda o a un'installazione senza un'altra richiesta; per una routine o un bot con input ha i valori predefiniti già compilati, e `template` conserva i campi con i loro segnaposto. `sha256` copre tutti i file della cartella (percorso ordinato, lunghezza e byte), e le installazioni lo verificano.

## Agenti di coding

`coding-agents.json` è l'elenco degli [agenti di coding](/guide/coding-agents) che i bot possono usare. Lo scrive Casama; le pull request dall'esterno vengono rifiutate, e lo strumento di verifica lo convalida ma non lo riscrive mai. Un server lo legge solo dalla galleria principale, solo quando il manifest firmato lo copre, e altrimenti usa il proprio elenco integrato. Una voce che il server non riesce a leggere, o con un `min_server` più recente del server, viene saltata e si mantiene la voce integrata con quell'id.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` ha un modello per ogni posto in `where` (`my_computer`, `bot_computer`). Gli unici segnaposto sono `{task}`, `{folder}` e `{result_file}`, come parole intere; il server ne mette i valori tra virgolette. Ogni comando in un modello inizia con `bin`; virgolette, `;`, `&&`, `||`, `|` e redirezioni come `2>&1` sono consentite, mentre `$`, backtick e altri segnaposto non lo sono.
- `result`: `json_result`, `marker` (con `{result_file}`), `json_field:<name>`, `stream_json` o `tail`.
- Facoltativi: `browser` (`claude` o `codex`, i flag degli strumenti del browser), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Gli agenti diversi da Claude Code, Codex, Cursor, Pi e T3 Code richiedono un Consenti su ogni computer.

## Prompt

`prompts/<id>.md` contiene il testo che i bot seguono per gli aggiornamenti e per l'intervista di configurazione (D-374). Un server legge `prompts.json` dal suo catalogo principale ogni 15 minuti, mai da una fonte aggiuntiva, e usa la copia integrata per ogni prompt mancante o che non supera il controllo, così una pull request revisionata cambia ciò che fa ogni bot senza un deploy.

| Id | A cosa serve |
| --- | --- |
| `checkin.brief` | Il riepilogo mattutino. |
| `checkin.scan` | I controlli degli aggiornamenti. |
| `checkin.setup_scan` | Aggiunto al primo controllo dopo la configurazione. |
| `checkin.reason.connection`, `checkin.reason.event` | Aggiunti a un controllo avviato da una connessione a un'app o da una modifica in un'app. |
| `setup.guide` | L'intervista di configurazione. |

Le parti che il codice controlla non sono in questi file e non possono esserci: la riga iniziale del riepilogo ("Write my morning brief for today."), quella del controllo ("Check-in scan."), le risposte "Quiet day" e `NOTHING_NEW` e il "You're all set." del riepilogo della configurazione. Il server le aggiunge attorno al testo, e lo strumento di verifica rifiuta un file che le contiene. I testi vanno da 20 a 8000 caratteri.

`node check.mjs` assegna a un prompt modificato la versione successiva; `--check` fallisce quando `prompts.json` o `versions.json` non sono aggiornati. Una pull request che modifica un prompt esegue le valutazioni dei prompt su un modello reale (`packages/evals/src/prompts.ts`, il job `prompts` in `.github/workflows/evals.yml`): un riepilogo tranquillo inizia ancora con "Quiet day", un controllo vuoto risponde ancora `NOTHING_NEW`, e l'intervista di configurazione si apre ancora con una scheda. Girano anche ogni notte. A mano:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Firma

Un server Casama verifica `manifest.sig`, una firma Ed25519 in base64 sui byte esatti di `manifest.json`, con la chiave pubblica del catalogo, poi confronta ogni file JSON che legge con gli hash del manifest. Per firmare il tuo catalogo:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` è un PEM PKCS8 o un seed grezzo di 32 byte in base64; la chiave pubblica sono i 32 byte grezzi in base64. Conserva la chiave privata tra i segreti della tua CI, mai nel repository.

## Vedi anche

- [Formato dei modelli di bot](/develop/bot-templates)
- [Plugin](/develop/plugins)
- [Sviluppare con agenti IA](/develop/agents): la competenza `casama-gallery` aggiunge elementi per te
