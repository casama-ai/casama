# Como migrar do Grok Bot para o Casama

Este guia relaciona as ideias do Grok Bot às do Casama e mostra como trazer seus Bots. O jeito mais rápido é colar a configuração de cada Bot no Casama: o nome, as instruções, os agendamentos, as habilidades e os apps vêm junto, e você entra de novo nos apps dele. Você também pode recriar um Bot manualmente.

O Casama não tem vínculo com a xAI nem com o Grok Bot. Grok Bot é uma marca registrada do respectivo proprietário.

## O que corresponde a quê

| No Grok Bot | No Casama | Leia |
| --- | --- | --- |
| Um Bot | Um bot, com as próprias instruções, modelo, memória, habilidades, rotinas e computador | [Bots e modelos](/guide/bots) |
| Um computador na nuvem compartilhado por todos os seus Bots | Um computador Linux isolado para cada bot | [Computadores](/guide/computers) |
| Agendamentos e eventos | Rotinas: uma vez, repetidas, reuniões, mensagens, GitHub ou um webhook | [Rotinas e gatilhos](/guide/routines) |
| Modelos e o marketplace de modelos | A galeria aberta, além de Compartilhar como modelo e Importar um bot | [Modelos, compartilhamento e importação](/guide/sharing) |
| Bots de equipe no Slack ou no Teams | Apps de chat conectados a um bot e espaços de trabalho para as pessoas | [Apps de chat](/guide/chat-apps), [Espaços de trabalho e equipes](/guide/workspaces) |
| Um fluxo que você grava uma vez | Ensinar mostrando: grave no computador do bot e isso vira uma habilidade | [Ensinar mostrando](/guide/teach) |
| Regras de “perguntar antes” | O nível de autonomia e as regras de ação de um bot | [Autonomia e aprovações](/guide/autonomy) |
| Uma cota semanal de uso e depois cobrança pelo custo dos tokens | Créditos no Casama Cloud com orçamento por execução e por dia, ou suas próprias chaves de modelo quando auto-hospedado | [Uso, orçamentos e planos](/guide/usage) |

