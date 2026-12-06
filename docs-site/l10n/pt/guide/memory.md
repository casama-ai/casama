# Memória e conhecimento

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Os bots lembram o que importa sobre você e seu trabalho, para você não precisar se repetir: algo que você conta a um bot em um chat, ele consegue lembrar no próximo. Conhecimento é diferente: são documentos que você dá a um bot, como arquivos, um site ou um repositório do GitHub, que ele pesquisa e cita quando são relevantes.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Memória | Conhecimento |
| --- | --- | --- |
| O que contém | Notas curtas: fatos, preferências, resumos de trabalhos anteriores | Seus documentos, divididos em trechos |
| De onde vem | O bot escreve enquanto você conversa | Você adiciona fontes; o Casama as lê |
| Como o bot usa | As notas mais relevantes estão em toda execução | O bot pesquisa quando uma pergunta pede e cita a fonte |
| Onde gerenciar | **Memória** | **Perfil do bot** → **Conhecimento** |

## O que os bots lembram

Cada bot tem a própria memória; os bots nunca leem a memória uns dos outros. Uma memória é de um destes tipos:

| Tipo | O que é |
| --- | --- |
| **Fato** | Algo verdadeiro sobre você, seu trabalho ou as pessoas com quem você trabalha. |
| **Preferência** | Como você gosta que as coisas sejam feitas, como um estilo de escrita ou um formato. |
| **Episódio** | Um resumo de uma parte anterior de uma conversa longa. |
| **Resumo** | Um resumo de trabalhos anteriores. |

As memórias são escritas de três formas:

- **Depois de cada execução**, o modelo barato do bot lê a última troca de mensagens e salva até 10 fatos e preferências duradouros. Conversa fiada e pedidos pontuais são ignorados.
- **Quando você pede**, o próprio bot salva uma memória (“lembre que estou em America/Chicago”). Salvar uma memória nunca precisa da sua aprovação, seja qual for a autonomia do bot.
- **Quando um chat fica longo**, as mensagens mais antigas são resumidas assim que o histórico do chat passa de cerca de 16.000 tokens (ou 70% da janela de contexto do modelo, se for menor), e o resumo é salvo como um episódio.

Uma nova memória que diz quase o mesmo que uma existente atualiza essa memória em vez de criar uma cópia. Sem embeddings, só duplicatas exatas são detectadas.

### Como os bots lembram

No início de cada execução, o bot recebe as 8 memórias mais relevantes para sua mensagem, além de todas as memórias fixadas. O Casama as encontra pelo significado e pela correspondência de palavras, juntos.

A busca por significado precisa de embeddings. Eles usam a chave de API da OpenAI do espaço de trabalho ou, se não houver, a chave compartilhada da OpenRouter do servidor (como no Casama Cloud). Sem nenhuma das duas, a busca só compara palavras. O login com plano do ChatGPT não fornece embeddings.

## Ver e editar a memória

1. Abra o chat de um bot, selecione **Mais** (o botão **…**) → **Perfil do bot** e depois **Memória**.
2. Cada memória mostra seu tipo. Digite no campo de busca para filtrar a lista: cada palavra digitada precisa corresponder, em qualquer ordem.
3. Abra o menu de uma memória para:
   - **Fixar** ou **Desafixar**: as memórias fixadas estão sempre no contexto do bot.
   - **Editar**: alterar o texto. O bot usa a nova versão da próxima vez que ela for relevante.
   - **Excluir**: a memória some de vez.

### Adicione você mesmo uma memória

1. Na tela **Memória**, selecione **Adicionar memória** (o botão **+**).
2. Escolha **Fato** ou **Preferência** e escreva, por exemplo “Nosso ano fiscal começa em abril”.
3. Selecione **Salvar**.

Ela fica guardada como qualquer memória que o bot salvou. Só quem gerencia o bot pode adicionar memórias aqui. Você também pode contar ao bot no chat ou importar memórias (veja abaixo).

Pela CLI:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## Sobre você

A memória de um bot pertence a um bot. **Sobre você** pertence a você, e todos os bots que você usa leem isso, em todos os espaços de trabalho. Abra pelo cartão no topo de **Configurações**.

Sua foto de perfil também é definida aqui: toque nela para **Tirar foto**, **Escolher foto** ou **Remover foto**. Se você entrou com o Google, sua foto do Google é copiada na primeira vez, e **Usar minha foto do Google** a traz de volta. Sua foto aparece no seu avatar e na lista de membros do espaço de trabalho.

