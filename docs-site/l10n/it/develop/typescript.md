# Client TypeScript

`@casama/client` è la libreria TypeScript e JavaScript per Casama. Ti dà un client tipizzato per l'intera [API HTTP](/develop/api), più degli helper per fare una domanda a un bot e aspettarne la risposta, seguire un'esecuzione in diretta e decidere sulle approvazioni. Il tuo editor completa ogni percorso, parametro e campo, e il compilatore li verifica.

I tipi sono generati dal documento OpenAPI dell'API, e le richieste passano da [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), un sottile livello tipizzato sopra `fetch`. Funziona ovunque funzioni `fetch`: Node 20 o successivo, Bun, Deno, browser e runtime edge.

## Installazione

```sh
npm i @casama/client
```

Tieni la versione del client allineata all'`api_version` del tuo server (da `GET /v1/config`): è generato dalle route di quella versione del server.

## Collegarsi

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` punta per impostazione predefinita a Casama Cloud, `https://api.casama.ai`.

| Opzione | Cosa fa |
| --- | --- |
| `apiUrl` | L'indirizzo API del server |
| `token` | Un token di accesso fisso, inviato come `Authorization: Bearer` |
| `getToken` | Una funzione chiamata prima di ogni richiesta per ottenere il token attuale. Usala quando i token vengono rinnovati. |
| `fetch` | Il tuo `fetch`, per test, proxy o nuovi tentativi |
| `headers` | Intestazioni aggiuntive su ogni richiesta |

## Accesso

L'API accetta un token di accesso di Casama: il token di accesso del server Supabase Auth indicato in `GET /v1/config` (vedi [Autenticazione](/develop/api#authentication)). Il modo più semplice per ottenerne uno e tenerlo aggiornato è `@supabase/supabase-js`:

```ts
import { createClient } from "@supabase/supabase-js";
import { createCasamaClient } from "@casama/client";

const apiUrl = "https://casama.example.com";
const { data: config } = await createCasamaClient({ apiUrl }).GET("/v1/config");
const supabase = createClient(config!.supabase_url, config!.supabase_anon_key);
await supabase.auth.signInWithPassword({ email: "ana@example.com", password: "correct-horse-battery" });

const casama = createCasamaClient({
  apiUrl,
  getToken: async () => (await supabase.auth.getSession()).data.session?.access_token,
});
```

Supabase rinnova la sessione per te, e `getToken` passa al client il token attuale a ogni richiesta. Per uno script veloce basta `token` con un token copiato; dura circa un'ora.

Le chiavi API dello spazio di lavoro (`ksk_...`) non funzionano sull'API HTTP. Servono per l'[endpoint MCP ospitato](/guide/mcp) e per le chiamate [agent-to-agent](/develop/a2a).

## Elencare spazi di lavoro e bot

