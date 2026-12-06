# API HTTP

Tudo o que os apps do Casama fazem passa por uma única API HTTP, e você também pode chamá-la: de um script de shell, de um serviço de backend ou do seu próprio app. Esta página cobre o que toda requisição tem em comum (autenticação, erros, limites de taxa, idempotência) e como acompanhar o trabalho de um bot ao vivo. Para cada endpoint e schema, veja a [referência da API](/api/).

As rotas são definidas uma única vez, como schemas Zod em `packages/contracts`, e o documento OpenAPI é gerado a partir delas. Assim, a referência, o cliente Dart e o servidor não têm como se desencontrar.

## URL base e versionamento

Use o endereço da API do seu servidor, por exemplo `https://casama.example.com`. Todas as rotas ficam em `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Caminho | O que é |
| --- | --- |
| `/v1/...` | A API |
| `/openapi.json` | O documento OpenAPI 3.1 deste servidor |
| `/docs` | Uma referência interativa gerada a partir desse documento |
| `/healthz` | `{"status":"ok"}` enquanto o processo estiver no ar |
| `/readyz` | 200 quando o banco de dados e as outras dependências respondem, 503 quando não respondem |

O prefixo `/v1` só muda em alterações incompatíveis. Dentro de `/v1`, novos campos, endpoints e tipos de evento podem aparecer a qualquer momento, então ignore os campos que você não conhece. A versão do servidor está em `api_version` de `GET /v1/config` e em `info.version` de `/openapi.json`.

## Configuração pública

`GET /v1/config` não exige login. Ele informa a um cliente tudo o que ele precisa além do endereço da API:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| Campo | Significado |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Onde e como entrar (veja abaixo) |
| `billing_enabled` | Se planos e paywalls valem neste servidor |
| `default_models` | O id do modelo padrão de cada provedor de modelos |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` ou `max` |
| `signup_proofs` | As provas que uma conta nova precisa apresentar, se houver: `app_check`, `pow` |
| `chatgpt_sign_in` | Se as pessoas podem conectar um plano do ChatGPT aqui |
| `wallpapers_enabled` | Se a busca de fotos para papel de parede está disponível |
| `trace_url_template` | Onde o trace de uma execução abre, com `{trace_id}` no meio, ou `null` |
| `server_voice` | Recursos de voz que as chaves do próprio servidor cobrem: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Os client ids do Google que o Auth aceita, para a tela de login do próprio Google nos apps |
| `sign_in_codes` | Se este servidor gera códigos de login por escaneamento (veja abaixo) |
| `signups_open` | `false` quando não é possível criar contas novas aqui, então o cliente deve oferecer só o login |
| `signups_by_invitation` | Se contas novas são só para endereços de e-mail que alguém deste servidor convidou. Também é `true` enquanto o bloqueio de cadastro do Casama Cloud estiver ativo |
| `signup_gate` | Só enquanto o bloqueio do Casama Cloud estiver ativo: `{ "mode": "invite_only", "waitlist_url": "…" }`. Ausente nos outros casos |

Os campos depois de `default_reasoning_effort` são opcionais e podem faltar em alguns servidores.

## Autenticação

A API aceita um **token de acesso do Supabase** (um JWT) como bearer token:

```http
Authorization: Bearer eyJhbGciOi...
```

Você obtém um entrando no servidor Supabase Auth indicado em `/v1/config`. O Casama não tem um endpoint de login próprio; ele verifica a assinatura do token e exige `aud=authenticated` e `role=authenticated`.

### Entrar com e-mail e senha

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

A resposta traz `access_token`, `refresh_token` e `expires_in` (em segundos). Envie o token de acesso para o Casama. Antes que ele expire, troque o refresh token por um novo par:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Estes são endpoints padrão do Supabase Auth, então qualquer biblioteca cliente do Supabase também funciona. O [SDK Dart](/develop/sdk) e a [CLI](/develop/cli) cuidam do login e da renovação para você, incluindo códigos de link mágico e login em duas etapas.

