# Privacidade e segurança

Seus chats, memórias e arquivos pertencem a você. Esta página explica como exportar seus dados, excluir sua conta, controlar por quanto tempo o histórico de execuções fica guardado, criptografar o conteúdo do espaço de trabalho e proteger seu login. Ela também explica o que o Casama nunca envia a um modelo nem a nenhum outro lugar.

<ReelEmbed id="g7" />

## Cartões ao vivo

Os cartões ao vivo de tempo, preços, câmbio e outros pedem aos serviços públicos de dados só o que é consultado (um lugar arredondado para cerca de um quilômetro, um código de ação, uma moeda, uma palavra; para tarifas aéreas, os lugares, as datas e o número de viajantes; para uma encomenda, o código de rastreamento), nunca seu nome, sua conta ou seu chat. Um monitoramento de preço guarda a viagem e o último preço no servidor do Casama até terminar, e as verificações enviam só a viagem. Quando um cartão de tarifas avisa que os links são de afiliado, **Reservar** abre primeiro o link da rede de afiliados, então essa rede vê o toque antes de o site de reserva abrir. **Comparar no Aviasales** funciona do mesmo jeito: abre o link da rede de afiliados com a viagem (lugares, datas, viajantes e classe) e depois o Aviasales. Sua cidade natal para os cartões (**Configurações > Cartões**) é uma cidade, não um endereço. Veja [Cartões ao vivo](/guide/live-cards).

## Denunciar ou bloquear

Se a resposta de um bot for prejudicial, toque e segure (ou clique com o botão direito em um computador) e escolha **Denunciar resposta**. Você também pode denunciar um bot compartilhado com sua equipe pelo perfil dele, um item da galeria pela página dele e uma pessoa em **Configurações > Pessoas**. As denúncias vão para quem administra o servidor, que analisa cada uma e pode remover conteúdo ou suspender um espaço de trabalho.

Toque em uma pessoa em **Configurações > Pessoas** para **bloqueá-la**. Pessoas bloqueadas não podem convidar você para um espaço de trabalho, e denunciar uma pessoa também a bloqueia. Veja e desfaça bloqueios em **Configurações > Privacidade > Pessoas bloqueadas**.

## Exportar seus dados

1. Abra **Configurações** e, em **Login e segurança**, toque em **Privacidade**.
2. Em **Seus dados**, toque em **Exportar meus dados**.
3. Salve ou compartilhe o arquivo ZIP. O app mostra **Exportação pronta** com o tamanho.

Pela CLI:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

A exportação é gerada com as suas próprias permissões, então contém exatamente o que você pode ver. Ela traz `account.json`, `workspaces.json` e uma pasta por espaço de trabalho com arquivos JSON de bots, conversas, mensagens, anexos, execuções e seus eventos, aprovações, memórias, habilidades, rotinas, tickets, computadores, pontos de controle, conexões, uso, registros de cobrança, membros e o log de auditoria.

Ela nunca contém valores de segredos, chaves de modelo, hashes de token, tokens de push de dispositivos, vetores de memória ou áudio de voz. Segredos e chaves aparecem só pelo nome.

A exportação não inclui o que os bots criaram na [Biblioteca](/guide/library), como páginas, imagens e arquivos guardados. Abra ou baixe esses itens pela Biblioteca. Para guardar um chat, exporte-o separadamente em Markdown ou JSON (`GET /v1/conversations/{id}/export`).

## Excluir sua conta

1. Abra **Configurações → Privacidade**.
2. Em **Zona de perigo**, toque em **Excluir minha conta**.
3. Digite seu e-mail para confirmar.

Você sai da conta em todos os lugares ao mesmo tempo, seus dispositivos param de receber notificações push e o app mostra a data em que seus dados serão apagados. Pela CLI:

```sh
casama account delete --confirm ana@example.com
```

### O que é excluído

