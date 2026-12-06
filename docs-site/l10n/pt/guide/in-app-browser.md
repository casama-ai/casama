# Um navegador que seus bots podem usar no seu celular, Mac ou computador Linux

Seus bots já navegam no próprio computador. No iPhone, iPad, Android, Mac (macOS 14 e posterior) e Linux (com WebKitGTK 4.1, 2.40 ou mais recente), eles também podem usar um pequeno navegador dentro do Casama enquanto você assiste.

<ReelStrip :ids="['a1', 'a11', 'a16', 'b9']" />

## Quando ele é usado

Para pesquisas comuns e rotinas em segundo plano, os bots continuam usando o próprio computador, para poderem trabalhar enquanto você faz outras coisas. O Casama usa ou oferece o navegador do seu aparelho quando isso ajuda:

- **Você pede.** Diga “abra booking.com no meu celular”, “no meu Mac”, “no meu computador” ou “aqui”.
- **Um site precisa do seu login ou bloqueia o computador do bot.** O Casama mostra um cartão de **Escolha de navegador** direto no chat: **Neste celular / Neste Mac / Neste computador**, **No seu Chrome** (se o Casama para Chrome estiver online) ou **No computador do seu bot**, com **Lembrar para este site**. Mesmo quando um site usa uma página de bloqueio que o Casama não reconheceu automaticamente, o bot oferece esse cartão para você decidir.
- **Um site que você lembrou para este aparelho.** Depois que você escolhe “Lembrar para este site” (ou adiciona um site nas Configurações), seus bots o abrem ali direto, sem perguntar.
- **Você escolheu “Sempre este dispositivo”.** Aí toda página que um bot abre em um chat que você tem aberto vai para este navegador, então você vê tudo o que ele faz. O próprio computador dele só é usado quando você pede, para coisas que este navegador não consegue fazer ou quando você não está no chat (as rotinas continuam rodando lá).

## O botão do navegador

Um **botão de globo** fica na barra superior do chat de um bot, ao lado do botão de chamada, sempre que o navegador deste aparelho estiver pronto. Toque nele para abrir o navegador: a página que um bot está usando ou, se não houver, a sua própria navegação com um campo de endereço. Toque e segure (clique com o botão direito em um computador) para ver **Os bots navegam aqui**, a mesma chave que **Sempre este dispositivo** nas Configurações. O botão fica colorido enquanto está ativado.

Se você estiver com o mesmo chat aberto em mais de um aparelho (por exemplo, no celular e no Mac ou computador Linux), o Casama abre o navegador no app no aparelho de onde você enviou sua última mensagem.

## Configuração e ajustes

Não há etapa de pareamento manual: assim que você entra em um celular, Mac ou computador Linux compatível, ele fica pronto para todos os seus bots. Você pode ajustá-lo a qualquer momento em **Configurações → Conexões do dispositivo → Navegador neste celular** (ou **Navegador neste Mac** / **Navegador neste computador**):

- **Quando um bot precisa de um navegador:** **Sempre este dispositivo**, **Perguntar quando ajudar** (padrão), **Sempre o computador do bot** ou **Preferir este dispositivo** (só logins e sites bloqueados).
- **Bots que podem usá-lo:** **Todos os seus bots** (padrão), ou desative isso para escolher bots individualmente.
- **Sites:** veja e remova sites lembrados (**Sempre**, **Computador do bot (não perguntar)** ou **Nunca**).
- **Entrar em um site:** abra um site você mesmo, faça login e toque em **Permitir que meus bots usem este site**. Nada do que você navega por conta própria é enviado para lugar nenhum.
- **Limpar dados de navegação:** desconecta este navegador de todos os sites.

## Enquanto um bot trabalha ali

