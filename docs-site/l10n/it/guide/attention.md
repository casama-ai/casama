# Notifiche e attenzione

I bot ti avvisano quando serve una tua decisione, quando un lavoro è finito e quando notano qualcosa. Casama decide quanto farsi sentire: una notifica push subito, una push più tardi o una nota discreta nella posta in arrivo che aspetta il tuo prossimo riepilogo. Usa questa pagina per impostare le ore di quiete, scegliere quali bot possono interromperti e capire perché un messaggio ha fatto vibrare il telefono oppure no.

## Dove arrivano le notifiche

Ogni notifica arriva in uno di tre posti in cima a **Chat**:

| Dove | Cosa contiene |
| --- | --- |
| La chat di un bot | Ciò che un bot ti dice: riepiloghi, risultati delle routine, suggerimenti e le sue risposte arrivano nella tua chat **Generale** con lui (o nell’argomento a cui appartengono). Aprire la chat li segna come letti. |
| **In attesa** | Approvazioni, richieste di controllo dello schermo e di segreti, suggerimenti e idee di competenze, da tutti i tuoi bot. Compare solo quando qualcosa è in attesa. Vedi [Autonomia e approvazioni](/guide/autonomy). |
| **Aggiornamenti** | Gli avvisi dello spazio di lavoro che non appartengono a nessuna chat (qualcuno si è unito, chiamate perse, inviti, avvisi del server) e le pagine pubblicate dai tuoi bot. Tutto ciò che creano i bot è anche nella [Libreria](/guide/library). |

In **Aggiornamenti**, tocca **Segna tutto come letto** per azzerare il numero dei non letti. Approvazioni, richieste di controllo dello schermo e richieste di segreti vengono segnate come lette automaticamente non appena qualcuno risponde, e aprire la chat di un bot segna come letti i suoi risultati.

Se fai parte di più spazi di lavoro, il selettore degli spazi di lavoro mostra un punto quando un altro spazio di lavoro ha approvazioni in sospeso o notifiche non lette.

## Attiva le notifiche push

La prima volta che l’app ha qualcosa di importante da dirti, mostra **Attiva le notifiche**.

1. Tocca **Attiva**.
2. Consenti le notifiche nella richiesta del sistema.

Tocca **Non ora** per saltare; l’app te lo riproporrà più tardi.

Le notifiche push funzionano nelle app per iOS, Android e macOS, e nell’app web quando la build del server include il web push. Le app per Windows e Linux mostrano le notifiche di sistema mentre Casama è in esecuzione, nella sua finestra o nell’area di notifica. Non hanno un servizio push, quindi non arriva nulla mentre l’app è chiusa.

Le notifiche vanno all’account connesso sul telefono. Quando esci, il telefono smette di ricevere le notifiche del vecchio account; quando qualcuno accede, inizia subito a ricevere le sue, senza riavviare l’app.

Mentre l’app è aperta davanti a te, non vibra nulla. Al suo posto, un banner in cima all’app mostra cosa è arrivato, con **Esamina** per qualcosa che ha bisogno di te e **Apri** per una risposta.

## Quando un bot risponde

Chiedi qualcosa a un bot, esci dalla chat o blocca il telefono, e riceverai una notifica quando la risposta è pronta. Mostra l’inizio della risposta, e toccandola si apre la chat. Se il bot non è riuscito a finire, la notifica dice **Impossibile completare** e spiega il motivo.

- Solo per ciò che hai chiesto in una chat (o menzionando un bot), e solo quando il bot ha impiegato almeno 10 secondi. Una risposta rapida arriva mentre stai ancora guardando.
- Mai per la chat che hai aperta, su nessuno dei tuoi dispositivi. Se la chat è aperta sul Mac, anche il telefono resta in silenzio.
- Una notifica per chat: una risposta più recente sostituisce quella precedente, e aprire la chat la cancella.
- Le risposte non contano nel limite giornaliero di un bot, perché le hai chieste tu. Le ore di quiete le trattengono comunque, e una risposta che hai già letto nel frattempo non genera alcuna push.
- In una chat condivisa, riceve la notifica solo la persona che ha fatto la domanda.
- Le risposte nelle app di chat come Telegram o Slack arrivano da quelle app, non da Casama.

Per non mostrare il testo delle risposte sulla schermata di blocco, attiva **Nascondi testo risposta** (vedi sotto). La notifica dirà allora solo quale bot ha risposto.

## Scegli cosa invia notifiche push

Apri **Impostazioni** e, sotto **App**, tocca **Notifiche**. Ogni tipo ha un interruttore. Un tipo disattivato arriva comunque nell’app; semplicemente non fa vibrare il telefono.

