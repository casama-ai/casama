# Criar com agentes de IA

Se você cria em cima do Casama com um agente de programação como Claude Code, Codex ou Cursor, entregue a ele estes recursos e ele poderá responder com base na documentação e na API reais, em vez de adivinhar. Todas as opções são gratuitas e não exigem conta no Casama.

| O quê | O que seu agente recebe | Configuração |
| --- | --- | --- |
| [Kit para agentes](#the-agent-kit) | Habilidades para plugins, a API, A2A, templates de bot, a galeria e o repositório do Casama, além do servidor de documentação | Um comando no Claude Code |
| [Servidor de documentação (MCP)](#the-docs-server) | Pesquisar a documentação, ler qualquer página, consultar qualquer operação da API | Uma URL |
| [Documentação em markdown](#docs-as-markdown) | `llms.txt`, uma cópia em markdown de cada página, o documento OpenAPI | Nada |
| [A galeria](#check-the-gallery-first) | Habilidades, apps, rotinas, bots, plugins e visuais prontos para reaproveitar antes de criar | `gallery_search` ou JSON puro |
| [Projetos iniciais](#starter-projects) | Um plugin, habilidade, bot ou rotina para começar, com um `AGENTS.md` | `casama init` |
| [Verificador de plugins](#check-a-plugin) | As mesmas verificações que o Casama faz na instalação | `npx @casama/plugin-check` |
| [Cliente TypeScript](/develop/typescript) | Chamadas tipadas para todas as rotas da API | `npm i @casama/client` |

## O kit para agentes

O kit para agentes é um conjunto de habilidades, uma para cada tarefa, mais o servidor de documentação. Cada habilidade traz os formatos, limites e passos exatos da sua tarefa, e o agente só a carrega quando a tarefa pede.

| Habilidade | Para |
| --- | --- |
| `casama-overview` | O que é o Casama, seus conceitos, onde está a documentação e qual habilidade carregar em seguida |
| `casama-plugin` | Escrever, verificar e publicar um [plugin](/develop/plugins) |
| `casama-api` | Chamar a [API HTTP](/develop/api): entrar, conversar com um bot, acompanhar execuções, aprovações, [webhooks](/develop/webhooks), SDKs e a CLI |
| `casama-a2a` | Publicar um bot via [A2A](/develop/a2a) ou chamar um agente de fora |
| `casama-bot-template` | [Templates de bot](/develop/bot-templates) e [rotinas e habilidades como arquivos](/develop/workspace-files) |
| `casama-gallery` | Adicionar apps, habilidades, bots iniciais, ideias de rotina, plugins e temas à [galeria](https://gallery.casama.ai) |
| `casama-sites` | Publicar páginas como [sites](/guide/sites-and-domains) no próprio endereço, conectar domínios, ler registros DNS e estados |
| `casama-contribute` | Mudar o próprio Casama. Veja também [Contribuir com o Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor e outras ferramentas:** copie as pastas de [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) para onde sua ferramenta lê habilidades (no Codex, `~/.codex/skills`) e adicione o servidor de documentação abaixo.

**Um bot do Casama:** o kit também é um plugin do Casama. Nas configurações de um bot, em **Plugins**, cole `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## O servidor de documentação

`https://api.casama.ai/mcp/docs` é um servidor MCP (Streamable HTTP) com as ferramentas da documentação. Ele não exige login e não enxerga nenhuma conta.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) e outras ferramentas que aceitam JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Ferramenta | O que faz |
| --- | --- |
| `search_docs` | Pesquisa a documentação por palavra-chave e devolve as seções mais relevantes |
| `read_doc` | Uma página em markdown, ou uma seção dela |
| `list_doc_pages` | Todas as páginas, com título e endereço |
| `get_api_operation` | Encontra operações da API por operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) ou palavras-chave, e mostra os parâmetros, o corpo da requisição e as respostas como tipos |

O servidor local, `npx -y @casama/mcp`, tem as mesmas ferramentas, mais `check_plugin` e `gallery_search`, e as ferramentas que trabalham com seus bots depois que você entra. Com `--docs-only`, ele roda sem login. Veja [Conectar apps de IA](/guide/mcp#docs-tools-for-building-on-casama).

Um servidor auto-hospedado também responde em `/mcp/docs`, com a documentação que veio com ele.

## Documentação em markdown

| Endereço | O que tem lá |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Um índice de todas as páginas, com um resumo de uma linha e um link para o markdown de cada uma ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Qualquer página em markdown: acrescente `.md` ao endereço, por exemplo [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Todas as páginas em um só arquivo, cerca de 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | A API HTTP em OpenAPI 3.1. Seu próprio servidor entrega a versão dele em `/openapi.json`. |

Os botões no topo de cada página fazem o mesmo à mão: **Copiar página** copia o markdown, e **Abrir no Claude** e **Abrir no ChatGPT** começam um chat que lê a página.

## Confira a galeria primeiro

Antes de o seu agente escrever uma nova habilidade, bot, rotina, plugin ou visual, peça para ele procurar na [galeria](https://gallery.casama.ai): alguém pode já ter feito, e um item da galeria vem verificado e pronto para adicionar.

- **MCP:** a ferramenta `gallery_search` do `npx -y @casama/mcp` aceita palavras comuns e, opcionalmente, os tipos a pesquisar (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Ela devolve as melhores correspondências, com o que cada uma pode acessar, do que precisa e a página dela.
- **Terminal:** `casama gallery search "summarize unread email"`, ou comece a partir de um bot ou plugin com `casama init --from-gallery bot/<id>` (ou `plugin/<id>`). Veja a [CLI](/develop/cli#the-gallery-gallery).
- **JSON puro**, sem login:

| Arquivo | O que tem nele |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Temas, esquemas de cores, papéis de parede e habilidades |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Apps a que os bots podem se conectar |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Bots iniciais |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Ideias de rotina |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Plugins revisados, cada um fixado em um commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Kits iniciais de itens que combinam |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Autores e seus itens |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | O SHA-256 de cada arquivo acima, assinado com Ed25519 em `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Quantas pessoas usam cada item, o que está em alta e com que frequência as execuções dele terminam, com chave `<type>/<id>`. Números pequenos ficam de fora. |

Cada item tem uma página em `https://gallery.casama.ai/i/<type>/<id>/` com um botão **Abrir no Casama**. Os formatos dos itens estão em [Formato das entradas da galeria](/develop/gallery-format).

Os bots dentro do Casama fazem o mesmo: quando alguém pede algo para o qual o bot não tem habilidade nem app, ele pesquisa a galeria e oferece uma correspondência como um cartão com um botão **Adicionar**.

## Projetos iniciais

A [CLI](/develop/cli) gera um ponto de partida que já passa nas verificações do Casama:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Cada um inclui um `AGENTS.md` que explica ao seu agente de programação as regras do formato, como verificar o trabalho e onde está a documentação. O `init` não exige login e nunca sobrescreve um arquivo, a menos que você passe `--force`.

Os exemplos do repositório também têm um: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) e [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Verificar um plugin

```sh
npx @casama/plugin-check . --strict
```

Ele executa o código que o Casama executa quando alguém instala um plugin e sai com 1 quando o Casama o recusaria (com `--strict`, também quando pularia algo). Os agentes podem rodá-lo depois de cada alteração e corrigir o que ele apontar. Na CI, use a GitHub Action, como descrito em [Plugins](/develop/plugins#check-your-plugin).

## Dicas para trabalhar com um agente

- Peça para ele carregar `casama-overview` primeiro, ou ler o `llms.txt`, antes de planejar qualquer coisa.
- Peça para ele pesquisar a galeria antes de criar uma habilidade, bot, rotina ou plugin.
- Para trabalhar com a API, peça para ele consultar cada operação com `get_api_operation` em vez de escrever corpos de requisição de memória. A API muda entre versões; o documento OpenAPI não mente.
- Aponte-o para o seu próprio servidor: o servidor MCP local lê `CASAMA_API_URL`, e o `/openapi.json` do seu servidor descreve exatamente o que ele roda.
- Para plugins, coloque a verificação de plugin no ciclo: escreva, verifique, corrija e só então faça o commit.

## Relacionados

- [API HTTP](/develop/api)
- [Plugins](/develop/plugins)
- [Conectar apps de IA (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [Cliente TypeScript](/develop/typescript)
