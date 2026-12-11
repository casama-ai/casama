# Seu próprio computador

O app para computador do Casama no macOS, Windows e Linux pode emprestar sua máquina aos bots que você escolher. Eles podem rodar comandos e editar arquivos nas pastas que você compartilhar, usar um navegador na sua máquina, usar apps do computador e acessar servidores MCP rodando na sua máquina. Use isso quando um bot precisar dos seus arquivos locais, apps ou logins. O bot continua com o próprio [computador](/guide/computers) isolado, e o seu é um segundo lugar onde ele pode trabalhar.

Tudo o que um bot faz na sua máquina aparece na tela e pode ser interrompido, e nada é permitido até você ativar.

## Ativar

1. No app para computador, abra **Configurações → Avançado → Usar este computador para bots**.
2. Toque em **Usar este computador para bots** para parear esta máquina com a sua conta. Ela aparece na lista com o próprio nome (por exemplo, **Olivers iMac**), que você pode mudar.
3. Em **O que os bots podem fazer**, ative só os recursos que você quiser (veja abaixo).
4. Em **Pastas compartilhadas**, toque em **Adicionar pasta** e escolha cada pasta que os bots podem acessar.
5. Em **Bots permitidos**, marque cada bot que pode usar este computador.

A chave no topo liga ou desliga o recurso inteiro sem desfazer o pareamento. O status mostra **Ativado: os bots que você permitir podem usar este computador**, **Conectando…**, **Não foi possível conectar ao Casama; tentando novamente** ou **Desativado**.

Permitir um bot empresta este computador a ele. O bot continua com o próprio computador, e este é um segundo lugar onde ele também pode trabalhar. Desmarcar o bot tira o seu computador dele de novo. O computador aparece nas suas listas de computadores como **Este dispositivo**, com o sistema dele (por exemplo, `macOS 26.2 · This device`) e o que os bots podem usar nele.

## Onde um bot trabalha

Para cada bot que você permitir, você escolhe onde ele trabalha para você. Essa configuração se chama **Onde trabalha**:

- **Automático** (o padrão): o bot escolhe a cada etapa. Ele usa o próprio computador, a menos que a tarefa precise do seu: seus arquivos e projetos locais, seus apps ou coisas em que você está conectado no seu computador. Navegação, pesquisa, rascunhos e qualquer coisa que ele instale ficam no computador dele.
- **Apenas o computador do bot**: o seu computador não é usado de jeito nenhum.
- **Apenas meu computador**: tudo acontece no seu computador, então ele precisa estar ligado. Os arquivos que você anexa no chat continuam indo para o computador do próprio bot, e o bot os lê de lá.

Para mudar, abra o painel do computador do bot pelo chat dele. Quando o bot pode trabalhar no seu computador, uma barra no topo do painel mostra o computador que você está vendo e **Onde trabalha**. Toque nela para alternar o painel entre o computador do bot e o seu (cada um dos seus computadores mostra se está online). A mesma lista termina com **Onde trabalha**. Você também pode mudar isso no perfil do bot, na linha **Seu computador** em **Computador**. Trocar o computador que o painel mostra só muda o que você vê. **Onde trabalha** decide onde o bot trabalha.

### Ver onde uma etapa aconteceu

No chat, uma etapa feita no seu computador leva uma pequena etiqueta com o nome desse computador. Etapas no computador do próprio bot não têm etiqueta. Uma aprovação para algo no seu computador cita o computador no título, por exemplo “Executar um comando no MacBook Pro de Oliver”.

### Caminhos e cópia de arquivos

Se um bot indica um caminho que está no outro lugar, a etapa é recusada e o bot é avisado de em qual lugar o caminho está. Ele então tenta de novo do jeito certo. Você não precisa fazer nada.

Um bot pode copiar um arquivo ou pasta entre o computador dele e o seu, até 50 MB (e 500 arquivos, no caso de uma pasta). Copiar um arquivo do seu computador é a única forma de os seus arquivos saírem da sua máquina por uma ferramenta, então pede confirmação antes para bots em **Perguntar antes de agir**, e para bots na configuração padrão depois que leram conteúdo de fora (uma página web, um e-mail) naquele chat.

### Quando seu computador está desligado

Em **Automático**, o bot continua com o próprio computador e conta a você o que teve que esperar. Nada aparece como quebrado. Em **Apenas meu computador**, você recebe o aviso “seu computador está offline”. O seu próprio computador nunca gasta as horas de computador do seu plano.

