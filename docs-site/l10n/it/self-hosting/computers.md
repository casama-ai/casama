# Provider di computer

Ogni bot può avere il proprio computer Linux: una shell, file, un browser e, con l'immagine desktop, uno schermo che puoi guardare in diretta. Il supervisor della sandbox crea questi computer tramite un **provider**. Il provider predefinito li esegue come container Docker sul tuo server. Puoi anche eseguirli su E2B, Daytona, Novita, Kubernetes, Incus, Boat o Railway, su Casama Cloud tramite Casama Link, oppure sui computer delle persone tramite l'app desktop companion.

Questa pagina descrive configurazione e impostazioni di ogni provider, le immagini dei computer, il proxy di uscita, il relay TURN per la visualizzazione in diretta e i limiti delle risorse. Per sapere cosa fanno i computer per i bot, vedi [Computer](/guide/computers).

## Come si combinano i provider

L'API e il worker comunicano con un solo supervisor (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). Il supervisor gestisce l'archivio oggetti e il segreto da cui derivano i token di ogni computer, quindi ogni provider gira al suo interno:

- **Docker** gira sull'host Docker del supervisor stesso. Viene configurato quando è il provider predefinito.
- **I provider ospitati** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) si attivano con le loro impostazioni sul supervisor. Ognuno avvia l'immagine computer di Casama con `computerd` al suo interno, quindi file, comandi, punti di ripristino, sospensione e riattivazione e visualizzazione in diretta funzionano allo stesso modo ovunque.
- **Casama Cloud** (`casama-cloud`) si configura sull'API e sul worker, non sul supervisor. Vedi [Computer Casama Link](#casama-link-computers).
- **I computer delle persone** (`local`) si collegano tramite l'app desktop companion. È attivo per impostazione predefinita (`LOCAL_COMPUTERS`). Vedi [Companion](/guide/companion).

Ogni computer registra il proprio provider quando viene creato. `DEFAULT_PROVIDER` sul supervisor decide dove vanno i computer che chiedono quello predefinito (`docker`), cioè ciò che fanno le app. Un computer creato tramite l'API può indicare un altro provider nel campo `provider`, purché quel provider sia configurato sul supervisor.

