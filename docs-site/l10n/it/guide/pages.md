# Pagine

Una pagina è una piccola pagina web che un bot pubblica per te: un report, una dashboard, un tracker, un sito o un gioco. Chiedila quando una risposta funziona meglio come qualcosa da guardare, conservare, giocare o condividere che come messaggio in chat: un riepilogo settimanale delle vendite, un tracker di progetto, un itinerario di viaggio, un modulo di iscrizione, un piccolo gioco per il browser. Le pagine si aprono nel browser, restano private finché non le condividi e vengono conservate nella [Libreria](/guide/library).

## Chiedi una pagina a un bot

<ReelStrip :ids="['e1', 'e2']" />

Chiedilo in chat, ad esempio: "Crea una pagina che tenga traccia dei nostri bug aperti per gravità, e aggiornala ogni mattina."

Il bot scrive la pagina e la pubblica. La risposta mostra una scheda della pagina (**Pagina · Tocca per aprire**). Toccala per aprire la pagina. Sotto il passaggio di pubblicazione del bot, **Mostra nella Libreria** apre la Libreria sui siti e giochi di quel bot. Se più avanti in una chat chiedi una pagina esistente, il bot te la consegna di nuovo come scheda da toccare per aprirla.

Una nuova pagina è privata, a meno che al bot non sia stato chiesto di condividerla con lo spazio di lavoro.

Una pagina può aggiornarsi da sola secondo una pianificazione. Il bot collega una routine che aggiorna i dati della pagina mentre il layout resta lo stesso.

Per cambiare una pagina, chiedilo al bot, oppure aprila nella Libreria e tocca **Modifica**. Il bot può sostituire il layout, aggiornare solo i dati o cambiare chi può vederla. I bot possono modificare solo le proprie pagine.

## Siti e giochi

Per un sito o un gioco con immagini, suoni, script e stili propri, il bot crea una cartella sul suo computer con un `index.html` e pubblica l'intera cartella. Chiedi "un piccolo gioco a cui giocare nel browser" o "un sito di una pagina per la mia attività".

- Un sito o un gioco può avere fino a 300 file e 25 MB in totale.
- I suoi file si caricano solo dall'indirizzo delle pagine di Casama. Non si può caricare nulla da altri siti.
- Nella Libreria, il pulsante principale di un gioco è **Riproduci**; le altre pagine mostrano **Apri**.
- Pubblicare di nuovo la pagina come singolo file HTML ne elimina i file.

Per mettere un sito sul web a un indirizzo che le persone possono digitare, come `crumb-bakery.<sites domain>`, o sul tuo dominio, usa **Pubblica sul web**. Vedi [Siti e domini](/guide/sites-and-domains).

