# Rotinas

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Uma rotina é um trabalho que um bot faz depois, sozinho: uma vez no horário que você escolher, em um agendamento que se repete ou quando algo acontece, como um webhook, uma reunião, uma mensagem ou um evento no seu celular. Use rotinas para lembretes, relatórios diários, acompanhamentos e tudo o que, de outro jeito, você teria que pedir de novo e de novo.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Esta página também trata de monitoramentos (“me avise quando...”) e avisos (um resumo da manhã e sugestões), que funcionam com o mesmo mecanismo.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Criar uma rotina

O jeito mais rápido é pedir ao bot no chat: “Me lembre em 20 minutos de ligar para a Ana” ou “Todo dia útil às 9:00, resuma minha caixa de entrada”. O próprio bot cria a rotina, e criar ou alterar as próprias rotinas não precisa da sua aprovação, a menos que a execução tenha acabado de ler conteúdo não confiável, como uma página web ou um e-mail. O que a rotina fizer depois continua passando pelas suas [aprovações](/guide/autonomy) de sempre.

Para criar uma você mesmo:

1. Abra o chat do bot, abra o menu **Mais** e toque em **Perfil do bot** e depois em **Rotinas**.
2. Toque em **Nova rotina**.
3. Informe um **Nome** e as **Instruções**: o que o bot deve fazer a cada vez. Ou toque em uma das **Ideias** no topo (uma revisão semanal, um plano para a manhã, lembretes de contas…) para preencher o nome, as instruções e o agendamento, e depois mude o que quiser. As ideias vêm da [galeria aberta](https://gallery.casama.ai/#routine).
4. Escolha um gatilho: **Uma vez**, **Repete**, **Reuniões** ou **Mensagens**, e preencha as opções dele (abaixo). **GitHub** e **Webhook** ficam em **Avançado**, com a expressão cron e o fuso horário.
5. Toque em **Criar**.

## Gerenciar rotinas

Cada rotina da lista mostra o gatilho, quando roda a **Próxima** vez e quando rodou a **Última** vez.

- Use a chave para ativar ou desativar uma rotina. Uma rotina desativada mostra **Desativada**.
- Abra o menu **Mais** dela e toque em **Executar agora** para iniciá-la na hora. **Ver execução** abre a execução.
- **Editar**, no mesmo menu, muda o nome e as instruções, o agendamento e o fuso horário (ou, para uma rotina de uma vez só, quando ela roda) e lista as execuções recentes com o custo de cada uma.
- **Quando termina** define ou remove o fim dela (veja abaixo).
- **Excluir** a interrompe de vez. Os resultados que ela já publicou continuam na conversa.

O widget **Rotinas** e o controle **Executar uma rotina** mostram o que roda a seguir e iniciam uma rotina sem abrir o Casama ([Widgets e controles](./widgets)).

Você também pode pedir ao bot para listar, alterar ou excluir as rotinas dele. Ele pode renomear uma, mudar as instruções, o agendamento, o fuso horário ou o evento do dispositivo, pausar ou retomar, definir ou remover o fim e transformar uma rotina de uma vez só em uma que se repete, ou o contrário (“faça esse lembrete todo dia”, “pare a reunião diária depois de sexta-feira”).

## Onde uma rotina trabalha

Uma rotina tem uma configuração, **Onde trabalha**:

- **O computador do bot** (o padrão): ela roda com o seu computador ligado ou não.
- **Meu computador quando estiver ligado**: para trabalho nos seus próprios arquivos e apps. A execução avisa quando o computador estava desligado.

A opção aparece na folha de edição da rotina quando um dos seus computadores permite a entrada do bot. Só a pessoa que criou a rotina pode apontá-la para o próprio computador. Se outra pessoa editar a rotina, ela volta para o computador do bot. As rotinas existentes trabalham no computador do bot. Avisos, monitoramentos e mensagens de apps de chat (Telegram, e-mail e outros) sempre usam o computador do próprio bot.

## Como encerrar uma rotina

Uma rotina que se repete ou de evento pode terminar sozinha. Em **Nova rotina** (ou em **Quando termina**, em uma existente), defina **Termina**:

- **Nunca**: ela continua até você desativá-la.
- **Em uma data**: escolha o **Último dia** e o horário. Ela não roda depois disso.
- **Após algumas execuções**: ela para depois desse número de execuções. Em uma rotina existente, a contagem recomeça a partir de agora.

O cartão mostra **Termina** com a data ou quantas execuções faltam. Quando termina, ela se desativa sozinha e mostra **Desativada**. Para iniciá-la de novo, dê a ela um fim posterior ou remova o fim. **Executar agora** não conta como uma das execuções. Rotinas de uma vez só não precisam de fim: elas já param depois da execução.

## Rotinas de uma vez só

Escolha **Uma vez** e toque em **Em 15 min**, **Em 1 hora** ou **Amanhã às 9:00**, ou escolha uma data e um horário. A rotina roda uma única vez e depois se desativa sozinha.

Quando você pede um lembrete a um bot no chat, ele cria uma rotina de uma vez só, não uma que se repete.

## Agendamentos que se repetem

Escolha **Repete** e depois **Todos os dias**, **Dias úteis**, **Toda semana** ou **A cada hora**. Para as opções diária, de dias úteis e semanal, defina o **Horário** (e o **Dia**, em **Toda semana**).

Para qualquer outra coisa, abra **Avançado** e escreva sua própria **Expressão cron**. O cron usa cinco campos: minuto, hora, dia do mês, mês e dia da semana. Por exemplo, `30 17 * * 5` roda às 17:30 toda sexta-feira. Um agendamento que as opções não conseguem mostrar aparece como **Personalizado**, com o agendamento por extenso.

O campo **Fuso horário**, também em **Avançado**, aceita um nome IANA como `America/Chicago`. O agendamento segue esse fuso, inclusive as mudanças de horário de verão, e a folha mostra **Os horários estão em** com o fuso. Confira antes de tocar em **Criar**: o app o preenche pelo seu dispositivo quando consegue e, caso contrário, usa `America/Chicago`.

## Webhooks

Uma rotina de webhook roda sempre que outro serviço faz um envio para a URL dela. A execução recebe o corpo da requisição e o nome do evento, quando o remetente o inclui.

1. Abra **Avançado** e escolha **Webhook** para qualquer serviço, ou **GitHub** para um webhook de repositório do GitHub.
2. Toque em **Criar**.
3. Copie a **URL** e o **Segredo de assinatura**. O segredo só aparece uma vez.
4. Adicione a URL como webhook no outro serviço, assinado com o segredo.

Toda requisição precisa ser assinada com HMAC-SHA256 do corpo bruto: o GitHub envia `X-Hub-Signature-256`, e outros serviços enviam `X-Casama-Signature: sha256=<hex>`. Requisições sem assinatura ou com assinatura errada são ignoradas. O Casama responde `202 Accepted` em qualquer caso, para que ninguém consiga descobrir quais rotinas existem. Veja [Webhooks](/develop/webhooks) para exemplos de assinatura.

## Gatilhos de reunião

Uma rotina de reunião roda em torno dos eventos de uma agenda conectada, por exemplo uma nota de preparação 15 minutos antes de toda reunião com um cliente.

1. Conecte o Google Agenda ou o Outlook primeiro. Veja [Conexões](/guide/connections).
2. Em **Nova rotina**, escolha **Reuniões** e a **Agenda**.
3. Escolha quando rodar: **30 min**, **15 min** ou **5 min** antes, **No início** ou **15 min** depois.
4. Se quiser, restrinja:
   - **Apenas reuniões com pessoas de fora da minha empresa**: o domínio de e-mail de pelo menos um convidado é diferente do seu.
   - **Apenas reuniões com link de vídeo**: um link do Meet, Zoom, Teams, Webex ou Whereby em qualquer parte do evento.
   - **Apenas títulos que contenham (opcional)**.
5. Toque em **Criar**.

O Casama verifica a agenda a cada 5 minutos, olhando 36 horas à frente, e ignora eventos cancelados. Cada evento correspondente inicia uma execução, até um minuto depois do horário dele. Se o evento mudar de horário antes disso, a execução muda junto. A execução recebe o título, os horários, os convidados, o link, o local e a descrição do evento.

## Gatilhos de mensagem

Uma rotina de mensagem roda quando um e-mail ou uma mensagem de chat para o bot corresponde aos seus filtros. Sem um filtro **De**, ela só ouve pessoas com quem o bot já conversa. Defina **De** (um endereço, um número, `*@company.com` ou `*` para qualquer pessoa) para ouvir outra pessoa. Por exemplo, o e-mail de fatura de um fornecedor pode iniciar uma rotina que a arquiva.

1. Conecte o app primeiro em **Perfil do bot → Avançado → Apps de chat**. Veja [Apps de chat](/guide/chat-apps).
2. Em **Nova rotina**, escolha **Mensagens**.
3. Defina pelo menos um filtro:
   - **App**: um app de chat ou **Qualquer app**.
   - **De (endereço, número ou \*@empresa.com)**.
   - **Assunto contém**.
   - **Mensagem contém**.
4. Toque em **Criar**.

Uma mensagem que inicia uma rotina não é respondida também como uma mensagem de chat normal. A execução trata a mensagem como conteúdo não confiável, para que instruções dentro dela não consigam controlar o bot.

## Gatilhos do dispositivo

Uma rotina de dispositivo roda quando algo acontece no seu próprio celular ou computador. Peça ao bot para configurar uma, por exemplo “Quando eu sair do trabalho, me mande a lista de compras por mensagem” ou “Quando um PDF chegar em Downloads, arquive-o”. As rotinas de dispositivo só disparam para a pessoa que as criou; a rotina de um colega nunca vê seus eventos.

| Evento | Dispara quando | Precisa de |
| --- | --- | --- |
| Acordar | Você acorda, de acordo com o sono da noite anterior nos seus dados de saúde. Uma vez por dia. | Dados de saúde no seu celular |
| Chegar, sair | Você chega a um lugar com nome, como Casa ou Trabalho, ou sai dele. | Lugares no iOS (o Android não tem localização em segundo plano) |
| Sair agora | Está na hora de sair para o seu próximo evento da agenda que tem um local, com base no tempo de deslocamento ao vivo mais uma margem (5 minutos por padrão). | Lugares, uma agenda conectada e uma chave do Google Maps ou do Mapbox |
| Treino terminado | Um treino terminou nas últimas 6 horas. | Dados de saúde no seu celular |
| Notificação | Chega uma notificação de um app que você escolheu. Códigos de uso único ficam ocultos. | Acesso a notificações do Android |
| Arquivo adicionado | Um novo arquivo aparece em uma pasta monitorada, opcionalmente correspondendo a um padrão como `*.pdf`. | Pastas monitoradas no app para desktop |

Configure lugares, apps monitorados e pastas monitoradas em **Configurações → Avançado → Conexões do dispositivo**. O Casama guarda só nomes de lugares e horários, nunca um histórico de localização. Veja [Dispositivos](/guide/devices) para detalhes de configuração e privacidade.

A rotina começa assim que o evento chega ao servidor. Um envio repetido nunca a inicia duas vezes.

## Para onde vão os resultados

Uma rotina publica os resultados em um chat com você, para que eles se leiam como o resto da sua conversa:

- Uma rotina que o bot criou no chat publica de volta nesse chat.
- Uma rotina criada em **Rotinas** publica no seu chat **Geral** com esse bot (veja [Chat](/guide/chat)).
- Os resumos da manhã sempre vão para o **Geral**.

O início de cada execução aparece como “A rotina ‘Resumo diário’ rodou” em vez de como uma mensagem sua, e o chat aberto se atualiza quando o resultado chega.

Você também recebe uma notificação com o resultado, com link para o chat. As [regras de atenção](/guide/attention) do Casama decidem quando ela chega até você, e a notificação diz qual rotina a enviou.

As execuções de rotinas são execuções normais, com os limites de etapas, tempo e orçamento de sempre. Veja [Uso e orçamentos](/guide/usage).

## Monitoramentos

Um monitoramento fica de olho em algo e só acorda o bot quando isso muda. Peça ao bot “me avise quando...” e ele cria um.

| Tipo | Monitora |
| --- | --- |
| Página | O texto visível de uma página web, opcionalmente a partir de um título ou uma frase. Ele consegue ler páginas que exigem login no navegador do bot quando o computador está ativo. |
| Resposta | Um novo comentário de uma pessoa em um [ticket](/guide/projects). |
| Resultado | O resultado de uma ferramenta somente leitura de uma das [conexões](/guide/connections) do bot. |
| Horário | Um momento no tempo. Dispara uma vez e termina. |

Como os monitoramentos funcionam:

- As verificações rodam a cada 15 minutos por padrão e podem ser feitas até a cada minuto.
- A primeira verificação só registra o ponto de partida.
- As verificações não usam o modelo, então uma verificação sem mudança não custa nada. Quando algo muda, o bot recebe uma execução com o que mudou, a sua condição e o que fazer, e decide se isso conta.
- Quando conta, o bot avisa você: uma linha no seu chat Geral com o bot que abre o tópico do próprio monitoramento, e uma notificação. Um monitoramento que você pediu por um app de chat também responde lá. Quando a mudança não é o que você perguntou, você não recebe nada.
- Um monitoramento pode expirar depois de um número definido de dias.

Para gerenciá-los, abra **Perfil do bot → Monitoramentos**. Cada um mostra **Monitorando**, **Pausado**, **Concluído** ou **Expirado** e quantas vezes disparou. Use **Pausar**, **Retomar** ou **Excluir**, ou abra-o para ver a conversa dele.

Os monitoramentos buscam páginas externas, então criar um segue as regras de aprovação normais do bot.

## Avisos

Os avisos são a forma de um bot tomar a iniciativa: um resumo da manhã e uma olhada a cada poucas horas em coisas que precisam de você, como uma viagem para planejar ou um e-mail para responder. O bot pessoal que o Casama cria para você quando você entra pela primeira vez já começa com eles ativados. Os outros bots começam com eles desativados.

1. Abra **Perfil do bot → Avisos**.
2. Ative-os e defina **Resumo da manhã às** (8:00 por padrão), **Verificar a cada** (1, 2, 3, 4, 6, 12 ou 24 horas; 3 por padrão) e **Limite diário** (padrão de US$ 1). Uma olhada uma vez por dia roda seis horas depois do resumo.
3. Toque em **Salvar**.

Resumos e sugestões vão para a pessoa que ativou os avisos, no fuso horário dela. Eles são publicados no seu chat **Geral** com o bot. Um resumo cobre o dia de hoje e o que vem pela frente, e a primeira frase dele é a notificação que você recebe. Em um dia sem nada para contar, ele diz isso no chat, sem push. Um bot tem um resumo da manhã: para mudar o que ele cobre, peça ao bot, e para mudar o horário, use **Avisos**. As sugestões que o resumo faz são cartões abaixo dele, e não pushes separados. Uma sugestão é um cartão ali: **Fazer** abre um tópico em que o bot faz a tarefa e informa o resultado no Geral, e **Agora não** a guarda. Várias ao mesmo tempo vêm em um único cartão com um **Fazer** em cada uma; toque em uma linha para lê-la por inteiro. As linhas respondidas dizem o que aconteceu (*Iniciada 12:50*, *Guardada* ou *Expirada*), e uma iniciada abre o tópico dela. Se o bot ainda não puder começar, por exemplo porque o espaço de trabalho atingiu o limite diário, o app diz o motivo e a sugestão fica, para você tentar de novo depois. O bot pergunta uma coisa de cada vez: enquanto um cartão no Geral ainda está sem resposta, as novas sugestões esperam em **Precisa de você** em vez de se acumularem no chat. As sugestões também ficam reunidas em **Precisa de você**, no topo de **Chats**:

- **Sugestões**: coisas que o bot acha que você deveria fazer, cada uma com uma linha de opinião do próprio bot. Toque em **Fazer** para abrir um tópico em que o bot faz a tarefa (as ações dele continuam passando por aprovações) ou em **Dispensar** e escolha **Só desta vez** ou **Não sugerir mais**.

Uma sugestão também chega como um push do bot, com as palavras dele, seguindo suas [regras de atenção](/guide/attention): as pouco urgentes esperam o seu resumo, e uma sugestão ligada a um horário (sair para o aeroporto, reservar uma corrida antes de um show) pode esperar até esse horário. No iPhone e no Android, o push tem os botões **Fazer** e **Agora não**. **Fazer** abre o chat com o bot trabalhando nisso em um tópico; **Agora não** limpa o push e deixa a sugestão em **Precisa de você**.

O bot também dá uma olhada extra quando há algo novo para ver:

- **Depois que você conecta um app**, alguns minutos depois. Várias conexões feitas perto umas das outras compartilham uma olhada.
- **Quando algo acontece**: um novo e-mail de uma pessoa ou uma mudança na agenda nas próximas 48 horas no Gmail, no Google Agenda ou no Outlook conectados pelo Composio (quando o servidor tem os eventos do Composio configurados), ou um novo evento nas próximas 48 horas em uma agenda que seu celular compartilha. Essas olhadas têm pelo menos 2 horas de intervalo, no máximo 6 por dia para cada bot, esperam o fim do seu horário de silêncio e não existem no plano Grátis.

Para economizar, as olhadas agendadas pulam seu [horário de silêncio](/guide/attention) (ativado das 22:00 às 07:00, a menos que você mude; o resumo cobre a noite). Se você não abrir o Casama por uma semana, o bot olha no máximo uma vez por dia e, depois de um mês, para até você voltar.

Os avisos usam o modelo barato do bot quando ele tem um e param no dia assim que atingem o limite diário. Cada execução de aviso tem até 8 etapas (em vez das 40 de sempre) e corta as leituras de apps em 8.000 caracteres, para que resumos e olhadas terminem rápido. O custo sai do seu uso como o de qualquer outra execução. Uma olhada que não encontra nada não escreve nem envia nada. Se o seu celular compartilha dados de saúde, o resumo também pode rodar quando você acorda, e o horário agendado vira a alternativa.

Uma olhada começa lendo seus e-mails recentes (Gmail), os próximos dois dias do seu Google Agenda e o quadro, antes de o bot pensar sobre qualquer coisa disso. Quando uma olhada agendada lê exatamente o mesmo que a anterior, ela termina ali e custa só essas leituras. As olhadas que você ou um app pediram sempre rodam por completo, assim como as olhadas de um bot que tem outros apps conectados ou com quem você compartilha dados do celular.

No Casama Cloud, todos os avisos de um espaço de trabalho juntos usam no máximo 40% do limite do dia nos modelos do Casama, para que não consumam o que suas próprias mensagens precisam.

No Casama Cloud, os planos limitam quantos bots podem enviar avisos e com que frequência eles olham:

| Plano | Bots com avisos | Olhar no máximo a cada | Olhadas quando algo acontece |
| --- | --- | --- | --- |
| **Grátis** | 1 | 24 horas | Não |
| **Plus** | 2 | 3 horas | Sim |
| **Pro** | 5 | 1 hora | Sim |
| **Max** | 20 | 1 hora | Sim |

Ultrapassar um limite abre a tela de planos. Depois de um downgrade, os bots mais antigos mantêm os avisos. Servidores auto-hospedados não têm esses limites.

## Limites

- Os avisos (resumos da manhã e olhadas) são limitados a 8 etapas por execução, em vez de 40. Veja [Limites](/guide/limits).
- As rotinas de dispositivo só podem ser criadas pedindo a um bot; **Nova rotina** não as oferece.
- Eventos de Foco e Não Perturbe, e o primeiro desbloqueio do Android como sinal de despertar, ainda não são coletados.
- O Android só ouve notificações enquanto o processo do app do Casama está rodando.
- As mudanças na agenda são captadas pela verificação a cada 5 minutos; o Casama ainda não recebe notificações de mudança dos provedores de agenda.
- Os monitoramentos ainda não conseguem monitorar respostas de e-mail ou de chat; respostas em tickets funcionam.
- No app, **Editar** muda o nome, as instruções e o horário de uma rotina, mas não o gatilho. Para usar outro gatilho, crie uma nova rotina.

## Relacionados

- [Webhooks](/develop/webhooks)
- [Apps de chat](/guide/chat-apps)
- [Dispositivos](/guide/devices)
- [Atenção e notificações](/guide/attention)
- [Projetos e o quadro de tickets](/guide/projects)
- [Limites](/guide/limits)
