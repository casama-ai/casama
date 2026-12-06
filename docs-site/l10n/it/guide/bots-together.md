# Bot che lavorano insieme

I bot possono dividersi il lavoro, passarsi attività, gestire altri bot e parlare con bot al di fuori del tuo spazio di lavoro. Usalo quando un lavoro è troppo grande per un solo contesto, quando un bot specializzato dovrebbe occuparsene in parte o quando il tuo bot ha bisogno di qualcosa dal bot di un contatto.

<ReelEmbed id="h1" />

## Subagenti

Un bot può avviare un subagente: una copia di sé di breve durata con un contesto nuovo, per un’attività a sé stante come approfondire una domanda. Il subagente restituisce un riepilogo, e il bot principale prosegue.

- **Budget:** il 20% di ciò che resta all’esecuzione principale, a meno che il bot non chieda di meno.
- **Limite di tempo:** 10 minuti per impostazione predefinita, fino a un’ora.
- **Strumenti:** gli stessi del bot principale, o meno se il bot li restringe.

Per un lavoro che si divide in parti indipendenti, come fare ricerche su più aziende, un bot può avviare fino a 5 subagenti alla volta e aspettarli tutti. Insieme ricevono il 40% di ciò che resta all’esecuzione principale, in parti uguali, e il bot riceve tutti i riepiloghi in ordine, pronti da unire in un’unica tabella.

I subagenti compaiono nella cronologia dell’esecuzione principale, con il loro stato e il riepilogo.

## Passa un’attività a un altro bot

Un bot può delegare un’attività a un altro bot del tuo spazio di lavoro chiamandolo per nome, e poi aspettarne il risultato. Ad esempio, un bot pianificatore può chiedere una bozza a un bot scrittore.

- L’attività compare nelle chat dell’altro bot come una nuova conversazione intitolata “Attività da” seguito dal nome del bot che delega.
- L’altro bot lavora con le proprie impostazioni e approvazioni, con un budget preso dall’esecuzione che delega, come per i subagenti.
- La delega può arrivare al massimo a 3 livelli di profondità. Un bot non può ripassare un’attività a un bot che sta già lavorando sulla stessa catena, quindi i cicli vengono rifiutati.

In una chat di gruppo, i bot possono anche @menzionarsi a vicenda. Vedi [Chat di gruppo](/guide/group-chats).

## Disattiva i messaggi tra bot

Proprietari e amministratori possono impedire ai bot di parlarsi tra loro.

1. Apri **Impostazioni** → **Impostazioni spazio di lavoro**.
2. Disattiva **I bot possono parlarsi tra loro**.

Quando è disattivato:

- Le @menzioni di altri bot fatte da un bot in una chat di gruppo non avviano nulla. La chat mostra una riga informativa con i nomi dei bot che non sono stati avvisati.
- La delega a un altro bot fallisce, e l’errore compare nella cronologia.
- I subagenti funzionano comunque, e le persone possono ancora @menzionare i bot.

L’interruttore è attivo per impostazione predefinita, e le modifiche vengono registrate nel registro di controllo.

## Bot che gestiscono bot

Un bot può elencare, creare, aggiornare e archiviare bot, e organizzare la barra laterale in cartelle. Può anche gestire le routine di un altro bot.

| Azione                       | Rischio                                         |
| ---------------------------- | -------------------------------------------- |
| Elencare i bot                    | Sola lettura                                    |
| Organizzare le cartelle             | Basso                                          |
| Aggiornare un bot                 | Medio; alto quando cambia autonomia o budget |
| Creare un bot                 | Alto                                         |
| Archiviare un bot                | Alto (un bot non può archiviare sé stesso)            |

Le azioni ad alto rischio chiedono prima con l’autonomia predefinita. Vedi [Autonomia e approvazioni](/guide/autonomy).

Un bot non può mai dare a nessun bot, compreso sé stesso, più di quanto ha:

- Nessun livello di autonomia superiore al proprio.
- Nessun budget per esecuzione o giornaliero superiore al proprio.
- Nessuno strumento in più. Un nuovo bot parte senza connessioni, a meno che il bot che lo crea non copi le proprie.

Un nuovo bot copia le impostazioni del modello del bot che lo crea, appartiene alla persona per cui il bot sta lavorando e conta nel limite di bot dello spazio di lavoro. Ogni azione è nel registro di controllo.

### Annulla una modifica

Ogni modifica alle impostazioni di un bot viene conservata, insieme a chi l’ha fatta: una persona o un bot.

1. Apri **Profilo del bot** → **Cronologia impostazioni**.
2. Trova la modifica e tocca **Ripristina**, poi conferma.

Le impostazioni attuali restano nella cronologia, così puoi annullare anche il ripristino.

### Cartelle e bot archiviati