| O quê | Quando |
| --- | --- |
| Suas sessões, dispositivos de push e dados compartilhados de dispositivos | Na hora |
| Renovações de planos que você paga na web | Na hora (veja [Planos pagos](#paid-plans)) |
| Espaços de trabalho em que você é o único proprietário, com os bots, chats e computadores deles (inclusive snapshots dos computadores) | Depois do período de carência |
| Sua conta | Depois do período de carência |
| Sua participação em espaços de trabalho que têm outro proprietário | Depois do período de carência; o espaço de trabalho e os dados dele continuam |

O período de carência é definido pelo servidor com `ACCOUNT_DELETION_GRACE_DAYS` (de 0 a 30 dias, padrão 7). A tela de confirmação mostra a data exata.

::: warning
Um espaço de trabalho em que você é o único proprietário é excluído com a sua conta, mesmo que outras pessoas o usem. Ainda não há uma tela para tornar outra pessoa proprietária, então peça ajuda antes se o espaço de trabalho precisar continuar.
:::

### Planos pagos

- **Planos comprados na web são cancelados para você.** Isso vale para os espaços de trabalho de que só você é proprietário e para qualquer outro plano cobrado no seu endereço de e-mail. O plano não será renovado, e um teste grátis não vai virar uma cobrança. Pagamentos já feitos não são reembolsados. Um pagamento que ainda está falhando ou em espera é cancelado na hora.
- **Planos comprados na App Store ou no Google Play continuam sendo cobrados até você cancelá-los lá.** Só você pode cancelá-los. Ao excluir sua conta, você vê quais ainda serão renovados, com um link, e o e-mail de confirmação repete isso: [assinaturas da App Store](https://apps.apple.com/account/subscriptions) ou [assinaturas do Google Play](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Essa lista cobre os espaços de trabalho de que só você é proprietário, então, se você comprou um plano para um espaço de trabalho compartilhado, confira também sua loja.

Você recebe um e-mail confirmando a exclusão, com a data em que seus dados serão apagados.

## Imagens

As fotos de perfil e as imagens dos bots são recortadas no seu dispositivo. O servidor remove os metadados delas (a câmera, o lugar onde a foto foi tirada) antes de armazená-las e só as serve por um endereço que muda a cada nova imagem e só é passado a quem pode ver o perfil ou o bot. Um bot guarda as últimas cinco imagens e as cópias sem recorte das duas mais recentes (para **Recortar novamente**); elas são excluídas junto com o bot. Veja [Dê uma imagem ao seu bot](/guide/bots#give-your-bot-a-picture).

## Contas inativas

Um espaço de trabalho que ninguém usa há 30 dias entra em repouso: as rotinas, os monitoramentos, as sincronizações agendadas e as execuções disparadas por e-mail ficam pausados, e nada é excluído. Ele desperta quando um membro abre o Casama, alguém manda mensagem para o bot em um app de chat conectado ou a chave de API do espaço de trabalho é usada. As rotinas continuam a partir do próximo horário, sem execuções para compensar o atraso. Um e-mail para o endereço de um bot conta como uso quando vem dos remetentes permitidos do bot e o domínio do remetente o confirma, a mesma verificação que decide se o bot responde. Um e-mail do endereço da sua própria conta conta como você usando o Casama. E-mails de desconhecidos, ou não confirmados, nunca contam; enquanto o espaço de trabalho está em repouso, eles ficam guardados, mas não iniciam nada.

Duas etapas posteriores removem dados. Depois de 6 meses sem uso, os arquivos salvos dos computadores do espaço de trabalho são removidos (o computador continua e recomeça do zero). Depois de 12 meses sem a pessoa usar o Casama (24 meses se ela já tiver pago), a conta é removida pela exclusão de conta normal, seguida de um período de carência de 7 dias em que entrar na conta cancela a exclusão.

Em um servidor auto-hospedado, tudo fica **Off** por padrão. O proprietário da instância define cada etapa como **Off**, **Report** ou **On** em **Admin → Overview → Inactive accounts**. **Report** só conta o que aconteceria, e o cartão mostra os números. **Admin → Users** mostra o estado de cada conta e tem uma chave **Keep**. Uma etapa definida como **On** só age 14 dias depois que o proprietário toca em **Email everyone about the rule**. A tarefa roda todos os dias às 04:05 UTC.

Espaços de trabalho pagos, concessões ativas do plano Grátis, créditos comprados ainda válidos, contas que têm um domínio comprado pelo Casama, administradores da instância, contas marcadas com **Keep**, autores de itens da galeria e espaços de trabalho com uma denúncia de conteúdo em aberto nunca são afetados.

## Retenção do histórico de execuções

Toda execução guarda uma linha do tempo de eventos: chamadas de ferramentas, saídas e erros. Proprietários e administradores do espaço de trabalho escolhem por quanto tempo guardá-la.

1. Abra **Configurações → Privacidade**.
2. Em **Espaço de trabalho**, defina **Manter histórico de execuções por**: 30, 90, 180, 365 ou 730 dias.

O padrão é 180 dias. Os eventos de execução mais antigos são excluídos automaticamente todos os dias. Pela API, você pode definir qualquer valor de 7 a 3650 dias (`run_event_retention_days`).

Os e-mails para o [endereço de e-mail](/guide/bot-email) de um bot são armazenados como conteúdo de chat: protegidos do mesmo jeito, excluídos com o espaço de trabalho e nunca usados para análises. E-mails de desconhecidos expiram depois de 30 dias. Liberar um endereço exclui os e-mails dele depois de 30 dias, e excluir o bot, o espaço de trabalho ou a conta os exclui junto com o restante dos dados.

## Criptografar o conteúdo do espaço de trabalho

Os proprietários do espaço de trabalho podem criptografar o conteúdo antes de ele ser armazenado no banco de dados, com uma chave que pertence ao espaço de trabalho.

1. Abra **Configurações → Configurações do espaço de trabalho**.
2. Em **Criptografar conteúdo**, toque em **Ativar** e confirme.

O status mostra **Ativando: criptografando o que já está armazenado** enquanto o conteúdo existente é criptografado em segundo plano e depois **Ativado, com a chave do servidor** ou **Ativado, com AWS KMS**. Desativar descriptografa tudo do mesmo jeito e depois exclui a chave quando nada mais a usa.

O que é criptografado: mensagens, detalhes dos eventos de execução, memórias, resumos de conversas, tickets e seus comentários, páginas (com as versões) e o texto do conhecimento.

O que muda quando está ativado:

- A busca por palavra exata deixa de encontrar texto dentro do conteúdo criptografado. Títulos e nomes continuam aparecendo na busca, e a busca na memória e no conhecimento continua funcionando pelo significado.
- Se o espaço de trabalho for excluído, a chave dele é destruída e o conteúdo não pode ser recuperado.
- Você não guarda nem copia nenhuma chave. O Casama cria a chave do espaço de trabalho e a protege com a chave do servidor.

Para fazer a rotação, toque em **Girar chave**. Isso protege de novo a chave do espaço de trabalho com a chave atual do servidor; o conteúdo continua legível e nada é criptografado de novo.

Se você acha que uma cópia do banco de dados vazou, a rotação não basta: quem tem a cópia e a chave antiga do servidor ainda conseguiria abri-la. Um proprietário pode, em vez disso, substituir a chave do espaço de trabalho pela API (`POST /v1/orgs/{id}/encryption/replace-key`). O conteúdo novo usa a nova chave na hora, e o conteúdo existente passa para ela em segundo plano; tudo continua legível nesse meio-tempo. Isso também substitui as chaves de Sobre você dos membros do espaço de trabalho. Em um servidor auto-hospedado, o proprietário da instância pode substituir todas as chaves do servidor de uma vez. Ainda não há um botão para isso no app.

::: tip Auto-hospedagem
A criptografia precisa de `CONTENT_ENCRYPTION_KEY` (32 bytes, base64) ou de uma chave do AWS KMS no servidor. O `install.sh` gera a chave em novas instalações e a preenche nas mais antigas na próxima vez que rodar. Sem ela, a configuração mostra **Indisponível: este servidor não tem chave de criptografia configurada**. Veja [Configuração](/self-hosting/configuration).
:::

## Login em duas etapas

O login em duas etapas pede um código de 6 dígitos de um app autenticador sempre que você entra.

1. Abra **Configurações → Login em duas etapas**.
2. Toque em **Configurar app autenticador**.
3. Escaneie o QR code com um app autenticador (como 1Password, Google Authenticator ou Authy) ou digite a **Chave de configuração**.
4. Informe o **Código de 6 dígitos** e toque em **Verificar**.

Você pode adicionar mais de um autenticador com **Adicionar outro autenticador** e renomear ou remover cada um. Remover seu único autenticador desativa o login em duas etapas.

Depois que você digita sua senha, o app pede **Digite seu código** antes de qualquer outra coisa. A CLI também pede o código, ou o recebe de `casama login --code` ou da variável de ambiente `CASAMA_2FA_CODE`.

Os espaços de trabalho podem exigir login em duas etapas para proprietários e administradores. Veja [Espaços de trabalho e equipes](/guide/workspaces#require-two-step-sign-in-for-admins).

## Chaves de acesso

Uma chave de acesso faz você entrar com Face ID, impressão digital ou o bloqueio de tela, sem senha nem e-mail.

1. Abra **Configurações** e, em **Login e segurança**, toque em **Chaves de acesso**.
2. Toque em **Adicionar chave de acesso** e siga as instruções do seu dispositivo.

Cada celular, computador ou gerenciador de senhas guarda a própria chave de acesso. Adicione mais com **Adicionar outra chave de acesso** e renomeie ou remova cada uma.

## Bloqueio do app

O bloqueio do app pede que você desbloqueie o Casama quando ele abre e depois de um tempo longe, para que alguém com seu celular desbloqueado na mão ou sentado no seu computador não consiga ler seus chats.

1. Abra **Configurações** e, em **Login e segurança**, toque em **Bloqueio do app**.
2. Ative **Bloquear o Casama** e passe pela verificação uma vez.

O que o desbloqueia depende do dispositivo:

| Dispositivo | Desbloqueia com |
| --- | --- |
| iPhone e iPad | Face ID, Touch ID ou seu código |
| Android (9 e posterior) | Sua digital, seu rosto ou o bloqueio de tela |
| Mac | Touch ID ou a senha do seu Mac |
| Windows | Windows Hello |
| Linux, Android 8 e dispositivos sem bloqueio de tela | Um PIN de 6 dígitos que você escolhe |
| Web | Uma das suas [chaves de acesso](#passkeys) (o Casama oferece adicionar uma) |

**Bloquear após** define quanto tempo o Casama pode ficar longe antes de pedir de novo: **Imediatamente**, 1, 5 ou 15 minutos ou 1 hora. Longe significa em segundo plano ou minimizado e, em um computador, também atrás de outros apps ou enquanto o computador está em repouso ou com a tela bloqueada.

Enquanto o bloqueio está ativado:

- O alternador de apps mostra uma capa simples em vez dos seus chats. No Android 13 e posterior, a tela de Recentes também. No Android, você também pode ativar **Bloquear capturas de tela**, que mantém o Casama fora de capturas de tela, gravações de tela e compartilhamento de tela.
- Seu login fica guardado nas chaves do dispositivo, e não no arquivo de configurações do app.
- Links, compartilhamentos e toques em notificações continuam abrindo a página deles, que aparece assim que você desbloqueia. As chamadas continuam tocando, e a tela de bloqueio avisa quando uma está esperando.
- O notch do Mac, a barra de menus e a bandeja do Windows e do Linux não enviam nada nem respondem a pedidos. **Permitir**, **Recusar** e perguntar a um bot abrem o Casama em vez disso. **Parar** continua funcionando.
- Permitir e Recusar na Tela Bloqueada de um celular e nas notificações continuam exigindo Face ID, seu código ou o bloqueio de tela, como antes.
- Os [widgets](./widgets) mostram só contagens, nomes de bots e horários, e os botões deles abrem o Casama, a menos que você ative **Mostrar detalhes nos widgets** em Configurações → Widgets. Um widget **Canvas** mostra só o nome de cada canvas e o bot.
- Seu [relógio](./apple-watch) mostra só contagens e nomes de bots, não o que os bots escreveram, até você ativar **Mostrar detalhes no relógio** em Configurações → Relógio. Um relógio tem uma chave própria que pode responder a pedidos de risco baixo e médio e a nada acima disso; remova-a em Configurações → Relógio.

Se o desbloqueio não funcionar (você removeu o código do dispositivo ou digitou o PIN errado cinco vezes), toque em **Sair** na tela de bloqueio e entre de novo. Sair pela tela de bloqueio desativa o bloqueio naquele dispositivo. O bloqueio pertence a uma conta em um dispositivo: outra pessoa que entrar no mesmo dispositivo começa com ele desativado.

O bloqueio protege o Casama naquele dispositivo. Ele não criptografa a cópia offline dos seus chats no app e não substitui o bloqueio de tela do próprio dispositivo.

### Confirmar ações arriscadas

Com **Confirmar ações arriscadas** ativado (o padrão, com ou sem o bloqueio do app), o Casama pede que você desbloqueie de novo antes de:

- excluir sua conta ou exportar seus dados,
- criar uma chave de app de IA, uma chave do Casama Link ou um link de bot,
- abrir o portal de cobrança ou alterar vagas extras,
- fazer a rotação da chave de criptografia do espaço de trabalho,
- permitir um pedido de alto risco (recusar nunca pede),
- assumir o controle de um computador.

Quando o dispositivo não tem com o que pedir (sem bloqueio de tela, sem PIN, sem chave de acesso na web), essas ações seguem sem verificação. Um pedido de alto risco permitido pelo notch do Mac ou pela bandeja abre no Casama, então a verificação acontece lá.

### Ocultar texto da resposta

**Ocultar texto da resposta**, na mesma página, faz as notificações de resposta dizerem qual bot respondeu, sem as palavras dele. É a mesma chave de **Configurações → Notificações** e vale para todos os seus dispositivos.

Os espaços de trabalho podem exigir o bloqueio do app. Veja [Espaços de trabalho e equipes](/guide/workspaces#require-the-app-lock).

## Siri e Spotlight

**Chega na próxima atualização do app.** Os apps nas lojas ainda não têm Siri e Spotlight.

No iPhone ou no Mac, a Siri pode fazer uma pergunta a um bot, executar uma rotina e dizer o que precisa de você (veja [Chat](/guide/chat#siri)). No iOS 27 e no macOS 27, ela também pode enviar ou rascunhar uma mensagem para um bot, pesquisar no Casama e abrir um chat. O que a Siri lê em voz alta sai do Casama: a Siri e a Apple Intelligence da Apple tratam a resposta do bot como tratam qualquer coisa que a Siri diz. A Siri pede que você desbloqueie o dispositivo primeiro.

- Uma mensagem que você envia por voz vai para o bot como qualquer mensagem digitada.
- Com o bloqueio do app ativado, ou **Ocultar texto da resposta** ativado, a Siri diz qual bot respondeu, nunca o que ele disse. Com o bloqueio do app ativado, a Siri não envia nada: o Casama abre atrás da tela de bloqueio dele.
- **Configurações → Privacidade → Mostrar no Spotlight e na Siri** (ativado por padrão) permite que o Spotlight e a Siri encontrem seus bots, rotinas e chats pelo nome neste dispositivo. Só entram nomes de bots, nomes de rotinas e títulos de chats, nunca o que é dito em um chat. Nada entra enquanto o bloqueio do app está ativado, então a Siri não consegue encontrar seus bots para enviar uma mensagem por voz. A lista é esvaziada quando você sai da conta, troca de espaço de trabalho ou desativa a chave.

## Links públicos

Tudo o que você compartilha com um link público pode ser aberto por qualquer pessoa que tenha o link, sem login. Isso vale para itens da Biblioteca, páginas e links de chat somente leitura. Um link público de chat mostra o chat como quem o iniciou o via e lista os anexos pelo nome, sem disponibilizá-los. Um chat que contém dados pessoais do seu dispositivo não pode ser tornado público.

Para itens da Biblioteca e chats, tornar algo público de novo gera um novo link, e o antigo para de funcionar. Páginas públicas e itens da Biblioteca permitem que qualquer pessoa os denuncie. Depois de denúncias de três pessoas diferentes, o item fica oculto até o proprietário da instância do servidor analisá-lo. Veja [Compartilhamento](/guide/sharing) e a [Biblioteca](/guide/library).

## O que os modelos nunca veem

- **Segredos.** Os bots se referem aos segredos com marcadores como `{{secret:NAME}}`. O Casama só preenche o valor real quando um pedido vai para um host que o segredo permite, depois que o modelo escreveu a chamada. As sementes de duas etapas só geram códigos. Valores de segredos conhecidos são substituídos por `[secret:NAME]` antes de qualquer coisa chegar ao modelo, à linha do tempo da execução ou aos logs.
- **Chaves de modelo e tokens de conexão.** Eles ficam no cofre do servidor e são usados pelo servidor, não pelo bot.

Veja [Autonomia, aprovações e regras de ação](/guide/autonomy#untrusted-content) para saber como o Casama lida com conteúdo não confiável.

## Rastreamento de execuções

Cada execução recebe um id de rastreamento, mostrado na linha do tempo da execução com **Copiar**. Se o servidor roda um coletor OpenTelemetry, cada execução, etapa de modelo e chamada de ferramenta vira um span com o modelo, a contagem de tokens, o custo, o nome da ferramenta, o risco e o resultado. Os spans nunca levam prompts, mensagens, argumentos ou resultados.

Um servidor auto-hospedado também pode enviar chamadas de modelo ao Langfuse para depuração. Elas incluem a entrada e a saída do modelo, sem segredos e chaves de modelo. Os espaços de trabalho podem recusar isso com a configuração `llm_tracing` do espaço de trabalho, pela [API](/develop/api).

## Telemetria e análise de uso

- **Ping de uso:** desativado por padrão. Um servidor auto-hospedado envia só a [renovação da licença](/self-hosting/what-goes-home), a menos que o proprietário defina `TELEMETRY=on`. Nesse caso, uma vez por semana, ele também envia um id aleatório da instância, a versão do Casama e o número de bots e usuários ativos nos últimos 7 dias. Nada mais. O console de administração mostra se está ativado.
- **Análise de produto:** no Casama Cloud, o app oficial e o servidor registram métricas de uso (visualizações de telas, conclusões de marcos, totais de atividade diária) no PostHog, e os mesmos eventos (sem os totais dos espaços de trabalho) no Google Analytics 4, para melhorar o app. O Google Analytics roda sem ids de publicidade, Google Signals ou personalização de anúncios. Uma única chave cobre os dois: você pode recusar a qualquer momento em **Configurações → Privacidade → Compartilhar dados de uso**. Em servidores auto-hospedados, a análise de produto fica totalmente desativada, a menos que o proprietário do servidor defina explicitamente `PRODUCT_ANALYTICS=on` e forneça chaves do PostHog ou do Google Analytics (`ANALYTICS_PROVIDERS` escolhe quais).
- **Quem é contado:** uma pessoa só é identificada pelo id da conta, só no Casama Cloud e só enquanto a chave dela estiver ativada. Os administradores do espaço de trabalho também podem desativar os dados de uso de um espaço de trabalho inteiro em **Configurações → Privacidade → Dados de uso deste espaço de trabalho**. O trabalho automático (rotinas, monitoramentos, apps de chat) é contado por espaço de trabalho, nunca como uma pessoa ativa. Excluir sua conta também exclui seus dados de análise.
- **No servidor de outra pessoa:** o app oficial conectado a um servidor auto-hospedado envia relatórios de falhas e um ping anônimo de “o app foi usado hoje” por dia. Sem telas, sem eventos, sem id de conta.
- **Relatórios de erro:** um app envia relatórios de falhas a um serviço de cada vez: Sentry, PostHog ou, nos apps oficiais para iOS, Android, Wear OS e macOS, o Firebase Crashlytics (o Apple Watch e a extensão do navegador usam o Sentry, com o PostHog também disponível na extensão). Qual deles é usado pode mudar sem uma atualização do app; os relatórios em si continuam iguais, sem o id da sua conta. Os relatórios nunca levam texto de mensagens, prompts, segredos, dados pessoais do dispositivo, URLs de páginas do navegador ou endereços de e-mail. Desativar **Compartilhar dados de uso** (ou **Compartilhar relatórios de falhas** no relógio ou na extensão do navegador) também interrompe os relatórios de falhas e exclui os relatórios do Crashlytics ainda não enviados. Versões que você mesmo compila não enviam nada, a menos que você configure suas próprias chaves.
- **Os sites do Casama:** o casama.ai, esta documentação, a galeria e a página do app web enviam erros de script ao Sentry: o erro, o endereço da página sem a query e o seu navegador. Nada carrega até uma página dar erro, nada é guardado no seu dispositivo e nada é enviado quando seu navegador envia Do Not Track ou Global Privacy Control.

## Como medimos nossos anúncios

O Casama anuncia no Facebook e no Instagram, da Meta. O Casama nunca mostra anúncios dentro do Casama. Para saber quais anúncios funcionam, o servidor do Casama Cloud informa à Meta quando alguém que chegou por um desses anúncios entra na lista de espera, cria uma conta, começa a usar o Casama, inicia um teste ou paga. As regras completas estão na [política de privacidade](https://casama.ai/privacy#ads).

- **O que a Meta recebe:** o nome e o horário da etapa e, no caso de um pagamento, o valor e a moeda. Para uma visita ao site, também o id de clique do anúncio (`fbclid`), o endereço IP e o navegador. Para os apps de iPhone, iPad e Android, o id anônimo da Meta para o app e detalhes do app e do dispositivo; no Android, também o referenciador de instalação do Google Play e, enquanto a chave estiver ativada, o ID de publicidade pelo SDK da Meta; no iPhone e no iPad, o identificador de publicidade pelo SDK da Meta só depois que você permitir o rastreamento.
- **O SDK da Meta** nos apps de iPhone, iPad e Android informa só instalações e aberturas do app.
- **O iPhone e o iPad perguntam antes.** Uma vez, depois das primeiras telas de configuração, o app mostra o aviso de rastreamento da Apple. Só depois de **Permitir** o SDK da Meta roda e o servidor informa suas etapas à Meta. Depois de **Pedir ao App para Não Rastrear** (ou sem resposta), nada sobre você vai para a Meta por nenhum caminho. O app ainda informa a instalação ao SKAdNetwork da Apple, que só fornece totais anônimos. Mude a resposta no app Ajustes (Casama → Permitir Rastreamento); **Configurações → Privacidade → Permitir rastreamento** no Casama mostra a resposta.
- **O que a Meta nunca recebe:** nomes, endereços de e-mail (com ou sem hash), chats, arquivos, conteúdo de bots ou de espaços de trabalho, dados do dispositivo, dados de saúde ou dados de usuários do Google.
- **Quando nada vai para a Meta:** no EEE, no Reino Unido e na Suíça; no app de iPhone e iPad sem Permitir; nos apps de Mac, Windows, Linux e relógio e na extensão do navegador; em servidores auto-hospedados e versões da comunidade; quando um navegador envia Global Privacy Control ou Do Not Track.
- **A chave:** **Configurações → Privacidade → Ajudar a medir nossos anúncios**, ativada por padrão onde a lei permite. Desativar **Compartilhar dados de uso** também a desativa, assim como um administrador do espaço de trabalho desativar os dados de uso do espaço de trabalho.
- **O casama.ai** continua sem definir cookies e sem rodar scripts de anúncios ou de rastreamento: não há Meta Pixel. O site guarda os rótulos com que uma visita chegou (`utm_*`, `fbclid`) e o nome do host do site de origem no armazenamento de sessão da aba, e os repassa quando você entra na lista de espera ou abre o app.

## Limites

- O app não tem uma tela para mudar as funções dos membros, então ainda não é possível tornar outra pessoa proprietária no app antes de excluir sua conta.
- Depois de pedida, uma exclusão não pode ser desfeita pelo app.
- A recusa de `llm_tracing` não tem uma chave no app.

## Prevenção de abuso do plano gratuito

O Casama Cloud guarda hashes com chave de endereços de e-mail normalizados, domínios de e-mail personalizados, identificadores de instalação do app e identificadores de contas OAuth para evitar resgates gratuitos repetidos e autoindicações. Ele guarda endereços IP e prefixos de rede com hash por até 30 dias. Os hashes de resgate podem continuar após a exclusão da conta para evitar resgates duplicados. Servidores auto-hospedados não fazem essas verificações do Casama Cloud.

## Dúvidas sobre seus dados

Escreva para [privacy@casama.ai](mailto:privacy@casama.ai) com dúvidas ou pedidos de privacidade sobre dados mantidos pelo Casama Cloud. Em um servidor auto-hospedado, pergunte a quem o administra.

## Relacionados

- [Espaços de trabalho e equipes](/guide/workspaces)
- [Autonomia, aprovações e regras de ação](/guide/autonomy)
- [Memória](/guide/memory)
- [Configuração da auto-hospedagem](/self-hosting/configuration)
- [Operações](/self-hosting/operations)
