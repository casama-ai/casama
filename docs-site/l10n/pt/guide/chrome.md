# Casama para Chrome

O Casama para Chrome conecta seu navegador aos seus bots do Casama. Pergunte a um bot sobre a página em que você está, mande coisas para ele guardar ou trabalhar, e responda ao que seus bots precisam sem abrir o app. Ele funciona no Chrome e nos navegadores que instalam pela Chrome Web Store (Brave, Arc, Vivaldi, Opera). Também existe para [Edge e Firefox](#edge-and-firefox).

Ele só lê uma página quando você pede: quando você começa uma mensagem sobre ela, ativa um chip, usa o menu dele ou um atalho, ou salva a página. Trocar de aba só atualiza os chips com o endereço e o título da nova aba. Nada é lido em segundo plano, e nada sai do seu navegador até você enviar ou salvar.

## Instalar e entrar

1. Instale o **Casama** pela [Chrome Web Store](https://casama.ai/get/chrome) (ou pelo [Edge Add-ons](https://casama.ai/get/edge) no Microsoft Edge) e depois fixe-o na barra de ferramentas pelo menu da peça de quebra-cabeça.
2. As Configurações da extensão abrem. Leia o que ela envia e toque em **Concordar e continuar**.
3. Escolha onde ela pode ler páginas (veja [Acesso aos sites](#site-access)). **Em todos os sites** é o recomendado.
4. Entre de uma destas três formas:
   - **Pelo app web**: em [app.casama.ai](https://app.casama.ai), abra **Entrar em outro dispositivo** e toque em **Conectar Chrome**. O app web passa o login para a extensão.
   - **Com um link de login**: no app, toque em **Entrar em outro dispositivo**, copie o link e cole-o na extensão.
   - **Com um código por e-mail**: digite seu endereço de e-mail e depois o código de seis dígitos.

Para usar um servidor auto-hospedado, toque em **Alterar** ao lado do servidor antes de entrar e digite o endereço dele. Você pode adicionar mais contas e servidores depois pelo menu **Conta**, e trocar de espaço de trabalho por ali também.

## O painel lateral

Clique no botão do Casama na barra de ferramentas, ou pressione <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, para abrir o painel lateral. Ele tem quatro abas.

### Chat

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Escolha um bot ou chat em grupo e uma conversa no topo, digite e pressione <kbd>Enter</kbd>. Você também pode trocar de espaço de trabalho direto pelo cabeçalho do painel. A resposta chega aos poucos com uma linha do tempo de ferramentas que pode ser recolhida (incluindo em qual lugar do computador o bot trabalhou), cartões ricos e com dados ao vivo (clima, voos com monitoramento de preço, hospedagens, produtos, encomendas, gráficos, tabelas, listas de verificação, pedidos e mais) e cartões de assumir o controle / compartilhar login, de segredo e de MCP no chat, direto na conversa. **Parar** encerra uma resposta. Abaixo de uma resposta, **Copiar** a copia, **Ler em voz alta** a reproduz (com um botão para parar), e você pode **Editar**, **Gerar novamente**, criar um **Branch**, **Excluir** ou **Denunciar** mensagens. Passe o mouse sobre uma mensagem e clique na carinha para reagir com um de seis emojis; clique em um chip de reação para adicioná-la, ou no seu para retirá-la (veja [Reações](/guide/chat#reactions)). Enquanto um bot usa a tela de um computador na nuvem, um **Cartão de tela** que pode ser recolhido, com um cursor animado do bot, aparece acima do chat.

Acima da caixa, chips mostram o que vai junto com a sua mensagem:

| Chip | O que envia | Ativado por padrão |
|---|---|---|
| **Página** | O endereço e o título da aba | Sim |
| **Seleção** | O texto que você selecionou, até 8.000 caracteres | Sim |
| **Texto da página** | O texto legível da página, até 60.000 caracteres. Em um PDF, é **Texto do PDF**; em um vídeo do YouTube, é **Transcrição**, com o ponto do vídeo em que você está | Não |
| **Captura de tela** | O que está visível na aba | Não |

Toque em um chip para ativá-lo ou desativá-lo nesta mensagem; mude os padrões nas Configurações. Quando você começa a escrever, cada chip mostra o tamanho, já que uma página longa é muita coisa para um bot ler e gasta mais créditos. O chip de seleção também aparece nessa hora, se você tiver selecionado algo.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Adicione arquivos com **Anexar**, colando uma imagem ou soltando arquivos ou imagens da página no painel. **Região** permite arrastar uma caixa sobre a página para enviar só aquela parte. **Microfone** escreve o que você fala (as Configurações pedem acesso ao microfone uma vez).

Abaixo de cada mensagem que você enviou, **O que foi enviado** lista exatamente o que foi junto com ela e leva à linha do tempo da execução no app.

Mais na caixa:

- Digite **/** para ver seus [comandos de página](#page-commands) e as habilidades do bot; escolha um para preencher a caixa.
- Digite **@** para mencionar um app conectado (`@App`), um bot (`@Bot` em chats em grupo) ou adicionar outra aba aberta ou grupo de abas à mensagem. O Chrome pede uma vez para deixar o Casama ver os títulos das suas abas; uma aba só é lida quando você a escolhe.
- **Apontar** permite clicar em uma tabela, um botão ou uma parte da página para dizer “isto”.
- Quando você selecionou um texto e o modelo de IA integrado do Chrome está no seu computador, **Neste computador** oferece Resumir, Explicar e Traduzir. A resposta é feita no seu computador e nada é enviado. Sem o modelo, essas opções não aparecem.
- **Enviar menos de páginas longas** (ativado por padrão nas Configurações) reduz uma página longa, no seu computador, às partes que correspondem à sua pergunta antes de enviá-la. “O que foi enviado” avisa quando isso aconteceu.

**Chamada** no topo inicia uma chamada ao vivo com o bot enquanto você olha a página. O bot sabe o endereço e o título da página (quando o chip Página está ativado), e o que foi dito é salvo na conversa quando você desliga.

Quando você volta a uma página sobre a qual conversou ou que destacou, **Esta página antes** avisa. Toque em **Mostrar** para listar esses chats e destaques; só então o painel consulta o seu servidor.

### Caixa de entrada

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Filtre por **Tudo**, **Precisa de você**, **Resumos** ou **Atualizações**. O resumo de hoje fica no topo, seguido de tudo o que espera por você: pedidos para assumir o controle (com **Compartilhar login**), etapas esperando aprovação (com prévias dos argumentos sem dados sensíveis e selos do lugar no computador: **Aprovar**, **Recusar** ou **Permitir sempre**), segredos que os bots pediram, propostas de habilidades, sugestões (com prazo e **Não sugerir de novo**), atualizações com o estado de leitura e execuções em andamento com **Parar**. O indicador do botão na barra de ferramentas conta o que está esperando.

### Biblioteca

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Salve a página na [Biblioteca](/guide/library) como **Markdown**, **PDF** ou **Captura de tela**, dentro de um projeto, se você escolher um. Um PDF é uma cópia limpa e legível do texto da página; as imagens continuam como links. Navegue pelas suas criações com busca, filtros de tipo (**Imagens**, **Documentos**, **Notas**, **Arquivos**), miniaturas de capa, exclusão, e tarefas abertas que você pode marcar como feitas ali mesmo. Abaixo disso, envie a página para um bot: **Adicionar página ao conhecimento**, **Adicionar o site inteiro** ou **Criar uma tarefa**. Os salvamentos feitos offline esperam e são enviados quando você voltar.

### Mais

**Esta página:** **Traduzir a página** (ali mesmo, no seu computador, quando o Chrome consegue; caso contrário, o bot traduz no chat), **Ler a página em voz alta** com a voz do seu computador, **Monitorar parte desta página** (clique na parte, como um preço, e o bot avisa quando ela mudar; o seu servidor verifica páginas públicas, sem os seus cookies, então uma página que exige login não pode ser monitorada assim; um monitoramento termina sozinho depois de 90 dias, você pode manter até 25 ao mesmo tempo, e pode pausar ou encerrar os que criou nos monitoramentos do bot), **Ler para mim mais tarde** (o bot resume a página no seu próximo resumo) e **Enviar estas abas** (o grupo de abas em que você está, ou as abas desta janela, vão com a sua próxima mensagem).

Abaixo disso: pesquise suas conversas, execute ou pause rotinas, acompanhe o computador na nuvem de um bot (**Visualização ao vivo**: **Assistir** aqui, **Destacar** em uma janela pequena com vídeo WebRTC ao vivo opcional em computadores, ou **Assumir o controle no Casama**), veja seus créditos, a contagem regressiva do limite diário, o **Usar recarga** com um clique, as horas de computador e as chaves de provedores próprios conectadas, e abra as Configurações.

**Gravar** na caixa do chat grava a aba em que você está, com o som, por até dois minutos (aperte de novo para parar). O Chrome mostra que a aba está sendo compartilhada enquanto grava; o vídeo vai com a sua próxima mensagem. Fechar o painel para a gravação.

## Nas páginas

Com o acesso aos sites em todos os sites ou nos sites que você escolher, o Casama pode adicionar algumas coisas às páginas. Cada uma tem a própria chave nas Configurações, em **Nas páginas**, e nenhuma lê nada até você tocar nela.

- **Barra de seleção** (desativada até você ativar): selecione um texto e uma pequena barra oferece Perguntar, Explicar, Resumir, Traduzir, Destacar e seus primeiros comandos de página.
- **Botão de escrever** (desativado até você ativar): em uma caixa de texto, o botão redondo **C** oferece Rascunhar, Reescrever, Encurtar e Responder com a minha voz. O texto do bot é colocado na caixa para você revisar e enviar você mesmo. <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> em uma caixa de texto faz o mesmo.
- **Ajudantes de site**: em vídeos do YouTube (resumo, capítulos), conversas do Gmail (resumo, rascunho de resposta), pull requests e issues do GitHub (resumo, notas de revisão), resultados de busca (uma resposta), threads longas no X, LinkedIn e Reddit, e páginas de compras (comparar, monitorar o preço). Se um site muda a página e um ajudante não acha mais o lugar dele, o ajudante se esconde.
- **Destaques**: **Destacar** na barra de seleção guarda o texto. Ele aparece de novo na sua próxima visita, e seus bots conseguem encontrá-lo quando você pergunta sobre algo que leu.

## Comandos de página

Prompts salvos que você executa com **/** no painel, como “tldr: Resuma esta página em três tópicos para a minha equipe”. Adicione e exclua comandos nas Configurações, em **Comandos de página**. Eles ficam guardados na sua conta, então todo navegador em que você entra os tem.

O menu do botão direito também tem **Enviar o arquivo deste link para o computador do bot** (só arquivos públicos, para o computador do próprio bot), **Ler para mim (no meu próximo resumo)** e **Monitorar mudanças em parte desta página**.

## Botão direito, atalhos e barra de endereço

Clique com o botão direito em uma seleção, um link, uma imagem ou na página para ver as ações do **Casama**: perguntar, explicar, resumir, traduzir ou reescrever uma seleção; lembrar dela; salvar uma nota, link, imagem ou a página na Biblioteca; adicionar a página ao conhecimento de um bot; criar uma tarefa.

| Atalho | Faz |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Abrir o painel lateral |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | Perguntar sobre a seleção |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Capturar parte da página |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> | Salvar a página na Biblioteca |

Mude os atalhos em `chrome://extensions/shortcuts`.

Na barra de endereço, digite `ca`, um espaço e depois a sua pergunta para perguntar ao último bot que você usou.

## Notificações

Quando um bot precisa de você ou termina algo, o Chrome mostra uma notificação. Uma aprovação tem os botões **Aprovar** e **Recusar** na própria notificação; clique em qualquer outro lugar dela para abrir o painel. Desative as notificações nas Configurações da extensão. Seu navegador aparece na lista de aparelhos nas Configurações, onde **Sair de todos os lugares** desconecta todos os navegadores e aparelhos de uma vez.

## Acesso aos sites

O Chrome só deixa uma extensão ler uma aba com a sua permissão. Escolha uma opção nas Configurações:

- **Em todos os sites** (recomendado): o painel acompanha você de aba em aba e pode ler a aba em que você está quando você pede.
- **Nos sites que você escolher**: o mesmo, mas só nos sites que você listar.
- **Quando você clicar**: a extensão só pode ler uma aba depois que você clica no botão dela, ou usa o menu dela ou um atalho ali. Quando ela não pode, o painel mostra **Permitir neste site**.

Seja qual for a opção, ela só lê quando você pede.

## Páginas que ela nunca lê

- As páginas do próprio Casama, incluindo o endereço do seu próprio servidor, se você usa auto-hospedagem.
- Qualquer página com um campo de senha ou de cartão. Capturas de tela e salvamentos também pulam essas páginas.
- Sites de bancos e pagamentos, saúde, gerenciadores de senhas e documentos do governo, por padrão.
- Sites na sua **lista de bloqueio** nas Configurações, um por linha.

Nesses sites, os chips dizem por que nada é enviado.

## Privacidade

O que você envia passa a fazer parte da conversa no seu servidor do Casama, como qualquer mensagem. A extensão guarda seu login e suas configurações só neste navegador e nunca os sincroniza com seus outros computadores. Veja [Privacidade e segurança](/guide/privacy) e a [política de privacidade](https://casama.ai/privacy#chrome).

## Bots no seu navegador

Os bots que você escolher podem abrir páginas e agir neste navegador, onde você já está conectado aos seus sites, então eles nunca precisam das suas senhas.

**Pareie.** No painel, abra **Mais**, escolha os bots em **Seu navegador** e toque em **Deixar os bots usarem este navegador**. O navegador então aparece no app em Configurações, Conexões do dispositivo, onde você também pode desfazer o pareamento. Um proprietário do espaço de trabalho pode desativar isso para todos nas configurações do espaço de trabalho.

**Qual navegador um bot usa.** Um chat que você inicia pela extensão usa o seu navegador enquanto ele está online; os outros chats usam o computador do próprio bot. Diga “no meu navegador” para pedir o seu. Uma rotina ou um monitoramento de página pode ser configurado para usar o seu navegador e para esperar por ele (ou usar o computador do bot) quando ele estiver offline. Só quem criou uma rotina pode apontá-la para o próprio navegador: se outra pessoa a editar, ela volta para o computador do bot. Um monitoramento de página roda sozinho, então só lê sites que você definiu como **Permitir sempre** e nunca pergunta.

**O que você vê.**

- Cada bot trabalha no próprio grupo de abas, com o nome dele, normalmente recolhido enquanto você navega. Ele só vê as abas daquele grupo: arraste uma aba para dentro para compartilhá-la, arraste para fora para retomá-la.
- Uma aba em que um bot está trabalhando tem uma moldura colorida e um banner com **Parar**.
- O Chrome mostra uma barra dizendo que o Casama começou a depurar este navegador. É assim que os bots clicam e digitam. O **Cancelar** dela também para o bot.
- A aba **Mais** do painel lista as etapas de cada bot conforme ele avança, com **Parar**.

**Assumir o controle.** Clique ou digite na aba e o bot pausa (“Você assumiu o controle”). Toque em **Devolver o controle** no banner ou no painel quando terminar.

**O que pede sua confirmação antes.** Uma pequena janela do Casama (e uma notificação) pergunta antes de:

- um bot usar um site pela primeira vez: **Permitir só desta vez**, **Permitir sempre** ou **Nunca**;
- um clique que envia, exclui, publica, compartilha ou faz login, ou a tecla Enter de um formulário que faz isso;
- apertar Enter (ou Ctrl ou Cmd com Enter) em uma caixa de texto fora de uma caixa de busca, já que caixas de chat e de comentário enviam assim;
- digitar em outro site um texto que leu em um site;
- colocar um arquivo no campo de upload de uma página.

Sem resposta em 5 minutos conta como não.

**O que os bots nunca fazem.** Compras, mudanças de senha, campos de senha, números de cartão e códigos de uso único ficam com você: o bot para e diz o que falta. As páginas do próprio Casama ficam sempre bloqueadas, então um bot não consegue aprovar as próprias etapas. Sites de bancos e pagamentos, saúde, gerenciadores de senhas e documentos do governo também ficam bloqueados; você pode deixar os bots pedirem para usar um desses tipos em **Configurações**, em **Seu navegador**, onde também lista os sites que eles podem usar sem perguntar e os sites que nunca podem usar. Sua lista de bloqueio vale para os bots também. Texto que uma página esconde das pessoas (invisível, fora da página, minúsculo) fica de fora do que o bot lê.

**O que mais ele pode fazer.** Ler a página, preencher formulários (com Sobre você, a memória ou um arquivo), copiar tabelas para um CSV, baixar arquivos com o seu login para a Biblioteca, colocar arquivos da Biblioteca em campos de upload, responder a diálogos da página e, para desenvolvedores, ler o console e as requisições de rede da aba.

**Parar.** Qualquer uma destas ações para na hora o trabalho do bot no seu navegador e cancela a tarefa dele: o **Parar** do banner, **Parar** no painel, o **Cancelar** do Chrome, fechar o grupo de abas do bot ou desfazer o pareamento. Se o navegador perder a conexão, a etapa em andamento termina e o bot continua quando a conexão voltar.

**Ensinar mostrando.** Em **Seu navegador**, escolha um bot e toque em **Ensinar nesta aba**, e então faça a tarefa uma vez. O Casama grava as páginas que você abre pelo endereço, o que você clica e o que você digita (nunca senhas) e escreve uma habilidade; **Salvar habilidade** a guarda. As etapas são repetidas no seu navegador sem o modelo.

**Para administradores.** As políticas corporativas do Chrome podem definir `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` e `ExtensionDisabled` para o Casama para Chrome.

Injeção de prompt: uma página pode tentar convencer um bot a fazer algo. As confirmações acima, o filtro de texto oculto e os lugares bloqueados tornam isso muito mais difícil, mas não impossível, então fique de olho no que um bot faz em sites importantes.

## Este navegador como aparelho

Os bots que você permitir podem perguntar algumas coisas a este navegador de qualquer lugar: Telegram, seu celular, uma rotina. Cada uma fica desativada até você ativá-la em **Configurações**, em **Este navegador como aparelho**, e o Chrome pede a permissão dela nessa hora.

- **A aba em primeiro plano:** para “o que estou vendo?”. O endereço, o título, a sua seleção e, com acesso ao site, o texto dela. Lida só quando um bot pergunta, nunca guardada. A pergunta rápida do app para computador no Windows e no Linux também a usa, para saber em qual aba você está.
- **Histórico e favoritos:** para “o artigo que li semana passada”. Só as páginas que correspondem à busca são enviadas, no máximo 50; nunca guardadas.
- **Iniciar rotinas:** uma rotina pode começar quando você abre um site indicado nela, quando um download termina ou quando você adiciona um favorito. Só esses eventos são enviados, e só quando uma das suas rotinas começa com eles. Sites de bancos, saúde, gerenciadores de senhas e documentos do governo, e os do próprio Casama, nunca iniciam rotinas.
- **Resumo de atividade:** minutos por site, por hora (só nomes de sites, nunca páginas ou títulos), para resumos de fim de dia. Guardado por 30 dias.

Quais bots podem perguntar fica no app em Configurações, Conexões do dispositivo, onde você pode impedir um bot de perguntar. **Apenas modelos privados** envia o que este navegador compartilha, e o conteúdo de páginas que você envia pelo painel, só para bots cujos modelos rodam todos de forma privada; caso contrário, o modelo integrado do Chrome responde neste computador quando consegue (“Nada foi enviado”), ou nada é enviado.

**Trazer seus favoritos** coloca seus favoritos (e a lista de leitura) no conhecimento de um bot como uma lista de títulos e endereços, uma única vez. Nada é sincronizado depois disso.

**Notas de reunião a partir das legendas**, onde o seu espaço de trabalho tiver esse recurso: em uma chamada do Google Meet, abra a aba **Mais** do painel e toque em **Fazer notas a partir das legendas** depois de avisar os outros (há uma nota para colar no chat do Meet). Um banner aparece na sua tela enquanto isso roda. Ative as legendas no Meet antes: as notas vêm delas, e nenhum áudio é gravado. **Parar e escrever notas** envia a transcrição para o bot; **Parar sem enviar** não envia nada. Gravar o que os outros dizem pode exigir o consentimento deles onde você está.

## Agentes de código no seu navegador

Quando um bot roda o Claude Code ou o Codex no seu computador e este navegador está pareado e permite esse bot, o agente de código pode abrir páginas no seu navegador para conferir o trabalho, incluindo endereços locais como `http://localhost:3000`. Ele trabalha no grupo de abas do bot sob as mesmas regras do bot: as mesmas confirmações, os sites bloqueados e o Parar. O acesso dele termina quando a tarefa do bot termina.

## Edge e Firefox

**Edge**: instale o **Casama** pelo [Edge Add-ons](https://casama.ai/get/edge). É a mesma extensão, com o painel lateral e tudo o que está nesta página. Duas diferenças: o Edge não tem serviço de push para extensões, então as notificações de aprovação chegam em até um minuto, e não na hora, e outras novidades (o resultado de uma rotina, a mensagem de um bot) aparecem no painel e no indicador da barra de ferramentas sem notificação; e as respostas rápidas no seu computador usam o modelo integrado do próprio Edge, quando o seu Edge tem um.

**Firefox** (140 ou mais recente): instale o **Casama** pelo Firefox Add-ons. Ele cobre perguntar sobre páginas, salvar, comandos de página, o menu do botão direito, atalhos e a Caixa de entrada. Ele não tem [bots no seu navegador](#bots-in-your-browser) (o Firefox não tem interface para isso), [este navegador como aparelho](#this-browser-as-a-device), gravação de aba, notas de reunião nem os recursos [nas páginas](#on-pages) (a barra de seleção, o botão de escrever, os ajudantes de site e os destaques): o Firefox não consegue manter o login da extensão fora do alcance dos scripts que rodam nas páginas. Além disso:

- O painel é a barra lateral do Firefox. O botão da barra de ferramentas e <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> a abrem.
- Entre com um link de login ou um código por e-mail. Não há a etapa **Conectar Chrome**: o Firefox não deixa uma página web passar um login para a extensão.
- As notificações de aprovação não têm os botões **Aprovar** e **Recusar**. Clicar em uma abre a aprovação no app web, e elas chegam em até um minuto. Outras novidades aparecem na barra lateral e no indicador.
- **Ler em voz alta** toca na barra lateral, então para quando você fecha a barra lateral.
- Na instalação, o Firefox mostra o que a extensão envia ao seu servidor do Casama: seu login, suas mensagens e o conteúdo das páginas que você envia. Trazer os favoritos pede permissão à parte.