### Mantenha-o ativo, até com a tampa fechada

Para os bots, um computador em repouso é um computador desligado. Em **Configurações → Usar este computador para bots → Manter este computador ativo**, escolha:

- **Desligado** (padrão): seu computador entra em repouso como sempre.
- **Na tomada**: ele não entra em repouso sozinho enquanto estiver na tomada. A tela ainda pode apagar. Fechar a tampa ainda faz o computador entrar em repouso.
- **Tampa fechada** (notebooks): ele também continua trabalhando com a tampa fechada enquanto estiver na tomada.

Isso só vale enquanto **Usar este computador** (ou um servidor do Casama neste computador) estiver ativado, e só com o computador ligado na tomada: desligue-o da energia e ele entra em repouso como de costume. Saia do Casama e tudo volta ao normal.

- **Mac:** na primeira vez que você escolher **Tampa fechada**, o macOS pede para você permitir o auxiliar do Casama em **Ajustes do Sistema → Geral → Itens de Início**. O auxiliar só desativa o repouso enquanto o Casama estiver em execução, o Mac estiver na tomada e não estiver superaquecendo. A versão da Mac App Store não pode usar seu Mac para os bots, então não tem esta configuração.
- **Windows:** o Casama altera os valores do seu plano de energia para quando o computador está na tomada (suspender após, hibernar após, ação ao fechar a tampa) e restaura os seus valores quando termina.
- **Linux:** o Casama pede ao systemd que não deixe o computador entrar em repouso, nem ao fechar a tampa, enquanto o Casama estiver em execução.

Deixe um notebook fechado em um lugar onde ele se mantenha fresco, não dentro de uma bolsa.

### Bots que estavam no seu computador antes

Os bots que foram movidos para o seu computador antes desta atualização voltaram para o próprio computador, em **Automático**, e continuam permitidos no seu. O bot avisa uma vez no chat dele. Os arquivos que ele criou no seu computador continuam lá, e os arquivos no computador dele voltam a ficar acessíveis.

### Horas de computador

Um bot em **Automático** liga o próprio computador quando precisa de um, e isso gasta horas de computador (o plano Grátis tem 5 por mês). **Apenas meu computador** evita isso. Em um servidor auto-hospedado sem computadores na nuvem, o seu computador é o único lugar que o bot tem, então ele se comporta como **Apenas meu computador**.

### No app

Em qualquer um dos seus aparelhos, o painel do computador mostra **Conectado** ou **Offline** em vez de acordado ou em repouso. Enquanto ele está conectado, você vê uma captura de tela que se atualiza a cada 5 segundos, e **Arquivos** com as suas pastas compartilhadas. Você mesmo pode abrir, reproduzir e listar arquivos ali, sem um bot; mudar arquivos ainda precisa de um bot que você permitiu. O painel só oferece o que funciona no seu próprio computador, então não há visualização ao vivo, terminal, pontos de restauração nem repouso. Quando ele está offline, o painel diz para abrir o Casama naquele computador e ativar a configuração.

Para parar de vez, toque em **Parar de usar este computador e desvincular** no fim da tela.

::: tip
O app precisa estar rodando e online para os bots acessarem o seu computador. O seu computador nunca entra em repouso como um computador isolado. Quando ele está offline, um bot em **Automático** continua com o próprio computador, e um bot em **Apenas meu computador** recebe um erro claro.
:::

## Recursos

Cada recurso fica desativado até você aprovar.

