# Formato de template de bot

Um template de bot é um único arquivo JSON que descreve um bot que as pessoas podem importar: as instruções, as habilidades, as rotinas e os serviços com que ele trabalha. Ele nunca leva chaves, segredos nem chats, então é seguro compartilhá-lo publicamente. Os arquivos usam a extensão `.casama-bot.json`, e o formato se chama `casama.bot`, versão 1.

## De onde vêm os templates

- **Exportar pelo app.** Nas configurações de um bot, **Compartilhar como template** salva o arquivo ou copia um link de compartilhamento. Você escolhe se inclui as memórias do bot.
- **Exportar pela API.** `GET /v1/bots/{id}/export` retorna o template de qualquer bot que você pode ver. Acrescente `?memories=true` para incluir as memórias; isso só vale para quem gerencia o bot.
- **Escrever à mão.** É JSON puro; o exemplo completo abaixo é um bom começo.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Um exemplo completo

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Campos

| Campo | Tipo | Obrigatório | Regras |
| --- | --- | --- | --- |
| `format` | string | sim | Sempre `"casama.bot"` |
| `version` | inteiro | sim | Sempre `1` |
| `name` | string | sim | De 1 a 80 caracteres |
| `description` | string | não | Até 300 caracteres. Um resumo de uma linha para quem navega pelos templates. |
| `persona_md` | string | sim | As instruções do bot, em Markdown. Até 20.000 caracteres (pode ficar vazio). |
| `autonomy` | string | sim | `ask_always`, `ask_risky` ou `autonomous` |
| `avatar` | string ou null | não | Um mascote embutido, `mascot:<name>`, ou `null` |
| `skills` | array | não | Até 30. Veja [Habilidades](#skills). |
| `routines` | array | não | Até 20. Veja [Rotinas](#routines). |
| `connections` | array | não | Até 30. Veja [Conexões](#connections). |
| `memories` | array | não | Até 200. Veja [Memórias](#memories). |

As listas opcionais podem ser omitidas; uma lista ausente significa nenhum item.

### `autonomy`

Quanto o bot pode fazer sem perguntar. Veja [Autonomia e aprovações](/guide/autonomy).

| Valor | Significado |
| --- | --- |
| `ask_always` | Pergunta antes de qualquer ação com efeitos colaterais |
| `ask_risky` | O padrão. Pergunta antes de ações de alto risco, consultas de dados pagas e pagamentos, e antes de uma ação de risco médio que envia dados para fora depois de ler conteúdo externo |
| `autonomous` | Só pergunta antes de ações de alto risco em computadores pessoais |

### `avatar`

Um dos mascotes embutidos: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` ou `mascot:wow`. Qualquer valor que não comece com `mascot:` é descartado na importação, e imagens enviadas nunca são exportadas.

### Habilidades

As habilidades próprias do bot, no formato aberto [Agent Skills](https://agentskills.io). Veja [Habilidades](/guide/skills).

| Campo | Tipo | Obrigatório | Regras |
| --- | --- | --- | --- |
| `name` | string | sim | Letras minúsculas, dígitos, `-` e `_`, começando com uma letra ou um dígito; até 63 caracteres |
| `description` | string | sim | De 1 a 300 caracteres. O bot lê esse texto ao escolher uma habilidade, então diga quando usá-la. |
| `body_md` | string | sim | As instruções da habilidade, até 50.000 caracteres |
| `files` | array | não | Arquivos que a habilidade usa, até 60 |

Cada arquivo:

| Campo | Tipo | Obrigatório | Regras |
| --- | --- | --- | --- |
| `path` | string | sim | Um caminho relativo com letras, dígitos, `.`, `_`, `-` e `/`, sem `..` |
| `content_base64` | string | sim | Os bytes do arquivo, codificados em base64. Até 1 MB por arquivo depois de decodificado. |
| `executable` | booleano | não | Mantém o bit de execução (padrão `false`) |

Os arquivos de uma habilidade podem somar até 5 MB. Os scripts de uma habilidade só rodam no computador isolado do próprio bot, nunca no servidor do Casama.

### Rotinas

Agendamentos repetidos. Veja [Rotinas](/guide/routines).

| Campo | Tipo | Obrigatório | Regras |
| --- | --- | --- | --- |
| `name` | string | sim | De 1 a 120 caracteres |
| `instructions_md` | string | sim | O que fazer a cada vez, de 1 a 20.000 caracteres |
| `schedule_cron` | string | sim | Uma expressão cron padrão de 5 campos, como `0 9 * * 1` (segundas-feiras às 9:00) |

Não há fuso horário no arquivo: as rotinas rodam no fuso horário de quem importa. Um fim (`ends_at` ou `max_runs`) também não vai junto, então as rotinas importadas se repetem até alguém definir um.

Uma exportação inclui todas as rotinas com agendamento cron, inclusive as pausadas, exceto os avisos, que pertencem às configurações de aviso do bot. As rotinas importadas começam ativadas.

### Conexões

Os serviços com que o bot trabalha, para que quem importa saiba o que conectar. Só os nomes: credenciais, tokens e endereços nunca vão junto.

| Campo | Tipo | Regras |
| --- | --- | --- |
| `kind` | string | O tipo de conexão, como `mcp`, `openapi`, `composio` ou `a2a`. Até 40 caracteres. |
| `name` | string | O nome da conexão no espaço de trabalho que exportou. Até 120 caracteres. |

### Memórias

Só aparece quando quem exportou escolheu incluí-las.

| Campo | Tipo | Regras |
| --- | --- | --- |
| `kind` | string | `fact`, `episode`, `summary` ou `preference` |
| `content` | string | De 1 a 8.000 caracteres |

Uma exportação inclui até 200 memórias, primeiro as fixadas e as mais importantes.

## Nunca em um template

O Casama nunca grava isto em um template, e a importação não lê:

- chaves de modelo, segredos, tokens OAuth ou qualquer outra credencial
- a escolha do modelo (quem importa escolhe uma chave e um modelo)
- chats e histórico de conversas
- arquivos do computador do bot
- imagens de avatar enviadas
- habilidades compartilhadas por todo o espaço de trabalho, habilidades desativadas e rotinas que não têm agendamento repetido (webhook, execução única e outros gatilhos)

## Importar um template

No app, abra **Bots → Importar um bot** e escolha o arquivo, ou abra um link de compartilhamento (`https://<your app>/import/<token>`). O Casama mostra uma prévia das instruções, habilidades, rotinas, conexões e do número de memórias, e você escolhe uma chave de modelo e um modelo, e se quer trazer as rotinas e as memórias.

Pela API, `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo | Obrigatório | Significado |
| --- | --- | --- |
| `org_id` | sim | O espaço de trabalho onde o bot será criado |
| `template` | sim | O conteúdo do arquivo de template |
| `credential_id` | sim | Uma chave de modelo desse espaço de trabalho |
| `model` | sim | O id do modelo que o bot usa com essa chave |

No Casama Cloud, e em qualquer servidor onde a cobrança e o upstream de modelos do próprio Casama estejam ativados, o bot novo usa o modelo na nuvem e os créditos do servidor: `credential_id` e `model` continuam obrigatórios, mas são substituídos. | `include_routines` | não | Cria as rotinas (padrão `true`) | | `include_memories` | não | Adiciona as memórias (padrão `true`) |

A resposta é `201 Created`:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

O que a importação faz:

- **Verifica primeiro.** O arquivo precisa seguir o schema acima (`validation_failed` lista o que está errado), os arquivos de cada habilidade são conferidos contra os limites, e o agendamento cron de cada rotina é validado. Um problema interrompe a importação sem criar nada (`skill_too_large`, `skill_bad_path` ou `invalid_cron`).
- **Cria um bot novo** que pertence a você, com o nome, as instruções, a autonomia e o mascote do template, e a chave e o modelo que você escolheu. Ele conta para o limite de bots do seu plano quando a cobrança está ativada.
- **Adiciona as habilidades** com os arquivos e bits de execução delas.
- **Adiciona as rotinas** (se `include_routines`) no fuso horário do seu perfil, ou em UTC se você não definiu um.
- **Adiciona as memórias** (se `include_memories`).
- **Não conecta nada.** `connections_to_add` lista os serviços que você mesmo precisa conectar; veja [Conexões](/guide/connections).

Importar sempre cria um bot novo; nunca altera um existente. Erros comuns: `forbidden` (você não pode criar bots nesse espaço de trabalho), `credential_not_found` (a chave não está nesse espaço de trabalho) e o limite de bots do plano.

## Converter um agente do OpenClaw ou do Hermes Agent

`POST /v1/agent-imports` lê uma pasta do OpenClaw ou do Hermes Agent e devolve um template `casama.bot` para você revisar. Nada é criado ainda. Envie a pasta como ZIP ou como uma lista de arquivos, até 50 MB e 3.000 arquivos:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo da resposta | Significado |
| --- | --- |
| `id` | A importação, para copiar os arquivos que sobraram depois |
| `kind` | `openclaw` ou `hermes` |
| `template` | Um template `casama.bot`, pronto para `POST /v1/bots/import` |
| `sources` | De onde veio cada habilidade, rotina e memória, na mesma ordem do template |
| `leftovers` | Arquivos que não foram associados a nada, com o tamanho de cada um |
| `skipped` | Arquivos que nunca foram lidos (chaves, configurações, sessões, logs), com o motivo |
| `notes` | O que ficou de fora ou foi cortado, como jobs pausados ou uma persona com mais de 20.000 caracteres |

Tire de `template` o que você não quiser e depois envie para `POST /v1/bots/import` como acima. Para copiar os arquivos que sobraram para `~/imported/openclaw/` ou `~/imported/hermes/` no computador do bot novo, chame `POST /v1/agent-imports/{id}/files` com `{"bot_id": "..."}` (para quem gerencia o bot). A resposta é `409` enquanto o bot ainda não tem computador. Os envios ficam guardados por um dia. Veja [Importar um agente](/guide/sharing#import-an-agent) para saber no que cada tipo se transforma.

## Converter uma configuração colada do Grok Bot, Muse, Dots, Duet, Hark ou Instinct

`GET /v1/bot-imports/paste/prompt?source=grok_bot` retorna `{prompt, version}`: o prompt a enviar para o bot antigo, para ele descrever a própria configuração. `source` é `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` ou `other`. Envie a resposta do bot para `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

A resposta tem os mesmos campos de uma importação de agente, com `kind` igual à origem, sem `leftovers` e sem arquivos `skipped`. Nada é guardado, e `id` é só um marcador. Textos de até 100.000 caracteres são lidos sem chamar nenhum modelo. Linhas que parecem chaves são removidas primeiro, e o texto que não segue o formato vira o `persona_md` do template. A resposta é `400 import_empty` quando não há nada para importar. Veja [Colar a configuração de um bot](/guide/sharing#paste-a-bot-s-setup) para conhecer o formato.

## Links de compartilhamento

`POST /v1/bots/{id}/share` (para quem gerencia o bot) salva um snapshot do template e retorna um link:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` vai de 1 a 365 (padrão 30), ou `null` para um link que não expira. Qualquer pessoa conectada ao mesmo servidor Casama, em qualquer espaço de trabalho, pode abrir o link para ver a prévia e importar o snapshot; `GET /v1/bot-shares/{token}` o retorna. O snapshot não muda quando você edita o bot depois: compartilhe de novo para ter um atualizado.

## Limites

| O quê | Limite |
| --- | --- |
| Nome | 80 caracteres |
| Descrição | 300 caracteres |
| Instruções (`persona_md`) | 20.000 caracteres |
| Habilidades | 30 por template |
| Corpo da habilidade | 50.000 caracteres |
| Arquivos por habilidade | 60 |
| Tamanho do arquivo | 1 MB cada, 5 MB por habilidade |
| Rotinas | 20 por template |
| Conexões | 30 por template |
| Memórias | 200 por template, 8.000 caracteres cada |
| Validade do link de compartilhamento | De 1 a 365 dias, ou nunca |

## Relacionados

- [Bots](/guide/bots)
- [Habilidades](/guide/skills)
- [Rotinas](/guide/routines)
- [Compartilhamento](/guide/sharing)
- [Rotinas e habilidades como arquivos](/develop/workspace-files): as rotinas e habilidades de um espaço de trabalho como arquivos Markdown
