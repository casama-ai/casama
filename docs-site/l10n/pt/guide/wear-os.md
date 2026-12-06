---
description: "Casama no Wear OS: responda aos seus bots, peça algo por voz e veja quem está trabalhando em um Pixel Watch ou Galaxy Watch. Exige Wear OS 3 ou posterior."
---

# Casama no Wear OS

O app do relógio permite responder aos seus bots, pedir algo por voz e ver quem está trabalhando, direto do pulso. Ele entra na conta sozinho, continua funcionando quando o celular está longe e deixa tudo o que é longo para o celular.

Ele exige Wear OS 3 ou posterior (um relógio de 2021 ou mais novo, como um Pixel Watch ou um Galaxy Watch). Para o Apple Watch, veja [Casama no Apple Watch](./apple-watch).

## O que você pode fazer

| Tela | O que faz |
|---|---|
| **Agora** | A primeira tela. **Precisa de você** primeiro, depois cada bot que está trabalhando, com a etapa e um relógio, e depois o que roda a seguir. Nada esperando: **Tudo em ordem**. |
| **Precisa de você** | Responda a um pedido com **Permitir** ou **Recusar**, ou a uma sugestão com **Fazer** ou **Agora não**. |
| **Perguntar** | Começa a ouvir. Diga uma coisa, e o bot responde. |
| **Bots** | Até oito bots e a situação de cada um. Toque em um para ver o chat mais recente dele. |
| **A seguir** | As rotinas na ordem em que rodam, cada uma com **Executar agora**. |
| **Resumo** | O resumo desta manhã, com **Ler em voz alta**. |
| **Configurações** | Quem está conectado, o bot que **Perguntar** usa e as chaves de privacidade abaixo. |

Uma resposta aparece em texto simples, com até cerca de uma ou duas telas. Uma resposta mais longa termina com “Continua no celular”. Um cartão, uma página, um arquivo ou uma imagem aparece como uma linha com **Abrir no celular**. Deslize para a direita para fechar qualquer tela.

**Abrir no celular** abre aquela tela no Casama do seu celular. Se o Casama não estiver aberto lá, ele deixa uma notificação no celular; toque nela para ir ao mesmo lugar.

## Entrar

**Pelo celular.** Abra o Casama no relógio com o Casama conectado no celular. O celular conecta o relógio por você, e os dois avisam. Se o app do celular não estiver rodando, o relógio diz “Abra o Casama no celular para concluir”; abra-o em até quinze minutos ou toque em **Tente novamente** no relógio. Com o [bloqueio do app](./privacy) ativado, o celular pergunta antes de conectar o relógio.

Um relógio novo pede ao celular sozinho. Um relógio que foi desconectado não pede: toque em **Entrar** nele quando quiser conectá-lo de novo.

**Com um código.** No relógio, escolha **Entrar com um código**. Ele mostra um código que vale por dez minutos. No Casama do seu celular ou computador, abra **Configurações → Relógio → Conectar um relógio com código**, digite o código, confira qual relógio está pedindo e toque em **Conectar**. Isso funciona com o Casama Cloud. Um servidor [auto-hospedado](/self-hosting/) conecta o relógio pelo celular.

O relógio nunca guarda sua senha. Ele cria uma chave própria, que fica criptografada no relógio, e apenas a impressão digital da chave sai dele.

## Responder a uma solicitação

Quando um bot precisa do seu OK, o relógio mostra a própria notificação com **Permitir** e **Recusar**. O servidor decide o que um relógio pode permitir:

| A solicitação | No relógio |
|---|---|
| Baixo risco | **Permitir** com um toque, ou **Recusar** |
| Risco médio | **Segure para permitir**, depois de mostrar o que será enviado ou alterado, ou **Recusar** |
| Alto risco, ou um pagamento | **Revisar no celular**, ou **Recusar** |
| Assumir o controle, uma senha, uma pergunta de um app conectado, uma nova habilidade | **Abrir no celular** |

**Permitir sempre** não fica no relógio: isso muda como o bot se comporta daí em diante, o que é tarefa para o celular. **Recusar** sempre funciona. Uma solicitação que alguém já respondeu diz “Já respondido”. Com o TalkBack, **Segure para permitir** vira um toque com uma pergunta de confirmação.

**Fazer** em uma sugestão a inicia. Se ela não puder começar, a sugestão continua lá: sem créditos, o relógio diz “Sem créditos”, e por qualquer outro motivo ele oferece **Abrir no celular**, onde o Casama explica o porquê.

Escolha quanto um relógio pode permitir em **Configurações → Relógio → Permitir pelo relógio**: **Risco baixo e médio** (o padrão), **Apenas baixo risco** ou **Nunca**.

Quando o app do relógio tem as próprias notificações, o Casama pede ao sistema que não mostre a cópia do celular no relógio, para que cada solicitação apareça uma vez só. Se você desativar as notificações do Casama no relógio, as cópias do celular voltam a aparecer nele.

O relógio fica conectado a um único espaço de trabalho, o que estava selecionado no seu celular. Uma solicitação, sugestão ou resposta de outro dos seus espaços de trabalho ainda aparece no relógio, com **Abrir no celular** e nenhum outro botão: responda pelo celular.

