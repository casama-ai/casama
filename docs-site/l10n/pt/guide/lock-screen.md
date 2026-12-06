# Bots na Tela Bloqueada

Quando você começa algo com um bot no celular, o andamento acompanha você até a Tela Bloqueada (uma Atividade ao Vivo no iPhone, uma notificação ao vivo no Android), para você largar o celular e ainda ver como está indo.

## iPhone: Atividades ao Vivo

Cada execução que você inicia ganha uma Atividade ao Vivo:

- **Na Tela Bloqueada** (e no modo Em Espera): o bot, o que ele está fazendo em palavras do dia a dia (“Pesquisando na web”), há quanto tempo está nisso e quantas etapas já fez. **Parar** e **Abrir** ficam logo abaixo.
- **Na Dynamic Island**: a marca do bot e um pequeno sinal de como está indo, com o tempo decorrido. Toque e segure para ver o bot, a etapa e os botões.
- **Precisa do seu OK**: a atividade fica laranja e oferece **Permitir**, **Recusar** e **Revisar**. Permitir e Recusar respondem ali mesmo, depois do Face ID ou do seu código, sem abrir o Casama. Revisar abre o pedido no Casama para você lê-lo por inteiro. Um pedido de alto risco oferece só Revisar, para você sempre ver os detalhes primeiro. A notificação do próprio pedido ainda vibra uma vez; a atividade nunca faz som.
- **Concluída**: fica na Tela Bloqueada por 15 minutos e depois sai sozinha. Uma execução que você parou sai na hora.

Toque na atividade para abrir o chat do bot. **Parar** interrompe o bot ali mesmo, sem abrir o Casama (não precisa de Face ID: parar é sempre seguro). Se o Casama não conseguir fazer isso ali, por exemplo logo depois de o celular reiniciar, ele abre e faz no app. Permitir, Recusar e Parar exigem iOS 17 ou posterior.

Ela continua atualizada com o Casama fechado: o servidor envia cada nova etapa (no máximo uma a cada poucos segundos) e envia na hora quando o bot precisa de você ou termina. Se nenhuma atualização chegar por dois minutos, a atividade escurece e diz **Abra o Casama para ver o mais recente**. Execuções ainda em andamento quando você abre o Casama recuperam a atividade, inclusive as que o iOS encerrou depois de 8 horas.

Aparecem as execuções que você iniciou neste celular ou que ainda estão em andamento quando você abre o app. Também aparecem as que você inicia em outro dispositivo, como seu Mac ou o app web: alguns segundos depois de uma começar, o servidor a coloca no seu celular também (veja [Bots que você inicia em outro lugar](#bots-you-start-elsewhere)). As rotinas não ocupam sua Tela Bloqueada.

### Como desativar

As Atividades ao Vivo são um ajuste do iPhone: **Ajustes → Casama → Atividades ao Vivo**. Com elas desativadas, o app continua mostrando cada execução dentro do Casama.

## Android: uma notificação ao vivo

Cada execução que você inicia ganha uma notificação que fica enquanto o bot trabalha:

- **No Android 16 e posterior**, ela vira uma **Live Update**: um chip na barra de status com o tempo decorrido (ou **Precisa de você** enquanto o bot espera por você) e um cartão no topo da aba de notificações e na tela de bloqueio.
- **Em versões mais antigas do Android**, ou com as Live Updates desativadas para o Casama, é uma notificação comum que fica no topo com o bot, a etapa e o tempo decorrido. Expanda-a para ver as etapas até agora.
- **Botões:** **Parar** e **Abrir** enquanto ele trabalha. Quando precisa do seu OK: **Permitir**, **Recusar** e **Revisar** (um pedido de alto risco oferece só Revisar). Parar, Permitir e Recusar funcionam sem trazer o Casama para a frente, depois que o celular é desbloqueado; se o Casama não estiver rodando, eles o abrem onde você pode concluir.
- **Concluída:** deixa de ficar fixada e some sozinha depois de 15 minutos. Uma execução que você parou sai na hora. Deslize-a para fora e ela não volta para aquela execução.

Ela nunca faz som: quem avisa você é a notificação do próprio pedido. Ela continua atualizada com o Casama fechado, pelo servidor, do mesmo jeito que no iPhone.

O widget **Bot** mostra o bot em execução, a etapa e **Parar** enquanto algo está rodando. Para todos os widgets, veja [Widgets e controles](./widgets). Em um relógio, veja [Casama no Apple Watch](./apple-watch) e [Casama no Wear OS](./wear-os).

### Como desativar

Toque e segure a notificação ou vá em **Configurações → Apps → Casama → Notificações**: desative **Bots trabalhando** para ocultar essas notificações, ou desative as Live Updates para manter o tipo comum.

## Bots que você inicia em outro lugar

Inicie um bot no seu Mac, no app web ou em outro celular, e alguns segundos depois ele aparece também na Tela Bloqueada deste celular, com as mesmas atualizações e o mesmo Concluída. Um celular que já mostra a execução não recebe uma segunda. No iPhone, isso exige iOS 17.2 ou posterior.

Para não mostrar neste celular as execuções de outros dispositivos, desative **Configurações → App → Bots que você inicia em outro lugar** no Casama. As execuções que você inicia neste celular continuam aparecendo. Se você divide o celular com alguém, isso segue quem entrou nele por último e para quando você sai da conta.

## O que aparece na Tela Bloqueada

Nos dois celulares: o nome do bot, a etapa em palavras genéricas e os tempos. Nunca o que ele está procurando, nomes de arquivo, sites, mensagens ou o assunto de um pedido: isso fica no app. Em um servidor auto-hospedado com **Notificações privadas** ativadas, nem o nome do bot nem a etapa saem do seu servidor (veja [Use seu servidor no celular](/self-hosting/remote-access#notifications)).
