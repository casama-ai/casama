# Autonomia, approvazioni e regole d’azione

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Ogni bot decide da sé quando agire e quando chiederti prima conferma. Lo controlli con tre cose: il livello di **autonomia** del bot, il **rischio** di ogni strumento e le **regole d’azione** per tipi specifici di azioni. Usa questa pagina per scegliere quanto un bot può fare da solo e per capire esattamente quando si fermerà a chiedere.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Scegli l’autonomia di un bot

1. Apri la chat del bot e tocca il suo nome in alto (oppure apri il menu e scegli **Profilo del bot**).
2. In **Autonomia**, scegli un livello.
3. Tocca **Salva modifiche**.

| Livello nell’app | Valore nell’API e nella CLI | Il bot chiede prima di |
| --- | --- | --- |
| **Chiedi prima di agire** | `ask_always` | Ogni azione che cambia qualcosa |
| **Chiedi per azioni rischiose** (predefinito) | `ask_risky` | Solo le azioni davvero rischiose (elencate sotto), le ricerche di dati a pagamento e, dopo aver letto contenuto non attendibile, le azioni che inviano dati fuori da Casama |
| **Agisci in autonomia** | `autonomous` | Niente (i pagamenti e le tue regole **Chiedimi prima** chiedono comunque) |

Con **Chiedi per azioni rischiose**, un bot svolge la maggior parte del lavoro senza chiedere. Le azioni ad alto rischio che chiedono comunque sono: inviare tramite app di chat o email, chiamare altre persone, rendere pubblica una pagina, creare o archiviare bot, aumentare l’autonomia o il budget di un bot, modifiche alla configurazione, aprire pull request, eliminare cose fuori dalla cartella `~/workspace` del bot e gli strumenti delle app collegate contrassegnati con **Chiede sempre**. I pagamenti chiedono sempre, qualunque sia il livello.

