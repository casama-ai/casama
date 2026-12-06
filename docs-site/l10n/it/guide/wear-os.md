---
description: "Casama su Wear OS: rispondi ai tuoi bot, fai loro domande a voce e vedi chi sta lavorando da un Pixel Watch o un Galaxy Watch. Richiede Wear OS 3 o versioni successive."
---

# Casama su Wear OS

L'app per orologio ti permette di rispondere ai tuoi bot, fare loro domande a voce e vedere chi sta lavorando, dal polso. Accede da sola, continua a funzionare quando il telefono è lontano e lascia al telefono tutto ciò che è lungo.

Richiede Wear OS 3 o versioni successive (un orologio del 2021 o più recente, come un Pixel Watch o un Galaxy Watch). Per Apple Watch, vedi [Casama su Apple Watch](./apple-watch).

## Cosa puoi fare

| Schermata | Cosa fa |
|---|---|
| **Ora** | La prima schermata. Prima **In attesa**, poi ogni bot al lavoro con il suo passaggio e un orologio, poi cosa verrà eseguito dopo. Se non c'è nulla in attesa: **Tutto a posto**. |
| **In attesa** | Rispondi a una richiesta con **Consenti** o **Rifiuta**, o a un suggerimento con **Fallo** o **Non ora**. |
| **Chiedi** | Avvia l'ascolto. Di' una cosa e il bot risponde. |
| **Bot** | Fino a otto bot e a che punto è ciascuno. Toccane uno per vedere la sua ultima chat. |
| **In arrivo** | Le routine nell'ordine in cui vengono eseguite, ciascuna con **Esegui ora**. |
| **Riepilogo** | Il riepilogo di stamattina, con **Leggi ad alta voce**. |
| **Impostazioni** | Chi ha effettuato l'accesso, il bot usato da **Chiedi** e gli interruttori per la privacy qui sotto. |

Una risposta compare come testo semplice, fino a circa una o due schermate. Una più lunga termina con "Continua sul telefono". Una scheda, una pagina, un file o un'immagine compare come una sola riga con **Apri sul telefono**. Scorri verso destra per chiudere qualsiasi schermata.

**Apri sul telefono** apre quella schermata in Casama sul telefono. Se lì Casama non è aperta, lascia invece una notifica sul telefono; toccala per andare allo stesso punto.

## Accesso

**Dal telefono.** Apri Casama sull'orologio con Casama connessa sul telefono. Il telefono fa accedere l'orologio per te, ed entrambi lo segnalano. Se l'app sul telefono non è in esecuzione, l'orologio dice "Apri Casama sul telefono per completare"; aprila entro quindici minuti, oppure tocca **Riprova** sull'orologio. Con il [blocco app](./privacy) attivo, il telefono chiede conferma prima di far accedere l'orologio.

Un nuovo orologio lo chiede al telefono da solo. Un orologio da cui si è usciti no: tocca **Accedi** su di esso quando vuoi riattivarlo.

**Con un codice.** Sull'orologio, scegli **Accedi con un codice**. Mostra un codice valido dieci minuti. In Casama sul telefono o sul computer, apri **Impostazioni → Orologio → Connetti un orologio con un codice**, digitalo, controlla quale orologio lo sta chiedendo e tocca **Connetti**. Funziona con Casama Cloud. Un server [self-hosted](/self-hosting/) fa accedere un orologio tramite il telefono.

L'orologio non conserva mai la tua password. Crea una chiave propria, la tiene cifrata sull'orologio, e solo l'impronta della chiave esce dall'orologio.

## Rispondi a una richiesta

Quando un bot ha bisogno del tuo OK, l'orologio mostra una propria notifica con **Consenti** e **Nega**. È il server a decidere cosa può consentire un orologio:

| La richiesta | Sull'orologio |
|---|---|
| Rischio basso | **Consenti** con un tocco, o **Nega** |
| Rischio medio | **Tieni premuto**, dopo aver mostrato cosa verrà inviato o modificato, o **Nega** |
| Rischio alto, o un pagamento | **Esamina sul telefono**, o **Nega** |
| Una presa di controllo, una password, una domanda da un'app collegata, una nuova competenza | **Apri sul telefono** |

**Consenti sempre** non è sull'orologio: cambia il comportamento di un bot da quel momento in poi, e questo spetta al telefono. **Nega** funziona sempre. Una richiesta a cui qualcuno ha già risposto dice "Già risposto". Con TalkBack, **Tieni premuto** diventa un tocco con una domanda di conferma.

**Fallo** su un suggerimento lo avvia. Se non può partire, il suggerimento resta: senza crediti l'orologio dice "Crediti esauriti", e per qualsiasi altro motivo offre **Apri sul telefono**, dove Casama spiega il perché.

Scegli quanto può consentire un orologio in **Impostazioni → Orologio → Consenti dall’orologio**: **Rischio basso e medio** (predefinito), **Solo rischio basso** o **Mai**.

Quando l'app per orologio ha le sue notifiche, Casama dice al sistema di non mostrare sull'orologio la copia del telefono, così una richiesta compare una sola volta. Se disattivi le notifiche di Casama sull'orologio, le copie del telefono tornano a comparire sull'orologio.

L'orologio ha effettuato l'accesso a un solo spazio di lavoro, quello selezionato sul telefono. Una richiesta, un suggerimento o una risposta da un altro dei tuoi spazi di lavoro compare comunque sull'orologio, con **Apri sul telefono** e nessun altro pulsante: rispondi dal telefono.