- Em celulares e janelas estreitas, um pequeno cartão no chat mostra a página; toque nele para ver em tela cheia. Em telas largas (tablets, Mac e Linux), o navegador abre no painel lateral ao lado do chat, com botões de ícone para **Assumir o controle**, **Devolver o controle** e **Parar**.
- Enquanto um bot está controlando a página, uma moldura brilhante na cor da sua marca envolve a página, e o cursor do bot mostra onde ele clica e digita. Quando o bot pausa para perguntar ou passar o controle, a moldura fica âmbar e fixa. (Com Reduzir Movimento ativado, a moldura fica fixa.)
- **Toque ou clique na página e o bot pausa.** Toque em **Devolver o controle** quando terminar.
- Antes de uma etapa que envia, publica, exclui, compartilha ou faz login, o bot pergunta. Quando a sua mensagem pediu para ele fazer o seu cadastro ou login (“me cadastre no sitegpt.ai”), isso conta como o seu sim para o botão de cadastro ou login no site que ele abriu para isso, só naquela execução; qualquer outra coisa continua perguntando.
- **Fazer login:** quando um site pede um login, o bot mostra um cartão de login com **Entrar na página** (você assume o controle e digita você mesmo) ou **Compartilhar login** (salvo no cofre para aquele bot e aquele site, para que o Casama o preencha só no host daquele site; o bot nunca vê a senha). Google, Apple, Microsoft e PayPal sempre pedem que você mesmo faça login na página.
- Compras e trocas de senha ficam para você terminar: o bot para e diz o que falta.
- Os números de cartão você digita. **Códigos por e-mail:** quando um site envia um código de uso único por e-mail enquanto o bot faz o seu cadastro, o bot pode encontrá-lo na própria caixa de e-mail, no seu Gmail ou Outlook conectado, ou em um código que você digitou no chat. O Casama o preenche no site que o enviou, uma vez, durante aquela execução; ele nunca vai para outro site, e o bot nunca o vê. Qualquer outro campo de código fica para você digitar.
- **Sua vez:** quando uma etapa precisa de você, o bot primeiro diz no chat o que fazer (por exemplo, “Digite o código do seu e-mail na caixa e depois toque em Devolver o controle”), a página mostra a mesma linha, e o bot espera por **Devolver o controle**. Ele pede cada campo só uma vez.
- Um bot nunca vê senhas, números de cartão ou códigos. Nas respostas dele, o e-mail e o telefone da sua própria conta aparecem como “seu e-mail” e “seu telefone”.
- **Parar** encerra na hora.

## Bom saber

- **Celulares:** funciona enquanto aquele chat estiver aberto na tela e mantém a tela do celular ligada enquanto o bot trabalha. Se a sua conexão cair rapidamente ou você sair do app por um momento, o Casama espera até 30 segundos pelo aparelho voltar antes de parar.
- **Mac e Linux:** funciona enquanto a janela do Casama estiver aberta, mesmo atrás de outro app. Fechar ou minimizar a janela, ou sair do app, encerra. O Mac exige **macOS 14 ou posterior**; o Linux usa o **WebKitGTK 4.1 (2.40 ou mais recente)** do computador e abre normalmente sem ele (Configurações → Conexões do dispositivo mostra o comando de instalação para a sua distribuição se ele não estiver instalado). No Linux com X11, a página ao vivo aparece embutida com um cursor nativo; no Wayland, a visualização mostra capturas de tela ao vivo e abre uma janela separada quando você assume o controle ou faz login.
- **Windows:** use o [Casama para Chrome](/guide/chrome) para o seu próprio navegador com login.
- Os logins ficam no próprio armazenamento de cookies do Casama no seu aparelho; os logins do Safari e do Chrome não são compartilhados.
- Sites de bancos, saúde, gerenciadores de senhas e documentos do governo ficam bloqueados, a menos que você ative um tipo, e aí cada visita pergunta.
- Sair da conta desfaz o pareamento do seu aparelho automaticamente. Os administradores do espaço de trabalho podem desativar o recurso em **Configurações do espaço de trabalho → Privacidade**.

## Veja também

- [Computadores](/guide/computers)
- [Seu próprio computador](/guide/companion)
- [Casama para Chrome](/guide/chrome)
- [Privacidade e segurança](/guide/privacy)
