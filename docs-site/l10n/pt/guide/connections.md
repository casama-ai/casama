# Apps e conexões

As conexões dão aos seus bots ferramentas além do próprio computador: os apps da sua equipe, qualquer servidor MCP ou fonte OpenAPI, logins de um gerenciador de senhas e chaves que eles usam por você. Toda conexão fica guardada criptografada, e cada bot recebe só as conexões que você der a ele.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Conectar um app

O Casama vem com um catálogo de apps que rodam os próprios servidores MCP hospedados, então você os conecta diretamente, sem intermediários. Proprietários e administradores conectam apps para o espaço de trabalho.

1. Abra **Configurações** → **Integrações**. A tela se chama **Apps**. No celular, o botão redondo ao lado das abas também a abre.
2. Escolha a aba **Explorar** e depois pesquise ou filtre por categoria.
3. Toque em um app. A janela de conexão mostra o que os bots podem fazer com ele.
4. Conecte de uma destas formas, conforme o app:
   - **Continuar com** o app: login com um clique. A página de login do fornecedor abre: no iPhone e no Android, na janela de login do sistema, que fecha sozinha quando você termina; em computadores e na web, no seu navegador. Autorize o acesso ali e a janela se atualiza sozinha.
   - **Chave de API**: siga os passos da janela, que levam à página de chaves do fornecedor. O Casama testa a chave quando você a salva.
   - Sem login: alguns apps funcionam assim que você os adiciona.
5. Em **Quais bots podem usar?**, escolha os bots e toque em **Concluído**.

A conexão agora aparece na aba **Conectado**. Você também pode dar uma conexão a um bot depois, pelas configurações do bot: **Perfil do bot** → **Integrações deste bot**. As ferramentas dela aparecem na próxima vez que o bot rodar.

### Conectar por um chat

Você não precisa ir às Configurações. Peça a um bot em qualquer chat (“conecte meu Google”, “você consegue ler meu e-mail?”) e, se o app ainda não estiver conectado, o bot mostra um cartão com um botão **Conectar** para cada app de que precisa, até quatro, e **Mais apps**, que abre o catálogo completo. Toque em um botão para entrar como acima. Os bots nunca entram por você, e nenhum administrador precisa ativar um app antes.

- Peça “Google” e o bot normalmente oferece o Google Agenda e o Gmail.
- Apps que o espaço de trabalho já tem não ganham botão. O bot os usa, ou os adiciona a si mesmo.
- O cartão também pode oferecer apps da galeria.

### Apps que não estão no catálogo

Um bot também pode oferecer um app que não vem integrado ao Casama, quando esse app tem um servidor MCP. Ele procura o servidor no registro público de MCP, ou usa um endereço que você der, e mostra o mesmo cartão com um botão **Conectar**.

1. Toque em **Conectar**. A janela mostra o endereço do servidor e diz que o Casama não o verificou.
2. Entre, cole uma chave ou simplesmente conecte. O Casama pergunta ao servidor do que ele precisa, então você não precisa saber. Um servidor que faz login pelo navegador também aceita uma chave: toque em **Usar uma chave**.
3. Desative as ferramentas que você não quer que aquele bot use e toque em **Concluído**.

A conexão pertence ao espaço de trabalho e aparece em **Configurações** → **Integrações** como **Adicionado no chat por** aquele bot. No começo, só aquele bot a recebe.

- Só conecte um servidor em que você confia. Qualquer pessoa pode rodar um e listá-lo no registro público.
- As ferramentas dele sempre contam como pelo menos de risco médio, seja o que for que o servidor diga sobre elas, então suas configurações de aprovação valem.
- Quando o endereço contém a própria chave, o bot deixa o endereço fora do cartão e você o digita na janela. Ele fica guardado criptografado e nunca aparece no chat.
- Um servidor que roda no seu próprio computador abre o formulário de adicionar naquele computador, já preenchido. Veja [Seu próprio computador](/guide/companion).
- Só proprietários e administradores podem conectar um servidor, assim como apps.

