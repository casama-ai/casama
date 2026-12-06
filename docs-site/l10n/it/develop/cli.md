# CLI

`casama` è il client a riga di comando di Casama. Funziona con qualsiasi server Casama: accedi, gestisci gli spazi di lavoro e le loro persone, le chiavi dei modelli e i bot, chatta con un bot e guardalo lavorare, leggi e gestisci conversazioni, approvazioni, routine, attività, monitoraggi, memoria, competenze, plugin, app, segreti, conoscenza, canali, progetti, la Libreria e la fatturazione, entra nel computer di un bot, sposta routine e competenze come file, e gestisci il tuo server. Ogni comando può stampare JSON per gli script.

## Installazione

### Homebrew (macOS e Linux)

```sh
brew install stackwares/tap/casama
```

### Binari delle release

Ogni release della CLI su [GitHub](https://github.com/casama-ai/casama-releases/releases) (con tag `cli-v<version>`) ha un binario nativo per ogni piattaforma, con accanto un file di checksum SHA-256:

| Piattaforma | File |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

Il binario è autonomo: non serve il runtime di Dart.

### Dal codice sorgente

Con l'[SDK Dart](https://dart.dev/get-dart) 3.13 o successivo e un clone del repository:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Collegati e accedi

La CLI comunica con Casama Cloud (`https://api.casama.ai`) finché non la indirizzi altrove. Per il tuo server, salvane l'indirizzo una volta, poi accedi:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` chiede la password (o legge `CASAMA_PASSWORD`). Se il tuo account ha l'accesso in due passaggi, chiede il codice della tua app di autenticazione (o accetta `--code`, o `CASAMA_2FA_CODE`). Con `--magic-link`, ti invia per email un codice monouso e ti chiede di digitarlo, invece di usare una password. In uno script, accedi con un codice in due esecuzioni: `casama login -e <email> --magic-link </dev/null` invia l'email e si ferma (non c'è nessun codice in input), poi `casama login -e <email> --magic-code <code>` accede senza inviarne un'altra.

La maggior parte dei comandi lavora in uno spazio di lavoro. Impostane uno predefinito per non dover passare `--org` ogni volta:

```sh
casama org list
casama org use acme
```

### Dove stanno le impostazioni

| File | Cosa contiene |
| --- | --- |
| `~/.config/casama/config.json` | L'`api_url` salvato e l'`org` predefinito |
| `~/.config/casama/session.json` | La tua sessione (token di accesso e di refresh), leggibile solo da te |

Su Windows la cartella è `%APPDATA%\casama`. Imposta `CASAMA_CONFIG_DIR` per usare un'altra cartella, ad esempio una per server. La CLI rinnova la sessione da sola; `casama logout` la elimina.

L'indirizzo dell'API viene preso, in ordine, da: `--api`, `CASAMA_API_URL`, l'`api_url` salvato e infine `https://api.casama.ai` (Casama Cloud). `casama config` mostra quello in uso.

## Opzioni globali

