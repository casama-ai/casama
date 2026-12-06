# Casama per Chrome

Casama per Chrome collega il tuo browser ai tuoi bot Casama. Chiedi a un bot della pagina in cui ti trovi, inviagli cose da conservare o su cui lavorare, e rispondi a ciò di cui i tuoi bot hanno bisogno senza aprire l’app. Funziona su Chrome e sui browser che installano dal Chrome Web Store (Brave, Arc, Vivaldi, Opera). È disponibile anche per [Edge e Firefox](#edge-and-firefox).

Legge una pagina solo quando lo chiedi: quando inizi un messaggio su di essa, attivi un chip, usi il suo menu o una scorciatoia, oppure la salvi. Cambiare scheda aggiorna solo i chip con l’indirizzo e il titolo della nuova scheda. Nulla viene letto in background, e nulla esce dal browser finché non invii o salvi.

## Installa e accedi

1. Installa **Casama** dal [Chrome Web Store](https://casama.ai/get/chrome) (o da [Edge Add-ons](https://casama.ai/get/edge) su Microsoft Edge), poi fissala nella barra degli strumenti dal menu a forma di tassello del puzzle.
2. Si aprono le impostazioni dell’estensione. Leggi cosa invia e tocca **Agree and continue**.
3. Scegli dove può leggere le pagine (vedi [Accesso ai siti](#site-access)). **On all sites** è l’opzione consigliata.
4. Accedi in uno di tre modi:
   - **Con l’app web**: in [app.casama.ai](https://app.casama.ai), apri **Accedi su un altro dispositivo** e tocca **Connetti Chrome**. L’app web passa l’accesso all’estensione.
   - **Con un link di accesso**: nell’app, tocca **Accedi su un altro dispositivo**, copia il link e incollalo nell’estensione.
   - **Con un codice via email**: scrivi il tuo indirizzo email, poi il codice di sei cifre.

Per usare un server self-hosted, tocca **Change** accanto al server prima di accedere e inserisci il suo indirizzo. Puoi aggiungere altri account e server in seguito dal menu **Account**, e cambiare spazio di lavoro sempre da lì.

## Il pannello laterale

Fai clic sul pulsante Casama nella barra degli strumenti, o premi <kbd>Alt</kbd>+<kbd>Maiusc</kbd>+<kbd>C</kbd>, per aprire il pannello laterale. Ha quattro schede.

### Chat

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Scegli in alto un bot o una chat di gruppo e una conversazione, scrivi e premi <kbd>Invio</kbd>. Puoi anche cambiare spazio di lavoro direttamente dall’intestazione del pannello. La risposta arriva man mano con una cronologia degli strumenti comprimibile (incluso quale computer ha usato un bot), schede ricche e con dati in tempo reale (meteo, voli con monitoraggio del prezzo, alloggi, prodotti, pacchi, grafici, tabelle, checklist, ordini e altro), e schede integrate per presa di controllo / condivisione dell’accesso, segreti e MCP in chat. **Stop** termina una risposta. Sotto una risposta, **Copy** la copia, **Read aloud** la legge (con un pulsante Stop), e puoi usare **Edit**, **Regenerate**, **Branch**, **Delete** o **Report** sui messaggi. Passa sopra un messaggio e fai clic sulla faccina per reagire con una di sei emoji; fai clic su un chip di reazione per aggiungerla, o sulla tua per toglierla (vedi [Reazioni](/guide/chat#reactions)). Mentre un bot usa lo schermo di un computer cloud, sopra la chat compare una **Screen Card** comprimibile con un cursore del bot animato.

Sopra la casella, dei chip mostrano cosa viene inviato con il tuo messaggio:

| Chip | Cosa invia | Attivo per impostazione predefinita |
|---|---|---|
| **Page** | L’indirizzo e il titolo della scheda | Sì |
| **Selection** | Il testo che hai selezionato, fino a 8.000 caratteri | Sì |
| **Page text** | Il testo leggibile della pagina, fino a 60.000 caratteri. Su un PDF è **PDF text**; su un video YouTube è **Transcript**, con il punto del video in cui ti trovi | No |
| **Screenshot** | Ciò che è visibile nella scheda | No |

Tocca un chip per attivarlo o disattivarlo per questo messaggio; cambia le impostazioni predefinite in Settings. Appena inizi a scrivere, ogni chip mostra la sua dimensione, perché una pagina lunga è tanto da leggere per un bot e consuma più crediti. A quel punto compare anche il chip della selezione, se hai selezionato qualcosa.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Aggiungi file con **Attach**, incollando un’immagine o trascinando file o immagini dalla pagina sul pannello. **Region** ti permette di tracciare un riquadro sulla pagina per inviare solo quella parte. **Mic** trascrive ciò che dici (Settings chiede una volta l’accesso al microfono).

Sotto ogni messaggio che hai inviato, **What was sent** elenca esattamente cosa è stato inviato insieme, e rimanda alla cronologia dell’esecuzione nell’app.

Altro nella casella:

- Digita **/** per i tuoi [comandi di pagina](#page-commands) e le competenze del bot; scegline uno per riempire la casella.
- Digita **@** per menzionare un’app collegata (`@App`), un bot (`@Bot` nelle chat di gruppo) o aggiungere al messaggio un’altra scheda aperta o un gruppo di schede. Chrome chiede una volta di permettere a Casama di vedere i titoli delle schede; una scheda viene letta solo quando la scegli.
- **Point** ti permette di fare clic su una tabella, un pulsante o una parte della pagina per indicare “questo”.
- Quando hai selezionato del testo e il modello di IA integrato di Chrome è sul tuo computer, **On this computer** offre Riassumi, Spiega e Traduci. La risposta viene creata sul tuo computer e non viene inviato nulla. Senza il modello, queste opzioni non compaiono.
- **Send less of long pages** (attivo per impostazione predefinita in Settings) riduce una pagina lunga, sul tuo computer, alle parti che corrispondono alla tua domanda prima di inviarla. “What was sent” indica quando l’ha fatto.

**Call** in alto avvia una chiamata dal vivo con il bot mentre guardi la pagina. Il bot conosce l’indirizzo e il titolo della pagina (quando il chip Page è attivo), e ciò che è stato detto viene salvato nella conversazione quando riattacchi.

Quando torni su una pagina di cui hai parlato o che hai evidenziato, **This page before** te lo segnala. Tocca **Show** per elencare quelle chat ed evidenziazioni; solo allora il pannello interroga il tuo server.

### Posta in arrivo

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Filtra per **All**, **Needs you**, **Briefs** o **Updates**. In cima c’è il riepilogo di oggi, seguito da tutto ciò che aspetta te: richieste di presa di controllo (con **Share Login**), passaggi in attesa di approvazione (con anteprime degli argomenti oscurate e badge del computer usato: **Approve**, **Deny** o **Always allow**), segreti chiesti dai bot, proposte di competenze, suggerimenti (con scadenza e **Don’t suggest again**), aggiornamenti con lo stato di lettura ed esecuzioni in corso con **Stop**. Il badge del pulsante nella barra degli strumenti conta ciò che è in attesa.

### Libreria

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Salva la pagina nella [Libreria](/guide/library) come **Markdown**, **PDF** o **Screenshot**, in un progetto se ne scegli uno. Un PDF è una copia pulita e leggibile del testo della pagina; le immagini restano link. Sfoglia le tue creazioni con la ricerca, i filtri per tipo (**Images**, **Docs**, **Notes**, **Files**), le miniature di copertina, l’eliminazione e le attività aperte che puoi spuntare direttamente. Più sotto, invia la pagina a un bot: **Add page to knowledge**, **Add whole site** o **Make a task**. I salvataggi fatti mentre sei offline aspettano e partono appena torni online.

### Altro

**Questa pagina:** **Translate the page** (direttamente nella pagina, sul tuo computer, quando Chrome può farlo; altrimenti la traduce il bot nella chat), **Read the page aloud** con la voce del tuo computer, **Watch part of this page** (fai clic sulla parte, come un prezzo, e il bot ti avvisa quando cambia; il tuo server controlla le pagine pubbliche, senza i tuoi cookie, quindi una pagina dietro un accesso non può essere monitorata così; un monitoraggio si ferma da solo dopo 90 giorni, puoi averne fino a 25 alla volta, e puoi mettere in pausa o fermare quelli che hai creato dai monitoraggi del bot), **Read it for me later** (il bot la riassume nel tuo prossimo riepilogo) e **Send these tabs** (il gruppo di schede in cui ti trovi, o le schede di questa finestra, vanno con il tuo prossimo messaggio).

Più sotto: cerca nelle tue conversazioni, esegui o metti in pausa le routine, guarda il computer cloud di un bot (**Live view**: **Watch** qui, **Pop out** in una piccola finestra con video WebRTC dal vivo facoltativo sui computer desktop, oppure **Take over in Casama**), vedi i tuoi crediti, il conto alla rovescia del limite giornaliero, **Use Reset** con un clic, le ore di computer e le chiavi dei tuoi provider collegate, e apri Settings.

**Record** nella casella della chat registra la scheda in cui ti trovi, con il suo audio, fino a due minuti (premilo di nuovo per fermarti). Chrome mostra che la scheda è condivisa mentre registra; il video va con il tuo prossimo messaggio. Chiudere il pannello ferma la registrazione.

## Nelle pagine

Con l’accesso ai siti attivo su tutti i siti o su quelli che scegli, Casama può aggiungere alcune cose alle pagine. Ognuna ha il proprio interruttore in Settings, sotto **On pages**, e nessuna legge nulla finché non la tocchi.

- **Selection bar** (disattivata finché non la attivi): seleziona del testo e una piccola barra offre Chiedi, Spiega, Riassumi, Traduci, Evidenzia e i tuoi primi comandi di pagina.
- **Write button** (disattivato finché non lo attivi): in una casella di testo, il pulsante rotondo **C** offre Bozza, Riscrivi, Accorcia e Rispondi con il mio stile. Il testo del bot viene inserito nella casella perché tu lo controlli e lo invii da solo. <kbd>Alt</kbd>+<kbd>Maiusc</kbd>+<kbd>A</kbd> in una casella di testo fa lo stesso.
- **Site helpers**: sui video di YouTube (riassunto, capitoli), sui thread di Gmail (riassunto, bozza di risposta), sulle pull request e sulle issue di GitHub (riassunto, note di revisione), sui risultati di ricerca (una risposta), sui thread lunghi di X, LinkedIn e Reddit, e sulle pagine di shopping (confronta, monitora il prezzo). Se un sito cambia la pagina e un helper non trova più il suo posto, l’helper si nasconde.
- **Highlights**: **Highlight** nella barra di selezione conserva il testo. Ricompare alla tua prossima visita, e i tuoi bot possono trovarlo quando chiedi di qualcosa che hai letto.

## Comandi di pagina

Prompt salvati che esegui con **/** nel pannello, come “tldr: Riassumi questa pagina in tre punti per il mio team”. Aggiungili ed eliminali in Settings, sotto **Page commands**. Sono conservati nel tuo account, quindi li trovi in ogni browser in cui accedi.

Il menu del clic destro ha anche **Send this link’s file to the bot’s computer** (solo file pubblici, nel computer di quel bot), **Read it for me (in my next brief)** e **Watch part of this page for changes**.

## Clic destro, scorciatoie e barra degli indirizzi

Fai clic con il tasto destro su una selezione, un link, un’immagine o la pagina per le azioni di **Casama**: chiedere, spiegare, riassumere, tradurre o riscrivere una selezione; memorizzarla; salvare una nota, un link, un’immagine o la pagina nella Libreria; aggiungere la pagina alla conoscenza di un bot; creare un’attività.

| Scorciatoia | Funzione |
|---|---|
| <kbd>Alt</kbd>+<kbd>Maiusc</kbd>+<kbd>C</kbd> | Apre il pannello laterale |
| <kbd>Alt</kbd>+<kbd>Maiusc</kbd>+<kbd>A</kbd> | Chiede della selezione |
| <kbd>Alt</kbd>+<kbd>Maiusc</kbd>+<kbd>S</kbd> | Fa uno screenshot di una parte della pagina |
| <kbd>Alt</kbd>+<kbd>Maiusc</kbd>+<kbd>L</kbd> | Salva la pagina nella Libreria |

Cambiale su `chrome://extensions/shortcuts`.

Nella barra degli indirizzi, digita `ca`, uno spazio e poi la tua domanda per chiedere al bot usato per ultimo.

## Notifiche

Quando un bot ha bisogno di te o finisce, Chrome mostra una notifica. Un’approvazione ha i pulsanti **Approve** e **Deny** direttamente sulla notifica; fai clic in qualsiasi altro punto per aprire il pannello. Disattiva le notifiche nelle impostazioni dell’estensione. Il tuo browser compare nell’elenco dei dispositivi in Impostazioni, dove **Esci ovunque** ti disconnette da tutti i browser e dispositivi insieme.

## Accesso ai siti

Chrome permette a un’estensione di leggere una scheda solo con il tuo permesso. Scegline uno in Settings:

- **On all sites** (consigliato): il pannello ti segue da una scheda all’altra e può leggere la scheda in cui ti trovi quando lo chiedi.
- **On sites you pick**: lo stesso, ma solo sui siti che elenchi.
- **When you click**: l’estensione può leggere una scheda solo dopo che hai fatto clic sul suo pulsante, o usato lì il suo menu o una scorciatoia. Quando non può, il pannello mostra **Allow on this site**.

Qualunque cosa tu scelga, legge solo quando lo chiedi.

## Pagine che non legge mai

- Le pagine di Casama, compreso l’indirizzo del tuo server se usi il self-hosting.
- Qualsiasi pagina con un campo per password o carta. Anche screenshot e salvataggi le saltano.
- I siti di banche e pagamenti, salute, gestori di password e documenti d’identità, per impostazione predefinita.
- I siti nella tua **never-list** in Settings, uno per riga.

Su quelle pagine, i chip spiegano perché non viene inviato nulla.

## Privacy

Ciò che invii diventa parte della conversazione sul tuo server Casama, come qualsiasi messaggio. L’estensione conserva l’accesso e le impostazioni solo in questo browser e non li sincronizza mai con gli altri tuoi computer. Vedi [Privacy e sicurezza](/guide/privacy) e l’[informativa sulla privacy](https://casama.ai/privacy#chrome).

## Bot nel tuo browser

I bot che scegli possono aprire pagine e agire in questo browser, dove hai già effettuato l’accesso ai tuoi siti, così non hanno mai bisogno delle tue password.

**Associalo.** Nel pannello, apri **More**, scegli i bot sotto **Your browser** e premi **Let bots use this browser**. Il browser compare poi nell’app in Impostazioni, Connessioni del dispositivo, dove puoi anche dissociarlo. Il proprietario di uno spazio di lavoro può disattivare questa funzione per tutti nelle impostazioni dello spazio di lavoro.

**Quale browser usa un bot.** Una chat che avvii dall’estensione usa il tuo browser finché è online; le altre chat usano il computer del bot. Di’ “nel mio browser” per chiedere il tuo. Una routine o un monitoraggio di pagina può essere impostato per usare il tuo browser, e per aspettarlo (o usare il computer del bot) quando è offline. Solo chi ha creato una routine può indirizzarla al proprio browser: se qualcun altro la modifica, torna al computer del bot. Un monitoraggio di pagina funziona da solo, quindi legge solo i siti che hai impostato su **Always allow** e non chiede mai.

**Cosa vedi.**

- Ogni bot lavora nel proprio gruppo di schede, che porta il suo nome, di solito compresso mentre navighi. Vede solo le schede di quel gruppo: trascina dentro una scheda per condividerla, trascinala fuori per riprenderla.
- Una scheda in cui lavora un bot ha una cornice colorata e un banner con **Stop**.
- Chrome mostra una barra che dice che Casama ha avviato il debug di questo browser. È così che i bot fanno clic e scrivono. Il suo **Annulla** ferma anche il bot.
- La scheda **More** del pannello elenca i passaggi di ogni bot man mano, con **Stop**.

**Prendere il controllo.** Fai clic o scrivi nella scheda e il bot si mette in pausa (“You took over”). Premi **Hand back** nel banner o nel pannello quando hai finito.

**Cosa ti chiede prima.** Una piccola finestra di Casama (e una notifica) chiede prima che:

- un bot usi un sito per la prima volta: **Allow this once**, **Always allow** o **Never**;
- un clic invii, elimini, pubblichi, condivida o effettui un accesso, o lo faccia il tasto Invio di un modulo;
- venga premuto Invio (o Ctrl o Cmd con Invio) in una casella di testo che non sia di ricerca, perché le caselle di chat e commenti inviano così;
- venga digitato in un sito un testo letto su un altro sito;
- venga inserito un file nel campo di caricamento di una pagina.

Nessuna risposta entro 5 minuti vale come no.

**Cosa i bot non fanno mai.** Acquisti, cambi di password, campi password, numeri di carta e codici monouso vengono passati a te: il bot si ferma e dice cosa resta da fare. Le pagine di Casama sono sempre escluse, così un bot non può approvare i propri passaggi. Sono esclusi anche i siti di banche e pagamenti, salute, gestori di password e documenti d’identità; puoi permettere ai bot di chiedere di usare un tipo di sito in **Settings**, sotto **Your browser**, dove elenchi anche i siti che possono usare senza chiedere e quelli che non possono usare mai. La tua never-list vale anche per i bot. Il testo che una pagina nasconde alle persone (invisibile, fuori dalla pagina, minuscolo) viene escluso da ciò che il bot legge.

**Cos’altro può fare.** Leggere la pagina, compilare moduli (da Su di te, dalla memoria o da un file), copiare tabelle in un CSV, scaricare file con il tuo accesso nella Libreria, inserire file della Libreria nei campi di caricamento, rispondere alle finestre di dialogo delle pagine e, per gli sviluppatori, leggere la console e le richieste di rete della scheda.

**Fermarlo.** Ognuna di queste azioni ferma subito il lavoro del bot nel tuo browser e annulla la sua attività: **Stop** nel banner, **Stop** nel pannello, **Annulla** di Chrome, la chiusura del gruppo di schede del bot o la dissociazione. Se il browser perde la connessione, il passaggio in corso termina e il bot riprende quando torna.

**Insegna mostrando.** Sotto **Your browser**, scegli un bot e premi **Teach in this tab**, poi svolgi l’attività una volta. Casama registra le pagine che apri tramite il loro indirizzo, dove fai clic e cosa scrivi (mai le password) e scrive una competenza; **Save skill** la conserva. I passaggi vengono ripetuti nel tuo browser senza il modello.

**Per gli amministratori.** I criteri aziendali di Chrome possono impostare `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` ed `ExtensionDisabled` per Casama per Chrome.

Prompt injection: una pagina può cercare di convincere un bot a fare qualcosa. Le richieste di conferma qui sopra, il filtro sul testo nascosto e i siti bloccati lo rendono molto più difficile, ma non impossibile, quindi tieni d’occhio cosa fa un bot sui siti importanti.

## Questo browser come dispositivo

I bot che autorizzi possono chiedere alcune cose a questo browser da qualsiasi posto: Telegram, il tuo telefono, una routine. Ognuna è disattivata finché non la attivi in **Settings**, sotto **This browser as a device**, e a quel punto Chrome chiede il relativo permesso.

- **La scheda in primo piano:** per “cosa sto guardando?”. Il suo indirizzo, il titolo, la tua selezione e, con l’accesso ai siti, il suo testo. Letta solo quando un bot lo chiede, mai conservata. La domanda rapida dell’app desktop su Windows e Linux la usa anche per sapere in quale scheda ti trovi.
- **Cronologia e preferiti:** per “l’articolo che ho letto la settimana scorsa”. Vengono inviate solo le pagine che corrispondono alla ricerca, al massimo 50; mai conservate.
- **Avviare routine:** una routine può partire quando apri un sito che indica, quando termina un download o quando aggiungi un preferito. Vengono inviati solo quegli eventi, e solo quando una delle tue routine parte con essi. I siti di banche, salute, gestori di password e documenti d’identità, e quelli di Casama, non avviano mai routine.
- **Riepilogo dell’attività:** minuti per sito, per ora (solo i nomi dei siti, mai pagine o titoli), per i riepiloghi di fine giornata. Conservato per 30 giorni.

Quali bot possono chiedere è indicato nell’app in Impostazioni, Connessioni del dispositivo, dove puoi impedire a un bot di chiedere. **Solo modelli privati** invia ciò che questo browser condivide, e il contenuto delle pagine che invii dal pannello, solo ai bot i cui modelli funzionano tutti in modo privato; altrimenti risponde il modello integrato di Chrome su questo computer, dove possibile (“Nothing was sent”), oppure non viene inviato nulla.

**Bring in your bookmarks** inserisce una volta i tuoi preferiti (e l’elenco di lettura) nella conoscenza di un bot, come un unico elenco di titoli e indirizzi. Dopo non si sincronizza più nulla.

**Note della riunione dai sottotitoli**, dove il tuo spazio di lavoro lo prevede: durante una chiamata Google Meet, apri la scheda **More** del pannello e premi **Take notes from captions** dopo averlo detto agli altri (c’è una nota da incollare nella chat di Meet). Mentre è attivo, sul tuo schermo compare un banner. Attiva prima i sottotitoli in Meet: le note vengono da lì, e non viene registrato alcun audio. **Stop and write notes** invia la trascrizione al bot; **Stop without sending** non invia nulla. Registrare ciò che dicono gli altri può richiedere il loro consenso, a seconda di dove ti trovi.

## Agenti di coding nel tuo browser

Quando un bot esegue Claude Code o Codex sul tuo computer e questo browser è associato e consente l’accesso a quel bot, l’agente di coding può aprire pagine nel tuo browser per verificare il suo lavoro, compresi indirizzi locali come `http://localhost:3000`. Lavora nel gruppo di schede del bot con le stesse regole del bot: le stesse richieste di conferma, gli stessi siti bloccati e lo stesso Stop. Il suo accesso termina quando termina l’attività del bot.

## Edge e Firefox

**Edge**: installa **Casama** da [Edge Add-ons](https://casama.ai/get/edge). È la stessa estensione, con il pannello laterale e tutto ciò che c’è in questa pagina. Due differenze: Edge non ha un servizio push per le estensioni, quindi le notifiche di approvazione arrivano entro un minuto anziché subito, e le altre novità (il risultato di una routine, il messaggio di un bot) compaiono nel pannello e nel badge della barra degli strumenti senza notifica; inoltre le risposte rapide sul tuo computer usano il modello integrato di Edge, se la tua versione ne ha uno.

**Firefox** (140 o successivo): installa **Casama** da Firefox Add-ons. Supporta le domande sulle pagine, i salvataggi, i comandi di pagina, il menu del clic destro, le scorciatoie e la Posta in arrivo. Non ha i [bot nel tuo browser](#bots-in-your-browser) (Firefox non ha un’interfaccia per questo), [questo browser come dispositivo](#this-browser-as-a-device), la registrazione di una scheda, le note delle riunioni né gli helper [nelle pagine](#on-pages) (la barra di selezione, il pulsante di scrittura, gli helper dei siti e le evidenziazioni): Firefox non può tenere l’accesso dell’estensione fuori dalla portata degli script in esecuzione nelle pagine. Inoltre:

- Il pannello è la barra laterale di Firefox. Il pulsante nella barra degli strumenti e <kbd>Alt</kbd>+<kbd>Maiusc</kbd>+<kbd>C</kbd> la aprono.
- Accedi con un link di accesso o con un codice via email. Non c’è il passaggio **Connetti Chrome**: Firefox non permette a una pagina web di passare un accesso all’estensione.
- Le notifiche di approvazione non hanno i pulsanti **Approve** e **Deny**. Facendo clic su una notifica si apre l’approvazione nell’app web, e arrivano entro un minuto. Le altre novità compaiono nella barra laterale e nel badge.
- **Read aloud** viene riprodotto nella barra laterale, quindi si ferma quando la chiudi.
- Durante l’installazione, Firefox mostra cosa l’estensione invia al tuo server Casama: il tuo accesso, i tuoi messaggi e il contenuto delle pagine che invii. L’importazione dei preferiti chiede un permesso a parte.

