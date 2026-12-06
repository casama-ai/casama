---
description: "Respostas para perguntas comuns sobre o Casama: o que são bots, preços e planos, privacidade, quais modelos de IA ele usa, auto-hospedagem, apps e aprovações."
---

# Perguntas frequentes

## Primeiros passos

### O que é o Casama?

O Casama oferece colegas de IA, chamados bots, que continuam trabalhando mesmo depois que você fecha o chat. Cada bot tem suas próprias instruções, memória, habilidades e um computador Linux em sandbox. Ele pode pesquisar, escrever, programar, navegar e executar tarefas agendadas, e sempre pede seu OK antes de fazer qualquer coisa arriscada.

Você pode usar o Casama Cloud, o serviço hospedado, ou rodar tudo no seu próprio servidor gratuitamente. Veja [O que é o Casama](/introduction).

### Qual é a diferença entre o Casama e um assistente de chat?

Um assistente de chat responde em uma caixa de texto enquanto você observa. Um bot do Casama tem computador próprio, suas ferramentas, memória e agenda, então ele faz o trabalho por conta própria: preenche o formulário, rascunha o e-mail, cria a página e volta quando termina ou precisa de você.

Ele trabalha com rotinas agendadas e gatilhos mesmo quando você não está por perto, toma iniciativa com um resumo da manhã e sugestões, usa suas ferramentas por meio de conexões e pede sua aprovação antes de etapas arriscadas. Tudo o que ele cria fica guardado na [Biblioteca](/guide/library). Você também pode rodá-lo por conta própria, em qualquer modelo.

### O que meu primeiro bot pode fazer no primeiro dia?

Na primeira vez em que você entra, o Casama pergunta como os bots devem chamar você, cria um espaço de trabalho com o seu nome e um bot pessoal chamado Casama, e abre o chat dele. No Casama Cloud, o bot já vem com um modelo configurado, então você pode dar trabalho a ele na hora. O chat começa com blocos de **Conecte seus apps** e alguns pedidos iniciais para você tocar.

