# Chattare con un bot

Una chat è il posto in cui dai lavoro a un bot e lo vedi svolgersi: le sue risposte, ogni passaggio che compie, i file che crea e le domande che ha per te. Ogni bot ha le sue conversazioni, e ciò che impara in una chat può ricordarlo nelle altre.

## Inizia una conversazione

1. Seleziona un bot nella barra laterale (sul telefono, toccalo in **Chat**).
2. Scrivi nel campo del messaggio e invia.

Su un computer, Casama apre l’ultima chat che avevi aperto, pronta per scrivere.

Aprire un bot ti porta alla tua chat **Generale** con lui. È lì che parli tutti i giorni, e lì che il bot si fa vivo: riepiloghi mattutini, risultati delle routine e suggerimenti arrivano lì.

Il lavoro che ha bisogno di uno spazio proprio si svolge in un **argomento**:

- **Fallo** su un suggerimento apre un argomento in cui il bot svolge il lavoro, poi pubblica in Generale un risultato di una riga con un link all’argomento.
- Per avviare tu un argomento, seleziona **Nuovo argomento**.
- Gli argomenti in cui succede qualcosa compaiono come chip in cima a Generale. Prima **In attesa**, poi quelli su cui il bot sta lavorando.
- **Tutti gli argomenti** li elenca tutti. Gli argomenti inattivi da una settimana passano in **Meno recenti**.
- Dentro un argomento, il chip **Generale** ti riporta indietro.

I nuovi argomenti prendono un titolo dai primi messaggi. Per rinominare o fissare un argomento, apri **Argomenti** dal menu **Altro** (**…**) della chat e usa il menu sulla sua riga: **Rinomina**, **Fissa** o **Non fissare più**. Gli argomenti fissati restano in alto, dopo Generale e tutto ciò che ha bisogno di te, e non passano mai in **Meno recenti**. Generale non si può rinominare né fissare.

Le chat lunghe restano veloci ed economiche: quando la cronologia di una chat supera circa 16.000 token, il bot conserva parola per parola la parte più recente e un riassunto del resto.

Una chat aperta resta aggiornata in tempo reale su ogni dispositivo. Un messaggio che invii dal telefono compare, con la risposta del bot che arriva man mano, sul laptop con la stessa chat aperta, e lo stesso vale per un collega in una chat condivisa o per una routine che vi pubblica. Anche l’elenco dei bot si aggiorna in tempo reale, quindi un bot creato su un dispositivo compare sugli altri.

Su desktop e sul web, **Invio** invia e **Maiusc+Invio** va a capo. Sui telefoni, usa il pulsante di invio. Un messaggio che non hai ancora inviato viene conservato come bozza, anche sul web, finché non lo invii o esci.

## Mentre il bot lavora

Un bot dice prima in una breve riga cosa sta per fare, poi lavora in silenzio mentre ogni strumento che usa (un comando, un file, il browser, una ricerca web) compare come passaggio nella chat. Le brevi righe di avanzamento dopo la prima vengono trattenute a meno che non sia passato un minuto di silenzio (o la nota sia lunga), così la chat resta pulita mentre l’elenco dei passaggi mostra i progressi. Nelle esecuzioni più lunghe i passaggi precedenti si comprimono dietro **Mostra … passaggi precedenti**.

- **Ferma** termina l’esecuzione in corso. Compare al posto di **Invia** quando il campo del messaggio è vuoto. Una richiesta fermata resta ferma: il bot non la riprende al tuo prossimo messaggio, a meno che tu non lo chieda di nuovo.
- **Attività** (apri il menu **Altro**, poi **Profilo del bot** → **Avanzate** → **Attività**) elenca tutte le esecuzioni del bot. Ogni esecuzione apre una **Cronologia esecuzioni** con ogni evento, il suo costo e i token.
- Se un’esecuzione fallisce, la chat spiega il motivo con parole semplici, con **Dettagli** e **Apri cronologia esecuzioni**.
- Se un’esecuzione esaurisce tutti i passaggi o il tempo, il bot risponde comunque con ciò che ha fatto, cosa lo ha bloccato e cosa suggerisce, e sotto la risposta compare **Continua** così puoi riprendere da dove si è fermato con un tocco.
- Chiedi a un bot cosa sta facendo da un’altra chat e saprà del lavoro che sta svolgendo altrove.

