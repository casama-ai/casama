# Operar seu servidor

Esta página cobre o trabalho do dia a dia em um servidor do Casama em funcionamento: atualizações, backups, monitoramento, logs, encaminhamento do log de auditoria e escalabilidade. Os comandos usam a [CLI do Casama](/develop/cli), que envolve o `docker compose` da sua instalação.

## Comandos do dia a dia

Rode estes comandos na sua pasta de instalação, ou passe `--dir ~/casama` (ou defina `CASAMA_SELFHOST_DIR`).

| Tarefa          | Comando                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Status        | `casama selfhost status`                                                      |
| Logs          | `casama selfhost logs -f` (api e worker), ou indique os serviços: `logs migrate supervisor` |
| Iniciar         | `casama selfhost up`                                                          |
| Parar          | `casama selfhost down` (os dados são mantidos)                                         |
| Atualizar        | `casama selfhost update`                                                      |
| Licença       | `casama selfhost license` (veja [Licenças](/self-hosting/licenses))            |
| Fazer backup       | `casama selfhost backup --out /backups`                                       |
| Restaurar       | `casama selfhost restore /backups/<timestamp>`                                |
| Acesso pelo celular  | `casama selfhost remote status` (veja [Usar seu servidor no celular](/self-hosting/remote-access)) |

