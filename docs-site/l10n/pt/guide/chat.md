# Conversando com um bot

Um chat é onde você passa trabalho para um bot e vê tudo acontecer: as respostas dele, cada etapa que ele faz, os arquivos que cria e qualquer pergunta que tenha para você. Cada bot mantém as próprias conversas, e o que ele aprende em um chat pode lembrar nos outros.

## Começar uma conversa

1. Selecione um bot na barra lateral (no celular, toque nele em **Chats**).
2. Digite no campo de mensagem e envie.

No computador, o Casama abre o último chat que você deixou aberto, pronto para digitar.

Abrir um bot leva você ao seu chat **Geral** com ele. É ali que vocês conversam no dia a dia, e onde o bot entra em contato: resumos da manhã, resultados de rotinas e sugestões chegam ali.

O trabalho que precisa de um espaço próprio roda em um **tópico**:

- **Fazer** em uma sugestão abre um tópico onde o bot faz o trabalho, e depois ele publica um resultado de uma linha no Geral, com um link para o tópico.
- Para começar um tópico você mesmo, selecione **Novo tópico**.
- Tópicos com alguma coisa acontecendo aparecem como chips no topo do Geral. **Precisa de você** vem primeiro, depois aqueles em que o bot está trabalhando.
- **Todos os tópicos** lista cada um deles. Tópicos parados há uma semana vão para **Anteriores**.
- Dentro de um tópico, o chip **Geral** leva você de volta.

Tópicos novos ganham um título a partir das primeiras mensagens. Para renomear ou fixar um tópico, abra **Tópicos** no menu **Mais** (**…**) do chat e use o menu da linha dele: **Renomear**, **Fixar** ou **Desafixar**. Tópicos fixados ficam perto do topo, depois do Geral e de tudo o que precisa de você, e nunca vão para **Anteriores**. O Geral não pode ser renomeado nem fixado.

Chats longos continuam rápidos e baratos: quando o histórico de um chat passa de uns 16.000 tokens, o bot mantém a parte mais recente palavra por palavra e um resumo do resto.

Um chat aberto fica ao vivo em todos os aparelhos. Uma mensagem que você envia pelo celular aparece, com a resposta do bot chegando aos poucos, no seu notebook com o mesmo chat aberto, e o mesmo vale para um colega em um chat compartilhado ou para uma rotina que publica nele. A lista de bots também se atualiza ao vivo, então um bot criado em um aparelho aparece nos outros.

No computador e na web, **Enter** envia e **Shift+Enter** começa uma nova linha. No celular, use o botão de enviar. Uma mensagem que você ainda não enviou fica guardada como rascunho, na web também, até você enviá-la ou sair.

## Enquanto o bot trabalha

Um bot primeiro diz em uma linha curta o que vai fazer e depois trabalha em silêncio, enquanto cada ferramenta que ele usa (um comando, um arquivo, o navegador, uma pesquisa na web) aparece como uma etapa no chat. Linhas curtas de progresso depois da primeira ficam guardadas, a menos que passe um minuto de silêncio (ou a nota seja longa), para o chat ficar limpo enquanto a lista de etapas mostra o progresso. Execuções mais longas recolhem as etapas anteriores em **Mostrar … etapas anteriores**.

- **Parar** encerra a execução atual. Ele aparece no lugar de **Enviar** enquanto o campo de mensagem está vazio. Um pedido interrompido continua interrompido: o bot não o retoma na sua próxima mensagem, a menos que você peça de novo.
- **Atividade** (abra o menu **Mais** e depois **Perfil do bot** → **Avançado** → **Atividade**) lista todas as execuções do bot. Cada execução abre uma **Linha do tempo de execuções** com todos os eventos, o custo e os tokens.
- Se uma execução falha, o chat diz o motivo em palavras simples, com **Detalhes** e **Abrir linha do tempo de execuções**.
- Se uma execução usar todas as etapas ou todo o tempo, o bot ainda responde com o que conseguiu fazer, o que o travou e o que ele sugere, e **Continuar** aparece abaixo da resposta para você retomar de onde ele parou com um toque.
- Pergunte a um bot o que ele está fazendo a partir de outro chat e ele sabe do trabalho que está fazendo em outros lugares.