Se houver mais coisas esperando do que o relógio consegue mostrar (uma nova habilidade, uma pergunta de um app conectado), a lista **Precisa de você** diz quantas outras estão no seu celular.

## Perguntar por voz

Toque em **Perguntar** e fale. Ele para de ouvir depois de um momento de silêncio ou quando você toca. O que ele ouviu aparece por um instante com **Desfazer** e depois some. Seus próprios inícios de conversa ficam abaixo do microfone, e **Digitar** abre a entrada por voz e teclado do relógio.

Cada pergunta começa um novo chat, como a pergunta rápida no celular. **Responder**, em uma notificação ou na resposta de um bot, continua aquele chat. Se o relógio estiver offline, a pergunta ou resposta fica guardada e é enviada quando a conexão voltar, e a tela avisa isso. Se nada foi ouvido, ele diz “Não entendi” e não envia nada. Uma pergunta guardada que o servidor não aceitar é removida, e o relógio diz qual foi.

O ditado e o **Ler em voz alta** usam o mesmo serviço de voz do celular e custam o mesmo. **Conversar**, uma chamada ao vivo, ainda começa no celular: chamadas no pulso ainda não existem.

## Blocos e complicações

**Blocos.** Deslize para a esquerda a partir do mostrador e toque em **+** para adicionar um:

| Bloco | Mostra | Botão |
|---|---|---|
| **Precisa de você** | A contagem e a primeira solicitação | **Permitir** para baixo risco, **Abrir no celular** para o que só o celular pode responder, senão **Revisar** |
| **Perguntar** | O rosto de um bot e dois inícios de conversa | **Falar** |
| **A seguir** | A próxima rotina e a seguinte | **Executar agora** |
| **Bot** | Um bot, a situação dele e a última frase dele | **Perguntar** |

**Complicações.** Toque e segure o mostrador para adicionar uma:

- **Precisa de você**: a contagem (texto curto) ou a primeira solicitação (texto longo).
- **Créditos**: quanto deste período você já usou.
- **Perguntar**: o rosto de um bot; toque para perguntar a ele.

**Configurações → Relógio** no Casama do seu celular mostra como adicionar cada um.

Um bot que você iniciou pelo relógio também aparece no mostrador enquanto trabalha e some quando termina. No Wear OS 7, isso é um Live Update.

Os blocos e as complicações se atualizam de tempos em tempos e sempre que o app do relógio roda. Um que não conseguiu se atualizar diz de quando são os dados. Os Wear Widgets ainda não existem; os blocos funcionam em todos os relógios suportados. O servidor ainda não envia atualizações para um bloco ou uma complicação.

## Privacidade

- Com o pulso abaixado, as contagens, os nomes dos bots e os relógios continuam visíveis, e suas palavras ficam ocultas. Isso é **Ocultar detalhes ao abaixar o pulso** nas **Configurações** do relógio, ativado por padrão.
- **Mostrar detalhes no relógio** no Casama do seu celular (**Configurações → Relógio**) desativa o que os bots escreveram em todos os relógios: o relógio passa a mostrar só contagens e nomes de bots. Isso fica desativado enquanto o bloqueio do app estiver ativado, até você ativá-lo.
- **Ocultar texto da resposta** (Configurações → Notificações) oculta o texto das respostas no relógio, como faz no celular.
- Nada de uma gravação fica guardado no relógio. Ele guarda o último resumo e o último chat que mostrou, e apaga os dois quando você o desconecta.

## Remover um relógio

No Casama do seu celular, abra **Configurações → Relógio**, encontre o relógio em **Relógios conectados** e toque em **Remover**. Ele se desconecta na hora. Você também pode tocar em **Desconectar este relógio** no relógio ou sair do Casama no celular. Os blocos e as complicações de um relógio removido dizem “Abra o Casama para entrar”. Ele continua desconectado até você tocar em **Entrar** no relógio.

## Auto-hospedagem

Um relógio fala com o seu próprio servidor, então o servidor precisa estar acessível a partir do relógio. Longe de casa, use um endereço do [Casama Link](./casama-link). Conecte pelo celular, já que o relógio não consegue descobrir sozinho o endereço de um servidor. O endereço precisa começar com `https` ou ser `http` simples na sua rede doméstica (`localhost`, um nome `.local` ou um endereço como `192.168.1.10`); com qualquer outro endereço, o relógio diz que não consegue acessar seu servidor em vez de entrar. As notificações push passam pelo relay do Casama Cloud, como acontece com o celular; com as notificações privadas ativadas, elas não levam nenhuma palavra, e o relógio busca o resto sozinho.

## Limites

- O relógio não é o app inteiro. Não há configurações de bots, nem Biblioteca, nem cobrança.
- As aprovações pelo relógio ainda não podem ser desativadas para um espaço de trabalho inteiro. Cada pessoa define as suas.
- Isto é novo: ainda não foi testado em todos os relógios.

## Relacionados

- [Casama no Apple Watch](./apple-watch)
- [Widgets e controles](./widgets)
- [Bots na Tela Bloqueada](./lock-screen)
- [Notificações e atenção](./attention)
