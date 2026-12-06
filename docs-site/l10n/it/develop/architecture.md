---
description: "Come è fatto Casama: una mappa del repository, il percorso di un messaggio di chat dall'app al computer di un bot e ritorno, e dove sono i confini di sicurezza."
---

# Come è fatto Casama

Questa pagina è per chi vuole leggere o modificare il codice di Casama. Mappa il repository, segue un messaggio di chat dall'app a un computer e ritorno, e mostra dove sono i confini di sicurezza. Per configurare una macchina di sviluppo, vedi [Contribuisci a Casama](/develop/contributing).

## I componenti

Un server Casama è un piccolo insieme di servizi attorno a un unico database Postgres:

| Servizio                   | Cosa fa                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | L'API HTTP sotto `/v1`, lo stream delle esecuzioni in diretta, i webhook in entrata, A2A e il server MCP ospitato |
| **Worker**                | Esegue i bot: ogni esecuzione è un workflow durevole che sopravvive a un crash o a un riavvio                      |
| **Supabase**              | Postgres, Auth, Realtime e Vault. Ogni tabella ha la sicurezza a livello di riga                          |
| **Supervisor**            | Avvia, ferma e comunica con i computer. È l'unico servizio con accesso al socket Docker             |
| **Computer**             | Un container per computer, con `computerd` all'interno                                             |
| **Proxy di uscita**          | La via d'accesso a internet di ogni computer. Blocca gli indirizzi privati                               |
| **Relay TURN**            | Trasporta la vista dal vivo di un computer desktop                                                     |
| **Server delle pagine**          | Serve le pagine create dai bot, da un'origine propria                                                   |

L'API e il worker sono un'unica codebase TypeScript. `MODE=api` serve HTTP e `MODE=worker` esegue i workflow. Casama Cloud esegue i sorgenti TypeScript direttamente con Node.js. Le immagini self-host contengono lo stesso codice in bundle e minificato.

Il file compose della release self-host aggiunge alcuni servizi facoltativi: `connector` per l'[accesso remoto](/self-hosting/remote-access), `backup`, SearXNG per la ricerca web, un renderer PDF, Caddy per HTTPS, e Prometheus e Grafana per il monitoraggio.

## Mappa del repository

