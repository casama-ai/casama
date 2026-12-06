# Configurazione

Tutte le impostazioni di un'installazione Compose stanno in un unico file: `.env`. L'installer lo scrive al primo avvio con segreti generati e alcuni valori predefiniti. Questa pagina elenca ogni impostazione che puoi inserirvi, raggruppata per argomento, con il valore predefinito e cosa fa.

`images.env`, accanto a esso, fissa le immagini della release che usi; lo scrivono l'installer e gli aggiornamenti. Vedi [Database e autenticazione](#database-and-auth) per le impostazioni che Compose imposta al posto tuo.

## Cambiare un'impostazione

1. Modifica `.env`. Usa un `NAME=value` per riga. Un valore vuoto equivale a non impostato.
2. Applica la modifica:

   ```sh
   casama selfhost up
   ```

   Oppure, senza la CLI:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose ricrea ogni servizio le cui impostazioni sono cambiate. Tutti i servizi Casama leggono le impostazioni solo all'avvio, quindi ogni modifica richiede questo passaggio. `docker compose restart` non basta: riavvia i container con le vecchie impostazioni.

::: tip Profili facoltativi
`casama selfhost up` non indica alcun profilo Compose tranne `link`, che aggiunge mentre l'accesso remoto è attivo. Se hai cambiato un'impostazione per il monitoraggio, la ricerca, i PDF delle pagine o i backup, aggiungi il profilo: `docker compose ... --profile monitoring up -d`. Docker Compose legge anche `COMPOSE_PROFILES` dal file env, quindi `COMPOSE_PROFILES=monitoring,web` in `.env` li mantiene attivi per ogni comando. Rieseguire `./install.sh` aggiunge da solo il profilo `backup` se hai installato con `--backups`.
:::

