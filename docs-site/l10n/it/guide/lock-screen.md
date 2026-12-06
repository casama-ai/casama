# I bot nella schermata di blocco

Quando avvii qualcosa con un bot sul telefono, i suoi progressi ti seguono nella schermata di blocco (un'Attività in tempo reale su iPhone, una notifica live su Android), così puoi mettere giù il telefono e vedere comunque come procede.

## iPhone: Attività in tempo reale

Ogni esecuzione che avvii ha la sua Attività in tempo reale:

- **Nella schermata di blocco** (e in StandBy): il bot, cosa sta facendo in parole semplici ("Cerca sul web"), da quanto tempo ci lavora e quanti passaggi ha fatto. Sotto ci sono **Ferma** e **Apri**.
- **Nella Dynamic Island**: il simbolo del bot e un piccolo segnale di come procede, con il tempo trascorso. Tienila premuta per vedere il bot, il passaggio e i pulsanti.
- **Serve il tuo OK**: l'attività diventa arancione e offre **Consenti**, **Rifiuta** ed **Esamina**. Consenti e Rifiuta rispondono lì stesso, dopo Face ID o il codice, senza aprire Casama. Esamina apre la richiesta in Casama per leggerla per intero. Una richiesta ad alto rischio offre solo Esamina, così ne vedi sempre prima i dettagli. La notifica della richiesta vibra comunque una volta; l'attività non emette mai suoni.
- **Completata**: resta nella schermata di blocco per 15 minuti, poi sparisce da sola. Un'esecuzione che hai fermato sparisce subito.

Tocca l'attività per aprire la chat del bot. **Ferma** ferma il bot lì stesso, senza aprire Casama (non serve Face ID: fermare è sempre sicuro). Se Casama non riesce a farlo sul posto, ad esempio subito dopo il riavvio del telefono, si apre e lo fa lì. Consenti, Nega e Ferma richiedono iOS 17 o versioni successive.

Resta aggiornata anche con Casama chiusa: il server invia ogni nuovo passaggio (al massimo uno ogni pochi secondi) e invia subito quando il bot ha bisogno di te o finisce. Se per due minuti non arriva nessun aggiornamento, l'attività si attenua e dice **Apri Casama per le novità**. Le esecuzioni ancora in corso quando apri Casama riavranno la loro attività, comprese quelle che iOS ha chiuso dopo 8 ore.

Vengono mostrate le esecuzioni che hai avviato su questo telefono o che sono ancora in corso quando apri l'app. Lo stesso vale per le esecuzioni che avvii su un altro dispositivo, come il Mac o la web app: pochi secondi dopo che ne avvii una, il server la mostra anche sul telefono (vedi [Bot avviati altrove](#bots-you-start-elsewhere)). Le routine non occupano la schermata di blocco.

### Disattivarla

Le Attività in tempo reale sono un'impostazione di iPhone: **Impostazioni → Casama → Attività in tempo reale**. Se sono disattivate, l'app mostra comunque ogni esecuzione dentro Casama.

## Android: una notifica live

Ogni esecuzione che avvii ha una notifica che resta finché il bot lavora:

- **Su Android 16 e versioni successive** diventa un **aggiornamento live**: un chip nella barra di stato con il tempo trascorso (o **In attesa** mentre il bot aspetta te) e una scheda in cima all'area notifiche e nella schermata di blocco.
- **Sulle versioni di Android precedenti**, o con gli aggiornamenti live disattivati per Casama, è una normale notifica che resta in cima con il bot, il passaggio e il tempo trascorso. Espandila per vedere i passaggi fatti finora.
- **Pulsanti:** **Ferma** e **Apri** mentre lavora. Quando serve il tuo OK: **Consenti**, **Rifiuta** ed **Esamina** (una richiesta ad alto rischio offre solo Esamina). Ferma, Consenti e Rifiuta funzionano senza portare Casama in primo piano, una volta sbloccato il telefono; se Casama non è in esecuzione, lo aprono nel punto in cui puoi finire.
- **Completata:** non è più fissata e si cancella da sola dopo 15 minuti. Un'esecuzione che hai fermato sparisce subito. Se la scorri via, per quell'esecuzione non ricompare.

Non emette mai suoni: ad avvisarti è la notifica della richiesta. Resta aggiornata anche con Casama chiusa, grazie al server, come su iPhone.

Il widget **Bot** mostra il bot in esecuzione, il suo passaggio e **Ferma** mentre qualcosa è in corso. Per tutti i widget, vedi [Widget e controlli](./widgets). Per gli smartwatch, vedi [Casama su Apple Watch](./apple-watch) e [Casama su Wear OS](./wear-os).

### Disattivarla

Tieni premuta la notifica, oppure vai in **Impostazioni → App → Casama → Notifiche**: disattiva **Bot al lavoro** per nascondere queste notifiche, oppure disattiva gli aggiornamenti live per avere quelle normali.

## Bot avviati altrove

Avvia un bot sul Mac, sulla web app o su un altro telefono e, pochi secondi dopo, compare anche nella schermata di blocco di questo telefono, con gli stessi aggiornamenti e lo stesso stato di completamento. Un telefono che mostra già l'esecuzione non ne riceve una seconda. Su iPhone serve iOS 17.2 o versioni successive.

Per non mostrare su questo telefono le esecuzioni di altri dispositivi, disattiva **Impostazioni → App → Bot avviati altrove** in Casama. Le esecuzioni che avvii su questo telefono vengono comunque mostrate. Se condividi un telefono, segue chi ha effettuato l'accesso per ultimo e si ferma quando esci dall'account.

## Cosa compare nella schermata di blocco

Su entrambi i telefoni: il nome del bot, il suo passaggio descritto in termini generici e i tempi. Mai cosa sta cercando, nomi di file, siti, messaggi o l'oggetto di una richiesta: queste cose restano nell'app. Su un server self-hosted con **Notifiche private** attive, neanche il nome del bot o il passaggio lasciano il tuo server (vedi [Usa il tuo server sul telefono](/self-hosting/remote-access#notifications)).
