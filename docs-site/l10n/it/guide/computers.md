# Computer

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Ogni bot lavora sul proprio computer Linux in sandbox: una shell, una cartella home che persiste tra le chat, un browser che resta connesso agli account e, sui computer desktop, uno schermo che puoi guardare e controllare. Usa questa pagina per capire cosa c’è su un computer, come va in sospensione e si riattiva, e come intervenire quando un bot ha bisogno di una mano.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Se gestisci un tuo server, la configurazione dei provider (Docker, gVisor, E2B, Daytona) si trova in [Computer in self-hosting](/self-hosting/computers).

<ReelEmbed id="g3" />

## Computer del team, privati e personali

| Tipo | Chi lo usa | Nell’app appare come |
| --- | --- | --- |
| Computer del team | Tutti i bot dello spazio di lavoro che non hanno un computer proprio. Uno per spazio di lavoro. | **Computer del team** |
| Computer privato | Un solo bot. I suoi file restano separati dal computer del team. | **Computer di {bot}** |
| Il tuo computer | I bot che consenti, tramite l’app desktop. È un secondo luogo in cui possono lavorare, non un sostituto del loro. Vedi [Il tuo computer](/guide/companion). | **Questo dispositivo** |

Un bot senza impostazione usa il suo computer privato se ne ha uno, altrimenti il computer del team. Per sceglierne un altro, apri **Profilo del bot → Computer** e scegli **Automatico** o un computer specifico. Quell’elenco mostra solo i computer che possono essere del bot. Il tuo computer non c’è: ha una riga a sé, **Il tuo computer**, dove scegli dove il bot lavora per te. Vedi [Dove lavora un bot](/guide/companion#where-a-bot-works).

Gli amministratori dello spazio di lavoro gestiscono il computer del team. Chi gestisce un bot gestisce il suo computer privato. I bot non condividono mai un computer tra spazi di lavoro diversi.

## Creare un computer privato

1. Apri **Impostazioni → Avanzate → Computer**.
2. Tocca **Nuovo computer**.
3. Scegli il bot in **Per il bot** e dai al computer un **Nome**.
4. Attiva **Con desktop** se vuoi uno schermo da guardare dal vivo. Usa più memoria.
5. Tocca **Crea**.

La scheda di ogni computer dice che macchina è: di chi è, il sistema e le dimensioni (ad esempio `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), un’etichetta **Salvato** quando i suoi file vengono conservati mentre è fermo, e quando è stato usato l’ultima volta. Dallo stesso elenco, il menu **Altro** di ogni computer offre **Gestisci**, **Riavvia**, **Ripristina…**, **Vista dal vivo** (computer desktop), **Passa a Desktop** o **Passa a Senza desktop**, **Rinomina** ed **Elimina**. Eliminare un computer elimina anche i suoi file, gli snapshot e i punti di ripristino. Il computer del team non ha l’opzione **Elimina**.

## Cosa c’è su un computer

Ogni computer parte dall’immagine di Casama, basata su Ubuntu 24.04:

| Ambito | Incluso |
| --- | --- |
| Shell e strumenti | bash, git, curl, wget, jq, ripgrep, zip e unzip, nano, vim, client OpenSSH, ffmpeg, strumenti di build |
| Linguaggi | Node.js 24, Python 3 con pip e venv |
| Documenti | LibreOffice, pandoc, Poppler, qpdf e Tesseract, per le competenze PDF, Word, Excel e PowerPoint |
| Browser web | Chromium, guidato dal bot tramite agent-browser |
| Solo computer desktop | Un desktop con barra delle applicazioni (**Browser**, **Terminal**, **Text editor**), strumenti di accessibilità perché il bot possa usare le app, e lo streamer della vista dal vivo |

Il bot lavora come utente senza privilegi chiamato `casama`, e la sua cartella home è l’unico posto che persiste. Con il provider Docker predefinito il resto del filesystem è di sola lettura, quindi installa gli strumenti aggiuntivi nella cartella home: `pip install` installa per l’utente, e `npm install -g` installa in `~/.npm-global`. `/tmp` è uno spazio temporaneo da 1 GB che viene svuotato quando il computer va in sospensione.

Per impostazione predefinita, un computer sul provider Docker ha 1 CPU e 1 GB di memoria. L’operatore del tuo server può cambiare questi valori predefiniti.

Su Casama Cloud, il tuo piano stabilisce le dimensioni di ogni computer e quanti possono essere in esecuzione contemporaneamente:

| Piano | Dimensioni di ogni computer | In esecuzione contemporaneamente |
| --- | --- | --- |
| **Gratuito** | 1 CPU e 1 GB | 1 |
| **Plus** | 1 CPU e 1 GB | 1 |
| **Pro** | 2 CPU e 2 GB | 2 |
| **Max** | 4 CPU e 4 GB | 2 |

Quando sei al limite e serve un altro computer, Casama mette in sospensione uno che nessuno usa da 2 minuti. Se ogni computer in esecuzione è in uso, il nuovo non si avvia e l’app propone un piano superiore. Vedi [Utilizzo e piani](/guide/usage). I server in self-hosting non hanno questi limiti.

## Computer senza desktop e desktop

I nuovi computer sono **Senza desktop** a meno che tu non attivi un desktop. Un computer senza desktop ha una shell, file e un browser, ma nessuno schermo. La sua scheda **Schermo** mostra la pagina aperta nel browser del bot, aggiornata ogni 5 secondi, e resta vuota finché il bot non apre una pagina.

Mentre un bot lavora sul suo computer in una chat che hai aperto, un **cursore** del colore del bot mostra dove sta per fare clic o scrivere: scivola sul punto, mostra un anello quando fa clic e tre puntini mentre inserisce il testo. Lo vedi nella scheda Schermo, nella vista dal vivo e nella piccola scheda dello schermo nella chat. L’app lo disegna sopra l’immagine; non è il vero puntatore del mouse del computer e non mostra mai cosa viene digitato. Scompare quando il bot finisce o quando prendi il controllo. Con Riduci movimento attivo, non scivola.

Un computer **Desktop** aggiunge uno schermo vero che puoi guardare e controllare dal vivo, e il bot può usare app desktop. Su un computer desktop il browser del bot gira come finestra visibile, quindi quando prendi il controllo vedi esattamente ciò che vede il bot.

Per cambiare, tocca **Passa a Desktop** nella scheda Schermo, oppure usa **Passa a Desktop** o **Passa a Senza desktop** nel menu **Altro** del computer. Un computer in esecuzione si riavvia con il nuovo profilo, e i suoi file vengono conservati.

Se un bot su un computer senza desktop ti chiede di prendere il controllo, ad esempio per accedere, Casama passa quel computer al profilo desktop per te e riapre la pagina corrente del bot in una finestra visibile. La volta successiva che va in sospensione dopo la presa di controllo, torna senza desktop, perché un desktop usa più memoria. Un desktop scelto da te resta un desktop.

## Il pannello del computer

Apri il computer di un bot in uno di questi modi:

- In una chat su uno schermo ampio, tocca **Mostra computer** all’estrema destra dell’intestazione. Il pannello si apre accanto alla chat.
- In una chat su un telefono o una finestra stretta, apri il menu **Altro** e tocca **Computer**. Mentre il bot lavora sul suo computer, nell’intestazione della chat appare anche un pulsante del computer con un punto attivo.
- Da **Impostazioni → Avanzate → Computer**, scegli **Gestisci** nel menu di un computer.

Il pannello mostra il nome e lo stato del computer, con **Sospendi** o **Riattiva**, e quattro schede: **Schermo**, **Terminale**, **File** e **Gestisci**. Mentre il computer è acceso, l’intestazione mostra piccoli indicatori di CPU, memoria e disco; il disco diventa ambra all’80% e rosso al 90%, e toccare un indicatore apre **Gestisci**.

Sugli schermi ampi puoi ridimensionare il pannello laterale: trascina il suo bordo sinistro. Resta tra 360 px e il 60% della finestra, e la chat mantiene sempre almeno 420 px. Fai doppio clic sul bordo per ripristinarlo. La larghezza viene ricordata su questo dispositivo.

### Gli stati che vedrai

Lo stato mostrato viene verificato con la sandbox ogni volta che l’app elenca i computer, quindi un computer che dice **In esecuzione** è davvero in esecuzione. Il pannello si aggiorna da solo mentre è visibile: ogni 3 secondi mentre il computer si riattiva, altrimenti ogni 10 secondi, e di nuovo quando torni all’app.

| Stato | Significato |
| --- | --- |
| **Configurazione** | Il computer viene creato per la prima volta. |
| **Avvio** | Si sta riattivando e ripristina i suoi file. |
| **In esecuzione** / **Inattivo** | È attivo e pronto. |
| **Sta andando in sospensione** | I suoi file vengono salvati prima che si fermi. |
| **In sospensione** | I suoi file sono salvati e non è in esecuzione. Si riattiva quando serve. |
| **Fermato** | È stato fermato. |
| **Errore** | Qualcosa è andato storto. Il pannello mostra l’errore, e **Riprova** ritenta. |

## Sospensione e riattivazione

Un computer va in sospensione dopo 5 minuti senza bot al lavoro, senza comandi in esecuzione e senza nessuno che lo usi. Usarlo significa digitare o fare clic nel terminale o nella vista dal vivo mentre sei nell’app; una vista dal vivo o un terminale lasciati aperti in background non contano. Per scegliere un’attesa più lunga (15, 30 o 60 minuti) per un computer, imposta **Va in sospensione dopo** in **Gestisci**. Un’attesa più lunga costa di più. La sospensione salva la cartella home (i tuoi file, la cartella di lavoro del bot e il suo profilo del browser) nello storage e ferma il computer, quindi mantenere un computer in sospensione non costa nulla.

Si riattiva da solo la prossima volta che un bot ne ha bisogno o che apri la vista dal vivo. Puoi anche toccare **Riattiva** nel pannello, o **Sospendi** per metterlo subito in sospensione. Tutto ciò che è nella cartella home ritorna, compresi gli accessi nel browser.

### Aggiornamenti

Quando è pronto un sistema più recente (nuovi strumenti e correzioni), un computer in esecuzione mostra **Aggiornamento disponibile** sotto l’intestazione, e il menu **⋯** della vista dal vivo contiene **Aggiorna computer**. L’aggiornamento riavvia il computer: i tuoi file restano, le finestre aperte e i programmi in esecuzione si chiudono. Scegli tu il momento: **Aggiorna ora**, oppure **Più tardi** per nascondere la scheda per un giorno. Se un bot sta lavorando sul computer, o un comando è ancora in esecuzione, l’app lo segnala e chiede conferma prima di procedere. Un computer si aggiorna anche da solo ogni volta che va in sospensione e si riattiva, quindi la maggior parte non mostra la scheda a lungo. Niente aggiorna un computer mentre tu o un bot lo state usando.

## File

La scheda **File** sfoglia la cartella home del computer. Puoi aprire cartelle, salire con **Cartella superiore**, scaricare un file con **Scarica**, caricare file dal tuo dispositivo con **Carica** ed eliminare file con **Elimina**. Qui compaiono sia i file creati dai bot sia quelli che carichi tu.

I file che alleghi in una chat vengono caricati in `~/workspace/uploads` sul computer del bot. Quando un bot inserisce un link a un file che ha creato, come `[report.md](workspace/report.md)`, tocca il link per vederne l’anteprima e aprirlo, salvarlo o condividerlo. Vedi [Chat](/guide/chat).

La scheda **Terminale** apre una shell sullo stesso computer usato dai bot, così puoi vedere e correggere ciò che hanno fatto. Tocca **Connetti** per avviare una sessione.

### File salvati di uno spazio di lavoro inutilizzato

Se nessuno usa lo spazio di lavoro da 6 mesi, i file salvati dei suoi computer cloud (la cartella home salvata e i punti di ripristino) vengono rimossi. Ricevi un’email e una notifica push 14 giorni e 3 giorni prima. Il computer resta e riparte da zero, con una nota che spiega cosa è successo. Per conservare i tuoi file, scaricali prima: su un computer in sospensione, apri **Gestisci → I tuoi dati** e tocca **Scarica file salvati** per ottenere un `.tar.gz` della cartella home. Non riattiva il computer. Vedi [Account inattivi](/guide/privacy#inactive-accounts).

## Il browser e gli accessi

Il browser del bot conserva il suo profilo nella cartella home, quindi cookie e accessi sopravvivono a sospensione, riattivazione e ripristini. Accedi una volta e il bot resta connesso.

Un computer ha un solo browser e un solo schermo, quindi un solo lavoro alla volta li usa. Quando il bot lavora in due chat contemporaneamente ed entrambe hanno bisogno del browser, la seconda aspetta fino a un minuto e mezzo che la prima finisca; se il browser è ancora occupato, il bot prosegue con ciò che non lo richiede, oppure ti dice che sta aspettando. Su un computer del team vale lo stesso tra bot diversi.

Quando un sito ha bisogno di te, ad esempio per un CAPTCHA, una passkey o un’approvazione sul telefono, il bot può chiederti di prendere il controllo. Lo fai tu stesso nella vista dal vivo, e niente di ciò che digiti arriva al bot. Su iPhone, iPad, Android, Mac e Linux, un bot può anche proporti di aprire il sito nel [browser integrato](/guide/in-app-browser) di Casama direttamente sul tuo dispositivo. Un codice di verifica in due passaggi è diverso: il bot mostra invece una scheda del codice, mai una presa di controllo (vedi [Codici di accesso](./connections.md#sign-in-codes)). Maggiori dettagli in [Prendi il controllo](#take-control-and-hand-back).

## Gestire un computer

La scheda **Gestisci** è dove sistemi un computer, vedi quanto costa e cosa contiene, e imposti quando va in sospensione. Guardarla non riattiva mai il computer né lo tiene sveglio; alcune parti si compilano solo mentre è acceso.

| Sezione | Cosa fa |
| --- | --- |
| **Qualcosa non va?** | Soluzioni da provare in ordine: **Riavvia** (circa 20 secondi, non si perde nulla), **Ripristina sistema** (un sistema nuovo; `~/workspace` resta) e **Cancella tutto** (come nuovo). |
| **Punti di ripristino** | Copie salvate della cartella home. Tocca **Ripristina** su una, oppure **Salva subito un punto di ripristino**. |
| **Spazio** | Cosa occupa il disco: i tuoi file, app e strumenti, cache, il browser e altro. **Libera spazio** rimuove solo le cache, mai i tuoi file, strumenti, impostazioni o accessi. |
| **In esecuzione ora** | I programmi sul computer, dal più impegnato. **Ferma** ne termina uno; le parti proprie del computer non si possono fermare. |
| **Va in sospensione dopo** | 5, 15, 30 o 60 minuti senza utilizzo. |
| **Questo mese** | Per quanto tempo il computer è rimasto acceso, quanto è costato e una barra per ogni giorno. |
| **Usato da** | I bot che usano questo computer. Nella pagina di un computer personale, lo stesso elenco si intitola **Bot consentiti**. |
| **Cronologia** | Cosa è successo, in frasi: riattivato, messo in sospensione, riavviato, ripristinato, punto di ripristino salvato, e chi l’ha fatto. |
| **Scarica tutti i file** | Uno zip di `~/workspace`, fino a 1 GB. |

Un bot mantiene il proprio computer cloud, anche quando gli dai accesso al tuo. Attiva un bot in **Bot consentiti** e potrà lavorare anche sul tuo computer, ma solo nelle attività che avvii tu. Apri il bot e scegli **Lavora su**: **Automatico** (il suo computer, a meno che un’attività non richieda il tuo), **Solo il computer del bot** o **Solo il mio computer**. Per l’ultima opzione il tuo computer deve essere acceso.

Un ripristino salva prima un punto di ripristino “Prima del ripristino” (attivo di default) e mostra cosa viene conservato e cosa rimosso. La cancellazione ti chiede anche di digitare il nome del computer. Il ripristino avviene in background e mostra i suoi passaggi; al termine, **Annulla** riporta tutto com’era da quel punto di ripristino. Solo chi gestisce il bot (o gli amministratori, per il computer del team) può ripristinarlo.

Quando un computer si guasta, la chat mostra **Riavvia** e altre soluzioni. Un bot può anche riavviare il proprio computer se si blocca.

## Punti di ripristino

Un punto di ripristino (detto anche checkpoint) salva la cartella home del computer così puoi annullare una modifica. Il bot ne salva uno automaticamente prima dei comandi che distruggono dati, come `rm -r` o `rm -f`, `git reset --hard`, `git clean -f`, i force push, le disinstallazioni di pacchetti, `dd`, `mkfs` e `truncate -s 0`. I bot possono anche salvarne uno di proposito prima di un lavoro rischioso.

Salvarne uno copia l’intera cartella home, quindi i punti di ripristino automatici sono distanziati di almeno dieci minuti, e di più su un computer con una cartella home grande. Un comando che elimina qualcosa poco dopo un salvataggio viene eseguito senza salvarne un altro. I punti di ripristino richiesti da te o dal bot vengono sempre salvati.

Per ripristinarne uno:

1. Apri il pannello del computer e vai in **Gestisci**.
2. In **Punti di ripristino**, tocca **Ripristina** accanto a quello che vuoi.
3. Conferma. I file modificati da allora vengono sostituiti.

I punti di ripristino compaiono anche nella chat e nella cronologia dell’esecuzione con un pulsante **Ripristina**.

Ogni computer conserva gli ultimi 20 punti di ripristino o quelli degli ultimi 7 giorni, a seconda di quale sia il numero minore. Quelli più vecchi vengono eliminati.

## Vista dal vivo

La vista dal vivo trasmette lo schermo di un computer desktop all’app tramite WebRTC. Aprila dalla scheda **Schermo** (**Apri vista dal vivo**, oppure **Riattiva e guarda dal vivo** se è in sospensione), da **Vista dal vivo** nel menu di un computer, o dalla richiesta di aiuto di un bot. Aprirla riattiva un computer in sospensione.

Lo schermo del computer viene prima di tutto. Un chip di stato nell’intestazione mostra **Dal vivo**, **Screenshot**, **Connessione…**, **Riconnessione…** o **In pausa**, con la latenza durante la diretta; toccalo per i dettagli. Sugli schermi ampi la vista dal vivo si riproduce direttamente nel pannello laterale. Tocca **Schermo intero** per espanderla e **Torna al pannello laterale** per tornare indietro. Ruota il telefono in orizzontale per uno schermo più grande: i controlli si spostano nelle bande nere ai lati.

Se la tua rete blocca il video dal vivo, la vista passa a **Screenshot**, che si aggiornano circa una volta al secondo.

Se il video dal vivo si interrompe dopo essere partito (il server che si riavvia per un aggiornamento, o un problema di rete momentaneo), il chip mostra **Riconnessione…** e la vista riprova per circa 45 secondi, mostrando screenshot nel frattempo. Se non riesce a ricollegarsi, resta sugli screenshot con **Riprova**. Se avevi il controllo, lo riottieni.

Dopo 5 minuti senza input, e senza bot al lavoro sul computer, la vista dal vivo chiede **Stai ancora guardando?**. Senza risposta mostra **In pausa per risparmiare energia**, così il computer può andare in sospensione; **Riprendi** lo riattiva. Lo streaming va in pausa anche mentre l’app è in background.

### La barra dei controlli

I controlli si trovano in una barra in basso, a portata di pollice. Mentre guardi, mostra chi ha lo schermo e **Prendi il controllo**. Mentre hai il controllo:

| Azione | Cosa fa |
| --- | --- |
| **Tastiera** | Apre la tastiera del telefono. Invio preme Return sul computer. Solo schermi touch. |
| **Clic destro al prossimo tocco** | Trasforma il tuo prossimo tocco in un clic destro. Solo schermi touch. |
| **Incolla** | Invia gli appunti del tuo dispositivo al computer e preme Ctrl+V. |
| **Copia** | Preme Ctrl+C sul computer e mette il testo copiato negli appunti del tuo dispositivo. |
| **Terminale e file** | Permette al bot di continuare a usare il suo terminale e i suoi file mentre hai tu lo schermo. Disattivato finché non lo attivi. |
| **Restituisci il controllo** | Restituisce il controllo al bot. |

**Altro** (**⋯**) contiene **Salva screenshot** e, mentre hai il controllo, **Insegna un’attività**.

## Prendere e restituire il controllo

In qualsiasi momento puoi prendere mouse e tastiera dal bot.

1. Nella vista dal vivo, tocca **Prendi il controllo**. Lo stato cambia in **Hai il controllo**.
2. Fai ciò che ti serve, ad esempio accedere.
3. Tocca **Restituisci il controllo**. Se vuoi, aggiungi una **Nota per il bot**, ad esempio “Ho effettuato l’accesso, continua”.
4. Conferma con **Restituisci il controllo**.

Mentre hai il controllo, il bot è in pausa. Le sue azioni nel browser e sul desktop restano in attesa, così come i suoi comandi di shell e sui file. Niente di ciò che digiti o vedi viene inviato al bot. Quando restituisci il controllo, il bot legge la tua nota e guarda di nuovo lo schermo prima di continuare. Mentre aspetta, la chat dice **In attesa che restituisci lo schermo**.

Se il bot ha lavoro di terminale o sui file che potrebbe fare nel frattempo, tocca **Terminale e file** nella barra. Prosegue con quello, e la chat lo indica, mentre le sue azioni nel browser e sul desktop continuano ad aspettarti. Lascialo disattivato quando stai digitando qualcosa di privato: da un terminale, un bot potrebbe guardare lo schermo.

Il controllo torna al bot da solo dopo 15 minuti senza input da parte tua. Solo una persona alla volta può avere il controllo. Gli altri vedono **Qualcun altro ha il controllo** e possono solo guardare.

### Quando un bot chiede aiuto

Un bot può chiederti di prendere il controllo, ad esempio in una pagina di accesso o davanti a un CAPTCHA. Ricevi una notifica, e la chat mostra la richiesta con **Prendi il controllo**. La vista dal vivo mostra “Il bot chiede: ...” con il motivo. Prendi e restituisci il controllo come sopra, oppure tocca **Ignora** per rifiutare. Una richiesta a cui nessuno risponde scade dopo 24 ore.

In una normale pagina di accesso (un’email o un nome utente e una password), la scheda mostra anche **Condividi accesso**. Toccalo, digita le credenziali nella scheda e tocca **Salva e accedi**. Il bot poi accede da solo:

- Le credenziali vanno nel caveau. Il bot non le vede mai; scrive solo un segnaposto, che viene compilato su quel sito e sui suoi sottodomini, mai altrove.
- **Ricorda per la prossima volta** è attivo all’inizio, così il bot può riutilizzare le credenziali in seguito. Se lo disattivi, le credenziali vengono eliminate al termine di questa attività. Le credenziali salvate sono elencate insieme agli altri tuoi segreti nelle impostazioni dello spazio di lavoro, dove puoi eliminarle.
- Solo il bot che le ha chieste può usarle.
- Le credenziali che hai scelto di ricordare possono essere ritrovate in un’attività successiva, e solo su quel sito.
- Se poi il sito mostra un CAPTCHA, una pagina di verifica o chiede un codice, il bot ti chiede comunque di prendere il controllo.

Google, Apple, Microsoft, le banche e i semplici CAPTCHA offrono sempre e solo **Prendi il controllo**: bloccano gli accessi automatici o chiedono verifiche che puoi fare solo tu.

## Cartelle del computer del team

Su un computer del team, ogni bot lavora nella propria cartella, `~/workspace/bots/<name>`, e `~/workspace/shared` contiene ciò che i bot condividono. Entrambe vengono create la prima volta che il bot ne ha bisogno.

- Il nome della cartella deriva dal nome del bot, come `research-bot`, con `-2`, `-3` e così via se due bot andrebbero in conflitto. Resta invariato quando rinomini il bot, così i suoi file non si spostano.
- I comandi del bot partono dalla sua cartella. I percorsi che iniziano con `shared/` o `bots/` puntano nello spazio di lavoro, così ogni bot raggiunge la cartella condivisa allo stesso modo.
- È una convenzione, non un muro. I bot su un computer del team condividono un solo utente Linux e tecnicamente possono raggiungere le cartelle degli altri. Dai a un bot un computer privato quando serve una separazione reale.

### Utenti desktop simultanei

Un computer del team ha un solo schermo. **Utenti desktop simultanei** (da 1 a 10, predefinito 1) limita quanti bot usano gli strumenti desktop nello stesso momento. Quando lo schermo è in uso, gli altri bot continuano a lavorare con shell, file e browser. Gli amministratori lo cambiano dal menu **Altro** del computer del team in **Impostazioni → Avanzate → Computer**.

## Rete e traffico in uscita

Con il provider Docker predefinito, un computer non ha un accesso diretto a internet. Tutto il suo traffico passa per il proxy in uscita di Casama, che:

- Consente HTTP e HTTPS in uscita verso indirizzi pubblici.
- Rifiuta indirizzi privati, di loopback, link-local (compresi i metadati cloud), CGNAT, multicast e riservati. Controlla l’indirizzo a cui si connette davvero, quindi i trucchi DNS non possono aggirarlo.
- Non ha un percorso per altro traffico. SSH e altri protocolli non HTTP non possono raggiungere internet, quindi clona i repository via HTTPS.
- Applica limiti di connessioni e di banda per ciascun computer.

I computer non possono raggiungersi tra loro né raggiungere i servizi interni di Casama.

## Usare i computer dalla CLI

La [CLI](/develop/cli) lavora di default con il computer del team, oppure con un altro tramite `--computer`:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Limiti

- I comandi di shell scadono dopo 10 minuti di default; un bot può chiedere fino a 1 ora per un comando.
- Le azioni del browser scadono dopo 90 secondi, e le azioni sul desktop dopo 60 secondi.
- La dimensione del disco di 10 GB non è ancora applicata sul provider Docker.
- I punti di ripristino salvano ogni volta l’intera cartella home invece delle sole modifiche.
- I computer personali (il tuo, tramite l’app desktop) non hanno la scheda **Gestisci**. Vedi [Il tuo computer](/guide/companion).
- I bot lavorano soprattutto dall’albero di accessibilità dello schermo e dagli snapshot delle pagine. Gli screenshot che acquisiscono vengono salvati come file, e i modelli che leggono le immagini vedono anche i due più recenti di un’esecuzione.
- Su E2B e Daytona, i computer hanno un proprio accesso a internet, quindi lì il blocco degli intervalli privati del proxy in uscita non si applica.
- Nell’app non c’è un’impostazione per elenchi di domini consentiti o bloccati per spazio di lavoro.

Per tutti i timeout e i limiti di Casama, vedi [Limiti](/guide/limits).

## Correlati

- [Il tuo computer](/guide/companion)
- [Browser integrato](/guide/in-app-browser)
- [Insegna mostrando](/guide/teach)
- [Agenti di coding](/guide/coding-agents)
- [Computer in self-hosting](/self-hosting/computers)
- [Autonomia e approvazioni](/guide/autonomy)
- [Limiti](/guide/limits)
- [Agenti che usano il computer e che puoi guardare e controllare](https://casama.ai/learn/what-is-a-computer-use-agent) (su casama.ai)