### Mandar mais enquanto ele trabalha

Você não precisa esperar. Em um chat com um bot, comece a digitar enquanto ele trabalha e **Parar** vira **Enviar**. Sua mensagem entra na execução em andamento: antes da próxima etapa, o bot a lê, marcada como enviada enquanto ele trabalhava, e decide se a incorpora, se muda para ela ou se termina primeiro. Se a execução acabar antes de ele ver sua mensagem, a mensagem ganha uma execução própria em seguida.

Os chats em grupo funcionam de outro jeito: cada mensagem ali inicia novas execuções para os bots que ela aciona. Veja [Chats em grupo](/guide/group-chats).

## Anexar arquivos

1. Selecione **Anexar** e depois **Arquivos**, **Biblioteca de fotos** ou **Tirar foto**. No computador e na web, você também pode soltar arquivos no chat ou colar uma imagem com **Cmd+V** (macOS) ou **Ctrl+V**. No Android, você pode compartilhar uma imagem, vídeo ou arquivo de outro app para o Casama.
2. Os arquivos são enviados na hora para `~/workspace/uploads` no computador do bot. O envio espera até eles terminarem.
3. Escreva sua mensagem e envie.

| Regra | Limite |
| --- | --- |
| Arquivos por mensagem | 10 |
| Tamanho de um arquivo | 25 MB |
| Imagens também mostradas a modelos com visão | As 4 primeiras, até 5 MB cada |

Todo modelo vê a lista de arquivos anexados (caminho, nome, tipo e tamanho) e pode abri-los no computador dele. **Biblioteca de fotos** está disponível no celular e no macOS, e **Tirar foto** no celular. Um bot sem computador não aceita anexos. Os arquivos vão para o computador padrão do bot, ou então para o computador próprio dele, ou então para o computador da equipe; nunca para outro computador do espaço de trabalho.

## Arquivos que o bot compartilha

Quando um bot cria um arquivo, ele o indica pelo caminho no computador dele, como `[report.md](workspace/report.md)`. Esses arquivos aparecem abaixo da resposta: imagens (PNG, JPEG, GIF, WebP) como miniaturas, e documentos, dados, código, arquivos compactados, áudio e vídeo como cartões de arquivo, até 8 por resposta.

Imagens e vídeos que um bot gera aparecem abaixo da resposta automaticamente, mesmo quando o bot não tem computador. Vídeos no computador de um bot mostram o primeiro quadro e a duração assim que o computador acorda; olhar para eles nunca acorda um computador em repouso.

O próprio Casama verifica cada pedido de imagem e vídeo antes de criá-lo, seja qual for a chave ou o modelo que o bot usa: ele não cria conteúdo sexual envolvendo menores, imagens sexuais ou de nudez de pessoas reais (inclusive a partir de uma foto que você envia), nem violência explícita e gore, e o bot diz a você o motivo.

Toque em um arquivo para abrir a prévia e depois escolha **Abrir**, **Salvar** ou **Compartilhar**. Arquivos sem prévia ainda podem ser abertos ou salvos. Tudo o que um bot cria no computador dele também fica em **Arquivos**; veja [Computadores](/guide/computers). Os arquivos que uma resposta indica também ficam guardados na [Biblioteca](/guide/library). Se a resposta de um bot indica um arquivo que não existe, o Casama faz o bot corrigir a resposta antes que você a veja.

## Editar imagens e documentos sem computador

Um bot pode trabalhar em uma imagem ou documento pelo chat mesmo sem ter computador, ou quando usa o seu próprio computador e você não compartilhou nenhuma pasta. A nova cópia aparece abaixo da resposta dele, e o original fica como estava.

