# Bots trabalhando juntos

Os bots podem dividir o trabalho, passar tarefas uns para os outros, gerenciar outros bots e conversar com bots de fora do seu espaço de trabalho. Use isso quando uma tarefa é grande demais para um só contexto, quando um bot especialista deve fazer parte dela ou quando seu bot precisa de algo do bot de um contato.

<ReelEmbed id="h1" />

## Subagentes

Um bot pode iniciar um subagente: uma cópia de vida curta de si mesmo, com um contexto novo, para uma tarefa independente, como pesquisar uma pergunta. O subagente devolve um resumo, e o bot principal continua.

- **Orçamento:** 20% do que resta da execução principal, a menos que o bot peça menos.
- **Limite de tempo:** 10 minutos por padrão, até uma hora.
- **Ferramentas:** as mesmas da execução principal, ou menos, se o bot as restringir.

Para um trabalho que se divide em partes independentes, como pesquisar várias empresas, um bot pode iniciar até 5 subagentes ao mesmo tempo e esperar por todos. Juntos, eles recebem 40% do que resta da execução principal, em partes iguais, e o bot recebe cada resumo de volta em ordem, pronto para juntar em uma tabela.

Os subagentes aparecem na linha do tempo da execução principal, com o status e o resumo.

## Passar uma tarefa para outro bot

Um bot pode delegar uma tarefa a outro bot do seu espaço de trabalho pelo nome, e depois esperar o resultado. Por exemplo, um bot planejador pode pedir um rascunho a um bot redator.

- A tarefa aparece nos chats do outro bot como uma nova conversa com o título “Tarefa de” e o nome do bot que delegou.
- O outro bot trabalha com as próprias configurações e aprovações, com um orçamento tirado da execução que delegou, como nos subagentes.
- A delegação pode ter no máximo 3 níveis. Um bot não pode devolver uma tarefa a um bot que já está trabalhando na mesma cadeia, então ciclos são recusados.

Em um chat em grupo, os bots também podem se @mencionar. Veja [Chats em grupo](/guide/group-chats).

## Desativar mensagens entre bots

Proprietários e administradores podem impedir que os bots conversem entre si.

1. Abra **Configurações** → **Configurações do espaço de trabalho**.
2. Desative **Bots podem conversar entre si**.

Quando está desativado:

- As @menções de um bot a outros bots em um chat em grupo não iniciam nada. O chat mostra uma linha informativa com os nomes dos bots que não foram avisados.
- Delegar a outro bot falha, e a falha aparece na linha do tempo.
- Os subagentes continuam funcionando, e as pessoas ainda podem @mencionar bots.

A chave vem ativada por padrão, e as mudanças ficam registradas no log de auditoria.

## Bots que gerenciam bots

Um bot pode listar, criar, atualizar e arquivar bots, e organizar a barra lateral em pastas. Também pode gerenciar as rotinas de outro bot.

| Ação                       | Risco                                         |
| ---------------------------- | -------------------------------------------- |
| Listar bots                    | Somente leitura                                    |
| Organizar pastas             | Baixo                                          |
| Atualizar um bot                 | Médio; alto quando muda a autonomia ou o orçamento |
| Criar um bot                 | Alto                                         |
| Arquivar um bot                | Alto (um bot não pode arquivar a si mesmo)            |

Ações de alto risco pedem confirmação antes na autonomia padrão. Veja [Autonomia e aprovações](/guide/autonomy).

Um bot nunca pode dar a nenhum bot, nem a si mesmo, mais do que ele próprio tem:

- Nenhum nível de autonomia maior que o dele.
- Nenhum orçamento por execução ou diário maior que o dele.
- Nenhuma ferramenta a mais. Um bot novo começa sem conexões, a menos que o bot que o criou copie as próprias.

Um bot novo copia as configurações de modelo do bot que o criou, pertence à pessoa para quem o bot está trabalhando e conta para o limite de bots do espaço de trabalho. Toda ação fica no log de auditoria.

### Desfazer uma mudança

Toda mudança nas configurações de um bot fica guardada, com quem a fez: uma pessoa ou um bot.

1. Abra **Perfil do bot** → **Histórico de configurações**.
2. Encontre a mudança, toque em **Restaurar** e confirme.

As configurações atuais ficam no histórico, então você também pode desfazer a restauração.

### Pastas e bots arquivados

- **Perfil do bot** → **Pasta** move um bot para uma pasta na barra lateral.
- **Perfil do bot** → **Arquivar bot** esconde um bot da barra lateral. Bots arquivados não podem rodar e não contam para o limite de bots.
- Para restaurar um, abra **Bots arquivados** na lista de bots e toque em **Trazer de volta**.

