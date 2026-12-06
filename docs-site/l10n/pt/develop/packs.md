# Pacotes

Um pacote é um [plugin](./plugins.md) que traz mais do que as habilidades e ferramentas de um bot: bots inteiros, rotinas, apps para conectar, habilidades do espaço de trabalho e visuais, configurados em uma única instalação. Ele continua sendo uma única pasta Agent Plugins 1.0 no GitHub. As partes extras ficam em uma pasta `com.casama/` que outros apps que leem o formato ignoram, então um pacote continua funcionando como um plugin comum em outros lugares.

As pessoas encontram pacotes na prateleira **Pacotes** da galeria, ou colam um link do GitHub em **Galeria > Adicionar um pacote por link**. Antes de qualquer instalação, elas veem cada bot, habilidade, rotina, app e visual, podem desmarcar o que não quiserem, respondem às perguntas do pacote e veem o que ele pode acessar. O Casama instala exatamente o commit que elas viram na prévia.

Comece pelo exemplo, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), ou gere a estrutura de um:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## A pasta

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| Campo | O que faz |
|---|---|
| `format`, `version` | Sempre `"casama.pack"` e `1`. Uma versão mais nova é recusada por servidores mais antigos, em vez de ser lida errado |
| `title` | O nome que as pessoas veem, até 64 caracteres. Sem ele, o `name` do plugin em forma legível (`stand-up-kit` → “Stand up kit”). O `name` do plugin continua sendo a identidade do pacote para atualizações |
| `icon` | O nome de um ícone Lucide para a prateleira |
| `summary` | Uma linha, até 160 caracteres |
| `inputs` | Até 6 perguntas feitas na instalação, no formato da galeria (`text`, `number`, `time`, `choice`...). `{{key}}` em personas, sugestões iniciais, instruções e agendamentos de rotinas é preenchido com a resposta; uma resposta `time` também fornece `{{key.hour}}` e `{{key.minute}}` |
| `needs.apps` | Apps embutidos ou da galeria com que o pacote funciona melhor; as pessoas são convidadas a conectá-los depois da instalação |
| `includes` | Até 12 itens da galeria instalados junto com ele (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), ou outro plugin por `url` e `commit` |
| `workspace_skills` | Habilidades de `skills/` que vão para todo o espaço de trabalho em vez de um bot. Uma habilidade que nenhum bot cita também vai para o espaço de trabalho |
| `examples` | Até 3 sugestões de pedidos, mostradas na prateleira |

