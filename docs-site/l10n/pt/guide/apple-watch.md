---
description: "Casama no Apple Watch: responda aos seus bots, peça algo por voz e veja quem está trabalhando. Exige watchOS 26 e funciona sem o iPhone por perto."
---

# Casama no Apple Watch

O app do relógio permite responder aos seus bots, pedir algo por voz e ver quem está trabalhando direto do pulso. Ele entra na conta sozinho, continua funcionando quando o iPhone está fora de alcance e deixa tudo que for longo para o celular.

Ele precisa do watchOS 26 ou posterior. Para relógios Wear OS, veja [Casama no Wear OS](./wear-os).

## O que você pode fazer

| Tela | O que ela faz |
|---|---|
| **Agora** | A primeira tela. **Precisa de você** primeiro, depois cada bot que está trabalhando com sua etapa e um relógio, e então o que roda a seguir. Nada pendente: **Tudo em ordem**. |
| **Precisa de você** | Responda a uma solicitação com **Permitir** ou **Recusar**, ou a uma sugestão com **Fazer** ou **Agora não**. |
| **Perguntar** | Abre a escuta por voz. Diga uma coisa, e o bot responde. |
| **Bots** | Até oito bots e a situação de cada um. Toque em um para ver o chat mais recente. |
| **A seguir** | Rotinas na ordem em que rodam, cada uma com **Executar agora**. |
| **Resumo** | O resumo desta manhã, com **Ler em voz alta**. |
| **Configurações** | Quem está conectado, o bot que **Perguntar** usa e os controles de privacidade abaixo. |

Uma resposta aparece em texto simples, com até cerca de uma ou duas telas. Uma resposta mais longa termina com “Continua no iPhone”. Um cartão, página, arquivo ou imagem aparece em uma linha com **Abrir no iPhone**.

**Abrir no iPhone** abre no Casama do celular quando o app está aberto na sua frente. Caso contrário, deixa uma notificação no celular que abre o item quando você toca nela.

## Entrar

**Pelo iPhone.** Abra o Casama no relógio com o Casama conectado no iPhone. O celular entra na conta do relógio para você, e ambos confirmam. Se o app do iPhone não estiver aberto, ou ninguém tiver entrado no celular ainda, o relógio mostra “Abra o Casama no iPhone para concluir” e entra assim que você fizer isso. Com o [bloqueio do app](./privacy) ativado, o iPhone pede confirmação antes de conectar o relógio. Se você recusar lá, o relógio aguarda até você tocar em **Tente novamente**.

**Com um código.** No relógio, escolha **Entrar com um código**. Ele mostra um código válido por dez minutos. No Casama do seu celular ou computador, abra **Configurações → Relógio → Conectar um relógio com código**, digite o código, confira qual relógio está pedindo acesso e toque em **Conectar**. Isso funciona no Casama Cloud. Um servidor [auto-hospedado](/self-hosting/) conecta o relógio pelo iPhone.

O relógio nunca guarda sua senha. Ele cria uma chave própria e apenas a impressão digital da chave sai dele.

## Responder a uma solicitação

Quando um bot precisa do seu OK, uma notificação chega ao pulso com **Permitir** e **Recusar**. O servidor decide o que um relógio pode permitir:

| A solicitação | No relógio |
|---|---|
| Risco baixo | **Permitir** em um toque, ou **Recusar** |
| Risco médio | **Segure para permitir**, depois que ele mostra o que será enviado ou alterado, ou **Recusar** |
| Risco alto, ou um pagamento | **Revisar no iPhone**, ou **Recusar** |
| Assumir o controle, uma senha, uma pergunta de um app conectado, uma nova habilidade | **Abrir no iPhone** |

**Permitir sempre** não fica no relógio: isso muda como o bot se comporta daí em diante, o que é tarefa para o celular. **Recusar** sempre funciona. Uma solicitação que alguém já respondeu mostra “Já respondido”.

O relógio fica conectado a um espaço de trabalho: o mesmo em que seu iPhone está. Uma notificação de outro espaço de trabalho seu ainda chega ao seu pulso, mas sem botões: ela avisa que é de outro espaço de trabalho, e **Abrir no iPhone** leva você até ele. Troque de espaço de trabalho no celular e o relógio acompanha.

Se uma resposta dada pela notificação não for enviada (sem conexão, problema no servidor), o pedido abre no relógio e mostra o motivo, para você tentar de novo.

**Precisa de você** lista o que o relógio consegue responder. Quando há mais coisas esperando do que cabem na tela (uma nova habilidade, uma pergunta de um app conectado), ele mostra quantas outras estão no seu celular.

Em um relógio com Toque Duplo, um gesto de pinça aperta **Permitir** em um pedido de baixo risco. Com o VoiceOver, **Segure para permitir** vira um toque com uma pergunta de confirmação.

Para permitir, o relógio precisa estar no seu pulso e desbloqueado. Um relógio sem código pode ler e recusar, mas não permitir.

Escolha quanto um relógio pode permitir em **Configurações → Relógio → Permitir pelo relógio**: **Risco baixo e médio** (o padrão), **Apenas baixo risco** ou **Nunca**.

## Perguntar por voz

Toque em **Perguntar** e fale. Ele para de ouvir depois de um instante de silêncio, ou quando você toca. O que ele ouviu aparece por um momento com **Desfazer** e depois some. Suas próprias sugestões de início ficam abaixo do microfone, e **Digitar** abre o teclado do relógio, o Rabiscar e o ditado.

