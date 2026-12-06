# Habilidades

Uma habilidade é um conjunto de instruções que um bot carrega quando uma tarefa pede, como o estilo da casa para relatórios ou os passos para organizar uma planilha. As habilidades mantêm curtas as instruções permanentes de um bot: o bot sempre sabe quais habilidades tem e só lê o texto completo quando precisa de uma.

## Como as habilidades funcionam

A cada execução, um bot vê o nome e a descrição de uma linha de cada habilidade ativada que ele pode usar. Quando uma tarefa corresponde a uma descrição, o bot carrega as instruções completas dessa habilidade. O chat mostra isso como **Habilidade … carregada**. Todos os arquivos que vêm com a habilidade são copiados para `~/skills/<name>/` no computador do bot, para que os scripts dela possam rodar lá.

Uma habilidade pertence ao espaço de trabalho inteiro, para que todos os bots possam usá-la, ou a um bot.

Você também pode garantir que um bot use uma habilidade: digite `/` no campo de mensagem e escolha-a. Veja [Conversar com um bot](/guide/chat).

## O formato das habilidades

O Casama usa o formato aberto Agent Skills, então habilidades escritas para outros apps que o leem também funcionam aqui. Uma habilidade é uma pasta com um arquivo `SKILL.md` e, opcionalmente, outros arquivos:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

O `SKILL.md` começa com um front matter e depois traz as instruções em Markdown:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Campo ou regra | Requisito |
| --- | --- |
| `name` | Letras minúsculas, dígitos, `-` e `_`, começando com uma letra ou um dígito, até 63 caracteres. |
| `description` | Uma linha. Os bots a leem para decidir quando a habilidade se aplica, então diga quando usá-la. |
| Arquivos extras | Até 60 arquivos, com 1 MB cada e 5 MB no total. |
| Scripts | Rodam só no computador de um bot, nunca no servidor. |

## Criar uma habilidade

1. Vá em **Configurações** → **Habilidades** e selecione **Nova habilidade**.
2. Preencha **Nome (minúsculas, hifens)**, **Descrição em uma linha** e **Instruções (Markdown)**.
3. Selecione **Salvar**.

As habilidades criadas aqui pertencem ao espaço de trabalho inteiro. Use a chave ao lado de uma habilidade para desativá-la para todos os bots sem excluí-la. Para alterar ou remover uma habilidade, selecione-a e depois **Salvar** ou **Excluir habilidade**.

Você também pode ensinar uma habilidade a um bot fazendo a tarefa uma vez enquanto ele observa. Veja [Ensinar mostrando](/guide/teach).

## Instalar pelo catálogo

O Casama traz um catálogo de habilidades prontas em sete categorias: Trabalho (notas de reunião, preparação para reuniões, relatório semanal, rascunhos de e-mail, triagem da caixa de entrada, memorandos de decisão, um resumo diário, especificações de recursos, PDF, Word e PowerPoint), Escrita (revisão de texto, reescrita de tom, posts para redes sociais, estruturas de artigos), Pesquisa (resumos de pesquisa, comparações, checagem de fatos, resumos de documentos, uma segunda revisão de afirmações, resumos da concorrência), Dados (limpeza de CSV com um script de limpeza, fórmulas de planilha, gráficos, Excel, um painel em HTML), Dinheiro (revisões de orçamento, conferência de faturas), Desenvolvimento (revisão de código, relatórios de bugs, SQL, verificações de apps web, depuração sistemática) e Vida (viagens, refeições, presentes, treinos, ensinar um assunto).

