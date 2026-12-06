# Páginas

Uma página é uma pequena página web que um bot publica para você: um relatório, um painel, um acompanhamento, um site ou um jogo. Peça uma quando uma resposta fica melhor como algo para ver, guardar, jogar ou compartilhar do que como uma mensagem no chat: um resumo semanal de vendas, um acompanhamento de projeto, um roteiro de viagem, um formulário de inscrição, um pequeno jogo para o navegador. As páginas abrem no seu navegador, ficam privadas até você compartilhá-las e são guardadas na [Biblioteca](/guide/library).

## Peça uma página a um bot

<ReelStrip :ids="['e1', 'e2']" />

Peça no chat, por exemplo: “Crie uma página que acompanhe nossos bugs abertos por gravidade e atualize toda manhã.”

O bot escreve a página e a publica. A resposta mostra um cartão de página (**Página · Toque para abrir**). Toque nele para abrir a página. Na etapa de publicação do bot, **Mostrar na Biblioteca** abre a Biblioteca nos sites e jogos desse bot. Se depois você pedir uma página existente em um chat, o bot a entrega de novo como um cartão para tocar e abrir.

Uma página nova é privada, a menos que tenham pedido ao bot para compartilhá-la com o espaço de trabalho.

Uma página pode se atualizar sozinha em um agendamento. O bot vincula uma rotina que atualiza os dados da página enquanto o layout continua o mesmo.

Para alterar uma página, peça ao bot ou abra-a na Biblioteca e toque em **Alterar**. O bot pode trocar o layout, atualizar só os dados ou mudar quem pode vê-la. Os bots só podem alterar as próprias páginas.

## Sites e jogos

Para um site ou jogo com imagens, sons, scripts e estilos próprios, o bot monta uma pasta no computador dele com um `index.html` e publica a pasta inteira. Peça “um joguinho que eu possa jogar no navegador” ou “um site de uma página para o meu negócio”.

- Um site ou jogo pode ter até 300 arquivos e 25 MB no total.
- Os arquivos dele só carregam do endereço de páginas do Casama. Nada de outros sites pode carregar.
- Na Biblioteca, o botão principal de um jogo é **Reproduzir**; outras páginas mostram **Abrir**.
- Publicar a página de novo como um único arquivo HTML descarta os arquivos dela.

Para colocar um site na web em um endereço que as pessoas possam digitar, como `crumb-bakery.<sites domain>`, ou no seu próprio domínio, use **Publicar na Web**. Veja [Sites e domínios](/guide/sites-and-domains).

