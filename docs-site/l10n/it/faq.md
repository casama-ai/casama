---
description: "Risposte alle domande frequenti su Casama: cosa sono i bot, prezzi e piani, privacy, quali modelli di IA usa, self-hosting, app e approvazioni."
---

# FAQ

## Per iniziare

### Cos’è Casama?

Casama ti offre colleghi IA, chiamati bot, che continuano a lavorare anche dopo che chiudi la chat. Ogni bot ha le proprie istruzioni, memoria, competenze e un computer Linux in sandbox. Può fare ricerche, scrivere, programmare, navigare ed eseguire attività programmate, e chiede prima di fare qualsiasi cosa rischiosa.

Puoi usarlo su Casama Cloud, il servizio ospitato, oppure eseguire tutto sul tuo server gratuitamente. Vedi [Cos’è Casama](/introduction).

### In cosa Casama è diverso da un assistente chat?

Un assistente chat risponde in una casella di testo mentre guardi. Un bot di Casama ha il proprio computer, i tuoi strumenti, una memoria e una pianificazione, quindi svolge il lavoro in autonomia: compila il modulo, prepara la bozza dell’email, crea la pagina e torna quando ha finito o ha bisogno di te.

Lavora secondo programmi e attivatori quando non ci sei, ti contatta per primo con un riepilogo mattutino e suggerimenti, usa i tuoi strumenti tramite le connessioni e ti chiede prima dei passaggi rischiosi. Ciò che crea viene conservato nella [Libreria](/guide/library). Puoi eseguirlo in autonomia, con qualsiasi modello.

### Cosa può fare il mio primo bot il primo giorno?

La prima volta che accedi, Casama ti chiede come devono chiamarti i bot, poi crea uno spazio di lavoro con il tuo nome e un bot personale chiamato Casama, e apre la sua chat. Su Casama Cloud il bot ha già un modello, quindi puoi assegnargli subito del lavoro. La chat inizia con riquadri per **Collega le tue app** e alcune richieste iniziali che puoi toccare.