Le chiamate dirette indicano il percorso come appare nel [riferimento dell'API](/api/). Restituiscono `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Chiedere a un bot

`ask` avvia una conversazione (o ne continua una), invia il tuo messaggio, aspetta che l'esecuzione termini e restituisce la risposta:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Opzione | Cosa fa |
| --- | --- |
| `conversationId` | Continua questa conversazione. Senza, `ask` ne avvia una nuova. |
| `title` | Il titolo della nuova conversazione |
| `timeoutMs` | Smette di aspettare dopo questo tempo (predefinito 10 minuti) e restituisce ciò che è arrivato, con `timedOut: true` |
| `onEvent` | Chiamata per ogni evento man mano che arriva, ad esempio per stampare la risposta in diretta |
| `onApproval` | Chiamata quando il bot chiede un'approvazione (vedi [sotto](#approvals)) |
| `message` | Campi aggiuntivi del messaggio, come `attachments` o `skills` |
| `transport` | `sse` (predefinito) segue l'esecuzione in streaming; `poll` chiede i nuovi eventi ogni `pollIntervalMs` |
| `signal` | Un `AbortSignal` per rinunciare prima |

Il risultato ha `text` (il testo dei messaggi completati del bot), `run` (stato, token, costo ed eventuali errori), `runId`, `conversationId`, `messageId`, tutti gli `events` ricevuti e `timedOut`. Ogni messaggio porta una `Idempotency-Key`, quindi un nuovo tentativo non lo invia mai due volte.

Stampa la risposta mentre viene scritta:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Seguire un'esecuzione

`watchRun` segue un'esecuzione avviata in un altro modo, ad esempio da `POST /v1/conversations/{id}/messages`, da una routine o da un'altra app:

```ts
for await (const e of casama.watchRun(runId)) {
  switch (e.type) {
    case "message.delta":
      process.stdout.write(e.payload.text);
      break;
    case "tool.started":
      console.log(`\n[tool] ${e.payload.tool}`);
      break;
    case "run.failed":
      console.log(`\nFailed: ${e.payload.message} (${e.payload.error_code})`);
      break;
  }
}
```

- **Prima recupera.** Ricevi tutto ciò che è già successo, poi gli eventi in diretta man mano che arrivano.
- **In ordine, una volta sola.** Gli eventi arrivano per `seq`, senza ripetizioni.
- **Si riconnette.** Se lo stream cade, si riconnette con backoff (250 ms, raddoppiando fino a 8 secondi) e riprende dopo l'ultimo evento. Dopo 8 errori di fila (`maxRetries`) lancia un errore. Gli errori del client, come 404 `run_not_found`, vengono lanciati subito.
- **Termina con l'esecuzione.** Il ciclo termina dopo `run.completed`, `run.failed` o `run.cancelled`.

`switch (e.type)` restringe `e.payload` ai campi di quell'evento. Un server più recente può inviare tipi di evento che questa versione non elenca; ignora quelli che non conosci. Per riprendere più tardi, passa come `afterSeq` l'ultimo `seq` gestito. La [pagina dell'API HTTP](/develop/api#event-types) descrive ogni tipo.

## Approvazioni

Quando il bot ha bisogno che una persona approvi un passaggio, l'esecuzione resta in attesa su un evento `approval.requested`. Dai ad `ask` una funzione `onApproval` e risponderà al posto tuo:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Restituisci `{ decision: "approved", alwaysAllow: true }` per non chiedere più per quello strumento con quel bot. Un rifiuto fa fallire solo quel passaggio. Senza `onApproval`, `ask` termina non appena l'esecuzione resta in attesa, con la richiesta in `pendingApproval`; decidi più tardi con `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Elenca tutto ciò che è in attesa con `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. Vedi [Autonomia e approvazioni](/guide/autonomy).

## Annullare un'esecuzione

```ts
await casama.cancelRun(runId);
```

L'esecuzione si ferma entro circa due secondi e `watchRun` termina con `run.cancelled`.

## Siti e domini

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Inoltre `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` e `domains.search` (nomi e prezzi; l'acquisto avviene nell'app). Vedi [Siti e domini](/guide/sites-and-domains).

## Pacchetti

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Inoltre `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (i bot restano, a meno di `{ deleteBots: true }`), `packs.export` e `packs.share`. Vedi [Pacchetti](/develop/packs).

## Errori

Gli helper (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) lanciano `CasamaError`, costruito a partire dai [problem details](/develop/api#errors) dell'API. Basati su `code`, che è stabile:

```ts
import { CasamaError } from "@casama/client";

try {
  await casama.cancelRun(runId);
} catch (e) {
  if (e instanceof CasamaError && e.code === "run_finished") {
    console.log("Already done.");
  } else if (e instanceof CasamaError) {
    console.log(`${e.code}: ${e.detail ?? e.title}`);
    for (const f of e.errors) console.log(`  ${f.path}: ${f.message}`);
  } else {
    throw e; // a network error, not an API answer
  }
}
```

| Campo | Significato |
| --- | --- |
| `status` | Lo stato HTTP |
| `code` | Codice stabile, come `bot_not_found` o `rate_limited`. `http_502` e simili quando la risposta non era un problem details (la pagina di errore di un proxy). |
| `detail`, `title` | Frasi per le persone |
| `errors` | Per `validation_failed`: una voce per ogni campo errato |
| `retryAfter` | Per 429: i secondi da aspettare |
| `requestId` | L'`x-request-id`; includilo quando segnali un problema |

Le chiamate dirette non lanciano errori per gli errori dell'API; restituiscono `error`. Racchiudine una in `casama.unwrap` per ottenere `data` o un `CasamaError` lanciato:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Chiamate dirette tipizzate

Tutto il resto del [riferimento dell'API](/api/) è una chiamata diretta: `GET`, `POST`, `PUT`, `PATCH` e `DELETE`, con i parametri del percorso e il corpo verificati rispetto allo schema.

```ts
const { data: conversation } = await casama.POST("/v1/conversations", {
  body: { bot_id: botId, title: "From TypeScript" },
});

const { data: sent } = await casama.POST("/v1/conversations/{id}/messages", {
  params: { path: { id: conversation!.id } },
  headers: { "idempotency-key": crypto.randomUUID() },
  body: { text: "Summarise this week's tickets." },
});

const { data: page } = await casama.GET("/v1/runs/{id}/events", {
  params: { path: { id: sent!.run_id }, query: { after_seq: 0, limit: 500 } },
});
```

Vengono esportati anche i tipi dello schema, per le tue funzioni:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` è il client openapi-fetch sottostante, per i middleware come log o nuovi tentativi: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Vedi anche

- [API HTTP](/develop/api): autenticazione, errori e protocollo degli eventi
- [Riferimento dell'API](/api/): ogni endpoint, ciascuno qui una chiamata diretta
- [SDK Dart](/develop/sdk): lo stesso per Dart e Flutter
- [MCP ospitato](/guide/mcp): usa i bot dalle app IA senza codice
