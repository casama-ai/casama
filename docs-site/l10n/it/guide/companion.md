# Il tuo computer

L’app desktop di Casama per macOS, Windows e Linux può prestare il tuo computer ai bot che scegli. Possono eseguire comandi e modificare file nelle cartelle che condividi, usare un browser sul tuo computer, usare app desktop e raggiungere i server MCP in esecuzione sul tuo computer. Usala quando un bot ha bisogno dei tuoi file locali, delle tue app o dei tuoi accessi. Il bot mantiene anche il suo [computer](/guide/computers) isolato, e il tuo è un secondo posto in cui può lavorare.

Tutto ciò che un bot fa sul tuo computer è visibile sullo schermo e si può fermare, e nulla è consentito finché non lo attivi.

## Attivalo

1. Nell’app desktop, apri **Impostazioni → Avanzate → Usa questo computer per i bot**.
2. Tocca **Usa questo computer per i bot** per associare questo computer al tuo account. Compare con il suo nome (ad esempio **Olivers iMac**), che puoi cambiare.
3. In **Cosa possono fare i bot**, attiva solo le funzionalità che vuoi (vedi sotto).
4. In **Cartelle condivise**, tocca **Aggiungi una cartella** e scegli ogni cartella che i bot possono raggiungere.
5. In **Bot consentiti**, spunta ogni bot che può usare questo computer.

L’interruttore in alto attiva o disattiva l’intera funzione senza dissociare il computer. Il suo stato indica **Attivo: i bot che consenti possono usare questo computer**, **Connessione…**, **Impossibile raggiungere Casama; nuovo tentativo** o **Disattivato**.

Se consenti un bot, gli presti questo computer. Il bot mantiene il proprio computer, e questo è un secondo posto in cui può anche lavorare. Togliendo la spunta al bot, il tuo computer non è più a sua disposizione. Il computer compare nei tuoi elenchi di computer come **Questo dispositivo**, con il suo sistema (ad esempio `macOS 26.2 · This device`) e ciò che i bot possono usare su di esso.

## Dove lavora un bot

Per ogni bot che consenti, scegli dove lavora per te. Questa impostazione si chiama **Lavora su**:

- **Automatico** (l’impostazione predefinita): il bot sceglie a ogni passaggio. Usa il proprio computer a meno che l’attività non richieda il tuo: i tuoi file e progetti locali, le tue app o i servizi a cui hai effettuato l’accesso sul tuo computer. Navigazione, ricerche, lavori temporanei e tutto ciò che installa restano sul suo computer.
- **Solo il computer del bot**: il tuo computer non viene usato affatto.
- **Solo il mio computer**: tutto avviene sul tuo computer, quindi deve essere acceso. I file che alleghi in chat vanno comunque al computer del bot, e il bot li legge da lì.

Per cambiarla, apri il pannello del computer del bot dalla sua chat. Quando il bot può lavorare sul tuo computer, una barra in cima al pannello mostra il computer che stai guardando e **Lavora su**. Toccala per passare nel pannello dal computer del bot al tuo (ognuno dei tuoi computer mostra se è online). Lo stesso elenco termina con **Lavora su**. Puoi cambiarla anche nel profilo del bot, nella riga **Il tuo computer** sotto **Computer**. Cambiare il computer mostrato nel pannello cambia solo ciò che guardi. È **Lavora su** a decidere dove lavora il bot.

### Vedi dove è avvenuto un passaggio

Nella chat, un passaggio svolto sul tuo computer ha una piccola etichetta con il nome di quel computer. I passaggi sul computer del bot non hanno etichetta. Un’approvazione per qualcosa sul tuo computer indica il computer nel titolo, ad esempio “Esegui un comando sul MacBook Pro di Oliver”.

### Percorsi e copia dei file

Se un bot indica un percorso che si trova nell’altro posto, il passaggio viene rifiutato e al bot viene detto in quale posto si trova il percorso. Poi riprova nel modo giusto. Non devi fare nulla.

Un bot può copiare un file o una cartella tra il suo computer e il tuo, fino a 50 MB (e 500 file per una cartella). Copiare un file dal tuo computer è l’unico modo in cui i tuoi file lasciano il tuo computer tramite uno strumento, quindi chiede prima per i bot impostati su **Chiedi prima di agire**, e per i bot con l’impostazione predefinita dopo che hanno letto contenuti esterni (una pagina web, un’email) in quella chat.

### Quando il tuo computer è spento

