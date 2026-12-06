# Formato das entradas da galeria

A [galeria](https://gallery.casama.ai) é uma pasta de itens à qual qualquer pessoa pode adicionar algo por pull request em [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Um verificador transforma as pastas em alguns arquivos JSON que os servidores do Casama, o app e a galeria na web leem. Esta página descreve as pastas, cada campo do `item.json`, os testes de habilidade, os kits iniciais e os arquivos que o verificador gera. Qualquer pasta organizada da mesma forma é um catálogo válido, então você pode manter o seu.

## Pastas

Cada item é uma pasta com o nome do seu id (letras minúsculas, dígitos e hifens):

| Tipo | Pasta | Arquivos ao lado de `item.json` | Licenças |
| --- | --- | --- | --- |
| Tema | `themes/<id>/` | `theme.json` | CC0-1.0 ou CC-BY-4.0 |
| Esquema de cores | `schemes/<id>/` | `scheme.json` | CC0-1.0 ou CC-BY-4.0 |
| Papel de parede | `wallpapers/<id>/` | `wallpaper.json`, a imagem dele | CC0-1.0 ou CC-BY-4.0 |
| Habilidade | `skills/<id>/` | `SKILL.md`, os arquivos que ela usa, `tests.json` opcional | MIT ou Apache-2.0 |
| App | `apps/<id>/` | `app.json`, `logo.svg` opcional | CC0-1.0 |
| Bot inicial | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 ou CC-BY-4.0 |
| Ideia de rotina | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 ou CC-BY-4.0 |
| Plugin | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Kit inicial | `sets/<id>/` | `set.json` | CC0-1.0 ou CC-BY-4.0 |

Os documentos de cada tipo (`theme.json`, `app.json`, `bot.json` e os demais) estão descritos no [README](https://github.com/stackwares/casama-gallery#readme) do catálogo.

### Imagens de capa

Habilidades, bots iniciais, ideias de rotina, plugins e kits iniciais podem ter uma capa ilustrada opcional, `cover.webp`, ao lado de `item.json`. Ela precisa ser uma imagem WebP de verdade, quadrada, com 256 a 1024 px de lado e no máximo 80 KB. A capa é só apresentação: ela fica fora de `files`, `sha256` e `size` do item, então adicionar ou trocar uma nunca muda o hash do item nem aparece como atualização. Quando ela existe, o registro do índice ganha `cover` (por exemplo `"sets/founder-kit/cover.webp"`, relativo à raiz do catálogo), e o servidor entrega ao app uma URL absoluta no próprio endereço do catálogo. O app a mostra nos cards da galeria e nos seletores.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Campo | Formato | Regra |
| --- | --- | --- |
| `name` | string | De 1 a 60 caracteres. |
| `author` | `{ name, url?, handle? }` | `name` com até 80 caracteres, `url` em https. `handle` (`[a-z0-9-]`, até 39) agrupa os itens do autor em uma página de autor; sem ele, os itens são agrupados por um slug do nome. |
| `license` | string | Uma das licenças do tipo, listadas acima. |
| `tags` | string[] | Até 8, cada uma `[a-z0-9-]` com até 24 caracteres. |
| `category`, `icon` | string | A categoria de uma habilidade no catálogo (obrigatória para habilidades) e o nome de um ícone Lucide. |
| `featured` | booleano | Aparece como destaque. |
| `pick` | string | Até 140 caracteres: por que é um destaque. Só com `featured: true`. |
| `retired` | booleano | Fica oculto nas listas; quem já adicionou continua com ele. |
| `replaced_by` | `{ type, id }` | Para um item aposentado, o que usar no lugar. Precisa existir. |
| `version` | inteiro | Começa em 1. Aumente quando o item mudar de um jeito para o qual as pessoas devam atualizar. |
| `added` | `YYYY-MM-DD` | **Obrigatório.** O dia em que entrou na galeria. |
| `updated` | `YYYY-MM-DD` | Opcional. O padrão é a data mais recente do changelog; se não houver, `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Do mais novo para o mais antigo, com versões decrescentes e a primeira igual a `version`. Obrigatório quando `version` passa de 1. `note` com até 160 caracteres. `breaking: true` faz o app perguntar antes de atualizar. |
| `examples` | string[] | De 1 a 3 prompts de até 160 caracteres que as pessoas podem testar. Habilidades, apps e bots. |
| `access` | objeto | O que o item pode acessar. Habilidades, apps, rotinas, bots e plugins. Veja abaixo. |
| `needs` | `{ apps?, skills? }` | Do que uma rotina ou um bot precisa antes. Veja abaixo. |
| `inputs` | question[] | Até 6 perguntas feitas quando uma rotina ou um bot é adicionado. Veja abaixo. |
| `remix_of` | `{ type, id }` | O item da galeria em que ele se baseia. Precisa existir. |
| `min_app`, `min_server` | `x.y.z` | A versão mínima do app ou do servidor que pode usá-lo. Apps mais antigos o ocultam; servidores mais antigos o deixam de fora. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Aparece na fileira sazonal entre essas datas. Pode atravessar a virada do ano (`12-01` a `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` e `writes`: até 8 frases simples de no máximo 40 caracteres cada, escritas para a pessoa que vai adicioná-lo (“arquivos que você compartilha”, “cria e edita arquivos do Word”).
- `runs_code` e `computer`: se ele roda código e precisa do computador do bot. Uma habilidade que traz scripts (arquivos `.py`, `.sh`, `.js` e similares) sempre recebe os dois, e informar `false` é um erro.
- `credits`: `none`, `low`, `medium` ou `high`, uma estimativa aproximada do custo de uma execução.

Quando uma atualização amplia o `access` (uma nova leitura ou escrita, ou código onde não havia nenhum), o app mostra a diferença e pergunta antes de atualizar.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` são ids de apps da galeria ou de apps embutidos (`gmail`, `google_calendar`, `slack`, `github` e os demais). `skills` são ids de habilidades da galeria. Instalar o item instala as habilidades também e guia a pessoa na conexão de cada app.

### inputs

Perguntas feitas quando uma rotina ou um bot é adicionado. Cada resposta preenche `{{key}}` no `instructions_md` de uma rotina ou na `persona` e nos `starters` de um bot.

| Campo | Regra |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, único. |
| `label` | De 1 a 60 caracteres. |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24 horas) ou `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Só para `choice`: de 2 a 8 opções de no máximo 60 caracteres. |
| `default` | Obrigatório, de 1 a 120 caracteres, compatível com o tipo. O formulário começa com ele, e os servidores anteriores aos inputs o usam. |
| `help` | Opcional, até 120 caracteres. |

Um input `time` chamado `time` também pode definir o agendamento de uma rotina:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Todo placeholder precisa de um input, e todo input precisa ser usado. As respostas não podem conter `{` nem `}`.

## Testes de habilidade

A pasta de uma habilidade pode ter um `tests.json` com 1 a 5 casos:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` tem até 500 caracteres, e `expect`, um critério em palavras simples, até 300. O arquivo faz parte da habilidade como qualquer outro. No repositório do Casama, `node scripts/gallery-skill-tests.mts` roda cada prompt com a habilidade carregada e faz um modelo conferir a resposta com `expect` (precisa de `OPENROUTER_API_KEY`; `GALLERY_TEST_MODEL` e `GALLERY_JUDGE_MODEL` escolhem os modelos). Ele gera o `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Uma habilidade que passou na versão atual recebe `tested: { version, date }` no registro, que o app mostra como **Revisado**.

## Kits iniciais

`sets/<id>/set.json` agrupa itens que as pessoas costumam adicionar juntos:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` com até 200 caracteres, `icon` com um nome do Lucide, e de 2 a 12 itens do tipo `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` ou `plugin`. Cada um precisa estar na galeria e não estar aposentado. As `tags` de um kit (em `item.json`) também são as palavras de correspondência dele no onboarding: um kit cujas tags têm palavras em comum com o que a pessoa diz que quer fazer é sugerido. Dê pelo menos três tags a um kit.

## Listas

`lists/<id>.json` guarda conteúdo que o Casama lê no lugar da cópia embutida (D-372). Não é um item: não tem pasta nem `item.json`, só um `name`, uma `version`, uma data `updated` e os campos da lista. Uma lista que não pode ser lida, ou um campo omitido, volta para a cópia embutida, e o texto da galeria só aparece no app em inglês.

| Arquivo | Contém |
| --- | --- |
| `search-words.json` | `words`: palavras extras que uma busca na galeria também encontra, `{ "email": ["mail", "inbox"] }`, até 12 por chave. Lido pelo app, pelo `gallery.search` dos bots e pelo servidor MCP. |
| `welcome.json` | `focus`: as opções do chat de boas-vindas por id fixo (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), cada uma com `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), até 4 `starters` (ids de bots) e 4 `apps`. |
| `starters.json` | Sugestões iniciais para telas vazias: `library` (até 9 com `id`, `label`, `prompt`, `icon` do Lucide, `hue`), `tasks` e `support` (até 6 com `id`, `text`). |
| `app-curation.json` | Campos de exibição só para apps embutidos: `apps` (`id`, `name` opcional, `description`, `color`, `featured`), `order` e `starter_apps` (até 8 ids para um chat vazio). Login, escopos e endereços de servidor ficam no código. |

O verificador os grava em `lists.json` como registros `{ type: "list", id, name, version, updated, document }`. Os servidores leem `lists.json` só da galeria principal, nunca de um catálogo adicionado.

Os 26 bots iniciais embutidos no Casama também ficam em `bots/` com os próprios ids, e a cópia da galeria prevalece sobre a embutida.

## Pacotes

Um pacote é listado como qualquer plugin: uma entrada `plugins/<id>/plugin.json` fixada em um commit revisado. Quando a pasta nesse commit tem um `com.casama/pack.json`, o servidor o mostra na prateleira **Pacotes** com o que há dentro (calculado a partir da pasta, em cache por commit), e os kits iniciais aparecem na mesma prateleira. Instalar um pacote do diretório conta para o uso e as recompensas da entrada do plugin. Veja [Pacotes](/develop/packs) para conhecer o formato.

## Arquivos que o verificador gera

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Arquivo | Contém |
| --- | --- |
| `index.json` | Temas, esquemas de cores, papéis de parede e habilidades. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Os outros tipos, um arquivo para cada. |
| `lists.json` | As [listas](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Os prompts de aviso e de configuração: `{ schema: 1, items: [{ id, version, text }] }` (veja [Prompts](#prompts)). |
| `prompts/versions.json` | A versão de cada prompt e o sha256 do texto dele; um texto alterado recebe a versão seguinte. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` sobre todos os arquivos acima. `created` é a data `updated` mais recente do catálogo. |
| `manifest.sig` | Gerado na CI por `node sign.mjs`, nunca entra em commit. |

O `index.json` só contém os quatro tipos originais, porque apps e servidores anteriores aos outros tipos não conseguem lê-los; cada tipo novo ganha um arquivo próprio. Todo arquivo de lista é `{ "schema": 1, "items": [...] }`, e cada registro tem esta cara:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

Os campos só aparecem quando o item os tem: `category`, `icon`, `description`, `requires` (o que um visual precisa do app), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` e `tested`. `document` é o que um card ou uma instalação precisa sem outra requisição; para uma rotina ou um bot com inputs, ele vem com os valores padrão preenchidos, e `template` mantém os campos com os placeholders. `sha256` cobre todos os arquivos da pasta (caminho ordenado, tamanho e bytes), e as instalações o conferem.

## Agentes de código

`coding-agents.json` é a lista de [agentes de código](/guide/coding-agents) que os bots podem usar. O Casama a escreve; pull requests de fora são recusados, e o verificador a valida, mas nunca a reescreve. Um servidor só a lê da galeria principal, só quando o manifesto assinado a cobre, e, caso contrário, usa a lista embutida. Uma entrada que o servidor não consegue ler, ou uma com `min_server` mais novo que ele, é pulada, e a entrada embutida com esse id é mantida.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` tem um template para cada lugar em `where` (`my_computer`, `bot_computer`). Os únicos placeholders são `{task}`, `{folder}` e `{result_file}`, como palavras inteiras; o servidor coloca os valores deles entre aspas. Todo comando em um template começa com `bin`; aspas, `;`, `&&`, `||`, `|` e redirecionamentos como `2>&1` são permitidos, enquanto `$`, crases e outros placeholders não são.
- `result`: `json_result`, `marker` (com `{result_file}`), `json_field:<name>`, `stream_json` ou `tail`.
- Opcionais: `browser` (`claude` ou `codex`, as flags das ferramentas de navegador), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Agentes que não sejam Claude Code, Codex, Cursor, Pi e T3 Code precisam de um Permitir em cada computador.

## Prompts

`prompts/<id>.md` guarda o texto que os bots seguem nos avisos e na entrevista de configuração (D-374). Um servidor lê o `prompts.json` do catálogo principal a cada 15 minutos, nunca de uma fonte extra, e usa a cópia embutida para qualquer prompt que esteja faltando ou falhe na verificação, então um pull request revisado muda o que todos os bots fazem sem precisar de deploy.

| Id | Usado para |
| --- | --- |
| `checkin.brief` | O resumo da manhã. |
| `checkin.scan` | As verificações dos avisos. |
| `checkin.setup_scan` | Acrescentado à primeira verificação depois da configuração. |
| `checkin.reason.connection`, `checkin.reason.event` | Acrescentado a uma verificação iniciada por uma conexão de app ou por uma mudança em um app. |
| `setup.guide` | A entrevista de configuração. |

As partes que o código verifica não estão nesses arquivos e não podem estar: a linha de abertura do resumo ("Write my morning brief for today."), a da verificação ("Check-in scan."), as respostas "Quiet day" e `NOTHING_NEW` e o "You're all set." do resumo da configuração. O servidor as acrescenta em volta do texto, e o verificador recusa um arquivo que as contenha. Os textos têm de 20 a 8000 caracteres.

`node check.mjs` dá a um prompt alterado a versão seguinte; `--check` falha quando `prompts.json` ou `versions.json` está desatualizado. Um pull request que altera um prompt roda as avaliações de prompt contra um modelo real (`packages/evals/src/prompts.ts`, o job `prompts` em `.github/workflows/evals.yml`): um resumo tranquilo ainda começa com "Quiet day", uma verificação vazia ainda responde `NOTHING_NEW`, e a entrevista de configuração ainda abre com um card. Elas também rodam toda noite. Manualmente:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Assinatura

Um servidor Casama confere o `manifest.sig`, uma assinatura Ed25519 em base64 sobre os bytes exatos do `manifest.json`, com a chave pública do catálogo, e depois confere cada arquivo JSON que lê com os hashes do manifesto. Para assinar seu próprio catálogo:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` é um PEM PKCS8 ou uma semente bruta de 32 bytes em base64; a chave pública são os 32 bytes brutos em base64. Guarde a chave privada nos segredos da sua CI, nunca no repositório.

## Relacionados

- [Formato de template de bot](/develop/bot-templates)
- [Plugins](/develop/plugins)
- [Criar com agentes de IA](/develop/agents): a habilidade `casama-gallery` adiciona itens para você