Se ci sono più cose in attesa di quelle che l'orologio può mostrare (una nuova competenza, una domanda da un'app collegata), l'elenco **In attesa** dice quante altre ce ne sono sul telefono.

## Chiedi a voce

Tocca **Chiedi** e parla. Smette di ascoltare dopo un momento di silenzio, o quando tocchi. Ciò che ha sentito compare per un momento con **Annulla**, poi sparisce. I tuoi spunti personali sono sotto il microfono, e **Scrivi invece** apre l'input vocale e la tastiera dell'orologio.

Ogni domanda avvia una nuova chat, come la domanda rapida sul telefono. **Rispondi**, in una notifica o sulla risposta di un bot, continua quella chat. Se l'orologio è offline, la domanda o la risposta viene conservata e inviata quando torna online, e la schermata lo indica. Se non ha sentito nulla, dice "Non ho capito" e non invia nulla. Una domanda conservata che il server non accetta viene rimossa, e l'orologio dice quale.

La dettatura e **Leggi ad alta voce** usano lo stesso servizio vocale del telefono e costano lo stesso. **Parla**, una chiamata dal vivo, parte ancora dal telefono: una chiamata dal polso non è ancora disponibile.

## Riquadri e complicazioni

**Riquadri.** Scorri verso sinistra dal quadrante e tocca **+** per aggiungerne uno:

| Riquadro | Mostra | Pulsante |
|---|---|---|
| **In attesa** | Il conteggio e la prima richiesta | **Consenti** per il rischio basso, **Apri sul telefono** per ciò a cui può rispondere solo il telefono, altrimenti **Esamina** |
| **Chiedi** | Il volto di un bot e due spunti | **Parla** |
| **In arrivo** | La prossima routine e quella successiva | **Esegui ora** |
| **Bot** | Un bot, a che punto è, la sua ultima riga | **Chiedi** |

**Complicazioni.** Tieni premuto il quadrante per aggiungerne una:

- **In attesa**: il conteggio (testo breve) o la prima richiesta (testo lungo).
- **Crediti**: quanto hai usato in questo periodo.
- **Chiedi**: il volto di un bot; tocca per fargli una domanda.

**Impostazioni → Orologio** in Casama sul telefono mostra come aggiungere ciascuna.

Anche un bot che hai avviato dall'orologio compare sul quadrante mentre lavora, e sparisce quando ha finito. Su Wear OS 7 è un Live Update.

Riquadri e complicazioni si aggiornano a intervalli regolari e ogni volta che l'app per orologio è in esecuzione. Uno che non è riuscito ad aggiornarsi indica quanto sono vecchi i suoi dati. I Wear Widgets non sono ancora disponibili; i riquadri funzionano su ogni orologio supportato. Il server non invia ancora aggiornamenti a un riquadro o a una complicazione.

## Privacy

- Con il polso abbassato, conteggi, nomi dei bot e orologi restano, e le tue parole vengono nascoste. È **Nascondi dettagli a polso abbassato** nelle **Impostazioni** dell'orologio, attivo di default.
- **Mostra dettagli sull’orologio** in Casama sul telefono (**Impostazioni → Orologio**) disattiva su ogni orologio ciò che hanno scritto i bot: l'orologio mostra allora solo conteggi e nomi dei bot. È disattivato mentre il blocco app è attivo, finché non lo attivi.
- **Nascondi testo risposta** (Impostazioni → Notifiche) nasconde il testo delle risposte sull'orologio come fa sul telefono.
- Nulla di una registrazione viene conservato sull'orologio. Conserva l'ultimo riepilogo e l'ultima chat che ha mostrato, e li cancella entrambi quando ne esci.

## Rimuovi un orologio

In Casama sul telefono, apri **Impostazioni → Orologio**, trova l'orologio sotto **Orologi connessi** e tocca **Rimuovi**. Viene disconnesso subito. Puoi anche toccare **Esci da questo orologio** sull'orologio, o uscire da Casama sul telefono. I riquadri e le complicazioni di un orologio rimosso dicono "Apri Casama per accedere". Resta disconnesso finché non tocchi **Accedi** sull'orologio.

## Self-hosting

Un orologio comunica con il tuo server, quindi il server deve essere raggiungibile dall'orologio. Fuori casa, usa un indirizzo [Casama Link](./casama-link). Accedi tramite il telefono, perché un orologio non può scoprire da solo l'indirizzo di un server. L'indirizzo deve iniziare con `https`, oppure essere un semplice `http` sulla tua rete di casa (`localhost`, un nome `.local` o un indirizzo come `192.168.1.10`); con qualsiasi altro indirizzo l'orologio dice che non riesce a raggiungere il server invece di accedere. Le notifiche push passano dal relay di Casama Cloud, come per il telefono; con le notifiche private attive non contengono parole e l'orologio recupera il resto da solo.

## Limiti

- L'orologio non è l'app completa. Non ci sono impostazioni per i bot, né Libreria, né fatturazione.
- Le approvazioni dall'orologio non si possono ancora disattivare per un intero spazio di lavoro. Ogni persona imposta le proprie.
- È una novità: non è ancora stata provata su ogni orologio.

## Correlati

- [Casama su Apple Watch](./apple-watch)
- [Widget e controlli](./widgets)
- [Bot sulla schermata di blocco](./lock-screen)
- [Notifiche e attenzione](./attention)