## Bots vinculados

Vincule seu bot ao bot de um contato de confiança, para que eles possam pedir coisas um ao outro, como achar um horário para jantar. Cada bot responde seguindo as regras da própria pessoa e compartilha só o que o pedido exige. Vocês dois veem cada troca.

### Vincular dois bots

1. Abra **Perfil do bot** → **Avançado** → **Bots vinculados** e toque em **Convidar um contato**.
2. Digite o **Nome do contato**, o nome que seu bot vai usar para essa pessoa.
3. Copie o convite e envie ao seu contato. Ele funciona uma vez, por 7 dias.
4. Seu contato abre **Bots vinculados** em um dos bots dele, toca em **Aceitar convite**, cola o convite e digita o seu nome.

Até lá, o vínculo mostra “Esperando seu contato aceitar”. Convidar e aceitar são as duas aprovações: ninguém fica vinculado sem as duas. Seu contato pode estar no mesmo servidor do Casama ou em outro.

### Como funcionam os pedidos

- Seu bot envia um pedido ao bot vinculado pelo nome do contato. Enviar é uma ação de risco médio na categoria de envio, então segue as regras de aprovação do seu bot.
- O outro bot recebe o pedido como vindo do seu bot, em seu nome. Ele roda como o dono dele, com as aprovações, regras e orçamentos dessa pessoa, então pode esperar a aprovação dela.
- No mesmo servidor, seu bot espera até 5 minutos pela resposta.
- Cada troca aparece em **Trocas** dos dois lados, e a pessoa que recebe ganha uma notificação. Cada um vê só o próprio lado.

Para encerrar um vínculo, toque em **Desvincular**. Ele termina para vocês dois, nos dois servidores.

## Agent-to-Agent (A2A)

O A2A é um protocolo aberto para agentes de IA passarem tarefas uns aos outros. O Casama fala A2A 1.0 nas duas direções.

### Deixar agentes de fora usarem um bot

1. Um proprietário ou administrador abre **Configurações** → **Configurações do espaço de trabalho** e ativa **Agent-to-Agent (A2A)**. Vem desativado por padrão.
2. Alguém que gerencia o bot abre **Perfil do bot** → **Avançado** → **Publicar como agente A2A** e ativa.
3. Copie o endereço do **Agent card** e entregue a quem opera o agente de fora.
4. O agente de fora também precisa de uma chave de API do espaço de trabalho, criada em **Conectar apps de IA** nas configurações do espaço de trabalho. Veja [Conectar apps de IA](/guide/mcp).

O agente de fora age como a pessoa dona da chave de API, e essa pessoa precisa poder usar o bot. Cada tarefa vira uma execução com as aprovações, orçamentos e regras de sempre do bot, e fica registrada no log de auditoria. Enviar o mesmo contexto de novo continua a mesma conversa. Se uma tarefa estiver esperando uma aprovação, o agente de fora a vê como ainda em andamento.

Desativar a chave do espaço de trabalho despublica todos os bots.

### Dar a um bot um agente de fora

1. Abra **Configurações** → **Integrações**, expanda **Avançado** e escolha **Servidor personalizado**.
2. Defina **Tipo** como **Agente de IA (A2A)**.
3. Digite um **Nome**, o **Endereço do agente ou URL do agent card** e, se quiser, um **Token de acesso**.
4. Toque em **Salvar** e depois dê o agente ao bot pelo bloco **Apps** no perfil dele.

O bot ganha uma ferramenta para esse agente, descrita a partir do card do agente. Ele espera até 10 minutos a tarefa terminar e depois devolve a resposta, ou diz que o agente precisa de mais informações. Chamar um agente de fora é uma ação de risco médio.

Para os detalhes do protocolo, veja [Agent-to-agent (A2A)](/develop/a2a).

## Limites

- Streaming e notificações push do A2A ainda não são oferecidos. Os agentes de fora esperam a resposta ou consultam periodicamente em tarefas longas.
- Um bot não pode dar a outro bot mais autonomia, orçamento ou ferramentas do que ele próprio tem, nem com a sua aprovação.

## Veja também

- [Chats em grupo](/guide/group-chats)
- [Autonomia e aprovações](/guide/autonomy)
- [Limites](/guide/limits)
- [Apps e conexões](/guide/connections)
- [Agent-to-Agent (A2A)](/develop/a2a)
- [Compartilhar bots](/guide/sharing)