| Recurso | O que os bots podem fazer |
| --- | --- |
| **Executar comandos (dentro das pastas compartilhadas)** | Rodar comandos de shell. A pasta de trabalho precisa estar dentro de uma pasta compartilhada. |
| **Ler e editar arquivos em pastas compartilhadas** | Ler, gravar e pesquisar arquivos, só dentro das pastas compartilhadas. |
| **Usar um navegador (próprio, separado do seu)** | Controlar uma sessão de navegador própria no seu computador. Ele nunca mexe nas suas outras sessões de navegador. Veja [Navegação](#browsing). |
| **Usar apps do computador** | Abrir e operar apps na sua área de trabalho. |
| **Ferramentas locais (MCP)** | Chamar servidores MCP que você adicionar neste computador. |
| **Mensagens (iMessage)** | Só no Mac. Ler e enviar iMessages para um app de chat do iMessage conectado. |

Ações de alto risco no seu próprio computador, como excluir arquivos fora da pasta de trabalho do bot, pedem sua aprovação em **Perguntar antes de agir** e **Perguntar em ações arriscadas**. Elas rodam sem perguntar quando o bot está em **Agir por conta própria**, quando você tocou em **Permitir sempre** para aquela ferramenta ou quando o espaço de trabalho está com o [acesso total](/guide/autonomy#full-access) ativado.

## Navegação

Por padrão, um bot navega no próprio computador. O seu Chrome (Casama para Chrome) não muda. O navegador separado no seu computador, o que fica por trás de **Usar um navegador**, só é usado quando:

- o bot pede por ele pelo nome, por exemplo para um site que bloqueia o computador dele, ou
- uma página só é servida pelo seu computador (um endereço como `localhost:3000`, ou um na sua rede doméstica) e o bot já trabalhou no seu computador naquele chat, por exemplo depois de iniciar um servidor de desenvolvimento ali.

Com **Apenas meu computador**, toda a navegação acontece nesse navegador separado no seu computador.

## Pastas compartilhadas

Os bots só acessam as pastas que você compartilha. Caminhos de arquivos e pastas de trabalho são verificados contra elas, com links simbólicos resolvidos, então um link não consegue levar um bot para fora de uma pasta compartilhada. Remova uma pasta com o **x** ao lado dela.

## A sobreposição e o Parar

Enquanto um bot age no seu computador, uma barra fica por cima das suas janelas: “{bot} está trabalhando neste computador: {action}”. Toque em **Parar** para cancelar na hora a execução daquele bot. Só os seus próprios chats chegam ao seu computador: o chat de um colega com o mesmo bot nunca chega. O ícone da bandeja (Windows e Linux) lista todos os bots trabalhando, com **Parar**, **Permitir** e **Recusar** (veja [Windows e Linux: a bandeja](/guide/notch#windows-and-linux-the-tray)). No Mac, o notch e a barra de menus mostram isso: veja [Bots no notch e na barra de menus](/guide/notch).

## Servidores MCP locais

Os bots podem usar servidores MCP que rodam na sua máquina, como ferramentas de um app de design ou de um agente de código, sem expô-los à internet. Tokens e valores de ambiente ficam no seu computador.

1. Ative **Ferramentas locais (MCP)** em **O que os bots podem fazer**.
2. Em **Ferramentas locais (MCP)**, toque em **Adicionar servidor MCP local**.
3. Digite um **Nome** e escolha como acessar o servidor:
   - **Um comando**: o **Comando** que o inicia, por exemplo `npx -y @example/mcp-server`. Você pode escolher uma **Pasta de trabalho (opcional)** dentro de uma pasta compartilhada e adicionar valores de **Ambiente**, um `KEY=value` por linha.
   - **Um endereço**: um **Endereço** como `http://127.0.0.1:3845/mcp`, e depois como ele faz login (veja abaixo).
4. Toque em **Adicionar servidor MCP local**.

### Fazer login em um endereço

Em **Login**, escolha o que o servidor pede:

- **Nenhum**: ele não precisa de nada.
- **Token**: cole o token. Ele é enviado como `Authorization: Bearer <token>`.
- **Cabeçalho**: um nome e um valor de cabeçalho, como `X-API-Key`.
- **Navegador**: o Casama abre o seu navegador para você entrar e autorizar, do jeito que o T3 Code e muitos servidores hospedados funcionam. O Casama renova o login sozinho. Se ele expirar, a linha mostra **Precisa entrar** e um bot que tentar usar o servidor mostra um cartão no chat. Toque em **Entrar** na linha, ou no cartão neste computador.

Tokens, valores de cabeçalho e logins ficam no armazenamento seguro do app neste computador. O seu espaço de trabalho só sabe que tipo de login um servidor usa.

### Endereços na sua rede

Um endereço neste computador (`127.0.0.1`, `localhost`, `::1`) funciona do jeito que está. Você também pode adicionar um servidor em outro lugar da sua rede, como `http://192.168.1.20:8080/mcp`, ou um endereço `https` em qualquer lugar. O formulário avisa você antes: os bots que podem usar este computador passam a acessar esse servidor por meio dele. `http` simples só é aceito para endereços da rede local.

Servidores que só falam o transporte HTTP+SSE mais antigo (muitas vezes com um endereço terminado em `/sse`) também funcionam.

### Adicionar de outros apps

Toque no ícone de download (**Adicionar de outros apps**) ao lado de **Adicionar** para encontrar servidores que você já configurou no T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex ou Windsurf. Escolha os que quer adicionar. Se essas configurações só fazem referência a um valor, como `${GITHUB_TOKEN}`, e ele não estiver definido, digite-o. Servidores na internet não vêm marcados por padrão: eles costumam funcionar melhor como uma conexão do espaço de trabalho. O T3 Code é adicionado com login pelo navegador e, se o endereço dele mudar, o Casama acompanha.

### Perguntas de um servidor

Alguns servidores perguntam algo a você no meio de uma tarefa, como em qual ambiente fazer o deploy. A pergunta aparece como um cartão no chat com o formulário do servidor. **Envie** sua resposta ou **Recuse**. A chamada do bot espera até 10 minutos; depois disso, ou se a execução parar, a pergunta é fechada. Só a pessoa que começou o chat ou um administrador do espaço de trabalho pode responder. Sua resposta vai para o servidor e não fica guardada. Isso também funciona para conexões MCP hospedadas.

Como funciona:

- Um servidor baseado em comando é iniciado na primeira vez que um bot o usa e para depois de 10 minutos ocioso.
- Servidores novos ficam ligados aos bots que este computador permite. Só você pode ligá-los a outros bots.
- Eles funcionam do mesmo jeito, seja qual for o computador em que o bot está configurado para trabalhar.
- O comando fica visível para o seu espaço de trabalho. Os valores de ambiente ficam no armazenamento seguro do app e nunca saem da sua máquina.
- Uma chamada pode rodar por até 30 minutos por padrão e continua ativa enquanto o servidor informa progresso. O progresso aparece na linha do tempo do bot, e cancelar a execução cancela a chamada.
- Se o seu computador estiver offline, o bot recebe um erro claro e o servidor continua conectado para a próxima vez.
- Os bots podem usar servidores MCP locais de qualquer aparelho, incluindo celulares e a web, enquanto este computador estiver online. Adicionar um só funciona no app para computador.

Para servidores MCP hospedados e para conectar apps de IA ao Casama, veja [MCP](/guide/mcp).

## Agentes de código

A seção **Agentes de código** lista os agentes de código que o app encontra neste computador: Claude Code (`claude`), Codex (`codex`), o agente de linha de comando do Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) e quaisquer outros da lista do Casama, que vem do servidor, então agentes novos aparecem sem atualizar o app. Os bots podem passar tarefas de programação para eles, e eles rodam com os seus próprios logins nas suas pastas compartilhadas.

Os agentes de código rodam como comandos, então precisam de **Executar comandos** ativado. Se estiver desativado, toque em **Ativar** nesta seção. Um agente com **Permitir** ao lado ainda não rodou neste computador: toque nele uma vez e os bots poderão passar tarefas para ele.

**Adicionar o seu** adiciona um agente que o Casama não lista: um nome, o comando com `{task}`, como ler a resposta dele e um limite de tempo, com um **Testar** que pede a ele para responder “pong”. Seus próprios agentes mostram o rótulo **Seu**, rodam só neste computador e só para você, e ninguém mais no espaço de trabalho pode vê-los ou alterá-los. Veja [Agentes de código](/guide/coding-agents).

## Contexto do computador na Pergunta rápida

Pressione Cmd+Shift+K no macOS ou Ctrl+Shift+K no Windows e no Linux para abrir a **Pergunta rápida** de qualquer lugar. Logo antes de a janela do Casama vir para a frente, o app lê o que você estava olhando:

- o app e o título da janela em primeiro plano,
- o texto que você tinha selecionado (**Texto selecionado**),
- o título e o endereço da aba atual do navegador.

Cada parte aparece como um chip que você pode desativar antes de enviar. As partes que você mantiver são adicionadas depois da sua mensagem. Toque em **Adicionar captura de tela** para incluir uma imagem da sua tela; a janela do Casama sai da frente enquanto a captura é feita, e a imagem é enviada para o computador do bot como um anexo de chat.

O contexto só é lido quando você pressiona o atalho, e é usado uma vez. Ferramentas ou permissões que faltam significam menos contexto, não um erro.

| Plataforma | De onde lê |
| --- | --- |
| macOS | System Events para o app e a janela, a seleção de Acessibilidade e Chrome, Arc, Brave, Edge, Vivaldi, Opera ou Safari para a aba |
| Windows | A janela em primeiro plano, e a UI Automation para a seleção |
| Linux | `xdotool` e a seleção primária |

No macOS, a seleção e o título da janela precisam da permissão de Acessibilidade, a aba do navegador precisa de permissão para controlar o navegador (Automação) e as capturas de tela precisam da permissão de Gravação de Tela.

## Ativar permissões

Quando um bot precisa de uma permissão que você não ativou, como Acessibilidade ou Gravação de Tela no Mac, ele mostra um cartão no chat com um botão para cada uma. Toque em um botão e o Casama mostra o aviso do sistema, ou abre a página exata dos Ajustes do Sistema com a chave. Você sempre liga a chave você mesmo; nada pode ativar uma permissão por você. Cada linha muda para Ativado assim que o computador vê a mudança. A Gravação de Tela passa a valer depois que o Casama reinicia, então a linha dela oferece um botão Reiniciar. Quando tudo estiver ativado, Continuar diz ao bot para seguir em frente.

O cartão funciona em qualquer um dos seus aparelhos: toque nele no celular e a página abre no seu Mac. Agora não faz aquele bot parar de pedir a mesma permissão naquele computador por um dia. Você pode ver e mudar todas as permissões do aparelho em que está em Configurações → Permissões.

## Pesquisar arquivos no seu computador

Quando um bot trabalha no seu computador, ele pode pesquisar arquivos, só dentro das suas pastas compartilhadas. Ele usa o Spotlight no macOS, o índice da Pesquisa do Windows no Windows e o `locate` (ou `find`) no Linux. Os resultados são filtrados de novo pelas suas pastas compartilhadas no servidor antes de o bot vê-los.

## Pastas monitoradas e atividade

Dois recursos relacionados ficam em **Configurações → Avançado → Conexões do dispositivo**:

- **Pastas monitoradas**: um arquivo novo em uma pasta que você escolher pode iniciar uma rotina, como “arquivar PDFs novos em Downloads”. O app espera o arquivo parar de crescer e ignora downloads incompletos e arquivos ocultos. Só os nomes da pasta e do arquivo são compartilhados. Veja [Rotinas](/guide/routines#device-triggers).
- **Atividade no computador** (desativada por padrão): um resumo por hora de quais apps você usou e por quanto tempo, para resumos de fim de dia e controle de tempo. Nunca inclui seleções, capturas de tela ou teclas digitadas. Veja [Aparelhos](/guide/devices).

## iMessage

O iMessage não tem API para bots, então o seu próprio Mac faz o trabalho.

1. No seu Mac, em **Configurações → Avançado → Usar este computador para bots**, ative **Mensagens (iMessage)**.
2. Dê ao Casama o Acesso Total ao Disco nos Ajustes do Sistema do macOS, para ele poder ler o seu histórico do Mensagens.
3. Conecte um app de chat do iMessage no bot. Veja [Apps de chat](/guide/chat-apps).

O Casama procura mensagens novas a cada minuto pelo seu Mac e envia as respostas com AppleScript. A primeira verificação só registra de onde começar, então mensagens antigas nunca são respondidas. Só o dono do Mac pode conectá-lo, e só para um bot permitido naquele Mac.

## Limites

- O seu próprio computador não tem visualização ao vivo, terminal, pontos de controle nem repouso. Isso precisa de um computador isolado.
- O iMessage é só texto (sem anexos nem imagens), e chats em grupo não são suportados.
- Agentes de código e servidores MCP locais precisam do app para computador rodando e online. Com **Apenas o computador do bot**, os agentes de código no seu computador também não são usados.
- No Mac, isso precisa do app de [casama.ai/download](https://casama.ai/download). A versão da Mac App Store roda no sandbox da Apple, que não permite rodar comandos nem abrir um navegador fora do app, então ela não consegue emprestar o seu Mac aos bots. Veja [qual app para Mac baixar](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Ainda não: a aba do navegador no Windows no contexto da Pergunta rápida, e o Calendário e os Lembretes do macOS.

## Veja também

- [Computadores](/guide/computers)
- [Agentes de código](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Apps de chat](/guide/chat-apps)
- [Aparelhos](/guide/devices)
