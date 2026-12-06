# Projetos e o quadro de tickets

**Tarefas** é um quadro de tickets compartilhado entre pessoas e bots. Atribua um ticket a um bot e ele começa a trabalhar, informa o andamento nos comentários e faz o ticket avançar. Um **projeto** mantém junto um trabalho maior: o chat, o plano e as tarefas, os arquivos e tudo o que um bot criou para ele.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Use tickets para trabalhos pontuais. Use um projeto para trabalhos que envolvem vários arquivos ou várias sessões, como um jogo, um site ou um conjunto de relatórios.

## O quadro de tickets

Abra **Tarefas** na navegação principal. Em tablets e computadores, ele tem uma coluna por status; em celulares, os tickets aparecem em uma lista agrupada por status:

| Coluna | Significado |
| --- | --- |
| **A fazer** | Não iniciado. |
| **Em andamento** | Alguém, ou um bot, está trabalhando nele. |
| **Em revisão** | Um bot terminou e uma pessoa deve conferir o resultado. |
| **Bloqueadas** | Travado. Uma execução de bot que falhou vem parar aqui com um comentário explicando o motivo. |
| **Concluído** | Terminado. |

Filtre o quadro com **Tudo**, **Minhas** ou **Bots**, por **Prioridade** e por projeto com o seletor de projetos (**Todos os projetos** ou um projeto). Para mudar o status de um ticket, toque e segure e arraste-o para outra coluna; no celular, toque e segure e escolha para onde movê-lo.

## Criar um ticket

1. Em **Tarefas**, toque em **Novo ticket**.
2. Informe um **Título** e os **Detalhes**.
3. Escolha uma **Prioridade**: **Urgente**, **Alta**, **Média**, **Baixa** ou **Sem prioridade**.
4. Em **Responsável**, escolha um bot ou deixe **Sem responsável**.
5. Ative **Precisa de revisão** se uma pessoa deve conferir o trabalho do bot antes de ele contar como concluído.
6. Toque em **Novo ticket**.

Os bots também podem criar, atualizar, comentar e listar tickets, então você também pode pedir a um bot para “planejar este trabalho no quadro”.

## Quando um bot trabalha em um ticket

Atribuir um bot, ao criar um ticket, ao reatribuí-lo ou quando outro bot o atribui, inicia uma execução na conversa do próprio ticket com o bot:

1. O ticket passa para **Em andamento**.
2. O bot trabalha nele e informa o andamento nos comentários do ticket.
3. Quando a execução termina, um ticket ainda aberto passa para **Em revisão** se precisar de revisão; caso contrário, para **Concluído**. A resposta do bot é adicionada como comentário.
4. Se a execução falhar, o ticket passa para **Bloqueadas**, o bot comenta o motivo e o proprietário do ticket recebe uma notificação.

Comentar no ticket de um bot acorda o bot, então você pode responder às perguntas dele ou pedir mudanças ali mesmo. Mover tickets entre colunas manualmente nunca acorda um bot.

## A folha do ticket

Toque em um ticket para abri-lo. Na folha, você pode:

- mudar o **Status**, a **Prioridade** e o bot **Responsável**,
- atribuí-lo a você mesmo com **Eu**,
- ativar ou desativar **Precisa de revisão**,
- ler e adicionar **Comentários**,
- **Abrir conversa do bot** para ver a conversa completa,
- **Excluir ticket**.

## Projetos

Um projeto só precisa de um nome e de um bot. Ele contém:

| Parte | Onde você vê |
| --- | --- |
| **Chat do projeto** | Um tópico com o bot. O que o bot cria ali pertence ao projeto. |
| **Feito neste projeto** | Os sites, jogos, imagens, vídeos, documentos e arquivos que o bot criou para ele. Eles também ficam na [Biblioteca](/guide/library). |
| **Plano** | As anotações do bot sobre o que está feito e o que vem a seguir. |
| **Tarefas** | Tickets do quadro que pertencem ao projeto. |
| **Arquivos** | Uma pasta no computador do bot para arquivos de trabalho, como código. |

