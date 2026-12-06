# TypeScript-Client

`@casama/client` ist die TypeScript- und JavaScript-Bibliothek für Casama. Sie bietet einen typisierten Client für die gesamte [HTTP-API](/develop/api), dazu Helfer, um einen Bot zu fragen und auf seine Antwort zu warten, einen Durchlauf live zu verfolgen und über Freigaben zu entscheiden. Dein Editor vervollständigt jeden Pfad, jeden Parameter und jedes Feld, und der Compiler prüft sie.

Die Typen werden aus dem OpenAPI-Dokument der API erzeugt, und Anfragen laufen über [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), eine dünne typisierte Schicht über `fetch`. Es läuft überall, wo `fetch` läuft: Node 20 oder neuer, Bun, Deno, Browser und Edge-Laufzeiten.

## Installation

```sh
npm i @casama/client
```

Halte die Version des Clients im Gleichschritt mit der `api_version` deines Servers (aus `GET /v1/config`): Er wird aus den Routen dieser Serverversion erzeugt.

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

`apiUrl` ist standardmäßig Casama Cloud, `https://api.casama.ai`.

| Option | Was sie tut |
| --- | --- |
| `apiUrl` | Die API-Adresse des Servers |
| `token` | Ein festes Zugriffstoken, gesendet als `Authorization: Bearer` |
| `getToken` | Eine Funktion, die vor jeder Anfrage für das aktuelle Token aufgerufen wird. Nutze sie, wenn Tokens erneuert werden. |
| `fetch` | Dein eigenes `fetch`, für Tests, Proxys oder Wiederholungen |
| `headers` | Zusätzliche Header bei jeder Anfrage |

## Anmelden