### Invia altro mentre lavora

Non devi aspettare. In una chat con un solo bot, inizia a scrivere mentre lavora e **Ferma** diventa **Invia**. Il tuo messaggio si aggiunge all’esecuzione in corso: prima del passaggio successivo il bot lo legge, segnato come inviato mentre lavorava, e decide se includerlo, passare a quello o finire prima. Se l’esecuzione termina prima che veda il tuo messaggio, il messaggio ottiene un’esecuzione successiva tutta sua.

Le chat di gruppo funzionano diversamente: lì ogni messaggio avvia nuove esecuzioni per i bot che sveglia. Vedi [Chat di gruppo](/guide/group-chats).

## Allega file

1. Seleziona **Allega**, poi **File**, **Libreria foto** o **Scatta foto**. Su desktop e sul web puoi anche trascinare i file nella chat, oppure incollare un’immagine con **Cmd+V** (macOS) o **Ctrl+V**. Su Android, puoi condividere un’immagine, un video o un file in Casama da un’altra app.
2. I file vengono caricati subito in `~/workspace/uploads` sul computer del bot. L’invio aspetta che finiscano.
3. Scrivi il tuo messaggio e invia.

| Regola | Limite |
| --- | --- |
| File per messaggio | 10 |
| Dimensione di un file | 25 MB |
| Immagini mostrate anche ai modelli con visione | Le prime 4, fino a 5 MB ciascuna |

Ogni modello vede l’elenco dei file allegati (percorso, nome, tipo e dimensione) e può aprirli sul suo computer. **Libreria foto** è disponibile su dispositivi mobili e macOS, e **Scatta foto** su dispositivi mobili. Un bot senza computer non può ricevere allegati. I file vanno al computer predefinito del bot, altrimenti al suo computer, altrimenti al computer del team; mai a un altro computer dello spazio di lavoro.

## File che il bot condivide

Quando un bot crea un file, lo collega tramite il suo percorso sul computer del bot, come `[report.md](workspace/report.md)`. Quei file compaiono sotto la risposta: le immagini (PNG, JPEG, GIF, WebP) come miniature, e documenti, dati, codice, archivi, audio e video come schede file, fino a 8 per risposta.

Le immagini e i video che un bot genera compaiono da soli sotto la sua risposta, anche quando il bot non ha un computer. I video sul computer di un bot mostrano il primo fotogramma e la durata quando il computer è attivo; guardarli non risveglia mai un computer in sospensione.

Casama controlla da sé ogni richiesta di immagini e video prima di crearli, qualunque chiave o modello usi il bot: non crea contenuti sessuali che coinvolgono minori, immagini sessuali o di nudo di persone reali (anche a partire da una foto che invii), né violenza esplicita e contenuti cruenti, e il bot ti spiega perché.

Tocca un file per aprire l’anteprima, poi scegli **Apri**, **Salva** o **Condividi**. I file senza anteprima si possono comunque aprire o salvare. Tutto ciò che un bot crea sul suo computer resta anche nei suoi **File**; vedi [Computer](/guide/computers). Anche i file a cui una risposta rimanda vengono conservati nella [Libreria](/guide/library). Se la risposta di un bot rimanda a un file che non c’è, Casama fa correggere la risposta al bot prima che tu la veda.

## Modifica immagini e documenti senza computer

Un bot può lavorare su un’immagine o un documento dalla chat anche quando non ha un computer, o quando usa il tuo computer e non hai condiviso nessuna cartella. La nuova copia compare sotto la sua risposta, e l’originale resta com’era.

