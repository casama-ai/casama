# Collega app IA a Casama (MCP)

Casama è un server MCP, quindi app IA come Claude, ChatGPT, Gemini CLI, Cursor e altri client MCP possono elencare i tuoi bot, affidargli attività e leggerne i risultati. Usalo quando lavori in un'altra app IA e vuoi che un bot Casama, con il suo computer, la sua memoria e i suoi strumenti, faccia parte del lavoro.

Ci sono due modi per collegarsi:

| | Ospitato, tramite URL | Locale, tramite stdio |
| --- | --- | --- |
| Indirizzo | `https://<your Casama API>/mcp` (Streamable HTTP) | Il comando `casama-mcp` da `@casama/mcp` |
| Ideale per | App che accettano solo un URL: app IA web e mobile, connettori personalizzati | Strumenti di programmazione desktop |
| Accesso | OAuth, o una chiave API dello spazio di lavoro | La tua sessione `casama login`, oppure `CASAMA_TOKEN` |
| Ambito | Uno spazio di lavoro | Tutti gli spazi di lavoro di cui fai parte |

Entrambi offrono gli stessi strumenti, e le approvazioni, le regole sulle azioni e i budget dei tuoi bot valgono in entrambi i casi.

Stai costruendo qualcosa su Casama? Gli [strumenti della documentazione](#docs-tools-for-building-on-casama) permettono a un agente di coding di cercare in questa documentazione e nel riferimento API, senza bisogno di accedere.

Questa pagina parla di app IA che usano Casama. Per far usare ai tuoi bot altri server MCP come strumenti, vedi [Connessioni](/guide/connections).

<ReelEmbed id="i1" />

## Trova il tuo indirizzo

1. Apri **Impostazioni → Impostazioni spazio di lavoro** e apri **Avanzate**.
2. In **Collega app IA**, copia l'indirizzo.

È l'indirizzo della tua API seguito da `/mcp`, ad esempio `https://api.example.com/mcp`. Chi fa self-hosting può impostare l'indirizzo pubblicato con `PUBLIC_API_URL`; altrimenti Casama usa l'indirizzo da cui è arrivata la richiesta.

## Aggiungi Casama alla tua app IA

Su Casama Cloud l'indirizzo è `https://api.casama.ai/mcp`. Sul tuo server, usa [il tuo indirizzo](#find-your-address). Tutte le app qui sotto accedono con OAuth: scegli lo spazio di lavoro e tocca **Consenti** in Casama, come in [Ospitato con OAuth](#hosted-with-oauth-recommended).

| App | Dove aggiungerlo |
| --- | --- |
| Claude (claude.ai e l'app desktop) | **Settings → Connectors → Add custom connector**. Dagli un nome (Casama) e l'indirizzo, poi **Connect**. |
| ChatGPT | Attiva la modalità sviluppatore in **Settings → Apps → Advanced settings**, poi crea un'app con l'indirizzo e l'accesso OAuth. |
| Gemini (l'app Gemini) | Attiva la **Developer Mode** nelle impostazioni dell'app Gemini, poi aggiungi un server MCP remoto con l'indirizzo. Vedi [Usa Casama in Gemini](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`, oppure `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Poi `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`, poi `/mcp` per accedere. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Aggiungi l'indirizzo in `mcpServers` in `~/.cursor/mcp.json` come `"url"`. |

I nomi dei menu cambiano man mano che queste app si aggiornano; cerca "connettori", "app" o "server MCP". Le app che non possono accedere con OAuth possono usare una [chiave API](#hosted-with-an-api-key).

Provalo con una richiesta come:

- "Elenca i miei bot Casama."
- "Chiedi al mio bot di ricerca di confrontare tre CRM per una panetteria di cinque persone e di darmi una tabella."
- "Qualcuno dei miei bot Casama ha passaggi in attesa della mia approvazione?"

## Ospitato con OAuth (consigliato)

1. Nella tua app IA, aggiungi un connettore personalizzato o un server MCP remoto e indica l'indirizzo:

   ```text
   https://api.example.com/mcp
   ```

2. L'app trova da sola l'accesso di Casama, si registra e apre Casama nel browser.
3. Nella schermata che dice che l'app vuole usare Casama, scegli lo **Spazio di lavoro** e tocca **Consenti** (o **Rifiuta**).
4. Quando vedi **Fatto. Puoi tornare all'app IA.**, torna all'app.

L'app agisce a tuo nome, solo in quello spazio di lavoro. Il suo token di accesso dura un'ora. L'app lo rinnova con un token di aggiornamento che dura 60 giorni e viene sostituito a ogni utilizzo. Le connessioni vengono registrate nel registro di controllo dello spazio di lavoro.

## Ospitato con una chiave API

Usa una chiave per le app che non supportano OAuth, o per gli script. Le chiavi le creano proprietari e amministratori.

1. Apri **Impostazioni → Impostazioni spazio di lavoro → Avanzate → Collega app IA**.
2. Tocca **Nuova chiave API**, inserisci un **Nome** e tocca **Crea**.
3. Copia la chiave (inizia con `ksk_`). Non verrà mostrata di nuovo.

La chiave agisce a nome della persona che l'ha creata, solo in quello spazio di lavoro. Puoi revocarla lì in qualsiasi momento. Una chiave o una connessione OAuth smette di funzionare anche se quella persona lascia lo spazio di lavoro.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Qualsiasi client che supporti Streamable HTTP con header personalizzati funziona allo stesso modo.

## In locale tramite stdio

Il server locale gira sul tuo computer e usa lo stesso accesso della CLI di Casama. `@casama/mcp` è anche nel registro MCP ufficiale come `ai.casama/casama`, quindi gli strumenti che esplorano il registro possono aggiungerlo da lì.

1. Accedi con la CLI:

   ```sh
   casama login
   ```

2. Aggiungi il server al tuo strumento. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Qualsiasi strumento che accetta una configurazione JSON:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Variabile d'ambiente | Cosa fa |
| --- | --- |
| `CASAMA_API_URL` | La tua API di Casama. Predefinito: l'indirizzo di `casama config`, altrimenti `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Un token di accesso da usare al posto della sessione salvata della CLI |
| `CASAMA_CONFIG_DIR` | Dove trovare la sessione salvata e la configurazione della CLI |
| `CASAMA_DOCS_URL` | Dove gli strumenti della documentazione leggono la documentazione. Predefinito: `https://docs.casama.ai` |

Con la sessione della CLI, il server rinnova l'accesso quando serve. Vedi [CLI](/develop/cli).

## Strumenti

**Legge** significa che lo strumento si limita a leggere. **Modifica** significa che può cambiare qualcosa in Casama, e **Agisce** significa che può portare ad azioni fuori da Casama. Ogni strumento dice all'app IA di che tipo è, così le app possono chiederti conferma prima di chiamarne uno che modifica o agisce.

| Strumento | Tipo | Cosa fa |
| --- | --- | --- |
| `list_workspaces` | Legge | Gli spazi di lavoro di cui fai parte, con il tuo ruolo |
| `list_bots` | Legge | I bot di uno spazio di lavoro, con il loro stato. Accetta facoltativamente lo slug, il nome o l'id di uno spazio di lavoro. |
| `ask_bot` | Agisce | Invia un messaggio a un bot (per nome o id) e aspetta che l'esecuzione finisca, fallisca o richieda un'approvazione. Restituisce la risposta, gli strumenti usati, il costo e gli id della conversazione e dell'esecuzione. Passa `conversation_id` per continuare una conversazione, e `wait_seconds` (5–120) per aspettare meno: un bot ancora al lavoro risponde allora "still working" con l'id dell'esecuzione, e ricevi una notifica quando ha finito. Il bot può usare il suo computer e le app collegate; i passaggi rischiosi aspettano l'approvazione. |
| `get_run` | Legge | Stato e costo di un'esecuzione, e i suoi eventi recenti: chiamate agli strumenti, output ed errori |
| `react_to_message` | Modifica | Reagisce a un messaggio con un'emoji, o ritira la tua reazione (`remove`). Senza `message_id` reagisce all'ultima risposta del bot nella conversazione. Un 👍 o un 👎 dice al bot se la risposta è andata bene. |
| `what_needs_me` | Legge | Cosa ti aspetta: approvazioni, richieste di prendere il controllo e suggerimenti, ognuno con un link che lo apre in Casama |
| `list_approvals` | Legge | Azioni in attesa di approvazione in uno spazio di lavoro |
| `decide_approval` | Agisce | Approva o rifiuta un'azione in sospeso. Il bot prosegue, o salta il passaggio, subito. Gemini non decide mai: riceve invece il link all'approvazione ([perché](#use-casama-in-gemini)). |
| `list_routines` | Legge | Le routine dei tuoi bot, con la loro pianificazione e la prossima esecuzione. Accetta facoltativamente un bot. |
| `run_routine` | Agisce | Avvia subito una routine, per nome o id. Passa `request_id` così che un nuovo tentativo entro un minuto non la avvii due volte. Il risultato arriva in Casama, come quello di un'esecuzione programmata. |
| `list_sites` | Legge | Le pagine pubblicate sul web a un proprio indirizzo, con i loro host e stati |
| `list_domains`, `get_domain` | Legge | Domini collegati e acquistati: il sito che mostra ciascuno, il suo stato, i record DNS da aggiungere con ciò che il DNS mostra ora |
| `check_domain` | Modifica | Controlla subito il DNS e il certificato di un dominio (amministratori) |
| `connect_domain` | Modifica | Collega un dominio di proprietà dello spazio di lavoro, facoltativamente a un sito pubblicato; restituisce i record da aggiungere (amministratori) |
| `search_domains` | Legge | Nomi con disponibilità e prezzi. Solo una persona può acquistarne uno, nell'app. |
| `list_packs` | Legge | I pacchetti installati nello spazio di lavoro |
| `preview_pack` | Legge | Cosa aggiungerebbe un pacchetto da GitHub o dalla directory dei plugin, e il commit da installare |
| `install_pack` | Modifica | Installa un pacchetto al commit visto in anteprima. I segreti si aggiungono nell'app, mai tramite MCP. |

Entrambi i server hanno anche gli [strumenti della documentazione](#docs-tools-for-building-on-casama), e quello locale ha `check_plugin` e `gallery_search`.

`ask_bot` aspetta fino a 10 minuti, a meno che tu non passi `wait_seconds`. Se il bot ha bisogno di un'approvazione, il risultato dice `waiting_approval`; approvala nell'app Casama, oppure con `decide_approval` se il tuo spazio di lavoro lo consente.

## Strumenti della documentazione per costruire su Casama

Per chi costruisce su Casama, e per i suoi agenti di coding, c'è un server solo per la documentazione su `https://api.casama.ai/mcp/docs`. Non richiede l'accesso e non può vedere alcun account. Anche un server self-hosted ne ha uno, su `/mcp/docs`, che legge la documentazione distribuita con quel server.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Strumento | Cosa fa |
| --- | --- |
| `search_docs` | Cerca in questa documentazione per parola chiave e restituisce le sezioni più pertinenti, con il loro indirizzo |
| `read_doc` | Una pagina in markdown, per percorso (`/develop/plugins`) o indirizzo. Passa `section` per una sola sezione. |
| `list_doc_pages` | Tutte le pagine, con titolo e indirizzo |
| `get_api_operation` | Cerca nell'[API HTTP](/develop/api) per operationId (`sendMessage`), `METHOD /path` o parole chiave, e mostra parametri, corpo della richiesta e risposte come tipi |
| `check_plugin` | Solo server locale: controlla la cartella di un [plugin](/develop/plugins) come fa Casama all'installazione |
| `gallery_search` | Solo server locale: cerca nella [galleria](https://gallery.casama.ai) competenze, app, routine, bot, plugin, set iniziali e stili già pronti, così un agente ne riusa uno prima di crearlo da zero |

Anche il server locale ha questi strumenti. Per usare solo quelli, senza accesso:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Vedi [Costruire con agenti IA](/develop/agents) per gli altri modi in cui gli agenti possono imparare Casama.

## Consenti approvazioni dalle app IA

Di default, le app collegate non possono approvare o rifiutare le azioni dei tuoi bot, così un bot non può farsi approvare un proprio passaggio rischioso dall'app che glielo ha chiesto.

Per cambiare questa impostazione, un proprietario o un amministratore apre **Impostazioni → Impostazioni spazio di lavoro → Avanzate → Collega app IA** e attiva **Consenti approvazioni dalle app IA**.

| Connessione | Può usare `decide_approval` |
| --- | --- |
| OAuth o chiave API | Solo quando **Consenti approvazioni dalle app IA** è attivo |
| In locale tramite stdio, con il tuo accesso | Sì, come l'app |
| Gemini (accesso con le app collegate di Google) | Mai. Riceve un link all'approvazione in Casama |

In ogni caso, un passaggio ad alto rischio si ferma comunque e aspetta una decisione. Vedi [Autonomia, approvazioni e regole sulle azioni](/guide/autonomy).

## Usa Casama in Gemini

Gemini accede a Casama con OAuth come le app qui sopra. L'accesso di Google ritorna tramite i suoi indirizzi delle app collegate (`oauth-redirect.googleusercontent.com`), e Casama mostra Gemini come app conosciuta nella schermata **Consenti**. Oggi puoi aggiungere Casama tu stesso con la **Developer Mode** dell'app Gemini:

1. Attiva la Developer Mode nelle impostazioni dell'app Gemini.
2. Aggiungi un server MCP remoto con l'indirizzo `https://api.casama.ai/mcp` (o [il tuo](#find-your-address)).
3. Accedi a Casama quando Gemini lo chiede, scegli lo spazio di lavoro e tocca **Consenti**.

Poi chiedi, ad esempio:

- "@Casama chiedi a Research cosa resta nella lista del lancio"
- "@Casama cosa aspetta me?"
- "Esegui il mio riepilogo mattutino in Casama"

Le approvazioni restano in Casama. Gemini può elencare cosa ti aspetta, ma `decide_approval` non decide mai per Gemini, nemmeno quando [Consenti approvazioni dalle app IA](#allow-approvals-from-ai-apps) è attivo: risponde con un link che apre l'approvazione in Casama, dove la esamini. Gemini si scollega come qualsiasi altra app, in [app collegate](#see-and-disconnect-connected-apps).

## Cosa può vedere un'app collegata

Un'app collegata agisce a tuo nome, in un solo spazio di lavoro, e solo tramite gli [strumenti](#tools) qui sopra. Segue le stesse regole dell'app Casama, quindi raggiunge solo ciò che puoi raggiungere tu lì. Nessuno strumento legge i segreti delle tue connessioni, compra qualcosa o modifica la fatturazione, e `decide_approval` viene rifiutato a meno che un proprietario o un amministratore [non lo consenta](#allow-approvals-from-ai-apps). Cosa fa l'app con ciò che legge è regolato dall'informativa sulla privacy di quell'app. Vedi [Privacy e sicurezza](/guide/privacy) e [casama.ai/privacy](https://casama.ai/privacy).

## Vedere e scollegare le app collegate

Apri **Impostazioni → Impostazioni spazio di lavoro**, apri **Avanzate** e trova **App IA collegate**. Elenca ogni app che hai collegato accedendo, con l'ultimo utilizzo. Proprietari e amministratori vedono le app collegate di tutte le persone dello spazio di lavoro, con chi ha collegato ciascuna.

Tocca **Scollega** accanto a un'app. Perde subito l'accesso allo spazio di lavoro: la sua richiesta successiva viene rifiutata e non può rinnovare l'accesso. Per usarla di nuovo, ricollegala dall'app. Anche rimuovere Casama dall'app ne termina l'accesso.

Una chiave API smette di funzionare appena viene revocata in **Collega app IA**, e lasciare lo spazio di lavoro interrompe ogni connessione che hai fatto. Domande: [support@casama.ai](mailto:support@casama.ai).

## Limiti

- Il server locale richiede Node.js 20 o versioni successive.
- Le connessioni OAuth e le chiavi API non contano come accesso in due passaggi. In uno spazio di lavoro che richiede l'accesso in due passaggi per gli amministratori, questi ottengono solo l'accesso da membro.
- La sezione **Collega app IA** è visibile solo a proprietari e amministratori.
- L'accesso OAuth accetta solo app il cui indirizzo di reindirizzamento è `https` o `localhost`.

## Directory

Casama è nel [registro MCP ufficiale](https://registry.modelcontextprotocol.io/) come `ai.casama/casama`, e nelle directory che leggono da lì:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Correlati

- [Connessioni](/guide/connections)
- [Autonomia, approvazioni e regole sulle azioni](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Costruire con agenti IA](/develop/agents)
- [Parla con agenti esterni (A2A)](/develop/a2a)
