# Client TypeScript

`@casama/client` est la bibliothèque TypeScript et JavaScript de Casama. Elle vous donne un client typé pour toute l'[API HTTP](/develop/api), plus des utilitaires pour interroger un bot et attendre sa réponse, suivre une exécution en direct et traiter les approbations. Votre éditeur complète chaque chemin, paramètre et champ, et le compilateur les vérifie.

Les types sont générés à partir du document OpenAPI de l'API, et les requêtes passent par [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), une fine couche typée au-dessus de `fetch`. Il fonctionne partout où `fetch` fonctionne : Node 20 ou ultérieur, Bun, Deno, les navigateurs et les runtimes edge.

## Installation

```sh
npm i @casama/client
```

Gardez la version du client alignée sur l'`api_version` de votre serveur (fournie par `GET /v1/config`) : il est généré à partir des routes de cette version du serveur.

## Connexion

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` vaut par défaut Casama Cloud, `https://api.casama.ai`.

| Option | Ce qu'elle fait |
| --- | --- |
| `apiUrl` | L'adresse de l'API du serveur |
| `token` | Un jeton d'accès fixe, envoyé comme `Authorization: Bearer` |
| `getToken` | Une fonction appelée avant chaque requête pour obtenir le jeton actuel. Utilisez-la quand les jetons sont actualisés. |
| `fetch` | Votre propre `fetch`, pour les tests, les proxys ou les nouvelles tentatives |
| `headers` | Des en-têtes supplémentaires sur chaque requête |

## Se connecter