Um placeholder sem pergunta correspondente faz o pacote ser recusado; uma pergunta que nada usa gera um aviso. Os arquivos de card (`com.casama/cards/`) não são preenchidos na instalação: os vínculos `{{result…}}` deles são preenchidos com o resultado de uma ferramenta a cada vez que ela roda ([Cards para suas ferramentas](./plugins.md#cards-for-your-tools)).

### Bots

`com.casama/bots/<id>.json` é o formato de bot da galeria mais o que o bot recebe do pacote:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` cita pastas em `skills/`, `routines` cita arquivos em `com.casama/routines/`, e `tools` cita servidores em `mcp.json`. Os bots que citam ferramentas recebem os servidores do plugin; quando nenhum bot cita nenhuma, todos os bots do pacote os recebem.
- `autonomy` é `ask_always` ou `ask_risky`. Um bot de pacote nunca começa totalmente autônomo: `autonomous` é rebaixado para `ask_risky`, com um aviso.
- `rules` só restringe o que o bot pode fazer: `ask` (perguntar antes) ou `hand_off` (uma pessoa faz), por `tool`, `group` ou `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Regras que permitem são puladas. Até 20.
- `knowledge` são até 5 fontes que o bot lê: `website` (um endereço `https`, `max_pages` até 200, 20 por padrão) ou `github` (um repositório do `github.com`). Elas sincronizam diariamente, o que custa um pouco, então a prévia conta as páginas.

### Rotinas

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

Uma rotina roda no bot que a lista; se não houver, no bot que a pessoa escolher; e, se não, no primeiro bot do pacote. As rotinas de um pacote que o Casama não revisou começam desativadas.

### Apps e visuais

`com.casama/apps/<id>/app.json` é o formato de app da galeria mais um `name`. O app de um pacote entra na lista de apps daquele espaço de trabalho como `<pack>.<id>`. Um app não pode usar o nome de um app embutido ou da galeria que fala com outro host.

Os visuais são os arquivos de tema, esquema de cores e papel de parede da galeria mais um `name`. Eles são oferecidos no dispositivo depois da instalação; nunca mudam o visual de ninguém sozinhos.

## O que ele pode acessar

A prévia e o `plugin-check` deduzem, a partir dos arquivos e não da palavra do autor:

- se ele roda código, e em quantos computadores de bots;
- todos os hosts com que os servidores, apps e fontes de conhecimento dele se comunicam;
- os segredos e as configurações que ele pede;
- quantas execuções agendadas por semana as rotinas dele fazem, com as respostas padrão;
- quantas fontes de conhecimento e páginas os bots dele leem.

Uma atualização que vai mais longe (novos hosts, segredos ou servidores) pergunta de novo antes de instalar.

## Instalar, atualizar, remover

- **Instalar** cria bots, habilidades, rotinas e conexões comuns. Os bots passam pelos mesmos limites e pela mesma política de modelos de um bot que você cria. Habilidades do espaço de trabalho exigem um administrador; para qualquer outra pessoa, elas são puladas com um aviso. As regras da galeria do espaço de trabalho (**Configurações > Galeria**) valem: um pacote do diretório pela entrada do plugin (`plugin/<id>`), um link pelo repositório (`repo/<owner>:<repo>`), um arquivo ou link de compartilhamento pelo nome (`pack/<name>`). Quando a aprovação de um administrador é necessária, o pedido inteiro espera por ela.
- **Atualizar** mostra um diff de cada bot, habilidade, rotina, app, visual e servidor. O que você editou continua seu, a menos que você escolha a versão do pacote; o que a versão mais nova removeu fica com você.
- **Remover** tira as ferramentas do pacote e os itens que você não alterou. Os bots ficam, a menos que você peça para removê-los, assim como tudo o que você editou.

## Compartilhar como pacote

Qualquer pessoa pode transformar bots em um pacote: **Compartilhar como pacote** no app, `casama packs export` ou `POST /v1/orgs/{id}/packs/export`. Isso grava as personas dos bots, as habilidades (com os arquivos), as rotinas agendadas, os apps que eles usam (pelo nome, nunca os logins), os plugins (por link e commit) e, opcionalmente, o visual deste dispositivo. Memórias, chats, arquivos e segredos nunca entram. Antes de compartilhar, cada arquivo é verificado em busca de coisas que parecem chaves e dos valores de segredos do próprio espaço de trabalho.

Um link de compartilhamento (`POST /v1/orgs/{id}/packs/share`) funciona por 30 dias para qualquer pessoa conectada, e pode ser encerrado antes ou denunciado.

## Verificar

```sh
npx @casama/plugin-check my-kit --strict
```

Ele imprime os bots, habilidades, rotinas, apps, visuais, regras, perguntas e o alcance do pacote, e falha em tudo o que o Casama recusaria. O workflow do GitHub gerado por `casama init` roda a mesma verificação em cada push.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | O que um pacote traz: informe `url` (e `commit`), `gallery_id`, `share_token` ou `files` |
| `POST /v1/packs` | Instalar: a mesma origem mais `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 instalado, 202 aguardando um administrador |
| `GET /v1/packs?org_id=` | Os pacotes instalados, com cada item e se você o editou |
| `GET`/`POST /v1/packs/{id}/update` | A versão mais nova como um diff; aplique com `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Remover |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Compartilhar como pacote |
| `GET`/`DELETE /v1/pack-shares/{token}` | A prévia de um link de compartilhamento; encerrá-lo |
| `GET /v1/gallery/packs` | A prateleira Pacotes |

Também: `casama packs preview|install|list|update|remove|export` na [CLI](./cli.md), `client.packs` no [cliente TypeScript](./typescript.md), `client.packs` no [SDK Dart](./sdk.md), e `list_packs`, `preview_pack` e `install_pack` via MCP.

## Limites

5 bots, 30 habilidades, 20 rotinas, 12 apps, 12 visuais, 12 inclusões, 6 perguntas, 20 regras e 5 fontes de conhecimento por bot; os limites de plugin (400 arquivos, 10 MB) valem para a pasta inteira.
