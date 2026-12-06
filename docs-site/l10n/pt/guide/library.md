# A Biblioteca

A **Biblioteca** guarda tudo o que seus bots fazem para você: sites e jogos, relatórios, imagens, vídeos, sons, documentos e outros arquivos. As coisas chegam lá sozinhas, então você não precisa vasculhar um chat para achar o que um bot fez na semana passada.

Abra a **Biblioteca** na navegação principal. Nos celulares, é a aba entre **Chats** e **Tarefas**.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-library-v2-light.webp" alt="The Library showing sites, games, documents and images your bots made"><img class="shot-dark" src="/screens/casama-library-v2-dark.webp" alt=""><figcaption>The Library: everything your bots made, with covers.</figcaption></figure>

## O que vai para a Biblioteca

| Tipo | O que é | Como chega lá |
| --- | --- | --- |
| **Página** | Um relatório, painel, site ou jogo. Veja [Páginas](/guide/pages). | Toda página que um bot publica. |
| **Imagem**, **Vídeo**, **Áudio** | Imagens, vídeos e áudios falados que um bot gerou. | Todos os que um bot faz em um chat. |
| **Documento** | Um PDF ou um arquivo do Word, PowerPoint ou Excel. | Um arquivo que o bot coloca como link em uma resposta, ou guarda de propósito. |
| **Arquivo** | Qualquer outra coisa, como um zip, um CSV ou uma música. | O mesmo que os documentos. |

Os bots dão a cada coisa um rótulo curto, como **Site**, **Jogo**, **Relatório** ou **Fonte**, que aparece no bloco dela.

### Arquivos do computador do bot

A Biblioteca guarda só o que um bot entrega a você, não tudo o que está no computador dele. Um arquivo chega à Biblioteca quando:

- **O bot coloca um link para ele em uma resposta.** Antes de a resposta ser salva, o Casama copia até 8 arquivos com link, de até 50 MB cada, do computador do bot.
- **O bot o guarda de propósito.** Peça “guarde isso na minha Biblioteca” e o bot salva o arquivo sem colocar link.

A cópia pertence ao servidor, então continua lá mesmo quando o computador hiberna ou é redefinido. Quando o bot entrega o mesmo arquivo de novo com conteúdo novo, ele vira uma nova versão do mesmo item. O Casama guarda as últimas 5 versões.

Os arquivos do [seu próprio computador](/guide/companion) ficam lá. Eles nunca são copiados para a Biblioteca.

### Documentos

Quando um arquivo guardado é um PDF ou um documento do Office, o computador do bot também faz um PDF dele e uma imagem da primeira página. A Biblioteca mostra essa primeira página como capa do bloco. **Abrir** abre o arquivo original nos seus próprios apps. O app não edita documentos.

Para receber um arquivo do Office que você possa editar, peça pelo nome: “transforme isso em um .docx”, “coloque numa planilha” ou “transforme isso em slides”.

## Encontrar coisas

A Biblioteca mostra os mais novos primeiro:

- **Projetos** no alto, um cartão por projeto. Veja [Projetos](/guide/projects).
- **Fixados**, as coisas que você fixou.
- Depois todo o resto em **Hoje**, **Ontem**, **Esta semana** e **Anteriores**.

Para filtrar:

- **Buscar na Biblioteca** procura nos títulos e rótulos.
- **Os chips de tipo** filtram por **Sites e jogos**, **Imagens**, **Vídeos**, **Áudio**, **Documentos** ou **Arquivos**. Só aparecem os tipos que o seu espaço de trabalho tem. **Tudo** limpa o filtro.
- **As coisas de um bot:** abra o **Perfil do bot** dele e toque em **Biblioteca**.
- **As coisas de um projeto:** abra o projeto e toque em **Ver tudo** ao lado de **Feito neste projeto**.

A busca do app também tem um escopo **Biblioteca** que encontra as mesmas coisas.

Em um chat, toque e segure (ou clique com o botão direito) em um cartão de página, uma imagem ou um vídeo e escolha **Mostrar na Biblioteca**. Depois que um bot publica uma página, o botão **Mostrar na Biblioteca** abaixo dela abre a Biblioteca nos sites e jogos daquele bot.

Se a Biblioteca estiver vazia, ela sugere algumas coisas para pedir, como **Um joguinho** ou **Um site de uma página**. Toque em uma para abrir a **Pergunta rápida** com o pedido já digitado, pronto para você terminar e enviar.

## Abrir alguma coisa

Toque em um bloco. No celular, ele abre em uma tela própria; em uma janela larga, abre ao lado da grade. Você vê uma prévia, o título, qual bot o fez, quando, a versão e quem pode vê-lo.