A maioria corresponde a comandos simples do Compose, se você preferir. Rode-os na sua pasta de instalação:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` para a pilha, mas não mexe nos computadores dos bots em execução, porque o supervisor os cria fora do Compose. Depois do próximo `up`, o worker arquiva e para os que ficaram ociosos por 5 minutos.

::: danger Não exclua os volumes
`docker compose down -v` exclui o banco de dados, os arquivos dos computadores e os certificados. A CLI nunca passa `-v`.
:::

## Uso de fornecedores

Os donos da instância podem abrir **Admin → Costs** (custos) para ver quanto o servidor gastou em qualquer período, por serviço, por cada uma das chaves do próprio servidor (mostradas pelo nome da configuração, nunca pelo valor), por app ou servidor MCP, por recurso, modelo e espaço de trabalho, e exportar em CSV. Os números são marcados como medidos, contados, fixos ou estimados; os dias são em UTC. Quando um provedor informa o próprio uso (o OpenRouter informa, por chave), a aba mostra esse número ao lado do número do servidor.

Os donos da instância podem abrir **Admin → Vendors** (fornecedores) para ver as cotas dos provedores, os saldos pré-pagos e as datas de renovação. Defina os créditos comprados e as datas de renovação de acordo com as suas próprias contas. O uso contado começa quando o monitoramento é instalado; ele não recupera chamadas feitas antes disso.

Uma leitura **Desconhecido** significa que a verificação falhou. Não significa que o provedor ainda tem crédito. Um provedor sem a credencial de monitoramento precisa ser configurado antes de poder informar um saldo. Comprar créditos e mudar os planos dos provedores continuam sendo ações na página de cobrança do provedor.

Os leitores de uso usam credenciais de monitoramento separadas, quando disponíveis:

| Provedor | Configurações |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | A `DEEPSEEK_SEARCH_API_KEY` existente |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | As credenciais do registrador existentes |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Guarde as credenciais no seu armazenamento de segredos. Os service tokens do MapTiler dão acesso total à conta; leve esse escopo em conta antes de fornecer um. O monitoramento do Google Maps precisa filtrar o método de tile cobrado; contar requisições de sessão ou de viewport superestimaria o uso de tiles. O leitor usa por padrão o método de tile verificado `maps_api.tas.TileService.GetTileMedia`.

Defina `VENDOR_ALERT_EMAILS` com os destinatários dos alertas, separados por vírgula. Sem isso, os alertas usam `INSTANCE_ADMIN_EMAILS`, ou a primeira conta da instância quando essa lista está vazia. O envio de e-mails usa o remetente transacional configurado e a alternativa. As contagens cobrem as chamadas feitas por este servidor; os envios do ZeptoMail feitos diretamente pelo Supabase Auth ficam de fora.

## Atualizar

```sh
casama selfhost update
```

Ele faz backup, baixa as imagens da nova versão, aplica as migrações do banco de dados, inicia a nova versão e verifica a saúde dela. Se a verificação falhar, ele volta para as imagens que você rodava antes. Veja [Atualizações e reversão](/self-hosting/updates).

**O que as pessoas percebem durante uma atualização.** Muito pouco. Enquanto a API reinicia, o Caddy segura as novas requisições (por até 30 segundos) e as repassa assim que ela responder, então o app espera um instante em vez de mostrar um erro; só um upload acima de 4 MiB enviado nesses segundos falha. A API que está parando deixa as requisições em andamento terminarem (`API_DRAIN_SECONDS`) e avisa as visualizações ao vivo, os terminais, os apps de desktop e as chamadas de voz que está reiniciando, para que se reconectem sozinhos. O worker termina a etapa em que cada bot está (`WORKER_DRAIN_SECONDS`), e o novo worker continua cada execução a partir dali. Uma execução que estava esperando alguém quando o código mudou é retomada por uma nova execução na mesma conversa. As chamadas telefônicas pelo Twilio terminam quando a API reinicia.

Observações:

- As migrações rodam automaticamente no serviço de execução única `migrate` a cada início, uma vez cada, em ordem. Elas ficam registradas em `public.casama_migrations`.
- Os computadores em execução mantêm a imagem com que iniciaram. Suspender arquiva a pasta pessoal de um computador e remove o contêiner dele, e retomar cria um contêiner novo a partir da imagem atual, então cada computador passa a usar a imagem nova, com seus arquivos, logins e configurações, na próxima vez que for suspenso e retomado ou reiniciado. É também assim que as ferramentas lá dentro (agent-browser, Playwright e as outras) ficam atualizadas: elas são fixadas nas imagens e chegam com uma nova versão, nunca por atualizações dentro dos computadores em execução. Um computador que nunca fica ocioso por 5 minutos mantém a imagem antiga até reiniciar. Os computadores do pool pré-aquecido com uma imagem antiga são substituídos em até um minuto.
- As execuções sobrevivem a reinícios. Execuções esperando uma aprovação, uma chave ou uma intervenção são retomadas depois da atualização, e o tempo de espera não conta para o limite de 30 minutos de uma execução. Uma execução cujas etapas registradas não correspondem mais ao novo código termina com “Casama was updated while this was waiting”. Uma ação que estava no meio da execução quando o worker parou não é repetida às cegas: consultas e ferramentas de baixo risco rodam de novo, e qualquer outra coisa avisa o bot que o Casama reiniciou enquanto ela rodava, para que ele verifique antes. Uma execução que ainda aparece como em andamento dois minutos depois que o fluxo dela terminou é marcada como falha.
- Com o acesso remoto ativado, a atualização mantém o `connector` rodando: ela lê `CASAMA_REMOTE_ACCESS` do `.env`.

### Imagens

Cada versão fixa as imagens por digest em `images.env`. Elas são públicas, assinadas com cosign, compiladas para `linux/amd64` e `linux/arm64` e não exigem login em registry:

| Imagem | O que é |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | A API e o worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | O supervisor do sandbox (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Migrações do banco de dados (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | A única saída dos computadores para a internet |
| `ghcr.io/casama-ai/turn` | O relay da visualização ao vivo |
| `ghcr.io/casama-ai/connector` | O connector do Casama Link (acesso remoto) |
| `ghcr.io/casama-ai/backup` | O contêiner de backup agendado |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Computadores dos bots |

Cada uma recebe a tag com a versão (como `2026.11.26-c20edba`) e `latest`.

## Fazer backup do seu servidor

```sh
casama selfhost backup --out /backups
```

Cada execução escreve uma pasta com data e hora, por exemplo `/backups/2026-11-11T09-30-00`, com:

| Arquivo              | Conteúdo                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | O banco de dados inteiro (formato custom do `pg_dump`)                    |
| `objects.tar.gz`  | Arquivos e pontos de controle dos computadores, do volume `objects`     |
| `library.tar.gz`  | Os arquivos guardados na Biblioteca e as imagens, vídeos e sons das conversas, do volume `library` (fica de fora quando está vazio) |
| `env`             | Uma cópia do `.env`, com todas as chaves                               |
| `vault-key`       | A chave raiz do Vault do banco de dados. Os segredos salvos no dump (chaves de modelo, logins de apps) não podem ser lidos em outra máquina sem ela |

`--out` usa por padrão `casama-backups` no diretório atual. Com armazenamento de objetos S3, os arquivos só cobrem os volumes locais, então faça backup do bucket com as ferramentas do seu provedor.

`library.tar.gz` é o mesmo arquivo que o [backup externo](#off-site-backups) agendado escreve, então o `casama selfhost restore` aceita qualquer um dos dois. Backups feitos antes de ele ser incluído são restaurados como antes, sem os arquivos da Biblioteca.

### Criptografar os backups e manter uma quantidade fixa

Os backups guardam todas as chaves do seu servidor, então criptografe-os antes que saiam da máquina. O Casama usa o [age](https://age-encryption.org).

1. Instale o age (`apt install age` ou `brew install age`).
2. Em outra máquina, crie um par de chaves:

   ```sh
   age-keygen -o backup.key
   ```

   Ele mostra a chave pública (`age1...`). Mantenha o `backup.key` fora do servidor.

3. Faça backup com criptografia e retenção:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Opção                 | O que faz                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Para onde vão as pastas de backup (padrão `casama-backups`).                                               |
| `--encrypt`            | Criptografa cada arquivo com o age (`postgres.dump.age` e assim por diante) e remove o texto puro.             |
| `--recipient <key>`    | Uma chave pública age (`age1...`) ou chave pública SSH para a qual criptografar. Repita para mais de uma.                    |
| `--keep <n>`           | Mantém só os n backups mais recentes em `--out`.                                                         |
| `--keep-days <n>`      | Remove backups com mais de n dias. Junto com `--keep`, um backup só sai quando está fora dos dois.    |

`CASAMA_BACKUP_RECIPIENTS` (separados por vírgula) pode substituir `--recipient`. A retenção só remove as pastas com data e hora que a própria CLI escreveu.

### Agendar backups

Rode o backup diariamente com cron e copie a pasta para fora da máquina. Por exemplo, no crontab de um usuário que pode rodar o Docker:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Depois sincronize `/backups` com outro armazenamento usando sua ferramenta de costume.

### Backups externos

A opção do instalador `--backups` inicia um contêiner `backup` que faz isso todos os dias, sem cron. Ele faz o dump do banco de dados, dos arquivos da Biblioteca e, opcionalmente, dos arquivos dos computadores, criptografa cada arquivo com o age e envia a pasta para qualquer bucket compatível com S3 (Cloudflare R2, AWS S3, Backblaze B2, MinIO). O `.env` e a chave do Vault (`vault-key`) só são incluídos quando `BACKUP_AGE_RECIPIENTS` está definido, então defina-o: sem a chave do Vault, uma restauração em outra máquina perde todos os segredos salvos. Se a criptografia falhar, a pasta é excluída e nada é enviado.

| Configuração | O que faz |
| --- | --- |
| `BACKUP_S3_BUCKET` | Nome do bucket. Vazio mantém os backups só no volume local `backups`. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` para o R2. Vazio para a AWS. |
| `BACKUP_S3_REGION` | `auto` para o R2. A região do bucket para a AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | A chave do bucket. |
| `BACKUP_S3_PREFIX` | Pasta no bucket (padrão `casama`). |
| `BACKUP_TIME` | `HH:MM` em UTC (padrão `03:30`). |
| `BACKUP_KEEP_DAYS` | Exclui backups com mais dessa quantidade de dias (padrão `30`). |
| `BACKUP_AGE_RECIPIENTS` | Chaves públicas age (`age1…`) ou chaves públicas SSH, separadas por vírgula. |
| `BACKUP_OBJECTS` | `true` para incluir os arquivos dos computadores (incrementais em um bucket, veja abaixo). |
| `BACKUP_PING_URL` | Chamado depois de cada sucesso. `/fail` é acrescentado depois de uma falha. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Os arquivos dos computadores são incrementais em um bucket.** Um arquivo nunca muda depois de escrito, então cada um é enviado uma vez, criptografado individualmente, para `<prefix>/objects/`. A pasta de cada noite guarda em vez disso o `objects-manifest.txt`, com os nomes dos arquivos que existiam naquela noite. Um arquivo excluído no servidor vai para `<prefix>/objects-deleted/<date>/` e sai depois de `BACKUP_KEEP_DAYS`, então toda noite guardada ainda pode ser remontada. Sem um bucket, cada backup local guarda um `objects.tar.gz` completo.

