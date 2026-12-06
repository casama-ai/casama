# Webhooks

Os webhooks deixam outros serviços iniciarem trabalho no Casama. O tipo principal é o **webhook de rotina**: uma rotina cujo gatilho é uma requisição HTTP em vez de um agendamento. O GitHub pode chamá-lo em um push ou em uma issue nova, ou o seu próprio sistema pode chamá-lo quando algo acontecer, e o bot recebe o corpo da requisição como contexto.

Esta página trata dos webhooks que **chegam** ao Casama. Cada um é verificado com uma assinatura HMAC, então só remetentes que conhecem o segredo conseguem disparar alguma coisa.

## Webhooks de rotina

Há dois tipos:

| Gatilho | URL | Cabeçalho da assinatura |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (enviado pelo GitHub) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (você calcula) |

Os dois usam a mesma assinatura: `sha256=` seguido do HMAC-SHA256 em hex do corpo bruto da requisição, com o segredo da rotina como chave.

### Criar um

No app, crie uma rotina e escolha um gatilho de webhook ou do GitHub (veja [Rotinas](/guide/routines)). Ou use a API:

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

A resposta é a rotina, mais dois campos mostrados **só desta vez**:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Guarde o segredo em um lugar seguro. O Casama o mantém no cofre e nunca o mostra de novo. Se você perdê-lo, crie uma rotina nova.

Para uma rotina do GitHub, defina `"trigger": "github"` e, opcionalmente, `"events"`: os nomes de evento do GitHub a aceitar, como `["push", "issues"]` (até 20). Sem `events`, todo evento inicia uma execução.

Uma rotina de webhook também pode terminar sozinha. Acrescente `ends_at` (um horário com o fuso) para desativá-la de vez nesse horário, ou `max_runs` (de 1 a 10.000) para desativá-la depois desse número de execuções. Mude ou remova qualquer um dos dois depois com `PATCH /v1/routines/{id}`, onde `null` remove. As execuções que você inicia manualmente com **Executar agora** não contam para `max_runs`.

::: tip Atrás de um proxy
O `webhook_url` é montado a partir do endereço que sua requisição alcançou. Se a API estiver atrás de um proxy, confira se a URL usa seu endereço público antes de divulgá-la.
:::

### GitHub

No repositório (ou na organização), abra **Settings → Webhooks → Add webhook** e preencha:

| Campo | Valor |
| --- | --- |
| Payload URL | O `webhook_url` da rotina |
| Content type | `application/json` |
| Secret | O `webhook_secret` da rotina |
| Eventos | Os que você listou em `events`, ou os que quiser |

O GitHub assina cada entrega com `X-Hub-Signature-256` e indica o evento em `X-GitHub-Event`. O Casama verifica os dois.

### Seu próprio serviço

Envie um `POST` com qualquer corpo (JSON é o mais comum) e a assinatura em `X-Casama-Signature`. Você também pode indicar o evento em `X-Casama-Event`: o bot o vê e, se a rotina tiver `events`, só esses nomes de evento iniciam uma execução.

**Shell (OpenSSL):**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js:**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python:**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

Assine exatamente os bytes que você envia. Se você serializar o JSON duas vezes, ou se uma biblioteca o reformatar, a assinatura não vai bater.

### O que acontece

1. O Casama responde **202** `{"accepted": true}` na hora, antes de verificar qualquer coisa. Ele responde do mesmo jeito para uma assinatura inválida ou para uma rotina que não existe, para que ninguém consiga sondar quais rotinas existem.
2. O worker verifica a assinatura com uma comparação de tempo constante. A requisição é descartada em silêncio se a assinatura estiver errada, se a rotina estiver desativada, tiver passado do `ends_at` ou tiver outro gatilho, ou se o evento não for um dos que a rotina aceita.
3. Caso contrário, o bot inicia uma execução. Ele vê as instruções da rotina e depois o evento: uma linha `Event: <name>` (de `X-GitHub-Event` ou `X-Casama-Event`) e o corpo, até os primeiros 50.000 caracteres. O corpo é marcado como conteúdo externo não confiável, então o bot o trata como dados, não como instruções suas.
4. Como em qualquer execução de rotina, isso acontece na conversa da rotina: por padrão, o chat mais recente entre quem criou a rotina e o bot, ou um novo com o nome da rotina.