Alcune impostazioni vengono lette dal server ma non sono passate dal file compose incluso. Sono elencate in [Impostazioni avanzate](#advanced-settings), con le istruzioni per aggiungerle.

## Base e URL

| Nome                     | Predefinito                         | Cosa fa                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Impostato dall'installer            | Cosa serve Caddy: un dominio (`casama.example.com`, HTTPS automatico) oppure `:80` (HTTP semplice, per `--local` o dietro un altro proxy).      |
| `CASAMA_PUBLIC_URL`      | Impostato dall'installer            | L'indirizzo pubblico, ad esempio `https://casama.example.com`. Usato come indirizzo dell'API, dell'app e di Supabase, e per i reindirizzamenti di Auth.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | L'indirizzo della web app, quando è servita su un host proprio (ad esempio `https://app.example.com`). I link nelle email e negli inviti portano lì, a meno che non sia impostato `CASAMA_OPEN_URL`. |
| `CASAMA_OPEN_URL`        | (vuoto)                         | Una pagina che apre i link nell'app installata, altrimenti nella web app (Casama Cloud usa `https://casama.ai/open`). Vuoto: i link vanno alla web app. |
| `HTTP_PORT`              | `80`                            | Porta dell'host su cui Caddy ascolta per HTTP.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Porta dell'host su cui Caddy ascolta per HTTPS.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Dove Caddy serve Pages: un dominio dedicato (`pages.example.com`, HTTPS automatico) o una porta.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | L'indirizzo pubblico di Pages, usato nei link alle pagine dei bot. Impostalo in modo che corrisponda a `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Porta dell'host che Caddy pubblica per Pages.                                                                                                  |
| `CORS_ORIGINS`           | (vuoto)                         | Origini web aggiuntive, separate da virgole, autorizzate a chiamare l'API da un browser. L'indirizzo pubblico è sempre autorizzato.                       |
| `CHROME_EXTENSION_IDS`   | L'id di Casama per Chrome         | Id delle estensioni autorizzate a chiamare l'API da Chrome o Edge, separati da virgole. Il valore predefinito autorizza Casama per Chrome. Aggiungi un id per autorizzare una tua build. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Permette a Casama per Firefox di chiamare l'API. Firefox assegna a ogni installazione un indirizzo proprio, quindi non può essere elencato per id; `false` lo esclude. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Richieste al minuto sull'API e sui webhook, per utente che ha effettuato l'accesso o altrimenti per indirizzo IP. Gli endpoint di Casama Link ne ottengono dieci volte tanto. |
| `UPDATE_CHECK_URL`       | (vuoto: nessun controllo degli aggiornamenti)       | Dove la console di amministrazione controlla le nuove release, nel formato dell'API latest-release di GitHub.                                         |
| `CASAMA_IMAGE_SERVER` e gli altri `CASAMA_IMAGE_*` | Dalla release, in `images.env` | L'immagine esatta usata da ogni servizio, fissata tramite digest. Gli aggiornamenti la riscrivono. |
| `CASAMA_ENGINE_VERSION`  | Dalla release, in `images.env` | La versione dell'engine che usi.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Quanto tempo un'API in arresto lascia per completare le richieste a cui sta rispondendo prima di uscire.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Quando un deploy avvia prima la nuova API e passa il testimone (SIGUSR2), per quanto tempo la vecchia continua a gestire le chiamate vocali e telefoniche.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Quanto tempo un worker in arresto lascia per completare il passaggio su cui si trova ogni bot; le esecuzioni proseguono sul worker successivo.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | L'indirizzo su cui ascoltano le porte HTTP, HTTPS e Pages di Caddy. `--behind-proxy` e `--local` impostano `127.0.0.1`; `--lan` imposta `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (vuoto: `X-Forwarded-For`)    | Un'intestazione che il tuo edge imposta con l'indirizzo del chiamante, per i limiti di frequenza sulle richieste senza accesso. Dietro Cloudflare, `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (vuoto: il valore predefinito di Auth)         | Lo stesso per i limiti di accesso per chiamante di Supabase Auth. Dietro Cloudflare, `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Prefisso dei nomi fissi dei container e di container, reti e volumi dei computer dei bot. Cambialo per eseguire due stack sulla stessa macchina. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | La pagina aperta da un codice QR di accesso, che passa il codice all'app. Il codice viaggia dopo `#`, quindi la pagina non lo riceve mai.           |

**Pagine su un dominio dedicato.** Le pagine web dei bot vengono servite da un'origine separata, così gli script di una pagina non condividono mai l'origine con Casama. Su un server pubblico, assegna loro un nome dedicato:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Punta il DNS del nome al server; Caddy ottiene il certificato automaticamente.

**Cambiare l'indirizzo dopo l'installazione.** Rieseguire l'installer non cambia l'indirizzo. Modifica questi valori insieme, poi esegui `casama selfhost up`:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Dietro un altro proxy

Se un load balancer o un altro reverse proxy termina il TLS:

1. Imposta `CASAMA_SITE=:80` così Caddy serve HTTP semplice. `./install.sh --behind-proxy --domain <name>` lo fa per te.
2. Mantieni `CASAMA_PUBLIC_URL` sull'indirizzo pubblico `https://`.
3. Instrada il tuo proxy verso la porta HTTP di Caddy (`HTTP_PORT`), compresi gli upgrade WebSocket.
4. Imposta `HTTP_BIND=127.0.0.1` (l'installer lo fa con `--behind-proxy`). Le porte pubblicate da Docker scavalcano il firewall dell'host, quindi `0.0.0.0` servirebbe HTTP semplice a chiunque possa raggiungere l'IP del server.
5. Mantieni la porta 3478 (UDP e TCP) raggiungibile direttamente per la visualizzazione in diretta, e imposta `TURN_PUBLIC_HOST` (`--turn-host`) su un nome che punta al server solo tramite DNS, non attraverso il proxy HTTP. I contenuti multimediali restano dentro coturn, quindi l'intervallo del relay 49160–49260 non deve essere aperto.
6. Se il proxy è un tunnel sulla stessa macchina (ad esempio Cloudflare Tunnel), ogni richiesta arriva a Caddy dall'indirizzo del tunnel. Imposta `TRUSTED_CLIENT_IP_HEADER` sull'intestazione che contiene l'indirizzo reale (`cf-connecting-ip` per Cloudflare), altrimenti tutti i chiamanti senza accesso condividono un unico limite di frequenza.

## Licenza

| Nome | Predefinito | Cosa fa |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` nel file compose self-host | Attiva i controlli della licenza. |
| `CASAMA_INSTANCE_ID` | Generato | Un id casuale per questo server. L'installer lo scrive una volta; conservalo. La tua licenza è legata a esso. |
| `CASAMA_LICENSE_KEY` | (vuoto) | Una chiave di licenza. L'app desktop scrive qui la tua chiave personale. Una chiave impostata in seguito nell'app o con `casama selfhost license` viene salvata nel database e prevale quando è più recente. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Dove il server rinnova la licenza. |

Vedi [Licenze](/self-hosting/licenses).

## Segreti generati

L'installer li genera al primo avvio. Non modificarli su un server in funzione a meno che la tabella non dica che è sicuro: diversi sono incorporati nel database o l'uno nell'altro.

| Nome                     | Cos'è                                                                     | Si può cambiare?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Password per Postgres e per i ruoli di servizio di Supabase                           | No. Postgres mantiene la password con cui è stato avviato la prima volta.              |
| `WORKER_DB_PASSWORD`     | Password per `casama_worker`, il ruolo di database del worker con privilegi minimi       | Sì. Il servizio `migrate` la reimposta a ogni avvio.                |
| `AUTH_HOOK_SECRET`       | Segreto condiviso per l'hook di registrazione (`v1,whsec_…`), su Auth e sull'API         | Sì, se lo cambi in entrambi i posti e riavvii Auth e l'API.      |
| `JWT_SECRET`             | Firma i token di Supabase                                                          | No. `ANON_KEY` e `SERVICE_ROLE_KEY` sono firmati con esso.               |
| `ANON_KEY`               | Chiave anon di Supabase (un JWT)                                                      | No                                                                     |
| `SERVICE_ROLE_KEY`       | Chiave del ruolo di servizio di Supabase (un JWT)                                              | No                                                                     |
| `SECRET_KEY_BASE`        | Il segreto di Supabase Realtime                                                     | No                                                                     |
| `REALTIME_ENC_KEY`       | La chiave di crittografia di Supabase Realtime                                             | No                                                                     |
| `SAML_PRIVATE_KEY`       | La chiave di firma SAML di Supabase Auth (RSA, PKCS#1, DER in base64)                     | No                                                                     |
| `SUPERVISOR_TOKEN`       | Il token dell'API e del worker per il supervisor (16+ caratteri)                 | Sì, con un `casama selfhost up` completo                                   |
| `COMPUTER_TOKEN_SECRET`  | Deriva i token di ogni computer                                             | No. I computer esistenti smetterebbero di rispondere.                            |
| `EGRESS_CONTROL_TOKEN`   | Il token del supervisor per l'API di controllo del proxy di uscita                      | Sì, con un `casama selfhost up` completo                                   |
| `INTERNAL_TOKEN`         | Segreto condiviso per gli endpoint interni dell'API (32+ caratteri)                | Sì, con un `casama selfhost up` completo                                   |
| `TURN_SECRET`            | Il segreto condiviso di coturn per le credenziali a breve durata della visualizzazione in diretta (16+ caratteri)   | Sì, con un `casama selfhost up` completo                                   |
| `SEARXNG_SECRET`         | Il segreto di SearXNG (profilo search)                                          | Sì, con un `casama selfhost up` completo                                   |
| `METRICS_TOKEN`          | Token bearer per `/metrics` (16+ caratteri)                                   | Sì. Prometheus lo rileva al riavvio.                           |
| `GRAFANA_ADMIN_PASSWORD` | La password `admin` di Grafana (profilo monitoring)                                | Solo prima del primo avvio di Grafana; dopo, cambiala in Grafana.     |

L'installer genera anche `CONTENT_ENCRYPTION_KEY`, a meno che tu non usi AWS KMS. Vedi [Chiavi di crittografia](#encryption-keys): non si può cambiare come le altre.

## Database e autenticazione

Compose collega questi valori per l'API e il worker a partire dai segreti generati. Impostali tu solo in una configurazione personalizzata.

| Nome                        | Predefinito                       | Cosa fa                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` o `worker`. L'API e il worker usano la stessa immagine.                                                     |
| `PORT`                      | `8787`                        | La porta HTTP dell'API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Imposta `production` in produzione (Compose lo fa).                                                                |
| `DATABASE_URL`              | Obbligatorio                      | URL di Postgres con accesso completo, per l'API.                                                                    |
| `WORKER_DATABASE_URL`       | Se manca, usa `DATABASE_URL`  | L'URL del worker con privilegi minimi (`casama_worker`). Compose lo costruisce da `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Obbligatorio                      | L'indirizzo pubblico di Supabase. Compose usa `CASAMA_PUBLIC_URL`, perché Caddy instrada `/auth/v1` e i percorsi simili.        |
| `SUPABASE_ANON_KEY`         | Obbligatorio                      | Chiave anon di Supabase. Le app la ricevono dal server.                                                            |
| `SUPABASE_JWT_SECRET`       | (vuoto: verifica con JWKS)     | Il segreto HS256 di Supabase. Se non è impostato, i token vengono verificati con il JWKS del progetto.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (vuoto)                       | Serve per amministrare il SSO SAML e per i codici di accesso (scansiona per accedere).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Come il server raggiunge Supabase stesso. Compose usa `http://kong:8000`, perché l'indirizzo pubblico potrebbe non rispondere dall'interno dello stack. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | L'indirizzo pubblico dell'app. Sempre autorizzato da CORS.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Da dove partono i link nelle email, negli inviti e nelle condivisioni, quando una pagina deve passarli all'app installata (D-326). Compose usa `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | L'origine della richiesta          | L'indirizzo pubblico dell'API, usato nei reindirizzamenti OAuth, nei webhook delle telefonate e nella visualizzazione in diretta.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Indirizzo pubblico di Pages. Compose lo imposta da `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (non impostato: Pages non viene servito)     | Porta su cui il processo dell'API serve Pages. Compose usa `8790` dentro lo stack.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Come il worker raggiunge gli endpoint interni dell'API.                                                           |
| `INTERNAL_TOKEN`            | Derivato da `DATABASE_URL`   | Segreto condiviso per gli endpoint interni. Imposta sempre un valore casuale; in produzione il server avvisa se manca.  |
| `SERVER_ALARM_TOKEN`        | (non impostato: route disattivata)            | Token bearer per `POST /hooks/server-alarm`: lo script di monitoraggio di un host lo usa per inviare un avviso al proprietario.      |
| `SUPERVISOR_URL`            | (non impostato: nessun computer)         | L'indirizzo del supervisor della sandbox. Compose usa `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (non impostato)                       | Token per il supervisor.                                                                                      |

## PDF delle pagine

**Esporta PDF** su una pagina la stampa con Chromium senza interfaccia grafica. Chromium non può mantenere la propria sandbox dentro un container normale, quindi gira in un container dedicato (Gotenberg, circa 500 MB) che non contiene segreti e sta su una rete privata dove c'è solo l'API: niente Internet, niente database. Le pagine vengono stampate da ciò che invia l'API; URL esterni e altri file sono bloccati.

1. Aggiungi `pdf` a `COMPOSE_PROFILES` in `.env` (oppure passa `--profile pdf`).
2. Imposta `PDF_RENDERER_URL=http://pdf:3000` nello stesso file.
3. Esegui `docker compose --env-file .env --env-file images.env up -d`.

| Nome               | Predefinito                 | Cosa fa                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (vuoto: esportazione PDF disattivata) | L'indirizzo del sidecar PDF. Compose: `http://pdf:3000`. |

### PDF e file Word creati dai bot

I bot creano file PDF e Word dal testo direttamente nel worker, senza sidecar e senza computer. L'immagine del server include Noto Sans CJK per cinese, giapponese e coreano, quindi non c'è nulla da configurare. Se esegui il worker fuori dall'immagine, installa Noto Sans CJK (`NotoSansCJK-Regular.ttc` e `NotoSansCJK-Bold.ttc`) e punta `CJK_FONT_DIR` alla loro cartella. Senza questi font, i PDF in quelle lingue vengono rifiutati con un messaggio chiaro; tutto il resto funziona comunque.

| Nome           | Predefinito                          | Cosa fa                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Cartella con le raccolte Noto Sans CJK.      |

## Link di invito

I link di invito hanno la forma `<PUBLIC_APP_URL>/join/<token>`. Se la web app è attiva, mostra l'invito; altrimenti Caddy invia `/join/*` a una piccola pagina dell'API con **Apri in Casama**. Perché i link aprano direttamente le app installate, pubblica i file dei link alle app:

| Nome                  | Predefinito            | Cosa fa                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (vuoto: nessun file)   | Id delle app iOS (`TEAMID.ai.casama.app`, separati da virgole) per `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Pacchetto Android per `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (vuoto: nessun file)   | Impronte SHA-256 dei certificati di firma Android, separate da virgole.                       |
| `APP_STORE_URL`       | (vuoto)            | Pagina dell'App Store collegata dalla pagina di invito.                                                      |
| `PLAY_STORE_URL`      | (vuoto)            | Pagina di Google Play collegata dalla pagina di invito.                                                    |

Le app rivendicano solo i link di un dominio integrato al loro interno, quindi sul tuo dominio i link aprono la pagina di invito, il cui pulsante **Apri in Casama** apre l'app e la indirizza al tuo server.

## Email

Supabase Auth invia link di accesso, conferme e reimpostazioni della password tramite SMTP. Casama invia gli inviti tramite lo stesso server SMTP, oppure tramite Resend quando è impostato `RESEND_API_KEY`. L'email è facoltativa: senza, le persone accedono con una password e gli inviti restituiscono un codice da condividere.

| Nome                | Predefinito                        | Cosa fa                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (vuoto: Auth non invia email)   | Il tuo server SMTP.                                                                                     |
| `SMTP_PORT`         | `587`                          | Porta SMTP. `465` usa TLS fin dall'inizio; le altre porte richiedono STARTTLS.                                  |
| `SMTP_USER`         | (vuoto)                        | Nome utente SMTP.                                                                                       |
| `SMTP_PASS`         | (vuoto)                        | Password SMTP.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (vuoto)                        | L'indirizzo da cui partono le email di Auth.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Conferma i nuovi account senza email. Imposta `false` quando SMTP funziona.                                   |
| `RESEND_API_KEY`    | (vuoto)                        | Chiave Resend per le email di invito, usata al posto di SMTP. Senza nessuno dei due, un invito restituisce un codice da condividere.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Mittente delle email di Casama.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (vuoto)              | Chiave Resend a cui ricorrono le email di Casama quando il server SMTP o `RESEND_API_KEY` non funzionano. Le email di Auth non hanno questa riserva. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Mittente per la riserva. Il suo dominio deve essere verificato in Resend.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Dove arrivano i link nelle email di Auth quando l'app non ha indicato una destinazione. Impostalo sull'indirizzo della tua web app.  |
| `EMAIL_TEMPLATE_*`  | I modelli con il marchio Casama     | URL dei modelli email di Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Sostituiscine uno per usare il tuo. |

I link nelle email di Auth portano a `<CASAMA_PUBLIC_URL>/auth/v1/verify`, che Caddy inoltra ad Auth.

Per attivare la conferma via email e i link di accesso:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Registrazioni ed elenchi di indirizzi consentiti

| Nome                     | Predefinito                          | Cosa fa                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (vuoto: il primo account)       | Email dei proprietari dell'istanza, separate da virgole, che hanno accesso alla console di amministrazione.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` disattiva le nuove registrazioni in Supabase Auth.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (vuoto: chiunque)                  | Solo queste email o questi domini possono registrarsi, separati da virgole: `ana@example.com,@example.org` (per un dominio funziona anche `example.org`).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (l'installer imposta `true`) | `true` fa sì che Supabase Auth chiami l'hook di registrazione di Casama. Serve per l'elenco degli indirizzi consentiti e riserva i posti della licenza al momento della registrazione. |
| `SIGNUP_WAITLIST`        | `auto`                           | La lista d’attesa e il filtro degli inviti di Casama Cloud. `auto` significa solo dove la fatturazione è attiva, cioè su Casama Cloud. Un server self-hosted non lo tocca e non cambia nulla. I tuoi interruttori sono `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` e `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Dove le app e i rifiuti di registrazione mandano le persone per entrare nella lista d’attesa o inserire un codice. Usato solo dove esiste la lista d’attesa.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Il tetto di spesa giornaliero impostato sulla chiave OpenRouter di Casama Cloud, riportato qui. Il gruppo giornaliero della lista d’attesa salta un giorno dopo uno che ha superato il 60% del tetto. Usato solo dove esiste la lista d’attesa. |
| `AUTH_HOOK_SECRET`       | (vuoto)                          | Il segreto di firma dell'hook, `v1,whsec_<base64>`. Condiviso da Auth e dall'API.                                                              |
| `SIGNUP_HOOK_URI`        | Impostato dall'installer             | Dove Auth chiama l'hook: `http://host.docker.internal:8787/hooks/auth/before-user-created`, l'API sulla rete Docker privata `signup-hook`, per ogni installazione (i server precedenti a quella rete usavano `https://<domain>/hooks/auth/before-user-created`; `selfhost update` li aggiorna). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | URL di reindirizzamento che Supabase Auth accetta dopo l'accesso, separati da virgole. Mantieni il valore predefinito per le app: iPhone, Mac e Android tornano su `casama://`, Windows e Linux su un listener su `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SSO SAML in Supabase Auth. Gli spazi di lavoro registrano il proprio provider di identità tramite l'API (richiede una licenza aziendale che lo includa).                    |
| `ABUSE_CONTROLS`         | `auto` (disattivato in self-hosting)    | `auto`, `on` o `off`. Prove alla registrazione, email verificata prima dell'avvio dei computer e sospensione in caso di abuso del traffico in uscita. Pensato per Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` fa sì che il proxy di uscita rifiuti il traffico di posta e di crypto-mining dei computer e lo segnali.                                          |

Per limitare le registrazioni al tuo team:

1. Genera un segreto:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Aggiungi a `.env`:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Esegui `casama selfhost up`.

L'elenco degli indirizzi consentiti vale per ogni metodo di accesso, Google e Apple compresi. Gli altri vedono "limited to approved email addresses". Un elenco senza segreto dell'hook rifiuta ogni registrazione invece di accettare tutti.

::: warning
`SIGNUP_HOOK_URI` deve essere vuoto, un indirizzo `https://` o l'indirizzo `http://host.docker.internal:8787/…` dell'installer. Qualsiasi altro indirizzo `http://` semplice impedisce l'avvio di Supabase Auth, anche con l'hook disattivato.
:::

## Accesso con Apple e Google

La schermata di accesso offre **Continua con Apple** e **Continua con Google**. Su un nuovo server sono entrambi disattivati, quindi le persone accedono con l'email finché non imposti questi valori. Sono gli account con cui le persone entrano in Casama. Un client Google per Gmail, Calendar e Drive è una configurazione diversa, descritta più sotto in [Integrazioni](#integrations).

| Nome                     | Predefinito | Cosa fa                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` attiva Continua con Apple.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (vuoto) | Separati da virgole. Prima il Services ID, poi l'id dell'app `ai.casama.app`. Il primo serve per l'accesso dal browser. L'id dell'app serve per il pannello di sistema su iPhone e Mac.           |
| `APPLE_AUTH_SECRET`      | (vuoto) | Il client secret di Apple, un token firmato. Scade entro sei mesi. Creane uno nuovo dalla stessa chiave prima della scadenza, altrimenti l'accesso dal browser smette di funzionare.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` attiva Continua con Google.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (vuoto) | Il client id web di Google Cloud. Per permettere a una tua build dell'app di usare il pannello di accesso di Google su iPhone e Mac, aggiungi il suo client id iOS dopo una virgola.           |
| `GOOGLE_AUTH_SECRET`     | (vuoto) | Il secret di quel client.                                                                                                                                                 |

Apple e Google rimandano entrambi le persone a `https://<your domain>/auth/v1/callback`. Registra esattamente quell'indirizzo. Su Apple è l'URL di ritorno del Services ID. Su Google è un URI di reindirizzamento autorizzato del client web. Se Apple e Google raggiungono Auth con un nome diverso da `CASAMA_PUBLIC_URL`, imposta l'indirizzo completo in `AUTH_CALLBACK_URL`.

1. Nell'account Apple Developer, attiva Accedi con Apple per l'id dell'app `ai.casama.app`. Crea un Services ID e una chiave. Metti il Services ID per primo in `APPLE_AUTH_CLIENT_IDS`, poi `ai.casama.app`.
2. In Google Cloud, crea un client OAuth web (non un client iOS o Android) e copiane id e secret.
3. Aggiungi i valori a `.env` ed esegui `casama selfhost up`.

Apple chiede alle app con Accedi con Apple di revocare i token Apple di una persona quando elimina il proprio account. Fornisci al server la stessa chiave di Accedi con Apple e lo farà: l'app consegna ciò che Apple ha restituito all'accesso, e l'eliminazione dell'account lo revoca presso Apple.

| Nome                       | Predefinito                | Cosa fa                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (vuoto)                | La chiave di Accedi con Apple: il contenuto del file `.p8`, oppure un percorso. |
| `APPLE_SIGNIN_KEY_ID`      | (vuoto)                | L'id della chiave.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (vuoto)                | Il tuo team id Apple.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | L'id dell'app con cui accede il pannello di sistema.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | Il Services ID usato dall'accesso dal browser.                       |

## Passkey

Le persone possono accedere con una passkey (Face ID, impronta digitale o blocco schermo) dopo averne aggiunta una in Impostazioni → Passkey. Sul tuo server funziona nel browser, con il tuo dominio. Le app di App Store e Google Play sono legate a `casama.ai`, quindi nascondono le passkey quando sono collegate a un altro server.

| Nome                 | Predefinito               | Cosa fa                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` attiva le passkey.                                                               |
| `PASSKEY_RP_ID`      | (vuoto)               | Il tuo dominio senza `https://`, ad esempio `casama.example.com`. Obbligatorio se attivo.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Indirizzi da cui viene servita la web app, separati da virgole, se sono più di uno oltre all'indirizzo pubblico. |

Una passkey appartiene al suo dominio. Cambiare `PASSKEY_RP_ID` in seguito significa che tutti devono aggiungere di nuovo la propria.

iPhone e Mac usano il pannello di sistema di Apple, quindi serve `ai.casama.app` nell'elenco dei client id. Android, Windows, Linux e il web aprono il browser, ed è a questo che serve il secret. Mantieni `casama://app/login-callback` (Android) e `http://127.0.0.1:*/auth/callback` (Windows e Linux) in `ADDITIONAL_REDIRECT_URLS`. Se la web app è servita da un altro indirizzo, aggiungi anche quello.

## Modelli e AI Gateway

Le persone aggiungono le proprie chiavi dei modelli nell'app (Impostazioni → Chiavi dei modelli) o con `casama credential add`. Funziona qualsiasi endpoint compatibile con OpenAI, anche un Ollama locale. Queste impostazioni cambiano i valori predefiniti per tutto il server.

| Nome                        | Predefinito            | Cosa fa                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Modello predefinito per i nuovi bot su OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Modello predefinito per i nuovi bot su OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` o `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | I bot con più strumenti di questo numero caricano gli altri quando servono. `0` disattiva la funzione.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (attivo)        | `auto`, `on` o `off`. Permette alle persone di usare il proprio piano ChatGPT invece di una chiave API. Ogni piano serve solo il suo proprietario. `auto` è attivo a meno che la fatturazione non sia attiva. Vedi [Collegare un piano ChatGPT](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Quante esecuzioni elabora contemporaneamente un worker. Vedi [Scalabilità](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Quante di queste esecuzioni può avere in corso contemporaneamente uno spazio di lavoro; le altre aspettano il loro turno. `0` disattiva il limite. |
| `AI_GATEWAY_URL`            | (vuoto)            | Invia le chiamate ai modelli tramite Cloudflare AI Gateway: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (vuoto)            | Token per un gateway autenticato, inviato come `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (vuoto)            | Una chiave IA di Google per tutto il server: la usano le chiamate dal vivo negli spazi di lavoro che non hanno una propria chiave Gemini o OpenAI. Quelle chiamate le paghi a Google. |
| `LIVE_CALL_RELAY`           | `on`               | `on` o `off`. Con la fatturazione attiva, le chiamate dal vivo pagate con i crediti passano dall'API (`PUBLIC_API_URL`), che addebita ciò che riporta Gemini invece di ciò che riporta l'app. Senza fatturazione, oppure con `off`, l'app parla direttamente con Gemini. |

Con `AI_GATEWAY_URL` impostato, le chiamate per le chiavi OpenAI, Anthropic, Google, xAI e OpenRouter passano dal gateway, per cache, log e limiti di frequenza. Una credenziale con un proprio URL di base lo mantiene.

**Modelli locali.** Per usare Ollama in esecuzione sul server, consenti al server di raggiungerlo con [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress), poi aggiungilo come credenziale compatibile con OpenAI con l'indirizzo che il container del worker può raggiungere. Su Docker Desktop è `host.docker.internal`:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Su Linux, usa invece l'indirizzo LAN dell'host (ad esempio `http://192.168.1.20:11434/v1`).

Aggiungi `--embedding-model embeddinggemma` (dopo `ollama pull embeddinggemma`) perché anche la ricerca nella memoria giri in locale, e `--vision-model <name>` per un modello che legge le immagini ma non viene riconosciuto dal nome. I dettagli sono in [Modelli locali](/guide/bots#local-models).

## Archiviazione oggetti

Le cartelle home dei computer vengono archiviate nell'archivio oggetti quando vanno in sospensione, e lì vengono conservati anche i punti di ripristino. Per impostazione predefinita il supervisor li salva sul volume Docker `objects`, che su un singolo host non richiede altro.

Per un archivio compatibile con S3 (SeaweedFS dal profilo `s3`, Cloudflare R2, AWS S3 e altri), il supervisor legge queste impostazioni:

| Nome                    | Predefinito                | Cosa fa                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (filesystem)           | `s3` per usare un archivio compatibile con S3.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Cartella per l'archivio su filesystem.                                     |
| `S3_BUCKET`             | Obbligatorio con `s3`     | Nome del bucket.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Endpoint, ad esempio `http://casama-s3:8333` o `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (vuoto)                | Regione, ad esempio `auto` per R2.                                   |
| `S3_ACCESS_KEY_ID`      | (vuoto)                | Chiave di accesso. Il profilo `s3` la usa anche per creare l'utente di SeaweedFS.  |
| `S3_SECRET_ACCESS_KEY`  | (vuoto)                | Chiave segreta.                                                          |
| `S3_PREFIX`             | (vuoto)                | Prefisso delle chiavi nel bucket.                                        |
| `S3_CREATE_BUCKET`      | (disattivato)                  | `true` crea il bucket all'avvio.                                  |

::: warning Il file compose incluso non le passa al supervisor
Solo `S3_ACCESS_KEY_ID` e `S3_SECRET_ACCESS_KEY` arrivano al servizio `s3`. Per far passare il supervisor a S3, aggiungi le impostazioni a `environment:` del servizio `supervisor` nel file compose, come mostrato in [Impostazioni avanzate](#advanced-settings). Cambiare archivio non sposta gli archivi esistenti, quindi fallo prima che i computer siano andati in sospensione, oppure copia tu il contenuto del volume `objects` nel bucket.
:::

Con SeaweedFS sullo stesso host:

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

Poi avvialo con il profilo:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` archivia solo il volume `objects`. Con S3, fai il backup del bucket con gli strumenti del tuo provider di archiviazione.

### I file della Libreria

L'API e il worker hanno un secondo archivio: i file che i bot consegnano nelle risposte, che la Libreria conserva con le loro versioni, e le immagini, i video e i suoni nelle chat. Per impostazione predefinita è il volume Docker `library`, montato su `/data/library`. Per tenerlo invece in un archivio compatibile con S3, imposta questi valori in `.env`; Compose li passa all'API e al worker:

| Nome                            | Predefinito         | Cosa fa                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (filesystem)    | `s3` per usare un archivio compatibile con S3.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Cartella per l'archivio su filesystem.                   |
| `LIBRARY_S3_BUCKET`             | Obbligatorio con `s3` | Nome del bucket.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Endpoint, ad esempio un indirizzo R2.               |
| `LIBRARY_S3_REGION`             | `auto`          | Regione.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (vuoto)         | Chiave di accesso.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (vuoto)         | Chiave segreta.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Prefisso delle chiavi nel bucket.                      |

Il container `backup` pianificato include il volume `library` (`library.tar.gz`). `casama selfhost backup` no; vedi [Fare il backup del server](/self-hosting/operations#back-up-your-server).

## Computer e sandbox

Queste vanno al supervisor. I provider ospitati e le loro impostazioni sono in [Provider di computer](/self-hosting/computers).

| Nome                 | Predefinito                 | Cosa fa                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Memoria per ogni nuovo computer, in MB. Lo swap è limitato alla stessa quantità. L'API conta così anche un computer senza dimensione registrata. |
| `COMPUTER_HOST_MEMORY_GB` | Impostato dall'installer | Memoria che tutti i computer ospitati insieme possono usare, in GB. Un avvio oltre questa soglia resta in attesa con `capacity_full`. L'installer imposta la memoria della macchina meno 4 GB (almeno 2). `0` significa nessun limite. Vedi [Capacità del server](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (disattivato)               | Quanti computer senza desktop già avviati tenere in attesa, così un nuovo computer parte subito. Solo con il provider Docker.         |
| `SANDBOX_RUNTIME`    | Impostato dall'installer    | Il runtime Docker per i computer: `runsc` per gVisor, oppure vuoto per quello predefinito di Docker.                                 |

## Rete e traffico in uscita

| Nome                    | Predefinito           | Cosa fa                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (vuoto)           | Reti private che l'API e il worker possono chiamare, CIDR separati da virgole, ad esempio `192.168.1.0/24`. Altrimenti tutto ciò che è privato è bloccato.     |
| `TURN_PUBLIC_HOST`      | Impostato dall'installer | Il nome host che chi guarda usa per raggiungere il relay TURN. Il dominio, `localhost` con `--local`, oppure l'indirizzo LAN con `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Porta dell'host su cui è pubblicato il relay TURN, e la porta comunicata a chi guarda. "Esegui Casama su questo computer" la sposta quando la 3478 è occupata.              |
| `TURN_BIND`             | `0.0.0.0`         | L'indirizzo su cui ascolta la porta TURN. `--local` imposta `127.0.0.1`; `--lan` imposta `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` copre le chiamate che il server fa per i bot e per le persone: endpoint di modelli come Ollama, gestori di password come Vaultwarden, connessioni, server MCP e backend della memoria. Non cambia ciò che i computer possono raggiungere. Per i computer, il proxy di uscita blocca sempre gli indirizzi privati, di loopback, link-local (metadati cloud), CGNAT, multicast e riservati.

## Chiamate vocali e telefonate

La possibilità per i bot di telefonare ad altri numeri tramite l'account Twilio di uno spazio di lavoro è pronta ma per ora è disattivata. Per provarla, imposta `PHONE_CALLS=true` sul server (i bot ottengono lo strumento `voice.call`) e compila l'app con `--dart-define=PHONE_CALLS=true` (gli amministratori vedono **Impostazioni dello spazio di lavoro** → **Telefonate**). Serve un indirizzo `https://` pubblico, perché Twilio richiama `PUBLIC_API_URL` (Compose lo imposta su `CASAMA_PUBLIC_URL`).

Per far squillare gli iPhone per le chiamate tramite PushKit, e per aggiornare i widget di iPhone e Mac non appena qualcosa cambia, il server ha bisogno di una chiave token APNs per il bundle dell'app:

| Nome            | Predefinito   | Cosa fa                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (vuoto)   | La chiave token APNs: il contenuto del file `.p8`.     |
| `APNS_KEY_ID`   | (vuoto)   | L'id della chiave.                                      |
| `APNS_TEAM_ID`  | (vuoto)   | Il tuo team id Apple.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | Il topic push VoIP dell'app.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | Il bundle id dell'app. Le notifiche push dei widget vanno a `<bundle id>.push-type.widgets`. |

Senza una chiave, un server collegato a Casama Cloud invia le notifiche push di aggiornamento dei widget tramite il relay di Casama Cloud, come le altre notifiche. La notifica dice solo che qualcosa è cambiato: poi il widget recupera dal tuo server ciò che mostra. Senza collegamento e senza chiave, i widget di iPhone e Mac si aggiornano comunque secondo la propria pianificazione; i widget Android si aggiornano tramite `FCM_SERVICE_ACCOUNT`.

Le app per smartwatch (Apple Watch e Wear OS) raggiungono il tuo server con una chiave propria e accedono tramite l'app del telefono, perché un orologio non può conoscere l'indirizzo del tuo server. Le loro notifiche push passano dallo stesso relay. Vedi [Casama su Apple Watch](/guide/apple-watch).

## Notifiche push

| Nome                   | Predefinito   | Cosa fa                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (vuoto)   | Il JSON di un service account Firebase, su una sola riga, per il progetto Firebase con cui sono compilate le app. Non impostato: nessuna notifica push. |
| `FCM_SENDER_ID`        | (vuoto)   | Il numero di quel progetto Firebase (il suo sender id). Casama per Chrome lo usa per registrarsi alle notifiche push; se non è impostato, l'estensione controlla ogni minuto mentre Chrome è aperto. |

Le notifiche push raggiungono solo le app compilate con lo stesso progetto Firebase del service account. Senza notifiche push, la posta in arrivo dell'app mostra comunque ogni notifica.

Le app di App Store e Google Play sono compilate con il progetto Firebase di Casama, quindi la tua chiave non può raggiungerle. Collega invece il server a Casama Cloud e, finché `FCM_SERVICE_ACCOUNT` è vuoto, le sue notifiche e gli squilli delle chiamate passano da lì, gratis: `casama selfhost remote on` per un server sul tuo computer, oppure `casama selfhost remote link` per uno con un dominio proprio. Con **Notifiche private** attive, non contengono testo. Vedi [Usa il tuo server sul telefono](/self-hosting/remote-access#notifications).

## Integrazioni

| Nome                          | Predefinito   | Cosa fa                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (vuoto)   | Il tuo client OAuth di Google, per le connessioni a Gmail, Calendar e Drive.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (vuoto)   | Il suo secret.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (vuoto)   | Il tuo client OAuth di Zoho, per l'app Zoho con accesso unico (Mail, CRM, Desk, Books). Vedi [Connessioni](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (vuoto)   | Il suo secret.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (vuoto)   | Client OAuth per le app che non supportano la registrazione automatica, in JSON per id dell'app: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (vuoto)   | Una chiave Composio per tutto il server. Le app il cui accesso richiede un client che il server non ha (GitHub, Slack, Asana, le app di Google senza un client Google e altre) offrono allora **Accedi tramite Composio**. La scheda Servizi della console di amministrazione può tornare agli account personali delle persone. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Dove i fornitori rimandano le persone dopo l'accesso a un'app. Cambialo solo se i fornitori devono usare un altro indirizzo.                                 |
| `SEARXNG_URL`                 | (vuoto)   | Un'istanza SearXNG per la ricerca web negli spazi di lavoro senza una propria chiave di ricerca (Brave Search, Tavily, Parallel o Serper). Gratuita: `./install.sh --search` ne avvia una (`http://searxng:8080`). Le sue impostazioni devono consentire risultati in JSON. Viene sempre provata per ultima. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | La ricerca web del server per gli spazi di lavoro senza chiave, nell'ordine in cui vengono provati i servizi; risponde il successivo quando uno non funziona o non trova nulla. Nomi: `parallel`, `serper`, `deepseek`, `searxng`. Un provider senza chiave viene saltato. Le risposte vengono conservate per 6 ore per spazio di lavoro. |
| `PARALLEL_API_KEY`            | (vuoto)   | La chiave di [Parallel](https://parallel.ai) Search del server (1 $ ogni 1.000 ricerche). Paga il server; l'utilizzo mostra il costo di ogni ricerca. |
| `SERPER_API_KEY`              | (vuoto)   | La chiave [Serper](https://serper.dev) del server, risultati di Google (1 $ ogni 1.000 ricerche). |
| `DEEPSEEK_SEARCH_API_KEY`     | (vuoto)   | Una chiave API di DeepSeek per la Search API di DeepSeek (0,75 $ ogni 1.000). Usata solo quando `deepseek` è in `SEARCH_PROVIDER_ORDER`: in quel caso le ricerche vanno ai server di DeepSeek in Cina. |
| `UNSPLASH_ACCESS_KEY`         | (vuoto)   | Ricerca di foto per gli sfondi in Aspetto. Senza, l'app offre i propri motivi e le proprie foto.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | La galleria aperta di temi, combinazioni di colori, sfondi, competenze, app, bot iniziali, idee per routine e plugin verificati. Imposta `off` per disattivarla; un fork può puntare qui a un'altra galleria. Quando non è raggiungibile, restano gli stili, le competenze, le app e i bot integrati. |
| `GITHUB_API_TOKEN`            | (vuoto)                     | Un token GitHub per scaricare plugin, pacchetti e competenze da GitHub. Senza, GitHub concede al server 60 chiamate API all'ora (Casama legge i file pubblici da raw.githubusercontent.com, quindi un download richiede poche chiamate); con il token, 5.000. Basta un token fine-grained con accesso ai repository pubblici (sola lettura). Il secret `GITHUB_TOKEN` di uno spazio di lavoro apre comunque i suoi repository privati. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (vuoto)                     | Token del bot ottenuto da @BotFather per un bot Telegram condiviso da tutto il server (collegamento e registrazione da Telegram con un tocco). Vedi [App di chat](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (vuoto)                  | Segreto casuale (16+ caratteri) che verifica le chiamate webhook di Telegram per il bot ospitato. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (vuoto) | Un'app Discord condivisa da tutto il server: le persone accedono con Discord una volta, poi scrivono al bot in DM o usano `/ask`. Impostala sull'API e sul worker; il worker mantiene una connessione al Gateway. Vedi [App di chat](/guide/chat-apps#casama-s-discord-bot) e `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (vuoto)                  | Un invito al tuo server Discord, offerto quando il bot non riesce ad aprire un DM con qualcuno che non condivide alcun server con lui. |
| `EMAIL_SIGNUP_NAME`           | (vuoto)                     | Parte locale (ad esempio `get`) sul tuo dominio di posta ospitato, per iniziare e chattare via email. Vedi [Scrivi a Casama via email](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Numero massimo di email di configurazione/collegamento inviate al giorno dall'indirizzo `EMAIL_SIGNUP_NAME`. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (vuoto)                     | Token di accesso della Pagina Facebook per un bot Messenger condiviso da tutto il server su `/hooks/messenger/hosted`. Vedi [Casama su Messenger](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (vuoto)                     | App secret di Meta che verifica `X-Hub-Signature-256` sui webhook di Messenger ospitato. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (vuoto)                   | Token di verifica casuale (16+ caratteri) per l'handshake dei webhook di Meta su `/hooks/messenger/hosted`. |

Le schede mappa nelle chat usano chiavi inserite nell'app al momento della compilazione, non impostazioni del server; vedi [Schede mappa](/develop/contributing#map-cards).

Registra `https://casama.example.com/oauth/callback` come URI di reindirizzamento in ogni app OAuth. Vedi [Connessioni](/guide/connections).

### Galleria

Le impostazioni della galleria oltre a `GALLERY_URL`. I valori predefiniti vanno bene per quasi ogni server.

| Nome                   | Predefinito                                    | Cosa fa |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Se la galleria deve essere firmata. `required`: il server si fida solo di un catalogo il cui `manifest.sig` risulta valido con la chiave pubblica, altrimenti mostra la galleria come non disponibile. `optional`: controlla la firma quando il catalogo ne ha una (una firma non valida la rende comunque non disponibile). `off`: mai controllata. Senza chiave pubblica, è disattivata. |
| `GALLERY_PUBLIC_KEY`   | (vuoto)                                    | La chiave pubblica Ed25519 del catalogo, in base64 dei 32 byte grezzi. Vuoto: la chiave di Casama per il `GALLERY_URL` predefinito, nessuna per qualsiasi altro indirizzo. Impostala quando firmi un tuo catalogo (`GALLERY_SIGNING_KEY` nella sua CI). |
| `GALLERY_SOURCES`      | (vuoto)                                    | Altri cataloghi accanto a quello principale, separati da virgole: `url`, `name=url` oppure `name=url#<base64 public key>`. I loro elementi compaiono con id come `team:weekly-review`. Ogni cartella è organizzata come quella della galleria e verificata con lo stesso `node gallery/check.mjs`. Se uno non è raggiungibile, mancano solo i suoi elementi. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | Da dove vengono i numeri "Usato da 120 persone" sugli elementi della galleria. Sono i conteggi pubblici e aggregati di Casama (sotto le 10 persone non viene mostrato nulla). `off` li nasconde. Le installazioni del tuo server non vengono inviate da nessuna parte. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Dove **Invia alla galleria** apre le pull request (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (vuoto)                                    | Un token GitHub che può inviare branch e aprire pull request su quel repository. Vuoto: **Invia alla galleria** è disattivato su questo server. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Solo Casama Cloud (fatturazione attiva): crediti per le persone il cui elemento inviato raggiunge un certo numero di utenti attivi, in JSON (utenti attivi → crediti). Ogni elemento ottiene ciascuna ricompensa una sola volta. `off` disattiva le ricompense. Contano solo le persone con email confermata, un account di almeno 7 giorni e un'esecuzione riuscita con l'elemento (l'autore dell'elemento non conta mai), e un collaboratore riceve al massimo 110 $ per mese solare (UTC); il resto viene registrato e pagato il mese successivo. |

Un server offline può leggere una copia locale: punta `GALLERY_URL` a una cartella che servi tu, creata con `casama gallery mirror <dir>`, che verifica la firma durante il download.

## Fatturazione

La fatturazione è per Casama Cloud. Il file compose incluso imposta `BILLING_ENABLED=false` per l'API e il worker, quindi non ci sono piani Cloud, paywall o limiti di credito, e nessuna delle impostazioni di pagamento si applica. Ciò che il tuo server consente dipende dalla sua [licenza](/self-hosting/licenses). Le impostazioni il cui `auto` segue la fatturazione mantengono il comportamento self-hosted: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` e `REFERRALS` restano disattivate, e `CHATGPT_SIGN_IN` resta attiva.

Anche i piani gratuiti e i codici regalo (`scripts/comps.sh`, le route `/v1/admin/comps`) fanno parte della fatturazione: sono disattivati finché il proprietario dell'istanza non li attiva, e un server senza fatturazione non ha nulla da regalare. `COMP_LINK_BASE` (predefinito `https://casama.ai/g`) è dove punta il link di un nuovo codice regalo.

Il tempo dei computer viene registrato al costo che ha per chi li gestisce: E2B e Daytona ai prezzi pubblicati, Docker a una quota del server. Cambia i prezzi con `COMPUTER_RATES`, in JSON per provider (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), in USD per vCPU-ora e per GB-ora: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. Le tariffe salvate nelle tabelle dei costi della console di amministrazione prevalgono su `COMPUTER_RATES` (vedi sotto).

### Modelli, prezzi ed elenchi nella console di amministrazione

Il proprietario dell'istanza può cambiarli nella console di amministrazione senza una release né un riavvio (D-373, D-374). Ognuno si apre in JSON con accanto i valori integrati da cui copiare; il salvataggio controlla ogni riga e rifiuta l'intero valore con un elenco di ciò che non va, e ogni processo adotta un valore salvato entro un minuto. Un valore vuoto significa quello integrato. Una riga che un server più nuovo o più vecchio non sa leggere viene saltata e al suo posto vale il valore integrato.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Dove | Cosa | Prevale su |
| --- | --- | --- |
| Servizi > Catalogo dei modelli | Modelli predefiniti, piccoli, di test e in evidenza per provider; righe di prezzo e capacità (un id esatto o una regex `pattern`); prezzi delle immagini per i modelli OpenRouter. I prezzi sono in USD per milione di token (per immagine per i prezzi delle immagini) e rifiutano valori oltre 1.000 $ (5 $ per immagine). | Le righe nel codice. I prezzi indicati dal listino in tempo reale di un provider prevalgono comunque su una riga; `DEFAULT_MODEL_OPENROUTER` e `DEFAULT_MODEL_OPENAI` prevalgono comunque sul modello predefinito del catalogo. |
| Prezzi > Tabelle dei costi | Voce (trascrizione al minuto, voce Gemini ogni mille caratteri, Gemini Live al minuto), prezzi dei token di Gemini Live, tariffe dei computer per provider, contenuti multimediali (un'immagine, video al secondo); e le estensioni di dominio in vendita e i limiti di acquisto (3 nel primo mese di uno spazio di lavoro, 10 al mese dopo). | I valori nel codice; `COMPUTER_RATES` per i computer e `CASAMA_DOMAINS_TLDS` per le estensioni (entrambi usati quando non c'è nulla di salvato). Salva `"domain_tlds": null` per tornare a quelli. |
| Servizi > Siti della protezione del browser | Host aggiunti alle categorie della protezione disattivate per impostazione predefinita: `banking`, `health`, `passwords`, `government`. | Niente: possono solo aggiungere. Gli elenchi nel codice vengono sempre controllati, e le persone possono comunque riattivare una categoria. L'estensione per Chrome li legge da `GET /v1/browser-guard` una volta all'ora. |
| Servizi > Limiti delle chiamate | Chiamate dal vivo e squilli dei bot (D-426): `silence_seconds` (60; 20–900) prima che una chiamata silenziosa venga chiusa, `heartbeat_seconds` (15; 5–60), `abandoned_seconds` (60; 60–900) prima che il server chiuda una chiamata la cui app ha smesso di inviare heartbeat, `max_call_minutes` (60; 5–240), `warning_seconds` (60; 15–300) prima di un limite, quando il bot avvisa la persona, `ring_daily_cap` (3; 0–20, 0 significa che i bot non chiamano mai) squilli che una persona riceve al giorno, `ring_cooldown_minutes` (30; 0–1440) prima che un bot chiami di nuovo la stessa persona. Anche `GET`/`PUT /v1/admin/call-limits` con `{"limits": {...}}`. | I valori predefiniti nel codice. I valori fuori intervallo vengono rifiutati al salvataggio; l'heartbeat è limitato al massimo a un terzo di `abandoned_seconds`, e l'avviso al massimo a metà della chiamata più lunga. Le app adottano il limite di silenzio e l'heartbeat dalla chiamata successiva che avviano. |

Cambiare un prezzo cambia quanto costa l'utilizzo da quel momento in poi, non ciò che è già stato addebitato. I provider della schermata delle chiavi dei modelli (quali sono offerti per la chat e quali come altre chiavi, in che ordine, con quale suggerimento) arrivano da `/v1/config` del server come `key_providers`; le app più vecchie mantengono il proprio elenco.

I prompt di aggiornamento e di configurazione non sono nella console di amministrazione: sono contenuti della galleria, modificati tramite pull request verificate, con il testo integrato come riserva. Vedi [Formato del catalogo della galleria](/develop/gallery-format#prompts).

### Impostazioni usate solo da Casama Cloud

Il server le legge, e il file compose ne passa la maggior parte, ma hanno effetto solo con `BILLING_ENABLED=true`. Lasciale vuote sul tuo server.

| Nomi | A cosa servono |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Pagamenti sul web, nell'App Store e su Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Crediti per chi invita un amico |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: codici creator e commissioni (attivo con la fatturazione; Tolt per i pagamenti) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Controlli contro gli abusi in fase di registrazione |
| `CASAMA_LINK_CLOUD` | Offrire Casama Link ad altri server (attivo per impostazione predefinita quando la fatturazione è attiva) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Dove vanno e quanto costano le chiamate ai modelli e i computer dei server collegati |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Quali provider di OpenRouter servono le chiamate su `CLOUD_MODEL_UPSTREAM_KEY`. Uno stesso modello è venduto da molti provider a prezzi anche diverse volte differenti, e ognuno mantiene la propria cache dei prompt. `price` (il valore predefinito) prova prima il più economico, `throughput` e `latency` ordinano per velocità, e `off` lascia la distribuzione di OpenRouter tra i provider. `CLOUD_MODEL_PROVIDERS` è un elenco separato da virgole di tag dei provider da provare prima degli altri, in ordine (ad esempio `wafer,deepinfra/fp8`). La chiave OpenRouter propria di uno spazio di lavoro non viene toccata |
| `CLOUD_MODEL_CHAT_SORT` | Un ordinamento diverso (`price`, `throughput` o `latency`) per i passaggi del modello nelle chat in cui una persona sta aspettando. Nel nostro test `throughput` ha risposto circa 2,4 volte più velocemente a circa 3 volte il prezzo. Routine, aggiornamenti e lavoro in background mantengono `CLOUD_MODEL_PROVIDER_SORT`. Non impostato per impostazione predefinita: anche le chat usano quell'ordinamento |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | Le precisioni con cui OpenRouter può servire quei passaggi della chat. Se non è impostato, esclude gli host a 4 e 6 bit (int4, fp4, mxfp4, nvfp4, fp6), le cui chiamate agli strumenti non abbiamo testato, e mantiene gli host che non lo dichiarano. Un elenco separato da virgole (ad esempio `fp8,bf16`) lo sostituisce; `off` consente qualsiasi precisione. Routine e lavoro in background non vengono toccati |
| `CLOUD_MODEL_SMART` | Un modello più potente per una singola chiamata quando un'esecuzione è bloccata: lo stesso passaggio non è riuscito due volte di fila, oppure due passaggi di fila hanno dovuto essere passati alla persona. Poi l'esecuzione torna al proprio modello. Lo usano solo le esecuzioni sulla chiave OpenRouter condivisa del server con il modello predefinito, mai la chiave propria o il modello scelto di uno spazio di lavoro. Il modello deve essere consentito su quella chiave OpenRouter (una chiave con un elenco di modelli consentiti lo rifiuta, e la chiamata ripiega sul modello dell'esecuzione). Non impostato per impostazione predefinita: disattivato |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | La zona e l'account Cloudflare che contengono gli indirizzi e i tunnel dei server collegati |
| `CASAMA_LINK_SIGN_IN_URL` | Dove un amministratore dello spazio di lavoro approva un codice di collegamento (predefinito `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Rimozione dei tunnel dei server che hanno smesso di farsi vivi (`off`, `dry-run` o `on`; dopo 14 giorni) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Quando i proprietari dell'istanza vengono avvisati del numero di tunnel e di record DNS (700 tunnel, 200 record) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | Il relay per la visualizzazione in diretta lontano dal computer (il servizio TURN di Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Rivendita di dati a pagamento tramite Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Aiuto e supporto: dove vanno i messaggi dall'app (predefinito support@casama.ai, inviati con le tue impostazioni email) e l'assistente di supporto gratuito, che gira su `CLOUD_MODEL_UPSTREAM_KEY` (modello, tetto di spesa giornaliero di 10 $, 60 messaggi al giorno per persona, documentazione da cui si aggiorna) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Casama Help sulle pagine web pubbliche, per i visitatori che non hanno effettuato l'accesso: risponde in base alla documentazione e non vede alcun account. In produzione funziona solo con le chiavi di Cloudflare Turnstile, quindi è disattivato finché non le imposti. La sua chiave del modello (altrimenti `CLOUD_MODEL_UPSTREAM_KEY`), il modello, il tetto di spesa giornaliero (5 $), i messaggi che l'indirizzo di un visitatore può inviare al giorno (20) e le pagine autorizzate a chiamarlo |
| `ABUSE_INBOX` | Dove vengono inviate via email le segnalazioni fatte dall'interno dell'app (predefinito abuse@casama.ai); compaiono anche in Console di amministrazione > Segnalazioni |
| `WEB_RISK_API_KEY` | Una chiave API di Google Cloud con la Web Risk API attivata. Le pagine e i siti pubblici vengono allora controllati anche negli elenchi di malware e phishing di Google quando sono nuovi o modificati, e di nuovo ogni settimana; una pagina segnalata viene sospesa ("This page is under review") finché non la approvi o la rimuovi in Admin console > Reports. Gratis per le prime 100.000 verifiche al mese (poi 0,50 $ ogni 1.000); il worker si ferma a 95.000 al mese. Non impostato: viene eseguito solo il controllo integrato dei pattern di phishing (un campo password o carta su una pagina con meno di 7 giorni, oppure il nome di un grande marchio con una parola di accesso nel titolo di una pagina) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | Email su piani e acquisti (fine della prova, pagamento non riuscito, piano terminato, crediti in esaurimento) e una breve serie di benvenuto. Le email di benvenuto e di consigli partono solo quando è impostato `EMAIL_POSTAL_ADDRESS`, e ognuna ha un link per annullare l'iscrizione con un clic |

## Casama Link

Casama Link collega il tuo server a uno spazio di lavoro Casama Cloud. Vedi la [panoramica di Casama Link](/guide/casama-link).

| Nome                | Predefinito   | Cosa fa                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (vuoto)   | L'indirizzo di Casama Cloud: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (vuoto)   | La chiave Casama Link del server (`kcc_...`). Vuoto: Casama Link è disattivato. Il server la salva una volta nel suo Vault, poi la legge da lì. |

I modelli di Casama Cloud non hanno bisogno di queste due impostazioni. **Impostazioni → Modelli → Casama Cloud** (oppure `casama selfhost cloud-models on`) salva la chiave direttamente nel Vault e non riavvia mai il server. Senza `CASAMA_CLOUD_URL`, il server usa `CASAMA_LICENSE_SERVER` (`https://api.casama.ai` per impostazione predefinita) come indirizzo di Casama Cloud.

Con entrambe impostate:

- le notifiche passano da Casama Cloud quando la chiave può inviarle e `FCM_SERVICE_ACCOUNT` è vuoto;
- il provider di computer `casama-cloud` è disponibile, se la chiave ha l'ambito `computers`;
- uno spazio di lavoro può aggiungere una chiave modello OpenRouter con URL di base `<cloud>/link/v1/models` e con la chiave Casama Link come chiave, se la chiave ha l'ambito `models`.

Vedi [Computer cloud e crediti](/self-hosting/casama-link-cloud).

**Accesso remoto.** `casama selfhost remote on` (oppure **Usa sul telefono** nell'app desktop) scrive le impostazioni qui sotto insieme alle due precedenti, e cambia l'indirizzo e le impostazioni di registrazione. Non impostarle a mano; vedi [Cosa viene impostato](/self-hosting/remote-access#what-gets-set).

| Nome                     | Predefinito   | Cosa fa                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: il server mantiene un indirizzo pubblico tramite Casama Link, il container `connector` è in esecuzione (profilo Compose `link`) e il container `turn` inoltra al relay di Casama Cloud. |
| `CASAMA_INSTANCE_ID`     | (vuoto)   | L'id di questo server su Casama Cloud. Lo stesso id ottiene lo stesso indirizzo.    |
| `CASAMA_LOCAL_URL`       | (vuoto)   | L'indirizzo sul computer stesso del server, che la sua app continua a usare. |
| `SIGNUP_INVITED_ONLY`    | (vuoto)   | `true`: solo un indirizzo email con un invito in sospeso a uno spazio di lavoro può creare un account. Richiede l'hook di registrazione. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Dove il container `turn` inoltra i computer dei bot per la visualizzazione in diretta lontano dal computer. Deve corrispondere al relay di Casama Cloud. |

Compose imposta per l'API anche `CASAMA_LINK_TOKEN_FILE` (`/link/token`, dove l'API conserva il segreto del connector sul volume `link`) e `CONNECTOR_URL` (`http://connector:2000`, il controllo di disponibilità del connector).

## Siti e domini

Un sito è una pagina pubblicata sul web a un indirizzo proprio (vedi [Siti e domini](/guide/sites-and-domains)). I siti sono serviti dalla porta delle pagine (`PAGES_PORT`, 8790 in Compose), lo stesso processo che serve `PAGES_URL`, scelto in base al nome host della richiesta.

Gli indirizzi dei siti sono disattivati finché non imposti un dominio per i siti:

1. Scegli un dominio usato solo per i siti, mai il dominio dell'app o dell'API: un sito lì potrebbe leggere i cookie dell'app. Ad esempio `sites.example.com`, oppure un dominio dedicato.
2. Punta un record wildcard alla porta delle pagine: `*.sites.example.com` e `sites.example.com` verso il server (o verso il tunnel o il proxy che li inoltra alla porta 8790), con un certificato wildcard. Dietro Cloudflare Tunnel, una sola regola di ingresso generica verso `http://api:8790` copre ogni indirizzo.
3. Imposta `CASAMA_SITES_ZONE=sites.example.com` e riavvia l'API.

| Nome                | Predefinito            | Cosa fa                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (vuoto: siti disattivati) | Il dominio dei siti. Ogni sito ottiene `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (vuoto)     | L'indirizzo a cui le persone puntano un dominio di primo livello (`example.com`) quando collegano un proprio dominio. |
| `CASAMA_SITES_SERVER_IPV6` | (vuoto)     | Lo stesso per IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: il record del dominio di primo livello punta al server e il dominio viene inoltrato a `www`. `aname`: il provider DNS delle persone appiattisce un CNAME sul dominio di primo livello (ALIAS/ANAME), e il dominio viene servito direttamente. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare e Google | Resolver DNS-over-HTTPS usati per controllare i record di un dominio collegato, separati da virgole. |

I nomi `www`, `mail`, `api` e gli altri riservati al server non possono essere usati da un sito; nemmeno i nomi che iniziano con `d-` seguito da 16 caratteri, riservati ai domini collegati.

### Domini collegati

Le persone possono pubblicare un sito sul proprio dominio quando il tuo server è in grado di creare certificati per qualsiasi nome host. Scegli un'opzione:

- **Il tuo edge** (`CASAMA_SITES_OWN_EDGE=true`): il Caddy dello stack crea un certificato la prima volta che un nome viene aperto, dopo aver chiesto all'API (`http://api:8787/internal/tls-ask`), che risponde sì solo per l'indirizzo di un sito attivo o per un host di un dominio di cui ha la prova. Lo stesso interruttore attiva il sito generico di Caddy (`sites-edge-true.caddy`), quindi serve anche gli indirizzi del tuo dominio dei siti. Le porte 80 e 443 devono raggiungere Caddy direttamente, non tramite un tunnel. Le persone aggiungono un record `A`/`AAAA` verso `CASAMA_SITES_SERVER_IPV4`/`IPV6` (o un CNAME verso il tuo host delle pagine) e un record `TXT` che dimostra che il dominio è loro.
- **Cloudflare for SaaS** (le tre impostazioni `CASAMA_SITES_CF_*`): Cloudflare crea i certificati per i nomi host personalizzati sulla zona del tuo dominio dei siti, e tu continui a usare un tunnel.

| Nome                      | Predefinito   | Cosa fa                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: il tuo Caddy crea i certificati (TLS on demand).        |
| `CASAMA_SITES_CF_ZONE_ID` | (vuoto)   | La zona Cloudflare del dominio dei siti, con Cloudflare for SaaS attivo.      |
| `CASAMA_SITES_CF_API_TOKEN` | (vuoto) | Un token con il permesso SSL and Certificates: Edit solo su quella zona.            |
| `CASAMA_SITES_CF_API_URL` | L'API di Cloudflare | Solo per i test.                                                 |

Senza nessuna delle due, **Usa il tuo dominio** non viene offerto. L'acquisto di domini tramite Casama è solo per Casama Cloud e resta disattivato sui server self-hosted, a meno che tu non configuri un account presso un registrar (vedi `docs/DOMAINS-RUNBOOK.md` nel repository).

## Telemetria e osservabilità

| Nome                           | Predefinito                                   | Cosa fa                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` invia conteggi anonimi una volta a settimana (vedi sotto).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Dove va la telemetria.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry se è impostato `SENTRY_DSN`, altrimenti PostHog se è impostato `POSTHOG_API_KEY`, altrimenti nulla), `sentry`, `posthog` o `none`. |
| `SENTRY_DSN`                   | (vuoto)                                   | Un DSN con protocollo Sentry: sentry.io, Sentry self-hosted o GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (vuoto)                                   | Chiave del progetto PostHog per le segnalazioni di errori (e per l'analisi del prodotto quando `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` invia eventi di prodotto e riepiloghi giornalieri ai tuoi strumenti di analisi: PostHog, Google Analytics 4 o entrambi (Casama Cloud lo attiva). Servono le chiavi di almeno uno dei due. Le persone e gli spazi di lavoro che hanno scelto di non partecipare vengono saltati. |
| `ANALYTICS_PROVIDERS`          | (ogni provider con chiavi)                | Quali provider ricevono gli eventi di prodotto: `posthog`, `ga4`, `posthog,ga4` o `none`. Lascialo vuoto per usare ogni provider di cui sono impostate le chiavi. |
| `GA4_MEASUREMENT_ID`           | (vuoto)                                   | Google Analytics 4 (gratuito): l'id di misurazione (`G-…`) di uno stream di dati web per gli eventi del server.                       |
| `GA4_API_SECRET`               | (vuoto)                                   | Un secret API di Measurement Protocol per quello stream (Amministratore → Stream di dati → lo stream → Secret API di Measurement Protocol). |
| `GA4_PROPERTY_ID`              | (vuoto)                                   | Facoltativo. L'id numerico della proprietà GA4: con l'impostazione qui sotto, un account eliminato definitivamente viene cancellato anche da GA4.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (vuoto)                                   | La chiave JSON di un service account Google con ruolo Editor su quella proprietà, per quelle cancellazioni.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | Il tag `environment` sugli eventi di analisi e di errore: `production`, `staging` o `development`.                       |
| `INTERNAL_EMAILS`              | (vuoto)                                   | Indirizzi email, separati da virgole, dei tuoi account e degli account di test. I loro eventi sono contrassegnati come interni (`is_internal` in PostHog, `traffic_type=internal` in Google Analytics) così puoi filtrarli. Gli indirizzi non vengono mai inviati a nessuno dei due servizi. |
| `INTERNAL_EMAIL_DOMAINS`       | (vuoto)                                   | Lo stesso, per interi domini (`example.com`). Il confronto non distingue tra maiuscole e minuscole.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (vuoto)                                   | Facoltativo. Una chiave API personale di PostHog con ambito di scrittura sulle persone: quando un account viene eliminato definitivamente, vengono cancellati anche la sua persona e i suoi eventi in PostHog. |
| `POSTHOG_PROJECT_ID`           | (vuoto)                                   | Il progetto PostHog a cui appartiene la chiave qui sopra.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | L'indirizzo dell'app PostHog per la cancellazione delle persone (la tua regione o l'indirizzo self-hosted).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | L'indirizzo di acquisizione di PostHog, per un'altra regione o un PostHog self-hosted.                                               |
| `LOG_LEVEL`                    | `info`                                    | Il livello di dettaglio dei log dell'API e del worker: `debug`, `info`, `warn` o `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (vuoto)                                   | Invia le tracce a un collector OpenTelemetry.                                                                           |
| `LANGFUSE_BASE_URL`            | (vuoto)                                   | Indirizzo di Langfuse. Con tutte e tre le impostazioni di Langfuse, le esecuzioni inviano tracce LLM (gli spazi di lavoro possono rinunciare).                   |
| `LANGFUSE_PUBLIC_KEY`          | (vuoto)                                   | Chiave pubblica di Langfuse.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (vuoto)                                   | Chiave segreta di Langfuse.                                                                                                 |
| `METRICS_TOKEN`                | Generato                                 | Token bearer per le metriche Prometheus su `/metrics`. Senza, `/metrics` è disattivato in produzione.                     |

**La telemetria** è disattivata finché non la attivi. Con `TELEMETRY=on`, il worker invia una volta a settimana un id casuale dell'istanza, la versione di Casama e due numeri: bot e utenti attivi negli ultimi 7 giorni. Nient'altro: niente nomi, email, contenuti, chiavi o indirizzi.

**L'analisi del prodotto** va solo dove la indirizzi tu. Ogni provider si attiva quando le sue chiavi sono impostate; `ANALYTICS_PROVIDERS` sceglie tra loro in una riga (ad esempio `ga4` per usare solo Google Analytics, o `none` per fermarli tutti mantenendo le chiavi). GA4 riceve solo eventi legati a una persona: gli eventi a livello di spazio di lavoro e i riepiloghi giornalieri restano in PostHog. Le app che compili tu inviano dati di analisi solo quando il loro `client/config/telemetry.json` indica un provider (vedi il README del client).

**Le segnalazioni di errori** vengono ripulite prima di partire: corpi delle richieste, intestazioni, cookie e utenti vengono rimossi, e i valori che sembrano segreti e le email vengono oscurati. Le app che compili tu possono anche inviare segnalazioni al tuo Firebase Crashlytics con `CRASHLYTICS_ENABLED=true` in `client/config/telemetry.json` (iOS, Android e macOS); segue l'interruttore "Condividi dati di utilizzo e report sugli arresti anomali" dell'app.

### Quale sistema di segnalazione degli arresti anomali viene usato

Un'app usa un solo sistema di segnalazione degli arresti anomali alla volta (D-417): Sentry, Firebase Crashlytics, il tracciamento degli errori di PostHog, oppure nessuno. Due insieme si contenderebbero i segnali nativi di arresto e dividerebbero lo stesso arresto anomalo tra due dashboard. La build delle tue app decide cosa possono usare: Sentry richiede `SENTRY_DSN`, PostHog richiede `POSTHOG_API_KEY`, Crashlytics richiede `CRASHLYTICS_ENABLED=true` e un progetto Firebase e funziona solo su iOS, Android e macOS, e `ERROR_REPORTING=none` li esclude tutti.

Puoi cambiare quale usare senza una nuova build, dalle impostazioni remote dell'app in Amministrazione → Impostazioni app ([Impostazioni remote dell'app](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Le chiavi sono `default` e le piattaforme `ios`, `android`, `macos`, `windows`, `linux` e `web`; i valori sono `sentry`, `crashlytics`, `posthog` o `none`. A ogni avvio, prima che parta qualsiasi sistema di segnalazione, l'app sceglie:

1. il valore di questa piattaforma, altrimenti `default`, dalle impostazioni salvate all'ultimo controllo;
2. se non è impostato, o se la build non può usarlo su questa piattaforma, il `ERROR_REPORTING` della build stessa (`auto` significa Sentry quando c'è un DSN, altrimenti PostHog quando c'è una chiave);
3. se la build non può usare nemmeno quello, nessuno.

`none` disattiva sempre le segnalazioni degli arresti anomali. Una modifica raggiunge un'app entro mezz'ora e ha effetto al successivo avvio; le app che non conoscono l'impostazione la ignorano. L'interruttore "Condividi dati di utilizzo e report sugli arresti anomali" disattiva comunque il sistema scelto. L'analisi del prodotto di PostHog non dipende da questa impostazione. Le build ufficiali caricano i simboli degli arresti anomali su ogni sistema per cui sono configurate (scripts/upload-symbols.sh), quindi un cambio non rende mai illeggibili gli arresti anomali. I dettagli per il supporto (Impostazioni → Aiuto) mostrano il sistema in uso.

## Backup e avvisi

Queste impostazioni vengono lette dai profili facoltativi `backup` e `monitoring`, non dal server. Sono spiegate in Operazioni.

| Nome | Cosa fa |
| --- | --- |
| `CASAMA_BACKUPS` | `on` se hai installato con `--backups`, così rieseguire l'installer mantiene il profilo `backup`. |
| `BACKUP_*` | Dove e quando il container `backup` carica i file. Vedi [Backup esterni](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Dove Alertmanager invia gli avvisi via email, tramite le impostazioni SMTP sopra. Vedi [Avvisi](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Letto da `casama selfhost backup` dalla tua shell, non da `.env`: destinatari age per `--encrypt`. |

## Archivio dei segreti

I segreti con nome dei bot stanno per impostazione predefinita in Supabase Vault nel tuo database. Un amministratore dello spazio di lavoro può invece tenerli in Infisical, nelle impostazioni dello spazio di lavoro → **Dove sono conservati i segreti**, con il client id e il secret di un'identità macchina. Non c'è un'impostazione del server per questo. Le altre credenziali di Casama (chiavi dei modelli, token delle connessioni) restano comunque in Vault.

## Chiavi di crittografia

La crittografia a riposo protegge in Postgres il contenuto dei messaggi, gli eventi delle esecuzioni, i ricordi, i riepiloghi, il testo dei ticket, le pagine e le conoscenze. È disattivata per impostazione predefinita e la attivano i proprietari di ogni spazio di lavoro, una volta che il server ha una chiave.

| Nome                               | Predefinito         | Cosa fa                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (generato)     | La chiave del server che avvolge le chiavi degli spazi di lavoro: 32 byte, in base64. `install.sh` ne crea una a meno che non sia impostato KMS; fanne un backup. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (vuoto)         | Chiavi precedenti durante una rotazione, separate da virgole.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (vuoto)         | Usa invece AWS KMS: l'id o l'ARN della chiave.                                                                       |
| `CONTENT_KMS_REGION`               | (vuoto)         | La regione della chiave KMS.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (vuoto)         | Credenziali AWS per KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (vuoto)         | Credenziali AWS per KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (vuoto)         | Token di sessione facoltativo per le credenziali temporanee.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (disattivato)    | `on` archivia i dati sulla salute solo per gli spazi di lavoro con la crittografia a riposo attiva.                                         |

::: danger Fai il backup della chiave
Senza la chiave, il contenuto crittografato non si può leggere. Conservane una copia in un posto diverso dal server.
:::

**Ruotare la chiave del server:**

1. Genera una nuova chiave con `openssl rand -base64 32`.
2. Sposta il valore attuale in `CONTENT_ENCRYPTION_KEY_PREVIOUS` e metti la nuova chiave in `CONTENT_ENCRYPTION_KEY`.
3. Esegui `casama selfhost up`.
4. Aspetta almeno un'ora. La manutenzione oraria del worker riavvolge ogni chiave di spazio di lavoro che usa ancora la vecchia chiave del server. I proprietari possono anche ruotare subito la chiave del proprio spazio di lavoro nelle impostazioni dello spazio di lavoro.
5. Rimuovi `CONTENT_ENCRYPTION_KEY_PREVIOUS` ed esegui di nuovo `casama selfhost up`.

La rotazione cifra di nuovo le chiavi degli spazi di lavoro e le chiavi Su di te delle persone; non riscrive le righe. La ricerca non può guardare dentro il testo protetto: la ricerca nella memoria e nelle conoscenze usa solo gli embedding, che restano non crittografati.

**Se il database è trapelato:** ruotare la chiave del server non basta, perché una copia del database più la vecchia chiave del server apre comunque le vecchie chiavi dei dati. Sostituisci anche le chiavi dei dati:

1. Ruota la chiave del server come sopra.
2. Come proprietario dell'istanza, chiama `POST /v1/admin/encryption/replace-keys`. Sostituisce la chiave dei dati di ogni spazio di lavoro e la chiave Su di te di ogni persona. Un proprietario di uno spazio di lavoro può fare lo stesso per il proprio spazio con `POST /v1/orgs/{id}/encryption/replace-key`.
3. Il worker ricrittografa ogni riga con le nuove chiavi in background, 500 righe per colonna al minuto. Le righe vengono decrittografate e crittografate di nuovo nel server, mai in Postgres, e restano leggibili normalmente per tutto il tempo. Lo stato della crittografia dello spazio di lavoro mostra `rekeying: true` finché non ha finito.
4. Una vecchia chiave viene eliminata 15 minuti dopo lo spostamento della sua ultima riga, quando nel database non resta più alcun valore crittografato con essa.

Il contenuto della copia trapelata resta leggibile per chi la possiede; sostituire le chiavi protegge tutto da quel momento in poi.

## Inoltro dei log di audit e funzionalità enterprise

Single sign-on SAML, esportazione e inoltro dei log di audit richiedono una licenza aziendale che li includa (le licenze annuali aggiungono single sign-on e inoltro dei log di audit). La chiave va in `CASAMA_LICENSE_KEY` oppure si inserisce nell'app; vedi [Licenze](/self-hosting/licenses). Vedi [Inoltro dei log di audit](/self-hosting/operations#audit-log-forwarding).

## Privacy e conservazione dei dati

| Nome                           | Predefinito   | Cosa fa                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Giorni tra la richiesta di eliminazione di un account e la sua eliminazione definitiva (da 0 a 30).                                            |

Gli account eliminati vengono cancellati definitivamente insieme agli spazi di lavoro di cui sono gli unici proprietari e agli snapshot dei loro computer. Gli eventi delle esecuzioni vengono conservati secondo l'impostazione di conservazione di ogni spazio di lavoro (predefinita 180 giorni). Vedi [Privacy](/guide/privacy).

## Impostazioni avanzate

Il server e il supervisor leggono queste impostazioni, ma il file compose incluso non le passa. Aggiungile a `environment:` del servizio nel file compose della tua cartella di installazione. Un aggiornamento sostituisce quel file, quindi prendi nota delle tue modifiche. L'API e il worker condividono il blocco `x-casama` in cima:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Poi imposta il valore in `.env` ed esegui `casama selfhost up`. Un aggiornamento sostituisce il file compose, quindi riapplica la modifica dopo l'aggiornamento.

**API e worker:**

| Nome                       | Predefinito             | Cosa fa                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | I computer delle persone come computer dei bot tramite l'app desktop companion.                         |
| `EMBEDDINGS`               | `auto`              | `auto` crea gli embedding dei ricordi con la chiave OpenAI dello spazio di lavoro quando ne ha una; `none` usa solo la ricerca full-text. |
| `AI_GATEWAY_PROVIDERS`     | (tutti)               | Limita AI Gateway ad alcuni provider, separati da virgole: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (vuoto)             | Un link a un visualizzatore di tracce contenente `{trace_id}`, mostrato nelle cronologie delle esecuzioni.                          |
| `TURN_TLS_PORT`            | (vuoto)             | Offre anche un indirizzo `turns:` su questa porta. Il relay incluso non offre TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (quello di AWS)             | Un endpoint KMS personalizzato, ad esempio un endpoint VPC.                                            |
| `MODEL_PRICES_URL`         | L'elenco dei modelli di OpenRouter | Dove il worker legge i prezzi dei modelli una volta al giorno, per il costo mostrato su esecuzioni e budget. `off` usa solo la tabella integrata. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | Il modello Gemini Live per le chiamate dal vivo (usato quando uno spazio di lavoro ha una chiave IA di Google).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Quando una chiamata dal vivo viene accorciata: quando la conversazione supera la soglia di attivazione, i turni più vecchi vengono eliminati finché non si scende all'obiettivo. Una conversazione a due voci richiede circa 1.500 token al minuto, quindi i valori predefiniti accorciano dopo circa cinque minuti di conversazione e mantengono gli ultimi due. Gemini Live addebita ogni turno per tutta la chiamata fino a quel momento, quindi valori più bassi rendono le chiamate lunghe più economiche e valori più alti permettono al bot di ricordare più cose della chiamata. Le istruzioni e gli strumenti del bot non vengono contati; accompagnano comunque ogni turno. Entrambi devono essere almeno `1000`, e l'obiettivo deve essere inferiore alla soglia. |
| `PDF_CHROMIUM_PATH`        | (vuoto: esportazione PDF disattivata) | Un binario Chromium nell'immagine dell'API stessa, usato quando `PDF_RENDERER_URL` è vuoto. Chromium non può mantenere la propria sandbox in un container normale, quindi è preferibile [il sidecar](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (vuoto)             | Il segreto di firma di una sottoscrizione webhook di Composio a `<PUBLIC_API_URL>/hooks/composio`. Con questo, la nuova posta e le modifiche al calendario nelle app collegate tramite Composio avviano in anticipo la scansione di aggiornamento di un bot; senza, le scansioni seguono la loro pianificazione. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (vuoto: incolla un token del bot) | Un'app Slack tua per installare i bot negli spazi di lavoro Slack con un clic (manifest in `infra/slack/`). Senza, le persone collegano Slack con un token del bot. Vedi [App di chat](/guide/chat-apps). |

**Supervisor:**

| Nome                   | Predefinito         | Cosa fa                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | CPU per ogni nuovo computer.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | CPU che un computer può usare mentre la macchina host le ha libere; la sua quota di una macchina occupata segue comunque la sua dimensione. |
| `DEFAULT_PROVIDER`     | `docker`        | Il provider per i computer che chiedono quello predefinito. Vedi [Provider di computer](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Per quanto tempo lo streamer della visualizzazione in diretta resta attivo dopo che l'ultimo spettatore se n'è andato.               |
| `OBJECT_STORE`, `S3_*` | Filesystem      | Vedi [Archiviazione oggetti](#object-storage).                                                    |
| Impostazioni dei provider      | (nessuna)          | Vedi [Provider di computer](/self-hosting/computers).                                        |

**Proxy di uscita:**

| Nome                    | Predefinito   | Cosa fa                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (vuoto)   | Altri intervalli di indirizzi da bloccare per i computer, oltre agli intervalli privati integrati. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Con `EGRESS_ABUSE=on`: nuove connessioni al minuto che un computer può aprire verso uno stesso host. Oltre questo valore il proxy risponde 429 (`X-Casama-Egress: flood`) e segnala un flood; tre in un'ora sospendono lo spazio di lavoro. `0` lo disattiva. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Con `EGRESS_ABUSE=on`: il limite di upload di ogni computer in Mbit/s, come media su circa un minuto (un picco equivalente a 10 secondi passa alla massima velocità). Oltre questo valore il proxy legge dal computer più lentamente invece di interromperlo. I download non sono limitati. `0` lo disattiva. |

**Solo per test e sviluppo.** Il server legge anche nomi che lo indirizzano verso servizi fittizi o registrano le chiamate ai modelli. Non impostarli mai su un server reale: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` e `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` e `EGRESS_PROXY_PORT` e `NAME_PREFIX` del supervisor sono impostati dentro le immagini o da Compose; lasciali come sono.

## Vedi anche

- [Self-hosting](/self-hosting/)
- [Operazioni](/self-hosting/operations)
- [Provider di computer](/self-hosting/computers)
- [Risoluzione dei problemi](/self-hosting/troubleshooting)
- [Privacy](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Usa il tuo server sul telefono](/self-hosting/remote-access)
