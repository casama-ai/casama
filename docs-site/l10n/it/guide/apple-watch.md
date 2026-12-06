---
description: "Casama su Apple Watch: rispondi ai tuoi bot, chiedi loro qualcosa a voce e guarda chi sta lavorando. Richiede watchOS 26 e funziona senza l’iPhone vicino."
---

# Casama su Apple Watch

L’app per l’orologio ti permette di rispondere ai tuoi bot, chiedere loro qualcosa a voce e vedere chi sta lavorando, dal polso. Accede da sola, continua a funzionare quando l’iPhone è fuori portata e lascia al telefono tutto ciò che è lungo.

Richiede watchOS 26 o successivo. Per gli orologi Wear OS, vedi [Casama su Wear OS](./wear-os).

## Cosa puoi fare

| Schermata | Cosa fa |
|---|---|
| **Adesso** | La prima schermata. Prima **In attesa**, poi ogni bot che sta lavorando con il suo passaggio e un orologio, poi ciò che verrà eseguito dopo. Niente in attesa: **Tutto a posto**. |
| **In attesa** | Rispondi a una richiesta con **Consenti** o **Nega**, o a un suggerimento con **Fallo** o **Non ora**. |
| **Chiedi** | Si mette in ascolto. Di’ una cosa, e il bot risponde. |
| **Bot** | Fino a otto bot e lo stato di ciascuno. Toccane uno per vedere la sua ultima chat. |
| **In arrivo** | Le routine nell’ordine in cui vengono eseguite, ognuna con **Esegui ora**. |
| **Riepilogo** | Il riepilogo di stamattina, con **Leggi ad alta voce**. |
| **Impostazioni** | Chi ha effettuato l’accesso, il bot usato da **Chiedi** e gli interruttori per la privacy qui sotto. |

Una risposta appare come testo semplice, fino a circa una o due schermate. Una più lunga termina con “Continua su iPhone”. Una scheda, una pagina, un file o un’immagine appare come una riga con **Apri su iPhone**.

**Apri su iPhone** lo apre in Casama sul telefono quando l’app è aperta davanti a te. Altrimenti lascia sul telefono una notifica che lo apre quando la tocchi.

## Accedi

**Dall’iPhone.** Apri Casama sull’orologio con Casama connesso sull’iPhone. Il telefono fa accedere l’orologio per te, ed entrambi te lo segnalano. Se l’app per iPhone non è in esecuzione, o nessuno ha ancora effettuato l’accesso sul telefono, l’orologio dice “Apri Casama su iPhone per finire” e accede appena lo fai. Con il [blocco app](./privacy) attivo, l’iPhone chiede conferma prima di far accedere l’orologio. Se lì rispondi di no, l’orologio aspetta finché non tocchi **Riprova**.

**Con un codice.** Sull’orologio, scegli **Accedi con un codice**. Mostra un codice valido per dieci minuti. In Casama sul telefono o sul computer, apri **Impostazioni → Orologio → Connetti un orologio con un codice**, digitalo, controlla quale orologio lo sta chiedendo e tocca **Connetti**. Funziona con Casama Cloud. Un server [self-hosted](/self-hosting/) fa accedere un orologio tramite l’iPhone.

L’orologio non conserva mai la tua password. Crea una propria chiave, e solo l’impronta della chiave esce dall’orologio.

## Rispondi a una richiesta

Quando un bot ha bisogno del tuo OK, ti arriva al polso una notifica con **Consenti** e **Nega**. È il server a decidere cosa può consentire un orologio:

| La richiesta | Sull’orologio |
|---|---|
| Rischio basso | **Consenti** con un tocco, oppure **Nega** |
| Rischio medio | **Tieni premuto** per consentire, dopo aver mostrato cosa verrà inviato o modificato, oppure **Nega** |
| Rischio alto, o un pagamento | **Esamina su iPhone**, oppure **Nega** |
| Una presa di controllo, una password, una domanda da un’app collegata, una nuova competenza | **Apri su iPhone** |

