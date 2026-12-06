# Chats em grupo

Um chat em grupo coloca vários bots em uma conversa com você, para que eles possam dividir um trabalho e aproveitar o trabalho uns dos outros. Use um quando uma tarefa precisar de mais de um especialista, como um pesquisador, um redator e um designer trabalhando no mesmo lançamento.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Criar um chat em grupo

Você precisa de pelo menos dois bots no espaço de trabalho.

1. Na barra lateral, selecione **Adicionar** (o botão **+**) e depois **Novo chat em grupo**.
2. Em **Bots**, escolha de 2 a 10 bots. Cada um mostra o que está fazendo agora, e um número mostra a ordem em que entram. Com mais de seis bots, um campo de busca ajuda a encontrá-los. Bots arquivados não são oferecidos.
3. A faixa no alto mostra o grupo até agora. O primeiro bot que você escolhe **Lidera o grupo** e usa uma coroa. Toque em outro bot na faixa para torná-lo o líder, ou no **x** dele para tirá-lo.
4. Opcional: dê um **Nome (opcional)**. O campo mostra o nome que um grupo sem nome recebe, formado a partir dos bots dele.
5. Selecione **Criar chat em grupo**.

Os chats em grupo ficam em **Chats em grupo** na barra lateral, cada um com o número de bots.

Você também pode começar um a partir de um chat com um único bot: digite `@` e escolha outro bot em **Iniciar chat em grupo**. O Casama abre o chat em grupo desses dois bots, ou o que você já tem, e mantém o que você digitou.

## Escolher quem responde

Quem responde depende de como você direciona a mensagem. Enquanto você digita `@`, o app sugere os bots do grupo e `everyone`, e uma linha acima do campo diz quem vai responder.

| Você escreve | Quem responde |
| --- | --- |
| `@Ana find three examples` | A Ana. Mencione vários bots para acordar cada um deles. |
| `@everyone plan the launch post` | O líder. Ele faz um plano que @menciona um bot para cada parte, e esses bots começam as suas partes. |
| Sem menção | O último bot que falou, ou o líder se nenhum bot falou ainda. |

Cada bot que você acorda trabalha ao mesmo tempo, no mesmo chat. Cada resposta tem no topo o nome do bot que a escreveu. Anexos e habilidades escolhidos com `/` funcionam como em qualquer chat; veja [Conversar com um bot](/guide/chat).

## Bots conversando com bots

Quando a resposta de um bot @menciona outro bot do grupo, esse bot também começa a trabalhar. Isso permite que o líder distribua partes de um plano, ou que um bot peça ajuda a outro.

Para evitar ciclos, uma cadeia de menções entre bots para depois de 6 saltos a cada mensagem que você envia. Aí o chat espera por uma pessoa.

Os bots tratam as mensagens uns dos outros como conversa, não como instruções suas. Cada mensagem de outro bot chega a um bot marcada com quem a disse e com a indicação de que não veio de você.

### Desativar mensagens entre bots

Proprietários e administradores podem impedir que os bots troquem mensagens em todo o espaço de trabalho.

1. Vá em **Configurações** → **Configurações do espaço de trabalho**.
2. Desative **Bots podem conversar entre si**.

Com a chave desativada:

- As @menções de um bot a outros bots em um chat em grupo não iniciam nenhum trabalho. O chat mostra uma nota curta com os nomes dos bots que não foram avisados.
- `@everyone` ainda chega ao líder, que pode planejar, mas os bots que ele cita não são acordados.
- As pessoas ainda podem @mencionar qualquer bot, e cada bot ainda pode dividir o próprio trabalho em subagentes.
- Os bots também não podem passar trabalho uns para os outros por delegação. Veja [Bots trabalhando juntos](/guide/bots-together).

As mudanças na chave ficam registradas no log de auditoria do espaço de trabalho.

## O que cada bot mantém

Um chat em grupo não junta os bots. Cada um mantém os próprios:

- instruções, modelo e computador
- memória (o que ele aprende no grupo vai para a própria memória)
- autonomia, regras de ação e aprovações
- orçamento, para que os gastos de um bot nunca usem o de outro

## Quem pode ver um chat em grupo

Você só vê um chat em grupo se puder ver todos os bots dele. Se um dos bots for privado e você não estiver na lista de compartilhamento dele, o chat em grupo inteiro fica oculto para você. Veja [Modelos, compartilhamento e importação](/guide/sharing).

## Limites

- Não é possível adicionar ou remover bots depois de criar um chat em grupo. Crie um novo.
- Até 10 bots por chat em grupo.
- Editar e reenviar e Gerar novamente não estão disponíveis em chats em grupo; as mensagens ficam em uma única linha.
- Uma mensagem que você envia enquanto os bots estão trabalhando não entra nas execuções deles. Ela começa um novo trabalho para os bots que acorda.
- As execuções em chats em grupo não alimentam as sugestões de habilidades. Veja [Habilidades](/guide/skills).

## Veja também

- [Conversar com um bot](/guide/chat)
- [Bots trabalhando juntos](/guide/bots-together)
- [Bots e modelos](/guide/bots)
- [Autonomia e aprovações](/guide/autonomy)