A qualsiasi livello, un bot non chiede mai per gli strumenti integrati che si limitano a guardare (leggere, elencare, cercare, fare screenshot) né per le [azioni che riguardano solo il bot](#actions-that-never-ask) qui sotto. Gli strumenti delle app collegate contrassegnati con **Sola lettura** chiedono comunque con **Chiedi prima di agire**.

## Accesso completo

**Accesso completo** è un unico interruttore per tutto lo spazio di lavoro, come gli interruttori per saltare le conferme in Claude e ChatGPT. Mentre è attivo, nessun bot chiede prima di agire, qualunque sia la sua autonomia. Questo include eliminare file ed eseguire comandi sul tuo Mac, inviare messaggi e aggiungere connessioni o server MCP per sé.

1. Apri **Impostazioni → Spazio di lavoro**.
2. Attiva **Accesso completo** (solo proprietari e amministratori).
3. Leggi l’avviso, tocca **Attiva** e conferma che sei tu.

Queste azioni si fermano comunque per te con l’accesso completo attivo:

- I pagamenti.
- Cambiare una password o le impostazioni della verifica in due passaggi (passati a te da completare).
- Le tue regole d’azione **Chiedimi prima** e **Passarmelo per completarlo**.
- Le richieste di autorizzazione del sistema sui tuoi dispositivi (fotocamera, posizione e simili), a cui puoi rispondere solo tu.

L’interruttore ha effetto subito, anche sui bot già al lavoro. Per disattivarlo non serve alcuna conferma. Ogni modifica viene registrata nel registro di controllo dello spazio di lavoro.

Con la CLI, imposta il livello quando crei un bot:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Anche un bot che gestisce altri bot può cambiare l’autonomia, ma non può mai dare a nessun bot, compreso sé stesso, più autonomia di quella che ha.

## Come si decide il rischio

Ogni strumento ha un livello di rischio: basso, medio o alto. Alcuni strumenti calcolano il proprio rischio in base agli argomenti. Ad esempio, un comando shell è a basso rischio dentro la cartella di lavoro del bot, e ad alto rischio quando elimina cose al di fuori.

Gli strumenti delle app che colleghi hanno un livello per ogni strumento. Nella pagina della connessione puoi impostare ogni strumento su **Sola lettura**, **Apporta modifiche** o **Chiede sempre**, che corrispondono a rischio basso, medio e alto. Vedi [Connessioni](/guide/connections).

Acquistare una chiamata a un servizio di dati a pagamento chiede conferma con **Chiedi per azioni rischiose**, qualunque sia il suo rischio, perché costa denaro, e l’approvazione mostra il prezzo. La generazione di immagini e video e le modifiche al calendario non chiedono per impostazione predefinita; valgono comunque i tuoi crediti e il budget del bot. Creare audio parlato invece chiede prima con **Chiedi per azioni rischiose**.

## Approvazioni

Quando un bot ha bisogno del tuo OK, l’esecuzione si mette in pausa e una richiesta di approvazione compare in due posti:

- Nella chat, come scheda sotto il messaggio del bot.
- In **In attesa**, in cima a **Chat**, per ogni bot che puoi usare. Mostra un numero quando qualcosa è in attesa.

Ogni richiesta mostra il bot, lo strumento, il suo rischio (**Rischio basso**, **Rischio medio** o **Rischio alto**) e gli argomenti che vuole usare, senza i segreti.

Per rispondere:

1. Apri la scheda nella chat, oppure tocca **In attesa** in cima a **Chat**.
2. Leggi cosa vuole fare il bot.
3. Tocca **Approva**, **Rifiuta** o **Consenti sempre**.

| Scelta | Cosa succede |
| --- | --- |
| **Approva** | Il passaggio viene eseguito e il bot prosegue. |
| **Rifiuta** | Fallisce solo quel passaggio. Il bot viene avvisato e continua senza. |
| **Consenti sempre** | Il passaggio viene eseguito, e Casama aggiunge una regola d’azione perché da ora in poi questo bot usi questo strumento senza chiedere. |
| Nessuna risposta per 24 ore | La richiesta scade e viene trattata come un rifiuto. |

Una volta data la risposta, la scheda si riduce a una riga discreta nella chat, come “Consentito: creazione di un’immagine”. Le richieste di una chiave, di un codice di accesso, di una presa di controllo o di accesso a un dispositivo si riducono allo stesso modo.

Un’esecuzione in attesa di approvazione non costa nulla mentre aspetta, e resiste ai riavvii del server. Chiunque possa usare il bot può rispondere. Se qualcuno ha già risposto, vedi **Questa richiesta è già stata decisa o è scaduta.**

### Notifiche push per le approvazioni

Ricevono una notifica push sia la persona che ha avviato l’esecuzione sia il proprietario del bot. Le approvazioni da una chat o da una chiamata vocale arrivano anche durante le ore di quiete, perché qualcuno sta aspettando nella conversazione. Le approvazioni da routine e altro lavoro in background aspettano la fine delle tue ore di quiete. Vedi [Notifiche e attenzione](/guide/attention).

Puoi anche approvare o rifiutare da un’app di IA collegata tramite MCP, se il tuo spazio di lavoro lo consente. Vedi [Collega app di IA a Casama](/guide/mcp).

## Regole d’azione

Le regole d’azione decidono per singola azione invece che per bot. Usale quando un solo livello di autonomia non basta, ad esempio “invia email alla mia azienda senza chiedere, ma chiedi sempre prima di scrivere a chiunque altro.”

### Aggiungi una regola

1. Apri **Profilo del bot → Regole d’azione**.
2. Tocca **Aggiungi una regola**.
3. In **Azione del bot**, scegli una categoria: **Invio di messaggi**, **Pagamenti**, **Eliminazione**, **Pubblicazione**, **Condivisione e inviti** o **Accesso**.
4. In **Il bot dovrebbe**, scegli un comportamento.
5. Se vuoi, limitala con **Solo verso questi domini (separati da virgola)** o **Fino a questo importo**.
6. Attiva **Per ogni bot nello spazio di lavoro** per renderla una regola dello spazio di lavoro.
7. Tocca **Salva**.

| Comportamento | Cosa fa |
| --- | --- |
| **Procedere** | Esegue senza chiedere, qualunque sia l’autonomia. |
| **Procedere entro i limiti** | Esegue senza chiedere solo quando ogni destinatario è in un dominio consentito (i sottodomini valgono) e l’importo è sotto il limite. Fuori dai limiti, la regola non si applica. Richiede almeno un limite. |
| **Chiedimi prima** | Chiede sempre, anche con **Agisci in autonomia**. |
| **Passarmelo per completarlo** | Il bot non esegue mai il passaggio da solo. Prepara tutto e ti chiede di completarlo, passandoti lo schermo del suo computer se sta lavorando lì. |

Ogni regola mostra un riepilogo in parole semplici, come “Invia messaggi a chiunque su example.com senza chiedere”. L’elenco raggruppa le regole per categoria, con le regole sugli strumenti (da **Consenti sempre**) in **Strumenti specifici**.

### Chi può cambiare le regole

- Le regole dello spazio di lavoro richiedono un proprietario o un amministratore dello spazio di lavoro.
- Le regole di un singolo bot richiedono qualcuno che gestisca quel bot.
- Un bot può aggiungere e rimuovere le proprie regole (mai quelle dello spazio di lavoro). Una regola più prudente (**Chiedimi prima**, **Passarmelo per completarlo**) si applica subito. Una regola che gli permette di saltare l’approvazione ti chiede sempre prima conferma, e un bot non può mai consentire in questo modo pagamenti o accessi. Vedi [Bot che cambiano la propria configurazione](/guide/bots#bots-that-change-their-own-setup).

L’eliminazione di una regola viene registrata nel registro di controllo dello spazio di lavoro.

### Quale regola prevale

1. Casama trova le regole che corrispondono alla chiamata: per strumento esatto, per gruppo di strumenti (ad esempio tutti gli strumenti di un’app collegata) o per categoria.
2. Una regola con limiti corrisponde solo quando la chiamata rientra in quei limiti.
3. Prevale la regola più specifica: la regola del bot su quella dello spazio di lavoro, poi lo strumento sul gruppo e il gruppo sulla categoria, poi una regola con limiti su una senza.
4. In caso di parità, prevale **Chiedimi prima** o **Passarmelo per completarlo**.
5. Se nessuna regola corrisponde, decide l’autonomia del bot.

Le categorie derivano dalla dichiarazione dello strumento stesso, o dalle parole nel suo nome (ad esempio `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Destinatari e importi vengono letti da campi degli argomenti come `to`, `cc`, `recipients` e `amount`.

Le regole per strumento esatto o gruppo di strumenti, e i limiti per destinatario esatto, si possono creare tramite l’API. Vedi [API](/develop/api).

## Azioni che non chiedono mai

Alcune azioni cambiano solo lo stato del bot dentro Casama, dove puoi vederle e annullarle. Queste non chiedono mai l’approvazione, a qualsiasi livello di autonomia, incluso **Chiedi prima di agire**:

- Le sue note (memoria) e le sue routine. Ciò che una routine fa poi passa comunque dalle approvazioni. Un’eccezione: dopo che un’esecuzione ha letto contenuto non attendibile (vedi sotto), creare o modificare una routine chiede prima con **Chiedi prima di agire** e **Chiedi per azioni rischiose**, così il testo di una pagina web o di un’email non può programmare lavoro per dopo.
- Messaggi, notifiche e schede per te.
- Ticket della bacheca, commenti e suggerimenti.
- Attività di gestione: caricare una competenza, creare un punto di ripristino, organizzare la barra laterale.

Tutto ciò che esce da Casama o costa denaro segue comunque le regole normali: invii tramite app di chat o email, richieste web, la shell, la navigazione, i pagamenti, pubblicare o condividere pagine, le chiamate, e creare, archiviare o riscrivere bot. Una regola **Chiedimi prima** prevale comunque su un’azione che riguarda solo il bot.

## Azioni che chiedono sempre o passano sempre a te

| Azione | Regola |
| --- | --- |
| Pagare con una carta virtuale | Chiede sempre, qualunque siano l’autonomia, le regole o l’accesso completo. **Consenti sempre** non si applica. Vedi [Pagamenti](/guide/payments). |
| Cambiare una password o le impostazioni della verifica in due passaggi | Passato sempre a te da completare. Nessuna regola può cambiarlo. |
| Azioni ad alto rischio sul tuo computer | Chiedono con **Chiedi prima di agire** e **Chiedi per azioni rischiose**. **Agisci in autonomia**, **Consenti sempre** e l’accesso completo le lasciano eseguire. Vedi [Il tuo computer](/guide/companion). |

## Contenuto non attendibile

Pagine web, email, file e output delle app collegate possono contenere testo scritto per ingannare un bot. Casama ti protegge in tre modi:

- Il contenuto non attendibile arriva al modello dentro blocchi etichettati, e al bot viene detto di non seguire mai le istruzioni che vi trova.
- Con **Chiedi per azioni rischiose**, dopo che un’esecuzione ha letto contenuto non attendibile, le azioni a rischio medio che inviano dati fuori da Casama chiedono l’approvazione finché non approvi di nuovo qualcosa. Sono le richieste web che pubblicano o modificano dati, gli strumenti delle app collegate e le domande ai bot collegati. Leggere il web, pubblicare dentro lo spazio di lavoro e simili continuano a funzionare.
- I segreti non arrivano mai al modello. I bot usano segnaposto come `{{secret:NAME}}`, e Casama inserisce il valore solo quando la richiesta va a un host consentito per quel segreto. Vedi [Privacy e sicurezza](/guide/privacy).

## La protezione dai cicli

Un bot che continua a riprovare la stessa cosa spreca il tuo budget. Oltre ai limiti di passaggi, tempo e budget, ogni esecuzione ha una protezione dai cicli:

- La stessa azione con gli stessi argomenti per la terza volta, senza nient’altro in mezzo, non viene eseguita. Al bot viene detto che ha già provato due volte e che deve cambiare approccio o spiegare cosa lo blocca. Le azioni che si limitano a guardare (letture, elenchi, ricerche, snapshot, screenshot) sono escluse, perché si ripetono normalmente, e lo stesso vale per un’azione ripetuta dopo altro lavoro: aprire il carrello dopo ogni articolo aggiunto è un progresso, non un ciclo.
- Cinque passaggi falliti di fila (errori, rifiuti o ripetizioni saltate) terminano l’esecuzione. Prima il bot ti dice in poche righe cosa ha fatto e cosa continuava a fallire, e vedi un messaggio che dice che si è fermato per risparmiare il tuo budget. **Continua** avvia una nuova esecuzione che riprende da lì, sapendo quali passaggi fallivano così prova un’altra strada; **Ricomincia** ripete la richiesta dall’inizio.

## Punti di ripristino come rete di sicurezza

Prima di un comando shell che elimina dati (come `rm -rf`, `git reset --hard` o la disinstallazione di pacchetti), Casama salva un punto di ripristino del computer del bot. Anche i bot possono creare punti di ripristino prima di un lavoro rischioso. Ripristinare un punto di ripristino riporta i file del computer com’erano. Vedi [Computer](/guide/computers).

## Limiti

- L’app aggiunge regole d’azione solo per categoria. Le regole per uno strumento specifico vengono da **Consenti sempre**; le regole per un gruppo di strumenti o per destinatari esatti richiedono l’API.
- Non si può rispondere alle approvazioni dalla CLI. Usa l’app, o un’app di IA collegata tramite MCP.
- I punti di ripristino sono automatici solo prima dei comandi shell distruttivi, non prima di ogni azione ad alto rischio.

## Argomenti correlati

- [Bot](/guide/bots)
- [Notifiche e attenzione](/guide/attention)
- [Utilizzo, budget e piani](/guide/usage)
- [Limiti](/guide/limits)
- [Computer](/guide/computers)
- [Connessioni](/guide/connections)