| Tipo | Cosa include |
| --- | --- |
| **Risposte** | Risposta pronta e impossibile completare |
| **In attesa** | Approvazioni, password e prese di controllo che i tuoi bot aspettano, e chiamate perse. Se è disattivato, i bot aspettano finché non apri l’app. |
| **Routine e riepiloghi** | Risultati delle routine, il tuo riepilogo mattutino e i messaggi che un bot ti invia |
| **Suggerimenti e aggiornamenti** | Ciò che i tuoi bot si offrono di fare |
| **Account** | Crediti in esaurimento, progetti, Casama Link e il tuo server |

Su Android ogni tipo è anche un canale di notifica a sé, così puoi cambiarne il suono o l’importanza nelle impostazioni di sistema.

## Approva dalla notifica

Le notifiche di approvazione hanno i pulsanti **Approva** e **Nega** su iPhone, Mac e Android. Prima devi sbloccare il dispositivo. L’app si apre sull’approvazione e mostra la risposta. Le approvazioni ad alto rischio hanno solo **Esamina**, che le apre così puoi leggere tutto prima.

Su un orologio, i pulsanti sono **Consenti** e **Nega** e funzionano senza il telefono: vedi [Casama su Apple Watch](./apple-watch) e [Casama su Wear OS](./wear-os).

::: tip Self-hosting
Le notifiche push richiedono un progetto Firebase: il server ha bisogno del suo account di servizio e le app devono essere compilate con lo stesso progetto. Senza, la posta in arrivo nell’app funziona comunque. Vedi [Configurazione](/self-hosting/configuration).
:::

## Imposta le ore di quiete

Le ore di quiete trattengono le notifiche push durante la notte (o quando preferisci). L’app continua a riempirsi; le push arrivano quando la fascia oraria termina. Sono **attive per impostazione predefinita, dalle 22:00 alle 07:00** nel tuo fuso orario, che segue quello del telefono. In quelle ore i bot non eseguono nemmeno i loro aggiornamenti programmati; il tuo riepilogo mattutino copre la notte.

Per cambiarle:

1. Apri **Impostazioni** e, sotto **App**, tocca **Ore di quiete**.
2. Attiva o disattiva le ore di quiete.
3. Imposta **Da** e **Fino a**. La fascia oraria può superare la mezzanotte, ad esempio dalle 22:00 alle 07:00.
4. Tocca **Salva**.

Quando le ore di quiete finiscono, Casama invia le push rimaste in attesa, tranne quelle che hai già letto nell’app.

### Scegli per ogni bot

1. Apri la chat del bot, tocca il suo nome e tocca **Notifiche da questo bot**. Puoi anche chiedere al bot di fare silenzio; diventare più silenzioso avviene subito, ma per tornare ai tuoi orari abituali il bot ti chiede prima conferma.
2. Scegline una:

| Opzione | Cosa fa |
| --- | --- |
| **Segui le mie ore di quiete** (predefinita) | Usa le ore di quiete impostate in Impostazioni |
| **Avvisami sempre** | Questo bot invia push anche durante le tue ore di quiete |
| **Ore di quiete proprie** | Questo bot usa una fascia oraria propria invece della tua |

Queste impostazioni valgono solo per te. Le altre persone nello spazio di lavoro impostano le proprie.

## Cosa ti interrompe, e quando

Le notifiche si dividono in tre gruppi.

**Quelle urgenti arrivano subito**, anche durante le ore di quiete:

- Le approvazioni da una chat o da una chiamata vocale, perché qualcuno sta aspettando nella conversazione.
- Le chiamate perse da un bot.
- I messaggi proattivi che un bot ha segnato come urgenti, come un suggerimento urgente.

**Gli aggiornamenti diretti seguono le ore di quiete**: approvazioni da routine e altro lavoro in background, messaggi che un bot ti invia, richieste di controllo dello schermo e di segreti, e simili. Arrivano subito, o quando finiscono le tue ore di quiete.

**I messaggi proattivi seguono le regole di attenzione.** Sono messaggi che non hai chiesto in quel momento: risultati delle routine, suggerimenti dagli aggiornamenti e simili. La push di un suggerimento arriva dal bot, con le sue parole (“Vuoi che prenoti un passaggio per lo spettacolo delle 7?”), e alcune aspettano il momento in cui contano, ad esempio un’ora prima di un evento. Ognuno ha un’urgenza:

