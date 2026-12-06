---
description: "Como o Casama é construído: um mapa do repositório, o caminho de uma mensagem de chat do app até o computador de um bot e de volta, e onde ficam as fronteiras de segurança."
---

# Como o Casama é construído

Esta página é para quem quer ler ou alterar o código do Casama. Ela mapeia o repositório, acompanha uma mensagem de chat do app até um computador e de volta, e mostra onde ficam as fronteiras de segurança. Para preparar uma máquina de desenvolvimento, veja [Contribuir com o Casama](/develop/contributing).

## As peças

Um servidor Casama é um pequeno conjunto de serviços em torno de um único banco de dados Postgres:

| Serviço                   | O que faz                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | A API HTTP em `/v1`, o stream de execuções ao vivo, os webhooks de entrada, o A2A e o servidor MCP hospedado |
| **Worker**                | Roda os bots: cada execução é um workflow durável que sobrevive a uma falha ou a um reinício                      |
| **Supabase**              | Postgres, Auth, Realtime e Vault. Toda tabela tem segurança em nível de linha                          |
| **Supervisor**            | Liga, desliga e conversa com os computadores. É o único serviço com acesso ao socket do Docker             |
| **Computadores**             | Um contêiner por computador, com o `computerd` dentro                                             |
| **Proxy de saída**          | O caminho de todo computador para a internet. Bloqueia endereços privados                               |
| **Relay TURN**            | Transmite a visualização ao vivo de um computador desktop                                                     |
| **Servidor de páginas**          | Entrega as páginas que os bots criam, a partir de uma origem própria                                                   |

A API e o worker são uma única base de código TypeScript. `MODE=api` atende HTTP e `MODE=worker` roda workflows. O Casama Cloud roda o código-fonte TypeScript diretamente com Node.js. As imagens de auto-hospedagem trazem o mesmo código empacotado e minificado.

O arquivo compose da versão auto-hospedada acrescenta alguns serviços opcionais: `connector` para [acesso remoto](/self-hosting/remote-access), `backup`, SearXNG para busca na web, um renderizador de PDF, Caddy para HTTPS, e Prometheus e Grafana para monitoramento.

## Mapa do repositório

| Pasta                  | O que tem nela                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | A API (`src/api`, com as rotas do relógio em `src/api/routes/watch.ts`) e o worker (`src/worker`), a cobrança, o Casama Link (`src/link`) e o servidor de páginas (`src/pages`) |
| `apps/supervisor`       | A API HTTP e o proxy de terminal do supervisor                                                                       |
| `packages/contracts`    | Todas as rotas e schemas (Zod), incluindo os do relógio (`src/watch.ts`, `src/routes/watch.ts`). O documento OpenAPI e o cliente Dart são gerados a partir dele |
| `packages/agent`        | O runtime do agente: o loop de execução, a montagem do contexto, a memória, as ferramentas, o gateway de modelos e as integrações; os textos e snapshots do relógio (`src/watch.ts`) |
| `packages/db`           | O schema Drizzle extraído das migrations, o cliente do banco de dados, `withUserSession` e helpers de teste           |
| `packages/domain`       | Lógica pura, sem I/O: papéis, aprovações, orçamentos, limites e quais riscos um relógio pode permitir (`src/watch.ts`)     |
| `packages/formats`      | Os formatos para quem cria e as verificações deles: habilidades, Agent Plugins, pacotes, cards de plugin e ao vivo, os documentos da galeria, imagens de bots (Apache-2.0) |
| `packages/safety`       | As regras de segurança: aprovações, regras de ação, o que um bot nunca pode fazer em sites, papéis, horário de silêncio, ocultação de segredos |
| `packages/sandbox`      | A interface de provedor de computadores, o provedor Docker, o cliente do `computerd` e os armazenamentos de objetos                    |
| `packages/mcp`          | `@casama/mcp`, o servidor MCP que permite que ferramentas de programação controlem seus bots                                               |
| `packages/plugin-check` | `casama-plugin-check`, o verificador de plugins, que também roda como GitHub Action                                              |
| `packages/evals`        | Avaliações de agente e as tarefas delas                                                                                  |
| `packages/observability`| Logs, OpenTelemetry e relatório de erros                                                                         |
| `client`                | O app Flutter para iOS, Android, macOS, Windows, Linux e web                                                |
| `client/ios/CasamaWatch` | O app do Apple Watch (SwiftUI, watchOS 26). `CasamaWatchWidgets`, ao lado dele, guarda as complicações, os widgets da Pilha Inteligente e os controles; `Shared` guarda o que os dois usam (cliente da API, modelos, armazenamento de chaves, textos) |
| `client/wear`           | O app para Wear OS: um projeto Gradle próprio, então os builds do celular nunca o compilam. Telas em Compose, blocos, complicações, notificações |
| `client/lib/features/watch` | O lado do celular para os relógios: a ponte que conecta um relógio e Configurações → Relógio                           |
| `dart/casama_api`       | O cliente REST em Dart gerado. Não edite à mão                                                              |
| `dart/casama_sdk`       | O [SDK Dart](/develop/sdk): login, eventos de execução tipados, acompanhamento de execuções ao vivo                                         |
| `dart/cli`              | A [CLI `casama`](/develop/cli)                                                                                   |
| `dart/computerd`        | O agente dentro de cada computador, e na sua própria máquina no modo companheiro do desktop                                 |
| `supabase`              | As migrations (a fonte da verdade do schema) e os testes pgTAP em `supabase/tests`. As chaves de relógio estão em `20270207100001_watch_keys.sql` |
| `infra`                 | Arquivos compose, imagens de computador, o proxy de saída, TURN, o conector de acesso remoto, backups, Helm, monitoramento    |
| `ee`                    | Recursos empresariais com licença separada: exportação do log de auditoria e login único SAML                            |
| `skills`                | As habilidades que vêm com todo servidor                                                                               |
| `gallery`               | O site da galeria: temas, papéis de parede, habilidades, apps, bots iniciais, ideias de rotina e plugins                       |
| `site`                  | O site casama.ai                                                                                              |
| `link-site`             | A página do próprio casama.link: o que é um endereço do Casama Link e como denunciar um (D-317)                              |
| `docs-site`             | Esta documentação (VitePress)                                                                                             |
| `deploy`                | Templates de deploy com um clique para plataformas de hospedagem                                                                   |
| `examples`              | Um plugin de exemplo e um app de exemplo com o SDK                                                                               |
| `scripts`               | Scripts de desenvolvimento, teste e empacotamento. Para os apps de relógio: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Registros do projeto: notas de arquitetura e o registro de decisões                                                          |