## Antes de começar

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Escolha onde o Casama roda.** O Casama Cloud tem um plano gratuito, e os bots rodam em modelos que o Casama escolhe. No seu próprio servidor, você traz uma chave de modelo e pode usar qualquer provedor, um plano do ChatGPT ou modelos locais. Veja [auto-hospedagem](/self-hosting/) e [preços](https://casama.ai/pricing).
2. **Reúna o que cada Bot tem.** No Grok Bot, anote as instruções de cada Bot, os agendamentos, os apps que ele usa e os canais em que ele responde. Se você compartilhou um Bot como modelo, a configuração dele está no link do modelo.
3. **Tire os segredos do que você copiar.** Não cole chaves nem senhas nas instruções. O Casama guarda as credenciais separadamente, e elas nunca vão dentro de um modelo.

## Colar a configuração de um Bot

1. No Casama, selecione **Adicionar**, depois **Importar um agente**, depois **Colar configuração de um bot** e escolha **Grok Bot**.
2. **Copie** o prompt e envie para o seu Grok Bot. Ele responde com a configuração em um formato fixo.
3. Cole a resposta inteira no Casama e selecione **Próximo**.
4. Revise o nome, as instruções, as rotinas, as habilidades e as memórias, desmarque o que não quiser e importe.

Os agendamentos viram rotinas. Os eventos não vêm junto, e uma nota indica o gatilho do Casama mais próximo para cada um. Linhas que parecem chaves ou senhas são removidas. Veja [Colar a configuração de um bot](/guide/sharing#paste-a-bot-s-setup) para o formato e o que vira o quê.

Se o seu Bot não responder no formato, cole as instruções dele do Grok Bot: elas viram as instruções do novo bot.

## Bots feitos à mão

1. Na barra lateral, selecione **Adicionar** e depois **Novo bot**.
2. Em **Persona**, escolha um ponto de partida ou deixe em **Em branco** e cole as instruções do Grok Bot em **Instruções**. A galeria tem [bots iniciais](https://gallery.casama.ai/#bot) para tarefas comuns.
3. Dê um nome a ele e, em um servidor auto-hospedado, escolha uma chave de modelo e um modelo em **Avançado**.
4. Defina com que frequência ele pergunta antes de agir. Bots novos começam em **Perguntar em ações arriscadas**.

A principal diferença: cada bot tem o próprio computador. No Grok Bot, um computador e um conjunto de arquivos e logins são compartilhados por todos os Bots de uma pessoa. No Casama, o computador, os arquivos e os logins de um bot pertencem a esse bot, e você pode acompanhar ao vivo e assumir o controle. Bots de um espaço de trabalho que não têm computador próprio usam o computador da equipe, que é um por espaço de trabalho. Veja [Computadores](/guide/computers).

Você pode definir um limite de custo para cada bot, por execução e por dia, no perfil dele. Veja [Bots e modelos](/guide/bots#budgets-and-run-limits).

## Agendamentos e eventos viram rotinas

Peça ao bot no chat (“Todo dia útil às 9:00, resuma minha caixa de entrada”) e ele mesmo cria a rotina, ou abra o perfil do bot, depois **Rotinas** e depois **Nova rotina**.

- Um agendamento vira **Repete**, ou **Uma vez** para um único horário.
- Um evento vira **Reuniões** ou **Mensagens**, ou um gatilho de webhook ou do GitHub em **Avançado**.
- Você pode definir que uma rotina termine em uma data ou depois de algumas execuções.

O Casama não garante uma correspondência exata para cada tipo de evento do Grok Bot. Confira cada um na lista de gatilhos em [Rotinas e gatilhos](/guide/routines). A galeria tem [ideias](https://gallery.casama.ai/#routine) de rotinas, como um plano para a manhã ou uma revisão semanal.

## Modelos viram a galeria

O Grok Bot compartilha um Bot como um link que outra pessoa adiciona como cópia. O Casama faz o mesmo com **Perfil do bot**, depois **Avançado**, depois **Compartilhar como modelo**: salve um arquivo ou copie um link, válido por 30 dias. Quem recebe vê o que vem junto e depois importa. Chaves e logins nunca vêm com um modelo.

Para começar com um bot, uma rotina, uma habilidade ou um app prontos, explore a [galeria](https://gallery.casama.ai). Os itens correspondentes aos modelos do Grok Bot estão listados em [Modelos do Grok Bot e os equivalentes no Casama](https://casama.ai/compare/grok-bot-templates).

## Bots de equipe no Slack ou no Teams viram apps de chat

No Casama, um app de chat conecta um bot a uma ferramenta de mensagens: Telegram, e-mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams ou Discord.

1. Abra o bot e depois **Perfil do bot**, **Avançado**, **Apps de chat**, **Conectar um app de chat**.
2. Escolha Slack ou Microsoft Teams e cole as credenciais do seu app do Slack ou bot do Azure. O app de chat mostra um endereço de webhook para você colar de volta na ferramenta.
3. Em **Remetentes permitidos**, adicione as pessoas que podem falar com o bot. Até você fazer isso, ele não responde a ninguém.

Você mesmo cria o app do Slack ou do Teams, já que o Casama não instala um por você. Cada thread vira uma conversa que as pessoas do espaço de trabalho também veem no app do Casama. Para várias pessoas compartilharem um bot dentro do Casama, convide-as para um [espaço de trabalho](/guide/workspaces): por padrão, todos ali podem conversar com um bot, e você pode deixar um bot privado para pessoas escolhidas. As funções são Proprietário, Admin e Membro. Você também pode colocar vários bots em um [chat em grupo](/guide/group-chats).

## Fluxos gravados viram ensinar

O Grok Bot consegue aprender um fluxo com uma gravação. O Casama também, em um bot com computador desktop:

1. Abra o computador do bot, depois **Abrir visualização ao vivo** e depois **Assumir o controle**.
2. Abra **Mais**, depois **Ensinar uma tarefa**, e faça a tarefa uma vez. Marque como segredo tudo o que for sensível.
3. Toque em **Parar**. O bot cria um rascunho de habilidade a partir dos seus passos, e você revisa, salva e testa.

Você também pode salvar os passos como um replay que roda sem o modelo. Veja [Ensinar mostrando](/guide/teach).

## O endereço de e-mail de um Bot vira o endereço de e-mail de um bot

O Grok Bot dá a cada conta um único endereço, compartilhado por todos os seus Bots. O Casama dá a cada bot o seu: abra o bot, depois **Perfil do bot** → **Endereço de e-mail**, e escolha um nome. E-mails seus chegam como uma mensagem de chat que o bot responde; os de desconhecidos ficam guardados, mas não iniciam nada. Endereços com sinal de mais (`ada+shop@`) dão a cada tarefa seu próprio canal, e as rotinas podem acompanhá-los. Veja [O endereço de e-mail de um bot](/guide/bot-email).

## O que muda

- **Modelos.** No Casama Cloud, o Casama escolhe o modelo. Em um servidor auto-hospedado, você escolhe, por bot.
- **Hospedagem.** O Grok Bot roda só na nuvem da xAI. O Casama roda no Casama Cloud ou no seu próprio computador ou servidor (grátis para uso pessoal; licença paga para empresas).
- **Gastos.** O Casama mostra quanto custou cada resposta, e uma execução para quando atinge o orçamento.
- **Maturidade.** O Casama é novo e tem uma comunidade menor que a do Grok Bot.

## Próximos passos

- Preços lado a lado: [Preços do Grok Bot](https://casama.ai/compare/grok-bot-pricing) e [O Grok Bot é grátis?](https://casama.ai/compare/is-grok-bot-free)
- A comparação completa: [Casama x Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
