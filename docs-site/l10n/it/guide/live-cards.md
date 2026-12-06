# Schede live: meteo, prezzi e altro

Chiedi a un bot il meteo, un prezzo, un tasso di cambio o l'ora in un altro posto e ti risponde con una **scheda di dati reali** e una frase, non con un paragrafo messo insieme dai risultati di ricerca. Ogni scheda dice da dove vengono i suoi numeri e a quando risalgono, e si aggiorna da sola mentre la guardi.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Cosa mostrano i bot come schede

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Chiedi | Ricevi |
|---|---|
| Il meteo adesso, oggi, domani, in un giorno della settimana o per tutta la settimana | Una scheda meteo con il cielo com'è adesso, le prossime ore, probabilità di pioggia, vento, UV e tramonto; passa da Ora a Oggi, Domani e 7 giorni |
| Qualità dell'aria, alba e tramonto, la luna | La qualità dell'aria con la sua fascia e gli inquinanti; una scheda sole e luna con l'ora d'oro e la fase lunare |
| Allerte meteo (USA) | Le allerte in vigore, con cosa fare |
| Un titolo, un indice o una criptovaluta (AAPL, PSEi, Bitcoin) | Una scheda prezzi con un grafico da scorrere, intervalli da 1 giorno a 5 anni e le escursioni del giorno e dell'anno; più titoli insieme formano una watchlist |
| I titoli che si muovono di più, il mercato oggi | Migliori rialzi, peggiori ribassi e i più scambiati; i principali indici, oro, petrolio e bitcoin |
| Cambio di valuta (da USD a PHP) | Un convertitore in cui digitare e invertire le valute, con l'andamento degli ultimi 30 giorni |
| L'ora in altri luoghi, o l'orario di una riunione tra fusi diversi | Un orologio mondiale che continua a scorrere |
| Festività | Le prossime, con i ponti segnalati |
| Terremoti, tifoni e tempeste | Una mappa e un elenco, prima i più vicini |
| Una parola, una persona, un luogo o una cosa | Una scheda del dizionario (con la pronuncia) o un riassunto enciclopedico |
| Un libro | La copertina, l'autore, l'anno e la valutazione |
| Prezzi dei voli in date precise ("volo più economico da Manila a Tokyo dal 12 al 19 marzo") | Una scheda tariffe con prezzi reali, compagnie aeree, orari e scali; una fascia con i giorni attorno alla tua data; ordina e filtra (più economico, più veloce, diretto, fascia oraria, compagnia aerea, bagaglio incluso); tocca una tariffa per vedere ogni volo e scalo; **Prenota** apre la pagina di prenotazione |
| Il giorno più economico per volare ("quando costa meno andare a Tokyo a marzo?") | Un calendario del mese con il prezzo più basso di ogni giorno, segnato come basso, nella norma o alto; tocca un giorno per vederne le tariffe |
| Dove andare (“dove posso volare da Manila a meno di 8.000 ₱ a marzo?”, “le mete più economiche in Giappone”) | Una mappa e un elenco delle mete più economiche, una tariffa per città; tocca un luogo per vederne le date |
| Un'opzione nel dettaglio ("parlami della seconda") | Ogni volo, gli scali tra un volo e l'altro, i bagagli e tutto ciò che merita un secondo sguardo |
| Prenotare ora o aspettare ("è un buon prezzo per Manila–Tokyo a marzo?") | Una scheda dell'andamento dei prezzi: la tariffa più bassa di adesso, la fascia abituale di Google Flights per il viaggio con la posizione del prezzo di oggi e come si è mosso il prezzo. Conta come una ricerca su Google Flights |
| I tuoi monitoraggi dei prezzi ("come vanno i miei monitoraggi dei prezzi?") | Ogni viaggio, hotel o prodotto monitorato con il prezzo attuale, come si è mosso, l'obiettivo e quando finisce |
| Dove dormire (“hotel a Shinjuku dal 12 al 15 marzo a meno di 8.000 ₱”) | Una scheda alloggi con prezzi reali da molti siti di prenotazione: foto, stelle, valutazione degli ospiti, distanza, il sito più economico e le sue condizioni; ordina e filtra (più economico, più votato, più vicino, cancellazione gratuita, colazione), una mappa con i prezzi e il confronto fino a quattro affiancati |
| Un hotel ("quanto costa l'Hotel Gracery dal 12 al 15 marzo?", "parlami del secondo") | Il prezzo di ogni sito di prenotazione con le sue condizioni (cancellazione gratuita, colazione, pagamento in hotel), i servizi e una mappa. Chiedi foto, recensioni o cosa c'è nei dintorni e viene aggiunta la sua pagina di Google, che conta come una ricerca su Google |
| Quando andare ("quando costa meno Tokyo?") | I prezzi degli hotel mese per mese per 3, 4 e 5 stelle, con il mese più economico segnalato. Una previsione, non prezzi in tempo reale |
| Cose da comprare ("auricolari wireless a meno di ₱2,000") | Una scheda prodotti dai negozi del tuo paese: immagine, prezzo, eventuale sconto, valutazione e negozio; ordina e filtra per negozio; confronta fino a quattro prodotti |
| Dove costa meno ("dove costa meno il terzo?") | Un prodotto con prezzo, costo di spedizione e totale in ogni negozio, a partire dal più basso, con cos'è e cosa dicono gli acquirenti |
| Prenotare un alloggio o comprare qualcosa ("prenota il secondo", oppure **Prenota per me** sulla scheda di un hotel, **Acquista per me** su quella di un prodotto) | Prima di pagare qualsiasi cosa, una scheda **Controlla prima che io paghi** con cos'è, il venditore, le date o la quantità e il totale. Non si paga nulla finché non tocchi **Conferma e paga**; **Cambia** o **Annulla** lo ferma. Poi il bot effettua la prenotazione o l'acquisto nel suo browser |
| Una prenotazione o un ordine che ha fatto, o un'email di conferma che ha letto | Una scheda **La tua prenotazione** (sito, check-in e check-out, il numero di conferma da copiare, quanto è stato pagato) o una scheda dell'ordine con il numero e lo stato: ordinato, spedito, in consegna, consegnato |
| Il numero di tracciamento di un pacco | Dove si trova, da DHL o da un servizio di tracciamento se il server li ha; altrimenti pulsanti **Traccia su …** per la pagina del corriere, che il bot può anche aprire nel browser del suo computer e leggere per te |
| Risultati e classifiche (NBA, EPL, LaLiga, F1 e altro) | Le partite di oggi con i risultati in diretta, o la classifica |
| Il link a una ricetta, un prodotto, un film o un evento | Una scheda con i dati della pagina stessa: gli ingredienti reali di una ricetta si adattano alle porzioni che scegli |

