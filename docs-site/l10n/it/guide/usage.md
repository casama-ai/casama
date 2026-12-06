# Utilizzo, budget e piani

Casama tiene traccia di ciò che ogni bot spende in modelli, computer cloud e altri servizi a consumo. Usa questa pagina per vedere dove vanno i soldi, limitare quanto può spendere un bot e capire i piani e i crediti di Casama Cloud. Se fai self-hosting, non ci sono piani Cloud né paywall: paghi direttamente i tuoi fornitori e imposti i tuoi limiti.

## Vedi utilizzo e costi

1. Apri **Impostazioni**. La riga **Utilizzo** mostra la spesa per i modelli di questo mese.
2. Tocca **Utilizzo**.
3. Scegli un periodo: **Oggi**, **Questa settimana**, **Questo mese** o **Quest'anno**.

I numeri vengono caricati ogni volta che apri **Utilizzo**. Per ricaricarli mentre è aperto, tocca il pulsante di aggiornamento in alto o trascina verso il basso.

Su Casama Cloud, in alto c'è un indicatore dei crediti (vedi [Crediti](#credits)). La schermata mostra:

| Sezione | Cosa mostra |
| --- | --- |
| **Spesa**, **Esecuzioni** | Totali del periodo, in dollari |
| **Spesa per giorno** | Spesa al giorno (al mese se scegli **Quest'anno**) |
| **Per bot** | Spesa per bot. **Non associato a un bot** comprende l'utilizzo senza bot. |
| **Per modello** | Spesa per modello. **Computer e altro** comprende l'utilizzo non legato ai modelli. |
| **Per origine** | Spesa ed esecuzioni in base a da dove è arrivato il lavoro: **Chat**, **App di chat**, **Routine**, **API e altri agenti** o **Altro** (utilizzo non legato a un'esecuzione) |
| **Per persona** | Solo per gli amministratori dello spazio di lavoro: spesa ed esecuzioni in base a chi ha avviato il lavoro. **Automatico** è il lavoro che nessuno ha avviato direttamente. |
| **Tutto a consumo** | Ogni voce a consumo, come **Modelli IA** (input e output insieme), **Tempo computer cloud**, **Vista dal vivo** e **Leggi ad alta voce** |

### Filtra l'utilizzo

Sotto il periodo, dei chip restringono tutti i numeri della schermata:

- **Tutti i bot**: un solo bot (compare quando lo spazio di lavoro ne ha più di uno).
- **Tutti i modelli**: un solo modello (compare quando ne è stato usato più di uno).
- **Tutte le origini**: chat, app di chat, routine o l'API.
- **Tutti**: **Solo io** oppure, per gli amministratori, qualsiasi membro che abbia avviato del lavoro.

Puoi anche toccare una riga in **Per bot**, **Per modello**, **Per origine** o **Per persona** per filtrare in base a essa. I filtri si sommano, ad esempio le routine di un bot su un modello. Tocca **Cancella** per rivedere tutto. Le esportazioni e **Chiedi a un bot** usano i numeri filtrati e indicano cosa è stato filtrato.

Per conservarne una copia, tocca **Esporta CSV**. Il conteggio dei token ed **Esporta JSON** sono in **Avanzate**.

::: tip
I costi sono stime basate sul conteggio dei token e sui prezzi pubblicati. La fattura del tuo fornitore di modelli è quella che fa fede.
:::

Dalla CLI:

```sh
casama usage --period day    # or month (the default)
```

Stampa il totale e il costo e i token di ogni bot. Per un output leggibile da una macchina, metti `--json` prima del comando: `casama --json usage`.

## Vedi quanto è costata ogni risposta

Per vedere quanto costa ogni risposta mentre chatti, attiva **Impostazioni > Mostra utilizzo sulle risposte**. È disattivato di default e viene salvato su ogni dispositivo.

Quando è attivo, sotto l'ultimo messaggio di ogni risposta compare una piccola riga, ad esempio `$0.0420 · 18.2K tokens · 32s`. Mentre il bot lavora, la riga si aggiorna. Include le esecuzioni di supporto avviate dal bot per quella risposta. Tocca la riga per vedere:

- cosa è stato preso dai tuoi crediti, e cosa hanno speso le tue chiavi o il tuo piano ChatGPT;
- i token, quanto tempo ha richiesto la risposta e quanti passaggi ha fatto il bot;
- ogni voce a consumo, come input e output di ogni modello, il tempo del computer cloud e le ricerche web.

**Apri l'esecuzione**, da quel pannello, mostra la cronologia completa della risposta. Chiunque possa vedere la chat può vederne i costi. Gli stessi numeri arrivano da `GET /v1/runs/{id}/usage`.

## Chiedi a un bot del tuo utilizzo

1. Nella schermata **Utilizzo**, tocca **Chiedi a un bot**.
2. In **Quale bot deve occuparsene?**, scegli un bot.

Casama avvia una nuova chat con quel bot e gli invia un riepilogo del periodo. Il bot può anche controllare da solo i numeri aggiornati: ogni bot ha uno strumento di sola lettura sull'utilizzo che riporta la spesa dello spazio di lavoro per un giorno, una settimana, un mese o un anno, per bot, modello, giorno e voce a consumo. Puoi chiedere a qualsiasi bot "quanto abbiamo speso questa settimana?" in qualsiasi momento.

## Budget dei bot

Ogni bot ha due limiti di spesa:

| Limite | Predefinito | Cosa succede quando viene raggiunto |
| --- | --- | --- |
| Per esecuzione | $1 | L'esecuzione si ferma con "This run reached its budget" |
| Al giorno | $10 | Le esecuzioni del bot si fermano, e le nuove vengono rifiutate fino al giorno successivo (mezzanotte UTC) |

Impostali quando crei un bot con la CLI:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Oppure passa `budget` (`per_run_usd`, `daily_usd`) quando crei un bot tramite l'[API](/develop/api).

Un bot che gestisce altri bot può impostare i budget dei bot che crea o modifica, ma mai più alti del proprio. Quando un bot affida del lavoro a un subagente, il subagente riceve il 20% di ciò che resta all'esecuzione principale (almeno un centesimo).

### Altri limiti su ogni esecuzione

| Limite | Valore |
| --- | --- |
| Passaggi per esecuzione | In base al piano: Gratuito 40, Plus 60, Pro 100, Max 150; 100 in self-hosting (8 per gli [aggiornamenti](/guide/routines#check-ins)) |
| Tempo per esecuzione | 30 minuti |
| Azioni ripetute | Vedi [la protezione dai cicli](/guide/autonomy#the-loop-guard) |

Quando un'esecuzione in chat esaurisce i passaggi o il tempo, il bot ti dice cosa ha fatto e cosa resta, e sotto la sua risposta compare **Continua**. Toccalo per avviare una nuova esecuzione che riprende l'attività da lì.

I progetti hanno un budget e una scadenza propri. Vedi [Progetti](/guide/projects). Per tutti i timeout, i limiti di sicurezza delle chiamate e i tetti dello spazio di lavoro in un unico posto, vedi [Limiti](/guide/limits).

## Quote dello spazio di lavoro

Su un server self-hosted, il proprietario dell'istanza può limitare ogni spazio di lavoro dalla console di amministrazione:

1. Apri **Impostazioni → Admin console → Workspaces**.
2. Trova lo spazio di lavoro e tocca **Modifica quote**.
3. Imposta **Max bots** e **Limite di spesa mensile (USD)**. Lascia un campo vuoto per non avere limiti.
4. Tocca **Salva**.

Il limite mensile conta la spesa dello spazio di lavoro dall'inizio del mese di calendario (UTC). Vedi [Spazi di lavoro e team](/guide/workspaces#the-admin-console).

## Quando un'esecuzione raggiunge un limite

I limiti vengono controllati all'avvio di un'esecuzione e prima di ogni passaggio del modello. Un'esecuzione che ne raggiunge uno termina come fallita con un messaggio chiaro e un codice stabile (per le chiamate dal vivo, vedi [Quando una chiamata dal vivo termina per un limite](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Codice | Significato |
| --- | --- |
| `budget_exceeded` | L'esecuzione ha raggiunto il budget per esecuzione |
| `daily_budget_exceeded` | Il bot ha raggiunto il budget giornaliero |
| `quota_exceeded` | Lo spazio di lavoro ha raggiunto il limite di spesa mensile |
| `out_of_credits` | Uno spazio di lavoro su Casama Cloud ha esaurito i crediti |
| `cloud_daily_cap` | Uno spazio di lavoro su Casama Cloud ha raggiunto il [limite giornaliero](#daily-limit) del suo piano. Si azzera a mezzanotte UTC. |
| `computer_hours_exceeded` | Uno spazio di lavoro su Casama Cloud ha usato le ore di computer del mese, quindi il suo computer non può avviarsi. La chat continua a funzionare con i crediti. |
| `plan_limit` | Uno spazio di lavoro su Casama Cloud ha superato un limite del piano, ad esempio quanti computer possono essere in esecuzione |
| `max_steps_exceeded` | L'esecuzione ha usato tutti i suoi passaggi |
| `wall_time_exceeded` | L'esecuzione ha esaurito il tempo |
| `stuck_looping` | Il bot continuava a fallire allo stesso modo e si è fermato. **Continua** riprende da dove si era fermato |
| `no_model_configured` | Il bot non ha un modello. Aggiungi una chiave del modello e scegli un modello in **Profilo del bot**. |
| `own_provider_required` | I modelli di Casama non sono disponibili sul tuo piano in questo momento. Aggiungi la tua chiave del modello in **Impostazioni → Modelli** o passa a un piano superiore. |
| `own_provider_limit` | La tua chiave del modello ha raggiunto il limite di frequenza o il tetto di spesa presso il suo fornitore. Controlla il tuo account presso quel fornitore, oppure attiva **Se il mio fornitore non risponde, usa i modelli di Casama** sulla chiave. |

## Piani e crediti di Casama Cloud

Su Casama Cloud, ogni spazio di lavoro ha un piano. Apri **Impostazioni → Fatturazione** per vederlo.

- **Il tuo piano** mostra il piano, come viene fatturato (**Fatturazione sul web**, **Fatturazione tramite App Store** o **Fatturazione tramite Google Play**), quando si rinnova o termina, il saldo dei **Crediti** e l'indicatore dei crediti.
- **Piani** elenca cosa include ogni piano: un numero di bot, ore di computer al mese, crediti al mese e indirizzi email per i bot.
- **Crediti** (solo piani a pagamento) elenca i pacchetti di crediti che puoi acquistare.
- **Persone extra** (Pro e Max, abbonamenti web) imposta per quante persone paghi oltre a quelle incluse nel piano.
- La riga dell'utilizzo mostra cosa hanno usato i bot questo mese e quanto è costato. Ogni addebito, con il server da cui proviene, è in **Avanzate**.

Proprietari e amministratori possono cambiare piano e acquistare crediti. I membri vedono il piano e l'utilizzo.

### Piani

| Piano | Prezzo | Crediti al mese | Bot | Computer (in esecuzione insieme) | Ore di computer al mese | Persone | Spazio della libreria |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratuito** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | 15 $ al mese, o 150 $ all’anno | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | 49 $ al mese, o 490 $ all’anno | $15 | Illimitati | 5 (2) | 100 | 3 | 50 GB |
| **Max** | 99 $ al mese, o 899 $ all’anno | $30 | Illimitati | 10 (2) | 300 | 10 | 200 GB |

Ogni piano dà anche ai bot [i loro indirizzi email](/guide/bot-email):

| Piano | Indirizzi | Email al giorno | Email a persone nuove al giorno | Casella di posta per indirizzo |
| --- | --- | --- | --- | --- |
| **Gratuito** | 1 | 20 | nessuna (risposte a te e alle persone che consenti) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro e Max si possono pagare anche a settimana (7,99 $, 19,99 $ e 39,99 $). Un piano settimanale ha gli stessi limiti di quello mensile e riceve un quarto dei suoi crediti per ogni settimana pagata; non ha una prova gratuita, e non vi si possono aggiungere persone extra.

Ogni piano limita anche quanto possono spendere i suoi bot sulla chiave dei modelli di Casama in un giorno (0,25 $ sul piano Gratuito, 5 $ su Plus, 10 $ su Pro e 25 $ su Max). I piani più grandi hanno anche computer più grandi: 1 vCPU e 1 GB di memoria su Gratuito e Plus, 2 su Pro e 4 su Max. I piani possono cambiare, quindi **Fatturazione** mostra sempre quelli attuali.

Lo spazio della libreria conta ciò che i bot conservano nella [Libreria](/guide/library). Con [Casama Link](/guide/casama-link), Gratuito e Plus collegano un server self-hosted, Pro tre e Max dieci, e la vista dal vivo fuori casa è inclusa da Plus in su.

**In esecuzione insieme:** avviare un altro computer mette in sospensione uno che nessuno usa da 2 minuti. Se sono tutti in uso, l'avvio viene rifiutato finché uno non si libera.

**Prova di Pro:** Pro è gratis per 7 giorni, una volta per persona, se non hai mai avuto un abbonamento. Durante la prova lo spazio di lavoro riceve 2 $ di crediti e 10 ore di computer; il primo pagamento integra il mese fino a 15 $.

**Una volta per persona** significa una volta per casella email: gli account sulla stessa casella (come `you+work@gmail.com`, o Gmail con i punti) condividono 1 $ al mese del piano Gratuito, la prova e le ricompense per gli inviti, ed eliminare un account e registrarsi di nuovo non li fa ripartire. I crediti del piano Gratuito vanno al primo spazio di lavoro gratuito del primo account della casella.

Una persona è un membro dello spazio di lavoro. Gratuito e Plus ne hanno una, il proprietario, quindi per invitare qualcuno serve Pro o Max. Sul web, Pro e Max possono aggiungere altre persone a 12 $ al mese ciascuna (120 $ all'anno). Una persona può possedere fino a cinque spazi di lavoro su Casama Cloud.

### Crediti

I crediti sono dollari: 1 credito = 1 $. L'indicatore dei crediti in cima a **Utilizzo** e sulla scheda del piano in **Fatturazione** mostra il tuo saldo (ad esempio **Crediti: 7,80 $**), una barra di quanto hai usato dei crediti di questo mese e, all'incirca, quante altre esecuzioni puoi fare al tuo costo abituale. La barra diventa ambra all'80% e rossa quando non resta nulla.

**Cronologia crediti** in **Impostazioni → Fatturazione** mostra da dove viene il saldo: gli ultimi crediti aggiunti o tolti al di fuori dell'utilizzo, come i crediti mensili, un pacchetto di crediti, una ricompensa per un invito o un bonus di benvenuto, un rimborso o crediti scaduti. Il costo di ogni chat è in **Utilizzo**, non qui.

I crediti pagano tutto ciò che Casama Cloud esegue per te: modelli IA sulla chiave di Casama, tempo del computer cloud, vista dal vivo, chiamate dal vivo, immagini e video, lettura ad alta voce e dettatura, e app collegate tramite l'account connettore di Casama. L'utilizzo viene detratto dal saldo ogni minuto. Ogni esecuzione su Casama Cloud richiede crediti, perché anche un'esecuzione breve può usare alcune di queste cose.

I crediti appartengono allo spazio di lavoro, non a una persona. La maggior parte non dura per sempre:

| Crediti | Durano fino a |
| --- | --- |
| I crediti inclusi di un mese | La fine del mese successivo |
| Pacchetti di crediti acquistati sul web o nell'app desktop, e ricompense | 12 mesi |
| Pacchetti di crediti acquistati nell'App Store o su Google Play | Non scadono mai |

I crediti che scadono prima vengono spesi per primi. Solo il tuo spazio di lavoro Gratuito più vecchio riceve i crediti mensili del piano Gratuito.

Un'esecuzione che fallisce per colpa di Casama o di un fornitore di modelli non costa crediti per i modelli: il suo utilizzo dei modelli viene condonato, o rimborsato se era già stato addebitato. Il tempo del computer viene comunque addebitato, perché il computer è stato in funzione. Le esecuzioni che si fermano a un limite, che entrano in un ciclo o che fermi tu vengono addebitate come al solito.

Quando il saldo di uno spazio di lavoro scende sotto 1 $ dopo un utilizzo recente, i suoi proprietari ricevono una notifica, al massimo una volta a settimana.

### Limite giornaliero

Ogni piano ha anche un limite giornaliero su quanto Casama Cloud spende per te in un giorno: modelli sulla chiave di Casama, chiamate dal vivo, immagini, lettura ad alta voce e app. Il tempo del computer non conta qui; ha le sue ore mensili.

| Piano | Limite giornaliero |
| --- | --- |
| Gratuito | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

Il limite ferma le esecuzioni da solo, anche se restano crediti. Sotto l'indicatore dei crediti, **Limite di oggi** mostra quanto è stato speso oggi rispetto al limite (ad esempio **0,10 $ su 0,25 $**) e quando si azzera. Diventa rosso quando il limite viene raggiunto. Il giorno si azzera a mezzanotte UTC. Per superarlo, passa a un piano superiore.

### Paywall

Quando uno spazio di lavoro esaurisce qualcosa incluso nel suo piano, il paywall si apre sopra ciò che stavi facendo, con il motivo (ad esempio "Il tuo piano consente 3 bot. Passa a un piano superiore per aggiungerne altri.") e i piani a pagamento affiancati. Chiudilo per tornare dov'eri, ad esempio a un pannello **Nuovo bot** compilato a metà. Ai membri viene chiesto di rivolgersi a un proprietario o a un amministratore per passare a un piano superiore. Succede quando:

- Il saldo dei crediti è pari o inferiore a zero. Le nuove esecuzioni vengono rifiutate finché non aggiungi crediti o cambi piano.
- Lo spazio di lavoro ha usato le ore di computer del mese e un bot ha bisogno del suo computer. Si ferma solo il computer; la chat continua a funzionare con i crediti. **Utilizzo** mostra le ore sotto i crediti.
- Creare un altro bot o computer, o aggiungere un altro membro, supererebbe il limite del piano.
- Il lavoro di un bot raggiunge un altro limite del piano, come il limite giornaliero sui modelli di Casama.

Uno spazio di lavoro a pagamento che esaurisce i crediti riceve invece un pannello con i pacchetti di crediti, con **Vedi i piani** sotto.

Sul piano Gratuito, **Fatturazione** mostra anche un banner **Passa a Pro** che apre il paywall.

### Dove puoi acquistare

| Dove usi l'app | Abbonamenti | Pacchetti di crediti |
| --- | --- | --- |
| iPhone, iPad e l'app del Mac App Store | Acquisto in-app. Negli Stati Uniti, anche un link al checkout web. | Acquisto in-app |
| Android | Google Play | Google Play |
| Web, Windows, Linux e l'app per Mac scaricata dal web | Checkout web | Checkout web |

I pacchetti di crediti sono da 10 $ e 25 $ di crediti, per gli spazi di lavoro con un piano a pagamento. Sul web costano il loro valore nominale. Nell'App Store e su Google Play costano un po' di più, perché gli store trattengono una quota.

Per gestire o annullare un abbonamento, tocca **Gestisci abbonamento**. Casama ricontrolla automaticamente i rinnovi dell'App Store e di Google Play prima della scadenza di un periodo, quindi di solito non devi ripristinare dopo un rinnovo o un cambio di piano; **Ripristina acquisti** resta disponibile come soluzione manuale se hai reinstallato l'app su un telefono. Annullare un abbonamento dello store mantiene l'accesso fino alla fine del periodo pagato; un rimborso lo termina.

Gli **acquisti di prova** (come TestFlight o i tester delle licenze Play) attivano le funzioni del piano con limiti da tester (3 $ di crediti al mese, 1 $ al giorno, 1 computer, 5 ore di computer) e non consumano la tua vera prova gratuita.

### Cambio di piano e codici sconto

Se paghi già sul web e cambi piano in Casama, prima che la tua carta venga addebitata si apre un pannello di conferma. Mostra cosa viene addebitato ora (con le imposte), l'eventuale credito per la parte non usata del periodo attuale, il prezzo di rinnovo e la prossima data di fatturazione, e chiede il blocco app se è impostato. Non viene addebitato nulla finché non tocchi **Conferma e paga**.

- I **nuovi abbonati** possono inserire un codice sconto direttamente nella pagina di checkout web.
- Gli **abbonati web esistenti** possono toccare **Hai un codice?** nel pannello di conferma del cambio di piano per vedere in anteprima il totale scontato e le condizioni di rinnovo prima di confermare.
- **Dove compare il campo del codice:** solo nella web app, nelle build desktop a download diretto e nelle build Android non Play. Le app dell'App Store e di Google Play non mostrano mai un campo per codici sconto o regalo; gli abbonati tramite store cambiano piano e riscattano i codici offerta dello store nel loro store.

### Invita amici

Su Casama Cloud, ognuno ha un codice e un link di invito personali in **Impostazioni → Invita amici**. Quando un amico si registra con il tuo codice e completa la sua prima chat, ricevete entrambi 2 $ di utilizzo gratuito in crediti. Puoi ottenere ricompense per un massimo di 20 amici. La ricompensa compare in **Utilizzo gratuito ottenuto** nella stessa schermata, e come riga in **Cronologia crediti** in **Impostazioni → Fatturazione**. Tocca il pulsante di aggiornamento in alto (o trascina verso il basso) per vedere una nuova ricompensa.

Un amico che si è registrato senza il tuo link può comunque inserire il tuo codice in **Hai il codice di un amico?**, entro una settimana dalla registrazione. I server self-hosted non mostrano gli inviti.

### Piani gratuiti da Casama

A volte Casama regala a uno spazio di lavoro un piano a pagamento, per un certo numero di mesi: via email o con un codice regalo (`G-XXXXX-XXXXX`, o un link casama.ai/g/). **Impostazioni → Fatturazione** indica allora **Gratuito da Casama** e la data di fine. Il piano funziona come uno a pagamento, con i suoi limiti e i suoi crediti mensili; non c'è nulla da gestire o annullare. Un piano gratuito va su uno spazio di lavoro di tua proprietà: via email, il più vecchio; con un codice, quello che scegli.

- **Riscatta un codice** nella web app o nell'app desktop scaricata da casama.ai: **Impostazioni → Fatturazione → Hai un codice regalo?**, oppure apri il link. Le app dell'App Store e di Google Play non accettano codici, ma il piano compare anche lì una volta riscattato. Una persona può riscattare un solo codice regalo, in tutto.
- **Nell'ultima settimana** ricevi un promemoria, via notifica push ed email, e **Mantieni Pro** (o il nome del piano) nella schermata di fatturazione per iniziare a pagare prima della fine. Prima di quella settimana non si può acquistare lo stesso piano; un altro sì.
- **Quando termina**, lo spazio di lavoro torna al piano Gratuito. I crediti già concessi restano. Acquistare un qualsiasi piano durante un piano gratuito lo sostituisce.

## Self-hosting: niente piani Cloud

<ReelStrip :ids="['g6', 'g6b']" />

Su un server self-hosted la fatturazione è disattivata, a meno che tu non la attivi. **Impostazioni → Fatturazione** è nascosto, e i limiti dei piani Cloud non si applicano. Ciò che il tuo server consente dipende dalla sua [licenza](/self-hosting/licenses): una licenza personale copre un membro. I budget dei bot e le eventuali quote impostate dal proprietario dell'istanza valgono comunque.

## Limiti

- L'app non modifica ancora i budget dei bot. Impostali alla creazione con la CLI o l'API, oppure chiedi a un bot che gestisce bot di abbassarli. Cambiare il budget di un bot esistente non è possibile né nell'app né nella CLI.
- `casama usage` supporta solo `day` e `month`. Usa l'app per settimane e anni.
- I costi di utilizzo sono stime, non fatture.
- I prezzi sono solo in dollari USA.

## Correlati

- [Limiti](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Autonomia, approvazioni e regole sulle azioni](/guide/autonomy)
- [Progetti](/guide/projects)
- [Spazi di lavoro e team](/guide/workspaces)
- [Configurazione self-hosted](/self-hosting/configuration)

## Ricariche salvate

Un amministratore può dare al tuo spazio di lavoro una ricarica una tantum. Vedi [Ricariche salvate](/guide/saved-resets) per come usarla, la sua scadenza e i controlli del proprietario dell'istanza.