### Mencionar um app com `@`

Digite `@` em qualquer chat para apontar um bot direto para um app conectado. Por exemplo: *“Veja no `@Gmail` as faturas do `@Stripe`.”* O Casama carrega as ferramentas desse app na primeira rodada, para o bot não gastar uma etapa procurando por elas.

- **Chats diretos:** um `@` sozinho sempre abre uma lista. Ela mostra os apps ligados a este bot (incluindo apps individuais conectados pelo Composio ou pelo Pipedream) e depois apps populares que você pode conectar, então um bot sem apps também tem algo para escolher. Proprietários e administradores do espaço de trabalho também veem **Adicionar a este bot** para apps já conectados em outro lugar do espaço de trabalho, e depois de duas letras digitadas, **Conectar** oferece apps do catálogo que você ainda não conectou.
- **Começar um chat em grupo a partir de um chat direto:** a mesma lista mostra seus outros bots em **Iniciar chat em grupo**. Escolha um e o Casama abre o chat em grupo dos dois bots (o que já existe, se você já tiver um), com o seu rascunho levado junto e o nome do bot nele. Veja [Chats em grupo](/guide/group-chats).
- **Chats em grupo:** o mesmo menu de `@` lista primeiro **Bots** e depois **Apps** dos bots do grupo. Se um bot e um app tiverem o mesmo nome, as duas linhas ganham a etiqueta **Bot** ou **App** para você escolher o que quer.
- **No campo de mensagem:** uma menção que vai valer (um bot do grupo, ou um app que o bot tem) aparece em negrito e destacada enquanto você digita. Um `@word` que não corresponde a nada continua como texto simples.
- **Apps de chat:** digitar `@Gmail` ou `@Linear` pelo Telegram, Slack, Teams ou iMessage também funciona quando o nome corresponde a um dos apps conectados do bot.
- Dá para mencionar até três apps por mensagem. Toque em qualquer etiqueta `@App` em uma mensagem enviada para abrir a página de conexão dele.

### Duas contas do mesmo app

Para conectar uma segunda conta do mesmo app, como um Gmail do trabalho e um pessoal, toque no app na aba **Explorar** de novo e conecte a outra conta. A segunda conexão recebe o nome da primeira com um número, como `gmail_2`, e tem as próprias ferramentas (`mcp.gmail_2.…`), então você pode dar cada conta a bots diferentes.

Isso funciona para apps conectados com o próprio login ou com uma chave de API. Apps conectados com **Entrar pelo Composio** compartilham uma conexão do Composio por espaço de trabalho, então cada um tem uma conta.

### O catálogo

O bloco de cada app mostra como ele se conecta: **Um clique**, **Chave de API**, **Sem login** ou **Precisa configurar**.

A linha **Populares** começa com apps do dia a dia: Gmail, Google Agenda, Google Drive, Google Docs, Google Sheets, Notion, Slack e Zapier (os apps do Google só onde este servidor consegue conectar o Google). Depois vêm as categorias, nesta ordem:

| Categoria        | Apps                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Agenda, Drive, Docs, Sheets, Slides, Contatos                          |
| Produtividade    | Notion, Slack, Asana, monday.com, Box, Jira e Confluence, Zoho, Zoho Mail, Zoho MCP    |
| Dados e busca   | Exa, Airtable e TrustMRR                                                                |
| Automação      | Zapier, Composio e Pipedream                                                            |
| Design          | Figma e Webflow                                                                         |
| Vendas e suporte | HubSpot, Intercom, Zoho CRM e Zoho Desk                                                 |
| Pagamentos        | Stripe, RevenueCat, Superwall, Adapty e Zoho Books                                      |
| Desenvolvimento       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog e Hugging Face |

O Cloudflare Docs funciona sem login. Hugging Face, Context7, Exa e TrustMRR funcionam sem login e também aceitam uma chave de API opcional.