I bot creano schede anche da ciò che sanno o hanno trovato: ricette, confronti, pro e contro, passaggi, cronologie, calcolatori di prestiti, risparmi, mance e unità di misura, dadi e sorteggi, traduzioni, contatti, quiz, tabelle nutrizionali e conti alla rovescia. Queste riportano **Scritto dal bot; potrebbe contenere errori**, a meno che non citino la fonte.

Chiedi un **riepilogo mattutino** o un **viaggio in breve** e più schede si riuniscono in un'unica griglia. Il tuo riepilogo mattutino quotidiano inizia con una di queste.

Se indichi un sito preciso o chiedi al bot di usare il tuo browser (ad esempio "tramite Google Flights" o "aprilo nel mio browser"), il bot usa ciò che hai chiesto invece di sostituirlo con una scheda live.

## Cosa puoi fare con una scheda

- **Aggiorna:** le schede sullo schermo si aggiornano da sole (il meteo ogni mezz'ora, i prezzi ogni minuto mentre i mercati sono aperti). Tocca il pulsante di aggiornamento per avere subito i dati più recenti. Non usa il bot né i tuoi crediti.
- **Altre viste:** tocca Oggi, Domani o 7 giorni su una scheda meteo, o da 1D a 5Y su un prezzo.
- **Menu ⋯:** fissa la scheda tra i tuoi widget (lì continua ad aggiornarsi da sola), copiala come testo, condividila come immagine o segnala dati errati.

Le **tariffe aeree** arrivano prima da Kiwi.com e, quando Kiwi non trova nulla, da Google Flights. Una ricerca su Kiwi è gratuita. Su Casama Cloud, una ricerca su Google Flights che trova tariffe costa **0,05 $ di crediti** e compare nell'utilizzo della risposta; ogni piano ne ha alcune al giorno (Gratuito 3, Plus 20, Pro 50, Max 100). Le tariffe vengono ricontrollate sul sito di prenotazione prima che tu paghi, e Casama non vende biglietti.

Muoverti in una scheda voli non richiede di aspettare il bot. Tocca un altro giorno nella fascia di una scheda tariffe, un giorno o le frecce di un calendario, o un luogo nella scheda mappa, e l'app interroga direttamente il server. È gratis e ci vuole circa un secondo. Queste ricerche usano sempre Kiwi.com, mai Google Flights. **Apri in chat** nel pannello chiede al bot quella ricerca, così ottieni una scheda tariffe che puoi monitorare.

Un calendario vale per la sola andata, o per un viaggio di andata e ritorno di durata fissa ("per 5 notti"): il prezzo di ogni giorno è per la partenza in quel giorno. I prezzi di un calendario vengono conservati fino a 6 ore; le tariffe del giorno sono aggiornate.

L'esplorazione funziona per "ovunque" (puoi dire solo all'estero o solo nel tuo paese e indicare un budget) o per un singolo paese. Le regioni come "Europa" non sono supportate.

