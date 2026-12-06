# Voce e chiamate

Parla con i tuoi bot invece di scrivere. Detta i messaggi, fatti leggere le risposte ad alta voce, chiama un bot dal vivo e lascia che un bot faccia squillare il tuo telefono quando qualcosa ha bisogno di te. I bot possono anche creare audio parlato per te, come una voce fuori campo.

Su Casama Cloud, la voce usa le chiavi di Casama ed è pagata con i tuoi [crediti](/guide/usage#credits), quindi non ci sono chiavi da aggiungere né fornitori vocali da scegliere. Se hai esaurito i crediti, la dettatura usa invece il riconoscimento vocale del tuo dispositivo. Il resto di questa sezione riguarda i server self-hosted, dove la voce usa le chiavi dei fornitori del tuo spazio di lavoro (o chiavi che l'amministratore del server ha configurato per tutti).

## Di quali chiavi hai bisogno

Aggiungi le chiavi in **Impostazioni** → **Chiavi dei modelli** → **Aggiungi chiave**.

| Funzione                      | Richiede                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Dettatura                    | Una chiave OpenRouter, o quella condivisa del server                                      |
| Lettura ad alta voce                   | Una chiave OpenRouter, o quella condivisa del server                                      |
| Audio parlato creato da un bot     | Una chiave OpenRouter, o quella condivisa del server                                      |
| Chiamate dal vivo                   | Una chiave Google AI (Gemini), usata solo per le chiamate. Inclusa su Casama Cloud e sui server il cui amministratore ha impostato una chiave valida per tutto il server |
| Il bot fa squillare il tuo telefono         | Una chiave IA di Google per la chiamata, più le notifiche push configurate sul server per iOS e Android |
| Parola di attivazione                    | Nessuna chiave: funziona sul tuo dispositivo                                                     |

Ogni minuto, secondo o carattere di voce viene registrato in [Utilizzo](/guide/usage). Con le tue chiavi, il fornitore addebita il tuo account.

## Detta un messaggio

1. In una chat, tocca **Detta** nella casella del messaggio. La prima volta consenti l'accesso al microfono.
2. Parla, poi tocca **Ferma e trascrivi**.
3. Il testo compare nella casella del messaggio. Modificalo se vuoi, poi invialo.

La dettatura usa Whisper Large V3 Turbo su OpenRouter: la chiave OpenRouter dello spazio di lavoro, o quella condivisa del server quando lo spazio di lavoro non ne ha una.

Se il servizio di dettatura non funziona o non è disponibile, l'app ripiega sul riconoscimento vocale del dispositivo, se il dispositivo ne ha uno.

## Fatti leggere una risposta ad alta voce

Apri le azioni di un messaggio del bot e scegli **Leggi ad alta voce**. Usa Gemini 3.8 Flash-Lite TTS su OpenRouter, con la chiave OpenRouter dello spazio di lavoro o quella condivisa del server. L'audio viene salvato per messaggio e voce, quindi riascoltarlo non richiama di nuovo il fornitore.

## Scegli la voce di un bot

La lettura ad alta voce e le chiamate usano sempre le voci di Gemini, e la dettatura usa sempre Whisper, quindi non c'è un servizio da scegliere.

1. Apri **Profilo del bot** → **Voce**.
2. Facoltativamente, inserisci un **ID voce**: una delle voci integrate di Gemini, come Kore o Puck. Lascialo vuoto per Kore.
3. Tocca **Salva**.

## Bot che creano audio parlato

Chiedi a un bot una narrazione, una voce fuori campo, l'introduzione di un podcast o un messaggio letto con una certa voce, e può creare l'audio da solo.

- Trasforma in voce fino a 4.000 caratteri per clip, con una voce Gemini come Kore, Puck o Charon. Per testi più lunghi crea più clip e le unisce sul suo computer.
- L'audio viene riprodotto sotto la risposta del bot. Viene salvato sul computer del bot, se ne ha uno, e conservato nella [Libreria](/guide/library).
- Con l'autonomia predefinita, il bot ti chiede conferma prima di creare audio.
- Usa lo stesso servizio vocale della lettura ad alta voce (Gemini 3.8 Flash-Lite TTS su OpenRouter) e viene conteggiato allo stesso modo in [Utilizzo](/guide/usage). Su Casama Cloud viene pagato con i crediti.

Musica ed effetti sonori non sono supportati.

## Chiama un bot dal vivo

Le chiamate dal vivo e le telefonate usano **Gemini Live**, con la chiave IA di Google dello spazio di lavoro, o la chiave Google del server quando lo spazio di lavoro non ne ha una. La voce del bot è una delle voci integrate di Gemini (Kore di default).

1. In una chat, tocca **Avvia una chiamata vocale** (l'icona del telefono nell'intestazione).
2. Il bot risponde e parla per primo, come qualcuno che risponde al telefono: ti saluta, chiamandoti per nome se lo conosce, e chiede cosa può fare. Poi parla. Usa **Disattiva audio** e **Riaggancia** come in una telefonata.

Su Casama Cloud le chiamate sono incluse e pagate con i crediti; uno spazio di lavoro senza crediti vede invece il paywall. Su un server self-hosted senza una chiave per le chiamate dal vivo, la schermata della chiamata lo segnala, con **Ottieni una chiave gratuita da Google** (Google AI Studio) e **Aggiungi una chiave IA di Google** (apre **Chiavi dei modelli** con Google già selezionato). Solo proprietari e amministratori possono aggiungere chiavi.

### Continua una chiamata mentre usi l'app

Una chiamata continua quando lasci la schermata della chiamata. Torna indietro, cambia scheda, apri un'altra chat o tocca un link, e la chiamata prosegue.

- **Sui telefoni**, la chiamata si riduce a una bolla con il volto del bot che fluttua sopra ogni schermata. Un anello attorno pulsa con la voce del bot, e il timer della chiamata è sotto.
  - Trascinala dove vuoi. Si aggancia al lato più vicino e ricorda quale.
  - Toccala per tornare alla chiamata.
  - Tienila premuta per **Disattiva audio** e **Termina chiamata**.
  - Un badge con il microfono barrato indica che hai l'audio disattivato. Un pallino ambra indica che il bot ha bisogno del tuo OK per qualcosa.
- **Sulle finestre larghe** (Mac, web e tablet in orizzontale con la barra laterale), la chiamata si aggancia invece in fondo alla barra laterale: il bot, il timer, **Disattiva audio** e **Termina chiamata**. Fai clic per aprire la chiamata.
- La schermata della chiamata ha un pulsante **Riduci a icona** nell'intestazione, che fa lo stesso che tornare indietro.
- La chat a cui appartiene la chiamata mostra una barra in alto: "In chiamata con Ava, tocca per tornare".
- Mentre la schermata della chiamata è aperta su un telefono, lo schermo resta acceso.

Puoi essere in una sola chiamata alla volta. Chiamare un secondo bot chiede **Terminare la chiamata con Ava e chiamare Max?**: **Termina e chiama** salva la prima chiamata e avvia la seconda. Chiamare di nuovo lo stesso bot apre semplicemente la sua chiamata. Se un bot ti chiama durante una chiamata, rispondere termina prima la chiamata in corso; su desktop il pulsante per rispondere del banner dice **Termina e rispondi**.

### Quando il bot lavora a qualcosa durante una chiamata

Chiedi qualcosa di più impegnativo durante una chiamata ("prenota il dentista", "trova un volo per venerdì") e il bot lo avvia come attività nella chat e continua a parlare con te.

- Una scheda **Ci sta lavorando** e una striscia sotto il nome del bot ("Al lavoro su: trova un volo · 0:42") restano finché è in corso. Tocca la striscia per seguirla.
- La chiamata non si chiude per silenzio mentre un'attività è in corso o ti aspetta.
- Quando l'attività finisce, fallisce o ha bisogno di te, il bot te lo dice, aspettando che nessuno stia parlando. Se serve il tuo OK, **Consenti** e **Non ora** sono direttamente sulla sua scheda.
- **Guardalo lavorare:** quando l'attività usa il computer del bot, nella chiamata compare una piccola immagine dal vivo del suo schermo (accanto alla chiamata sulle finestre larghe). Toccala per vedere lo schermo a dimensione piena e prendere il controllo; la chiamata continua nella bolla, e toccando la bolla torni indietro. L'immagine piccola si aggiorna una volta al secondo; il video parte solo quando la apri a dimensione piena.
- Di' **"ferma"** per fermare ciò che il bot ha avviato in questa chiamata, o **"fammi vedere"** per vedere il suo schermo.
- Dopo che riagganci, la scheda della chiamata elenca cosa è stato avviato durante la chiamata, ciascuna voce con un link a ciò che ha fatto.

### Dopo una chiamata

Una chiamata compare nella sua chat come un'unica scheda invece di una bolla per ogni frase:

- **Di cosa si è parlato:** un riepilogo di una o tre frasi, scritto dal bot qualche secondo dopo che hai riagganciato. Le chiamate sotto i 30 secondi non lo ricevono.
- **Prossimi passi:** le cose che si è detto sarebbero successe dopo. **Fallo** ne affida una al bot come una normale richiesta in chat; la ✕ la mette da parte. Non parte nulla finché non tocchi.
- **Fatto durante la chiamata:** le attività che il bot ha avviato e le piccole cose che ha fatto mentre parlavate, come ricordare un fatto, impostare un promemoria o cercare qualcosa. Toccane una per aprirla.
- **Trascrizione:** tocca **Trascrizione** per leggere la chiamata parola per parola dentro la scheda. Le chiamate lunghe si aprono in un pannello in cui puoi cercare e copiare.
- **Richiama** chiama di nuovo il bot nella stessa chat, così ricorda di cosa avete appena parlato. È il pulsante principale quando la chiamata è caduta o hai perso la chiamata del bot.
- **⋯** copia o condivide l'intera chiamata, o la elimina (la scheda e la sua trascrizione).

Durante una chiamata, la sua scheda mostra **In chiamata** con l'ultima cosa detta e **Torna alla chiamata**. Una chiamata persa del bot lascia una scheda con il motivo per cui ha chiamato.

Il riepilogo usa un po' del modello piccolo del bot, come le richieste iniziali in una chat vuota. Per disattivarlo per un bot: impostazioni del bot > **Voce** > **Riepiloga chiamate**.

### Chiamate a schermo spento

Una chiamata continua come una telefonata quando blocchi il telefono o cambi app.

- **iPhone:** la chiamata compare nella pillola verde e nella schermata di blocco, come qualsiasi chiamata. Disattiva l'audio e terminala da lì, o con i pulsanti degli AirPods o delle cuffie. (Nella Cina continentale, dove Apple non lo consente, la chiamata continua comunque in background senza i controlli nella schermata di blocco.)
- **Android:** una notifica di chiamata mostra il bot, la durata della chiamata, **Disattiva audio** e **Termina chiamata**. Toccala per tornare alla chiamata.
- **Schermata di blocco di iPhone e Dynamic Island:** la chiamata compare anche lì con il bot, il timer e ciò a cui il bot sta lavorando. Su iOS 17 e versioni successive ha **Disattiva audio** e **Termina chiamata**; toccala per tornare alla chiamata.
- **Barra dei menu del Mac:** la barra dei menu mostra il nome del bot e la durata della chiamata. Il suo menu ha la chiamata in cima, con **Disattiva audio**, **Termina chiamata** e **Mostra chiamata**.
- **Arriva un'altra chiamata** (una telefonata, FaceTime, Siri o una sveglia): la tua chiamata viene messa in attesa. Il bot aspetta in silenzio, e quando torni riprende. Nel frattempo il timer indica "In attesa".
- **Scollegare le cuffie** sposta la chiamata sull'altoparlante; non la interrompe.
- **Cambiare rete** (uscire dal Wi-Fi) mostra "Riconnessione" per un momento, poi la chiamata continua.
- **Sul web**, la chiamata continua in una scheda in background, e il titolo della scheda mostra "In chiamata" con il tempo.
- Chiudere l'app con uno swipe termina la chiamata. Ciò che è stato detto è già salvato.

Una chiamata in una chat esistente sa com'è andata quella chat: il bot ascolta gli ultimi messaggi (scritti o parlati; fino a 20, circa 600 token, quelli lunghi accorciati) prima di rispondere, così puoi riprendere da dove avevi lasciato.

### La schermata della chiamata

Il bot compare come la sua mascotte a forma di nuvola di Casama, animata per la chiamata. I bot senza un'icona mascotte compaiono come la nuvola lavanda di Casama.

- Mentre parli, ascolta: un sorriso leggero, battiti di ciglia, sguardi e un cenno del capo.
- Mentre parla, la sua bocca si muove, rimbalza un po' e la sua sfera pulsa. Si ingrandisce leggermente con la voce.
- Si attenua quando disattivi l'audio e diventa grigia se la chiamata cade.
- Sui telefoni, le chiamate escono dall'altoparlante. Tocca il pulsante dell'audio (**Altoparlante**) per passare all'auricolare (**Telefono**). Con cuffie Bluetooth o con filo collegate, le elenca per sceglierle.
- **Sottotitoli** mostra le ultime righe della conversazione sotto la sfera. Disattivali per vedere solo la sfera; la scelta viene ricordata sul dispositivo.
- Con la riduzione del movimento attiva nelle impostazioni di sistema, la mascotte resta ferma.

Cosa sapere:

- Prima di usare uno strumento, il bot lo dice ("Fammi controllare"), così la chiamata non resta in silenzio. Uno strumento che richiede più di circa 12 secondi passa il risultato alla chat, e il bot te lo dice.
- Ogni strumento compare come una scheda sopra i sottotitoli, in parole semplici e con l'argomento ("Cerca sul web", "periodo migliore per rinvasare una felce"). Gira mentre è in esecuzione, mostra un segno di spunta quando ha finito e poi si chiude. Le schede che richiedono un po' di tempo contano i secondi.
- Quando un'azione richiede il tuo OK, la sua scheda lo chiede lì stesso: tocca **Consenti** o **Non ora** senza lasciare la chiamata. Il bot sente la tua risposta e prosegue.
- Il bot mantiene l'inizio della sua personalità (i primi 1.500 caratteri) e un piccolo insieme di strumenti adatti alla conversazione: memoria, conoscenza, ricerca sul web, note per te, promemoria e routine, ticket, utilizzo e dati del tuo dispositivo. Ogni chiamata a uno strumento segue le normali approvazioni del bot. Se un'azione richiede la tua approvazione, il bot te lo dice, e tu la approvi nell'app.
- Per i lavori più grandi, tutto ciò che richiede il suo computer, i file, il browser o le app collegate, il bot avvia l'attività nella chat e te lo dice. Gira in background con tutti gli strumenti del bot, e il risultato compare nella conversazione. Modificare o eliminare una routine e monitorare qualcosa per rilevare cambiamenti funzionano allo stesso modo.
- In una chiamata lunga il bot tiene a mente gli ultimi minuti: dopo circa cinque minuti di conversazione, la parte più vecchia viene scartata. Tutto ciò che è stato detto resta comunque salvato nella chat.
- Per permettere al bot di usare dal vivo strumenti specifici delle app collegate, come creare un issue su GitHub mentre parli, apri le impostazioni del bot → **Voce** → **Strumenti in chiamata** e spuntali. Ogni strumento che aggiungi accompagna ogni chiamata, quindi aumenta un po' il costo di ciascuna; scegli solo quelli che userai a voce.
- Una chiamata in cui nessuna delle due parti parla per un minuto si chiude da sola, così una chiamata dimenticata non resta aperta. Aspetta se un'attività che ha avviato è ancora in corso.
- Una chiamata dura al massimo un'ora. Circa un minuto prima, il bot ti avvisa che dovrà riagganciare a breve; allo scadere dell'ora ti saluta, la chiamata si chiude senza riconnettersi, e il solito riepilogo arriva nella chat.
- In una chiamata pagata con i crediti del tuo spazio di lavoro (o soggetta a quote o budget), il server controlla prima di avviarla (e limita uno spazio di lavoro a 3 chiamate a pagamento aperte contemporaneamente), poi controlla il margine ogni 20 secondi durante la chiamata. Circa un minuto prima che si esauriscano i crediti, il limite di spesa giornaliero o mensile dello spazio di lavoro o il budget giornaliero del bot, il bot ti avvisa; al raggiungimento, saluta brevemente spiegando il motivo, chiude in modo ordinato senza riconnettersi e pubblica il riepilogo nella chat. Vedi [Quando una chiamata dal vivo termina per un limite](/guide/limits#when-a-live-call-ends-for-a-limit).
- Anche il bot può riagganciare: saluta o di' "è tutto" e il bot ti saluta e chiude la chiamata quando ha finito di parlare. Una versione dell'app più vecchia non può farlo, quindi il bot ti chiede di toccare **Termina chiamata**.
- Su Gemini Live, **Utilizzo** registra quanto è costata davvero la chiamata, in base al conteggio dei token riportato da Gemini; le altre chiamate vengono stimate al minuto.
- Puoi interrompere. Quando inizi a parlare, il bot smette di parlare e ascolta.
- La trascrizione della chiamata viene salvata nella conversazione mentre parli, un turno alla volta, quindi non si perde nulla se l'app si chiude o va in crash. Se l'app sparisce durante la chiamata (chiusa con uno swipe, batteria scarica, rete persa definitivamente), il server chiude la chiamata dopo un minuto e ne registra la durata reale.
- Gli strumenti dello schermo, come fare clic sul desktop del bot, non sono disponibili durante una chiamata.

## Avvia una chiamata con una parola di attivazione

Su desktop e Android, pronuncia una frase per avviare una chiamata dal vivo con un bot scelto.

1. Apri **Impostazioni** → **Parola di attivazione**.
2. Attiva **Ascolta parola di attivazione**.
3. Imposta la **Frase**: due o tre parole, come "hey casama".
4. Scegli **Chiama questo bot**.

La prima volta, l'app scarica un modello open source sul dispositivo, di circa 18 MB. L'ascolto avviene solo sul tuo dispositivo mentre Casama è aperta. Non viene inviato nulla finché la chiamata non inizia. La parola di attivazione smette di ascoltare mentre sei in una chiamata e riprende quando la chiamata termina.

## Quando un bot ti chiama

<ReelEmbed id="c3" />

Un bot può chiamarti quando qualcosa vale l'interruzione e parlarne è meglio di un messaggio. Il tuo dispositivo squilla come per una normale chiamata, con il nome del bot e il motivo.

| Dispositivo            | Come squilla                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | La schermata di chiamata di sistema (CallKit), anche quando l'app è chiusa     |
| Android           | Una schermata di chiamata a tutto schermo, anche quando l'app è chiusa         |
| Desktop e web   | Un banner di chiamata sopra ogni schermata, con **Rispondi** e **Rifiuta** |

Quando rispondi, la chiamata dal vivo si apre nella stessa conversazione e il bot parla per primo. Le regole:

- Squilla per 45 secondi. Se non rispondi, ricevi una notifica con il motivo.
- Valgono le tue ore di quiete. Durante le ore di quiete non squilla nulla, e ricevi una notifica con il motivo quando finiscono. Vedi [Attenzione e notifiche](/guide/attention).
- Per te squilla una sola chiamata alla volta.
- Squilla su tutti i tuoi dispositivi. Quando rispondi o rifiuti su uno, gli altri smettono di squillare. Un iPhone smette solo mentre Casama è in esecuzione in background; altrimenti lo squillo termina da solo.
- Su Android, **Chiamate sulla schermata di blocco** compare in Impostazioni → App quando Android ha disattivato gli squilli a tutto schermo. Senza, una chiamata compare come notifica; **Rispondi** sulla notifica apre comunque la chiamata.
- Il bot può chiamare solo la persona per cui lavora.
- I bot possono chiamarti al massimo 3 volte al giorno in tutto, e lo stesso bot aspetta 30 minuti prima di chiamarti di nuovo. Oltre uno dei due limiti non squilla nulla: ricevi una notifica con il motivo, e al bot viene detto perché non ha potuto chiamare.
- Uno squillo che non ha raggiunto nessuno dei tuoi dispositivi (nessun telefono configurato per le chiamate, e nessun computer o browser aperto per il banner) non conta per nessuno dei due limiti. Al bot viene detto che non hai nulla configurato per gli squilli, così può dirtelo, e ricevi comunque la notifica di chiamata persa.
- Squilli e notifiche vanno all'account con cui è stato effettuato l'accesso sul telefono. Esci dall'account e quel telefono smette di ricevere le chiamate del vecchio account; accedi con un altro account e inizia subito a raggiungere il nuovo account, senza riavviare l'app.
- Per impedire del tutto a un bot di chiamarti, apri le impostazioni del bot e disattiva **Può chiamarmi**. Il bot invierà invece una notifica.

Il proprietario del server può cambiare i limiti di chiamate e squilli nella console di amministrazione (**Services** → **Call limits**); vedi [Configurazione](/self-hosting/configuration).

### Configurazione del server per far squillare i telefoni

Se fai self-hosting, i telefoni richiedono le credenziali push sul server:

| Piattaforma | Impostazioni                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (la chiave `.p8`, inline o come percorso di file), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (un account di servizio Firebase, come testo JSON o percorso di file)                     |

`APNS_VOIP_TOPIC` è `ai.casama.app.voip` di default. Senza questi, desktop e web squillano comunque tramite il banner mentre l'app è aperta. Vedi [Configurazione](/self-hosting/configuration).

## Limiti

- Le chiamate dal vivo funzionano solo su Gemini Live; altri fornitori di voce in tempo reale non sono supportati.
- Su Gemini Live, usa le cuffie sui computer desktop se il bot sembra sentire sé stesso: la cancellazione dell'eco dipende dal dispositivo.
- La parola di attivazione non è disponibile su iOS né sul web, e su Android ascolta solo mentre l'app è aperta.
- I bot non possono ancora telefonare ad altri numeri, come quello di un'azienda.
- Le connessioni ai fornitori seguono la documentazione pubblica di ciascun fornitore e sono state testate con dei sostituti, non ancora con tutti i fornitori reali.

## Correlati

- [Chat](/guide/chat)
- [Attenzione e notifiche](/guide/attention)
- [Autonomia e approvazioni](/guide/autonomy)
- [Utilizzo e budget](/guide/usage)
- [Limiti](/guide/limits)
- [App di chat](/guide/chat-apps)