| Opzione | Significato |
| --- | --- |
| `--api <url>` | URL di base dell'API per questo comando |
| `--json` | Stampa JSON invece di testo (vedi [Script](#scripting-with-json)) |
| `--version` | Stampa la versione della CLI |
| `-h`, `--help` | Aiuto per qualsiasi comando, anche `casama help <command>` |

Metti le opzioni globali prima del comando: `casama --json bot list`.

Molti comandi accettano `--org` (`-o`): lo slug o l'id di uno spazio di lavoro. Senza, usano quello predefinito impostato con `casama org use`. I bot si possono indicare per id o per nome (senza distinzione tra maiuscole e minuscole).

I comandi che eliminano, revocano, reimpostano o spendono denaro si limitano a dire cosa farebbero, a meno che tu non passi `--yes` (`-y`). Con `--json` stampano `{"would": ..., "confirm": "--yes"}`. Le opzioni di testo lungo (`--persona`, `--instructions`, `--notes` e simili) accettano `@file` per leggere il testo da un file.

## Comandi

### Account e accesso

| Comando | Cosa fa |
| --- | --- |
| `casama config [--api-url <url>]` | Mostra l'indirizzo dell'API e la cartella di configurazione; con `--api-url`, salva l'indirizzo |
| `casama signup --email <email> [--password <pw>]` | Crea un account. Se il server invia un'email di conferma, conferma, poi accedi. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Accedi. `-e` è l'abbreviazione di `--email`. `--code` è il codice dell'accesso in due passaggi; `--magic-code` è il codice monouso ricevuto via email. |
| `casama logout` | Dimentica la sessione salvata |
| `casama whoami` | La tua email e i tuoi spazi di lavoro, con il tuo ruolo in ciascuno |
| `casama pair` | Mostra un codice QR che fa accedere un telefono con il tuo account, sul server a cui punta questa CLI. Funziona una sola volta, per cinque minuti. Non condividerlo: chi lo scansiona accede come te. |
| `casama account export [-o <file.zip>]` | Scarica tutto ciò che puoi vedere come ZIP di file JSON (predefinito `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Elimina il tuo account e gli spazi di lavoro di cui sei l'unico proprietario, dopo un periodo di tolleranza. Ti chiede di digitare la tua email, a meno che tu non passi `--confirm`. |

`--email` può arrivare anche da `CASAMA_EMAIL`, e `--password` da `CASAMA_PASSWORD`.

`pair` funziona con qualsiasi server, compreso Casama Cloud. Se il server risponde solo sul tuo computer o sulla tua rete, `pair` te lo dice: a un telefono che si trova altrove serve prima l'[accesso remoto](#self-hosting-selfhost) (`casama selfhost remote on`).

### Spazi di lavoro: `org` e `invite`

| Comando | Cosa fa |
| --- | --- |
| `casama org list` | I tuoi spazi di lavoro: slug, nome e ruolo |
| `casama org create <name> [--slug <slug>]` | Crea uno spazio di lavoro; ne diventi il proprietario |
| `casama org use <slug or id>` | Imposta lo spazio di lavoro predefinito per gli altri comandi |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Invita qualcuno nello spazio di lavoro predefinito, o in `--org` (il ruolo predefinito è `member`) |
| `casama invite accept <token>` | Unisciti a uno spazio di lavoro con un token di invito |
| `casama org members` | Le persone nello spazio di lavoro e i loro ruoli |
| `casama org invites` | Inviti via email in sospeso |
| `casama org invite-resend <invite id>` | Invia di nuovo l'email di un invito in sospeso |
| `casama org invite-revoke <invite id> [--yes]` | Annulla un invito in sospeso |
| `casama org invite-batch <file> [--role member\|admin]` | Invita molte persone da un file di indirizzi email |
| `casama org invite-links` | I link di invito con cui le persone possono unirsi |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Crea un link di invito |
| `casama org invite-link-delete <link id> [--yes]` | Disattiva un link di invito |
| `casama org requests` | Le persone in attesa di unirsi tramite un link che richiede approvazione |
| `casama org request <request id> approve\|deny` | Approva o rifiuta una richiesta di adesione |
| `casama org rename <new name>` | Cambia il nome dello spazio di lavoro |
| `casama org settings [key=value ...]` | Mostra le impostazioni dello spazio di lavoro, o ne modifica alcune |
| `casama org mcp-keys` | Le chiavi che altri strumenti usano per raggiungere lo spazio di lavoro tramite MCP |
| `casama org mcp-key-create <name>` | Crea una chiave MCP. La chiave viene mostrata una sola volta. |
| `casama org mcp-key-delete <key id> [--yes]` | Revoca una chiave MCP; gli strumenti che la usano smettono di funzionare |
| `casama org git-sync` | Mostra la sincronizzazione Git dei file dello spazio di lavoro |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Imposta o cambia il repository Git con cui si sincronizzano i file dello spazio di lavoro |
| `casama org git-sync-run` | Sincronizza con Git adesso |
| `casama org git-sync-off [--yes]` | Rimuove la configurazione della sincronizzazione Git |
| `casama org encryption` | Mostra lo stato della cifratura dello spazio di lavoro. Le modifiche alle chiavi si fanno solo tramite API. |

Tutti i comandi `org`, tranne `list`, `create` e `use`, accettano `--org`. Quando il server non ha un fornitore di email, `org invite` stampa la riga `casama invite accept <token>` da inviare tu stesso alla persona.

### Chiavi dei modelli: `credential`

Le chiavi dei modelli vengono conservate nella cassaforte del server e non vengono più mostrate. `key` è un alias di `credential`.

| Comando | Cosa fa |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Aggiunge una chiave. La chiede (o legge `CASAMA_MODEL_KEY`) quando manca `--key`. `--label` vale `Default` per impostazione predefinita. |
| `casama credential list` | Le chiavi nello spazio di lavoro: id, fornitore, etichetta, ultimi 4 caratteri e stato del test. Un piano ChatGPT mostra invece il suo account e il suo stato. |
| `casama credential test <id> [--model <model>]` | Verifica una chiave con una chiamata da un token. Esce con 1 se non riesce. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Collega il tuo piano ChatGPT nel browser, così i tuoi bot possono usarlo al posto di una chiave API. Solo tu puoi usare il piano. `--no-browser` stampa solo il link. |
| `casama credential remove <id>` | Elimina una chiave (un accesso ChatGPT viene prima revocato) |

`add`, `list` e `chatgpt` accettano `--org`. `--provider` è uno tra: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Per `openai_compatible`, passa `--base-url` (ad esempio `http://localhost:11434/v1`); la chiave è facoltativa. Collega `chatgpt` con `credential chatgpt`, non con `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Bot: `bot`

| Comando | Cosa fa |
| --- | --- |
| `casama bot list` | I bot che puoi usare: id, nome, stato, modello principale e visibilità |
| `casama bot create <name> --credential <id> [options]` | Crea un bot |
| `casama bot show <bot>` | Modello, autonomia, budget, visibilità e personalità di un bot |
| `casama bot export <bot> [--out <file>] [--memories]` | Il bot come file condivisibile. Non contiene chiavi, e i ricordi solo con `--memories`. Lo stampa, a meno che non venga indicato `--out`. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Crea un bot da un file generato da `bot export`. Ricordi e routine vengono inclusi, a meno che tu non li escluda. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Crea un link con cui qualcun altro può aggiungere una copia del bot. Funziona per 30 giorni per impostazione predefinita (da 1 a 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Mostra gli aggiornamenti proattivi del bot, o li modifica: l'orario del riepilogo giornaliero, ogni quanto controllare (da 1 a 24 ore) e quanto spendere al massimo al giorno (fino a 100) |
| `casama bot starters <bot>` | I primi messaggi suggeriti per la chat vuota del bot |

Opzioni di `bot create`:

| Opzione | Significato |
| --- | --- |
| `-k`, `--credential <id>` | Chiave per i modelli del bot (obbligatoria) |
| `-m`, `--model <model>` | Modello principale. Il predefinito è quello del server per il fornitore della chiave oppure, se non ce n'è uno (un piano ChatGPT, un endpoint personalizzato), il primo modello elencato dalla chiave. |
| `--fallback <model>` | Un modello di riserva sulla stessa chiave; ripeti per aggiungerne altri, in ordine |
| `--cheap-model <model>` | Un modello più economico per riassunti, memoria e aggiornamenti. Senza, riassunti e memoria usano il modello piccolo del fornitore (con il principale come riserva) e gli aggiornamenti usano il principale. |
| `--persona <text>` | Le istruzioni, oppure `@file.md` per leggerle da un file |
| `--autonomy <level>` | `ask_always`, `ask_risky` (predefinito) o `autonomous` |
| `--private` | Solo tu puoi vedere e usare il bot |
| `--run-budget <usd>` | Il massimo che può spendere una singola esecuzione |
| `--daily-budget <usd>` | Il massimo che il bot può spendere in un giorno |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Chat: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Con un messaggio, `chat` lo invia, segue l'esecuzione in streaming ed esce. Senza, avvia una chat interattiva; una riga vuota, `/exit` o `/quit` la chiude. Ogni chiamata avvia una nuova conversazione e ne stampa l'id; passa `-c <id>` (`--conversation`) per continuarne una.

La risposta va su stdout. I passaggi degli strumenti (`→ tool`, `✓ result`, `✗ error`), i ricordi, le competenze e il riepilogo dei costi vanno su stderr, così puoi passare in pipe solo la risposta:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

In un terminale, premi Ctrl+C una volta per annullare l'esecuzione, due volte per uscire. (Su Windows, Ctrl+C chiude la CLI senza annullare l'esecuzione; usa `casama runs cancel`.)

### Conversazioni: `chats`

| Comando | Cosa fa |
| --- | --- |
| `casama chats list <bot>` | Le conversazioni di un bot, dalla più recente |
| `casama chats show <conversation id> [--limit <n>]` | Stampa una conversazione: chi, quando e cosa è stato detto. `-n` è l'abbreviazione di `--limit`: solo gli ultimi `n` messaggi. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Scarica una conversazione (predefinito Markdown). La stampa, a meno che non venga indicato `--out`. |
| `casama chats rename <conversation id> <title>` | Dà un nuovo titolo a una conversazione |
| `casama chats share <conversation id> [--stop]` | Crea un link pubblico di sola lettura; `--stop` disattiva il link |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Modifica un messaggio inviato. La conversazione si dirama in quel punto e il bot risponde di nuovo. |
| `casama chats branch <conversation id> --from <message id>` | Passa al ramo che contiene un messaggio (creato modificando un messaggio) |
| `casama chats message-delete <conversation id> <message id> --yes` | Elimina un messaggio |
| `casama chats delete <conversation id> --yes` | Elimina una conversazione |
| `casama chats clear <bot> --yes` | Elimina tutte le conversazioni di un bot |

`list` e `clear` accettano `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Esecuzioni: `runs`

| Comando | Cosa fa |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Segue in streaming gli eventi di un'esecuzione finché non termina, a partire da dopo `seq` (predefinito 0) |
| `casama runs cancel <run id>` | Annulla un'esecuzione e le esecuzioni di aiuto che ha avviato |
| `casama runs show <run id>` | Una singola esecuzione: stato, bot, tempi e costo |
| `casama runs usage <run id>` | Cosa ha usato un'esecuzione e quanto è costata |

`runs watch` recupera gli eventi che ti sei perso, poi segue in diretta, e si riconnette da solo se la connessione cade.

### Approvazioni: `approvals`

| Comando | Cosa fa |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Le approvazioni che i bot stanno chiedendo (predefinito `pending`) |
| `casama approvals approve <approval id> [--always]` | Consente ciò che un bot chiede di fare; `--always` consente anche quello strumento d'ora in poi |
| `casama approvals deny <approval id>` | Lo rifiuta |

### Routine: `routines`

| Comando | Cosa fa |
| --- | --- |
| `casama routines list [--bot <bot>]` | Le routine dello spazio di lavoro, o quelle di un bot |
| `casama routines show <routine id>` | Una singola routine: pianificazione, stato e istruzioni |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Crea una routine per un bot |
| `casama routines edit <routine id> [options]` | Modifica una routine. Cambiano solo le opzioni che passi. |
| `casama routines run <routine id> [--watch]` | Esegue subito una routine; `-w` segue l'esecuzione in streaming finché non termina |
| `casama routines delete <routine id> --yes` | Elimina una routine |

Opzioni di `routines create` e `routines edit`:

| Opzione | Significato |
| --- | --- |
| `--name <name>` | Nome della routine |
| `--schedule <cron>` | Pianificazione cron, come `"0 9 * * 1-5"` (giorni feriali alle 9) |
| `--at <time>` | Esegue invece una sola volta a quest'ora, come `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Cosa deve fare il bot, oppure `@file` |
| `--timezone <zone>` | Fuso orario IANA, come `Europe/Berlin` |
| `--ends-at <date>` | Si ferma dopo questa data |
| `--max-runs <n>` | Si ferma dopo questo numero di esecuzioni |
| `--notify`, `--no-notify` | Ti avvisa quando finisce |
| `--enable`, `--disable` | Solo `edit`: attiva o disattiva la routine |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Attività: `tasks`

| Comando | Cosa fa |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Le attività dello spazio di lavoro. Quelle completate sono nascoste, a meno che tu non passi `--all`. `-s` è l'abbreviazione di `--status`. |
| `casama tasks add <title> [options]` | Aggiunge un'attività |
| `casama tasks edit <id> [options]` | Modifica un'attività. Cambiano solo le opzioni che passi. |
| `casama tasks done <id>` | Segna un'attività come completata |
| `casama tasks comment <id> <text>` | Aggiunge un commento |
| `casama tasks comments <id>` | Mostra i commenti di un'attività |
| `casama tasks delete <id> --yes` | Elimina un'attività e i suoi commenti |

Opzioni di `tasks add` e `tasks edit`:

| Opzione | Significato |
| --- | --- |
| `--title <title>` | Solo `edit`: nuovo titolo |
| `--bot <bot>` | Assegna l'attività a questo bot (nome o id) |
| `--due <date>` | Data di scadenza, come `2026-12-01` |
| `--notes <text>` | Dettagli, oppure `@file` |
| `--status <status>` | `todo` (predefinito per `add`), `in_progress`, `in_review`, `blocked` o `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` o `none` |
| `--label <label>` | Solo `add`: un'etichetta; ripeti per aggiungerne altre |
| `--done` | Solo `edit`: la segna come completata |

### Monitoraggi: `watchers`

Un monitoraggio controlla una pagina e sveglia un bot quando cambia.

| Comando | Cosa fa |
| --- | --- |
| `casama watchers list <bot>` | I monitoraggi di un bot |
| `casama watchers add <bot> <url> [options]` | Monitora una pagina |
| `casama watchers edit <id> --pause\|--resume` | Smette di controllare per ora, o ricomincia |
| `casama watchers delete <id> --yes` | Ferma ed elimina un monitoraggio |

Opzioni di `watchers add`:

| Opzione | Significato |
| --- | --- |
| `--name <name>` | Un nome per il monitoraggio (predefinito: l'indirizzo) |
| `--anchor <text>` | Confronta a partire da questo testo (un'etichetta subito prima della parte che conta) |
| `--chars <n>` | Quanti caratteri dopo l'ancora confrontare |
| `--condition <words>` | Cosa conta come modifica per cui vale la pena svegliare il bot, a parole |
| `--every <minutes>` | Controlla ogni tot minuti |
| `--where server\|mine` | `server` legge le pagine pubbliche; `mine` legge le pagine con accesso nel tuo browser |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Memoria: `memory`

| Comando | Cosa fa |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | I ricordi di un bot, prima quelli fissati (contrassegnati con `*`). `-s` è l'abbreviazione di `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Modifica il testo di un ricordo o lo fissa perché venga sempre ricordato |
| `casama memory delete <bot> <memory id> --yes` | Fa dimenticare a un bot un ricordo |
| `casama memory import <bot> <file or -> [--dry-run]` | Salva i ricordi dalla risposta che un altro assistente ha dato a `import-prompt`; `-` legge lo standard input. `--dry-run` mostra cosa verrebbe salvato e non salva nulla. |
| `casama memory import-prompt` | Stampa un prompt da incollare in un altro assistente (ChatGPT, Claude) perché elenchi ciò che sa di te |

### Utilizzo: `usage`

| Comando | Cosa fa |
| --- | --- |
| `casama usage [--period day\|month]` | Costi e token per bot dall'inizio del giorno o del mese (predefinito `month`). Il tempo del computer in cui non ha lavorato nessun bot compare su una riga a parte. |

### Computer: `computer`

Ogni comando `computer`, tranne `status`, agisce su un solo computer: `--computer <id>` (`-c`), oppure il computer del team dello spazio di lavoro se lo ometti. Accettano tutti `--org`.

| Comando | Cosa fa |
| --- | --- |
| `casama computer status` | I computer dello spazio di lavoro: id, nome, stato, profilo e ultima attività |
| `casama computer start` | Avvia il computer, o lo riattiva dalla sospensione |
| `casama computer stop` | Salva i suoi file nell'archivio e lo mette in sospensione |
| `casama computer shell` | Apre un terminale interattivo al suo interno; digita `exit` per uscire |
| `casama computer files ls [path]` | Elenca il contenuto di una cartella |
| `casama computer files get <path> [-O <local file>]` | Scarica un file su stdout, oppure in un file con `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Carica un file |
| `casama computer files rm <path>` | Elimina un file |
| `casama computer checkpoints` | I punti di ripristino, dal più recente |
| `casama computer restore <checkpoint id>` | Torna a un punto di ripristino. Sostituisce i file del computer. |
| `casama computer checkpoint [--label <name>]` | Crea subito un punto di ripristino (etichetta predefinita `Saved from the CLI`) |
| `casama computer restart` | Va in sospensione e riparte. I file vengono conservati. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Ripristina un sistema pulito, mantenendo i tuoi file. `--erase` svuota anche la cartella home, come un computer nuovo. Prima viene salvato un punto di ripristino, a meno che non usi `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Riavvia subito sul sistema più recente. I file vengono conservati; le finestre e i programmi aperti si chiudono. `--force` riavvia anche mentre è in esecuzione un comando. |
| `casama computer processes` | I programmi in esecuzione sul computer |
| `casama computer kill <pid>` | Ferma un programma tramite il suo PID (vedi `processes`) |
| `casama computer screenshot [-O <file>]` | Salva un'immagine dello schermo (predefinito `screenshot.png`) |
| `casama computer vitals` | Uso attuale di CPU, memoria e disco |
| `casama computer storage` | Spazio su disco usato, per categoria |
| `casama computer storage-clean [--yes]` | Libera spazio rimuovendo cache e file temporanei (mai `~/workspace`) |
| `casama computer history` | Cosa è successo al computer, dal più recente |
| `casama computer usage` | Tempo e costo del computer questo mese |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Vedi [Computer](/guide/computers) per sapere cos'è il computer di un bot.

### Competenze: `skills`

| Comando | Cosa fa |
| --- | --- |
| `casama skills catalog [query]` | Le competenze che puoi installare; aggiungi parole per cercare |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Installa una competenza del catalogo, o una competenza da un URL GitHub. `--bot` la installa per un solo bot; `--gallery` indica che l'id è un id della galleria. Una competenza di GitHub mostra prima un'anteprima; `--yes` la installa. |
| `casama skills stats <skill id>` | Quanto spesso viene usata una competenza e quanto spesso funziona |
| `casama skills update <skill id> [--yes]` | Mostra l'aggiornamento in sospeso di una competenza; `--yes` lo applica |

### Plugin: `plugins`

I plugin portano su un bot competenze e strumenti da un repository Git. Vedi [Plugin](/develop/plugins).

| Comando | Cosa fa |
| --- | --- |
| `casama plugins list --bot <bot>` | I plugin installati su un bot |
| `casama plugins preview <git url> [--commit <sha>]` | Cosa installerebbe un plugin e a cosa può accedere |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Installa un plugin. Mostra prima l'anteprima; `--yes` installa. Un `--secret NAME` senza valore chiede il valore. `--device` lo esegue sul tuo computer. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Mostra cosa cambia un aggiornamento; `--yes` lo applica |
| `casama plugins settings <plugin id> key=value...` | Modifica le impostazioni di un plugin |
| `casama plugins remove <plugin id> --yes` | Rimuove un plugin dal suo bot |

### App: `apps`

| Comando | Cosa fa |
| --- | --- |
| `casama apps list [--connected]` | Le app che puoi collegare (Slack, GitHub, ...) e quali sono collegate; `--connected` mostra solo le tue connessioni, con i loro id |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Collega un'app. L'accesso si apre nel browser e il comando lo aspetta fino a 3 minuti. Il metodo predefinito è il migliore offerto dall'app; senza `--api-key` la chiede. |
| `casama apps test <connection id \| app id \| name>` | Verifica che una connessione funzioni ed elenca i suoi strumenti |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Cambia quanto è rischioso uno strumento, così i bot chiedono prima; ripeti `--risk` per altri strumenti |
| `casama apps remove <connection> --yes` | Scollega un'app |

### Segreti: `secrets`

I segreti sono chiavi API e password che i bot possono usare. La CLI non ne mostra mai i valori.

| Comando | Cosa fa |
| --- | --- |
| `casama secrets list` | I nomi dei segreti e dove possono essere usati |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Salva un segreto. `--host` è un host a cui può essere inviato; ripeti per aggiungerne altri. `--bot` lo limita a un bot (predefinito: tutti); ripeti per aggiungerne altri. `--kind totp` salva un seed per l'accesso in due passaggi. Senza `--value` lo chiede, senza mostrare nulla a schermo. |
| `casama secrets remove <id \| name> --yes` | Elimina un segreto |
| `casama secrets requests [--all]` | I segreti che i bot ti stanno chiedendo; `--all` include le richieste già evase e scadute |
| `casama secrets fulfill <request id> [--value <secret>]` | Dà a un bot il segreto che ha chiesto. Senza `--value` lo chiede. |
| `casama secrets decline <request id>` | Risponde di no a un bot |

### Conoscenza: `knowledge`

Le fonti di conoscenza sono siti web, repository e file in cui i bot possono cercare.

| Comando | Cosa fa |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Le fonti di conoscenza dello spazio di lavoro, o quelle di un bot |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Aggiunge una fonte |
| `casama knowledge sync <id>` | Rilegge subito una fonte |
| `casama knowledge remove <id> --yes` | Elimina una fonte e ciò che ne è stato letto |

Opzioni di `knowledge add`:

| Opzione | Significato |
| --- | --- |
| `-b`, `--bot <bot>` | Assegna la fonte a un solo bot (predefinito: tutto lo spazio di lavoro) |
| `--url <url>` | Un sito web da leggere |
| `--max-pages <n>` | Le pagine da leggere dal sito web |
| `--repo <url>` | L'URL di un repository GitHub |
| `--sync-every-hours <n>` | Ogni quante ore rileggere il repository |
| `-f`, `--file <file>` | Un file da caricare; ripeti per aggiungerne altri |
| `--integration <id>` | L'id di una connessione da cui leggere, usato con `--documents` |
| `--documents <json>` | Un elenco JSON di `{tool, args, title}`, oppure `@file` |

### Canali: `channels`

I canali sono i posti in cui si può raggiungere un bot.

| Comando | Cosa fa |
| --- | --- |
| `casama channels list --bot <bot>` | I canali di un bot |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Aggiunge un canale. `<kind>` è `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` o `jira`. Ogni opzione si può ripetere; un `--secret key` senza valore chiede il valore. Per Slack usa `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Collega un bot a Slack. Apre la pagina di installazione di Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Rinomina un canale, sostituisce i mittenti consentiti, o lo attiva o disattiva |
| `casama channels events <id>` | I messaggi recenti in entrata e in uscita da un canale |
| `casama channels remove <id> --yes` | Elimina un canale |

### Progetti: `projects`

Un progetto ha un obiettivo, un piano e delle tappe che un bot responsabile porta avanti.

| Comando | Cosa fa |
| --- | --- |
| `casama projects list` | I progetti dello spazio di lavoro |
| `casama projects show <project id>` | Un singolo progetto con il suo piano e le sue tappe |
| `casama projects create <name> --bot <bot> [options]` | Avvia un progetto guidato da un bot |
| `casama projects edit <project id> [options]` | Modifica un progetto. Cambiano solo le opzioni che passi. |
| `casama projects approve-plan <project id>` | Approva il piano proposto, così il bot inizia a lavorare |
| `casama projects signoff <project id> <milestone id>` | Convalida una tappa completata |

Opzioni di `projects create` e `projects edit`:

| Opzione | Significato |
| --- | --- |
| `--title <title>` | Solo `edit`: nuovo nome |
| `--status <status>` | Solo `edit`: `active`, `paused`, `cancelled` o `done` |
| `--goal <text>` | A cosa serve il progetto, oppure `@file` |
| `--done <text>` | Quando si considera completato, oppure `@file` |
| `--plan <markdown>` | Solo `edit`: il piano, oppure `@file` |
| `--budget <usd>` | Limite di spesa in USD |
| `--deadline <date>` | Data di scadenza, come `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Lascia che il bot continui a lavorare senza chiedere |

### Libreria: `library`

La Libreria contiene i file e le pagine creati dai tuoi bot.

| Comando | Cosa fa |
| --- | --- |
| `casama library list [options]` | I file e le pagine creati dai bot |
| `casama library show <id>` | I dettagli di un file o di una pagina |
| `casama library download <id> [--out <path>]` | Salva un file o una pagina su questo computer. `-O` è l'abbreviazione di `--out`: un file o una cartella (predefinito: il nome dell'elemento, nella cartella corrente). |
| `casama library duplicate <id>` | Crea una copia |
| `casama library rename <id> <new title>` | Gli dà un nuovo titolo |
| `casama library delete <id> --yes` | Lo elimina. Si può ripristinare per 30 giorni, poi sparisce. |
| `casama library restore <id>` | Recupera qualcosa eliminato negli ultimi 30 giorni (vedi `list --deleted`) |

Opzioni di `library list`:

| Opzione | Significato |
| --- | --- |
| `--project <id>` | Solo questo progetto |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` o `file` |
| `-s`, `--search <words>` | Cerca nei titoli |
| `--bot <bot>` | Solo ciò che ha creato questo bot |
| `--deleted` | Mostra ciò che è stato eliminato negli ultimi 30 giorni |
| `--limit <n>` | Quanti, da 1 a 100 |

### Fatturazione: `billing`

| Comando | Cosa fa |
| --- | --- |
| `casama billing show` | Piano, periodo, posti e crediti |
| `casama billing usage` | L'utilizzo fatturabile di questo mese e le voci di credito recenti |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Avvia il pagamento per un piano (il periodo predefinito è `monthly`). Un cambio di piano può comportare un addebito, quindi senza `--yes` si limita a dire cosa succederebbe. Apre la pagina di pagamento, a meno che non usi `--no-browser`. |
| `casama billing portal [--no-browser]` | Apre la pagina per gestire metodi di pagamento e fatture. Con `--no-browser` stampa solo il link. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Routine e competenze come file: `files`

| Comando | Cosa fa |
| --- | --- |
| `casama files export <folder>` | Scrive le routine e le competenze dello spazio di lavoro in una cartella |
| `casama files import <folder> [--dry-run]` | Crea e aggiorna routine e competenze da una cartella. Esce con 1 se qualche file ha avuto un errore. |

Entrambi sono per gli amministratori dello spazio di lavoro. `import` salta i file e le cartelle il cui nome inizia con `.` (quindi `.git` è al sicuro), non elimina mai nulla e stampa `+` per ciò che è stato creato, `~` per ciò che è stato aggiornato e `!` per gli errori. Vedi [Routine e competenze come file](/develop/workspace-files) per il formato.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Siti e domini: `sites` e `domains`

| Comando | Cosa fa |
| --- | --- |
| `casama sites list` | I siti pubblicati dello spazio di lavoro |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Mette una pagina sul web all'indirizzo `<name>.<sites zone>`; la pagina diventa pubblica |
| `casama sites unpublish <page id>` | La toglie dal web; la pagina torna privata |
| `casama domains list` | I domini e il loro stato |
| `casama domains show <domain>` | Host, stati e record DNS da aggiungere, con ciò che il DNS mostra adesso |
| `casama domains connect <name> [--page <page id>]` | Collega un dominio di tua proprietà (amministratori) e stampa i record da aggiungere |
| `casama domains check <domain>` | Verifica subito il DNS e il certificato |
| `casama domains disconnect <domain>` | Lo scollega; un dominio acquistato resta registrato |

`<domain>` è un nome o un id. L'acquisto, il rinnovo e il trasferimento di un dominio si fanno nell'app. Vedi [Siti e domini](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Self-hosting: `selfhost`

`selfhost` installa ed esegue un server [self-hosted](/self-hosting/) con Docker Compose. Non serve il codice sorgente: `install` scarica la release. Esegui gli altri comandi dalla cartella di installazione, oppure indicala con `--dir <path>` (o `CASAMA_SELFHOST_DIR`). `--dir` va subito dopo `selfhost`: `casama selfhost --dir /srv/casama status`. Quando l'accesso remoto è attivo, `up`, `down`, `status` e `logs` includono il connettore di Casama Link (il suo servizio è `connector`).

| Comando | Cosa fa |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Scarica la release più recente, ne scrive impostazioni e segreti, scarica le immagini e avvia il server |
| `casama selfhost update` | Esegue un backup, installa la release più recente e ne verifica lo stato; torna alle immagini precedenti se la verifica non riesce |
| `casama selfhost license` | Mostra la licenza del server, o gliene assegna una. Vedi [Licenze](/self-hosting/licenses) |
| `casama selfhost license personal` | Ottiene la licenza personale gratuita con il tuo account Casama |
| `casama selfhost cloud-models on [--workspace <name>]` | Fa girare i bot del server sui modelli di Casama Cloud, pagati da uno dei tuoi spazi di lavoro Casama. Richiede che la CLI abbia effettuato l'accesso al server come suo amministratore |
| `casama selfhost cloud-models status` / `off` | Se il server usa i modelli di Casama Cloud e chi paga; `off` riporta ogni bot sulla chiave che usava prima |
| `casama selfhost up` | Avvia lo stack |
| `casama selfhost down` | Ferma lo stack; i dati vengono conservati |
| `casama selfhost status` | I servizi e il loro stato |
| `casama selfhost logs [service...] [-f]` | Le ultime 200 righe di log (servizi predefiniti: `api` e `worker`); `-f` le segue |
| `casama selfhost backup [options]` | Esegue il backup del database, della sua chiave di Vault, degli archivi dei computer, dei file della Libreria e di `.env` in una cartella con data e ora |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Ripristina un backup. Sostituisce i dati attuali. |
| `casama selfhost remote on [options]` | Dà a un server sul tuo computer un indirizzo raggiungibile dal tuo telefono, tramite Casama Link: niente dominio, niente porte aperte. Approva un codice in un browser; lo stack si riavvia con l'indirizzo. |
| `casama selfhost remote off [-v]` | Torna solo a questo computer. Il collegamento e l'indirizzo vengono conservati per la prossima volta. |
| `casama selfhost remote status` | L'indirizzo, se risponde dall'esterno e, se no, dove si ferma |
| `casama selfhost remote link [options]` | Collega a Casama Cloud un server che ha un proprio dominio, così le sue notifiche raggiungono le app dell'App Store e di Google Play. Non viene creato nessun indirizzo. |

Opzioni di `remote on` e `remote link`:

| Opzione | Significato |
| --- | --- |
| `--name <name>` | Come chiamare questo server in Casama Cloud (predefinito: il nome di questa macchina) |
| `--relink` | Ricollega anche se questo server ha già una chiave |
| `--no-browser` | Stampa solo il link; non prova ad aprire un browser |
| `-v`, `--verbose` | Mostra l'output del programma di installazione mentre il server si riavvia |
| `--cloud <url>` | L'indirizzo di Casama Cloud, per un cloud che gestisci tu (o `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Solo `remote on`. Permette alle persone che hai invitato di creare un account mentre l'accesso remoto è attivo, oppure chiude le iscrizioni. Se omesso: chiuse per un nuovo indirizzo, invariate per uno già attivo. |

`remote on` richiede che lo stack sia in esecuzione e che il tuo account sia già sul server: l'accesso remoto chiude le iscrizioni, e fino ad allora il primo account che si iscrive diventa proprietario del server. Crealo prima nell'app o con `casama signup`. Vedi [Usare il tuo server sul telefono](/self-hosting/remote-access) per saperne di più.

Opzioni di `install`: `--domain` (dominio pubblico con HTTPS automatico) o `--local` (solo questa macchina, HTTP semplice). Vedi [Installare su un server](/self-hosting/server).

Opzioni di `backup`:

| Opzione | Significato |
| --- | --- |
| `--out <folder>` | Dove vanno i backup (predefinito `casama-backups`) |
| `--encrypt` | Cifra ogni file con [age](https://age-encryption.org) |
| `--recipient <key>` | Una chiave pubblica age (`age1...`) o una chiave pubblica SSH per cui cifrare; ripeti per aggiungerne altre. Letta anche da `CASAMA_BACKUP_RECIPIENTS` (separate da virgole). |
| `--keep <n>` | Conserva solo gli `n` backup più recenti in `--out` |
| `--keep-days <n>` | Rimuove i backup più vecchi di `n` giorni. Se c'è anche `--keep`, un backup viene rimosso solo quando è fuori da entrambi i limiti. |

La cifratura richiede il programma `age` installato. Per ripristinare un backup cifrato serve `--identity` (il tuo file di identità age). Un backup senza la sua chiave di Vault si ripristina, ma i segreti salvati (chiavi dei modelli, accessi alle app) vanno reinseriti, a meno che la nuova macchina non abbia già la chiave originale. Vedi [Operazioni](/self-hosting/operations) per le pianificazioni dei backup e gli aggiornamenti.

### Avvia un progetto: `init`

`init` crea lo scheletro di un progetto per sviluppare su Casama, con un `AGENTS.md` che spiega al tuo agente di programmazione le regole e i limiti del formato, come verificare il lavoro e dove si trova la documentazione. Funziona offline e non richiede l'accesso.

| Comando | Cosa crea |
| --- | --- |
| `casama init plugin [folder]` | Un plugin [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` con un server MCP Node senza dipendenze in `server/`, una competenza in `skills/<name>/`, un `README.md` e un workflow GitHub che esegue la verifica del plugin |
| `casama init pack [folder]` | Un [pacchetto](/develop/packs): il plugin qui sopra più `com.casama/` con un bot, una routine settimanale e una domanda |
| `casama init skill [folder]` | Una [competenza](/guide/skills): la cartella con un `SKILL.md`, che prende il nome dalla cartella |
| `casama init bot [folder]` | Un [modello di bot](/develop/bot-templates), `<name>.casama-bot.json`, con una competenza e una routine di esempio |
| `casama init routine [folder]` | Un [file di routine](/develop/workspace-files#routine-files), `<name>.md`, per `casama files import` |

La cartella predefinita è quella corrente, e il nome predefinito è quello della cartella, in minuscolo con i trattini (`My Plugin` diventa `my-plugin`). `--name <name>` (`-n`) lo imposta invece tu: per un plugin o una competenza deve essere già un nome valido; per un bot o una routine è il nome visualizzato, e il file prende quel nome. `init` non sovrascrive mai un file, a meno che tu non passi `--force`; altrimenti non scrive nulla ed esce con 1. Stampa i file che ha scritto e cosa fare dopo.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Ogni `AGENTS.md` rimanda a [llms.txt](https://docs.casama.ai/llms.txt), alla versione `.md` della pagina pertinente, al kit per agenti di Casama per Claude Code (`/plugin marketplace add casama-ai/casama`, poi `/plugin install casama-dev@casama`) e al server MCP della documentazione su `https://api.casama.ai/mcp/docs`.

### Parti dalla galleria: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` scrive un bot iniziale della galleria come [modello di bot](/develop/bot-templates) (`<id>.casama-bot.json` e un `AGENTS.md`), con ogni domanda di configurazione compilata con la risposta predefinita. `casama init --from-gallery plugin/<id> [folder]` copia da GitHub la cartella di un plugin verificato della galleria, esattamente al commit che la galleria ha verificato. La cartella predefinita è l'id dell'elemento. Come gli altri comandi `init`, non sovrascrive mai un file, a meno che tu non passi `--force`. Trova gli id con `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Pacchetti: `packs`

I [pacchetti](/develop/packs) portano in uno spazio di lavoro bot, competenze, routine, app e stili con un'unica installazione.

| Comando | Cosa fa |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Mostra cosa porta un pacchetto: bot, competenze, routine, app, stili, strumenti, domande, segreti e a cosa può accedere |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Lo installa. Un link installa il commit mostrato nell'anteprima; una cartella su questo computer viene inviata come file. Risponde 202 quando in quello spazio di lavoro i pacchetti vengono approvati da un amministratore |
| `casama packs list` | I pacchetti installati |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Mostra la versione più recente come diff; `--yes` la applica. Ciò che hai modificato resta tuo, a meno che `--take` non lo indichi |
| `casama packs remove <pack id> [--delete-bots]` | Lo rimuove; i suoi bot e ciò che hai modificato restano, a meno che tu non dica altrimenti |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Trasforma dei bot in una cartella di pacchetto, o in un link di condivisione valido 30 giorni. Le righe che sembrano chiavi vengono elencate; `--share` le rifiuta, a meno che non usi `--ignore-findings` |

Accettano tutti `--org`, come gli altri comandi dello spazio di lavoro.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### La galleria: `gallery`

| Comando | Cosa fa |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Cerca nella [galleria](https://gallery.casama.ai) competenze, app, routine, bot, plugin, kit e stili. `--type` (`-t`) si può indicare più volte: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Stampa il tipo e l'id, la descrizione e la pagina di ogni risultato. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Scarica una copia della galleria per un server senza internet: ogni file del catalogo, `manifest.json`, `manifest.sig` e i file di ogni elemento. |

Prima di scrivere qualsiasi cosa, `mirror` confronta ogni file del catalogo con lo SHA-256 in `manifest.json`, e i file di ogni elemento con l'hash nel suo record del catalogo. Con una chiave pubblica (`--public-key`, o `CASAMA_GALLERY_PUBLIC_KEY`) verifica anche `manifest.sig`, la firma Ed25519 del catalogo, e rifiuta una firma mancante o errata. Senza chiave, avvisa che la firma della copia non è stata verificata. `--json-only` salta i file degli elementi. Servi la cartella via HTTP e imposta `GALLERY_URL` del server sul suo indirizzo (vedi [Configurazione](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Nessuno dei due comandi richiede l'accesso. `--gallery <url>` (o `CASAMA_GALLERY_URL`) li indirizza, insieme a `init --from-gallery`, verso un altro catalogo organizzato allo stesso modo.

## Script con JSON

Con `--json`, un comando stampa il risultato come JSON su stdout, di solito il corpo della risposta dell'API stessa:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` e `runs watch` stampano una busta di evento di esecuzione per riga (JSON Lines), con la stessa forma degli [eventi dell'API HTTP](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Gli errori vanno su stderr come `{"error": "<code>", "message": "..."}`. Il codice è il codice di problema dell'API quando c'è (`forbidden`, `run_finished`, ...), oppure uno di quelli propri della CLI: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` e `http_<status>` (ad esempio `http_502`: il server ha risposto con un errore che non era un corpo di problema, spesso per colpa di un proxy o di un indirizzo errato). I comandi più recenti aggiungono `file_not_found` (un `@file` o un argomento file che non esiste), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` non ha trovato indirizzi), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` e `connect_expired` (`apps connect`). `selfhost` aggiunge `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` e `no_account`, e `selfhost remote` inoltra i codici di Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` aggiunge `file_exists`. `gallery` e `init --from-gallery` aggiungono `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` e `plugin_too_big`.
- Le richieste di input (password, codice dell'accesso in due passaggi) leggono prima le variabili d'ambiente, così gli script non restano mai in attesa: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Variabili d'ambiente

| Variabile | A cosa serve |
| --- | --- |
| `CASAMA_API_URL` | L'indirizzo dell'API, quando non viene indicato `--api` |
| `CASAMA_CONFIG_DIR` | Cartella di configurazione al posto di `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` per `login` e `signup` |
| `CASAMA_PASSWORD` | Password per `login` e `signup` |
| `CASAMA_2FA_CODE` | Codice dell'accesso in due passaggi per `login` |
| `CASAMA_MODEL_KEY` | Chiave per `credential add` |
| `CASAMA_APP_KEY` | Chiave API per `apps connect --method api_key`, quando non viene indicato `--api-key` |
| `CASAMA_SECRET_VALUE` | Valore per `secrets add` e `secrets fulfill`, quando non viene indicato `--value` |
| `CASAMA_SELFHOST_DIR` | Cartella di installazione per `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | Destinatari age per `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | L'indirizzo di Casama Cloud per `selfhost remote`, quando non viene indicato `--cloud` |
| `CASAMA_GALLERY_URL` | L'indirizzo della galleria per `gallery` e `init --from-gallery`, quando non viene indicato `--gallery` |
| `CASAMA_GALLERY_PUBLIC_KEY` | La chiave pubblica con cui `gallery mirror` verifica `manifest.sig`, quando non viene indicato `--public-key` |

## Codici di uscita

| Codice | Significato |
| --- | --- |
| 0 | Successo |
| 1 | Un errore (stampato su stderr), un'esecuzione non riuscita (`chat`, `runs watch`), una chiave che non funziona (`credential test`) o file con errori (`files import`) |
| 64 | Uso errato: un argomento mancante o un'opzione sconosciuta |
| 130 | Hai premuto Ctrl+C due volte durante un'esecuzione |

La maggior parte dei comandi `selfhost` esce con il codice del programma che ha eseguito (`docker`).

## Vedi anche

- [API HTTP](/develop/api): ciò che chiama la CLI
- [SDK Dart](/develop/sdk): la libreria su cui è costruita la CLI
- [Routine e competenze come file](/develop/workspace-files)
- [Self-hosting](/self-hosting/)
- [Computer](/guide/computers)