::: tip Login em duas etapas
Um espaço de trabalho pode exigir login em duas etapas de proprietários e administradores. Um token de um login só com senha continua funcionando para todo o resto, mas as ações de administração nesse espaço de trabalho respondem 403 com o código `mfa_required` até você verificar um segundo fator (uma sessão `aal2`).
:::

### E as chaves de API do espaço de trabalho?

As chaves de API do espaço de trabalho (`ksk_...`, criadas por administradores nas configurações do espaço de trabalho) não funcionam em `/v1`. Elas servem para o [endpoint MCP hospedado](/guide/mcp) e para chamadas [agent-to-agent](/develop/a2a). Para scripts que chamam a API REST, entre como uma pessoa (uma conta dedicada funciona bem) e renove o token como mostrado acima.

### Endpoints sem token

Alguns endpoints não precisam de bearer token:

- `GET /v1/config`, `GET /v1/app-config` (as [configurações remotas do app](/self-hosting/operations#remote-app-settings) definidas pelo proprietário) e `GET /v1/signup/challenge`
- `GET /v1/join/preview` e `GET /v1/referral/preview`, que mostram o que um convite abre antes de você entrar
- as [rotas da lista de espera](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, que troca um código de login escaneado por um token de login de uso único
- `/healthz` e `/readyz`
- os [webhooks](/develop/webhooks) de entrada em `/hooks/`, que verificam uma assinatura em vez disso

Dois endpoints WebSocket levam os próprios tokens em vez de um bearer token: a visualização ao vivo de um computador (`GET /v1/computers/{id}/stream`, com o token de `POST /v1/computers/{id}/stream-session`) e a conexão de computador do app desktop (`GET /v1/local-computer/connect`).

### Conectar outro dispositivo com um código

Quando `sign_in_codes` é `true` em `/v1/config`, um cliente conectado pode gerar um código de uso único com `POST /v1/auth/pairing-codes` e exibi-lo como QR code. O outro dispositivo envia o código escaneado para `POST /v1/auth/pairing-codes/redeem` e recebe de volta um token de login de uso único. Os apps usam isso para conectar um celular a um servidor acessado pelo [Casama Link](/guide/casama-link).

## A lista de espera (Casama Cloud)

O Casama Cloud pode aceitar contas novas só por convite. As rotas abaixo só existem lá. Um servidor sem lista de espera, como um auto-hospedado, responde a todas elas com 404 `waitlist_off`. Enquanto o bloqueio estiver ativo, `GET /v1/config` traz `signup_gate` e `signups_by_invitation: true`.

Sem login. As duas primeiras exigem um desafio de cadastro resolvido (veja `GET /v1/signup/challenge`):

| Rota | O que faz | Erros |
| --- | --- | --- |
| `POST /v1/waitlist` | Adiciona um endereço de e-mail à lista de espera. Não envia e-mail. Responde igual para qualquer endereço | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Resgata um código de convite para um endereço de e-mail, que depois pode se cadastrar com qualquer forma de login. Aceita `email` ou, no lugar dele, um ID token da Apple ou do Google (abaixo) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503 quando as chaves da Apple ou do Google não podem ser obtidas |
| `GET /v1/invites/preview?code=` | Diz o que é um código de convite e se ainda sobra algum convite nele | 404, 429 |
| `POST /v1/waitlist/leave` | Tira um endereço da lista de espera, com o token do e-mail “Você entrou” dele | 400, 404, 429 |

Um código é o código de 6 caracteres de um membro, um código de campanha, o código de uso único de um e-mail “Você entrou” (`XXXX-XXXX`, vale para mais um endereço) ou um link de convite. `kind` na resposta é `personal`, `campaign` ou `one_time`.

**Com um ID token.** Para Iniciar sessão com a Apple e a tela de login do próprio Google, envie o ID token em vez de `email`, e o endereço que está nele é liberado. É assim que um endereço do “Ocultar Meu E-mail” da Apple recebe um convite. Depois, entre com o mesmo token.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

O servidor verifica a assinatura do token com as chaves publicadas da Apple ou do Google, o emissor, a validade e o público (um dos client ids que o Auth aceita: `APPLE_SIGNIN_APP_ID` e `APPLE_SIGNIN_SERVICES_ID` para a Apple, `GOOGLE_AUTH_CLIENT_ID` para o Google). Quando o token traz uma claim `nonce`, envie o nonce bruto como `token_nonce`: a claim precisa ser o SHA-256 dele em hex, como o Auth verifica. Um endereço do Google precisa estar verificado.

**No cadastro.** Um cadastro pode levar o código nos metadados do usuário, e o hook de cadastro o resgata na hora para o endereço do cadastro, da mesma forma. Com supabase-js ou supabase_flutter, isso é `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Um código esgotado coloca o endereço na lista de espera, e o cadastro é recusado com a frase de sempre. Um cadastro por e-mail ainda precisa do seu `signup_proof`, e a prova é verificada antes de o código ser usado.

Só para proprietários da instância:

| Rota | O que faz | Erros |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Números, o bloqueio, o último dia do lote diário (`stats.last_batch`) e uma página de entradas | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Libera as entradas escolhidas, ou as próximas N. Elas são liberadas conforme os e-mails “Você entrou” saem, nunca mais do que o número do dia | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Libera endereços manualmente | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Remove uma entrada. Um endereço removido não pode mais se cadastrar | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Lê o bloqueio de cadastro | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Ativa ou desativa o bloqueio e define o horário de abertura e os números. Os campos omitidos mantêm o valor. Entra em vigor em até 15 segundos | 400, 401, 403, 404 |

**O lote diário.** Com `daily_admit` acima de 0, uma vez por dia a partir de `batch_hour_utc` (UTC, padrão 15), o worker escolhe até `daily_admit` pessoas da lista de espera, nunca mais do que cabe nos e-mails “Você entrou” do dia (`daily_emails_max`). Ele pula o dia e envia uma notificação aos proprietários da instância quando o dia anterior foi movimentado: os computadores usaram, no pico, 7/9 da memória reservada para eles (`COMPUTER_HOST_MEMORY_GB`), ou o gasto com modelos na chave do Casama passou de 60% de `OPENROUTER_DAILY_CAP_USD` (padrão 50). Os proprietários ainda podem liberar pessoas manualmente. | `GET /v1/admin/invite-campaigns` | Lista os códigos de convite de campanha | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Cria um código de campanha com um total | 400 `bad_code`, 401, 403, 404, 409 quando o código já existe | | `PATCH /v1/admin/invite-campaigns/{code}` | Muda o total, as datas ou o nome de um código, ou o desativa | 400, 401, 403, 404 |

## Erros

Os erros usam problem details da [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), com o content type `application/problem+json` e um `code` estável que você pode comparar:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| Campo | Significado |
| --- | --- |
| `code` | Estável e legível por máquina. Compare por ele, não por `title` nem por `detail`. |
| `status` | O status HTTP, repetido |
| `title` | O nome padrão do status |
| `detail` | Uma frase para pessoas. Pode mudar. |
| `instance` | O caminho da requisição |
| `errors` | Para `validation_failed`: uma entrada por campo inválido, com o `path` dele em notação de pontos |

Códigos comuns:

| Status | Código | Quando |
| --- | --- | --- |
| 400 | `validation_failed` | O corpo, a query ou o caminho não corresponderam ao schema |
| 401 | `unauthorized` | Nenhum bearer token em uma rota que exige um |
| 401 | `invalid_token` | O token está malformado, expirou ou não é um token de usuário |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Um limite do plano foi atingido (só quando a cobrança está ativada) |
| 402 | `out_of_credits` | O espaço de trabalho está sem créditos, então um computador não vai ligar (só quando a cobrança está ativada) |
| 403 | `forbidden` | Você está conectado, mas não tem permissão para fazer isso |
| 403 | `mfa_required` | O espaço de trabalho exige login em duas etapas para isso |
| 403 | `email_unverified` | Confirme seu endereço de e-mail antes de ligar um computador |
| 403 | `workspace_suspended` | O proprietário da instância suspendeu este espaço de trabalho |
| 403 | `computer_forbidden` | Os arquivos de um computador pessoal são só do dono dele e dos bots que ele permitiu |
| 404 | `not_found` | Essa rota não existe |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | O item não existe ou você não pode vê-lo |
| 409 | `run_finished` | Você tentou cancelar uma execução que já terminou |
| 409 | `device_offline` | O app desktop de um computador pessoal não está conectado |
| 409 | `chat_private` | Um chat que contém dados pessoais de dispositivo não pode ser compartilhado publicamente |
| 422 | `idempotency_key_reused` | A `Idempotency-Key` foi usada em outra requisição |
| 429 | `rate_limited` | Requisições demais; veja `Retry-After` |
| 429 | `too_many_links` | O espaço de trabalho já criou o número diário de links públicos da Biblioteca |
| 500 | `internal_error` | Um bug no servidor. Tente de novo mais tarde; o servidor registrou o erro. |
| 503 | `computer_unavailable` | Não foi possível acessar o computador do bot (desligando, acordando ou reiniciando). Tente de novo daqui a pouco. |
| 503 | `capacity_full` | O servidor não tem espaço para ligar outro computador agora. Tente de novo em alguns minutos. |

Toda resposta traz um cabeçalho `x-request-id`. Envie seu próprio `x-request-id` para ligar uma requisição aos seus logs, e inclua-o quando relatar um problema.

## Limites de taxa

As requisições para `/v1/*` e `/hooks/*` têm um limite por minuto, por usuário conectado (ou por endereço IP do cliente quando não há token). O padrão é 120 requisições por minuto; quem hospeda o próprio servidor muda isso com `RATE_LIMIT_PER_MINUTE`.

Acima do limite, a API responde 429 com o código `rate_limited` e um cabeçalho `Retry-After` em segundos. Espere esse tempo e tente de novo.

A janela é um minuto fixo guardado na memória do processo da API, então um servidor que roda vários processos de API conta cada um separadamente. Os caminhos do [Casama Link](/guide/casama-link) em `/link/`, que os servidores auto-hospedados chamam, têm dez vezes o limite.

## Chaves de idempotência

Erros de rede acontecem. Para repetir um `POST`, `PUT`, `PATCH` ou `DELETE` sem executá-lo duas vezes, envie um cabeçalho `Idempotency-Key` com um valor que você gera uma vez por ação (um UUID funciona bem):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- A primeira resposta que não for um erro do servidor (status abaixo de 500) fica guardada, e uma nova tentativa com a mesma chave recebe de volta o mesmo status e o mesmo corpo, com o cabeçalho `idempotent-replayed: true`.
- As chaves pertencem ao usuário conectado e ficam guardadas por 24 horas.
- Reusar uma chave com outro método ou caminho responde 422 `idempotency_key_reused`.
- As chaves têm até 255 caracteres; uma mais longa responde 400 `validation_failed`. Requisições sem token e requisições `GET` ignoram o cabeçalho.

## Listas e paginação

A maioria dos endpoints de lista devolve tudo o que você pode ver em uma única resposta, dentro de um objeto:

```json
{ "items": [ { "id": "..." } ] }
```

Algumas listas são paginadas, cada uma do jeito que faz mais sentido para ela:

| Lista | Como paginar |
| --- | --- |
| Eventos de execução (`GET /v1/runs/{id}/events`) | Por número de sequência: `after_seq` e `limit` (veja [abaixo](#read-events-after-the-fact)) |
| A Biblioteca (`GET /v1/creations`) | Por cursor: devolva o `next_cursor` da resposta como `cursor` até ele ser `null` |
| As mensagens de um chat (`GET /v1/conversations/{id}/thread`) | Sem `limit`, o ramo inteiro. Com `limit` (até 500), as mensagens mais recentes; acrescente `before=<message id>` para a página anterior |

A [referência da API](/api/) lista os parâmetros de cada endpoint.

## Execuções e eventos ao vivo

Quando você envia uma mensagem, o bot inicia uma **execução**: uma unidade de trabalho, da leitura da sua mensagem até a resposta final. Cada passo de uma execução é um **evento**, guardado em ordem. Você pode lê-los depois ou acompanhá-los em streaming enquanto a execução trabalha.

### O envelope do evento

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| Campo | Significado |
| --- | --- |
| `v` | Versão do protocolo, atualmente `1` |
| `run_id`, `bot_id` | Qual execução, qual bot |
| `seq` | 1, 2, 3, ... por execução, sem lacunas |
| `ts` | Quando aconteceu |
| `type` | O tipo de evento |
| `payload` | Depende do `type` |

Ignore os tipos de evento que você não conhece: novos tipos são adicionados sem mudança de versão.

### Tipos de evento

Os que mais interessam à maioria dos clientes:

| Tipo | Payload | Significado |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | A execução começou |
| `message.delta` | `message_id`, `text` | Um pedaço da resposta do bot; acrescente o `text` |
| `message.completed` | `message_id`, `content` | A resposta está completa; `content` é a lista completa de partes |
| `tool.started` | `call_id`, `tool`, `args_redacted` | O bot começou a usar uma ferramenta |
| `tool.output` | `call_id`, `chunk` | Saída de uma ferramenta em andamento, como um comando de shell |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | A ferramenta terminou |
| `tool.failed` | `call_id`, `error_code`, `message` | A ferramenta falhou; normalmente a execução continua |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | O bot está esperando alguém aprovar uma etapa |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` ou `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Totais acumulados da execução |
| `notice` | `code`, `message` | Algo que a pessoa deve saber sobre a execução |
| `run.completed` | `final_message_id` | Terminou. O último evento. |
| `run.failed` | `error_code`, `message` | Falhou. O último evento. |
| `run.cancelled` | `cancelled_by` | Cancelada. O último evento. |

Outros que você pode ver: `secret.requested` e `secret.resolved` (o bot pediu um segredo), `takeover.requested` e `takeover.resolved` (o bot pediu que uma pessoa assumisse o controle do computador dele), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` e `subrun.completed` (trabalho passado a um auxiliar), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (um servidor no computador da pessoa precisa que ela entre), `mcp.question` e `mcp.question_resolved` (um servidor MCP conectado perguntou algo à pessoa; responda com `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (um cartão interativo no chat) e `screen.pointer` (onde, na tela do próprio computador, o bot está prestes a clicar ou digitar: `x` e `y` em uma imagem de `width` por `height`, enviado logo antes do passo, para desenhar um cursor sobre a tela). A [referência da API](/api/) traz cada payload como schema (`RunEvent`).

### Ler eventos depois

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (padrão 0) devolve os eventos com `seq` maior. `limit` vai de 1 a 1000 (padrão 500). Para paginar, chame de novo com `after_seq` igual ao último `seq` que você recebeu. `run_status` é o status da execução neste momento: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` ou `cancelled`.

### Acompanhar eventos ao vivo (SSE)

Envie `Accept: text/event-stream` para o mesmo endpoint para receber um stream de [server-sent events](https://html.spec.whatwg.org/multipage/server-sent-events.html):

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- O stream primeiro envia todos os eventos guardados depois de `after_seq` e, em seguida, os eventos ao vivo conforme acontecem.
- Cada `run_event` tem o `seq` do evento como `id` do SSE.
- Enquanto nada acontece, chega um evento `ping` a cada 15 segundos. Ignore-o.
- O servidor fecha o stream depois de `run.completed`, `run.failed` ou `run.cancelled`. Se a execução já tinha terminado, você recebe os eventos guardados e depois o stream fecha.

**Reconexão.** Se a conexão cair, reconecte com o cabeçalho `Last-Event-ID` igual ao último `seq` que você processou (ou `?after_seq=`). Você recebe exatamente os eventos que perdeu. Os eventos são guardados antes de serem enviados, então nada se perde e nada é enviado duas vezes se você acompanhar o `seq`. O `watchRun` do SDK Dart faz isso por você, com backoff.

::: details Apps: Supabase Realtime
O app do Casama recebe os eventos ao vivo pelo Supabase Realtime (tópico privado `run:<run id>`) e preenche as lacunas com `GET /v1/runs/{id}/events?after_seq=`. Para scripts e servidores, o SSE é a opção mais simples.
:::

### Aprovações

Quando uma execução espera por um evento `approval.requested`, uma pessoa com acesso aprova ou recusa:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` é `approved` ou `denied`; acrescente `"always_allow": true` para não perguntar mais sobre essa ferramenta neste bot. Recusar faz falhar só aquela etapa, e o bot segue em frente. As aprovações do bot de administração (ferramentas chamadas `admin.*`) exigem uma sessão normal de um proprietário da instância e não podem ser permitidas para sempre ([o bot de administração](/guide/workspaces#the-admin-bot)); `GET` e `PUT /v1/admin/admin-bot` leem e definem qual bot é esse. `GET /v1/approvals?org_id=...&status=pending` lista o que está esperando. Veja [Autonomia e aprovações](/guide/autonomy) para saber como o risco decide o que pede aprovação.

### Cancelar uma execução

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

A API responde 202 com a execução, e o worker a interrompe (junto com as execuções auxiliares que ela iniciou) em cerca de dois segundos. A execução então termina com um evento `run.cancelled`. Cancelar uma execução que já terminou responde 409 `run_finished`.

## A Biblioteca

Tudo o que os bots fazem e que você pode abrir de novo (páginas, imagens, vídeos, sons, documentos e arquivos guardados) é uma **criação**, listada na Biblioteca. Liste as criações de um espaço de trabalho, das mais novas para as mais antigas:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Filtre com `kind` (`page`, `image`, `video`, `audio`, `document` ou `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` ou um termo de busca em `q`. `sort=opened` lista o que você abriu mais recentemente. `limit` vai de 1 a 100 (padrão 40).

Leia uma com `GET /v1/creations/{id}`. Os bytes vêm de `GET /v1/creations/{id}/content` (imagens, vídeos e som; aceita um intervalo de bytes), a imagem do cartão vem de `/cover` quando `has_cover` é true, e o PDF de um documento vem de `/preview` quando `has_preview` é true.

Mude quem pode vê-la com `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` é `private`, `workspace` (todos os membros) ou `public` (qualquer pessoa com o link). O link público só vem em `public_url` nesta resposta; tornar o item público de novo gera um novo link, e o antigo para de funcionar. O mesmo `PATCH` renomeia o item (`title`), fixa (`pinned`) ou arquiva em um projeto (`project_id`). `DELETE` oculta o item na hora, e `POST /v1/creations/{id}/restore` o traz de volta em até 30 dias.

Um link público abre um visualizador somente leitura no endereço de páginas do servidor, sem scripts. Imagens, vídeos, sons e PDFs aparecem na página; qualquer outro arquivo é baixado.

## Exportar ou compartilhar um chat

Baixe um chat em Markdown (o padrão) ou JSON. Ele traz só o que você pode ver:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Crie um link público e somente leitura para ele:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Só quem começou o chat, ou alguém que gerencia o bot dele, pode compartilhá-lo. Compartilhar de novo gera um novo link; `{"public": false}` desativa o link e retorna `{"url": null}`. Um chat que contém dados pessoais de um dispositivo responde 409 `chat_private`.

## Reações

Reaja a uma mensagem com um emoji, como o app faz. Uma reação por pessoa por mensagem: outro emoji substitui o seu.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` no mesmo caminho retira a sua. `GET …/messages/$MESSAGE/reactions` lista todas as reações com o nome e a foto da pessoa ou do bot. Cada mensagem em `GET /v1/conversations/{id}/thread` traz as `reactions` dela, agrupadas por emoji, das mais usadas para as menos; `users` traz as 20 primeiras pessoas.

Uma reação nunca inicia uma execução; o bot a vê na próxima vez que trabalhar no chat. Erros: 400 `invalid_emoji` quando o texto não é exatamente um emoji, 400 `not_reactable` para passos de ferramenta e outras mensagens que as pessoas não leem, 404 `message_not_found` e 429 `rate_limited` acima de 60 alterações por minuto. Os apps que acompanham um chat recebem um broadcast `message_reaction` no tópico Realtime dele.

## Como se orientar

A [referência da API](/api/) agrupa os endpoints por tag. Os principais grupos:

| Área | Caminhos |
| --- | --- |
| Espaços de trabalho, membros, convites, configurações | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Bots e sua memória | `/v1/bots`, `/v1/bots/{id}/...` |
| Chats e execuções | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Rotinas, tickets, monitoramentos | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Computadores | `/v1/computers`, `/v1/local-devices` |
| A Biblioteca e as páginas | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Conexões e chaves de modelo | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Habilidades e plugins | `/v1/skills`, `/v1/plugins` |
| Uso e cobrança | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Proprietário da instância | `/v1/admin/...` |

## Passo a passo: conversar com um bot pelo shell

Aqui juntamos tudo com `curl` e `jq`. Você precisa de uma conta no servidor e de um bot que possa usar.

**1. Entre.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. Encontre seu espaço de trabalho e seu bot.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Comece uma conversa.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Envie uma mensagem.** A API responde 202 com a execução que iniciou.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

A resposta também traz `message_id` e `conversation_id`. Se o bot já estava trabalhando nesta conversa, `joined` é `true` e `run_id` é essa execução: ele lê sua mensagem antes do próximo passo.

**5. Acompanhe a execução em streaming** e imprima a resposta conforme ela chega:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. Confira o resultado.** `GET /v1/runs/{id}` retorna o status, os tokens, o custo e eventuais erros da execução; `GET /v1/conversations/{id}/thread` retorna as mensagens da conversa, das mais antigas para as mais novas.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Limites

| O quê | Limite |
| --- | --- |
| Requisições | 120 por minuto por usuário ou endereço IP, por padrão (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 caracteres; guardada por 24 horas |
| `text` da mensagem | 100.000 caracteres |
| Anexos por mensagem | 10 |
| Eventos de execução por página | 1.000 (padrão 500) |
| Itens da Biblioteca por página | 100 (padrão 40) |
| Mensagens de chat por página | 500 |
| Novos links públicos da Biblioteca | 20 por espaço de trabalho por dia |
| Bots em um chat em grupo | 10 |

## Relacionados

- [Referência da API](/api/): todos os endpoints e schemas
- [SDK Dart](/develop/sdk): um cliente tipado com login e `watchRun`
- [CLI](/develop/cli): a mesma API no seu terminal
- [Webhooks](/develop/webhooks): iniciar rotinas a partir de outros serviços
- [Agent-to-Agent (A2A)](/develop/a2a): chamar bots com chaves de API do espaço de trabalho
- [MCP hospedado](/guide/mcp): usar bots a partir de apps de IA
