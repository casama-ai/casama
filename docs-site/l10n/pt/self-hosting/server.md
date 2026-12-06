# Instalar em um servidor

Rode o Casama em um servidor Linux, um servidor doméstico ou um Mac com Docker. A versão de auto-hospedagem no GitHub tem tudo de que a instalação precisa: um arquivo compose, as configurações do Caddy, do gateway e da busca, o `install.sh` e o `images.env`, que fixa cada imagem. Você não precisa de conta no GitHub nem de login em registry.

Um servidor precisa de uma licença antes de fazer qualquer trabalho. Uma licença pessoal é grátis. Veja [Licenças](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Requisitos

| O quê        | Mínimo                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| Sistema operacional          | Linux com Docker Engine. O macOS com Docker Desktop funciona para testes.                                      |
| Docker      | Docker Engine com Docker Compose v2 (`docker compose`). Seu usuário precisa ter permissão para rodar `docker`.           |
| Ferramentas       | `bash`, `openssl`, `curl` e `tar`                                                                        |
| CPU e RAM | 4 vCPUs e 8 GB de RAM para alguns computadores ao mesmo tempo. Conte com cerca de 2 GB de RAM por computador em execução.             |
| Disco        | 40 GB ou mais. As imagens baixam com cerca de 2,5 GB e ocupam cerca de 10 GB depois de descompactadas; as pastas pessoais e os snapshots ocupam o resto.                      |
| Domínio      | Para um servidor público, um nome DNS (por exemplo `casama.example.com`) apontando para a máquina.               |
| Internet    | HTTPS de saída para baixar as imagens e para renovar a licença em `api.casama.ai`.                           |

O instalador avisa quando a máquina tem menos de cerca de 8 GB de memória, porque os computadores podem não iniciar de forma confiável.

### Portas

| Porta            | Protocolo  | Usada para                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP e as verificações de certificado do Let's Encrypt                            |
| 443             | TCP       | HTTPS: a API e o Supabase                                           |
| 3478            | UDP, TCP  | Relay TURN para a visualização ao vivo                                              |
| 8790            | TCP       | Pages, quando você as serve em uma porta em vez de um domínio próprio      |
| 127.0.0.1:3001  | TCP       | Grafana (perfil monitoring), só na interface de loopback          |

Para um servidor público, abra as portas 80, 443 e 3478 (UDP e TCP) no seu firewall. Com `--local`, nada precisa estar acessível para outras máquinas. Com `--lan`, abra a porta HTTP (e a 3478 para a visualização ao vivo) só para a sua rede local. Para usar um servidor `--local` no celular sem domínio nem portas abertas, veja [Usar seu servidor no celular](/self-hosting/remote-access).

### Domínio e TLS

Com `--domain`, o Caddy pede um certificado para esse nome na primeira vez que inicia. Antes de instalar, confirme que:

- o registro A (ou AAAA) do domínio aponta para o servidor, e
- as portas 80 e 443 estão acessíveis pela internet.

Se outro proxy já encerra o TLS na frente da máquina, veja [Atrás de outro proxy](/self-hosting/configuration#behind-another-proxy).

## Instalar com a CLI

Instale a [CLI `casama`](/develop/cli) e depois rode um destes:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

O comando baixa a versão mais recente, verifica-a, escreve o `.env` com segredos novos e o `images.env` com as imagens fixadas, baixa as imagens, inicia a pilha e espera ela responder. Você não precisa de uma cópia de nenhum código-fonte.

### Acessar pela sua rede local (`--lan`)

Um servidor `--local` só responde na máquina em que roda. Para usá-lo em outros dispositivos da mesma rede (um celular, outro computador), instale com `--lan`, ou rode de novo com `--lan` em uma instalação `--local` existente:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

O servidor passa a escutar em todas as interfaces de rede, e o endereço dele vira `http://<LAN address>[:port]`, que o comando mostra ao terminar. Digite esse endereço no app dos outros dispositivos. Suas chaves e dados continuam como estavam.

::: warning HTTP simples
`--lan` serve HTTP simples na sua rede local: qualquer pessoa na mesma rede consegue chegar à página de login, e o tráfego não é criptografado. Use em uma rede de confiança. Para qualquer outro caso, use um domínio (`--domain`) ou o [acesso remoto](/self-hosting/remote-access).
:::

`--lan` é uma opção da CLI. Ela não pode ser combinada com `--domain` e recusa um servidor que já tem um endereço https.

## Instalar com o install.sh

A versão mais recente está sempre listada em um arquivo: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Ele indica a versão, o endereço do pacote (`bundle_url`) e o SHA-256 dele (`bundle_sha256`).

1. Leia o manifesto:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Baixe o arquivo em `bundle_url`, chamado `casama-selfhost-<version>.tar.gz`:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Confira se isto mostra o mesmo valor que `bundle_sha256`:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Descompacte, entre na nova pasta e rode o instalador:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Guarde essa pasta. O `.env` dela guarda as chaves do seu servidor, e o `images.env` registra a versão que você roda.

::: warning Faça backup do `.env`
O `.env` inclui a chave do servidor para a criptografia em repouso (`CONTENT_ENCRYPTION_KEY`, a menos que o AWS KMS esteja definido) e o id da instância do seu servidor. Os dados criptografados não podem ser lidos sem a chave.
:::

| Opção | O que faz |
| --- | --- |
| `--domain <name>` | Um servidor público em `https://<name>` com HTTPS automático |
| `--local` | Só esta máquina, por HTTP simples |
| `--http-port <n>` | A porta do host para HTTP (padrão `80`) |
| `--license-key <key>` | Uma chave de licença para começar. Sem ela, o servidor inicia em modo de configuração |
| `--with-desktop` | Também baixa a imagem do computador com desktop, necessária para a visualização ao vivo. Maior |
| `--monitoring` | Adiciona o Prometheus e o Grafana |
| `--search` | Adiciona o SearXNG, para que os bots possam buscar na web sem uma chave de busca |
| `--backups` | Adiciona um backup externo diário e criptografado. Veja [Operação](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | O TLS termina em um túnel ou outro proxy. Precisa de `--domain` |
| `--turn-host <name>` | O nome ou IP usado para a visualização ao vivo, quando for diferente de `--domain` |
| `--admin-email <list>` | E-mails dos admins da instância, separados por vírgula |
| `--settings <file>` | Mescla as linhas `KEY=VALUE` de um arquivo no `.env` |
| `--no-start` | Escreve o `.env` e baixa as imagens sem iniciar |

`./install.sh --help` também os lista. Rodar de novo mantém o `.env`, então seus dados, chaves e id da instância continuam.

### `--local` ou `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Endereço             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Nenhum                                    | Automático (Let's Encrypt pelo Caddy)       |
| Quem consegue acessar    | Esta máquina                            | Qualquer pessoa que consiga acessar o domínio               |
| Lista de permissão de cadastro   | Disponível (o hook roda pela rede do Docker) | Disponível                             |
| Host TURN da visualização ao vivo | `localhost`                             | O domínio                                    |

## Verificar as imagens

Toda imagem é assinada com o [cosign](https://docs.sigstore.dev). O `images.env` fixa cada uma por digest, então a pilha roda exatamente o que a versão lista.

## Primeiro login e o dono da instância

A primeira conta criada em um servidor novo vira o **dono da instância**. Os donos ganham o console de admin em Configurações, onde podem ver a saúde de cada serviço, gerenciar espaços de trabalho e procurar atualizações.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

O console de admin é bloqueado depois de cinco minutos sem atividade, quando o app vai para segundo plano e quando você sai dele. **Bloquear agora** bloqueia na hora. Desbloqueie com a senha da sua conta ou com um código de uso único enviado por e-mail (os códigos por e-mail exigem SMTP); uma conta com login em duas etapas também digita o código do autenticador. O resto do app continua conectado. As mudanças de admin pedem que você confirme com um login recente, no máximo uma vez a cada 45 segundos.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Além da sua senha, há três formas de desbloquear o console e confirmar uma mudança:

- **Bloqueio de tela** nos apps para iPhone, iPad e Android, e no app para Mac baixado de casama.ai ou da Mac App Store. Depois que você desbloqueia com uma chave de acesso ou com sua senha, o app oferece configurá-lo (ou use **Admin → Segurança**). O dispositivo cria uma chave no chip de segurança dele que só funciona depois do Face ID, do Touch ID, de uma impressão digital ou do código ou senha do dispositivo; ela assina um desafio de uso único do seu servidor, que o verifica com a metade pública da chave. A chave privada nunca sai do dispositivo. Os dispositivos ficam listados, e podem ser removidos, em **Admin → Segurança**. Um app para Mac que você mesmo compila sem a assinatura da Apple não consegue guardar uma chave assim, então não oferece isso.
- **Verificar com uma chave de acesso** onde o app pode usar suas chaves de acesso (a web, e os apps para iPhone e Android em servidores cujas chaves de acesso são de `casama.ai`): uma única confirmação por Face ID, impressão digital ou código do dispositivo.
- **Um PIN de admin** de 6 dígitos, definido em **Admin → Segurança**. Ele fica guardado no seu servidor como um hash com salt, nunca no dispositivo, e só confirma um dispositivo que já está conectado. PINs óbvios (000000, 123456, 121212 e similares) são recusados. Cinco PINs errados seguidos o desativam e enviam um e-mail para você; depois, defina um novo. Definir, mudar ou remover o PIN, ou adicionar um celular, exige o Face ID em um celular já configurado, uma chave de acesso ou sua senha, nunca o PIN.

Cada uma dessas formas conta como as duas etapas, mesmo em uma conta com autenticador. O servidor registra a verificação na sessão em que você está conectado (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` e `/v1/admin/checks/pin`), e ela conta como um login recente só para essa sessão. Sua senha é a alternativa, seguida do código do autenticador quando a conta tem login em duas etapas.

A API exige, de forma independente, um login dos últimos cinco minutos para leituras de admin e do último minuto para mudanças, além do código de duas etapas quando a conta tem um autenticador. A renovação do token não estende essas janelas, então até um console ativo de vez em quando pede que você verifique de novo. A mesma verificação de um minuto vale para aprovar as ações do bot admin, para criar um código de escanear para entrar como dono da instância e para mudar um pedido da galeria. Quem chama pela API e pela CLI precisa se autenticar de novo ao receber `admin_reauthentication_required` ou `admin_confirmation_required` (HTTP 403). Hooks de autenticação personalizados precisam preservar os métodos de autenticação `amr` assinados com os horários e a claim `aal`; uma prova ausente é recusada, mesmo quando o próprio token acabou de ser emitido. A visão geral só para donos, usada para encontrar o console em Configurações, continua disponível com a sessão comum; as contagens agregadas da instância continuam visíveis sem desbloquear.

1. Abra o app do Casama e aponte-o para o seu servidor (veja a próxima seção).
2. Crie uma conta com e-mail e senha.
3. Obtenha sua licença: veja [Obter sua licença](#get-your-license).
4. Adicione uma chave de modelo (ou um endpoint de modelo local) e crie seu primeiro bot.

Um servidor novo não envia e-mails, então comece com uma senha: os links de login por e-mail precisam de [SMTP](/self-hosting/configuration#email). As contas novas são confirmadas automaticamente até você ativar a confirmação por e-mail.

Para indicar os donos explicitamente, defina `INSTANCE_ADMIN_EMAILS` com uma lista de e-mails separados por vírgula no `.env` da sua pasta de instalação e depois rode `casama selfhost up`.

## Obter sua licença

Até ter uma licença, um servidor novo fica em modo de configuração: você pode entrar, ver o status dele e digitar uma licença. Nada mais funciona ainda.

- **Pessoal:** abra o app do Casama conectado ao seu servidor e entre com sua conta do Casama quando ele pedir sua licença pessoal grátis, ou rode `casama selfhost license personal` no servidor.
- **Empresarial ou de teste:** digite a chave que você recebeu.

Veja [Licenças](/self-hosting/licenses).

## Conectar os apps e a CLI

**No app** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. Na tela de login, toque em **Mais opções**.
2. Toque no chip **Servidor**, que mostra o servidor atual.
3. Digite o endereço do seu servidor, por exemplo `https://casama.example.com`, e toque em **Conectar**.

O app lembra o endereço. Se ele não conseguir acessar um servidor, a tela de erro também oferece **Usar outro servidor**.

**Com a CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Você também pode passar o endereço para um único comando com a opção global `--api` (`casama --api https://casama.example.com login --email you@example.com`) ou definir `CASAMA_API_URL`.

## Reforço para produção

### Use o gVisor para os computadores

O gVisor (`runsc`) dá a cada computador o próprio limite de kernel. Instale-o no host Linux e registre-o no Docker (veja a documentação do gVisor) e depois confira se o Docker o lista:

```sh
docker info | grep -i runsc
```

Uma primeira instalação o detecta automaticamente. Em uma instalação existente, defina você mesmo:

1. No `.env` da sua pasta de instalação, defina `SANDBOX_RUNTIME=runsc`.
2. Rode `casama selfhost up`.

Os computadores novos iniciam com o gVisor. Os computadores em execução mantêm o runtime até serem suspensos e retomados.

Sem o gVisor, os computadores usam o runtime padrão do Docker (runc) junto com os outros controles: um usuário sem root, um sistema de arquivos raiz somente leitura, sem capabilities, `no-new-privileges`, redes por computador, o proxy de saída e limites de recursos.

### Rodar os computadores em um segundo host

Em servidores públicos, mantenha o código não confiável e o socket do Docker fora da máquina que guarda seus dados. Rode o supervisor, o proxy de saída e o relay TURN em um segundo host e aponte a API e o worker para ele por uma rede privada ou WireGuard. Veja [Rodar os computadores em um host separado](/self-hosting/operations#run-computers-on-a-separate-host).

### Firewall

- Permita entrada só nas portas 80/tcp, 443/tcp e 3478 (UDP e TCP). Permita a 8790/tcp só se você servir as Pages em uma porta.
- Mantenha o Grafana na interface de loopback e acesse-o por um túnel SSH.
- Nunca exponha à internet o supervisor (8788), a porta interna da API (8787) nem o Postgres.
- As portas publicadas pelo Docker ignoram alguns firewalls do host (o ufw, por exemplo). Confira de outra máquina se só as portas acima respondem.

### Outras verificações

- Sirva as Pages a partir de um domínio próprio, para que as páginas dos bots nunca compartilhem a origem com o Casama. Veja [Pages](/self-hosting/configuration#core-and-urls).
- Ative a confirmação por e-mail e configure o [SMTP](/self-hosting/configuration#email).
- Restrinja quem pode se cadastrar com `DISABLE_SIGNUP` ou com a [lista de permissão de cadastro](/self-hosting/configuration#sign-ups-and-allowlists).
- Configure [backups criptografados](/self-hosting/operations#back-up-your-server) e copie-os para fora da máquina.
- Considere a [criptografia em repouso](/self-hosting/configuration#encryption-keys) para o conteúdo dos espaços de trabalho.
- Mantenha `COMPUTER_HOST_MEMORY_GB` em um número que a máquina aguente. Veja [Capacidade do servidor](/self-hosting/operations#server-capacity).

## Fora desta versão

Um Helm chart para Kubernetes está planejado para uma versão futura. Hoje, a instalação em servidor usa o Docker Compose.

## Veja também

- [Auto-hospedagem](/self-hosting/)
- [Licenças](/self-hosting/licenses)
- [Atualizações e reversão](/self-hosting/updates)
- [Configuração](/self-hosting/configuration)
- [Operação](/self-hosting/operations)
- [Solução de problemas](/self-hosting/troubleshooting)