Cada pergunta começa um novo chat, como a pergunta rápida no celular. **Responder** na resposta de um bot continua aquele chat. Se o relógio estiver offline, a pergunta fica guardada e é enviada quando a conexão voltar, e a tela avisa isso. Se o servidor não aceitar uma pergunta guardada depois de algumas tentativas, o relógio a descarta e avisa você.

O ditado e **Ler em voz alta** usam o mesmo serviço de voz do celular e custam o mesmo. **Conversar**, uma chamada ao vivo, ainda começa no celular: chamadas pelo pulso ainda não existem.

## No mostrador do relógio

**Complicações** que você pode adicionar a um mostrador:

| Formato | Complicação | Mostra |
|---|---|---|
| Em linha | **Casama** | “2 precisam de você”; se não, a próxima rotina; se não, “Tudo em dia” |
| Circular | **Precisa de você** | A contagem |
| Circular | **Perguntar** | O rosto de um bot; toque para perguntar a ele |
| Circular | **Créditos** | Quanto deste período você já usou |
| Canto | **Precisa de você** | A contagem |
| Retangular | **Precisa de você** | Quem precisa do quê, com **Permitir** ali mesmo para um pedido de baixo risco e **Revisar** para o resto |
| Retangular | **Bot** | Um bot, como ele está e em que etapa |
| Retangular | **A seguir** | A próxima rotina e uma contagem regressiva |

**Smart Stack.** Gire a Digital Crown no mostrador. **Precisa de você** aparece quando algo está esperando, **Trabalhando** enquanto um bot que você acionou está trabalhando, **A seguir** pouco antes de uma rotina e **Resumo** depois que ele chega.

**Controles** (Central de Controle, o Smart Stack e o botão de Ação no Apple Watch Ultra): **Perguntar ao Casama**, **Falar com um bot**, **Executar uma rotina**.

**Siri.** Diga “Perguntar ao Casama”, “Executar meu resumo da manhã no Casama” (com o nome de uma rotina) ou “O que precisa de mim no Casama”.

**Configurações → Relógio** no Casama do seu iPhone mostra como adicionar cada uma. Toque e segure o mostrador do relógio, toque em **Editar** e escolha Casama.

As complicações são atualizadas no ritmo do próprio relógio e sempre que o app do relógio roda. Uma que não consegue se atualizar por meia hora deixa de mostrar o que sabia como se fosse agora: uma grande mostra há quanto tempo é a informação (“às 9:12”) e tira o relógio em andamento e o botão **Permitir**, e uma pequena mostra a marca do Casama. O servidor ainda não envia atualizações para o mostrador do relógio.

## Privacidade

- Com o pulso abaixado, contagens, nomes de bots e horários continuam aparecendo, e suas palavras ficam ocultas. Isso é **Ocultar detalhes ao abaixar o pulso** nas **Configurações** do relógio, ativado por padrão.
- **Mostrar detalhes no relógio** no Casama do seu iPhone (**Configurações → Relógio**) desliga o que os bots escreveram em todos os relógios: o relógio passa a mostrar só contagens e nomes de bots. Fica desligado enquanto o bloqueio do app estiver ativo, até você ativar. Desligado, uma notificação aberta no relógio mostra o bot e “Precisa do seu OK” sem o texto. A primeira olhada em uma notificação que o iPhone repassa ao relógio é desenhada pelo sistema a partir da cópia do celular, então oculte também as prévias de notificações no iPhone.
- **Ocultar texto da resposta** (Configurações → Notificações) oculta o texto das respostas no relógio, assim como faz no celular.
- Nada de uma gravação fica guardado no relógio. Ele guarda o último resumo e o último chat que mostrou, e apaga os dois quando você o desconecta.

## Remover um relógio

No Casama do seu iPhone, abra **Configurações → Relógio**, encontre o relógio em **Relógios conectados** e toque em **Remover**. Ele é desconectado na hora. Você também pode tocar em **Desconectar este relógio** no relógio, ou sair do Casama no celular. As complicações de um relógio removido mostram “Abra o Casama para entrar”. Um relógio desconectado continua assim até você tocar em **Entrar** nele.

## Auto-hospedagem

O relógio fala com o seu próprio servidor, então o servidor precisa estar acessível pelo relógio. Fora de casa, use um endereço do [Casama Link](./casama-link). Entre pelo iPhone, já que o relógio não consegue descobrir o endereço de um servidor sozinho. O relógio precisa de https, exceto para um servidor na sua rede doméstica (um endereço como `192.168.1.20`, um nome `.local` ou um nome simples), que ele também acessa por http. As notificações push passam pelo relay do Casama Cloud, como no celular; com as notificações privadas ativadas, elas não levam texto nenhum e o relógio busca o resto sozinho.

## Limites

- O relógio não é o app inteiro. Não há configurações de bots, nem Biblioteca, nem cobrança.
- As aprovações pelo relógio ainda não podem ser desativadas para um espaço de trabalho inteiro. Cada pessoa define as suas.
- Um Apple Watch que continua no watchOS 10 ou anterior mantém só as notificações espelhadas.
- Isto é novo: ainda não foi testado em todos os relógios.

## Veja também

- [Casama no Wear OS](./wear-os)
- [Widgets e controles](./widgets)
- [Bots na Tela Bloqueada](./lock-screen)
- [Notificações e atenção](./attention)