Para ler um de volta, o `fetch` baixa uma noite para uma pasta que a [Restauração](#restore) aceita. Com sua chave age, ele descriptografa cada arquivo e empacota os arquivos dos computadores em `objects.tar.gz`:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Para verificar um dump manualmente: `age -d -i backup.key -o postgres.dump postgres.dump.age` e depois `pg_restore --list postgres.dump`.

### Restauração

`restore` substitui os dados atuais pelo backup.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

Ele para a API e o worker, coloca a chave do Vault do backup no lugar e reinicia o banco de dados para carregá-la, restaura o banco de dados com `pg_restore --clean` como usuário admin do banco (para que as contas de login e os segredos salvos voltem com os donos), descompacta os arquivos dos computadores no volume `objects` e os arquivos da Biblioteca (`library.tar.gz`, de qualquer tipo de backup) no volume `library`, e inicia a pilha de novo.

Se as [chaves de criptografia](/self-hosting/configuration#encryption-keys) do servidor mudaram desde o backup, coloque de volta a `CONTENT_ENCRYPTION_KEY` do backup (ou mantenha-a em `CONTENT_ENCRYPTION_KEY_PREVIOUS`), senão o conteúdo protegido continua ilegível.

Um backup feito antes de o `vault-key` ser adicionado não tem a chave. Ele é restaurado sem problemas na máquina de onde veio; em uma máquina nova, os segredos salvos (chaves de modelo, logins de apps) precisam ser digitados de novo.

`restore` não mexe no `.env`. Para restaurar em uma máquina nova:

1. Instale a mesma versão na máquina nova (veja [Instalar em um servidor](/self-hosting/server)).
2. Copie o arquivo `env` do backup para `.env` (descriptografe-o antes com `age -d -i backup.key -o .env env.age` se estiver criptografado).
3. Rode `./install.sh` na pasta de instalação. Ele mantém esse `.env`, então a nova pilha usa as mesmas chaves. Sua licença vai junto para a máquina nova: veja [Mudar para um computador novo](/self-hosting/licenses#moving-to-a-new-computer).
4. Rode `casama selfhost restore <backup-folder>`.

::: warning Teste suas restaurações
O backup guarda o banco de dados, os arquivos dos computadores e o `.env`. Ele não inclui os outros volumes Docker (por exemplo `db-config`, que guarda a configuração do próprio banco de dados, ou os certificados do Caddy). De vez em quando, restaure em uma máquina reserva e confira se você consegue entrar, se os bots respondem com as chaves de modelo salvas e se um computador é retomado com os arquivos dele.
:::

## Monitoramento

O perfil `monitoring` adiciona o Prometheus, o node-exporter e um painel do Grafana.

1. Para ativar:

   ```sh
   ./install.sh --monitoring
   ```

   Ou adicione o perfil a uma pilha em funcionamento:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. O Grafana escuta em `127.0.0.1:3001` no servidor. No seu computador, abra um túnel SSH:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Abra `http://localhost:3001` e entre como `admin` com a `GRAFANA_ADMIN_PASSWORD` do `.env`. O painel **Casama overview** já vem configurado.

O Prometheus guarda 30 dias de dados e não é publicado no host. Ele coleta o `/metrics` da API dentro da pilha com o `METRICS_TOKEN`, e o node-exporter para as métricas do host.

### Métricas

A API serve as métricas do Prometheus em `/metrics` com um bearer token (`METRICS_TOKEN`). O Caddy não roteia `/metrics`, então ele só é acessível dentro da pilha. Os valores são calculados a partir do Postgres a cada coleta.

| Métrica                                  | O que mede                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Execuções criadas nos últimos 15 minutos, por status          |
| `casama_run_failure_ratio_15m`          | Execuções com falha entre as execuções concluídas, nos últimos 15 minutos       |
| `casama_time_to_first_token_seconds`    | Do início da execução até o primeiro token do modelo, p50 e p95, na última hora  |
| `casama_computer_start_seconds`         | Tempo de início ou retomada de um computador, p50 e p95, na última hora     |
| `casama_computers`                      | Computadores por estado                                      |
| `casama_cost_per_run_usd`               | Custo médio das execuções concluídas, na última hora               |
| `casama_queue_depth`                    | Fluxos na fila e em execução, por fila                  |
| `casama_http_requests_total`            | Respostas da API por status                                 |
| `casama_http_request_seconds_sum`, `_count` | Tempo total de resposta da API e número de respostas medidas         |

### Alertas

As regras de alerta do perfil:

| Alerta                          | Dispara quando                                                         | Gravidade |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Mais de 5% das execuções falharam em 15 minutos (pelo menos 20 concluídas), por 5 minutos | page     |
| `CasamaSandboxMemoryHigh`      | Um host está acima de 85% de memória por 10 minutos                          | page     |
| `CasamaTimeToFirstTokenSlow`   | O p95 do tempo até o primeiro token está acima de 3 segundos por 15 minutos          | warn     |
| `CasamaQueueBacklog`           | Mais de 200 execuções estão esperando, por 10 minutos                     | warn     |
| `CasamaApiDown`                | O Prometheus não consegue coletar a API por 2 minutos                      | page     |
| `CasamaDiskFilling`            | Um disco está mais de 85% cheio por 15 minutos                             | page     |

O perfil inclui o Alertmanager. Defina `ALERT_EMAIL` no `.env` e os alertas são enviados por e-mail para lá pelo mesmo servidor SMTP dos e-mails de login (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, enviados de `SMTP_ADMIN_EMAIL`). Sem `ALERT_EMAIL`, os alertas aparecem só no Prometheus.

### Limites que mantêm o servidor no ar

- **Memória dos computadores dos bots:** o instalador define `COMPUTER_HOST_MEMORY_GB` como a memória da máquina menos 4 GB (no mínimo 2 GB), quando ainda não está definido. Acima disso, um computador espera para iniciar com `capacity_full` em vez de deixar o banco de dados sem memória. Mude o número no `.env`; um computador sem tamanho registrado conta como `COMPUTER_MEMORY_MB` (2.048 por padrão). Veja [Capacidade do servidor](#server-capacity).
- **Logs:** cada contêiner do Casama mantém no máximo 5 arquivos de log de 20 MB, e cada computador de bot 3 de 10 MB.
- **A saúde do worker:** o contêiner do worker fica unhealthy quando o tick de cada minuto não roda por 3 minutos; `casama selfhost status` mostra isso.
- **Disco por computador:** sem limite no armazenamento comum do Docker. Um limite rígido precisa de cotas de projeto XFS no host do sandbox; `CasamaDiskFilling` avisa antes de o disco encher.

### Capacidade do servidor

O worker mede o host a cada 5 minutos: memória livre, carga, uso de disco e a memória ocupada pelos computadores dos bots em execução. As medições ficam guardadas por 90 dias.

Em **Configurações → Console de admin**, o cartão **Capacidade do servidor** mostra a memória dos computadores em relação a `COMPUTER_HOST_MEMORY_GB`, a memória livre, o disco e a carga, o pico diário em 30 dias, os inícios de computador recusados e quantas semanas faltam para encher na tendência atual. Sem um limite definido, ele diz “Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room.”

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

Os donos da instância (`INSTANCE_ADMIN_EMAILS`, senão a primeira conta) recebem alertas na caixa de entrada do app, por push e por e-mail (Resend ou SMTP), cada tipo no máximo uma vez por dia:

| Alerta          | Quando                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Aviso antecipado  | O pico diário dos computadores passou de 60% do limite em 3 dos últimos 7 dias |
| Cheio           | O início de um computador foi recusado porque o limite estava cheio                 |
| Pouca memória     | Memória livre do host abaixo de 1,5 GB por 10 minutos                             |
| Disco           | O disco está mais de 80% cheio                                                |

Estes alertas não precisam do perfil de monitoramento. O push para eles precisa do `FCM_SERVICE_ACCOUNT` próprio do servidor; em um servidor vinculado pelo Casama Link mas sem ele, os alertas chegam só pela caixa de entrada e por e-mail.

### O console de admin

Os donos da instância veem um resumo de saúde em **Configurações → Console de admin**: o banco de dados, o worker, o supervisor do sandbox, o relay da visualização ao vivo, os computadores pessoais, o e-mail, os relatórios de erro, a licença e a telemetria, cada um indicando se está configurado e saudável, mais o cartão [Capacidade do servidor](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

O cartão **Usage margin** (margem de uso) é para um servidor que cobra créditos pelas próprias chaves (`BILLING_ENABLED`). Em 7, 30 ou 90 dias, ele mostra o que foi cobrado, o que os provedores cobraram do servidor (incluindo a taxa de 5,5% do OpenRouter) e a margem. Ele detalha esses valores por tipo e para os 20 maiores espaços de trabalho. O tempo de computador conta pela taxa do provedor em `COMPUTER_RATES` (no seu próprio host Docker, defina-a como o custo da máquina para você; Admin → Pricing (preços) só muda o que é cobrado dos espaços de trabalho). A busca na web nos provedores do próprio servidor e o uso devolvido por execuções com falha contam como custo, mesmo sem nada ser cobrado por eles. Qualquer cobrança sem custo registrado (linhas antigas) aparece separada e fica fora da margem. Os mesmos números vêm de `GET /v1/admin/margin?days=30`.

Com **Configurações > Mostrar uso nas respostas** ativado, o detalhamento de uma resposta para um dono da instância também mostra o custo do servidor e a margem daquela resposta, inclusive em cada linha. Ninguém mais vê esses números: a API os omite, e os membros não conseguem ler a coluna de custo da tabela de uso.

### Modelos de decisão

Um modelo de decisão não escreve; ele responde a verificações curtas de sim ou não em bem menos de um segundo, e o Casama pode consultá-lo junto com as próprias regras (D-454). Todo uso fica **desativado** até você defini-lo, e nada muda para ninguém enquanto ele estiver desativado ou em modo sombra. Ele precisa da chave compartilhada do OpenRouter do servidor (`CLOUD_MODEL_UPSTREAM_KEY`); sem ela, fica desativado.

| Uso | O que faz quando ativado |
|---|---|
| `scan_gate` | Encerra uma verificação de aviso sem o modelo quando os novos e-mails, eventos da agenda e itens do quadro claramente não têm nada que valha contar (no máximo 3 seguidas por bot) |
| `reply_check` | Manda a resposta de uma execução curta para a verificação existente de “ela afirma mais do que fez” quando parece que sim; pula a etapa de memória quando claramente não há nada para lembrar; conta um “isso está errado” claro como uma correção para o aprendizado de habilidades |
| `push_score` | Segura para o próximo resumo uma sugestão normal que a pessoa provavelmente não quer agora. As urgentes nunca são seguradas |
| `tool_gate` | Transforma em um pedido de aprovação uma ação de saída que não corresponde ao que a pessoa pediu. Ele só acrescenta pedidos e não mexe no Acesso total |
| `long_run` | Diz a uma execução que fica se repetindo para entregar o que já tem, mais cedo |
| `effort` | Deixa uma mensagem de chat simples pensar com esforço baixo |
| `watcher_gate` | Não inicia nenhuma execução para uma mudança de monitoramento que claramente não atende à condição dele |

Cada uso é `off`, `shadow` (os modelos sombra são consultados e as respostas deles ficam registradas ao lado do que realmente aconteceu, sem que nada aja com base nelas) ou `on` (as respostas confiantes do modelo escolhido agem). Defina-os com `GET` e `PUT /v1/admin/decisions` (só o dono); `GET /v1/admin/decisions/results?days=14` mostra, por modelo e por limiar de 0,05 a 0,95, em quantos casos ele teria agido e quantos desses estariam errados. O registro guarda as respostas como números, nunca o conteúdo, por 90 dias.

Antes, adicione cada modelo que você usar a qualquer lista de permissão da sua chave do OpenRouter. As chamadas em modo sombra são registradas sem custo para os espaços de trabalho; as chamadas de um uso ativado são cobradas como as outras chamadas em segundo plano quando `BILLING_ENABLED` está definido.

### Depoimentos

Em **Configurações → Console de admin → Depoimentos**, o dono da instância guarda citações curtas de pessoas reais sobre o serviço do servidor, cada uma com o que a pessoa autorizou, palavra por palavra. Uma citação só aparece quando está **No ar**, e só onde você escolher: a tela de login e a tela de planos no app (pelo menos duas citações no ar, senão nada aparece), e qualquer site que você criar a partir do `GET /v1/testimonials` público (sem login, em cache por uma hora; ele retorna a citação, o nome e o cargo exibidos, as estrelas, a origem e um rótulo, nunca e-mails, contas ou o registro de consentimento).

- Uma citação não pode ir ao ar sem o texto de consentimento, nem enquanto as palavras dela começarem com `[PLACEHOLDER`.
- **Retirado** tira a citação do ar e mantém o registro de consentimento (a cópia do app é atualizada em até um dia); Excluir a remove de vez. Uma citação retirada só volta com um novo consentimento, e nunca enquanto a conta dela estiver sendo excluída. Excluir uma conta retira na hora as citações ligadas a ela.
- Quem recebeu algo em troca de uma citação (meses grátis, um desconto ligado à avaliação) ganha um rótulo, como “Recebeu um desconto”.
- O app também pode perguntar às pessoas “Está gostando do Casama? Conte pra gente em uma frase.” depois de um bom momento. Isso fica desativado até você ativar a flag remota `testimonial_ask` em [Configurações remotas do app](#remote-app-settings). O que as pessoas enviam chega como rascunho (um por pessoa a cada 90 dias) e nunca aparece sozinho.

### Configurações remotas do app

Em Configurações → console de admin → **Configurações do app**, o dono da instância pode mudar todos os apps instalados sem uma nova versão. As configurações são em JSON:

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: apps mais antigos que isso em uma plataforma mostram **Hora de atualizar o Casama** no lugar do app, com um botão **Atualizar** que leva a `update_urls` daquela plataforma. Plataformas: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }` cobre todos os apps com essa mensagem até voltar a ser `null`.
- `announcements`: até 10 banners. Cada um tem um `id`, um `title`, um `body` opcional, `url`, `level` (`info` ou `warning`), uma janela de tempo, `platforms` e `min_version` / `max_version`. Um banner dispensado continua dispensado naquele dispositivo.
- `flags`: chaves liga/desliga que o app lê pelo nome.
- `links` (D-372): substitui um link que o app abre, pelo nome. Os valores precisam ser `https://`; um nome que você deixar de fora mantém o link do próprio app. Nomes: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64` e o vídeo de introdução (D-459): `intro_video` (o vídeo em 16:9), `intro_video_vertical` (a versão em 9:16 para celulares na vertical; sem ela, os celulares reproduzem `intro_video`) e `intro_video_youtube` / `intro_video_youtube_vertical` (**Assistir no YouTube** no player). Um link de vídeo terminado em `.mp4`, `.m4v`, `.mov`, `.webm` ou `.m3u8` é reproduzido no player do próprio app; qualquer outro link, como uma página do YouTube, abre no navegador. A flag `intro_video` definida como `false` esconde a linha do vídeo nas conversas novas.
- `prompts` (D-372): os prompts prontos da extensão do Chrome, pelo nome: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (o menu do botão direito) e `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (escrevendo em uma caixa de texto). Até 40, de 1 a 1.000 caracteres cada.
- `quick_reactions` (D-372): os 1 a 8 emojis oferecidos primeiro ao reagir a uma mensagem.
- `crash_reporter` (D-417): qual relator de falhas os apps rodam, `sentry`, `crashlytics`, `posthog` ou `none`, como `default` e por plataforma, por exemplo `{ "default": "sentry", "android": "crashlytics" }`. Os apps aplicam isso na próxima abertura. Veja [Qual relator de falhas roda](/self-hosting/configuration#which-crash-reporter-runs).

O servidor acrescenta `names` (nomes de exibição para apps de chamadas de ferramentas e provedores de DNS) ao que envia; não é algo que você define. Apps mais antigos ignoram todo campo que não conhecem.

**Textos de e-mail** (D-372), ao lado de Configurações do app, muda o texto dos e-mails de boas-vindas (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) e do resumo da galeria (`gallery_digest`): por tipo, um `subject` opcional, `preheader` (`{count}` é o número de itens novos em um resumo), `title`, `intro` (1 a 8 parágrafos, depois da saudação “Hi …,”) e `button`. A tela abre com os textos integrados; um campo que você remover volta para eles. Os links, a saudação, a lista de itens de um resumo e os e-mails de cobrança e de domínio continuam como o Casama os escreve.

Os apps leem as configurações sem login (`GET /v1/app-config`), a cada meia hora e sempre que voltam para o primeiro plano, e guardam a última cópia para quando estiverem offline.

### Endpoints de saúde

| Endpoint    | O que verifica                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | Se o processo da API responde. Sempre `200` enquanto ela estiver no ar.               |
| `/readyz`   | Se a API consegue acessar o banco de dados. Caso contrário, `503` com `"degraded"`. |

O supervisor tem o próprio `/healthz` na porta 8788, dentro da pilha.

## Logs

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` mostra as últimas 200 linhas de cada serviço; `-f` acompanha em tempo real. A API, o worker, o supervisor e o proxy de saída escrevem linhas JSON, um evento cada. O proxy de saída registra cada conexão de saída que um computador faz.

Para ver os computadores dos bots, que rodam fora do Compose:

```sh
docker ps --filter name=casama-c-
```

Defina o nível de detalhe da API e do worker com `LOG_LEVEL` (veja [Telemetria e observabilidade](/self-hosting/configuration#telemetry-and-observability)). Para traces por execução, use o Langfuse ou um coletor do OpenTelemetry (veja [Telemetria e observabilidade](/self-hosting/configuration#telemetry-and-observability)).

## Encaminhamento do log de auditoria

O encaminhamento do log de auditoria transmite o log de auditoria de cada espaço de trabalho para os seus próprios sistemas. É um recurso empresarial: precisa de uma chave de licença que inclua `audit_forwarding`. Sem ela, os endpoints respondem `402`.

Os donos e admins de um espaço de trabalho gerenciam os encaminhadores pela API em `/v1/orgs/{id}/audit-forwarders` (`GET` para listar, `POST` para adicionar, `DELETE /{forwarder_id}` para remover). Cada encaminhador envia para um destino:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Obrigatório: o segredo de assinatura                                     |
| `otlp`    | `url` (o Casama envia para `<url>/v1/logs`)                          | Opcional: JSON com cabeçalhos extras, por exemplo um token de autenticação       |
| `s3`      | `bucket`; opcionais `endpoint`, `region` (padrão `us-east-1`), `prefix` (padrão `casama-audit`) | Obrigatório: `{"access_key_id":"...","secret_access_key":"..."}` |

Por exemplo, um webhook assinado:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` é o token de acesso de um admin com login (veja [API](/develop/api)). Adicione `"from":"start"` para enviar todo o histórico em vez de começar de agora.

Como a entrega funciona:

- O worker faz uma passada a cada minuto e envia as linhas novas em ordem, em lotes de até 500.
- **Webhook:** JSON `{forwarder_id, events}` com um cabeçalho `X-Casama-Signature: t=<unix>,v1=<hex>`, o HMAC-SHA256 de `<t>.<body>` com o seu segredo.
- **OTLP:** cada linha vira um registro de log em `service.name=casama`, escopo `casama.audit`.
- **S3:** um objeto JSON Lines por lote em `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, no estilo path, então AWS S3, R2 e MinIO funcionam.
- A entrega é pelo menos uma vez. Um lote com falha fica onde está (o `last_error` do encaminhador diz o motivo) e é enviado de novo na próxima passada.

Os segredos ficam guardados no Supabase Vault.

## Escalabilidade

**Concorrência do worker.** `RUN_CONCURRENCY` (padrão `20`) é quantas execuções um worker processa ao mesmo tempo. Aumente em uma máquina maior e depois rode `casama selfhost up`. O worker abre até `RUN_CONCURRENCY + 5` conexões com o banco de dados. Acompanhe `casama_queue_depth` e o alerta `CasamaQueueBacklog` para saber quando você precisa de mais.

**Tamanho do computador.** `COMPUTER_MEMORY_MB` (padrão `2048`) define a memória de cada computador novo. Cada computador também recebe 1 CPU, 512 processos, um `/tmp` de 1 GB e 512 MB de memória compartilhada. Planeje a memória do host como cerca de 2 GB por computador em execução, mais a própria pilha.

**Pool pré-aquecido.** `WARM_POOL_SIZE` mantém essa quantidade de computadores headless iniciados e sem dono, para que um computador novo inicie em segundos em vez de dar boot. Um computador novo com o tamanho padrão pega um deles, e o pool é reabastecido depois de cada uso e a cada minuto. Computadores com desktop e de tamanho personalizado sempre iniciam do zero. Cada membro do pool usa memória enquanto espera. Só funciona com o provedor Docker.

**Computadores ociosos.** O worker suspende os computadores depois de 5 minutos sem atividade, então só os computadores em uso ocupam memória e CPU. Terminais abertos, comandos em execução e espectadores ao vivo mantêm um computador ativo. Com o provedor Docker, um computador suspenso mantém a pasta pessoal no disco por 24 horas (`COMPUTER_WARM_HOURS`), então é retomado em poucos segundos; depois disso, ou antes, quando o disco está com menos de 25% livre, a pasta pessoal é arquivada no armazenamento de objetos e removida. Abaixo de 10% livre, as suspensões arquivam na hora. `COMPUTER_WARM_SLEEP=off` arquiva a cada suspensão, como antes.

### Rodar os computadores em um host separado

Em um servidor público, mantenha o código não confiável e o socket do Docker fora da máquina que guarda seus dados. O supervisor, o proxy de saída e o relay TURN precisam rodar juntos no host dos computadores: o supervisor conecta o proxy e o relay à rede de cada computador pelo nome do contêiner.

1. No host dos computadores, descompacte a mesma versão e copie o `.env` e o `images.env` do host do app.
2. No arquivo compose do host dos computadores, publique a porta do supervisor só na interface privada, por exemplo em `services.supervisor`:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Baixe e inicie só esses serviços:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. Nos dois hosts, defina `TURN_PUBLIC_HOST` como um nome que aponte para o host dos computadores e abra a 3478 (UDP e TCP) lá.
5. No host do app, o arquivo compose define `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` no bloco compartilhado `x-casama`. Mude para o endereço privado do host dos computadores (`http://10.0.0.2:8788`) e depois pare e remova os serviços locais `supervisor`, `egress` e `turn`.
6. Conecte os dois hosts por uma rede privada ou WireGuard. O supervisor verifica o `SUPERVISOR_TOKEN` em toda chamada, mas ele nunca deve ser acessível pela internet.

Com os computadores em outro host, os arquivos deles ficam no volume `objects` desse host. Faça backup lá, ou mude para o [armazenamento de objetos S3](/self-hosting/configuration#object-storage) para que os dois hosts vejam o mesmo armazenamento. Adicione o node-exporter do host dos computadores às configurações do seu Prometheus para receber os alertas de memória dele.

## Kubernetes

Um Helm chart está planejado para uma versão futura. Hoje, um servidor auto-hospedado roda no Docker Compose.

## Contas inativas

**Admin → Visão geral → Contas inativas** define cada etapa da regra de contas sem uso como **Desativado**, **Relatório** ou **Ativado**. Tudo vem **Desativado** por padrão. **Relatório** só conta o que aconteceria. **Ativado** age 14 dias depois que você toca em **Avisar todos por e-mail sobre a regra**. A tarefa roda diariamente às 04:05 UTC. Uma limpeza diária dos arquivos dos computadores também remove uploads pela metade e arquivos sem referência; ela se recusa a rodar se fosse excluir mais da metade do armazenamento. Veja [Contas inativas](/guide/privacy#inactive-accounts) para a regra.

## Veja também

- [Auto-hospedagem](/self-hosting/)
- [Configuração](/self-hosting/configuration)
- [Provedores de computadores](/self-hosting/computers)
- [Solução de problemas](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
