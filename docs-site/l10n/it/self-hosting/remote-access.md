# Usa il tuo server sul telefono (Casama Link)

Un server Casama sul tuo Mac o PC di solito risponde solo su quel computer. Casama Link gli dà un indirizzo `https://` che il telefono può raggiungere da ovunque, senza dominio, senza impostazioni del router e senza porte aperte. Accedi dal telefono scansionando un codice, e le notifiche arrivano alle app Casama di App Store e Google Play.

Questa pagina ti accompagna da un server sul tuo computer fino al telefono collegato a esso, poi spiega cosa va dove, quanto costa e come disattivarlo. Casama Link può anche fornire a un server self-hosted i computer e i crediti per i modelli di Casama Cloud; quella parte è a pagamento e ha una pagina dedicata: [Computer cloud e crediti](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Prima di iniziare

Ti serve:

- **Un server su questo computer**, avviato dalla configurazione **Esegui su questo Mac** dell'app desktop o installato con `--local`. Vedi [Installa sul tuo computer](/self-hosting/desktop) e [Installa su un server](/self-hosting/server).
- **Il tuo account su quel server.** L'accesso remoto non si attiva finché nessuno si è registrato, perché chiude le registrazioni e altrimenti il primo account apparterrebbe a chiunque trovi per primo l'indirizzo.
- **Un account Casama Cloud gratuito** in cui sei proprietario o amministratore di uno spazio di lavoro. Puoi crearlo mentre approvi il collegamento: vedi [Registrazione](/guide/getting-an-invite).
- **Porta 7844 in uscita, TCP e UDP.** Il container `connector` la usa per collegarsi a Cloudflare. La maggior parte delle reti domestiche lo consente. Alcune reti aziendali e VPN no.
- **Un Casama Cloud che fornisce indirizzi.** La CLI e l'app usano `https://api.casama.ai`. Se quel cloud non fornisce indirizzi, il collegamento si ferma con "Questo Casama Cloud non fornisce indirizzi."

Un server che ha già un proprio dominio `https://` non ha bisogno di un indirizzo. Può comunque [collegarsi solo per le notifiche](#link-without-an-address).

## Configurazione

### 1. Attiva l'accesso remoto

**Nell'app desktop**, sul computer su cui gira il server:

1. Apri **Impostazioni**, poi **Casama Link** (in Connessioni). La riga compare solo per il proprietario dell'istanza del server.
2. Scegli **Usa sul telefono**.
3. Il browser apre la pagina **Collega un server** di Casama Cloud. Accedi se richiesto, controlla che mostri lo stesso codice dell'app, scegli lo spazio di lavoro e scegli **Collega**.
4. L'app esegue **Collega questo server**, **Ottieni un indirizzo**, **Riavvia il server** e **Connetti**. Il riavvio richiede circa un minuto.
5. Al termine, l'app mostra un codice QR per il telefono.

Il pulsante **Usa sul telefono** compare solo quando l'app è collegata al server che ha installato lei stessa. Per un server installato in un altro modo, la schermata mostra il comando qui sotto.

**In un terminale**, dalla cartella di installazione del server:

```sh
casama selfhost remote on
```

Stampa un codice e un link, e apre il link in un browser. Approva lì il codice (vale 15 minuti). Il comando poi ottiene l'indirizzo, riavvia lo stack con esso, aspetta fino a tre minuti il connector e stampa l'indirizzo.

| Opzione            | Cosa fa                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Come chiamare questo server in Casama Cloud. Predefinito: il nome della macchina.              |
| `--invites`       | Permette alle persone che inviti via email di creare un account. Vedi [Chi può registrarsi](#who-can-sign-up). |
| `--no-invites`    | Chiude di nuovo le registrazioni.                                                               |
| `--relink`        | Collega di nuovo anche se il server ha già una chiave, ad esempio dopo che è stata revocata.         |
| `--no-browser`    | Stampa solo il link. Utile tramite SSH.                                               |
| `--cloud <url>`   | Usa un altro Casama Cloud (predefinito `CASAMA_CLOUD_URL`, poi `https://api.casama.ai`). |
| `-v`, `--verbose` | Mostra l'output dell'installer mentre il server si riavvia.                              |

Puoi controllarlo in qualsiasi momento:

```sh
casama selfhost remote status
```

Indica se l'indirizzo risponde dall'esterno e, quando non risponde, dove si ferma: il record di Casama Cloud, il connector o l'indirizzo stesso.

### 2. Attiva l'accesso in due passaggi

L'indirizzo è raggiungibile da tutta Internet. Attiva l'accesso in due passaggi per il tuo account in **Impostazioni → Accesso in due passaggi**, così una password indovinata non basta. La schermata di Casama Link te lo ricorda finché non lo fai.

### 3. Accedi dal telefono

1. Installa Casama dall'App Store o da Google Play.
2. Scansiona il codice:
   - con la fotocamera del telefono, poi apri il link, oppure
   - nella schermata di accesso dell'app, scegli **Scansiona un codice dal computer**.
3. L'app chiede **Accedi a** seguito dall'indirizzo del tuo server. Scegli **Accedi**.

Il codice contiene l'indirizzo del server e un codice di accesso monouso. Funziona una sola volta, per cinque minuti, e mostrare un nuovo codice annulla quello vecchio. Chiunque lo scansioni accede come te, quindi non condividerne una foto. Ogni volta che un codice viene usato, il tuo account riceve un avviso "Nuovo accesso". Se il tuo account ha l'accesso in due passaggi, il telefono chiede comunque il secondo passaggio.

Per mostrare di nuovo un codice:

- nell'app: **Impostazioni → Accedi su un altro dispositivo**, oppure **Mostra codice di accesso** nella schermata di Casama Link, oppure
- in un terminale in cui la CLI ha effettuato l'accesso: `casama pair`.

Entrambi funzionano su qualsiasi server Casama, Casama Cloud compreso. Puoi anche digitare l'indirizzo a mano: nella schermata di accesso del telefono, scegli **Altre opzioni**, poi **Server**.

### 4. Tieni acceso il computer

I telefoni raggiungono il server solo mentre il computer è acceso, attivo e online. Su un Mac, attiva **Mantieni attivo questo Mac quando è in carica** nella schermata di Casama Link. Mantiene attivo il Mac mentre Casama è aperto e il caricabatterie è collegato. Su altri sistemi, modifica le impostazioni di alimentazione del computer.

## Come funziona

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **Collegamento.** Il tuo server chiede un codice a Casama Cloud. Un proprietario o amministratore dello spazio di lavoro lo approva, e il server riceve una chiave (`kcc_…`) una sola volta. Quella chiave può avere un indirizzo e inviare notifiche. Non può spendere i crediti dello spazio di lavoro.
2. **L'indirizzo.** Casama Cloud crea un tunnel Cloudflare per il tuo server e due nomi su `casama.link`: `https://<12 random characters>.casama.link` per l'app, e lo stesso nome con l'aggiunta di `-p` per le [Pagine](/guide/pages) dei bot, che restano su un'origine separata.
3. **Il connector.** Il container `connector` (`cloudflared` di Cloudflare, in versione fissata) tiene aperto il tunnel. Si collega solo verso l'esterno, e nulla sul tuo computer viene pubblicato in rete. L'API recupera il segreto del tunnel da Casama Cloud e lo passa al connector tramite un volume Docker privato.
4. **Il traffico del telefono** va all'edge di Cloudflare e scende lungo il tunnel fino al tuo computer. Non passa mai dai server di Casama.
5. **Segnali di presenza.** Ogni ora il server comunica a Casama Cloud di essere attivo. Se il tunnel di Cloudflare è stato ricreato, il server recupera il nuovo segreto. Se il connector resta scollegato per cinque minuti, il server richiede di nuovo il tunnel. Perdere il contatto con Casama Cloud non disattiva mai un indirizzo funzionante: il segreto salvato mantiene in esecuzione il connector.
6. **L'app sul computer stesso del server** continua a usare l'indirizzo locale (`CASAMA_LOCAL_URL`, ad esempio `http://localhost:8080`). Resta collegata e funziona anche senza Internet. Solo gli altri dispositivi usano l'indirizzo pubblico.

### Chi può vedere cosa

| Parte                     | Chi può vederla                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Le tue chat, i file e le chiamate API | Il tuo server, e Cloudflare durante il transito: il TLS termina all'edge di Cloudflare, come su qualsiasi sito dietro proxy Cloudflare, e il tunnel verso il tuo computer è di nuovo crittografato. I server di Casama non lo trasportano né lo conservano mai. |
| Codici di accesso            | Solo il tuo server. Il codice si trova nella parte del link dopo `#`, che i browser non inviano a `casama.ai`, e il telefono lo riscatta sul tuo server. Casama Cloud non può accedere al tuo server. |
| Notifiche            | Casama Cloud le passa a Firebase e Apple, con il loro testo, a meno che non siano attive le **Notifiche private**. Non conserva il testo né i token dei dispositivi. |
| Video in diretta da remoto     | Il relay trasmette video che non può leggere: WebRTC lo crittografa tra il computer del bot e il tuo telefono. |
| Il record del tuo server     | Casama Cloud conserva lo spazio di lavoro a cui è collegato, il nome e l'id, l'indirizzo, la piattaforma e la versione che riporta, e l'ultimo momento in cui si è fatto vivo. |

Cosa può fare Casama Cloud: gestisce i tunnel e i nomi `casama.link` nel proprio account Cloudflare, quindi può disattivare un indirizzo o puntarlo altrove. Non può leggere ciò che passa nel tunnel. Se non vuoi nessuna terza parte nel percorso, assegna al server un tuo dominio o usa invece una rete privata come una VPN.

## Chi può registrarsi

Attivare l'accesso remoto imposta `DISABLE_SIGNUP=true`, perché chiunque conosca l'indirizzo può raggiungere la schermata di accesso. Chi ha già un account accede come prima; a tutti gli altri l'app dice "Questo server non accetta nuovi account."

Per far entrare altre persone, attiva **Consenti la registrazione alle persone invitate** nella schermata di Casama Link (oppure esegui `casama selfhost remote on --invites`). A quel punto può creare un account solo un indirizzo email con un invito in sospeso a uno spazio di lavoro sul tuo server. L'hook di registrazione del server lo verifica prima che l'account venga creato, e rifiuta la registrazione se la verifica non può essere eseguita. Per cambiare questa impostazione il server si riavvia.

## Notifiche

Le app di App Store e Google Play accettano solo le notifiche inviate con la chiave Firebase di Casama, e gli squilli delle chiamate su iPhone con la chiave Apple di Casama. Per questo un server collegato senza una propria chiave Firebase (`FCM_SERVICE_ACCOUNT`) affida le notifiche e gli squilli delle chiamate a Casama Cloud, che li inoltra.

**Notifiche private** (nella schermata di Casama Link, solo per il proprietario dell'istanza) mantiene il testo sul tuo server. Il telefono mostra allora "Nuova attività", gli squilli delle chiamate mostrano "Casama" al posto del nome del bot, e l'app carica il resto dal tuo server quando la apri. L'interruttore ha effetto in pochi secondi, senza riavvio.

L'avanzamento di un bot nella schermata di blocco (un'Attività in tempo reale su iPhone, o la notifica live di Android) segue la stessa strada, così resta aggiornato mentre l'app è chiusa. Con le Notifiche private attive, Casama Cloud riceve solo se il bot sta lavorando, ha bisogno di te o ha finito: il telefono lo mostra con parole proprie, senza il nome del bot né il passaggio. Un server che non può inviare notifiche push aggiorna comunque la schermata di blocco mentre l'app è aperta.

Senza collegamento, un server self-hosted riempie comunque la posta in arrivo dell'app; semplicemente non può inviare notifiche push alle app degli store.

## Visualizzazione in diretta lontano dal computer

La visualizzazione in diretta del desktop di un bot è un video che passa da un relay. Il relay del tuo server è in ascolto solo sul tuo computer, quindi:

| Dove guardi                           | Cosa ottieni                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| Sul computer su cui gira il server       | Video in diretta, come sempre. Non serve Internet.                         |
| Altrove, con piano Casama Cloud Plus o superiore | Video in diretta tramite il relay di Casama Cloud, e puoi prendere il controllo. |
| Altrove, piano Gratuito                   | Lo schermo come screenshot circa una volta al secondo.                    |

"Altrove" include un telefono sulla stessa rete Wi-Fi: anche lui raggiunge il server tramite l'indirizzo pubblico. Il piano è quello dello spazio di lavoro Casama Cloud a cui è collegato il server. La schermata di Casama Link (**Vista in diretta da remoto**) e `casama selfhost remote status` indicano quale caso si applica.

Come si raggiunge il relay: il telefono si collega direttamente. Il computer di un bot non ha alcuna strada verso Internet tranne il proxy di uscita, quindi con l'accesso remoto attivo il container `turn` inoltra una porta in più (3479, mai pubblicata) verso quel relay e nessun altro. Il relay accetta solo credenziali a breve durata che il tuo server ottiene da Casama Cloud. Durano fino a 12 ore, e un server può richiederle al massimo 24 volte al giorno.

## Quando il telefono non raggiunge il server

Se il server smette di rispondere mentre l'app è aperta, una barra sopra l'app indica **Impossibile raggiungere il tuo server Casama**, oppure **Il tuo server è offline** quando Cloudflare ha risposto ma il tuo computer no (il computer è in sospensione, spento o senza Internet). L'app ricontrolla ogni 10 secondi e quando la riporti in primo piano, e si ricarica da sola appena il server risponde. **Riprova** controlla subito.

## Server per piano

Uno spazio di lavoro Casama Cloud può collegare contemporaneamente questo numero di server:

| Piano | Server | Video in diretta lontano dal computer |
| ---- | ------- | --------------------------------- |
| Gratuito | 1       | No (screenshot)                  |
| Plus | 1       | Sì                               |
| Pro  | 3       | Sì                               |
| Max  | 10      | Sì                               |

L'indirizzo, l'accesso tramite codice QR e le notifiche sono gratuiti con ogni piano. Vedi [Utilizzo, budget e piani](/guide/usage).

## Limiti

- I caricamenti tramite l'indirizzo sono limitati a 100 MB ciascuno, e una risposta deve iniziare entro 100 secondi. Sono limiti di Cloudflare.
- L'indirizzo è casuale, ma non è un segreto. Tratta il server come pubblico: una buona password e l'accesso in due passaggi.
- Le notifiche tramite Casama Cloud sono limitate a 2.000 dispositivi all'ora per server.
- Il tunnel di un server che non si fa vivo da 14 giorni può essere messo da parte. L'indirizzo resta, e il tunnel torna entro un minuto dal riavvio del server.
- Un indirizzo che hai disattivato, o un server rimosso, mantiene il nome riservato per 90 giorni.
- Gli indirizzi usati per phishing o malware vengono disattivati. Segnalane uno su [casama.link](https://casama.link/#report) o a `security@casama.ai`.

## Disattivarlo

Nell'app: **Impostazioni → Casama Link → Disattiva**. In un terminale:

```sh
casama selfhost remote off
```

L'indirizzo smette di rispondere, il connector si ferma e il server torna a rispondere solo su questo computer. Ogni impostazione modificata dall'accesso remoto torna com'era, registrazioni comprese. Il server resta collegato: riattivandolo riceve lo stesso indirizzo.

Per scollegarlo del tutto, rimuovi il server nel tuo spazio di lavoro Casama Cloud: **Impostazioni → Fatturazione**, apri **Addebiti per server, server Casama Link e chiavi**, trovalo in **Server collegati** e scegli **Rimuovi**. Questo libera il suo posto nel piano, anche quando il server è offline o non esiste più.

## Collegare senza un indirizzo

Un server con un proprio dominio ha già un indirizzo, ma senza una propria chiave Firebase non può inviare notifiche alle app degli store. Collegalo a Casama Cloud solo per le notifiche e gli squilli delle chiamate:

```sh
casama selfhost remote link
```

Mostra un codice da approvare, salva la chiave e riavvia il server. Non cambia nulla riguardo a chi può raggiungere il server: nessun indirizzo, nessun tunnel, e le registrazioni restano come sono. **Notifiche private** funziona allo stesso modo. `remote link` accetta `--name`, `--cloud`, `--relink`, `--no-browser` e `--verbose`.

## Cosa viene impostato

`casama selfhost remote on` e l'app desktop scrivono questi valori in `.env`, poi rieseguono l'installer, che avvia il container `connector` (profilo Compose `link`). Non dovresti aver bisogno di modificarli a mano.

| Nome                     | Cosa contiene                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` o `off`. `on` avvia il connector e l'inoltro verso il relay.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | Il collegamento a Casama Cloud. Una chiave di collegamento ha un indirizzo e invia notifiche. Non può spendere denaro. |
| `CASAMA_INSTANCE_ID`     | L'id di questo server su Casama Cloud. Lo stesso id riottiene lo stesso indirizzo.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | L'indirizzo pubblico, e quello per le pagine dei bot.               |
| `CASAMA_LOCAL_URL`       | L'indirizzo su questo computer, che la sua app continua a usare.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Chi può creare un account. Vedi [Chi può registrarsi](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, così i limiti di frequenza contano il chiamante reale. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | I valori precedenti, così la disattivazione li ripristina esattamente.            |

`casama selfhost up`, `down` e `logs` aggiungono da soli il profilo `link` mentre l'accesso remoto è attivo.

## Risoluzione dei problemi

Inizia con `casama selfhost remote status`, poi vedi [Accesso remoto](/self-hosting/troubleshooting#remote-access-casama-link) in Risoluzione dei problemi. Segue il percorso della richiesta: il telefono, Cloudflare, il connector e Casama Cloud.

## Vedi anche

- [Panoramica di Casama Link](/guide/casama-link)
- [Computer cloud e crediti](/self-hosting/casama-link-cloud)
- [Self-hosting](/self-hosting/)
- [Configurazione](/self-hosting/configuration#casama-link)
- [Risoluzione dei problemi](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