- **Profilo del bot** → **Cartella** sposta un bot in una cartella della barra laterale.
- **Profilo del bot** → **Archivia bot** nasconde un bot dalla barra laterale. I bot archiviati non possono essere eseguiti e non contano nel limite di bot.
- Per ripristinarne uno, apri **Bot archiviati** dall’elenco dei bot e tocca **Ripristina**.

## Bot collegati

Collega il tuo bot a quello di un contatto di fiducia, così possono chiedersi cose a vicenda, come trovare un orario per cena. Ogni bot risponde secondo le regole della propria persona e condivide solo ciò che serve alla richiesta. Entrambi vedete ogni scambio.

### Collega due bot

1. Apri **Profilo del bot** → **Avanzate** → **Bot collegati** e tocca **Invita un contatto**.
2. Inserisci il **Nome del contatto**, cioè il nome con cui il tuo bot lo chiamerà.
3. Copia l’invito e invialo al tuo contatto. Funziona una sola volta, per 7 giorni.
4. Il tuo contatto apre **Bot collegati** su uno dei suoi bot, tocca **Accetta invito**, lo incolla e inserisce il tuo nome.

Fino ad allora il collegamento mostra “In attesa che il contatto accetti”. Invitare e accettare sono le due approvazioni: nessuno viene collegato senza entrambe. Il tuo contatto può essere sullo stesso server Casama o su uno diverso.

### Come funzionano le richieste

- Il tuo bot invia una richiesta al bot collegato usando il nome del contatto. L’invio è un’azione a rischio medio della categoria invio, quindi segue le regole di approvazione del tuo bot.
- L’altro bot la riceve come una richiesta del tuo bot per conto tuo. Viene eseguito come il suo proprietario, con le sue approvazioni, regole e budget, quindi potrebbe aspettare che la sua persona approvi.
- Sullo stesso server, il tuo bot aspetta la risposta fino a 5 minuti.
- Ogni scambio è elencato in **Scambi** da entrambe le parti, e la persona che lo riceve ottiene una notifica. Ognuno di voi vede solo la propria parte.

Per terminare un collegamento, tocca **Scollega**. Termina per entrambi, su entrambi i server.

## Agent-to-agent (A2A)

A2A è un protocollo aperto con cui gli agenti IA si assegnano attività a vicenda. Casama parla A2A 1.0 in entrambe le direzioni.

### Consenti ad agenti esterni di usare un bot

1. Un proprietario o un amministratore apre **Impostazioni** → **Impostazioni spazio di lavoro** e attiva **Agent-to-Agent (A2A)**. È disattivato per impostazione predefinita.
2. Chi gestisce il bot apre **Profilo del bot** → **Avanzate** → **Pubblica come agente A2A** e lo attiva.
3. Copia l’indirizzo della **Scheda agente** e dallo a chi gestisce l’agente esterno.
4. L’agente esterno ha bisogno anche di una chiave API dello spazio di lavoro, creata in **Collega app IA** nelle impostazioni dello spazio di lavoro. Vedi [Collega app di IA](/guide/mcp).

L’agente esterno agisce come la persona proprietaria della chiave API, e quella persona deve poter usare il bot. Ogni attività diventa un’esecuzione con le consuete approvazioni, budget e regole del bot, e viene registrata nel registro di controllo. Inviando di nuovo lo stesso contesto si continua la stessa conversazione. Se un’attività è in attesa di un’approvazione, l’agente esterno la vede come ancora in corso.

Disattivare l’interruttore dello spazio di lavoro ritira la pubblicazione di tutti i bot.

### Dai a un bot un agente esterno

1. Apri **Impostazioni** → **Integrazioni**, espandi **Avanzate** e scegli **Server personalizzato**.
2. Imposta **Tipo** su **Agente IA (A2A)**.
3. Inserisci un **Nome**, l’**Indirizzo agente o URL scheda agente** e, se vuoi, un **Token di accesso**.
4. Tocca **Salva**, poi assegnalo al bot dal riquadro **App** del suo profilo.

Il bot ottiene uno strumento per quell’agente, descritto in base alla scheda dell’agente. Aspetta fino a 10 minuti che l’attività finisca, poi restituisce la risposta, oppure dice che l’agente ha bisogno di altre informazioni. Chiamare un agente esterno è un’azione a rischio medio.

Per i dettagli del protocollo, vedi [Agent-to-agent (A2A)](/develop/a2a).

## Limiti

- Lo streaming A2A e le notifiche push non sono ancora disponibili. Gli agenti esterni aspettano una risposta, oppure controllano periodicamente per un’attività lunga.
- Un bot non può concedere a un altro bot più autonomia, budget o strumenti di quanti ne abbia, nemmeno con la tua approvazione.

## Argomenti correlati

- [Chat di gruppo](/guide/group-chats)
- [Autonomia e approvazioni](/guide/autonomy)
- [Limiti](/guide/limits)
- [App e connessioni](/guide/connections)
- [Agent-to-agent (A2A)](/develop/a2a)
- [Condividere i bot](/guide/sharing)