Con **Automatico**, il bot continua con il proprio computer e ti dice cosa ha dovuto aspettare. Nulla appare come guasto. Con **Solo il mio computer** ricevi l’avviso “il tuo computer è offline”. Il tuo computer non consuma mai le ore di computer del tuo piano.

### Tienilo sveglio, anche a coperchio chiuso

Per i bot, un computer in sospensione è un computer spento. In **Impostazioni → Usa questo computer per i bot → Tieni sveglio questo computer** scegli:

- **Disattivato** (predefinito): il tuo computer va in sospensione come sempre.
- **Collegato alla corrente**: non va in sospensione da solo finché è collegato alla corrente. Lo schermo può comunque spegnersi. Chiudendo il coperchio, invece, va in sospensione.
- **Coperchio chiuso** (portatili): continua a lavorare anche a coperchio chiuso, finché è collegato alla corrente.

Vale solo finché **Usa questo computer** (o un server Casama su questo computer) è attivo, e solo con l'alimentazione di rete: scollegalo e va in sospensione come al solito. Chiudi Casama e tutto torna normale.

- **Mac:** la prima volta che scegli **Coperchio chiuso**, macOS ti chiede di consentire l'helper di Casama in **Impostazioni di Sistema → Generali → Elementi login**. L'helper disattiva la sospensione solo mentre Casama è in esecuzione, il Mac è collegato alla corrente e non si surriscalda. La versione Mac App Store non può usare il tuo Mac per i bot, quindi non ha questa impostazione.
- **Windows:** Casama modifica i valori del tuo piano di alimentazione con alimentazione collegata (sospensione dopo, ibernazione dopo, azione alla chiusura del coperchio) e ripristina i tuoi valori quando ha finito.
- **Linux:** Casama chiede a systemd di non andare in sospensione, anche alla chiusura del coperchio, finché Casama è in esecuzione.

Tieni un portatile chiuso in un posto dove possa restare fresco, non in una borsa.

### Bot che prima erano sul tuo computer

I bot spostati sul tuo computer prima di questo aggiornamento sono tornati sul proprio computer, su **Automatico**, e sono ancora consentiti sul tuo. Il bot te lo dice una volta nella sua chat. I file che ha creato sul tuo computer sono ancora lì, e i file sul suo computer sono di nuovo raggiungibili.

### Ore di computer

Un bot su **Automatico** avvia il proprio computer quando gliene serve uno, e questo consuma ore di computer (il piano Gratuito ne ha 5 al mese). **Solo il mio computer** lo evita. Su un server self-hosted senza computer cloud, il tuo computer è l’unico posto che il bot ha, quindi si comporta come **Solo il mio computer**.

### Nell’app

Da qualsiasi tuo dispositivo, il pannello del computer mostra **Collegato** oppure **Offline** invece di attivo o in sospensione. Mentre è collegato vedi uno screenshot che si aggiorna ogni 5 secondi, e **File** per le tue cartelle condivise. Lì puoi aprire, riprodurre ed elencare i file da solo, senza un bot; per modificare i file serve comunque un bot che hai consentito. Il pannello offre solo ciò che funziona sul tuo computer, quindi non ci sono vista dal vivo, terminale, punti di ripristino né sospensione. Quando è offline, ti dice di aprire Casama su quel computer e attivare l’impostazione.

Per smettere definitivamente, tocca **Smetti di usare questo computer e scollegalo** in fondo alla schermata.

::: tip
L’app deve essere in esecuzione e online perché i bot raggiungano il tuo computer. Il tuo computer non va mai in sospensione come fa un computer isolato. Quando è offline, un bot su **Automatico** continua con il proprio computer, e un bot su **Solo il mio computer** riceve un errore chiaro.
:::

## Funzionalità

Ogni funzionalità è disattivata finché non la approvi.

