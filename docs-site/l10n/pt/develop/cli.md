# CLI

`casama` é o cliente de linha de comando do Casama. Ele conversa com qualquer servidor Casama: entra na conta, gerencia espaços de trabalho e as pessoas deles, chaves de modelo e bots, conversa com um bot e acompanha o trabalho dele, lê e gerencia conversas, aprovações, rotinas, tarefas, monitoramentos, memória, habilidades, plugins, apps, segredos, conhecimento, canais, projetos, a Biblioteca e a cobrança, acessa o computador de um bot, move rotinas e habilidades como arquivos e roda seu próprio servidor. Todo comando pode imprimir JSON para scripts.

## Instalação

### Homebrew (macOS e Linux)

```sh
brew install stackwares/tap/casama
```

### Binários das versões

Cada versão da CLI no [GitHub](https://github.com/casama-ai/casama-releases/releases) (com a tag `cli-v<version>`) tem um binário nativo para cada plataforma, com um arquivo de checksum SHA-256 ao lado:

| Plataforma | Arquivo |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

O binário é autossuficiente: não precisa do runtime do Dart.

### A partir do código-fonte

Com o [SDK do Dart](https://dart.dev/get-dart) 3.13 ou mais recente e um clone do repositório:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Conectar e entrar

A CLI conversa com o Casama Cloud (`https://api.casama.ai`) até você apontá-la para outro lugar. Para o seu próprio servidor, salve o endereço dele uma vez e depois entre:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` pede sua senha (ou lê `CASAMA_PASSWORD`). Se sua conta tem login em duas etapas, ele pede o código do seu app autenticador (ou aceita `--code` ou `CASAMA_2FA_CODE`). Com `--magic-link`, ele envia um código de uso único para o seu e-mail e pede que você o digite, em vez de usar uma senha. Em um script, entre com um código em duas execuções: `casama login -e <email> --magic-link </dev/null` envia o e-mail e para (não há código na entrada), e depois `casama login -e <email> --magic-code <code>` entra sem enviar outro.

A maioria dos comandos trabalha em um espaço de trabalho. Defina um padrão para não precisar passar `--org` toda vez:

```sh
casama org list
casama org use acme
```

### Onde ficam as configurações

| Arquivo | O que tem nele |
| --- | --- |
| `~/.config/casama/config.json` | O `api_url` salvo e a `org` padrão |
| `~/.config/casama/session.json` | Sua sessão (tokens de acesso e de renovação), que só você pode ler |

No Windows, a pasta é `%APPDATA%\casama`. Defina `CASAMA_CONFIG_DIR` para usar outra pasta, por exemplo uma por servidor. A CLI renova a sessão sozinha; `casama logout` a apaga.

O endereço da API vem, nesta ordem, de: `--api`, `CASAMA_API_URL`, o `api_url` salvo e, por fim, `https://api.casama.ai` (Casama Cloud). `casama config` mostra o que está em uso.

## Opções globais

| Opção | Significado |
| --- | --- |
| `--api <url>` | URL base da API para este comando |
| `--json` | Imprime JSON em vez de texto (veja [Scripts](#scripting-with-json)) |
| `--version` | Imprime a versão da CLI |
| `-h`, `--help` | Ajuda para qualquer comando, também `casama help <command>` |

Coloque as opções globais antes do comando: `casama --json bot list`.

Muitos comandos aceitam `--org` (`-o`): o slug ou id de um espaço de trabalho. Sem ele, usam o padrão de `casama org use`. Os bots podem ser indicados pelo id ou pelo nome (sem diferenciar maiúsculas e minúsculas).

Comandos que excluem, revogam, redefinem ou gastam dinheiro só dizem o que fariam, a menos que você passe `--yes` (`-y`). Com `--json`, eles imprimem `{"would": ..., "confirm": "--yes"}`. Opções de texto longo (`--persona`, `--instructions`, `--notes` e similares) aceitam `@file` para ler o texto de um arquivo.

## Comandos

### Conta e login

| Comando | O que faz |
| --- | --- |
| `casama config [--api-url <url>]` | Mostra o endereço da API e a pasta de configuração; com `--api-url`, salva o endereço |
| `casama signup --email <email> [--password <pw>]` | Cria uma conta. Se o servidor enviar um e-mail de confirmação, confirme e depois entre. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Entra na conta. `-e` é a forma curta de `--email`. `--code` é o código do login em duas etapas; `--magic-code` é o código de uso único enviado por e-mail. |
| `casama logout` | Esquece a sessão guardada |
| `casama whoami` | Seu e-mail e seus espaços de trabalho, com o seu papel em cada um |
| `casama pair` | Mostra um QR code que conecta um celular como você, no servidor para o qual esta CLI aponta. Funciona uma vez, por cinco minutos. Não compartilhe: quem escanear entra como você. |
| `casama account export [-o <file.zip>]` | Baixa tudo o que você pode ver como um ZIP de arquivos JSON (padrão `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Exclui sua conta e os espaços de trabalho dos quais você é o único proprietário, depois de um período de carência. Pede que você digite seu e-mail, a menos que você passe `--confirm`. |

`--email` também pode vir de `CASAMA_EMAIL`, e `--password`, de `CASAMA_PASSWORD`.

`pair` funciona com qualquer servidor, inclusive o Casama Cloud. Se o servidor só responde no seu próprio computador ou rede, `pair` avisa: um celular em outro lugar precisa primeiro de [acesso remoto](#self-hosting-selfhost) (`casama selfhost remote on`).

### Espaços de trabalho: `org` e `invite`

| Comando | O que faz |
| --- | --- |
| `casama org list` | Seus espaços de trabalho: slug, nome e papel |
| `casama org create <name> [--slug <slug>]` | Cria um espaço de trabalho; você vira o proprietário |
| `casama org use <slug or id>` | Define o espaço de trabalho padrão para os outros comandos |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Convida alguém para o espaço de trabalho padrão, ou para `--org` (o papel padrão é `member`) |
| `casama invite accept <token>` | Entra em um espaço de trabalho com um token de convite |
| `casama org members` | As pessoas do espaço de trabalho e seus papéis |
| `casama org invites` | Convites por e-mail pendentes |
| `casama org invite-resend <invite id>` | Envia de novo o e-mail de um convite pendente |
| `casama org invite-revoke <invite id> [--yes]` | Cancela um convite pendente |
| `casama org invite-batch <file> [--role member\|admin]` | Convida várias pessoas a partir de um arquivo de endereços de e-mail |
| `casama org invite-links` | Links de convite pelos quais as pessoas podem entrar |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Cria um link de convite |
| `casama org invite-link-delete <link id> [--yes]` | Desativa um link de convite |
| `casama org requests` | Pessoas esperando para entrar por um link que exige aprovação |
| `casama org request <request id> approve\|deny` | Aprova ou recusa um pedido de entrada |
| `casama org rename <new name>` | Muda o nome do espaço de trabalho |
| `casama org settings [key=value ...]` | Mostra as configurações do espaço de trabalho, ou muda algumas |
| `casama org mcp-keys` | Chaves que outras ferramentas usam para acessar o espaço de trabalho via MCP |
| `casama org mcp-key-create <name>` | Cria uma chave MCP. A chave aparece uma única vez. |
| `casama org mcp-key-delete <key id> [--yes]` | Revoga uma chave MCP; as ferramentas que a usam param de funcionar |
| `casama org git-sync` | Mostra a sincronização com Git dos arquivos do espaço de trabalho |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Define ou muda o repositório Git com que os arquivos do espaço de trabalho se sincronizam |
| `casama org git-sync-run` | Sincroniza com o Git agora |
| `casama org git-sync-off [--yes]` | Remove a configuração de sincronização com Git |
| `casama org encryption` | Mostra o status de criptografia do espaço de trabalho. Mudanças de chave são só pela API. |

Todos os comandos `org`, exceto `list`, `create` e `use`, aceitam `--org`. Quando o servidor não tem provedor de e-mail, `org invite` imprime a linha `casama invite accept <token>` para você mesmo enviar à pessoa.

### Chaves de modelo: `credential`

As chaves de modelo ficam guardadas no cofre do servidor e nunca mais são exibidas. `key` é um alias de `credential`.

| Comando | O que faz |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Adiciona uma chave. Pede a chave (ou lê `CASAMA_MODEL_KEY`) quando falta `--key`. `--label` tem como padrão `Default`. |
| `casama credential list` | As chaves do espaço de trabalho: id, provedor, rótulo, últimos 4 caracteres e status do teste. Um plano do ChatGPT mostra a conta e o status dele. |
| `casama credential test <id> [--model <model>]` | Testa uma chave com uma chamada de um token. Sai com 1 se falhar. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Conecta seu plano do ChatGPT no navegador para seus bots rodarem nele em vez de uma chave de API. Só você pode usar o plano. `--no-browser` só imprime o link. |
| `casama credential remove <id>` | Exclui uma chave (um login do ChatGPT é revogado antes) |

`add`, `list` e `chatgpt` aceitam `--org`. `--provider` é um destes: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Para `openai_compatible`, passe `--base-url` (por exemplo, `http://localhost:11434/v1`); a chave é opcional. Conecte o `chatgpt` com `credential chatgpt`, não com `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Bots: `bot`

| Comando | O que faz |
| --- | --- |
| `casama bot list` | Os bots que você pode usar: id, nome, status, modelo principal e visibilidade |
| `casama bot create <name> --credential <id> [options]` | Cria um bot |
| `casama bot show <bot>` | O modelo, a autonomia, o orçamento, a visibilidade e a persona de um bot |
| `casama bot export <bot> [--out <file>] [--memories]` | O bot como arquivo compartilhável. Ele não tem chaves, e as memórias só vão com `--memories`. Imprime o arquivo, a menos que `--out` seja informado. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Cria um bot a partir de um arquivo gerado por `bot export`. As memórias e as rotinas vêm junto, a menos que você as desative. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Cria um link que permite que outra pessoa adicione uma cópia do bot. Funciona por 30 dias por padrão (de 1 a 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Mostra os avisos proativos do bot, ou os altera: o horário do resumo diário, a frequência das verificações (de 1 a 24 horas) e o máximo a gastar por dia (até 100) |
| `casama bot starters <bot>` | As primeiras mensagens sugeridas para o chat vazio do bot |

Opções de `bot create`:

| Opção | Significado |
| --- | --- |
| `-k`, `--credential <id>` | Chave de modelo para os modelos do bot (obrigatória) |
| `-m`, `--model <model>` | Modelo principal. O padrão é o modelo padrão do servidor para o provedor da chave ou, quando não há um (um plano do ChatGPT, um endpoint personalizado), o primeiro modelo que a chave lista. |
| `--fallback <model>` | Um modelo reserva na mesma chave; repita para adicionar mais, em ordem |
| `--cheap-model <model>` | Um modelo mais barato para resumos, memória e avisos. Sem ele, os resumos e a memória usam o modelo pequeno do provedor (recorrendo ao principal), e os avisos usam o principal. |
| `--persona <text>` | Instruções, ou `@file.md` para lê-las de um arquivo |
| `--autonomy <level>` | `ask_always`, `ask_risky` (padrão) ou `autonomous` |
| `--private` | Só você pode ver e usar o bot |
| `--run-budget <usd>` | O máximo que uma única execução pode gastar |
| `--daily-budget <usd>` | O máximo que o bot pode gastar em um dia |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Chat: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Com uma mensagem, `chat` a envia, acompanha a execução em streaming e sai. Sem mensagem, ele abre um chat interativo; uma linha vazia, `/exit` ou `/quit` encerra. Cada chamada começa uma conversa nova e imprime o id dela; passe `-c <id>` (`--conversation`) para continuar uma.

A resposta vai para o stdout. Os passos de ferramenta (`→ tool`, `✓ result`, `✗ error`), as memórias, as habilidades e o resumo de custo vão para o stderr, então você pode encaminhar só a resposta:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

Em um terminal, pressione Ctrl+C uma vez para cancelar a execução, duas para sair. (No Windows, Ctrl+C fecha a CLI sem cancelar a execução; use `casama runs cancel`.)

### Conversas: `chats`

| Comando | O que faz |
| --- | --- |
| `casama chats list <bot>` | As conversas de um bot, das mais novas para as mais antigas |
| `casama chats show <conversation id> [--limit <n>]` | Imprime uma conversa: quem, quando e o que foi dito. `-n` é a forma curta de `--limit`: só as `n` mensagens mais recentes. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Baixa uma conversa (Markdown por padrão). Imprime a conversa, a menos que `--out` seja informado. |
| `casama chats rename <conversation id> <title>` | Dá um novo título a uma conversa |
| `casama chats share <conversation id> [--stop]` | Cria um link público somente leitura; `--stop` faz o link parar de funcionar |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Edita uma mensagem enviada. A conversa se ramifica ali e o bot responde de novo. |
| `casama chats branch <conversation id> --from <message id>` | Muda para o ramo que contém uma mensagem (criado ao editar uma mensagem) |
| `casama chats message-delete <conversation id> <message id> --yes` | Exclui uma mensagem |
| `casama chats delete <conversation id> --yes` | Exclui uma conversa |
| `casama chats clear <bot> --yes` | Exclui todas as conversas de um bot |

`list` e `clear` aceitam `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Execuções: `runs`

| Comando | O que faz |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Acompanha os eventos de uma execução em streaming até ela terminar, começando depois de `seq` (padrão 0) |
| `casama runs cancel <run id>` | Cancela uma execução e as execuções auxiliares que ela iniciou |
| `casama runs show <run id>` | Uma execução: status, bot, tempos e custo |
| `casama runs usage <run id>` | O que uma execução usou e quanto custou |

`runs watch` recupera os eventos que você perdeu, depois acompanha ao vivo, e reconecta sozinho se a conexão cair.

### Aprovações: `approvals`

| Comando | O que faz |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Aprovações que os bots estão pedindo (padrão `pending`) |
| `casama approvals approve <approval id> [--always]` | Permite o que um bot está pedindo para fazer; `--always` também permite essa ferramenta daqui em diante |
| `casama approvals deny <approval id>` | Recusa |

### Rotinas: `routines`

| Comando | O que faz |
| --- | --- |
| `casama routines list [--bot <bot>]` | As rotinas do espaço de trabalho, ou as de um bot |
| `casama routines show <routine id>` | Uma rotina: agendamento, estado e instruções |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Cria uma rotina para um bot |
| `casama routines edit <routine id> [options]` | Altera uma rotina. Só as opções que você passar mudam. |
| `casama routines run <routine id> [--watch]` | Executa uma rotina agora; `-w` acompanha a execução em streaming até ela terminar |
| `casama routines delete <routine id> --yes` | Exclui uma rotina |

Opções de `routines create` e `routines edit`:

| Opção | Significado |
| --- | --- |
| `--name <name>` | Nome da rotina |
| `--schedule <cron>` | Agendamento cron, como `"0 9 * * 1-5"` (dias úteis às 9h) |
| `--at <time>` | Executa uma única vez neste horário, como `2026-12-31T09:00:00Z` |
| `--instructions <text>` | O que o bot deve fazer, ou `@file` |
| `--timezone <zone>` | Fuso IANA, como `Europe/Berlin` |
| `--ends-at <date>` | Para depois desta data |
| `--max-runs <n>` | Para depois deste número de execuções |
| `--notify`, `--no-notify` | Avisa você quando terminar |
| `--enable`, `--disable` | Só em `edit`: ativa ou desativa a rotina |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Tarefas: `tasks`

| Comando | O que faz |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | As tarefas do espaço de trabalho. As concluídas ficam ocultas, a menos que você passe `--all`. `-s` é a forma curta de `--status`. |
| `casama tasks add <title> [options]` | Adiciona uma tarefa |
| `casama tasks edit <id> [options]` | Altera uma tarefa. Só as opções que você passar mudam. |
| `casama tasks done <id>` | Marca uma tarefa como concluída |
| `casama tasks comment <id> <text>` | Adiciona um comentário |
| `casama tasks comments <id>` | Mostra os comentários de uma tarefa |
| `casama tasks delete <id> --yes` | Exclui uma tarefa e os comentários dela |

Opções de `tasks add` e `tasks edit`:

| Opção | Significado |
| --- | --- |
| `--title <title>` | Só em `edit`: novo título |
| `--bot <bot>` | Passa a tarefa para este bot (nome ou id) |
| `--due <date>` | Data de entrega, como `2026-12-01` |
| `--notes <text>` | Detalhes, ou `@file` |
| `--status <status>` | `todo` (padrão em `add`), `in_progress`, `in_review`, `blocked` ou `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` ou `none` |
| `--label <label>` | Só em `add`: um rótulo; repita para adicionar mais |
| `--done` | Só em `edit`: marca como concluída |

### Monitoramentos: `watchers`

Um monitoramento verifica uma página e acorda um bot quando ela muda.

| Comando | O que faz |
| --- | --- |
| `casama watchers list <bot>` | Os monitoramentos de um bot |
| `casama watchers add <bot> <url> [options]` | Monitora uma página |
| `casama watchers edit <id> --pause\|--resume` | Para de verificar por enquanto, ou volta a verificar |
| `casama watchers delete <id> --yes` | Para e exclui um monitoramento |

Opções de `watchers add`:

| Opção | Significado |
| --- | --- |
| `--name <name>` | Um nome para o monitoramento (padrão: o endereço) |
| `--anchor <text>` | Compara a partir deste texto (um rótulo logo antes da parte que importa) |
| `--chars <n>` | Quantos caracteres depois da âncora comparar |
| `--condition <words>` | O que conta como uma mudança que vale acordar o bot, em palavras |
| `--every <minutes>` | Verifica a cada este número de minutos |
| `--where server\|mine` | `server` lê páginas públicas; `mine` lê páginas com login no seu próprio navegador |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Memória: `memory`

| Comando | O que faz |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | As memórias de um bot, as fixadas primeiro (marcadas com `*`). `-s` é a forma curta de `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Muda o texto de uma memória ou a fixa para que seja sempre lembrada |
| `casama memory delete <bot> <memory id> --yes` | Faz um bot esquecer uma memória |
| `casama memory import <bot> <file or -> [--dry-run]` | Salva memórias a partir da resposta que outro assistente deu ao `import-prompt`; `-` lê a entrada padrão. `--dry-run` mostra o que seria salvo e não salva nada. |
| `casama memory import-prompt` | Imprime um prompt para colar em outro assistente (ChatGPT, Claude), para ele listar o que sabe sobre você |

### Uso: `usage`

| Comando | O que faz |
| --- | --- |
| `casama usage [--period day\|month]` | Custo e tokens por bot desde o início do dia ou do mês (padrão `month`). O tempo de computador em que nenhum bot rodou aparece em uma linha própria. |

### Computadores: `computer`

Todo comando `computer`, exceto `status`, age sobre um computador: `--computer <id>` (`-c`), ou o computador da equipe do espaço de trabalho quando você o omite. Todos aceitam `--org`.

| Comando | O que faz |
| --- | --- |
| `casama computer status` | Os computadores do espaço de trabalho: id, nome, estado, perfil e última atividade |
| `casama computer start` | Liga o computador ou o acorda do modo de repouso |
| `casama computer stop` | Salva os arquivos dele no armazenamento e o coloca em repouso |
| `casama computer shell` | Abre um terminal interativo nele; digite `exit` para sair |
| `casama computer files ls [path]` | Lista uma pasta |
| `casama computer files get <path> [-O <local file>]` | Baixa um arquivo para o stdout, ou para um arquivo com `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Envia um arquivo |
| `casama computer files rm <path>` | Exclui um arquivo |
| `casama computer checkpoints` | Pontos de restauração, dos mais novos para os mais antigos |
| `casama computer restore <checkpoint id>` | Volta para um ponto de controle. Isso substitui os arquivos do computador. |
| `casama computer checkpoint [--label <name>]` | Cria um ponto de restauração agora (rótulo padrão `Saved from the CLI`) |
| `casama computer restart` | Entra em repouso e liga de novo. Os arquivos são mantidos. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Redefine para um sistema novo, mantendo seus arquivos. `--erase` também esvazia a pasta pessoal, como um computador novo. Um ponto de restauração é salvo antes, a menos que você passe `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Reinicia agora no sistema mais novo. Os arquivos são mantidos; janelas e programas abertos são fechados. `--force` reinicia mesmo com um comando em andamento. |
| `casama computer processes` | Os programas rodando no computador |
| `casama computer kill <pid>` | Encerra um programa pelo PID (veja `processes`) |
| `casama computer screenshot [-O <file>]` | Salva uma imagem da tela (padrão `screenshot.png`) |
| `casama computer vitals` | Uso de CPU, memória e disco neste momento |
| `casama computer storage` | Espaço em disco usado, por categoria |
| `casama computer storage-clean [--yes]` | Libera espaço removendo caches e arquivos temporários (nunca `~/workspace`) |
| `casama computer history` | O que aconteceu com o computador, do mais recente para o mais antigo |
| `casama computer usage` | Tempo de computador e custo neste mês |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Veja [Computadores](/guide/computers) para saber o que é o computador de um bot.

### Habilidades: `skills`

| Comando | O que faz |
| --- | --- |
| `casama skills catalog [query]` | As habilidades que você pode instalar; acrescente palavras para pesquisar |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Instala uma habilidade do catálogo, ou uma habilidade a partir de uma URL do GitHub. `--bot` instala só para um bot; `--gallery` indica que o id é um id da galeria. Uma habilidade do GitHub mostra uma prévia primeiro; `--yes` a instala. |
| `casama skills stats <skill id>` | Com que frequência uma habilidade é usada e com que frequência funciona |
| `casama skills update <skill id> [--yes]` | Mostra a atualização pendente de uma habilidade; `--yes` a aplica |

### Plugins: `plugins`

Os plugins colocam habilidades e ferramentas de um repositório Git em um bot. Veja [Plugins](/develop/plugins).

| Comando | O que faz |
| --- | --- |
| `casama plugins list --bot <bot>` | Os plugins instalados em um bot |
| `casama plugins preview <git url> [--commit <sha>]` | O que um plugin instalaria e o que ele pode acessar |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Instala um plugin. Mostra a prévia primeiro; `--yes` instala. Um `--secret NAME` sem valor pede o valor. `--device` roda o plugin no seu próprio computador. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Mostra o que uma atualização muda; `--yes` a aplica |
| `casama plugins settings <plugin id> key=value...` | Muda as configurações de um plugin |
| `casama plugins remove <plugin id> --yes` | Remove um plugin do bot |

### Apps: `apps`

| Comando | O que faz |
| --- | --- |
| `casama apps list [--connected]` | Os apps que você pode conectar (Slack, GitHub, ...) e quais estão conectados; `--connected` mostra só as suas conexões, com os ids |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Conecta um app. O login abre no seu navegador e o comando espera até 3 minutos por ele. O método padrão é o melhor que o app oferece; sem `--api-key`, ele pergunta. |
| `casama apps test <connection id \| app id \| name>` | Verifica se uma conexão funciona e lista as ferramentas dela |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Muda o nível de risco de uma ferramenta, para os bots perguntarem antes; repita `--risk` para mais |
| `casama apps remove <connection> --yes` | Desconecta um app |

### Segredos: `secrets`

Segredos são chaves de API e senhas que os bots podem usar. A CLI nunca mostra os valores deles.

| Comando | O que faz |
| --- | --- |
| `casama secrets list` | Os nomes dos segredos e onde eles podem ser usados |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Salva um segredo. `--host` é um host para o qual ele pode ser enviado; repita para mais. `--bot` o restringe a um bot (padrão: todos); repita para mais. `--kind totp` salva uma semente de verificação em duas etapas. Sem `--value`, ele pergunta, e nada aparece na tela. |
| `casama secrets remove <id \| name> --yes` | Exclui um segredo |
| `casama secrets requests [--all]` | Os segredos que os bots estão pedindo a você; `--all` inclui pedidos respondidos e expirados |
| `casama secrets fulfill <request id> [--value <secret>]` | Dá a um bot o segredo que ele pediu. Sem `--value`, ele pergunta. |
| `casama secrets decline <request id>` | Diz não a um bot |

### Conhecimento: `knowledge`

As fontes de conhecimento são sites, repositórios e arquivos que os bots podem pesquisar.

| Comando | O que faz |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | As fontes de conhecimento do espaço de trabalho, ou as de um bot |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Adiciona uma fonte |
| `casama knowledge sync <id>` | Lê uma fonte de novo agora |
| `casama knowledge remove <id> --yes` | Exclui uma fonte e o que foi lido dela |

Opções de `knowledge add`:

| Opção | Significado |
| --- | --- |
| `-b`, `--bot <bot>` | Dá a fonte a um único bot (padrão: todo o espaço de trabalho) |
| `--url <url>` | Um site para ler |
| `--max-pages <n>` | Quantas páginas ler do site |
| `--repo <url>` | A URL de um repositório do GitHub |
| `--sync-every-hours <n>` | Relê o repositório com esta frequência |
| `-f`, `--file <file>` | Um arquivo para enviar; repita para mais |
| `--integration <id>` | O id de uma conexão de onde ler, usado com `--documents` |
| `--documents <json>` | Uma lista JSON de `{tool, args, title}`, ou `@file` |

### Canais: `channels`

Os canais são onde um bot pode ser contatado.

| Comando | O que faz |
| --- | --- |
| `casama channels list --bot <bot>` | Os canais de um bot |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Adiciona um canal. `<kind>` é `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` ou `jira`. Cada opção pode se repetir; um `--secret key` sem valor pede o valor. Para o Slack, use `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Conecta um bot ao Slack. Abre a página de instalação do Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Renomeia um canal, substitui os remetentes permitidos, ou o ativa ou desativa |
| `casama channels events <id>` | Mensagens recentes que entraram e saíram de um canal |
| `casama channels remove <id> --yes` | Exclui um canal |

### Projetos: `projects`

Um projeto tem um objetivo, um plano e marcos que um bot líder vai cumprindo.

| Comando | O que faz |
| --- | --- |
| `casama projects list` | Os projetos do espaço de trabalho |
| `casama projects show <project id>` | Um projeto com o plano e os marcos dele |
| `casama projects create <name> --bot <bot> [options]` | Começa um projeto liderado por um bot |
| `casama projects edit <project id> [options]` | Altera um projeto. Só as opções que você passar mudam. |
| `casama projects approve-plan <project id>` | Aprova o plano proposto para o bot começar o trabalho |
| `casama projects signoff <project id> <milestone id>` | Dá o aceite em um marco concluído |

Opções de `projects create` e `projects edit`:

| Opção | Significado |
| --- | --- |
| `--title <title>` | Só em `edit`: novo nome |
| `--status <status>` | Só em `edit`: `active`, `paused`, `cancelled` ou `done` |
| `--goal <text>` | Para que serve o projeto, ou `@file` |
| `--done <text>` | Quando ele conta como concluído, ou `@file` |
| `--plan <markdown>` | Só em `edit`: o plano, ou `@file` |
| `--budget <usd>` | Limite de gastos em USD |
| `--deadline <date>` | Data de entrega, como `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Deixa o bot continuar trabalhando sem perguntar |

### Biblioteca: `library`

A Biblioteca guarda os arquivos e as páginas que seus bots criaram.

| Comando | O que faz |
| --- | --- |
| `casama library list [options]` | Arquivos e páginas que os bots criaram |
| `casama library show <id>` | Detalhes de um arquivo ou página |
| `casama library download <id> [--out <path>]` | Salva um arquivo ou página neste computador. `-O` é a forma curta de `--out`: um arquivo ou uma pasta (padrão: o nome do item, na pasta atual). |
| `casama library duplicate <id>` | Faz uma cópia |
| `casama library rename <id> <new title>` | Dá um novo título |
| `casama library delete <id> --yes` | Exclui o item. Ele pode ser restaurado por 30 dias; depois disso, some de vez. |
| `casama library restore <id>` | Traz de volta algo excluído nos últimos 30 dias (veja `list --deleted`) |

Opções de `library list`:

| Opção | Significado |
| --- | --- |
| `--project <id>` | Só este projeto |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` ou `file` |
| `-s`, `--search <words>` | Pesquisa nos títulos |
| `--bot <bot>` | Só o que este bot criou |
| `--deleted` | Mostra o que foi excluído nos últimos 30 dias |
| `--limit <n>` | Quantos itens, de 1 a 100 |

### Cobrança: `billing`

| Comando | O que faz |
| --- | --- |
| `casama billing show` | Plano, período, vagas e créditos |
| `casama billing usage` | O uso faturável deste mês e os lançamentos de crédito recentes |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Inicia o checkout de um plano (o período padrão é `monthly`). Uma mudança de plano pode gerar cobrança, então sem `--yes` ele só diz o que aconteceria. Abre a página de checkout, a menos que você passe `--no-browser`. |
| `casama billing portal [--no-browser]` | Abre a página para gerenciar formas de pagamento e faturas. Com `--no-browser`, só imprime o link. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Rotinas e habilidades como arquivos: `files`

| Comando | O que faz |
| --- | --- |
| `casama files export <folder>` | Grava as rotinas e as habilidades do espaço de trabalho em uma pasta |
| `casama files import <folder> [--dry-run]` | Cria e atualiza rotinas e habilidades a partir de uma pasta. Sai com 1 se algum arquivo tiver um erro. |

Os dois são para administradores do espaço de trabalho. `import` pula arquivos e pastas cujos nomes começam com `.` (então o `.git` fica a salvo), nunca exclui nada e imprime `+` para o que foi criado, `~` para o que foi atualizado e `!` para erros. Veja [Rotinas e habilidades como arquivos](/develop/workspace-files) para conhecer o formato.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Sites e domínios: `sites` e `domains`

| Comando | O que faz |
| --- | --- |
| `casama sites list` | Os sites publicados do espaço de trabalho |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Coloca uma página na web em `<name>.<sites zone>`; a página fica pública |
| `casama sites unpublish <page id>` | Tira a página da web; ela volta a ser privada |
| `casama domains list` | Os domínios e seus estados |
| `casama domains show <domain>` | Hosts, estados e os registros DNS a adicionar, com o que o DNS mostra agora |
| `casama domains connect <name> [--page <page id>]` | Conecta um domínio seu (administradores) e imprime os registros a adicionar |
| `casama domains check <domain>` | Verifica o DNS e o certificado agora |
| `casama domains disconnect <domain>` | Desconecta o domínio; um domínio comprado continua registrado |

`<domain>` é um nome ou um id. Comprar, renovar e transferir um domínio para fora ficam no app. Veja [Sites e domínios](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Auto-hospedagem: `selfhost`

`selfhost` instala e roda um servidor [auto-hospedado](/self-hosting/) com Docker Compose. Não precisa de código-fonte: `install` baixa a versão. Rode os outros comandos a partir da sua pasta de instalação, ou aponte para ela com `--dir <path>` (ou `CASAMA_SELFHOST_DIR`). `--dir` vem logo depois de `selfhost`: `casama selfhost --dir /srv/casama status`. Quando o acesso remoto está ativado, `up`, `down`, `status` e `logs` incluem o conector do Casama Link (o serviço dele é `connector`).

| Comando | O que faz |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Baixa a versão mais recente, grava as configurações e os segredos dela, baixa as imagens e inicia o servidor |
| `casama selfhost update` | Faz backup, instala a versão mais recente e verifica se ela está saudável; volta para as imagens anteriores se a verificação falhar |
| `casama selfhost license` | Mostra a licença do servidor, ou atribui uma. Veja [Licenças](/self-hosting/licenses) |
| `casama selfhost license personal` | Obtém a licença pessoal gratuita com sua conta do Casama |
| `casama selfhost cloud-models on [--workspace <name>]` | Roda os bots do servidor nos modelos do Casama Cloud, pagos por um dos seus espaços de trabalho do Casama. Exige a CLI conectada ao servidor como administrador dele |
| `casama selfhost cloud-models status` / `off` | Se o servidor usa os modelos do Casama Cloud e quem paga; `off` devolve cada bot à chave que ele usava antes |
| `casama selfhost up` | Inicia o stack |
| `casama selfhost down` | Para o stack; os dados são mantidos |
| `casama selfhost status` | Os serviços e a saúde deles |
| `casama selfhost logs [service...] [-f]` | As últimas 200 linhas de log (serviços padrão: `api` e `worker`); `-f` acompanha em tempo real |
| `casama selfhost backup [options]` | Faz backup do banco de dados, da chave do Vault dele, dos arquivos dos computadores, dos arquivos da Biblioteca e do `.env` em uma pasta com data e hora |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Restaura um backup. Isso substitui os dados atuais. |
| `casama selfhost remote on [options]` | Dá a um servidor no seu próprio computador um endereço que o seu celular consegue acessar, pelo Casama Link: sem domínio e sem abrir portas. Aprove um código em um navegador; o stack reinicia com o endereço. |
| `casama selfhost remote off [-v]` | Volta a funcionar só neste computador. O vínculo e o endereço ficam guardados para a próxima vez. |
| `casama selfhost remote status` | O endereço, se ele responde de fora e, se não, onde para |
| `casama selfhost remote link [options]` | Vincula ao Casama Cloud um servidor que tem domínio próprio, para que as notificações dele cheguem aos apps da App Store e do Google Play. Nenhum endereço é criado. |

Opções de `remote on` e `remote link`:

| Opção | Significado |
| --- | --- |
| `--name <name>` | Como chamar este servidor no Casama Cloud (padrão: o nome desta máquina) |
| `--relink` | Vincula de novo mesmo quando este servidor já tem uma chave |
| `--no-browser` | Só imprime o link; não tenta abrir um navegador |
| `-v`, `--verbose` | Mostra a saída do instalador enquanto o servidor reinicia |
| `--cloud <url>` | O endereço do Casama Cloud, para uma nuvem que você mesmo roda (ou `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Só em `remote on`. Permite que as pessoas que você convidou criem uma conta enquanto o acesso remoto está ativado, ou fecha os cadastros. Se omitido: fechado para um endereço novo, sem mudança para um que já está ativo. |

`remote on` exige o stack rodando e a sua própria conta já criada no servidor: o acesso remoto fecha os cadastros, e até lá a primeira conta que se cadastrar vira dona do servidor. Crie a sua primeiro, no app ou com `casama signup`. Veja [Usar seu servidor no celular](/self-hosting/remote-access) para saber mais.

Opções de `install`: `--domain` (domínio público com HTTPS automático) ou `--local` (só esta máquina, HTTP simples). Veja [Instalar em um servidor](/self-hosting/server).

Opções de `backup`:

| Opção | Significado |
| --- | --- |
| `--out <folder>` | Para onde vão os backups (padrão `casama-backups`) |
| `--encrypt` | Criptografa cada arquivo com o [age](https://age-encryption.org) |
| `--recipient <key>` | Uma chave pública do age (`age1...`) ou chave pública SSH para a qual criptografar; repita para mais. Também é lida de `CASAMA_BACKUP_RECIPIENTS` (separadas por vírgula). |
| `--keep <n>` | Mantém só os `n` backups mais recentes em `--out` |
| `--keep-days <n>` | Remove backups com mais de `n` dias. Junto com `--keep`, um backup só sai quando fica fora dos dois limites. |

A criptografia exige o programa `age` instalado. Um backup criptografado precisa de `--identity` (seu arquivo de identidade do age) para ser restaurado. Um backup sem a chave do Vault é restaurado, mas os segredos salvos (chaves de modelo, logins de apps) precisam ser informados de novo, a menos que a máquina nova já tenha a chave original. Veja [Operação](/self-hosting/operations) para agendamentos de backup e atualizações.

### Começar um projeto: `init`

`init` cria a estrutura de um projeto para desenvolver sobre o Casama, com um `AGENTS.md` que explica ao seu agente de programação as regras e os limites do formato, como verificar o trabalho e onde está a documentação. Funciona offline e não exige login.

| Comando | O que gera |
| --- | --- |
| `casama init plugin [folder]` | Um plugin [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` com um servidor MCP em Node sem dependências em `server/`, uma habilidade em `skills/<name>/`, um `README.md` e um workflow do GitHub que roda a verificação de plugin |
| `casama init pack [folder]` | Um [pacote](/develop/packs): o plugin acima mais `com.casama/` com um bot, uma rotina semanal e uma pergunta |
| `casama init skill [folder]` | Uma [habilidade](/guide/skills): a pasta com um `SKILL.md` com o mesmo nome |
| `casama init bot [folder]` | Um [template de bot](/develop/bot-templates), `<name>.casama-bot.json`, com uma habilidade e uma rotina de exemplo |
| `casama init routine [folder]` | Um [arquivo de rotina](/develop/workspace-files#routine-files), `<name>.md`, para `casama files import` |

A pasta padrão é a atual, e o nome padrão é o nome da pasta, em minúsculas e com hifens (`My Plugin` vira `my-plugin`). `--name <name>` (`-n`) define outro: para um plugin ou uma habilidade, ele já precisa ser um nome válido; para um bot ou uma rotina, é o nome de exibição, e o arquivo recebe o nome dele. `init` nunca sobrescreve um arquivo, a menos que você passe `--force`; caso contrário, não grava nada e sai com 1. Ele imprime os arquivos que gravou e o que fazer em seguida.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Todo `AGENTS.md` aponta para o [llms.txt](https://docs.casama.ai/llms.txt), a versão `.md` da página relevante, o kit para agentes do Casama para o Claude Code (`/plugin marketplace add casama-ai/casama` e depois `/plugin install casama-dev@casama`) e o servidor MCP de documentação em `https://api.casama.ai/mcp/docs`.

### Começar pela galeria: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` grava um bot inicial da galeria como [template de bot](/develop/bot-templates) (`<id>.casama-bot.json` e um `AGENTS.md`), com cada pergunta de configuração preenchida com a resposta padrão. `casama init --from-gallery plugin/<id> [folder]` copia do GitHub a pasta de um plugin revisado da galeria, exatamente no commit que a galeria revisou. A pasta padrão é o id do item. Como os outros comandos `init`, ele nunca sobrescreve um arquivo, a menos que você passe `--force`. Encontre os ids com `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Pacotes: `packs`

Os [pacotes](/develop/packs) trazem bots, habilidades, rotinas, apps e visuais para um espaço de trabalho em uma única instalação.

| Comando | O que faz |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Mostra o que um pacote traz: bots, habilidades, rotinas, apps, visuais, ferramentas, perguntas, segredos e o que ele pode acessar |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Instala o pacote. Um link instala o commit que a prévia mostra; uma pasta neste computador é enviada como arquivos. Responde 202 quando um administrador aprova pacotes nesse espaço de trabalho |
| `casama packs list` | Os pacotes instalados |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Mostra a versão mais nova como um diff; `--yes` a aplica. O que você editou continua seu, a menos que `--take` o indique |
| `casama packs remove <pack id> [--delete-bots]` | Remove o pacote; os bots dele e o que você editou ficam, a menos que você diga o contrário |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Transforma bots em uma pasta de pacote, ou em um link de compartilhamento válido por 30 dias. As linhas que parecem chaves são listadas; `--share` as recusa, a menos que você passe `--ignore-findings` |

Todos aceitam `--org`, como os outros comandos de espaço de trabalho.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### A galeria: `gallery`

| Comando | O que faz |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Pesquisa a [galeria](https://gallery.casama.ai) por habilidades, apps, rotinas, bots, plugins, kits e visuais. `--type` (`-t`) pode ser informado mais de uma vez: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Imprime o tipo e o id, a descrição e a página de cada resultado. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Baixa uma cópia da galeria para um servidor sem internet: todos os arquivos do catálogo, `manifest.json`, `manifest.sig` e os arquivos de cada item. |

`mirror` confere cada arquivo do catálogo com o SHA-256 em `manifest.json`, e os arquivos de cada item com o hash no registro do catálogo, antes de gravar qualquer coisa. Com uma chave pública (`--public-key` ou `CASAMA_GALLERY_PUBLIC_KEY`), ele também confere o `manifest.sig`, a assinatura Ed25519 do catálogo, e recusa uma ausente ou errada. Sem chave, ele avisa que a assinatura da cópia não foi verificada. `--json-only` pula os arquivos dos itens. Sirva a pasta por HTTP e defina o `GALLERY_URL` do servidor com o endereço dela (veja [Configuração](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Os dois comandos não exigem login. `--gallery <url>` (ou `CASAMA_GALLERY_URL`) os aponta, e também o `init --from-gallery`, para outro catálogo organizado da mesma forma.

## Scripts com JSON

Com `--json`, um comando imprime o resultado como JSON no stdout, geralmente o próprio corpo de resposta da API:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` e `runs watch` imprimem um envelope de evento de execução por linha (JSON Lines), no mesmo formato dos [eventos da API HTTP](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Os erros vão para o stderr como `{"error": "<code>", "message": "..."}`. O código é o código de problema da API quando há um (`forbidden`, `run_finished`, ...), ou um dos próprios da CLI: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` e `http_<status>` (por exemplo `http_502`: o servidor respondeu com um erro que não era um corpo de problema, muitas vezes um proxy ou um endereço errado). Os comandos mais novos acrescentam `file_not_found` (um `@file` ou argumento de arquivo que não existe), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` não encontrou endereços), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` e `connect_expired` (`apps connect`). `selfhost` acrescenta `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` e `no_account`, e `selfhost remote` repassa os códigos do Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` acrescenta `file_exists`. `gallery` e `init --from-gallery` acrescentam `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` e `plugin_too_big`.
- As solicitações de entrada (senha, código de duas etapas) leem primeiro as variáveis de ambiente, para que os scripts nunca fiquem esperando: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Variáveis de ambiente

| Variável | Usada para |
| --- | --- |
| `CASAMA_API_URL` | Endereço da API, quando `--api` não é informado |
| `CASAMA_CONFIG_DIR` | Pasta de configuração em vez de `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` para `login` e `signup` |
| `CASAMA_PASSWORD` | Senha para `login` e `signup` |
| `CASAMA_2FA_CODE` | Código do login em duas etapas para `login` |
| `CASAMA_MODEL_KEY` | Chave para `credential add` |
| `CASAMA_APP_KEY` | Chave de API para `apps connect --method api_key`, quando `--api-key` não é informado |
| `CASAMA_SECRET_VALUE` | Valor para `secrets add` e `secrets fulfill`, quando `--value` não é informado |
| `CASAMA_SELFHOST_DIR` | Pasta de instalação para `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | Destinatários do age para `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | Endereço do Casama Cloud para `selfhost remote`, quando `--cloud` não é informado |
| `CASAMA_GALLERY_URL` | Endereço da galeria para `gallery` e `init --from-gallery`, quando `--gallery` não é informado |
| `CASAMA_GALLERY_PUBLIC_KEY` | Chave pública com que o `gallery mirror` confere o `manifest.sig`, quando `--public-key` não é informado |

## Códigos de saída

| Código | Significado |
| --- | --- |
| 0 | Sucesso |
| 1 | Um erro (impresso no stderr), uma execução que falhou (`chat`, `runs watch`), uma chave com falha (`credential test`) ou arquivos com erros (`files import`) |
| 64 | Uso incorreto: um argumento faltando ou uma opção desconhecida |
| 130 | Você pressionou Ctrl+C duas vezes durante uma execução |

A maioria dos comandos `selfhost` sai com o código do programa que executou (`docker`).

## Relacionados

- [API HTTP](/develop/api): o que a CLI chama
- [SDK Dart](/develop/sdk): a biblioteca sobre a qual a CLI é construída
- [Rotinas e habilidades como arquivos](/develop/workspace-files)
- [Auto-hospedagem](/self-hosting/)
- [Computadores](/guide/computers)