Die API nimmt ein Casama-Anmeldetoken: das Zugriffstoken des Supabase-Auth-Servers, der in `GET /v1/config` genannt ist (siehe [Authentifizierung](/develop/api#authentication)). Am einfachsten bekommst du eins und hältst es frisch mit `@supabase/supabase-js`:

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

Supabase erneuert die Sitzung für dich, und `getToken` gibt dem Client bei jeder Anfrage das aktuelle Token. Für ein schnelles Skript reicht `token` mit einem kopierten Token; es hält etwa eine Stunde.

Workspace-API-Schlüssel (`ksk_...`) funktionieren nicht mit der HTTP-API. Sie sind für den [gehosteten MCP-Endpunkt](/guide/mcp) und [Agent-zu-Agent](/develop/a2a)-Aufrufe gedacht.

## Workspaces und Bots auflisten

Rohe Aufrufe nennen den Pfad so, wie er in der [API-Referenz](/api/) steht. Sie geben `{ data, error, response }` zurück:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Einen Bot fragen

`ask` beginnt eine Unterhaltung (oder setzt eine fort), sendet deine Nachricht, wartet, bis der Durchlauf endet, und gibt die Antwort zurück:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Option | Was sie tut |
| --- | --- |
| `conversationId` | Diese Unterhaltung fortsetzen. Ohne die Option beginnt `ask` eine neue. |
| `title` | Der Titel der neuen Unterhaltung |
| `timeoutMs` | Nach dieser Zeit aufhören zu warten (Standard 10 Minuten) und zurückgeben, was angekommen ist, mit `timedOut: true` |
| `onEvent` | Wird für jedes Ereignis bei seiner Ankunft aufgerufen, zum Beispiel um die Antwort live auszugeben |
| `onApproval` | Wird aufgerufen, wenn der Bot um eine Freigabe bittet (siehe [unten](#approvals)) |
| `message` | Zusätzliche Nachrichtenfelder, etwa `attachments` oder `skills` |
| `transport` | `sse` (Standard) streamt den Durchlauf; `poll` fragt alle `pollIntervalMs` nach neuen Ereignissen |
| `signal` | Ein `AbortSignal`, um früher aufzugeben |

Das Ergebnis enthält `text` (den Text der fertigen Nachrichten des Bots), `run` (Status, Tokens, Kosten und etwaige Fehler), `runId`, `conversationId`, `messageId`, alle gesehenen `events` und `timedOut`. Jede Nachricht trägt einen `Idempotency-Key`, sodass eine Wiederholung sie nie doppelt sendet.

Die Antwort ausgeben, während sie geschrieben wird:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Einen Durchlauf verfolgen

`watchRun` verfolgt einen Durchlauf, den du auf anderem Weg gestartet hast, zum Beispiel über `POST /v1/conversations/{id}/messages`, eine Routine oder eine andere App:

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

- **Erst nachholen.** Du bekommst alles, was schon passiert ist, und danach Live-Ereignisse, sobald sie kommen.
- **Geordnet und einmalig.** Ereignisse kommen nach `seq`, ohne Wiederholungen.
- **Neu verbinden.** Bricht der Stream ab, verbindet er sich mit Backoff neu (250 ms, verdoppelt bis 8 Sekunden) und macht nach dem letzten Ereignis weiter. Nach 8 Fehlschlägen in Folge (`maxRetries`) wirft er einen Fehler. Client-Fehler wie 404 `run_not_found` werfen sofort.
- **Endet mit dem Durchlauf.** Die Schleife endet nach `run.completed`, `run.failed` oder `run.cancelled`.

`switch (e.type)` grenzt `e.payload` auf die Felder dieses Ereignisses ein. Ein neuerer Server kann Ereignistypen senden, die diese Version nicht aufführt; ignoriere, was du nicht kennst. Um später weiterzumachen, übergib die letzte verarbeitete `seq` als `afterSeq`. Die [Seite zur HTTP-API](/develop/api#event-types) beschreibt jeden Typ.

## Freigaben

Braucht der Bot die Freigabe einer Person für einen Schritt, wartet der Durchlauf auf ein `approval.requested`-Ereignis. Gib `ask` eine `onApproval`-Funktion, und es antwortet für dich:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Gib `{ decision: "approved", alwaysAllow: true }` zurück, damit für dieses Tool bei diesem Bot nicht mehr gefragt wird. Eine Ablehnung lässt nur diesen Schritt scheitern. Ohne `onApproval` kehrt `ask` zurück, sobald der Durchlauf wartet, mit der Anfrage in `pendingApproval`; entscheide später mit `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Alles Wartende listest du mit `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })` auf. Siehe [Autonomie und Freigaben](/guide/autonomy).

## Einen Durchlauf abbrechen

```ts
await casama.cancelRun(runId);
```

Der Durchlauf stoppt innerhalb von etwa zwei Sekunden, und `watchRun` endet mit `run.cancelled`.

## Websites und Domains

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Außerdem `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` und `domains.search` (Namen und Preise; gekauft wird in der App). Siehe [Websites und Domains](/guide/sites-and-domains).

## Pakete

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Außerdem `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (Bots bleiben, außer bei `{ deleteBots: true }`), `packs.export` und `packs.share`. Siehe [Pakete](/develop/packs).

## Fehler

Helfer (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) werfen `CasamaError`, gebaut aus den [Problem Details](/develop/api#errors) der API. Prüfe auf `code`, der stabil ist:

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

| Feld | Bedeutung |
| --- | --- |
| `status` | Der HTTP-Status |
| `code` | Stabiler Code, etwa `bot_not_found` oder `rate_limited`. `http_502` und Ähnliches, wenn die Antwort keine Problem Details war (die Fehlerseite eines Proxys). |
| `detail`, `title` | Sätze für Menschen |
| `errors` | Bei `validation_failed`: ein Eintrag pro fehlerhaftem Feld |
| `retryAfter` | Bei 429: Sekunden bis zum nächsten Versuch |
| `requestId` | Die `x-request-id`; gib sie an, wenn du ein Problem meldest |

Rohe Aufrufe werfen bei API-Fehlern nicht; sie geben `error` zurück. Verpacke einen in `casama.unwrap`, um `data` oder einen geworfenen `CasamaError` zu bekommen:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Rohe typisierte Aufrufe

Alles andere in der [API-Referenz](/api/) ist ein roher Aufruf: `GET`, `POST`, `PUT`, `PATCH` und `DELETE`, wobei Pfadparameter und Body gegen das Schema geprüft werden.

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

Die Schema-Typen werden ebenfalls exportiert, für deine eigenen Funktionen:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` ist der zugrunde liegende openapi-fetch-Client, für Middleware wie Logging oder Wiederholungen: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Siehe auch

- [HTTP-API](/develop/api): Authentifizierung, Fehler und das Ereignisprotokoll
- [API-Referenz](/api/): jeder Endpunkt, hier jeweils ein roher Aufruf
- [Dart SDK](/develop/sdk): dasselbe für Dart und Flutter
- [Gehostetes MCP](/guide/mcp): Bots ohne Code aus KI-Apps nutzen
