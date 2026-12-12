# TypeScript-client

`@casama/client` is de TypeScript- en JavaScript-bibliotheek voor Casama. Het geeft je een getypeerde client voor de hele [HTTP-API](/develop/api), plus hulpfuncties om een bot iets te vragen en op het antwoord te wachten, een uitvoering live te volgen en goedkeuringen te beslissen. Je editor vult elk pad, elke parameter en elk veld aan, en de compiler controleert ze.

De typen worden gegenereerd uit het OpenAPI-document van de API, en verzoeken lopen via [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), een dunne getypeerde laag over `fetch`. Het draait overal waar `fetch` draait: Node 20 of nieuwer, Bun, Deno, browsers en edge-runtimes.

## Installeren

```sh
npm i @casama/client
```

Houd de versie van de client gelijk aan de `api_version` van je server (uit `GET /v1/config`): hij wordt gegenereerd uit de routes van die serverversie.

## Verbinden

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` is standaard Casama Cloud, `https://api.casama.ai`.

| Optie | Wat het doet |
| --- | --- |
| `apiUrl` | Het API-adres van de server |
| `token` | Een vast toegangstoken, verstuurd als `Authorization: Bearer` |
| `getToken` | Een functie die vóór elk verzoek wordt aangeroepen voor het huidige token. Gebruik hem als tokens worden vernieuwd. |
| `fetch` | Je eigen `fetch`, voor tests, proxy's of nieuwe pogingen |
| `headers` | Extra headers bij elk verzoek |

## Inloggen

