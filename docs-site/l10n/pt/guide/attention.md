# Notificações e atenção

Os bots avisam quando precisam de uma decisão, quando um trabalho termina e quando percebem algo. O Casama decide com que intensidade avisar: uma notificação push agora, uma push mais tarde ou uma nota discreta na sua caixa de entrada que espera o seu próximo resumo. Use esta página para definir o horário silencioso, escolher quais bots podem interromper você e entender por que uma mensagem fez ou não fez seu celular vibrar.

## Para onde vão as notificações

Toda notificação cai em um de três lugares no topo de **Chats**:

| Onde | O que tem ali |
| --- | --- |
| O chat de um bot | O que um bot conta para você: resumos, resultados de rotinas, sugestões e as respostas dele chegam no seu chat **Geral** com ele (ou no tópico a que pertencem). Abrir o chat marca tudo como lido. |
| **Precisa de você** | Aprovações, pedidos para assumir o controle e pedidos de segredos, sugestões e ideias de habilidades, de todos os seus bots. Só aparece enquanto algo está esperando. Veja [Autonomia e aprovações](/guide/autonomy). |
| **Atualizações** | Avisos do espaço de trabalho que não pertencem a nenhum chat (alguém entrou, chamadas perdidas, indicações, alertas do servidor) e as páginas que seus bots publicaram. Tudo o que os bots fazem também fica na [Biblioteca](/guide/library). |

Em **Atualizações**, toque em **Marcar tudo como lido** para zerar a contagem de não lidas. Aprovações, pedidos para assumir o controle e pedidos de segredos são marcados como lidos automaticamente assim que alguém responde, e abrir o chat de um bot marca os resultados dele como lidos.

Se você participa de vários espaços de trabalho, o seletor de espaço de trabalho mostra um ponto quando outro espaço tem aprovações pendentes ou notificações não lidas.

## Ativar as notificações push

Na primeira vez que o app tiver algo que valha a pena contar, ele mostra **Ativar notificações**.

1. Toque em **Ativar**.
2. Permita as notificações no aviso do sistema.

Toque em **Agora não** para pular; o app oferece de novo mais tarde.

As notificações push funcionam nos apps de iOS, Android e macOS, e no app web quando a versão do servidor inclui push na web. Os apps de Windows e Linux mostram notificações do sistema enquanto o Casama está rodando, na janela ou na bandeja. Eles não têm serviço de push, então nada chega enquanto o app está fechado.

As notificações vão para a conta conectada no celular. Quando você sai, aquele celular deixa de receber as notificações da conta antiga; quando outra pessoa entra, ele passa a receber as dela na hora, sem reiniciar o app.

Enquanto o app está aberto na sua frente, nada vibra. Em vez disso, um banner no topo do app mostra o que chegou, com **Revisar** para algo que precisa de você e **Abrir** para uma resposta.

## Quando um bot responde

Pergunte algo a um bot, saia do chat ou bloqueie o celular, e você recebe uma notificação quando a resposta estiver pronta. Ela mostra o começo da resposta, e tocar nela abre o chat. Se o bot não conseguiu terminar, a notificação diz **Não concluído** e o motivo.

- Só para o que você pediu em um chat (ou mencionando um bot), e só quando o bot levou pelo menos 10 segundos. Uma resposta rápida chega enquanto você ainda está olhando.
- Nunca para o chat que você estiver vendo, em nenhum dos seus aparelhos. Se o chat estiver aberto no seu Mac, o celular também fica em silêncio.
- Uma notificação por chat: uma resposta mais nova substitui a anterior, e abrir o chat limpa a notificação.
- As respostas não contam para o limite diário de um bot, já que foi você quem pediu. O horário silencioso ainda as segura, e uma resposta que você já leu até lá não gera push nenhuma.
- Em um chat compartilhado, só quem perguntou recebe a notificação.
- Respostas em apps de chat como Telegram ou Slack vêm desses apps, não do Casama.

Para manter o texto das respostas fora da tela bloqueada, ative **Ocultar texto da resposta** (veja abaixo). A notificação então só diz qual bot respondeu.

## Escolher o que gera push

Abra **Configurações** e, em **App**, toque em **Notificações**. Cada tipo tem uma chave. Um tipo desligado continua chegando no app; só não vibra.

