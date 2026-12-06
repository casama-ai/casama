# Agenti di coding

Un bot può affidare un’attività di programmazione a un agente di coding dedicato (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code o [uno che aggiungi tu](#add-your-own-agent)) e riferire con un riepilogo, i file modificati e, per gli agenti cloud, un link alla pull request. Usalo quando un’attività è vero lavoro di sviluppo software, come correggere un bug in tutto un repository, e preferisci che se ne occupi un agente di coding piuttosto che gli strumenti generici del bot.

## Dove gira l’agente

Scegli dove chiedendolo al bot (“usa Claude Code sul mio computer per...”). Ci sono tre posti. Non dipende da **Lavora su**, tranne per il fatto che, se è scelto **Solo il computer del bot**, gli agenti di coding sul tuo computer non vengono usati (vedi [Dove lavora un bot](/guide/companion#where-a-bot-works)):

| Dove | Cosa usa | Chiavi e accessi | Agenti |
| --- | --- | --- | --- |
| Il tuo computer | Il tuo computer tramite l’[app desktop](/guide/companion) | I tuoi accessi; nessuna chiave viene passata | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, i tuoi |
| Il computer del bot | Il [computer](/guide/computers) isolato del bot | Una chiave API da un segreto con nome | Claude Code, Codex e Cursor |
| Cloud | Gli agenti cloud di Cursor, che lavorano su un repository GitHub | Segreto `CURSOR_API_KEY` | Cursor |

## Usa un agente di coding sul tuo computer

L’agente lavora nelle tue cartelle condivise con i tuoi accessi, e la sovrapposizione sullo schermo lo mostra al lavoro.

1. Installa lo strumento a riga di comando dell’agente sul tuo computer ed effettua l’accesso: `claude`, `codex`, `cursor-agent`, `pi`, `t3` di T3 Code o `kimi`.
2. Nell’app desktop, apri **Impostazioni → Avanzate → Usa questo computer per i bot**, consenti il bot in **Bot consentiti** e condividi la cartella del progetto in **Cartelle condivise**.
3. In **Agenti di coding**, controlla che il tuo agente sia nell’elenco. Se vedi “Gli agenti di coding funzionano tramite comandi, quindi richiedono che Esegui comandi sia attivo.”, tocca **Attiva**.
4. Se accanto all’agente c’è **Consenti**, toccalo una volta. Vedi [I nuovi agenti richiedono un Consenti](#new-agents-need-one-allow).
5. Chiedi al bot, ad esempio: “Usa Claude Code sul mio computer per correggere i test che falliscono in `~/code/app`.”

L’app cerca gli agenti nel tuo `PATH` e nelle cartelle di installazione abituali, come `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` e `~/.npm-global/bin`.

### T3 Code

T3 Code esegue l’attività come nuovo thread nell’app T3 Code, così puoi seguirla e intervenire lì. Tieni aperto T3 Code mentre il bot lavora. L’attività usa il modello e i permessi predefiniti del progetto in T3 Code. Indica la cartella nella tua richiesta: se non fa ancora parte di un progetto T3 Code, viene aggiunta come tale. Se T3 Code si ferma per fare una domanda, il bot te lo dice, e rispondi in quel thread.

### Kimi Code

Kimi Code gira con `kimi -p <task> --output-format stream-json` e il tuo accesso a Kimi, solo sul tuo computer. Modifica file ed esegue comandi senza chiedere, come Cursor e Pi, quindi a limitarlo sono le tue cartelle condivise e **Esegui comandi**. Richiede un Consenti su ogni computer.

### I nuovi agenti richiedono un Consenti

L’elenco degli agenti di coding di Casama proviene dalla sua galleria firmata ([formato](/develop/gallery-format#coding-agents)), quindi i nuovi agenti possono comparire senza un aggiornamento dell’app. Claude Code, Codex, Cursor, Pi e T3 Code funzionano ogni volta che **Esegui comandi** è attivo. Qualsiasi altro agente, come Kimi Code, richiede anche un **Consenti** su ogni computer prima che un bot possa usarlo lì: apri **Agenti di coding** e tocca **Consenti** accanto all’agente. Fino ad allora, a un bot che lo chiede viene detto di farti toccare Consenti.

## Aggiungi il tuo agente

Se usi un agente di coding che Casama non elenca, aggiungilo in **Agenti di coding → Aggiungi il tuo**:

| Campo | Cosa inserire |
| --- | --- |
| Nome | Come lo chiamate tu e il bot, ad esempio “Aider”. |
| Nome comando | Il programma, come `aider`. Solo il nome, mai un percorso. |
| Comando | Il comando completo, con `{task}` dove va l’attività, ad esempio `aider --message {task} --yes`. Casama racchiude l’attività tra virgolette. Ogni comando al suo interno inizia con il nome del comando. Puoi anche usare `{folder}`, e `{result_file}` quando l’agente scrive la risposta su un file. |
| Lettura della risposta | La fine del suo output; una riga JSON con un campo `result`; un flusso di righe JSON; un campo JSON che indichi tu; oppure scritta su un file. |
| Limite di tempo | Da 1 a 120 minuti. Predefinito: 30. |

Tocca **Testa** prima di salvare. Chiede all’agente di rispondere solo con la parola pong su questo computer e mostra ciò che ha stampato, così puoi verificare che il comando e l’impostazione della risposta funzionino.

I tuoi agenti sono contrassegnati dall’etichetta **Tuo**. Questi agenti:

- funzionano solo sul computer su cui li hai aggiunti, e solo per te;
- non possono essere visti né modificati da nessun altro nello spazio di lavoro, amministratori compresi;
- non richiedono Consenti (li hai aggiunti tu), ma richiedono comunque **Esegui comandi** attivo.

## Usa un agente di coding sul computer del bot

La prima volta, il bot installa lo strumento a riga di comando dell’agente sul suo computer. Passa la chiave API solo a quel comando, e la chiave viene oscurata nell’output come ogni segreto.

1. Apri **Impostazioni → Avanzate → Segreti** e aggiungi un segreto che il bot può usare, con il nome dell’agente:

   | Agente | Nome del segreto |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Chiedi al bot, ad esempio: “Clona `https://github.com/example/app` e fai aggiungere a Codex la convalida dei dati nel modulo di registrazione.”

Se manca il segreto, al bot viene detto quale aggiungere.

## Usa un agente cloud di Cursor

Gli agenti cloud di Cursor lavorano su un repository GitHub nel cloud di Cursor e possono aprire una pull request quando finiscono.

1. Aggiungi un segreto chiamato `CURSOR_API_KEY` in **Impostazioni → Avanzate → Segreti**.
2. Chiedi al bot indicando l’URL del repository, ad esempio: “Fai correggere a un agente cloud di Cursor la issue 42 in `https://github.com/example/app` e apri una pull request.”

## Cosa ricevi

L’output dell’agente arriva man mano nella cronologia dell’esecuzione mentre lavora. Quando ha finito, il bot riceve:

- il riepilogo dell’agente (il suo risultato finale quando ne riporta uno, altrimenti la fine del suo output),
- i file modificati da quando ha iniziato, da `git diff --stat`, compreso ciò di cui ha fatto commit,
- i nuovi file che ha creato senza farne commit,
- il branch su cui ha lavorato, se ne era stato indicato uno,
- per gli agenti cloud, il link alla pull request.

Annullare l’esecuzione ferma l’agente, anche un agente cloud. Su un computer, il processo dell’agente viene terminato, quindi non continua a lavorare dopo che hai fermato l’esecuzione.

## Opzioni che il bot può impostare

| Opzione | Significato |
| --- | --- |
| Cartella | La cartella del progetto. Sul tuo computer deve trovarsi in una cartella condivisa. |
| Branch | Un branch su cui lavorare. Un branch esistente viene usato così com’è; uno mancante viene creato. Per Codex sul tuo computer, le sue modifiche vengono salvate con un commit su questo branch al posto suo. |
| Repository | Solo cloud: l’URL del repository GitHub. Obbligatorio per gli agenti cloud. |
| Apri una pull request | Solo cloud: apre una pull request al termine. |
| Timeout | Da 1 a 120 minuti. Predefinito: 30 minuti su un computer e 60 minuti nel cloud. |

## Approvazioni e sicurezza

Affidare un’attività di programmazione è un’azione a rischio medio, e ad alto rischio quando può aprire una pull request, quindi segue le impostazioni di [autonomia](/guide/autonomy) e di approvazione del tuo bot.

Quanto ogni agente può fare da solo dipende da dove gira:

- Sul tuo computer, Claude Code gira con `--permission-mode acceptEdits` e con la propria sandbox attiva, quindi può modificare file ed eseguire comandi (test, git) senza chiedere, mentre la sandbox mantiene le sue scritture dentro la cartella del progetto. Codex gira con `--sandbox workspace-write`, che fa lo stesso ma mantiene `.git` in sola lettura, quindi Codex non può fare commit. Quando è indicato un branch, Casama fa il commit delle modifiche di Codex su quel branch quando Codex finisce, solo per i file che Codex ha modificato; i file che avevi già modificato prima che iniziasse restano come sono. Cursor gira con `--force`, e Pi così com’è: nessuno dei due limita i comandi alla cartella del progetto, quindi possono eseguire qualsiasi comando con i permessi del tuo utente. Le tue cartelle condivise e il permesso **Esegui comandi** dell’app desktop valgono comunque, e le azioni ad alto rischio sul tuo computer chiedono sempre.
- Sul computer del bot, Claude Code gira con `--dangerously-skip-permissions` e Codex con `--dangerously-bypass-approvals-and-sandbox`, perché il computer è un ambiente isolato.

## Limiti

- I comandi di configurazione e di supporto git intorno a un agente di coding (come installare la sua CLI o controllare `git diff`) vanno in timeout dopo 2 minuti. L’esecuzione dell’agente di coding usa il timeout di 1–120 minuti indicato sopra (30 minuti per impostazione predefinita su un computer, 60 nel cloud).
- Pi, T3 Code, Kimi Code e i tuoi agenti girano solo sul tuo computer, con i tuoi accessi. Non si possono ancora configurare sul computer del bot.
- Gemini CLI, OpenCode e Cline non sono ancora nell’elenco: non hanno superato un’esecuzione reale.
- Gli agenti cloud sono solo quelli di Cursor. Altri agenti potranno essere aggiunti quando pubblicheranno un’API per avviare un’attività.
- Codex sul computer del bot richiede una `OPENAI_API_KEY`; l’accesso con un piano ChatGPT lì non è ancora supportato.
- Solo gli agenti cloud aprono pull request. Su un computer, l’agente lavora su un branch, e sei tu o il bot a farne il push.
- Il supporto per gli agenti cloud di Cursor è stato realizzato a partire dalla documentazione pubblica di Cursor e testato con un servizio sostitutivo, non ancora con Cursor stesso.

## Argomenti correlati

- [Il tuo computer](/guide/companion)
- [Computer](/guide/computers)
- [Autonomia e approvazioni](/guide/autonomy)
- [Progetti e bacheca dei ticket](/guide/projects)
- [Limiti](/guide/limits)
