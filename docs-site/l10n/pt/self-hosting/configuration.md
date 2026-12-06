# Configuração

Todas as configurações de uma instalação com Compose ficam em um único arquivo: `.env`. O instalador o escreve na primeira execução com segredos gerados e alguns padrões. Esta página lista todas as configurações que você pode colocar nele, agrupadas por tema, com o padrão e o que cada uma faz.

O `images.env`, ao lado dele, fixa as imagens da versão que você roda; o instalador e as atualizações o escrevem. Veja [Banco de dados e autenticação](#database-and-auth) para as configurações que o Compose define para você.

## Mudar uma configuração

1. Edite o `.env`. Use um `NAME=value` por linha. Um valor vazio conta como não definido.
2. Aplique a mudança:

   ```sh
   casama selfhost up
   ```

   Ou, sem a CLI:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

O Compose recria todo serviço cujas configurações mudaram. Todos os serviços do Casama leem as configurações só ao iniciar, então toda mudança precisa desta etapa. `docker compose restart` não basta: ele reinicia os contêineres com as configurações antigas.

::: tip Perfis opcionais
O `casama selfhost up` não indica nenhum perfil do Compose, exceto `link`, que ele adiciona enquanto o acesso remoto estiver ativado. Se você mudou uma configuração de monitoramento, busca, PDFs de páginas ou backups, adicione o perfil: `docker compose ... --profile monitoring up -d`. O Docker Compose também lê `COMPOSE_PROFILES` do arquivo env, então `COMPOSE_PROFILES=monitoring,web` no `.env` os mantém ativos em todo comando. Rodar `./install.sh` de novo adiciona o perfil `backup` sozinho se você instalou com `--backups`.
:::

Algumas configurações são lidas pelo servidor, mas não são repassadas pelo arquivo compose incluído. Elas estão listadas em [Configurações avançadas](#advanced-settings), com instruções de como adicioná-las.

## Núcleo e URLs

| Nome                     | Padrão                         | O que faz                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Definido pelo instalador            | O que o Caddy serve: um domínio (`casama.example.com`, HTTPS automático) ou `:80` (HTTP simples, para `--local` ou atrás de outro proxy).      |
| `CASAMA_PUBLIC_URL`      | Definido pelo instalador            | O endereço público, por exemplo `https://casama.example.com`. Usado como endereço da API, do app e do Supabase, e para os redirecionamentos do Auth.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | O endereço do app web, quando ele é servido em um host próprio (por exemplo `https://app.example.com`). Os links em e-mails e convites vão para lá, a menos que `CASAMA_OPEN_URL` esteja definido. |
| `CASAMA_OPEN_URL`        | (vazio)                         | Uma página que abre os links no app instalado ou, se não houver, no app web (o Casama Cloud usa `https://casama.ai/open`). Vazio: os links vão para o app web. |
| `HTTP_PORT`              | `80`                            | Porta do host em que o Caddy escuta HTTP.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Porta do host em que o Caddy escuta HTTPS.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Onde o Caddy serve as Pages: um domínio próprio (`pages.example.com`, HTTPS automático) ou uma porta.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | O endereço público das Pages, usado nos links para as páginas dos bots. Defina de acordo com `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Porta do host que o Caddy publica para as Pages.                                                                                                  |
| `CORS_ORIGINS`           | (vazio)                         | Origens web extras, separadas por vírgula, que podem chamar a API pelo navegador. O endereço público é sempre permitido.                       |
| `CHROME_EXTENSION_IDS`   | O id do Casama para Chrome         | Ids de extensões que podem chamar a API pelo Chrome ou Edge, separados por vírgula. O padrão permite o Casama para Chrome. Adicione um id para permitir sua própria versão. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Permite que o Casama para Firefox chame a API. O Firefox dá a cada instalação um endereço próprio, então ela não pode ser listada por id; `false` a bloqueia. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Requisições por minuto na API e nos webhooks, por usuário conectado ou, senão, por endereço IP. Os endpoints do Casama Link recebem dez vezes mais. |
| `UPDATE_CHECK_URL`       | (vazio: sem verificação de atualizações)       | Onde o console de admin procura novas versões, no formato da API de latest release do GitHub.                                         |
| `CASAMA_IMAGE_SERVER` e os outros `CASAMA_IMAGE_*` | Da versão, em `images.env` | A imagem exata que cada serviço roda, fixada por digest. As atualizações as reescrevem. |
| `CASAMA_ENGINE_VERSION`  | Da versão, em `images.env` | A versão do engine que você roda.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Quanto tempo uma API que está parando deixa as requisições em andamento terminarem antes de sair.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Quando um deploy inicia a nova API primeiro e faz a passagem (SIGUSR2), quanto tempo a antiga continua cuidando das chamadas de voz e telefônicas.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Quanto tempo um worker que está parando deixa a etapa em que cada bot está terminar; as execuções continuam no próximo worker.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | O endereço em que as portas HTTP, HTTPS e de Pages do Caddy escutam. `--behind-proxy` e `--local` definem `127.0.0.1`; `--lan` define `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (vazio: `X-Forwarded-For`)    | Um cabeçalho que sua borda define com o endereço de quem chama, para os limites de taxa em requisições sem login. Atrás do Cloudflare, `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (vazio: o padrão do Auth)         | O mesmo para os limites de login por chamador do Supabase Auth. Atrás do Cloudflare, `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Prefixo dos nomes fixos dos contêineres e dos contêineres, redes e volumes dos computadores dos bots. Mude-o para rodar duas pilhas em uma máquina. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | A página que um QR code de login abre, que entrega o código ao app. O código vai depois do `#`, então a página nunca o recebe.           |

**Pages em domínio próprio.** As páginas web dos bots são servidas de uma origem separada, para que os scripts de uma página nunca compartilhem a origem com o Casama. Em um servidor público, dê a elas um nome próprio:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Aponte o DNS do nome para o servidor; o Caddy obtém o certificado automaticamente.

**Mudar o endereço depois de instalar.** Rodar o instalador de novo não muda o endereço. Edite estes juntos e depois rode `casama selfhost up`:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Atrás de outro proxy

Se um balanceador de carga ou outro proxy reverso encerra o TLS:

1. Defina `CASAMA_SITE=:80` para que o Caddy sirva HTTP simples. `./install.sh --behind-proxy --domain <name>` faz isso.
2. Mantenha `CASAMA_PUBLIC_URL` no endereço público `https://`.
3. Encaminhe seu proxy para a porta HTTP do Caddy (`HTTP_PORT`), incluindo os upgrades de WebSocket.
4. Defina `HTTP_BIND=127.0.0.1` (o instalador faz isso com `--behind-proxy`). As portas publicadas pelo Docker ignoram o firewall do host, então `0.0.0.0` serviria HTTP simples para qualquer um que alcance o IP do servidor.
5. Mantenha a porta 3478 (UDP e TCP) acessível diretamente para a visualização ao vivo e defina `TURN_PUBLIC_HOST` (`--turn-host`) como um nome que aponte para o servidor só por DNS, sem passar pelo proxy HTTP. A mídia fica dentro do coturn, então a faixa de relay 49160–49260 não precisa estar aberta.
6. Se o proxy for um túnel na mesma máquina (o Cloudflare Tunnel, por exemplo), toda requisição chega ao Caddy pelo endereço do próprio túnel. Defina `TRUSTED_CLIENT_IP_HEADER` como o cabeçalho que traz o endereço real (`cf-connecting-ip` para o Cloudflare), ou todos os chamadores sem login vão compartilhar um único limite de taxa.

## Licença

| Nome | Padrão | O que faz |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` no arquivo compose de auto-hospedagem | Ativa as verificações de licença. |
| `CASAMA_INSTANCE_ID` | Gerado | Um id aleatório para este servidor. O instalador o escreve uma vez; mantenha-o. Sua licença está vinculada a ele. |
| `CASAMA_LICENSE_KEY` | (vazio) | Uma chave de licença. O app de desktop escreve sua chave pessoal aqui. Uma chave definida depois no app ou com `casama selfhost license` fica guardada no banco de dados e prevalece quando for mais nova. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Onde o servidor renova a licença. |

Veja [Licenças](/self-hosting/licenses).

## Segredos gerados

O instalador gera estes na primeira execução. Não os edite em um servidor em funcionamento, a menos que a tabela diga que é seguro: vários ficam gravados no banco de dados ou uns nos outros.

| Nome                     | O que é                                                                     | Pode mudar?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Senha do Postgres e das service roles do Supabase                           | Não. O Postgres mantém a senha com que foi iniciado pela primeira vez.              |
| `WORKER_DB_PASSWORD`     | Senha de `casama_worker`, o papel de banco de dados do worker com privilégio mínimo       | Sim. O serviço `migrate` a define de novo a cada início.                |
| `AUTH_HOOK_SECRET`       | Segredo compartilhado do hook de cadastro (`v1,whsec_…`), no Auth e na API         | Sim, se você mudar nos dois lugares e reiniciar o Auth e a API.      |
| `JWT_SECRET`             | Assina os tokens do Supabase                                                          | Não. `ANON_KEY` e `SERVICE_ROLE_KEY` são assinados com ele.               |
| `ANON_KEY`               | Chave anon do Supabase (um JWT)                                                      | Não                                                                     |
| `SERVICE_ROLE_KEY`       | Chave de service role do Supabase (um JWT)                                              | Não                                                                     |
| `SECRET_KEY_BASE`        | O segredo do Supabase Realtime                                                     | Não                                                                     |
| `REALTIME_ENC_KEY`       | A chave de criptografia do Supabase Realtime                                             | Não                                                                     |
| `SAML_PRIVATE_KEY`       | A chave de assinatura SAML do Supabase Auth (RSA, PKCS#1, DER em base64)                     | Não                                                                     |
| `SUPERVISOR_TOKEN`       | O token da API e do worker para o supervisor (16+ caracteres)                 | Sim, com um `casama selfhost up` completo                                   |
| `COMPUTER_TOKEN_SECRET`  | Gera os tokens próprios de cada computador                                             | Não. Os computadores existentes parariam de responder.                            |
| `EGRESS_CONTROL_TOKEN`   | O token do supervisor para a API de controle do proxy de saída                      | Sim, com um `casama selfhost up` completo                                   |
| `INTERNAL_TOKEN`         | Segredo compartilhado para os endpoints internos da API (32+ caracteres)                | Sim, com um `casama selfhost up` completo                                   |
| `TURN_SECRET`            | O segredo compartilhado do coturn para credenciais de visualização ao vivo de vida curta (16+ caracteres)   | Sim, com um `casama selfhost up` completo                                   |
| `SEARXNG_SECRET`         | O segredo próprio do SearXNG (perfil search)                                          | Sim, com um `casama selfhost up` completo                                   |
| `METRICS_TOKEN`          | Bearer token para `/metrics` (16+ caracteres)                                   | Sim. O Prometheus o recebe quando reinicia.                           |
| `GRAFANA_ADMIN_PASSWORD` | A senha do `admin` do Grafana (perfil monitoring)                                | Só antes do primeiro início do Grafana; depois, mude-a no próprio Grafana.     |

O instalador também gera `CONTENT_ENCRYPTION_KEY`, a menos que você use o AWS KMS. Veja [Chaves de criptografia](#encryption-keys): ela não pode ser mudada como as outras.

## Banco de dados e autenticação

O Compose configura estes para a API e o worker a partir dos segredos gerados. Defina-os você mesmo só em uma configuração personalizada.

| Nome                        | Padrão                       | O que faz                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` ou `worker`. A API e o worker usam a mesma imagem.                                                     |
| `PORT`                      | `8787`                        | A porta HTTP da API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Defina `production` em produção (o Compose faz isso).                                                                |
| `DATABASE_URL`              | Obrigatório                      | URL do Postgres com acesso total, para a API.                                                                    |
| `WORKER_DATABASE_URL`       | Usa `DATABASE_URL` se não houver  | A URL do worker com privilégio mínimo (`casama_worker`). O Compose a monta a partir de `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Obrigatório                      | O endereço público do Supabase. O Compose usa `CASAMA_PUBLIC_URL`, já que o Caddy roteia `/auth/v1` e companhia.        |
| `SUPABASE_ANON_KEY`         | Obrigatório                      | Chave anon do Supabase. Os apps a recebem do servidor.                                                            |
| `SUPABASE_JWT_SECRET`       | (vazio: verificar com JWKS)     | O segredo HS256 do Supabase. Quando não está definido, os tokens são verificados com o JWKS do projeto.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (vazio)                       | Necessário para administrar o SSO SAML e para os códigos de login (escanear para entrar).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Como o servidor acessa o próprio Supabase. O Compose usa `http://kong:8000`, já que o endereço público pode não responder de dentro da pilha. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | O endereço público do app. Sempre permitido pelo CORS.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Onde começam os links de e-mails, convites e compartilhamentos, quando uma página deve entregá-los ao app instalado (D-326). O Compose usa `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | A origem da requisição          | O endereço público da API, usado nos redirecionamentos OAuth, nos webhooks de chamadas telefônicas e na visualização ao vivo.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Endereço público das Pages. O Compose o define a partir de `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (não definido: Pages não são servidas)     | Porta em que o processo da API serve as Pages. O Compose usa `8790` dentro da pilha.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Como o worker acessa os endpoints internos da API.                                                           |
| `INTERNAL_TOKEN`            | Derivado de `DATABASE_URL`   | Segredo compartilhado para os endpoints internos. Sempre defina um valor aleatório; sem ele, o servidor emite um aviso em produção.  |
| `SERVER_ALARM_TOKEN`        | (não definido: rota desativada)            | Bearer token para `POST /hooks/server-alarm`: o próprio script de monitoramento de um host o usa para disparar um alerta para o dono.      |
| `SUPERVISOR_URL`            | (não definido: sem computadores)         | O endereço do supervisor do sandbox. O Compose usa `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (não definido)                       | Token para o supervisor.                                                                                      |

## PDFs de páginas

**Exportar PDF** em uma página a imprime com o Chromium headless. O Chromium não consegue manter o próprio sandbox dentro de um contêiner comum, então ele roda em um contêiner só dele (Gotenberg, cerca de 500 MB) que não guarda nenhum segredo e fica em uma rede privada só com a API: sem internet, sem banco de dados. As páginas são impressas a partir do que a API envia; URLs externas e outros arquivos são bloqueados.

1. Adicione `pdf` a `COMPOSE_PROFILES` no `.env` (ou passe `--profile pdf`).
2. Defina `PDF_RENDERER_URL=http://pdf:3000` no mesmo arquivo.
3. Rode `docker compose --env-file .env --env-file images.env up -d`.

| Nome               | Padrão                 | O que faz                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (vazio: exportação de PDF desativada) | O endereço do sidecar de PDF. No Compose: `http://pdf:3000`. |

### PDFs e arquivos do Word que os bots criam

Os bots criam arquivos PDF e do Word a partir de texto no próprio worker, sem sidecar e sem computador. A imagem do servidor inclui a Noto Sans CJK para chinês, japonês e coreano, então não há nada a configurar. Se você roda o worker fora da imagem, instale a Noto Sans CJK (`NotoSansCJK-Regular.ttc` e `NotoSansCJK-Bold.ttc`) e aponte `CJK_FONT_DIR` para a pasta delas. Sem elas, PDFs nesses idiomas são recusados com uma mensagem clara; todo o resto continua funcionando.

| Nome           | Padrão                          | O que faz                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Pasta com as coleções da Noto Sans CJK.      |

## Links de convite

Os links de convite são `<PUBLIC_APP_URL>/join/<token>`. Com o app web rodando, ele mostra o convite; sem ele, o Caddy manda `/join/*` para uma pequena página da API com **Abrir no Casama**. Para que os links abram direto os apps instalados, publique os arquivos de app link:

| Nome                  | Padrão            | O que faz                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (vazio: sem arquivo)   | Ids do app iOS (`TEAMID.ai.casama.app`, separados por vírgula) para `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Pacote Android para `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (vazio: sem arquivo)   | Impressões digitais SHA-256 dos certificados de assinatura do Android, separadas por vírgula.                       |
| `APP_STORE_URL`       | (vazio)            | Página da App Store com link na página de convite.                                                      |
| `PLAY_STORE_URL`      | (vazio)            | Página do Google Play com link na página de convite.                                                    |

Os apps só reivindicam links de um domínio embutido neles, então no seu próprio domínio os links abrem a página de convite, cujo botão **Abrir no Casama** abre o app e o aponta para o seu servidor.

## E-mail

O Supabase Auth envia links de login, confirmações e redefinições de senha por SMTP. O Casama envia convites pelo mesmo servidor SMTP, ou pelo Resend quando `RESEND_API_KEY` está definido. O e-mail é opcional: sem ele, as pessoas entram com senha e os convites geram um código para compartilhar.

| Nome                | Padrão                        | O que faz                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (vazio: o Auth não envia e-mails)   | Seu servidor SMTP.                                                                                     |
| `SMTP_PORT`         | `587`                          | Porta SMTP. `465` usa TLS desde o início; as outras portas precisam de STARTTLS.                                  |
| `SMTP_USER`         | (vazio)                        | Nome de usuário SMTP.                                                                                       |
| `SMTP_PASS`         | (vazio)                        | Senha SMTP.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (vazio)                        | O endereço de onde saem os e-mails do Auth.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Confirma contas novas sem e-mail. Defina `false` quando o SMTP estiver funcionando.                                   |
| `RESEND_API_KEY`    | (vazio)                        | Chave do Resend para os e-mails de convite, usada no lugar do SMTP. Sem nenhum dos dois, um convite gera um código para compartilhar.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Remetente dos e-mails do próprio Casama.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (vazio)              | Chave do Resend que os e-mails do próprio Casama usam como alternativa quando o servidor SMTP ou a `RESEND_API_KEY` falha. Os e-mails do Auth não têm alternativa. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Remetente da alternativa. O domínio dele precisa estar verificado no Resend.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Onde os links dos e-mails do Auth chegam quando o app não pediu um destino. Defina como o endereço do seu app web.  |
| `EMAIL_TEMPLATE_*`  | Os modelos com a marca do Casama     | URLs dos modelos de e-mail do Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Substitua um para usar o seu. |

Os links nos e-mails do Auth vão para `<CASAMA_PUBLIC_URL>/auth/v1/verify`, que o Caddy encaminha para o Auth.

Para ativar a confirmação por e-mail e os links de login:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Cadastros e listas de permissão

| Nome                     | Padrão                          | O que faz                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (vazio: a primeira conta)       | E-mails dos donos da instância, separados por vírgula, que ganham acesso ao console de admin.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` desativa novos cadastros no Supabase Auth.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (vazio: qualquer pessoa)                  | Só estes e-mails ou domínios podem se cadastrar, separados por vírgula: `ana@example.com,@example.org` (`example.org` também funciona para um domínio).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (o instalador define `true`) | `true` faz o Supabase Auth chamar o hook de cadastro do Casama. Necessário para a lista de permissão, e reserva as vagas da licença no cadastro. |
| `SIGNUP_WAITLIST`        | `auto`                           | A lista de espera e o bloqueio por convite do Casama Cloud. `auto` significa só onde a cobrança está ativada, ou seja, no Casama Cloud. Um servidor auto-hospedado não é afetado e nada muda. Seus próprios controles são `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` e `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Para onde os apps e as recusas de cadastro mandam as pessoas para entrar na lista de espera ou digitar um código. Usado só onde existe lista de espera.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | O teto de gasto diário definido na chave do OpenRouter do Casama Cloud, espelhado aqui. O lote diário da lista de espera pula um dia depois de um dia que passou de 60% dele. Usado só onde existe lista de espera. |
| `AUTH_HOOK_SECRET`       | (vazio)                          | O segredo de assinatura do hook, `v1,whsec_<base64>`. Compartilhado pelo Auth e pela API.                                                              |
| `SIGNUP_HOOK_URI`        | Definido pelo instalador             | Onde o Auth chama o hook: `http://host.docker.internal:8787/hooks/auth/before-user-created`, a API na rede privada `signup-hook` do Docker, em toda instalação (servidores anteriores a essa rede usavam `https://<domain>/hooks/auth/before-user-created`; o `selfhost update` os migra). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | URLs de redirecionamento que o Supabase Auth aceita depois do login, separadas por vírgula. Mantenha o padrão para os apps: iPhone, Mac e Android voltam por `casama://`, Windows e Linux por um listener em `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SSO SAML no Supabase Auth. Os espaços de trabalho registram o provedor de identidade pela API (exige uma licença empresarial que o inclua).                    |
| `ABUSE_CONTROLS`         | `auto` (desativado na auto-hospedagem)    | `auto`, `on` ou `off`. Provas no cadastro, e-mail verificado antes de os computadores iniciarem e suspensão por abuso de saída. Pensado para o Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` faz o proxy de saída recusar tráfego de e-mail e de mineração de criptomoedas vindo dos computadores e registrá-lo.                                          |

Para limitar os cadastros à sua equipe:

1. Gere um segredo:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Adicione ao `.env`:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Rode `casama selfhost up`.

A lista de permissão vale para todos os métodos de login, incluindo Google e Apple. As outras pessoas veem “limited to approved email addresses”. Uma lista de permissão sem segredo do hook recusa todos os cadastros em vez de permitir qualquer pessoa.

::: warning
`SIGNUP_HOOK_URI` precisa estar vazio, ser um endereço `https://` ou o endereço `http://host.docker.internal:8787/…` do instalador. Qualquer outro endereço `http://` simples impede o Supabase Auth de iniciar, mesmo com o hook desativado.
:::

## Login com Apple e Google

A tela de login oferece **Continuar com Apple** e **Continuar com Google**. Um servidor novo vem com os dois desativados, então as pessoas entram com e-mail até você definir estas configurações. São as contas que as pessoas usam para entrar no Casama. Um cliente Google para Gmail, Agenda e Drive é outra configuração, em [Integrações](#integrations) abaixo.

| Nome                     | Padrão | O que faz                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` ativa o Continuar com Apple.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (vazio) | Separados por vírgula. Primeiro o Services ID, depois o id do app `ai.casama.app`. O primeiro é o fluxo no navegador. O id do app é a janela do sistema no iPhone e no Mac.           |
| `APPLE_AUTH_SECRET`      | (vazio) | O client secret da Apple, um token assinado. Ele expira em até seis meses. Gere um novo a partir da mesma chave antes disso, ou o login pelo navegador começa a falhar.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` ativa o Continuar com Google.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (vazio) | O client id web do Google Cloud. Para que sua própria versão do app use a janela de login do Google no iPhone e no Mac, adicione o client id iOS dela depois de uma vírgula.           |
| `GOOGLE_AUTH_SECRET`     | (vazio) | O secret desse cliente.                                                                                                                                                 |

A Apple e o Google mandam as pessoas de volta para `https://<your domain>/auth/v1/callback`. Registre exatamente esse endereço. Na Apple, é a URL de retorno do Services ID. No Google, é uma URI de redirecionamento autorizada do cliente web. Se a Apple e o Google chegarem ao Auth por um nome diferente de `CASAMA_PUBLIC_URL`, defina esse endereço completo em `AUTH_CALLBACK_URL`.

1. Na conta Apple Developer, ative o Sign in with Apple para o id do app `ai.casama.app`. Crie um Services ID e uma chave. Coloque o Services ID primeiro em `APPLE_AUTH_CLIENT_IDS`, depois `ai.casama.app`.
2. No Google Cloud, crie um cliente OAuth web (não um cliente iOS ou Android) e copie o id e o secret dele.
3. Adicione os valores ao `.env` e rode `casama selfhost up`.

A Apple pede que apps com Sign in with Apple revoguem os tokens Apple de uma pessoa quando ela exclui a conta. Dê ao servidor a mesma chave do Sign in with Apple e ele faz isso: o app entrega o que a Apple retornou no login, e excluir a conta revoga esse acesso junto à Apple.

| Nome                       | Padrão                | O que faz                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (vazio)                | A chave do Sign in with Apple: o conteúdo do arquivo `.p8` ou um caminho. |
| `APPLE_SIGNIN_KEY_ID`      | (vazio)                | O id da chave.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (vazio)                | O id da sua equipe na Apple.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | O id do app com que a janela do sistema faz o login.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | O Services ID que o login pelo navegador usa.                       |

## Chaves de acesso

As pessoas podem entrar com uma chave de acesso (Face ID, impressão digital ou bloqueio de tela) depois de adicionar uma em Configurações → Chaves de acesso. No seu próprio servidor, isso funciona no navegador, no seu domínio. Os apps da App Store e do Google Play estão vinculados a `casama.ai`, então escondem as chaves de acesso quando conectados a outro servidor.

| Nome                 | Padrão               | O que faz                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` ativa as chaves de acesso.                                                               |
| `PASSKEY_RP_ID`      | (vazio)               | Seu domínio sem `https://`, por exemplo `casama.example.com`. Obrigatório quando ativado.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Endereços de onde o app web é servido, separados por vírgula, se houver mais do que o endereço público. |

Uma chave de acesso pertence ao domínio dela. Mudar `PASSKEY_RP_ID` depois faz todo mundo adicionar a sua de novo.

iPhone e Mac usam a janela do sistema da Apple, então precisam de `ai.casama.app` na lista de client ids. Android, Windows, Linux e a web abrem o navegador, e é para isso que serve o secret. Mantenha `casama://app/login-callback` (Android) e `http://127.0.0.1:*/auth/callback` (Windows e Linux) em `ADDITIONAL_REDIRECT_URLS`. Se o app web for servido de outro endereço, adicione esse endereço também.

## Modelos e AI Gateway

As pessoas adicionam as próprias chaves de modelo no app (Configurações → Chaves de modelo) ou com `casama credential add`. Qualquer endpoint compatível com OpenAI funciona, incluindo um Ollama local. Estas configurações mudam os padrões de todo o servidor.

| Nome                        | Padrão            | O que faz                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Modelo padrão para bots novos no OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Modelo padrão para bots novos na OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` ou `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Bots com mais ferramentas que isso carregam o restante sob demanda. `0` desativa.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (ativado)        | `auto`, `on` ou `off`. Permite que as pessoas usem o plano do ChatGPT delas em vez de uma chave de API. Cada plano atende só o próprio dono. `auto` fica ativado, a menos que a cobrança esteja ativada. Veja [Conectar um plano do ChatGPT](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Quantas execuções um worker processa ao mesmo tempo. Veja [Escalabilidade](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Quantas dessas execuções um espaço de trabalho pode ter em andamento ao mesmo tempo; as outras esperam a vez. `0` desativa o limite. |
| `AI_GATEWAY_URL`            | (vazio)            | Envia as chamadas de modelo pelo Cloudflare AI Gateway: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (vazio)            | Token para um gateway autenticado, enviado como `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (vazio)            | Uma chave do Google AI para todo o servidor: as chamadas ao vivo em espaços de trabalho sem chave própria do Gemini ou da OpenAI a usam. Você paga ao Google por essas chamadas. |
| `LIVE_CALL_RELAY`           | `on`               | `on` ou `off`. Com a cobrança ativada, as chamadas ao vivo pagas com créditos passam pela API (`PUBLIC_API_URL`), que cobra o que o Gemini informa em vez do que o app informa. Sem cobrança, ou com `off`, o app conversa direto com o Gemini. |

Com `AI_GATEWAY_URL` definido, as chamadas das chaves da OpenAI, Anthropic, Google, xAI e OpenRouter passam pelo gateway, para cache, logs e limites de taxa. Uma credencial com URL base própria a mantém.

**Modelos locais.** Para usar o Ollama rodando no servidor, permita que o servidor o acesse com [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress) e depois adicione-o como uma credencial compatível com OpenAI, com o endereço que o contêiner do worker consegue acessar. No Docker Desktop, é `host.docker.internal`:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

No Linux, use o endereço do host na rede local (por exemplo `http://192.168.1.20:11434/v1`).

Adicione `--embedding-model embeddinggemma` (depois de `ollama pull embeddinggemma`) para que a busca na memória também rode localmente, e `--vision-model <name>` para um modelo que lê imagens mas não é reconhecido pelo nome. [Modelos locais](/guide/bots#local-models) tem os detalhes.

## Armazenamento de objetos

As pastas pessoais dos computadores são arquivadas no armazenamento de objetos quando eles são suspensos, e os pontos de controle também ficam lá. Por padrão, o supervisor os guarda no volume Docker `objects`, que não precisa de nada extra em um único host.

Para armazenamento compatível com S3 (SeaweedFS do perfil `s3`, Cloudflare R2, AWS S3 e outros), o supervisor lê estas configurações:

| Nome                    | Padrão                | O que faz                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (sistema de arquivos)           | `s3` para usar armazenamento compatível com S3.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Pasta do armazenamento em sistema de arquivos.                                     |
| `S3_BUCKET`             | Obrigatório com `s3`     | Nome do bucket.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Endpoint, por exemplo `http://casama-s3:8333` ou `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (vazio)                | Região, por exemplo `auto` para o R2.                                   |
| `S3_ACCESS_KEY_ID`      | (vazio)                | Chave de acesso. O perfil `s3` também cria o usuário do SeaweedFS com ela.  |
| `S3_SECRET_ACCESS_KEY`  | (vazio)                | Chave secreta.                                                          |
| `S3_PREFIX`             | (vazio)                | Prefixo das chaves dentro do bucket.                                        |
| `S3_CREATE_BUCKET`      | (desativado)                  | `true` cria o bucket ao iniciar.                                  |

::: warning O arquivo compose incluído não repassa estas configurações para o supervisor
Só `S3_ACCESS_KEY_ID` e `S3_SECRET_ACCESS_KEY` chegam ao serviço `s3`. Para mudar o supervisor para S3, adicione as configurações ao `environment:` do serviço `supervisor` no arquivo compose, como mostrado em [Configurações avançadas](#advanced-settings). Trocar de armazenamento não move os arquivos existentes, então faça isso antes de os computadores serem suspensos, ou copie você mesmo o conteúdo do volume `objects` para o bucket.
:::

Com o SeaweedFS no mesmo host:

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

Depois inicie-o com o perfil:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` arquiva só o volume `objects`. Com S3, faça backup do bucket com as ferramentas do seu provedor de armazenamento.

### Os arquivos da Biblioteca

A API e o worker mantêm um segundo armazenamento: os arquivos que os bots entregam nas respostas, que a Biblioteca guarda com as versões, e as imagens, vídeos e sons das conversas. Por padrão, é o volume Docker `library`, montado em `/data/library`. Para guardá-lo em armazenamento compatível com S3, defina estas configurações no `.env`; o Compose as repassa para a API e o worker:

| Nome                            | Padrão         | O que faz                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (sistema de arquivos)    | `s3` para usar armazenamento compatível com S3.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Pasta do armazenamento em sistema de arquivos.                   |
| `LIBRARY_S3_BUCKET`             | Obrigatório com `s3` | Nome do bucket.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Endpoint, por exemplo um endereço do R2.               |
| `LIBRARY_S3_REGION`             | `auto`          | Região.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (vazio)         | Chave de acesso.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (vazio)         | Chave secreta.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Prefixo das chaves dentro do bucket.                      |

O contêiner agendado `backup` inclui o volume `library` (`library.tar.gz`). O `casama selfhost backup` não inclui; veja [Fazer backup do seu servidor](/self-hosting/operations#back-up-your-server).

## Computadores e sandbox

Estas vão para o supervisor. Os provedores hospedados e as configurações deles estão em [Provedores de computadores](/self-hosting/computers).

| Nome                 | Padrão                 | O que faz                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Memória de cada computador novo, em MB. O swap é limitado à mesma quantidade. A API também conta um computador sem tamanho registrado como tendo esse valor. |
| `COMPUTER_HOST_MEMORY_GB` | Definido pelo instalador | Memória que todos os computadores hospedados juntos podem usar, em GB. Um início que passe disso espera com `capacity_full`. O instalador define a memória da máquina menos 4 GB (no mínimo 2). `0` significa sem limite. Veja [Capacidade do servidor](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (desativado)               | Quantos computadores headless já iniciados manter à espera, para que um computador novo inicie na hora. Só no provedor Docker.         |
| `SANDBOX_RUNTIME`    | Definido pelo instalador    | O runtime do Docker para os computadores: `runsc` para gVisor, ou vazio para o padrão do Docker.                                 |

## Rede e saída

| Nome                    | Padrão           | O que faz                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (vazio)           | Redes privadas que a API e o worker podem chamar, em CIDRs separados por vírgula, por exemplo `192.168.1.0/24`. Fora isso, tudo o que é privado fica bloqueado.     |
| `TURN_PUBLIC_HOST`      | Definido pelo instalador | O nome de host que os espectadores usam para acessar o relay TURN. O domínio, `localhost` com `--local`, ou o endereço da rede local com `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Porta do host em que o relay TURN é publicado, e a porta informada aos espectadores. “Rodar o Casama neste computador” a muda quando a 3478 está ocupada.              |
| `TURN_BIND`             | `0.0.0.0`         | O endereço em que a porta TURN escuta. `--local` define `127.0.0.1`; `--lan` define `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` cobre as chamadas que o servidor faz para bots e pessoas: endpoints de modelos como o Ollama, gerenciadores de senhas como o Vaultwarden, conexões, servidores MCP e backends de memória. Ele não muda o que os computadores conseguem acessar. O proxy de saída sempre bloqueia endereços privados, loopback, link-local (metadados da nuvem), CGNAT, multicast e reservados para os computadores.

## Voz e chamadas telefônicas

Bots ligando para outros números pela própria conta Twilio de um espaço de trabalho é um recurso pronto, mas desativado por enquanto. Para testar, defina `PHONE_CALLS=true` no servidor (os bots ganham a ferramenta `voice.call`) e compile o app com `--dart-define=PHONE_CALLS=true` (os admins veem **Configurações do espaço de trabalho** → **Chamadas telefônicas**). É preciso um endereço `https://` público, porque o Twilio chama de volta `PUBLIC_API_URL` (o Compose o define como `CASAMA_PUBLIC_URL`).

Para tocar chamadas em iPhones pelo PushKit, e para atualizar os widgets do iPhone e do Mac no momento em que algo muda, o servidor precisa de uma token key do APNs para o bundle do app:

| Nome            | Padrão   | O que faz                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (vazio)   | A token key do APNs: o conteúdo do arquivo `.p8`.     |
| `APNS_KEY_ID`   | (vazio)   | O id da chave.                                      |
| `APNS_TEAM_ID`  | (vazio)   | O id da sua equipe na Apple.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | O tópico de push VoIP do app.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | O bundle id do app. Os pushes de widget vão para `<bundle id>.push-type.widgets`. |

Sem uma chave, um servidor vinculado ao Casama Cloud envia os pushes de atualização de widgets pelo relay do Casama Cloud, como as outras notificações. O push só diz que algo mudou: o widget então busca no seu servidor o que vai mostrar. Sem vínculo e sem chave, os widgets do iPhone e do Mac continuam se atualizando no próprio ritmo; os widgets do Android se atualizam pelo `FCM_SERVICE_ACCOUNT`.

Os apps de relógio (Apple Watch e Wear OS) acessam seu servidor com uma chave própria e fazem login pelo app do celular, já que um relógio não tem como descobrir o endereço do seu servidor. Os pushes deles passam pelo mesmo relay. Veja [Casama no Apple Watch](/guide/apple-watch).

## Notificações push

| Nome                   | Padrão   | O que faz                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (vazio)   | Um JSON de service account do Firebase, em uma linha, do projeto Firebase com que os apps foram compilados. Não definido: sem push. |
| `FCM_SENDER_ID`        | (vazio)   | O número desse projeto Firebase (o sender id dele). O Casama para Chrome se registra para pushes com ele; se não estiver definido, a extensão verifica a cada minuto enquanto o Chrome estiver aberto. |

O push só chega a apps compilados com o mesmo projeto Firebase da service account. Sem push, a caixa de entrada do app continua mostrando todas as notificações.

Os apps da App Store e do Google Play são compilados com o projeto Firebase do Casama, então sua própria chave não chega até eles. Vincule o servidor ao Casama Cloud e, enquanto `FCM_SERVICE_ACCOUNT` estiver vazio, as notificações e os toques de chamada dele passam por lá, de graça: `casama selfhost remote on` para um servidor no seu próprio computador, ou `casama selfhost remote link` para um com domínio próprio. Com **Notificações privadas** ativado, elas não levam texto. Veja [Usar seu servidor no celular](/self-hosting/remote-access#notifications).

## Integrações

| Nome                          | Padrão   | O que faz                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (vazio)   | Seu cliente OAuth do Google, para as conexões com Gmail, Agenda e Drive.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (vazio)   | O secret dele.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (vazio)   | Seu cliente OAuth do Zoho, para o app Zoho de login único (Mail, CRM, Desk, Books). Veja [Conexões](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (vazio)   | O secret dele.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (vazio)   | Clientes OAuth para apps que não aceitam registro automático, em JSON por id do app: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (vazio)   | Uma chave do Composio para todo o servidor. Apps cujo login próprio precisa de um cliente que o servidor não tem (GitHub, Slack, Asana, os apps do Google sem um cliente Google, entre outros) passam a oferecer **Entrar pelo Composio**. A aba Serviços do console de admin pode voltar a usar as contas das próprias pessoas. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Para onde os fornecedores mandam as pessoas de volta depois do login em um app. Mude só se os fornecedores precisarem usar outro endereço.                                 |
| `SEARXNG_URL`                 | (vazio)   | Uma instância do SearXNG para busca na web em espaços de trabalho sem chave de busca própria (Brave Search, Tavily, Parallel ou Serper). Grátis: `./install.sh --search` roda uma (`http://searxng:8080`). As configurações dela precisam permitir resultados em JSON. Ela é sempre a última tentativa. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | A busca na web do próprio servidor para espaços de trabalho sem chave, na ordem em que é tentada; o próximo responde quando um falha ou não encontra nada. Nomes: `parallel`, `serper`, `deepseek`, `searxng`. Um provedor sem chave é pulado. As respostas ficam guardadas por 6 horas por espaço de trabalho. |
| `PARALLEL_API_KEY`            | (vazio)   | A chave do [Parallel](https://parallel.ai) Search do servidor (US$ 1 a cada 1.000 buscas). O servidor paga; o uso mostra o custo de cada busca. |
| `SERPER_API_KEY`              | (vazio)   | A chave do [Serper](https://serper.dev) do servidor, resultados do Google (US$ 1 a cada 1.000 buscas). |
| `DEEPSEEK_SEARCH_API_KEY`     | (vazio)   | Uma chave de API da DeepSeek para a Search API da DeepSeek (US$ 0,75 a cada 1.000). Usada só quando `deepseek` está em `SEARCH_PROVIDER_ORDER`: aí as buscas vão para os servidores da DeepSeek na China. |
| `UNSPLASH_ACCESS_KEY`         | (vazio)   | Busca de fotos de papel de parede em Aparência. Sem ela, o app oferece os próprios padrões e fotos.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | A galeria aberta de temas, esquemas de cores, papéis de parede, habilidades, apps, bots iniciais, ideias de rotinas e plugins revisados. Defina como `off` para desativá-la; um fork pode apontar para cá. Quando ela não pode ser acessada, os visuais, habilidades, apps e bots integrados continuam. |
| `GITHUB_API_TOKEN`            | (vazio)                     | Um token do GitHub para buscar plugins, pacotes e habilidades no GitHub. Sem ele, o GitHub permite ao servidor 60 chamadas de API por hora (o Casama lê arquivos públicos de raw.githubusercontent.com, então uma busca leva poucas chamadas); com ele, 5.000. Um token fine-grained com repositórios públicos (somente leitura) basta. O secret `GITHUB_TOKEN` próprio de um espaço de trabalho continua abrindo os repositórios privados dele. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (vazio)                     | Token de bot do @BotFather para um bot do Telegram compartilhado por todo o servidor (conexão com um toque e cadastro pelo Telegram). Veja [Apps de chat](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (vazio)                  | Segredo aleatório (16+ caracteres) que verifica as chamadas de webhook do Telegram para o bot hospedado. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (vazio) | Um app do Discord compartilhado por todo o servidor: as pessoas entram com o Discord uma vez e depois mandam DM para o bot ou usam `/ask`. Defina na API e no worker; o worker mantém uma conexão com o Gateway. Veja [Apps de chat](/guide/chat-apps#casama-s-discord-bot) e `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (vazio)                  | Um convite para o seu servidor do Discord, oferecido quando o bot não consegue abrir uma DM com alguém que não compartilha nenhum servidor com ele. |
| `EMAIL_SIGNUP_NAME`           | (vazio)                     | Parte local (por exemplo `get`) no seu domínio de e-mail hospedado, para começar e conversar por e-mail. Veja [Mandar e-mail para o Casama](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Máximo de e-mails de configuração/conexão enviados por dia pelo endereço `EMAIL_SIGNUP_NAME`. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (vazio)                     | Token de acesso de uma Página do Facebook para um bot do Messenger de todo o servidor em `/hooks/messenger/hosted`. Veja [Casama no Messenger](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (vazio)                     | App secret da Meta que verifica o `X-Hub-Signature-256` nos webhooks do Messenger hospedado. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (vazio)                   | Token de verificação aleatório (16+ caracteres) para o handshake de webhook da Meta em `/hooks/messenger/hosted`. |

Os cartões de mapa no chat usam chaves definidas na compilação do app, não configurações do servidor; veja [Cartões de mapa](/develop/contributing#map-cards).

Registre `https://casama.example.com/oauth/callback` como URI de redirecionamento em cada app OAuth. Veja [Conexões](/guide/connections).

### Galeria

As configurações da galeria além de `GALLERY_URL`. Os padrões servem para quase todo servidor.

| Nome                   | Padrão                                    | O que faz |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Se a galeria precisa ser assinada. `required`: o servidor só confia em um catálogo cujo `manifest.sig` confere com a chave pública e, caso contrário, mostra a galeria como indisponível. `optional`: verifica a assinatura quando o catálogo tem uma (uma assinatura que não confere ainda a deixa indisponível). `off`: nunca verifica. Sem chave pública, fica desativado. |
| `GALLERY_PUBLIC_KEY`   | (vazio)                                    | A chave pública Ed25519 do catálogo, em base64 dos 32 bytes brutos. Vazio: a chave do próprio Casama para o `GALLERY_URL` padrão, nenhuma para qualquer outro endereço. Defina quando você assinar seu próprio catálogo (`GALLERY_SIGNING_KEY` na CI dele). |
| `GALLERY_SOURCES`      | (vazio)                                    | Mais catálogos além do principal, separados por vírgula: `url`, `name=url` ou `name=url#<base64 public key>`. Os itens deles aparecem com ids como `team:weekly-review`. Cada pasta segue a estrutura da galeria e é verificada com o mesmo `node gallery/check.mjs`. Se um não puder ser acessado, só os itens dele ficam faltando. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | De onde vêm os números “Usado por 120 pessoas” nos itens da galeria. São as contagens públicas e agregadas do Casama (nada abaixo de 10 pessoas aparece). `off` os esconde. As instalações do seu próprio servidor não são enviadas para lugar nenhum. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Onde **Enviar para a galeria** abre pull requests (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (vazio)                                    | Um token do GitHub que pode enviar branches e abrir pull requests nesse repositório. Vazio: **Enviar para a galeria** fica desativado neste servidor. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Só no Casama Cloud (cobrança ativada): créditos para quem enviou um item que atinge essa quantidade de usuários ativos, em JSON (usuários ativos → créditos). Cada item ganha cada recompensa uma vez. `off` desativa as recompensas. Só contam pessoas com e-mail confirmado, conta com pelo menos 7 dias e uma execução bem-sucedida com o item (o autor do item nunca conta), e cada colaborador recebe no máximo US$ 110 por mês do calendário (UTC); o restante fica registrado e é pago no mês seguinte. |

Um servidor offline pode ler uma cópia local: aponte `GALLERY_URL` para uma pasta que você serve, criada com `casama gallery mirror <dir>`, que verifica a assinatura enquanto baixa.

## Cobrança

A cobrança é para o Casama Cloud. O arquivo compose incluído define `BILLING_ENABLED=false` para a API e o worker, então não há planos do Cloud, paywall nem limites de créditos, e nenhuma das configurações de pagamento se aplica. O que seu servidor permite vem da [licença](/self-hosting/licenses) dele. Configurações cujo `auto` acompanha a cobrança mantêm o comportamento de auto-hospedagem: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` e `REFERRALS` ficam desativados, e `CHATGPT_SIGN_IN` fica ativado.

Planos grátis e códigos de presente (`scripts/comps.sh`, as rotas `/v1/admin/comps`) também fazem parte da cobrança: ficam desativados até o dono da instância ativá-los, e um servidor sem cobrança não tem nada para dar. `COMP_LINK_BASE` (padrão `https://casama.ai/g`) é para onde aponta o link de um novo código de presente.

O tempo de computador é registrado pelo custo para quem o roda: E2B e Daytona pelos preços publicados, Docker por uma fração do servidor. Mude os preços com `COMPUTER_RATES`, em JSON por provedor (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), em USD por vCPU-hora e por GB-hora: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. As taxas salvas nas tabelas de custos do console de admin prevalecem sobre `COMPUTER_RATES` (veja abaixo).

### Modelos, preços e listas no console de admin

O dono da instância pode mudar estes itens no console de admin sem uma nova versão nem reinício (D-373, D-374). Cada um abre como JSON com os valores integrados ao lado para copiar; ao salvar, cada linha é verificada e o valor inteiro é recusado com uma lista do que está errado, e todo processo passa a usar um valor salvo em até um minuto. Um valor vazio significa o integrado. Uma linha que um servidor mais novo ou mais antigo não consegue ler é pulada, e o valor integrado entra no lugar.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Onde | O quê | Prevalece sobre |
| --- | --- | --- |
| Serviços > Catálogo de modelos | Modelos padrão, pequenos, de teste e em destaque por provedor; linhas de preço e capacidade (um id exato ou uma regex `pattern`); preços de imagem para modelos do OpenRouter. Os preços são em USD por milhão de tokens (por imagem nos preços de imagem) e recusam valores acima de US$ 1.000 (US$ 5 por imagem). | As linhas no código. Os preços que a lista de preços ao vivo de um provedor informa ainda prevalecem sobre uma linha; `DEFAULT_MODEL_OPENROUTER` e `DEFAULT_MODEL_OPENAI` ainda prevalecem sobre o padrão do catálogo. |
| Preços > Tabelas de custos | Voz (fala para texto por minuto, fala do Gemini por mil caracteres, Gemini Live por minuto), preços de tokens do Gemini Live, taxas de computador por provedor, mídia (uma imagem, vídeo por segundo); e as terminações de domínio à venda e os limites de compra (3 no primeiro mês de um espaço de trabalho, 10 por mês depois). | Os valores no código; `COMPUTER_RATES` para computadores e `CASAMA_DOMAINS_TLDS` para as terminações (ambos são usados quando nada está salvo). Salve `"domain_tlds": null` para voltar a eles. |
| Serviços > Sites do guarda do navegador | Hosts adicionados aos tipos do guarda que vêm desativados por padrão: `banking`, `health`, `passwords`, `government`. | Nada: eles só acrescentam. As listas no código sempre são verificadas, e as pessoas ainda podem reativar um tipo. A extensão do Chrome as lê de `GET /v1/browser-guard` uma vez por hora. |
| Serviços > Limites de chamadas | Chamadas ao vivo e toques dos bots (D-426): `silence_seconds` (60; 20–900) antes de uma chamada em silêncio desligar, `heartbeat_seconds` (15; 5–60), `abandoned_seconds` (60; 60–900) antes de o servidor encerrar uma chamada cujo app parou de enviar heartbeats, `max_call_minutes` (60; 5–240), `warning_seconds` (60; 15–300) antes de um limite, quando o bot avisa a pessoa, `ring_daily_cap` (3; 0–20, 0 significa que os bots nunca ligam) toques que uma pessoa recebe por dia, `ring_cooldown_minutes` (30; 0–1440) antes de um bot ligar de novo para a mesma pessoa. Também `GET`/`PUT /v1/admin/call-limits` com `{"limits": {...}}`. | Os padrões no código. Valores fora do intervalo são recusados ao salvar; o heartbeat fica limitado a no máximo um terço de `abandoned_seconds`, e o aviso a no máximo metade da chamada mais longa. Os apps aplicam o limite de silêncio e o heartbeat a partir da próxima chamada que iniciarem. |

Mudar um preço muda o custo do uso dali em diante, não o que já foi cobrado. Os provedores da tela de chaves de modelo (quais são oferecidos para chat e quais como outras chaves, em que ordem, com qual dica) vêm do `/v1/config` do servidor como `key_providers`; apps mais antigos mantêm a própria lista.

Os prompts de aviso e de configuração não estão no console de admin: são conteúdo da galeria, alterados por pull request revisado, com o texto integrado como alternativa. Veja [Formato das entradas da galeria](/develop/gallery-format#prompts).

### Configurações que só o Casama Cloud usa

O servidor lê estas configurações, e o arquivo compose repassa a maioria delas, mas elas só fazem algo com `BILLING_ENABLED=true`. Deixe-as vazias no seu próprio servidor.

| Nomes | Para que servem |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Pagamentos na web, na App Store e no Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Créditos por convidar amigos |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: códigos de criadores e comissões (ativado com a cobrança; Tolt para os pagamentos) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Controles contra abuso no cadastro |
| `CASAMA_LINK_CLOUD` | Oferecer o Casama Link para outros servidores (ativado por padrão quando a cobrança está ativada) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Para onde vão e quanto custam as chamadas de modelo e os computadores dos servidores vinculados |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Quais provedores do OpenRouter atendem as chamadas em `CLOUD_MODEL_UPSTREAM_KEY`. Um mesmo modelo é vendido por vários provedores, com preços que chegam a variar várias vezes, e cada um mantém o próprio cache de prompts. `price` (o padrão) tenta o mais barato primeiro, `throughput` e `latency` classificam por velocidade, e `off` deixa a distribuição entre provedores a cargo do próprio OpenRouter. `CLOUD_MODEL_PROVIDERS` é uma lista separada por vírgula de tags de provedores a tentar antes dos demais, em ordem (por exemplo `wafer,deepinfra/fp8`). A própria chave do OpenRouter de um espaço de trabalho não é afetada |
| `CLOUD_MODEL_CHAT_SORT` | Uma ordenação diferente (`price`, `throughput` ou `latency`) para as etapas de modelo das conversas em que uma pessoa está esperando. No nosso teste, `throughput` respondeu cerca de 2,4 vezes mais rápido por cerca de 3 vezes o preço. Rotinas, avisos e trabalho em segundo plano mantêm `CLOUD_MODEL_PROVIDER_SORT`. Não definido por padrão: as conversas também usam essa ordenação |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | As precisões em que o OpenRouter pode atender essas etapas de conversa. Sem definir, ficam de fora os hosts de 4 e 6 bits (int4, fp4, mxfp4, nvfp4, fp6), cujas chamadas de ferramentas não testamos, e ficam os hosts que não informam. Uma lista separada por vírgula (por exemplo `fp8,bf16`) a substitui; `off` permite qualquer uma. Rotinas e trabalho em segundo plano não são afetados |
| `CLOUD_MODEL_SMART` | Um modelo mais forte para uma única chamada de modelo quando uma execução trava: a mesma etapa falhou duas vezes seguidas, ou duas etapas seguidas tiveram que ser passadas para a pessoa. Depois a execução volta ao próprio modelo. Só execuções na chave compartilhada do OpenRouter do servidor com o modelo padrão o usam, nunca a chave própria ou o modelo escolhido de um espaço de trabalho. O modelo precisa ser permitido nessa chave do OpenRouter (uma chave com lista de modelos permitidos o recusa, e a chamada volta para o modelo da própria execução). Não definido por padrão: desativado |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | A zona e a conta Cloudflare que guardam os endereços e túneis dos servidores vinculados |
| `CASAMA_LINK_SIGN_IN_URL` | Onde um admin do espaço de trabalho aprova um código de vínculo (padrão `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Remoção dos túneis de servidores que pararam de dar sinal (`off`, `dry-run` ou `on`; depois de 14 dias) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Quando os donos da instância são avisados sobre a contagem de túneis e registros DNS (700 túneis, 200 registros) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | O relay para a visualização ao vivo longe do computador (o serviço TURN da Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Revenda de dados paga pelo Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Ajuda e suporte: para onde vão as mensagens do app (padrão support@casama.ai, enviadas com suas configurações de e-mail) e o assistente de suporte grátis, que roda em `CLOUD_MODEL_UPSTREAM_KEY` (modelo, teto de gasto diário de US$ 10, 60 mensagens por pessoa por dia, documentação de onde ele se atualiza) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Ajuda do Casama em páginas web públicas, para visitantes sem login: responde a partir da documentação e não vê nenhuma conta. Em produção, só roda com as chaves do Cloudflare Turnstile, então fica desativada até você defini-las. Sua própria chave de modelo (senão `CLOUD_MODEL_UPSTREAM_KEY`), modelo, teto de gasto diário (US$ 5), mensagens que o endereço de um visitante pode enviar por dia (20) e as páginas autorizadas a chamá-la |
| `ABUSE_INBOX` | Para onde são enviadas por e-mail as denúncias feitas no app (padrão abuse@casama.ai); elas também aparecem em Console de admin > Denúncias |
| `WEB_RISK_API_KEY` | Uma chave de API do Google Cloud com a Web Risk API ativada. Páginas e sites públicos passam a ser verificados também nas listas de malware e phishing do Google quando são novos ou mudam, e de novo toda semana; uma página listada fica retida (“This page is under review”) até você aprová-la ou removê-la em Admin console > Reports (console de admin > denúncias). Grátis nas primeiras 100.000 consultas por mês (depois US$ 0,50 a cada 1.000); o worker para em 95.000 por mês. Não definido: só roda a verificação integrada de padrões de phishing (um campo de senha ou cartão em uma página com menos de 7 dias, ou o nome de uma grande marca com uma palavra de login no título de uma página) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | E-mails sobre planos e compras (teste terminando, pagamento falhou, plano encerrado, poucos créditos) e uma curta série de boas-vindas. Os e-mails de boas-vindas e de dicas só são enviados quando `EMAIL_POSTAL_ADDRESS` está definido, e cada um tem um link para cancelar a inscrição com um clique |

## Casama Link

O Casama Link conecta seu servidor a um espaço de trabalho do Casama Cloud. Veja a [visão geral do Casama Link](/guide/casama-link).

| Nome                | Padrão   | O que faz                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (vazio)   | O endereço do Casama Cloud: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (vazio)   | A chave do Casama Link do servidor (`kcc_...`). Vazio: o Casama Link fica desativado. O servidor a salva no Vault dele uma vez e depois a lê de lá. |

Os modelos do Casama Cloud não precisam destas duas. **Configurações → Modelos → Casama Cloud** (ou `casama selfhost cloud-models on`) guarda a chave no próprio Vault e nunca reinicia o servidor. Sem `CASAMA_CLOUD_URL`, o servidor usa `CASAMA_LICENSE_SERVER` (`https://api.casama.ai` por padrão) como endereço do Casama Cloud.

Com as duas definidas:

- as notificações passam pelo Casama Cloud quando a chave pode enviá-las e `FCM_SERVICE_ACCOUNT` está vazio;
- o provedor de computadores `casama-cloud` fica disponível, se a chave tiver o escopo `computers`;
- um espaço de trabalho pode adicionar uma chave de modelo do OpenRouter cuja URL base é `<cloud>/link/v1/models` e cuja chave é a chave do Casama Link, se a chave tiver o escopo `models`.

Veja [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud).

**Acesso remoto.** `casama selfhost remote on` (ou **Usar no celular** no app de desktop) escreve as configurações abaixo junto com as duas acima, e muda o endereço e as configurações de cadastro. Não as defina manualmente; veja [O que é definido](/self-hosting/remote-access#what-gets-set).

| Nome                     | Padrão   | O que faz                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: o servidor mantém um endereço público pelo Casama Link, o contêiner `connector` roda (perfil `link` do Compose) e o contêiner `turn` encaminha para o relay do Casama Cloud. |
| `CASAMA_INSTANCE_ID`     | (vazio)   | O id deste servidor no Casama Cloud. O mesmo id recebe o mesmo endereço.    |
| `CASAMA_LOCAL_URL`       | (vazio)   | O endereço no próprio computador do servidor, que o app dele continua usando. |
| `SIGNUP_INVITED_ONLY`    | (vazio)   | `true`: só um endereço de e-mail com um convite pendente para um espaço de trabalho pode criar uma conta. Precisa do hook de cadastro. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Para onde o contêiner `turn` encaminha os computadores dos bots para a visualização ao vivo longe do computador. Precisa corresponder ao relay do Casama Cloud. |

O Compose também define `CASAMA_LINK_TOKEN_FILE` (`/link/token`, onde a API guarda o segredo do connector no volume `link`) e `CONNECTOR_URL` (`http://connector:2000`, a verificação de prontidão do connector) para a API.

## Sites e domínios

Um site é uma página publicada na web em um endereço próprio (veja [Sites e domínios](/guide/sites-and-domains)). Os sites são servidos pela porta de páginas (`PAGES_PORT`, 8790 no Compose), o mesmo processo que serve `PAGES_URL`, escolhido pelo nome de host da requisição.

Os endereços de sites ficam desativados até você definir um domínio de sites:

1. Escolha um domínio usado só para sites, nunca o domínio do seu app ou da sua API: um site ali poderia ler os cookies do app. Por exemplo `sites.example.com`, ou um domínio só para isso.
2. Aponte um registro curinga para a porta de páginas: `*.sites.example.com` e `sites.example.com` para o servidor (ou para o túnel ou proxy que os encaminha para a porta 8790), com um certificado curinga. Atrás do Cloudflare Tunnel, uma única regra de ingress genérica para `http://api:8790` cobre todos os endereços.
3. Defina `CASAMA_SITES_ZONE=sites.example.com` e reinicie a API.

| Nome                | Padrão            | O que faz                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (vazio: sites desativados) | O domínio de sites. Cada site recebe `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (vazio)     | O endereço para onde as pessoas apontam um domínio raiz (`example.com`) quando conectam o próprio domínio. |
| `CASAMA_SITES_SERVER_IPV6` | (vazio)     | O mesmo para IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: o registro de um domínio raiz aponta para o servidor, e o domínio é redirecionado para `www`. `aname`: o provedor de DNS das pessoas achata um CNAME no domínio raiz (ALIAS/ANAME), e o domínio raiz é servido diretamente. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare e Google | Resolvedores DNS-over-HTTPS usados para verificar os registros de um domínio conectado, separados por vírgula. |

Os nomes `www`, `mail`, `api` e outros reservados para o servidor não podem ser usados por um site; nem nomes que começam com `d-` seguido de 16 caracteres, que ficam reservados para domínios conectados.

### Domínios conectados

As pessoas podem colocar um site no próprio domínio assim que seu servidor puder emitir certificados para qualquer nome de host. Escolha uma opção:

- **Sua própria borda** (`CASAMA_SITES_OWN_EDGE=true`): o Caddy da pilha emite um certificado na primeira vez que um nome é aberto, depois de perguntar à API (`http://api:8787/internal/tls-ask`), que só diz sim para um endereço de site ativo ou para um host de domínio com prova. A mesma opção ativa o site genérico do Caddy (`sites-edge-true.caddy`), então isso também serve os endereços do seu domínio de sites. As portas 80 e 443 precisam chegar direto ao Caddy, não por um túnel. As pessoas adicionam um registro `A`/`AAAA` para `CASAMA_SITES_SERVER_IPV4`/`IPV6` (ou um CNAME para o seu host de páginas) e um registro `TXT` que prova que o domínio é delas.
- **Cloudflare for SaaS** (as três configurações `CASAMA_SITES_CF_*`): a Cloudflare emite os certificados para nomes de host personalizados na zona do seu domínio de sites, e você continua usando um túnel.

| Nome                      | Padrão   | O que faz                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: seu próprio Caddy emite os certificados (TLS sob demanda).        |
| `CASAMA_SITES_CF_ZONE_ID` | (vazio)   | A zona Cloudflare do domínio de sites, com o Cloudflare for SaaS ativado.      |
| `CASAMA_SITES_CF_API_TOKEN` | (vazio) | Um token com SSL and Certificates: Edit só nessa zona.            |
| `CASAMA_SITES_CF_API_URL` | A API da Cloudflare | Só para testes.                                                 |

Sem nenhuma das duas opções, **Usar seu próprio domínio** não é oferecido. Comprar domínios pelo Casama é só para o Casama Cloud e fica desativado em servidores auto-hospedados, a menos que você configure uma conta em um registrador (veja `docs/DOMAINS-RUNBOOK.md` no repositório).

## Telemetria e observabilidade

| Nome                           | Padrão                                   | O que faz                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` envia contagens anônimas uma vez por semana (veja abaixo).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Para onde vai a telemetria.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry se `SENTRY_DSN` estiver definido; senão PostHog se `POSTHOG_API_KEY` estiver definido; senão nada), `sentry`, `posthog` ou `none`. |
| `SENTRY_DSN`                   | (vazio)                                   | Um DSN no protocolo do Sentry: sentry.io, Sentry auto-hospedado ou GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (vazio)                                   | Chave de projeto do PostHog para os relatórios de erro (e para a análise de produto quando `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` envia eventos de produto e resumos diários para a sua ferramenta de análise: PostHog, Google Analytics 4 ou ambos (o Casama Cloud ativa isso). Precisa das chaves de pelo menos um. Pessoas e espaços de trabalho que recusaram ficam de fora. |
| `ANALYTICS_PROVIDERS`          | (todo provedor com chaves)                | Quais provedores recebem eventos de produto: `posthog`, `ga4`, `posthog,ga4` ou `none`. Deixe vazio para usar cada provedor cujas chaves estão definidas. |
| `GA4_MEASUREMENT_ID`           | (vazio)                                   | Google Analytics 4 (grátis): o measurement id (`G-…`) de um fluxo de dados da web para os eventos do servidor.                       |
| `GA4_API_SECRET`               | (vazio)                                   | Um secret da API do Measurement Protocol para esse fluxo (Admin → Data streams → o fluxo → Measurement Protocol API secrets). |
| `GA4_PROPERTY_ID`              | (vazio)                                   | Opcional. O id numérico da propriedade do GA4: com a configuração abaixo, uma conta apagada também é excluída do GA4.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (vazio)                                   | A chave JSON de uma service account do Google com papel de Editor nessa propriedade, para essas exclusões.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | A tag `environment` nos eventos de análise e de erro: `production`, `staging` ou `development`.                       |
| `INTERNAL_EMAILS`              | (vazio)                                   | Endereços de e-mail das suas próprias contas e das contas de teste, separados por vírgula. Os eventos delas são marcados como internos (`is_internal` no PostHog, `traffic_type=internal` no Google Analytics) para que você possa filtrá-los. Os endereços nunca são enviados a nenhum dos dois serviços. |
| `INTERNAL_EMAIL_DOMAINS`       | (vazio)                                   | O mesmo, para domínios inteiros (`example.com`). A comparação não diferencia maiúsculas de minúsculas.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (vazio)                                   | Opcional. Uma chave de API pessoal do PostHog com escopo de escrita em pessoas: quando uma conta é apagada, a pessoa e os eventos dela no PostHog também são excluídos. |
| `POSTHOG_PROJECT_ID`           | (vazio)                                   | O projeto do PostHog ao qual a chave acima pertence.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | O endereço do app do PostHog para a exclusão de pessoas (o endereço da sua região ou auto-hospedado).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | O endereço de ingestão do PostHog, para outra região ou um PostHog auto-hospedado.                                               |
| `LOG_LEVEL`                    | `info`                                    | O nível de detalhe dos logs da API e do worker: `debug`, `info`, `warn` ou `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (vazio)                                   | Envia traces para um coletor do OpenTelemetry.                                                                           |
| `LANGFUSE_BASE_URL`            | (vazio)                                   | Endereço do Langfuse. Com as três configurações do Langfuse, as execuções enviam traces de LLM (os espaços de trabalho podem recusar).                   |
| `LANGFUSE_PUBLIC_KEY`          | (vazio)                                   | Chave pública do Langfuse.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (vazio)                                   | Chave secreta do Langfuse.                                                                                                 |
| `METRICS_TOKEN`                | Gerado                                 | Bearer token para as métricas do Prometheus em `/metrics`. Sem ele, `/metrics` fica desativado em produção.                     |

A **telemetria** fica desativada, a menos que você a ative. Com `TELEMETRY=on`, o worker envia uma vez por semana um id aleatório da instância, a versão do Casama e dois números: bots e usuários ativos nos últimos 7 dias. Nada mais: nenhum nome, e-mail, conteúdo, chave ou endereço.

A **análise de produto** só vai para onde você a direcionar. Cada provedor é ativado quando as chaves dele estão definidas; `ANALYTICS_PROVIDERS` escolhe entre eles em uma linha (por exemplo `ga4` para usar só o Google Analytics, ou `none` para parar todos, mantendo as chaves). O GA4 recebe só eventos ligados a uma pessoa: os eventos do espaço de trabalho e os resumos diários ficam no PostHog. Os apps que você mesmo compila só enviam dados de análise quando o `client/config/telemetry.json` deles indica um provedor (veja o README do cliente).

Os **relatórios de erro** são limpos antes de sair: corpos de requisição, cabeçalhos, cookies e usuários são descartados, e valores com cara de segredo e e-mails são ocultados. Os apps que você mesmo compila também podem enviar relatórios para o seu próprio Firebase Crashlytics com `CRASHLYTICS_ENABLED=true` em `client/config/telemetry.json` (iOS, Android e macOS); isso segue a opção “Compartilhar dados de uso” do app.

### Qual relator de falhas roda

Um app roda um relator de falhas por vez (D-417): Sentry, Firebase Crashlytics ou rastreamento de erros do PostHog, ou nenhum. Dois ao mesmo tempo disputariam os sinais nativos de falha e dividiriam a mesma falha entre dois painéis. A compilação dos seus apps decide o que eles podem rodar: o Sentry precisa de `SENTRY_DSN`, o PostHog precisa de `POSTHOG_API_KEY`, o Crashlytics precisa de `CRASHLYTICS_ENABLED=true` e de um projeto Firebase e só roda no iOS, Android e macOS, e `ERROR_REPORTING=none` descarta todos.

Você pode trocar qual deles roda sem uma nova compilação, nas configurações remotas do app em Admin → App settings ([Configurações remotas do app](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

As chaves são `default` e as plataformas `ios`, `android`, `macos`, `windows`, `linux` e `web`; os valores são `sentry`, `crashlytics`, `posthog` ou `none`. A cada abertura, antes de qualquer relator iniciar, o app escolhe:

1. o valor desta plataforma, senão `default`, das configurações que ele salvou na última verificação;
2. se isso não estiver definido, ou se a compilação não puder rodá-lo nesta plataforma, o próprio `ERROR_REPORTING` da compilação (`auto` significa Sentry quando há um DSN, senão PostHog quando há uma chave);
3. se a compilação também não puder rodar esse, nenhum.

`none` sempre desativa os relatórios de falhas. Uma mudança chega a um app em até meia hora e vale a partir da próxima vez que ele iniciar; apps que não conhecem a configuração a ignoram. A opção “Compartilhar dados de uso” ainda desativa o relator escolhido. A análise de produto do PostHog não depende desta configuração. As compilações oficiais enviam os símbolos de falha para todos os relatores configurados (scripts/upload-symbols.sh), então uma troca nunca deixa falhas ilegíveis. Os detalhes de suporte (Configurações → Ajuda) mostram o relator em uso.

## Backups e alertas

Estas são lidas pelos perfis opcionais `backup` e `monitoring`, não pelo servidor. Elas são explicadas em Operação.

| Nome | O que faz |
| --- | --- |
| `CASAMA_BACKUPS` | `on` depois que você instalou com `--backups`, para que rodar o instalador de novo mantenha o perfil `backup`. |
| `BACKUP_*` | Para onde e quando o contêiner `backup` envia os arquivos. Veja [Backups externos](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Para onde o Alertmanager envia os alertas por e-mail, usando as configurações de SMTP acima. Veja [Alertas](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Lido pelo `casama selfhost backup` a partir do seu shell, não do `.env`: destinatários age para `--encrypt`. |

## Armazenamento de segredos

Os segredos nomeados dos bots ficam por padrão no Supabase Vault, no seu banco de dados. Um admin do espaço de trabalho pode guardá-los no Infisical, em configurações do espaço de trabalho → **Onde os segredos ficam salvos**, com o client id e o secret de uma machine identity. Não há configuração de servidor para isso. As outras credenciais do Casama (chaves de modelo, tokens de conexão) continuam no Vault de qualquer forma.

## Chaves de criptografia

A criptografia em repouso protege o conteúdo das mensagens, eventos de execução, memórias, resumos, textos de tickets, páginas e conhecimento no Postgres. Ela vem desativada por padrão e é ativada por espaço de trabalho pelos donos dele, assim que o servidor tiver uma chave.

| Nome                               | Padrão         | O que faz                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (gerado)     | A chave do servidor que envolve as chaves dos espaços de trabalho: 32 bytes, em base64. O `install.sh` cria uma, a menos que o KMS esteja definido; faça backup dela. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (vazio)         | Chaves antigas durante uma rotação, separadas por vírgula.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (vazio)         | Use o AWS KMS no lugar: o id ou ARN da chave.                                                                       |
| `CONTENT_KMS_REGION`               | (vazio)         | A região da chave do KMS.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (vazio)         | Credenciais da AWS para o KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (vazio)         | Credenciais da AWS para o KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (vazio)         | Token de sessão opcional para credenciais temporárias.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (desativado)    | `on` só guarda dados de saúde para espaços de trabalho com a criptografia em repouso ativada.                                         |

::: danger Faça backup da chave
Sem a chave, o conteúdo criptografado não pode ser lido. Guarde uma cópia em outro lugar além do servidor.
:::

**Trocar a chave do servidor:**

1. Gere uma chave nova com `openssl rand -base64 32`.
2. Mova o valor atual para `CONTENT_ENCRYPTION_KEY_PREVIOUS` e coloque a chave nova em `CONTENT_ENCRYPTION_KEY`.
3. Rode `casama selfhost up`.
4. Espere pelo menos uma hora. A manutenção de hora em hora do worker reenvolve toda chave de espaço de trabalho que ainda usa a chave antiga do servidor. Os donos também podem trocar a chave do espaço de trabalho na hora, nas configurações do espaço de trabalho.
5. Remova `CONTENT_ENCRYPTION_KEY_PREVIOUS` e rode `casama selfhost up` de novo.

A rotação reenvolve as chaves dos espaços de trabalho e as chaves de Sobre você das pessoas; ela não reescreve as linhas. A busca não consegue olhar dentro de textos protegidos: a busca na memória e no conhecimento usa só embeddings, que ficam sem criptografia.

**Se o banco de dados vazou:** trocar a chave do servidor não basta, porque uma cópia do banco de dados mais a chave antiga do servidor ainda abre as chaves de dados antigas. Substitua também as chaves de dados:

1. Troque a chave do servidor como descrito acima.
2. Como dono da instância, chame `POST /v1/admin/encryption/replace-keys`. Isso substitui a chave de dados de cada espaço de trabalho e a chave de Sobre você de cada pessoa. O dono de um espaço de trabalho pode fazer o mesmo para um espaço de trabalho com `POST /v1/orgs/{id}/encryption/replace-key`.
3. O worker recriptografa cada linha com as chaves novas em segundo plano, 500 linhas por coluna por minuto. As linhas são descriptografadas e criptografadas de novo no servidor, nunca no Postgres, e continuam sendo lidas normalmente o tempo todo. O status de criptografia do espaço de trabalho mostra `rekeying: true` até terminar.
4. Uma chave antiga é excluída 15 minutos depois que a última linha dela é migrada, quando nada no banco de dados guarda mais um valor criptografado com ela.

O conteúdo da cópia vazada continua legível para quem a tiver; substituir as chaves protege tudo daí em diante.

## Encaminhamento de auditoria e recursos empresariais

O login único SAML, a exportação do log de auditoria e o encaminhamento do log de auditoria precisam de uma licença empresarial que os inclua (as licenças anuais incluem login único e encaminhamento de auditoria). A chave vai em `CASAMA_LICENSE_KEY` ou é digitada no app; veja [Licenças](/self-hosting/licenses). Veja [Encaminhamento do log de auditoria](/self-hosting/operations#audit-log-forwarding).

## Privacidade e retenção

| Nome                           | Padrão   | O que faz                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Dias entre um pedido de exclusão de conta e a remoção definitiva (0 a 30).                                            |

As contas excluídas são removidas junto com os espaços de trabalho dos quais são as únicas donas e com os snapshots dos computadores delas. Os eventos de execução ficam guardados conforme a configuração de retenção de cada espaço de trabalho (padrão de 180 dias). Veja [Privacidade](/guide/privacy).

## Configurações avançadas

O servidor e o supervisor leem estas configurações, mas o arquivo compose incluído não as repassa. Adicione-as ao `environment:` do serviço no arquivo compose da sua pasta de instalação. Uma atualização substitui esse arquivo, então anote suas mudanças. A API e o worker compartilham o bloco `x-casama` no topo:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Depois defina o valor no `.env` e rode `casama selfhost up`. Uma atualização substitui o arquivo compose, então aplique sua edição de novo depois.

**API e worker:**

| Nome                       | Padrão             | O que faz                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | As próprias máquinas das pessoas como computadores dos bots, pelo app complementar de desktop.                         |
| `EMBEDDINGS`               | `auto`              | `auto` gera embeddings das memórias com a chave da OpenAI do espaço de trabalho quando ele tem uma; `none` usa só busca de texto completo. |
| `AI_GATEWAY_PROVIDERS`     | (todos)               | Limita o AI Gateway a alguns provedores, separados por vírgula: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (vazio)             | Um link para um visualizador de traces contendo `{trace_id}`, mostrado nas linhas do tempo das execuções.                          |
| `TURN_TLS_PORT`            | (vazio)             | Também oferece um endereço `turns:` nesta porta. O relay incluído não oferece TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (o da AWS)             | Um endpoint de KMS personalizado, por exemplo um endpoint de VPC.                                            |
| `MODEL_PRICES_URL`         | A lista de modelos do OpenRouter | Onde o worker lê os preços dos modelos uma vez por dia, para o custo mostrado nas execuções e nos orçamentos. `off` usa só a tabela integrada. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | O modelo do Gemini Live para chamadas ao vivo (usado quando um espaço de trabalho tem uma chave do Google AI).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Quando uma chamada ao vivo é encurtada: assim que a conversa passa do gatilho, os turnos mais antigos são descartados até sobrar o alvo. Uma conversa de mão dupla tem cerca de 1.500 tokens por minuto, então os padrões encurtam depois de uns cinco minutos de conversa e mantêm os dois últimos. O Gemini Live cobra cada turno pela chamada inteira até ali, então números menores deixam as chamadas longas mais baratas, e números maiores deixam o bot lembrar mais da chamada. As instruções e ferramentas do bot não contam; elas vão com cada turno de qualquer forma. Os dois precisam ser pelo menos `1000`, e o alvo menor que o gatilho. |
| `PDF_CHROMIUM_PATH`        | (vazio: exportação de PDF desativada) | Um binário do Chromium na própria imagem da API, usado quando `PDF_RENDERER_URL` está vazio. O Chromium não consegue manter o sandbox dele em um contêiner comum, então prefira [o sidecar](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (vazio)             | O segredo de assinatura de uma inscrição de webhook do Composio para `<PUBLIC_API_URL>/hooks/composio`. Com ele, novos e-mails e mudanças na agenda em apps conectados pelo Composio antecipam a verificação de aviso de um bot; sem ele, as verificações seguem o horário delas. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (vazio: colar um token de bot) | Um app do Slack seu para instalar bots em espaços de trabalho do Slack com um clique (manifesto em `infra/slack/`). Sem eles, as pessoas conectam o Slack com um token de bot. Veja [Apps de chat](/guide/chat-apps). |

**Supervisor:**

| Nome                   | Padrão         | O que faz                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | CPUs de cada computador novo.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | CPUs que um computador pode usar enquanto a máquina tem CPUs livres; a parte dele em uma máquina ocupada continua seguindo o tamanho dele. |
| `DEFAULT_PROVIDER`     | `docker`        | O provedor dos computadores que pedem o padrão. Veja [Provedores de computadores](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Quanto tempo o streamer da visualização ao vivo continua rodando depois que o último espectador sai.               |
| `OBJECT_STORE`, `S3_*` | Sistema de arquivos      | Veja [Armazenamento de objetos](#object-storage).                                                    |
| Configurações dos provedores      | (nenhum)          | Veja [Provedores de computadores](/self-hosting/computers).                                        |

**Proxy de saída:**

| Nome                    | Padrão   | O que faz                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (vazio)   | Mais faixas de endereços a bloquear para os computadores, além das faixas privadas integradas. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Com `EGRESS_ABUSE=on`: novas conexões por minuto que um computador pode abrir para um mesmo host. Acima disso, o proxy responde 429 (`X-Casama-Egress: flood`) e registra uma inundação; três em uma hora suspendem o espaço de trabalho. `0` desativa. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Com `EGRESS_ABUSE=on`: o limite de upload de cada computador em Mbit/s, numa média de cerca de um minuto (um pico equivalente a 10 segundos passa em velocidade máxima). Acima disso, o proxy lê do computador mais devagar em vez de cortá-lo. Os downloads não são limitados. `0` desativa. |

**Só para testes e desenvolvimento.** O servidor também lê nomes que o apontam para simulações ou gravam as chamadas de modelo. Nunca os defina em um servidor real: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` e `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` e `EGRESS_PROXY_PORT` e `NAME_PREFIX` do supervisor são definidos dentro das imagens ou pelo Compose; não mexa neles.

## Veja também

- [Auto-hospedagem](/self-hosting/)
- [Operação](/self-hosting/operations)
- [Provedores de computadores](/self-hosting/computers)
- [Solução de problemas](/self-hosting/troubleshooting)
- [Privacidade](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Usar seu servidor no celular](/self-hosting/remote-access)
