# O endereço de e-mail de um bot

Cada bot pode ter o próprio endereço de e-mail, como `ada@example.com`. Dê um a ele e as pessoas podem escrever para ele por e-mail; ele lê a mensagem e responde na mesma conversa, com arquivos. Encaminhe qualquer coisa: contas, reservas, newsletters. Cada conversa também aparece como um chat no app do Casama.

Este é um serviço do Casama Cloud. Nada para configurar: sem conta, sem DNS, sem webhook. (Servidores auto-hospedados mantêm o [app de chat de e-mail próprio](/guide/chat-apps), em que o endereço fica no seu próprio domínio.)

<ReelEmbed id="b8" />

## Pegar um endereço

Abra o bot e depois **Perfil do bot** → **Endereço de e-mail**, e escolha um nome. Ou simplesmente peça ao bot que arrume um endereço para si: ele sugere um nome e você aprova o endereço completo antes de qualquer coisa ser reservada.

Algumas regras:

- Um endereço por bot. Um espaço de trabalho tem quantos o plano permitir.
- Os nomes são de quem pegar primeiro, em todo o Casama Cloud.
- **Um nome não pode ser mudado depois**, e um nome liberado nunca é dado de novo. Escolha com cuidado.
- O endereço é do bot: não existe login para ele, e você não pode usá-lo como sua própria caixa de e-mail.

Logo depois de pegar o endereço, o bot manda para você um e-mail de boas-vindas a partir dele. Responda ou encaminhe algo para ele e veja a conversa aparecer como um chat. Conversas de e-mail recebem uma resposta completa por execução (com os arquivos anexados), em vez de atualizações passo a passo; se uma tarefa levar mais de um minuto, o bot manda um e-mail curto de “já estou nisso” enquanto trabalha.

## Quem recebe resposta

Um bot só responde e-mails seus e das pessoas na lista **Remetentes permitidos** dele. E-mails de qualquer outra pessoa ficam guardados e aparecem, mas não iniciam nada: nem execução, nem resposta. Adicione pessoas em **Perfil do bot** → **Endereço de e-mail** → **Remetentes permitidos**, ou toque em **Permitir** no e-mail delas na Atividade do app de chat.

Os remetentes são verificados, não aceitos pela palavra. Um e-mail só conta como sendo do remetente quando o domínio dele confirma; um que diz ser de um endereço permitido sem confirmação é tratado como desconhecido. Se você encaminha de um segundo endereço (um endereço do trabalho, por exemplo), adicione esse endereço também, ou o bot fica em silêncio.

E-mails automáticos (devoluções, respostas de ausência, listas de e-mail) nunca são respondidos.

## Quando o espaço de trabalho descansa

Um espaço de trabalho que ninguém usou por 30 dias entra em descanso. E-mails seus e dos seus remetentes permitidos contam como uso do espaço de trabalho, então ele acorda e o bot responde. E-mails de desconhecidos não contam: enquanto o espaço de trabalho descansa, eles ficam guardados mas não iniciam nada. Veja [Contas inativas](/guide/privacy#inactive-accounts).

## Pausar, mover e liberar

- **Pausar** faz o bot parar de responder e enviar; os e-mails continuam sendo recebidos e guardados.
- **Mover** passa o endereço e os e-mails dele para outro bot do espaço de trabalho.
- **Liberar** para de receber de vez. Os e-mails são excluídos depois de 30 dias, e o nome nunca é dado de novo. Você sempre pode liberar; um espaço de trabalho pode pegar no máximo o limite de endereços do plano mais 3 endereços por ano.

Excluir o bot aposenta o endereço dele do mesmo jeito.

## Rotinas com e-mail

<ReelEmbed id="b8b" />

Uma rotina com um gatilho de **Mensagens** pode acompanhar o endereço: arquivar recibos enviados para `ada+receipts@example.com`, ou mandar para você um resumo das newsletters da semana. A parte `+tag` é só um rótulo: qualquer pessoa pode usar qualquer tag. As rotinas só ouvem remetentes confirmados, a menos que você deixe que ouçam todo mundo.

## Escrever para pessoas novas

Peça ao bot que escreva para alguém novo e ele mostra o e-mail inteiro antes: cada destinatário, o assunto e o texto. Você aprova uma vez por e-mail, em qualquer nível de autonomia. As respostas voltam para o mesmo chat. O primeiro e-mail para alguém novo termina com uma linha dizendo do que se trata.

E-mails para pessoas novas têm limites diários (veja [Limites](/guide/limits)), e o plano Grátis não pode enviar nenhum. Um endereço com muitos e-mails devolvidos ou denunciados é pausado automaticamente; o proprietário da instância pode tirar a pausa pelo Admin. Quem responder “stop” ou “unsubscribe” não recebe mais e-mails daquele endereço.

## Cadastrar-se em serviços

<ReelEmbed id="b8c" />

Um bot pode se cadastrar em serviços com o próprio endereço e ler o código de verificação sozinho: peça a ele, aprove o cadastro, e ele avisa quando o código chegar. Nunca use o endereço de um bot como endereço de recuperação de um banco, de um registrador de domínios ou de uma conta de administrador.

## Armazenamento e exclusão de e-mails

A tela de E-mail mostra o quanto a caixa está cheia, como **312 MB de 500 MB**. Um e-mail conta com o original e os anexos. Trinta dias depois que um e-mail chega, a cópia original é excluída; o texto e os anexos ficam, e o espaço volta.

Para abrir espaço, exclua e-mails você mesmo:

- **Um e-mail:** abra e toque em **Excluir**.
- **Vários, ou conversas inteiras:** **⋯ → Selecionar**, escolha (ou toque e segure uma conversa) e depois **Excluir**.
- **E-mails antigos:** **⋯ → Excluir e-mails mais antigos**, depois mais antigos que 30 dias, 6 meses ou um ano.

E-mails excluídos somem de vez. Arquivos que o bot já colocou em um chat continuam naquele chat. Os bots não podem excluir e-mails. Excluir não zera o limite diário de envio.

Você recebe um aviso quando a caixa chega a 90%. Quando ela enche, novos e-mails são recusados até você excluir alguns ou mudar de plano.

## Limites

| | Grátis | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Endereços por espaço de trabalho | 1 | 2 | 5 | 15 |
| E-mails por dia | 20 | 50 | 150 | 300 |
| E-mails para pessoas novas por dia | nenhum | 10 | 30 | 100 |
| Caixa por endereço | 100 MB | 500 MB | 1 GB | 2 GB |

Veja o resto em [Limites](/guide/limits). Execuções iniciadas por e-mail gastam os créditos do proprietário como qualquer execução; o envio em si não é cobrado. O Casama Cloud também limita quantos e-mails todos os espaços de trabalho enviam juntos por dia; quando esse limite é atingido, um envio falha com “O e-mail está ocupado agora” e volta a funcionar algumas horas depois.
