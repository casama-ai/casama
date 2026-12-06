# Agent-to-Agent (A2A)

O [A2A](https://a2a-protocol.org) é um protocolo aberto para agentes de IA passarem tarefas uns aos outros. O Casama fala A2A nas duas direções:

- **Publique um bot** para que agentes de fora (o assistente de outra empresa, seu próprio framework de agentes, um script) possam passar tarefas a ele.
- **Chame agentes de fora** a partir de um bot, como uma ferramenta que ele usa como qualquer outra.

O Casama implementa a versão 1.0 do A2A sobre o binding JSON-RPC: agent cards em `/.well-known/agent-card.json`, os métodos `SendMessage`, `GetTask`, `CancelTask` e `ListTasks`, e mensagens de texto. Streaming e notificações push ainda não estão disponíveis; o agent card informa isso.

## Publicar um bot

A publicação fica desativada até você ativá-la, em duas etapas:

1. **Ative o A2A no espaço de trabalho.** Um proprietário ou administrador ativa **Agent-to-Agent (A2A)** nas configurações do espaço de trabalho, ou define `a2a_enabled` com `PATCH /v1/orgs/{id}/settings`. Desativar depois cancela a publicação de todos os bots.
2. **Publique o bot.** Alguém que gerencia o bot ativa **Publicar como agente A2A** nas configurações dele, ou chama a API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   Publicar enquanto a opção do espaço de trabalho está desativada responde 409 `a2a_off`. `GET /v1/bots/{id}/a2a` lê o mesmo status. Publicações e cancelamentos de publicação ficam registrados no log de auditoria.

### Criar uma chave de API do espaço de trabalho

Quem chama se autentica com uma **chave de API do espaço de trabalho**, as mesmas chaves `ksk_...` que o [endpoint MCP hospedado](/guide/mcp) usa. Um proprietário ou administrador cria uma nas configurações do espaço de trabalho, em **Conectar apps de IA**, ou com a API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

A `key` da resposta aparece uma única vez. Revogue uma chave com `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Uma chave **age como a pessoa que a criou**, somente naquele espaço de trabalho. Assim, uma tarefa enviada com ela roda como uma mensagem dessa pessoa: com as aprovações, os orçamentos e as regras de ação de sempre do bot, registrada no log de auditoria, e apenas em bots que essa pessoa pode usar. A chave para de funcionar quando a pessoa sai do espaço de trabalho.

::: tip
Crie chaves a partir de uma conta cujo acesso corresponda ao que quem chama deve alcançar, e dê a cada um a própria chave, para poder revogar uma sem quebrar as outras.
:::

### O agent card

O card de um bot publicado é público (não guarda nada secreto), então qualquer cliente A2A pode descobri-lo:

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

A descrição é o começo das instruções do bot (até 500 caracteres), então escreva as primeiras linhas das instruções pensando em leitores de fora. Um bot que não está publicado responde 404.

## Enviar uma tarefa a um bot

Toda chamada é um `POST` JSON-RPC 2.0 para `/a2a/{bot id}` com a chave como bearer token. O cabeçalho `A2A-Version` é opcional; se você enviá-lo, ele precisa ser `1` ou `1.x`.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- A mensagem precisa de `role: "ROLE_USER"` e de pelo menos uma parte com `text`. As partes de texto são unidas; outros tipos de parte são ignorados.
- A tarefa vira uma execução em uma conversa com o bot, criada pela pessoa dona da chave, então aparece no app como qualquer outro chat.
- **Bloqueante por padrão.** A chamada espera até 55 segundos para o bot terminar ou precisar de uma aprovação. Se ele ainda estiver trabalhando, você recebe a tarefa no estado atual; consulte com `GetTask`. Passe `"configuration": {"returnImmediately": true}` em `params` para receber a tarefa na hora.
- **Continuações.** Envie o `contextId` de uma tarefa (precisa ser um UUID) na próxima mensagem para continuar a mesma conversa, e o bot lembra o que vocês conversaram. Ou envie um `taskId` para continuar a conversa dessa tarefa.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

O resultado é a tarefa. A resposta chega como um artefato chamado `answer` e como a mensagem de status final, quando o estado for `TASK_STATE_COMPLETED`.

| Status da execução no Casama | Estado da tarefa |
| --- | --- |
| Na fila | `TASK_STATE_SUBMITTED` |
| Rodando, aguardando aprovação, aguardando uma pessoa assumir o controle | `TASK_STATE_WORKING` |
| Concluída | `TASK_STATE_COMPLETED` |
| Falhou | `TASK_STATE_FAILED` |
| Cancelada | `TASK_STATE_CANCELED` |

Enquanto o bot espera o dono aprovar uma etapa, o estado continua `TASK_STATE_WORKING` com a mensagem de status "Waiting for the bot's owner to approve a step." As aprovações acontecem no Casama, não pelo A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Cancela a execução e devolve a tarefa como `TASK_STATE_CANCELED`. Uma tarefa que já terminou responde com o erro `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Retorna `{"tasks": [...], "nextPageToken": ""}`: as tarefas que a pessoa dona da sua chave enviou a este bot, das mais novas para as mais antigas, opcionalmente só as de um `contextId`. `pageSize` vai de 1 a 100 (padrão 50). Não há páginas seguintes.

### Erros

Os erros voltam como erros JSON-RPC:

| Código | Status HTTP | Significado |
| --- | --- | --- |
| `-32600` | 404 | Nenhum bot publicado com esse id |
| `-32600` | 401 | Chave ausente, revogada ou errada, ou uma chave de outro espaço de trabalho |
| `-32600` | 403 | A pessoa dona da chave não pode usar este bot |
| `-32600` | 200 | Não é uma requisição JSON-RPC válida |
| `-32700` | 200 | O corpo não é JSON |
| `-32601` | 200 | Método desconhecido |
| `-32602` | 200 | Parâmetros inválidos, como uma mensagem sem `ROLE_USER` ou sem texto |
| `-32001` | 200 | Tarefa não encontrada (ou não é sua) |
| `-32002` | 200 | A tarefa já terminou e não pode ser cancelada |
| `-32009` | 200 | `A2A-Version` sem suporte |
| `-32603` | 200 | Algo falhou no servidor |

## Chamar agentes de fora a partir de um bot

Qualquer agente que publique um agent card A2A 1.0 com uma interface JSON-RPC pode virar uma ferramenta para seus bots, inclusive bots em outro servidor Casama.

**No app:** adicione uma conexão do tipo **Agente de IA (A2A)**, informe o endereço do agente ou a URL do agent card dele e o token de acesso, se ele precisar de um. Depois, vincule a conexão aos bots que devem usá-la.

**Com a API:** crie uma integração com `kind: "a2a"` e vincule-a a um bot:

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| Campo | Significado |
| --- | --- |
| `name` | Letras minúsculas, dígitos e `_`, começando com uma letra, até 40 caracteres |
| `config.url` | O endereço do agente (o Casama acrescenta `/.well-known/agent-card.json`) ou a URL completa do agent card (terminando em `.json`) |
| `secret` | Opcional. Enviado como `Authorization: Bearer <secret>`. Guardado no cofre, nunca é devolvido. |

Só proprietários e administradores adicionam integrações. O Casama lê o agent card na hora para verificar a conexão.

### O que o bot recebe

Uma ferramenta, `a2a.<name>.send`, descrita a partir da descrição e das habilidades do agent card, com estas entradas:

| Entrada | Significado |
| --- | --- |
| `task` | O que fazer, com tudo o que o agente precisa (obrigatório) |
| `context_id` | Continuar uma conversa anterior com este agente |
| `task_id` | Responder a uma tarefa que pediu mais informações |

A ferramenta envia a tarefa e depois verifica a cada 1,5 segundo até ela terminar, precisar de informações ou passarem 10 minutos. Ela devolve a resposta do agente (os artefatos dele ou a última mensagem de status) e o `context_id` para continuações, e avisa quando o agente precisa de mais informações, falhou ou recusou.

A ferramenta é de **risco médio**, então, com a autonomia padrão, o bot pode pedir sua aprovação antes de usá-la, por exemplo depois de ler conteúdo não confiável. Você pode mudar o risco dela como o de qualquer ferramenta de conexão. Veja [Autonomia e aprovações](/guide/autonomy).

### Conectar dois servidores Casama

Para deixar um bot de um servidor usar um bot de outro:

1. No outro servidor, publique o bot e crie uma chave de API do espaço de trabalho.
2. No seu, adicione uma conexão A2A com o endereço do bot publicado (`https://other.example.com/a2a/<bot id>`) e a chave como token de acesso.

Para duas pessoas que confiam uma na outra, os [bots vinculados](/guide/bots-together#linked-bots) são mais simples: cada lado convida ou aceita no app, sem publicação nem chaves. Um vínculo também fala A2A por baixo dos panos, com um token próprio por vínculo em vez de uma chave de API do espaço de trabalho, então um bot vinculado responde no mesmo endereço `/a2a/{bot id}`, esteja publicado ou não.

## Limites

| O quê | Limite |
| --- | --- |
| Espera do `SendMessage` | 55 segundos, depois consulte com `GetTask` |
| Tamanho da página do `ListTasks` | 100 (padrão 50) |
| Descrição do card | 500 caracteres |
| Espera da ferramenta de agente de fora | 10 minutos |
| Descrição da ferramenta a partir de um card | 1.024 caracteres |
| Partes da mensagem | Só texto, na entrada e na saída |

## Relacionados

- [MCP hospedado](/guide/mcp): a outra forma de usar bots de fora, com as mesmas chaves
- [Conexões](/guide/connections): adicionar e vincular conexões
- [Autonomia e aprovações](/guide/autonomy)
- [Bots trabalhando juntos](/guide/bots-together)
- [API HTTP](/develop/api)
