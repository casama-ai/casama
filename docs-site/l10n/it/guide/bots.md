# Bot e modelli

Un bot è un collega IA con le sue istruzioni, il suo modello, la sua memoria, le sue competenze, le sue routine e il suo computer. Crea un bot per ogni tipo di lavoro che affidi, come un assistente per la posta, un ricercatore o un programmatore, e dai a ciascuno il modello e i limiti adatti al lavoro.

<ReelStrip :ids="['g6', 'g6b']" />

## Cosa ha un bot

| Parte | Cos’è |
| --- | --- |
| Nome e immagine | Un’immagine propria, una mascotte a forma di nuvola o le iniziali, mostrata nella barra laterale, su ogni risposta, nelle chiamate, nei widget e sull’orologio. |
| Istruzioni | Istruzioni permanenti (il suo prompt di sistema): il suo ruolo, come lavora, il suo stile e i suoi limiti. |
| Modello | Una chiave del modello del tuo spazio di lavoro più un ID modello. Un bot può avere anche modelli di riserva e un modello più economico per i passaggi interni. Su Casama Cloud, il modello lo sceglie Casama e non ti serve una chiave. |
| Autonomia | Quanto spesso chiede prima di agire. Vedi [Autonomia e approvazioni](/guide/autonomy). |
| Budget | Un tetto di spesa per esecuzione e al giorno. Vedi [Budget e limiti delle esecuzioni](#budgets-and-run-limits). |
| Computer | Dove esegue comandi, naviga e conserva i file. Vedi [Computer](/guide/computers). |
| Memoria, competenze, routine | Ciò che ricorda, le istruzioni che può caricare e il lavoro che svolge da solo in seguito. |

## Crea un bot

Su Casama Cloud, i bot usano i modelli di Casama, quindi non c’è nulla da configurare prima. Su un server self-hosted ti serve una chiave del modello; se il tuo spazio di lavoro non ne ha, il pannello **Nuovo bot** mostra direttamente il modulo per aggiungerla.

1. Nella barra laterale, seleziona **Aggiungi** (il pulsante **+**), poi **Nuovo bot**.
2. In **Personalità**, tocca una delle scelte rapide, oppure **Sfoglia tutte** per vedere tutte le personalità (vedi [Personalità e bot iniziali](#personas-and-starter-bots)). Lascia **Vuoto** per partire da zero. La scheda sotto le scelte mostra la personalità e contiene le sue **Istruzioni**; modificale come preferisci.
3. In **Nome e icona**, inserisci un **Nome del bot** e scegli **Immagine** (una delle tue), una mascotte a forma di nuvola o **Iniziali**. Se lasci vuoto il nome, il bot si chiama Chief.
4. Solo self-hosted: la chiave del modello e il modello che Casama ha scelto per te sono in **Avanzate**. Cambiali lì se vuoi.
5. Seleziona **Crea**. Si apre la chat del bot, pronta per il tuo primo messaggio.

I nuovi bot partono con l’autonomia **Chiedi per azioni rischiose** (a meno che una personalità non imposti un altro livello), sono visibili a tutti nello spazio di lavoro e hanno un budget di 1 $ per esecuzione e 10 $ al giorno.

Dalla CLI, `casama bot create` accetta le stesse scelte più alcune che l’app non mostra:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Ometti `--model` per usare il modello predefinito del server per il provider della chiave. Vedi [CLI](/develop/cli) per tutte le opzioni.

## Aggiungi una chiave del modello

Su un server self-hosted, i bot ragionano con le chiavi dei tuoi provider di modelli. Le chiavi appartengono a un solo spazio di lavoro, sono conservate cifrate e non vengono più mostrate dopo che le hai salvate.

Su Casama Cloud questa schermata si chiama **Modelli** (o **Chiavi di servizio** quando i provider di modelli propri sono disattivati). In **Chi esegue i tuoi bot**, gli amministratori dello spazio di lavoro possono mantenere **Casama** (incluso nel tuo piano, usa i [crediti](/guide/usage#credits) dello spazio di lavoro) oppure impostare come predefinito dello spazio di lavoro **Il tuo fornitore**, così i bot usano la tua chiave API senza consumare crediti. I singoli bot possono seguire l’impostazione predefinita dello spazio di lavoro, restare su Casama o usare una chiave specifica.

1. Vai su **Impostazioni** → **Chiavi dei modelli** (**Modelli** su Casama Cloud).
2. In **Aggiungi chiave**, scegli un **Provider**, dai alla chiave un’**Etichetta** e incolla la **Chiave API**. Per un tuo server, inserisci anche il suo **URL di base**, ad esempio `http://localhost:11434/v1`.
3. Seleziona **Aggiungi chiave**.
4. Per verificarla, apri il menu **Altro** della chiave e scegli **Testa chiave**. Casama fa una chiamata da un token e mostra **La chiave funziona** con il modello e il tempo impiegato.

Ogni chiave mostra **Funzionante**, **Non funzionante** o **Non testata**. **Rimuovi** elimina una chiave; i bot che la usano smettono di funzionare finché non dai loro un’altra chiave.

Questi provider possono far funzionare un bot:

| Provider | Note |
| --- | --- |
| OpenRouter | Consigliato. Con una sola chiave raggiungi modelli di molti provider. |
| OpenAI | La prima chiave OpenAI dà allo spazio di lavoro anche gli embedding per la ricerca nella memoria e nella conoscenza. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| Server compatibile con OpenAI | Ollama, LM Studio, vLLM o qualsiasi server con un’API in stile OpenAI. Richiede un **URL di base**. Le sue chiamate vengono registrate in Utilizzo a 0 $. Vedi [Modelli locali](#local-models). |
| ChatGPT | Il tuo piano ChatGPT, collegato accedendo invece che con una chiave. Vedi sotto. |

La stessa schermata accetta anche chiavi che danno ai bot altre capacità ma non possono far funzionare un bot: Brave Search, Tavily, Parallel e Serper (ricerca web; prima si prova la tua chiave, poi la ricerca del server), Treg (dati a pagamento), e Google Maps e Mapbox (tempi di percorrenza). Le immagini usano una chiave OpenRouter, così come video, lettura ad alta voce e dettatura. Una chiave IA di Google serve solo per le chiamate dal vivo.

Dalla CLI: `casama credential add --provider openrouter --label Default`.

## Modelli locali

Un modello sul tuo computer o sulla tua rete (Ollama, LM Studio, vLLM) fa funzionare i tuoi bot gratis, su un server self-hosted. Aggiungilo come **Server compatibile con OpenAI** con il suo URL di base, ad esempio `http://127.0.0.1:11434/v1` per Ollama sullo stesso computer.

- **Immagini:** i modelli aperti che leggono le immagini vengono riconosciuti dal nome (Gemma 3 e 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral e altri), così le immagini che invii arrivano a loro. Segna qualsiasi altro modello sulla sua chiave: `casama credential set <id> --vision-model my-model`.
- **Ricerca nella memoria:** scarica un modello di embedding e indicalo sulla chiave, e la ricerca nella memoria e nella conoscenza trova i risultati in base al significato, sul tuo computer: `ollama pull embeddinggemma`, poi `casama credential set <id> --embedding-model embeddinggemma`. Senza, la ricerca trova le parole.
- **Cosa richiede ancora internet o un’altra chiave:** pagine web e ricerca, app cloud, app di chat, notifiche push sul telefono, creazione di immagini e video, lettura ad alta voce e dettatura (una chiave OpenRouter), e chiamate dal vivo (una chiave IA di Google).
- **Velocità:** ogni risposta invia le istruzioni e gli strumenti del bot, qualche migliaio di token. Su un laptop un modello da 12B impiega un minuto o più per risposta.

## Collega un piano ChatGPT

Con un piano ChatGPT idoneo puoi far funzionare i tuoi bot con il piano invece che con una chiave API. Le loro chiamate ai modelli rientrano nei limiti del tuo piano, e puoi usarlo solo tu.

1. Apri l’app desktop (macOS, Windows o Linux).
2. Vai su **Impostazioni** → **Chiavi dei modelli** e seleziona **Continua con ChatGPT**.
3. Accedi a ChatGPT nel browser e consenti l’utilizzo del piano. La chiave compare come **Piano ChatGPT**.

Dalla CLI, esegui invece `casama credential chatgpt`. I telefoni e l’app web non possono avviare l’accesso, perché OpenAI torna solo a un indirizzo sullo stesso computer; ti indirizzano all’app desktop o alla CLI.

Come funziona un piano ChatGPT in Casama:

- **Puoi usarlo solo tu.** Un’esecuzione usa il tuo piano solo quando agisce per te: un messaggio che hai inviato, una routine che hai creato o un lavoro avviato da uno di questi. Nelle esecuzioni di chiunque altro il bot passa al modello successivo, oppure l’esecuzione fallisce con un messaggio che dice che il piano non è suo.
- **Limiti del piano.** Quando raggiungi il limite del tuo piano, l’esecuzione si ferma. Per continuare invece con il modello successivo del bot (che potrebbe costare), attiva **Usa il modello successivo del bot al limite del mio piano** nel menu della chiave. Quando succede, la chat mostra “Passato al modello successivo”.
- **Costo.** L’utilizzo del piano viene registrato in Utilizzo a 0 $.
- **Stato.** La chiave mostra **Collegato**, **Utilizzo del piano disattivato** (hai effettuato l’accesso ma non hai consentito l’utilizzo del piano) o **Accedi di nuovo** (l’accesso ha smesso di funzionare; usa **Riconnetti** dall’app desktop).
- **Gestisci utilizzo** apre le impostazioni di ChatGPT. **Rimuovi** revoca anche l’accesso.
- Il piano non fornisce embedding. Senza una chiave API OpenAI (o una chiave compatibile con OpenAI con un modello di embedding impostato tramite l’API), la ricerca nella memoria e nella conoscenza usa solo la corrispondenza testuale, a meno che il server non abbia una chiave OpenRouter condivisa.

I server self-hosted offrono l’accesso con ChatGPT per impostazione predefinita; i server con la fatturazione attiva no. L’amministratore del server lo controlla con `CHATGPT_SIGN_IN` (vedi [Configurazione](/self-hosting/configuration)).

## Scegli un modello

Su un server self-hosted, il campo **Modello** apre **Scegli un modello**, un elenco ricercabile dei modelli che la chiave selezionata può usare. Casama Cloud non mostra campi per il modello.

- Prima vengono i modelli **Consigliati**, poi **Tutti i modelli**.
- L’elenco arriva in tempo reale dal provider: il catalogo di OpenRouter; gli elenchi dei modelli di OpenAI, xAI, Anthropic e Google; oppure `<base URL>/models` su un server compatibile con OpenAI. I modelli di embedding, immagini, audio e batch sono esclusi. Gli elenchi restano in cache per 10 minuti.
- Se il provider non è raggiungibile, vedi “Modelli suggeriti” con il motivo.
- Puoi sempre digitare qualsiasi ID modello e scegliere **Usa “…”**.

Per cambiare in seguito il modello di un bot, apri il suo profilo e cambia **Chiave del modello** o **Modello**, poi seleziona **Salva modifiche**.

### Il modello predefinito

Ovunque Casama suggerisca un modello, usa:

| Chiave | Modello predefinito | ID modello |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Gli altri provider non hanno un modello predefinito, quindi lo scegli tu. Casama non sostituisce mai un modello che hai scelto. Un amministratore del server può cambiare i suggerimenti con `DEFAULT_MODEL_OPENROUTER` e `DEFAULT_MODEL_OPENAI`.

Questi modelli predefiniti integrati usano un impegno di ragionamento **medio**, a meno che il bot non ne imposti un altro. Tramite l’API, ogni scelta di modello accetta un `reasoning_effort` facoltativo: `none`, `low`, `medium`, `high`, `xhigh` o `max`.

### Modelli di riserva ed economici

Ogni bot ha un modello principale, fino a cinque modelli di riserva in ordine e un modello economico facoltativo.

- **I modelli di riserva** subentrano quando una chiamata al modello fallisce con un errore per cui vale la pena riprovare (limiti di frequenza, errori del provider o nessuna risposta entro 60 secondi) prima che sia iniziata una risposta.
- **Il modello economico** gestisce i passaggi interni: estrazione dei ricordi, riassunti e titoli delle conversazioni. Senza, Casama usa il modello piccolo dello stesso provider, con il modello principale come riserva: DeepSeek V4.1 Flash 1017 su OpenRouter, GPT-6 Luna su OpenAI, Claude Haiku 5.5 su Anthropic e Gemini 3.5 Flash-Lite su Google. Gli altri provider usano il modello principale.

Imposta i modelli di riserva e quello economico con `casama bot create` o con l’API (`model_policy`).

## Personalità e bot iniziali

Una personalità compila con un tocco il nome, la mascotte e le istruzioni di un bot. Puoi modificare tutto prima e dopo aver creato il bot. Alcune personalità portano anche competenze o routine.

1. Nel pannello **Nuovo bot**, tocca una scelta rapida in **Personalità**, oppure **Sfoglia tutte**.
2. In **Scegli una personalità**, cerca o sfoglia per gruppo, e seleziona **Anteprima** per leggere le **Istruzioni** di una personalità e cosa **Prova a chiedere**.
3. Seleziona **Usa …**.

Per sostituire le istruzioni di un bot esistente, apri il suo profilo e seleziona **Carica una personalità**. Cambiano solo le istruzioni; competenze e routine restano come sono.

| Gruppo | Personalità |
| --- | --- |
| Lavoro | Assistente personale (Casama), Assistente, Briefing (routine del riepilogo mattutino), Assistenza, Vendite, Prodotto, Operazioni (routine di controllo ogni ora), Smistamento posta (routine della posta nei mattini feriali), Ricerca clienti, Selezione del personale, Coordinatore |
| Ricerca | Ricercatore (competenza research-report), Analista, Tutor |
| Sviluppo | Programmatore (competenza code-change), QA, Designer, Smistamento bug |
| Creazione | Scrittore, Marketing, Social (routine del piano settimanale dei contenuti), Traduttore |
| Vita | Viaggi, Budget, Coach, Chef, Abbinamento spese |

**Assistente personale** viene sempre per primo: è Casama stesso, l’assistente tuttofare per email e calendario, ricerche, commissioni, piani e cose da creare, e il bot che crea si chiama Casama. Ogni altra personalità ha un nome di persona tutto suo, come Anna per Assistente o Rome per Viaggi, e nessuna delle personalità di Casama ne condivide uno.

Il Coordinatore pianifica i lavori più grandi, li divide in ticket e li passa ad altri bot. Vedi [Bot che lavorano insieme](/guide/bots-together).

Altre personalità arrivano dalla [galleria aperta](https://gallery.casama.ai/#bot), come Compagno di studio e Organizzatore di casa, e mostrano **Di** seguito da chi le ha create. Le nuove compaiono senza aggiornare l’app. Chiunque può proporne una con una pull request a [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery); una personalità della galleria chiede prima di agire, almeno prima delle azioni rischiose.

## Il tuo primo bot

Quando accedi per la prima volta e non fai ancora parte di uno spazio di lavoro, Casama ti chiede prima **Come devono chiamarti i bot?** Poi crea uno spazio di lavoro con il tuo nome (“Lo spazio di &lt;il tuo nome&gt;”) e un bot privato chiamato Casama, e apre la sua chat. Parte con le istruzioni della personalità **Assistente personale**, che puoi modificare come per qualsiasi bot. Chi si unisce tramite invito salta questo passaggio. Per creare o unirti a uno spazio di lavoro e aggiungere una chiave passo per passo, scegli invece **Configura manualmente** mentre lo spazio viene creato.

La chat si apre vuota, come quella di ogni nuovo bot: “Saluta Casama.”, i riquadri per **Collega le tue app** e alcune richieste iniziali che puoi toccare. Questa chat è la conversazione [Generale](/guide/chat) del tuo bot, dove arrivano anche i suoi riepiloghi e suggerimenti.

- Su Casama Cloud il bot ha già un modello. Su un server self-hosted usa la prima chiave che ha un modello predefinito. Se non hai ancora una chiave, aggiungine prima una in **Impostazioni** → **Chiavi dei modelli**; altrimenti il tuo primo messaggio fallisce con un pulsante **Aggiungi una chiave del modello**.
- Il primo bot parte con gli [aggiornamenti](/guide/routines#check-ins) attivi, così può farsi vivo quando qualcosa ha bisogno di te.
- Avvia il [colloquio di configurazione](#the-setup-interview) quando vuoi, perché il bot proponga le proprie istruzioni, routine e connessioni.

## Il colloquio di configurazione

Il colloquio di configurazione è una serie di domande rapide, dopo le quali il bot propone le proprie istruzioni, le routine e gli account da collegare. Un nuovo bot si apre direttamente su una chat vuota, quindi puoi iniziare subito a scrivere; avvia il colloquio quando vuoi.

1. Apri il profilo del bot e seleziona **Ripeti la configurazione** (in **Avanzate**).
2. Rispondi a tre-sei domande su schede interattive: il lavoro, come preferisci che siano scritte le cose, gli strumenti e gli account che deve usare, e un’eventuale programmazione.
3. Esamina la proposta nella sua scheda di approvazione: nuove istruzioni, fino a cinque ricordi, fino a cinque routine (programmate nel tuo fuso orario) e le connessioni da aggiungere.
4. Approvala. Il bot non può accedere agli account al posto tuo, quindi ti dice quali collegare.

Puoi avviarlo tutte le volte che vuoi. Anche i bot creati da altri bot partono con la configurazione da completare.

::: tip
La proposta è ad alto rischio, quindi aspetta te con **Chiedi prima di agire** e **Chiedi per azioni rischiose**. Un bot impostato su **Agisci in autonomia** la applica senza chiedere.
:::

## Profilo del bot

Apri la chat di un bot e tocca il suo nome, oppure seleziona **Altro** (il pulsante **…**), poi **Profilo del bot**. Cambia nome, icona, istruzioni, modello (solo self-hosted) o autonomia, poi seleziona **Salva modifiche**.

### Dai un’immagine al tuo bot

Un bot può usare qualsiasi immagine: una foto, il logo del tuo team, un personaggio che hai disegnato o un’immagine che Casama disegna per lui.

1. Nel profilo del bot, tocca la sua immagine grande in alto (ha un badge con la fotocamera), oppure tocca **Immagine**, la prima scelta in **Icona**.
2. Scegli **Scatta una foto** (telefoni), **Scegli una foto**, **Incolla immagine** (quando ce n’è una negli appunti) o **Creane una con l’IA**.
3. Sposta e ridimensiona l’immagine sotto la cornice. Trascina per spostarla; pizzica, scorri o usa il cursore per lo zoom; tocca due volte per ingrandire un punto. **Ruota** e **Capovolgi** sono nella barra degli strumenti, e **Ripristina** la rimette com’era. Le piccole anteprime mostrano come appare nella barra laterale, in chiaro e in scuro, mentre la sposti.
4. Seleziona **Fine**. La nuova immagine compare subito; **Annulla** nel messaggio rimette quella vecchia.

Altri modi:

- **Trascina un’immagine** dalla scrivania sull’immagine del bot (Mac, Windows, Linux, l’app web e iPad).
- **Incolla**: tocca l’immagine del bot, poi premi Cmd+V (Ctrl+V su Windows e Linux).
- **Da una chat o dalla Libreria**: apri un’immagine e seleziona **Usa come immagine di Ada** (oppure **Usa come immagine di un bot** per scegliere il bot).
- **Chiedi al bot**: “usa questa immagine come tua immagine” con un’immagine nella chat, oppure “disegnati una nuova immagine”. Può farlo solo per chi lo gestisce, e “annulla” torna indietro.

Il pannello elenca anche le immagini **Recenti** del bot (un tocco per tornare a una di esse), **Ritaglia di nuovo** (apre l’immagine com’era prima del ritaglio, con la cornice dove l’avevi lasciata) e **Rimuovi immagine**, che torna alla mascotte che aveva prima, o alle sue iniziali.

Le immagini con parti trasparenti, come i loghi, possono stare più piccole dentro la cornice. In **Sfondo**, scegli **Nessuno** (nessun riquadro, come una mascotte), il colore del bot, **Bianco** o **Nero**.

**Creane una con l’IA** offre stili come **Casama Cloud** (una nuova mascotte a forma di nuvola), **3D morbido**, **Acquerello**, **Icona flat**, **Pixel Art**, **Line art** e **Foto**. Descrivi cosa deve mostrare, oppure lascia vuoto e Casama lo ricava dal nome e dalle istruzioni del bot. Ogni tocco ne disegna due; ognuna costa gli stessi crediti immagine di qualsiasi immagine creata da Casama, dopo lo stesso controllo di sicurezza.

I colori del bot (in chat, nelle chiamate, nei widget) derivano dalla sua immagine. L’immagine di un bot resta nel suo spazio di lavoro: un modello, un pacchetto o una scheda A2A del bot usa invece la mascotte che aveva prima. Fino a 20 nuove immagini al giorno per bot.

I riquadri in alto aprono **Computer**, **Memoria**, **Routine**, **App** (quali integrazioni dello spazio di lavoro può usare) e **Libreria** (tutto ciò che ha creato; vedi [Libreria](/guide/library)) del bot. Sotto:

| Riga | Cosa fa |
| --- | --- |
| **Cartella** | Raggruppa i bot nella barra laterale. |
| **Condivisione** | Chi può chattare con il bot, modificarlo o gestirlo. Vedi [Modelli, condivisione e importazione](/guide/sharing). |
| **Computer** | Quale computer usa il bot. **Automatico** significa il suo computer privato se ne ha uno, altrimenti il computer del team. |
| **Voce** | La voce per la lettura ad alta voce e gli strumenti che ha durante le chiamate. Vedi [Voce e chiamate](/guide/voice). |
| **Conoscenza** | Documenti che può cercare e citare. Vedi [Memoria e conoscenza](/guide/memory). |
| **Aggiornamenti**, **Notifiche da questo bot** | Il suo riepilogo mattutino e i suoi suggerimenti, e le sue ore di quiete. |

In **Avanzate**:

| Riga | Cosa fa |
| --- | --- |
| **Regole d’azione**, **Monitoraggi** | Cosa può fare senza chiedere, e cosa tiene d’occhio. |
| **Plugin** | Competenze e strumenti dai pacchetti plugin. Vedi [Plugin](/develop/plugins). |
| **App di chat**, **Bot collegati**, **Pubblica come agente A2A** | App di chat esterne, bot di contatti fidati e agenti esterni. |
| **Condividi come modello** | Un file o un link con le sue istruzioni, competenze e routine. |
| **Attività** | Ogni esecuzione, passo dopo passo. |
| **Sequenze** | Passaggi registrati che esegue senza ragionare. Vedi [Insegna mostrando](/guide/teach#replays). |
| **Cronologia impostazioni** | Ogni modifica alle sue impostazioni e chi l’ha fatta, con **Ripristina queste impostazioni**. |
| **Ripeti la configurazione** | Avvia un nuovo colloquio di configurazione. |

In fondo:

| Riga | Cosa fa |
| --- | --- |
| **Elimina tutte le chat** | Elimina tutte le chat con il bot che puoi eliminare. Le chat di gruppo e le chat in cui sta lavorando restano, così come i suoi ricordi, i registri di utilizzo e ciò che ha creato. Vedi [Elimina una chat](/guide/chat#delete-a-chat). |
| **Archivia bot** | Lo toglie dalla barra laterale e ne ferma l’esecuzione. Le sue chat e la sua cronologia vengono conservate; puoi recuperarlo da **Aggiungi** → **Bot archiviati**. |

## Budget e limiti delle esecuzioni

Ogni esecuzione viene confrontata con i suoi limiti quando parte e di nuovo prima di ogni passaggio del modello. Un’esecuzione che raggiunge un limite si ferma, fallisce con un messaggio chiaro e conserva tutto ciò che ha fatto fino a quel momento.

| Limite | Predefinito | Codice di errore |
| --- | --- | --- |
| Costo di un’esecuzione | $1 | `budget_exceeded` |
| Costo giornaliero di un bot (UTC) | $10 | `daily_budget_exceeded` |
| Quota di costo mensile dello spazio di lavoro | Nessuna | `quota_exceeded` |
| Passaggi del modello in un’esecuzione | In base al piano (Gratuito 40, Plus 60, Pro 100, Max 150; 100 in self-hosting) | `max_steps_exceeded` |
| Durata di un’esecuzione | 30 minuti | `wall_time_exceeded` |
| Nessun modello impostato | | `no_model_configured` |

Sui piani in cloud, un’esecuzione può fermarsi anche con `out_of_credits` o `computer_hours_exceeded`. Vedi [Utilizzo, budget e piani](/guide/usage) per quote e spesa.

Quando un’esecuzione in chat esaurisce i passaggi o il tempo, il bot non resta in silenzio: risponde ancora una volta, senza strumenti, con ciò che ha fatto, cosa lo ha bloccato e cosa suggerisce.

Il tempo passato ad aspettare te (un’approvazione, un segreto o una presa di controllo) non conta nei 30 minuti. Poiché il controllo avviene tra un passaggio e l’altro, un passaggio può portare un’esecuzione leggermente oltre il limite. Il costo di oggi di un bot compare sulla sua scheda nell’elenco dei bot.

## Come i bot caricano gli strumenti

Un bot con molte integrazioni può avere centinaia di strumenti. Inviare ogni definizione a ogni chiamata costa token, quindi quando un bot ha più di 30 strumenti disponibili, parte con i suoi strumenti principali (memoria, competenze, attività, notifiche, schede e configurazione) più un indice di una riga degli altri gruppi di strumenti. Carica un gruppo quando gli serve, e lo tiene per il resto dell’esecuzione.

Potresti vederlo come un passaggio nella chat. Non cambia nient’altro: il bot può comunque usare qualsiasi strumento gli sia consentito. Gli amministratori del server possono cambiare la soglia con `LAZY_TOOLS_THRESHOLD` (`0` la disattiva).

## Bot che cambiano la propria configurazione

Chiedi a un bot una nuova capacità e spesso può configurarla da solo. Tutto ciò che gli permette di arrivare più lontano ti mostra sempre prima una scheda di approvazione, qualunque siano la sua autonomia o le sue regole. Tutto ciò che lo rende solo più prudente o più silenzioso avviene subito.

| Un bot può | Come chiede |
| --- | --- |
| Aggiungere un server MCP per sé: uno remoto tramite il suo indirizzo https, oppure uno che esegue sul proprio computer con un comando come `npx -y some-mcp-server` | Chiede sempre |
| Proporre un’app non integrata, tramite il suo server MCP (può cercarne uno nel registro pubblico MCP) | Mostra una scheda con **Collega**. Lì accedi o incolli una chiave. Vedi [App che non sono nel catalogo](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Iniziare a usare una delle connessioni dello spazio di lavoro, anche solo alcuni dei suoi strumenti | Chiede sempre |
| Suggerire un plugin | Mostra una scheda che apre la schermata di installazione del plugin, dove lo esamini e inserisci eventuali chiavi |
| Suggerire un nuovo aspetto per l’app (un tema, colori, font, chiaro o scuro) | Mostra una scheda. **Applica** cambia l’aspetto solo su quel dispositivo, con **Annulla** |
| Aggiungere una regola d’azione per sé | **Chiedimi prima** e **Passarmelo per completarlo** si applicano subito. Le regole **Procedere** chiedono sempre, e non può mai consentire pagamenti o accessi |
| Aggiungere un sito web o un repository GitHub alla propria conoscenza | Come qualsiasi altra azione a rischio medio |
| Smettere di inviarti notifiche, o impostare le proprie ore di quiete | Più silenzio si applica subito. Per tornare ai tuoi orari abituali chiede |
| Rimuovere un server che ha aggiunto, smettere di usare una connessione, rimuovere la propria conoscenza | Non chiede mai |

Una chiave per un server viene inserita come `{{secret:NAME}}` da **Impostazioni** → **Avanzate** → **Segreti**. Se il segreto non esiste ancora, il bot te lo chiede prima nella chat, e deve essere consentito per l’host del server. I nuovi strumenti arrivano dal messaggio successivo del bot.

I bot non possono cambiare la fatturazione, i membri, le chiavi di crittografia, i segreti, la condivisione, né la propria autonomia o il proprio budget.

## Limiti

- Un bot conserva una propria copia della chiave che dà a un server. Se in seguito cambi il segreto, rimuovi il server e lascia che il bot lo aggiunga di nuovo.
- Un server che un bot esegue sul proprio computer accetta solo impostazioni semplici, non segreti. Per uno che richiede una chiave, usa un plugin.
- L’app non ha campi per budget, modelli di riserva, modello economico o impegno di ragionamento. Impostali con `casama bot create` quando crei il bot, oppure tramite l’API. Un bot può anche cambiare il budget di un altro bot con il suo strumento `bots.update`, ma mai oltre il proprio.
- L’accesso con ChatGPT funziona solo dall’app desktop o dalla CLI. Casama in cloud ha bisogno dell’approvazione di OpenAI prima di poterlo offrire.

## Argomenti correlati

- [Chattare con un bot](/guide/chat)
- [Autonomia e approvazioni](/guide/autonomy)
- [Utilizzo, budget e piani](/guide/usage)
- [Modelli, condivisione e importazione](/guide/sharing)
- [CLI](/develop/cli)
