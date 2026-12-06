# Bots no notch e na barra de menus

No Mac, o Casama mantém você informado pelo topo da tela, seja qual for o app em primeiro plano: o andamento de um bot ao redor da câmera (o notch) e na barra de menus. Você pode responder a um pedido, parar um bot ou perguntar algo a um sem abrir a janela do Casama.

## Fechar a janela

Fechar a janela do Casama mantém o app rodando na barra de menus, para que seus bots ainda possam falar com você. **Cmd+Q** encerra. Clique no ícone do Dock, no ícone da barra de menus ou no notch para trazer a janela de volta.

## O notch

Enquanto um bot trabalha em algo que você iniciou, o notch cresce para mostrar a marca dele e um pequeno indicador. Passe o cursor sobre ele (ou clique) para abrir a lista:

- **Trabalhando:** o bot, o que ele está fazendo em palavras do dia a dia (“Pesquisando na web”), há quanto tempo está nisso e **Parar**.
- **Precisa do seu OK:** o notch se abre sozinho, mesmo com outro app em primeiro plano, e mostra o que o bot pede para fazer. **Permitir** e **Recusar** respondem ali mesmo; um pedido de alto risco também oferece **Abrir** para você lê-lo por inteiro antes. Nada é respondido sem um clique.
- **Quer que você assuma o controle:** **Abrir** leva você ao computador do bot.
- **Concluído:** aparece por dois segundos e depois o notch volta ao repouso.

O notch também mostra pedidos feitos a você pela execução de outra pessoa, como a rotina de um colega.

### Perguntar pelo notch

Abra o notch e digite em **Pergunte a um bot…**. A mensagem vai para o último bot a que você perguntou (escolha outro no menu ao lado), o notch se fecha e a execução aparece no notch como qualquer outra. Se não for possível falar com o bot, a janela do Casama se abre com sua mensagem.

Arraste arquivos para o notch para perguntar a um bot sobre eles: **Solte para perguntar a um bot** abre a Pergunta rápida com os arquivos anexados.

### Uma chamada no notch

Enquanto você está em uma chamada com um bot, o notch mostra isso: a marca do bot, um medidor de nível que se mexe com quem estiver falando e há quanto tempo a chamada está rolando. Passe o cursor sobre ele para ver **Silenciar** (ou **Ativar som**) e **Desligar**, que fazem o mesmo que os botões da tela de chamada. Ao desligar, a transcrição é salva no chat, como sempre. Clique no nome do bot para trazer a janela da chamada de volta.

### Macs sem notch

Em um Mac sem notch, ou em um monitor externo, uma pequena pílula ocupa o lugar dele no topo da tela enquanto um bot trabalha e sai da tela quando não há nada acontecendo.

## A barra de menus

O ícone do Casama na barra de menus mostra um ponto quando algo precisa de você. Clique nele para ver a mesma lista, além de **Pergunta rápida…**, **Abrir o Casama**, **Ajustes…** e **Encerrar**.

## Windows e Linux: a bandeja

O Windows e o Linux não têm notch, então o ícone do Casama na bandeja mostra a mesma lista. Clique nele para ver cada bot trabalhando e o que ele está fazendo, com os mesmos botões: **Parar** enquanto ele trabalha, **Permitir** e **Recusar** quando ele pede um OK, e **Abrir**. Pedidos feitos a você pela execução de outra pessoa (a rotina de um colega) também aparecem aqui. A dica de ferramenta mostra o que mais importa e, no Linux, o nome do bot (ou **Precisa de você**) aparece ao lado do ícone. **Abrir o Casama** e **Pergunta rápida…** ficam na parte de baixo.

No GNOME, o ícone precisa de uma bandeja onde ficar. O Ubuntu traz uma, a extensão **Ubuntu AppIndicators**, que pode estar desativada: ative-a no app Extensões ou rode `gnome-extensions enable ubuntu-appindicators@ubuntu.com`. O GNOME padrão (Fedora e outros) precisa da extensão AppIndicator and KStatusNotifierItem Support. Sem bandeja, **Precisa de você** na barra lateral do app tem a mesma lista.

## Configurações

Em **Configurações → App**, ao lado de **Abrir ao iniciar sessão**:

| Configuração | O que faz |
|---|---|
| **Mostrar bots no notch** | Desative o notch para manter só o ícone da barra de menus. Ativado por padrão |
| **Abrir o notch ao passar o cursor** | Desativado: clique no notch para abrir. Ativado por padrão |

## Privacidade

- O notch nunca aparece em capturas de tela, gravações de tela ou compartilhamento de tela, então um bot que olha sua tela nunca lê nela o próprio pedido.
- Ele não precisa de novas permissões: nada de acesso de acessibilidade, gravação de tela ou monitoramento de entrada.
- Ele só age com cliques. Outros apps não conseguem apertar os botões dele.

## Acessibilidade

O VoiceOver lê cada linha (o bot, o que ele está fazendo, há quanto tempo) e cada botão. Com **Reduzir Movimento** ativado, nada pulsa, e o notch abre e fecha com um esmaecimento curto em vez de um efeito de mola.