| Campo | Onde os bots usam |
| --- | --- |
| **Como os bots devem chamar você?** | Em todo lugar. Preenchido com o nome do seu login e perguntado uma vez no chat de boas-vindas. |
| **Pronomes** (opcional) | Em todo lugar. |
| **Como prefiro as respostas** | Em todo lugar, por exemplo “respostas curtas, sem emoji”. |
| **Sobre mim** | Só onde é compartilhado (veja abaixo). |
| **O que os bots aprenderam** | Só onde é compartilhado (veja abaixo). |

Quando um bot aprende algo sobre você no chat (seu trabalho, família, lugares, gostos), ele salva em Sobre você em vez de na própria memória, que outras pessoas que usam esse bot podem ver. O chat mostra **Salvo no seu perfil** com **Desfazer**. Fatos sobre o trabalho, como projetos, clientes e ferramentas, ficam na memória do bot. Os bots não salvam questões de saúde, religião, política, sexualidade ou problemas financeiros, a menos que você peça para lembrarem. Para impedir que os bots salvem fatos sobre você, desative **Aprender sobre mim nos chats**. Você mesmo pode adicionar, editar, fixar e excluir fatos, e **Importar do ChatGPT ou Claude** os preenche a partir da memória de outro assistente.

**Onde é compartilhado:** Sobre mim e os fatos aprendidos são usados só em espaços de trabalho em que você é o único membro. Em um espaço de trabalho de equipe, eles ficam desativados até você ativar **Usar o que compartilhei em …** para esse espaço de trabalho, e se desativam sozinhos quando outra pessoa entra em um dos seus espaços de trabalho. Só você pode ver Sobre você. Ele está na sua exportação de dados e é excluído com a sua conta. Enquanto você participar de um espaço de trabalho com criptografia em repouso ativada, Sobre você é criptografado com uma chave só sua.

**Sites adultos:** desativados por padrão. Ative em Sobre você, ou selecione **Permitir** quando um bot perguntar, e confirme que você tem 18 anos ou mais. Os bots então abrem sites adultos quando você pede e listam o que há neles como texto, sem imagens. Isso só funciona quando você pede pelo Casama na web, no app para desktop ou no download direto para Android (não nos apps da App Store, do Google Play ou da Mac App Store), e só em um chat que ninguém mais lê. Nada envolvendo menores, material não consensual ou pessoas reais privadas, seja qual for a configuração.

## Importar memórias do ChatGPT ou Claude

Se o ChatGPT ou o Claude já conhecem você, traga isso para cá.

1. Abra a tela **Memória** do bot e selecione o botão de importar (**Importar memórias do ChatGPT ou Claude**).
2. **Copie** o prompt no ChatGPT ou no Claude, depois cole a resposta em **A resposta dele** e selecione **Próximo**.
3. O Casama transforma a resposta em fatos e preferências. Desmarque o que estiver errado e selecione **Salvar**.

Só quem gerencia o bot pode importar memórias. Veja [Modelos, compartilhamento e importação](/guide/sharing) para importar agentes inteiros.

## Onde a memória fica salva

Por padrão, a memória fica no seu banco de dados do Casama. Proprietários e administradores do espaço de trabalho podem guardá-la no Honcho ou no Supermemory, com a conta do próprio espaço de trabalho. A tela de memória, a exportação de dados e a exclusão da conta funcionam do mesmo jeito em ambos os casos.

1. Vá em **Configurações** → **Configurações do espaço de trabalho** → **Onde a memória fica salva**.
2. Escolha **Supermemory** ou **Honcho** e cole a **Chave de API**.
3. Opcional: para o Honcho, um **Espaço de trabalho do Honcho** (deixe em branco para usar um criado para este espaço de trabalho do Casama). Para um Honcho ou Supermemory auto-hospedado, o **Endereço do servidor** dele.
4. Ative **Copiar memórias atuais para lá** para levar junto as memórias de todos os bots, inclusive as fixadas.
5. Selecione **Salvar**. O Casama verifica a conexão antes de salvar.

Para voltar, abra a mesma folha e escolha **Usar memória integrada novamente**. As memórias salvas no provedor continuam lá, e as memórias integradas nunca foram removidas.

::: warning Exclusões no Honcho
O Honcho não consegue excluir uma única mensagem, então excluir uma memória lá a oculta em vez de apagá-la. Excluir sua conta exclui a sessão inteira de cada bot no Honcho.
:::