Il codice e gli altri file di lavoro restano sul computer del bot. Per conservarne una copia che sopravviva al computer, chiedi al bot di tenere la cartella nella tua Libreria. Vedi [Progetti](/guide/projects#files-and-code).

## Pagine che raccolgono dati

Una pagina può raccogliere risposte, come un foglio di iscrizione, una conferma di partecipazione, un modulo di feedback o un quiz. Chiedila e di' cosa deve succedere con ogni risposta: “Crea una pagina di conferma per la cena di sabato e avvisami ogni volta che qualcuno risponde.”

- Le risposte vanno solo all'indirizzo della pagina stessa, mai a un altro sito.
- Ogni risposta può arrivare a 64 KB. Su una pagina pubblica, ogni visitatore può inviare fino a 20 risposte all'ora.
- Il bot legge le risposte quando lo chiedi ("chi si è iscritto finora?"). Se gli hai detto cosa fare con ogni risposta, una routine avvia un'esecuzione per ogni nuova risposta. Vedi [Routine](/guide/routines).
- Le risposte possono essere lette, tramite il bot, dalla persona per cui è stata creata la pagina e da chi gestisce il bot. In uno spazio di lavoro che crittografa i propri contenuti, vengono crittografate come gli altri contenuti. Vedi [Privacy](/guide/privacy#encrypt-workspace-content).

Ai bot viene detto di non chiedere mai password, numeri di carta o altri segreti in una pagina. Considera le risposte da una pagina pubblica come provenienti da sconosciuti.

Una pagina raccoglie dati solo se il bot la pubblica in quel modo. Le altre pagine non possono inviare nulla.

## Trova e apri le pagine

- **Tutte le pagine:** apri **Libreria** e scegli **Siti e giochi**.
- **Le pagine di un bot:** apri il suo **Profilo del bot** → **Libreria**.
- **Da una chat:** tocca la scheda della pagina, oppure tienila premuta (o fai clic destro) e scegli **Mostra nella Libreria**.

Le pagine si aprono nel browser, mai dentro le schermate dell'app:

| Piattaforma | Dove si apre una pagina |
| --- | --- |
| iOS | Safari View Controller, dentro l'app |
| Android | Chrome Custom Tabs, dentro l'app |
| macOS, Windows, Linux | Il tuo browser predefinito |
| Web | Una nuova scheda |

Per le pagine private e dello spazio di lavoro, l'app riceve un link monouso che funziona per 60 secondi e solo per te. Il browser mantiene poi l'accesso a quella pagina per 30 minuti. L'accesso viene ricontrollato a ogni caricamento, quindi togliere l'accesso a qualcuno ha effetto subito.

## Condividi una pagina

Ogni pagina ha uno di tre livelli di visibilità:

| Visibilità | Chi può aprirla |
| --- | --- |
| **Solo io** | La persona per cui è stata creata la pagina, più chi gestisce il bot. |
| **Spazio di lavoro** | Tutti quelli che possono vedere il bot. |
| **Chiunque abbia il link** | Chiunque abbia il link pubblico, con o senza accesso. |

Per rendere pubblica una pagina:

1. Apri la pagina nella **Libreria**, poi apri il menu **…** → **Chi può vederlo** → **Chiunque abbia il link**.
2. Conferma **Rendi pubblica**. Compare il **Link pubblico**, già copiato per te.

I link pubblici sono nascosti ai motori di ricerca, e ogni pagina pubblica offre ai visitatori un modo per segnalarla. Per ritirare un link, imposta la pagina su **Solo io** o **Spazio di lavoro**; il vecchio link smette di funzionare. Rendendola di nuovo pubblica si crea un nuovo link.

Anche un bot può condividere una pagina. Rendere pubblica una pagina è un'azione ad alto rischio, e condividerla con lo spazio di lavoro è a rischio medio. Entrambe seguono l'autonomia del bot e qualsiasi regola sulle azioni **Condivisione e inviti**. Vedi [Autonomia e approvazioni](/guide/autonomy).

Chiunque possa aprire una pagina può esportarla. Cambiarne la visibilità o eliminarla spetta alla persona per cui è stata creata, a chi gestisce il bot e agli amministratori dello spazio di lavoro. Rendere pubblica una pagina, o ritirarla, viene registrato nel registro di controllo.

Vedi [Condividi qualcosa](/guide/library#share-something) per i link pubblici e le segnalazioni.

## Esporta un PDF

Apri la pagina nella **Libreria**, poi apri il menu **…** → **Esporta PDF**. Il PDF è la stessa pagina, stampata dal server, e si apre dove si aprono le pagine.

## Elimina una pagina

Apri la pagina nella **Libreria**, poi apri il menu **…** → **Elimina**. Sparisce subito dalla Libreria, e **Annulla** la ripristina. Dopo 30 giorni viene rimossa per sempre.

Fino ad allora, un link pubblico alla pagina continua a funzionare e la sua routine di aggiornamento continua a girare. Per fermarli subito, imposta la pagina su **Solo io** e disattiva la routine in **Routine** prima di eliminarla.

## Cosa può e non può fare una pagina

Una pagina è un documento HTML con un blocco di dati JSON, più i propri file nel caso di un sito o un gioco. La stessa pagina serve l'app, i link pubblici e l'esportazione in PDF.

- **Nessuna richiesta esterna.** Le pagine non possono caricare script, stili, immagini o dati da altri siti. Una pagina composta da un solo file deve incorporare immagini e font; un sito o un gioco li carica dai propri file. Solo le [pagine che raccolgono dati](#pages-that-take-input) possono inviare qualcosa, e solo al proprio indirizzo.
- **Nessuna azione di Casama.** I pulsanti di una pagina non possono chiamare Casama o il bot. Per agire su ciò che vedi, torna alla chat.
- **Tema.** Le pagine non adottano il tema dell'app. Ai bot viene chiesto di usare i colori chiari e scuri forniti da Casama, così le pagine seguono la modalità chiara o scura del sistema.
- **Dimensioni.** L'HTML può arrivare a 2 MB e i dati a 1 MB. I file di un sito o di un gioco possono aggiungere fino a 25 MB.
- **Versioni.** Casama conserva le ultime 20 versioni di ogni pagina.
- **Spazio.** Su Casama Cloud le pagine contano per lo spazio della Libreria dello spazio di lavoro. Vedi [Spazio di archiviazione](/guide/library#storage).

## Per chi fa self-hosting

Le pagine vengono servite da un indirizzo proprio, separato dall'app, quindi una pagina non può mai toccare la tua sessione di Casama. Imposta `PAGES_URL` sul suo indirizzo pubblico e `PAGES_PORT` per servirla dal processo dell'API. I file di un sito o di un gioco vengono conservati nell'object store della Libreria; vedi [La Libreria per chi fa self-hosting](/guide/library#for-self-hosters). L'esportazione in PDF gira in un container separato: attiva il profilo Compose `pdf` e imposta `PDF_RENDERER_URL=http://pdf:3000`. Vedi [PDF delle pagine](/self-hosting/configuration#page-pdfs).

## Limiti

- Su un server self-hosted, **Esporta PDF** non funziona finché l'amministratore del server non attiva il profilo `pdf`.
- L'app non imposta una scadenza sui link pubblici, non ripristina versioni precedenti e non elenca le risposte di una pagina. Scadenza e versioni precedenti sono disponibili tramite l'API (`PATCH /v1/pages/{id}` con `expires_in_days`, e `POST /v1/pages/{id}/revert`); per le risposte chiedi al bot.
- I siti non possono eseguire codice su un server. Per i domini personalizzati, vedi [Siti e domini](/guide/sites-and-domains).
- Quando un sito viene pubblicato di nuovo, i file delle versioni precedenti restano archiviati finché la pagina non viene eliminata.

## Correlati

- [La Libreria](/guide/library)
- [Chattare con un bot](/guide/chat)
- [Routine](/guide/routines)
- [Autonomia e approvazioni](/guide/autonomy)
- [API](/develop/api)
