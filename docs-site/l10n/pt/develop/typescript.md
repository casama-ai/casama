# Cliente TypeScript

`@casama/client` é a biblioteca TypeScript e JavaScript do Casama. Ela oferece um cliente tipado para toda a [API HTTP](/develop/api), além de auxiliares para perguntar algo a um bot e esperar a resposta, acompanhar uma execução ao vivo e decidir aprovações. Seu editor completa cada caminho, parâmetro e campo, e o compilador os verifica.

Os tipos são gerados a partir do documento OpenAPI da API, e as requisições passam pelo [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), uma camada tipada e fina sobre o `fetch`. Ele roda em qualquer lugar onde o `fetch` roda: Node 20 ou mais recente, Bun, Deno, navegadores e runtimes de edge.

## Instalação

```sh
npm i @casama/client
```

Mantenha a versão do cliente alinhada com o `api_version` do seu servidor (de `GET /v1/config`): ele é gerado a partir das rotas dessa versão do servidor.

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

`apiUrl` tem como padrão o Casama Cloud, `https://api.casama.ai`.

| Opção | O que faz |
| --- | --- |
| `apiUrl` | O endereço da API do servidor |
| `token` | Um token de acesso fixo, enviado como `Authorization: Bearer` |
| `getToken` | Uma função chamada antes de cada requisição para obter o token atual. Use-a quando os tokens forem renovados. |
| `fetch` | Seu próprio `fetch`, para testes, proxies ou novas tentativas |
| `headers` | Cabeçalhos extras em toda requisição |

## Entrar

A API aceita um token de login do Casama: o token de acesso do servidor Supabase Auth indicado em `GET /v1/config` (veja [Autenticação](/develop/api#authentication)). O jeito mais fácil de obter um e mantê-lo válido é o `@supabase/supabase-js`:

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

O Supabase renova a sessão para você, e `getToken` entrega ao cliente o token atual a cada requisição. Para um script rápido, basta `token` com um token que você copiou; ele dura cerca de uma hora.

As chaves de API do espaço de trabalho (`ksk_...`) não funcionam na API HTTP. Elas servem para o [endpoint MCP hospedado](/guide/mcp) e para chamadas [agent-to-agent](/develop/a2a).

## Listar espaços de trabalho e bots

As chamadas diretas indicam o caminho como ele aparece na [referência da API](/api/). Elas retornam `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Perguntar a um bot

`ask` começa uma conversa (ou continua uma), envia sua mensagem, espera a execução terminar e retorna a resposta:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Opção | O que faz |
| --- | --- |
| `conversationId` | Continua esta conversa. Sem ele, `ask` começa uma nova. |
| `title` | O título da nova conversa |
| `timeoutMs` | Para de esperar depois desse tempo (padrão 10 minutos) e retorna o que chegou, com `timedOut: true` |
| `onEvent` | Chamada para cada evento conforme ele chega, por exemplo para imprimir a resposta ao vivo |
| `onApproval` | Chamada quando o bot pede aprovação (veja [abaixo](#approvals)) |
| `message` | Campos extras da mensagem, como `attachments` ou `skills` |
| `transport` | `sse` (padrão) acompanha a execução em streaming; `poll` pede novos eventos a cada `pollIntervalMs` |
| `signal` | Um `AbortSignal` para desistir antes |

O resultado tem `text` (o texto das mensagens concluídas do bot), `run` (status, tokens, custo e eventuais erros), `runId`, `conversationId`, `messageId`, todos os `events` que ele viu e `timedOut`. Cada mensagem leva uma `Idempotency-Key`, então uma nova tentativa nunca a envia duas vezes.

Imprima a resposta enquanto ela é escrita:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Acompanhar uma execução

`watchRun` acompanha uma execução que você iniciou de outra forma, por exemplo com `POST /v1/conversations/{id}/messages`, uma rotina ou outro app:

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

- **Primeiro, recupera o atraso.** Você recebe tudo o que já aconteceu e depois os eventos ao vivo conforme chegam.
- **Em ordem, uma vez só.** Os eventos chegam pelo `seq`, sem repetições.
- **Reconecta.** Se o stream cair, ele reconecta com backoff (250 ms, dobrando até 8 segundos) e continua depois do último evento. Depois de 8 falhas seguidas (`maxRetries`), ele lança um erro. Erros do cliente, como 404 `run_not_found`, são lançados na hora.
- **Termina com a execução.** O loop termina depois de `run.completed`, `run.failed` ou `run.cancelled`.

`switch (e.type)` restringe `e.payload` aos campos daquele evento. Um servidor mais novo pode enviar tipos de evento que esta versão não lista; ignore o que você não conhece. Para continuar depois, passe o último `seq` que você tratou como `afterSeq`. A [página da API HTTP](/develop/api#event-types) descreve cada tipo.

## Aprovações

Quando o bot precisa que uma pessoa aprove uma etapa, a execução espera em um evento `approval.requested`. Dê ao `ask` uma função `onApproval` e ele responde por você:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Retorne `{ decision: "approved", alwaysAllow: true }` para não perguntar mais sobre essa ferramenta nesse bot. Recusar faz falhar só aquela etapa. Sem `onApproval`, o `ask` retorna assim que a execução começa a esperar, com o pedido em `pendingApproval`; decida depois com `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Liste tudo o que está esperando com `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. Veja [Autonomia e aprovações](/guide/autonomy).

## Cancelar uma execução

```ts
await casama.cancelRun(runId);
```

A execução para em cerca de dois segundos, e o `watchRun` termina com `run.cancelled`.

## Sites e domínios

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Também há `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` e `domains.search` (nomes e preços; a compra acontece no app). Veja [Sites e domínios](/guide/sites-and-domains).

## Pacotes

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Também há `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (os bots ficam, a menos que você passe `{ deleteBots: true }`), `packs.export` e `packs.share`. Veja [Pacotes](/develop/packs).

## Erros

Os auxiliares (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) lançam `CasamaError`, montado a partir dos [problem details](/develop/api#errors) da API. Compare pelo `code`, que é estável:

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
| `status` | O status HTTP |
| `code` | Código estável, como `bot_not_found` ou `rate_limited`. `http_502` e similares quando a resposta não era problem details (a página de erro de um proxy). |
| `detail`, `title` | Frases para pessoas |
| `errors` | Para `validation_failed`: uma entrada por campo inválido |
| `retryAfter` | Para 429: segundos de espera |
| `requestId` | O `x-request-id`; inclua-o quando relatar um problema |

As chamadas diretas não lançam exceções para erros da API; elas retornam `error`. Envolva uma em `casama.unwrap` para receber `data` ou um `CasamaError` lançado:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Chamadas diretas tipadas

Todo o resto da [referência da API](/api/) é uma chamada direta: `GET`, `POST`, `PUT`, `PATCH` e `DELETE`, com os parâmetros do caminho e o corpo verificados contra o schema.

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

Os tipos do schema também são exportados, para as suas próprias funções:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` é o cliente openapi-fetch por baixo, para middleware como logs ou novas tentativas: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Relacionados

- [API HTTP](/develop/api): autenticação, erros e o protocolo de eventos
- [Referência da API](/api/): todos os endpoints, cada um uma chamada direta aqui
- [SDK Dart](/develop/sdk): o mesmo para Dart e Flutter
- [MCP hospedado](/guide/mcp): usar bots a partir de apps de IA, sem código
