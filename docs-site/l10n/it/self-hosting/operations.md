# Gestire il tuo server

Questa pagina descrive il lavoro quotidiano su un server Casama in funzione: aggiornamenti, backup, monitoraggio, log, inoltro dei log di audit e scalabilità. I comandi usano la [CLI di Casama](/develop/cli), che incapsula `docker compose` per la tua installazione.

## Comandi di tutti i giorni

Eseguili dalla tua cartella di installazione, oppure passa `--dir ~/casama` (o imposta `CASAMA_SELFHOST_DIR`).

| Attività          | Comando                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Stato        | `casama selfhost status`                                                      |
| Log          | `casama selfhost logs -f` (api e worker), oppure indica i servizi: `logs migrate supervisor` |
| Avvio         | `casama selfhost up`                                                          |
| Arresto          | `casama selfhost down` (i dati vengono conservati)                                         |
| Aggiornamento        | `casama selfhost update`                                                      |
| Licenza       | `casama selfhost license` (vedi [Licenze](/self-hosting/licenses))            |
| Backup       | `casama selfhost backup --out /backups`                                       |
| Ripristino       | `casama selfhost restore /backups/<timestamp>`                                |
| Accesso dal telefono  | `casama selfhost remote status` (vedi [Usa il tuo server sul telefono](/self-hosting/remote-access)) |

