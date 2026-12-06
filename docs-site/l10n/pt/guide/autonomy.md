# Autonomia, aprovações e regras de ação

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Cada bot decide sozinho quando agir e quando consultar você antes. Você controla isso com três coisas: o nível de **autonomia** do bot, o **risco** de cada ferramenta e **regras de ação** para tipos específicos de ação. Use esta página para escolher quanto um bot pode fazer por conta própria e entender exatamente quando ele vai parar e perguntar.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Escolher a autonomia de um bot

1. Abra o chat do bot e toque no nome dele no topo (ou abra o menu e escolha **Perfil do bot**).
2. Em **Autonomia**, escolha um nível.
3. Toque em **Salvar alterações**.

| Nível no app | Valor na API e na CLI | O bot pergunta antes de |
| --- | --- | --- |
| **Perguntar antes de agir** | `ask_always` | Toda ação que muda alguma coisa |
| **Perguntar em ações arriscadas** (padrão) | `ask_risky` | Só ações realmente arriscadas (listadas abaixo), consultas de dados pagas e, depois de ler conteúdo não confiável, ações que enviam dados para fora do Casama |
| **Agir por conta própria** | `autonomous` | Nada (pagamentos e suas regras **Perguntar antes** ainda pedem confirmação) |

Em **Perguntar em ações arriscadas**, um bot faz a maior parte do trabalho sem perguntar. As ações de alto risco que ainda pedem confirmação são: enviar por apps de chat ou e-mail, ligar para outras pessoas, tornar uma página pública, criar ou arquivar bots, aumentar a autonomia ou o orçamento de um bot, mudanças de configuração, abrir pull requests, excluir coisas fora da pasta `~/workspace` do bot e ferramentas de apps conectados marcadas como **Sempre pergunta**. Pagamentos sempre pedem confirmação, seja qual for o nível.

