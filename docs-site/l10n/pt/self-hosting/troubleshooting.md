# Solução de problemas

Problemas que você pode encontrar ao rodar seu próprio servidor do Casama, cada um com sintoma, causa e solução. A maioria começa com os mesmos dois comandos:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Os donos da instância também podem verificar a saúde de cada serviço em Configurações → console de admin.

## Licença

### “license_required”

**Causa:** O servidor ainda não tem licença, então está em modo de configuração.

**Solução:** Entre com sua conta do Casama no app conectado ao servidor para obter uma licença pessoal, ou digite uma chave empresarial. No servidor, rode `casama selfhost license personal` para obter uma pessoal. Veja [Licenças](/self-hosting/licenses).

### “license_expired”

**Causa:** A licença acabou há mais de 14 dias, então as novas execuções de bots param. Seus dados continuam lá para ler, exportar e fazer backup.

**Solução:** Confirme que o servidor consegue acessar `api.casama.ai` para que uma chave pessoal ou de teste possa se renovar, ou digite uma chave nova.

### “license_seats”

**Causa:** Adicionar outro membro exige mais vagas. Uma licença pessoal tem um membro.

**Solução:** Obtenha uma [licença empresarial](/self-hosting/licenses#business) com vagas suficientes, ou remova um membro.

### A licença parou de se renovar

**Causa:** O servidor não consegue acessar `api.casama.ai`, ou a licença foi transferida: você entrou para obter uma licença pessoal em outro computador.

**Solução:** Verifique o HTTPS de saída. Para usar este servidor de novo, obtenha uma licença pessoal nele; ela volta para cá.

## Instalação

### “Docker is not running (or this user cannot use it)”

**Causa:** O daemon do Docker não está rodando, ou seu usuário não tem permissão para usá-lo.

**Solução:** Inicie o Docker (`sudo systemctl start docker`, ou abra o Docker Desktop). No Linux, adicione seu usuário ao grupo `docker` (`sudo usermod -aG docker $USER`), saia da sessão e entre de novo, e rode `docker info` para conferir.

**Na configuração guiada do app para Mac** (Configurar o Casama neste Mac), a etapa do Docker espera até que `docker info` responda. Se ela esperar mais de um minuto:

- Procure a baleia do Docker na barra de menus. O Docker está pronto quando a baleia para de se mexer.
- Se o Docker mostrar uma janela pedindo que você aceite os termos, conclua isso primeiro. Entrar no Docker é opcional.
- Rode `docker info` no Terminal. Se ele mostrar uma versão do servidor, toque em **Verificar novamente** no app. Se mostrar um erro, feche o Docker pelo menu dele, abra de novo e espere a baleia.
- O OrbStack e o Colima também funcionam: inicie-os e confirme que `docker info` responde.

### “Docker Compose v2 is needed”

**Causa:** Só o antigo `docker-compose` (v1) está instalado, ou nenhum Compose.

**Solução:** Instale o plugin Docker Compose para que `docker compose version` funcione e depois rode o instalador de novo.

### “Couldn't pull the images”

**Causa:** Sem acesso à internet, ou o registry limitou os pulls anônimos. As imagens do Supabase vêm de `public.ecr.aws`, que só permite alguns pulls anônimos por vez. O instalador já baixa duas por vez e tenta de novo cinco vezes.

**Solução:** Espere alguns minutos e rode a instalação de novo. As imagens que terminaram de baixar são mantidas.

### “Warning: less than 8 GB of memory”

**Causa:** A máquina tem menos memória do que o Casama precisa para alguns computadores.

**Solução:** A instalação continua, mas os computadores podem falhar ao iniciar. Use uma máquina maior, reduza `COMPUTER_MEMORY_MB` ou rode os computadores em outro lugar (veja [Provedores de computadores](/self-hosting/computers)).

### “The API did not become ready”

**Causa:** Algo na pilha não conseguiu iniciar em três minutos. Os suspeitos de sempre: o serviço `migrate`, o Supabase Auth ou a API travando por causa de uma configuração errada.

**Solução:**

1. Veja quais serviços estão fora do ar: `casama selfhost status`.
2. Leia os logs deles: `casama selfhost logs migrate api auth`.
3. Se `api` registrar `Invalid environment: <NAME>: ...`, corrija essa configuração no `.env` e rode `casama selfhost up`.
4. Se `migrate` registrar `Auth/Realtime schemas did not appear`, veja o próximo item.

### As migrações esperam e depois falham com “Auth/Realtime schemas did not appear”

**Causa:** O `migrate` espera até quatro minutos para que o Supabase Auth e o Realtime criem os schemas deles no banco de dados antes de aplicar as migrações do Casama. Se o Auth ou o Realtime continuar travando, os schemas nunca aparecem.

**Solução:** Leia `casama selfhost logs auth realtime` e corrija o que eles relatam (o próximo item cobre o caso mais comum). Depois rode `casama selfhost up`; o `migrate` roda de novo e aplica só as migrações que ainda não aplicou (registradas em `public.casama_migrations`).

### O Supabase Auth não inicia

**Sintoma:** O `auth` reinicia sem parar; o login falha com um erro de gateway.

**Causa:** Normalmente uma destas:

- `SIGNUP_HOOK_URI` é um endereço `http://` simples. O Supabase Auth só aceita URLs de hook `https://` (http simples só em localhost e `host.docker.internal`) e se recusa a iniciar caso contrário, mesmo com o hook desativado.
- `SAML_PRIVATE_KEY` está no formato PKCS#8. O Auth precisa de PKCS#1. Os instaladores anteriores a novembro de 2026 escreviam PKCS#8.

**Solução:** Rode `./install.sh` de novo: ele converte a chave SAML e não mexe no resto do `.env`. Defina `SIGNUP_HOOK_URI` como vazio (o instalador o preenche) ou como `https://<your domain>/hooks/auth/before-user-created`. Depois rode `casama selfhost up`.

### Rodei o instalador de novo com `--domain`, mas o endereço não mudou

**Causa:** Quando o `.env` existe, o instalador o mantém. `--domain`, `--local` e `--http-port` só valem na primeira execução.

**Solução:** Edite você mesmo as configurações de endereço no `.env`. Veja [Núcleo e URLs](/self-hosting/configuration#core-and-urls).

### O Caddy não consegue obter um certificado

**Sintoma:** O navegador mostra um erro de TLS; `casama selfhost logs caddy` mostra erros de ACME.

**Causa:** O domínio ainda não aponta para o servidor, ou as portas 80 e 443 não estão acessíveis pela internet.

**Solução:** Confira o registro DNS (`dig +short casama.example.com`) e o seu firewall e depois rode `docker compose --env-file .env --env-file images.env restart caddy`. Atrás de outro proxy que encerra o TLS, defina `CASAMA_SITE=:80` (veja [Atrás de outro proxy](/self-hosting/configuration#behind-another-proxy)).

## Verificações de saúde

### A página raiz diz “Casama is running”, mas o app não consegue entrar

**Causa:** Esse aviso significa que o Caddy está no ar, mas o app web não está instalado; ele só responde na página raiz. Os outros caminhos mostram o status real.

**Solução:** Verifique a API diretamente:

```sh
curl -i https://casama.example.com/readyz
```

`200` com `"status":"ok"` significa que a API e o banco de dados estão bem. Um `503` com `"degraded"` significa que a API não consegue acessar o banco de dados: confira `casama selfhost logs db api`. Um `502` com “Casama isn't ready yet” significa que o Caddy não consegue acessar esse serviço.

## Login e e-mail

### Os e-mails de confirmação e de login nunca chegam

**Causa:** O Supabase Auth só envia e-mails por SMTP, e um servidor novo não tem nenhum. As contas novas são confirmadas automaticamente (`EMAIL_AUTOCONFIRM=true`), então as senhas funcionam, mas os links de login, os códigos e as redefinições de senha por e-mail não.

**Solução:** Defina `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` e `SMTP_ADMIN_EMAIL` (veja [E-mail](/self-hosting/configuration#email)) e depois rode `casama selfhost up`. Verifique problemas de entrega em `casama selfhost logs auth`.

### Os links dos e-mails abrem uma página que não existe

**Causa:** Arquivos compose antigos montavam os links do Auth como `<address>/verify`, mas o Auth é servido em `/auth/v1`. Ou os links caem no endereço da API quando você esperava o seu app web.

**Solução:** Atualize: o arquivo compose incluído agora manda os links para `<address>/auth/v1/verify`. Para levar as pessoas ao seu app web depois que abrirem um link, defina `AUTH_SITE_URL` como o endereço dele (veja [E-mail](/self-hosting/configuration#email)) e depois rode `casama selfhost up`.

### Os convites mostram um código em vez de enviar um e-mail

**Causa:** Nem o SMTP (`SMTP_HOST`) nem o Resend (`RESEND_API_KEY`) está definido, então o Casama não consegue enviar e-mails.

**Solução:** Compartilhe o código com a pessoa, ou defina as configurações de SMTP (ou `RESEND_API_KEY`) e `EMAIL_FROM` e depois reinicie.

### Todo cadastro é recusado com “limited to approved email addresses”

**Causa:** `SIGNUP_ALLOWED_EMAILS` não inclui esse e-mail nem o domínio dele. Se ninguém consegue se cadastrar, `AUTH_HOOK_SECRET` está faltando ou é diferente entre o Auth e a API; sem um segredo válido, uma lista de permissão recusa todo mundo.

**Solução:** Confira a lista e se `SIGNUP_HOOK_ENABLED=true` e `AUTH_HOOK_SECRET=v1,whsec_...` estão definidos e depois rode `casama selfhost up`.

### Ninguém tem o console de admin

**Causa:** O dono da instância é a primeira conta, a menos que `INSTANCE_ADMIN_EMAILS` esteja definido. Se estiver, só esses e-mails são donos.

**Solução:** Defina `INSTANCE_ADMIN_EMAILS=you@example.com` e rode `casama selfhost up`.

## O app não consegue acessar o servidor

### “Não foi possível conectar” no app ou na CLI

**Causa:** O app ou a CLI aponta para o endereço errado, ou o servidor não está acessível a partir desse dispositivo. Servidores `--local` só respondem na máquina em que rodam; instale com `--lan` para acessar um a partir de outros dispositivos da sua rede (veja [Acessar pela sua rede local](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Solução:**

1. No app, toque em **Mais opções** → o chip **Servidor** (ou **Usar outro servidor**) e confira o endereço, incluindo o `https://`.
2. Na CLI, confira `casama config` e defina-o com `casama config --api-url <address>`.
3. No dispositivo, abra `<address>/healthz` em um navegador. Ele deve retornar `{"status":"ok"}`.

### O app web em outro domínio recebe erros de CORS

**Causa:** Em produção, a API só permite chamadas do navegador vindas do endereço público dela e das origens em `CORS_ORIGINS`.

**Solução:** Adicione a origem do app web, por exemplo `CORS_ORIGINS=https://app.example.com`, e depois rode `casama selfhost up`. Os apps nativos e a CLI não precisam disso.

### Os links para as páginas dos bots apontam para `localhost:8790`

**Causa:** As Pages são servidas a partir da própria origem, e `CASAMA_PAGES_URL` usa `http://localhost:8790` por padrão.

**Solução:** Dê às Pages um domínio próprio com `CASAMA_PAGES_SITE` e `CASAMA_PAGES_URL` (veja [Núcleo e URLs](/self-hosting/configuration#core-and-urls)).

### Conexões OAuth, MCP hospedado ou chamadas entre agentes retornam 502 ou o app web

**Causa:** O Caddy só encaminha para a API os caminhos do matcher `@api` do `Caddyfile` na sua pasta de instalação; todo o resto vai para o app web. Caddyfiles antigos deixavam de fora alguns de `/oauth/*` (o destino de redirecionamento das conexões de apps), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` e `/telephony/*`.

**Solução:** Atualize (`casama selfhost update`), ou adicione você mesmo os caminhos que faltam ao matcher `@api`, por exemplo `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Depois reinicie o Caddy: `docker compose --env-file .env --env-file images.env restart caddy`.

### Requisições sem login recebem “rate_limited” atrás de um túnel

**Causa:** Atrás de um túnel na mesma máquina (o Cloudflare Tunnel, por exemplo), toda requisição chega ao Caddy pelo endereço do túnel, então todos os chamadores sem login compartilham um único limite de taxa.

**Solução:** Defina `TRUSTED_CLIENT_IP_HEADER` como o cabeçalho que traz o endereço real de quem chama (`cf-connecting-ip` para o Cloudflare) e depois rode `casama selfhost up`.

## Computadores

### Os bots dizem que não têm computador

**Causa:** A API ou o worker não consegue acessar o supervisor, ou ele não está configurado. O console de admin mostra “Sandbox supervisor: Not configured” ou que ele não está saudável.

**Solução:** Confira `casama selfhost logs supervisor`. O supervisor se recusa a iniciar sem `SUPERVISOR_TOKEN` (16+ caracteres), `COMPUTER_TOKEN_SECRET` e `EGRESS_CONTROL_TOKEN`; rode `./install.sh` de novo para adicionar as configurações geradas que faltam. Se ele registrar `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`, adicione as configurações desse provedor ou remova `DEFAULT_PROVIDER`.

### Um computador não consegue iniciar

**Causa:** As mais comuns:

- A imagem do computador está faltando. A instalação baixa a imagem headless; a imagem de desktop só com `--with-desktop`.
- `SANDBOX_RUNTIME=runsc` está definido, mas o gVisor não está instalado ou registrado no Docker.
- O host está sem memória ou sem disco.

**Solução:**

1. Confira as imagens: `docker images | grep computer-`. Baixe a de desktop com `./install.sh --with-desktop`.
2. Confira `docker info | grep -i runsc`. Se ele não aparecer, defina `SANDBOX_RUNTIME=` (vazio) e rode `casama selfhost up`, ou instale o gVisor.
3. Confira `free -h` e `df -h`, e os logs do supervisor.

### “The computer could not be reached”

**Causa:** A API responde `503` com `computer_unavailable` quando não consegue acessar um computador, por exemplo enquanto ele está parando, reiniciando ou sendo retomado, ou quando o supervisor está fora do ar. Um computador pessoal cujo app de desktop não está conectado responde `409` com `device_offline`.

**Solução:** Espere um instante e tente de novo. Se continuar acontecendo, confira `casama selfhost logs supervisor` e `docker ps --filter name=casama-c-`.

### Um computador não consegue acessar um site

**Causa:** O proxy de saída bloqueia endereços privados, de loopback, link-local, CGNAT e reservados, além de qualquer coisa em `EGRESS_BLOCKED_CIDRS`. Tráfego que não é HTTP (SSH, por exemplo) não tem rota de saída.

**Solução:** Confira `casama selfhost logs egress`, que registra cada conexão recusada. Os serviços da sua rede local não são acessíveis pelos computadores, de propósito; `OUTBOUND_ALLOW_CIDRS` só vale para a API e o worker.

### Os bots não conseguem acessar o Ollama ou outro serviço da minha rede

**Causa:** As chamadas de saída do servidor bloqueiam endereços privados, a menos que você os permita. No Linux, `host.docker.internal` não resolve dentro dos contêineres por padrão.

**Solução:** Defina `OUTBOUND_ALLOW_CIDRS` como a rede (por exemplo `192.168.1.0/24`), rode `casama selfhost up` e use o endereço do host na rede local na URL base da credencial.

### Os servidores dos plugins não iniciam no computador

**Sintoma:** Instalar um plugin com servidores locais (stdio) falha, ou as ferramentas dele nunca aparecem.

**Causa:** Os servidores dos plugins rodam dentro do computador do bot, iniciados pelo `computerd`. Um computador que ainda está com uma imagem de antes da sua atualização tem um `computerd` antigo que não consegue rodá-los. Templates e snapshots hospedados criados a partir de imagens antigas têm o mesmo problema.

**Solução:** Rode `casama selfhost update` para que as imagens dos computadores correspondam ao seu servidor e depois deixe o computador ser suspenso e retomado, ou reinicie-o pelo app. Para provedores hospedados, recrie seus templates ou snapshots a partir das imagens novas.

### Muitos contêineres de computadores antigos continuam rodando

**Causa:** O supervisor cria os computadores fora do Compose, então `casama selfhost down` não os para. O worker para os computadores ociosos depois de 5 minutos, mas só enquanto está rodando.

**Solução:** Inicie a pilha de novo com `casama selfhost up`. Para vê-los: `docker ps --filter name=casama-c-`.

## Visualização ao vivo

### A visualização ao vivo fica em “conectando”

**Causa:** Os espectadores só chegam à tela do computador pelo relay TURN na porta 3478. Normalmente ela está bloqueada por um firewall, ou `TURN_PUBLIC_HOST` indica um host que os espectadores não conseguem acessar (por exemplo `localhost` em um servidor).

**Solução:**

1. Abra a 3478, UDP e TCP, no firewall do servidor e em qualquer grupo de segurança da nuvem.
2. Confira se o `TURN_PUBLIC_HOST` do `.env` resolve para o servidor a partir do dispositivo de quem assiste.
3. Confira a linha “Live view relay” do console de admin e `casama selfhost logs turn`.
4. Confirme que o computador usa a imagem de desktop.

Redes que bloqueiam tanto o UDP quanto a porta 3478 não conseguem usar a visualização ao vivo: o relay incluído não oferece TLS na 5349. Para provedores hospedados, o relay precisa estar acessível pela internet.

### Longe de casa, a visualização ao vivo mostra capturas de tela

**Causa:** O servidor está no seu próprio computador e você o acessou pelo endereço do Casama Link. O relay do servidor fica atrás do seu roteador, então o vídeo ao vivo longe de casa passa por um relay no Casama Cloud, que vem com o plano Plus ou superior. Sem ele, você vê a tela mais ou menos uma vez por segundo.

**Solução:**

1. Rode `casama selfhost remote status` ou abra **Configurações → Casama Link**. Ele diz se a visualização ao vivo longe do computador está incluída.
2. Se estiver incluída e você ainda vir capturas de tela, reinicie a pilha uma vez (`casama selfhost up`), para que o contêiner `turn` comece a encaminhar para o relay, e procure “forwarding port 3479” em `casama selfhost logs turn`.
3. O computador de um bot que já estava transmitindo é reiniciado com o relay na primeira vez que alguém assiste de longe. Feche a visualização ao vivo e abra de novo.

## Acesso remoto (Casama Link)

Comece com:

```sh
casama selfhost remote status
```

Ele verifica o caminho que a requisição de um celular percorre, da ponta mais distante para trás: o registro do seu servidor no Casama Cloud, o `connector` no seu computador e o endereço como o mundo lá fora o vê. A tela do Casama Link no app mostra o mesmo, com **Verificar novamente**.

### “Crie sua conta neste servidor primeiro”

**Causa:** O acesso remoto fecha os cadastros, e, enquanto não existir uma conta, a primeira pessoa a se cadastrar vira dona do servidor.

**Solução:** Abra o app no computador, cadastre-se no seu servidor e depois ative o acesso remoto.

### “The server isn't running”

**Causa:** O `remote on` verifica primeiro as contas do servidor no banco de dados dele, e a pilha está parada.

**Solução:** `casama selfhost up` e depois tente de novo.

### “This server already has a public address”

**Causa:** O `CASAMA_PUBLIC_URL` do servidor é um endereço `https://` que não é esta máquina: um domínio, ou um túnel seu. Os endereços do Casama Link são para servidores sem um.

**Solução:** Nada a fazer para acessá-lo. Para notificações nos apps das lojas, rode `casama selfhost remote link`.

### “This Casama Cloud does not give out addresses”

**Causa:** O Casama Cloud ao qual o servidor se vincula (`CASAMA_CLOUD_URL`, `--cloud` ou `https://api.casama.ai`) não oferece os endereços do Casama Link.

**Solução:** Confira o endereço que você passou. Um Casama Cloud que você mesmo roda precisa das configurações `CASAMA_LINK_*` listadas em [Configurações que só o Casama Cloud usa](/self-hosting/configuration#settings-only-casama-cloud-uses).

### “This server's Casama Cloud key can't hold an address”

**Causa:** `CASAMA_CLOUD_KEY` é uma chave para computadores na nuvem e créditos, criada na tela Cobrança do Casama Cloud. Ela não tem o escopo `remote_access`.

**Solução:** Rode `casama selfhost remote on --relink` para obter uma chave vinculada. Isso substitui a chave antiga, então, para manter também os computadores na nuvem e os créditos, use uma única chave com os quatro escopos. Veja [Uma chave por servidor](/self-hosting/casama-link-cloud#_2-configure-your-server).

### “That code ran out before it was approved”

**Causa:** Um código de vínculo vale por 15 minutos.

**Solução:** Rode o comando de novo (ou escolha **Usar no celular** de novo) e aprove o código novo. Só um dono ou admin do espaço de trabalho do Casama Cloud pode aprová-lo.

### “Your plan connects 1 server”

**Causa:** O espaço de trabalho do Casama Cloud já tem tantos servidores vinculados quanto o plano permite.

**Solução:** Remova um servidor que você não usa mais nesse espaço de trabalho (**Configurações → Cobrança**, depois **Cobranças por servidor, servidores do Casama Link e chaves**, depois **Servidores vinculados**), ou vincule este a outro espaço de trabalho com `casama selfhost remote on --relink`.

### O connector não está conectado

**Sintoma:** “The address is set up, but this server's connector hasn't reached it yet”, ou o app diz “Esta rede bloqueia a conexão.”

**Causa:** O contêiner `connector` se conecta à Cloudflare pela porta de saída 7844, TCP e UDP. Uma VPN, uma rede corporativa ou um firewall rígido costuma bloqueá-la.

**Solução:**

1. `casama selfhost logs connector` mostra o que ele tentou.
2. Desative a VPN, ou libere a saída na porta 7844, e espere um minuto.
3. Se os logs disserem que ele está esperando o segredo do túnel, procure linhas `casama link:` em `casama selfhost logs api`. A API busca o segredo no Casama Cloud ao iniciar e dá sinal a cada hora.

### “The connector isn't running”

**Causa:** O contêiner `connector` não está lá, normalmente porque a pilha foi iniciada sem o perfil `link`.

**Solução:** Inicie-o com `casama selfhost up` (que adiciona o perfil enquanto o acesso remoto estiver ativado), ou rode `./install.sh` de novo. Com o Compose puro, adicione `--profile link`.

### O connector está conectado, mas o endereço não responde

**Causa:** Um endereço novo pode levar um minuto. Depois disso, normalmente é o Caddy ou a API que não está rodando.

**Solução:** `casama selfhost status` e depois `casama selfhost logs caddy api`.

### “This server's address changed”

**Causa:** O Casama Cloud deu ao servidor um endereço diferente do que está no `.env` dele. O servidor não roda o túnel para um endereço que os links de login e os webhooks dele não usam.

**Solução:** Rode `casama selfhost remote on` de novo, para que a pilha seja configurada com o novo endereço.

### O celular diz “Seu servidor está offline” ou “Não foi possível alcançar seu servidor Casama”

**Causa:** “Seu servidor está offline” significa que a Cloudflare respondeu, mas o computador por trás do endereço não: ele está em repouso, desligado ou sem internet, ou a pilha está parada. “Não foi possível alcançar seu servidor Casama” significa que nada respondeu, muitas vezes porque o próprio celular está offline.

**Solução:** Tire o computador do repouso e confira `casama selfhost status`. O app verifica de novo a cada 10 segundos e se reconecta sozinho. No Mac, ative **Manter este Mac ativo enquanto estiver na tomada** na tela do Casama Link.

### O app no computador me desconectou depois que ativei o acesso remoto

**Causa:** O app no próprio computador do servidor deve continuar usando o endereço local. Para isso, é preciso ter `CASAMA_LOCAL_URL` no `.env`, que `casama selfhost remote on` define.

**Solução:** Confira se `CASAMA_LOCAL_URL` está definido (por exemplo `http://localhost:8080`) e se o servidor do app é esse endereço, não o público.

### As notificações não chegam no celular

**Causa:** Só servidores vinculados conseguem alcançar os apps das lojas, e só quando o servidor não tem uma chave do Firebase própria: um `FCM_SERVICE_ACCOUNT` de outro projeto Firebase não chega até eles. Um servidor cuja chave o Casama Cloud recusou para de enviar por ele até o servidor reiniciar.

**Solução:** Confira a tela do Casama Link: as notificações passam pelo Casama Cloud quando **Notificações privadas** aparece lá. Esvazie `FCM_SERVICE_ACCOUNT` se ele guardar uma chave de outro projeto, rode `casama selfhost up` e procure linhas `push relay` em `casama selfhost logs worker`.

### O acesso remoto foi desativado pelo Casama Cloud

**Causa:** O servidor foi removido do espaço de trabalho, a chave dele foi revogada, ou o endereço foi suspenso depois de uma denúncia.

**Solução:** `casama selfhost remote status` diz qual foi. Removido ou revogado: rode `casama selfhost remote on --relink`. Suspenso: escreva para `security@casama.ai`.

## Backups e restaurações

### “age is not installed”

**Solução:** Instale o age (`apt install age` ou `brew install age`) na máquina que roda o backup ou a restauração.

### “This backup is encrypted; pass --identity with your age key file”

**Solução:** Rode `casama selfhost restore <folder> --identity backup.key` com a chave privada que corresponde a um destinatário para o qual o backup foi criptografado. “age could not decrypt ... (wrong identity?)” significa que a chave não corresponde.

### O `pg_restore` mostra muitos avisos durante uma restauração

**Causa:** O Supabase é dono de alguns objetos do banco de dados que o `pg_restore --clean` não consegue remover nem recriar.

**Solução:** Nenhuma: os dados são restaurados. Confira entrando depois que a pilha voltar.

### Depois de restaurar em uma máquina nova, o login ou o conteúdo criptografado falha

**Causa:** O `restore` não restaura o `.env`. Uma instalação nova gerou chaves novas, então os tokens, o segredo JWT ou a `CONTENT_ENCRYPTION_KEY` não correspondem mais aos dados.

**Solução:** Coloque o arquivo `env` do backup como `.env`, rode `./install.sh` (ele mantém esse arquivo) e depois restaure de novo. Veja [Restauração](/self-hosting/operations#restore).

### Os arquivos da Biblioteca sumiram depois de uma restauração

**Causa:** O `casama selfhost backup` não arquiva o volume `library`, e o `restore` não descompacta o `library.tar.gz` do contêiner de backup agendado.

**Solução:** Extraia você mesmo o `library.tar.gz` para o volume `library`, por exemplo com um contêiner avulso que o monte. Veja [Fazer backup do seu servidor](/self-hosting/operations#back-up-your-server).

### “No install.sh in ...”

**Causa:** Os comandos `casama selfhost` precisam da sua pasta de instalação. Eles procuram em `--dir`, depois em `CASAMA_SELFHOST_DIR` e depois no diretório atual.

**Solução:** Passe `--dir /path/to/casama` ou defina `CASAMA_SELFHOST_DIR`.

## Veja também

- [Auto-hospedagem](/self-hosting/)
- [Configuração](/self-hosting/configuration)
- [Operação](/self-hosting/operations)
- [Provedores de computadores](/self-hosting/computers)
- [Perguntas frequentes](/faq)