## Uma mensagem de chat, de ponta a ponta

1. **O app envia.** O app chama `POST /v1/conversations/{id}/messages`. Leituras e edições simples vão direto para o Supabase, sob segurança em nível de linha; tudo o que faz algum trabalho passa pela API.
2. **A API registra.** Dentro da sessão de banco de dados da pessoa, a API salva a mensagem, cria uma execução na fila e enfileira um workflow `agentRun`, usando o id da execução como id do workflow. Ela responde na hora com o id da execução.
3. **O worker executa.** Um worker pega o workflow. Ele verifica se a execução é permitida (orçamento, cota, um modelo configurado), recupera as memórias e monta o contexto.
4. **O modelo responde.** As chamadas de modelo passam pelo gateway de modelos, que recorre ao próximo modelo em caso de limite de taxa, erros de servidor e timeouts. Cada chamada de modelo e cada chamada de ferramenta é um passo durável próprio, então um worker que caiu retoma do último passo concluído em vez de começar de novo.
5. **As ferramentas usam um computador.** Quando uma ferramenta precisa de um computador (`shell.exec`, arquivos, o navegador), o worker pede ao supervisor que ligue ou acorde o computador do bot e depois envia o comando para o `computerd` dentro dele. Tudo o que o computador busca na internet passa pelo proxy de saída. Uma execução pode ter um segundo lugar de trabalho: o computador da própria pessoa para quem ela age, quando essa pessoa dá acesso ao bot (o app desktop roda o `computerd` ali e a API abre um túnel até ele). `packages/agent/src/places.ts` define os lugares de uma execução, cada chamada de ferramenta de computador indica um com `where` ou usa o padrão da execução, e o computador do próprio bot é sempre esse padrão, a menos que a pessoa tenha escolhido outro.
6. **As aprovações pausam a execução.** Se uma chamada de ferramenta precisa da aprovação de uma pessoa, a execução emite `approval.requested` e espera, de forma durável, o tempo que for preciso.
7. **Os eventos voltam em streaming.** Cada passo acrescenta um evento de execução numerado em uma única transação. Um trigger do banco de dados o transmite pelo Supabase Realtime, que o app escuta, e pelo `NOTIFY` do Postgres, que a API repassa ao stream de server-sent events em `/v1/runs/{id}/events` usado pela CLI e pelo SDK. Os clientes que perdem eventos se atualizam pelo número de sequência.
8. **A execução termina.** O worker salva a resposta, extrai novas memórias, registra o uso e emite `run.completed`. Um pedido de cancelamento é percebido em meio segundo durante o streaming, ou no passo seguinte.

Rotinas, webhooks, apps de chat, chamadas A2A e gatilhos de dispositivo iniciam execuções da mesma forma: criam uma execução e enfileiram o mesmo workflow.

## O essencial do modelo de dados

O schema fica em `supabase/migrations`. As tabelas que você vai encontrar primeiro:

