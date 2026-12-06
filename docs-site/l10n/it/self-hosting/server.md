# Installa su un server

Esegui Casama su un server Linux, un server di casa o un Mac con Docker. La release self-host su GitHub contiene tutto ciò che serve per l'installazione: un file compose, le impostazioni di Caddy, del gateway e della ricerca, `install.sh` e `images.env`, che fissa ogni immagine. Non ti servono un account GitHub né l'accesso a un registry.

Un server ha bisogno di una licenza prima di poter fare qualsiasi cosa. Una licenza personale è gratuita. Vedi [Licenze](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Requisiti

| Cosa        | Minimo                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| Sistema operativo          | Linux con Docker Engine. macOS con Docker Desktop va bene per le prove.                                      |
| Docker      | Docker Engine con Docker Compose v2 (`docker compose`). Il tuo utente deve poter eseguire `docker`.           |
| Strumenti       | `bash`, `openssl`, `curl` e `tar`                                                                        |
| CPU e RAM | 4 vCPU e 8 GB di RAM per alcuni computer contemporaneamente. Calcola circa 2 GB di RAM per ogni computer in esecuzione.             |
| Disco        | 40 GB o più. Le immagini si scaricano in circa 2,5 GB e occupano circa 10 GB una volta estratte; le cartelle home e gli snapshot occupano il resto.                      |
| Dominio      | Per un server pubblico, un nome DNS (ad esempio `casama.example.com`) che punta alla macchina.               |
| Internet    | HTTPS in uscita per scaricare le immagini e rinnovare la licenza su `api.casama.ai`.                           |

L'installer avvisa quando la macchina ha meno di circa 8 GB di memoria, perché i computer potrebbero non avviarsi in modo affidabile.

### Porte

| Porta            | Protocollo  | Usata per                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP e verifiche dei certificati Let's Encrypt                            |
| 443             | TCP       | HTTPS: l'API e Supabase                                           |
| 3478            | UDP, TCP  | Relay TURN per la visualizzazione in diretta                                              |
| 8790            | TCP       | Pages, quando le servi su una porta invece che su un dominio dedicato      |
| 127.0.0.1:3001  | TCP       | Grafana (profilo monitoring), solo sull'interfaccia di loopback          |

Per un server pubblico, apri le porte 80, 443 e 3478 (UDP e TCP) nel firewall. Con `--local`, nulla deve essere raggiungibile da altre macchine. Con `--lan`, apri la porta HTTP (e la 3478 per la visualizzazione in diretta) solo alla tua rete locale. Per usare un server `--local` dal telefono senza dominio né porte aperte, vedi [Usa il tuo server sul telefono](/self-hosting/remote-access).

### Dominio e TLS

Con `--domain`, Caddy richiede un certificato per quel nome al primo avvio. Prima di installare, assicurati che:

- il record A (o AAAA) del dominio punti al server, e
- le porte 80 e 443 siano raggiungibili da Internet.

Se un altro proxy termina già il TLS davanti alla macchina, vedi [Dietro un altro proxy](/self-hosting/configuration#behind-another-proxy).

## Installare con la CLI

Installa la [CLI `casama`](/develop/cli), poi esegui uno di questi comandi:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

Il comando scarica la release più recente, la verifica, scrive `.env` con i nuovi segreti e `images.env` con le immagini fissate, scarica le immagini, avvia lo stack e aspetta che risponda. Non ti serve una copia di alcun codice sorgente.

### Raggiungerlo dalla rete locale (`--lan`)

Un server `--local` risponde solo sulla macchina su cui gira. Per usarlo da altri dispositivi sulla stessa rete (un telefono, un altro computer), installalo con `--lan`, oppure riesegui il comando con `--lan` su un'installazione `--local` esistente:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

Il server allora ascolta su tutte le interfacce di rete, e il suo indirizzo diventa `http://<LAN address>[:port]`, che il comando stampa al termine. Inserisci quell'indirizzo nell'app sugli altri dispositivi. Le tue chiavi e i tuoi dati restano come erano.

::: warning HTTP semplice
`--lan` serve HTTP semplice sulla rete locale: chiunque sulla stessa rete può raggiungere la pagina di accesso, e il traffico non è crittografato. Usalo su una rete di cui ti fidi. In tutti gli altri casi, usa un dominio (`--domain`) o l'[accesso remoto](/self-hosting/remote-access).
:::

`--lan` è un'opzione della CLI. Non si può combinare con `--domain`, e rifiuta un server che ha già un indirizzo https.

## Installare con install.sh

La release più recente è sempre elencata in un unico file: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Indica la versione, l'indirizzo del pacchetto (`bundle_url`) e il suo SHA-256 (`bundle_sha256`).

1. Leggi il manifest:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Scarica il file indicato da `bundle_url`, chiamato `casama-selfhost-<version>.tar.gz`:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Verifica che questo comando stampi lo stesso valore di `bundle_sha256`:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Estrailo, entra nella nuova cartella ed esegui l'installer:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Conserva quella cartella. Il suo `.env` contiene le chiavi del tuo server, e `images.env` registra la versione che usi.

::: warning Fai il backup di `.env`
`.env` include la chiave del server per la crittografia a riposo (`CONTENT_ENCRYPTION_KEY`, a meno che non sia impostato AWS KMS) e l'id dell'istanza del tuo server. Senza la chiave, i dati crittografati non si possono leggere.
:::

| Opzione | Cosa fa |
| --- | --- |
| `--domain <name>` | Un server pubblico su `https://<name>` con HTTPS automatico |
| `--local` | Solo questa macchina, con HTTP semplice |
| `--http-port <n>` | La porta dell'host per HTTP (predefinita `80`) |
| `--license-key <key>` | Una chiave di licenza con cui partire. Senza, il server si avvia in modalità di configurazione |
| `--with-desktop` | Scarica anche l'immagine del computer desktop, necessaria per la visualizzazione in diretta. Più pesante |
| `--monitoring` | Aggiunge Prometheus e Grafana |
| `--search` | Aggiunge SearXNG, così i bot possono cercare sul web senza una chiave di ricerca |
| `--backups` | Aggiunge un backup esterno crittografato giornaliero. Vedi [Gestione operativa](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | Il TLS termina in un tunnel o in un altro proxy. Richiede `--domain` |
| `--turn-host <name>` | Il nome o l'IP usato per la visualizzazione in diretta, quando è diverso da `--domain` |
| `--admin-email <list>` | Email degli amministratori dell'istanza, separate da virgole |
| `--settings <file>` | Unisce in `.env` le righe `KEY=VALUE` di un file |
| `--no-start` | Scrive `.env` e scarica le immagini senza avviare |

Le elenca anche `./install.sh --help`. Rieseguirlo mantiene `.env`, quindi i tuoi dati, le chiavi e l'id dell'istanza restano invariati.

### `--local` o `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Indirizzo             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Nessuno                                    | Automatico (Let's Encrypt tramite Caddy)       |
| Chi può raggiungerlo    | Questa macchina                            | Chiunque possa raggiungere il dominio               |
| Elenco degli indirizzi consentiti alla registrazione   | Disponibile (l'hook passa dalla rete di Docker) | Disponibile                             |
| Host TURN per la visualizzazione in diretta | `localhost`                             | Il dominio                                    |

## Verificare le immagini

Ogni immagine è firmata con [cosign](https://docs.sigstore.dev). `images.env` le fissa tutte tramite digest, quindi lo stack esegue esattamente ciò che elenca la release.

## Primo accesso e proprietario dell'istanza

Il primo account creato su un nuovo server diventa il **proprietario dell'istanza**. I proprietari hanno accesso alla console di amministrazione in Impostazioni, dove possono vedere lo stato di ogni servizio, gestire gli spazi di lavoro e cercare aggiornamenti.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

La console di amministrazione si blocca dopo cinque minuti senza attività, quando l'app passa in background e quando la lasci. **Blocca ora** la blocca subito. Sbloccala con la password del tuo account o con un codice monouso inviato via email (i codici via email richiedono SMTP); un account con l'accesso in due passaggi inserisce anche il codice dell'app di autenticazione. Il resto dell'app resta collegato. Le modifiche amministrative ti chiedono di confermare con un nuovo accesso, al massimo una volta ogni 45 secondi.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Oltre alla password, ci sono tre modi per sbloccare la console e confermare una modifica:

- **Blocco schermo** nelle app per iPhone, iPad e Android, e nell'app per Mac scaricata da casama.ai o dal Mac App Store. Dopo lo sblocco con una passkey o con la password, l'app propone di configurarlo (oppure usa **Amministrazione → Sicurezza**). Il dispositivo crea una chiave nel suo chip di sicurezza che funziona solo dopo Face ID, Touch ID, un'impronta digitale o il codice o la password del dispositivo; firma una richiesta monouso del tuo server, che la verifica con la metà pubblica della chiave. La chiave privata non lascia mai il dispositivo. I dispositivi sono elencati, e si possono rimuovere, in **Amministrazione → Sicurezza**. Un'app per Mac che compili tu senza firma Apple non può conservare una chiave del genere, quindi non offre questa opzione.
- **Verifica con una passkey** dove l'app può usare le tue passkey (il web, e le app per iPhone e Android sui server le cui passkey sono per `casama.ai`): una sola richiesta di Face ID, impronta digitale o codice del dispositivo.
- **Un PIN di amministrazione** di 6 cifre, impostato in **Amministrazione → Sicurezza**. Viene conservato sul tuo server come hash con salt, mai sul dispositivo, e conferma solo un dispositivo che ha già effettuato l'accesso. I PIN ovvi (000000, 123456, 121212 e simili) vengono rifiutati. Cinque PIN sbagliati di fila lo disattivano e ti inviano un'email; dopo, impostane uno nuovo. Impostare, cambiare o rimuovere il PIN, o aggiungere un telefono, richiede Face ID su un telefono già configurato, una passkey o la tua password, mai il PIN.

Ognuno di questi vale come entrambi i passaggi, anche su un account con un'app di autenticazione. Il server registra la verifica sulla sessione con cui hai effettuato l'accesso (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` e `/v1/admin/checks/pin`), e vale come un nuovo accesso solo per quella sessione. La password è la soluzione di riserva, seguita dal codice dell'app di autenticazione quando l'account ha l'accesso in due passaggi.

L'API richiede in modo indipendente un accesso effettuato negli ultimi cinque minuti per le letture amministrative e nell'ultimo minuto per le modifiche, più il codice in due passaggi quando l'account ha un'app di autenticazione. L'aggiornamento del token non estende queste finestre, quindi anche una console attiva ogni tanto ti chiede di verificare di nuovo. Lo stesso controllo di un minuto vale per approvare le azioni del bot di amministrazione, per creare un codice di accesso da scansionare come proprietario dell'istanza e per modificare una richiesta della galleria. I chiamanti dell'API e della CLI devono autenticarsi di nuovo quando ricevono `admin_reauthentication_required` o `admin_confirmation_required` (HTTP 403). Gli hook di autenticazione personalizzati devono preservare i metodi di autenticazione `amr` firmati con i relativi timestamp e il claim `aal`; una prova mancante viene rifiutata, anche quando il token è stato appena emesso. La panoramica riservata al proprietario, usata per scoprire la console in Impostazioni, resta disponibile con la sessione ordinaria; i suoi conteggi aggregati dell'istanza restano visibili senza sbloccare.

1. Apri l'app Casama e indirizzala al tuo server (vedi la sezione successiva).
2. Crea un account con email e password.
3. Ottieni la licenza: vedi [Ottenere la licenza](#get-your-license).
4. Aggiungi una chiave modello (o l'endpoint di un modello locale) e crea il tuo primo bot.

Un nuovo server non invia email, quindi inizia con una password: i link di accesso via email richiedono [SMTP](/self-hosting/configuration#email). I nuovi account vengono confermati automaticamente finché non attivi la conferma via email.

Per indicare invece esplicitamente i proprietari, imposta `INSTANCE_ADMIN_EMAILS` con un elenco di email separate da virgole in `.env` nella tua cartella di installazione, poi esegui `casama selfhost up`.

## Ottenere la licenza

Finché non ha una licenza, un nuovo server è in modalità di configurazione: puoi accedere, controllarne lo stato e inserire una licenza. Nient'altro funziona ancora.

- **Personale:** apri l'app Casama collegata al tuo server e accedi con il tuo account Casama quando ti chiede la licenza personale gratuita, oppure esegui `casama selfhost license personal` sul server.
- **Aziendale o di prova:** inserisci la chiave che hai ricevuto.

Vedi [Licenze](/self-hosting/licenses).

## Collegare le app e la CLI

**Nell'app** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. Nella schermata di accesso, tocca **Altre opzioni**.
2. Tocca il chip **Server**, che mostra il server attuale.
3. Inserisci l'indirizzo del tuo server, ad esempio `https://casama.example.com`, e tocca **Connetti**.

L'app ricorda l'indirizzo. Se non riesce a raggiungere un server, la schermata di errore offre anche **Usa un altro server**.

**Con la CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Puoi anche passare l'indirizzo per un singolo comando con l'opzione globale `--api` (`casama --api https://casama.example.com login --email you@example.com`) oppure impostare `CASAMA_API_URL`.

## Rafforzamento per la produzione

### Usare gVisor per i computer

gVisor (`runsc`) dà a ogni computer un proprio confine a livello di kernel. Installalo sull'host Linux e registralo in Docker (vedi la documentazione di gVisor), poi verifica che Docker lo elenchi:

```sh
docker info | grep -i runsc
```

Una prima installazione lo rileva automaticamente. Su un'installazione esistente, impostalo tu:

1. In `.env` nella tua cartella di installazione, imposta `SANDBOX_RUNTIME=runsc`.
2. Esegui `casama selfhost up`.

I nuovi computer si avviano con gVisor. I computer in esecuzione mantengono il loro runtime finché non vengono sospesi e riattivati.

Senza gVisor, i computer usano il runtime predefinito di Docker (runc) insieme agli altri controlli: un utente non root, un filesystem root in sola lettura, nessuna capability, `no-new-privileges`, reti per singolo computer, il proxy di uscita e i limiti delle risorse.

### Eseguire i computer su un secondo host

Per i server pubblici, tieni il codice non affidabile e il socket Docker lontani dalla macchina che contiene i tuoi dati. Esegui il supervisor, il proxy di uscita e il relay TURN su un secondo host, e indirizza l'API e il worker verso di esso tramite una rete privata o WireGuard. Vedi [Eseguire i computer su un host separato](/self-hosting/operations#run-computers-on-a-separate-host).

### Firewall

- Consenti in entrata solo 80/tcp, 443/tcp e 3478 (UDP e TCP). Consenti 8790/tcp solo se servi Pages su una porta.
- Tieni Grafana sull'interfaccia di loopback e raggiungila tramite un tunnel SSH.
- Non esporre mai a Internet il supervisor (8788), la porta interna dell'API (8787) o Postgres.
- Le porte pubblicate da Docker scavalcano alcuni firewall dell'host (ad esempio ufw). Verifica da un'altra macchina che rispondano solo le porte indicate sopra.

### Altri controlli

- Servi Pages da un dominio dedicato, così le pagine dei bot non condividono mai l'origine con Casama. Vedi [Pages](/self-hosting/configuration#core-and-urls).
- Attiva la conferma via email e configura [SMTP](/self-hosting/configuration#email).
- Limita chi può registrarsi con `DISABLE_SIGNUP` o con l'[elenco degli indirizzi consentiti alla registrazione](/self-hosting/configuration#sign-ups-and-allowlists).
- Configura i [backup crittografati](/self-hosting/operations#back-up-your-server) e copiali fuori dalla macchina.
- Valuta la [crittografia a riposo](/self-hosting/configuration#encryption-keys) per i contenuti degli spazi di lavoro.
- Mantieni `COMPUTER_HOST_MEMORY_GB` su un valore che la macchina può sostenere. Vedi [Capacità del server](/self-hosting/operations#server-capacity).

## Non incluso in questa release

Un chart Helm per Kubernetes è previsto in una release futura. Oggi l'installazione su server usa Docker Compose.

## Vedi anche

- [Self-hosting](/self-hosting/)
- [Licenze](/self-hosting/licenses)
- [Aggiornamenti e rollback](/self-hosting/updates)
- [Configurazione](/self-hosting/configuration)
- [Operazioni](/self-hosting/operations)
- [Risoluzione dei problemi](/self-hosting/troubleshooting)