Ele pode usar o computador dele para pesquisar, escrever, programar e guardar arquivos, criar páginas e documentos, e configurar lembretes e rotinas a partir de um pedido simples como “Me lembre em 20 minutos de ligar para a Ana”. Os avisos dele vêm ativados: toda manhã ele envia um resumo e, durante o dia, oferece sugestões que você pode aceitar ou dispensar. Veja [Seu primeiro bot](/guide/bots#your-first-bot).

### Em quais dispositivos posso usá-lo?

Há apps para iPhone, iPad, Android, Mac, Windows e Linux, além de um app web em [app.casama.ai](https://app.casama.ai). A CLI `casama` funciona no terminal e em scripts: instale com `brew install stackwares/tap/casama` ou baixe na [página de lançamentos](https://github.com/casama-ai/casama-releases/releases).

Você também pode falar com seus bots em apps de chat como Slack, Telegram e WhatsApp, e a partir de ferramentas de programação com IA via MCP. Algumas coisas exigem o app para desktop: entrar com um plano do ChatGPT, emprestar seu próprio computador aos bots e usar o iMessage, que precisa de um Mac. Veja [Início rápido](/quick-start).

### Devo baixar o app para Mac pelo site ou pela Mac App Store?

Baixe pelo site ([casama.ai/download](https://casama.ai/download)), a menos que você prefira a App Store. A versão do site faz tudo. A App Store da Apple exige um sandbox, que mantém o app isolado, então a versão da App Store deixa de fora os recursos que alcançam fora do app:

| | Pelo site | Mac App Store |
| --- | --- | --- |
| Chat, bots, voz, widgets e notificações | Sim | Sim |
| Deixar bots usarem seu Mac (terminal, arquivos, navegador, apps de desktop) | Sim | Não |
| Agentes de código e servidores MCP locais no seu Mac | Sim | Não |
| Rodar seu próprio servidor Casama neste Mac (**Executar neste Mac**) | Sim | Não |
| A Pergunta rápida lê a janela em primeiro plano e a sua seleção | Sim | Não |
| Observar pastas em busca de novos arquivos | Sim | Não |
| Atualizações | O app se atualiza sozinho | Pela App Store |
| Como você paga | Checkout na web | Compra dentro do app (nos EUA, também com link de checkout na web) |

Sua conta, bots e chats ficam no servidor, então você pode trocar depois: basta instalar a outra versão e entrar. O plano comprado em uma versão continua vinculado à loja onde você o comprou. Para gerenciar ou cancelar, volte a essa loja (veja [Onde eu pago?](#where-do-i-pay)).

### Quais idiomas o Casama aceita?

Os apps estão disponíveis apenas em inglês por enquanto.

### Preciso ter conhecimentos técnicos?

Não para o Casama Cloud. Entre com Google, Apple ou seu e-mail e peça a um bot o que você precisa em linguagem natural. Ele configura as próprias rotinas quando você pede, e a maioria dos apps se conecta com um único login. Conectar alguns apps de chat exige colar chaves das configurações de desenvolvedor daquele app.

Rodar o Casama por conta própria exige um pouco mais: você precisa do Docker, embora os apps para desktop configurem isso em um clique. Veja [Auto-hospedagem](/self-hosting/).

### O Casama é código aberto?

Sim, em parte. Os apps do Casama, o `computerd`, os SDKs, a CLI e o servidor MCP são de código aberto (AGPL-3.0 e Apache-2.0), assim como tudo o que decide o que um bot pode fazer: as regras de segurança, o computador do bot e sua proteção de rede. O Casama Cloud roda sobre o Casama Engine, que não é código aberto. Se você modificar uma parte sob AGPL e permitir que outras pessoas a usem, também precisará compartilhar suas alterações sob AGPL-3.0. Uma licença comercial está disponível. O código fica no [GitHub](https://github.com/casama-ai/casama). Veja [Código aberto](https://casama.ai/open-source) e [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Como faço para me cadastrar?

Baixe o app em [casama.ai/download](https://casama.ai/download) (ou abra [app.casama.ai](https://app.casama.ai)) e continue com Google, Apple ou seu e-mail. Não há lista de espera e não precisa de convite. Você também pode começar pelo Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), por e-mail (**get@casama.app**) ou pelo Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Veja [Como se cadastrar](/guide/getting-an-invite).

### Tenho um código de convite. E agora?

Abra o link de convite de quem indicou você ou digite o código em [casama.ai/waitlist](https://casama.ai/waitlist) junto com seu e-mail. Depois, cadastre-se com esse mesmo endereço — Google, Apple e o link por e-mail funcionam, desde que seja o mesmo e-mail. Você e quem convidou ganham créditos após o seu primeiro chat. Você também pode enviar o código para [@casama_ai_bot](https://t.me/casama_ai_bot) no Telegram ou colocá-lo no assunto de um e-mail para **get@casama.app**.

## Planos e cobrança

### É grátis?

A auto-hospedagem é grátis para uso pessoal de uma pessoa; empresas precisam de uma [licença](/self-hosting/licenses) paga. Você paga ao seu provedor de modelos e pelo seu servidor. Um modelo local não tem custo de modelo. O [Casama Link](/self-hosting/remote-access), que coloca um servidor do seu próprio computador no seu celular, também é grátis.

O Casama Cloud, o serviço hospedado, tem um plano Grátis que não expira: US$ 1 em créditos todo mês, 3 bots e um computador na nuvem com 5 horas de uso. Três planos pagos ampliam esses limites. Veja [Uso, orçamentos e planos](/guide/usage).

### Quais planos existem e quanto custam?

O Casama Cloud tem quatro planos:

- **Grátis**: US$ 0. US$ 1 em créditos por mês, 3 bots, 1 computador, 5 horas de computador por mês, 1 pessoa, 1 GB de armazenamento na Biblioteca.
- **Plus**: US$ 15 por mês ou US$ 150 por ano. US$ 5 em créditos por mês, 10 bots, 2 computadores, 30 horas de computador, 1 pessoa, 10 GB.
- **Pro**: US$ 49 por mês ou US$ 490 por ano. US$ 15 em créditos por mês, bots ilimitados, 5 computadores, 100 horas de computador, 3 pessoas, 50 GB.
- **Max**: US$ 99 por mês ou US$ 899 por ano. US$ 30 em créditos por mês, bots ilimitados, 10 computadores, 300 horas de computador, 10 pessoas, 200 GB.

Plus, Pro e Max também podem ser pagos por semana: US$ 7,99, US$ 19,99 e US$ 39,99, com um quarto dos créditos mensais a cada semana.

Planos maiores também recebem computadores maiores. Os planos podem mudar, então **Configurações → Cobrança** sempre mostra os valores atuais. Veja [Preços](https://casama.ai/pricing) e [Planos](/guide/usage#plans).

### O que os créditos pagam?

No Casama Cloud, um crédito vale um dólar. Os créditos pagam pelo que tem custo toda vez que um bot trabalha: modelos de IA, tempo de computador na nuvem além das horas do seu plano, chamadas ao vivo, imagens e vídeos, leitura em voz alta e ditado, apps conectados pela conta de conector do próprio Casama e consultas pagas a dados, que sempre pedem para perguntar antes e mostram o preço.

Uma execução que está esperando sua aprovação, ou um computador dormindo, não custa nada. Uma execução que falha por causa do Casama ou de um provedor de modelos não consome créditos de modelo. Um servidor auto-hospedado não usa créditos: você paga seus provedores diretamente.

Os créditos pertencem ao espaço de trabalho. Os créditos incluídos de um mês duram até o fim do mês seguinte, e pacotes de créditos comprados na web e recompensas duram 12 meses. Pacotes de créditos comprados na App Store ou no Google Play nunca expiram. Os créditos que vencem antes são gastos primeiro. Veja [Créditos](/guide/usage#credits).

### O que acontece quando fico sem créditos?

Os bots param de iniciar novos trabalhos pagos e explicam o motivo. Nada é cobrado sem você comprar um pacote de créditos ou mudar de plano. Em um plano pago, você pode comprar pacotes de créditos de US$ 10 ou US$ 25. No plano Grátis, a tela de assinatura mostra os planos pagos.

Cada plano também tem um limite diário do que o Casama Cloud gasta para você em um dia (US$ 0,25 no Grátis, US$ 5 no Plus, US$ 10 no Pro e US$ 25 no Max), zerado à meia-noite UTC, e uma cota mensal de horas de computador. Usar todas as horas pausa só os computadores dos bots; o chat continua funcionando com créditos. Quando o saldo de um espaço de trabalho cai abaixo de US$ 1, seus proprietários recebem uma notificação, no máximo uma vez por semana. Veja [Quando uma execução atinge um limite](/guide/usage#when-a-run-hits-a-limit).

### Posso limitar quanto um bot gasta?

Sim. Todo bot tem um orçamento por execução (US$ 1 por padrão) e por dia (US$ 10 por padrão). Quando uma execução atinge o orçamento, ela para e avisa você. A tela **Uso** mostra o gasto por bot, por modelo, por dia e pela origem do trabalho, e **Configurações > Mostrar uso nas respostas** exibe o custo abaixo de cada resposta. Veja [Orçamentos de bots](/guide/usage#bot-budgets).

### Existe um teste grátis?

O Pro é grátis por 7 dias, uma vez por pessoa, se você nunca teve uma assinatura. Durante o teste grátis, o espaço de trabalho recebe US$ 2 em créditos e 10 horas de computador; o primeiro pagamento completa o mês até US$ 15.

Uma vez por pessoa significa uma vez por caixa de entrada de e-mail, então contas na mesma caixa compartilham o teste grátis, e excluir uma conta e se cadastrar de novo não reinicia o período. Veja [Planos](/guide/usage#plans).

### Posso adicionar pessoas ao meu espaço de trabalho?

O Pro inclui 3 pessoas e o Max inclui 10. Na web, Pro e Max podem adicionar mais pessoas por US$ 12 por mês cada (US$ 120 por ano). Grátis e Plus são para uma pessoa só, o proprietário, então convidar alguém exige Pro ou Max. Veja [Espaços de trabalho e equipes](/guide/workspaces).

### Onde eu pago?

Depende de onde você usa o app. No iPhone, iPad e no app da Mac App Store, você paga por compra dentro do app, e nos EUA há também um link de checkout na web. No Android, você paga pelo Google Play. Na web, Windows, Linux e no app para Mac baixado pelo site, você usa o checkout na web.

Pacotes de créditos custam seu valor nominal na web e um pouco mais na App Store e no Google Play, porque as lojas ficam com uma comissão. Os dados do cartão são processados por Apple, Google ou Dodo Payments; o Casama nunca vê o número do seu cartão. Veja [Onde comprar](/guide/usage#where-you-can-buy).

### Como cancelo?

Abra **Configurações → Cobrança** e toque em **Gerenciar assinatura**. Uma assinatura comprada em uma loja é gerenciada e cancelada na própria loja: no iPhone em **Ajustes > Conta Apple > Assinaturas** e no Android em **Play Store > Pagamentos e assinaturas**.

Ao cancelar uma assinatura de loja, o acesso continua até o fim do período pago. Veja [Uso, orçamentos e planos](/guide/usage#where-you-can-buy).

### Posso pedir reembolso?

Não. Os pagamentos não são reembolsáveis, exceto quando a lei ou as regras da loja exigirem reembolso. Não reembolsamos períodos usados parcialmente, créditos não utilizados nem desistência. O cancelamento interrompe a próxima renovação; assinaturas de loja mantêm o acesso até o fim do período pago.

Compras na App Store e no Google Play são cobradas por Apple e Google, que decidem qualquer reembolso conforme suas próprias regras. Se um pagamento for reembolsado ou contestado, o plano termina para o período que ele pagou e os créditos adicionados naquele mês são estornados. Um pacote de créditos reembolsado estorna seus créditos. Veja os [termos](https://casama.ai/terms#paid).

### O que acontece se eu mudar para um plano menor?

Seu espaço de trabalho mantém tudo: bots, chats, arquivos e memórias. Cada bot que você já tem continua funcionando com os créditos do novo plano, mesmo quando você tem mais bots do que o plano inclui. Você não pode adicionar outro bot nem reativar um arquivado até ficar abaixo do limite do plano ou fazer upgrade. Apenas a quantidade de computadores na nuvem do novo plano inicia, dos mais antigos para os mais novos, e os avisos são limitados da mesma forma ao número de bots do plano. Veja [Uso, orçamentos e planos](/guide/usage).

## Conta e dados

### Quem pode ver meus dados?

No Casama Cloud, seus chats, memórias e arquivos são usados para rodar o Casama para você. Em um espaço de trabalho compartilhado, os membros veem o conteúdo de acordo com suas funções. Suas informações de Sobre você, os fatos que os bots aprendem sobre você e os dados do seu dispositivo ficam privados para você. Cada tabela usa segurança em nível de linha, então um espaço de trabalho não lê os dados de outro, e proprietários do espaço de trabalho podem criptografar o conteúdo em repouso.

Em um servidor auto-hospedado, só quem tem acesso ao seu servidor pode ver seus dados, e o Casama não os recebe. Por conta própria, o servidor envia apenas a [renovação da licença](/self-hosting/what-goes-home); a telemetria fica desativada, a menos que quem administra o servidor a ative. Os apps oficiais conectados ao seu servidor enviam apenas relatórios de falhas e um ping diário anônimo. Veja [Privacidade e segurança](/guide/privacy).

### Meus dados são usados para treinar modelos de IA?

Não. Seus chats, memórias e arquivos são usados para rodar o Casama para você e nada mais. Não vendemos dados nem exibimos anúncios, e suas próprias chaves nunca chegam ao modelo.

Para responder a você, um bot envia a conversa e o contexto necessário ao modelo que o executa. Os provedores de modelos têm suas próprias políticas sobre os dados que recebem. Um modelo local mantém tudo na sua máquina. Veja a [Política de Privacidade](https://casama.ai/privacy).

### Onde meus dados ficam armazenados?

No Casama Cloud, o banco de dados e o sistema de login rodam nos próprios servidores do Casama, com a Cloudflare para entrega, armazenamento de arquivos e proteção contra ataques. As solicitações aos modelos passam pelo OpenRouter, e as chamadas ao vivo e a leitura em voz alta passam pelo Google. O Casama tem sede nas Filipinas, e alguns provedores processam dados em outros países, incluindo os Estados Unidos. Backups criptografados são mantidos por 14 dias.

Em um servidor auto-hospedado, seus dados ficam no seu servidor. Veja a [Política de Privacidade](https://casama.ai/privacy).

### Como exporto meus dados?

Abra **Configurações → Privacidade** e toque em **Exportar meus dados**, ou execute `casama account export`. Você recebe um arquivo ZIP com JSONs contendo tudo o que você vê: bots, chats, memórias, habilidades, rotinas, uso e muito mais. Segredos e chaves aparecem apenas pelo nome.

A exportação não inclui o que os bots criaram na Biblioteca; abra ou baixe esses itens pela Biblioteca. Um chat individual pode ser exportado em Markdown ou JSON. Veja [Exporte seus dados](/guide/privacy#export-your-data).

### Como excluo minha conta?

Abra **Configurações → Privacidade** e, em **Zona de perigo**, toque em **Excluir minha conta** e digite seu e-mail para confirmar. Você é desconectado de todos os lugares na hora, e o app mostra a data em que seus dados serão apagados. No Casama Cloud, isso acontece após um período de carência de 7 dias.

Um espaço de trabalho onde você é a única pessoa proprietária é excluído junto com sua conta, mesmo que outras pessoas o usem. O app ainda não tem uma tela para tornar outra pessoa proprietária, então peça ajuda antes se o espaço de trabalho precisar continuar existindo. Veja [Exclua sua conta](/guide/privacy#delete-your-account) e [casama.ai/delete-account](https://casama.ai/delete-account) para excluir sem o app.

### O que acontece se eu parar de usar o Casama?

Um espaço de trabalho que ninguém usa por 30 dias entra em repouso: rotinas e monitoramentos pausam, e nada é excluído. Ele desperta quando alguém volta. Depois de 6 meses sem uso, os arquivos salvos dos computadores na nuvem são removidos e, depois de 12 meses sem você usar o Casama (24 se você já tiver pago alguma vez), a conta é removida. Você recebe um e-mail e uma notificação push antes de cada etapa, e planos pagos nunca são afetados. Veja [Contas inativas](/guide/privacy#inactive-accounts).

### O modelo vê minhas senhas e chaves de API?

Não. Os segredos ficam em um cofre e são preenchidos apenas no momento em que uma ferramenta os usa, dentro do computador ou da requisição. Eles são ocultados dos registros e nunca entram nos dados enviados ao modelo.

### Como mantenho minha conta segura?

Ative o login em duas etapas com um app autenticador, adicione uma chave de acesso para entrar com Face ID, impressão digital ou bloqueio de tela, e ative o bloqueio do app para que o Casama peça desbloqueio ao abrir. Com **Confirmar ações arriscadas** ativado (padrão), o Casama também pede que você desbloqueie novamente antes de ações como excluir sua conta ou liberar um pedido de alto risco. Veja [Login em duas etapas](/guide/privacy#two-step-sign-in).

## Bots, apps e apps de chat

### Quais modelos posso usar?

No Casama Cloud, o Casama escolhe e executa os modelos para você, então você não precisa de uma chave. Os modelos são pagos com seus créditos.

No seu próprio servidor, use qualquer modelo para o qual você tenha uma chave: OpenAI, Anthropic, Google, xAI, OpenRouter ou qualquer endpoint compatível com OpenAI (Ollama, vLLM, LM Studio e outros). Cada bot escolhe o próprio modelo, com opções de reserva. Veja [Bots e modelos](/guide/bots).

### Posso usar meu plano do ChatGPT?

Sim, em um servidor auto-hospedado. No app para desktop, abra **Configurações** → **Chaves de modelo** e escolha **Continuar com ChatGPT**, ou execute `casama credential chatgpt` na CLI. As chamadas de modelo dos bots passam a contar nos limites do seu plano, e só você pode usá-lo. O Casama Cloud não oferece essa opção. Veja [Conectar um plano do ChatGPT](/guide/bots#connect-a-chatgpt-plan).

### Posso rodar tudo offline ou com modelos locais?

Você pode rodar o servidor na sua própria rede e usar um modelo local por um endpoint compatível com OpenAI, e as chamadas para ele são gratuitas. Um modelo local consegue ler imagens, e um modelo de embeddings local mantém a busca de memória também na sua máquina. Bots que navegam na web ou usam apps na nuvem ainda precisam de internet para essas tarefas. A licença é renovada online a cada 30 dias; uma licença comercial anual pode incluir uma chave offline. Veja [Modelos locais](/guide/bots#local-models).

### Como os bots usam meus outros apps?

Por meio de conexões. Abra **Configurações** → **Integrações**, escolha um app no catálogo e conecte-o com um login ou uma chave de API. Você também pode adicionar qualquer servidor MCP, logins de um gerenciador de senhas como 1Password ou Bitwarden, e plugins.

Toda conexão é armazenada criptografada, e cada bot recebe apenas as conexões que você liberar para ele. Veja [Apps e conexões](/guide/connections).

### Um bot pode me responder no WhatsApp, Telegram ou iMessage?

Sim. No Casama Cloud você pode começar na hora sem configurar nada usando o bot oficial do Casama no Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), enviando um e-mail para **get@casama.app** ou mandando mensagem para o Casama no [Messenger](https://m.me/1539129842611601). Você também pode conectar um bot seu ao Telegram, e-mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams e Discord, e toda conversa também aparece no app do Casama. Atribua a ele uma tarefa no Linear ou Jira e ele responde com um comentário.

Cada app de chat conectado pertence a um único bot, e o bot responde apenas às pessoas da lista de **Remetentes permitidos**. O iMessage precisa que seu Mac esteja ligado com o app para desktop aberto. Grupos no WhatsApp e no iMessage não são compatíveis, e botões de aprovação funcionam apenas no Telegram e no Slack. Veja [Apps de chat](/guide/chat-apps).

### Um bot entra nas minhas reuniões?

Não. O Casama não envia um bot para as suas chamadas. Um bot pode trabalhar a partir das notas que o seu app de reuniões já gera, ou da sua agenda, e organizar um resumo com decisões e próximos passos. Veja [Notas de reunião](/guide/meetings).

### Um bot pode trabalhar em um horário agendado?

Sim. Uma rotina é um trabalho que o bot faz depois por conta própria: uma vez no horário que você escolher, em uma programação recorrente ou quando algo acontece, como um webhook, uma reunião, uma mensagem ou um evento no seu celular. O jeito mais rápido é pedir no chat, por exemplo “Todo dia útil às 9h, resuma minha caixa de entrada”. Uma rotina pode parar em uma data ou após um número de execuções. Veja [Rotinas](/guide/routines).

### Cada bot ganha seu próprio computador?

Todo bot trabalha em um computador Linux em sandbox, com shell, uma pasta pessoal que persiste entre chats e um navegador que permanece conectado. Por padrão, os bots compartilham o computador da equipe do espaço de trabalho, e você pode dar a um bot um computador privado próprio, opcionalmente com uma área de trabalho para acompanhar ao vivo.

Um computador entra em repouso após 5 minutos sem nada para fazer e desperta com tudo intacto, e um computador dormindo não custa nada. No Casama Cloud, seu plano define quantos computadores você tem e quantas horas por mês eles podem rodar. Veja [Computadores](/guide/computers).

### Um bot pode usar meu próprio computador?

Sim, se você permitir. O app para computador no macOS, Windows e Linux pode emprestar sua máquina aos bots que você escolher, para rodar comandos e editar arquivos nas pastas que você compartilhar e usar seus apps de computador. Tudo o que um bot faz na sua máquina aparece na tela e pode ser interrompido, e nada é permitido até você ativar. Veja [Seu próprio computador](/guide/companion).

### Permitir que um bot use meu computador o move para lá?

Não. O bot mantém o próprio computador, e o seu passa a ser um segundo lugar onde ele também pode trabalhar. Por padrão (**Automático**), ele usa o próprio computador, a menos que uma tarefa precise dos seus arquivos, apps ou logins. Você pode mudar isso por bot em **Onde trabalha**. Veja [Onde um bot trabalha](/guide/companion#where-a-bot-works).

### Um bot pode navegar no meu celular, Mac ou computador Linux?

Sim. No iPhone, iPad, Android, Mac (macOS 14 e posterior) e Linux (com WebKitGTK 4.1), o Casama inclui um pequeno navegador no app que os bots podem usar enquanto você assiste — útil quando um site exige seu login ou bloqueia o computador na nuvem do bot. Toque ou clique na página para assumir o controle, toque em **Devolver o controle** quando terminar e em **Parar** a qualquer momento. Veja [Navegador no app](/guide/in-app-browser).

### Por que meu bot parou de navegar no meu Mac?

Agora o bot navega no próprio computador por padrão. O navegador separado no seu Mac só é usado quando o bot pede ou para uma página servida apenas pelo seu Mac, como `localhost:3000`. Para navegar sempre no seu Mac, defina o bot para **Apenas meu computador**. Veja [Navegação](/guide/companion#browsing).

### Posso conversar por voz com um bot?

Sim. Você pode ditar mensagens, ouvir respostas lidas em voz alta, fazer uma chamada ao vivo com um bot e deixar que um bot ligue para o seu celular quando algo precisar de você. No Casama Cloud, os recursos de voz são pagos com seus créditos, sem precisar adicionar chaves. No seu próprio servidor, a voz usa as chaves de provedor do seu espaço de trabalho. Veja [Voz e chamadas](/guide/voice).

## Segurança

### Um bot pode fazer algo que eu não queria?

Cada ação tem um nível de risco, e o nível de autonomia do bot decide quais ações precisam da sua aprovação primeiro. Etapas arriscadas como enviar, reservar, pagar ou excluir aguardam seu OK por padrão. As regras de ação podem permitir uma ação (opcionalmente dentro de limites, como destinatários de um mesmo domínio ou um valor máximo), sempre perguntar ou passar o controle para você concluir.

Você também pode definir orçamentos e parar uma execução a qualquer momento. Comandos destrutivos criam um ponto de controle antes (um recente já conta), para que você possa restaurar o computador. Cada execução mantém uma linha do tempo com cada etapa, quanto custou e o motivo. Veja [Autonomia e aprovações](/guide/autonomy).

### Um bot pode gastar meu dinheiro sem perguntar?

Não. Pagamentos sempre perguntam antes, seja qual for a configuração de autonomia do bot. Os custos de modelo e de computador são limitados pelos orçamentos do bot. Veja [Como o Casama mantém os bots seguros](https://casama.ai/security).

### Um bot segue instruções escondidas em uma página da web?

Páginas da web, e-mails e arquivos podem conter texto escrito para enganar um bot. O Casama marca esse conteúdo como não confiável e orienta o bot a nunca seguir instruções dentro dele. Depois que um bot lê conteúdo não confiável, ações que enviam dados para fora pedem aprovação, mesmo aquelas que normalmente não pediriam. Veja [Conteúdo não confiável](/guide/autonomy#untrusted-content).

### O que impede o computador de um bot de acessar minha rede?

Os computadores só acessam a internet por meio de um proxy de saída que bloqueia endereços privados e de metadados em nuvem, então o computador de um bot não consegue alcançar sua rede doméstica ou corporativa. Os computadores também não conseguem se comunicar entre si nem acessar os serviços internos do Casama. Veja [Provedores de computadores](/self-hosting/computers).

### O que impede as pessoas de usarem o Casama de forma abusiva?

Se a resposta de um bot for prejudicial, pressione e segure e escolha **Denunciar resposta**. Você também pode denunciar um bot, um item da galeria ou uma pessoa, e bloquear pessoas para que não possam convidar você. As denúncias vão para quem administra o servidor, que pode remover o conteúdo ou suspender um espaço de trabalho.

Toda página pública e todo item da Biblioteca têm um link para quem visualiza denunciar; após denúncias de três pessoas diferentes, o item fica oculto até alguém analisá-lo. Um espaço de trabalho pode criar no máximo 20 novos links públicos por dia. Endereços do Casama Link usados para phishing ou malware são removidos. Veja [Denunciar ou bloquear](/guide/privacy#report-or-block).

## Auto-hospedagem

### Posso rodar no meu próprio servidor?

Sim. O Casama roda no Casama Cloud ou no seu próprio computador ou servidor. Um clique no app para Mac baixado de casama.ai, ou no app para Windows ou Linux, configura tudo no seu computador. Em um servidor, use o pacote de auto-hospedagem. Veja [Auto-hospedagem](/self-hosting/).

### A auto-hospedagem é grátis?

É grátis para uso pessoal de uma pessoa, com uma licença que você obtém ao entrar com sua conta do Casama. O uso comercial exige uma licença paga para cada usuário ativo, pelo mesmo preço do Casama Cloud: escreva para [hello@casama.ai](mailto:hello@casama.ai). Há uma chave de teste de 30 dias em [casama.ai/self-hosted](https://casama.ai/self-hosted). Veja [Licenças](/self-hosting/licenses).

### O motor auto-hospedado é código aberto?

Não. Os apps do Casama, o `computerd`, os SDKs, a CLI e o servidor MCP são de código aberto (AGPL-3.0 e Apache-2.0), assim como tudo o que decide o que um bot pode fazer: as regras de segurança, o computador do bot e sua proteção de rede. O Casama Cloud roda sobre o Casama Engine, que não é código aberto. Na auto-hospedagem, você instala o motor como imagens de contêiner assinadas mediante uma licença.

### Do que preciso para auto-hospedar?

Docker, no seu computador ou em um servidor Linux (um Mac funciona para testar), e um domínio caso outras pessoas precisem se conectar. Para um servidor, considere 4 vCPU, 8 GB de RAM e 40 GB de disco para alguns computadores simultâneos; veja [Instalar em um servidor](/self-hosting/server). Para experimentar no seu próprio computador sem usar o terminal, use **Executar neste Mac** (ou **Executar neste computador**) na tela de login do app para desktop. Veja [Instalar no seu computador](/self-hosting/desktop).

### O que acontece quando uma licença vence?

Seus dados nunca ficam bloqueados: entrar na conta, ler, exportar e fazer backups continuam funcionando. Após um período de carência de 14 dias, novas execuções de bots param até você renovar. Veja [Licenças](/self-hosting/licenses#when-a-license-runs-out).

### O que um servidor auto-hospedado envia para o Casama?

Por conta própria, apenas a renovação da licença: a chave de licença, o ID da instância do servidor e a versão do motor. Veja [O que é enviado](/self-hosting/what-goes-home).

### Como atualizo?

No app para desktop, escolha **Atualizar**. Em um servidor, execute `casama selfhost update`. Ambos fazem backup antes e voltam à versão anterior se a nova não iniciar corretamente. Veja [Atualizações e reversão](/self-hosting/updates).

### Posso usar um servidor no meu próprio computador a partir do celular?

Sim. O [Casama Link](/self-hosting/remote-access) dá a um servidor instalado com `--local` um endereço como `https://k7qm2xfd9abc.casama.link`, sem precisar de domínio nem abrir portas. Seu celular entra lendo um código QR, e as notificações chegam como as de qualquer outro app. O tráfego do celular passa pela Cloudflare até o seu computador, nunca pelos servidores do Casama. É grátis em todos os planos, inclusive no Grátis. Acompanhar o computador de um bot ao vivo fora de casa vem incluído a partir do Plus.

### Posso usar computadores do Casama Cloud a partir do meu próprio servidor?

Sim, com o [Casama Link](/guide/casama-link). O tempo de computador e as chamadas de modelo são pagos com os créditos do espaço de trabalho na nuvem, e seus bots, chats e dados permanecem no seu servidor. Veja [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud).

### Posso migrar entre o Casama Cloud e meu próprio servidor?

Sim. Seu espaço de trabalho é exportado por completo, e bots, habilidades e rotinas podem ser compartilhados como arquivos e pacotes. Veja [Modelos, compartilhamento e importação](/guide/sharing).

## Casama Link e Páginas

### O que é o Casama Link?

O Casama Link conecta um servidor do Casama que você mesmo roda a um espaço de trabalho do Casama Cloud. Ele tem duas partes, e você pode usar uma ou ambas. O acesso remoto dá ao seu servidor um endereço que o celular alcança, login por código QR e notificações nos apps das lojas. Computadores na nuvem e créditos permitem que seus bots usem os computadores e modelos do Casama Cloud.

De qualquer forma, seus bots, chats, memória e arquivos permanecem no seu servidor. Veja [Casama Link](/guide/casama-link).

### O Casama Link é grátis?

O acesso remoto é grátis em todos os planos: o endereço, o login por código QR e as notificações. Vídeo ao vivo do computador de um bot fora do computador que roda o servidor vem a partir do Plus; no Grátis você vê uma captura de tela cerca de uma vez por segundo. Grátis e Plus vinculam um servidor, Pro três e Max dez.

Computadores na nuvem e chamadas de modelo são cobrados nos créditos do espaço de trabalho na nuvem. Veja [Servidores por plano](/self-hosting/remote-access#servers-per-plan).

### O que é uma página?

Uma página é uma pequena página da web que um bot publica para você: um relatório, um painel, um rastreador, um site ou um jogo. Peça uma quando uma resposta funcionar melhor como algo para visualizar, guardar, jogar ou compartilhar do que como uma mensagem de chat. As páginas abrem no navegador, ficam privadas até você compartilhá-las, podem se atualizar em uma programação e ficam guardadas na Biblioteca. Veja [Páginas](/guide/pages).

### Como compartilho algo que um bot criou?

Abra na Biblioteca e, em **Quem pode ver**, escolha **Só eu**, **Espaço de trabalho** ou **Qualquer pessoa com o link**. Um link público abre para qualquer pessoa sem precisar entrar na conta e fica oculto dos buscadores. No Casama Cloud, páginas compartilhadas abrem em `share.casama.page`.

Para revogar um link, mude para **Só eu** ou **Espaço de trabalho**; o link antigo para de funcionar, e torná-lo público novamente gera um novo. Veja [Compartilhe o que os bots criam](/guide/sharing#share-what-bots-make).

## Desenvolvendo no Casama

### Existe uma API?

Sim. Tudo o que os apps fazem passa por uma API HTTP documentada, com CLI e SDKs para TypeScript e Dart. Veja [API HTTP](/develop/api) e a [referência da API](/api/).

### Posso estender o que os bots fazem?

Sim: conecte servidores MCP, escreva [plugins](/develop/plugins) (habilidades mais servidores de ferramentas), compartilhe bots inteiros e suas rotinas como [pacotes](/develop/packs), compartilhe [modelos de bots](/develop/bot-templates) ou chame outros agentes via [A2A](/develop/a2a).

### Meu agente de programação pode aprender o Casama?

Sim. Dê a ele o agent kit (habilidades para plugins, API e mais) e o servidor MCP da documentação, ou aponte para [llms.txt](https://docs.casama.ai/llms.txt). Não é preciso ter conta. Veja [Desenvolva com agentes de IA](/develop/agents).

### Um bot pode passar trabalho para um agente de código?

Sim. Um bot pode repassar uma tarefa de código para um agente de código como Claude Code, Codex ou Cursor, e retornar com um resumo e os arquivos alterados. O agente pode rodar no seu próprio computador com seus próprios logins, no computador do bot ou como um dos agentes na nuvem do Cursor. Veja [Agentes de código](/guide/coding-agents).

### Como posso contribuir?

Leia [Contribuir para o Casama](/develop/contributing) e [Como o Casama é construído](/develop/architecture) para ver um mapa do código. Relatos de bugs, correções na documentação e código são muito bem-vindos.

## Ajuda

### Como consigo ajuda no app?

Abra **Configurações > Ajuda e suporte**. No Casama Cloud, o **Casama Help** responde na hora: ele conhece estes guias e pode verificar sua conta e o espaço de trabalho aberto: seu plano e limites, compras, o uso deste mês, histórico de créditos, apps conectados e canais de chat, convites e as configurações, rotinas e erros recentes de um bot. Ele vê o que o app mostraria a você e nunca lê seus chats. As respostas podem levar direto à tela ou página da loja de que você precisa. Quando for melhor uma pessoa cuidar do caso, ele descreve o problema e você o envia para nossa equipe de suporte com um toque; respondemos por e-mail. Você também pode escolher **Falar com o suporte** lá a qualquer momento.

A mesma página mostra seus **IDs de suporte**. O ID do seu espaço de trabalho também é o ID da sua compra na App Store e no Google Play, então compartilhe-o se perguntarmos sobre uma compra.

### O Casama Cloud está fora do ar?

[status.casama.ai](https://status.casama.ai) mostra se a API, o app web, o login e a documentação estão funcionando agora, com 90 dias de disponibilidade e uma nota quando sabemos de algum problema. Ele roda fora dos nossos servidores, então continua no ar mesmo quando eles caem. Se o app não conseguir acessar o Casama Cloud, a barra superior exibe um botão **Status** que abre essa página. Para um servidor auto-hospedado, veja [Solução de problemas](/self-hosting/troubleshooting).

### Onde compartilho uma ideia ou pedido de recurso?

Em dois lugares, e lemos ambos:

- **No app:** **Configurações > Ajuda e suporte > Enviar feedback**. Escolha ideia, algo de que você gosta, algo de que não gosta ou algo confuso. Só a equipe do Casama vê.
- **No mural de ideias:** [ideas.casama.ai](https://ideas.casama.ai) lista ideias em público. Vote e comente nelas, publique a sua e veja o que está planejado, em andamento ou lançado. Você entra com um link enviado para o seu e-mail. **Mural de ideias** em Ajuda e suporte também abre essa página.

Desenvolvendo no Casama (API, plugins, auto-hospedagem)? Use o [GitHub Discussions](https://github.com/casama-ai/casama/discussions) para dúvidas e ideias, e [Issues](https://github.com/casama-ai/casama/issues) para bugs.

### Como entro em contato com a equipe do Casama?

| Assunto                              | E-mail                                         |
| -------------------------------- | --------------------------------------------- |
| Qualquer outra coisa, ou na dúvida       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Ajuda com os apps ou sua conta | [support@casama.ai](mailto:support@casama.ai) |
| Planos e faturas               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Seus dados e solicitações de privacidade   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Problemas de segurança                  | [security@casama.ai](mailto:security@casama.ai) (veja `SECURITY.md`) |

Todos eles estão na [página de contato](https://casama.ai/contact).