O código e outros arquivos de trabalho ficam no computador do bot. Para manter uma cópia que dure mais que o computador, peça ao bot para guardar a pasta na sua Biblioteca. Veja [Projetos](/guide/projects#files-and-code).

## Páginas que recebem respostas

Uma página pode coletar respostas, como uma lista de inscrição, uma confirmação de presença, um formulário de feedback ou um quiz. Peça e diga o que deve acontecer com cada resposta: “Crie uma página de confirmação de presença para o jantar de sábado e me avise cada vez que alguém responder.”

- As respostas vão só para o endereço da própria página, nunca para outro site.
- Cada resposta pode ter até 64 KB. Em uma página pública, cada visitante pode enviar até 20 respostas por hora.
- O bot lê as respostas quando você pede (“quem se inscreveu até agora?”). Se você disse a ele o que fazer com cada resposta, uma rotina inicia uma execução para cada nova resposta. Veja [Rotinas](/guide/routines).
- As respostas podem ser lidas pela pessoa para quem a página foi feita e por quem gerencia o bot, por meio do bot. Em um espaço de trabalho que criptografa o conteúdo, elas são criptografadas como o restante. Veja [Privacidade](/guide/privacy#encrypt-workspace-content).

Os bots são instruídos a nunca pedir senhas, números de cartão ou outros segredos em uma página. Trate as respostas de uma página pública como vindas de desconhecidos.

Uma página só recebe respostas quando o bot a publica dessa forma. Outras páginas não conseguem enviar nada.

## Encontrar e abrir páginas

- **Todas as páginas:** abra a **Biblioteca** e escolha **Sites e jogos**.
- **Páginas de um bot:** abra o **Perfil do bot** → **Biblioteca**.
- **Por um chat:** toque no cartão da página, ou toque e segure (ou clique com o botão direito) e escolha **Mostrar na Biblioteca**.

As páginas abrem no navegador, nunca dentro das telas do próprio app:

| Plataforma | Onde uma página abre |
| --- | --- |
| iOS | Safari View Controller, dentro do app |
| Android | Chrome Custom Tabs, dentro do app |
| macOS, Windows, Linux | Seu navegador padrão |
| Web | Uma nova aba |

Para páginas privadas e do espaço de trabalho, o app recebe um link de uso único que funciona por 60 segundos e só para você. Seu navegador então mantém acesso àquela página por 30 minutos. O acesso é verificado de novo a cada carregamento, então remover o acesso de alguém vale na hora.

## Compartilhar uma página

Cada página tem um de três níveis de visibilidade:

| Visibilidade | Quem pode abrir |
| --- | --- |
| **Só eu** | A pessoa para quem a página foi feita e as pessoas que gerenciam o bot. |
| **Espaço de trabalho** | Todos que podem ver o bot. |
| **Qualquer pessoa com o link** | Qualquer pessoa com o link público, com ou sem login. |

Para tornar uma página pública:

1. Abra a página na **Biblioteca** e depois abra o menu **…** → **Quem pode ver** → **Qualquer pessoa com o link**.
2. Confirme **Tornar pública**. O **Link público** aparece e é copiado para você.

Os links públicos ficam ocultos para os mecanismos de busca, e toda página pública tem uma forma de quem a vê denunciá-la. Para retirar um link, defina a página como **Só eu** ou **Espaço de trabalho**; o link antigo para de funcionar. Tornar a página pública de novo cria um novo link.

Um bot também pode compartilhar uma página. Tornar uma página pública é uma ação de alto risco, e compartilhá-la com o espaço de trabalho é de risco médio. As duas seguem a autonomia do bot e qualquer regra de ação de **Compartilhamento e convites**. Veja [Autonomia e aprovações](/guide/autonomy).

Qualquer pessoa que pode abrir uma página pode exportá-la. Mudar a visibilidade ou excluí-la cabe à pessoa para quem ela foi feita, às pessoas que gerenciam o bot e aos administradores do espaço de trabalho. Tornar uma página pública, ou retirá-la, fica registrado no log de auditoria.

Veja [Compartilhar algo](/guide/library#share-something) para links públicos e denúncias.

## Exportar um PDF

Abra a página na **Biblioteca** e depois abra o menu **…** → **Exportar PDF**. O PDF é a mesma página, impressa pelo servidor, e abre onde as páginas abrem.

## Excluir uma página

Abra a página na **Biblioteca** e depois abra o menu **…** → **Excluir**. Ela sai da Biblioteca na hora, e **Desfazer** a traz de volta. Depois de 30 dias, ela é removida de vez.

Até lá, um link público para ela continua funcionando e a rotina de atualização dela continua rodando. Para interromper tudo na hora, defina a página como **Só eu** e desative a rotina em **Rotinas** antes de excluí-la.

## O que uma página pode e não pode fazer

Uma página é um documento HTML com um bloco de dados JSON, mais os próprios arquivos, no caso de um site ou jogo. A mesma página atende o app, os links públicos e a exportação para PDF.

- **Sem pedidos externos.** As páginas não podem carregar scripts, estilos, imagens ou dados de outros sites. Uma página de um arquivo só precisa embutir as imagens e fontes; um site ou jogo as carrega dos próprios arquivos. Só [páginas que recebem respostas](#pages-that-take-input) podem enviar algo, e só para o próprio endereço.
- **Sem ações do Casama.** Os botões de uma página não podem chamar o Casama nem o bot. Para agir sobre o que você vê, volte ao chat.
- **Tema.** As páginas não adotam o tema do seu app. Os bots são instruídos a usar as cores claras e escuras que o Casama fornece, então as páginas seguem o modo claro ou escuro do seu sistema.
- **Tamanho.** O HTML pode ter até 2 MB e os dados, até 1 MB. Os arquivos de um site ou jogo podem somar até mais 25 MB.
- **Versões.** O Casama guarda as últimas 20 versões de cada página.
- **Armazenamento.** As páginas contam para o armazenamento da Biblioteca do espaço de trabalho no Casama Cloud. Veja [Armazenamento](/guide/library#storage).

## Para quem hospeda o próprio servidor

As páginas são servidas pelo próprio endereço, separado do app, para que uma página nunca possa acessar sua sessão do Casama. Defina `PAGES_URL` com o endereço público dele e `PAGES_PORT` para servi-lo pelo processo da API. Os arquivos de um site ou jogo ficam no armazenamento de objetos da Biblioteca; veja [A Biblioteca para quem hospeda o próprio servidor](/guide/library#for-self-hosters). A exportação para PDF roda em um contêiner separado: ative o perfil `pdf` do Compose e defina `PDF_RENDERER_URL=http://pdf:3000`. Veja [PDFs de páginas](/self-hosting/configuration#page-pdfs).

## Limites

- Em um servidor auto-hospedado, **Exportar PDF** falha até o administrador do servidor ativar o perfil `pdf`.
- O app não define validade para links públicos, não restaura versões antigas nem lista as respostas de uma página. Validade e versões antigas estão disponíveis pela API (`PATCH /v1/pages/{id}` com `expires_in_days` e `POST /v1/pages/{id}/revert`); peça as respostas ao bot.
- Os sites não podem rodar código em um servidor. Para domínios personalizados, veja [Sites e domínios](/guide/sites-and-domains).
- Quando um site é publicado de novo, os arquivos das versões antigas continuam armazenados até a página ser excluída.

## Relacionados

- [A Biblioteca](/guide/library)
- [Conversar com um bot](/guide/chat)
- [Rotinas](/guide/routines)
- [Autonomia e aprovações](/guide/autonomy)
- [API](/develop/api)
