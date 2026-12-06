# Passa a Casama Cloud

Sposta un intero spazio di lavoro dal tuo server a Casama Cloud, o viceversa. I tuoi bot, le chat, la memoria, le routine, i file e i computer vengono con lui. Nulla cambia finché non confermi una schermata che dice cosa cambierà, e la parte di partenza resta intatta finché lo spostamento non è completato.

Se vuoi solo i modelli di Casama e preferisci tenere il tuo server, vedi invece [Modelli di Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

Solo il proprietario dello spazio di lavoro può spostarlo.

## Passa a Casama Cloud

1. Apri **Impostazioni** e scegli **Sposta su Casama Cloud**.
2. Scegli **Sposta su Casama Cloud**, accedi con il tuo account Casama e scegli la destinazione:
   - **Un nuovo spazio di lavoro** parte vuoto su Casama Cloud, con il tuo nome.
   - **Uno spazio di lavoro che hai già** riceve gli elementi spostati accanto a quelli esistenti. Nulla viene sovrascritto, e ai nomi in conflitto viene aggiunto "(spostato)". Lo spazio di lavoro che paga già i modelli Cloud è una buona scelta.
3. Leggi la schermata di verifica. È gratuita, non cambia nulla e richiede meno di 30 secondi.
4. Scegli **Avvia spostamento**.
5. Segui l'avanzamento, oppure chiudi l'app. Lo spostamento prosegue senza di essa, e ricevi una notifica quando è completato o quando serve il tuo intervento.

Lo spostamento va dal tuo server a Casama Cloud, mai attraverso il telefono.

### La schermata di verifica

- **Pronto per lo spostamento** mostra le dimensioni e quanto tempo richiede all'incirca, e per quanto tempo i bot si fermano verso la fine. Se la pausa è lunga, lo segnala, e puoi scegliere un momento tranquillo.
- **Cosa viene trasferito** conta bot, chat, ricordi, routine, file, computer e persone.
- **Cosa richiede il tuo intervento dopo** elenca cosa devi fare dall'altra parte (vedi sotto).
- **Questo spazio di lavoro non rientra nel piano di destinazione** mostra cosa è in eccesso e quale piano va bene: persone, bot, computer o spazio di archiviazione. Scegli il piano su Casama Cloud, poi scegli **Verifica di nuovo**.
- **Aggiorna prima questo server** compare quando il tuo server è più vecchio di quello verso cui stai spostando. Aggiornalo (`casama selfhost update`, oppure dall'app desktop), poi verifica di nuovo.
- **Porta le mie chiavi** è attivo per impostazione predefinita. Vedi sotto.

### Cosa succede durante uno spostamento

1. **Copia.** I file e le cartelle home dei computer vengono copiati mentre tutto continua a funzionare.
2. **Pausa.** Bot, routine e canali si fermano per poco tempo, e la chat diventa di sola lettura. Vengono copiate le ultime modifiche, poi tutto passa dall'altra parte. Di solito circa 2 minuti per un server personale.
3. **Importazione.** Casama Cloud importa i dati e l'app passa a Cloud da sola.

A un mittente che chiama i webhook del vecchio server durante la pausa viene detto di riprovare più tardi.

## Cosa viene spostato e cosa no

| Viene trasferito | Richiede il tuo intervento dopo |
| --- | --- |
| Bot, chat, esecuzioni ed eventi | Connessioni alle app (Google, Slack e simili): accedi di nuovo. Appartengono alle registrazioni delle app del tuo server e non possono essere spostate |
| Memoria (subito ricercabile per parole; **La memoria si sta aggiornando** finché la reindicizzazione non termina, qualche minuto) | Piani ChatGPT collegati a una persona: accedi di nuovo a ChatGPT |
| Routine, file, app e relativi dati, plugin, impostazioni | Persone: i membri vengono abbinati agli account Casama tramite email. Gli altri ricevono un invito via email e compaiono come "(invitato)" finché non accettano |
| La cartella home di ogni computer | I computer ripartono da zero, con la cartella home ripristinata. I pacchetti che hai installato nel sistema non ci sono |
| Chiavi dei modelli e delle app di chat, con **Porta le mie chiavi** | Approvazioni, accesso completo e accesso al dispositivo partono dai valori predefiniti del nuovo server. Controllali per ogni bot |

Plugin e app, all'arrivo, passano gli stessi controlli di un'installazione dalla galleria.

### Porta le mie chiavi

Con **Porta le mie chiavi** attivo, le tue chiavi dei modelli e delle app di chat (Telegram, Slack e così via) viaggiano da server a server, sigillate in modo che solo il nuovo server possa leggerle. Un bot Telegram viene indirizzato alla sua nuova sede quando la sua chiave viene trasferita. Se l'opzione è disattivata, aggiungi di nuovo le chiavi dall'altra parte. La schermata di verifica dice quante chiavi vengono trasferite.

## La pausa

Per un tipico server personale la pausa dura meno di 5 minuti, e la schermata di verifica ti indica prima il tempo reale. Durante la pausa, bot, routine e canali aspettano, e la chat è di sola lettura. Un mittente che chiama i tuoi webhook in quel momento riceve una risposta "riprova più tardi" e ritenta. Nulla viene eseguito due volte: dopo il passaggio, solo un server esegue le tue routine e i tuoi canali.

## Il vecchio server dopo lo spostamento

- Diventa **di sola lettura**, con "Questo spazio di lavoro è stato spostato" e un pulsante per accedere a Casama Cloud, oppure per **Vedere la vecchia copia**.
- Le sue routine, i canali e i modelli di Casama Cloud sono disattivati.
- Per 30 giorni **inoltra i webhook in arrivo** a Casama Cloud, finché resta in esecuzione. Appena puoi, comunica a ogni mittente il nuovo indirizzo dei webhook; l'elenco di controllo li riporta.
- Gli altri dispositivi collegati a esso vedono **Questo spazio di lavoro è stato spostato**, con un tocco per passare al nuovo.
- Dopo 30 giorni, rimuovilo. Nell'app desktop basta un tocco.
- Le app troppo vecchie per conoscere gli spostamenti mostrano comunque un messaggio semplice: "Questo spazio di lavoro è stato spostato. Aggiorna l'app o accedi su casama.ai".

Uno spazio di lavoro si sposta una sola volta. Se avvii di nuovo lo stesso spostamento, ti viene detto quando è già stato spostato, invece di creare una copia.

## Quando qualcosa va storto

Se uno spostamento si interrompe, la schermata mostra **Lo spostamento si è interrotto** e "Qui non è cambiato nulla: questo spazio di lavoro continua a funzionare." Il vecchio server prosegue da solo, la copia parziale dall'altra parte viene rimossa e non viene addebitato nulla. Scegli **Riprova**: riprende da dove si era fermato, mantenendo ciò che è già arrivato. Se il codice di spostamento è scaduto, te ne chiede uno nuovo.

## Sposta sul mio server

Per chi vuole lasciare Casama Cloud, o spostarsi tra due server propri.

1. Sul server che riceverà lo spazio di lavoro, apri **Impostazioni** e scegli **Porta qui uno spazio di lavoro**. Mostra l'indirizzo del server e un codice di spostamento. Il codice funziona una sola volta, fino all'ora indicata. Non hai ancora un server? Nelle app desktop che possono installarne uno (l'app per Mac da casama.ai, Windows e Linux), scegli prima **Installa Casama Server**. Le app del Mac App Store, iOS, Android e web accettano solo l'indirizzo di un server già in funzione.
2. Nello spazio di lavoro che stai spostando, apri **Impostazioni** e scegli **Sposta sul mio server**.
3. Inserisci l'indirizzo e il codice di spostamento, poi scegli **Verifica**.
4. Leggi la schermata di verifica come sopra, poi scegli **Avvia spostamento**.

La stessa verifica, la pausa e il passaggio avvengono nella direzione opposta. Poi:

- Lo spazio di lavoro su Casama Cloud diventa di sola lettura per 30 giorni, poi segue il consueto periodo di tolleranza prima dell'eliminazione. Vedi [Privacy e sicurezza](/guide/privacy).

## Abbonamenti

I piani restano dove sono. Uno spostamento non sposta mai un pagamento.

- **Passaggio a Casama Cloud:** i tuoi bot usano il piano Cloud dello spazio di lavoro. Se pagavi una licenza aziendale per il vecchio server, annullala quando non ti serve più. Vedi [Licenze](/self-hosting/licenses).
- **Ritorno al tuo server:** il tuo piano Casama Cloud continua a rinnovarsi. Scegli **Gestisci piano** nella schermata finale e annullalo quando ti sei sistemato. Se vuoi i modelli di Casama sul tuo server, mantienilo e attiva i modelli di Casama Cloud.
- **I piani acquistati in un app store** non possono essere annullati da Casama. **Gestisci piano** apre la pagina degli abbonamenti dello store.

## Vedi anche

- [Modelli, computer e crediti di Casama Cloud](/self-hosting/casama-link-cloud)
- [Cosa torna a casa](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Licenze](/self-hosting/licenses)
- [Aggiornamenti e rollback](/self-hosting/updates)
- [Operazioni](/self-hosting/operations)
