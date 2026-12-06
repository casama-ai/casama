# Pacotes

Um pacote configura uma tarefa inteira de uma vez: um ou mais bots com as instruções, as habilidades que usam, rotinas que rodam em um agendamento, os apps com que funcionam melhor e, às vezes, um visual para o app. Adicionar um pacote cria bots, habilidades e rotinas comuns, então depois você pode alterar ou remover qualquer um deles, como tudo o que você mesmo criou.

## Encontrar um pacote

- **Galeria → Pacotes:** pacotes que o Casama revisou, como **Founder kit**, **Dev kit** e **Meetings handled**. Cada cartão diz o que tem dentro (“1 bot · 1 habilidade · 2 rotinas”).
- **Por um link:** **Galeria → Adicionar um pacote por link** e cole um link do GitHub que alguém passou para você. Um link de pacote na web (`casama.ai/open/pack?url=…`) abre a mesma página no app.
- **Por um arquivo:** **Galeria → Adicionar de um arquivo** e escolha o `.zip` de um pacote.
- **Por um link de compartilhamento:** alguém compartilhou os próprios bots com você como um pacote. O link o abre no app para qualquer pessoa com login no Casama.

## Antes de adicionar

Nada é adicionado até você confirmar. A página do pacote mostra:

- quem o criou e se o Casama o revisou. Um pacote que o Casama não revisou avisa isso em vermelho, e as rotinas dele começam desativadas até você ativá-las;
- cada bot, habilidade, rotina, app e visual que ele traz. Abra um bot ou uma rotina para ler as instruções completas;
- **O que pode alcançar**: os sites com que ele se comunica, se ele roda código no computador de um bot, as chaves que pede e mais ou menos quantas execuções agendadas por semana ele faz. O Casama descobre isso pelos arquivos do pacote, não pelo que o autor diz.

Toque em **Adicionar pacote** e você pode desmarcar o que não quiser, responder às perguntas do pacote (o nome da sua equipe, a que horas uma rotina deve rodar) e informar as chaves de que ele precisa. A última etapa lista o que foi adicionado, com **Conectar** para os apps com que ele funciona melhor e **Usar** para um visual.

Bots de um pacote sempre começam perguntando antes de ações arriscadas. As regras da galeria do seu espaço de trabalho (**Configurações do espaço de trabalho → Galeria**) também valem para pacotes: se um administrador precisa aprovar itens da galeria, seu pedido espera por ele.

## Atualizações e remoção

**Galeria → Instalados → Pacotes instalados** lista seus pacotes e o que cada um adicionou.

- **Verificar atualização** mostra o que mudou, item por item. Tudo o que você editou depois de adicionar o pacote continua sendo seu, a menos que você escolha a versão do pacote. Se a atualização alcançar novos sites ou pedir novas chaves, ela avisa e espera você confirmar.
- **Remover** tira as ferramentas do pacote e os itens que você nunca alterou. Seus bots ficam, a menos que você marque **Também excluir os bots que este pacote criou**, e tudo o que você editou também fica.

## Compartilhe seus bots como um pacote

**Configurações do espaço de trabalho → Compartilhar como pacote** transforma até cinco dos seus bots em um pacote, com as instruções, as habilidades e as rotinas agendadas, os apps que eles usam (só pelo nome) e, se você quiser, o visual deste dispositivo. Chaves, chats, memórias, Sobre você e sua escolha de modelo nunca entram. Antes de compartilhar, o Casama verifica cada arquivo em busca de algo que pareça uma chave ou senha e mostra as linhas para você.

Você recebe um link que funciona por 30 dias para qualquer pessoa com login no Casama, e pode parar de compartilhá-lo quando quiser. **Salvar como arquivo** entrega o pacote como um `.zip`.

Vai criar pacotes você mesmo? Veja [Pacotes para desenvolvedores](/develop/packs).