| Tipo | Botão principal | O que acontece |
| --- | --- | --- |
| Página | **Abrir**, ou **Reproduzir** para um jogo | Abre no seu navegador, do mesmo jeito que em [Páginas](/guide/pages#find-and-open-pages). |
| Imagem, vídeo, som | **Ver** | Abre no visualizador ou no player do app. |
| Documento, arquivo | **Abrir** | Abre com os próprios apps do seu aparelho. |

Abaixo disso:

- **Projeto** abre o projeto ao qual ele pertence, quando houver um.
- **Do seu chat com** o bot volta para a conversa de onde ele veio.
- **Detalhes** mostra o tipo, o tamanho e as dimensões.
- **Feito junto** lista as outras coisas feitas na mesma execução do bot.

## Alterar alguma coisa

Toque em **Alterar**. O chat de onde veio abre (ou o chat Geral do bot, se aquele chat não existir mais) com `About “Title”: ` digitado. Termine a frase e envie. O bot encontra o item e faz a alteração, e uma página ou um arquivo guardado ganha uma nova versão.

O menu **…** tem o resto:

| Item | O que faz |
| --- | --- |
| **Renomear** | Muda o título. Você também pode tocar no título. |
| **Fixar** / **Desafixar** | Mantém na sua prateleira de **Fixados**. Os itens fixados são só seus. |
| **Quem pode ver** | Veja [Compartilhar alguma coisa](#share-something). |
| **Mover para projeto** | Arquiva em um projeto, ou em **Sem projeto** para tirar de lá. Veja [Projetos](/guide/projects#move-something-into-or-out-of-a-project). |
| **Exportar PDF** | Só páginas. Veja [Exportar um PDF](/guide/pages#export-a-pdf). |
| **Excluir** | Veja [Excluir alguma coisa](#delete-something). |

**Renomear**, **Quem pode ver**, **Mover para projeto** e **Excluir** só aparecem para a pessoa para quem foi feito, as pessoas que gerenciam o bot e os administradores do espaço de trabalho.

## Compartilhar alguma coisa

Tudo na Biblioteca tem um de três níveis:

| Nível | Quem pode abrir |
| --- | --- |
| **Só eu** | Para uma página, a pessoa para quem foi feita e as pessoas que gerenciam o bot. Para qualquer outra coisa, as pessoas que podem abrir o chat em que foi feita (um chat privado continua privado). Sem chat, a pessoa para quem foi feita e os gerentes do bot. |
| **Espaço de trabalho** | Todos no espaço de trabalho. Uma página vai para todos que podem ver o bot. |
| **Qualquer pessoa com o link** | Qualquer pessoa com o link público, conectada ou não. |

Para tornar algo público:

1. Abra o item e depois o menu **…** → **Quem pode ver** → **Qualquer pessoa com o link**.
2. Confirme **Tornar pública**. O **Link público** aparece e é copiado para você.

O link só é mostrado essa única vez. Os links públicos ficam ocultos dos mecanismos de busca.

Um site ou jogo também pode ir para a web no próprio endereço com **Publicar na Web**. Veja [Sites e domínios](/guide/sites-and-domains).

O que um link público mostra:

- **Imagens, vídeos e sons** tocam em uma página simples.
- **Documentos** ganham um link para abri-los, como PDF quando o Casama fez um.
- **Outros arquivos** são baixados em vez de abrir no navegador.
- **Páginas** abrem como a página. Veja [Compartilhar uma página](/guide/pages#share-a-page).

**Para desativar um link**, volte para **Só eu** ou **Espaço de trabalho**. O link antigo para de funcionar na hora. Tornar público de novo cria um novo link.

Um espaço de trabalho pode criar até 20 links públicos por dia a partir da Biblioteca.

### Denúncias

Todo link público tem um jeito de os visitantes o denunciarem. Quando três pessoas diferentes denunciam o mesmo link, ele fica oculto até o proprietário do servidor analisá-lo. Em um servidor auto-hospedado, o proprietário analisa as denúncias pela API (`GET /v1/admin/reports`, e `POST /v1/admin/creations/{id}/takedown` para remover um).

## Excluir alguma coisa

Abra o menu **…** e toque em **Excluir**. O item some da Biblioteca na hora, e **Desfazer** o traz de volta. Depois de 30 dias, ele é removido de vez, junto com os arquivos guardados.

::: warning O link público de uma página excluída
Excluir uma página da Biblioteca a oculta, mas o link público dela continua funcionando até ela ser removida de vez. Para desativar o link na hora, coloque a página em **Só eu** primeiro e depois exclua.
:::

**Excluir um chat** mantém o que foi feito nele. Essas coisas continuam na Biblioteca, visíveis para a pessoa para quem foram feitas. Para excluí-las junto com o chat, marque **Excluir também os N itens criados aqui** ao excluir o chat.

## Cópias

A API pode copiar qualquer coisa da Biblioteca (`POST /v1/creations/{id}/duplicate`). A cópia é privada para você e recebe o título “Cópia de …”. Uma página é copiada com o layout, os dados e os arquivos. O app ainda não tem um botão de copiar.

Uma cópia compartilha os bytes guardados com o original em vez de guardá-los duas vezes, mas o tamanho dela ainda conta no armazenamento. Os bytes guardados só são excluídos quando nada na Biblioteca os usa mais.

## Armazenamento

No Casama Cloud, cada plano inclui armazenamento da Biblioteca para o espaço de trabalho:

| Plano | Armazenamento |
| --- | --- |
| Grátis | 1 GB |
| Plus | 10 GB |
| Pro | 50 GB |
| Max | 200 GB |

Páginas, os arquivos de um site, imagens, vídeos e sons gerados, e arquivos guardados, tudo conta. Quando a Biblioteca está cheia, novas páginas e arquivos guardados são recusados, e o bot avisa você. Novas imagens, vídeos e sons ficam no computador do bot, mas não são adicionados ao chat nem à Biblioteca. Nada é excluído para abrir espaço. Exclua o que você não precisa ou mude para um plano maior. Veja [Uso e orçamentos](/guide/usage).

Servidores auto-hospedados não têm limite de armazenamento.

## Para quem hospeda o próprio servidor

A API e o worker guardam os arquivos da Biblioteca, e as novas imagens, vídeos e sons gerados, em um armazenamento de objetos. A mídia mais antiga sai do banco de dados aos poucos, para que os backups do banco parem de crescer com a mídia.

Por padrão, o armazenamento é o volume Docker `library` em `/data/library`, e os [backups](/self-hosting/operations#back-up-your-server) o incluem como `library.tar.gz`.

Para usar um armazenamento compatível com S3, defina isto no seu `.env`:

| Nome | Padrão | O que faz |
| --- | --- | --- |
| `LIBRARY_OBJECT_STORE` | (sistema de arquivos) | `s3` para usar armazenamento compatível com S3. |
| `LIBRARY_OBJECT_DIR` | `/data/library` | Pasta para o armazenamento no sistema de arquivos. |
| `LIBRARY_S3_BUCKET` | (vazio) | Nome do bucket. |
| `LIBRARY_S3_ENDPOINT` | (AWS) | Endpoint, por exemplo `https://<account>.r2.cloudflarestorage.com`. |
| `LIBRARY_S3_REGION` | `auto` | Região. |
| `LIBRARY_S3_ACCESS_KEY_ID` | (vazio) | Chave de acesso. |
| `LIBRARY_S3_SECRET_ACCESS_KEY` | (vazio) | Chave secreta. |
| `LIBRARY_S3_PREFIX` | `library/` | Prefixo das chaves dentro do bucket. |

Com S3, o `library.tar.gz` não é criado; faça backup do bucket com as ferramentas do seu provedor de armazenamento.

Os links públicos e as páginas são servidos pelo endereço das páginas (`PAGES_URL`), nunca pelo endereço do próprio app. Veja [Páginas para quem hospeda o próprio servidor](/guide/pages#for-self-hosters).

## Para desenvolvedores

A Biblioteca está na [API](/develop/api) em `/v1/creations`:

| Rota | O que faz |
| --- | --- |
| `GET /v1/creations` | Lista os itens. Filtros: `kind`, `bot_id`, `conversation_id`, `project_id`, `pinned`, `q`, `sort` (`new` ou `opened`) e `deleted=true` para as exclusões dos últimos 30 dias. |
| `GET /v1/creations/{id}` | Um item, com o que foi feito junto com ele. |
| `PATCH /v1/creations/{id}` | Muda `title`, `label`, `pinned`, `visibility` (com `expires_in_days` opcional para um link público) ou `project_id`. |
| `DELETE /v1/creations/{id}` | Exclui o item. `POST /v1/creations/{id}/restore` desfaz isso. |
| `GET /v1/creations/{id}/content` | Os bytes. |
| `GET /v1/creations/{id}/cover` | A imagem de capa. |
| `GET /v1/creations/{id}/preview` | O PDF de um documento. |
| `POST /v1/creations/{id}/duplicate` | Uma cópia privada. |

A CLI ainda não tem comandos da Biblioteca.

## Limites

- O app não consegue copiar itens, definir validade para um link público nem mostrar versões anteriores. Cópias e validade estão disponíveis pela API.
- O app não mostra uma prévia do PDF de um documento; **Abrir** abre o arquivo original.
- As páginas ainda não ganham uma imagem de capa. O app desenha uma a partir do título e do tipo.
- A Biblioteca não se atualiza ao vivo. Ela é atualizada quando você a abre ou puxa para baixo.
- Os espaços de trabalho ainda não conseguem ver no app quanto armazenamento usaram.

## Veja também

- [Páginas](/guide/pages)
- [Projetos e o quadro de tickets](/guide/projects)
- [Conversar com um bot](/guide/chat)
- [Computadores](/guide/computers)
- [Uso e orçamentos](/guide/usage)
- [API](/develop/api)
