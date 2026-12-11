# Apps de chat

Os apps de chat permitem que as pessoas falem com um bot pelas ferramentas de mensagem que já usam: Telegram, e-mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams e Discord. O bot responde na mesma conversa, e cada conversa também aparece no app do Casama. Linear e Jira funcionam do mesmo jeito: atribua uma issue ao bot e ele responde com um comentário (veja [Passar uma issue do Linear ou do Jira para um bot](#give-a-bot-a-linear-or-jira-issue)).

## O bot do Telegram do Casama

No Casama Cloud, você não precisa de um bot do Telegram próprio. O Casama roda um para todo mundo, e você o conecta com um toque:

1. Abra **Configurações** → **Apps de chat** → **Conectar Telegram**, ou abra um bot e depois **Perfil do bot** → **Avançado** → **Apps de chat** → **Usar o bot do Telegram do Casama**.
2. O Telegram abre. Toque em **Iniciar**. Faça isso na sua própria conta do Telegram: o link conecta a você qualquer Telegram que o abrir.
3. O app mostra **O Telegram está conectado**.

Ou comece pelo Telegram: mande para [@casama_ai_bot](https://t.me/casama_ai_bot) o e-mail da sua conta do Casama. O Casama envia um link para esse endereço; abra-o e toque em **Conectar** em até 15 minutos. O bot dá a mesma resposta, tenha o endereço uma conta ou não.

### É novo no Casama?

Você pode se cadastrar pelo Telegram. Não precisa instalar o app antes.

1. Mande uma mensagem para [@casama_ai_bot](https://t.me/casama_ai_bot) com o seu endereço de e-mail.
2. O bot diz que acabou de mandar um link para o seu endereço. O link conecta este Telegram à sua conta do Casama, ou cria uma se você for novo, e funciona por 15 minutos. O bot diz o mesmo, tenha o endereço uma conta ou não.
3. Abra o link do e-mail. Se você for novo, a página mostra o que vai acontecer. Toque em **Configurar minha conta**.
4. O Casama cria sua conta, um primeiro espaço de trabalho (“Espaço da Ana”) e um primeiro bot chamado Casama, e conecta este Telegram a você. Comece a conversar no Telegram na hora.

Só abrir o link não muda nada, então um verificador de e-mail não consegue configurar nada. Para usar os apps depois, entre com o mesmo endereço de e-mail ([casama.ai/download](https://casama.ai/download)).

Enquanto a lista de espera do Casama Cloud estiver ativa, tocar no link sem um convite coloca seu endereço na [lista de espera](/guide/getting-an-invite). O bot avisa: “Você está na lista de espera do Casama.” Quando você for liberado, ele manda uma mensagem no Telegram. Envie seu e-mail de novo e ele configura sua conta.

Tem um código de convite? Envie para o bot como mensagem (o código de 6 caracteres de um amigo, um código como SHOWHN-DEC8 ou um código de uso único `XXXX-XXXX`), ou abra um link `t.me/casama_ai_bot?start=CODE`. O bot diz “Código de convite aceito”. Depois envie seu e-mail. O código fica guardado por um dia. Um código esgotado ainda coloca você perto do começo da lista de espera.

Você pode pedir 3 e-mails por hora de uma conta do Telegram e 3 por dia para um endereço. Endereços de e-mail descartáveis não recebem e-mail.

Depois disso:

- Suas mensagens vão para o seu chat **Geral** com o bot, o mesmo chat do app, então você pode continuar em qualquer um dos dois. As respostas só voltam para o Telegram nas mensagens que você enviou pelo Telegram.
- Os botões **Aprovar** e **Recusar** aparecem no Telegram quando o bot precisa do seu OK. Execuções iniciadas pelo Telegram sempre pedem confirmação como de costume, mesmo quando o espaço de trabalho está com o Acesso total ativado.
- Fotos, arquivos e mensagens de voz funcionam nos dois sentidos.
- Com mais de um bot, comece uma mensagem com **@Nome** para enviá-la uma vez a outro bot, ou envie **/bots** para trocar. Cada resposta então começa com o nome do bot.
- **/stop** para o que o bot está fazendo. **/help** lista os comandos. **/disconnect** (ou **Configurações** → **Apps de chat** → **Desconectar Telegram**) desconecta; seu histórico de chat fica.
- Uma conta do Telegram pertence a uma conta do Casama. Conectá-la de novo a partir de outra conta ou espaço de trabalho a transfere.
- Quem não conectou recebe uma nota curta sobre como conectar ou se cadastrar, e nada mais.

Servidores auto-hospedados podem rodar o próprio bot compartilhado, com o mesmo fluxo de cadastro sob as regras daquele servidor (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` desativa). Crie um bot com o @BotFather e defina `TELEGRAM_HOSTED_BOT_TOKEN` e `TELEGRAM_HOSTED_WEBHOOK_SECRET` (qualquer sequência aleatória de 16 caracteres ou mais). Sem eles, conecte o seu próprio bot em cada bot, como abaixo.

## Mande um e-mail para o Casama: get@casama.app

No Casama Cloud, você também pode começar por e-mail. Escreva para **get@casama.app** sobre qualquer coisa, de qualquer app de e-mail. Não há nada para instalar.

1. O Casama responde uma vez, na mesma conversa, com um botão **Configurar minha conta**.
2. Toque nele e depois em **Configurar minha conta** na página que abrir. O Casama cria sua conta, um primeiro espaço de trabalho e um bot chamado Casama, e depois responde ao e-mail que você enviou.
3. Depois disso, é só escrever para get@casama.app quando quiser. E-mails do seu endereço vão para o seu chat Geral com o Casama, o mesmo chat do app, e a resposta volta por e-mail. Os arquivos que você anexa vão junto, e os arquivos que o bot cria vêm anexados na resposta.

Já tem uma conta do Casama? Escreva do endereço de e-mail dela. O Casama responde com um botão **Conectar**; toque nele uma vez e esse endereço fica conectado.

- **Outro bot:** comece o assunto ou a primeira linha com o nome dele, como `@Max what's on today?`.
- **Aprovações:** quando um bot precisa do seu OK, o pedido espera no app. Uma resposta dizendo “sim” por e-mail não aprova nada.
- **Quem recebe resposta:** o Casama só responde a e-mails cujo domínio de envio confirma o remetente (SPF, DKIM ou DMARC), nunca a respostas automáticas ou listas de e-mail, e envia no máximo um e-mail de configuração por dia (três por semana) para um endereço. Ninguém consegue fazer o Casama mandar e-mail para um endereço que só digitou.
- **Lista de espera:** enquanto a lista de espera do Casama Cloud estiver ativa, o toque coloca um endereço novo na lista de espera. O Casama manda um link novo para ele quando você for liberado. Coloque um código de convite no assunto do seu primeiro e-mail para furar a fila.
- **Parar:** responda `stop` a qualquer e-mail do Casama, ou escreva para o suporte para desconectar o endereço.

Servidores auto-hospedados com e-mail hospedado podem oferecer o mesmo: defina `EMAIL_SIGNUP_NAME` (por exemplo, `get`) e, se quiser, `EMAIL_SIGNUP_DAILY_MAX` (e-mails de configuração por dia, 300 por padrão).

## WhatsApp (agente pessoal)

Conecte sua própria conta do WhatsApp a um bot usando o recurso nativo **Agentes de terceiros** do WhatsApp ([Ajuda do WhatsApp](https://faq.whatsapp.com/1022679690578731/)). Você não precisa de conta Meta Business, ID de número de telefone nem URL pública de webhook:

1. No WhatsApp, vá em **Configurações** → **Agentes** → **Adicionar um agente**, dê um nome a ele (e uma foto, se quiser) e toque em **Adicionar**. *(Disponível em países compatíveis; até 5 agentes por conta do WhatsApp.)*
2. Abra a conversa do novo agente, toque em **Dados da conversa** → **Chave de API** e copie a chave.
3. No Casama, abra o bot → **Perfil do bot** → **Avançado** → **Apps de chat** → **Conectar WhatsApp**, cole a chave de API e toque em **Conectar WhatsApp**.
4. Envie uma mensagem ao seu novo agente no WhatsApp.

Depois disso:

- Só você pode enviar mensagens ao seu agente (conversa 1:1, sem grupos). Suas mensagens vão para o chat **Geral** do bot, e as respostas só voltam para o WhatsApp nas mensagens que você enviou pelo WhatsApp.
- Fotos, áudios, vídeos e documentos funcionam nos dois sentidos (até 5 MB para imagens e 16 MB para outros arquivos).
- Quando uma etapa precisa da sua aprovação, o Casama envia uma notificação push e um aviso curto no WhatsApp para você revisar no app.
- Se você gerar a chave de novo no WhatsApp ou reinstalar o WhatsApp, abra o canal do WhatsApp em **Apps de chat** e toque em **Atualizar chave de API**.
- **Nota de privacidade:** as conversas com agentes de terceiros são gerenciadas pela Meta em nome do agente e não têm criptografia de ponta a ponta.

Precisa de um número comercial para vários clientes? Toque em **+** em **Apps de chat**, escolha **WhatsApp** e mude para **Business Cloud API (webhook)**.

## O Casama no Messenger

No Casama Cloud, você também pode mandar mensagem para a Página do Casama no Facebook pelo Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). O Casama diz que é um assistente de IA e pede seu endereço de e-mail.

1. Envie seu endereço de e-mail no chat. O Casama manda um link que funciona por 15 minutos: **Configurar minha conta** para um endereço novo, **Conectar** para um que já tem conta. A resposta no chat é a mesma nos dois casos.
2. Toque no botão da página que o link abre. O Casama cria a conta, se precisar, e conecta sua conta do Messenger.
3. Suas mensagens então vão para o seu chat Geral com o seu bot, e as respostas dele voltam no Messenger. Fotos e arquivos funcionam nos dois sentidos.

- Comece uma mensagem com **@Nome** para enviá-la uma vez a outro bot.
- As aprovações esperam no app. Envie **stop** ou **disconnect** para desconectar.
- O Messenger só deixa uma Página responder em até 24 horas depois da sua última mensagem, então avisos e alertas não vão para o Messenger.
- Uma conta do Messenger pertence a uma conta do Casama. Conectá-la a partir de outra conta a transfere.

Servidores auto-hospedados podem rodar o próprio bot de Página: crie um app da Meta com o produto Messenger, conecte uma Página e defina `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` e `MESSENGER_HOSTED_VERIFY_TOKEN` (qualquer sequência aleatória de 16 caracteres ou mais). Aponte o webhook do app para `https://<your server>/hooks/messenger/hosted` com esse token de verificação, inscrito em `messages` e `messaging_postbacks`.

## Como funciona

- Cada app de chat fica conectado a um bot.
- Um bot só responde às pessoas na lista **Remetentes permitidos** do app de chat. Mensagens de qualquer outra pessoa não recebem resposta e ficam registradas na **Atividade** do app de chat como “Ignorado: não está na lista de permitidos”.
- Cada conversa de fora vira uma conversa do Casama, com o app e o remetente ou assunto no título, como “Telegram: Ana”. As mensagens seguintes nessa conversa continuam a mesma conversa.
- Cada mensagem chega ao bot com a origem na frente, como `(Telegram, from Ana)`, e inicia uma execução. Quando o bot diz algo antes de começar a trabalhar (“Já vou, recortando agora.”), essa linha vai para a conversa na hora; quando a execução termina, a resposta final vem em seguida. As conversas de e-mail são a exceção: o e-mail recebe só a resposta final completa (com os arquivos anexados), mais um e-mail curto de “já estou nisso” se uma tarefa passar de 60 segundos.
- Se um app entregar a mesma mensagem duas vezes (o Slack tenta de novo depois de alguns segundos, por exemplo), o bot responde uma vez só.
- A conversa pertence à pessoa que conectou o app de chat, e as execuções agem por ela. Essa pessoa vê esses chats no app.

## Conectar um app de chat

Você precisa gerenciar o bot para conectar um app de chat.

1. Abra o bot e depois **Perfil do bot** → **Avançado** → **Apps de chat**.
2. Toque em **Conectar um app de chat**.
3. Escolha o **App** e dê um **Nome** à conexão.
4. Cole as credenciais das configurações de desenvolvedor do app (veja a tabela abaixo). Elas ficam armazenadas criptografadas e nunca mais são exibidas.
5. Em **Remetentes permitidos**, adicione um por linha: endereços de e-mail (ou `*@example.com` para um domínio inteiro), números de telefone ou ids de usuário. Você pode deixar vazio e adicionar pessoas depois; até lá, o bot não responde ninguém.
6. Toque em **Adicionar**.
7. O Casama mostra o **Endereço do webhook**. Cole-o nas configurações de webhook do app. O Telegram é a exceção: o Casama configura o webhook dele para você.

| App       | O que você cola                                                                  | Para onde vai o webhook                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Token do bot** do @BotFather                                                   | Configurado automaticamente                                          |
| E-mail     | **Endereço de e-mail**, **Chave de API** do Resend e o **Segredo de assinatura** do webhook     | Um webhook de entrada do Resend para e-mails recebidos                |
| SMS       | **Número de telefone**, **Account SID** e **Token de autenticação** do Twilio                     | O webhook de mensagens recebidas do número no Twilio            |
| Slack     | **Token do bot** e **Segredo de assinatura**                                            | A URL de solicitação de Event Subscriptions, inscrita em `message.im`, `app_mention`, `reaction_added` e `reaction_removed` |
| WhatsApp  | **ID do número de telefone**, **Token de acesso** e **Segredo do app** da Cloud API      | A URL de callback do webhook da Meta, com o **Token de verificação**       |
| Messenger | **Token de acesso da página** e **Segredo do app**                                        | A URL de callback do webhook da Meta, com o **Token de verificação**       |
| Feishu    | **ID do app**, **Segredo do app**, **Chave de criptografia** e **Token de verificação**          | A URL de solicitação da inscrição de eventos do app                   |
| iMessage  | Nada; escolha o seu **Mac**                                                      | Nenhum                                                       |
| Microsoft Teams | O **ID do app** e o segredo do cliente (**Segredo do app**) do bot do Azure             | O endpoint de mensagens do bot do Azure                         |
| Discord   | **ID do app** (id do aplicativo), **Chave pública** e **Token do bot**                   | A Interactions Endpoint URL do aplicativo                |
| Linear    | **ID de usuário do bot no rastreador**, uma **Chave de API** e o **Segredo de assinatura** do webhook | Um webhook do Linear para issues e comentários           |
| Jira      | **Endereço do site (https://…)**, **E-mail da conta**, **ID de usuário do bot no rastreador**, uma **Chave de API** (token de API) e o **Segredo de assinatura** do webhook | Um webhook do Jira para issue criada, issue atualizada e comentário criado |

Para WhatsApp e Messenger, o Casama gera um **Token de verificação** para a configuração da Meta e o mostra uma vez, logo depois que você conecta. Copie nessa hora.

As requisições de cada app são verificadas antes de qualquer coisa acontecer: o token secreto do Telegram, a assinatura no estilo Svix no e-mail, a assinatura do Twilio no SMS, as requisições assinadas do Slack, o `X-Hub-Signature-256` da Meta, a assinatura de requisição do Feishu, o token assinado da Microsoft no Teams, a assinatura Ed25519 do Discord, a `Linear-Signature` e o `X-Hub-Signature` do Jira. Uma requisição que falha na verificação é recusada. O Feishu precisa ter uma chave de criptografia definida; o Casama descriptografa as mensagens dele.

::: tip
Não sabe como é o id de um remetente? Conecte com **Remetentes permitidos** vazio e peça à pessoa que mande uma mensagem para o bot. A mensagem aparece em **Atividade** como ignorada, com o id dela. Toque em **Permitir** nela para adicioná-la a **Remetentes permitidos**.
:::

## Remetentes permitidos

A correspondência é exata e ignora maiúsculas e minúsculas. `*@example.com` corresponde a qualquer endereço de e-mail daquele domínio.

| App       | O que usar                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | O id numérico de usuário do Telegram da pessoa                                  |
| E-mail     | O endereço de e-mail da pessoa, ou `*@example.com`                                |
| SMS       | O número de telefone da pessoa no formato internacional, como `+13125550123`     |
| Slack     | O id de usuário do Slack da pessoa                                                    |
| WhatsApp  | O número de WhatsApp da pessoa como a Meta o envia: só dígitos, sem `+`            |
| Messenger | O id de remetente da pessoa no escopo da página                                            |
| Feishu    | O open id da pessoa                                                          |
| iMessage  | O número de telefone ou endereço de e-mail de onde a pessoa manda mensagens                    |
| Microsoft Teams | O object id da pessoa no Microsoft Entra                                  |
| Discord   | O id de usuário do Discord da pessoa                                                  |
| Linear    | O id de usuário do Linear da pessoa                                                   |
| Jira      | O id da conta Atlassian da pessoa                                             |

Para mudar a lista depois, toque no app de chat na tela **Apps de chat**, edite **Remetentes permitidos** e toque em **Salvar**.

Em um app de chat de e-mail próprio, os remetentes permitidos são comparados com a linha De. O webhook do Resend não traz resultados de verificação do remetente, então o Casama lê os resultados que a API de e-mails recebidos informa quando busca o corpo, e o bot avisa em Atividade quando o domínio do remetente não pôde ser confirmado. O [endereço hospedado](/guide/bot-email) de um bot recusa e-mails não confirmados em vez de só marcá-los.

## Conversas e respostas

| App       | Uma conversa por                                         | Como a resposta volta                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Chat, ou cada tópico em um grupo com tópicos                   | Uma mensagem no mesmo chat, no mesmo tópico |
| E-mail     | Remetente mais assunto (`Re:` e `Fwd:` são ignorados)           | Um e-mail de resposta com `Re:` e cabeçalhos de conversa |
| SMS       | Número de telefone                                                 | Uma mensagem de texto                                |
| Slack     | Thread do Slack                                                 | Uma resposta nessa thread                        |
| WhatsApp  | Número de telefone                                                 | Uma mensagem de WhatsApp                            |
| Messenger | Remetente                                                       | Uma mensagem do Messenger                           |
| Feishu    | Chat                                                         | Uma mensagem no mesmo chat                    |
| iMessage  | Identificador                                                       | Um iMessage enviado do seu Mac                     |
| Microsoft Teams | Chat ou conversa de canal do Teams                     | Uma resposta na mesma conversa              |
| Discord   | Canal                                                      | Uma resposta ao comando `/ask`, ou uma mensagem no canal depois de 15 minutos |
| Linear    | Issue                                                        | Um comentário na issue                        |
| Jira      | Issue                                                        | Um comentário na issue                        |

As respostas são enviadas no formato próprio de cada app, então negrito, links, listas e código aparecem direito, em vez de `**` e `#` crus: Telegram e e-mail recebem texto formatado, Slack e WhatsApp as próprias marcações, Jira o formato de documento dele, e SMS, iMessage, Messenger e Feishu texto simples e limpo, com links escritos como “texto (url)”. Discord, Teams e Linear mostram o Markdown como ele é. Tabelas viram texto alinhado onde o app não tem tabelas.

Enquanto o bot trabalha, o Telegram e o Messenger mostram que ele está digitando. No Telegram, uma reação 👀 na sua mensagem mostra que ela chegou (o Slack recebe o mesmo com uma reação de olhos).

Respostas longas são enviadas em partes, divididas em um parágrafo, linha, frase ou palavra, para nada ser cortado. Cada parte cabe no limite do app: 1.600 caracteres no SMS, 2.000 no Messenger e no Discord, 4.096 no Telegram e no WhatsApp, 10.000 no Feishu, 25.000 no Teams, 39.000 no Slack, 30.000 no Jira e 50.000 no Linear.

## Arquivos, fotos e mensagens de voz

Os arquivos vão nos dois sentidos, como no app do Casama.

- **Do bot:** imagens, vídeos, áudios e arquivos que uma resposta traz vão para o chat depois do texto, como fotos, vídeos e documentos onde o app tiver esses tipos. Isso inclui mídia que o bot cria e arquivos do computador dele que a resposta indica. Com um arquivo e uma resposta curta, o texto vai como legenda do arquivo. Uma resposta envia até 10 arquivos.
- **Quando um app não aceita um arquivo** (grande demais, um tipo que ele recusa ou mais de 10), o bot envia um link para ele, com o nome e o tamanho. O SMS envia imagens de até 5 MB por MMS e todo o resto como link. O Teams mostra imagens de até 1 MB no chat e envia outros arquivos como links.
- **Para o bot:** fotos, arquivos e mensagens de voz que as pessoas enviam são salvos como anexos no app, então o bot pode olhar uma imagem ou ler um PDF. Cada arquivo pode ter até 25 MB (o limite do próprio Telegram para bots é 20 MB), até 10 por mensagem, e eles contam na cota diária de anexos (300 arquivos e 1 GB) da pessoa que conectou o app de chat. Um arquivo que não consegue passar ainda chega ao bot como uma nota dizendo qual arquivo e por quê. Figurinhas, localizações e contatos ainda não são repassados.
- **Mensagens de voz** também são transformadas em texto quando o espaço de trabalho consegue transcrever, então o bot responde ao que foi dito.
- **No Discord**, dê ao comando de barra uma opção de anexo opcional para enviar um arquivo ao bot.

O bot é avisado de em qual app de chat está e de que os arquivos dele são entregues ali.

**Sobre links:** um link de arquivo funciona para qualquer pessoa que o tenha, sem login, por 7 dias. Ele só vai para o chat para o qual foi criado. Excluir o arquivo no Casama faz os links dele pararem de funcionar.

Se uma resposta não puder ser enviada, o erro aparece no app de chat na lista e na **Atividade** dele.

## Reações

As reações vão nos dois sentidos no Telegram, no Slack e no WhatsApp:

- **Entrada:** quando alguém da lista de permitidos reage a uma mensagem no app de chat, a reação aparece nessa mensagem no chat do Casama, com o nome da pessoa no app de chat. O bot vê a reação na próxima vez que trabalhar no chat. Retirá-la lá a retira no Casama. Reações a mensagens enviadas antes desse recurso existir não são associadas.
- **Saída:** quando o bot reage a uma mensagem, a reação é adicionada à mesma mensagem no app de chat. O Telegram só aceita o próprio conjunto de emojis de reação: 😂 é enviado como 🤣 e 😮 como 😱, e um emoji sem nada parecido não é enviado ali (ele ainda aparece no Casama).

Observações para cada app:

- **Telegram:** em grupos, as reações só chegam ao bot quando ele é administrador. Apps de chat conectados antes das reações existirem passam a recebê-las na próxima vez que chegar uma mensagem.
- **Slack:** o seu próprio app do Slack precisa do escopo `reactions:read` e dos eventos de bot `reaction_added` e `reaction_removed`. O app do Slack do Casama pede esses itens; espaços de trabalho que o instalaram antes precisam instalá-lo de novo.
- **WhatsApp:** as reações chegam como mensagens de reação do WhatsApp; nada para configurar.

Discord, Messenger, Teams, Feishu, iMessage, e-mail, SMS, Linear e Jira não repassam reações.

## Bots que mandam a primeira mensagem

Um bot pode iniciar uma nova mensagem por um dos apps de chat dele, por exemplo para avisar que um trabalho longo terminou. Ele só pode mandar mensagem para pessoas da lista de permitidos daquele app de chat, e enviar é uma ação de alto risco, então na autonomia padrão ele pergunta a você antes. Veja [Autonomia e aprovações](/guide/autonomy).

## Rotinas com mensagens

Uma rotina pode começar quando chega uma mensagem que corresponde a um filtro. Filtre por app de chat, remetente (`*@example.com` funciona), assunto ou texto da mensagem. Sem um filtro de remetente, uma rotina só ouve as pessoas da lista de permitidos do app de chat. Com um, ela também ouve esse remetente quando ele não está na lista: por exemplo, uma rotina pode arquivar cada fatura que um fornecedor manda por e-mail, embora o fornecedor não possa conversar com o bot. Uma mensagem que inicia uma rotina não é respondida também. Na janela da rotina, escolha **Mensagens**. Veja [Rotinas](/guide/routines).

## Aprovações no chat

Quando uma execução iniciada pelo Telegram, Slack ou Discord precisa da sua aprovação, o pedido também é publicado no chat com os botões **Aprovar** e **Recusar**. Só as pessoas da lista de permitidos do app de chat podem apertá-los; a decisão conta como tomada pela pessoa que conectou o app de chat, e os botões são substituídos por quem aprovou ou recusou. A notificação de sempre e o cartão no app continuam funcionando. No Telegram, não há nada para configurar: o próprio Casama pede ao Telegram os toques nos botões. No Discord, os toques chegam na mesma Interactions Endpoint URL dos comandos.

## Slack

No Slack, as pessoas podem mandar mensagem direto para o bot ou @mencioná-lo em um canal. A menção é removida antes de o bot ler a mensagem. Uma reação de olhos na mensagem mostra que ela chegou.

Quando uma execução iniciada em uma thread do Slack precisa da sua aprovação, o pedido também é publicado nessa thread com os botões **Aprovar** e **Recusar**. Só as pessoas da lista de permitidos do app de chat podem apertá-los; a decisão conta como tomada pela pessoa que conectou o app de chat, e a mensagem então diz quem aprovou ou recusou. A notificação de sempre e o cartão no app continuam funcionando. Quando você decide pelo app do Casama (ou o pedido expira), a thread recebe uma linha avisando, como “Aprovado no Casama por Oliver.” Etapas de alto risco nunca têm botões em um app de chat: elas são decididas no Casama.

Os apps de chat não conseguem mostrar os cartões que um bot desenha no app do Casama. Quando a resposta de um bot tem um ali, o app de chat recebe as palavras dele: a pergunta, as opções com letras e o que responder.

Para usar os botões com o seu próprio app do Slack, ative **Interactivity** nas configurações do app do Slack e defina a URL de solicitação como o **Endereço do webhook** seguido de `/interact`. Dê ao token do bot os escopos `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` e `reactions:write`, e inscreva-se nos eventos de bot `app_mention`, `message.im`, `reaction_added` e `reaction_removed`.

### Instalar o app do Slack do Casama

Um servidor pode rodar o próprio app do Slack, para as pessoas conectarem o Slack com um clique em vez de colar um token de bot. Quem roda o servidor registra o app do Slack e define `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` e `SLACK_SIGNING_SECRET`. Os endereços do app do Slack ficam no endereço público da API do servidor:

| Configuração do Slack              | Endereço                |
| -------------------------- | ---------------------- |
| URL de redirecionamento do OAuth         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| URL de solicitação de Interactivity  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` devolve o endereço de login do Slack. Depois que você aprova no Slack, o app de chat é criado para aquele bot, com você na lista de permitidos dele. Cada espaço de trabalho do Slack fala com um bot do Casama pelo app do servidor; instalar de novo para outro bot seu o transfere. Se o espaço de trabalho já fala com o bot de outra pessoa (outra conta, ou de um colega), a instalação é recusada e nada muda: essa pessoa precisa primeiro remover o Slack dos apps de chat do bot dela. Sem essas configurações, a requisição responde que o servidor não tem app do Slack, e você conecta o seu próprio app do Slack com um token de bot, como acima. No app, é **Adicionar ao Slack** no topo dos **Apps de chat** de um bot. Um manifesto pronto de app do Slack está em `infra/slack/` no repositório.

No começo, só você pode falar com o bot. Adicione os ids de usuário do Slack dos seus colegas à lista de permitidos, ou abra o app de chat e ative **Qualquer pessoa neste espaço de trabalho do Slack**: aí todo mundo naquele espaço de trabalho do Slack pode falar com ele, mas não convidados de outros espaços de trabalho em um canal compartilhado (Slack Connect). Os botões de aprovação continuam funcionando só para as pessoas da lista de permitidos.

## Microsoft Teams

As pessoas mandam mensagens para o bot em chats e canais do Teams. Em um canal, @mencione-o; a menção é removida antes de o bot ler a mensagem.

1. No Azure, crie um bot do Azure e um segredo do cliente para ele.
2. No Casama, conecte o **Microsoft Teams** com o **ID do app** do bot e o segredo do cliente como **Segredo do app**.
3. Cole o **Endereço do webhook** como endpoint de mensagens do bot do Azure, e adicione o canal do Teams ao bot do Azure.

## Discord

### O bot do Discord do Casama

No Casama Cloud, você não precisa de um aplicativo do Discord próprio. O Casama roda um para todo mundo.

1. Abra **Configurações** → **Apps de chat** → **Conectar Discord**, ou os **Apps de chat** de um bot → **Usar o bot do Discord do Casama**.
2. O login do Discord abre no seu navegador. Autorize o Casama. Isso adiciona os comandos do Casama à sua conta do Discord; não adiciona o bot a nenhum servidor.
3. O bot do Casama manda uma mensagem direta para você. Responda ali como responderia a uma pessoa.

Ou comece pelo Discord: adicione o Casama à sua conta do Discord com o [link de instalação](https://discord.com/oauth2/authorize?client_id=1575022225692827819) dele (ou **Add App** no perfil do bot do Casama) e depois mande ao bot o e-mail da sua conta do Casama, em uma mensagem direta ou como a pergunta do `/ask`. O Casama envia um link para esse endereço; abra-o e toque em **Conectar** em até 15 minutos. O bot dá a mesma resposta, tenha o endereço uma conta ou não.

#### É novo no Casama?

Você pode se cadastrar pelo Discord sem o app. Mande seu endereço de e-mail ao bot do Casama do mesmo jeito. O link que o Casama envia por e-mail configura sua conta: toque em **Configurar minha conta** e o Casama cria sua conta, um primeiro espaço de trabalho e um primeiro bot chamado Casama, e conecta esta conta do Discord a você. Enquanto a lista de espera do Casama Cloud estiver ativa, o link sem um convite coloca seu endereço na [lista de espera](https://casama.ai/waitlist); o Casama manda um e-mail quando você for liberado, e aí você manda seu e-mail ao bot de novo. O bot envia no máximo 3 e-mails por hora para uma conta do Discord e 3 por dia para um endereço, e nenhum para endereços descartáveis.

Suas mensagens vão para o seu chat **Geral**, o mesmo chat do app. Você também pode usar **/ask** em qualquer lugar do Discord (um servidor, outra DM): só você vê a resposta, a menos que ative a opção **share** dele. Comece uma mensagem com **@Nome** para enviá-la uma vez a outro bot. **/bots** escolhe com qual bot você fala, **/stop** para o que ele está fazendo, **/help** lista os comandos e **/disconnect** desconecta o Discord. Quando um bot precisa do seu OK, os botões **Aprovar** e **Recusar** aparecem na DM. Execuções iniciadas pelo Discord sempre pedem confirmação, mesmo quando o espaço de trabalho está com o Acesso total ativado.

Uma conta do Discord pertence a uma conta do Casama; conectá-la de novo a partir de outra conta a transfere. Se o Discord não deixar o bot mandar a primeira mensagem (às vezes ele exige um servidor em comum), o `/ask` continua funcionando, e adicionar o Casama à sua conta com o link de instalação permite que o bot fale com você.

Para oferecer o mesmo no seu próprio servidor, registre um aplicativo do Discord (os passos estão em `infra/discord/` no repositório) e defina `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` e `DISCORD_BOT_TOKEN` na API e no worker. O worker mantém uma conexão de Gateway aberta para mensagens diretas; com vários workers, só um a mantém.

### Seu próprio aplicativo do Discord

O Discord só entrega mensagens comuns a bots que mantêm uma conexão ativa aberta, o que um servidor de webhook não faz. Então as pessoas falam com o seu próprio bot por um comando de barra, como `/ask`, com uma opção de texto para a pergunta.

1. No Discord Developer Portal, copie o **Application ID** e a **Public key** do aplicativo, e o token do bot.
2. No Casama, conecte o **Discord** com esses dados como **ID do app**, **Chave pública** e **Token do bot**.
3. Cole o **Endereço do webhook** como a **Interactions Endpoint URL** do aplicativo.
4. Registre um comando de barra para o aplicativo com uma opção de texto.

O Discord mostra “pensando…” enquanto o bot trabalha. A resposta responde ao comando se ficar pronta em até 15 minutos; caso contrário, chega como uma mensagem no canal.

## Passar uma issue do Linear ou do Jira para um bot

Conecte o Linear ou o Jira como app de chat e você pode passar uma issue para um bot como passaria para um colega.

- **Atribua uma issue** ao usuário do rastreador que representa o bot, ou crie a issue já atribuída. O bot começa o trabalho com o título e a descrição da issue.
- **Comente** em uma issue que está com o bot para continuar a conversa. Cada issue é uma conversa do Casama, então o bot mantém o contexto.
- **A resposta do bot** é publicada como comentário na issue. As mudanças que o próprio bot faz são ignoradas, então ele não responde aos próprios comentários.

Quem atribui issues ou comenta precisa estar na lista **Remetentes permitidos**, pelo id de usuário do Linear ou pelo id da conta Atlassian.

### Linear

1. Crie um usuário do Linear para o bot e copie o id de usuário dele. Crie uma **Chave de API** pessoal para esse usuário; o bot comenta com ela.
2. Nas configurações do Linear, adicione um webhook para **Issues** e **Comentários** apontando para o **Endereço do webhook**, e copie o segredo de assinatura dele.
3. No Casama, conecte o **Linear** com o **ID de usuário do bot no rastreador**, a **Chave de API** e o **Segredo de assinatura**.

### Jira Cloud

1. Crie uma conta Atlassian para o bot e um token de API para ela.
2. No Casama, conecte o **Jira** com o seu **Endereço do site (https://…)**, o **E-mail da conta** do bot, o id da conta dele como **ID de usuário do bot no rastreador**, o token de API como **Chave de API** e um **Segredo de assinatura** que você inventar.
3. Nas configurações do sistema do Jira, adicione um webhook para o **Endereço do webhook** com esse segredo, para issue criada, issue atualizada e comentário criado.

O bot não muda o status da issue enquanto trabalha; ele diz como as coisas estão no comentário.

Para que um bot use o Linear ou o Jira como ferramenta (pesquisar issues, abrir novas), conecte o app em [Apps e conexões](/guide/connections).

## iMessage

O iMessage não tem API para bots, então o seu próprio Mac faz o trabalho pelo app para computador.

1. No seu Mac, abra o app para computador e ative **Usar este computador para bots**.
2. Em **O que os bots podem fazer**, permita **Mensagens (iMessage)**.
3. Dê ao app para computador o Acesso Total ao Disco nos Ajustes do Sistema do macOS, para ele poder ler o Mensagens.
4. Nos **Apps de chat** do bot, conecte o **iMessage** e escolha o seu **Mac**.

Seu Mac lê as mensagens novas e envia as respostas pelo Mensagens. O Casama procura mensagens novas a cada minuto. A primeira verificação só marca um ponto de partida, então mensagens antigas nunca são respondidas. Só mensagens individuais são lidas; chats em grupo ficam de fora. Só o dono do Mac pode conectá-lo, e só os bots permitidos naquele Mac podem usá-lo. Fotos e arquivos vão nos dois sentidos quando o Mac tiver a versão mais recente do app para computador; até lá, os arquivos do bot chegam como links. Veja [Seu próprio computador](/guide/companion).

## Gerenciar um app de chat

Na tela **Apps de chat**:

- Use a chave ao lado de um app de chat para desativá-lo e ativá-lo.
- Toque em um app de chat para ver o **Endereço do webhook**, editar **Remetentes permitidos** e ler a **Atividade** dele: respondida, enviada, iniciou uma rotina, ignorada ou com falha. Toque em **Permitir** em uma mensagem ignorada para liberar esse remetente.
- Toque em **Desconectar** para removê-lo. As credenciais salvas dele são excluídas.

## Limites

- O Feishu não tem instalação com um clique. O Slack só tem em servidores que rodam o próprio app do Slack, e por enquanto só pela API.
- Os botões de aprovação existem só no Telegram e no Slack. Nos outros apps, as aprovações chegam no app como de costume.
- No Discord, o bot só ouve o comando de barra dele, não mensagens comuns.
- Chats em grupo no WhatsApp e no iMessage não são suportados.
- O iMessage precisa do seu Mac ligado, com o app para computador rodando.
- Os adaptadores seguem a documentação pública de cada provedor e foram testados com simulações, ainda não com todos os provedores reais. Teams e Discord foram testados só com requisições de teste assinadas.
- Se o seu servidor fica atrás de um proxy, defina `PUBLIC_API_URL` para que as assinaturas e os endereços de webhook usem o seu endereço público. Veja [Configuração](/self-hosting/configuration).

## Veja também

- [O endereço de e-mail de um bot](/guide/bot-email)
- [Chat](/guide/chat)
- [Rotinas](/guide/routines)
- [Seu próprio computador](/guide/companion)
- [Autonomia e aprovações](/guide/autonomy)
- [Voz e chamadas](/guide/voice)