Você pode trabalhar em um projeto de duas formas:

- **Juntos, no chat dele.** É assim que todo projeto novo começa. Nada acontece a menos que você peça.
- **Sozinho.** O bot rascunha um plano para você aprovar e depois trabalha em sessões até atingir o objetivo. Veja [Deixe o bot trabalhar nisso sozinho](#let-the-bot-work-on-it-by-itself).

### Começar um projeto

Há três formas:

- **A partir de um tópico.** Em um tópico, abra o menu **…** do chat e toque em **Transformar em projeto**. O tópico vira o chat do projeto, e o que o bot já criou ali é arquivado no projeto. O Geral não pode virar um projeto.
- **Pela lista.** Em **Tarefas**, abra o seletor de projetos e toque em **Gerenciar projetos** e depois em **Novo projeto**. Informe um **Nome**, escolha o **Bot líder** e toque em **Criar projeto**. O projeto ganha um novo tópico como chat.
- **Pedindo ao bot.** Peça um (“comece um projeto para isto”) ou deixe o bot começar um quando o trabalho claramente envolver vários arquivos. Em um tópico, o tópico vira o chat do projeto. No Geral, só o que o bot cria naquela resposta é arquivado no projeto.

Para dar a um projeto uma **Capa** pintada, escolha uma em **Novo projeto** ou em **Capa** na tela do projeto (**Nenhuma** a remove). Ela aparece na lista de projetos, no cartão dele na Biblioteca e no topo da tela do projeto.

### Encontrar um projeto

- A **Biblioteca** tem uma linha de **Projetos** no topo, com um cartão por projeto. Toque em um cartão para abrir o projeto ou em **Ver tudo** para ver a lista.
- Um tópico que é o chat de um projeto mostra um chip **Projeto** no topo e **Abrir projeto** no menu **…**.
- Um item da Biblioteca mostra o projeto a que pertence. Toque nele para abrir o projeto.

Um projeto não é uma pasta: o que pertence a ele continua aparecendo na grade principal da Biblioteca. Para ver só os itens de um projeto, abra o projeto e toque em **Ver tudo** ao lado de **Feito neste projeto**.

### Mover algo para dentro ou para fora de um projeto

Os itens se arquivam sozinhos: tudo o que um bot cria no chat de um projeto, ou enquanto trabalha em um projeto, pertence a ele. Para mudar isso manualmente, abra o item na **Biblioteca**, abra o menu **…** e toque em **Mover para projeto**. Escolha um projeto ou **Sem projeto** para tirá-lo.

### Arquivos e código

O bot guarda os arquivos de trabalho de um projeto em uma pasta no computador dele. **Arquivos** na tela do projeto abre essa pasta. Ela fica vazia até o bot salvar algo lá.

O código e outros arquivos de trabalho ficam no computador. Eles chegam à Biblioteca quando o bot coloca um link para um deles em uma resposta ou guarda a pasta como um zip com o rótulo **Origem** (peça a ele, se ainda não tiver feito isso). Guardar de novo cria uma nova versão do mesmo item. A Biblioteca é mantida pelo servidor, então essa cópia sobrevive a uma redefinição do computador. Veja [Arquivos do computador do bot](/guide/library#files-from-the-bot-s-computer).

### Concluir um projeto

Em um projeto em que vocês trabalham juntos, toque em **Marcar como concluído**. Toque em **Reabrir** para retomá-lo.

### Deixe o bot trabalhar nisso sozinho

Ative a chave **Deixar Anna trabalhar nisso sozinho** (ela mostra o nome do seu bot) na tela do projeto ou na folha **Novo projeto**. Ela pede:

1. o **Objetivo**,
2. **Concluído quando**: como você vai saber que o projeto terminou (opcional),
3. um **Orçamento** em dólares (opcional).

Toque em **Começar a planejar**. O bot rascunha um plano no chat do projeto: marcos com tickets, quem deve fazer cada um, quais marcos precisam da sua aprovação e um plano escrito. Você recebe uma notificação quando ele fica pronto. Até você aprovar, pedir ao bot para planejar de novo substitui os tickets propostos. Nada começa antes da sua aprovação.

Desative a chave para voltar a trabalhar nele junto com o bot. Nada mais começa sozinho; uma sessão já em andamento termina. Ativá-la de novo depois continua com o plano que você aprovou.

### Aprove e acompanhe

A tela do projeto mostra:

- o status (**Planejando**, **Ativo**, **Pausado**, **Bloqueado**, **Concluído** ou **Cancelado**) e, quando houver, o motivo,
- **Aprovar o plano**, enquanto um plano espera por você,
- **Pausar** ou **Retomar**,
- **Feito neste projeto**,
- o **Objetivo** e o gasto em relação ao **Orçamento**,
- **Marcos**, com os tickets concluídos em relação ao total e **Aprovar** onde um espera por você,
- o **Plano**, os **Tickets** e uma **Linha do tempo** de todas as execuções,
- **Arquivos**,
- **Chat do projeto**, que abre a conversa com o bot líder.

Toque em **Aprovar o plano** para ativar o projeto.

### Como um projeto roda sozinho

Depois que o plano é aprovado, o Casama verifica a cada minuto todo projeto ativo que trabalha sozinho. Quando nada está rodando para ele, o Casama faz o próximo passo:

1. **Pausar** se o projeto atingiu o orçamento ou passou do prazo. Você recebe um aviso no chat do projeto e uma notificação.
2. **Fechar marcos concluídos.** Um marco que precisa de aprovação espera você tocar em **Aprovar**.
3. **Iniciar uma sessão** para até 10 tickets prontos no marco atual, começando pela prioridade mais alta. Em uma sessão, o bot líder trabalha nos tickets ou os distribui para outros bots, mantém os status atualizados e atualiza o plano.
4. **Finalizar.** Quando todos os tickets estão concluídos, uma última sessão verifica os critérios de conclusão e marca o projeto como **Concluído**. Se os critérios não forem atendidos, o projeto fica **Bloqueado** para você decidir.

O bot líder também pode pausar o projeto e fazer uma pergunta a você; você recebe uma notificação e o projeto fica **Bloqueado** até você responder no chat do projeto e tocar em **Retomar**.

As sessões são execuções normais, então valem os limites de etapas e de tempo de sempre. Toda execução do projeto conta para o gasto dele: sessões, execuções de tickets, trabalho que um bot delega e suas próprias mensagens no chat do projeto. O andamento fica guardado no banco de dados, então um projeto continua de onde parou depois que o servidor reinicia.

## Quem pode fazer o quê

- Um projeto criado pela lista é visto por todos no espaço de trabalho.
- Um projeto que surgiu do seu próprio chat (criado a partir de um tópico ou iniciado por um bot ali) é visto por você e por quem pode abrir esse chat.
- Os tickets ficam no quadro compartilhado, então todos no espaço de trabalho veem as tarefas de um projeto.
- O proprietário do projeto, os administradores do espaço de trabalho e as pessoas que gerenciam o bot líder podem aprovar o plano, aprovar marcos, pausar, retomar e concluir o projeto e ativar ou desativar o trabalho sozinho.

## Limites

- O app ainda não define o prazo de um projeto, não o renomeia nem o cancela. As três coisas estão disponíveis pela [API](/develop/api) (`PATCH /v1/projects/{id}`), que também altera o orçamento e o plano.
- Um projeto tem um bot líder, e o chat dele é com esse bot.
- Etiquetas e datas de entrega de tickets existem na API, mas não aparecem no quadro.

## Relacionados

- [A Biblioteca](/guide/library)
- [Rotinas](/guide/routines)
- [Bots trabalhando juntos](/guide/bots-together)
- [Uso e orçamentos](/guide/usage)
- [Chats em grupo](/guide/group-chats)
- [API](/develop/api)