| Cartella                  | Cosa contiene                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | L'API (`src/api`, con le route dell'orologio in `src/api/routes/watch.ts`) e il worker (`src/worker`), la fatturazione, Casama Link (`src/link`) e il server delle pagine (`src/pages`) |
| `apps/supervisor`       | L'API HTTP del supervisor e il proxy del terminale                                                                       |
| `packages/contracts`    | Ogni route e schema (Zod), compresi quelli dell'orologio (`src/watch.ts`, `src/routes/watch.ts`). Il documento OpenAPI e il client Dart vengono generati da qui |
| `packages/agent`        | Il runtime degli agenti: il ciclo di esecuzione, la costruzione del contesto, la memoria, gli strumenti, il gateway dei modelli e le integrazioni; le parole semplici e le istantanee dell'orologio (`src/watch.ts`) |
| `packages/db`           | Lo schema Drizzle ricavato dalle migrazioni, il client del database, `withUserSession` e gli helper per i test           |
| `packages/domain`       | Logica pura senza I/O: ruoli, approvazioni, budget, limiti e quali rischi può consentire un orologio (`src/watch.ts`)     |
| `packages/formats`      | I formati per chi sviluppa e i loro controlli: competenze, Agent Plugin, pacchetti, schede dei plugin e schede live, i documenti della galleria, le immagini dei bot (Apache-2.0) |
| `packages/safety`       | Le regole di sicurezza: approvazioni, regole d'azione, cosa un bot non può mai fare sui siti web, ruoli, ore di silenzio, oscuramento dei segreti |
| `packages/sandbox`      | L'interfaccia dei fornitori di computer, il fornitore Docker, il client di `computerd` e gli object store                    |
| `packages/mcp`          | `@casama/mcp`, il server MCP che permette agli strumenti di programmazione di guidare i tuoi bot                                               |
| `packages/plugin-check` | `casama-plugin-check`, la verifica dei plugin, disponibile anche come GitHub Action                                              |
| `packages/evals`        | Le valutazioni degli agenti e i loro compiti                                                                                  |
| `packages/observability`| Log, OpenTelemetry e segnalazione degli errori                                                                         |
| `client`                | L'app Flutter per iOS, Android, macOS, Windows, Linux e il web                                                |
| `client/ios/CasamaWatch` | L'app per Apple Watch (SwiftUI, watchOS 26). `CasamaWatchWidgets`, accanto, contiene le complicazioni, i widget Smart Stack e i controlli; `Shared` contiene ciò che usano entrambe (client API, modelli, archivio delle chiavi, testi) |
| `client/wear`           | L'app Wear OS: un progetto Gradle a sé, così le build per telefono non la compilano mai. Schermate Compose, riquadri, complicazioni, notifiche |
| `client/lib/features/watch` | La parte degli orologi sul telefono: il ponte che fa accedere un orologio, e Impostazioni → Orologio                           |
| `dart/casama_api`       | Il client REST Dart generato. Non modificarlo a mano                                                              |
| `dart/casama_sdk`       | L'[SDK Dart](/develop/sdk): accesso, eventi di esecuzione tipizzati, monitoraggio delle esecuzioni in diretta                                         |
| `dart/cli`              | La [CLI `casama`](/develop/cli)                                                                                   |
| `dart/computerd`        | L'agente dentro ogni computer, e sul tuo computer in modalità companion desktop                                 |
| `supabase`              | Le migrazioni (la fonte di verità per lo schema) e i test pgTAP in `supabase/tests`. Le chiavi degli orologi sono in `20270207100001_watch_keys.sql` |
| `infra`                 | File compose, immagini dei computer, il proxy di uscita, TURN, il connettore per l'accesso remoto, i backup, Helm, il monitoraggio    |
| `ee`                    | Funzioni enterprise con una licenza separata: esportazione del registro di audit e single sign-on SAML                            |
| `skills`                | Le competenze incluse in ogni server                                                                               |
| `gallery`               | Il sito della galleria: temi, sfondi, competenze, app, bot iniziali, idee di routine e plugin                       |
| `site`                  | Il sito web casama.ai                                                                                              |
| `link-site`             | La pagina di casama.link: cos'è un indirizzo Casama Link e come segnalarne uno (D-317)                              |
| `docs-site`             | Questa documentazione (VitePress)                                                                                             |
| `deploy`                | Modelli di deploy con un clic per le piattaforme di hosting                                                                   |
| `examples`              | Un plugin di esempio e un'app di esempio per l'SDK                                                                               |
| `scripts`               | Script di sviluppo, test e pacchettizzazione. Per le app degli orologi: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | La documentazione interna del progetto: note di architettura e registro delle decisioni                                                          |

## Un messaggio di chat, dall'inizio alla fine