### Zoho

O **Zoho** conecta o Zoho Mail, CRM, Desk e Books com um único login: você entra no Zoho, autoriza, e o Casama descobre quais dos quatro a sua conta tem. Os bots recebem ferramentas só para esses: pesquisar, ler, enviar e arquivar e-mails; encontrar, criar e atualizar registros e notas do CRM; listar, atualizar e responder tickets do Desk; listar faturas, contas e clientes no Books, criar clientes e rascunhos de faturas, e enviar faturas. Enviar e-mail, responder a um cliente e enviar uma fatura sempre pedem sua confirmação antes. Se a sua conta não tiver alguns dos apps, o Zoho pede que você marque “I understand I cannot grant all permissions” antes de autorizar; isso é esperado. Qualquer data center do Zoho funciona (EUA, UE, Índia, Austrália, Japão, Reino Unido, Canadá, Arábia Saudita, Emirados Árabes Unidos, Singapura); a China ainda não. Os limites diários da API do próprio Zoho valem (Zoho Books: 1.000 chamadas por dia no plano gratuito). Para cortar o acesso, remova a conexão no Casama, ou revogue o Casama em **Connected Apps** na sua conta do Zoho.

Em um servidor sem um cliente do Zoho próprio, os mesmos quatro apps aparecem como **Zoho Mail, Zoho CRM, Zoho Desk e Zoho Books**, um de cada vez, pelo login do Composio (em servidores cujo administrador adicionou uma chave do Composio).

