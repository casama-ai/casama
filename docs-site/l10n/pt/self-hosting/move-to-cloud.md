# Migrar para o Casama Cloud

Mova um espaço de trabalho inteiro do seu próprio servidor para o Casama Cloud, ou de volta. Seus bots, conversas, memória, rotinas, arquivos e computadores vão junto. Nada muda até você confirmar uma tela que diz o que vai mudar, e o lado antigo fica intacto até a transferência terminar.

Se você só quer os modelos do Casama e quer manter seu servidor, veja [Modelos do Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

Só o dono do espaço de trabalho pode movê-lo.

## Mover para o Casama Cloud

1. Abra **Configurações** e escolha **Mover para o Casama Cloud**.
2. Escolha **Mover para o Casama Cloud**, entre com sua conta do Casama e escolha o destino:
   - **Um espaço de trabalho novo** começa vazio no Casama Cloud, com o seu nome.
   - **Um espaço de trabalho que você já tem** recebe os itens movidos ao lado do que já existe lá. Nada é sobrescrito, e nomes repetidos recebem “(moved)”. O espaço de trabalho que já paga pelos modelos do Cloud é uma boa escolha.
3. Leia a tela de verificação. Ela é grátis, não muda nada e leva menos de 30 segundos.
4. Escolha **Iniciar transferência**.
5. Acompanhe o progresso ou feche o app. A transferência continua sem ele, e você recebe uma notificação quando ela terminar ou precisar de você.

A transferência vai do seu servidor para o Casama Cloud, nunca pelo seu celular.

### A tela de verificação

- **Pronto para mover** mostra o tamanho e quanto tempo leva, mais ou menos, e por quanto tempo seus bots pausam perto do fim. Se a pausa for longa, a tela avisa, e você pode escolher um horário tranquilo.
- **O que vai junto** conta bots, conversas, memórias, rotinas, arquivos, computadores e pessoas.
- **O que precisa de você depois** lista o que você faz do outro lado (veja abaixo).
- **Este espaço de trabalho não cabe no plano de lá** mostra o que passou do limite e qual plano serve: pessoas, bots, computadores ou armazenamento. Escolha o plano no Casama Cloud e depois escolha **Verificar novamente**.
- **Atualize este servidor primeiro** aparece quando seu servidor é mais antigo que o de destino. Atualize-o (`casama selfhost update`, ou pelo app de desktop) e verifique de novo.
- **Levar minhas chaves** vem ativado por padrão. Veja abaixo.

### O que acontece durante uma transferência

1. **Copiando.** Os arquivos e as pastas pessoais dos computadores são copiados enquanto tudo continua funcionando.
2. **Pausando.** Os bots, as rotinas e os canais pausam por pouco tempo, e o chat fica somente leitura. As últimas mudanças são copiadas e então tudo é trocado. Normalmente leva cerca de 2 minutos para um servidor pessoal.
3. **Importando.** O Casama Cloud importa tudo, e o app muda para o Cloud sozinho.

Um remetente que chama os webhooks do seu servidor antigo durante a pausa recebe o aviso para tentar de novo mais tarde.

## O que é movido e o que não é

| Vai junto | O que precisa de você depois |
| --- | --- |
| Bots, conversas, execuções e eventos | Conexões de apps (Google, Slack e similares): entre nelas de novo. Elas pertencem aos registros de app do seu próprio servidor e não podem ser movidas |
| Memória (pesquisável por palavras na hora; **A memória está sendo atualizada** até a reindexação terminar, em alguns minutos) | Planos do ChatGPT vinculados a uma pessoa: entre no ChatGPT de novo |
| Rotinas, arquivos, apps e os dados deles, plugins, configurações | Pessoas: os membros são associados a contas do Casama pelo e-mail. Os demais recebem um convite por e-mail e aparecem como “(convidado)” até aceitarem |
| A pasta pessoal de cada computador | Os computadores começam do zero, com a pasta pessoal restaurada. Os pacotes que você instalou no sistema não estão lá |
| Chaves de modelo e de apps de chat, com **Levar minhas chaves** | Aprovações, acesso total e acesso ao dispositivo começam com os padrões do novo servidor. Confira-os para cada bot |

Plugins e apps passam pelas mesmas verificações de uma instalação pela galeria quando chegam.

### Levar minhas chaves

Com **Levar minhas chaves** ativado, suas chaves de modelo e de apps de chat (Telegram, Slack e outros) viajam de servidor para servidor, protegidas para que só o novo servidor consiga lê-las. Um bot do Telegram é apontado para o novo endereço quando a chave dele vai junto. Com a opção desativada, você adiciona as chaves de novo do outro lado. A tela de verificação diz quantas chaves vão.

## A pausa

Em um servidor pessoal típico, a pausa dura menos de 5 minutos, e a tela de verificação mostra o número real antes. Enquanto ela dura, os bots, as rotinas e os canais esperam, e o chat fica somente leitura. Um remetente que chama seus webhooks nesse período recebe a resposta “tente de novo mais tarde” e tenta outra vez. Nada roda duas vezes: depois da troca, só um servidor roda suas rotinas e canais.

## O servidor antigo depois

- Ele fica **somente leitura**, com “Este espaço de trabalho foi movido” e um botão para entrar no Casama Cloud, ou para **Ver a cópia antiga**.
- As rotinas, os canais e os modelos do Casama Cloud dele ficam desativados.
- Por 30 dias, ele **encaminha os webhooks recebidos** para o Casama Cloud, desde que continue rodando. Passe o novo endereço de webhook para cada remetente quando puder; a lista de tarefas os mostra.
- Outros dispositivos conectados a ele veem **Este espaço de trabalho foi movido**, com um toque para trocar.
- Depois de 30 dias, remova-o. No app de desktop, é um toque.
- Apps antigos demais para saber de transferências ainda mostram uma mensagem simples: “This workspace moved. Update the app or sign in at casama.ai”.

Um espaço de trabalho é movido uma vez. Iniciar a mesma transferência de novo informa quando ele já foi movido, em vez de fazer uma cópia.

## Quando algo dá errado

Se uma transferência parar, a tela mostra **A transferência parou** e “Nada mudou aqui: este espaço de trabalho continua funcionando.” Seu servidor antigo continua sozinho, a cópia pela metade do outro lado é removida e nada é cobrado. Escolha **Tentar novamente**: ela retoma de onde parou, mantendo o que já chegou. Se o código de transferência tiver expirado, ela pede um novo.

## Mover para meu próprio servidor

Para quem quer sair do Casama Cloud ou mover entre dois servidores próprios.

1. No servidor que vai receber o espaço de trabalho, abra **Configurações** e escolha **Trazer um espaço de trabalho para cá**. Ele mostra o endereço do servidor e um código de transferência. O código funciona uma vez, até o horário indicado. Ainda não tem servidor? Nos apps de desktop que conseguem instalar um (o app para Mac de casama.ai, Windows e Linux), escolha antes **Instalar o servidor Casama**. Os apps da Mac App Store, iOS, Android e web só aceitam o endereço de um servidor que já está rodando.
2. No espaço de trabalho que você vai mover, abra **Configurações** e escolha **Mover para meu próprio servidor**.
3. Digite o endereço e o código de transferência e escolha **Verificar**.
4. Leia a tela de verificação como acima e escolha **Iniciar transferência**.

A mesma verificação, pausa e troca acontecem, no sentido contrário. Depois:

- O espaço de trabalho do Casama Cloud fica somente leitura por 30 dias e depois segue o prazo normal de exclusão. Veja [Privacidade e segurança](/guide/privacy).

## Assinaturas

Os planos ficam onde estão. Uma transferência nunca move um pagamento.

- **Movendo para o Casama Cloud:** seus bots rodam no plano do Cloud do espaço de trabalho. Se você pagou por uma licença empresarial para o servidor antigo, cancele-a quando não precisar mais dela. Veja [Licenças](/self-hosting/licenses).
- **Voltando para o seu próprio servidor:** seu plano do Casama Cloud continua se renovando. Escolha **Gerenciar plano** na tela final e cancele-o quando estiver tudo certo. Se quiser os modelos do Casama no seu servidor, mantenha-o e ative os modelos do Casama Cloud.
- **Planos comprados em uma loja de apps** não podem ser cancelados pelo Casama. **Gerenciar plano** abre a página de assinaturas da loja.

## Veja também

- [Modelos, computadores e créditos do Casama Cloud](/self-hosting/casama-link-cloud)
- [O que volta para casa](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Licenças](/self-hosting/licenses)
- [Atualizações e reversão](/self-hosting/updates)
- [Operação](/self-hosting/operations)
