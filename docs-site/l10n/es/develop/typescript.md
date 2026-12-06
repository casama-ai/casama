# Cliente de TypeScript

`@casama/client` es la biblioteca de TypeScript y JavaScript para Casama. Te da un cliente tipado para toda la [API HTTP](/develop/api), además de utilidades para preguntarle algo a un bot y esperar su respuesta, seguir una ejecución en vivo y decidir aprobaciones. Tu editor completa cada ruta, parámetro y campo, y el compilador los comprueba.

Los tipos se generan a partir del documento OpenAPI de la API, y las solicitudes pasan por [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), una capa tipada ligera sobre `fetch`. Funciona en cualquier lugar donde funcione `fetch`: Node 20 o posterior, Bun, Deno, navegadores y runtimes de edge.

## Instalar

```sh
npm i @casama/client
```

Mantén la versión del cliente alineada con la `api_version` de tu servidor (de `GET /v1/config`): se genera a partir de las rutas de esa versión del servidor.

## Conectar

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` es Casama Cloud por defecto, `https://api.casama.ai`.

| Opción | Qué hace |
| --- | --- |
| `apiUrl` | La dirección de la API del servidor |
| `token` | Un token de acceso fijo, enviado como `Authorization: Bearer` |
| `getToken` | Una función que se llama antes de cada solicitud para obtener el token actual. Úsala cuando los tokens se actualizan. |
| `fetch` | Tu propio `fetch`, para pruebas, proxies o reintentos |
| `headers` | Encabezados adicionales en cada solicitud |

## Iniciar sesión

La API acepta un token de inicio de sesión de Casama: el token de acceso del servidor de Supabase Auth indicado en `GET /v1/config` (consulta [Autenticación](/develop/api#authentication)). La forma más fácil de obtener uno y mantenerlo al día es `@supabase/supabase-js`:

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

Supabase actualiza la sesión por ti, y `getToken` le pasa al cliente el token actual en cada solicitud. Para un script rápido, basta con `token` y un token que hayas copiado; dura aproximadamente una hora.

Las claves de API del espacio de trabajo (`ksk_...`) no funcionan en la API HTTP. Son para el [endpoint MCP alojado](/guide/mcp) y para las llamadas [de agente a agente](/develop/a2a).

## Listar espacios de trabajo y bots

Las llamadas directas indican la ruta tal como aparece en la [referencia de la API](/api/). Devuelven `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Preguntar a un bot

`ask` inicia una conversación (o continúa una), envía tu mensaje, espera a que termine la ejecución y devuelve la respuesta:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Opción | Qué hace |
| --- | --- |
| `conversationId` | Continuar esta conversación. Sin él, `ask` inicia una nueva. |
| `title` | El título de la conversación nueva |
| `timeoutMs` | Dejar de esperar después de este tiempo (10 minutos por defecto) y devolver lo que llegó, con `timedOut: true` |
| `onEvent` | Se llama con cada evento a medida que llega, por ejemplo para imprimir la respuesta en vivo |
| `onApproval` | Se llama cuando el bot pide una aprobación (consulta [abajo](#approvals)) |
| `message` | Campos adicionales del mensaje, como `attachments` o `skills` |
| `transport` | `sse` (predeterminado) recibe la ejecución en streaming; `poll` pide eventos nuevos cada `pollIntervalMs` |
| `signal` | Un `AbortSignal` para rendirse antes |

El resultado tiene `text` (el texto de los mensajes terminados del bot), `run` (estado, tokens, costo y cualquier error), `runId`, `conversationId`, `messageId`, todos los `events` que vio y `timedOut`. Cada mensaje lleva un `Idempotency-Key`, así que un reintento nunca lo envía dos veces.

Imprime la respuesta mientras se escribe:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Seguir una ejecución

`watchRun` sigue una ejecución que iniciaste de otra forma, por ejemplo con `POST /v1/conversations/{id}/messages`, una rutina u otra app:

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

- **Primero se pone al día.** Recibes todo lo que ya pasó y luego los eventos en vivo a medida que llegan.
- **En orden y una sola vez.** Los eventos llegan por `seq`, sin repeticiones.
- **Se reconecta.** Si el flujo se cae, se reconecta con reintentos espaciados (250 ms, duplicando hasta 8 segundos) y continúa después del último evento. Tras 8 fallos seguidos (`maxRetries`), lanza un error. Los errores del cliente, como 404 `run_not_found`, se lanzan de inmediato.
- **Termina con la ejecución.** El bucle termina después de `run.completed`, `run.failed` o `run.cancelled`.

`switch (e.type)` acota `e.payload` a los campos de ese evento. Un servidor más reciente puede enviar tipos de evento que esta versión no lista; ignora los que no conozcas. Para seguir más tarde, pasa como `afterSeq` el último `seq` que manejaste. La [página de la API HTTP](/develop/api#event-types) describe cada tipo.

## Aprobaciones

Cuando el bot necesita que una persona apruebe un paso, la ejecución espera en un evento `approval.requested`. Dale a `ask` una función `onApproval` y responderá por ti:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Devuelve `{ decision: "approved", alwaysAllow: true }` para dejar de preguntar por esa herramienta en ese bot. Rechazar hace fallar solo ese paso. Sin `onApproval`, `ask` devuelve el control en cuanto la ejecución se pone a esperar, con la solicitud en `pendingApproval`; decídela después con `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Lista todo lo pendiente con `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. Consulta [Autonomía y aprobaciones](/guide/autonomy).

## Cancelar una ejecución

```ts
await casama.cancelRun(runId);
```

La ejecución se detiene en unos dos segundos y `watchRun` termina con `run.cancelled`.

## Sitios y dominios

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

También `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` y `domains.search` (nombres y precios; la compra se hace en la app). Consulta [Sitios y dominios](/guide/sites-and-domains).

## Paquetes

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

También `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (los bots se quedan salvo con `{ deleteBots: true }`), `packs.export` y `packs.share`. Consulta [Paquetes](/develop/packs).

## Errores

Las utilidades (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) lanzan `CasamaError`, construido a partir de los [detalles de problema](/develop/api#errors) de la API. Compara con `code`, que es estable:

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

| Campo | Significado |
| --- | --- |
| `status` | El estado HTTP |
| `code` | Código estable, como `bot_not_found` o `rate_limited`. `http_502` y similares cuando la respuesta no era un detalle de problema (la página de error de un proxy). |
| `detail`, `title` | Frases para personas |
| `errors` | Para `validation_failed`: una entrada por cada campo incorrecto |
| `retryAfter` | Para 429: segundos que esperar |
| `requestId` | El `x-request-id`; inclúyelo cuando reportes un problema |

Las llamadas directas no lanzan errores de la API; devuelven `error`. Envuelve una en `casama.unwrap` para obtener `data` o que se lance un `CasamaError`:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Llamadas tipadas directas

Todo lo demás de la [referencia de la API](/api/) es una llamada directa: `GET`, `POST`, `PUT`, `PATCH` y `DELETE`, con los parámetros de la ruta y el cuerpo comprobados contra el esquema.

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

Los tipos del esquema también se exportan, para tus propias funciones:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` es el cliente de openapi-fetch subyacente, para middleware como registros o reintentos: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Relacionado

- [API HTTP](/develop/api): autenticación, errores y el protocolo de eventos
- [Referencia de la API](/api/): todos los endpoints, cada uno es aquí una llamada directa
- [SDK de Dart](/develop/sdk): lo mismo para Dart y Flutter
- [MCP alojado](/guide/mcp): usa bots desde apps de IA sin código