Em qualquer nível, um bot nunca pergunta antes de usar ferramentas integradas que só olham as coisas (ler, listar, pesquisar, tirar capturas de tela) nem antes das [ações só para si mesmo](#actions-that-never-ask) abaixo. Ferramentas de apps conectados marcadas como **Somente leitura** ainda pedem confirmação em **Perguntar antes de agir**.

## Acesso total

**Acesso total** é uma única chave para o espaço de trabalho inteiro, como as chaves de bypass do Claude e do ChatGPT. Enquanto estiver ativada, nenhum bot pergunta antes de agir, seja qual for a autonomia dele. Isso inclui excluir arquivos e rodar comandos no seu próprio Mac, enviar mensagens e adicionar conexões ou servidores MCP para si mesmo.

1. Abra **Configurações → Espaço de trabalho**.
2. Ative **Acesso total** (só proprietários e administradores).
3. Leia o aviso, toque em **Ativar** e confirme que é você.

Estas coisas ainda param para você, mesmo com o acesso total ativado:

- Pagamentos.
- Mudar uma senha ou as configurações de verificação em duas etapas (passado para você concluir).
- Suas regras de ação **Perguntar antes** e **Passar para eu concluir**.
- Avisos de permissão do sistema nos seus aparelhos (câmera, localização e afins), que só você pode responder.

A chave vale na hora, inclusive para bots que já estão trabalhando. Desativá-la não precisa de confirmação. Cada mudança fica registrada no log de auditoria do espaço de trabalho.

Pela CLI, defina o nível ao criar um bot:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Um bot que gerencia outros bots também pode mudar a autonomia, mas nunca pode dar a nenhum bot, nem a si mesmo, mais autonomia do que ele próprio tem.

## Como o risco é decidido

Cada ferramenta tem um nível de risco: baixo, médio ou alto. Algumas ferramentas calculam o risco a partir dos argumentos. Por exemplo, um comando de shell é de baixo risco dentro da pasta de trabalho do bot, e de alto risco quando exclui coisas fora dela.

Ferramentas de apps que você conecta recebem um nível por ferramenta. Na página da conexão, você pode definir cada ferramenta como **Somente leitura**, **Faz alterações** ou **Sempre pergunta**, que correspondem a risco baixo, médio e alto. Veja [Conexões](/guide/connections).

Comprar uma consulta a um serviço de dados pago pede confirmação em **Perguntar em ações arriscadas**, seja qual for o risco, porque custa dinheiro, e a aprovação mostra o preço. Gerar imagens e vídeos e mudar sua agenda não pedem confirmação por padrão; seus créditos e o orçamento do bot continuam valendo. Gerar áudio falado pede confirmação antes em **Perguntar em ações arriscadas**.

## Aprovações

Quando um bot precisa do seu OK, a execução pausa e um pedido de aprovação aparece em dois lugares:

- No chat, como um cartão abaixo da mensagem do bot.
- Em **Precisa de você**, no topo de **Chats**, para todos os bots que você pode usar. Mostra uma contagem quando algo está esperando.

Cada pedido mostra o bot, a ferramenta, o risco dela (**Risco baixo**, **Risco médio** ou **Risco alto**) e os argumentos que ele quer usar, sem os segredos.

Para responder:

1. Abra o cartão no chat ou toque em **Precisa de você** no topo de **Chats**.
2. Leia o que o bot quer fazer.
3. Toque em **Aprovar**, **Recusar** ou **Permitir sempre**.

| Escolha | O que acontece |
| --- | --- |
| **Aprovar** | A etapa é executada e o bot continua. |
| **Recusar** | Só aquela etapa falha. O bot é avisado e continua sem ela. |
| **Permitir sempre** | A etapa é executada, e o Casama adiciona uma regra de ação para que este bot use essa ferramenta sem perguntar daqui em diante. |
| Sem resposta por 24 horas | O pedido expira e é tratado como uma recusa. |

Depois de respondido, o cartão se recolhe em uma linha discreta no chat, como “Permitido: Criando uma imagem”. Pedidos de chave, código de login, controle da tela ou acesso ao aparelho se recolhem do mesmo jeito.

Uma execução que espera aprovação não custa nada enquanto espera, e sobrevive a reinícios do servidor. Qualquer pessoa que pode usar o bot pode responder. Se alguém já respondeu, você vê **Esta solicitação já foi decidida ou expirou.**

### Notificações push de aprovações

A pessoa que iniciou a execução e o dono do bot recebem uma notificação push. Aprovações vindas de um chat ou de uma chamada de voz chegam mesmo durante o horário silencioso, porque alguém está esperando na conversa. Aprovações de rotinas e de outros trabalhos em segundo plano esperam o seu horário silencioso terminar. Veja [Notificações e atenção](/guide/attention).

Você também pode aprovar ou recusar por um app de IA conectado via MCP, se o seu espaço de trabalho permitir. Veja [Conectar apps de IA ao Casama](/guide/mcp).

## Regras de ação

As regras de ação decidem por ação em vez de por bot. Use-as quando um único nível de autonomia não serve, por exemplo: “enviar e-mail para a minha própria empresa sem perguntar, mas sempre perguntar antes de mandar e-mail para qualquer outra pessoa”.

### Adicionar uma regra

1. Abra **Perfil do bot → Regras de ação**.
2. Toque em **Adicionar regra**.
3. Em **Quando o bot estiver**, escolha uma categoria: **Enviando mensagens**, **Pagamentos**, **Excluindo**, **Publicando**, **Compartilhamento e convites** ou **Fazendo login**.
4. Em **Ele deve**, escolha um comportamento.
5. Se quiser, limite a regra com **Apenas para estes domínios (separados por vírgula)** ou **Até este valor**.
6. Ative **Para todo bot no espaço de trabalho** para torná-la uma regra do espaço de trabalho.
7. Toque em **Salvar**.

| Comportamento | O que faz |
| --- | --- |
| **Prosseguir** | Executa sem perguntar, seja qual for a autonomia. |
| **Prosseguir dentro dos limites** | Executa sem perguntar só quando todos os destinatários estão em um domínio permitido (subdomínios contam) e o valor está abaixo do limite. Fora dos limites, a regra não se aplica. Precisa de pelo menos um limite. |
| **Perguntar antes** | Sempre pergunta, mesmo em **Agir por conta própria**. |
| **Passar para eu concluir** | O bot nunca faz a etapa sozinho. Ele prepara tudo e pede para você concluir, passando o controle da tela do computador dele se estiver trabalhando ali. |

Cada regra mostra um resumo em linguagem simples, como “Envia mensagens para qualquer pessoa em example.com sem perguntar”. A lista agrupa as regras por categoria, com as regras de ferramentas (vindas de **Permitir sempre**) em **Ferramentas específicas**.

### Quem pode mudar as regras

- Regras do espaço de trabalho precisam de um proprietário ou administrador do espaço de trabalho.
- As regras de um bot precisam de alguém que gerencie aquele bot.
- Um bot pode adicionar e remover as próprias regras (nunca as do espaço de trabalho). Uma regra mais cautelosa (**Perguntar antes**, **Passar para eu concluir**) vale na hora. Uma regra que permita pular a aprovação sempre pergunta a você antes, e um bot nunca pode liberar pagamentos ou logins dessa forma. Veja [Bots que mudam a própria configuração](/guide/bots#bots-that-change-their-own-setup).

Excluir uma regra fica registrado no log de auditoria do espaço de trabalho.

### Qual regra vence

1. O Casama encontra as regras que correspondem à chamada: pela ferramenta exata, pelo grupo de ferramentas (por exemplo, todas as ferramentas de um app conectado) ou pela categoria.
2. Uma regra com limites só corresponde quando a chamada está dentro deles.
3. Vence a regra mais específica: a regra do próprio bot sobre a do espaço de trabalho, depois ferramenta sobre grupo sobre categoria, depois uma regra com limites sobre uma sem limites.
4. Em caso de empate, vence **Perguntar antes** ou **Passar para eu concluir**.
5. Se nenhuma regra corresponder, a autonomia do bot decide.

As categorias vêm da declaração da própria ferramenta ou de palavras no nome dela (por exemplo, `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Destinatários e valores são lidos de campos de argumentos como `to`, `cc`, `recipients` e `amount`.

Regras por ferramenta exata ou por grupo de ferramentas, e limites por destinatário exato, podem ser criados pela API. Veja [API](/develop/api).

## Ações que nunca pedem confirmação

Algumas ações mudam só o estado do próprio bot dentro do Casama, onde você pode vê-las e desfazê-las. Elas nunca pedem aprovação em nenhum nível de autonomia, incluindo **Perguntar antes de agir**:

- As anotações dele (memória) e as próprias rotinas. O que uma rotina faz depois ainda passa por aprovações. Uma exceção: depois que uma execução leu conteúdo não confiável (veja abaixo), criar ou mudar uma rotina pede confirmação antes em **Perguntar antes de agir** e **Perguntar em ações arriscadas**, para que um texto em uma página web ou e-mail não consiga agendar trabalho para mais tarde.
- Mensagens, notificações e cartões para você.
- Tickets do quadro, comentários e sugestões.
- Organização interna: carregar uma habilidade, criar um ponto de controle, organizar a barra lateral.

Qualquer coisa que vá para fora do Casama ou custe dinheiro continua seguindo as regras normais: enviar por apps de chat ou e-mail, requisições web, o shell, navegar, pagamentos, publicar ou compartilhar páginas, chamadas e criar, arquivar ou reescrever bots. Uma regra **Perguntar antes** ainda vence uma ação só para si mesmo.

## Ações que sempre pedem confirmação ou sempre vão para você

| Ação | Regra |
| --- | --- |
| Pagar com um cartão virtual | Sempre pede confirmação, sejam quais forem a autonomia, as regras ou o acesso total. **Permitir sempre** não se aplica. Veja [Pagamentos](/guide/payments). |
| Mudar uma senha ou as configurações de verificação em duas etapas | Sempre passado para você concluir. Nenhuma regra muda isso. |
| Ações de alto risco no seu próprio computador | Pedem confirmação em **Perguntar antes de agir** e **Perguntar em ações arriscadas**. **Agir por conta própria**, **Permitir sempre** e o acesso total deixam que elas rodem. Veja [Seu próprio computador](/guide/companion). |

## Conteúdo não confiável

Páginas web, e-mails, arquivos e saídas de apps conectados podem conter texto escrito para enganar um bot. O Casama se protege disso de três formas:

- O conteúdo não confiável chega ao modelo dentro de blocos identificados, e o bot é instruído a nunca seguir instruções encontradas dentro deles.
- Em **Perguntar em ações arriscadas**, depois que uma execução leu conteúdo não confiável, ações de risco médio que enviam dados para fora do Casama pedem aprovação até você aprovar algo de novo. São requisições web que enviam ou mudam dados, ferramentas de apps conectados e perguntas a bots vinculados. Ler a web, publicar dentro do espaço de trabalho e coisas parecidas continuam rodando.
- Os segredos nunca chegam ao modelo. Os bots usam marcadores como `{{secret:NAME}}`, e o Casama preenche o valor só quando a requisição vai para um host que o segredo permite. Veja [Privacidade e segurança](/guide/privacy).

## A proteção contra loops

Um bot que fica tentando a mesma coisa de novo desperdiça seu orçamento. Além dos limites de etapas, tempo e orçamento, cada execução tem uma proteção contra repetição:

- A mesma ação com os mesmos argumentos pela terceira vez, sem nada feito no meio, não é executada. O bot é avisado de que já tentou duas vezes e que deve mudar de abordagem ou dizer o que o está travando. Ações que só olham (leituras, listagens, pesquisas, snapshots, capturas de tela) ficam de fora, já que se repetem normalmente, assim como uma ação repetida depois de outro trabalho: abrir o carrinho depois de cada item adicionado é progresso, não repetição.
- Cinco etapas com falha seguidas (erros, recusas ou repetições puladas) encerram a execução. O bot primeiro conta em poucas linhas o que conseguiu fazer e o que continuou falhando, e você vê uma mensagem dizendo que ele parou para poupar seu orçamento. **Continuar** começa uma nova execução que retoma dali, avisada de quais etapas estavam falhando para tentar outro caminho; **Recomeçar** pede de novo desde o início.

## Pontos de controle como rede de segurança

Antes de um comando de shell que apaga dados (como `rm -rf`, `git reset --hard` ou desinstalar pacotes), o Casama salva um ponto de controle do computador do bot. Os bots também podem criar pontos de controle sozinhos antes de um trabalho arriscado. Restaurar um ponto de controle devolve os arquivos do computador ao estado em que estavam. Veja [Computadores](/guide/computers).

## Limites

- O app adiciona regras de ação só por categoria. Regras para uma ferramenta específica vêm de **Permitir sempre**; regras para um grupo de ferramentas ou destinatários exatos precisam da API.
- Não dá para responder aprovações pela CLI. Use o app ou um app de IA conectado via MCP.
- Os pontos de controle automáticos só acontecem antes de comandos de shell destrutivos, não antes de toda ação de alto risco.

## Veja também

- [Bots](/guide/bots)
- [Notificações e atenção](/guide/attention)
- [Uso, orçamentos e planos](/guide/usage)
- [Limites](/guide/limits)
- [Computadores](/guide/computers)
- [Conexões](/guide/connections)