La maggior parte corrisponde a comandi Compose semplici, se preferisci. Eseguili dalla tua cartella di installazione:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` ferma lo stack ma lascia in esecuzione i computer dei bot, perché il supervisor li crea fuori da Compose. Dopo il successivo `up`, il worker archivia e ferma quelli rimasti inattivi per 5 minuti.

::: danger Non eliminare i volumi
`docker compose down -v` elimina il database, gli archivi dei computer e i certificati. La CLI non passa mai `-v`.
:::

## Utilizzo dei fornitori

I proprietari dell'istanza possono aprire **Admin → Costs** per vedere quanto ha speso il server in qualsiasi periodo, per servizio, per ogni chiave del server (indicata con il nome dell'impostazione, mai con il valore), per app o server MCP, per funzione, modello e spazio di lavoro, ed esportare i dati in CSV. I numeri sono contrassegnati come misurati, conteggiati, fissi o stimati; i giorni sono in UTC. Dove un provider riporta il proprio utilizzo (OpenRouter lo fa, per chiave), la scheda mostra quel dato accanto a quello del server.

I proprietari dell'istanza possono aprire **Amministrazione → Fornitori** per vedere le quote dei provider, i saldi prepagati e le date di rinnovo. Imposta i crediti acquistati e le date di rinnovo in modo che corrispondano ai tuoi account. L'utilizzo conteggiato parte da quando il monitoraggio è installato; non può recuperare le chiamate fatte prima.

Una lettura **Sconosciuto** significa che il controllo non è riuscito. Non significa che il provider abbia ancora credito. Un provider senza la credenziale di monitoraggio va configurato prima di poter riportare un saldo. Acquistare crediti e cambiare piano presso i provider restano operazioni da fare sulla pagina di fatturazione del provider.

Dove possibile, i lettori dell'utilizzo usano credenziali di monitoraggio separate:

| Provider | Impostazioni |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | `DEEPSEEK_SEARCH_API_KEY` esistente |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Credenziali esistenti del registrar |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Conserva le credenziali nel tuo archivio dei segreti. I token di servizio di MapTiler concedono l'accesso completo all'account; tienilo presente prima di fornirne uno. Il monitoraggio di Google Maps deve filtrare il metodo dei tile fatturato; contare le richieste di sessione o di viewport sovrastimerebbe l'utilizzo dei tile. Il lettore usa per impostazione predefinita il metodo dei tile verificato `maps_api.tas.TileService.GetTileMedia`.

Imposta `VENDOR_ALERT_EMAILS` con i destinatari degli avvisi, separati da virgole. Senza, gli avvisi usano `INSTANCE_ADMIN_EMAILS`, oppure il primo account dell'istanza quando quell'elenco è vuoto. L'invio delle email usa il mittente transazionale configurato e la sua riserva. I conteggi coprono le chiamate fatte tramite questo server; gli invii ZeptoMail fatti direttamente da Supabase Auth sono esclusi.

## Aggiornamento

```sh
casama selfhost update
```

Fa un backup, scarica le immagini della nuova release, applica le migrazioni del database, avvia la nuova versione e ne controlla lo stato. Se il controllo non riesce, torna alle immagini che usavi prima. Vedi [Aggiornamenti e rollback](/self-hosting/updates).

**Cosa notano le persone durante un aggiornamento.** Molto poco. Mentre l'API si riavvia, Caddy trattiene le nuove richieste (fino a 30 secondi) e le inoltra appena risponde, così l'app aspetta un momento invece di mostrare un errore; non riesce solo un upload oltre 4 MiB inviato in quei secondi. L'API in arresto lascia completare le richieste a cui sta rispondendo (`API_DRAIN_SECONDS`) e avvisa visualizzazioni in diretta, terminali, app desktop e chiamate vocali che si sta riavviando, così si riconnettono da soli. Il worker completa il passaggio su cui si trova ogni bot (`WORKER_DRAIN_SECONDS`) e il nuovo worker porta avanti ogni esecuzione da lì. Un'esecuzione che aspettava qualcuno quando il codice è cambiato viene ripresa da una nuova esecuzione nella stessa chat. Le telefonate tramite Twilio terminano quando l'API si riavvia.

Note:

- Le migrazioni vengono eseguite automaticamente nel servizio monouso `migrate` a ogni avvio, una volta ciascuna, in ordine. Sono registrate in `public.casama_migrations`.
- I computer in esecuzione mantengono l'immagine con cui sono partiti. La sospensione archivia la cartella home di un computer e ne rimuove il container, e la riattivazione crea un nuovo container dall'immagine attuale, quindi ogni computer adotta la nuova immagine, con i suoi file, gli accessi e le impostazioni, alla successiva sospensione e riattivazione o al riavvio. È così che restano aggiornati anche gli strumenti al suo interno (agent-browser, Playwright e gli altri): sono fissati nelle immagini e arrivano con una nuova release, mai tramite aggiornamenti dentro i computer in esecuzione. Un computer che non resta mai inattivo per 5 minuti mantiene la vecchia immagine finché non si riavvia. I computer del pool pronto con una vecchia immagine vengono sostituiti entro un minuto.
- Le esecuzioni sopravvivono ai riavvii. Le esecuzioni in attesa di un'approvazione, di una chiave o di un intervento manuale riprendono dopo l'aggiornamento, e il tempo trascorso in attesa non conta per il limite di 30 minuti di un'esecuzione. Un'esecuzione i cui passaggi registrati non corrispondono più al nuovo codice termina con "Casama was updated while this was waiting". Un'azione che era in corso quando il worker si è fermato non viene ripetuta alla cieca: le ricerche e gli strumenti a basso rischio vengono rieseguiti, e per tutto il resto il bot viene avvisato che Casama si è riavviato durante l'esecuzione, così controlla prima. Un'esecuzione ancora indicata come in corso due minuti dopo la fine del suo workflow viene contrassegnata come non riuscita.
- Con l'accesso remoto attivo, l'aggiornamento mantiene in esecuzione il `connector`: legge `CASAMA_REMOTE_ACCESS` da `.env`.

### Immagini

Ogni release fissa le proprie immagini tramite digest in `images.env`. Sono pubbliche, firmate con cosign, compilate per `linux/amd64` e `linux/arm64`, e non richiedono l'accesso a un registry:

| Immagine | Cos'è |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | L'API e il worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | Il supervisor della sandbox (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Migrazioni del database (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | L'unica strada dei computer verso Internet |
| `ghcr.io/casama-ai/turn` | Il relay per la visualizzazione in diretta |
| `ghcr.io/casama-ai/connector` | Il connector di Casama Link (accesso remoto) |
| `ghcr.io/casama-ai/backup` | Il container dei backup pianificati |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Computer dei bot |

Ognuna ha come tag la versione della release (ad esempio `2026.11.26-c20edba`) e `latest`.

## Fare il backup del server

```sh
casama selfhost backup --out /backups
```

Ogni esecuzione scrive una cartella con data e ora, ad esempio `/backups/2026-11-11T09-30-00`, con:

| File              | Contenuto                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | L'intero database (formato personalizzato di `pg_dump`)                    |
| `objects.tar.gz`  | Archivi dei computer e punti di ripristino dal volume `objects`     |
| `library.tar.gz`  | I file conservati nella Libreria e le immagini, i video e i suoni delle chat, dal volume `library` (escluso quando è vuoto) |
| `env`             | Una copia di `.env`, con tutte le chiavi                               |
| `vault-key`       | La chiave root del Vault del database. Senza di essa, i segreti salvati nel dump (chiavi dei modelli, accessi alle app) non si possono leggere su un'altra macchina |

`--out` usa per impostazione predefinita `casama-backups` nella cartella corrente. Con l'archiviazione oggetti S3, gli archivi coprono solo i volumi locali, quindi fai il backup del bucket con gli strumenti del tuo provider.

`library.tar.gz` è lo stesso file che scrive il [backup esterno](#off-site-backups) pianificato, quindi `casama selfhost restore` accetta entrambi. I backup creati prima che venisse incluso si ripristinano come prima, senza i file della Libreria.

### Crittografare i backup e conservarne un numero fisso

I backup contengono tutte le chiavi del tuo server, quindi crittografali prima che lascino la macchina. Casama usa [age](https://age-encryption.org).

1. Installa age (`apt install age` o `brew install age`).
2. Su un'altra macchina, crea una coppia di chiavi:

   ```sh
   age-keygen -o backup.key
   ```

   Stampa la chiave pubblica (`age1...`). Tieni `backup.key` lontano dal server.

3. Fai il backup con crittografia e conservazione:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Opzione                 | Cosa fa                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Dove vanno le cartelle di backup (predefinito `casama-backups`).                                               |
| `--encrypt`            | Crittografa ogni file con age (`postgres.dump.age` e così via) e rimuove il testo in chiaro.             |
| `--recipient <key>`    | Una chiave pubblica age (`age1...`) o una chiave pubblica SSH con cui crittografare. Ripeti l'opzione per aggiungerne altre.                    |
| `--keep <n>`           | Conserva solo gli n backup più recenti in `--out`.                                                         |
| `--keep-days <n>`      | Rimuove i backup più vecchi di n giorni. Se c'è anche `--keep`, un backup viene rimosso solo quando è fuori da entrambi i limiti.    |

`CASAMA_BACKUP_RECIPIENTS` (separati da virgole) può sostituire `--recipient`. La conservazione rimuove solo le cartelle con data e ora scritte dalla CLI stessa.

### Pianificare i backup

Esegui il backup ogni giorno con cron e copia la cartella fuori dalla macchina. Ad esempio, nel crontab di un utente che può usare Docker:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Poi sincronizza `/backups` su un altro archivio con il tuo strumento abituale.

### Backup esterni

L'opzione `--backups` dell'installer avvia un container `backup` che lo fa ogni giorno, senza cron. Esegue il dump del database, dei file della Libreria e, facoltativamente, degli archivi dei computer, crittografa ogni file con age e carica la cartella su qualsiasi bucket compatibile con S3 (Cloudflare R2, AWS S3, Backblaze B2, MinIO). Il `.env` e la chiave del Vault (`vault-key`) sono inclusi solo quando è impostato `BACKUP_AGE_RECIPIENTS`, quindi impostalo: senza la chiave del Vault, un ripristino su un'altra macchina perde tutti i segreti salvati. Se la crittografia non riesce, la cartella viene eliminata e non viene caricato nulla.

| Impostazione | Cosa fa |
| --- | --- |
| `BACKUP_S3_BUCKET` | Nome del bucket. Vuoto: i backup restano solo nel volume locale `backups`. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` per R2. Vuoto per AWS. |
| `BACKUP_S3_REGION` | `auto` per R2. La regione del bucket per AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | La chiave del bucket. |
| `BACKUP_S3_PREFIX` | Cartella nel bucket (predefinita `casama`). |
| `BACKUP_TIME` | `HH:MM` in UTC (predefinito `03:30`). |
| `BACKUP_KEEP_DAYS` | Elimina i backup più vecchi di questo numero di giorni (predefinito `30`). |
| `BACKUP_AGE_RECIPIENTS` | Chiavi pubbliche age (`age1…`) o chiavi pubbliche SSH, separate da virgole. |
| `BACKUP_OBJECTS` | `true` per includere gli archivi dei computer (incrementali in un bucket, vedi sotto). |
| `BACKUP_PING_URL` | Chiamato dopo ogni backup riuscito. Dopo un errore viene aggiunto `/fail`. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**In un bucket gli archivi dei computer sono incrementali.** Un archivio non cambia mai una volta scritto, quindi ognuno viene caricato una sola volta, crittografato singolarmente, in `<prefix>/objects/`. La cartella di ogni notte contiene invece `objects-manifest.txt`, con i nomi degli archivi esistenti quella notte. Un archivio eliminato sul server viene spostato in `<prefix>/objects-deleted/<date>/` e viene rimosso dopo `BACKUP_KEEP_DAYS`, così ogni notte conservata può ancora essere ricostruita. Senza un bucket, ogni backup locale conserva un `objects.tar.gz` completo.

