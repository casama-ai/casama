# Ensinar mostrando

Em vez de escrever instruções, você pode mostrar a um bot como fazer uma tarefa. Faça-a você mesmo uma vez no computador desktop do bot enquanto o Casama grava cada passo, e o bot transforma a gravação em uma [habilidade](/guide/skills) que pode reutilizar. Você também pode salvar os passos como um replay que roda sem o modelo, o que é mais rápido e mais barato para tarefas que não mudam.

## Antes de começar

- O bot precisa de um [computador](/guide/computers) desktop. Em um computador sem interface gráfica, use **Mudar para Desktop** primeiro.
- O ensino acontece na visualização ao vivo, e só enquanto você está no controle.

## Ensinar uma tarefa

1. Abra o computador do bot e toque em **Abrir visualização ao vivo**.
2. Toque em **Assumir o controle**.
3. Abra **Mais** (**⋯**) e toque em **Ensinar uma tarefa**. Em um computador de equipe, escolha **Qual bot deve aprender isso?**
4. Um banner vermelho **Gravando** aparece. Faça a tarefa como você faria normalmente. O banner mostra o último passo que salvou.
5. Se você digitar algo sensível que não esteja em um campo de senha, toque em **Marcar como segredo** logo depois de digitar, dê um **Nome** como `EMPLOYEE_ID` e toque em **Salvar**.
6. Toque em **Parar** quando terminar.

O bot então escreve um rascunho de habilidade a partir da sua gravação em um novo chat chamado “Teach: draft a skill”, e o app abre a tela **Nova habilidade** enquanto ele trabalha (“Escrevendo uma habilidade a partir da sua gravação…”).

## Revisar e salvar a habilidade

A tela **Nova habilidade** mostra o rascunho do bot:

- **Nome (minúsculas, hifens)** e **Descrição em uma linha**,
- **Instruções**, incluindo uma seção de Entradas e uma seção de Verificações de sucesso,
- **O que você mostrou**: os passos gravados, com os segredos mostrados só pelo nome.

Confira os passos, as entradas e as verificações de sucesso e escolha:

| Botão | O que faz |
| --- | --- |
| **Salvar** | Adiciona a habilidade ao bot. |
| **Salvar e testar** | Adiciona a habilidade e abre um chat pedindo ao bot para usá-la agora. |
| **Também salvar como replay** | Salva a gravação também como replay (veja abaixo). |
| **Descartar** | Exclui a gravação: todos os passos, snapshots e capturas de tela que ela registrou. |

Se o bot não conseguir escrever um rascunho, a tela avisa. Você ainda pode escrever a habilidade você mesmo a partir dos passos gravados ou descartá-la.

## O que é gravado

| Você faz | Gravado como |
| --- | --- |
| Clique | Um passo, naquela posição. |
| Digitação | Um passo, até você clicar, pressionar uma tecla especial ou pausar por 1,5 segundo. |
| Rolagem | Agrupada em um passo, do mesmo jeito que a digitação. |
| Teclas especiais e atalhos | Um passo próprio, como `Tab` ou `Ctrl+c`. |

Depois de cada passo, o Casama registra como a tela está: o snapshot de acessibilidade do desktop (ou do navegador do bot), o endereço do navegador e uma captura de tela. O que não puder ser registrado é ignorado.

## Privacidade e segredos

A visualização ao vivo normalmente mantém tudo o que você faz longe do bot. O ensino é a única exceção, e o Casama deixa isso bem claro:

- A gravação só acontece enquanto você está no controle, e cada passo verifica isso de novo. Se você perder o controle, a gravação para.
- O banner vermelho **Gravando**, com **Parar**, fica na tela o tempo todo.
- O texto digitado em um campo de senha nunca é guardado. O passo vira um marcador com nome, como `{{secret:PASSWORD}}`, e o bot pede o valor quando usa a habilidade.
- **Marcar como segredo** apaga da gravação o último texto que você digitou e o transforma em uma entrada secreta com nome. Você só pode marcar segredos antes de **Parar**, porque **Parar** envia a gravação ao modelo.
- Só você pode ver suas gravações. O início de uma gravação é registrado no log de auditoria do espaço de trabalho.
- Uma gravação de cada vez por computador.

O bot recebe a gravação como texto: os passos agrupados por endereço de página, cada um com o início do snapshot da tela depois dele. As capturas de tela ficam guardadas para você, mas não são enviadas ao modelo.

## Replays

Um replay é um conjunto gravado de passos no navegador ou no desktop que o bot roda exatamente como está, sem chamar o modelo. É mais rápido e mais barato do que deixar o bot descobrir a tarefa a cada vez. Se um passo não funcionar mais, o bot assume a partir daquele passo e pode atualizar o replay.

Cada passo pode ter:

- **Parâmetros** para valores que mudam entre execuções, com valores padrão.
- **Segredos** como marcadores `{{secret:NAME}}`, cada um limitado ao site a que pertence.
- **Alvos** encontrados pela função e pelo rótulo de um elemento, e não pela posição, para que o passo continue funcionando quando a página recarrega.
- **Verificações**, como “o endereço contém...” ou “a tela mostra...”.

### Salvar um replay

- **A partir de uma gravação de ensino:** toque em **Também salvar como replay** na tela **Nova habilidade**. Os cliques viram cliques na posição gravada, o texto digitado vira um parâmetro com o que você digitou como valor padrão (os segredos continuam como marcadores), e cada endereço de página vira uma verificação.
- **A partir de um chat:** depois que o bot fizer uma tarefa no navegador ou no desktop, peça a ele para salvar como replay os passos que seguiu. Ele salva os passos com alvos, verificações e parâmetros e se recusa a guardar texto simples digitado em campos de senha.

### Rodar um replay

1. Abra **Perfil do bot → Avançado → Replays**.
2. Toque em **Executar** no replay.
3. Confira os valores que ele preenche e execute. O chat da execução abre.

O bot também pode rodar um replay sozinho durante um chat. Cada replay mostra quantos passos tem, quantas vezes rodou e quantas execuções precisaram de ajuda.

### Quando um passo falha

Um elemento ausente, uma verificação que falhou ou um erro de ferramenta interrompe o replay naquele passo. O bot recebe onde e por que ele parou, mais o que já foi feito, e continua dali com o modelo. Depois, ele pode oferecer a atualização do replay. A execução de um replay continua passando pelas suas regras de aprovação, como sempre.

Para excluir um replay, use **Excluir** em **Perfil do bot → Avançado → Replays**.

## Limites

- O ensino exige um computador desktop e a visualização ao vivo.
- Os cliques gravados em uma gravação de ensino são posições na tela, não elementos, então costumam ser a primeira coisa a precisar da ajuda do bot quando uma tela muda. Os replays que o bot salva a partir de um chat usam elementos.
- As capturas de tela de uma gravação ainda não são enviadas ao modelo.
- Itens de gerenciadores de senhas em replays ainda não são suportados.

## Relacionados

- [Habilidades](/guide/skills)
- [Computadores](/guide/computers)
- [Autonomia e aprovações](/guide/autonomy)
- [Rotinas](/guide/routines)