**Consenti sempre** non c’è sull’orologio: cambia il comportamento di un bot da quel momento in poi, quindi è una scelta da fare sul telefono. **Nega** funziona sempre. Una richiesta a cui qualcuno ha già risposto mostra “Già risposto”.

L’orologio ha effettuato l’accesso a un solo spazio di lavoro, quello in cui si trova il tuo iPhone. Una notifica da un altro tuo spazio di lavoro arriva comunque al polso, senza pulsanti: dice che riguarda un altro spazio di lavoro, e **Apri su iPhone** ti ci porta. Cambia spazio di lavoro sul telefono e l’orologio lo segue.

Se una risposta data da una notifica non va a buon fine (niente connessione, un problema del server), la richiesta si apre sull’orologio e ne spiega il motivo, così puoi riprovare.

**In attesa** elenca ciò a cui l’orologio può rispondere. Quando c’è in attesa più di quanto possa mostrare (una nuova competenza, una domanda da un’app collegata), dice quante altre richieste ci sono sul telefono.

Su un orologio con Doppio tocco, un pizzico preme **Consenti** su una richiesta a basso rischio. Con VoiceOver, **Tieni premuto** per consentire diventa un tocco con una domanda di conferma.

Per consentire, l’orologio deve essere al polso e sbloccato. Un orologio senza codice può leggere e rifiutare, non consentire.

Scegli quanto può consentire un orologio in **Impostazioni → Orologio → Consenti dall’orologio**: **Rischio basso e medio** (l’impostazione predefinita), **Solo rischio basso** o **Mai**.

## Chiedi a voce

Tocca **Chiedi** e parla. Smette di ascoltare dopo un attimo di silenzio, o quando tocchi. Ciò che ha sentito appare per un momento con **Annulla**, poi sparisce. I tuoi spunti personali sono sotto il microfono, e **Scrivi invece** apre la tastiera dell’orologio, Scribble e la dettatura.

Ogni domanda avvia una nuova chat, come la domanda rapida sul telefono. **Rispondi** sulla risposta di un bot continua quella chat. Se l’orologio è offline, la domanda viene conservata e inviata quando torna la connessione, e lo schermo lo segnala. Se dopo alcuni tentativi il server non riesce ad accettare una domanda conservata, l’orologio la scarta e te lo dice.

La dettatura e **Leggi ad alta voce** usano lo stesso servizio vocale del telefono e costano uguale. **Parla**, una chiamata dal vivo, parte ancora dal telefono: la chiamata dal polso non è ancora disponibile.

## Sul quadrante

**Complicazioni** che puoi aggiungere a un quadrante:

| Forma | Complicazione | Mostra |
|---|---|---|
| In linea | **Casama** | “2 in attesa”, altrimenti la prossima routine, altrimenti “Tutto a posto” |
| Circolare | **In attesa** | Il numero |
| Circolare | **Chiedi** | Il volto di un bot; tocca per fargli una domanda |
| Circolare | **Crediti** | Quanto hai usato in questo periodo |
| Angolo | **In attesa** | Il numero |
| Rettangolare | **In attesa** | Chi ha bisogno di cosa, con **Consenti** direttamente lì per una richiesta a basso rischio ed **Esamina** per le altre |
| Rettangolare | **Bot** | Un bot, il suo stato e il passaggio in corso |
| Rettangolare | **In arrivo** | La prossima routine e un conto alla rovescia |

**Raccolta smart.** Ruota la Digital Crown sul quadrante. **In attesa** compare quando qualcosa aspetta, **Al lavoro** mentre un bot che hai avviato sta lavorando, **In arrivo** poco prima di una routine e **Riepilogo** dopo che è arrivato.

**Controlli** (Centro di Controllo, la Raccolta smart e il tasto Azione su Apple Watch Ultra): **Chiedi a Casama**, **Parla con un bot**, **Esegui una routine**.