Para dar a um servidor auto-hospedado o app do Zoho com um único login, crie um cliente **Server-based Applications** em [api-console.zoho.com](https://api-console.zoho.com) com `<your API address>/oauth/callback` como URI de redirecionamento. Em **Settings**, ative *Use the same OAuth credentials for all data centers* e todos os data centers. Depois defina `ZOHO_OAUTH_CLIENT_ID` e `ZOHO_OAUTH_CLIENT_SECRET`.

Para qualquer outro app do Zoho, ou em um servidor sem Composio, o **Zoho MCP** se conecta pelo seu próprio servidor Zoho MCP, que é gratuito com uma conta do Zoho. Abra [mcp.zoho.com](https://mcp.zoho.com), crie um servidor e adicione as ferramentas que o bot pode usar do Zoho Mail, CRM, Desk, Projects, Books e outros apps do Zoho. Depois copie a URL do MCP da página **Connect** do servidor e cole-a no Casama. A URL contém a sua chave, então o Casama a guarda como segredo e nunca mais a mostra. Na primeira vez que um bot usa uma ferramenta do Zoho, o Zoho pode responder com um link para entrar naquele app. Para mudar quais ferramentas o bot tem, edite o servidor em mcp.zoho.com; para cortar o acesso, gere a chave de novo ali.

Mais apps vêm da [galeria aberta](https://gallery.casama.ai/#app), como Canva e DeepWiki. Eles ficam na mesma lista, com os mesmos blocos, e os novos aparecem sem atualizar o app.

### Adicionar um app ao catálogo

Qualquer pessoa pode propor o servidor MCP hospedado de um fornecedor para o catálogo de todos:

1. Faça um fork de [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Adicione uma pasta em `apps/` com `item.json`, `app.json` e, se quiser, o `logo.svg` de uma cor só do fornecedor. O README da galeria lista todos os campos.
3. Rode `node check.mjs` e depois abra um pull request.

O Casama confere o servidor com a documentação do próprio fornecedor antes de aceitar. Depois disso, o app aparece em Conexões para todo mundo em cerca de 15 minutos. Só são aceitos servidores que o próprio fornecedor roda; para qualquer outro servidor, use [um servidor personalizado](#add-a-custom-server).

### Quando um app diz “Precisa configurar”

Alguns fornecedores não deixam os apps se registrarem sozinhos para o login com um clique. Para esses, quem roda o seu servidor do Casama registra um cliente OAuth no fornecedor uma vez. A janela de conexão avisa e mostra o endereço de redirecionamento a registrar, que é `<your API address>/oauth/callback`.

| App                                          | Do que o servidor precisa                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Agenda, Drive, Docs, Sheets, Slides, Contatos | `GOOGLE_OAUTH_CLIENT_ID` e `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box e Figma    | Uma entrada em `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk e Books em um só)         | `ZOHO_OAUTH_CLIENT_ID` e `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Até isso ser feito, há outros dois caminhos:

- **O servidor tem uma chave do Composio** (`COMPOSIO_API_KEY`, como no Casama Cloud): esses apps mostram **Entrar pelo Composio**. Um clique e você entra no próprio app; o Composio cuida da conexão na conta do servidor, e o bot recebe as ferramentas do app.
- **Sem chave do Composio:** a janela de conexão oferece **Composio**, **Pipedream** ou **Zapier** com um clique (entre com a sua própria conta neles), e depois peça ao seu bot para usar o app por meio deles.

Os fornecedores só mandam as pessoas de volta para endereços `https` ou `localhost`. Um servidor em um endereço de rede privada por `http` (desenvolvimento local) usa `http://localhost:<port>/oauth/callback`, então termine o login em um navegador naquela máquina. Defina `OAUTH_REDIRECT_URL` para usar outro endereço.

`MCP_OAUTH_CLIENTS` é um JSON com o id do app como chave:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

O GitHub também aceita um token de acesso pessoal refinado, então funciona sem essa configuração. Veja em [Configuração](/self-hosting/configuration) onde ficam as configurações do servidor.

## Gerenciar uma conexão

Toque em uma conexão na aba **Conectado** para abrir a página dela. Ali você pode:

- Ver a saúde dela (**Pronto** ou **Precisa de atenção**) e usar **Testar conexão**, que também atualiza a lista de ferramentas dela.
- **Reconectar** quando um login expirou ou foi revogado.
- Mudar **Bots com acesso**.
- Definir o nível de aprovação de cada ferramenta em **Ferramentas**:

| Nível             | O que acontece                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Somente leitura**     | Roda sozinha.                                                                    |
| **Faz alterações** | Na autonomia padrão, roda sozinha, mas pergunta antes depois que o bot leu algo não confiável, já que ela poderia enviar dados para fora. Pergunta toda vez em **Perguntar antes de agir**. |
| **Sempre pergunta**   | Espera por você toda vez.                                                           |

- **Desconectar**. Os bots perdem as ferramentas dela na hora, e o login salvo é excluído.

Conexões com login renovam os tokens automaticamente pouco antes de expirarem.

Na linha do tempo de uma execução, as ferramentas de uma conexão levam o nome dela, como `mcp.github.create_issue`.

## Permissões do Google

O Casama usa os próprios servidores MCP do Google e pede o mínimo possível:

| Conexão          | Escopos do Google                                               | O que um bot pode fazer                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | Pesquisar e ler e-mails, rascunhar respostas, rotular conversas |
| **Google Agenda** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Ver sua agenda, criar e mover eventos, encontrar horários livres |
| **Google Drive**    | `drive.file`                                                | Só os arquivos que você escolher ou que o bot criar        |
| **Google Docs**     | `documents`                                                 | Ler e editar documentos                            |
| **Google Sheets**   | `spreadsheets`                                              | Ler e atualizar planilhas                       |
| **Google Slides**   | `presentations`                                             | Ler e editar apresentações                        |
| **Google Contatos** | `contacts.readonly`, `directory.readonly`                   | Procurar pessoas                                     |

O servidor do Gmail do Google não consegue enviar e-mails: o bot escreve rascunhos e você os envia pelo Gmail. Cada app do Google é uma conexão própria, com o próprio consentimento.

::: warning Developer Preview do Google
Os servidores MCP do Google estão em Developer Preview. As chamadas de ferramentas só funcionam depois que o projeto do Google Cloud do seu servidor for inscrito no [Workspace Developer Preview Program](https://developers.google.com/workspace/preview), que precisa de uma conta do Google Workspace. Ao configurar o cliente do Google, ative **Use this client for an AI-powered agent**, ative a API e a API de MCP de cada produto (por exemplo, `gmail.googleapis.com` e `gmailmcp.googleapis.com`) e adicione o seu endereço de redirecionamento.
:::

No Casama Cloud, o Gmail se conecta pelo login do Google do Composio até os servidores do Google ficarem disponíveis para todos.

## Composio e Pipedream

O Composio e o Pipedream fazem login em centenas ou milhares de apps por você, então você nunca lida com as chaves desses apps. O jeito mais rápido é o bloco **Composio** ou **Pipedream** no catálogo: um clique, entre com a sua conta ali, e cada app é conectado na primeira vez que um bot precisar dele.

Se preferir usar a sua própria chave de API ou o seu projeto do Pipedream Connect:

1. Abra **Configurações** → **Integrações** → **Explorar** e role até **Mais formas de conectar**.
2. Toque em **Composio** ou **Pipedream**.
3. Toque em **Obter chave gratuita** para abrir o site do provedor e depois cole a sua chave. O Pipedream precisa de um **ID do projeto**, um **Client ID** e um **Client secret**.
4. Toque em **Conectar**.
5. Toque em **Adicionar um app**, pesquise no diretório do provedor e toque em **Conectar** ao lado de um app. A página de login do próprio provedor abre.

As contas conectadas aparecem com o status: conectada, pendente ou com erro.

Para trabalhos em massa em apps conectados pela conta do Composio do servidor (como limpar muitos e-mails), os bots usam ferramentas em lote quando existem e param para perguntar depois de 40 chamadas pagas de apps em uma única execução, para que um ciclo não acumule cobranças sem ninguém perceber. Sua próxima mensagem começa uma nova cota.

## Adicionar um servidor personalizado

Conecte qualquer servidor MCP, uma especificação OpenAPI ou outro agente de IA.

1. Abra **Configurações** → **Integrações** e toque em **Servidor personalizado**.
2. Escolha um **Tipo**:

| Tipo               | O que você preenche                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **Servidor MCP**     | **URL do servidor** e um **cabeçalho Authorization** opcional                       |
| **OpenAPI**        | **URL da especificação OpenAPI**, uma **URL base** opcional e o nome de um segredo, também opcional  |
| **Agente de IA (A2A)** | **Endereço do agente ou URL do agent card** e um **Token de acesso** opcional          |
| Composio           | Toolkits, como `github, gmail`, e uma chave de API                              |
| Pipedream Connect  | ID do projeto, client ID, client secret e apps                                  |

3. Dê um **Nome**: letras minúsculas, números e sublinhados. As ferramentas dele levam esse nome.
4. Toque em **Salvar** e depois dê o servidor aos bots pela página dele ou por **Integrações deste bot**.

Servidores MCP podem usar Streamable HTTP ou o SSE legado. Para OpenAPI, o nome do segredo se refere a um segredo de **Configurações** → **Avançado** → **Segredos** e é enviado como bearer token.

Um bot também pode adicionar um servidor MCP para si mesmo; veja [Bots que mudam a própria configuração](/guide/bots#bots-that-change-their-own-setup).

Servidores MCP que rodam no seu próprio computador são adicionados pelo app para computador. Veja [Seu próprio computador](/guide/companion). Para agentes, veja [Bots trabalhando juntos](/guide/bots-together).

## Segredos

Um segredo é um token ou senha que um bot pode colocar em uma requisição sem nunca vê-lo. Cada segredo só é enviado aos hosts que você permitir.

1. Abra **Configurações** → **Avançado** → **Segredos** e toque em **Adicionar segredo**.
2. Escolha **Chave ou senha**.
3. Digite um **Nome** em maiúsculas, como `GITHUB_TOKEN`, e o **Valor**.
4. Em **Hosts permitidos**, liste para onde ele pode ir, separados por vírgula, como `api.github.com`.
5. Toque em **Salvar**.

Os bots escrevem `{{secret:GITHUB_TOKEN}}` em uma requisição. O Casama preenche o valor real só quando a requisição vai para um host permitido ou um subdomínio dele, e recusa nos outros casos. Os segredos podem ser usados em `http.request` (cabeçalhos ou corpo) e digitados em páginas web com `browser.fill`. Os valores preenchidos são apagados da saída das ferramentas, então nunca chegam ao modelo nem à linha do tempo.

Proprietários e administradores adicionam segredos. Os administradores também podem guardar segredos no projeto Infisical do próprio espaço de trabalho: **Configurações** → **Configurações do espaço de trabalho** → **Onde os segredos ficam salvos**.

### Quando um bot pede um segredo

Se um bot precisa de uma chave que você não salvou, ele pode pedi-la no chat. Aparece um cartão protegido: “Anna precisa de uma chave do Stripe”, com os hosts para os quais ela serve e o motivo do bot.

1. Cole o valor no campo mascarado. O campo nunca sugere, corrige automaticamente nem aprende.
2. Toque em **Salvar** ou **Recusar**.

O valor vai direto para o cofre, limitado àquele bot e àqueles hosts. O bot só fica sabendo que o segredo foi salvo e como usá-lo. A execução espera até 24 horas por uma resposta.

A pessoa que iniciou a execução ou um administrador pode responder. Um bot só pode pedir hosts de um mesmo domínio, como `api.stripe.com` e `files.stripe.com`. Se já existir um segredo com esse nome, só um administrador pode substituí-lo.

## Códigos de login

Os bots podem entrar em sites que usam códigos de verificação em duas etapas, sem guardar a chave da verificação em duas etapas.

1. Abra **Configurações** → **Avançado** → **Segredos** → **Adicionar segredo** e escolha **Código de acesso**.
2. Cole a chave de verificação em duas etapas do site ou o link otpauth:// em **Chave de configuração, link otpauth:// ou o código que você vê agora**. No celular, toque em **Escanear código QR**. O nome é sugerido a partir do site.
3. Adicione os **Hosts permitidos** e toque em **Salvar**.

Os bots escrevem `{{totp:NAME}}` e recebem o código atual no momento em que a ferramenta roda, só nos hosts permitidos. A chave em si nunca sai do cofre: `{{secret:NAME}}` em um código de acesso é recusado. Um bot também pode pedir um código de acesso no chat, com o mesmo cartão.

Em um pedido de verificação em duas etapas, o bot mostra um cartão de código, nunca um pedido para assumir o controle. Cole a chave de configuração (para o bot conseguir gerar todos os códigos seguintes) ou o código que você vê agora. Uma mensagem que é só um código de 6 a 8 dígitos, enviada enquanto um cartão de código está aberto ou enquanto o bot está fazendo login, também responde a ele, e o chat mostra pontos no lugar dos dígitos. Os códigos de uso único são excluídos quando a execução termina.

Os códigos que um site envia por e-mail durante um cadastro funcionam do mesmo jeito: o bot procura na própria caixa de e-mail, no seu Gmail ou Outlook conectado (uma busca por aquele remetente, desde que a execução começou) e no chat, e recebe só um marcador. O Casama digita o código só no site que o enviou (o mesmo domínio, como `sitegpt.ai` para `app.sitegpt.ai`), uma vez, durante aquela execução.

O Casama suporta códigos baseados em tempo: SHA-1, SHA-256 ou SHA-512, de 6 a 8 dígitos, com períodos de 10 a 300 segundos.

## Gerenciadores de senhas

Os bots podem entrar com logins do 1Password ou do Bitwarden. Eles nunca veem uma senha.

1. Abra **Configurações** → **Configurações do espaço de trabalho** → **Gerenciadores de senhas**.
2. Toque em **Conectar gerenciador de senhas** e escolha um:
   - **1Password**: o seu **Endereço do servidor Connect** e o **Token do Connect** de uma conta de serviço.
   - **Bitwarden**: o seu **Endereço do bw serve** e um **Token de acesso** opcional. Isso usa a Vault Management API do Bitwarden para as coleções da sua organização.
3. Escolha **Apenas eu** ou, se for administrador, **Para todo o espaço de trabalho**.
4. Em **Cofres que os bots podem usar**, marque os cofres ou as coleções. Nada fica disponível até você fazer isso.

O Casama verifica o token antes de salvá-lo e nunca mais o mostra.

Como os bots usam os logins:

- Um bot lista os logins pelo nome, com os sites de cada login e se ele tem códigos de uso único.
- Ele escreve `{{login:Name:username}}`, `{{login:Name:password}}` ou `{{login:Name:otp}}` no `browser.fill`.
- O Casama só preenche o valor quando a página está em um dos sites daquele login ou nos subdomínios deles. Em qualquer outro lugar, ele recusa e cita os sites do login.
- Os valores preenchidos são apagados da saída.

Um gerenciador de senhas **Apenas eu** só funciona em execuções que agem por você, como os seus próprios chats e as suas próprias rotinas.

## Serviços de dados pagos

Os bots podem comprar chamadas avulsas a APIs de dados pagas (lugares, e-mails, SEO e mais) pelo catálogo do Treg.

1. Abra **Configurações** → **Chaves de modelo** (**Chaves de serviço** no Casama Cloud) → **Adicionar chave**.
2. Escolha **Treg** como **Provedor** e cole a sua chave do Treg.

Um bot pesquisa no catálogo, e cada resultado mostra o preço. Comprar uma chamada pede confirmação antes na autonomia padrão, com o serviço e o preço no cartão de aprovação, como “por US$ 0,0040 por chamada”. O Treg cobra direto da sua própria conta, sem acréscimo do Casama, e cada chamada aparece em [Uso](/guide/usage). Uma chamada não pode custar muito mais do que o preço aprovado, e chamadas que falham não são cobradas.

## Plugins

Um plugin reúne habilidades e ferramentas MCP em uma única instalação a partir do GitHub. Abra **Perfil do bot** → **Plugins** para adicionar um. Os servidores dos plugins rodam no computador do bot, nunca nos servidores do Casama. Para criar um, veja [Criar plugins](/develop/plugins).

## Limites

- As conexões do Composio e do Pipedream seguem a documentação pública da API desses provedores e ainda não foram verificadas com contas reais.
- A conexão do Treg segue os guias públicos do Treg e ainda não foi verificada com uma conta real. Comprar chamadas de dados com créditos do Casama Cloud não é oferecido.
- Os apps da galeria não podem usar o login do Google, um cliente de login registrado pelo dono do servidor nem o Composio. Esses apps vêm integrados.
- Um espaço de trabalho guarda até 25 servidores adicionados por chats. Remova um para adicionar outro.
- Um servidor oferecido em um chat que faz login pelo navegador precisa deixar novos apps se registrarem sozinhos (a maioria deixa). Um que não deixa se conecta com uma chave.
- O Bitwarden Secrets Manager não é suportado. Use segredos com nome para segredos de chave e valor.
- No app, um segredo fica disponível para todos os bots do espaço de trabalho. Limitar um segredo a certos bots só é possível pela API.

## Veja também

- [Autonomia e aprovações](/guide/autonomy)
- [Seu próprio computador](/guide/companion)
- [Bots trabalhando juntos](/guide/bots-together)
- [Criar plugins](/develop/plugins)
- [Privacidade e dados](/guide/privacy)