## Adicionar conhecimento

Dê a um bot documentos para pesquisar, e ele responde com base neles e cita a fonte.

1. Abra **Perfil do bot** → **Conhecimento** e depois **Adicionar conhecimento**.
2. Escolha o que adicionar:
   - **Arquivos**: selecione **Escolher arquivos** e escolha arquivos PDF, Word (`.docx`), Markdown, HTML, CSV ou de texto, até 50 de cada vez.
   - **Site**: informe o **Endereço do site**. O Casama lê até 50 páginas do mesmo site.
   - **GitHub**: cole um **Link do GitHub** para um repositório. O Casama lê até 300 dos arquivos Markdown, de texto, HTML e CSV dele.
3. Proprietários e administradores do espaço de trabalho podem ativar **Compartilhar com todo bot no espaço de trabalho**.
4. Selecione **Adicionar**.

As fontes são lidas em cerca de um minuto. Cada uma mostra **Aguardando leitura**, **Lendo…**, o número de documentos e trechos ou o motivo de não ter sido lida. Use **Sincronizar agora** para ler uma fonte de novo ou **Excluir** para removê-la.

Os PDFs são lidos página por página, e o título do próprio PDF é usado quando ele tem um. Um PDF digitalizado não tem texto para ler, então falha com “Este PDF não tem texto para ler, provavelmente porque é uma digitalização” em vez de ser adicionado vazio. Envie uma versão com texto selecionável.

As leituras de sites seguem o `robots.txt` do site e se identificam como `CasamaBot`. Repositórios privados usam o segredo `GITHUB_TOKEN` do espaço de trabalho (permitido para `api.github.com`). Veja [Apps e conexões](/guide/connections).

### Como o conhecimento se mantém atualizado

- Os arquivos enviados são lidos uma vez.
- Sites, repositórios e fontes de conexão são atualizados a cada 24 horas. Pela API, você pode escolher qualquer intervalo de 1 a 168 horas ao adicionar uma fonte (`sync_every_hours`).
- Uma atualização só refaz os embeddings dos trechos que mudaram, e uma fonte sem mudanças não é reescrita, então atualizar com frequência um site que raramente muda custa quase nada.
- Uma fonte que falha é tentada de novo em 6 horas. Um arquivo ilegível é informado sem interromper os demais.

### Como os bots usam o conhecimento

Quando uma pergunta pede, o bot pesquisa as próprias fontes e as compartilhadas do espaço de trabalho, com a mesma busca por significado e palavras da memória. Os resultados voltam como trechos numerados com o documento, o lugar dentro dele (um título, uma página ou linhas de um CSV) e um link, e o bot é instruído a citá-los. No chat, a etapa de busca lista as fontes que ele usou.

Todos que podem conversar com um bot compartilham o conhecimento dele, porque as fontes pertencem ao bot ou ao espaço de trabalho, não a uma pessoa. Só quem gerencia o bot pode alterar as fontes dele, e só administradores podem alterar as compartilhadas.

## Criptografia

Com a criptografia em repouso ativada, as memórias e os trechos de conhecimento são criptografados antes de serem armazenados. A busca então compara pelo significado, não por palavras exatas no texto criptografado. Veja [Privacidade e segurança](/guide/privacy).

## Limites

- **PDFs digitalizados** não podem ser lidos: o reconhecimento de texto (OCR) não é suportado.
- **Fontes de conexão** (indexar o que um app conectado, como Notion ou Google Drive, retorna) funcionam só pela API (`POST /v1/knowledge-sources` com `kind: connection`). As mudanças no app são captadas na próxima atualização, não na hora.
- O app não permite mudar a frequência de atualização de uma fonte, e o intervalo não pode ser alterado depois que a fonte é adicionada.
- O app não permite mudar o limite de páginas de um site. Pela API, `max_pages` vai até 200.
- O Honcho e o Supermemory só detectam memórias duplicadas exatas, não quase duplicadas. As memórias não podem ser movidas de volta de um provedor para a memória integrada.
- A busca no chat mostra as fontes na etapa de busca, não como uma lista separada abaixo da resposta.

## Relacionados

- [Conversar com um bot](/guide/chat)
- [Modelos, compartilhamento e importação](/guide/sharing)
- [Privacidade e segurança](/guide/privacy)
- [Bots e modelos](/guide/bots)