L'API accepte un jeton de connexion Casama : le jeton d'accès du serveur Supabase Auth indiqué dans `GET /v1/config` (voir [Authentification](/develop/api#authentication)). Le plus simple pour en obtenir un et le garder à jour est `@supabase/supabase-js` :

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

Supabase actualise la session pour vous, et `getToken` transmet au client le jeton actuel à chaque requête. Pour un script rapide, `token` avec un jeton copié suffit ; il dure environ une heure.

Les clés API d'espace de travail (`ksk_...`) ne fonctionnent pas sur l'API HTTP. Elles servent à l'[endpoint MCP hébergé](/guide/mcp) et aux appels [agent à agent](/develop/a2a).

## Lister les espaces de travail et les bots

Les appels bruts désignent le chemin tel qu'il figure dans la [référence de l'API](/api/). Ils renvoient `{ data, error, response }` :

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Interroger un bot

`ask` démarre une conversation (ou en poursuit une), envoie votre message, attend la fin de l'exécution et renvoie la réponse :

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Option | Ce qu'elle fait |
| --- | --- |
| `conversationId` | Poursuivre cette conversation. Sans elle, `ask` en démarre une nouvelle. |
| `title` | Le titre de la nouvelle conversation |
| `timeoutMs` | Arrêter d'attendre après ce délai (10 minutes par défaut) et renvoyer ce qui est arrivé, avec `timedOut: true` |
| `onEvent` | Appelée pour chaque événement à son arrivée, par exemple pour afficher la réponse en direct |
| `onApproval` | Appelée quand le bot demande une approbation (voir [ci-dessous](#approvals)) |
| `message` | Des champs de message supplémentaires, comme `attachments` ou `skills` |
| `transport` | `sse` (par défaut) suit l'exécution en flux ; `poll` demande les nouveaux événements toutes les `pollIntervalMs` |
| `signal` | Un `AbortSignal` pour abandonner plus tôt |

Le résultat contient `text` (le texte des messages terminés du bot), `run` (état, jetons, coût et éventuelle erreur), `runId`, `conversationId`, `messageId`, tous les `events` reçus et `timedOut`. Chaque message porte une `Idempotency-Key` : une nouvelle tentative ne l'envoie donc jamais deux fois.

Afficher la réponse à mesure qu'elle s'écrit :

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Suivre une exécution

`watchRun` suit une exécution lancée autrement, par exemple via `POST /v1/conversations/{id}/messages`, une routine ou une autre app :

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

- **D'abord le rattrapage.** Vous recevez tout ce qui s'est déjà passé, puis les événements en direct à mesure qu'ils arrivent.
- **Dans l'ordre, une seule fois.** Les événements arrivent dans l'ordre de `seq`, sans répétition.
- **Reconnexion.** Si le flux tombe, il se reconnecte avec un backoff (250 ms, doublé jusqu'à 8 secondes) et reprend après le dernier événement. Après 8 échecs consécutifs (`maxRetries`), il lève une erreur. Les erreurs client, comme 404 `run_not_found`, sont levées immédiatement.
- **Se termine avec l'exécution.** La boucle se termine après `run.completed`, `run.failed` ou `run.cancelled`.

`switch (e.type)` restreint `e.payload` aux champs de cet événement. Un serveur plus récent peut envoyer des types d'événements que cette version ne liste pas ; ignorez ce que vous ne connaissez pas. Pour reprendre plus tard, passez le dernier `seq` traité dans `afterSeq`. La [page de l'API HTTP](/develop/api#event-types) décrit chaque type.

## Approbations

Quand le bot a besoin qu'une personne approuve une étape, l'exécution attend sur un événement `approval.requested`. Donnez une fonction `onApproval` à `ask` et elle répond pour vous :

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Renvoyez `{ decision: "approved", alwaysAllow: true }` pour ne plus demander pour cet outil sur ce bot. Un refus ne fait échouer que cette étape. Sans `onApproval`, `ask` rend la main dès que l'exécution attend, avec la demande dans `pendingApproval` ; traitez-la plus tard avec `decideApproval` :

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Listez tout ce qui attend avec `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. Voir [Autonomie et approbations](/guide/autonomy).

## Annuler une exécution

```ts
await casama.cancelRun(runId);
```

L'exécution s'arrête en deux secondes environ et `watchRun` se termine par `run.cancelled`.

## Sites et noms de domaine

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Également `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` et `domains.search` (noms et prix ; l'achat se fait dans l'app). Voir [Sites et noms de domaine](/guide/sites-and-domains).

## Packs

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Également `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (les bots restent, sauf avec `{ deleteBots: true }`), `packs.export` et `packs.share`. Voir [Packs](/develop/packs).

## Erreurs

Les utilitaires (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) lèvent une `CasamaError`, construite à partir des [problem details](/develop/api#errors) de l'API. Basez-vous sur `code`, qui est stable :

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

| Champ | Signification |
| --- | --- |
| `status` | Le statut HTTP |
| `code` | Code stable, comme `bot_not_found` ou `rate_limited`. `http_502` et similaires quand la réponse n'était pas au format problem details (la page d'erreur d'un proxy). |
| `detail`, `title` | Des phrases destinées aux personnes |
| `errors` | Pour `validation_failed` : une entrée par champ incorrect |
| `retryAfter` | Pour 429 : le nombre de secondes à attendre |
| `requestId` | Le `x-request-id` ; indiquez-le quand vous signalez un problème |

Les appels bruts ne lèvent pas d'erreur pour les erreurs de l'API ; ils renvoient `error`. Enveloppez-en un dans `casama.unwrap` pour obtenir `data` ou une `CasamaError` levée :

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Appels typés bruts

Tout le reste de la [référence de l'API](/api/) passe par des appels bruts : `GET`, `POST`, `PUT`, `PATCH` et `DELETE`, avec les paramètres du chemin et le corps vérifiés par rapport au schéma.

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

Les types des schémas sont aussi exportés, pour vos propres fonctions :

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` est le client openapi-fetch sous-jacent, pour les middlewares comme les logs ou les nouvelles tentatives : `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Voir aussi

- [API HTTP](/develop/api) : authentification, erreurs et protocole d'événements
- [Référence de l'API](/api/) : tous les endpoints, chacun étant ici un appel brut
- [SDK Dart](/develop/sdk) : la même chose pour Dart et Flutter
- [MCP hébergé](/guide/mcp) : utiliser des bots depuis des apps d'IA sans code