Per recuperarne uno, `fetch` scarica il backup di una notte in una cartella che [Ripristino](#restore) accetta. Con la tua chiave age decrittografa ogni file e raccoglie gli archivi dei computer in `objects.tar.gz`:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Per controllare un dump a mano: `age -d -i backup.key -o postgres.dump postgres.dump.age`, poi `pg_restore --list postgres.dump`.

### Ripristino

`restore` sostituisce i dati attuali con il backup.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

Ferma l'API e il worker, mette al suo posto la chiave del Vault del backup e riavvia il database per caricarla, ripristina il database con `pg_restore --clean` come utente amministratore del database (così gli account di accesso e i segreti salvati tornano con i loro proprietari), estrae gli archivi dei computer nel volume `objects` e i file della Libreria (`library.tar.gz`, da entrambi i tipi di backup) nel volume `library`, e riavvia lo stack.

Se le [chiavi di crittografia](/self-hosting/configuration#encryption-keys) del server sono cambiate dopo il backup, rimetti la `CONTENT_ENCRYPTION_KEY` del backup (o conservala in `CONTENT_ENCRYPTION_KEY_PREVIOUS`), altrimenti il contenuto protetto resta illeggibile.

Un backup creato prima che venisse aggiunto `vault-key` non ha la chiave. Si ripristina senza problemi sulla macchina da cui proviene; su una nuova macchina, i segreti salvati (chiavi dei modelli, accessi alle app) vanno reinseriti.

`restore` non tocca `.env`. Per ripristinare su una nuova macchina:

1. Installa la stessa release sulla nuova macchina (vedi [Installa su un server](/self-hosting/server)).
2. Copia il file `env` del backup in `.env` (decrittografalo prima con `age -d -i backup.key -o .env env.age` se è crittografato).
3. Esegui `./install.sh` nella cartella di installazione. Mantiene quel `.env`, quindi il nuovo stack usa le stesse chiavi. La tua licenza si sposta con la nuova macchina: vedi [Passare a un nuovo computer](/self-hosting/licenses#moving-to-a-new-computer).
4. Esegui `casama selfhost restore <backup-folder>`.

::: warning Prova i ripristini
Il backup contiene il database, gli archivi dei computer e `.env`. Non include gli altri volumi Docker (ad esempio `db-config`, che contiene la configurazione del database, o i certificati di Caddy). Ogni tanto ripristina su una macchina di riserva e verifica di poter accedere, che i bot rispondano con le loro chiavi dei modelli salvate e che un computer si riattivi con i suoi file.
:::

## Monitoraggio

Il profilo `monitoring` aggiunge Prometheus, node-exporter e una dashboard Grafana.

1. Attivalo:

   ```sh
   ./install.sh --monitoring
   ```

   Oppure aggiungi il profilo a uno stack in esecuzione:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana è in ascolto su `127.0.0.1:3001` sul server. Dal tuo computer, apri un tunnel SSH:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Apri `http://localhost:3001` e accedi come `admin` con `GRAFANA_ADMIN_PASSWORD` da `.env`. La dashboard **Casama overview** è già predisposta.

Prometheus conserva 30 giorni di dati e non è pubblicato sull'host. Raccoglie le metriche da `/metrics` dell'API dentro lo stack con `METRICS_TOKEN`, e da node-exporter per le metriche dell'host.

### Metriche

L'API espone le metriche Prometheus su `/metrics` con un token bearer (`METRICS_TOKEN`). Caddy non instrada `/metrics`, quindi è raggiungibile solo dentro lo stack. I valori vengono calcolati da Postgres a ogni raccolta.

| Metrica                                  | Cosa misura                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Esecuzioni create negli ultimi 15 minuti, per stato          |
| `casama_run_failure_ratio_15m`          | Esecuzioni non riuscite rispetto a quelle terminate, ultimi 15 minuti       |
| `casama_time_to_first_token_seconds`    | Dall'avvio dell'esecuzione al primo token del modello, p50 e p95, ultima ora  |
| `casama_computer_start_seconds`         | Tempo di avvio o riattivazione dei computer, p50 e p95, ultima ora     |
| `casama_computers`                      | Computer per stato                                      |
| `casama_cost_per_run_usd`               | Costo medio delle esecuzioni completate, ultima ora               |
| `casama_queue_depth`                    | Workflow in coda e in esecuzione, per coda                  |
| `casama_http_requests_total`            | Risposte dell'API per stato                                 |
| `casama_http_request_seconds_sum`, `_count` | Tempo totale di risposta dell'API e risposte cronometrate         |

### Avvisi

Le regole di avviso del profilo:

| Avviso                          | Scatta quando                                                         | Gravità |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Più del 5% delle esecuzioni non è riuscito in 15 minuti (almeno 20 terminate), per 5 minuti | page     |
| `CasamaSandboxMemoryHigh`      | Un host supera l'85% della memoria per 10 minuti                          | page     |
| `CasamaTimeToFirstTokenSlow`   | Il p95 del tempo al primo token supera i 3 secondi per 15 minuti          | warn     |
| `CasamaQueueBacklog`           | Più di 200 esecuzioni in attesa, per 10 minuti                     | warn     |
| `CasamaApiDown`                | Prometheus non riesce a raccogliere le metriche dell'API per 2 minuti                      | page     |
| `CasamaDiskFilling`            | Un disco è pieno oltre l'85% per 15 minuti                             | page     |

Il profilo include Alertmanager. Imposta `ALERT_EMAIL` in `.env` e gli avvisi vengono inviati lì via email tramite lo stesso server SMTP delle email di accesso (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, inviate da `SMTP_ADMIN_EMAIL`). Senza `ALERT_EMAIL`, gli avvisi compaiono solo in Prometheus.

### Limiti che mantengono attivo il server

- **Memoria dei computer dei bot:** l'installer imposta `COMPUTER_HOST_MEMORY_GB` sulla memoria della macchina meno 4 GB (almeno 2 GB), se non è già impostato. Oltre questa soglia, un computer resta in attesa di avvio con `capacity_full` invece di sottrarre risorse al database. Cambia il numero in `.env`; un computer senza dimensione registrata conta come `COMPUTER_MEMORY_MB` (2.048 per impostazione predefinita). Vedi [Capacità del server](#server-capacity).
- **Log:** ogni container Casama conserva al massimo 5 file di log da 20 MB, e ogni computer dei bot 3 da 10 MB.
- **Stato del worker:** il container del worker risulta non funzionante quando il suo ciclo al minuto non viene eseguito da 3 minuti; `casama selfhost status` lo mostra.
- **Disco per computer:** non limitato sull'archiviazione Docker normale. Un limite rigido richiede le quote di progetto XFS sull'host della sandbox; `CasamaDiskFilling` avvisa prima che il disco sia pieno.

### Capacità del server

Il worker campiona l'host ogni 5 minuti: memoria libera, carico, uso del disco e memoria occupata dai computer dei bot in esecuzione. I campioni vengono conservati per 90 giorni.

In **Impostazioni → Console di amministrazione**, la scheda **Capacità del server** mostra la memoria dei computer rispetto a `COMPUTER_HOST_MEMORY_GB`, la memoria libera, il disco e il carico, il picco giornaliero degli ultimi 30 giorni, gli avvii di computer rifiutati e tra quante settimane sarà pieno secondo l'andamento attuale. Senza un budget indica "Imposta COMPUTER_HOST_MEMORY_GB sul server per misurare i computer rispetto allo spazio disponibile."

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

I proprietari dell'istanza (`INSTANCE_ADMIN_EMAILS`, altrimenti il primo account) ricevono gli avvisi nella posta in arrivo dell'app, tramite notifica push e via email (Resend o SMTP), ogni tipo al massimo una volta al giorno:

| Avviso          | Quando                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Preavviso  | Il picco giornaliero dei computer ha superato il 60% del budget in 3 degli ultimi 7 giorni |
| Pieno           | L'avvio di un computer è stato rifiutato perché il budget era esaurito                 |
| Memoria scarsa     | Memoria libera dell'host sotto 1,5 GB per 10 minuti                             |
| Disco           | Il disco è pieno oltre l'80%                                                |

Questi avvisi non richiedono il profilo di monitoraggio. Per le notifiche push serve il `FCM_SERVICE_ACCOUNT` del server; su un server collegato con Casama Link ma senza di esso, arrivano solo nella posta in arrivo e via email.

### La console di amministrazione

I proprietari dell'istanza vedono un riepilogo dello stato in **Impostazioni → Console di amministrazione**: il database, il worker, il supervisor della sandbox, il relay della visualizzazione in diretta, i computer personali, l'email, la segnalazione degli errori, la licenza e la telemetria, ognuno con l'indicazione se è configurato e funzionante, più la scheda [Capacità del server](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

La scheda **Usage margin** è per un server che addebita crediti per le proprie chiavi (`BILLING_ENABLED`). Su 7, 30 o 90 giorni mostra quanto è stato addebitato, quanto i provider hanno addebitato al server (compresa la commissione del 5,5% di OpenRouter) e il margine. Suddivide questi valori per tipo e per i primi 20 spazi di lavoro. Il tempo dei computer viene contato alla tariffa del provider da `COMPUTER_RATES` (sul tuo host Docker, impostala su quanto ti costa la macchina; Admin → Pricing cambia solo quanto viene addebitato agli spazi di lavoro). La ricerca web sui provider del server e l'utilizzo restituito per esecuzioni non riuscite contano come costo anche se non viene addebitato nulla. Tutto ciò che è stato addebitato senza un costo registrato (righe più vecchie) è elencato a parte ed escluso dal margine. Gli stessi numeri si ottengono da `GET /v1/admin/margin?days=30`.

Con **Impostazioni > Mostra utilizzo nelle risposte** attivo, il dettaglio di una risposta per un proprietario dell'istanza mostra anche il costo del server e il margine per quella risposta, anche su ogni riga. Nessun altro riceve questi numeri: l'API li omette, e i membri non possono leggere la colonna dei costi della tabella di utilizzo.

### Modelli decisionali

Un modello decisionale non scrive; risponde a brevi verifiche sì o no in molto meno di un secondo, e Casama può consultarlo accanto alle proprie regole (D-454). Ogni uso è **disattivato** finché non lo imposti, e nulla cambia per nessuno finché è disattivato o in modalità ombra. Richiede la chiave OpenRouter condivisa del server (`CLOUD_MODEL_UPSTREAM_KEY`); senza, resta disattivato.

| Uso | Cosa fa quando è attivo |
|---|---|
| `scan_gate` | Chiude la scansione di aggiornamento senza il modello quando la nuova posta, il calendario e gli elementi della bacheca chiaramente non contengono nulla che valga la pena segnalare (al massimo 3 di fila per bot) |
| `reply_check` | Invia la risposta di un'esecuzione breve al controllo già esistente "dichiara più di quanto ha fatto?" quando sembra che lo faccia; salta il passaggio sulla memoria quando chiaramente non c'è nulla da ricordare; conta un chiaro "è sbagliato" come correzione per l'apprendimento delle competenze |
| `push_score` | Rimanda al prossimo riepilogo un suggerimento normale che probabilmente la persona non vuole ricevere in quel momento. Quelli urgenti non vengono mai rimandati |
| `tool_gate` | Trasforma in una richiesta di approvazione un'azione in uscita che non corrisponde a ciò che la persona ha chiesto. Aggiunge sempre e solo una richiesta, e non tocca l'Accesso completo |
| `long_run` | Dice a un'esecuzione che continua a ripetersi di consegnare in anticipo ciò che ha |
| `effort` | Permette a un semplice messaggio in chat di ragionare con un impegno basso |
| `watcher_gate` | Non avvia alcuna esecuzione per una modifica di un monitoraggio che chiaramente non soddisfa la sua condizione |

Ogni uso è `off`, `shadow` (i modelli ombra vengono interpellati e le loro risposte registrate accanto a ciò che è successo davvero, senza che nulla agisca in base a esse) oppure `on` (agiscono le risposte sicure del modello scelto). Impostali con `GET` e `PUT /v1/admin/decisions` (solo proprietario); `GET /v1/admin/decisions/results?days=14` mostra, per modello e per soglia da 0,05 a 0,95, su quanti casi avrebbe agito e quanti di questi erano sbagliati. Il registro conserva le risposte come numeri, mai il contenuto, per 90 giorni.

Aggiungi prima ogni modello che usi a un eventuale elenco di modelli consentiti sulla tua chiave OpenRouter. Le chiamate in modalità ombra vengono registrate senza costi per gli spazi di lavoro; le chiamate di un uso attivo vengono addebitate come le altre chiamate in background quando è impostato `BILLING_ENABLED`.

### Testimonianze

In **Impostazioni → Console di amministrazione → Testimonianze**, il proprietario dell'istanza conserva brevi citazioni di persone reali sul servizio del server, ognuna con ciò a cui la persona ha acconsentito, parola per parola. Una citazione compare solo quando è **Pubblicata**, e solo dove scegli tu: la schermata di accesso e la schermata dei piani nell'app (servono almeno due citazioni pubblicate, altrimenti non compare nulla), e qualsiasi sito web che crei a partire dal `GET /v1/testimonials` pubblico (senza accesso, in cache per un'ora; restituisce la citazione, il nome e il ruolo mostrati, le stelle, la provenienza e un'etichetta, mai email, account o il registro del consenso).

- Una citazione non può essere pubblicata senza il testo del consenso, né finché il suo testo inizia con `[PLACEHOLDER`.
- **Ritirata** la rimuove e conserva il registro del consenso (la copia nell'app si aggiorna entro un giorno); Elimina la rimuove definitivamente. Una citazione ritirata torna solo con un nuovo consenso, e mai mentre il suo account è in fase di eliminazione. L'eliminazione di un account ritira subito le citazioni collegate.
- Chiunque abbia ricevuto qualcosa in cambio di una citazione (mesi gratuiti, uno sconto legato alla recensione) riceve un'etichetta, ad esempio "Ha ricevuto uno sconto".
- L'app può anche chiedere alle persone "Ti piace Casama? Raccontacelo in una frase." dopo un momento positivo. È disattivato finché non attivi il flag remoto `testimonial_ask` nelle [Impostazioni remote dell'app](#remote-app-settings). Ciò che le persone inviano arriva come bozza (una per persona ogni 90 giorni) e non compare mai da solo.

### Impostazioni remote dell'app

In Impostazioni → Console di amministrazione → **Impostazioni app**, il proprietario dell'istanza può modificare tutte le app installate senza una release. Le impostazioni sono in JSON:

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: le app più vecchie di questa versione su una piattaforma mostrano **È ora di aggiornare Casama** al posto dell'app, con un pulsante **Aggiorna** che porta a `update_urls` per quella piattaforma. Piattaforme: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }` copre tutte le app con quel messaggio finché non torna `null`.
- `announcements`: fino a 10 banner. Ognuno ha un `id`, un `title`, e facoltativamente `body`, `url`, `level` (`info` o `warning`), una finestra temporale, `platforms` e `min_version` / `max_version`. Un banner chiuso resta chiuso su quel dispositivo.
- `flags`: interruttori on/off che l'app legge per nome.
- `links` (D-372): sostituisce un link che l'app apre, per nome. I valori devono essere `https://`; un nome che ometti mantiene il link dell'app. Nomi: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64`, e il video introduttivo (D-459): `intro_video` (il video 16:9), `intro_video_vertical` (la versione 9:16 per i telefoni tenuti in verticale; senza, i telefoni riproducono `intro_video`), e `intro_video_youtube` / `intro_video_youtube_vertical` (**Guarda su YouTube** nel lettore). Un link video che termina con `.mp4`, `.m4v`, `.mov`, `.webm` o `.m3u8` viene riprodotto nel lettore dell'app; qualsiasi altro link, come una pagina YouTube, si apre nel browser. Il flag `intro_video` impostato su `false` nasconde la riga del video nelle nuove chat.
- `prompts` (D-372): i prompt già pronti dell'estensione per Chrome, per nome: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (il menu del tasto destro) e `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (scrittura in una casella di testo). Fino a 40, da 1 a 1.000 caratteri ciascuno.
- `quick_reactions` (D-372): le emoji, da 1 a 8, proposte per prime quando si reagisce a un messaggio.
- `crash_reporter` (D-417): quale sistema di segnalazione degli arresti anomali usano le app, `sentry`, `crashlytics`, `posthog` o `none`, come `default` e per piattaforma, ad esempio `{ "default": "sentry", "android": "crashlytics" }`. Le app lo adottano al successivo avvio. Vedi [Quale sistema di segnalazione degli arresti anomali viene usato](/self-hosting/configuration#which-crash-reporter-runs).

Il server aggiunge `names` (nomi visualizzati per le app delle chiamate agli strumenti e per i provider DNS) a ciò che invia; non è qualcosa che imposti tu. Le app più vecchie ignorano ogni campo che non conoscono.

**Testi delle email** (D-372), accanto a Impostazioni app, cambia i testi delle email di benvenuto (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) e del riepilogo della galleria (`gallery_digest`): per tipo, facoltativamente `subject`, `preheader` (`{count}` è il numero di nuovi elementi in un riepilogo), `title`, `intro` (da 1 a 8 paragrafi, dopo il saluto "Ciao …,") e `button`. Il pannello si apre con i testi integrati; un campo che rimuovi torna a quelli. I link, il saluto, l'elenco degli elementi di un riepilogo e le email di fatturazione e dei domini restano come li scrive Casama.

Le app leggono le impostazioni senza accesso (`GET /v1/app-config`), ogni mezz'ora e ogni volta che tornano in primo piano, e conservano l'ultima copia per quando sono offline.

### Endpoint di stato

| Endpoint    | Cosa controlla                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | Il processo dell'API risponde. Sempre `200` finché è attivo.               |
| `/readyz`   | L'API riesce a raggiungere il database. Altrimenti `503` con `"degraded"`. |

Il supervisor ha un proprio `/healthz` sulla porta 8788, dentro lo stack.

## Log

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` mostra le ultime 200 righe di ogni servizio; `-f` le segue. L'API, il worker, il supervisor e il proxy di uscita scrivono righe JSON, un evento per riga. Il proxy di uscita registra ogni connessione in uscita aperta da un computer.

Per vedere i computer dei bot, che girano fuori da Compose:

```sh
docker ps --filter name=casama-c-
```

Imposta il livello di dettaglio dell'API e del worker con `LOG_LEVEL` (vedi [Telemetria e osservabilità](/self-hosting/configuration#telemetry-and-observability)). Per le tracce a livello di esecuzione, usa Langfuse o un collector OpenTelemetry (vedi [Telemetria e osservabilità](/self-hosting/configuration#telemetry-and-observability)).

## Inoltro dei log di audit

L'inoltro dei log di audit trasmette il log di audit di ogni spazio di lavoro ai tuoi sistemi. È una funzionalità aziendale: richiede una chiave di licenza che includa `audit_forwarding`. Senza, gli endpoint rispondono `402`.

I proprietari e gli amministratori dello spazio di lavoro gestiscono gli inoltri tramite l'API su `/v1/orgs/{id}/audit-forwarders` (`GET` per elencarli, `POST` per aggiungerne uno, `DELETE /{forwarder_id}` per rimuoverlo). Ogni inoltro invia a una destinazione:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Obbligatorio: il segreto di firma                                     |
| `otlp`    | `url` (Casama invia a `<url>/v1/logs`)                          | Facoltativo: JSON di intestazioni aggiuntive, ad esempio un token di autenticazione       |
| `s3`      | `bucket`; facoltativi `endpoint`, `region` (predefinito `us-east-1`), `prefix` (predefinito `casama-audit`) | Obbligatorio: `{"access_key_id":"...","secret_access_key":"..."}` |

Ad esempio, un webhook firmato:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` è il token di accesso di un amministratore che ha effettuato l'accesso (vedi [API](/develop/api)). Aggiungi `"from":"start"` per inviare tutta la cronologia invece di partire da adesso.

Come funziona l'invio:

- Il worker esegue un passaggio ogni minuto e invia le nuove righe in ordine, in lotti fino a 500.
- **Webhook:** JSON `{forwarder_id, events}` con un'intestazione `X-Casama-Signature: t=<unix>,v1=<hex>`, l'HMAC-SHA256 di `<t>.<body>` con il tuo segreto.
- **OTLP:** ogni riga diventa un record di log con `service.name=casama`, ambito `casama.audit`.
- **S3:** un oggetto JSON Lines per lotto in `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, in stile path, così funzionano AWS S3, R2 e MinIO.
- L'invio avviene almeno una volta. Un lotto non riuscito resta in attesa (il `last_error` dell'inoltro spiega il motivo) e viene reinviato al passaggio successivo.

I segreti sono conservati in Supabase Vault.

## Scalabilità

**Concorrenza del worker.** `RUN_CONCURRENCY` (predefinito `20`) è il numero di esecuzioni che un worker elabora contemporaneamente. Aumentalo su una macchina più grande, poi esegui `casama selfhost up`. Il worker apre fino a `RUN_CONCURRENCY + 5` connessioni al database. Tieni d'occhio `casama_queue_depth` e l'avviso `CasamaQueueBacklog` per capire quando ne serve di più.

**Dimensione dei computer.** `COMPUTER_MEMORY_MB` (predefinito `2048`) imposta la memoria di ogni nuovo computer. Ogni computer riceve anche 1 CPU, 512 processi, un `/tmp` da 1 GB e 512 MB di memoria condivisa. Calcola la memoria dell'host come circa 2 GB per ogni computer in esecuzione, più lo stack stesso.

**Pool di computer pronti.** `WARM_POOL_SIZE` mantiene avviati e non assegnati quel numero di computer senza desktop, così un nuovo computer parte in pochi secondi invece di dover fare il boot. Un nuovo computer con la dimensione predefinita ne prende uno, e il pool si riempie di nuovo dopo ogni assegnazione e ogni minuto. I computer desktop e quelli di dimensione personalizzata partono sempre a freddo. Ogni membro del pool usa memoria mentre aspetta. Funziona solo con il provider Docker.

**Computer inattivi.** Il worker mette in sospensione i computer dopo 5 minuti senza attività, così solo i computer in uso occupano memoria e CPU. Terminali aperti, comandi in esecuzione e spettatori in diretta tengono attivo un computer. Con il provider Docker, un computer in sospensione conserva la cartella home su disco per 24 ore (`COMPUTER_WARM_HOURS`), così si riattiva in pochi secondi; dopo, o prima se il disco ha meno del 25% di spazio libero, la cartella home viene archiviata nell'archivio oggetti e rimossa. Sotto il 10% di spazio libero, le sospensioni archiviano subito. `COMPUTER_WARM_SLEEP=off` archivia a ogni sospensione, come prima.

### Eseguire i computer su un host separato

Su un server pubblico, tieni il codice non affidabile e il socket Docker lontani dalla macchina con i tuoi dati. Il supervisor, il proxy di uscita e il relay TURN devono girare insieme sull'host dei computer: il supervisor collega il proxy e il relay alla rete di ogni computer tramite il nome del container.

1. Sull'host dei computer, estrai la stessa release e copia `.env` e `images.env` dall'host dell'app.
2. Nel file compose sull'host dei computer, pubblica la porta del supervisor solo sull'interfaccia privata, ad esempio in `services.supervisor`:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Scarica e avvia solo quei servizi:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. Su entrambi gli host, imposta `TURN_PUBLIC_HOST` su un nome che punta all'host dei computer, e apri lì la porta 3478 (UDP e TCP).
5. Sull'host dell'app, il file compose imposta `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` nel blocco condiviso `x-casama`. Cambialo con l'indirizzo privato dell'host dei computer (`http://10.0.0.2:8788`), poi ferma e rimuovi i servizi locali `supervisor`, `egress` e `turn`.
6. Collega i due host tramite una rete privata o WireGuard. Il supervisor verifica `SUPERVISOR_TOKEN` a ogni chiamata, ma non dovrebbe mai essere raggiungibile da Internet.

Con i computer su un altro host, i loro archivi stanno nel volume `objects` di quell'host. Fai il backup lì, oppure passa all'[archiviazione oggetti S3](/self-hosting/configuration#object-storage) così entrambi gli host vedono lo stesso archivio. Aggiungi il node-exporter dell'host dei computer alle impostazioni di Prometheus per ricevere i suoi avvisi sulla memoria.

## Kubernetes

Un chart Helm è previsto in una release futura. Oggi un server self-hosted gira su Docker Compose.

## Account inattivi

**Amministrazione → Panoramica → Account inattivi** imposta ogni passaggio della regola sugli account inutilizzati su **Disattivato**, **Solo report** o **Attivo**. Tutto è **Disattivato** per impostazione predefinita. **Solo report** si limita a contare cosa succederebbe. **Attivo** agisce 14 giorni dopo che premi **Invia a tutti un'email sulla regola**. L'attività viene eseguita ogni giorno alle 04:05 UTC. Una pulizia giornaliera degli archivi dei computer rimuove anche i caricamenti incompleti e gli archivi non referenziati; non viene eseguita se dovesse eliminare più di metà dell'archivio. Vedi [Account inattivi](/guide/privacy#inactive-accounts) per la regola.

## Vedi anche

- [Self-hosting](/self-hosting/)
- [Configurazione](/self-hosting/configuration)
- [Provider di computer](/self-hosting/computers)
- [Risoluzione dei problemi](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
