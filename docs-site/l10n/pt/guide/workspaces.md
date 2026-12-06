# Espaços de trabalho e equipes

Um espaço de trabalho guarda seus bots, os computadores deles, a memória, as conexões, os segredos, a cobrança e as pessoas com quem você trabalha. Use espaços de trabalho separados para manter as coisas apartadas, como trabalho e casa, ou um por equipe. Nada é compartilhado entre espaços de trabalho.

## Criar e alternar espaços de trabalho

Seu primeiro espaço de trabalho é criado para você na primeira vez que você entra, com o seu nome (por exemplo, “Espaço de Ana”). Se depois você mudar seu nome em **Configurações → Sobre você**, um espaço de trabalho que ainda tem o nome dado pelo Casama é renomeado para combinar. Um nome que você mesmo escolheu nunca é alterado.

O seletor de espaços de trabalho fica no topo da barra lateral em telas grandes, na barra de navegação em telas médias e no cabeçalho nos celulares. Um ponto nele indica que outro espaço de trabalho tem aprovações pendentes ou notificações não lidas.

Para criar um:

1. Abra o seletor de espaços de trabalho.
2. Toque em **Novo espaço de trabalho**.
3. Digite um **Nome do espaço de trabalho**, escolha um **Ícone** e uma **Cor** e confirme.

Você se torna o proprietário do espaço de trabalho. Para alternar, abra o seletor e escolha um espaço de trabalho. O app lembra sua escolha em cada dispositivo.

Pela CLI:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Para renomear um espaço de trabalho ou mudar a aparência dele, um proprietário ou admin abre **Configurações → Configurações do espaço de trabalho**.

## Funções

Cada membro tem uma função: **Proprietário**, **Admin** ou **Membro**. Cada função pode fazer tudo o que a função abaixo dela pode.

| Função | O que pode fazer |
| --- | --- |
| **Membro** | Criar bots e gerenciar os que criou; usar os bots da equipe; responder às aprovações dos bots que pode usar; ver o uso e o plano; gerenciar o próprio horário de silêncio, o login em duas etapas e os próprios dados |
| **Admin** | Convidar pessoas (por link, código ou e-mail) como membros ou admins; aprovar pedidos para entrar; abrir o espaço de trabalho para o domínio de e-mail delas; renomear o espaço de trabalho e mudar a aparência dele; gerenciar todos os bots da equipe; adicionar regras de ação do espaço de trabalho; definir por quanto tempo o histórico de execuções é mantido; exigir login em duas etapas; gerenciar configurações do espaço de trabalho, como bots conversando entre si, ligações telefônicas, onde segredos e memória ficam guardados, conexões com apps de IA e arquivos do espaço de trabalho; comprar planos e créditos e criar chaves do Casama Link no Casama Cloud |
| **Proprietário** | Tudo o que está acima, mais ativar a criptografia e configurar pagamentos |

Em um servidor [auto-hospedado](/self-hosting/), uma licença Personal tem um único membro. Convidar uma segunda pessoa e compartilhar um espaço de trabalho exigem uma [licença empresarial](/self-hosting/licenses).