Una tariffa può avere degli avvisi: **Ticket separati** (compagnie aeree diverse sulla stessa tratta di una tariffa Kiwi.com, quindi una coincidenza persa potrebbe non essere coperta; chiedi "niente biglietti separati" per escluderle), uno scalo notturno, un cambio di aeroporto e uno scalo inferiore a un'ora o superiore a 8 ore.

Quando chiedi dei voli senza dire dove o quando, il bot mostra un breve modulo: luoghi con ricerca dell'aeroporto (o **Ovunque**), date o **Tutto il mese**, viaggiatori e classe. **Modifica ricerca** su qualsiasi scheda voli apre lo stesso modulo già compilato. Puoi anche chiedere un budget, solo o senza certe compagnie aeree, una fascia oraria di partenza, un bagaglio in stiva incluso nel prezzo o una durata massima del viaggio.

Quando ha risposto Google Flights, la scheda tariffe mostra anche lo storico dei prezzi di Google per la tratta in un piccolo grafico.

I **pacchi** con numero DHL vengono cercati con il servizio di DHL stessa, che è gratuito. Per gli altri corrieri Casama Cloud interroga un servizio di tracciamento: una ricerca che trova il pacco costa **0,02 $ di crediti**, una che non trova nulla è gratuita, e ripetere la richiesta entro l'ora o aggiornare la scheda non costa nulla. Ogni piano ha alcune ricerche a pagamento al giorno (Gratuito 3, Plus 15, Pro 40, Max 80). Quando non è disponibile, la scheda rimanda alla pagina di tracciamento del corriere.

**Monitora un prezzo:** tocca **Monitora prezzo** su una scheda tariffe, sulla scheda di un hotel o su quella di un prodotto, oppure chiedi al bot di monitorarlo. Puoi impostare un prezzo da attendere, o lasciarlo vuoto per qualsiasi calo importante (10% o più). Casama controlla il viaggio ogni poche ore, gratis, e ti invia una notifica quando il prezzo scende, al massimo una volta al giorno. Un monitoraggio si ferma dopo la data di partenza o dopo 60 giorni; puoi fermarlo prima dalla scheda o in **Impostazioni > Schede**. Hotel e prodotti vengono controllati due volte al giorno. Un prodotto viene monitorato su Shopify o sulla pagina del suo negozio; se quella pagina non si può leggere, la scheda dice che non si può monitorare. Uno spazio di lavoro può monitorare 10 prezzi alla volta. La riga di monitoraggio della scheda e la scheda dei monitoraggi mostrano come si è mossa la tariffa da quando hai iniziato. Ogni persona vede solo i propri monitoraggi, anche in una chat condivisa.

Alcuni link di prenotazione possono essere link di affiliazione. In quel caso la scheda dice che Casama potrebbe ricevere una commissione; il prezzo che paghi è lo stesso.

I prezzi dei mercati azionari sono in ritardo di circa 15 minuti, e le schede lo indicano. Niente in una scheda è una consulenza finanziaria, e nessuna scheda compra o vende nulla.

## Città e unità

Apri **Impostazioni > Schede**:

- **La tua città** si usa quando chiedi qualcosa senza nominare un luogo ("pioverà più tardi?"). Viene salvata solo una città, mai il tuo indirizzo. Senza, i bot usano la città principale del tuo fuso orario.
- **Unità** per temperatura, vento, pioggia e distanza. Finché non scegli, seguono il tuo fuso orario.
- **Rosso significa rialzo** mostra i prezzi in salita in rosso, come fanno i mercati di Cina, Giappone e Corea.
- **Fonti dati** elenca i servizi dietro le schede, con i relativi crediti.