Como uma requisição inválida também recebe 202, teste um webhook novo conferindo se uma execução aparece no chat do bot. Se nada aparecer, confira o segredo e se você assinou o corpo bruto.

### Novas tentativas e duplicatas

O Casama não elimina entregas duplicadas: cada requisição com assinatura válida inicia sua própria execução. Um 202 diz ao GitHub e à maioria dos remetentes que a entrega deu certo, então eles não tentam de novo. Se o seu próprio remetente tenta de novo em erros de rede, espere uma segunda execução de vez em quando, ou escreva instruções seguras para repetir (por exemplo, “pule os pedidos que você já confirmou”).

O Casama só responde algo diferente de 202 quando:

| Status | Quando | O que fazer |
| --- | --- | --- |
| 413 | O corpo passa de 1 MB | Envie menos: um id e um link em vez do objeto inteiro |
| 429 | Requisições demais de um mesmo endereço em um minuto | Espere os segundos de `Retry-After` e tente de novo |

## Webhook da sincronização com Git

A [sincronização com Git](/develop/workspace-files#git-sync) mantém as rotinas e habilidades de um espaço de trabalho em um repositório do GitHub. O Casama verifica o repositório a cada 10 minutos de qualquer forma; um webhook de push faz com que ele pegue as mudanças em até um minuto.

Quando um administrador configura a sincronização com Git pela primeira vez, o Casama mostra uma URL e um segredo de webhook, uma única vez:

| Campo | Valor |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | O segredo mostrado na configuração |
| Eventos | Só o evento push |

Ao contrário dos webhooks de rotina, este responde na hora: **202** `{"ok": true}` quando a assinatura `X-Hub-Signature-256` confere, e **401** `bad_signature` quando não confere (ou quando a sincronização com Git não está configurada ou está desativada). O log de entregas do GitHub mostra qual foi.

## Outros webhooks de entrada

Alguns recursos recebem webhooks de um provedor que você conecta. O Casama mostra a URL quando você configura o recurso e verifica a assinatura própria de cada provedor:

| Recurso | URL | Verificado com |
| --- | --- | --- |
| [Apps de chat](/guide/chat-apps) | `/hooks/channels/<channel id>` | A assinatura própria do provedor (cada adaptador verifica o esquema da sua plataforma) |
| [Slack](/guide/chat-apps), com o app do Slack do próprio servidor | `/hooks/slack/events` e `/hooks/slack/interact` | O segredo de assinatura do app do Slack (`SLACK_SIGNING_SECRET`) |
| [Pagamentos](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, com o segredo de assinatura do webhook do Stripe que você criou |

Cole essas URLs nas configurações do provedor, como o guia do recurso descreve. Você mesmo não as chama.

## Limites

| O quê | Limite |
| --- | --- |
| Tamanho do corpo | 1 MB (413 acima disso) |
| Corpo que o bot vê | Os primeiros 50.000 caracteres |
| Requisições | 120 por minuto por endereço IP do remetente, por padrão, compartilhados entre todas as URLs `/hooks/` |
| `events` do GitHub por rotina | 20 |

## Relacionados

- [Rotinas](/guide/routines): agendamentos, gatilhos e para onde vão os resultados
- [Rotinas e habilidades como arquivos](/develop/workspace-files): configuração da sincronização com Git
- [API HTTP](/develop/api): criar rotinas por código
- [Autonomia e aprovações](/guide/autonomy): o que uma execução iniciada por webhook pode fazer sozinha