| Funzionalità | Cosa possono fare i bot |
| --- | --- |
| **Eseguire comandi (nelle cartelle condivise)** | Eseguire comandi shell. La cartella di lavoro deve trovarsi in una cartella condivisa. |
| **Leggere e modificare file nelle cartelle condivise** | Leggere, scrivere e cercare file, solo nelle cartelle condivise. |
| **Usare un browser (proprio, separato dal tuo)** | Controllare una propria sessione del browser sul tuo computer. Non tocca mai le altre sessioni del tuo browser. Vedi [Navigazione](#browsing). |
| **Usare le app desktop** | Aprire e usare le app sulla tua scrivania. |
| **Strumenti locali (MCP)** | Chiamare i server MCP che aggiungi su questo computer. |
| **Messaggi (iMessage)** | Solo Mac. Leggere e inviare iMessage per un’app di chat iMessage collegata. |

Le azioni ad alto rischio sul tuo computer, come eliminare file fuori dalla cartella di lavoro del bot, chiedono la tua approvazione con **Chiedi prima di agire** e **Chiedi per azioni rischiose**. Vengono eseguite senza chiedere quando il bot è impostato su **Agisci in autonomia**, quando hai toccato **Consenti sempre** per quello strumento, o quando lo spazio di lavoro ha l’[accesso completo](/guide/autonomy#full-access) attivo.

## Navigazione

Per impostazione predefinita un bot naviga sul proprio computer. Il tuo Chrome (Casama per Chrome) non cambia. Il browser separato sul tuo computer, quello dietro **Usare un browser**, viene usato solo quando:

- il bot lo chiede esplicitamente, ad esempio per un sito che blocca il suo computer, oppure
- una pagina è servita solo dal tuo computer (un indirizzo come `localhost:3000`, o uno sulla tua rete di casa) e il bot ha già lavorato sul tuo computer in quella chat, ad esempio dopo aver avviato lì un server di sviluppo.

Con **Solo il mio computer**, tutta la navigazione avviene in quel browser separato sul tuo computer.

## Cartelle condivise

I bot possono raggiungere solo le cartelle che condividi. Percorsi dei file e cartelle di lavoro vengono confrontati con esse, risolvendo i collegamenti simbolici, così un collegamento non può portare un bot fuori da una cartella condivisa. Rimuovi una cartella con la **x** accanto.

## La sovrapposizione e Ferma

Mentre un bot agisce sul tuo computer, una barra resta sopra le tue finestre: “{bot} sta lavorando su questo computer: {action}”. Tocca **Ferma** per annullare subito l’esecuzione di quel bot. Solo le tue chat raggiungono il tuo computer: la chat di un collega con lo stesso bot non lo fa mai. L’icona nell’area di notifica (Windows e Linux) elenca tutti i bot al lavoro, con **Ferma**, **Consenti** e **Nega** (vedi [Windows e Linux: l’area di notifica](/guide/notch#windows-and-linux-the-tray)). Su un Mac, lo mostrano invece il notch e la barra dei menu: vedi [Bot nel notch e nella barra dei menu](/guide/notch).

## Server MCP locali

I bot possono usare i server MCP in esecuzione sul tuo computer, come strumenti per un’app di design o un agente di coding, senza esporli a internet. Token e valori d’ambiente restano sul tuo computer.

1. Attiva **Strumenti locali (MCP)** in **Cosa possono fare i bot**.
2. In **Strumenti locali (MCP)**, tocca **Aggiungi un server MCP locale**.
3. Inserisci un **Nome**, poi scegli come raggiungere il server:
   - **Un comando**: il **Comando** che lo avvia, ad esempio `npx -y @example/mcp-server`. Puoi scegliere una **Cartella di lavoro (facoltativa)** in una cartella condivisa e aggiungere valori in **Ambiente**, uno `KEY=value` per riga.
   - **Un indirizzo**: un **Indirizzo** come `http://127.0.0.1:3845/mcp`, poi il modo in cui effettua l’accesso (vedi sotto).
4. Tocca **Aggiungi un server MCP locale**.

### Accesso a un indirizzo

In **Accesso**, scegli cosa richiede il server:

- **Nessuno**: non richiede nulla.
- **Token**: incolla il token. Viene inviato come `Authorization: Bearer <token>`.
- **Intestazione**: nome e valore di un’intestazione, come `X-API-Key`.
- **Browser**: Casama apre il browser così puoi accedere e approvare, come funzionano T3 Code e molti server in hosting. Casama rinnova l’accesso da solo. Se scade, la riga indica **Richiede l’accesso** e un bot che prova a usare il server mostra una scheda in chat. Tocca **Accedi** sulla riga, o sulla scheda su questo computer.

Token, valori delle intestazioni e accessi restano nell’archivio sicuro dell’app su questo computer. Il tuo spazio di lavoro sa solo quale tipo di accesso usa un server.

### Indirizzi sulla tua rete

Un indirizzo su questo computer (`127.0.0.1`, `localhost`, `::1`) funziona così com’è. Puoi anche aggiungere un server altrove sulla tua rete, come `http://192.168.1.20:8080/mcp`, o un indirizzo `https` ovunque. Il modulo prima ti avvisa: i bot che possono usare questo computer potranno raggiungere quel server attraverso di esso. Il semplice `http` è accettato solo per gli indirizzi della rete locale.

Funzionano anche i server che supportano solo il vecchio trasporto HTTP+SSE (spesso con un indirizzo che termina in `/sse`).

### Aggiungi da altre app

Tocca l’icona di download (**Aggiungi da altre app**) accanto a **Aggiungi** per trovare i server che hai già configurato in T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex o Windsurf. Scegli quelli da aggiungere. Se quelle impostazioni fanno solo riferimento a un valore, come `${GITHUB_TOKEN}`, e questo non è impostato, digitalo tu. I server su internet non sono selezionati di default: di solito funzionano meglio come connessione dello spazio di lavoro. T3 Code viene aggiunto con l’accesso dal browser e, se il suo indirizzo cambia, Casama lo segue.

### Domande da un server

Alcuni server ti chiedono qualcosa a metà di un’attività, ad esempio in quale ambiente eseguire il deploy. La domanda appare come scheda nella chat con il modulo del server. **Invia** la tua risposta oppure **Rifiuta**. La chiamata del bot attende fino a 10 minuti; dopo, o se l’esecuzione si ferma, la domanda si chiude. Può rispondere solo chi ha avviato la chat o un amministratore dello spazio di lavoro. La tua risposta va al server e non viene conservata. Funziona anche per le connessioni MCP ospitate.

Come funziona:

- Un server basato su comando si avvia la prima volta che un bot lo usa e si ferma dopo 10 minuti di inattività.
- I nuovi server vengono collegati ai bot che questo computer consente. Solo tu puoi collegarli ad altri bot.
- Funzionano allo stesso modo su qualunque computer sia impostato il bot.
- Il comando è visibile al tuo spazio di lavoro. I valori d’ambiente sono conservati nell’archivio sicuro dell’app e non lasciano mai il tuo computer.
- Per impostazione predefinita una chiamata può durare fino a 30 minuti e resta attiva finché il server segnala l’avanzamento. L’avanzamento appare nella cronologia del bot, e annullare l’esecuzione annulla la chiamata.
- Se il tuo computer è offline, il bot riceve un errore chiaro e il server resta connesso per la volta successiva.
- I bot possono usare i server MCP locali da qualsiasi dispositivo, compresi telefoni e web, mentre questo computer è online. Aggiungerne uno funziona solo nell’app desktop.

Per i server MCP ospitati e per collegare app di IA a Casama, vedi [MCP](/guide/mcp).

## Agenti di coding

La sezione **Agenti di coding** elenca gli agenti di coding che l’app trova su questo computer: Claude Code (`claude`), Codex (`codex`), l’agente da riga di comando di Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) e tutti gli altri nell’elenco di Casama, che arriva dal server, quindi i nuovi agenti compaiono senza aggiornare l’app. I bot possono affidare loro attività di coding, e lavorano con i tuoi accessi nelle tue cartelle condivise.

Gli agenti di coding funzionano come comandi, quindi richiedono **Esegui comandi** attivo. Se è disattivato, tocca **Attiva** in questa sezione. Un agente con **Consenti** accanto non è ancora stato eseguito su questo computer: toccalo una volta e i bot potranno affidargli attività.

**Aggiungi il tuo** aggiunge un agente che Casama non elenca: un nome, il comando con `{task}`, come leggere la sua risposta e un limite di tempo, con un **Testa** che gli chiede di rispondere “pong”. I tuoi agenti mostrano l’etichetta **Tuo**, funzionano solo su questo computer e solo per te, e nessun altro nello spazio di lavoro può vederli o modificarli. Vedi [Agenti di coding](/guide/coding-agents).

## Contesto del desktop in Domanda rapida

Premi Cmd+Maiusc+K su macOS o Ctrl+Maiusc+K su Windows e Linux per aprire **Domanda rapida** da qualsiasi punto. Subito prima che la finestra di Casama passi in primo piano, l’app legge cosa stavi guardando:

- l’app e il titolo della finestra in primo piano,
- il testo che avevi selezionato (**Testo selezionato**),
- il titolo e l’indirizzo della scheda del browser corrente.

Ogni parte appare come un chip che puoi disattivare prima di inviare. Le parti che tieni vengono aggiunte dopo il tuo messaggio. Tocca **Aggiungi uno screenshot** per includere un’immagine del tuo schermo; la finestra di Casama si fa da parte mentre viene acquisita, e l’immagine viene caricata sul computer del bot come un allegato della chat.

Il contesto viene letto solo quando premi la scorciatoia e usato una volta. Strumenti o permessi mancanti significano meno contesto, non un errore.

| Piattaforma | Da dove legge |
| --- | --- |
| macOS | System Events per l’app e la finestra, la selezione di Accessibilità, e Chrome, Arc, Brave, Edge, Vivaldi, Opera o Safari per la scheda |
| Windows | La finestra in primo piano, e UI Automation per la selezione |
| Linux | `xdotool` e la selezione primaria |

Su macOS, la selezione e il titolo della finestra richiedono il permesso Accessibilità, la scheda del browser richiede il permesso di controllare il browser (Automazione), e gli screenshot richiedono il permesso Registrazione schermo.

## Attivare i permessi

Quando un bot ha bisogno di un permesso che non hai attivato, come Accessibilità o Registrazione schermo su un Mac, mostra una scheda nella chat con un pulsante per ciascuno. Tocca un pulsante e Casama mostra la richiesta del sistema, oppure apre la pagina esatta in Impostazioni di Sistema con l’interruttore. L’interruttore lo attivi sempre tu; niente può attivare un permesso al posto tuo. Ogni riga passa ad Attivo appena il computer rileva la modifica. Registrazione schermo ha effetto dopo il riavvio di Casama, quindi la sua riga offre un pulsante Riavvia. Quando tutto è attivo, Continua dice al bot di proseguire.

La scheda funziona da qualunque tuo dispositivo: toccala sul telefono e la pagina si apre sul tuo Mac. Non ora impedisce a quel bot di chiedere lo stesso permesso su quel computer per un giorno. Puoi vedere e modificare ogni permesso del dispositivo che stai usando in Impostazioni → Permessi.

## Cercare file sul tuo computer

Quando un bot lavora sul tuo computer, può cercare file, solo all’interno delle tue cartelle condivise. Usa Spotlight su macOS, l’indice di Windows Search su Windows e `locate` (o `find`) su Linux. I risultati vengono filtrati di nuovo sul server in base alle tue cartelle condivise prima che il bot li veda.

## Cartelle monitorate e attività

Due funzioni correlate si trovano in **Impostazioni → Avanzate → Connessioni del dispositivo**:

- **Cartelle monitorate**: un nuovo file in una cartella che scegli può avviare una routine, ad esempio “archivia i nuovi PDF in Download”. L’app attende che il file smetta di crescere e salta i download parziali e i file nascosti. Vengono condivisi solo i nomi della cartella e dei file. Vedi [Routine](/guide/routines#device-triggers).
- **Attività sul computer** (disattivata di default): una sintesi oraria delle app che hai usato e per quanto tempo, per i resoconti di fine giornata e il monitoraggio del tempo. Non include mai selezioni, screenshot o sequenze di tasti. Vedi [Dispositivi](/guide/devices).

## iMessage

iMessage non ha un’API per i bot, quindi il lavoro lo fa il tuo Mac.

1. Sul tuo Mac, in **Impostazioni → Avanzate → Usa questo computer per i bot**, attiva **Messaggi (iMessage)**.
2. Concedi a Casama l’Accesso completo al disco nelle Impostazioni di Sistema di macOS, così può leggere la cronologia di Messaggi.
3. Collega un’app di chat iMessage al bot. Vedi [App di chat](/guide/chat-apps).

Casama controlla i nuovi messaggi ogni minuto tramite il tuo Mac e invia le risposte con AppleScript. Il primo controllo registra solo da dove iniziare, quindi ai vecchi messaggi non si risponde mai. Solo il proprietario del Mac può collegarlo, e solo per un bot consentito su quel Mac.

## Limiti

- Il tuo computer non ha vista dal vivo, terminale, punti di ripristino né sospensione. Questi richiedono un computer in sandbox.
- iMessage supporta solo testo (niente allegati o immagini), e le chat di gruppo non sono supportate.
- Gli agenti di coding e i server MCP locali richiedono l’app desktop aperta e online. Con **Solo il computer del bot**, nemmeno gli agenti di coding sul tuo computer vengono usati.
- Su un Mac, serve l’app da [casama.ai/download](https://casama.ai/download). La versione del Mac App Store funziona nella sandbox di Apple, che non consente di eseguire comandi o avviare un browser fuori dall’app, quindi non può prestare il tuo Mac ai bot. Vedi [quale app per Mac scegliere](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Non ancora disponibili: la scheda del browser di Windows nel contesto di Domanda rapida, e Calendario e Promemoria di macOS.

## Correlati

- [Computer](/guide/computers)
- [Agenti di coding](/guide/coding-agents)
- [MCP](/guide/mcp)
- [App di chat](/guide/chat-apps)
- [Dispositivi](/guide/devices)
