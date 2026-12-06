# Voz e chamadas

Fale com seus bots em vez de digitar. Dite mensagens, ouça as respostas em voz alta, ligue para um bot ao vivo e deixe um bot ligar para o seu celular quando algo precisar de você. Os bots também podem criar áudio falado para você, como uma narração.

No Casama Cloud, a voz roda nas chaves do próprio Casama e é paga com seus [créditos](/guide/usage#credits), então não há chaves para adicionar nem provedores de voz para escolher. Se você ficar sem créditos, o ditado usa o reconhecimento de fala do seu próprio dispositivo. O restante desta seção é para servidores auto-hospedados, onde a voz roda nas chaves de provedor do próprio espaço de trabalho (ou em chaves que o administrador do servidor configurou para todos).

## De quais chaves você precisa

Adicione chaves em **Configurações** → **Chaves de modelo** → **Adicionar chave**.

| Recurso                      | Precisa de                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Ditado                    | Uma chave da OpenRouter, ou a compartilhada do servidor                                      |
| Ler em voz alta                   | Uma chave da OpenRouter, ou a compartilhada do servidor                                      |
| Áudio falado que um bot cria     | Uma chave da OpenRouter, ou a compartilhada do servidor                                      |
| Chamadas ao vivo                   | Uma chave do Google AI (Gemini), usada só para chamadas. Incluída no Casama Cloud e em servidores cujo administrador definiu uma chave para todo o servidor |
| Bot liga para o seu celular         | Uma chave do Google AI para a chamada, mais o push configurado no servidor para iOS e Android |
| Palavra de ativação                    | Nenhuma chave: roda no seu dispositivo                                                     |

Cada minuto, segundo ou caractere de voz fica registrado em [Uso](/guide/usage). Com as suas próprias chaves, o provedor cobra na sua própria conta.

## Ditar uma mensagem

1. Em um chat, toque em **Ditar** na caixa de mensagem. Permita o acesso ao microfone na primeira vez.
2. Fale e toque em **Parar e transcrever**.
3. O texto aparece na caixa de mensagem. Edite se quiser e envie.

O ditado usa o Whisper Large V3 Turbo na OpenRouter: a chave da OpenRouter do espaço de trabalho ou a compartilhada do servidor, quando o espaço de trabalho não tem uma.

Se o serviço de ditado falhar ou não estiver disponível, o app passa a usar o reconhecimento de fala do próprio dispositivo, quando o dispositivo tem um.

## Ouvir uma resposta em voz alta

Abra as ações de uma mensagem do bot e escolha **Ler em voz alta**. Isso usa o Gemini 3.8 Flash-Lite TTS na OpenRouter, com a chave da OpenRouter do espaço de trabalho ou a compartilhada do servidor. O áudio fica salvo por mensagem e por voz, então ouvir de novo não chama o provedor outra vez.

## Escolher a voz de um bot

A leitura em voz alta e as chamadas sempre usam vozes do Gemini, e o ditado sempre usa o Whisper, então não há serviço para escolher.

1. Abra **Perfil do bot** → **Voz**.
2. Se quiser, informe um **ID da voz**: uma das vozes integradas do Gemini, como Kore ou Puck. Deixe em branco para usar a Kore.
3. Toque em **Salvar**.

## Bots que criam áudio falado

Peça a um bot uma narração, uma locução, uma abertura de podcast ou uma mensagem lida em uma voz, e ele mesmo pode criar o áudio.

- Ele transforma até 4.000 caracteres em fala por clipe, em uma voz do Gemini como Kore, Puck ou Charon. Para textos mais longos, ele cria vários clipes e os junta no computador dele.
- O áudio toca abaixo da resposta do bot. Ele é salvo no computador do bot, quando ele tem um, e guardado na [Biblioteca](/guide/library).
- Com a autonomia padrão, o bot pergunta a você antes de criar o áudio.
- Ele usa o mesmo serviço de fala da leitura em voz alta (Gemini 3.8 Flash-Lite TTS na OpenRouter) e é contado do mesmo jeito em [Uso](/guide/usage). No Casama Cloud, é pago com créditos.

Música e efeitos sonoros não são suportados.

## Ligar para um bot ao vivo

As chamadas ao vivo e as ligações telefônicas usam o **Gemini Live**, com a chave do Google AI do espaço de trabalho ou a chave do Google do próprio servidor, quando o espaço de trabalho não tem uma. A voz do bot é uma das vozes integradas do Gemini (Kore, por padrão).

1. Em um chat, toque em **Iniciar chamada de voz** (o ícone de telefone no cabeçalho).
2. O bot atende e fala primeiro, como alguém atendendo o telefone: ele cumprimenta você, pelo nome quando sabe, e pergunta o que pode fazer. Depois é só conversar. Use **Silenciar** e **Desligar** como em uma ligação.

No Casama Cloud, as chamadas estão incluídas e são pagas com créditos; um espaço de trabalho sem créditos vê a tela de planos. Em um servidor auto-hospedado sem chave para chamadas ao vivo, a tela de chamada avisa isso, com **Obter chave gratuita do Google** (Google AI Studio) e **Adicionar chave de IA do Google** (abre **Chaves de modelo** com o Google já escolhido). Só proprietários e administradores podem adicionar chaves.

### Manter uma chamada enquanto você usa o app

Uma chamada continua quando você sai da tela de chamada. Volte, troque de aba, abra outro chat ou toque em um link, e a chamada continua.

- **Nos celulares**, a chamada encolhe para uma bolha com o rosto do bot que flutua sobre todas as telas. Um anel em volta dela pulsa com a voz do bot, e o tempo da chamada fica embaixo.
  - Arraste-a para qualquer lugar. Ela se encaixa no lado mais próximo e lembra qual foi.
  - Toque nela para voltar à chamada.
  - Toque e segure para ver **Silenciar** e **Encerrar chamada**.
  - Um selo de microfone desligado indica que você está no mudo. Um ponto âmbar indica que o bot precisa do seu OK para algo.
- **Em janelas largas** (Mac, web e tablets na horizontal com a barra lateral), a chamada fica fixa na parte de baixo da barra lateral: o bot, o tempo, **Silenciar** e **Encerrar chamada**. Clique nela para abrir a chamada.
- A tela de chamada tem um botão **Minimizar** no cabeçalho, que faz o mesmo que voltar.
- O chat ao qual a chamada pertence mostra uma barra no topo: “Em chamada com Ava, toque para voltar”.
- Enquanto a tela de chamada está aberta em um celular, a tela fica ligada.

Você pode estar em uma chamada de cada vez. Ligar para um segundo bot pergunta **Encerrar a chamada com Ava e ligar para Max?**: **Encerrar e ligar** salva a primeira chamada e inicia a segunda. Ligar de novo para o mesmo bot só abre a chamada dele. Se um bot ligar para você durante uma chamada, atender encerra a chamada atual primeiro; no desktop, o botão de atender do banner diz **Encerrar e atender**.

### Quando o bot trabalha em algo durante uma chamada

Peça algo maior em uma chamada (“marque o dentista”, “encontre um voo na sexta”), e o bot começa isso como uma tarefa no chat e continua conversando com você.

- Um cartão **Trabalhando nisso** e uma faixa abaixo do nome do bot (“Trabalhando em: encontrar um voo · 0:42”) ficam visíveis enquanto a tarefa roda. Toque na faixa para acompanhar.
- A chamada não desliga por silêncio enquanto uma tarefa roda ou espera por você.
- Quando a tarefa termina, falha ou precisa de você, o bot avisa, esperando ninguém estar falando. Se ele precisar do seu OK, **Permitir** e **Agora não** ficam no próprio cartão.
- **Veja o bot trabalhando:** quando a tarefa usa o computador do bot, uma pequena imagem ao vivo da tela dele aparece na chamada (ao lado da chamada, em janelas largas). Toque nela para ver a tela em tamanho cheio e assumir o controle; a chamada continua na bolha, e tocar na bolha traz você de volta. A imagem pequena se atualiza uma vez por segundo; o vídeo só começa quando você a abre em tamanho cheio.
- Diga **“pare isso”** para interromper o que o bot começou nesta chamada, ou **“me mostre”** para ver a tela dele.
- Depois que você desliga, o cartão da chamada lista o que foi iniciado nela, cada item com um link para o que foi feito.

### Depois de uma chamada

Uma chamada aparece no chat como um único cartão, em vez de um balão para cada frase:

- **Sobre o que foi:** um resumo de uma a três frases, escrito pelo bot alguns segundos depois que você desliga. Chamadas com menos de 30 segundos não recebem resumo.
- **Próximos passos:** coisas que, segundo o que foi dito, vão acontecer em seguida. **Fazer** passa um deles ao bot como um pedido normal no chat; o ✕ o guarda. Nada começa até você tocar.
- **Feito na chamada:** tarefas que o bot iniciou e coisas rápidas que ele fez enquanto vocês conversavam, como lembrar um fato, configurar um lembrete ou pesquisar algo. Toque em uma para abri-la.
- **Transcrição:** toque em **Transcrição** para ler a chamada palavra por palavra dentro do cartão. Chamadas longas abrem em uma folha onde você pode pesquisar e copiar.
- **Ligar de volta** liga de novo para o bot no mesmo chat, para ele lembrar o que vocês acabaram de conversar. É o botão principal quando a chamada caiu ou você perdeu a ligação do bot.
- **⋯** copia ou compartilha a chamada inteira, ou a exclui (o cartão e a transcrição).

Enquanto uma chamada está em andamento, o cartão dela mostra **Em chamada**, com a última coisa dita, e **Voltar à chamada**. Uma ligação perdida do bot deixa um cartão com o motivo da ligação.

O resumo usa um pouco do modelo pequeno do bot, como as sugestões de pedido em um chat vazio. Para desativá-lo em um bot: configurações do bot > **Voz** > **Resumir chamadas**.

### Chamadas com a tela desligada

Uma chamada continua como uma ligação telefônica quando você bloqueia o celular ou troca de app.

- **iPhone:** a chamada aparece na pílula verde e na tela de bloqueio, como qualquer ligação. Silencie e encerre por ali, ou com os botões dos seus AirPods ou do headset. (Na China continental, onde a Apple não permite isso, a chamada continua em segundo plano, sem os controles na tela de bloqueio.)
- **Android:** uma notificação de chamada mostra o bot, a duração da chamada, **Silenciar** e **Encerrar chamada**. Toque nela para voltar à chamada.
- **Tela de bloqueio do iPhone e Dynamic Island:** a chamada também aparece ali, com o bot, o tempo e aquilo em que o bot está trabalhando. No iOS 17 e posterior, ela tem **Silenciar** e **Encerrar chamada**; toque nela para voltar à chamada.
- **Barra de menus do Mac:** a barra de menus mostra o nome do bot e a duração da chamada. O menu dela traz a chamada no topo, com **Silenciar**, **Encerrar chamada** e **Mostrar chamada**.
- **Chega outra ligação** (uma ligação telefônica, FaceTime, Siri ou um alarme): sua chamada fica em espera. O bot aguarda em silêncio e, quando você volta, continua. Enquanto isso, o tempo mostra “Em espera”.
- **Desconectar os fones** passa a chamada para o alto-falante; ela não para.
- **Trocar de rede** (sair do Wi-Fi) mostra “Reconectando” por um momento, e depois a chamada continua.
- **Na web**, a chamada continua em uma aba em segundo plano, e o título da aba mostra “Em chamada” com o tempo.
- Fechar o app deslizando encerra a chamada. O que foi dito já está salvo.

Uma chamada em um chat existente sabe como esse chat foi: o bot ouve as últimas mensagens (digitadas ou faladas; até 20, cerca de 600 tokens, com as longas encurtadas) antes de atender, para você continuar de onde parou.

### A tela de chamada

O bot aparece como o mascote de nuvem do Casama, animado para a chamada. Bots sem ícone de mascote aparecem como a nuvem lavanda do Casama.

- Enquanto você fala, ele ouve: um sorriso suave, piscadas, olhares e um aceno de cabeça.
- Enquanto ele fala, a boca se mexe, ele quica um pouco e o orbe dele pulsa. Ele cresce um pouco com a voz.
- Ele esmaece quando você silencia e fica cinza se a chamada cair.
- Nos celulares, as chamadas tocam pelo alto-falante. Toque no botão de áudio (**Viva-voz**) para mudar para o fone de ouvido do aparelho (**Telefone**). Com fones Bluetooth ou com fio conectados, ele os lista para você escolher.
- **Legendas** mostra as últimas linhas da conversa abaixo do orbe. Desative para ver só o orbe; a escolha fica salva no dispositivo.
- Com a redução de movimento ativada nas configurações do sistema, o mascote fica parado.

O que você precisa saber:

- Antes de usar uma ferramenta, o bot avisa (“Deixa eu verificar isso”), para a chamada não ficar em silêncio. Uma ferramenta que leva mais de cerca de 12 segundos passa o resultado para o chat, e o bot avisa você.
- Cada ferramenta aparece como um cartão acima das legendas, em palavras simples e com o assunto (“Pesquisando na web”, “melhor época para replantar uma samambaia”). Ele gira enquanto roda, mostra uma marca de seleção quando termina e depois se recolhe. Cartões que demoram contam os segundos.
- Quando uma ação precisa do seu OK, o cartão dela pergunta ali mesmo: toque em **Permitir** ou **Agora não** sem sair da chamada. O bot ouve sua resposta e continua.
- O bot mantém o início da persona dele (os primeiros 1.500 caracteres) e um pequeno conjunto de ferramentas adequadas para conversa: memória, conhecimento, busca na web, recados para você, lembretes e rotinas, tickets, uso e os dados do seu dispositivo. Cada chamada de ferramenta roda com as aprovações normais do bot. Se uma ação precisar da sua aprovação, o bot avisa, e você aprova no app.
- Para trabalhos maiores, qualquer coisa que precise do computador, de arquivos, do navegador ou de apps conectados, o bot começa a tarefa no chat e avisa você. Ela roda em segundo plano com todas as ferramentas do bot, e o resultado aparece na conversa. Alterar ou excluir uma rotina e monitorar algo em busca de mudanças seguem o mesmo caminho.
- Em uma chamada longa, o bot guarda na memória os últimos minutos: depois de cerca de cinco minutos de conversa, a parte mais antiga é descartada. Tudo o que foi dito continua salvo no chat.
- Para deixar o bot usar ferramentas específicas de apps conectados ao vivo, como criar uma issue no GitHub enquanto vocês conversam, abra as configurações do bot → **Voz** → **Ferramentas em chamadas** e marque-as. Cada ferramenta adicionada vai em todas as chamadas, então aumenta um pouco o custo de cada uma; escolha só as que você vai usar por voz.
- Uma chamada sem fala de nenhum dos lados por um minuto termina sozinha, para que uma chamada esquecida não continue rodando. Ela espera enquanto uma tarefa iniciada por ela ainda estiver em andamento.
- Uma chamada dura no máximo uma hora. Cerca de um minuto antes, o bot avisa que vai precisar desligar em breve; ao completar uma hora, ele se despede, a chamada é encerrada sem reconectar e o resumo de sempre aparece no chat.
- Em uma chamada paga com os créditos do seu espaço de trabalho (ou sujeita a cotas ou orçamentos), o servidor verifica antes de começar (e limita um espaço de trabalho a 3 chamadas cobradas abertas ao mesmo tempo) e depois acompanha a margem disponível a cada 20 segundos durante a chamada. Cerca de um minuto antes de acabarem os créditos, o limite diário ou mensal de gastos do espaço de trabalho ou o orçamento diário do bot, o bot avisa você; quando o limite é atingido, ele se despede rapidamente explicando o motivo, encerra de forma limpa sem reconectar e publica o resumo no chat. Veja [Quando uma chamada ao vivo termina por um limite](/guide/limits#when-a-live-call-ends-for-a-limit).
- O bot também pode desligar: diga tchau ou “é só isso”, e ele se despede e encerra a chamada assim que terminar de falar. Uma versão mais antiga do app não consegue fazer isso, então o bot pede que você toque em **Encerrar chamada**.
- No Gemini Live, **Uso** registra quanto a chamada realmente custou, a partir das contagens de tokens que o Gemini informa; as outras chamadas são estimadas por minuto.
- Você pode interromper. Quando você começa a falar, o bot para de falar e escuta.
- A transcrição da chamada é salva na conversa enquanto vocês falam, uma fala de cada vez, então nada se perde se o app fechar ou travar. Se o app sumir no meio da chamada (fechado deslizando, sem bateria, sem rede de vez), o servidor encerra a chamada depois de um minuto e registra a duração real.
- Ferramentas de tela, como clicar pelo desktop do bot, não são oferecidas durante uma chamada.

## Iniciar uma chamada com uma palavra de ativação

No desktop e no Android, diga uma frase para iniciar uma chamada ao vivo com um bot escolhido.

1. Abra **Configurações** → **Palavra de ativação**.
2. Ative **Ouvir a palavra de ativação**.
3. Defina a **Frase**: duas ou três palavras, como “hey casama”.
4. Escolha **Chamar este bot**.

Na primeira vez, o app baixa um modelo de código aberto que roda no dispositivo, com cerca de 18 MB. A escuta acontece só no seu dispositivo, enquanto o Casama está aberto. Nada é enviado a lugar nenhum até a chamada começar. A palavra de ativação para de escutar enquanto você está em uma chamada e volta quando a chamada termina.

## Quando um bot liga para você

<ReelEmbed id="c3" />

Um bot pode ligar para você quando algo vale a interrupção e falar é melhor que uma mensagem. Seu dispositivo toca como uma ligação normal, com o nome do bot e o motivo.

| Dispositivo            | Como toca                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | A tela de chamada do sistema (CallKit), mesmo com o app fechado     |
| Android           | Uma tela de chamada em tela cheia, mesmo com o app fechado         |
| Desktop e web   | Um banner tocando sobre todas as telas, com **Atender** e **Recusar** |

Quando você atende, a chamada ao vivo abre na mesma conversa e o bot fala primeiro. As regras:

- Toca por 45 segundos. Se você não atender, recebe uma notificação com o motivo.
- Seu horário de silêncio vale. Durante o horário de silêncio, nada toca, e você recebe uma notificação com o motivo quando ele termina. Veja [Atenção e notificações](/guide/attention).
- Só uma chamada toca para você de cada vez.
- Toca em todos os seus dispositivos. Quando você atende ou recusa em um, os outros param de tocar. Um iPhone só para enquanto o Casama está rodando em segundo plano; caso contrário, o toque termina sozinho.
- No Android, **Chamadas na tela bloqueada** aparece em Configurações → App quando o Android está com os toques em tela cheia desativados. Sem isso, uma chamada aparece como notificação; **Atender** nela continua abrindo a chamada.
- O bot só pode ligar para a pessoa para quem está trabalhando.
- Os bots podem ligar para você no máximo 3 vezes por dia no total, e o mesmo bot espera 30 minutos antes de ligar de novo. Passado qualquer um desses limites, nada toca: você recebe uma notificação com o motivo, e o bot fica sabendo por que não conseguiu ligar.
- Um toque que não chegou a nenhum dos seus dispositivos (nenhum celular configurado para chamadas e nenhum computador ou navegador aberto para o banner) não conta para nenhum dos limites. O bot fica sabendo que você não tem nada configurado para tocar, para poder avisar, e você ainda recebe a notificação de chamada perdida.
- Os toques e as notificações vão para a conta conectada no celular. Saia da conta e esse celular para de receber as chamadas da conta antiga; entre como outra pessoa e ele passa a receber as da nova conta na hora, sem reiniciar o app.
- Para impedir que um bot ligue para você, abra as configurações do bot e desative **Pode me ligar**. Ele passa a enviar uma notificação.

O proprietário do servidor pode mudar os limites de chamadas e de toques no console de administração (**Services** → **Call limits**); veja [Configuração](/self-hosting/configuration).

### Configuração do servidor para tocar nos celulares

Se você hospeda o próprio servidor, os celulares precisam de credenciais de push no servidor:

| Plataforma | Configurações                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (a chave `.p8`, embutida ou um caminho de arquivo), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (uma conta de serviço do Firebase, em texto JSON ou um caminho de arquivo)                     |

O padrão de `APNS_VOIP_TOPIC` é `ai.casama.app.voip`. Sem isso, o desktop e a web continuam tocando pelo banner enquanto o app está aberto. Veja [Configuração](/self-hosting/configuration).

## Limites

- As chamadas ao vivo só rodam no Gemini Live; outros provedores de voz em tempo real não são suportados.
- No Gemini Live, use fones de ouvido em computadores desktop se o bot parecer ouvir a si mesmo: o cancelamento de eco depende do dispositivo.
- A palavra de ativação não está disponível no iOS nem na web, e no Android ela só escuta enquanto o app está aberto.
- Os bots ainda não podem ligar para outros números, como o de uma empresa.
- As conexões com provedores seguem a documentação pública de cada um e foram testadas com simulações, ainda não com todos os provedores reais.

## Relacionados

- [Chat](/guide/chat)
- [Atenção e notificações](/guide/attention)
- [Autonomia e aprovações](/guide/autonomy)
- [Uso e orçamentos](/guide/usage)
- [Limites](/guide/limits)
- [Apps de chat](/guide/chat-apps)
