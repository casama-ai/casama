# Sviluppare con agenti IA

Se sviluppi su Casama con un agente di programmazione come Claude Code, Codex o Cursor, dagli queste risorse e potrà rispondere partendo dalla documentazione e dall'API reali invece di tirare a indovinare. Ogni opzione è gratuita e non richiede un account Casama.

| Cosa | Cosa dà al tuo agente | Configurazione |
| --- | --- | --- |
| [Kit per agenti](#the-agent-kit) | Competenze per plugin, API, A2A, modelli di bot, galleria e repository di Casama, più il server della documentazione | Un comando in Claude Code |
| [Server della documentazione (MCP)](#the-docs-server) | Cerca nella documentazione, legge qualsiasi pagina, consulta qualsiasi operazione dell'API | Un URL |
| [Documentazione in markdown](#docs-as-markdown) | `llms.txt`, una copia in markdown di ogni pagina, il documento OpenAPI | Niente |
| [La galleria](#check-the-gallery-first) | Competenze, app, routine, bot, plugin e stili pronti da riutilizzare prima di creare qualcosa | `gallery_search`, o semplice JSON |
| [Progetti di partenza](#starter-projects) | Un plugin, una competenza, un bot o una routine da cui partire, con un `AGENTS.md` | `casama init` |
| [Verifica dei plugin](#check-a-plugin) | Gli stessi controlli che Casama esegue all'installazione | `npx @casama/plugin-check` |
| [Client TypeScript](/develop/typescript) | Chiamate tipizzate per ogni route dell'API | `npm i @casama/client` |

## Il kit per agenti

Il kit per agenti è un insieme di competenze, una per ogni lavoro, più il server della documentazione. Una competenza contiene i formati, i limiti e i passaggi esatti del suo lavoro, e l'agente la carica solo quando il compito lo richiede.

| Competenza | A cosa serve |
| --- | --- |
| `casama-overview` | Cos'è Casama, i suoi concetti, dove si trova la documentazione e quale competenza caricare dopo |
| `casama-plugin` | Scrivere, verificare e pubblicare un [plugin](/develop/plugins) |
| `casama-api` | Chiamare l'[API HTTP](/develop/api): accesso, chat con un bot, esecuzioni da seguire, approvazioni, [webhook](/develop/webhooks), SDK e CLI |
| `casama-a2a` | Pubblicare un bot tramite [A2A](/develop/a2a), o chiamare un agente esterno |
| `casama-bot-template` | [Modelli di bot](/develop/bot-templates), e [routine e competenze come file](/develop/workspace-files) |
| `casama-gallery` | Aggiungere app, competenze, bot iniziali, idee di routine, plugin e temi alla [galleria](https://gallery.casama.ai) |
| `casama-sites` | Pubblicare pagine come [siti](/guide/sites-and-domains) con un indirizzo proprio, collegare domini, leggere record DNS e stati |
| `casama-contribute` | Modificare Casama stesso. Vedi anche [Contribuisci a Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor e altri strumenti:** copia le cartelle di [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) dove il tuo strumento legge le competenze (per Codex, `~/.codex/skills`) e aggiungi il server della documentazione qui sotto.

**Un bot Casama:** il kit è anche un plugin di Casama. Nelle impostazioni di un bot, in **Plugin**, incolla `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## Il server della documentazione

`https://api.casama.ai/mcp/docs` è un server MCP (Streamable HTTP) con gli strumenti per la documentazione. Non richiede l'accesso e non vede nessun account.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) e altri strumenti che accettano JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Strumento | Cosa fa |
| --- | --- |
| `search_docs` | Cerca nella documentazione per parola chiave e restituisce le sezioni più pertinenti |
| `read_doc` | Una pagina in markdown, o una sua sezione |
| `list_doc_pages` | Tutte le pagine, con titolo e indirizzo |
| `get_api_operation` | Trova le operazioni dell'API per operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) o parole chiave, e ne mostra parametri, corpo della richiesta e risposte come tipi |

Il server locale, `npx -y @casama/mcp`, ha gli stessi strumenti più `check_plugin` e `gallery_search`, e gli strumenti che lavorano con i tuoi bot dopo l'accesso. Con `--docs-only` funziona senza accesso. Vedi [Collega app IA](/guide/mcp#docs-tools-for-building-on-casama).

Anche un server self-hosted risponde su `/mcp/docs`, con la documentazione distribuita insieme a lui.

## Documentazione in markdown

| Indirizzo | Cosa contiene |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Un indice di tutte le pagine, con un riassunto di una riga e un link al suo markdown ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Qualsiasi pagina in markdown: aggiungi `.md` al suo indirizzo, ad esempio [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Tutte le pagine in un unico file, circa 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | L'API HTTP in OpenAPI 3.1. Il tuo server pubblica la sua versione su `/openapi.json`. |

I pulsanti in cima a ogni pagina fanno lo stesso a mano: **Copia pagina** ne copia il markdown, mentre **Apri in Claude** e **Apri in ChatGPT** avviano una chat che la legge.

## Prima guarda nella galleria

Prima che il tuo agente scriva una nuova competenza, un bot, una routine, un plugin o uno stile, fagli cercare nella [galleria](https://gallery.casama.ai): forse qualcuno l'ha già fatto, e un elemento della galleria arriva verificato e pronto da aggiungere.

- **MCP:** lo strumento `gallery_search` di `npx -y @casama/mcp` accetta parole semplici e, facoltativamente, i tipi da cercare (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Restituisce i risultati migliori con ciò a cui ciascuno può accedere, ciò che richiede e la sua pagina.
- **Terminale:** `casama gallery search "summarize unread email"`, oppure parti da un bot o da un plugin con `casama init --from-gallery bot/<id>` (o `plugin/<id>`). Vedi la [CLI](/develop/cli#the-gallery-gallery).
- **Semplice JSON**, senza accesso:

| File | Cosa contiene |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Temi, schemi di colori, sfondi e competenze |
| [`apps.json`](https://gallery.casama.ai/apps.json) | App a cui i bot possono collegarsi |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Bot iniziali |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Idee di routine |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Plugin verificati, ciascuno fissato a un commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Kit iniziali di elementi che vanno insieme |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Gli autori e i loro elementi |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | Lo SHA-256 di ogni file qui sopra, firmato con Ed25519 in `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Quante persone usano ogni elemento, cosa va di tendenza e quanto spesso le sue esecuzioni vanno a buon fine, con chiave `<type>/<id>`. I numeri piccoli vengono omessi. |

Ogni elemento ha una pagina su `https://gallery.casama.ai/i/<type>/<id>/` con un pulsante **Apri in Casama**. I formati degli elementi sono in [Formato del catalogo della galleria](/develop/gallery-format).

I bot dentro Casama fanno lo stesso: quando qualcuno chiede qualcosa per cui un bot non ha né una competenza né un'app, il bot cerca nella galleria e propone il risultato come scheda con un pulsante **Aggiungi**.

## Progetti di partenza

La [CLI](/develop/cli) crea un punto di partenza che supera già i controlli di Casama:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Ognuno include un `AGENTS.md` che spiega al tuo agente di programmazione le regole del formato, come verificare il lavoro e dove si trova la documentazione. `init` non richiede l'accesso e non sovrascrive mai un file, a meno che tu non passi `--force`.

Anche gli esempi nel repository ne hanno uno: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) e [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Verifica un plugin

```sh
npx @casama/plugin-check . --strict
```

Esegue lo stesso codice che Casama esegue quando qualcuno installa un plugin, ed esce con 1 quando Casama lo rifiuterebbe (con `--strict`, anche quando salterebbe qualcosa). Gli agenti possono eseguirlo dopo ogni modifica e correggere ciò che segnala. In CI, usa la GitHub Action, come descritto in [Plugin](/develop/plugins#check-your-plugin).

## Consigli per lavorare con un agente

- Chiedigli di caricare prima `casama-overview`, o di leggere `llms.txt`, prima di pianificare qualsiasi cosa.
- Fagli cercare nella galleria prima di creare una competenza, un bot, una routine o un plugin.
- Per il lavoro sull'API, fagli consultare ogni operazione con `get_api_operation` invece di scrivere a memoria i corpi delle richieste. L'API cambia da una versione all'altra; il documento OpenAPI non mente.
- Indirizzalo al tuo server: il server MCP locale legge `CASAMA_API_URL`, e `/openapi.json` sul tuo server descrive esattamente ciò che esegue.
- Per i plugin, inserisci la verifica del plugin nel ciclo: scrivi, verifica, correggi, poi fai il commit.

## Vedi anche

- [API HTTP](/develop/api)
- [Plugin](/develop/plugins)
- [Collega app IA (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [Client TypeScript](/develop/typescript)