O catálogo vem da [galeria aberta](https://gallery.casama.ai/#skill), então habilidades novas e melhoradas chegam sem uma atualização do app, e qualquer pessoa pode propor uma por pull request. Quando não é possível acessar a galeria, aparece a cópia que vem com o Casama.

1. Vá em **Configurações** → **Habilidades** e selecione **Catálogo de habilidades**. O catálogo abre em uma página própria.
2. Pesquise ou filtre por categoria. Selecione uma habilidade para ler as instruções completas.
3. Selecione **Instalar** e escolha **Todo o espaço de trabalho** ou um bot. Se ainda não houver bots, ela é instalada para todo o espaço de trabalho na hora. As habilidades instaladas mostram uma marca de seleção.

Os proprietários e administradores do espaço de trabalho podem instalar para todo o espaço de trabalho. Quem gerencia um bot pode instalar para esse bot.

## Importar do GitHub

1. Vá em **Configurações** → **Habilidades** e selecione **Importar do GitHub**.
2. Cole um link para uma pasta que contenha um `SKILL.md` e selecione **Prévia**.
3. Revise o `SKILL.md` e todos os arquivos da pasta. Os arquivos binários aparecem marcados como tal.
4. Em **Instalar para**, escolha **Todo o espaço de trabalho** ou um bot e selecione **Instalar**.

O Casama instala exatamente o commit que você visualizou, então uma mudança enviada depois da sua revisão nunca entra escondida. A habilidade recebe o rótulo do repositório.

Repositórios privados precisam de um segredo do espaço de trabalho chamado `GITHUB_TOKEN` que seja permitido para `api.github.com`. Veja [Apps e conexões](/guide/connections).

### Atualizar uma habilidade do GitHub

1. Em **Configurações** → **Habilidades**, selecione **Verificar atualizações** na habilidade.
2. Se houver um commit mais novo, revise as mudanças linha por linha no `SKILL.md` e os arquivos **Adicionados**, **Alterados** e **Removidos**.
3. Selecione **Atualizar**. Caso contrário, você vê **Já está atualizado.**

## Habilidades que os bots escrevem

Um bot pode salvar uma habilidade para si mesmo, por exemplo depois que você o guia por uma tarefa, e melhorar as habilidades que salvou. As habilidades que um bot salva pertencem a esse bot e mostram **Salvo por um bot**.

- Um bot só pode alterar as próprias habilidades. As habilidades do espaço de trabalho são alteradas pelos administradores.
- Salvar ou alterar uma habilidade é uma ação de risco médio. Quando ela precisa da sua aprovação (veja [Autonomia e aprovações](/guide/autonomy)), o cartão de aprovação mostra o `SKILL.md` inteiro de uma nova habilidade, ou um diff linha por linha de uma alteração.

## Ideias de habilidades a partir do trabalho do próprio bot

Os bots também aprendem com o andamento das execuções e sugerem habilidades para você aprovar.

- **Uma nova habilidade.** Quando um bot conclui uma tarefa usando pelo menos duas ferramentas e nenhuma habilidade, e já concluiu tarefas parecidas pelo menos duas vezes antes, ele escreve uma habilidade com base em até quatro dessas execuções: um nome, uma descrição, os passos e as ferramentas que usou. Ele sugere cada ideia uma vez.
- **Uma habilidade melhor.** Quando uma execução que usou uma habilidade falha, você corrige o bot na sua próxima mensagem (“não…”, “na verdade…”, “está errado”) ou reage à resposta dele com 👎, 😢 ou outro emoji de insatisfação, o bot reescreve a habilidade e diz o que mudou. Um 👍 ou ❤️ em uma resposta significa que ela funcionou, então um “não” depois disso não é entendido como correção daquela resposta.

Para revisar ideias:

1. Você recebe uma notificação. Toque em **Precisa de você** no topo de **Chats**. As ideias aparecem como cartões, por exemplo “Anna sugere uma habilidade: weekly-report” ou “Anna sugere melhorar weekly-report”.
2. Leia os passos, as ferramentas que ela **Usa** ou a mudança linha por linha.
3. Selecione **Salvar habilidade** ou **Aplicar alteração**, ou **Dispensar**.

As ideias esperam pelo proprietário do bot. Para aplicá-las sem perguntar, adicione uma regra de ação que permita `skills.create` ou `skills.update` do bot. Veja [Autonomia e aprovações](/guide/autonomy).

Habilidades de plugins nunca são alteradas dessa forma.

## Ver como uma habilidade está indo

Em **Configurações** → **Habilidades**, selecione **Como está indo** em uma habilidade para ver quantas vezes ela foi usada, com que frequência deu certo, as falhas, as correções, o último problema e as **Versões anteriores**. Toda alteração em uma habilidade, feita por uma pessoa ou por um bot, guarda o texto antigo.

## Habilidades como arquivos

Toda habilidade (e rotina) pode ser exportada como arquivos Markdown, editada em qualquer lugar e importada de volta, ou mantida em sincronia com um repositório do GitHub. Veja [Arquivos do espaço de trabalho](/develop/workspace-files).

## Limites

- As ideias de habilidades aparecem em **Precisa de você** e como notificação, não como um cartão no chat.
- O aprendizado só conta as execuções desde que o recurso chegou ao seu servidor; o histórico anterior não conta.
- Execuções em chats em grupo não geram ideias de habilidades.
- Sem embeddings (uma chave de API da OpenAI ou a chave compartilhada da OpenRouter do servidor), as execuções parecidas são comparadas só por palavras em comum.
- As habilidades de plugins são gerenciadas com o plugin. Veja [Plugins](/develop/plugins).

## Relacionados

- [Conversar com um bot](/guide/chat)
- [Ensinar mostrando](/guide/teach)
- [Arquivos do espaço de trabalho](/develop/workspace-files)
- [Plugins](/develop/plugins)
- [Autonomia e aprovações](/guide/autonomy)