## Privacy

Quando una scheda viene creata o aggiornata, il servizio dati riceve solo ciò che viene cercato: un luogo arrotondato a circa un chilometro, un ticker, una valuta, una parola, un viaggio (luoghi, date, numero di viaggiatori), un alloggio (luogo, date, ospiti) o ciò che stai cercando di comprare e il tuo paese. Non riceve mai il tuo nome, il tuo account o la tua chat. Vedi [Privacy e sicurezza](/guide/privacy).

## Self-hosting

Le schede live funzionano senza chiavi: meteo, tassi, cripto, terremoti, tempeste, festività e informazioni di riferimento arrivano da servizi pubblici gratuiti. I server che fanno pagare le persone hanno bisogno di chiavi proprie per alcuni di questi, perché alcuni servizi gratuiti sono solo per uso non commerciale. Vedi `LIVE_*` in `.env.example`.

Le tariffe aeree funzionano senza chiave tramite il server MCP di Kiwi.com. Per aggiungere Google Flights, imposta `LIVE_SERPAPI_KEY` (una chiave SerpApi) e tieni `LIVE_SERPAPI_MONTHLY_CAP` entro il tuo piano SerpApi; `LIVE_FARES=off` disattiva le tariffe. I monitoraggi dei prezzi non richiedono altro; usano solo Kiwi.com. Per guadagnare dalle prenotazioni, imposta `LIVE_FARES_AFFILIATE_URL` sul link della tua rete di affiliazione con `{url}` al posto della pagina di prenotazione (`LIVE_FARES_AFFILIATE_HOSTS` elenca i siti di prenotazione a cui si applica, predefinito `kiwi.com`). Per un pulsante **Compare on Aviasales** sotto ogni scheda tariffe, imposta `LIVE_FARES_COMPARE_URL` sul tuo link di affiliazione con `{url}` al posto della pagina di ricerca di Aviasales, ad esempio un link Travelpayouts `https://tp.media/r?marker=…&trs=…&p=4114&u={url}`.

I prezzi degli hotel funzionano senza chiave tramite il server MCP di trivago, e i prezzi dei prodotti tramite il catalogo di Shopify. Con `LIVE_SERPAPI_KEY` impostata, Google Hotels risponde quando trivago non può, e Google Shopping risponde per primo alle ricerche di prodotti (è l'unica fonte con tutti i negozi di un paese); ogni ricerca Google conta per `LIVE_SERPAPI_MONTHLY_CAP` e, sui server che fanno pagare, costa crediti allo spazio di lavoro come una ricerca su Google Flights. `LIVE_STAYS=off` e `LIVE_PRODUCTS=off` li disattivano; `LIVE_STAYS_ORDER` e `LIVE_PRODUCTS_ORDER` ne impostano l'ordine (`trivago`, `google`, `shopify`). Shopify chiede chi sta chiamando: `LIVE_SHOPIFY_PROFILE_URL` indica un file pubblico che lo dice (di default quello di Casama). I monitoraggi dei prezzi su hotel e prodotti usano solo le fonti gratuite. Per guadagnare dai link, imposta `LIVE_STAYS_COMPARE_URL` (un link **Compare on Booking.com**, un link di affiliazione con `{url}`) o `LIVE_PRODUCTS_AFFILIATE` (link dei negozi per host, in JSON); le schede che ne hanno uno lo indicano.

Il calendario, la scheda dei luoghi, la fascia dei giorni e i tocchi su di essi richiedono Kiwi.com (il predefinito). Un server impostato su `LIVE_FARES_ORDER=serpapi` mantiene solo la scheda tariffe e i suoi dettagli. Non c'è niente di nuovo da configurare.

Il tracciamento dei pacchi funziona senza chiave: la scheda rimanda alla pagina di tracciamento del corriere. Per lo stato in tempo reale, imposta `LIVE_DHL_KEY` (la Shipment Tracking API gratuita di DHL da developer.dhl.com, 250 chiamate al giorno, per i numeri DHL), `LIVE_SHIP24_KEY` (Ship24, qualsiasi corriere; il piano gratuito prevede 100 chiamate al mese, quindi tieni `LIVE_SHIP24_MONTHLY_CAP` entro il tuo piano) o `LIVE_17TRACK_KEY` (17TRACK, a pagamento, qualsiasi corriere). I bot possono anche proporre il server MCP di tracciamento gratuito di AfterShip per uso personale.