1. **L'app lo invia.** L'app chiama `POST /v1/conversations/{id}/messages`. Le letture e le modifiche semplici vanno direttamente a Supabase, sotto la sicurezza a livello di riga; tutto ciò che svolge un lavoro passa dall'API.
2. **L'API lo registra.** Dentro la sessione del database della persona, l'API salva il messaggio, crea un'esecuzione in coda e accoda un workflow `agentRun`, usando l'id dell'esecuzione come id del workflow. Risponde subito con l'id dell'esecuzione.
3. **Il worker lo esegue.** Un worker prende in carico il workflow. Controlla che l'esecuzione sia consentita (budget, quota, un modello configurato), richiama i ricordi e costruisce il contesto.
4. **Il modello risponde.** Le chiamate ai modelli passano dal gateway dei modelli, che ripiega sul modello successivo in caso di limiti di frequenza, errori del server e timeout. Ogni chiamata a un modello e a uno strumento è un passaggio durevole a sé, quindi un worker andato in crash riprende dall'ultimo passaggio completato invece di ricominciare da capo.
5. **Gli strumenti usano un computer.** Quando uno strumento ha bisogno di un computer (`shell.exec`, file, il browser), il worker chiede al supervisor di avviare o riattivare il computer del bot, poi invia il comando a `computerd` al suo interno. Tutto ciò che il computer scarica da internet passa dal proxy di uscita. Un'esecuzione può avere un secondo posto in cui lavorare: il computer personale della persona per cui agisce, quando questa fa entrare quel bot (l'app desktop esegue lì `computerd` e l'API ci crea un tunnel). `packages/agent/src/places.ts` stabilisce i posti di un'esecuzione, ogni chiamata a uno strumento del computer ne indica uno con `where` o usa quello predefinito dell'esecuzione, e il computer del bot è sempre il predefinito, a meno che la persona non abbia scelto diversamente.
6. **Le approvazioni la mettono in pausa.** Se la chiamata a uno strumento richiede l'approvazione di una persona, l'esecuzione emette `approval.requested` e aspetta, in modo durevole, per tutto il tempo necessario.
7. **Gli eventi tornano in streaming.** Ogni passaggio aggiunge un evento di esecuzione numerato in un'unica transazione. Un trigger del database lo trasmette su Supabase Realtime, che l'app ascolta, e su Postgres `NOTIFY`, che l'API inoltra allo stream di server-sent event su `/v1/runs/{id}/events` usato dalla CLI e dall'SDK. I client che perdono eventi si rimettono in pari con il numero di sequenza.
8. **L'esecuzione termina.** Il worker salva la risposta, estrae nuovi ricordi, registra l'utilizzo ed emette `run.completed`. Una richiesta di annullamento viene notata entro mezzo secondo durante lo streaming, oppure al passaggio successivo.

Routine, webhook, app di chat, chiamate A2A e attivatori dei dispositivi avviano tutti le esecuzioni allo stesso modo: creano un'esecuzione e accodano lo stesso workflow.

## Il modello dei dati in breve

Lo schema è in `supabase/migrations`. Le tabelle che incontrerai per prime:

- **`organizations`** (gli spazi di lavoro), **`memberships`** con un ruolo (proprietario, amministratore, membro) e **`profiles`**. Quasi ogni altra riga ha un `org_id`.
- **`bots`**, con istruzioni, modello, livello di autonomia e computer predefinito.
- **`conversations`** e **`messages`**: le chat. Una conversazione può includere più di un bot.
- **`runs`** e **`run_events`**: un'esecuzione per ogni lavoro di un bot, e il suo registro di eventi senza buchi.
- **`computers`** e **`checkpoints`**: il computer di un bot e i suoi stati salvati.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** e **`model_credentials`**.
- **`creations`**: la Libreria, una riga per ogni cosa creata da un bot (pagine, immagini, file).
- **`usage_ledger`**: ogni chiamata a un modello e ogni secondo di tempo del computer, con il relativo costo.
- **`watch_keys`**: una riga per ogni orologio che ha effettuato l'accesso (solo l'impronta della chiave), con **`watch_key_requests`** per i codici di accesso e **`watch_prefs`** per ciò che possono fare gli orologi di una persona.

Le chiavi dei modelli e i segreti con nome stanno in Supabase Vault. Le tabelle contengono solo un riferimento a essi.

## Confini di sicurezza