| Tipo | O que cobre |
| --- | --- |
| **Respostas** | Resposta pronta e não concluído |
| **Precisa de você** | Aprovações, senhas e pedidos para assumir o controle que seus bots esperam, e chamadas perdidas. Com isso desligado, os bots esperam até você abrir o app. |
| **Rotinas e resumos** | Resultados de rotinas, seu resumo da manhã e mensagens que um bot envia para você |
| **Sugestões e avisos** | O que seus bots se oferecem para fazer |
| **Conta** | Créditos acabando, projetos, Casama Link e seu servidor |

No Android, cada tipo também é um canal de notificação próprio, então você pode mudar o som ou a importância dele nas configurações do sistema.

## Aprovar pela notificação

As notificações de aprovação têm os botões **Aprovar** e **Recusar** no iPhone, no Mac e no Android. Você precisa desbloquear o aparelho antes. O app abre na aprovação e mostra a resposta. Aprovações de alto risco têm só **Revisar**, que as abre para você ler tudo antes.

No relógio, os botões são **Permitir** e **Recusar** e funcionam sem o celular: veja [Casama no Apple Watch](./apple-watch) e [Casama no Wear OS](./wear-os).

::: tip Auto-hospedagem
O push precisa de um projeto do Firebase: o servidor precisa da conta de serviço dele, e os apps precisam ser compilados com o mesmo projeto. Sem isso, a caixa de entrada dentro do app continua funcionando. Veja [Configuração](/self-hosting/configuration).
:::

## Definir o horário silencioso

O horário silencioso segura as notificações push durante a noite (ou quando você escolher). O app continua recebendo tudo; as notificações chegam quando o período termina. Ele vem **ativado por padrão, das 22:00 às 07:00** no seu fuso horário, que acompanha o do celular. Os bots também não fazem os avisos agendados nesse período; seu resumo da manhã cobre a noite.

Para mudar:

1. Abra **Configurações** e, em **App**, toque em **Horário silencioso**.
2. Ative ou desative o horário silencioso.
3. Defina **De** e **Até**. O período pode passar da meia-noite, por exemplo das 22:00 às 07:00.
4. Toque em **Salvar**.

Quando o horário silencioso termina, o Casama envia as notificações que ficaram esperando, exceto as que você já leu no app.

### Escolher por bot

1. Abra o chat do bot, toque no nome dele e toque em **Notificações deste bot**. Você também pode pedir ao bot que fique em silêncio; ficar mais quieto acontece na hora, mas voltar ao seu horário de sempre pede sua confirmação antes.
2. Escolha uma opção:

| Opção | O que faz |
| --- | --- |
| **Seguir meu horário silencioso** (padrão) | Usa o horário silencioso definido nas Configurações |
| **Sempre me notificar** | Este bot envia push mesmo durante o seu horário silencioso |
| **Horário silencioso próprio** | Este bot usa um período próprio em vez do seu |

Essas configurações são só suas. As outras pessoas do espaço de trabalho definem as delas.

## O que interrompe você, e quando

As notificações se dividem em três grupos.

**As urgentes chegam na hora**, mesmo durante o horário silencioso:

- Aprovações vindas de um chat ou de uma chamada de voz, porque alguém está esperando na conversa.
- Chamadas perdidas de um bot.
- Mensagens proativas que um bot marcou como urgentes, como uma sugestão urgente.

**Atualizações diretas seguem o horário silencioso**: aprovações de rotinas e de outros trabalhos em segundo plano, mensagens que um bot envia para você, pedidos para assumir o controle e pedidos de segredos, e coisas parecidas. Elas chegam agora, ou quando o seu horário silencioso terminar.

**Mensagens proativas seguem as regras de atenção.** São mensagens que você não pediu naquele momento: resultados de rotinas, sugestões vindas de avisos e coisas parecidas. A push de uma sugestão vem do bot, com as palavras dele (“Quer que eu reserve uma corrida para o show às 7?”), e algumas esperam até a hora em que fazem diferença, como uma hora antes de um evento. Cada uma tem uma urgência:

| Urgência | O que acontece |
| --- | --- |
| Urgente | Envia push na hora, mesmo durante o horário silencioso |
| Normal | Envia push, a menos que você esteja ocupado (veja abaixo). Durante o horário silencioso, a push espera o período terminar. |
| Baixa | Nunca envia push. Espera na sua caixa de entrada pelo seu próximo resumo. |

## Regras de atenção: quando você está ocupado

Uma mensagem proativa de urgência normal não gera push enquanto qualquer uma destas situações for verdadeira. Em vez disso, ela vai para a sua caixa de entrada e espera o seu próximo resumo.

| Você está ocupado quando | Como o Casama sabe |
| --- | --- |
| O Foco está ativado | O último evento de Foco dos seus aparelhos nas últimas 12 horas é “ativado” |
| Você está dirigindo | O último evento de direção nas últimas 3 horas é “ativado” |
| Você está em uma reunião | Um evento com horário no calendário que você compartilha dos seus aparelhos está acontecendo agora |
| O bot já falou o bastante hoje | Esse bot já enviou 5 notificações push não urgentes hoje, no seu fuso horário (o resumo da manhã não conta) |

Os dados de Foco, direção e calendário vêm do que você compartilha em **Configurações → Avançado → Conexões do dispositivo**. Veja [Seus aparelhos](/guide/devices). O limite diário conta por bot, então um bot falante não gasta a cota de outro.

### Seu resumo traz o que ficou esperando

Seu resumo da manhã vem dos **Avisos** de um bot (no **Perfil do bot**). Quando um resumo roda, ele inclui as mensagens que esperaram nas últimas 36 horas, cada uma com o motivo da espera, para que nada se perca. Veja [Rotinas](/guide/routines).

## Por que estou vendo isso?

As mensagens proativas na caixa de entrada têm um botão de informações. Toque nele para abrir **Por que estou vendo isso?**, que mostra:

- A regra que enviou a mensagem: uma rotina e o gatilho dela em palavras (por exemplo, “quando você chegar em Casa”), seu resumo da manhã ou uma sugestão vinda de um aviso.
- **Usou:** os tipos de dados do aparelho que o bot consultou, se houver.
- **Urgência:** baixa, normal ou urgente.
- Por que ela esperou, se esperou. Por exemplo: “Esperou enquanto você estava em uma reunião e veio com o seu resumo.”

Para ouvir menos de um bot, toque em **Menos como isto**. O bot salva uma preferência fixada para enviar essas mensagens só quando realmente importam, ou para juntá-las ao seu resumo. Só você pode fazer isso com as suas próprias notificações.

## E-mail mensal do Casama

No Casama Cloud, você pode receber no máximo um e-mail por mês sobre as novidades e os próximos passos do Casama. Ele fica desligado, a menos que você o ative.

1. Abra **Configurações** e, em **App**, encontre **E-mail mensal do Casama**.
2. Ative ou desative.

Você também pode marcar a caixa ao criar uma conta, ou responder ao pequeno cartão acima dos seus chats. Todo e-mail tem um link para cancelar a inscrição, e cancelar por ali também desliga a chave no app. Excluir sua conta tira você da lista. Servidores auto-hospedados não mostram essa opção.

## Limites

- O horário silencioso segue o fuso horário que seus aparelhos informam. O app o salva depois que você entra e sempre que você volta a ele, então, depois de viajar, abra o app uma vez para levar seu horário silencioso, seu resumo e as rotinas do fuso antigo para o novo.
- Mensagens que esperam um resumo só são entregues por um resumo. Se nenhum bot estiver com os **Avisos** ativados, elas ficam na sua caixa de entrada sem push.
- Foco e direção precisam de um aparelho que informe esses dados. Veja em [Seus aparelhos](/guide/devices) quais plataformas fazem isso.
- No Windows e no Linux, as notificações só aparecem enquanto o Casama está rodando (na janela ou na bandeja). Elas não têm os botões Aprovar e Recusar.
- O indicador no ícone do app (iPhone e Mac) conta o que está esperando por você: aprovações, pedidos para assumir o controle e notificações não lidas.

## Veja também

- [Autonomia, aprovações e regras de ação](/guide/autonomy)
- [Rotinas](/guide/routines)
- [Seus aparelhos](/guide/devices)
- [Voz](/guide/voice)