Um espaço de trabalho sempre tem pelo menos um proprietário. Só um proprietário pode tornar outra pessoa proprietária, e ainda não há uma tela para isso (veja [Limites](#limits)). Bots privados ficam visíveis só para quem os criou e para as pessoas com quem são compartilhados. Veja [Compartilhamento](/guide/sharing).

## Convidar pessoas

Proprietários e admins convidam pessoas em **Configurações → Pessoas**. O seletor de espaços de trabalho tem um atalho, **Convidar pessoas**. Membros também podem abrir **Pessoas** para ver quem está no espaço de trabalho.

### O link de convite

Todo espaço de trabalho tem um link de convite permanente. Qualquer pessoa que o abrir pode entrar como membro.

1. Abra **Configurações → Pessoas**.
2. Em **Link de convite**, toque em **Copiar link** ou **Compartilhar**. Para convidar alguém que está no mesmo lugar, ou para passar do computador para o celular, toque em **Código QR** e deixe a pessoa escanear.

O link continua o mesmo, então você pode copiá-lo de novo sempre que precisar. Para que ele pare de funcionar, toque em **Redefinir link**. O link antigo para na hora e você recebe um novo; quem já entrou continua no espaço de trabalho.

Ative **Perguntar antes de alguém entrar** para que o link possa ser publicado com segurança em um lugar semipúblico. Quem usar o link passa a pedir para entrar, e o pedido fica esperando em **Aguardando aprovação**, onde um proprietário ou admin toca em **Aprovar** ou **Recusar**. Os admins recebem uma notificação para cada pedido.

### Um código de convite

Para ler em voz alta em uma chamada ou digitar em outro dispositivo, toque em **Obter código**. Você recebe um código curto, como `7F3Q-9XWD`. Ele vale por 48 horas e não é exigente quanto à digitação: letras minúsculas, espaços ou a letra O no lugar de um zero funcionam. Os códigos deixam de fora letras parecidas entre si.

### Por e-mail

1. Em **Convidar por e-mail**, cole um ou mais endereços, separados por vírgulas ou quebras de linha.
2. Ative **Convidar como admins** se as pessoas devem ser admins.
3. Toque em **Enviar convite** (ou **Enviar 3 convites**).

O que acontece em seguida depende de o servidor conseguir enviar e-mails:

- **Com e-mail configurado**, cada pessoa recebe um e-mail com um link. Ele vale por 7 dias, só para o endereço para o qual foi enviado.
- **Sem e-mail**, o app lista cada pessoa com o link dela. Copie e envie você mesmo.

Os convites que ainda não foram aceitos ficam em **Convites ainda não aceitos**. Abra o menu ao lado de um deles para **Enviar novamente** (um novo link, válido por mais 7 dias) ou **Cancelar convite**.

Pela CLI:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Entrar por domínio de e-mail

Se você entrou com um e-mail de trabalho verificado, ative **Qualquer pessoa com um e-mail @example.com verificado pode entrar** em **Entrar por domínio de e-mail**. Pessoas com um endereço verificado nesse domínio passam a ver o espaço de trabalho sem convite: quem é novo recebe a oferta antes de o primeiro espaço de trabalho ser criado, e todos os outros o encontram em **Espaços de trabalho disponíveis** no seletor de espaços de trabalho. Os admins recebem uma notificação quando alguém entra dessa forma.

Você só pode abrir um espaço de trabalho para o seu próprio domínio, e nunca para domínios compartilhados como gmail.com ou outlook.com.

### Links personalizados

Em **Links personalizados**, crie um link com a própria **Função** (**Membro** ou **Admin**), **Expira** (1, 7 ou 30 dias, ou **Nunca**) e **Usos** (1, 5, 25 ou **Ilimitado**). Copie ou compartilhe na hora: por segurança, um link personalizado não é mostrado de novo. A lista mostra cada link e código com a função, os usos e se está **Revogado**; toque em **Revogar** para desativar um.

### Entrando

Abra o link. O Casama mostra o espaço de trabalho primeiro: o nome, quem convidou você, quantos membros ele tem e a função que você teria. Toque em **Entrar** (ou **Pedir para entrar**, quando um admin aprova as pessoas novas). Depois de entrar, você chega a uma página de boas-vindas com os bots do espaço de trabalho.

- **Ainda não entrou na conta:** toque em **Entrar para participar**. O Casama lembra o convite e o mostra de novo depois que você entrar, mesmo que o app tenha sido reiniciado.
- **Recebeu um código ou um link em uma mensagem:** abra o seletor de espaços de trabalho, toque em **Entrar com link ou código** e cole ou digite. Nos celulares, você também pode escanear o código QR. No Android e no desktop, um link que você copiou é preenchido sozinho.
- **O link é de outro servidor:** o app oferece a troca para ele.

A pessoa que criou o convite recebe uma notificação quando você entra.

**Abrir links no app.** Quando o app está instalado, um link de convite o abre diretamente, desde que o servidor publique os arquivos de link do app (veja [Configuração](/self-hosting/configuration)). Caso contrário, o link abre uma página no navegador com **Abrir no Casama**. Em um servidor auto-hospedado sem o app web, essa página vem da API.

## Exigir login em duas etapas para admins

Proprietários e admins podem exigir login em duas etapas de todos que têm poderes de admin no espaço de trabalho.

1. Configure primeiro o login em duas etapas para você. Veja [Privacidade e segurança](/guide/privacy#two-step-sign-in).
2. Abra **Configurações → Login em duas etapas**.
3. Em **Espaço de trabalho**, ative **Exigir login em duas etapas para proprietários e admins**.

Você só pode ativar isso em uma sessão em que entrou com o seu código, para não se trancar do lado de fora. Depois de ativado:

- Proprietários e admins que não entraram com um código ficam só com acesso de membro. As configurações pedem que configurem o login em duas etapas ou entrem de novo com o código.
- Os membros não são afetados.

## Exigir o bloqueio do app

Proprietários e admins podem exigir o [bloqueio do app](/guide/privacy#app-lock) em todos os dispositivos que abrem o Casama com o espaço de trabalho.

1. Primeiro, ative o bloqueio do app no seu próprio dispositivo.
2. Abra **Configurações → Bloqueio do app**.
3. Em **Espaço de trabalho**, ative **Exigir o bloqueio do app**.

Depois de ativado, um membro cujo dispositivo não tem o bloqueio ativado vê **Ative o bloqueio do app** antes de qualquer outra coisa e não pode desativar o bloqueio enquanto estiver no espaço de trabalho. Membros na web precisam de uma chave de acesso, então um servidor sem chaves de acesso não pode ser usado pelo navegador enquanto a exigência estiver ativa.

A exigência é verificada pelo app. Ela mantém bloqueados os dispositivos do próprio membro; não consegue impedir alguém que use a API ou um app mais antigo.

## Login único empresarial (SAML)

O login único SAML é um recurso empresarial. Ele exige uma licença que o inclua (uma licença empresarial anual; na auto-hospedagem, a chave vai em `CASAMA_LICENSE_KEY` ou no app) e, na auto-hospedagem, `SUPABASE_SERVICE_ROLE_KEY` com o SAML ativado no serviço de autenticação. Sem uma chave válida, os endpoints empresariais respondem `402 license_required`; o resto do Casama funciona normalmente.

Proprietários e admins configuram isso pela API:

1. Obtenha um registro de verificação para cada domínio de e-mail: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Adicione o registro TXT retornado (`casama-verification=...`) ao DNS desse domínio.
3. Registre seu provedor de identidade com a URL dos metadados (ou o XML) e os seus domínios:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. As pessoas entram tocando em **Continuar com SSO** na tela de login e digitando o e-mail de trabalho. O Casama as envia ao seu provedor de identidade.

`GET /v1/orgs/{id}/sso` mostra a configuração, e `DELETE` a remove. Um domínio pode pertencer ao SSO de um único espaço de trabalho.

Com a mesma licença, proprietários e admins também podem baixar o log de auditoria do espaço de trabalho em CSV ou JSON (`GET /v1/orgs/{id}/audit-log/export`, com `from`, `to` e `format=json` opcionais; os últimos 90 dias, por padrão).

## O console de administração

Em um servidor auto-hospedado, o proprietário da instância tem um console de administração para o servidor inteiro. O proprietário da instância é qualquer pessoa listada em `INSTANCE_ADMIN_EMAILS` ou, quando isso não está definido, a primeira pessoa a se cadastrar.

Abra **Configurações → Admin console**. O console se bloqueia sozinho depois de um curto período sem uso (mostrado no chip de contagem regressiva) e se desbloqueia com um método de cada vez: o bloqueio de tela do seu dispositivo (incluindo Face ID, impressão digital ou Touch ID / senha do Mac em builds assinadas do Mac), chave de acesso, PIN, senha ou código por e-mail.

As seções ficam agrupadas em **Money**, **People** e **System** (uma lista lateral com selos de atenção em telas largas, ou uma tela inicial de visão geral nos celulares; pressione **Cmd+K** / **Ctrl+K** para ir direto a uma seção):

| Grupo | Seções e o que você pode fazer |
| --- | --- |
| **Overview** | Totais como bots, **Computers running** e **Personal computers online**; itens que precisam de atenção; controles de contas inativas; capacidade do servidor; a versão do Casama e avisos de atualização |
| **Growth** | Cadastros e pessoas ativas por dia, execuções de bots por tipo com as falhas, primeiros passos de pessoas novas (criou um bot, enviou uma mensagem, obteve um resultado útil, voltou), grupos semanais de quem volta, assinantes pagantes e receita mensal pelo preço de tabela, por que as execuções falharam e a velocidade de resposta, em 7, 30 ou 90 dias. Contas marcadas como **Count as team** em **Users** (e os proprietários do servidor) ficam de fora |
| **Money** | **Pricing** (nomes de planos, preços, limites, produtos das lojas, pacotes de créditos e padrões da tela de planos), **Costs** (gastos por serviço, chave, app, modelo e espaço de trabalho, com exportação em CSV), **Vendors** (saldos, cotas e datas de renovação dos provedores), **Resets** ([recargas guardadas](/guide/saved-resets)), **Free plans** (cortesias e códigos de presente) e **Domains** (pedidos e renovações de domínios) |
| **People** | **Users** (contas, espaços de trabalho, último login, estado de inatividade, **Keep** e **Count as team**), **Workspaces** (membros, bots, **Edit quotas**, **Suspend** / **Lift suspension**), **Waitlist** (fila e convites), **Support** (tickets abertos), **Reports** (denúncias de conteúdo) e **Abuse** (atividade suspeita) |
| **System** | **Services** (status dos serviços opcionais, **App settings** para versões mínimas, manutenção, comunicados, flags de recursos e links, **Email words** para os textos de boas-vindas e do resumo por e-mail, e limites de chamadas) |

Os avisos de atualização só aparecem quando o servidor define `UPDATE_CHECK_URL`; caso contrário, o servidor nunca procura atualizações.

### O bot de administração

O proprietário da instância pode deixar um dos próprios bots ajudar a administrar o servidor por um chat: consultar contas e a lista de espera, deixar pessoas entrarem, banir e desbanir contas, suspender ou reativar espaços de trabalho, gerenciar [recargas guardadas](./saved-resets.md) e dar planos gratuitos. O bot só propõe; **toda mudança espera a aprovação do proprietário no app**, não importa o que digam a autonomia do bot, o acesso total ou as regras de ação.

Ele só funciona quando todas estas condições são verdadeiras:

- `INSTANCE_ADMIN_EMAILS` está definido (a alternativa da “primeira pessoa a se cadastrar” não conta) e o e-mail do proprietário está confirmado;
- o proprietário ativou o recurso para aquele bot (`PUT /v1/admin/admin-bot` com `{"enabled": true, "bot_id": "..."}`, ou `scripts/admin-bot.sh on BOT_ID`);
- todos no espaço de trabalho do bot são proprietários da instância;
- é o chat individual do próprio proprietário com o bot no app do Casama: não uma rotina, um aviso, um chat em grupo, uma chamada ou um app de chat como Telegram ou Slack.

As aprovações de administração não podem ser respondidas por um relógio, um widget, uma notificação, um app de chat ou um cliente MCP, e não podem ser “sempre permitidas”. Cada ação verifica a aprovação de novo quando roda, com no máximo 25 pessoas por ação e 60 ações por hora. Toda ação fica no log de auditoria como `admin_bot.<action>`.

Um banimento impede o login, encerra as sessões da pessoa e suspende os espaços de trabalho dos quais só ela é proprietária. Os espaços de trabalho que ela compartilha continuam funcionando para todos os outros. Desbanir remove o banimento e essas suspensões.

Para as recargas guardadas, o bot pode, sem perguntar, mostrar se elas estão ativadas e cada campanha com as contagens, as recargas e o histórico de um espaço de trabalho, o log e uma prévia de quem uma distribuição alcançaria e quanto poderia custar. Cada mudança mostra antes um cartão de aprovação: ativar ou desativar as recargas guardadas e os limites delas, criar uma campanha (sempre com um orçamento total), editar, agendar, pausar, retomar, cancelar ou excluir uma, dar uma recarga a um espaço de trabalho, e retirar ou desfazer uma recarga. Elas seguem as mesmas regras de Admin → Resets, e o log de recargas guardadas mostra o nome do proprietário que aprovou.

Para os planos gratuitos (Casama Cloud), o bot pode, sem perguntar, listar a chave de ativação, os planos gratuitos em vigor e os códigos de presente. Dar um plano, estender um, encerrar um, criar um código de presente e desativar ou reativar um mostram antes um cartão de aprovação. Um novo código de presente aparece uma única vez, no resultado dentro do chat do próprio proprietário.

## Limitar quem pode se cadastrar

Em um servidor auto-hospedado, você pode fechar os cadastros ou permitir só certas pessoas:

- `DISABLE_SIGNUP=true` torna o servidor apenas para convidados assim que as primeiras contas existirem.
- `SIGNUP_ALLOWED_EMAILS` permite só os e-mails ou domínios listados (por exemplo, `ana@example.com,@example.com`). Isso vale para todos os métodos de login, incluindo o Google. É preciso que o hook de cadastro esteja configurado; sem ele, os cadastros são recusados em vez de ficarem abertos a todos.

Veja [Configuração](/self-hosting/configuration).

## Limites

- **Pessoas** lista os membros, mas mudar a função de alguém, remover um membro ou sair de um espaço de trabalho ainda não está disponível no app nem na CLI.
- Entrar por domínio de e-mail exige um endereço de e-mail verificado e aceita apenas membros.
- Convites errados ficam limitados a 10 tentativas em 10 minutos por pessoa (ou por endereço, sem login).
- No Casama Cloud, as vagas do plano limitam quantas pessoas um espaço de trabalho pode ter. Grátis e Plus têm uma vaga, a do proprietário; Pro e Max podem comprar mais. Veja [Uso, orçamentos e planos](/guide/usage#plans).
- No Casama Cloud, uma pessoa pode ser proprietária de até cinco espaços de trabalho.
- Entrar com SSO não adiciona ninguém a um espaço de trabalho. Convide as pessoas normalmente.
- A configuração do SSO e a exportação do log de auditoria não têm telas no app; use a API.

## Relacionados

- [Privacidade e segurança](/guide/privacy)
- [Compartilhamento](/guide/sharing)
- [Uso, orçamentos e planos](/guide/usage)
- [Configuração da auto-hospedagem](/self-hosting/configuration)
- [API](/develop/api)