| Urgenza | Cosa succede |
| --- | --- |
| Urgente | Arriva subito, anche durante le ore di quiete |
| Normale | Arriva come push, a meno che tu non sia occupato (vedi sotto). Durante le ore di quiete, la push aspetta la fine della fascia oraria. |
| Bassa | Non arriva mai come push. Aspetta nella posta in arrivo il tuo prossimo riepilogo. |

## Regole di attenzione: quando sei occupato

Un messaggio proattivo con urgenza normale non arriva come push finché vale una di queste condizioni. Va invece nella posta in arrivo e aspetta il tuo prossimo riepilogo.

| Sei occupato quando | Come lo sa Casama |
| --- | --- |
| La modalità Full immersion è attiva | L’ultimo evento Full immersion dai tuoi dispositivi nelle ultime 12 ore è “attivo” |
| Stai guidando | L’ultimo evento di guida nelle ultime 3 ore è “attivo” |
| Sei in riunione | Un evento con orario nel calendario che condividi dai tuoi dispositivi è in corso in questo momento |
| Il bot ha già detto abbastanza oggi | Quel bot ha già inviato oggi 5 push non urgenti, nel tuo fuso orario (il riepilogo mattutino non conta) |

I dati su Full immersion, guida e calendario provengono da ciò che condividi in **Impostazioni → Avanzate → Connessioni del dispositivo**. Vedi [I tuoi dispositivi](/guide/devices). Il limite giornaliero vale per ogni bot, quindi un bot chiacchierone non consuma quello di un altro.

### Il tuo riepilogo porta ciò che è rimasto in attesa

Il tuo riepilogo mattutino arriva dagli **Aggiornamenti** di un bot (nel suo **Profilo del bot**). Quando viene eseguito un riepilogo, include i messaggi rimasti in attesa nelle ultime 36 ore, ognuno con il motivo per cui ha atteso, così non si perde nulla. Vedi [Routine](/guide/routines).

## Perché vedo questo?

I messaggi proattivi nella posta in arrivo hanno un pulsante informazioni. Toccalo per aprire **Perché vedo questo?**, che mostra:

- La regola che l’ha inviato: una routine e il suo attivatore a parole (ad esempio “quando arrivi a Casa”), il tuo riepilogo mattutino o un suggerimento da un aggiornamento.
- **Usate:** i tipi di dati del dispositivo che il bot ha consultato, se ce ne sono.
- **Urgenza:** bassa, normale o urgente.
- Perché ha atteso, se l’ha fatto. Ad esempio: “Ha atteso mentre eri in riunione ed è arrivato con il tuo riepilogo.”

Per sentire meno un bot, tocca **Meno così**. Il bot salva una preferenza fissata per inviare questi messaggi solo quando contano davvero, o per raccoglierli nel tuo riepilogo. Solo tu puoi farlo per le tue notifiche.

## L’email mensile di Casama

Su Casama Cloud puoi ricevere al massimo un’email al mese sulle novità di Casama e su cosa arriverà. È disattivata finché non la attivi.

1. Apri **Impostazioni** e, sotto **App**, trova **Email mensile di Casama**.
2. Attivala o disattivala.

Puoi anche spuntare la casella quando crei un account, o rispondere alla piccola scheda sopra le tue chat. Ogni email ha un link per annullare l’iscrizione, e annullandola lì si disattiva anche l’interruttore nell’app. Eliminare l’account ti toglie dalla lista. I server self-hosted non mostrano questa opzione.

## Limiti

- Le ore di quiete seguono il fuso orario indicato dai tuoi dispositivi. L’app lo salva dopo l’accesso e ogni volta che ci torni, quindi dopo un viaggio apri l’app una volta per spostare nel nuovo fuso le ore di quiete, il riepilogo e le routine impostate sul vecchio.
- I messaggi che aspettano un riepilogo vengono consegnati solo da un riepilogo. Se nessun bot ha gli **Aggiornamenti** attivi, restano nella posta in arrivo senza push.
- Full immersion e guida richiedono un dispositivo che li segnali. Vedi [I tuoi dispositivi](/guide/devices) per sapere quali piattaforme lo fanno.
- Su Windows e Linux, le notifiche compaiono solo mentre Casama è in esecuzione (nella sua finestra o nell’area di notifica). Non hanno i pulsanti Approva o Nega.
- Il badge sull’icona dell’app (iPhone e Mac) conta ciò che ti aspetta: approvazioni, prese di controllo e notifiche non lette.

## Argomenti correlati

- [Autonomia, approvazioni e regole d’azione](/guide/autonomy)
- [Routine](/guide/routines)
- [I tuoi dispositivi](/guide/devices)
- [Voce](/guide/voice)