**Siri.** Di’ “Chiedi a Casama”, “Esegui il mio riepilogo mattutino in Casama” (con il nome di una routine) o “Cosa mi aspetta in Casama”.

**Impostazioni → Orologio** in Casama sull’iPhone mostra come aggiungerle una per una. Tieni premuto il quadrante, tocca **Modifica**, poi scegli Casama.

Le complicazioni si aggiornano secondo la programmazione dell’orologio e ogni volta che l’app per l’orologio è in esecuzione. Una che non è riuscita ad aggiornarsi per mezz’ora smette di mostrare ciò che sapeva come se fosse attuale: una grande dice a quando risalgono i dati (“alle 9:12”) e toglie il suo orologio in movimento e il pulsante **Consenti**, mentre una piccola mostra il logo di Casama. Il server non invia ancora gli aggiornamenti a un quadrante.

## Privacy

- A polso abbassato, numeri, nomi dei bot e orologi restano visibili, mentre le tue parole vengono nascoste. È l’opzione **Nascondi dettagli a polso abbassato** nelle **Impostazioni** dell’orologio, attiva per impostazione predefinita.
- **Mostra dettagli sull’orologio** in Casama sull’iPhone (**Impostazioni → Orologio**) nasconde ciò che i bot hanno scritto su tutti gli orologi: l’orologio mostra allora solo numeri e nomi dei bot. È disattivato mentre il blocco app è attivo, finché non lo attivi tu. Se è disattivato, una notifica aperta sull’orologio mostra il bot e “Serve il tuo OK” senza le parole. La prima occhiata a una notifica che l’iPhone passa all’orologio viene disegnata dal sistema a partire dalla copia del telefono, quindi nascondi le anteprime delle notifiche anche sull’iPhone.
- **Nascondi testo risposta** (Impostazioni → Notifiche) nasconde il testo delle risposte sull’orologio come sul telefono.
- Nulla di una registrazione resta sull’orologio. Conserva l’ultimo riepilogo e l’ultima chat che ha mostrato, e li cancella entrambi quando ne esci.

## Rimuovi un orologio

In Casama sull’iPhone, apri **Impostazioni → Orologio**, trova l’orologio in **Orologi connessi** e tocca **Rimuovi**. Esce subito. Puoi anche toccare **Esci da questo orologio** sull’orologio, oppure uscire da Casama sul telefono. Le complicazioni di un orologio rimosso dicono “Apri Casama per accedere”. Un orologio disconnesso resta disconnesso finché non tocchi **Accedi** su di esso.

## Self-hosting

Un orologio parla con il tuo server, quindi il server deve essere raggiungibile dall’orologio. Fuori casa, usa un indirizzo [Casama Link](./casama-link). Accedi tramite l’iPhone, perché un orologio non può scoprire da solo l’indirizzo di un server. L’orologio richiede https, tranne per un server sulla rete di casa (un indirizzo come `192.168.1.20`, un nome `.local` o un nome semplice), che raggiunge anche via http. Le notifiche push passano dal relay di Casama Cloud, come per il telefono; con le notifiche private attive non contengono parole e l’orologio recupera il resto da solo.

## Limiti

- L’orologio non è l’app completa. Non ci sono impostazioni per i bot, né la Libreria, né la fatturazione.
- Le approvazioni dall’orologio non si possono ancora disattivare per un intero spazio di lavoro. Ogni persona imposta le proprie.
- Un Apple Watch che resta su watchOS 10 o precedente riceve solo le notifiche duplicate dall’iPhone e nient’altro.
- È una novità: non è ancora stata provata su tutti gli orologi.

## Argomenti correlati

- [Casama su Wear OS](./wear-os)
- [Widget e controlli](./widgets)
- [Bot sulla schermata di blocco](./lock-screen)
- [Notifiche e attenzione](./attention)
