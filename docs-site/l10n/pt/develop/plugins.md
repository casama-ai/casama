# Plugins

Um plugin dá a um bot novas habilidades e novas ferramentas em uma única instalação. O Casama lê o formato aberto [Agent Plugins 1.0](https://agent-plugins.org), então um plugin é uma pasta no GitHub com um `plugin.json` e, opcionalmente, um `mcp.json` (servidores de ferramentas) e uma pasta `skills/`. Um plugin escrito para outro app que lê o formato também funciona no Casama.

As pessoas instalam um plugin colando o link do GitHub dele nas configurações de um bot, em **Plugins**. Elas veem o que ele adiciona antes de qualquer coisa rodar, e o Casama instala exatamente o commit que elas revisaram.

Um plugin também pode trazer bots inteiros, rotinas, apps e visuais para um espaço de trabalho: isso é um [pacote](./packs.md), a mesma pasta com uma pasta `com.casama/` a mais.

O jeito mais rápido de começar é o exemplo, [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): uma habilidade de stand-up mais um pequeno servidor de notas com um segredo.

## O que tem em um plugin

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` precisa ser o endereço 1.0.0 acima. Outras versões são recusadas.
- `name`: letras minúsculas, dígitos, pontos e hifens, até 64 caracteres, começando e terminando com uma letra ou um dígito, sem `--` nem `..`. Ele não pode mudar entre versões: uma atualização com nome novo é recusada.
- `version`, `description`, `homepage`, `repository` e `license` são strings; `keywords` é uma lista de strings; `author` só tem `name`, `email` e `url`.
- Outros campos de nível superior são ignorados, com um aviso. Coloque configurações específicas de um app em `extensions`.

### Habilidades

Cada pasta imediata de `skills/` que contém um `SKILL.md` é uma habilidade, no formato aberto [Agent Skills](https://agentskills.io):

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: letras minúsculas, dígitos, `-` e `_`, até 63 caracteres. Use o nome da pasta.
- `description` é obrigatória; o Casama guarda os primeiros 300 caracteres. O bot a vê ao escolher uma habilidade, então diga quando usá-la.
- Os outros arquivos da habilidade vão com ela para o computador do bot (`~/skills/<name>/`), mantendo o bit de execução. Até 60 arquivos, 1 MB cada e 5 MB no total, com nomes feitos de letras, dígitos, `.`, `_`, `-` e `/`.
- Uma habilidade com defeito é pulada com um aviso; o resto do plugin é instalado mesmo assim.

### Servidores MCP (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

Dois tipos de servidor:

| Tipo | Onde roda | Campos |
| --- | --- | --- |
| `stdio` | Dentro do computador do bot, iniciado pelo Casama | `command`, `args`, `env`, `cwd` |
| `streamable-http` ou `sse` | Seu próprio servidor, chamado pelo Casama | `url`, `headers` |

Regras para servidores `stdio`:

- `command` é um único programa (`node`, `python3`) ou um caminho dentro do plugin começando com `./` (`./bin/server`). Nada de linhas de shell nem espaços.
- `${PLUGIN_ROOT}` (onde ficam os arquivos do plugin) e `${PLUGIN_DATA}` (uma pasta que sobrevive às atualizações) são preenchidos, apenas em `args`, nos valores de `env` e em `cwd`. O servidor também os recebe como as variáveis de ambiente `PLUGIN_ROOT` e `PLUGIN_DATA`; o `env` não pode definir essas duas.
- `cwd` fica dentro do plugin ou da pasta de dados dele. Sem ele, o servidor começa em `PLUGIN_ROOT`.

Regras para servidores remotos:

- `url` usa https (http simples só para `localhost`, `127.x` e `::1`), sem nome de usuário, senha nem `#fragment`.
- Os nomes de cabeçalho precisam ser válidos e não podem se repetir.

Um servidor com qualquer outro campo, ou que quebre uma regra, é pulado com um aviso. Um `mcp.json` com defeito (que não é JSON, tem outro `$schema`, não tem `mcpServers` ou tem outro campo de nível superior) desativa só os servidores do plugin; as habilidades dele ainda são instaladas.

## Segredos

O formato não tem como declarar segredos e proíbe colocá-los em `env` ou `headers`. O Casama acrescenta um jeito, na própria extensão:

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: letras maiúsculas, dígitos e `_`, começando com uma letra, até 64 caracteres.
- `server`: a chave de um servidor em `mcp.json`.
- Para um servidor `stdio`, `env` indica a variável de ambiente que recebe o valor. Para um servidor remoto, `header` indica o cabeçalho, e `format` (opcional, precisa conter `{{value}}`) dá forma a ele.
- `description` aparece para quem está instalando (primeiros 300 caracteres). Diga onde obter o valor.
- Um segredo sem `name` válido, sem um `server` conhecido ou sem o `env` ou `header` de que o servidor dele precisa é ignorado com um aviso.

Quem instala recebe o pedido de cada segredo antes da instalação. Os valores ficam guardados no cofre do Casama, nunca nas configurações do plugin e nunca são mostrados ao modelo, e são mantidos nas atualizações.

## Configurações

Valores que não são secretos, como o nome de uma pasta ou uma região, são configurações. Elas são declaradas ao lado dos segredos, preenchidas com um padrão, editáveis depois na página do plugin (ou com `PATCH /v1/plugins/{id}/settings`) e guardadas nas configurações da conexão, não no cofre:

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

As regras são as mesmas dos segredos: `env` para um servidor `stdio`, `header` (e um `format` opcional) para um remoto. Até 20 configurações; uma configuração não pode ter o mesmo nome de um segredo, e os valores são uma linha de até 500 caracteres. As configurações são mantidas nas atualizações.

## O computador do bot

Os servidores `stdio` rodam dentro do computador Linux isolado do bot, nunca nos servidores do Casama. Escreva-os para este ambiente:

- **Ubuntu 24.04** com **Node.js 24**, **Python 3** (com `pip` e `venv`), bash, git, curl, jq e ripgrep, mais Chromium e Playwright. Qualquer outra coisa, inclua dentro do plugin.
- Roda como um usuário sem privilégios (`casama`). A pasta pessoal é o único lugar duradouro e gravável, além de `/tmp`. Seus arquivos ficam em `~/.casama/plugins/<name>/` e seus dados em `~/.casama/plugin-data/<name>/`.
- **Nada é instalado por você.** O Casama copia os arquivos do plugin; ele não roda `npm install` nem `pip install`. Empacote seu servidor em um único arquivo (no Node, `esbuild --bundle --platform=node`) ou faça commit do que ele precisa. O `npx` funciona, mas baixa o pacote na primeira inicialização, e o servidor tem **30 segundos** para responder ao `initialize`.
- **A rede** passa por um proxy de saída que bloqueia endereços privados e de metadados de nuvem. Os servidores locais de um plugin não alcançam redes privadas, de propósito.
- O computador entra em repouso depois de 5 minutos ocioso, por padrão (as pessoas podem escolher 15, 30 ou 60), e um servidor ocioso é parado depois de 10 minutos; o Casama o inicia de novo na próxima chamada. Guarde o estado em `PLUGIN_DATA`, não na memória.
- Escreva os logs no stderr. O stdout é o canal MCP (uma mensagem JSON-RPC por linha).
- Marque os arquivos executáveis como executáveis no git (`git update-index --chmod=+x bin/server`), ou inicie-os com `node` ou `python3`.

## No computador de uma pessoa

Quando quem instala um plugin tem o app desktop do Casama pareado com **Ferramentas locais (MCP)** ativado, e esse computador está online, a pessoa pode escolher rodar os servidores `stdio` do plugin ali em vez de no computador do bot (`device_id` em `POST /v1/plugins` ou `POST /v1/packs`). Os servidores remotos não são afetados. Então:

- O Casama copia o pacote para `~/.casama/plugins/<name>/` nesse computador, com os dados em `~/.casama/plugin-data/<name>/`; `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` e os caminhos `./` apontam para lá. Essas pastas ficam fora das pastas que a pessoa compartilhou com os bots, então os bots não conseguem editar o código.
- Os segredos e as configurações preenchem o ambiente como no computador do bot. Os comandos rodam no macOS, Windows ou Linux da pessoa, com o que estiver instalado ali, então diga do que seu servidor precisa.
- Só as execuções que agem por essa pessoa podem usar as ferramentas; nos chats de qualquer outra pessoa, elas não são oferecidas, e o bot explica o motivo. Quando o computador está offline, as chamadas avisam.
- Só essa pessoa pode atualizar o plugin ou mudar as configurações dele; qualquer pessoa que gerencia o bot pode removê-lo, o que também o remove do computador.
- A página do plugin mostra “Roda em” com o nome do computador.

## Ferramentas e aprovações

O Casama lista as ferramentas de cada servidor na instalação (ele liga o computador do bot para listar as ferramentas `stdio`) e de novo a cada atualização. O risco de cada ferramenta vem das anotações MCP dela:

| Anotação | Risco |
| --- | --- |
| `readOnlyHint: true` | baixo |
| `destructiveHint: true` | alto |
| nenhuma das duas | médio |

A configuração de autonomia do bot decide quais riscos precisam da aprovação de alguém primeiro (veja [Autonomia e aprovações](/guide/autonomy)), e as pessoas podem mudar o risco de qualquer ferramenta, como em qualquer conexão. Anote com honestidade: uma ferramenta somente leitura que roda sem perguntar torna um plugin agradável de usar.

## Cards para suas ferramentas

O resultado de uma ferramenta normalmente chega à pessoa pelo bot, como texto. Um plugin pode mostrá-lo como um card: um arquivo por ferramenta, `com.casama/cards/<tool>.json`, que indica um card do catálogo que os apps já desenham. Não há widgets novos, nem HTML, nem web views: o card é desenhado de forma nativa, com o visual do próprio app.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** é obrigatório e vale `1`. Um formato mais novo é pulado, então um Casama mais antigo mostra texto.
- **`card`** é um componente do catálogo, e o resto do arquivo são os campos dele: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, os cards ao vivo (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` e os demais; um card preenchido pelo seu plugin indica o seu plugin como fonte e não é atualizado pelo Casama), os cards compostos (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` e os demais) ou os básicos (`Text`, `Image`, `Video`, …). Os campos são os que a ferramenta `ui.show` de um bot aceita (listados em [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), a referência que um bot lê com a ferramenta `ui.catalog`). Para um layout com vários componentes básicos, informe `"components": [ … ]` no lugar (uma lista plana, com um item `"id": "root"`).
- **Vínculos.** `{{result.path}}` lê o resultado da ferramenta: o `structuredContent` MCP dela ou, se não houver, o texto interpretado como JSON. Os caminhos são `result.a.b` ou `result.items[0].name`. Uma string que é só um vínculo mantém o tipo do valor (um número, uma lista, `true`), então `"labels": "{{result.days}}"` dá os rótulos a um gráfico. Um vínculo sem valor deixa de fora um campo opcional; dentro de outro texto, ele fica vazio.
- **Listas.** Na lista de um card (`rows`, `items`, `events`, `messages`, `markers`, …), uma linha com `"each": "result.items"` se repete uma vez por item, com `{{item.x}}` e `{{index}}` (a partir de 0). `"max"` limita a repetição (padrão 20, no máximo 60).
- **`when`** (opcional) é um caminho. O card só aparece quando ele tem um valor (não ausente, vazio, `false` nem uma lista vazia); caso contrário, o resultado continua como texto.
- **Botões** são os que o card já tem e, como todo botão no card de um bot, enviam a resposta da pessoa como mensagem. Um card nunca chama uma ferramenta, então as aprovações e as regras continuam valendo.

Depois que a ferramenta roda, o Casama preenche o card, verifica o card preenchido como verifica o `ui.show` de um bot e o mostra abaixo da resposta. O bot recebe o resultado simples como antes, mais uma linha dizendo que ele foi mostrado como card, para não repeti-lo. Se o card não for preenchido ou não passar (um campo obrigatório faltando, um horário que não está em ISO 8601, linhas demais), o resultado continua como texto e o motivo vai para o log do servidor. Apps anteriores ao componente de um card o pulam, então faça o bot dizer uma linha em texto também.

O verificador recusa um card cujo componente não está no catálogo, um vínculo que ele não consegue preencher (`{{env.HOME}}`, um `{{` sem fechamento, `{{item.x}}` fora de uma linha `each`) ou um campo do tipo errado. Um card recusado é pulado com um aviso (o plugin é instalado mesmo assim), então `plugin-check --strict` falha nele; o plugin-check também lista quais ferramentas têm cards. Retorne `structuredContent` nas suas ferramentas para que os cards não dependam da redação do texto. O [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) mostra um pull request como um card Details e uma lista deles como Results.

## Verificar seu plugin

O `casama-plugin-check` roda as mesmas verificações que o Casama faz na instalação e acrescenta dicas para coisas que instalam bem, mas falhariam no computador do bot (um arquivo faltando, um programa que a imagem não tem, um script que não é executável, arquivos dos quais você não fez commit).

No GitHub, adicione-o ao workflow do seu plugin:

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Ele falha quando o Casama recusaria o plugin e (com o padrão `strict: true`) quando pularia ou ignoraria algo. Localmente (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Os agentes de código podem rodar a mesma verificação pela ferramenta `check_plugin` do [servidor MCP do Casama](/guide/mcp#docs-tools-for-building-on-casama).

Acrescente `--json` para receber o resultado em JSON, e `--strict` para falhar também quando o Casama pularia ou ignoraria algo, como a GitHub Action faz por padrão.

## Publicar e instalar

1. Envie o plugin para um repositório **público** do GitHub. Pode ser o repositório inteiro ou uma pasta dentro dele.
2. Compartilhe o link: `https://github.com/you/my-plugin`, ou uma pasta ou branch com `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. No Casama, abra as configurações do bot → **Plugins** → **Adicionar plugin** e cole o link. O Casama mostra as habilidades, o comando ou endereço de cada servidor, os hosts com que ele se comunica, os segredos de que precisa e eventuais avisos, e então instala aquele commit exato.

**O diretório de plugins:** a tela **Adicionar plugin** de um bot também lista os **Plugins revisados** da [galeria aberta](https://gallery.casama.ai/#plugin). Para listar o seu, abra um pull request em [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) com `plugins/<id>/plugin.json` indicando a pasta do repositório e o commit exato a revisar. Quem o adiciona pelo diretório recebe esse commit; uma versão mais nova é outro pull request que muda o `commit`.

Um bot também pode sugerir um plugin no chat. O card abre a mesma tela de instalação, então a pessoa ainda vê o que ele adiciona e informa os segredos dele.

**Atualizações:** envie um commit novo. As pessoas tocam em **Verificar atualizações** na página do plugin e veem o que mudou (habilidades e servidores adicionados, alterados ou removidos, hosts novos, segredos novos) antes de atualizar. Crie tags para as versões e mantenha `version` atualizado para que a mudança seja fácil de entender.

**Desinstalar** remove as habilidades, os arquivos, os servidores e os segredos do plugin.

### Instalar com a API

Os passos do app correspondem à [API HTTP](/develop/api), o que é prático para testar um plugin a partir de um script. Primeiro veja a prévia; ela indica o commit a instalar:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

A resposta lista `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` e `warnings`. Instale esse commit para um bot, com um valor para cada segredo:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpoint | O que faz |
| --- | --- |
| `GET /v1/plugin-directory` | Os plugins revisados da galeria, cada um com o commit fixado |
| `POST /v1/plugins/preview` | O que um plugin em uma URL do GitHub adicionaria, no commit mais recente ou no `commit` que você passar |
| `POST /v1/plugins` | Instala o plugin para um bot, fixado em um commit |
| `GET /v1/plugins?bot_id=...` | Os plugins de um bot, com o status e as ferramentas de cada servidor |
| `GET /v1/plugins/{id}/update` | O commit mais recente e o que mudaria |
| `POST /v1/plugins/{id}/update` | Atualiza para um commit (`commit`, mais `secrets` para os novos) |
| `DELETE /v1/plugins/{id}` | Desinstala |

## Limites

- Até 400 arquivos e 10 MB por plugin. Links simbólicos ficam de fora.
- Até 100 cards, 64 KB cada, 60 componentes em um card.
- Repositórios públicos do GitHub, ou privados quando o espaço de trabalho tem um segredo `GITHUB_TOKEN` permitido para `api.github.com`.
- Os plugins são instalados por bot, não para um espaço de trabalho inteiro (um [pacote](./packs.md) pode configurar vários bots de uma vez).
- Os servidores `stdio` rodam no computador do bot, ou no computador de quem instalou, pelo app desktop (veja [No computador de uma pessoa](#on-a-person-s-own-computer)). Dois bots com o mesmo plugin em um computador compartilham a pasta dele, então a versão que fica ali é a última instalada ou atualizada.

## Relacionados

- [Pacotes](./packs.md): plugins que trazem bots, rotinas, apps e visuais
- [Habilidades](/guide/skills)
- [MCP hospedado](/guide/mcp)
- [Computadores](/guide/computers): o ambiente em que os servidores `stdio` rodam
- [Autonomia e aprovações](/guide/autonomy)
- [Conexões](/guide/connections)