- **L'isolamento degli spazi di lavoro è imposto da Postgres.** L'API esegue ogni richiesta dentro `withUserSession`, che porta la transazione al ruolo `authenticated` con i claim JWT del chiamante. Le policy di sicurezza a livello di riga, basate su helper come `is_member`, `has_role` e `can_access_bot`, decidono cosa può vedere quella persona. Un bug in una route non può leggere le righe di un altro spazio di lavoro.
- **Il worker non è un superutente.** Si collega con un proprio ruolo del database, con policy esplicite per ogni tabella e senza modo di aggirare la sicurezza a livello di riga. Le nuove tabelle gli danno accesso con `public.allow_worker`.
- **I segreti non arrivano mai al modello.** Le chiavi vengono scritte in Vault tramite l'API e non vengono mai restituite. Gli strumenti scrivono `{{secret:NAME}}`, e il worker inserisce il valore solo quando l'host di destinazione è nella lista consentita di quel segreto. Ogni evento, messaggio e risultato di uno strumento passa da un sistema di oscuramento che conosce i segreti dell'esecuzione.
- **I contenuti non attendibili sono contrassegnati.** Pagine web, file e output degli strumenti vengono racchiusi come non attendibili nel contesto del modello, e le richieste HTTP in uscita dagli strumenti rifiutano gli indirizzi privati, di loopback e dei metadati cloud dopo la risoluzione DNS.
- **I computer sono blindati.** Ogni computer gira come utente 1000 con un filesystem root di sola lettura, tutte le capability Linux rimosse, `no-new-privileges` e un limite di processi, su una propria rete interna. L'unica via d'uscita è il proxy di uscita, con credenziali per ogni computer. Solo il supervisor ha accesso al socket Docker.
- **Il filtro di iscrizione di Casama Cloud sta in un unico posto.** L'hook "before user created" di Supabase Auth contiene una regola che ammette un nuovo account solo per un indirizzo presente in `waitlist_entries` (ammesso da un lotto, da un codice di invito o a mano), oppure con un invito allo spazio di lavoro ancora valido e un posto libero. I codici campagna sono in `invite_campaigns`, l'interruttore è l'impostazione `signup_gate`, e un ciclo del worker invia le email “Ci sei” e collega le iscrizioni alle rispettive voci. Esiste solo dove la fatturazione è attiva, quindi un server self-hosted non lo incontra mai.
- **Le azioni rischiose richiedono una persona.** Le regole di approvazione in `packages/safety` combinano il livello di autonomia del bot, il rischio di ogni strumento e i permessi permanenti “Consenti sempre”.
- **Il computer di una persona viene prestato, mai assegnato.** Il computer di un bot è sempre uno dei computer cloud dello spazio di lavoro (un trigger del database impedisce che `bots.default_computer_id` punti a quelli personali). Il computer di una persona è un posto di lavoro solo nelle esecuzioni che agiscono per quella persona, solo per i bot nella sua lista consentita, e mai nelle esecuzioni in background (app di chat, monitoraggi, webhook); una routine lo raggiunge solo se chi l'ha creata l'ha impostata così. Il tunnel ricontrolla la lista consentita a ogni chiamata.
- **Le pagine dei bot hanno un'origine propria.** Le pagine pubblicate dai bot vengono servite da un indirizzo separato con una content security policy rigorosa, quindi una pagina non può raggiungere la sessione dell'app.
- **I contenuti possono essere cifrati a riposo** per ogni spazio di lavoro, con chiavi protette localmente o da AWS KMS.

## Codice generato

`packages/contracts` è l'unica fonte per l'API. `pnpm gen` scrive `packages/contracts/openapi.json` (servito come [riferimento dell'API](/api/)) e rigenera `dart/casama_api` e i file generati dell'SDK. `pnpm --filter @casama/db pull` rigenera lo schema Drizzle dal database. La CI fallisce se un file generato non è aggiornato.

## Perché le cose stanno così

`docs/DECISIONS.md` nel repository registra ogni decisione di progettazione con le sue motivazioni, numerate da `D-001` in poi. `docs/ARCHITECTURE.md` è la mappa dettagliata di ciò che è stato costruito, con i file dietro ogni funzione. Cerca in entrambi prima di cambiare qualcosa che sembra intenzionale.
