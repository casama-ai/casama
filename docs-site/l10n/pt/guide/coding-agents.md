# Agentes de código

Um bot pode passar uma tarefa de programação para um agente de código dedicado (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code ou [um que você mesmo adicionar](#add-your-own-agent)) e voltar com um resumo, os arquivos que mudaram e, no caso de agentes na nuvem, o link de um pull request. Use isso quando uma tarefa for trabalho de software de verdade, como corrigir um bug em um repositório, e você preferir que um agente de código faça em vez das ferramentas gerais do bot.

## Onde o agente roda

Você escolhe onde pedindo ao bot (“use o Claude Code no meu computador para...”). Há três lugares. Isso não depende de **Onde trabalha**, exceto que, com **Apenas o computador do bot** escolhido, agentes de código no seu computador não são usados (veja [Onde um bot trabalha](/guide/companion#where-a-bot-works)):

| Onde | O que usa | Chaves e logins | Agentes |
| --- | --- | --- | --- |
| Seu computador | Sua própria máquina, pelo [app para computador](/guide/companion) | Seus próprios logins; nenhuma chave é repassada | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, o seu próprio |
| O computador do bot | O [computador](/guide/computers) isolado do bot | Uma chave de API de um segredo com nome definido | Claude Code, Codex e Cursor |
| Nuvem | Os agentes na nuvem do Cursor, trabalhando em um repositório do GitHub | Segredo `CURSOR_API_KEY` | Cursor |

## Usar um agente de código no seu computador

O agente trabalha nas suas pastas compartilhadas com os seus próprios logins, e a sobreposição na tela mostra ele trabalhando.

1. Instale a ferramenta de linha de comando do agente no seu computador e entre nela: `claude`, `codex`, `cursor-agent`, `pi`, o `t3` do T3 Code ou `kimi`.
2. No app para computador, abra **Configurações → Avançado → Usar este computador para bots**, permita o bot em **Bots permitidos** e compartilhe a pasta do projeto em **Pastas compartilhadas**.
3. Em **Agentes de código**, confira se o seu agente está na lista. Se aparecer “Agentes de código rodam como comandos, então precisam de Executar comandos ativado.”, toque em **Ativar**.
4. Se o agente tiver **Permitir** ao lado, toque nele uma vez. Veja [Agentes novos precisam de um Permitir](#new-agents-need-one-allow).
5. Peça ao bot, por exemplo: “Use o Claude Code no meu computador para corrigir os testes que estão falhando em `~/code/app`.”

O app procura os agentes no seu `PATH` e nas pastas de instalação de costume, como `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` e `~/.npm-global/bin`.

### T3 Code

O T3 Code roda a tarefa como uma nova thread no app T3 Code, para você acompanhar e intervir por lá. Mantenha o T3 Code aberto enquanto o bot trabalha. A tarefa usa o modelo e as permissões padrão do projeto no T3 Code. Diga o nome da pasta no seu pedido: se ela ainda não fizer parte de um projeto do T3 Code, é adicionada como um. Se o T3 Code parar para fazer uma pergunta, o bot avisa você, e você responde naquela thread.

### Kimi Code

O Kimi Code roda com `kimi -p <task> --output-format stream-json` e o seu próprio login do Kimi, só no seu computador. Ele edita arquivos e roda comandos sem perguntar, como o Cursor e o Pi, então suas pastas compartilhadas e **Executar comandos** é que o limitam. Ele precisa de um Permitir em cada computador.

### Agentes novos precisam de um Permitir

A lista de agentes de código do Casama vem da galeria assinada dele ([formato](/develop/gallery-format#coding-agents)), então agentes novos podem aparecer sem atualizar o app. Claude Code, Codex, Cursor, Pi e T3 Code rodam sempre que **Executar comandos** está ativado. Qualquer outro agente, como o Kimi Code, também precisa de um **Permitir** em cada computador antes que um bot possa usá-lo ali: abra **Agentes de código** e toque em **Permitir** ao lado dele. Até lá, um bot que pede para usá-lo é instruído a pedir que você toque em Permitir.

## Adicionar seu próprio agente

Se você usa um agente de código que o Casama não lista, adicione-o em **Agentes de código → Adicionar o seu**:

| Campo | O que colocar |
| --- | --- |
| Nome | Como você e o bot o chamam, por exemplo “Aider”. |
| Nome do comando | O programa, como `aider`. Só o nome, nunca um caminho. |
| Comando | O comando completo, com `{task}` onde vai a tarefa, por exemplo `aider --message {task} --yes`. O Casama coloca a tarefa entre aspas. Todo comando nele começa com o nome do comando. Você também pode usar `{folder}`, e `{result_file}` quando o agente escreve a resposta em um arquivo. |
| Leitura da resposta | O fim da saída; uma linha JSON com um campo `result`; uma sequência de linhas JSON; um campo JSON que você indicar; ou escrita em um arquivo. |
| Limite de tempo | De 1 a 120 minutos. O padrão é 30. |

Toque em **Testar** antes de salvar. Ele pede ao agente que responda só com a palavra pong neste computador e mostra o que foi impresso, para você conferir se o comando e a configuração da resposta funcionam.

Seus próprios agentes aparecem com o rótulo **Seu**. Eles:

- rodam só no computador em que você os adicionou, e só para você;
- não podem ser vistos nem alterados por mais ninguém no espaço de trabalho, nem pelos administradores;
- não precisam de Permitir (foi você quem os adicionou), mas ainda precisam de **Executar comandos** ativado.

## Usar um agente de código no computador do bot

Na primeira vez, o bot instala a ferramenta de linha de comando do agente no computador dele. Ele passa a chave de API só para aquele comando, e a chave é ocultada na saída como todo segredo.

1. Abra **Configurações → Avançado → Segredos** e adicione um segredo que o bot possa usar, com o nome do agente:

   | Agente | Nome do segredo |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Peça ao bot, por exemplo: “Clone `https://github.com/example/app` e peça ao Codex para adicionar validação de dados ao formulário de cadastro.”

Se o segredo estiver faltando, o bot é avisado de qual deve ser adicionado.

## Usar um agente na nuvem do Cursor

Os agentes na nuvem do Cursor trabalham em um repositório do GitHub na nuvem do Cursor e podem abrir um pull request quando terminam.

1. Adicione um segredo chamado `CURSOR_API_KEY` em **Configurações → Avançado → Segredos**.
2. Peça ao bot com a URL do repositório, por exemplo: “Peça a um agente na nuvem do Cursor para corrigir a issue 42 em `https://github.com/example/app` e abrir um pull request.”

## O que você recebe de volta

A saída do agente chega aos poucos na linha do tempo da execução enquanto ele trabalha. Quando ele termina, o bot recebe:

- o resumo do agente (o resultado final, quando ele informa um; caso contrário, o fim da saída),
- os arquivos alterados desde o início, pelo `git diff --stat`, incluindo o que ele commitou,
- os arquivos novos que ele criou e não commitou,
- a branch em que ele trabalhou, se alguma foi indicada,
- no caso de agentes na nuvem, o link do pull request.

Cancelar a execução para o agente, inclusive um agente na nuvem. Em um computador, o processo do agente é encerrado, então ele não continua trabalhando depois que você para a execução.

## Opções que o bot pode definir

| Opção | Significado |
| --- | --- |
| Pasta | A pasta do projeto. No seu computador, ela precisa estar dentro de uma pasta compartilhada. |
| Branch | Uma branch para trabalhar. Uma branch existente é usada como está; uma que não existe é criada. No caso do Codex no seu computador, as mudanças dele são commitadas nessa branch por ele. |
| Repositório | Só na nuvem: a URL do repositório do GitHub. Obrigatória para agentes na nuvem. |
| Abrir um pull request | Só na nuvem: abrir um pull request ao terminar. |
| Tempo limite | De 1 a 120 minutos. O padrão é 30 minutos em um computador e 60 minutos na nuvem. |

## Aprovações e segurança

Passar uma tarefa de programação adiante é uma ação de risco médio, e de alto risco quando pode abrir um pull request, então segue as configurações de [autonomia](/guide/autonomy) e de aprovação do seu bot.

O quanto cada agente pode fazer sozinho depende de onde ele roda:

- No seu computador, o Claude Code roda com `--permission-mode acceptEdits` e com o sandbox dele ativado, então pode editar arquivos e rodar comandos (testes, git) sem perguntar, enquanto o sandbox mantém as gravações dele dentro da pasta do projeto. O Codex roda com `--sandbox workspace-write`, que faz o mesmo, exceto que mantém `.git` somente leitura, então o Codex não consegue commitar. Quando uma branch é indicada, o Casama commita as mudanças do Codex nela quando o Codex termina, só os arquivos que o Codex mudou; arquivos que você já tinha mudado antes de ele começar ficam como estavam. O Cursor roda com `--force`, e o Pi como ele é: nenhum dos dois mantém os comandos dentro do projeto, então podem rodar qualquer comando com o acesso do seu usuário. Suas pastas compartilhadas e a permissão **Executar comandos** do app para computador continuam valendo, e ações de alto risco no seu computador sempre pedem confirmação.
- No computador do bot, o Claude Code roda com `--dangerously-skip-permissions` e o Codex com `--dangerously-bypass-approvals-and-sandbox`, já que o computador é um sandbox.

## Limites

- Os comandos auxiliares de configuração e de git em volta de um agente de código (como instalar a CLI dele ou verificar o `git diff`) expiram depois de 2 minutos. A execução do agente de código em si usa o tempo limite de 1 a 120 minutos acima (30 minutos por padrão em um computador, 60 na nuvem).
- Pi, T3 Code, Kimi Code e os seus próprios agentes rodam só no seu computador, com os seus próprios logins. Eles ainda não podem ser configurados no computador do bot.
- Gemini CLI, OpenCode e Cline ainda não estão na lista: eles não passaram em uma execução real.
- Os agentes na nuvem são só os do Cursor. Outros agentes podem ser adicionados quando publicarem uma API para iniciar uma tarefa.
- O Codex no computador do bot precisa de uma `OPENAI_API_KEY`; entrar com um plano do ChatGPT ali ainda não é suportado.
- Só os agentes na nuvem abrem pull requests. Em um computador, o agente trabalha em uma branch, e você ou o bot fazem o push.
- O suporte aos agentes na nuvem do Cursor foi construído a partir da documentação pública do Cursor e testado com um serviço simulado, ainda não com o próprio Cursor.

## Veja também

- [Seu próprio computador](/guide/companion)
- [Computadores](/guide/computers)
- [Autonomia e aprovações](/guide/autonomy)
- [Projetos e o quadro de tickets](/guide/projects)
- [Limites](/guide/limits)