Può usare il proprio computer per fare ricerche, scrivere, programmare e conservare file, creare pagine e documenti, e impostare promemoria e routine da una semplice richiesta come “Ricordami tra 20 minuti di chiamare Ana”. I suoi aggiornamenti sono attivi: ogni mattina invia un riepilogo e durante il giorno offre suggerimenti che puoi accettare o ignorare. Vedi [Il tuo primo bot](/guide/bots#your-first-bot).

### Su quali dispositivi posso usarlo?

Ci sono app per iPhone, iPad, Android, Mac, Windows e Linux, oltre a una web app su [app.casama.ai](https://app.casama.ai). La CLI `casama` funziona nel terminale e negli script: installala con `brew install stackwares/tap/casama` o scaricala dalla [pagina delle release](https://github.com/casama-ai/casama-releases/releases).

Puoi raggiungere i tuoi bot anche da app di chat come Slack, Telegram e WhatsApp, e da strumenti di coding IA tramite MCP. Alcune funzioni richiedono l’app desktop: accedere con un piano ChatGPT, prestare il tuo computer ai bot e iMessage, che richiede un Mac. Vedi [Avvio rapido](/quick-start).

### Devo scaricare l’app per Mac dal sito web o dal Mac App Store?

Scaricala dal sito web ([casama.ai/download](https://casama.ai/download)), a meno che tu non preferisca l’App Store. La versione del sito web può fare tutto. Il Mac App Store di Apple richiede una sandbox, che isola l’app al proprio interno, quindi la versione dell’App Store esclude le funzioni che accedono all’esterno dell’app:

| | Dal sito web | Mac App Store |
| --- | --- | --- |
| Chat, bot, voce, widget, notifiche | Sì | Sì |
| Lasciare che i bot usino il tuo Mac (terminale, file, browser, app desktop) | Sì | No |
| Agenti di coding e server MCP locali sul tuo Mac | Sì | No |
| Eseguire il tuo server Casama su questo Mac (**Esegui su questo Mac**) | Sì | No |
| Domanda rapida legge la finestra in primo piano e la tua selezione | Sì | No |
| Monitorare cartelle per nuovi file | Sì | No |
| Aggiornamenti | L’app si aggiorna da sola | Tramite l’App Store |
| Come paghi | Checkout web | Acquisto in-app (negli Stati Uniti, anche un link al checkout web) |

Il tuo account, i bot e le chat vivono sul server, quindi puoi cambiare in seguito: installa l’altra versione e accedi. Un piano acquistato in una versione rimane nello store in cui l’hai acquistato. Per gestirlo o annullarlo, torna in quello store (vedi [Dove pago?](#where-do-i-pay)).

### Quali lingue supporta Casama?

Per ora le app sono solo in inglese.

### Mi servono competenze tecniche?

Non per Casama Cloud. Accedi con Google, Apple o la tua email e chiedi a un bot ciò di cui hai bisogno con parole semplici. Imposta da solo le proprie routine quando glielo chiedi e la maggior parte delle app si collega con un solo accesso. Collegare alcune app di chat richiede di incollare le chiavi dalle impostazioni per sviluppatori di quell’app.

Eseguire Casama in autonomia richiede qualcosa in più: ti serve Docker, anche se le app desktop lo configurano con un clic. Vedi [Self-hosting](/self-hosting/).

### Casama è open source?

Sì, in parte. Le app di Casama, `computerd`, gli SDK, la CLI e il server MCP sono open source (AGPL-3.0 e Apache-2.0), così come tutto ciò che decide cosa può fare un bot: le regole di sicurezza, il computer del bot e la guardia di rete. Casama Cloud gira su Casama Engine, che non è open source. Se modifichi una parte AGPL e la fai usare ad altri, condividi le tue modifiche anche sotto AGPL-3.0. È disponibile una licenza commerciale. Il codice è su [GitHub](https://github.com/casama-ai/casama). Vedi [Open source](https://casama.ai/open-source) e [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Come mi iscrivo?

Scarica l’app su [casama.ai/download](https://casama.ai/download) (oppure apri [app.casama.ai](https://app.casama.ai)) e continua con Google, Apple o la tua email. Non c’è nessuna lista d’attesa e non serve alcun invito. Puoi iniziare anche da Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), via email (**get@casama.app**) o su Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Vedi [Iscrizione](/guide/getting-an-invite).

### Ho un codice di invito. E adesso?

Apri il link di invito del tuo amico oppure inserisci il codice su [casama.ai/waitlist](https://casama.ai/waitlist) con la tua email. Poi iscriviti con quell’indirizzo — Google, Apple e il link via email funzionano tutti, purché l’indirizzo sia lo stesso. Tu e il tuo amico ricevete entrambi dei crediti dopo la tua prima chat. Puoi anche inviare il codice a [@casama_ai_bot](https://t.me/casama_ai_bot) su Telegram o inserirlo nell’oggetto di un’email a **get@casama.app**.

## Piani e fatturazione

### È gratis?

Il self-hosting è gratis per l’uso personale di una persona; un’azienda ha bisogno di una [licenza](/self-hosting/licenses) a pagamento. Paghi il tuo provider di modelli e il tuo server. Un modello locale non ha costi per il modello. Anche [Casama Link](/self-hosting/remote-access), che porta sul telefono un server sul tuo computer, è gratis.

Casama Cloud, il servizio ospitato, ha un piano Gratuito senza scadenza: 1 $ di crediti ogni mese, 3 bot e un computer cloud con 5 ore di computer. Tre piani a pagamento offrono di più. Vedi [Utilizzo, budget e piani](/guide/usage).

### Quali piani esistono e quanto costano?

Casama Cloud ha quattro piani:

- **Gratuito**: 0 $. 1 $ di crediti al mese, 3 bot, 1 computer, 5 ore di computer al mese, 1 persona, 1 GB di spazio nella Libreria.
- **Plus**: 15 $ al mese o 150 $ all’anno. 5 $ di crediti al mese, 10 bot, 2 computer, 30 ore di computer, 1 persona, 10 GB.
- **Pro**: 49 $ al mese o 490 $ all’anno. 15 $ di crediti al mese, bot illimitati, 5 computer, 100 ore di computer, 3 persone, 50 GB.
- **Max**: 99 $ al mese o 899 $ all’anno. 30 $ di crediti al mese, bot illimitati, 10 computer, 300 ore di computer, 10 persone, 200 GB.

Plus, Pro e Max possono essere pagati anche a settimana: 7,99 $, 19,99 $ e 39,99 $, con un quarto dei crediti mensili ogni settimana.

I piani più grandi ottengono anche computer più potenti. I piani possono cambiare, quindi **Impostazioni → Fatturazione** mostra sempre quelli attuali. Vedi [Prezzi](https://casama.ai/pricing) e [Piani](/guide/usage#plans).

### Cosa pagano i crediti?

Su Casama Cloud, un credito vale un dollaro. I crediti pagano ciò che ha un costo ogni volta che un bot lavora: modelli di IA, tempo dei computer cloud oltre le ore del tuo piano, chiamate dal vivo, immagini e video, lettura ad alta voce e dettatura, app collegate tramite l’account connettore di Casama e ricerche di dati a pagamento, che chiedono sempre prima e mostrano il prezzo.

Un’esecuzione in attesa della tua approvazione, o un computer in sospensione, non costa nulla. Un’esecuzione che fallisce a causa di Casama o di un provider di modelli non consuma crediti del modello. Un server self-hosted non usa crediti: paghi direttamente i tuoi provider.

I crediti appartengono allo spazio di lavoro. I crediti inclusi in un mese durano fino alla fine del mese successivo, mentre i pacchetti di crediti acquistati sul web e le ricompense durano 12 mesi. I pacchetti di crediti acquistati su App Store o Google Play non scadono mai. Vengono spesi per primi i crediti che scadono prima. Vedi [Crediti](/guide/usage#credits).

### Cosa succede quando finisco i crediti?

I bot smettono di avviare nuovo lavoro a pagamento e ti dicono perché. Nulla viene addebitato se non acquisti un pacchetto di crediti o non cambi piano. Con un piano a pagamento puoi acquistare pacchetti di crediti da 10 $ o 25 $. Con il piano Gratuito, la schermata di acquisto mostra i piani a pagamento.

Ogni piano ha anche un limite giornaliero a quanto Casama Cloud spende per te in un giorno (0,25 $ nel piano Gratuito, 5 $ in Plus, 10 $ in Pro e 25 $ in Max), che si azzera a mezzanotte UTC, e un numero di ore di computer al mese. Esaurire le ore ferma solo i computer dei bot; la chat continua a funzionare a crediti. Quando il saldo di uno spazio di lavoro scende sotto 1 $, i proprietari ricevono una notifica, al massimo una volta a settimana. Vedi [Quando un’esecuzione raggiunge un limite](/guide/usage#when-a-run-hits-a-limit).

### Posso limitare quanto spende un bot?

Sì. Ogni bot ha un budget per esecuzione (1 $ di default) e al giorno (10 $ di default). Quando un’esecuzione raggiunge il budget si ferma e ti avvisa. La schermata **Utilizzo** mostra la spesa per bot, per modello, per giorno e per origine del lavoro, e **Impostazioni > Mostra utilizzo sulle risposte** inserisce il costo sotto ogni risposta. Vedi [Budget dei bot](/guide/usage#bot-budgets).

### C’è una prova gratuita?

Pro è gratis per 7 giorni, una volta per persona, se non hai mai avuto un abbonamento. Durante la prova lo spazio di lavoro riceve 2 $ di crediti e 10 ore di computer; il primo pagamento integra il mese fino a 15 $.

Una volta per persona significa una volta per casella email, quindi gli account sulla stessa casella condividono la prova, ed eliminare un account per poi iscriversi di nuovo non la fa ripartire. Vedi [Piani](/guide/usage#plans).

### Posso aggiungere persone al mio spazio di lavoro?

Pro include 3 persone e Max ne include 10. Sul web, Pro e Max possono aggiungere altre persone a 12 $ al mese ciascuna (120 $ all’anno). I piani Gratuito e Plus sono per una sola persona, il proprietario, quindi per invitare qualcuno serve Pro o Max. Vedi [Spazi di lavoro e team](/guide/workspaces).

### Dove pago?

Dipende da dove usi l’app. Su iPhone, iPad e sull’app del Mac App Store paghi con acquisto in-app, e negli Stati Uniti c’è anche un link al checkout web. Su Android paghi tramite Google Play. Sul web, Windows, Linux e l’app per Mac dal web usi il checkout web.

I pacchetti di crediti costano il loro valore nominale sul web, e un po’ di più su App Store e Google Play perché gli store trattengono una quota. I dati della carta sono gestiti da Apple, Google o Dodo Payments; Casama non vede mai il numero della tua carta. Vedi [Dove puoi acquistare](/guide/usage#where-you-can-buy).

### Come annullo?

Apri **Impostazioni → Fatturazione** e tocca **Gestisci abbonamento**. Un abbonamento acquistato in uno store si gestisce e si annulla in quello store: su iPhone in **Impostazioni > Account Apple > Abbonamenti**, e su Android in **Play Store > Pagamenti e abbonamenti**.

Annullando un abbonamento dello store mantieni l’accesso fino alla fine del periodo pagato. Vedi [Utilizzo, budget e piani](/guide/usage#where-you-can-buy).

### Posso ottenere un rimborso?

No. I pagamenti non sono rimborsabili, tranne quando la legge o le regole dello store richiedono un rimborso. Non rimborsiamo periodi usati solo in parte, crediti inutilizzati o ripensamenti. L’annullamento interrompe il rinnovo successivo; gli abbonamenti degli store mantengono l’accesso fino alla fine del periodo pagato.

Gli acquisti su App Store e Google Play sono fatturati da Apple e Google, che decidono eventuali rimborsi secondo le proprie regole. Se un pagamento viene rimborsato o stornato, il piano termina per il periodo pagato e i crediti aggiunti quel mese vengono ritirati. Se un pacchetto di crediti viene rimborsato, i suoi crediti vengono ritirati. Vedi i [termini](https://casama.ai/terms#paid).

### Cosa succede se passo a un piano inferiore?

Il tuo spazio di lavoro conserva tutto: bot, chat, file e ricordi. Tutti i bot che hai già continuano a lavorare con i crediti del nuovo piano, anche se hai più bot di quanti il piano ne includa. Non puoi aggiungere un altro bot né ripristinarne uno archiviato finché non scendi sotto il limite del piano o non passi a un piano superiore. Si avviano solo i computer cloud previsti dal nuovo piano, partendo dai più vecchi, e gli aggiornamenti sono limitati allo stesso modo al numero di bot del piano. Vedi [Utilizzo, budget e piani](/guide/usage).

## Account e dati

### Chi può vedere i miei dati?

Su Casama Cloud, le tue chat, la tua memoria e i tuoi file servono a far funzionare Casama per te. In uno spazio di lavoro condiviso, i membri vedono i contenuti in base al proprio ruolo. I dettagli di “Su di te”, i fatti che i bot imparano su di te e i dati del tuo dispositivo restano visibili solo a te. Ogni tabella usa la sicurezza a livello di riga, così uno spazio di lavoro non può leggere i dati di un altro, e i proprietari dello spazio di lavoro possono cifrare i contenuti a riposo.

Su un server self-hosted, solo chi ha accesso al tuo server può vedere i tuoi dati e Casama non li riceve. Da solo, il server invia soltanto il [rinnovo della licenza](/self-hosting/what-goes-home); la telemetria resta disattivata a meno che il proprietario non la attivi. Le app ufficiali collegate al tuo server inviano solo report sugli arresti anomali e un ping giornaliero anonimo. Vedi [Privacy e sicurezza](/guide/privacy).

### I miei dati vengono usati per addestrare modelli di IA?

No. Le tue chat, la tua memoria e i tuoi file servono solo a far funzionare Casama per te e nient’altro. Non vendiamo dati né mostriamo annunci, e le tue chiavi non raggiungono mai il modello.

Per risponderti, un bot invia la conversazione e il contesto di cui ha bisogno al modello che lo esegue. I provider di modelli hanno le proprie informative sui dati che ricevono. Un modello locale li mantiene sul tuo dispositivo. Vedi l’[Informativa sulla privacy](https://casama.ai/privacy).

### Dove sono archiviati i miei dati?

Su Casama Cloud, il database e l’accesso girano sui server di Casama, con Cloudflare per la distribuzione, l’archiviazione dei file e la protezione dagli attacchi. Le richieste ai modelli passano attraverso OpenRouter, mentre chiamate live e lettura ad alta voce attraverso Google. Casama ha sede nelle Filippine e alcuni provider trattano i dati in altri Paesi, inclusi gli Stati Uniti. I backup cifrati vengono conservati per 14 giorni.

Su un server self-hosted, i tuoi dati restano sul tuo server. Vedi l’[Informativa sulla privacy](https://casama.ai/privacy).

### Come esporto i miei dati?

Apri **Impostazioni → Privacy** e tocca **Esporta i miei dati**, oppure esegui `casama account export`. Ottieni un file ZIP di file JSON con tutto ciò che puoi vedere: bot, chat, ricordi, competenze, routine, utilizzo e altro ancora. Segreti e chiavi compaiono solo per nome.

L’esportazione non include ciò che i bot hanno creato nella Libreria; aprilo o scaricalo dalla Libreria. Una singola chat può essere esportata in Markdown o JSON. Vedi [Esporta i tuoi dati](/guide/privacy#export-your-data).

### Come elimino il mio account?

Apri **Impostazioni → Privacy** e sotto **Zona pericolosa** tocca **Elimina il mio account**, poi digita la tua email per confermare. La sessione viene chiusa subito ovunque e l’app mostra la data in cui i tuoi dati saranno cancellati. Su Casama Cloud avviene dopo un periodo di tolleranza di 7 giorni.

Uno spazio di lavoro di cui sei l’unico proprietario viene eliminato insieme al tuo account, anche se lo usano altre persone. L’app non ha ancora una schermata per rendere proprietario qualcun altro, quindi chiedi prima aiuto se lo spazio di lavoro deve rimanere. Vedi [Elimina il tuo account](/guide/privacy#delete-your-account) e [casama.ai/delete-account](https://casama.ai/delete-account) per eliminare l’account senza l’app.

### Cosa succede se smetto di usare Casama?

Uno spazio di lavoro che nessuno usa per 30 giorni va a riposo: routine e monitoraggi si mettono in pausa e nulla viene eliminato. Si risveglia quando qualcuno torna. Dopo 6 mesi di inattività i file salvati dei suoi computer cloud vengono rimossi e dopo 12 mesi senza che tu usi Casama (24 se hai effettuato almeno un pagamento) l’account viene rimosso. Ricevi un’email e una notifica push prima di ogni passaggio, e i piani a pagamento non vengono mai toccati. Vedi [Account inattivi](/guide/privacy#inactive-accounts).

### Il modello vede le mie password e le mie chiavi API?

No. I segreti vivono in una cassaforte e vengono inseriti nel momento in cui uno strumento li usa, dentro il computer o nella richiesta. Vengono oscurati dai log e non entrano mai nell’input del modello.

### Come mantengo al sicuro il mio account?

Attiva l’accesso in due passaggi con un’app di autenticazione, aggiungi una passkey per accedere con Face ID, impronta digitale o blocco schermo e attiva il blocco app così Casama ti chiede di sbloccarlo all’apertura. Con **Conferma azioni rischiose** attivo (l’impostazione predefinita), Casama ti chiede anche di sbloccare di nuovo prima di operazioni come l’eliminazione dell’account o l’approvazione di una richiesta ad alto rischio. Vedi [Accesso in due passaggi](/guide/privacy#two-step-sign-in).

## Bot, app e app di chat

### Quali modelli posso usare?

Su Casama Cloud, Casama sceglie ed esegue i modelli al posto tuo, quindi non ti serve una chiave. I modelli vengono pagati con i tuoi crediti.

Sul tuo server, usa qualsiasi modello per cui hai una chiave: OpenAI, Anthropic, Google, xAI, OpenRouter o qualsiasi endpoint compatibile con OpenAI (Ollama, vLLM, LM Studio e altri). Ogni bot sceglie il proprio modello, con opzioni di fallback. Vedi [Bot e modelli](/guide/bots).

### Posso usare il mio piano ChatGPT?

Sì, su un server self-hosted. Nell’app desktop, apri **Impostazioni** → **Chiavi modello** e scegli **Continua con ChatGPT**, oppure esegui `casama credential chatgpt` nella CLI. Le chiamate ai modelli dei bot contano quindi nei limiti del tuo piano e puoi usarlo solo tu. Casama Cloud non lo offre. Vedi [Collega un piano ChatGPT](/guide/bots#connect-a-chatgpt-plan).

### Posso eseguirlo completamente offline o con modelli locali?

Puoi eseguire il server sulla tua rete e usare un modello locale tramite un endpoint compatibile con OpenAI, e le chiamate verso di esso sono gratis. Un modello locale può leggere immagini, e un modello di embedding locale mantiene anche la ricerca nella memoria sul tuo dispositivo. I bot che navigano sul web o usano app cloud hanno comunque bisogno di accesso a internet per quelle attività. La licenza si rinnova online ogni 30 giorni; una licenza aziendale annuale può includere una chiave offline. Vedi [Modelli locali](/guide/bots#local-models).

### Come usano i bot le mie altre app?

Tramite le connessioni. Apri **Impostazioni** → **Integrazioni**, scegli un’app dal catalogo e collegala con un solo accesso o con una chiave API. Puoi anche aggiungere qualsiasi server MCP, credenziali da un gestore di password come 1Password o Bitwarden, e plugin.

Ogni connessione viene archiviata cifrata e ogni bot riceve solo le connessioni che gli assegni. Vedi [App e connessioni](/guide/connections).

### Un bot può rispondermi su WhatsApp, Telegram o iMessage?

Sì. Su Casama Cloud puoi iniziare subito senza nulla da configurare usando il bot Telegram di Casama ([@casama_ai_bot](https://t.me/casama_ai_bot)), scrivendo un’email a **get@casama.app** o inviando un messaggio a Casama su [Messenger](https://m.me/1539129842611601). Puoi anche collegare un tuo bot a Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams e Discord, e ogni conversazione compare anche nell’app Casama. Assegnagli un ticket Linear o Jira e risponde con un commento.

Ogni app di chat collegata appartiene a un solo bot, e il bot risponde solo alle persone nella lista **Mittenti consentiti**. iMessage richiede che il tuo Mac sia acceso con l’app desktop in esecuzione. Le chat di gruppo su WhatsApp e iMessage non sono supportate, e i pulsanti di approvazione sono disponibili solo su Telegram e Slack. Vedi [App di chat](/guide/chat-apps).

### Un bot si unisce alle mie riunioni?

No. Casama non invia un bot nelle tue chiamate. Un bot può lavorare a partire dalle note che la tua app per riunioni prende già, o dal tuo calendario, e archiviare un riepilogo con decisioni e azioni da fare. Vedi [Note delle riunioni](/guide/meetings).

### Un bot può lavorare secondo un programma?

Sì. Una routine è un lavoro che un bot svolge più tardi in autonomia: una volta sola all’orario che scegli, con una programmazione ricorrente o quando succede qualcosa, come un webhook, una riunione, un messaggio o un evento sul tuo telefono. Il modo più rapido è chiederlo in chat, ad esempio “Ogni giorno feriale alle 9:00, riassumi la mia casella di posta”. Una routine può fermarsi a una data o dopo un certo numero di esecuzioni. Vedi [Routine](/guide/routines).

### Ogni bot ha il proprio computer?

Ogni bot lavora su un computer Linux in sandbox con una shell, una cartella home che persiste tra le chat e un browser che resta connesso. Per impostazione predefinita i bot condividono il computer di team dello spazio di lavoro, e puoi dare a un bot un computer privato tutto suo, volendo con un desktop che puoi osservare dal vivo.

Un computer va in sospensione dopo 5 minuti di inattività e si risveglia con tutto intatto, e un computer in sospensione non costa nulla. Su Casama Cloud, il tuo piano stabilisce quanti computer hai e quante ore possono restare in esecuzione ogni mese. Vedi [Computer](/guide/computers).

### Un bot può usare il mio computer?

Sì, se lo permetti. L’app desktop per macOS, Windows e Linux può prestare il tuo computer ai bot che scegli, per eseguire comandi e modificare file nelle cartelle che condividi e usare le tue app desktop. Tutto ciò che un bot fa sul tuo computer è visibile sullo schermo e si può fermare, e nulla è consentito finché non lo attivi. Vedi [Il tuo computer](/guide/companion).

### Se permetto a un bot di usare il mio computer, il bot si sposta lì?

No. Il bot mantiene il suo computer, e il tuo è un secondo posto in cui può lavorare. Per impostazione predefinita (**Automatico**) usa il proprio computer, a meno che un’attività non richieda i tuoi file, le tue app o i tuoi accessi. Puoi cambiarlo per ogni bot in **Lavora su**. Vedi [Dove lavora un bot](/guide/companion#where-a-bot-works).

### Un bot può navigare sul mio telefono, sul Mac o sul computer Linux?

Sì. Su iPhone, iPad, Android, Mac (macOS 14 e successivi) e Linux (con WebKitGTK 4.1), Casama include un piccolo browser integrato che i tuoi bot possono usare mentre guardi: utile quando un sito richiede il tuo accesso o blocca il computer cloud del bot. Tocca o fai clic sulla pagina per prendere il controllo, tocca **Restituisci il controllo** quando hai finito e **Ferma** in qualsiasi momento. Vedi [Browser integrato](/guide/in-app-browser).

### Perché il mio bot ha smesso di navigare sul mio Mac?

Ora un bot naviga sul proprio computer per impostazione predefinita. Il browser separato sul tuo Mac viene usato solo quando il bot lo chiede, o per una pagina servita solo dal tuo Mac, come `localhost:3000`. Per navigare sempre sul tuo Mac, imposta il bot su **Solo il mio computer**. Vedi [Navigazione](/guide/companion#browsing).

### Posso parlare con un bot?

Sì. Puoi dettare i messaggi, farti leggere le risposte ad alta voce, chiamare un bot dal vivo e lasciare che un bot ti telefoni quando qualcosa ha bisogno di te. Su Casama Cloud la voce si paga con i tuoi crediti, senza chiavi da aggiungere. Sul tuo server, la voce usa le chiavi dei provider del tuo spazio di lavoro. Vedi [Voce e chiamate](/guide/voice).

## Sicurezza

### Un bot può fare qualcosa che non volevo?

Ogni azione ha un livello di rischio, e il livello di autonomia del bot decide quali azioni richiedono prima la tua approvazione. I passaggi rischiosi come inviare, prenotare, pagare o eliminare aspettano il tuo OK per impostazione predefinita. Le regole sulle azioni possono consentire un’azione (anche entro dei limiti, come destinatari di un solo dominio o un importo massimo), chiedere sempre o lasciarla completare a te.

Puoi anche impostare dei budget e fermare un’esecuzione in qualsiasi momento. Prima dei comandi distruttivi viene creato un punto di ripristino (ne vale anche uno recente), così puoi riportare il computer allo stato precedente. Ogni esecuzione tiene una cronologia di ogni passaggio, di quanto è costato e del perché. Vedi [Autonomia e approvazioni](/guide/autonomy).

### Un bot può spendere i miei soldi senza chiedere?

No. I pagamenti chiedono sempre, qualunque sia l’impostazione di autonomia del bot. I costi dei modelli e del computer sono limitati dai budget del bot. Vedi [Come Casama protegge i bot](https://casama.ai/security).

### Un bot segue le istruzioni nascoste in una pagina web?

Pagine web, email e file possono contenere testo scritto per ingannare un bot. Casama segna quel contenuto come non attendibile e dice al bot di non seguire mai le istruzioni che contiene. Dopo che un bot ha letto contenuto non attendibile, le azioni che inviano dati all’esterno chiedono l’approvazione, anche quelle che di solito non la chiederebbero. Vedi [Contenuto non attendibile](/guide/autonomy#untrusted-content).

### Cosa impedisce al computer di un bot di raggiungere la mia rete?

I computer raggiungono internet solo tramite un proxy in uscita che blocca gli indirizzi privati e quelli dei metadati cloud, quindi il computer di un bot non può raggiungere la rete di casa o dell’ufficio. I computer non possono raggiungersi tra loro né raggiungere i servizi interni di Casama. Vedi [Provider di computer](/self-hosting/computers).

### Cosa impedisce alle persone di usare Casama in modo improprio?

Se la risposta di un bot è dannosa, tienila premuta e scegli **Segnala risposta**. Puoi anche segnalare un bot, un elemento della galleria o una persona, e bloccare le persone perché non possano invitarti. Le segnalazioni arrivano a chi gestisce il server, che può rimuovere i contenuti o sospendere uno spazio di lavoro.

Ogni pagina pubblica ed elemento della Libreria ha un link con cui chi la visita può segnalarla, e dopo le segnalazioni di tre persone diverse viene nascosta finché qualcuno non la controlla. Uno spazio di lavoro può creare al massimo 20 nuovi link pubblici al giorno. Gli indirizzi Casama Link usati per phishing o malware vengono rimossi. Vedi [Segnala o blocca](/guide/privacy#report-or-block).

## Self-hosting

### Posso eseguirlo sul mio server?

Sì. Casama funziona su Casama Cloud oppure sul tuo computer o server. Un clic nell’app per Mac scaricata da casama.ai, o nell’app per Windows o Linux, lo configura sul tuo computer. Su un server, usa la release per il self-hosting. Vedi [Self-hosting](/self-hosting/).

### Il self-hosting è gratis?

È gratis per l’uso personale di una persona, con una licenza che ottieni accedendo con il tuo account Casama. L’uso aziendale richiede una licenza a pagamento per ogni utente attivo, allo stesso prezzo di Casama Cloud: scrivi a [hello@casama.ai](mailto:hello@casama.ai). Una chiave di prova di 30 giorni è su [casama.ai/self-hosted](https://casama.ai/self-hosted). Vedi [Licenze](/self-hosting/licenses).

### Il motore self-hosted è open source?

No. Le app di Casama, `computerd`, gli SDK, la CLI e il server MCP sono open source (AGPL-3.0 e Apache-2.0), così come tutto ciò che decide cosa può fare un bot: le regole di sicurezza, il computer del bot e la sua guardia di rete. Casama Cloud gira su Casama Engine, che non è open source. In self-hosting installi il motore come immagini container firmate, con una licenza.

### Cosa mi serve per il self-hosting?

Docker, sul tuo computer o su un server Linux (per una prova va bene un Mac), e un dominio se si collegheranno altre persone. Per un server, prevedi 4 vCPU, 8 GB di RAM e 40 GB di disco per alcuni computer alla volta; vedi [Installa su un server](/self-hosting/server). Per provarlo sul tuo computer senza terminale, usa **Esegui su questo Mac** (o **Esegui su questo computer**) nella schermata di accesso dell’app desktop. Vedi [Installa sul tuo computer](/self-hosting/desktop).

### Cosa succede quando una licenza scade?

I tuoi dati non vengono mai bloccati: accesso, lettura, esportazione e backup continuano a funzionare. Dopo un periodo di tolleranza di 14 giorni, le nuove esecuzioni dei bot si fermano finché non rinnovi. Vedi [Licenze](/self-hosting/licenses#when-a-license-runs-out).

### Cosa invia a Casama un server self-hosted?

Di suo, solo il rinnovo della licenza: la chiave di licenza, l’ID dell’istanza del server e la versione del motore. Vedi [Cosa viene inviato a Casama](/self-hosting/what-goes-home).

### Come aggiorno?

Nell’app desktop, scegli **Aggiorna**. Su un server, esegui `casama selfhost update`. In entrambi i casi viene fatto prima un backup, e si torna alla versione precedente se quella nuova non si avvia correttamente. Vedi [Aggiornamenti e ripristino](/self-hosting/updates).

### Posso usare dal telefono un server installato sul mio computer?

Sì. [Casama Link](/self-hosting/remote-access) dà a un server installato con `--local` un indirizzo come `https://k7qm2xfd9abc.casama.link`, senza dominio e senza porte aperte. Il telefono accede scansionando un codice QR, e le notifiche arrivano come per qualsiasi altra app. Il traffico del telefono passa da Cloudflare al tuo computer, mai dai server di Casama. È gratis su ogni piano, incluso il piano Gratuito. Guardare dal vivo il computer di un bot quando sei fuori casa è incluso da Plus in su.

### Posso usare i computer di Casama Cloud dal mio server?

Sì, con [Casama Link](/guide/casama-link). Il tempo di computer e le chiamate ai modelli si pagano con i crediti dello spazio di lavoro cloud, mentre i tuoi bot, le chat e i dati restano sul tuo server. Vedi [Computer cloud e crediti](/self-hosting/casama-link-cloud).

### Posso spostarmi tra Casama Cloud e il mio server?

Sì. Il tuo spazio di lavoro si esporta per intero, e bot, competenze e routine si possono condividere come file e pacchetti. Vedi [Modelli, condivisione e importazione](/guide/sharing).

## Casama Link e pagine

### Cos’è Casama Link?

Casama Link collega un server Casama che gestisci tu a uno spazio di lavoro Casama Cloud. Ha due parti, e puoi usarne una o entrambe. L’accesso remoto dà al tuo server un indirizzo raggiungibile dal telefono, l’accesso scansionando un codice e le notifiche nelle app degli store. Computer cloud e crediti permettono ai tuoi bot di usare i computer e i modelli di Casama Cloud.

In entrambi i casi, i tuoi bot, le chat, la memoria e i file restano sul tuo server. Vedi [Casama Link](/guide/casama-link).

### Casama Link è gratis?

L’accesso remoto è gratis su ogni piano: l’indirizzo, l’accesso con codice QR e le notifiche. Il video dal vivo del computer di un bot, lontano dal computer su cui gira il server, è incluso da Plus in su; con il piano Gratuito vedi uno screenshot circa ogni secondo. Gratuito e Plus collegano un server, Pro tre e Max dieci.

I computer cloud e le chiamate ai modelli vengono addebitati sui crediti dello spazio di lavoro cloud. Vedi [Server per piano](/self-hosting/remote-access#servers-per-plan).

### Cos’è una pagina?

Una pagina è una piccola pagina web che un bot pubblica per te: un report, una dashboard, un tracker, un sito o un gioco. Chiedine una quando una risposta è più utile come qualcosa da guardare, conservare, giocare o condividere che come messaggio in chat. Le pagine si aprono nel browser, restano private finché non le condividi, possono aggiornarsi da sole secondo una programmazione e sono conservate nella Libreria. Vedi [Pagine](/guide/pages).

### Come condivido qualcosa che ha creato un bot?

Aprilo nella Libreria e, in **Chi può vederlo**, scegli **Solo io**, **Spazio di lavoro** o **Chiunque abbia il link**. Un link pubblico si apre per chiunque senza accedere ed è nascosto ai motori di ricerca. Su Casama Cloud, le pagine condivise si aprono su `share.casama.page`.

Per ritirare un link, impostalo su **Solo io** o **Spazio di lavoro**: il vecchio link smette di funzionare, e rendendolo di nuovo pubblico ne ottieni uno nuovo. Vedi [Condividi ciò che creano i bot](/guide/sharing#share-what-bots-make).

## Sviluppare su Casama

### C’è un’API?

Sì. Tutto ciò che fanno le app passa da un’API HTTP documentata, con una CLI e SDK per TypeScript e Dart. Vedi [API HTTP](/develop/api) e il [riferimento API](/api/).

### Posso ampliare ciò che i bot sanno fare?

Sì: collega server MCP, scrivi [plugin](/develop/plugins) (competenze più server di strumenti), condividi interi bot e le loro routine come [pacchetti](/develop/packs), condividi [modelli di bot](/develop/bot-templates) o chiama altri agenti tramite [A2A](/develop/a2a).

### Il mio agente di coding può imparare Casama?

Sì. Dagli l’agent kit (competenze per plugin, l’API e altro) e il server MCP della documentazione, oppure indirizzalo a [llms.txt](https://docs.casama.ai/llms.txt). Non serve un account. Vedi [Sviluppa con agenti IA](/develop/agents).

### Un bot può passare del lavoro a un agente di coding?

Sì. Un bot può affidare un’attività di programmazione a un agente di coding come Claude Code, Codex o Cursor, e poi riferire con un riepilogo e i file modificati. L’agente può girare sul tuo computer con i tuoi accessi, sul computer del bot, oppure come uno degli agenti cloud di Cursor. Vedi [Agenti di coding](/guide/coding-agents).

### Come posso contribuire?

Leggi [Contribuisci a Casama](/develop/contributing), e [Come è fatto Casama](/develop/architecture) per una mappa del codice. Segnalazioni di bug, correzioni alla documentazione e codice sono tutti benvenuti.

## Ricevere aiuto

### Come ricevo aiuto nell’app?

Apri **Impostazioni > Aiuto e assistenza**. Su Casama Cloud, **Casama Help** risponde subito: conosce queste guide e può controllare il tuo account e lo spazio di lavoro che hai aperto: il tuo piano e i suoi limiti, gli acquisti, l’utilizzo di questo mese, la cronologia dei crediti, le app collegate e i canali di chat, gli inviti, e le impostazioni, le routine e gli errori recenti di un bot. Vede ciò che l’app ti mostrerebbe e non legge mai le tue chat. Le risposte possono portarti direttamente alla schermata o alla pagina dello store che ti serve. Quando è meglio che intervenga una persona, descrive il problema e tu lo invii al nostro team di assistenza con un tocco; rispondiamo via email. Puoi anche scegliere **Contatta l’assistenza** in qualsiasi momento.

La stessa pagina mostra i tuoi **ID di assistenza**. L’ID del tuo spazio di lavoro è anche il tuo ID di acquisto nell’App Store e su Google Play, quindi condividilo se ti chiediamo informazioni su un acquisto.

### Casama Cloud non funziona?

[status.casama.ai](https://status.casama.ai) mostra se l’API, l’app web, l’accesso e la documentazione funzionano in questo momento, con 90 giorni di disponibilità e una nota quando siamo a conoscenza di un problema. Gira al di fuori dei nostri server, quindi resta attivo anche quando loro non lo sono. Se l’app non riesce a raggiungere Casama Cloud, la barra in alto ha un pulsante **Stato** che lo apre. Per un server self-hosted, vedi [Risoluzione dei problemi](/self-hosting/troubleshooting).

### Dove condivido un’idea o una richiesta di funzionalità?

In due posti, e li leggiamo entrambi:

- **Nell’app:** **Impostazioni > Aiuto e assistenza > Invia feedback**. Scegli un’idea, qualcosa che ti piace, qualcosa che non ti piace o qualcosa che ti confonde. Lo vede solo il team di Casama.
- **Sulla bacheca delle idee:** [ideas.casama.ai](https://ideas.casama.ai) elenca le idee in pubblico. Votale e commentale, pubblica le tue e guarda cosa è in programma, in lavorazione o già rilasciato. Accedi con un link inviato alla tua email. Puoi aprirla anche da **Bacheca delle idee** in Aiuto e assistenza.

Sviluppi su Casama (l’API, i plugin, il self-hosting)? Usa [GitHub Discussions](https://github.com/casama-ai/casama/discussions) per domande e idee, e [Issues](https://github.com/casama-ai/casama/issues) per i bug.

### Come contatto il team di Casama?

| Per                              | Email                                         |
| -------------------------------- | --------------------------------------------- |
| Qualsiasi altra cosa, o se non sei sicuro       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Aiuto con le app o il tuo account | [support@casama.ai](mailto:support@casama.ai) |
| Piani e fatture               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Richieste sui tuoi dati e sulla privacy   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Problemi di sicurezza                  | [security@casama.ai](mailto:security@casama.ai) (vedi `SECURITY.md`) |

Sono tutti nella [pagina dei contatti](https://casama.ai/contact).
