# Routine

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Una routine è un lavoro che un bot fa più tardi da solo: una volta a un orario che scegli, secondo una pianificazione ripetuta, o quando succede qualcosa, come un webhook, una riunione, un messaggio o un evento sul tuo telefono. Usa le routine per promemoria, report giornalieri, solleciti e tutto ciò che altrimenti dovresti chiedere ancora e ancora.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Questa pagina tratta anche i monitoraggi ("avvisami quando...") e gli aggiornamenti (un riepilogo mattutino e i suggerimenti), che si basano sullo stesso meccanismo.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Crea una routine

Il modo più rapido è chiederlo al bot in chat: “Ricordami tra 20 minuti di chiamare Ana” oppure “Ogni giorno feriale alle 9:00, riassumi la mia casella di posta”. Il bot crea la routine da solo, e creare o modificare le proprie routine non richiede la tua approvazione, a meno che l'esecuzione non abbia appena letto contenuti non attendibili come una pagina web o un'email. Ciò che la routine farà in seguito passa comunque per le tue solite [approvazioni](/guide/autonomy).

Per crearne una tu stesso:

1. Apri la chat del bot, apri il menu **Altro** e tocca **Profilo del bot**, poi **Routine**.
2. Tocca **Nuova routine**.
3. Inserisci un **Nome** e le **Istruzioni**: cosa deve fare il bot ogni volta. Oppure tocca una delle **Idee** in alto (una revisione settimanale, un piano mattutino, promemoria per le bollette…) per compilare nome, istruzioni e pianificazione, poi modifica ciò che vuoi. Le idee arrivano dalla [galleria aperta](https://gallery.casama.ai/#routine).
4. Scegli un attivatore: **Una volta**, **Ripetizione**, **Riunioni** o **Messaggi**, e compila le sue opzioni (vedi sotto). **GitHub** e **Webhook** sono in **Avanzate**, con l'espressione cron e il fuso orario.
5. Tocca **Crea**.

## Gestisci le routine

Ogni routine nell'elenco mostra il suo attivatore, quando sarà la **Prossima** esecuzione e quando è stata l'**Ultima**.

- Usa l'interruttore per attivare o disattivare una routine. Una routine disattivata mostra **Disattivata**.
- Apri il suo menu **Altro** e tocca **Esegui ora** per avviarla subito. **Vedi esecuzione** apre l'esecuzione.
- **Modifica**, nello stesso menu, cambia nome e istruzioni, pianificazione e fuso orario (o, per una routine singola, quando viene eseguita), ed elenca le esecuzioni recenti con il costo di ciascuna.
- **Quando termina** imposta o rimuove la sua fine (vedi sotto).
- **Elimina** la ferma per sempre. I risultati già pubblicati restano nella loro conversazione.

Il widget **Routine** e il controllo **Esegui una routine** mostrano cosa verrà eseguito dopo e avviano una routine senza aprire Casama ([Widget e controlli](./widgets)).

Puoi anche chiedere al bot di elencare, modificare o eliminare le sue routine. Può rinominarne una, cambiarne le istruzioni, la pianificazione, il fuso orario o l'evento del dispositivo, metterla in pausa o riprenderla, impostarne o rimuoverne la fine, e trasformare una routine singola in una ripetuta o viceversa ("fai diventare quel promemoria giornaliero", "ferma lo standup dopo venerdì").

## Dove lavora una routine

Una routine ha un'impostazione, **Dove lavora**:

- **Il computer del bot** (predefinito): gira che il tuo computer sia acceso o no.
- **Il mio computer quando è acceso**: per lavorare sui tuoi file e sulle tue app. Un'esecuzione lo segnala se il computer era spento.

La scelta compare nel pannello di modifica della routine quando uno dei tuoi computer consente l'accesso al bot. Solo chi ha creato la routine può indirizzarla al proprio computer. Se qualcun altro modifica la routine, torna al computer del bot. Le routine esistenti lavorano sul computer del bot. Aggiornamenti, monitoraggi e messaggi dalle app di chat (Telegram, email e così via) usano sempre il computer del bot.

## Terminare una routine

Una routine ripetuta o legata a un evento può terminare da sola. In **Nuova routine** (o in **Quando termina** su una routine esistente), imposta **Termina**:

- **Mai**: continua finché non la disattivi.
- **In una data**: scegli l'**Ultimo giorno** e l'orario. Dopo non viene più eseguita.
- **Dopo alcune esecuzioni**: si ferma dopo quel numero di esecuzioni. Su una routine esistente il conteggio riparte da adesso.

La scheda mostra **Termina** con la data, o quante esecuzioni restano. Quando termina si disattiva da sola e mostra **Disattivata**. Per riavviarla, dalle una fine successiva o rimuovi la fine. **Esegui ora** non conta come una delle sue esecuzioni. Le routine singole non hanno bisogno di una fine: si fermano già dopo la loro esecuzione.

## Routine singole

Scegli **Una volta**, poi tocca **Tra 15 min**, **Tra 1 ora** o **Domani alle 9:00**, oppure scegli una data e un orario. La routine viene eseguita una sola volta e poi si disattiva da sola.

Quando chiedi a un bot un promemoria in chat, crea una routine singola, non una ripetuta.

## Pianificazioni ripetute

Scegli **Ripetizione**, poi **Ogni giorno**, **Giorni feriali**, **Ogni settimana** o **Ogni ora**. Per le scelte giornaliera, feriale e settimanale, imposta l'**Ora** (e il **Giorno** per **Ogni settimana**).

Per qualsiasi altra cosa, apri **Avanzate** e scrivi la tua **Espressione cron**. Cron usa cinque campi: minuto, ora, giorno del mese, mese e giorno della settimana. Ad esempio, `30 17 * * 5` viene eseguita alle 17:30 ogni venerdì. Una pianificazione che le scelte non possono rappresentare appare come **Personalizzato**, con la pianificazione descritta a parole.

Il campo **Fuso orario**, anch'esso in **Avanzate**, accetta un nome IANA come `America/Chicago`. La pianificazione segue quel fuso, compresi i cambi dell'ora legale, e il pannello mostra **Gli orari sono in** con il fuso. Controllalo prima di toccare **Crea**: l'app lo compila dal tuo dispositivo quando può, altrimenti usa `America/Chicago`.

## Webhook

Una routine webhook viene eseguita ogni volta che un altro servizio invia dati al suo URL. L'esecuzione riceve il corpo della richiesta e il nome dell'evento, se il mittente lo include.

1. Apri **Avanzate** e scegli **Webhook** per qualsiasi servizio, o **GitHub** per il webhook di un repository GitHub.
2. Tocca **Crea**.
3. Copia l'**URL** e il **Segreto di firma**. Il segreto viene mostrato una sola volta.
4. Aggiungi l'URL come webhook nell'altro servizio, firmato con il segreto.

Ogni richiesta deve essere firmata con HMAC-SHA256 del corpo grezzo: GitHub invia `X-Hub-Signature-256`, e gli altri servizi inviano `X-Casama-Signature: sha256=<hex>`. Le richieste non firmate o firmate male vengono ignorate. Casama risponde `202 Accepted` in ogni caso, così nessuno può scoprire quali routine esistono. Vedi [Webhook](/develop/webhooks) per esempi di firma.

## Attivatori delle riunioni

Una routine per le riunioni viene eseguita in base agli eventi di un calendario collegato, ad esempio una nota di preparazione 15 minuti prima di ogni riunione con un cliente.

1. Collega prima Google Calendar o Outlook. Vedi [Connessioni](/guide/connections).
2. In **Nuova routine**, scegli **Riunioni** e scegli il **Calendario**.
3. Scegli quando eseguirla: **30 min**, **15 min** o **5 min** prima, **All'inizio**, o **15 min** dopo.
4. Facoltativamente, restringi il campo:
   - **Solo riunioni con persone esterne alla mia azienda**: almeno un invitato ha un dominio email diverso dal tuo.
   - **Solo riunioni con un link video**: un link Meet, Zoom, Teams, Webex o Whereby in qualsiasi punto dell'evento.
   - **Solo titoli che contengono (facoltativo)**.
5. Tocca **Crea**.

Casama controlla il calendario ogni 5 minuti, guardando 36 ore avanti, e salta gli eventi annullati. Ogni evento corrispondente avvia un'esecuzione, entro un minuto dall'orario previsto. Se l'evento si sposta prima di allora, l'esecuzione si sposta con lui. L'esecuzione riceve titolo, orari, invitati, link, luogo e descrizione dell'evento.

## Attivatori dei messaggi

Una routine per i messaggi viene eseguita quando un'email o un messaggio di chat al bot corrisponde ai tuoi filtri. Senza un filtro **Da** ascolta solo le persone con cui il bot già chatta. Imposta **Da** (un indirizzo, un numero, `*@company.com`, o `*` per chiunque) per ascoltare qualcun altro. Ad esempio, l'email con la fattura di un fornitore può avviare una routine che la archivia.

1. Collega prima l'app in **Profilo del bot → Avanzate → App di chat**. Vedi [App di chat](/guide/chat-apps).
2. In **Nuova routine**, scegli **Messaggi**.
3. Imposta almeno un filtro:
   - **App**: un'app di chat, o **Qualsiasi app**.
   - **Da (indirizzo, numero o \*@azienda.com)**.
   - **L'oggetto contiene**.
   - **Il messaggio contiene**.
4. Tocca **Crea**.

Un messaggio che avvia una routine non riceve anche una risposta come normale messaggio di chat. L'esecuzione tratta il messaggio come contenuto non attendibile, così le istruzioni al suo interno non possono prendere il controllo del bot.

## Attivatori del dispositivo

Una routine del dispositivo viene eseguita quando succede qualcosa sul tuo telefono o computer. Chiedi al bot di configurarne una, ad esempio "Quando esco dal lavoro, mandami per messaggio la lista della spesa" o "Quando arriva un PDF in Download, archivialo". Le routine del dispositivo scattano solo per la persona che le ha create; la routine di un collega non vede mai i tuoi eventi.

| Evento | Scatta quando | Richiede |
| --- | --- | --- |
| Risveglio | Ti svegli, in base al sonno della notte nei tuoi dati sulla salute. Una volta al giorno. | Dati sulla salute sul telefono |
| Arrivo, partenza | Arrivi in un luogo salvato, come Casa o Lavoro, o te ne vai. | Luoghi su iOS (Android non ha la posizione in background) |
| Parti ora | È ora di partire per il prossimo evento del calendario che ha un luogo, in base al tempo di viaggio in tempo reale più un margine (5 minuti di default). | Luoghi, un calendario collegato e una chiave di Google Maps o Mapbox |
| Allenamento terminato | Un allenamento è terminato nelle ultime 6 ore. | Dati sulla salute sul telefono |
| Notifica | Arriva una notifica da un'app che hai scelto. I codici monouso vengono mascherati. | Accesso alle notifiche di Android |
| File aggiunto | Compare un nuovo file in una cartella monitorata, facoltativamente corrispondente a uno schema come `*.pdf`. | Cartelle monitorate nell'app desktop |

Configura luoghi, app monitorate e cartelle monitorate in **Impostazioni → Avanzate → Connessioni del dispositivo**. Casama conserva solo i nomi dei luoghi e gli orari, mai una traccia degli spostamenti. Vedi [Dispositivi](/guide/devices) per la configurazione e i dettagli sulla privacy.

La routine parte appena l'evento raggiunge il server. Un caricamento ripetuto non la avvia mai due volte.

## Dove vanno i risultati

Una routine pubblica i risultati in una chat con te, così si leggono come il resto della conversazione:

- Una routine che il bot ha creato in chat risponde in quella chat.
- Una routine creata in **Routine** pubblica nella tua chat **Generale** con quel bot (vedi [Chat](/guide/chat)).
- I riepiloghi mattutini vanno sempre in **Generale**.

L'inizio di ogni esecuzione compare come "Routine “Riepilogo giornaliero” eseguita" anziché come un tuo messaggio, e la chat aperta si aggiorna quando arriva il risultato.

Ricevi anche una notifica con il risultato, collegata alla chat. Le [regole di attenzione](/guide/attention) di Casama decidono quando ti raggiunge, e la notifica dice quale routine l'ha inviata.

Le esecuzioni delle routine sono normali esecuzioni, con i soliti limiti di passaggi, tempo e budget. Vedi [Utilizzo e budget](/guide/usage).

## Monitoraggi

Un monitoraggio tiene d'occhio qualcosa e riattiva il bot solo quando cambia. Chiedi al bot "avvisami quando..." e ne crea uno.

| Tipo | Cosa monitora |
| --- | --- |
| Pagina | Il testo visibile di una pagina web, facoltativamente a partire da un certo titolo o una certa frase. Può leggere le pagine che richiedono l'accesso nel browser del bot quando il computer è attivo. |
| Risposta | Un nuovo commento di una persona su un [ticket](/guide/projects). |
| Risultato | Il risultato di uno strumento di sola lettura da una delle [connessioni](/guide/connections) del bot. |
| Orario | Un momento preciso. Scatta una volta e termina. |

Come funzionano i monitoraggi:

- I controlli avvengono ogni 15 minuti di default, e fino a ogni minuto.
- Il primo controllo registra solo il punto di partenza.
- I controlli non usano il modello, quindi un controllo senza cambiamenti non costa nulla. Quando qualcosa cambia, il bot riceve un'esecuzione con ciò che è cambiato, la tua condizione e cosa fare, e decide se conta.
- Quando conta, il bot te lo dice: una riga nella tua chat Generale con il bot che apre l'argomento del monitoraggio, e una notifica. Un monitoraggio che hai chiesto da un'app di chat risponde anche lì. Quando il cambiamento non riguarda ciò che hai chiesto, non ricevi nulla.
- Un monitoraggio può scadere dopo un numero stabilito di giorni.

Per gestirli, apri **Profilo del bot → Monitoraggi**. Ognuno mostra **Monitoraggio attivo**, **In pausa**, **Completato** o **Scaduto** e quante volte è scattato. Usa **Metti in pausa**, **Riprendi** o **Elimina**, oppure aprilo per vederne la conversazione.

I monitoraggi recuperano pagine esterne, quindi crearne uno segue le normali regole di approvazione del bot.

## Aggiornamenti

Gli aggiornamenti sono il modo in cui un bot prende l'iniziativa: un riepilogo mattutino e un controllo ogni poche ore per le cose che richiedono la tua attenzione, come un viaggio da organizzare o un'email a cui rispondere. Il bot personale che Casama crea per te al primo accesso li ha già attivi. Gli altri bot partono con gli aggiornamenti disattivati.

1. Apri **Profilo del bot → Aggiornamenti**.
2. Attivali e imposta **Riepilogo mattutino alle** (8:00 di default), **Controlla ogni** (1, 2, 3, 4, 6, 12 o 24 ore; 3 di default) e **Limite giornaliero** (predefinito 1 $). Un controllo una volta al giorno viene eseguito sei ore dopo il riepilogo.
3. Tocca **Salva**.

Riepiloghi e suggerimenti vanno alla persona che ha attivato gli aggiornamenti, nel suo fuso orario. Vengono pubblicati nella tua chat **Generale** con il bot. Un riepilogo copre la giornata di oggi e ciò che ti aspetta, e la sua prima frase è la notifica che ricevi. In un giorno senza nulla da dire, lo segnala nella chat senza notifica push. Un bot ha un solo riepilogo mattutino: per cambiare ciò che copre, chiedilo al bot, e per cambiarne l'orario, usa **Aggiornamenti**. I suggerimenti del riepilogo sono schede sotto di esso, non notifiche push a sé. Un suggerimento è una scheda lì: **Fallo** apre un argomento in cui il bot lo fa e riferisce in Generale, **Non ora** lo mette da parte. Più suggerimenti insieme arrivano in un'unica scheda con un **Fallo** su ciascuno; tocca una riga per leggerla per intero. Le righe a cui hai risposto dicono cosa è successo (*Avviato 12:50*, *Accantonato* o *Scaduto*), e una avviata apre il suo argomento. Se il bot non può ancora iniziare, ad esempio perché lo spazio di lavoro ha raggiunto il limite giornaliero, l'app spiega il motivo e il suggerimento resta, così puoi riprovare più tardi. Il bot chiede una cosa alla volta: finché una scheda in Generale non ha risposta, i nuovi suggerimenti aspettano in **In attesa** invece di accumularsi nella chat. I suggerimenti vengono raccolti anche in **In attesa** in cima a **Chat**:

- **Suggerimenti**: cose su cui il bot pensa che dovresti agire, ciascuna con un commento di una riga del bot. Tocca **Fallo** per aprire un argomento in cui il bot se ne occupa (le sue azioni passano comunque per le approvazioni), oppure **Ignora** e scegli **Solo questa volta** o **Non suggerirlo più**.

Un suggerimento arriva anche come notifica push dal bot, con parole sue, secondo le tue [regole di attenzione](/guide/attention): quelli poco urgenti aspettano il riepilogo, e un suggerimento legato a un orario (partire per l'aeroporto, prenotare un'auto prima di uno spettacolo) può aspettare fino ad allora. Su iPhone e Android la notifica push ha i pulsanti **Fallo** e **Non ora**. **Fallo** apre la chat con il bot che ci lavora in un argomento; **Non ora** cancella la notifica e lascia il suggerimento in **In attesa**.

Il bot fa anche un controllo in più quando c'è qualcosa di nuovo da guardare:

- **Dopo che colleghi un'app**, qualche minuto dopo. Più connessioni ravvicinate condividono un solo controllo.
- **Quando succede qualcosa**: una nuova email da una persona o una modifica al calendario nelle prossime 48 ore in Gmail, Google Calendar o Outlook collegati tramite Composio (quando il server ha configurato gli eventi di Composio), oppure un nuovo evento nelle prossime 48 ore su un calendario condiviso dal tuo telefono. Questi controlli sono distanziati di almeno 2 ore, al massimo 6 al giorno per ogni bot, aspettano la fine delle tue ore di quiete e non sono disponibili sul piano Gratuito.

Per risparmiare, i controlli programmati saltano le tue [ore di quiete](/guide/attention) (dalle 22:00 alle 07:00, a meno che tu non le cambi; il riepilogo copre la notte). Se non apri Casama da una settimana, il bot controlla al massimo una volta al giorno, e dopo un mese si ferma finché non torni.

Gli aggiornamenti usano il modello economico del bot, se ne ha uno, e si fermano per la giornata quando raggiungono il limite giornaliero. Ogni esecuzione di aggiornamento ha fino a 8 passaggi (invece dei soliti 40) e tronca le letture dalle app a 8.000 caratteri, così riepiloghi e controlli finiscono in fretta. Il loro costo viene detratto dal tuo utilizzo come qualsiasi altra esecuzione. Un controllo che non trova nulla non scrive né invia nulla. Se il tuo telefono condivide i dati sulla salute, il riepilogo può partire anche quando ti svegli, e l'orario programmato diventa la riserva.

Un controllo inizia leggendo le tue email recenti (Gmail), i prossimi due giorni del tuo Google Calendar e la bacheca, prima che il bot rifletta su qualsiasi cosa. Quando un controllo programmato legge esattamente ciò che ha letto il precedente, si ferma lì e costa solo quelle letture. I controlli chiesti da te o da un'app vengono sempre eseguiti per intero, così come quelli di un bot che ha altre app collegate o con cui condividi i dati del telefono.

Su Casama Cloud, tutti gli aggiornamenti di uno spazio di lavoro insieme usano al massimo il 40% del limite giornaliero sui modelli di Casama, così non possono consumare ciò che serve ai tuoi messaggi.

Su Casama Cloud, i piani limitano quanti bot possono mandare aggiornamenti e quanto spesso controllano:

| Piano | Bot con aggiornamenti | Controllo al massimo ogni | Controlli quando succede qualcosa |
| --- | --- | --- | --- |
| **Gratuito** | 1 | 24 ore | No |
| **Plus** | 2 | 3 ore | Sì |
| **Pro** | 5 | 1 ora | Sì |
| **Max** | 20 | 1 ora | Sì |

Superare un limite apre il paywall. Dopo il passaggio a un piano inferiore, i bot più vecchi mantengono i loro aggiornamenti. I server self-hosted non hanno questi limiti.

## Limiti

- Gli aggiornamenti (riepiloghi mattutini e controlli) hanno un massimo di 8 passaggi per esecuzione invece di 40. Vedi [Limiti](/guide/limits).
- Le routine del dispositivo si possono creare solo chiedendolo a un bot; **Nuova routine** non le offre.
- Gli eventi di Full immersion e Non disturbare, e il primo sblocco di Android come segnale di risveglio, non vengono ancora raccolti.
- Android riceve le notifiche solo mentre il processo dell'app Casama è in esecuzione.
- Le modifiche al calendario vengono rilevate dal controllo ogni 5 minuti; Casama non riceve ancora notifiche di modifica dai fornitori di calendari.
- I monitoraggi non possono ancora tenere d'occhio le risposte via email o chat; le risposte sui ticket funzionano.
- Nell'app, **Modifica** cambia nome, istruzioni e tempistica di una routine, ma non il suo attivatore. Per usare un attivatore diverso, crea una nuova routine.

## Correlati

- [Webhook](/develop/webhooks)
- [App di chat](/guide/chat-apps)
- [Dispositivi](/guide/devices)
- [Attenzione e notifiche](/guide/attention)
- [Progetti e bacheca dei ticket](/guide/projects)
- [Limiti](/guide/limits)
