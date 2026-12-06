# Computadores

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Cada bot trabalha no próprio computador Linux isolado: um shell, uma pasta pessoal que continua entre os chats, um navegador que fica conectado e, nos computadores com desktop, uma tela que você pode acompanhar e controlar. Use esta página para entender o que há em um computador, como ele entra em repouso e acorda, e como entrar em ação quando um bot precisa de uma mãozinha.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Se você roda o seu próprio servidor, a configuração do provedor (Docker, gVisor, E2B, Daytona) fica em [Computadores na auto-hospedagem](/self-hosting/computers).

<ReelEmbed id="g3" />

## Computadores da equipe, privados e pessoais

| Tipo | Quem usa | Aparece no app como |
| --- | --- | --- |
| Computador da equipe | Todos os bots do espaço de trabalho que não têm computador próprio. Um por espaço de trabalho. | **Computador da equipe** |
| Computador privado | Um bot. Os arquivos dele ficam separados do computador da equipe. | **Computador de {bot}** |
| Seu próprio computador | Os bots que você permitir, pelo app para computador. É um segundo lugar onde eles podem trabalhar, não um substituto do computador deles. Veja [Seu próprio computador](/guide/companion). | **Este dispositivo** |

Um bot sem configuração usa o computador privado dele, se tiver um; caso contrário, o computador da equipe. Para escolher outro, abra **Perfil do bot → Computador** do bot e escolha **Automático** ou um computador específico. Essa lista só mostra computadores que podem ser do próprio bot. O seu próprio computador não está nela: ele tem a própria linha, **Seu computador**, onde você escolhe onde o bot trabalha para você. Veja [Onde um bot trabalha](/guide/companion#where-a-bot-works).

Os administradores do espaço de trabalho gerenciam o computador da equipe. Quem gerencia um bot gerencia o computador privado dele. Os bots nunca compartilham um computador entre espaços de trabalho.

## Criar um computador privado

1. Abra **Configurações → Avançado → Computadores**.
2. Toque em **Novo computador**.
3. Escolha o bot em **Para o bot** e dê um **Nome** ao computador.
4. Ative **Com desktop** se quiser uma tela que você possa acompanhar ao vivo. Isso usa mais memória.
5. Toque em **Criar**.

O cartão de cada computador diz o que é a máquina: de quem é, o sistema e o tamanho (por exemplo, `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), uma etiqueta **Salvo** quando os arquivos ficam guardados enquanto ele está parado, e quando foi usado pela última vez. Na mesma lista, o menu **Mais** de cada computador oferece **Gerenciar**, **Reiniciar**, **Redefinir…**, **Visualização ao vivo** (computadores com desktop), **Mudar para Desktop** ou **Mudar para sem interface**, **Renomear** e **Excluir**. Excluir um computador também exclui os arquivos, snapshots e pontos de restauração dele. O computador da equipe não tem a opção **Excluir**.

## O que há em um computador

Todo computador começa a partir da imagem do Casama, baseada no Ubuntu 24.04:

| Área | Incluído |
| --- | --- |
| Shell e ferramentas | bash, git, curl, wget, jq, ripgrep, zip e unzip, nano, vim, cliente OpenSSH, ffmpeg, ferramentas de compilação |
| Linguagens | Node.js 24, Python 3 com pip e venv |
| Documentos | LibreOffice, pandoc, Poppler, qpdf e Tesseract, para as habilidades de PDF, Word, Excel e PowerPoint |
| Navegador | Chromium, controlado pelo bot por meio do agent-browser |
| Só computadores com desktop | Um desktop com barra de tarefas (**Navegador**, **Terminal**, **Editor de texto**), ferramentas de acessibilidade para o bot conseguir usar apps e o transmissor da visualização ao vivo |

O bot trabalha como um usuário sem privilégios chamado `casama`, e a pasta pessoal dele é o único lugar que persiste. No provedor Docker padrão, o resto do sistema de arquivos é somente leitura, então instale ferramentas extras na pasta pessoal: `pip install` instala para o usuário, e `npm install -g` instala em `~/.npm-global`. `/tmp` é um espaço temporário de 1 GB que é limpo quando o computador entra em repouso.

Por padrão, um computador no provedor Docker recebe 1 CPU e 1 GB de memória. O operador do seu servidor pode mudar esses padrões.

No Casama Cloud, o seu plano define o tamanho de cada computador e quantos podem rodar ao mesmo tempo:

| Plano | Tamanho de cada computador | Rodando ao mesmo tempo |
| --- | --- | --- |
| **Grátis** | 1 CPU, 1 GB | 1 |
| **Plus** | 1 CPU, 1 GB | 1 |
| **Pro** | 2 CPUs, 2 GB | 2 |
| **Max** | 4 CPUs, 4 GB | 2 |

Quando você está no limite e algo precisa de outro computador, o Casama coloca em repouso um que ninguém usou nos últimos 2 minutos. Se todos os computadores ligados estiverem em uso, o novo não inicia e o app oferece um plano maior. Veja [Uso e planos](/guide/usage). Servidores auto-hospedados não têm esses limites.

## Computadores sem interface e com desktop

Computadores novos são **Sem interface**, a menos que você ative um desktop. Um computador sem interface tem shell, arquivos e navegador, mas não tem tela. A aba **Tela** dele mostra a página aberta no navegador do bot, atualizada a cada 5 segundos, e fica em branco até o bot abrir uma página.

Enquanto um bot trabalha no computador dele em um chat que você tem aberto, um **cursor** na cor do bot mostra onde ele está prestes a clicar ou digitar: ele desliza até o ponto, faz um anel ao clicar e mostra três pontinhos enquanto o texto entra. Você o vê na aba Tela, na visualização ao vivo e no pequeno cartão da tela no chat. O app desenha o cursor por cima da imagem; ele não é o ponteiro real do mouse do computador e nunca mostra o que está sendo digitado. Ele some quando o bot termina ou quando você assume o controle. Com Reduzir Movimento ativado, ele não desliza.

Um computador **Desktop** acrescenta uma tela de verdade, que você pode acompanhar e controlar ao vivo, e o bot pode usar apps de desktop. Em um computador com desktop, o navegador do bot roda como uma janela visível, então, quando você assume o controle, vê exatamente o que o bot vê.

Para trocar, toque em **Mudar para Desktop** na aba Tela, ou use **Mudar para Desktop** ou **Mudar para sem interface** no menu **Mais** do computador. Um computador ligado reinicia no novo perfil, e os arquivos dele ficam guardados.

Se um bot em um computador sem interface pedir que você assuma o controle, por exemplo para fazer login, o Casama muda aquele computador para o perfil com desktop para você e reabre a página atual do bot em uma janela visível. Na próxima vez que ele entrar em repouso depois disso, volta a ficar sem interface, já que um desktop usa mais memória. Um desktop que você mesmo escolheu continua sendo desktop.

## O painel do computador

Abra o computador de um bot de qualquer uma destas formas:

- Em um chat em uma tela larga, toque em **Mostrar computador** na ponta direita do cabeçalho. O painel abre ao lado do chat.
- Em um chat no celular ou em uma janela estreita, abra o menu **Mais** e toque em **Computador**. Enquanto o bot está trabalhando no computador dele, um botão de computador com um ponto ao vivo também aparece no cabeçalho do chat.
- Em **Configurações → Avançado → Computadores**, escolha **Gerenciar** no menu de um computador.

O painel mostra o nome e o estado do computador, com **Repousar** ou **Despertar**, e quatro abas: **Tela**, **Terminal**, **Arquivos** e **Gerenciar**. Enquanto o computador está ligado, o cabeçalho mostra pequenos medidores de CPU, memória e disco; o disco fica âmbar em 80% e vermelho em 90%, e tocar em um medidor abre **Gerenciar**.

Em telas largas, você pode redimensionar o painel lateral: arraste a borda esquerda dele. Ele fica entre 360 px e 60% da janela, e o chat sempre mantém pelo menos 420 px. Clique duas vezes na borda para voltar ao padrão. A largura fica guardada neste aparelho.

### Estados que você vai ver

O estado mostrado é conferido com o sandbox toda vez que o app lista os computadores, então um computador que diz **Executando** está mesmo rodando. O painel se atualiza sozinho enquanto está visível: a cada 3 segundos enquanto o computador acorda, a cada 10 segundos no resto do tempo, e de novo quando você volta ao app.

| Estado | Significado |
| --- | --- |
| **Configurando** | O computador está sendo criado pela primeira vez. |
| **Iniciando** | Ele está acordando e restaurando os arquivos. |
| **Executando** / **Inativo** | Ele está acordado e pronto. |
| **Entrando em repouso** | Os arquivos dele estão sendo salvos antes de ele parar. |
| **Em repouso** | Os arquivos dele estão salvos e ele não está rodando. Ele acorda quando precisar. |
| **Parado** | Ele foi parado. |
| **Erro** | Algo deu errado. O painel mostra o erro, e **Tente novamente** tenta de novo. |

## Repouso e despertar

Um computador entra em repouso depois de 5 minutos sem nenhum bot trabalhando nele, sem comandos rodando e sem ninguém usando. Usar significa digitar ou clicar no terminal ou na visualização ao vivo enquanto você está no app; uma visualização ao vivo ou um terminal deixado aberto em segundo plano não conta. Para escolher uma espera maior (15, 30 ou 60 minutos) para um computador, defina **Entra em repouso após** em **Gerenciar**. Uma espera maior custa mais. Entrar em repouso salva a pasta pessoal (seus arquivos, a pasta de trabalho do bot e o perfil do navegador dele) no armazenamento e para o computador, então um computador em repouso não custa nada para manter.

Ele acorda sozinho na próxima vez que um bot precisar dele ou que você abrir a visualização ao vivo. Você também pode tocar em **Despertar** no painel, ou em **Repousar** para colocá-lo em repouso agora. Tudo o que está na pasta pessoal volta, incluindo os logins do navegador.

### Atualizações

Quando um sistema mais novo (ferramentas novas e correções) está pronto, um computador ligado mostra **Atualização disponível** abaixo do cabeçalho, e o menu **⋯** da visualização ao vivo tem **Atualizar computador**. Atualizar reinicia o computador: seus arquivos ficam, janelas abertas e programas em execução são fechados. Você escolhe o momento: **Atualizar agora**, ou **Mais tarde** para esconder o cartão por um dia. Se um bot estiver trabalhando no computador, ou se um comando ainda estiver rodando, o app avisa e pergunta antes de continuar. Um computador também se atualiza sozinho sempre que entra em repouso e acorda, então a maioria nunca mostra o cartão por muito tempo. Nada atualiza um computador enquanto você ou um bot o estão usando.

## Arquivos

A aba **Arquivos** navega pela pasta pessoal do computador. Você pode abrir pastas, **Subir** um nível, **Baixar** um arquivo, **Enviar arquivo** do seu aparelho e **Excluir** arquivos. Os arquivos que seus bots criam e os que você envia aparecem aqui.

Os arquivos que você anexa em um chat são enviados para `~/workspace/uploads` no computador do bot. Quando um bot indica um arquivo que criou, como `[report.md](workspace/report.md)`, toque no link para ver a prévia e abrir, salvar ou compartilhar o arquivo. Veja [Chat](/guide/chat).

A aba **Terminal** abre um shell no mesmo computador que os bots usam, para você ver e corrigir o que eles fizeram. Toque em **Conectar** para iniciar uma sessão.

### Arquivos salvos de um espaço de trabalho sem uso

Se ninguém usar o espaço de trabalho por 6 meses, os arquivos salvos dos computadores na nuvem dele (a pasta pessoal salva e os pontos de restauração) são removidos. Você recebe um e-mail e uma notificação push 14 dias e 3 dias antes. O computador fica e começa do zero, com uma nota dizendo o que aconteceu. Para guardar seus arquivos, baixe-os antes: em um computador em repouso, abra **Gerenciar → Seus dados** e toque em **Baixar arquivos salvos** para receber um `.tar.gz` da pasta pessoal. Isso não acorda o computador. Veja [Contas inativas](/guide/privacy#inactive-accounts).

## O navegador e os logins

O navegador do bot guarda o perfil dele na pasta pessoal, então cookies e logins sobrevivem ao repouso, ao despertar e às restaurações. Entre uma vez e o bot continua conectado.

Um computador tem um navegador e uma tela, então um trabalho usa os dois de cada vez. Quando o bot trabalha em dois chats ao mesmo tempo e os dois precisam do navegador, o segundo espera até um minuto e meio pelo primeiro; se o navegador ainda estiver em uso, o bot segue com o que não precisa dele, ou avisa que está esperando. Em um computador da equipe, o mesmo vale entre bots.

Quando um site precisa de você, por exemplo um CAPTCHA, uma chave de acesso ou uma aprovação no celular, o bot pode pedir que você assuma o controle. Você mesmo faz isso na visualização ao vivo, e nada do que você digita chega ao bot. No iPhone, iPad, Android, Mac e Linux, um bot também pode se oferecer para abrir o site no [navegador no app](/guide/in-app-browser) do Casama, direto no seu aparelho. Um código de duas etapas é diferente: o bot mostra um cartão de código, nunca um pedido para assumir o controle (veja [Códigos de login](./connections.md#sign-in-codes)). Mais em [Assumir o controle](#take-control-and-hand-back).

## Gerenciar um computador

A aba **Gerenciar** é onde você conserta um computador, vê quanto ele custa e o que guarda, e define quando ele entra em repouso. Olhar para ela nunca acorda o computador nem o mantém acordado; algumas partes só são preenchidas enquanto ele está ligado.

| Seção | O que faz |
| --- | --- |
| **Não está funcionando bem?** | Soluções para tentar nesta ordem: **Reiniciar** (cerca de 20 segundos, nada se perde), **Redefinir sistema** (um sistema novo; `~/workspace` fica) e **Apagar tudo** (como novo). |
| **Pontos de restauração** | Cópias salvas da pasta pessoal. Toque em **Restaurar** em uma delas, ou em **Salvar um ponto de restauração agora**. |
| **Armazenamento** | O que ocupa o disco: seus arquivos, apps e ferramentas, caches, o navegador e outros. **Liberar espaço** remove só caches, nunca seus arquivos, ferramentas, configurações ou logins. |
| **Em execução agora** | Programas no computador, os mais ocupados primeiro. **Parar** encerra um deles; as partes do próprio computador não podem ser paradas. |
| **Entra em repouso após** | 5, 15, 30 ou 60 minutos sem uso. |
| **Este mês** | Quanto tempo o computador ficou ligado, quanto custou e uma barra por dia. |
| **Usado por** | Os bots que usam este computador. Na página de um computador pessoal, a mesma lista se chama **Bots permitidos**. |
| **Histórico** | O que aconteceu, em frases: acordou, entrou em repouso, reiniciou, foi redefinido, ponto de restauração salvo, e quem fez isso. |
| **Baixar todos os arquivos** | Um zip de `~/workspace`, até 1 GB. |

Um bot mantém o próprio computador na nuvem, mesmo quando você o deixa usar o seu. Ative um bot em **Bots permitidos** e ele também pode trabalhar no seu computador, mas só nas tarefas que você iniciar. Abra o bot e escolha **Onde trabalha**: **Automático** (o computador dele, a menos que uma tarefa precise do seu), **Apenas o computador do bot** ou **Apenas meu computador**. Seu computador precisa estar ligado para a última opção.

Uma redefinição salva antes um ponto de restauração “Antes da redefinição” (ativado por padrão) e mostra o que fica e o que é removido. Apagar tudo também pede que você digite o nome do computador. A redefinição roda em segundo plano e mostra as etapas; quando termina, **Desfazer** traz tudo de volta a partir daquele ponto de restauração. Só quem gerencia o bot (ou os administradores, no caso do computador da equipe) pode redefini-lo.

Quando um computador quebra, o chat mostra **Reiniciar** e outras soluções. Um bot também pode reiniciar o próprio computador se ficar travado.

## Pontos de restauração

Um ponto de restauração (também chamado de ponto de controle) salva a pasta pessoal do computador para você poder desfazer uma mudança. O bot salva um automaticamente antes de comandos que destroem dados, como `rm -r` ou `rm -f`, `git reset --hard`, `git clean -f`, force pushes, desinstalação de pacotes, `dd`, `mkfs` e `truncate -s 0`. Os bots também podem salvar um de propósito antes de um trabalho arriscado.

Salvar um copia a pasta pessoal inteira, então os pontos de restauração automáticos ficam a pelo menos dez minutos de distância uns dos outros, e mais espaçados em um computador com uma pasta pessoal grande. Um comando que exclui algo pouco depois de um ser salvo roda sem salvar outro. Os pontos de restauração que você ou o bot pedem são sempre salvos.

Para restaurar um:

1. Abra o painel do computador e vá em **Gerenciar**.
2. Em **Pontos de restauração**, toque em **Restaurar** ao lado do que você quer.
3. Confirme. Os arquivos alterados desde então são substituídos.

Os pontos de controle também aparecem no chat e na linha do tempo da execução com um botão **Restaurar**.

Cada computador guarda os últimos 20 pontos de restauração ou os dos últimos 7 dias, o que for menor. Os mais antigos são excluídos.

## Visualização ao vivo

A visualização ao vivo transmite a tela de um computador com desktop para o app via WebRTC. Abra-a pela aba **Tela** (**Abrir visualização ao vivo**, ou **Despertar e assistir ao vivo** se ele estiver em repouso), por **Visualização ao vivo** no menu de um computador ou pelo pedido de ajuda de um bot. Abri-la acorda um computador em repouso.

A tela do computador vem primeiro. Um chip de status no cabeçalho mostra **Ao vivo**, **Capturas de tela**, **Conectando…**, **Reconectando…** ou **Pausado**, com a latência quando ao vivo; toque nele para ver detalhes. Em telas largas, a visualização ao vivo roda dentro do próprio painel lateral. Toque em **Tela cheia** para ampliá-la e em **Voltar ao painel lateral** para voltar. Vire o celular de lado para ter uma tela maior: os controles vão para as faixas pretas ao lado.

Se a sua rede bloquear vídeo ao vivo, a visualização passa a usar **Capturas de tela**, que se atualizam cerca de uma vez por segundo.

Se o vídeo ao vivo cair depois de ter começado (o servidor reiniciando para uma atualização, ou uma oscilação na rede), o chip mostra **Reconectando…** e a visualização tenta de novo por uns 45 segundos, com capturas de tela enquanto isso. Se não conseguir voltar, ela fica nas capturas de tela com **Tente novamente**. Se você estava no controle, ele volta para você.

Depois de 5 minutos sem nenhuma ação sua e sem nenhum bot trabalhando no computador, a visualização ao vivo pergunta **Ainda assistindo?**. Sem resposta, ela mostra **Pausado para economizar energia**, para o computador poder entrar em repouso; **Retomar** o acorda de novo. A transmissão também pausa enquanto o app está em segundo plano.

### A barra de controles

Os controles ficam em uma barra na parte de baixo, ao alcance do seu polegar. Enquanto você assiste, ela mostra quem está com a tela e **Assumir o controle**. Enquanto você está no controle:

| Ação | O que faz |
| --- | --- |
| **Teclado** | Abre o teclado do celular. Enter digita Return no computador. Só em telas de toque. |
| **Clique direito no próximo toque** | Faz do seu próximo toque um clique com o botão direito. Só em telas de toque. |
| **Colar** | Envia a área de transferência do seu aparelho para o computador e pressiona Ctrl+V. |
| **Copiar** | Pressiona Ctrl+C no computador e coloca o texto copiado na área de transferência do seu aparelho. |
| **Terminal e arquivos** | Deixa o bot continuar usando o terminal e os arquivos dele enquanto você está com a tela. Desativado até você ativar. |
| **Devolver o controle** | Devolve o controle ao bot. |

**Mais** (**⋯**) guarda **Salvar captura de tela**, e **Ensinar uma tarefa** enquanto você está no controle.

## Assumir o controle e devolvê-lo

A qualquer momento, você pode tirar o mouse e o teclado do bot.

1. Na visualização ao vivo, toque em **Assumir o controle**. O status muda para **Você está no controle**.
2. Faça o que precisar, como fazer login.
3. Toque em **Devolver o controle**. Se quiser, adicione uma **Nota para o bot**, por exemplo “Fiz login, pode continuar”.
4. Confirme com **Devolver o controle**.

Enquanto você está no controle, o bot fica pausado. As ações dele no navegador e no desktop esperam, assim como os comandos de shell e de arquivos. Nada do que você digita ou vê é enviado ao bot. Quando você devolve o controle, o bot lê sua nota e dá uma nova olhada na tela antes de continuar. Enquanto ele espera, o chat diz **Aguardando você devolver o controle da tela…**.

Se o bot tiver trabalho de terminal ou de arquivos que possa fazer nesse meio-tempo, toque em **Terminal e arquivos** na barra de controles. Ele continua com isso, e o chat avisa, enquanto as ações no navegador e no desktop continuam esperando você. Deixe desativado quando estiver digitando algo privado: pelo terminal, um bot poderia olhar a tela.

O controle volta sozinho para o bot depois de 15 minutos sem nenhuma ação sua. Só uma pessoa pode estar no controle por vez. As outras veem **Outra pessoa está no controle** e só podem assistir.

### Quando um bot pede ajuda

Um bot pode pedir que você assuma o controle, por exemplo em uma página de login ou em um CAPTCHA. Você recebe uma notificação, e o chat mostra o pedido com **Assumir o controle**. A visualização ao vivo mostra “O bot pede: ...” com o motivo. Assuma o controle e devolva-o como acima, ou toque em **Dispensar** para recusar. Um pedido que ninguém responde expira depois de 24 horas.

Em uma página de login comum (um e-mail ou nome de usuário e uma senha), o cartão também mostra **Compartilhar login**. Toque nele, digite o login no cartão e toque em **Salvar e entrar**. O bot então faz login sozinho:

- O login vai para o cofre. O bot nunca o vê; ele só escreve um marcador, que é preenchido naquele site e nos subdomínios dele, nunca em outro lugar.
- **Lembrar para a próxima vez** começa ativado, para o bot poder usar o login de novo depois. Desative, e o login é excluído quando a tarefa terminar. Um login salvo aparece com os seus outros segredos nas configurações do espaço de trabalho, onde você pode excluí-lo.
- Só o bot que pediu pode usá-lo.
- Um login que você escolheu lembrar pode ser encontrado de novo em uma tarefa futura, e só naquele site.
- Se o site depois mostrar um CAPTCHA, uma página de verificação ou pedir um código, o bot pede que você assuma o controle mesmo assim.

Google, Apple, Microsoft, bancos e CAPTCHAs simples sempre oferecem só **Assumir o controle**: eles bloqueiam logins automatizados ou pedem verificações que só você pode fazer.

## Pastas do computador da equipe

Em um computador da equipe, cada bot trabalha na própria pasta, `~/workspace/bots/<name>`, e `~/workspace/shared` guarda o que os bots compartilham. As duas são criadas na primeira vez que o bot precisa delas.

- O nome da pasta vem do nome do bot, como `research-bot`, com `-2`, `-3` e assim por diante se dois bots coincidirem. Ele continua o mesmo quando você renomeia o bot, para os arquivos não mudarem de lugar.
- Os comandos do bot começam na pasta dele. Caminhos que começam com `shared/` ou `bots/` apontam para dentro da pasta de trabalho, então todos os bots chegam à pasta compartilhada do mesmo jeito.
- Isso é uma convenção, não uma barreira. Os bots em um computador da equipe compartilham um usuário Linux e tecnicamente podem acessar as pastas uns dos outros. Dê um computador privado a um bot quando ele precisar de separação de verdade.

### Usuários do desktop ao mesmo tempo

Um computador da equipe tem uma tela. **Usuários na área de trabalho ao mesmo tempo** (de 1 a 10, padrão 1) limita quantos bots usam ferramentas de desktop ao mesmo tempo. Quando a tela está em uso, os outros bots continuam trabalhando com o shell, os arquivos e o navegador. Os administradores mudam isso pelo menu **Mais** do computador da equipe em **Configurações → Avançado → Computadores**.

## Rede e saída

No provedor Docker padrão, um computador não tem rota direta para a internet. Todo o tráfego dele passa pelo proxy de saída do Casama, que:

- Permite HTTP e HTTPS de saída para endereços públicos.
- Recusa endereços privados, de loopback, link-local (incluindo metadados de nuvem), CGNAT, multicast e reservados. Ele verifica o endereço ao qual realmente se conecta, então truques de DNS não conseguem contorná-lo.
- Não tem rota para outros tipos de tráfego. SSH e outros protocolos que não são HTTP não chegam à internet, então clone repositórios por HTTPS.
- Aplica limites de conexões e de banda por computador.

Os computadores não conseguem acessar uns aos outros nem os serviços internos do Casama.

## Usar computadores pela CLI

A [CLI](/develop/cli) trabalha com o computador da equipe por padrão, ou com outro usando `--computer`:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Limites

- Os comandos de shell expiram depois de 10 minutos por padrão; um bot pode pedir até 1 hora em um comando.
- As ações no navegador expiram depois de 90 segundos, e as ações no desktop depois de 60 segundos.
- O tamanho de disco de 10 GB ainda não é aplicado no provedor Docker.
- Os pontos de restauração salvam a pasta pessoal inteira a cada vez, em vez de só o que mudou.
- Computadores pessoais (o seu, pelo app para computador) não têm a aba **Gerenciar**. Veja [Seu próprio computador](/guide/companion).
- Os bots trabalham principalmente com a árvore de acessibilidade da tela e com snapshots das páginas. As capturas de tela que eles fazem são salvas como arquivos, e os modelos que leem imagens também veem as duas mais recentes de uma execução.
- No E2B e no Daytona, os computadores têm acesso próprio à internet, então o bloqueio de faixas privadas do proxy de saída não se aplica ali.
- Não há configuração no app para listas de domínios permitidos ou bloqueados por espaço de trabalho.

Para todos os tempos limite e tetos do Casama, veja [Limites](/guide/limits).

## Veja também

- [Seu próprio computador](/guide/companion)
- [Navegador no app](/guide/in-app-browser)
- [Ensinar mostrando](/guide/teach)
- [Agentes de código](/guide/coding-agents)
- [Computadores na auto-hospedagem](/self-hosting/computers)
- [Autonomia e aprovações](/guide/autonomy)
- [Limites](/guide/limits)
- [Agentes que usam computador que você pode acompanhar e controlar](https://casama.ai/learn/what-is-a-computer-use-agent) (no casama.ai)