- **`organizations`** (espaços de trabalho), **`memberships`** com um papel (owner, admin, member) e **`profiles`**. Quase todas as outras linhas têm um `org_id`.
- **`bots`**, com instruções, modelo, nível de autonomia e computador padrão.
- **`conversations`** e **`messages`**: os chats. Uma conversa pode incluir mais de um bot.
- **`runs`** e **`run_events`**: uma execução por unidade de trabalho do bot, e o log de eventos dela, sem lacunas.
- **`computers`** e **`checkpoints`**: o computador de um bot e os estados salvos dele.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** e **`model_credentials`**.
- **`creations`**: a Biblioteca, uma linha para cada coisa que um bot criou (páginas, imagens, arquivos).
- **`usage_ledger`**: cada chamada de modelo e cada segundo de tempo de computador, com o custo.
- **`watch_keys`**: uma linha por relógio conectado (só a impressão digital da chave), com **`watch_key_requests`** para os códigos de login e **`watch_prefs`** para o que os relógios de uma pessoa podem fazer.

As chaves de modelo e os segredos nomeados ficam no Supabase Vault. As tabelas guardam só uma referência a eles.

## Fronteiras de segurança

- **O isolamento entre espaços de trabalho é garantido pelo Postgres.** A API executa cada requisição dentro de `withUserSession`, que muda a transação para o papel `authenticated` com as claims do JWT de quem chamou. Políticas de segurança em nível de linha, construídas sobre helpers como `is_member`, `has_role` e `can_access_bot`, decidem o que essa pessoa pode ver. Um bug em uma rota não consegue ler as linhas de outro espaço de trabalho.
- **O worker não é superusuário.** Ele se conecta com um papel próprio no banco de dados, com políticas explícitas por tabela e sem como contornar a segurança em nível de linha. Tabelas novas dão acesso a ele com `public.allow_worker`.
- **Os segredos nunca chegam ao modelo.** As chaves são gravadas no Vault pela API e nunca são devolvidas. As ferramentas escrevem `{{secret:NAME}}`, e o worker só troca pelo valor quando o host de destino está na lista de permissões daquele segredo. Todo evento, mensagem e resultado de ferramenta passa por um filtro que conhece os segredos da execução e os oculta.
- **O conteúdo não confiável é marcado.** Páginas da web, arquivos e saídas de ferramentas entram no contexto do modelo marcados como não confiáveis, e o HTTP de saída das ferramentas recusa endereços privados, de loopback e de metadados de nuvem depois da resolução de DNS.
- **Os computadores são blindados.** Cada computador roda como usuário 1000, com sistema de arquivos raiz somente leitura, todas as capabilities do Linux removidas, `no-new-privileges` e um limite de processos, em uma rede interna própria. A única saída é o proxy de saída, com credenciais por computador. Só o supervisor tem o socket do Docker.
- **O bloqueio de cadastro do Casama Cloud fica em um só lugar.** O hook "before user created" do Supabase Auth tem uma regra que só aceita uma conta nova para um endereço em `waitlist_entries` (liberado por um lote, um código de convite ou manualmente) ou com um convite vigente para um espaço de trabalho e uma vaga livre. Os códigos de campanha ficam em `invite_campaigns`, a chave liga/desliga é a configuração `signup_gate`, e um loop do worker envia os e-mails “Você entrou” e vincula os cadastros às entradas. Isso só existe onde a cobrança está ativada, então um servidor auto-hospedado nunca o encontra.
- **Ações arriscadas precisam de uma pessoa.** As regras de aprovação em `packages/safety` combinam o nível de autonomia do bot, o risco de cada ferramenta e as permissões “sempre permitir” já concedidas.
- **O computador de uma pessoa é emprestado, nunca atribuído.** O computador de um bot é sempre um dos computadores na nuvem do espaço de trabalho (um trigger do banco de dados impede que `bots.default_computer_id` aponte para um pessoal). O computador de uma pessoa só é um lugar de trabalho em execuções que agem por ela, só para bots da lista de permissões dele e nunca em execuções em segundo plano (apps de chat, monitoramentos, webhooks); uma rotina só chega a ele quando quem a criou configurou isso. O túnel confere a lista de permissões de novo a cada chamada.
- **As páginas dos bots têm origem própria.** As páginas que os bots publicam são servidas de um endereço separado, com uma política de segurança de conteúdo rígida, então uma página não consegue alcançar a sessão do app.
- **O conteúdo pode ser criptografado em repouso** por espaço de trabalho, com chaves protegidas localmente ou pelo AWS KMS.

## Código gerado

`packages/contracts` é a fonte única da API. `pnpm gen` gera `packages/contracts/openapi.json` (servido como a [referência da API](/api/)) e regenera `dart/casama_api` e os arquivos gerados do SDK. `pnpm --filter @casama/db pull` regenera o schema Drizzle a partir do banco de dados. A CI falha se algum arquivo gerado estiver desatualizado.

## Por que as coisas são como são

`docs/DECISIONS.md`, no repositório, registra cada decisão de design com o raciocínio, numeradas a partir de `D-001`. `docs/ARCHITECTURE.md` é o mapa detalhado do que foi construído, com os arquivos por trás de cada recurso. Pesquise nos dois antes de mudar algo que parece proposital.
