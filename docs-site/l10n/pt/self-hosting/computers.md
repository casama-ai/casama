# Provedores de computadores

Cada bot pode ter seu próprio computador Linux: um shell, arquivos, um navegador e, com a imagem de desktop, uma tela que você pode acompanhar ao vivo. O supervisor do sandbox cria esses computadores por meio de um **provedor**. O provedor padrão os roda como contêineres Docker no seu servidor. Você também pode rodá-los no E2B, Daytona, Novita, Kubernetes, Incus, Boat ou Railway, no Casama Cloud pelo Casama Link, ou nas próprias máquinas das pessoas pelo app complementar de desktop.

Esta página cobre a configuração e os ajustes de cada provedor, as imagens dos computadores, o proxy de saída, o relay TURN para a visualização ao vivo e os limites de recursos. Para saber o que os computadores fazem pelos bots, veja [Computadores](/guide/computers).

## Como os provedores se encaixam

A API e o worker conversam com um único supervisor (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). O supervisor guarda o armazenamento de objetos e o segredo que gera os tokens de cada computador, então todos os provedores rodam dentro dele:

- **Docker** roda no próprio host Docker do supervisor. Ele é configurado quando é o provedor padrão.
- **Provedores hospedados** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) são ativados pelas configurações deles no supervisor. Cada um inicia a própria imagem de computador do Casama com o `computerd` dentro, então arquivos, comandos, pontos de controle, suspender e retomar e a visualização ao vivo funcionam igual em todo lugar.
- **Casama Cloud** (`casama-cloud`) é configurado na API e no worker, não no supervisor. Veja [Computadores do Casama Link](#casama-link-computers).
- **As próprias máquinas das pessoas** (`local`) se conectam pelo app complementar de desktop. Vem ativado por padrão (`LOCAL_COMPUTERS`). Veja [Seu próprio computador](/guide/companion).

Cada computador registra seu provedor quando é criado. `DEFAULT_PROVIDER` no supervisor decide para onde vão os computadores que pedem o padrão (`docker`), que é o que os apps fazem. Um computador criado pela API pode indicar outro provedor no campo `provider`, desde que esse provedor esteja configurado no supervisor.

::: warning As configurações ficam no supervisor
O arquivo compose incluído passa só as configurações do Docker para o serviço `supervisor`. Para usar um provedor hospedado, adicione as configurações dele em `services.supervisor.environment` no arquivo compose da sua pasta de instalação (veja [Configurações avançadas](/self-hosting/configuration#advanced-settings)) e depois rode `casama selfhost up`.
:::

Para mandar todo computador novo para um provedor hospedado, defina as configurações dele e `DEFAULT_PROVIDER`, por exemplo:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Com um padrão hospedado, o supervisor não configura o Docker de jeito nenhum, então não precisa de socket do Docker. O supervisor se recusa a iniciar se `DEFAULT_PROVIDER` indicar um provedor que não está configurado.

## Docker

O padrão. Cada computador é um contêiner chamado `casama-c-<id>` com seu próprio volume para `/home/casama` e sua própria rede Docker interna. O supervisor entra nessa rede para acessar o `computerd`, o proxy de saída entra nela para dar acesso à internet ao computador, e o relay TURN entra nas redes dos computadores de desktop para a visualização ao vivo.

Todo contêiner roda com:

- usuário `1000:1000`, um sistema de arquivos raiz somente leitura e `/tmp` como um sistema de arquivos em memória de 1 GB;
- todas as capabilities do Linux removidas e `no-new-privileges`;
- CPU, memória (swap limitado à mesma quantidade) e um limite de 512 processos;
- `HTTP_PROXY` e `HTTPS_PROXY` apontando para o proxy de saída com credenciais por computador.

### gVisor no Linux

Com o gVisor (`runsc`), cada computador ganha um kernel em espaço de usuário entre ele e o host. O instalador define `SANDBOX_RUNTIME=runsc` na primeira execução quando `docker info` lista `runsc`. Para adicionar depois, instale o gVisor, registre-o no Docker, defina `SANDBOX_RUNTIME=runsc` no `.env` e rode `casama selfhost up`. Os computadores passam a usá-lo na próxima vez que iniciarem.

### Configurações do Docker

| Nome                      | Padrão no Compose                         | O que faz                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Definido pelo instalador                    | Runtime do Docker para os computadores (`runsc` para gVisor). Vazio: o padrão do Docker.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` do `images.env` | Imagem para computadores headless.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` do `images.env`  | Imagem para computadores com desktop.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Memória de cada computador novo.                                                |
| `COMPUTER_CPUS`           | `1` (não passado pelo Compose)             | CPUs de cada computador novo.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | CPUs que um computador pode usar enquanto a máquina tem CPUs livres; quando ela está ocupada, a parte de cada computador continua seguindo o tamanho dele. Com 2, o navegador inicia cerca de três vezes mais rápido no gVisor. |
| `WARM_POOL_SIZE`          | `0`                                     | Computadores headless já iniciados e mantidos à espera. Veja [Escalabilidade](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | O socket do Docker que o supervisor usa.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Nome do contêiner do proxy de saída.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | A API de controle do proxy de saída.                                              |
| `EGRESS_CONTROL_TOKEN`    | Gerado                               | Token da API de controle.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Nome do contêiner do relay TURN.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | O nome do próprio contêiner do supervisor, para que ele possa entrar nas redes dos computadores.       |
| `COMPUTER_TOKEN_SECRET`   | Gerado                               | Gera os tokens de cada computador. Não mude isso em um servidor em funcionamento.         |

O Compose nomeia os contêineres do proxy de saída, do relay TURN e do supervisor com um prefixo, `CASAMA_CONTAINER_PREFIX` (padrão `casama-selfhost`), e os contêineres, redes e volumes dos computadores dos bots também o usam (`NAME_PREFIX` no supervisor). Para rodar duas pilhas do Casama em um mesmo host Docker, dê à segunda um prefixo próprio e portas próprias no `.env` dela.

## E2B

Roda os computadores como sandboxes do E2B a partir de templates criados com as imagens do Casama.

1. Crie templates do E2B a partir da imagem headless (e da imagem de desktop para a visualização ao vivo), com `computerd` como comando de início. Dê a eles os nomes `casama-computer-headless` e `casama-computer-desktop`, ou defina os nomes abaixo.
2. Adicione as configurações ao supervisor e rode `casama selfhost up`.

| Nome                    | Padrão                     | O que faz                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (vazio)                     | Ativa o provedor.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | Endereço da API do E2B.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Template para computadores headless. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Template para computadores com desktop.  |

## Daytona

Roda os computadores a partir de snapshots do Daytona criados com as imagens do Casama.

| Nome                         | Padrão                         | O que faz                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (vazio)                         | Ativa o provedor.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Endereço da API do Daytona.             |
| `DAYTONA_ORGANIZATION_ID`    | (vazio)                         | Sua organização no Daytona.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Snapshot para computadores headless. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Snapshot para computadores com desktop.  |

## Novita

O Novita Agent Sandbox é compatível com o E2B: crie templates a partir das imagens como no E2B.

| Nome                       | Padrão                            | O que faz                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (vazio)                            | Ativa o provedor.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Endereço da API do Novita.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Template para computadores headless. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Template para computadores com desktop.  |

## Provedores baseados em imagem

Kubernetes, Incus, Boat e Railway rodam as imagens dos computadores direto de um registry. Eles compartilham duas configurações:

| Nome                    | Padrão                                          | O que faz                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Imagem para computadores headless.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Imagem para computadores com desktop.    |

Se você cria suas próprias imagens, envie-as para um registry de onde esses provedores consigam baixar e defina as duas.

### Kubernetes

Um pod por computador, criado em um namespace pela API do Kubernetes. Dentro do cluster, o supervisor usa a service account dele e acessa os pods pelo IP; fora, usa o proxy de pods do API server.

| Nome                     | Padrão                         | O que faz                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (vazio)                         | Ativa o provedor: o namespace dos pods dos computadores.             |
| `K8S_API_URL`            | O API server dentro do cluster       | Endereço do API server, quando o supervisor roda fora do cluster.   |
| `K8S_TOKEN`              | O token da service account do pod | Bearer token para o API server.                                    |
| `K8S_CA_FILE`            | A CA da service account do pod    | Arquivo do certificado da CA para o API server.                             |
| `K8S_IMAGE_PULL_SECRET`  | (vazio)                         | Secret de pull de imagem para os pods dos computadores.                                |
| `K8S_RUNTIME_CLASS`      | (vazio)                         | Runtime class para os pods dos computadores, por exemplo gVisor ou Kata.        |

O supervisor precisa de `create`, `get`, `list` e `delete` em pods, e de acesso a `pods/proxy`, nesse namespace.

### Incus

Um contêiner por computador, baixado de um registry OCI e acessado pelo endereço IPv4 da instância.

| Nome                      | Padrão             | O que faz                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (vazio)             | Ativa o provedor: o endereço da API do Incus, por exemplo `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (vazio)             | Bearer token. Ou use um certificado de cliente:                          |
| `INCUS_CLIENT_CERT_FILE`  | (vazio)             | Arquivo do certificado de cliente.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (vazio)             | Arquivo da chave de cliente.                                                    |
| `INCUS_CA_FILE`           | (vazio)             | Certificado da CA do servidor Incus.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Registry de onde vêm as imagens. A parte `ghcr.io/` dos nomes das imagens é removida. |
| `INCUS_PROJECT`           | (vazio)             | Projeto do Incus.                                                       |

### Boat

Uma VM por computador. O Boat não roda imagens OCI, então a VM roda a imagem do computador com Docker.

| Nome                        | Padrão                         | O que faz                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (vazio)                         | Ativa o provedor para o supervisor.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Endereço da API do Boat.                                                             |
| `BOAT_SANDBOX_TYPE`         | (vazio)                         | Tipo de sandbox do Boat.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (vazio)                         | Client ID do app OAuth do Boat no lado do servidor (ativa o “Entrar com o Boat” com um clique). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (vazio)                         | Client secret do app OAuth do Boat no lado do servidor (fica no servidor da API/worker).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Substituição opcional da URI de redirecionamento registrada no seu app OAuth do Boat.             |

Para ativar o **Entrar com o Boat** em Configurações → Computadores → Provedor de sandbox, crie um app OAuth no Boat (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` ou no painel do Boat, em **OAuth apps**) e defina `BOAT_OAUTH_CLIENT_ID` e `BOAT_OAUTH_CLIENT_SECRET` nos servidores da API e do worker. O Casama pede só os escopos mínimos de que precisa (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) e renova os tokens de acesso automaticamente.

### Railway

Um serviço do Railway por computador, em um único projeto e ambiente, com um domínio do Railway por porta.

| Nome                             | Padrão                         | O que faz                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (vazio)                         | Token da API do Railway. Junto com as duas próximas, ativa o provedor para o supervisor.  |
| `RAILWAY_PROJECT_ID`             | (vazio)                         | Projeto para os serviços dos computadores.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (vazio)                         | Ambiente para os serviços dos computadores.                                               |
| `RAILWAY_TOKEN_KIND`             | (conta)                       | `project` quando `RAILWAY_TOKEN` é um token de projeto.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (vazio)                         | Client ID do app OAuth do Railway no lado do servidor (ativa o “Entrar com o Railway”).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (vazio)                         | Client secret do app OAuth do Railway no lado do servidor (fica no servidor da API/worker).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Substituição opcional da URI de redirecionamento registrada no seu app OAuth do Railway.             |

Para o **Entrar com o Railway** com um clique, crie um app OAuth web nas configurações do workspace do Railway → **Developer → New OAuth App** com a URI de redirecionamento `https://<your-api>/oauth/railway/callback` e defina `RAILWAY_OAUTH_CLIENT_ID` e `RAILWAY_OAUTH_CLIENT_SECRET`. O Casama descobre automaticamente o projeto escolhido e o ambiente `production` dele.

### DigitalOcean

| Nome                                | Padrão                             | O que faz                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (vazio)                             | Client ID do app OAuth da DigitalOcean no lado do servidor (ativa o “Entrar com a DigitalOcean”). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (vazio)                             | Client secret do app OAuth da DigitalOcean no lado do servidor (fica no servidor da API/worker). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | Substituição opcional da URI de redirecionamento registrada no seu app OAuth da DigitalOcean.         |

### O que muda nos provedores hospedados

- **Acesso à internet.** Os computadores hospedados usam a rede do próprio provedor, então o bloqueio de faixas privadas do proxy de saída não se aplica.
- **A visualização ao vivo** precisa que o relay TURN seja acessível pela internet. O supervisor passa `TURN_PUBLIC_HOST` e `TURN_PORT` para os computadores hospedados.
- **Limites de recursos.** `COMPUTER_MEMORY_MB` e `COMPUTER_CPUS` valem só para o Docker. Os provedores hospedados definem CPU e memória apenas para um computador com tamanho próprio; caso contrário, valem os padrões do provedor.
- **O pool pré-aquecido** é só para o Docker.
- Os arquivos de suspensão continuam indo para o armazenamento de objetos do supervisor.

## Computadores do Casama Link

Com `CASAMA_CLOUD_URL` e `CASAMA_CLOUD_KEY` definidos na API e no worker, os computadores criados com o provedor `casama-cloud` rodam no Casama Cloud, e o tempo deles é cobrado do espaço de trabalho do Casama Cloud que criou a chave. A chave precisa do escopo `computers`; uma chave criada ao vincular para acesso remoto não tem esse escopo. A visualização ao vivo e os terminais não estão disponíveis para esses computadores. Veja [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud) e [Configuração](/self-hosting/configuration#casama-link).

## Imagens

O Casama tem duas imagens de computador, ambas criadas a partir de `infra/images/computer/`:

| Imagem                       | Conteúdo                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, ferramentas de shell, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf e Tesseract |
| `computer-desktop`          | A imagem headless mais um servidor X, um gerenciador de janelas, ferramentas de acessibilidade, um editor de texto e o streamer WebRTC Neko para a visualização ao vivo |

A versão fixa as duas imagens em `images.env`, e elas são criadas a partir do código público. Baixe a imagem de desktop com a opção do instalador `--with-desktop`.

Para criar as suas a partir do repositório público:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

As duas compilam em x86-64 e ARM64. O `computerd` escuta na porta 7070; a imagem headless o inicia com `CMD ["computerd"]`, e a imagem de desktop com `desktop-start`. Defina `COMPUTER_IMAGE_HEADLESS` e `COMPUTER_IMAGE_DESKTOP` para usá-las.

Uma atualização traz imagens novas. Um computador passa a usar a imagem nova na próxima vez que for suspenso e retomado. Para provedores hospedados, recrie também seus templates, snapshots ou imagens no registry.

## O proxy de saída

O serviço `egress` é a única rota dos computadores Docker para a internet. É um proxy HTTP de encaminhamento (requisições simples e `CONNECT`):

- Cada computador se autentica com as próprias credenciais, então o proxy sabe qual computador fez cada conexão.
- Ele resolve os nomes de host por conta própria e recusa se algum endereço for privado, loopback, link-local (metadados da nuvem), CGNAT, multicast ou reservado, incluindo IPv6 mapeado para IPv4. Depois ele se conecta ao endereço que verificou, o que impede DNS rebinding.
- Tráfego que não é HTTP, como SSH, não tem rota de saída.
- `EGRESS_BLOCKED_CIDRS` no serviço `egress` adiciona mais faixas para bloquear.
- `EGRESS_ABUSE=on` também recusa as portas de envio de e-mail e o tráfego de mineração de criptomoedas, e os registra. Vem desativado por padrão em servidores auto-hospedados.

Os computadores não conseguem acessar sua rede local pelo proxy. `OUTBOUND_ALLOW_CIDRS` permite que a API e o worker acessem serviços da rede local, não os computadores.

## TURN para a visualização ao vivo

A visualização ao vivo transmite a tela de um computador com desktop por WebRTC pelo serviço `turn` (coturn). Quem assiste sempre usa o relay; a mídia flui espectador ↔ relay ↔ computador, então o computador nunca fica acessível de fora. O relay recusa qualquer endereço de peer que não seja o dele, então não pode ser usado para acessar outros hosts.

1. Baixe a imagem de desktop (`./install.sh --with-desktop`).
2. Abra a porta 3478, UDP e TCP, no servidor. O Compose publica as duas.
3. Confirme que `TURN_PUBLIC_HOST` é um nome que os espectadores conseguem resolver para o servidor. O instalador o define como seu domínio, ou `localhost` com `--local`.

O streamer inicia com o primeiro espectador e para 60 segundos depois que o último sai (`STREAM_IDLE_STOP_MS` no supervisor). As credenciais têm vida curta e são derivadas de `TURN_SECRET`. O relay incluído não oferece TLS (`turns:` na 5349), então espectadores em redes que bloqueiam UDP e a porta 3478 não conseguem se conectar.

Com o acesso remoto do Casama Link ativado, espectadores que não estão no próprio computador do servidor não conseguem acessar esse relay. Eles recebem credenciais para o relay do Casama Cloud, e o contêiner `turn` encaminha uma porta extra (3479, não publicada) para ele, assim os computadores dos bots conseguem acessá-lo sem nenhuma outra saída. Veja [Visualização ao vivo longe do computador](/self-hosting/remote-access#live-view-away-from-the-computer).

## Limites de recursos

| Limite              | Padrão no Docker                    | Definido com                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Memória             | 2048 MB (swap limitado ao mesmo valor)     | `COMPUTER_MEMORY_MB`                         |
| CPUs               | 1                                 | `COMPUTER_CPUS` (adicione ao Compose)          |
| CPUs quando livres    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Processos          | 512                               | Fixo                                        |
| `/tmp`             | 1 GB em memória                    | Fixo                                        |
| Memória compartilhada      | 512 MB                            | Fixo                                        |
| Ocioso antes de suspender  | 5 minutos                         | Fixo                                        |

As pastas pessoais ficam em um volume Docker por computador, sem limite de tamanho próprio; acompanhe o uso de disco no host. Computadores de equipe têm uma única tela, então um admin do espaço de trabalho define quantos bots podem usar ferramentas de desktop ao mesmo tempo no menu do computador da equipe (**Usuários na área de trabalho ao mesmo tempo**).

## Veja também

- [Computadores](/guide/computers)
- [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud)
- [App complementar](/guide/companion)
- [Configuração](/self-hosting/configuration)
- [Operação](/self-hosting/operations)
- [Solução de problemas](/self-hosting/troubleshooting)
