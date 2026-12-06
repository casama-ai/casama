# Limiti

Ogni limite, timeout, budget e tetto predefinito di Casama, cosa succede quando un’esecuzione o una chiamata lo raggiunge, e se puoi cambiarlo. Per cosa succede quando un’esecuzione in background o in chat termina per un limite, vedi [Quando un’esecuzione raggiunge un limite](/guide/usage#when-a-run-hits-a-limit); per le chiamate dal vivo, vedi [Quando una chiamata dal vivo termina per un limite](#when-a-live-call-ends-for-a-limit).

## Esecuzioni, aggiornamenti e budget

| Limite | Predefinito | Quando viene raggiunto | Puoi cambiarlo? | Dettagli |
| --- | --- | --- | --- | --- |
| Passaggi per esecuzione | In base al piano: Gratuito 40, Plus 60, Pro 100, Max 150; 100 in self-hosting | Il bot dice a che punto è arrivato, e l’esecuzione termina con `max_steps_exceeded`; tocca **Continua** per proseguire | Con il tuo piano | [Utilizzo](/guide/usage#other-limits-on-every-run) |
| Passaggi per aggiornamento (riepiloghi e controlli) | 8 (più 8.000 caratteri per ogni lettura da app) | L’aggiornamento termina con `max_steps_exceeded`; i risultati lunghi delle app vengono tagliati | No (fisso) | [Routine](/guide/routines#check-ins) |
| Tempo per esecuzione | 30 minuti | L’esecuzione termina con `wall_time_exceeded` | No (fisso) | [Utilizzo](/guide/usage#other-limits-on-every-run) |
| Budget per esecuzione del bot | $1 | L’esecuzione termina con `budget_exceeded` | Sì (CLI, API o un bot che gestisce altri bot) | [Utilizzo](/guide/usage#bot-budgets) |
| Budget giornaliero del bot | 10 $ (giorno UTC) | Le esecuzioni attive si fermano e quelle nuove vengono rifiutate (`daily_budget_exceeded`) fino alla mezzanotte UTC | Sì (CLI, API o un bot che gestisce altri bot) | [Utilizzo](/guide/usage#bot-budgets) |
| Chiamate ad app a pagamento per esecuzione (account Composio del server) | 40 chiamate | Le chiamate successive si fermano e il bot chiede prima di continuare; il tuo messaggio successivo riceve una nuova quota. Il lavoro in blocco usa strumenti batch | No (fisso) | [Connessioni](/guide/connections#composio-and-pipedream) |
| Budget e tempo dei sottoagenti | 20% del budget residuo del genitore (min 0,01 $); 10 min predefiniti (fino a 1 h) | Il sottoagente si ferma e restituisce il suo stato al genitore | Il bot genitore può chiedere meno budget o impostare un tempo fino a 1 h | [Bot insieme](/guide/bots-together#subagents) |
| Sottoagenti in parallelo | Fino a 5 alla volta (che condividono il 40% del budget residuo) | Il bot attende la fine del gruppo prima di avviarne altri | No (fisso) | [Bot insieme](/guide/bots-together#subagents) |
| Profondità di delega tra bot | 3 livelli di profondità | Le deleghe più profonde o che tornano a un bot già presente nella catena vengono rifiutate | No (fisso) | [Bot insieme](/guide/bots-together#hand-a-task-to-another-bot) |
| Protezione dai cicli | Il 3° passaggio di modifica identico di fila viene bloccato; 5 passaggi falliti di fila terminano l'esecuzione | L'esecuzione si ferma con `stuck_looping`, dice cosa ha completato e offre Continua | No (fisso) | [Autonomia](/guide/autonomy#the-loop-guard) |
| Approvazione in attesa o controllo dello schermo | 24 ore | La richiesta scade e conta come rifiutata o ignorata | No (fisso) | [Autonomia](/guide/autonomy#approvals) |
| Attesa di un'app IA collegata (`ask_bot`) e di un agente A2A esterno | 10 minuti | Chi chiama riceve `waiting_approval` o uno stato di timeout | No (fisso) | [MCP](/guide/mcp), [Bot insieme](/guide/bots-together) |
| Esecuzioni simultanee per spazio di lavoro | 5 esecuzioni attive (20 per worker) | Le esecuzioni in più restano in coda finché non si libera un posto | Self-hosted: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Configurazione](/self-hosting/configuration#models-and-ai-gateway) |

## Strumenti, agenti di coding e computer

| Limite | Predefinito | Quando lo raggiungi | Puoi cambiarlo? | Dettagli |
| --- | --- | --- | --- | --- |
| Timeout dei comandi della shell | 10 minuti (il bot può chiedere fino a 1 ora) | Il comando viene fermato e restituisce all'esecuzione un errore di timeout | Il bot può impostare fino a 3.600 s per comando | [Computer](/guide/computers#limits) |
| Timeout delle azioni del browser | 90 secondi | Il passaggio fallisce con un errore del browser | No (fisso) | [Computer](/guide/computers#the-browser-and-sign-ins) |
| Attesa del blocco del browser tra le chat | 90 secondi | La seconda chat o il secondo bot prosegue senza il browser o ti dice che è in attesa | No (fisso) | [Computer](/guide/computers#the-browser-and-sign-ins) |
| Timeout delle azioni sul desktop | 60 secondi | Il passaggio fallisce con un errore del desktop | No (fisso) | [Computer](/guide/computers#limits) |
| Esecuzione di un agente di coding | 30 min su un computer; 60 min nel cloud | Il processo dell'agente o l'attività nel cloud viene fermato | Il bot o un agente personalizzato può impostare da 1 a 120 min | [Agenti di coding](/guide/coding-agents#options-the-bot-can-set) |
| Comandi di supporto degli strumenti di coding (install, git diff) | 2 minuti | Il passaggio di supporto fallisce con un errore di timeout | No (fisso) | [Agenti di coding](/guide/coding-agents#limits) |
| Sospensione del computer inattivo | 5 minuti senza utilizzo | La cartella home viene salvata e il computer si ferma | Sì, per computer: 5, 15, 30 o 60 min | [Computer](/guide/computers#sleep-and-wake) |
| Pausa automatica della vista dal vivo | 5 minuti senza input né lavoro del bot | Chiede **Stai ancora guardando?**, poi mette in pausa lo streaming così il computer può andare in sospensione | No (fisso) | [Computer](/guide/computers#live-view) |
| Restituzione del controllo nella vista dal vivo | 15 minuti senza input | Il controllo torna al bot in automatico | No (fisso) | [Computer](/guide/computers#take-control-and-hand-back) |
| Riconnessione della vista dal vivo | ~45 secondi | Passa agli screenshot con **Riprova** | No (fisso) | [Computer](/guide/computers#live-view) |
| Punti di ripristino | Quelli automatici a 10 min di distanza; conserva gli ultimi 20 o 7 giorni | Le eliminazioni rapide saltano i punti automatici in più; i punti più vecchi vengono eliminati | Il bot o una persona può salvare un punto di ripristino manuale in qualsiasi momento | [Computer](/guide/computers#restore-points) |
| Zip con il download di tutti i file | 1 GB (`~/workspace`) | Le cartelle più grandi non si possono comprimere in un unico download | No (fisso) | [Computer](/guide/computers#manage-a-computer) |
| Timeout di comandi e domande del companion locale | 10 minuti di attesa della tua risposta | La domanda scade e viene considerata rifiutata | No (fisso) | [Il tuo computer](/guide/companion) |

## Voce, chiamate dal vivo e squilli dei bot

I proprietari di un server self-hosted possono cambiare i limiti di chiamate e squilli in **Admin console → Services → Call limits** (oppure con `GET`/`PUT /v1/admin/call-limits`).

| Limite | Predefinito | Quando lo raggiungi | Puoi cambiarlo? | Dettagli |
| --- | --- | --- | --- | --- |
| Chiusura della chiamata silenziosa | 60 secondi senza parlare | L'app riattacca (in pausa mentre è in corso un'attività o la chiamata è in attesa) | Admin console: `silence_seconds` (20–900 s) | [Voce](/guide/voice#the-call-screen) |
| Chiamata dal vivo più lunga | 60 minuti | Il bot avvisa prima della fine, saluta e la chiamata si chiude | Admin console: `max_call_minutes` (5–240 min) | [Voce](/guide/voice#the-call-screen) |
| Avviso prima del limite | ~60 secondi prima del limite di durata o di spesa | Il bot avvisa con una breve frase prima di concludere | Admin console: `warning_seconds` (15–300 s, al massimo metà della durata della chiamata) | [Voce](/guide/voice#the-call-screen) |
| Chiusura delle chiamate abbandonate | 60 secondi senza un heartbeat dall'app | Il server chiude la chiamata e salda la fatturazione (`heartbeat_seconds` 15 s, 5–60 s) | Admin console: `abandoned_seconds` (60–900 s) | [Voce](/guide/voice#the-call-screen) |
| Chiamate dal vivo a pagamento simultanee per spazio di lavoro | 3 chiamate aperte | La nuova chiamata viene rifiutata con `429 too_many_calls` | No (fisso) | [Voce](/guide/voice) |
| Riserva per avviare una chiamata dal vivo (Casama Cloud) | Almeno 2 minuti di crediti | La chiamata viene rifiutata (`out_of_credits`) prima di connettersi | Aggiungi crediti o passa a un piano superiore | [Voce](/guide/voice) |
| Timeout dello squillo del bot | 45 secondi | Smette di squillare e invia una notifica di chiamata persa | No (fisso) | [Voce](/guide/voice#when-a-bot-calls-you) |
| Limite giornaliero di squilli dei bot | 3 squilli al giorno in tutto tra tutti i bot | Smette di squillare, invia una notifica e spiega al bot il motivo. Gli squilli che non hanno raggiunto alcun dispositivo non contano | Admin console: `ring_daily_cap` (0–20; `0` disattiva gli squilli) | [Voce](/guide/voice#when-a-bot-calls-you) |
| Pausa tra gli squilli per bot | 30 minuti tra uno squillo e l'altro | Lo stesso bot aspetta prima di squillare di nuovo e invia invece una notifica. Gli squilli che non hanno raggiunto alcun dispositivo non contano | Admin console: `ring_cooldown_minutes` (0–1440 min) | [Voce](/guide/voice#when-a-bot-calls-you) |
| Passaggio degli strumenti vocali alla chat | ~12 secondi | Gli strumenti più lunghi passano alla chat e il bot ti avvisa quando è pronto | No (fisso) | [Voce](/guide/voice#the-call-screen) |
| Contesto e personalità della chiamata | Primi 1.500 caratteri delle istruzioni; fino a 20 turni precedenti (~600 token); finestra mobile dal vivo di ~5 min | I turni dal vivo più vecchi vengono tagliati (da 8.000 a 3.000 token); tutto resta salvato nella chat | Self-hosted: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Voce](/guide/voice#the-call-screen), [Configurazione](/self-hosting/configuration#advanced-settings) |
| Clip letta ad alta voce | 4.000 caratteri | Le risposte più lunghe vengono lette fino al limite | No (fisso) | [Voce](/guide/voice) |

## Quando una chiamata dal vivo termina per un limite

A differenza delle esecuzioni in chat e delle routine (che terminano subito con un codice di esecuzione fallita, vedi [Quando un'esecuzione raggiunge un limite](/guide/usage#when-a-run-hits-a-limit)), una chiamata dal vivo cerca di chiudersi in modo ordinato, così la conversazione non si interrompe a metà frase.

### Prima che inizi una chiamata

Su Casama Cloud (o su qualsiasi server che applica fatturazione e quote), all'avvio di una chiamata si controlla il margine disponibile prima di aprire la sessione. Se un limite è già stato raggiunto, la chiamata non parte:

- **Crediti esauriti** (`out_of_credits`): allo spazio di lavoro restano meno di 2 minuti di riserva per le chiamate; l'app apre la schermata dei crediti o del paywall.
- **Limite giornaliero del piano** (`cloud_daily_cap`): lo spazio di lavoro su Casama Cloud ha raggiunto il tetto di spesa giornaliero per modelli e voce (si azzera a mezzanotte UTC).
- **Quota mensile dello spazio di lavoro** (`quota_exceeded`): lo spazio di lavoro self-hosted ha raggiunto il limite di spesa mensile.
- **Budget giornaliero del bot** (`daily_budget_exceeded`): il bot ha raggiunto il budget giornaliero per il giorno UTC.
- **Troppe chiamate aperte** (`too_many_calls`): nello spazio di lavoro sono già attive 3 chiamate a pagamento.

### Durante la chiamata

Sulle chiamate inoltrate (Casama Cloud, o self-hosted con `LIVE_CALL_RELAY=on`), il server controlla il tempo e il margine rimanenti ogni 20 secondi:

1. **Avviso (~60 secondi rimasti):** il bot riceve un'indicazione per avvisarti con una breve frase che la chiamata sta per raggiungere il limite.
2. **Saluto e chiusura ordinata:** quando si raggiunge il limite (o restano meno di 20 secondi di margine), il bot saluta brevemente in 1–2 frasi spiegando il motivo e ricordando che quanto già avviato prosegue nella chat. Finita la riproduzione (al massimo 30 secondi), il server chiude la chiamata in modo ordinato (l'app non si riconnette da sola), salda l'utilizzo e pubblica nella chat la scheda di riepilogo della chiamata.

| Motivo della chiusura (`end_reason`) | Perché la chiamata è terminata |
| --- | --- |
| `max_length` | Raggiunto il limite di durata massima della chiamata (60 minuti di default) |
| `credits` | Lo spazio di lavoro ha esaurito i crediti |
| `daily_cap` | Il piano Casama Cloud ha raggiunto il limite di spesa giornaliero (si azzera a mezzanotte UTC) |
| `quota` | Lo spazio di lavoro ha raggiunto la quota di spesa mensile |
| `bot_budget` | Il bot ha raggiunto il budget giornaliero (si azzera a mezzanotte UTC) |
| `silent` | Chiusura della chiamata silenziosa per inattività (60 s senza parlare né attività in corso) o chiusura delle chiamate abbandonate (60 s senza heartbeat dall'app) |
| `hung_up` | Hai chiuso tu la chiamata (o l'ha sostituita un'altra chiamata) |

Sulle chiamate collegate direttamente a Gemini con la tua chiave IA di Google (`LIVE_CALL_RELAY=off`), il server non è nel percorso dell'audio: è quindi l'app ad applicare la chiusura per silenzio e la conclusione della chiamata più lunga, mentre la chiusura delle chiamate abbandonate del server gestisce le app che si disconnettono.

## Notifiche, spazi di lavoro e piani Casama Cloud

| Limite | Predefinito | Quando lo raggiungi | Puoi cambiarlo? | Dettagli |
| --- | --- | --- | --- | --- |
| Notifiche push proattive non urgenti | 5 per bot al giorno (fuso orario della persona; riepilogo escluso) | Le notifiche push a urgenza normale in più aspettano in In arrivo il prossimo riepilogo mattutino | No (le notifiche push urgenti e le risposte non contano) | [Attenzione](/guide/attention#attention-rules-when-youre-busy) |
| Ore di quiete | Dalle 22:00 alle 07:00 | Le notifiche push non urgenti e gli aggiornamenti programmati aspettano la fine delle ore di quiete | Sì, in Impostazioni o per bot | [Attenzione](/guide/attention#set-quiet-hours) |
| Quota del limite giornaliero per gli aggiornamenti (Casama Cloud) | 40% in tutto tra gli aggiornamenti | Gli aggiornamenti si fermano per il resto della giornata, così le tue chat mantengono margine | No (fisso) | [Routine](/guide/routines#check-ins) |
| Codici e link di invito agli spazi di lavoro | Codice: 48 ore; invito via email: 7 giorni; link personalizzato: 1, 7, 30 giorni o mai (1, 5, 25 usi o illimitati) | Gli inviti scaduti vengono rifiutati; i tentativi con inviti errati si bloccano dopo 10 tentativi in 10 minuti | Gli amministratori scelgono scadenza e usi dei link personalizzati | [Spazi di lavoro](/guide/workspaces#invite-people) |
| Spazi di lavoro Casama Cloud per persona | Fino a 5 spazi di lavoro di proprietà | La creazione di un altro spazio di lavoro viene bloccata | No (fisso) | [Utilizzo](/guide/usage#plans) |
| Ricompense per gli amici invitati | Fino a 20 amici premiati (2 $ di crediti ciascuno); codice da inserire entro 7 giorni dalla registrazione | Gli inviti in più non danno crediti in ricompensa | No (fisso) | [Utilizzo](/guide/usage#invite-friends) |
| Quote degli spazi di lavoro self-hosted | Illimitate se non impostate | Blocca nuovi bot o esecuzioni oltre la spesa mensile (`quota_exceeded`) | Admin console → **Workspaces** → **Modifica quote** | [Utilizzo](/guide/usage#workspace-quotas) |
| Indirizzi email dei bot | Gratuito 1, Plus 2, Pro 5, Max 15 per spazio di lavoro; richieste in un anno: quel numero più 3 | La richiesta di un altro indirizzo viene bloccata | Passa a un piano superiore o liberane uno | [L'indirizzo email di un bot](/guide/bot-email) |
| Email inviate dai bot | Gratuito 20, Plus 50, Pro 150, Max 300 al giorno; a persone nuove nessuna sul piano Gratuito, poi 10, 30, 100 | L'invio si ferma per il resto della giornata. Eliminare le email inviate non azzera il conteggio | No (fisso) | [L'indirizzo email di un bot](/guide/bot-email#writing-to-new-people) |
| Dimensione della casella di posta del bot | Gratuito 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB per indirizzo, contando l'originale di ogni email e i suoi file | Un avviso al 90%; quando è piena, le nuove email vengono rifiutate con "mailbox full" | Elimina le email vecchie o passa a un piano superiore | [L'indirizzo email di un bot](/guide/bot-email#limits) |
| Email di sconosciuti conservate | 30 giorni | Eliminate automaticamente | No (fisso) | [L'indirizzo email di un bot](/guide/bot-email) |
| L'originale di un'email (`.eml`) | 30 giorni | Eliminato automaticamente; il testo e i file restano | No (fisso) | [L'indirizzo email di un bot](/guide/bot-email#storage-and-deleting-mail) |

### Limiti dei piani Casama Cloud

| Piano | Bot | Computer (in esecuzione insieme) | Ore di computer / mese | Limite giornaliero per modelli e voce | Persone | Spazio della libreria | Server Casama Link |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratuito** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Illimitati | 5 (2) | 100 | $10 | 3 (+extra a pagamento) | 50 GB | 3 |
| **Max** | Illimitati | 10 (2) | 300 | $25 | 10 (+extra a pagamento) | 200 GB | 10 |

Vedi [Piani e crediti di Casama Cloud](/guide/usage#casama-cloud-plans-and-credits) per tutte le regole dei piani, le quote della prova e i limiti di frequenza degli aggiornamenti.

## Correlati

- [Utilizzo, budget e piani](/guide/usage)
- [Voce e chiamate](/guide/voice)
- [Computer](/guide/computers)
- [Agenti di coding](/guide/coding-agents)
- [Routine e attivatori](/guide/routines)
- [Autonomia e approvazioni](/guide/autonomy)
- [Configurazione self-hosted](/self-hosting/configuration)