::: warning Le impostazioni vanno sul supervisor
Il file compose incluso passa al servizio `supervisor` solo le impostazioni di Docker. Per usare un provider ospitato, aggiungi le sue impostazioni a `services.supervisor.environment` nel file compose della tua cartella di installazione (vedi [Impostazioni avanzate](/self-hosting/configuration#advanced-settings)), poi esegui `casama selfhost up`.
:::

Per mandare ogni nuovo computer a un provider ospitato, imposta le sue impostazioni e `DEFAULT_PROVIDER`, ad esempio:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Con un provider ospitato come predefinito, il supervisor non configura affatto Docker, quindi non ha bisogno del socket Docker. Il supervisor non si avvia se `DEFAULT_PROVIDER` indica un provider non configurato.

## Docker

Il provider predefinito. Ogni computer è un container chiamato `casama-c-<id>` con un proprio volume per `/home/casama` e una propria rete Docker interna. Il supervisor si unisce a quella rete per raggiungere `computerd`, il proxy di uscita si unisce per dare al computer l'accesso a Internet e il relay TURN si unisce alle reti dei computer desktop per la visualizzazione in diretta.

Ogni container gira con:

- utente `1000:1000`, un filesystem root in sola lettura e `/tmp` come filesystem in memoria da 1 GB;
- tutte le capability Linux rimosse e `no-new-privileges`;
- limiti di CPU, memoria (swap limitato alla stessa quantità) e 512 processi;
- `HTTP_PROXY` e `HTTPS_PROXY` che puntano al proxy di uscita con credenziali per singolo computer.

### gVisor su Linux

Con gVisor (`runsc`), ogni computer ha un kernel in spazio utente tra sé e l'host. Al primo avvio l'installer imposta `SANDBOX_RUNTIME=runsc` quando `docker info` elenca `runsc`. Per aggiungerlo in seguito, installa gVisor, registralo in Docker, imposta `SANDBOX_RUNTIME=runsc` in `.env` ed esegui `casama selfhost up`. I computer lo adottano al loro avvio successivo.

### Impostazioni di Docker

| Nome                      | Predefinito in Compose                         | Cosa fa                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Impostato dall'installer                    | Runtime Docker per i computer (`runsc` per gVisor). Vuoto: quello predefinito di Docker.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` da `images.env` | Immagine per i computer senza desktop.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` da `images.env`  | Immagine per i computer desktop.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Memoria per ogni nuovo computer.                                                |
| `COMPUTER_CPUS`           | `1` (non passato da Compose)             | CPU per ogni nuovo computer.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | CPU che un computer può usare mentre la macchina host le ha libere; quando è occupata, la quota di ogni computer segue comunque la sua dimensione. Con 2, il browser si avvia circa tre volte più velocemente sotto gVisor. |
| `WARM_POOL_SIZE`          | `0`                                     | Computer senza desktop già avviati e tenuti in attesa. Vedi [Scalabilità](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | Il socket Docker usato dal supervisor.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Nome del container del proxy di uscita.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | L'API di controllo del proxy di uscita.                                              |
| `EGRESS_CONTROL_TOKEN`    | Generato                               | Token per l'API di controllo.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Nome del container del relay TURN.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | Il nome del container del supervisor stesso, così può unirsi alle reti dei computer.       |
| `COMPUTER_TOKEN_SECRET`   | Generato                               | Deriva i token di ogni computer. Non cambiarlo su un server in funzione.         |

Compose dà un prefisso ai nomi dei container del proxy di uscita, del relay TURN e del supervisor, `CASAMA_CONTAINER_PREFIX` (predefinito `casama-selfhost`), e lo usano anche container, reti e volumi dei computer dei bot (`NAME_PREFIX` sul supervisor). Per eseguire due stack Casama sullo stesso host Docker, assegna al secondo un prefisso e delle porte propri nel suo `.env`.

## E2B

Esegue i computer come sandbox E2B da template creati a partire dalle immagini di Casama.

1. Crea i template E2B dall'immagine senza desktop (e dall'immagine desktop per la visualizzazione in diretta), con `computerd` come comando di avvio. Chiamali `casama-computer-headless` e `casama-computer-desktop`, oppure imposta i nomi qui sotto.
2. Aggiungi le impostazioni al supervisor ed esegui `casama selfhost up`.

| Nome                    | Predefinito                     | Cosa fa                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (vuoto)                     | Attiva il provider.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | Indirizzo dell'API di E2B.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Template per i computer senza desktop. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Template per i computer desktop.  |

## Daytona

Esegue i computer da snapshot Daytona creati a partire dalle immagini di Casama.

| Nome                         | Predefinito                         | Cosa fa                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (vuoto)                         | Attiva il provider.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Indirizzo dell'API di Daytona.             |
| `DAYTONA_ORGANIZATION_ID`    | (vuoto)                         | La tua organizzazione Daytona.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Snapshot per i computer senza desktop. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Snapshot per i computer desktop.  |

## Novita

Novita Agent Sandbox è compatibile con E2B: crea i template dalle immagini come per E2B.

| Nome                       | Predefinito                            | Cosa fa                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (vuoto)                            | Attiva il provider.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Indirizzo dell'API di Novita.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Template per i computer senza desktop. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Template per i computer desktop.  |

## Provider basati su immagini

Kubernetes, Incus, Boat e Railway eseguono le immagini dei computer direttamente da un registry. Hanno due impostazioni in comune:

| Nome                    | Predefinito                                          | Cosa fa                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Immagine per i computer senza desktop.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Immagine per i computer desktop.    |

Se crei le tue immagini, caricale su un registry da cui questi provider possono scaricarle e imposta entrambe le voci.

### Kubernetes

Un pod per computer, creato in un namespace tramite l'API di Kubernetes. Dentro il cluster, il supervisor usa il proprio service account e raggiunge i pod tramite IP; fuori dal cluster, usa il proxy dei pod dell'API server.

| Nome                     | Predefinito                         | Cosa fa                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (vuoto)                         | Attiva il provider: il namespace per i pod dei computer.             |
| `K8S_API_URL`            | L'API server interno al cluster       | Indirizzo dell'API server, quando il supervisor gira fuori dal cluster.   |
| `K8S_TOKEN`              | Il token del service account del pod | Token bearer per l'API server.                                    |
| `K8S_CA_FILE`            | La CA del service account del pod    | File del certificato CA per l'API server.                             |
| `K8S_IMAGE_PULL_SECRET`  | (vuoto)                         | Secret per il pull delle immagini dei pod dei computer.                                |
| `K8S_RUNTIME_CLASS`      | (vuoto)                         | Runtime class per i pod dei computer, ad esempio gVisor o Kata.        |

Il supervisor ha bisogno dei permessi `create`, `get`, `list` e `delete` sui pod, e dell'accesso a `pods/proxy`, in quel namespace.

### Incus

Un container per computer, scaricato da un registry OCI e raggiunto all'indirizzo IPv4 dell'istanza.

| Nome                      | Predefinito             | Cosa fa                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (vuoto)             | Attiva il provider: l'indirizzo dell'API di Incus, ad esempio `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (vuoto)             | Token bearer. In alternativa usa un certificato client:                          |
| `INCUS_CLIENT_CERT_FILE`  | (vuoto)             | File del certificato client.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (vuoto)             | File della chiave client.                                                    |
| `INCUS_CA_FILE`           | (vuoto)             | Certificato CA per il server Incus.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Registry da cui provengono le immagini. La parte `ghcr.io/` dei nomi delle immagini viene rimossa. |
| `INCUS_PROJECT`           | (vuoto)             | Progetto Incus.                                                       |

### Boat

Una VM per computer. Boat non esegue immagini OCI, quindi la VM esegue l'immagine del computer con Docker.

| Nome                        | Predefinito                         | Cosa fa                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (vuoto)                         | Attiva il provider per il supervisor.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Indirizzo dell'API di Boat.                                                             |
| `BOAT_SANDBOX_TYPE`         | (vuoto)                         | Tipo di sandbox Boat.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (vuoto)                         | Client ID dell'app OAuth di Boat lato server (attiva "Accedi con Boat" con un clic). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (vuoto)                         | Client secret dell'app OAuth di Boat lato server (conservato sul server API/worker).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Sostituzione facoltativa dell'URI di reindirizzamento registrato nella tua app OAuth di Boat.             |

Per attivare **Accedi con Boat** in Impostazioni → Computer → Provider della sandbox, crea un'app OAuth in Boat (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` oppure nella dashboard di Boat in **OAuth apps**) e imposta `BOAT_OAUTH_CLIENT_ID` e `BOAT_OAUTH_CLIENT_SECRET` sui server API e worker. Casama richiede solo gli ambiti minimi necessari (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) e rinnova automaticamente i token di accesso.

### Railway

Un servizio Railway per computer, in un unico progetto e ambiente, con un dominio Railway per ogni porta.

| Nome                             | Predefinito                         | Cosa fa                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (vuoto)                         | Token dell'API di Railway. Insieme ai due successivi, attiva il provider per il supervisor.  |
| `RAILWAY_PROJECT_ID`             | (vuoto)                         | Progetto per i servizi dei computer.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (vuoto)                         | Ambiente per i servizi dei computer.                                               |
| `RAILWAY_TOKEN_KIND`             | (account)                       | `project` quando `RAILWAY_TOKEN` è un token di progetto.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (vuoto)                         | Client ID dell'app OAuth di Railway lato server (attiva "Accedi con Railway").        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (vuoto)                         | Client secret dell'app OAuth di Railway lato server (conservato sul server API/worker).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Sostituzione facoltativa dell'URI di reindirizzamento registrato nella tua app OAuth di Railway.             |

Per **Accedi con Railway** con un clic, crea un'app Web OAuth nelle impostazioni dello spazio di lavoro Railway → **Developer → New OAuth App** con URI di reindirizzamento `https://<your-api>/oauth/railway/callback` e imposta `RAILWAY_OAUTH_CLIENT_ID` e `RAILWAY_OAUTH_CLIENT_SECRET`. Casama individua automaticamente il progetto selezionato e il suo ambiente `production`.

### DigitalOcean

| Nome                                | Predefinito                             | Cosa fa                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (vuoto)                             | Client ID dell'app OAuth di DigitalOcean lato server (attiva "Accedi con DigitalOcean"). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (vuoto)                             | Client secret dell'app OAuth di DigitalOcean lato server (conservato sul server API/worker). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | Sostituzione facoltativa dell'URI di reindirizzamento registrato nella tua app OAuth di DigitalOcean.         |

### Cosa cambia con i provider ospitati

- **Accesso a Internet.** I computer ospitati usano la rete del provider, quindi il blocco degli intervalli privati del proxy di uscita non si applica.
- **La visualizzazione in diretta** richiede che il relay TURN sia raggiungibile da Internet. Il supervisor fornisce ai computer ospitati `TURN_PUBLIC_HOST` e `TURN_PORT`.
- **Limiti delle risorse.** `COMPUTER_MEMORY_MB` e `COMPUTER_CPUS` valgono solo per Docker. I provider ospitati impostano CPU e memoria solo per un computer con una dimensione propria; altrimenti si applicano i valori predefiniti del provider.
- **Il pool di computer pronti** è solo per Docker.
- Gli archivi creati alla sospensione finiscono comunque nell'archivio oggetti del supervisor.

## Computer Casama Link

Con `CASAMA_CLOUD_URL` e `CASAMA_CLOUD_KEY` impostati su API e worker, i computer creati con il provider `casama-cloud` girano su Casama Cloud, e il loro tempo viene addebitato allo spazio di lavoro Casama Cloud che ha creato la chiave. La chiave richiede l'ambito `computers`; una chiave creata con il collegamento per l'accesso remoto non lo ha. Visualizzazione in diretta e terminali non sono disponibili per questi computer. Vedi [Computer cloud e crediti](/self-hosting/casama-link-cloud) e [Configurazione](/self-hosting/configuration#casama-link).

## Immagini

Casama ha due immagini per i computer, entrambe create da `infra/images/computer/`:

| Immagine                       | Contenuto                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, strumenti da riga di comando, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf e Tesseract |
| `computer-desktop`          | L'immagine senza desktop più un server X, un window manager, strumenti di accessibilità, un editor di testo e lo streamer WebRTC Neko per la visualizzazione in diretta |

La release fissa entrambe le immagini in `images.env`, e sono create dal codice sorgente pubblico. Ottieni l'immagine desktop con l'opzione `--with-desktop` dell'installer.

Per crearne una tua dal repository pubblico:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

Entrambe si compilano su x86-64 e ARM64. `computerd` ascolta sulla porta 7070; l'immagine senza desktop lo avvia con `CMD ["computerd"]` e quella desktop con `desktop-start`. Imposta `COMPUTER_IMAGE_HEADLESS` e `COMPUTER_IMAGE_DESKTOP` per usarle.

Un aggiornamento porta nuove immagini. Un computer adotta la nuova immagine alla successiva sospensione e riattivazione. Per i provider ospitati, ricrea anche i tuoi template, snapshot o immagini nel registry.

## Il proxy di uscita

Il servizio `egress` è l'unica strada dai computer Docker verso Internet. È un proxy HTTP di inoltro (richieste semplici e `CONNECT`):

- Ogni computer si autentica con le proprie credenziali, quindi il proxy sa quale computer ha aperto ogni connessione.
- Risolve da solo i nomi host e rifiuta la connessione se un indirizzo è privato, di loopback, link-local (metadati cloud), CGNAT, multicast o riservato, compresi gli IPv6 mappati su IPv4. Poi si connette all'indirizzo che ha verificato, il che neutralizza il DNS rebinding.
- Il traffico non HTTP, come SSH, non ha alcuna via d'uscita.
- `EGRESS_BLOCKED_CIDRS` sul servizio `egress` aggiunge altri intervalli da bloccare.
- `EGRESS_ABUSE=on` rifiuta anche le porte di posta in uscita e il traffico di crypto-mining, e lo segnala. Sui server self-hosted è disattivato per impostazione predefinita.

I computer non possono raggiungere la tua LAN tramite il proxy. `OUTBOUND_ALLOW_CIDRS` permette all'API e al worker di raggiungere servizi della LAN, non ai computer.

## TURN per la visualizzazione in diretta

La visualizzazione in diretta trasmette lo schermo di un computer desktop via WebRTC tramite il servizio `turn` (coturn). Chi guarda usa sempre il relay; i contenuti passano spettatore ↔ relay ↔ computer, quindi il computer non è mai raggiungibile dall'esterno. Il relay rifiuta ogni indirizzo peer tranne il proprio, quindi non può essere usato per raggiungere altri host.

1. Ottieni l'immagine desktop (`./install.sh --with-desktop`).
2. Apri la porta 3478, UDP e TCP, sul server. Compose le pubblica entrambe.
3. Assicurati che `TURN_PUBLIC_HOST` sia un nome che chi guarda può risolvere nell'indirizzo del server. L'installer lo imposta sul tuo dominio, oppure su `localhost` con `--local`.

Lo streamer parte con il primo spettatore e si ferma 60 secondi dopo che l'ultimo se n'è andato (`STREAM_IDLE_STOP_MS` sul supervisor). Le credenziali hanno vita breve e derivano da `TURN_SECRET`. Il relay incluso non offre TLS (`turns:` sulla 5349), quindi chi guarda da reti che bloccano UDP e la porta 3478 non può connettersi.

Con l'accesso remoto di Casama Link attivo, chi guarda e non si trova sul computer stesso del server non può raggiungere questo relay. Riceve invece le credenziali per il relay di Casama Cloud, e il container `turn` inoltra a quel relay una porta in più (3479, non pubblicata), così i computer dei bot possono raggiungerlo senza nessun'altra via d'uscita. Vedi [Visualizzazione in diretta lontano dal computer](/self-hosting/remote-access#live-view-away-from-the-computer).

## Limiti delle risorse

| Limite              | Predefinito Docker                    | Impostato con                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Memoria             | 2048 MB (swap limitato allo stesso valore)     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS` (aggiungilo a Compose)          |
| CPU quando libere    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Processi          | 512                               | Fisso                                        |
| `/tmp`             | 1 GB in memoria                    | Fisso                                        |
| Memoria condivisa      | 512 MB                            | Fisso                                        |
| Inattività prima della sospensione  | 5 minuti                         | Fisso                                        |

Le cartelle home stanno su un volume Docker per computer, senza un proprio limite di dimensione; tieni d'occhio l'uso del disco sull'host. I computer del team hanno un solo schermo, quindi un amministratore dello spazio di lavoro imposta quanti bot possono usare contemporaneamente gli strumenti desktop dal menu del computer del team (**Utenti desktop contemporanei**).

## Vedi anche

- [Computer](/guide/computers)
- [Computer cloud e crediti](/self-hosting/casama-link-cloud)
- [Companion](/guide/companion)
- [Configurazione](/self-hosting/configuration)
- [Operazioni](/self-hosting/operations)
- [Risoluzione dei problemi](/self-hosting/troubleshooting)
