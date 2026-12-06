# Risoluzione dei problemi

Problemi che potresti incontrare gestendo il tuo server Casama, ognuno con sintomo, causa e soluzione. La maggior parte inizia con gli stessi due comandi:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

I proprietari dell'istanza possono anche controllare lo stato di ogni servizio in Impostazioni → Console di amministrazione.

## Licenza

### "license_required"

**Causa:** il server non ha ancora una licenza, quindi è in modalità di configurazione.

**Soluzione:** accedi con il tuo account Casama nell'app collegata al server per ottenere una licenza personale, oppure inserisci una chiave aziendale. Sul server, esegui `casama selfhost license personal` per una licenza personale. Vedi [Licenze](/self-hosting/licenses).

### "license_expired"

**Causa:** la licenza è scaduta da più di 14 giorni, quindi le nuove esecuzioni dei bot si fermano. I tuoi dati sono ancora lì da leggere, esportare e salvare.

**Soluzione:** assicurati che il server possa raggiungere `api.casama.ai` così una chiave personale o di prova può rinnovarsi, oppure inserisci una nuova chiave.

### "license_seats"

**Causa:** aggiungere un altro membro richiede più posti. Una licenza personale ha un solo membro.

**Soluzione:** ottieni una [licenza aziendale](/self-hosting/licenses#business) con abbastanza posti, oppure rimuovi un membro.

### La licenza ha smesso di rinnovarsi

**Causa:** il server non riesce a raggiungere `api.casama.ai`, oppure la licenza si è spostata: hai effettuato l'accesso per una licenza personale su un altro computer.

**Soluzione:** controlla l'HTTPS in uscita. Per usare di nuovo questo server, ottieni una licenza personale su di esso; la licenza torna qui.

## Installazione

### Errore "Docker is not running (or this user cannot use it)"

**Causa:** il daemon Docker non è in esecuzione, oppure il tuo utente non ha il permesso di usarlo.

**Soluzione:** avvia Docker (`sudo systemctl start docker`, oppure apri Docker Desktop). Su Linux, aggiungi il tuo utente al gruppo `docker` (`sudo usermod -aG docker $USER`), esci e accedi di nuovo, ed esegui `docker info` per verificare.

**Nella configurazione guidata dell'app per Mac** (Configura Casama su questo Mac), il passaggio di Docker aspetta finché `docker info` non risponde. Se aspetta per più di un minuto:

- Cerca la balena di Docker nella barra dei menu. Docker è pronto quando la balena smette di muoversi.
- Se Docker mostra una finestra che ti chiede di accettare i suoi termini, completala prima. Accedere a Docker è facoltativo.
- Esegui `docker info` nel Terminale. Se stampa una versione del server, premi **Verifica di nuovo** nell'app. Se stampa un errore, chiudi Docker dal suo menu, riaprilo e aspetta la balena.
- Funzionano anche OrbStack e Colima: avviali e assicurati che `docker info` risponda.

### Errore "Docker Compose v2 is needed"

**Causa:** è installato solo il vecchio `docker-compose` (v1), oppure non c'è affatto Compose.

**Soluzione:** installa il plugin Docker Compose così che `docker compose version` funzioni, poi esegui di nuovo l'installer.

### Errore "Couldn't pull the images"

**Causa:** nessun accesso a Internet, oppure il registry ha limitato i download anonimi. Le immagini di Supabase arrivano da `public.ecr.aws`, che consente solo pochi download anonimi alla volta. L'installer scarica già due immagini alla volta e riprova cinque volte.

**Soluzione:** aspetta qualche minuto ed esegui di nuovo l'installazione. Le immagini già scaricate vengono conservate.

### Avviso "Warning: less than 8 GB of memory"

**Causa:** la macchina ha meno memoria di quella che serve a Casama per alcuni computer.

**Soluzione:** l'installazione prosegue, ma i computer potrebbero non avviarsi. Usa una macchina più grande, abbassa `COMPUTER_MEMORY_MB` o esegui i computer altrove (vedi [Fornitori di computer](/self-hosting/computers)).

### Errore "The API did not become ready"

**Causa:** qualcosa nello stack non si è avviato entro tre minuti. I soliti sospetti: il servizio `migrate`, Supabase Auth, oppure l'API che si arresta per un'impostazione errata.

**Soluzione:**

1. Controlla quali servizi non sono attivi: `casama selfhost status`.
2. Leggi i loro log: `casama selfhost logs migrate api auth`.
3. Se `api` registra `Invalid environment: <NAME>: ...`, correggi quell'impostazione in `.env` ed esegui `casama selfhost up`.
4. Se `migrate` registra `Auth/Realtime schemas did not appear`, vedi la voce successiva.

### Le migrazioni restano in attesa, poi non riescono con "Auth/Realtime schemas did not appear"

**Causa:** `migrate` aspetta fino a quattro minuti che Supabase Auth e Realtime creino i loro schemi nel database prima di applicare le migrazioni di Casama. Se Auth o Realtime continuano ad arrestarsi, gli schemi non compaiono mai.

**Soluzione:** leggi `casama selfhost logs auth realtime` e correggi ciò che segnalano (la voce successiva tratta il caso più comune). Poi esegui `casama selfhost up`; `migrate` viene rieseguito e applica solo le migrazioni non ancora applicate (registrate in `public.casama_migrations`).

### Supabase Auth non si avvia

**Sintomo:** `auth` si riavvia di continuo; l'accesso non riesce con un errore del gateway.

**Causa:** di solito una di queste:

- `SIGNUP_HOOK_URI` è un indirizzo `http://` semplice. Supabase Auth accetta solo URL di hook `https://` (http semplice solo su localhost e `host.docker.internal`), e altrimenti non si avvia, anche con l'hook disattivato.
- `SAML_PRIVATE_KEY` è in formato PKCS#8. Auth richiede PKCS#1. Gli installer precedenti a novembre 2026 scrivevano PKCS#8.

**Soluzione:** esegui di nuovo `./install.sh`: converte la chiave SAML e lascia invariato il resto di `.env`. Imposta `SIGNUP_HOOK_URI` su vuoto (lo compila l'installer) oppure su `https://<your domain>/hooks/auth/before-user-created`. Poi esegui `casama selfhost up`.

### Ho rieseguito l'installer con `--domain`, ma l'indirizzo non è cambiato

**Causa:** quando `.env` esiste, l'installer lo mantiene. `--domain`, `--local` e `--http-port` valgono solo per la prima esecuzione.

**Soluzione:** modifica tu le impostazioni dell'indirizzo in `.env`. Vedi [Base e URL](/self-hosting/configuration#core-and-urls).

### Caddy non riesce a ottenere un certificato

**Sintomo:** il browser mostra un errore TLS; `casama selfhost logs caddy` mostra errori ACME.

**Causa:** il dominio non punta ancora al server, oppure le porte 80 e 443 non sono raggiungibili da Internet.

**Soluzione:** controlla il record DNS (`dig +short casama.example.com`) e il firewall, poi esegui `docker compose --env-file .env --env-file images.env restart caddy`. Dietro un altro proxy che termina il TLS, imposta `CASAMA_SITE=:80` (vedi [Dietro un altro proxy](/self-hosting/configuration#behind-another-proxy)).

## Controlli di stato

### La pagina principale dice "Casama is running", ma l'app non riesce ad accedere

**Causa:** quel messaggio significa che Caddy è attivo ma la web app non è installata; risponde solo alla pagina principale. Gli altri percorsi mostrano lo stato reale.

**Soluzione:** controlla direttamente l'API:

```sh
curl -i https://casama.example.com/readyz
```

`200` con `"status":"ok"` significa che l'API e il database funzionano. Un `503` con `"degraded"` significa che l'API non riesce a raggiungere il database: controlla `casama selfhost logs db api`. Un `502` con "Casama isn't ready yet" significa che Caddy non riesce a raggiungere quel servizio.

## Accesso ed email

### Le email di conferma e di accesso non arrivano mai

**Causa:** Supabase Auth invia email solo tramite SMTP, e un nuovo server non lo ha configurato. I nuovi account vengono confermati automaticamente (`EMAIL_AUTOCONFIRM=true`), quindi le password funzionano, ma i link di accesso, i codici e le reimpostazioni della password via email no.

**Soluzione:** imposta `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` e `SMTP_ADMIN_EMAIL` (vedi [Email](/self-hosting/configuration#email)), poi `casama selfhost up`. Controlla i problemi di consegna in `casama selfhost logs auth`.

### I link nelle email aprono una pagina che non esiste

**Causa:** i file compose più vecchi costruivano i link di Auth come `<address>/verify`, ma Auth è servito sotto `/auth/v1`. Oppure i link arrivano all'indirizzo dell'API quando ti aspettavi la tua web app.

**Soluzione:** aggiorna: il file compose incluso ora invia i link a `<address>/auth/v1/verify`. Per portare le persone sulla tua web app dopo che aprono un link, imposta `AUTH_SITE_URL` sul suo indirizzo (vedi [Email](/self-hosting/configuration#email)), poi `casama selfhost up`.

### Gli inviti mostrano un codice invece di inviare un'email

**Causa:** non è impostato né SMTP (`SMTP_HOST`) né Resend (`RESEND_API_KEY`), quindi Casama non può inviare email.

**Soluzione:** condividi il codice con la persona, oppure imposta le impostazioni SMTP (o `RESEND_API_KEY`) e `EMAIL_FROM`, poi riavvia.

### Ogni registrazione viene rifiutata con "limited to approved email addresses"

**Causa:** `SIGNUP_ALLOWED_EMAILS` non include quell'email o il suo dominio. Se nessuno riesce a registrarsi, `AUTH_HOOK_SECRET` manca o è diverso tra Auth e l'API; senza un segreto valido, un elenco di indirizzi consentiti rifiuta tutti.

**Soluzione:** controlla l'elenco e che siano impostati `SIGNUP_HOOK_ENABLED=true` e `AUTH_HOOK_SECRET=v1,whsec_...`, poi `casama selfhost up`.

### Nessuno ha accesso alla console di amministrazione

**Causa:** il proprietario dell'istanza è il primo account, a meno che non sia impostato `INSTANCE_ADMIN_EMAILS`. Se è impostato, solo quelle email sono proprietari.

**Soluzione:** imposta `INSTANCE_ADMIN_EMAILS=you@example.com` ed esegui `casama selfhost up`.

## L'app non riesce a raggiungere il server

### Errore di connessione ("Can't connect") nell'app o nella CLI

**Causa:** l'app o la CLI puntano all'indirizzo sbagliato, oppure il server non è raggiungibile da quel dispositivo. I server `--local` rispondono solo sulla macchina su cui girano; installa con `--lan` per raggiungerne uno da altri dispositivi della tua rete (vedi [Raggiungerlo dalla rete locale](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Soluzione:**

1. Nell'app, tocca **Altre opzioni** → il chip **Server** (oppure **Usa un altro server**) e controlla l'indirizzo, compreso `https://`.
2. Nella CLI, controlla `casama config` e impostalo con `casama config --api-url <address>`.
3. Dal dispositivo, apri `<address>/healthz` in un browser. Dovrebbe restituire `{"status":"ok"}`.

### La web app su un altro dominio riceve errori CORS

**Causa:** in produzione, l'API consente chiamate dal browser solo dal suo indirizzo pubblico e dalle origini in `CORS_ORIGINS`.

**Soluzione:** aggiungi l'origine della web app, ad esempio `CORS_ORIGINS=https://app.example.com`, poi `casama selfhost up`. Le app native e la CLI non ne hanno bisogno.

### I link alle pagine dei bot puntano a `localhost:8790`

**Causa:** le pagine sono servite da un'origine dedicata, e `CASAMA_PAGES_URL` è impostato per impostazione predefinita su `http://localhost:8790`.

**Soluzione:** assegna a Pages un dominio dedicato con `CASAMA_PAGES_SITE` e `CASAMA_PAGES_URL` (vedi [Base e URL](/self-hosting/configuration#core-and-urls)).

### Le connessioni OAuth, l'MCP ospitato o le chiamate tra agenti restituiscono 502 o la web app

**Causa:** Caddy inoltra all'API solo i percorsi del matcher `@api` del `Caddyfile` nella tua cartella di installazione; tutto il resto va alla web app. I Caddyfile più vecchi escludevano alcuni tra `/oauth/*` (la destinazione dei reindirizzamenti per le connessioni alle app), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` e `/telephony/*`.

**Soluzione:** aggiorna (`casama selfhost update`), oppure aggiungi tu i percorsi mancanti al matcher `@api`, ad esempio `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Poi riavvia Caddy: `docker compose --env-file .env --env-file images.env restart caddy`.

### Le richieste senza accesso ricevono "rate_limited" dietro un tunnel

**Causa:** dietro un tunnel sulla stessa macchina (ad esempio Cloudflare Tunnel), ogni richiesta arriva a Caddy dall'indirizzo del tunnel, quindi tutti i chiamanti senza accesso condividono un unico limite di frequenza.

**Soluzione:** imposta `TRUSTED_CLIENT_IP_HEADER` sull'intestazione che contiene l'indirizzo reale del chiamante (`cf-connecting-ip` per Cloudflare), poi `casama selfhost up`.

## Computer

### I bot dicono di non avere un computer

**Causa:** l'API o il worker non riescono a raggiungere il supervisor, oppure non è configurato. La console di amministrazione mostra "Supervisor della sandbox: non configurato" o uno stato non funzionante.

**Soluzione:** controlla `casama selfhost logs supervisor`. Il supervisor non si avvia senza `SUPERVISOR_TOKEN` (16+ caratteri), `COMPUTER_TOKEN_SECRET` e `EGRESS_CONTROL_TOKEN`; riesegui `./install.sh` per aggiungere le impostazioni generate mancanti. Se registra `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`, aggiungi le impostazioni di quel provider o rimuovi `DEFAULT_PROVIDER`.

### Un computer non si avvia

**Causa:** le più comuni:

- Manca l'immagine del computer. L'installazione scarica l'immagine senza desktop; l'immagine desktop solo con `--with-desktop`.
- `SANDBOX_RUNTIME=runsc` è impostato ma gVisor non è installato o non è registrato in Docker.
- L'host ha esaurito la memoria o il disco.

**Soluzione:**

1. Controlla le immagini: `docker images | grep computer-`. Ottieni quella desktop con `./install.sh --with-desktop`.
2. Controlla `docker info | grep -i runsc`. Se manca, imposta `SANDBOX_RUNTIME=` (vuoto) ed esegui `casama selfhost up`, oppure installa gVisor.
3. Controlla `free -h` e `df -h`, e i log del supervisor.

### "Impossibile raggiungere il computer"

**Causa:** l'API risponde `503` con `computer_unavailable` quando non riesce a raggiungere un computer, ad esempio mentre si sta fermando, riavviando o riattivando, oppure quando il supervisor non è attivo. Un computer personale la cui app desktop non è collegata risponde invece `409` con `device_offline`.

**Soluzione:** aspetta un momento e riprova. Se continua a succedere, controlla `casama selfhost logs supervisor` e `docker ps --filter name=casama-c-`.

### Un computer non riesce a raggiungere un sito web

**Causa:** il proxy di uscita blocca gli indirizzi privati, di loopback, link-local, CGNAT e riservati, più tutto ciò che è in `EGRESS_BLOCKED_CIDRS`. Il traffico non HTTP (ad esempio SSH) non ha alcuna via d'uscita.

**Soluzione:** controlla `casama selfhost logs egress`, che registra ogni connessione rifiutata. I servizi della tua LAN non sono raggiungibili dai computer per scelta progettuale; `OUTBOUND_ALLOW_CIDRS` vale solo per l'API e il worker.

### I bot non riescono a raggiungere Ollama o un altro servizio della mia rete

**Causa:** le chiamate in uscita del server bloccano gli indirizzi privati a meno che tu non li consenta. Su Linux, `host.docker.internal` non viene risolto dentro i container per impostazione predefinita.

**Soluzione:** imposta `OUTBOUND_ALLOW_CIDRS` sulla rete (ad esempio `192.168.1.0/24`), esegui `casama selfhost up` e usa l'indirizzo LAN dell'host nell'URL di base della credenziale.

### I server dei plugin non si avviano sul computer

**Sintomo:** l'installazione di un plugin con server locali (stdio) non riesce, oppure i suoi strumenti non compaiono mai.

**Causa:** i server dei plugin girano dentro il computer del bot, avviati da `computerd`. Un computer ancora su un'immagine precedente al tuo aggiornamento ha un `computerd` più vecchio che non riesce a eseguirli. I template e gli snapshot ospitati creati da immagini più vecchie hanno lo stesso problema.

**Soluzione:** esegui `casama selfhost update` così le immagini dei computer corrispondono al tuo server, poi lascia che il computer vada in sospensione e si riattivi, oppure riavvialo dall'app. Per i provider ospitati, ricrea i template o gli snapshot dalle nuove immagini.

### Molti vecchi container dei computer sono ancora in esecuzione

**Causa:** il supervisor crea i computer fuori da Compose, quindi `casama selfhost down` li lascia attivi. Il worker ferma i computer inattivi dopo 5 minuti, ma solo mentre è in esecuzione.

**Soluzione:** riavvia lo stack con `casama selfhost up`. Per vederli: `docker ps --filter name=casama-c-`.

## Visualizzazione in diretta

### La visualizzazione in diretta resta su "connessione in corso"

**Causa:** chi guarda raggiunge lo schermo del computer solo tramite il relay TURN sulla porta 3478. Di solito è bloccata da un firewall, oppure `TURN_PUBLIC_HOST` indica un host che chi guarda non può raggiungere (ad esempio `localhost` su un server).

**Soluzione:**

1. Apri la porta 3478, UDP e TCP, nel firewall del server e in eventuali security group del cloud.
2. Verifica che `TURN_PUBLIC_HOST` in `.env` venga risolto nell'indirizzo del server dal dispositivo di chi guarda.
3. Controlla la riga "Relay della visualizzazione in diretta" della console di amministrazione, e `casama selfhost logs turn`.
4. Assicurati che il computer usi l'immagine desktop.

Le reti che bloccano sia UDP sia la porta 3478 non possono usare la visualizzazione in diretta: il relay incluso non offre TLS sulla 5349. Per i provider ospitati, il relay deve essere raggiungibile da Internet.

### Lontano da casa, la visualizzazione in diretta mostra degli screenshot

**Causa:** il server è sul tuo computer e lo hai raggiunto tramite il suo indirizzo Casama Link. Il relay del server sta dietro il tuo router, quindi il video in diretta lontano da casa passa da un relay di Casama Cloud, incluso dal piano Plus in su. Senza, vedi lo schermo circa una volta al secondo.

**Soluzione:**

1. Esegui `casama selfhost remote status`, oppure apri **Impostazioni → Casama Link**. Indica se la visualizzazione in diretta lontano dal computer è inclusa.
2. Se è inclusa e vedi ancora degli screenshot, riavvia lo stack una volta (`casama selfhost up`), così il container `turn` inizia a inoltrare al relay, e cerca in `casama selfhost logs turn` la riga "forwarding port 3479".
3. Il computer di un bot che stava già trasmettendo viene riavviato con il relay la prima volta che qualcuno guarda da remoto. Chiudi la visualizzazione in diretta e riaprila.

## Accesso remoto (Casama Link)

Inizia con:

```sh
casama selfhost remote status
```

Controlla il percorso di una richiesta dal telefono, partendo dal fondo: il record del tuo server su Casama Cloud, il `connector` sul tuo computer e l'indirizzo come lo vede il mondo esterno. La schermata di Casama Link nell'app mostra le stesse informazioni, con **Verifica di nuovo**.

### "Crea prima il tuo account su questo server"

**Causa:** l'accesso remoto chiude le registrazioni, e finché non esiste un account la prima persona che si registra diventa proprietaria del server.

**Soluzione:** apri l'app sul computer, registrati sul tuo server, poi attiva l'accesso remoto.

### "Il server non è in esecuzione"

**Causa:** `remote on` controlla prima gli account del server nel suo database, e lo stack non è attivo.

**Soluzione:** `casama selfhost up`, poi riprova.

### "Questo server ha già un indirizzo pubblico"

**Causa:** il `CASAMA_PUBLIC_URL` del server è un indirizzo `https://` che non corrisponde a questa macchina: un dominio, o un tuo tunnel. Gli indirizzi di Casama Link sono per i server che non ne hanno uno.

**Soluzione:** non c'è nulla da fare per raggiungerlo. Per le notifiche nelle app degli store, esegui `casama selfhost remote link`.

### "Questo Casama Cloud non fornisce indirizzi"

**Causa:** il Casama Cloud a cui si collega il server (`CASAMA_CLOUD_URL`, `--cloud` o `https://api.casama.ai`) non gestisce gli indirizzi di Casama Link.

**Soluzione:** controlla l'indirizzo che hai indicato. Un Casama Cloud gestito da te richiede le impostazioni `CASAMA_LINK_*` elencate in [Impostazioni usate solo da Casama Cloud](/self-hosting/configuration#settings-only-casama-cloud-uses).

### "La chiave Casama Cloud di questo server non può avere un indirizzo"

**Causa:** `CASAMA_CLOUD_KEY` è una chiave per computer cloud e crediti, creata nella schermata Fatturazione di Casama Cloud. Non ha l'ambito `remote_access`.

**Soluzione:** esegui `casama selfhost remote on --relink` per ottenere una chiave di collegamento. Questa sostituisce la vecchia chiave, quindi per mantenere anche computer cloud e crediti usa una sola chiave con tutti e quattro gli ambiti. Vedi [Una chiave per server](/self-hosting/casama-link-cloud#_2-configure-your-server).

### "Il codice è scaduto prima di essere approvato"

**Causa:** un codice di collegamento vale 15 minuti.

**Soluzione:** esegui di nuovo il comando (o scegli di nuovo **Usa sul telefono**) e approva il nuovo codice. Solo un proprietario o un amministratore dello spazio di lavoro Casama Cloud può approvarlo.

### "Il tuo piano collega 1 server"

**Causa:** lo spazio di lavoro Casama Cloud ha già collegati tanti server quanti ne consente il suo piano.

**Soluzione:** rimuovi un server che non usi più in quello spazio di lavoro (**Impostazioni → Fatturazione**, poi **Addebiti per server, server Casama Link e chiavi**, poi **Server collegati**), oppure collega questo server a un altro spazio di lavoro con `casama selfhost remote on --relink`.

### Il connector non è collegato

**Sintomo:** "L'indirizzo è configurato, ma il connector di questo server non lo ha ancora raggiunto", oppure l'app dice "Questa rete blocca la connessione."

**Causa:** il container `connector` raggiunge Cloudflare sulla porta 7844 in uscita, TCP e UDP. Una VPN, una rete aziendale o un firewall restrittivo spesso la bloccano.

**Soluzione:**

1. `casama selfhost logs connector` mostra cosa ha tentato.
2. Disattiva la VPN, oppure consenti la porta 7844 in uscita, e aspetta un minuto.
3. Se i log dicono che è in attesa del segreto del tunnel, cerca in `casama selfhost logs api` le righe `casama link:`. L'API recupera il segreto da Casama Cloud all'avvio e si fa viva ogni ora.

### "Il connector non è in esecuzione"

**Causa:** il container `connector` non c'è, di solito perché lo stack è stato avviato senza il profilo `link`.

**Soluzione:** avvialo con `casama selfhost up` (che aggiunge il profilo mentre l'accesso remoto è attivo), oppure riesegui `./install.sh`. Con Compose semplice, aggiungi `--profile link`.

### Il connector è collegato, ma l'indirizzo non risponde

**Causa:** un nuovo indirizzo può richiedere un minuto. Dopo, di solito il problema è Caddy o l'API non in esecuzione.

**Soluzione:** `casama selfhost status`, poi `casama selfhost logs caddy api`.

### "L'indirizzo di questo server è cambiato"

**Causa:** Casama Cloud ha assegnato al server un indirizzo diverso da quello nel suo `.env`. Il server non esegue il tunnel per un indirizzo che i suoi link di accesso e i suoi webhook non usano.

**Soluzione:** esegui di nuovo `casama selfhost remote on`, così lo stack viene configurato con il nuovo indirizzo.

### Il telefono dice "Il tuo server è offline" o "Impossibile raggiungere il tuo server Casama"

**Causa:** "Il tuo server è offline" significa che Cloudflare ha risposto ma il computer dietro l'indirizzo no: è in stop, spento o senza Internet, oppure lo stack non è attivo. "Impossibile raggiungere il tuo server Casama" significa che non ha risposto nessuno, spesso perché è il telefono stesso a essere offline.

**Soluzione:** riattiva il computer e controlla `casama selfhost status`. L'app riprova ogni 10 secondi e si ricollega da sola. Su un Mac, attiva **Mantieni attivo questo Mac quando è in carica** nella schermata di Casama Link.

### L'app sul computer mi ha disconnesso dopo l'attivazione

**Causa:** l'app sul computer del server dovrebbe continuare a usare l'indirizzo locale. Per questo serve `CASAMA_LOCAL_URL` in `.env`, che viene impostato da `casama selfhost remote on`.

**Soluzione:** verifica che `CASAMA_LOCAL_URL` sia impostato (ad esempio `http://localhost:8080`) e che il server dell'app sia quell'indirizzo, non quello pubblico.

### Le notifiche non arrivano sul telefono

**Causa:** solo i server collegati possono raggiungere le app degli store, e solo quando il server non ha una propria chiave Firebase: un `FCM_SERVICE_ACCOUNT` di un altro progetto Firebase non può raggiungerle. Un server la cui chiave è stata rifiutata da Casama Cloud smette di inviare tramite essa finché il server non si riavvia.

**Soluzione:** controlla la schermata di Casama Link: le notifiche passano per Casama Cloud quando lì è disponibile **Notifiche private**. Svuota `FCM_SERVICE_ACCOUNT` se contiene una chiave di un altro progetto, esegui `casama selfhost up` e cerca in `casama selfhost logs worker` le righe `push relay`.

### Casama Cloud ha disattivato l’accesso remoto

**Causa:** il server è stato rimosso dal suo spazio di lavoro, la sua chiave è stata revocata, oppure l'indirizzo è stato sospeso dopo una segnalazione.

**Soluzione:** `casama selfhost remote status` indica quale. Rimosso o revocato: esegui `casama selfhost remote on --relink`. Sospeso: scrivi a `security@casama.ai`.

## Backup e ripristini

### Errore "age is not installed"

**Soluzione:** installa age (`apt install age` o `brew install age`) sulla macchina che esegue il backup o il ripristino.

### Errore "This backup is encrypted; pass --identity with your age key file"

**Soluzione:** esegui `casama selfhost restore <folder> --identity backup.key` con la chiave privata che corrisponde a uno dei destinatari per cui è stato crittografato il backup. "age could not decrypt ... (wrong identity?)" significa che la chiave non corrisponde.

### `pg_restore` stampa molti avvisi durante un ripristino

**Causa:** Supabase è proprietario di alcuni oggetti del database che `pg_restore --clean` non può eliminare o ricreare.

**Soluzione:** non serve nulla: i dati vengono ripristinati. Verificalo accedendo quando lo stack è di nuovo attivo.

### Dopo il ripristino su una nuova macchina, l'accesso o i contenuti crittografati non funzionano

**Causa:** `restore` non ripristina `.env`. Una nuova installazione ha generato nuove chiavi, quindi i token, il segreto JWT o `CONTENT_ENCRYPTION_KEY` non corrispondono più ai dati.

**Soluzione:** metti il file `env` del backup in `.env`, esegui `./install.sh` (mantiene quel file), poi esegui di nuovo il ripristino. Vedi [Ripristino](/self-hosting/operations#restore).

### Dopo un ripristino mancano i file della Libreria

**Causa:** `casama selfhost backup` non archivia il volume `library`, e `restore` non estrae `library.tar.gz` dal container dei backup pianificati.

**Soluzione:** estrai tu `library.tar.gz` nel volume `library`, ad esempio con un container temporaneo che lo monta. Vedi [Fare il backup del server](/self-hosting/operations#back-up-your-server).

### Errore "No install.sh in ..."

**Causa:** i comandi `casama selfhost` hanno bisogno della tua cartella di installazione. La cercano in `--dir`, poi in `CASAMA_SELFHOST_DIR`, poi nella cartella corrente.

**Soluzione:** passa `--dir /path/to/casama` oppure imposta `CASAMA_SELFHOST_DIR`.

## Vedi anche

- [Self-hosting](/self-hosting/)
- [Configurazione](/self-hosting/configuration)
- [Operazioni](/self-hosting/operations)
- [Provider di computer](/self-hosting/computers)
- [FAQ](/faq)