- **Immagini:** ritaglia secondo un riquadro o una forma (quadrato, 16:9, 4:5 e così via), ridimensiona, ruota, capovolgi, converti tra PNG, JPEG e WebP, o crea un file più leggero. I dati sulla posizione e sulla fotocamera vengono rimossi dalla copia.
- **Documenti:** leggi il testo di un PDF, di un file Word (.docx), CSV, Markdown, HTML o di testo. I PDF scansionati non hanno testo da leggere.
- **PDF:** unisci PDF e foto in un unico PDF (ricevute, scansioni), tieni, riordina o togli pagine, ruota pagine o dividi un PDF in parti.
- **Nuovi file PDF e Word:** chiedi qualcosa “in PDF” o “come documento Word” e il bot lo scrive: titoli, elenchi, tabelle, citazioni, codice e immagini dalla chat, con i numeri di pagina. Funzionano anche cinese, giapponese e coreano.
- **Codici QR:** creane uno per un link, un testo o una rete Wi-Fi, oppure leggi quello in una foto.

Ogni file può arrivare a 50 MB, e le immagini a circa 50 megapixel. Le foto HEIC dell’iPhone richiedono il computer del bot. Anche le modifiche ai video richiedono il suo computer.

Un bot può anche creare audio parlato, come una voce fuori campo, che si riproduce sotto la sua risposta. Vedi [Voce e chiamate](/guide/voice#bots-that-make-spoken-audio).

## Schede interattive

Per scelte e brevi moduli, un bot può mostrare una scheda interattiva nella chat invece di chiederti di scrivere: pulsanti, chip di opzioni, alcuni campi. Il colloquio di configurazione e la chat di benvenuto le usano.

- Tocca un pulsante o compila i campi e invia. La tua risposta viene inviata come un normale messaggio che riassume ciò che hai scelto.
- Un elenco di risposte è contrassegnato da lettere (A, B, C…). Una scheda con due o più domande le pone una alla volta: rispondi e tocca **Avanti**, oppure **Salta**; l’ultimo passaggio ha il pulsante proprio della scheda.
- Una scheda a cui hai risposto resta nel thread, attenuata e segnata come **Inviato**.
- Un bot mostra una scheda alla volta e aspetta la tua risposta prima di proseguire.
- Il pulsante di invio di un modulo può restare disattivato finché i campi richiesti non sono compilati correttamente, come un nome o un’email valida. Passaci sopra con il puntatore o tienilo premuto per vedere cosa manca.
- Una scheda può mostrare una mappa, oppure riprodurre un video o un audio con un pulsante di riproduzione.
- I bot non chiedono password o chiavi in una scheda, perché ciò che invii resta nella chat. Le chiedono invece con una scheda protetta che salva il valore tra i tuoi segreti.
- I link in una scheda si aprono nel browser, e solo per gli indirizzi web.
- Se una scheda non può essere disegnata, vedi “Impossibile mostrare questa parte della risposta.”

Le schede usano il protocollo aperto A2UI e sono disegnate in modo nativo dall’app, con il suo tema. Mostrare una scheda non richiede mai la tua approvazione.

## Usa una competenza con /

Per essere sicuro che un bot segua una determinata competenza, allegala al tuo messaggio.

1. Digita `/` in un campo del messaggio vuoto. Le competenze attive del bot compaiono in **Allega una competenza**.
2. Continua a scrivere per filtrare, poi scegli una competenza. Compare come chip sopra il campo.
3. Scrivi il tuo messaggio e invia.

Il bot carica le istruzioni della competenza prima di iniziare. Puoi allegare fino a cinque competenze a un messaggio. Vedi [Competenze](/guide/skills).

## Modifica e invia di nuovo

Puoi cambiare un messaggio che hai inviato e rieseguire la conversazione da quel punto.

1. Tieni premuto il tuo messaggio (o fai clic con il tasto destro con il mouse) e scegli **Modifica**.
2. Cambia il testo e invia. Il bot risponde alla nuova versione.

La versione originale e le sue risposte vengono conservate. I messaggi con più di una versione mostrano delle frecce (**Versione precedente**, **Versione successiva**) per passare dall’una all’altra. Allegati e competenze dell’originale vengono mantenuti. Al modello arriva solo la versione mostrata.

La modifica funziona sui tuoi messaggi nelle chat con un solo bot, e non mentre un’esecuzione è in corso.

## Azioni sui messaggi

Con il mouse, passa sopra un messaggio per vedere le sue azioni in una piccola barra sotto di esso. Il clic destro le aggiunge al menu del testo. Su uno schermo touch, tieni premuto un messaggio: la nuvoletta si rimpicciolisce un po’ mentre tieni premuto, poi si apre il menu.

| Azione | Cosa fa |
| --- | --- |
| **Copia** | Copia il testo. |
| **Modifica** | Solo i tuoi messaggi; vedi sopra. |
| **Leggi ad alta voce** | Legge una risposta con la voce del bot. Vedi [Voce e chiamate](/guide/voice). |
| **Seleziona testo** | Apre il testo così puoi selezionarne una parte (solo dal menu). |
| **Condividi** | Apre il pannello di condivisione del sistema. |
| **Rigenera** | Sulla risposta di un bot: pone di nuovo la stessa domanda. La vecchia risposta resta a una freccia di distanza, come per una modifica. Solo nelle chat con un solo bot. |
| **Elimina messaggio** | Rimuove un messaggio per tutti nella chat. I messaggi intorno restano. |

Rigenera ed Elimina messaggio sono nascosti mentre il bot lavora. Puoi eliminare i tuoi messaggi; la persona che ha avviato la chat e chi gestisce il bot possono eliminare qualsiasi messaggio della chat.

## Quando sono stati inviati i messaggi

La chat mette una piccola etichetta dove cambia il giorno (“Oggi · 15:42”, “Ieri · 9:05”, “lun 16 nov · 8:15”) e, nello stesso giorno, l’ora dopo una pausa di un’ora o più. L’ora di un singolo messaggio è nel suo menu: in alto quando lo tieni premuto, oppure alla fine della barra che compare passandoci sopra con il mouse (passa sopra l’ora per la data completa). I lettori di schermo leggono l’ora dopo ogni messaggio.

## Reazioni

Reagisci a qualsiasi messaggio, tuo o del bot, con un’emoji:

- **Touch:** tieni premuto un messaggio e tocca una tra 👍 ❤️ 😂 😮 😢 👎 in cima al menu, oppure **+** per qualsiasi emoji. Tocca due volte un messaggio per inviare ❤️.
- **Mouse:** passa sopra un messaggio e fai clic sulla faccina nella sua barra, oppure fai clic con il tasto destro e scegli **Reagisci**.

Ogni emoji compare come chip sotto il messaggio con il numero di persone che hanno reagito; la tua è evidenziata con un bordo. Tocca un chip per aggiungere quella reazione, o tocca la tua per toglierla. Tieni premuto un chip (clic destro con il mouse) per vedere chi ha reagito, con una scheda per ogni emoji; tocca lì la tua riga per togliere la tua.

Hai una reazione per messaggio: scegliere un’altra emoji la sostituisce. Tutti nella chat vedono le reazioni in tempo reale, su ogni dispositivo. Le reazioni non inviano notifiche.

**Il bot le vede.** Una reazione non avvia mai un’esecuzione; la prossima volta che il bot lavora in quella chat, la sua cronologia annota le reazioni ai messaggi precedenti. Un 👍 o un ❤️ gli dice che una risposta è andata bene; un 👎 o un 😢 conta come una correzione, e su una risposta che ha usato una competenza può portare il bot a proporne una versione migliore (vedi [Competenze](/guide/skills)).

**Anche il bot reagisce, ogni tanto.** Quando il tuo messaggio esprime un’emozione (una bella notizia, una battuta, qualcosa di gentile, qualcosa di difficile), il bot può metterci un’emoji e scrivere comunque la sua risposta. Sceglie l’emoji più adatta, non solo una delle sei rapide. Un messaggio che non richiede risposta, come “grazie”, può ricevere solo un 👍. La maggior parte dei messaggi non riceve reazioni: dopo aver reagito a uno dei tuoi messaggi, il bot lascia stare i tre successivi. Di’ al bot di smettere di reagire e smette, e se lo ricorda nelle chat successive. Nelle chat arrivate da un’app di chat, la reazione del bot compare anche lì (vedi [App di chat](/guide/chat-apps#reactions)).

## Trova in una chat

Apri il menu **Altro** (**…**) e scegli **Trova nella chat**, oppure premi **Cmd+F** (macOS) o **Ctrl+F**. Scrivi per vedere i risultati e scorrerli uno per uno. La ricerca riguarda i messaggi caricati finora; scorri verso l’alto per caricare quelli più vecchi.

## Elimina una chat

1. Nella chat, apri il menu **Altro** (**…**) e scegli **Elimina chat**. Puoi eliminare una chat anche da **Argomenti**: usa il menu sulla sua riga. Se elimini Generale, il tuo argomento più recente diventa Generale.
2. Se il bot ha creato qualcosa in questa chat, la conferma lo conta e propone **Elimina anche gli N elementi creati qui**. È disattivato a meno che tu non lo spunti.
3. Conferma.

I messaggi, le foto e i file della chat vengono eliminati per tutti quelli che possono vederla. I registri di utilizzo restano, e ciò che il bot ha memorizzato dalla chat resta nella sua memoria. Una chat eliminata con un solo bot riparte da zero; una chat di gruppo eliminata ti riporta alle tue chat. Non puoi eliminare una chat mentre il bot ci sta lavorando.

Puoi eliminare le chat che hai avviato. Chi gestisce un bot può eliminare qualsiasi chat con esso. Per cancellare tutto in una volta, apri il profilo del bot e scegli **Elimina tutte le chat**; le chat di gruppo e quelle in cui il bot è occupato vengono lasciate stare. Per rimuovere invece un singolo messaggio, usa **Elimina messaggio** (vedi [Azioni sui messaggi](#message-actions)).

## Esporta o condividi una chat

Per ora funzionano tramite l’[API](/develop/api); l’app non ha ancora un pulsante per queste azioni.

- **Esporta:** `GET /v1/conversations/{id}/export` scarica la chat in Markdown, o in JSON con `?format=json`. Ogni messaggio ha l’autore, l’ora, il testo e i nomi dei file allegati. Contiene solo la versione della chat mostrata, e solo ciò che puoi vedere.
- **Link di sola lettura:** `POST /v1/conversations/{id}/share` con `{"public": true}` restituisce un link che mostra la chat in sola lettura a chiunque lo abbia. Gli allegati sono elencati per nome, non condivisi. Condividere di nuovo genera un nuovo link e disattiva quello vecchio; `{"public": false}` interrompe la condivisione.

Solo la persona che ha avviato la chat e chi gestisce il bot possono condividerla. Una chat privata che contiene dati personali dei tuoi dispositivi non può essere condivisa.

## Routine nella tua chat

Quando in chat chiedi a un bot di fare qualcosa più tardi (“ricordamelo tra un’ora”, “ogni giorno feriale alle 9”), crea una routine senza chiedertelo prima. I risultati della routine tornano nella stessa chat, con una notifica. Nel thread, un’esecuzione avviata da una routine compare come **Routine “…” eseguita** invece che come un tuo messaggio.

Le routine create nelle Impostazioni, e i riepiloghi mattutini, vengono pubblicati nella tua chat **Generale** con quel bot. Vedi [Routine](/guide/routines).

## Ricerca

La ricerca trova messaggi, chat, ricordi, competenze, routine, ticket e file in tutto lo spazio di lavoro.

- **Desktop e web:** premi **Cmd+K** (macOS) o **Ctrl+K**, oppure usa il pulsante di ricerca nella barra laterale.
- **Telefoni:** il pulsante di ricerca nell’intestazione di **Chat**, accanto a **+**.

Prima che tu scriva, la ricerca suggerisce dove andare: le ricerche **Recenti** (conservate su questo dispositivo), **Riprendi da dove eri** con i bot con cui hai parlato per ultimi, **In attesa** quando qualcosa ti aspetta, e **Vai a** per Domanda rapida, Attività, Competenze e Impostazioni.

Dalla prima lettera, i bot e i luoghi corrispondenti compaiono in **Risultati migliori**. Da due lettere, si aggiungono i risultati del server, raggruppati per tipo. Tocca un chip sotto il campo (**Tutti**, **Chat**, **Ricordi**, **Competenze**, **Routine**, **Ticket** o **File**) per cercare solo quel tipo; ogni chip mostra quanti risultati ha trovato. Se nulla corrisponde, **Chiedi a … su “…”** avvia una Domanda rapida con il bot con cui hai parlato per ultimo.

I risultati aprono l’elemento stesso: un messaggio apre la sua chat già scorsa fino a lui, un ricordo apre il suo editor, una routine viene evidenziata nel suo elenco, un ticket apre il suo pannello e i file si aprono nell’anteprima. Su un tablet o un computer, usa i tasti freccia e **Invio** per aprire un risultato, ed **Esc** per cancellare o chiudere. La ricerca riguarda solo i bot e le chat che puoi vedere.

La ricerca dei file guarda nomi e contenuti in `~/workspace` su un massimo di tre computer attivi. I computer in sospensione non vengono risvegliati per una ricerca; avviane uno per includere i suoi file. Con la crittografia a riposo attiva, la ricerca trova titoli e significato, non le parole esatte nel testo cifrato. Vedi [Privacy e sicurezza](/guide/privacy).

## Scorciatoie

| Scorciatoia | Dove | Cosa fa |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | App desktop e web | Apre la ricerca. |
| **Cmd+F** / **Ctrl+F** | In una chat, app desktop e web | Trova nella chat. |
| **Cmd+V** / **Ctrl+V** | In una chat, app desktop e web | Allega un’immagine dagli appunti. |
| **Cmd+Maiusc+K** / **Ctrl+Maiusc+K** | App desktop, ovunque sul computer | Apre **Domanda rapida**: una richiesta veloce che avvia una nuova chat con il bot che scegli. |
| **Chiedi a un bot**, **Esegui una routine**, **Cosa è in attesa** | Siri, Spotlight e Comandi su iOS 16 e macOS 13 o successivi. Invia, Bozza, Cerca e Apri una chat richiedono iOS 27 o macOS 27. | Vedi [Siri](#siri). |
| **Domanda rapida**, **Chiedi a …**, **Esegui …** | Tieni premuta l’icona dell’app su Android | Domanda rapida, chiedi a uno dei tuoi primi due bot o esegui la tua prima routine. |

## Siri

**In arrivo con il prossimo aggiornamento dell’app.** Le app negli store non hanno ancora queste azioni di Siri.

Su un iPhone o un Mac, di’ “Chiedi a Casama”, “Esegui una routine in Casama” o “Cosa mi aspetta in Casama”, oppure usa le stesse azioni in Comandi e Spotlight. Siri ti chiede prima di sbloccare.

Su un iPhone, Siri richiede che l’app **Comandi** di Apple sia installata. Se l’hai eliminata, Siri non conosce le azioni di Casama: reinstallala dall’App Store. La prima volta, iOS chiede “Attivare i comandi di Casama con Siri?”: tocca **Attiva**.

- **Chiedi a un bot** avvia una nuova chat con il bot che nomini, o con quello con cui hai parlato per ultimo (Siri dice quale ha risposto), e legge la risposta senza aprire l’app. Una risposta che richiede più tempo va avanti: Siri dice che il bot sta ancora lavorando e ricevi una notifica quando ha finito.
- Con il nuovo Siri chiedere richiede due passaggi: di’ “Chiedi a Casama”, aspetta che Siri ti chieda cosa vuoi chiedere, poi fai la tua domanda. Se dici tutto d’un fiato, Siri spesso risponde da solo o usa un’altra app (per “mandami un’email …”, Mail).
- **Esegui una routine** la avvia subito; il risultato arriva come quando viene eseguita da sola.
- **Cosa è in attesa** dice quante richieste, prese di controllo e suggerimenti ti aspettano.
- Se il bot ha prima bisogno del tuo OK, Siri te lo dice: rispondi nell’app.
- Con il blocco app o **Nascondi testo risposta** attivi, Siri non legge le risposte ad alta voce. Vedi [Privacy](/guide/privacy#siri-and-spotlight).

Su iOS 27 e macOS 27, Siri usa con Casama anche le azioni di Apple per messaggi e ricerca:

- **Invia un messaggio**: di’ “Di’ a Milo in Casama di controllare il meteo” (usa il nome di qualsiasi bot). Siri mostra un’anteprima con le tue parole, **Annulla** e **Invia**. Dopo **Invia**, Siri dice che è stato inviato. Avvia una nuova chat con quel bot. La risposta arriva nell’app e come notifica; Siri non la aspetta. La voce invia solo testo: aggiungi foto, file, luoghi e invii programmati nell’app.
- **Prepara una bozza**: di’ “Prepara un messaggio per Milo in Casama che dice …”. Siri mostra la stessa anteprima. Su iOS 27, Siri lo invia quando tocchi **Invia**.
- **Cerca**: di’ “Cerca fatture in Casama” per aprire la ricerca di Casama con quelle parole.
- **Apri una chat**: Siri può aprire una delle tue chat in base al titolo.
- Per trovare un bot per nome, Siri usa i nomi che Casama inserisce in Spotlight. Quindi per inviare a voce serve **Mostra in Spotlight e Siri** attivo e il blocco app disattivato. Con il blocco app attivo, nulla viene condiviso con Spotlight o Siri, e Siri non può trovare i tuoi bot per nome: potrebbe scegliere un contatto con un nome simile e dire che qualcosa è andato storto.

Su iOS 18 e macOS 15 o successivi, i tuoi bot, le routine e i titoli delle chat compaiono in Spotlight. Su iOS 27 e macOS 27, ogni bot e ogni chat compare una sola volta. Toccando un bot si apre la sua chat, toccando una routine si apre la schermata **Routine** del suo bot, e toccando il titolo di una chat si apre quella chat. **Impostazioni → Privacy → Mostra in Spotlight e Siri** disattiva questa funzione.

## Offline

Le app per dispositivi mobili e desktop conservano una copia di ciò che ti hanno mostrato: i tuoi spazi di lavoro, i tuoi bot e gli ultimi 100 messaggi di ogni chat che hai aperto. Le chat si aprono subito da questa copia e si aggiornano dal server.

Quando sei offline, l’app si apre comunque e resti connesso. I bot e i messaggi salvati restano visibili, e la chat mostra **Offline. Messaggi salvati.** con **Riprova**. Le schede interattive non vengono salvate. La copia viene eliminata quando esci.

## Limiti

- L’app web non conserva una copia offline, solo le tue bozze non inviate.
- Modifica e invia di nuovo, e Rigenera, funzionano solo nelle chat con un solo bot. Nelle chat di gruppo, i messaggi restano su un’unica linea.
- Condividere file in Casama da un’altra app passa i file su Android. Su iOS passa solo il testo.
- L’esportazione e i link di sola lettura non sono ancora nell’app; usa l’API.
- Le competenze che scegli con `/` non vengono incluse in un messaggio che invii mentre il bot sta lavorando.
- Le reazioni non compaiono nella ricerca, nelle esportazioni né nei link di sola lettura.
- Un riassunto della conversazione creato prima di una modifica (le chat lunghe vengono riassunte man mano che crescono) può citare ancora l’altra versione.
- Le frasi per Siri richiedono iOS 16 o macOS 13; i sistemi precedenti non le offrono. Spotlight richiede iOS 18 o macOS 15.
- **Chiedi a un bot** e **Invia un messaggio** di Siri avviano ogni volta una nuova chat; non possono ancora continuare una chat esistente.
- Siri aspetta circa 20 secondi una risposta a **Chiedi a un bot**; quelle più lunghe arrivano come notifica.

## Argomenti correlati

- [Bot e modelli](/guide/bots)
- [Chat di gruppo](/guide/group-chats)
- [Competenze](/guide/skills)
- [Routine](/guide/routines)
- [Autonomia e approvazioni](/guide/autonomy)