- **Imagens:** recortar para uma caixa ou formato (quadrado, 16:9, 4:5 e assim por diante), redimensionar, girar, espelhar, converter entre PNG, JPEG e WebP ou gerar um arquivo menor. Os dados de localização e da câmera são removidos da cópia.
- **Documentos:** ler o texto de um PDF, arquivo do Word (.docx), CSV, Markdown, HTML ou arquivo de texto. PDFs escaneados não têm texto para ler.
- **PDFs:** juntar PDFs e fotos em um PDF (recibos, digitalizações), manter, reordenar ou descartar páginas, girar páginas ou dividir um PDF em partes.
- **Novos arquivos PDF e Word:** peça algo “em PDF” ou “como documento do Word” e o bot escreve: títulos, listas, tabelas, citações, código e imagens do chat, com números de página. Chinês, japonês e coreano também funcionam.
- **QR codes:** criar um para um link, um texto ou uma rede Wi-Fi, ou ler o que está em uma foto.

Cada arquivo pode ter até 50 MB, e imagens até uns 50 megapixels. Fotos HEIC do iPhone precisam do computador do bot. Mudanças em vídeo também precisam do computador dele.

Um bot também pode gerar áudio falado, como uma narração, que toca abaixo da resposta dele. Veja [Voz e chamadas](/guide/voice#bots-that-make-spoken-audio).

## Cartões interativos

Para escolhas e formulários curtos, um bot pode mostrar um cartão interativo no chat em vez de pedir que você digite: botões, chips de opções, alguns campos. A entrevista de configuração e o chat de boas-vindas usam esses cartões.

- Toque em um botão ou preencha os campos e envie. Sua resposta é enviada como uma mensagem normal que resume o que você escolheu.
- Uma lista de respostas vem com letras (A, B, C…). Um cartão com duas ou mais perguntas faz uma de cada vez: responda e toque em **Próximo**, ou em **Pular**; a última etapa tem o botão do próprio cartão.
- Um cartão respondido fica na conversa, esmaecido e marcado como **Enviado**.
- Um bot mostra um cartão de cada vez e espera sua resposta antes de continuar.
- O botão de enviar de um formulário pode ficar desativado até os campos necessários estarem preenchidos corretamente, como um nome ou um e-mail válido. Passe o mouse sobre ele ou toque e segure para ver o que falta.
- Um cartão pode mostrar um mapa, ou tocar um vídeo ou áudio com um botão de reproduzir.
- Os bots não pedem senhas ou chaves em um cartão, já que o que você envia fica no chat. Em vez disso, eles pedem com um cartão protegido que salva o valor nos seus segredos.
- Os links de um cartão abrem no seu navegador, e só para endereços web.
- Se um cartão não puder ser desenhado, você vê “Esta parte da resposta não pôde ser mostrada.”

Os cartões usam o protocolo aberto A2UI e são desenhados nativamente pelo app, no tema dele. Mostrar um cartão nunca precisa da sua aprovação.

## Usar uma habilidade com /

Para garantir que um bot siga uma habilidade específica, anexe-a à sua mensagem.

1. Digite `/` em um campo de mensagem vazio. As habilidades ativadas do bot aparecem em **Anexar uma habilidade**.
2. Continue digitando para filtrar e escolha uma habilidade. Ela aparece como um chip acima do campo.
3. Escreva sua mensagem e envie.

O bot carrega as instruções da habilidade antes de começar. Você pode anexar até cinco habilidades a uma mensagem. Veja [Habilidades](/guide/skills).

## Editar e reenviar

Você pode mudar uma mensagem que enviou e refazer a conversa a partir desse ponto.

1. Toque e segure sua mensagem (ou clique nela com o botão direito do mouse) e escolha **Editar**.
2. Mude o texto e envie. O bot responde à nova versão.

A versão original e as respostas a ela ficam guardadas. Mensagens com mais de uma versão mostram setas (**Versão anterior**, **Próxima versão**) para alternar entre elas. Anexos e habilidades do original vêm junto. Só a versão mostrada chega ao modelo.

Editar funciona nas suas próprias mensagens em chats com um bot, e não enquanto uma execução está em andamento.

## Ações de mensagem

Com o mouse, passe o cursor sobre uma mensagem para ver as ações dela em uma pequena barra abaixo. Clicar com o botão direito as adiciona ao menu de texto. Em uma tela de toque, toque e segure uma mensagem: o balão encolhe um pouco enquanto você segura, e depois o menu abre.

| Ação | O que faz |
| --- | --- |
| **Copiar** | Copia o texto. |
| **Editar** | Só nas suas próprias mensagens; veja acima. |
| **Ler em voz alta** | Lê uma resposta com a voz do bot. Veja [Voz e chamadas](/guide/voice). |
| **Selecionar texto** | Abre o texto para você selecionar uma parte (só no menu). |
| **Compartilhar** | Abre a janela de compartilhamento do sistema. |
| **Gerar novamente** | Na resposta de um bot: faz a mesma pergunta de novo. A resposta antiga fica a uma seta de distância, como em uma edição. Só em chats com um bot. |
| **Excluir mensagem** | Remove uma mensagem para todos no chat. As mensagens ao redor ficam. |

Gerar novamente e Excluir mensagem ficam ocultos enquanto o bot trabalha. Você pode excluir as suas próprias mensagens; a pessoa que começou o chat e os gerentes do bot podem excluir qualquer mensagem nele.

## Quando as mensagens foram enviadas

O chat coloca um pequeno rótulo onde o dia muda (“Hoje · 15:42”, “Ontem · 09:05”, “seg., 16 de nov. · 08:15”) e, dentro de um dia, o horário depois de uma pausa de uma hora ou mais. O horário de uma mensagem fica no menu dela: no topo, quando você toca e segura, ou no fim da barra que aparece ao passar o mouse (passe o mouse sobre o horário para ver a data completa). Os leitores de tela leem o horário depois de cada mensagem.

## Reações

Reaja a qualquer mensagem, sua ou do bot, com um emoji:

- **Toque:** toque e segure uma mensagem e toque em um de 👍 ❤️ 😂 😮 😢 👎 no topo do menu, ou em **+** para qualquer emoji. Toque duas vezes em uma mensagem para enviar ❤️.
- **Mouse:** passe o cursor sobre uma mensagem e clique na carinha da barra dela, ou clique com o botão direito e escolha **Reagir**.

Cada emoji aparece como um chip abaixo da mensagem, com quantas pessoas reagiram; o seu fica destacado com contorno. Toque em um chip para adicionar essa reação, ou toque no seu para retirá-la. Segure um chip (clique com o botão direito no mouse) para ver quem reagiu, com uma aba para cada emoji; toque na sua linha ali para remover a sua.

Você tem uma reação por mensagem: escolher outro emoji a substitui. Todos no chat veem as reações na hora, em todos os aparelhos. Reações não enviam notificações.

**O bot as vê.** Uma reação nunca inicia uma execução; na próxima vez que o bot trabalhar naquele chat, o histórico registra as reações nas mensagens anteriores. Um 👍 ou ❤️ diz a ele que uma resposta funcionou; um 👎 ou 😢 conta como uma correção, e em uma resposta que usou uma habilidade pode levar o bot a propor uma versão melhor da habilidade (veja [Habilidades](/guide/skills)).

**O bot também reage, de vez em quando.** Quando sua mensagem traz um sentimento (uma boa notícia, uma piada, algo gentil, algo difícil), o bot pode colocar um emoji nela e ainda escrever a resposta. Ele escolhe o emoji que combinar, não só os seis rápidos. Uma mensagem que não precisa de resposta, como “obrigado”, pode receber só um 👍. A maioria das mensagens não recebe reação: depois de reagir a uma das suas mensagens, o bot deixa as três seguintes em paz. Peça ao bot para parar de reagir e ele para, e lembra disso nos próximos chats. Em chats que vieram de um app de chat, a reação do bot também aparece lá (veja [Apps de chat](/guide/chat-apps#reactions)).

## Buscar em um chat

Abra o menu **Mais** (**…**) e escolha **Buscar no chat**, ou pressione **Cmd+F** (macOS) ou **Ctrl+F**. Digite para ver os resultados e navegar por eles. A busca olha as mensagens carregadas até agora; role para cima para carregar as mais antigas.

## Excluir um chat

1. No chat, abra o menu **Mais** (**…**) e escolha **Excluir chat**. Você também pode excluir um chat em **Tópicos**: use o menu da linha dele. Se você excluir o Geral, o seu tópico mais recente vira o Geral.
2. Se o bot criou coisas neste chat, a confirmação as conta e oferece **Excluir também as N coisas criadas aqui**. Fica desmarcado, a menos que você marque.
3. Confirme.

As mensagens, fotos e arquivos do chat são excluídos para todos que podem vê-lo. Os registros de uso ficam, e tudo o que o bot lembrou do chat continua na memória dele. Um chat excluído com um bot começa do zero; um chat em grupo excluído leva você de volta aos seus chats. Você não pode excluir um chat enquanto o bot está trabalhando nele.

Você pode excluir chats que começou. Quem gerencia um bot pode excluir qualquer chat com ele. Para limpar tudo de uma vez, abra o perfil do bot e escolha **Excluir todos os chats**; chats em grupo e chats em que o bot está ocupado ficam de fora. Para remover só uma mensagem, use **Excluir mensagem** (veja [Ações de mensagem](#message-actions)).

## Exportar ou compartilhar um chat

Por enquanto, isso funciona pela [API](/develop/api); o app ainda não tem botão para essas ações.

- **Exportar:** `GET /v1/conversations/{id}/export` baixa o chat em Markdown, ou em JSON com `?format=json`. Cada mensagem tem o autor, o horário, o texto e os nomes dos arquivos anexados. Contém só a versão do chat que está sendo mostrada, e só o que você pode ver.
- **Link somente leitura:** `POST /v1/conversations/{id}/share` com `{"public": true}` devolve um link que mostra o chat, somente leitura, para qualquer pessoa que o tenha. Os anexos são listados pelo nome, não compartilhados. Compartilhar de novo gera um link novo e desativa o antigo; `{"public": false}` para o compartilhamento.

Só a pessoa que começou o chat e os gerentes do bot podem compartilhá-lo. Um chat privado com dados pessoais dos seus aparelhos não pode ser compartilhado.

## Rotinas no seu chat

Quando você pede a um bot no chat para fazer algo mais tarde (“me lembre daqui a uma hora”, “todo dia útil às 9”), ele cria uma rotina sem perguntar antes. Os resultados da rotina voltam para o mesmo chat, com uma notificação. Na conversa, uma execução iniciada por uma rotina aparece como **A rotina “…” rodou** em vez de uma mensagem sua.

Rotinas criadas nas Configurações e os resumos da manhã são publicados no seu chat **Geral** com aquele bot. Veja [Rotinas](/guide/routines).

## Busca

A busca encontra mensagens, chats, memórias, habilidades, rotinas, tickets e arquivos em todo o espaço de trabalho.

- **Computador e web:** pressione **Cmd+K** (macOS) ou **Ctrl+K**, ou use o botão de busca na barra lateral.
- **Celulares:** o botão de busca no cabeçalho de **Chats**, ao lado do **+**.

Antes de você digitar, a busca sugere para onde ir: buscas **Recentes** (guardadas neste aparelho), **Voltar para** com os bots com quem você falou por último, **Precisa de você** quando algo está esperando por você, e **Ir para** com Pergunta rápida, Tarefas, Habilidades e Configurações.

A partir da primeira letra, os bots e lugares que correspondem aparecem em **Principais resultados**. A partir de duas letras, os resultados do servidor se juntam a eles, agrupados por tipo. Toque em um chip abaixo do campo (**Tudo**, **Chats**, **Memórias**, **Habilidades**, **Rotinas**, **Tickets** ou **Arquivos**) para buscar só aquele tipo; cada chip mostra quantos encontrou. Se nada corresponder, **Perguntar a … sobre “…”** inicia uma Pergunta rápida com o bot com quem você falou por último.

Os resultados abrem o próprio item: uma mensagem abre o chat dela já rolado até ela, uma memória abre o editor dela, uma rotina fica destacada na lista, um ticket abre a janela dele e os arquivos abrem na prévia. Em um tablet ou computador, use as setas e **Enter** para abrir um resultado, e **Esc** para limpar ou fechar. A busca cobre só os bots e chats que você pode ver.

A busca de arquivos olha nomes e conteúdo em `~/workspace` em até três computadores acordados. Computadores em repouso não são acordados para uma busca; ligue um para incluir os arquivos dele. Com a criptografia em repouso ativada, a busca encontra títulos e significado, não palavras exatas em texto criptografado. Veja [Privacidade e segurança](/guide/privacy).

## Atalhos

| Atalho | Onde | O que faz |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | App para computador e app web | Abre a busca. |
| **Cmd+F** / **Ctrl+F** | Em um chat, no app para computador e no app web | Buscar no chat. |
| **Cmd+V** / **Ctrl+V** | Em um chat, no app para computador e no app web | Anexa uma imagem da área de transferência. |
| **Cmd+Shift+K** ou **Ctrl+Shift+K** | App para computador, em qualquer lugar do computador | Abre a **Pergunta rápida**: um pedido rápido que inicia um novo chat com o bot que você escolher. |
| **Perguntar a um bot**, **Executar uma rotina**, **O que precisa de mim** | Siri, Spotlight e Atalhos no iOS 16 e no macOS 13 ou posterior. Enviar, Rascunho, Buscar e Abrir um chat precisam do iOS 27 ou do macOS 27. | Veja [Siri](#siri). |
| **Pergunta rápida**, **Perguntar a …**, **Executar …** | Toque e segure o ícone do app no Android | Pergunta rápida, perguntar a um dos seus dois primeiros bots ou executar sua primeira rotina. |

## Siri

**Chega na próxima atualização do app.** Os apps nas lojas ainda não têm essas ações da Siri.

No iPhone ou no Mac, diga “Perguntar ao Casama”, “Executar uma rotina no Casama” ou “O que precisa de mim no Casama”, ou use as mesmas ações no Atalhos e no Spotlight. A Siri pede que você desbloqueie antes.

No iPhone, a Siri precisa do app **Atalhos** da Apple instalado. Se você o apagou, a Siri não conhece as ações do Casama: reinstale-o pela App Store. Na primeira vez, o iOS pergunta “Ativar os atalhos do Casama com a Siri?”: toque em **Ativar**.

- **Perguntar a um bot** inicia um novo chat com o bot que você disser, ou com aquele com quem você falou por último (a Siri diz qual respondeu), e lê a resposta em voz alta sem abrir o app. Uma resposta que demora mais continua: a Siri diz que o bot ainda está trabalhando, e você recebe uma notificação quando terminar.
- Perguntar leva dois passos na nova Siri: diga “Ask Casama”, espere a Siri perguntar o que você quer perguntar e então diga sua pergunta. Se você disser tudo de uma vez, a Siri muitas vezes responde sozinha ou usa outro app (para “me mande um e-mail …”, o Mail).
- **Executar uma rotina** inicia a rotina na hora; o resultado chega como quando ela roda sozinha.
- **O que precisa de mim** diz quantos pedidos, pedidos para assumir o controle e sugestões estão esperando por você.
- Se o bot precisar do seu OK antes, a Siri avisa: responda no app.
- Com o bloqueio do app ou **Ocultar texto da resposta** ativado, a Siri não lê as respostas em voz alta. Veja [Privacidade](/guide/privacy#siri-and-spotlight).

No iOS 27 e no macOS 27, a Siri também usa as ações de mensagem e de busca da Apple com o Casama:

- **Enviar uma mensagem**: diga “Tell Milo in Casama to check the weather” (use o nome de qualquer bot). A Siri mostra uma prévia com suas palavras, **Cancelar** e **Enviar**. Depois de **Enviar**, a Siri diz que foi enviada. Ela inicia um novo chat com aquele bot. A resposta chega no app e como notificação; a Siri não espera por ela. Por voz, só texto é enviado: adicione fotos, arquivos, lugares e envios agendados no app.
- **Rascunhar uma mensagem**: diga “Draft a message to Milo in Casama saying …”. A Siri mostra a mesma prévia. No iOS 27, a Siri envia quando você toca em **Enviar**.
- **Buscar**: diga “Search Casama for invoices” para abrir a busca do Casama com essas palavras.
- **Abrir um chat**: a Siri pode abrir um dos seus chats pelo título.
- Para encontrar um bot pelo nome, a Siri usa os nomes que o Casama coloca no Spotlight. Por isso, enviar por voz precisa de **Mostrar no Spotlight e na Siri** ativado e do bloqueio do app desativado. Com o bloqueio do app ativado, nada é compartilhado com o Spotlight ou a Siri, e a Siri não consegue encontrar seus bots pelo nome: ela pode escolher um contato com um nome parecido e dizer que algo deu errado.

No iOS 18 e no macOS 15 ou posterior, seus bots, rotinas e títulos de chats aparecem no Spotlight. No iOS 27 e no macOS 27, cada bot e chat aparece uma vez. Um toque em um bot abre o chat dele, um toque em uma rotina abre a tela **Rotinas** do bot dela, e um toque em um título de chat abre aquele chat. **Configurações → Privacidade → Mostrar no Spotlight e na Siri** desativa isso.

## Offline

Os apps para celular e computador guardam uma cópia do que já mostraram a você: seus espaços de trabalho, seus bots e as últimas 100 mensagens de cada chat que você abriu. Os chats abrem na hora a partir dessa cópia e se atualizam pelo servidor.

Quando você está offline, o app continua abrindo e mantém você conectado. Os bots e as mensagens salvos continuam visíveis, e o chat mostra **Offline. Mostrando mensagens salvas.** com **Tente novamente**. Os cartões interativos não são salvos. A cópia é apagada quando você sai.

## Limites

- O app web não guarda cópia offline, só os seus rascunhos não enviados.
- Editar e reenviar, e Gerar novamente, só funcionam em chats com um bot. Em chats em grupo, as mensagens ficam em uma única sequência.
- Compartilhar arquivos de outro app para o Casama passa arquivos no Android. No iOS, passa só texto.
- Exportar e links somente leitura ainda não estão no app; use a API.
- Habilidades que você escolhe com `/` não vão junto em uma mensagem enviada enquanto o bot está trabalhando.
- As reações não aparecem na busca, nas exportações nem nos links somente leitura.
- Um resumo de conversa feito antes de uma edição (chats longos são resumidos conforme crescem) ainda pode mencionar a outra versão.
- As frases da Siri precisam do iOS 16 ou do macOS 13; sistemas mais antigos não as oferecem. O Spotlight precisa do iOS 18 ou do macOS 15.
- **Perguntar a um bot** e **Enviar uma mensagem** da Siri iniciam um chat novo a cada vez; ainda não conseguem continuar um chat existente.
- A Siri espera uns 20 segundos por uma resposta de **Perguntar a um bot**; as mais demoradas chegam como notificação.

## Veja também

- [Bots e modelos](/guide/bots)
- [Chats em grupo](/guide/group-chats)
- [Habilidades](/guide/skills)
- [Rotinas](/guide/routines)
- [Autonomia e aprovações](/guide/autonomy)