De API verwacht een Casama-inlogtoken: het toegangstoken van de Supabase Auth-server die in `GET /v1/config` wordt genoemd (zie [Authenticatie](/develop/api#authentication)). De makkelijkste manier om er een te krijgen en actueel te houden is `@supabase/supabase-js`:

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

Supabase vernieuwt de sessie voor je, en `getToken` geeft de client bij elk verzoek het huidige token. Voor een snel script is `token` met een token dat je hebt gekopieerd genoeg; het gaat ongeveer een uur mee.

Werkruimte-API-sleutels (`ksk_...`) werken niet op de HTTP-API. Ze zijn voor het [gehoste MCP-endpoint](/guide/mcp) en [agent-naar-agent](/develop/a2a)-aanroepen.

## Werkruimtes en bots weergeven

Ruwe aanroepen noemen het pad zoals het in de [API-referentie](/api/) staat. Ze geven `{ data, error, response }` terug:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Een bot iets vragen

`ask` start een gesprek (of zet er een voort), stuurt je bericht, wacht tot de uitvoering eindigt en geeft het antwoord terug:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Optie | Wat het doet |
| --- | --- |
| `conversationId` | Zet dit gesprek voort. Zonder deze optie start `ask` een nieuw gesprek. |
| `title` | De titel van het nieuwe gesprek |
| `timeoutMs` | Stopt met wachten na zo lang (standaard 10 minuten) en geeft terug wat er is binnengekomen, met `timedOut: true` |
| `onEvent` | Wordt voor elke gebeurtenis aangeroepen zodra die binnenkomt, bijvoorbeeld om het antwoord live af te drukken |
| `onApproval` | Wordt aangeroepen als de bot om goedkeuring vraagt (zie [hieronder](#approvals)) |
| `message` | Extra berichtvelden, zoals `attachments` of `skills` |
| `transport` | `sse` (standaard) streamt de uitvoering; `poll` vraagt elke `pollIntervalMs` om nieuwe gebeurtenissen |
| `signal` | Een `AbortSignal` om vroegtijdig op te geven |

Het resultaat heeft `text` (de tekst van de afgeronde berichten van de bot), `run` (status, tokens, kosten en eventuele fout), `runId`, `conversationId`, `messageId`, elke `events` die het zag en `timedOut`. Elk bericht draagt een `Idempotency-Key`, dus een nieuwe poging verstuurt het nooit twee keer.

Het antwoord afdrukken terwijl het wordt geschreven:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Een uitvoering volgen

`watchRun` volgt een uitvoering die je op een andere manier hebt gestart, bijvoorbeeld via `POST /v1/conversations/{id}/messages`, een routine of een andere app:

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

- **Eerst bijpraten.** Je krijgt alles wat al is gebeurd, daarna live gebeurtenissen zodra ze komen.
- **In volgorde, één keer.** Gebeurtenissen komen binnen op `seq`, zonder herhalingen.
- **Opnieuw verbinden.** Als de stream wegvalt, verbindt hij opnieuw met backoff (250 ms, verdubbelend tot 8 seconden) en gaat verder na de laatste gebeurtenis. Na 8 mislukkingen op rij (`maxRetries`) gooit hij een fout. Clientfouten, zoals 404 `run_not_found`, gooien meteen een fout.
- **Eindigt met de uitvoering.** De lus eindigt na `run.completed`, `run.failed` of `run.cancelled`.

`switch (e.type)` beperkt `e.payload` tot de velden van die gebeurtenis. Een nieuwere server kan gebeurtenistypen sturen die deze versie niet kent; negeer wat je niet kent. Om later verder te gaan, geef je de laatste `seq` die je hebt verwerkt mee als `afterSeq`. De [pagina over de HTTP-API](/develop/api#event-types) beschrijft elk type.

## Goedkeuringen

Als de bot een persoon nodig heeft om een stap goed te keuren, wacht de uitvoering op een `approval.requested`-gebeurtenis. Geef `ask` een `onApproval`-functie en die antwoordt voor je:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Geef `{ decision: "approved", alwaysAllow: true }` terug om niet meer te vragen over die tool voor die bot. Weigeren laat alleen die stap mislukken. Zonder `onApproval` komt `ask` terug zodra de uitvoering wacht, met het verzoek in `pendingApproval`; beslis er later over met `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Toon alles wat wacht met `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. Zie [Autonomie en goedkeuringen](/guide/autonomy).

## Een uitvoering annuleren

```ts
await casama.cancelRun(runId);
```

De uitvoering stopt binnen ongeveer twee seconden en `watchRun` eindigt met `run.cancelled`.

## Sites en domeinen

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Ook `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` en `domains.search` (namen en prijzen; kopen gebeurt in de app). Zie [Sites en domeinen](/guide/sites-and-domains).

## Pakketten

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Ook `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (bots blijven staan tenzij `{ deleteBots: true }`), `packs.export` en `packs.share`. Zie [Pakketten](/develop/packs).

## Fouten

Hulpfuncties (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) gooien `CasamaError`, opgebouwd uit de [probleemdetails](/develop/api#errors) van de API. Match op `code`, die stabiel is:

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

| Veld | Betekenis |
| --- | --- |
| `status` | De HTTP-status |
| `code` | Stabiele code, zoals `bot_not_found` of `rate_limited`. `http_502` en dergelijke als het antwoord geen probleemdetails was (de foutpagina van een proxy). |
| `detail`, `title` | Zinnen voor mensen |
| `errors` | Voor `validation_failed`: één item per ongeldig veld |
| `retryAfter` | Voor 429: aantal seconden wachten |
| `requestId` | De `x-request-id`; vermeld hem als je een probleem meldt |

Ruwe aanroepen gooien geen fout voor API-fouten; ze geven `error` terug. Wikkel er een in `casama.unwrap` om `data` te krijgen of een gegooide `CasamaError`:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Ruwe getypeerde aanroepen

Al het andere in de [API-referentie](/api/) is een ruwe aanroep: `GET`, `POST`, `PUT`, `PATCH` en `DELETE`, met de parameters en body van het pad gecontroleerd tegen het schema.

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

De schematypen worden ook geëxporteerd, voor je eigen functies:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` is de onderliggende openapi-fetch-client, voor middleware zoals logging of nieuwe pogingen: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Gerelateerd

- [HTTP-API](/develop/api): authenticatie, fouten en het gebeurtenisprotocol
- [API-referentie](/api/): elk endpoint, hier elk een ruwe aanroep
- [Dart-SDK](/develop/sdk): hetzelfde voor Dart en Flutter
- [Gehoste MCP](/guide/mcp): gebruik bots vanuit AI-apps zonder code
