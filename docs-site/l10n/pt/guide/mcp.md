# Conectar apps de IA ao Casama (MCP)

O Casama é um servidor MCP, então apps de IA como Claude, ChatGPT, Gemini CLI, Cursor e outros clientes MCP podem listar seus bots, dar tarefas a eles e ler os resultados. Use isso quando você trabalha em outro app de IA e quer que um bot do Casama, com o próprio computador, memória e ferramentas, faça parte do trabalho.

Há duas formas de conectar:

| | Hospedado, por URL | Local, por stdio |
| --- | --- | --- |
| Endereço | `https://<your Casama API>/mcp` (Streamable HTTP) | O comando `casama-mcp` do pacote `@casama/mcp` |
| Ideal para | Apps que só aceitam uma URL: apps de IA para web e celular, conectores personalizados | Ferramentas de programação para desktop |
| Login | OAuth ou uma chave de API do espaço de trabalho | Sua sessão do `casama login` ou `CASAMA_TOKEN` |
| Alcance | Um espaço de trabalho | Todos os espaços de trabalho de que você participa |

As duas oferecem as mesmas ferramentas, e as aprovações, regras de ação e orçamentos dos seus bots valem em ambos os casos.

Está criando algo com o Casama? As [ferramentas de documentação](#docs-tools-for-building-on-casama) permitem que um agente de programação pesquise esta documentação e a referência da API, sem login.

Esta página trata de apps de IA que usam o Casama. Para que seus bots usem outros servidores MCP como ferramentas, veja [Conexões](/guide/connections).

<ReelEmbed id="i1" />

## Encontre seu endereço

1. Abra **Configurações → Configurações do espaço de trabalho** e abra **Avançado**.
2. Em **Conectar apps de IA**, copie o endereço.

É o endereço da sua API seguido de `/mcp`, por exemplo `https://api.example.com/mcp`. Quem hospeda o próprio servidor pode definir o endereço divulgado com `PUBLIC_API_URL`; caso contrário, o Casama usa o endereço pelo qual o pedido chegou.

## Adicione o Casama ao seu app de IA

No Casama Cloud, o endereço é `https://api.casama.ai/mcp`. No seu próprio servidor, use [seu endereço](#find-your-address). Todos os apps abaixo entram com OAuth: você escolhe o espaço de trabalho e toca em **Permitir** no Casama, como em [Hospedado com OAuth](#hosted-with-oauth-recommended).

| App | Onde adicionar |
| --- | --- |
| Claude (claude.ai e o app para desktop) | **Settings → Connectors → Add custom connector**. Dê um nome (Casama) e informe o endereço, depois toque em **Connect**. |
| ChatGPT | Ative o modo de desenvolvedor em **Settings → Apps → Advanced settings** e depois crie um app com o endereço e login por OAuth. |
| Gemini (o app Gemini) | Ative o **Developer Mode** nas configurações do app Gemini e depois adicione um servidor MCP remoto com o endereço. Veja [Use o Casama no Gemini](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini` ou `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Depois, `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp` e depois `/mcp` para entrar. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Adicione o endereço em `mcpServers` no `~/.cursor/mcp.json` como `"url"`. |

Os nomes dos menus mudam conforme esses apps são atualizados; procure por “connectors”, “apps” ou “MCP servers”. Apps que não conseguem entrar com OAuth podem usar uma [chave de API](#hosted-with-an-api-key).

Experimente com um pedido como:

- “Liste meus bots do Casama.”
- “Peça ao meu bot de pesquisa para comparar três CRMs para uma padaria de cinco pessoas e me entregar uma tabela.”
- “Algum dos meus bots do Casama tem etapas esperando minha aprovação?”

## Hospedado com OAuth (recomendado)

1. No seu app de IA, adicione um conector personalizado ou um servidor MCP remoto e informe o endereço:

   ```text
   https://api.example.com/mcp
   ```

2. O app encontra sozinho o login do Casama, se registra e abre o Casama no seu navegador.
3. Na tela que diz que o app quer usar o Casama, escolha o **Espaço de trabalho** e toque em **Permitir** (ou **Recusar**).
4. Quando aparecer **Pronto. Você pode voltar para o app de IA.**, volte para o app.

O app age como você, só naquele espaço de trabalho. O token de acesso dele dura uma hora. O app o renova com um token de atualização que dura 60 dias e é trocado a cada uso. As conexões ficam registradas no log de auditoria do espaço de trabalho.

## Hospedado com uma chave de API

Use uma chave em apps que não aceitam OAuth ou em scripts. Proprietários e administradores criam chaves.

1. Abra **Configurações → Configurações do espaço de trabalho → Avançado → Conectar apps de IA**.
2. Toque em **Nova chave de API**, informe um **Nome** e toque em **Criar**.
3. Copie a chave (ela começa com `ksk_`). Ela não aparece de novo.

A chave age como a pessoa que a criou, só naquele espaço de trabalho. Revogue-a ali quando quiser. Uma chave ou conexão OAuth também para de funcionar se essa pessoa sair do espaço de trabalho.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Qualquer cliente que aceite Streamable HTTP com cabeçalhos personalizados funciona do mesmo jeito.

## Local por stdio

O servidor local roda na sua máquina e usa o mesmo login da CLI do Casama. O `@casama/mcp` também está listado no MCP Registry oficial como `ai.casama/casama`, então ferramentas que navegam pelo registro podem adicioná-lo por lá.

1. Entre com a CLI:

   ```sh
   casama login
   ```

2. Adicione o servidor à sua ferramenta. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Qualquer ferramenta que aceite uma configuração em JSON:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Variável de ambiente | O que faz |
| --- | --- |
| `CASAMA_API_URL` | Sua API do Casama. Padrão: o endereço de `casama config`, senão `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Um token de acesso para usar no lugar da sessão salva da CLI |
| `CASAMA_CONFIG_DIR` | Onde encontrar a sessão salva e a configuração da CLI |
| `CASAMA_DOCS_URL` | Onde as ferramentas de documentação leem a documentação. Padrão: `https://docs.casama.ai` |

Com a sessão da CLI, o servidor renova seu login quando necessário. Veja [CLI](/develop/cli).

## Ferramentas

**Lê** significa que a ferramenta só lê. **Altera** significa que ela pode alterar algo no Casama, e **Age** significa que ela pode levar a ações fora do Casama. Cada ferramenta informa ao app de IA qual é o seu tipo, para que os apps possam perguntar a você antes de chamar uma que altera ou age.

| Ferramenta | Tipo | O que faz |
| --- | --- | --- |
| `list_workspaces` | Lê | Espaços de trabalho de que você participa, com sua função |
| `list_bots` | Lê | Bots de um espaço de trabalho, com o status de cada um. Aceita um slug, nome ou id de espaço de trabalho, opcional. |
| `ask_bot` | Age | Envia uma mensagem a um bot (por nome ou id) e espera a execução terminar, falhar ou precisar de aprovação. Retorna a resposta, as ferramentas usadas, o custo e os ids da conversa e da execução. Passe `conversation_id` para continuar uma conversa e `wait_seconds` (5–120) para esperar menos: um bot ainda trabalhando responde então “still working” com o id da execução, e você recebe uma notificação quando ele terminar. O bot pode usar o computador e os apps conectados; etapas arriscadas esperam aprovação. |
| `get_run` | Lê | O status e o custo de uma execução e os eventos recentes: chamadas de ferramentas, saídas e erros |
| `react_to_message` | Altera | Reage a uma mensagem com um emoji ou desfaz sua reação (`remove`). Sem `message_id`, reage à última resposta do bot na conversa. Um 👍 ou 👎 diz ao bot se a resposta funcionou. |
| `what_needs_me` | Lê | O que está esperando por você: aprovações, pedidos para assumir o controle e sugestões, cada um com um link que o abre no Casama |
| `list_approvals` | Lê | Ações aguardando aprovação em um espaço de trabalho |
| `decide_approval` | Age | Aprova ou recusa uma ação pendente. O bot continua, ou pula a etapa, na hora. O Gemini nunca decide: ele recebe o link da aprovação ([por quê](#use-casama-in-gemini)). |
| `list_routines` | Lê | As rotinas dos seus bots, com o agendamento e a próxima execução. Aceita um bot, opcional. |
| `run_routine` | Age | Inicia uma rotina agora, por nome ou id. Passe `request_id` para que uma nova tentativa dentro de um minuto não a inicie duas vezes. O resultado chega no Casama, como o de uma execução agendada. |
| `list_sites` | Lê | Páginas publicadas na web no próprio endereço, com os hosts e estados |
| `list_domains`, `get_domain` | Lê | Domínios conectados e comprados: o site que cada um mostra, o estado, os registros DNS a adicionar e o que o DNS mostra agora |
| `check_domain` | Altera | Verifica agora o DNS e o certificado de um domínio (administradores) |
| `connect_domain` | Altera | Conecta um domínio que o espaço de trabalho possui, opcionalmente a um site publicado; retorna os registros a adicionar (administradores) |
| `search_domains` | Lê | Nomes com disponibilidade e preços. Só uma pessoa pode comprar um, no app. |
| `list_packs` | Lê | Pacotes instalados no espaço de trabalho |
| `preview_pack` | Lê | O que um pacote do GitHub ou do diretório de plugins adicionaria, e o commit a instalar |
| `install_pack` | Altera | Instala um pacote no commit visualizado. Os segredos são adicionados no app, nunca pelo MCP. |

Os dois servidores também têm as [ferramentas de documentação](#docs-tools-for-building-on-casama), e o local tem `check_plugin` e `gallery_search`.

`ask_bot` espera até 10 minutos, a menos que você passe `wait_seconds`. Se o bot precisar de aprovação, o resultado diz `waiting_approval`; aprove no app do Casama ou com `decide_approval`, se o seu espaço de trabalho permitir.

## Ferramentas de documentação para criar com o Casama

Para quem cria com o Casama, e para os agentes de código dessas pessoas, há um servidor só de documentação em `https://api.casama.ai/mcp/docs`. Ele não exige login e não vê nenhuma conta. Um servidor auto-hospedado também tem um, em `/mcp/docs`, que lê a documentação que vem com esse servidor.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Ferramenta | O que faz |
| --- | --- |
| `search_docs` | Pesquisa nesta documentação por palavra-chave e retorna as seções que melhor correspondem, com o endereço de cada uma |
| `read_doc` | Uma página em Markdown, por caminho (`/develop/plugins`) ou endereço. Passe `section` para uma única seção. |
| `list_doc_pages` | Todas as páginas, com título e endereço |
| `get_api_operation` | Consulta a [API HTTP](/develop/api) por operationId (`sendMessage`), `METHOD /path` ou palavras-chave e mostra os parâmetros, o corpo da requisição e as respostas como tipos |
| `check_plugin` | Só no servidor local: verifica uma pasta de [plugin](/develop/plugins) do mesmo jeito que o Casama faz na instalação |
| `gallery_search` | Só no servidor local: busca na [galeria](https://gallery.casama.ai) habilidades, apps, rotinas, bots, plugins, kits iniciais e visuais prontos, para que um agente reaproveite um antes de criá-lo |

O servidor local também tem essas ferramentas. Para rodar só elas, sem login:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Veja [Crie com agentes de IA](/develop/agents) para conhecer as outras formas de os agentes aprenderem o Casama.

## Permitir aprovações de apps de IA

Por padrão, os apps conectados não podem aprovar nem recusar as ações dos seus bots, para que um bot não consiga ter a própria etapa arriscada aprovada pelo app que a pediu.

Para mudar isso, um proprietário ou administrador abre **Configurações → Configurações do espaço de trabalho → Avançado → Conectar apps de IA** e ativa **Permitir aprovações de apps de IA**.

| Conexão | Pode usar `decide_approval` |
| --- | --- |
| OAuth ou chave de API | Só quando **Permitir aprovações de apps de IA** está ativado |
| stdio local com seu próprio login | Sim, como o app |
| Gemini (login pelos Apps conectados do Google) | Nunca. Ele recebe um link para a aprovação no Casama |

De qualquer forma, uma etapa de alto risco ainda para e espera uma decisão. Veja [Autonomia, aprovações e regras de ação](/guide/autonomy).

## Use o Casama no Gemini

O Gemini entra no Casama com OAuth, como os apps acima. O login do Google volta pelos próprios endereços de Apps conectados (`oauth-redirect.googleusercontent.com`), e o Casama mostra o Gemini como um app conhecido na tela **Permitir**. Hoje você mesmo pode adicionar o Casama com o **Developer Mode** do app Gemini:

1. Ative o Developer Mode nas configurações do app Gemini.
2. Adicione um servidor MCP remoto com o endereço `https://api.casama.ai/mcp` (ou [o seu próprio](#find-your-address)).
3. Entre no Casama quando o Gemini pedir, escolha o espaço de trabalho e toque em **Permitir**.

Depois pergunte, por exemplo:

- “@Casama pergunte ao Research o que falta na lista do lançamento”
- “@Casama o que precisa de mim?”
- “Execute meu resumo da manhã no Casama”

As aprovações ficam no Casama. O Gemini pode listar o que está esperando por você, mas `decide_approval` nunca decide pelo Gemini, mesmo com [Permitir aprovações de apps de IA](#allow-approvals-from-ai-apps) ativado: ele responde com um link que abre a aprovação no Casama, onde você a revisa. O Gemini se desconecta como qualquer outro app, em [apps conectados](#see-and-disconnect-connected-apps).

## O que um app conectado pode ver

Um app conectado age como você, em um espaço de trabalho, e só pelas [ferramentas](#tools) acima. Ele passa pelas mesmas regras do app do Casama, então só alcança o que você alcança lá. Nenhuma ferramenta lê os segredos das suas conexões, compra algo ou altera a cobrança, e `decide_approval` é recusada a menos que um proprietário ou administrador [permita](#allow-approvals-from-ai-apps). O que o app faz com o que lê é regido pela política de privacidade do próprio app. Veja [Privacidade e segurança](/guide/privacy) e [casama.ai/privacy](https://casama.ai/privacy).

## Ver e desconectar apps conectados

Abra **Configurações → Configurações do espaço de trabalho**, abra **Avançado** e encontre **Apps de IA conectados**. A lista mostra cada app que você conectou ao entrar, com a última vez que foi usado. Proprietários e administradores veem os apps conectados de todas as pessoas no espaço de trabalho, com quem conectou cada um.

Toque em **Desconectar** ao lado de um app. Ele perde o acesso ao espaço de trabalho na hora: o próximo pedido é recusado e ele não consegue renovar o login. Para usá-lo de novo, conecte-o novamente pelo app. Remover o Casama dentro do app também encerra o acesso.

Uma chave de API para de funcionar assim que é revogada em **Conectar apps de IA**, e sair do espaço de trabalho corta todas as conexões que você fez com ele. Dúvidas: [support@casama.ai](mailto:support@casama.ai).

## Limites

- O servidor local precisa do Node.js 20 ou posterior.
- Conexões OAuth e chaves de API não contam como login em duas etapas. Em um espaço de trabalho que exige login em duas etapas para administradores, eles recebem só acesso de membro.
- A seção **Conectar apps de IA** aparece só para proprietários e administradores.
- O login por OAuth só aceita apps cujo endereço de redirecionamento seja `https` ou `localhost`.

## Diretórios

O Casama está no [registro oficial do MCP](https://registry.modelcontextprotocol.io/) como `ai.casama/casama` e nos diretórios que leem dele:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Relacionados

- [Conexões](/guide/connections)
- [Autonomia, aprovações e regras de ação](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Crie com agentes de IA](/develop/agents)
- [Converse com agentes externos (A2A)](/develop/a2a)
