---
description: "O que é o Casama: colegas de IA (bots) de código aberto, com os próprios computadores Linux isolados, memória e agendamentos, que perguntam antes de qualquer coisa arriscada."
---

# O que é o Casama

O Casama oferece colegas de IA, chamados bots, que continuam trabalhando depois que você fecha o chat. Cada bot tem as próprias instruções, memória, habilidades e um computador Linux isolado. Ele pode pesquisar, escrever, programar, navegar e executar tarefas com agendamento, e pergunta antes de fazer qualquer coisa arriscada. Use no Casama Cloud, ou rode no seu próprio computador ou servidor com suas próprias chaves de modelo, e fale com seus bots pelos apps em todas as plataformas, pelo terminal, por apps de chat ou pelas suas ferramentas de programação com IA.

Esta página explica as ideias principais. Para experimentar, vá para o [Início rápido](/quick-start) ou navegue pelo [diretório completo e pesquisável de recursos](https://casama.ai/features).

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## As ideias principais

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Espaços de trabalho

Um **espaço de trabalho** guarda seus bots, chats, conexões e chaves de modelo. Você pode participar de vários, como um pessoal e um da sua equipe. Cada pessoa em um espaço de trabalho tem uma função (proprietário, admin ou membro) que decide o que ela pode mudar. Veja [Espaços de trabalho e equipes](/guide/workspaces).

### Bots

Um **bot** é um colega com:

- **Instruções**: quem ele é e como trabalha, escritas por você, a partir de uma persona ou propostas pelo próprio bot em uma breve entrevista de configuração.
- **Um modelo**: qualquer modelo para o qual você tenha uma chave (incluindo um modelo local ou um plano do ChatGPT), com alternativas caso um esteja indisponível. No Casama Cloud, o Casama escolhe o modelo.
- **Memória**: fatos e preferências que ele salva enquanto trabalha e lembra em chats posteriores.
- **Habilidades**: instruções reutilizáveis para tarefas que ele faz com frequência, carregadas quando são relevantes.
- **Um computador**: a própria máquina isolada para arquivos, código e a web.
- **Limites**: um nível de autonomia, orçamentos e as ferramentas que ele pode usar.

Veja [Bots e modelos](/guide/bots).

### Chats e execuções

Você fala com um bot em um **chat**. Cada bot tem uma conversa principal com você, chamada **Geral**, onde chegam as perguntas rápidas, os resumos da manhã, os resultados das rotinas e as sugestões dele. Trabalhos maiores ganham os próprios **tópicos**, que publicam um resultado de uma linha em Geral quando terminam. Veja [Conversando com um bot](/guide/chat).

Cada vez que um bot trabalha em algo, a partir de uma mensagem, um agendamento ou um webhook, ele inicia uma **execução**. Uma execução é uma sequência de etapas: o modelo pensa, chama ferramentas, lê os resultados e responde. Cada etapa fica registrada na linha do tempo da execução, para você ver o que o bot fez, quanto custou e por quê. As execuções sobrevivem a reinícios: se o servidor parar no meio de uma execução, ela continua a partir da última etapa concluída.

### Ferramentas e risco

Os bots agem por meio de **ferramentas**: comandos de shell, arquivos, o navegador, memória, conexões com apps, servidores MCP e mais. Cada ferramenta tem um nível de risco (baixo, médio ou alto). A configuração de **autonomia** do bot decide quais ações ele faz sozinho e quais esperam a sua **aprovação**. As aprovações chegam a você no app, com uma notificação push, e no Telegram e no Slack como botões no chat. Veja [Autonomia e aprovações](/guide/autonomy).

### Computadores

Cada bot trabalha em um **computador**: uma máquina Linux isolada, com shell, arquivos e navegador e, opcionalmente, um desktop completo. Os computadores entram em repouso quando ociosos e acordam com tudo intacto. Você pode acompanhar um ao vivo, assumir o controle e restaurar um ponto de controle criado antes de um comando destrutivo. Os bots também podem navegar dentro do próprio app do Casama no seu celular, Mac ou computador Linux enquanto você assiste, ou trabalhar na sua própria máquina pelo app para desktop. Veja [Computadores](/guide/computers), [Navegador no app](/guide/in-app-browser) e [Seu próprio computador](/guide/companion).

### Rotinas e avisos

Uma **rotina** inicia uma execução sem você: com agendamento, quando chega um webhook, antes ou depois de uma reunião, quando chega uma mensagem ou quando seu celular diz que você chegou a algum lugar. Uma rotina pode parar em uma data ou depois de um número de execuções.

Os **avisos** deixam o bot tomar a iniciativa. Ele envia um resumo pela manhã, olha seus e-mails e sua agenda conectados durante o dia e oferece o que poderia fazer como sugestões com os botões **Fazer** e **Agora não**. Seu primeiro bot já vem com eles ativados, e as notificações não urgentes esperam passar o horário de silêncio (das 22:00 às 07:00, por padrão). Veja [Rotinas e gatilhos](/guide/routines) e [Notificações e atenção](/guide/attention).

### A Biblioteca e os projetos

Tudo o que um bot entrega a você, como sites e jogos, relatórios, documentos, imagens, vídeos e sons, fica guardado na **Biblioteca**, com versões, busca e links de compartilhamento. Um **projeto** mantém um trabalho reunido: o chat, o plano, as tarefas e o que foi criado para ele. Um site na Biblioteca pode ir para a web em um endereço próprio, no domínio de sites do Casama ou no seu. Veja [A Biblioteca](/guide/library), [Projetos e tickets](/guide/projects) e [Sites e domínios](/guide/sites-and-domains).

### Longe do app

Você não precisa da janela do Casama na sua frente para saber o que um bot está fazendo. Uma notificação push avisa quando uma resposta está pronta. Um bot trabalhando aparece no notch e na barra de menus do seu Mac, e na Tela Bloqueada do seu celular como uma Atividade ao Vivo ou uma notificação ao vivo do Android, onde você pode pará-lo ou responder a uma solicitação. O Casama para Chrome leva seus bots à página em que você está. Veja [Notificações e atenção](/guide/attention), [Bots no notch e na barra de menus](/guide/notch), [Bots na Tela Bloqueada](/guide/lock-screen) e [Casama para Chrome](/guide/chrome).

### Conexões

As **conexões** deixam um bot usar suas outras ferramentas: apps integrados como GitHub, Notion, Slack e Google, apps de notas de reunião, qualquer servidor MCP, plugins, apps de chat, gerenciadores de senhas e seus dispositivos. Os segredos ficam guardados em um cofre e nunca são mostrados ao modelo. Veja [Apps e conexões](/guide/connections).

## Formas de rodar o Casama

| Opção | O que é |
| --- | --- |
| **Auto-hospedado** | Todo o conjunto no seu próprio computador ou servidor. Grátis para o uso pessoal de uma pessoa; uma licença paga para uso empresarial. O motor é fechado e é instalado como imagens de contêiner assinadas. Veja [Auto-hospedagem](/self-hosting/). |
| **Casama Cloud** | O serviço hospedado em [casama.ai](https://casama.ai). Um plano grátis, depois Plus (US$ 15 por mês), Pro (US$ 49) e Max (US$ 99), pagos com créditos. Opcional. Veja [Uso, orçamentos e planos](/guide/usage). |
| **Casama Link** | Conecta um servidor auto-hospedado a uma conta do Casama Cloud. Grátis: um endereço como `https://k7qm2xfd9abc.casama.link` que seu celular consegue acessar sem domínio nem portas abertas, login escaneando um código QR e notificações nos apps das lojas. Cobrado: os computadores e os créditos de modelo do Casama Cloud para o seu servidor. Veja [Use seu servidor no celular](/self-hosting/remote-access) e [Casama Link](/guide/casama-link). |

## Onde usar

- **Apps** para iOS, iPadOS, Android, macOS, Windows, Linux e web.
- A **CLI `casama`** para o terminal e scripts. Veja [CLI](/develop/cli).
- **Apps de chat**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, e-mail e SMS. Atribua a um bot uma issue do Linear ou do Jira, e ele trabalha nela. Veja [Apps de chat](/guide/chat-apps).
- **Voz**: chamadas ao vivo no app e ligações telefônicas. Veja [Voz e chamadas](/guide/voice).
- **Apps de IA e ferramentas de programação** via MCP. Veja [Conectar apps de IA](/guide/mcp).
- A **API HTTP** e o **SDK para Dart** para o seu próprio software. Veja [API HTTP](/develop/api).

## Como tudo se encaixa

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- A **API** recebe as solicitações, verifica quem você é e coloca o trabalho na fila.
- O **worker** roda os bots: ele chama modelos, executa ferramentas e registra cada etapa. As execuções são duráveis, então uma falha retoma da última etapa concluída.
- O **Postgres** guarda tudo, com segurança em nível de linha em todas as tabelas, então um espaço de trabalho nunca consegue ler os dados de outro. As atualizações ao vivo chegam aos apps pelo Realtime.
- O **supervisor do sandbox** inicia e para os computadores. É a única parte com acesso ao Docker (ou a outro provedor de computadores). Os computadores só acessam a internet por um proxy de saída que bloqueia endereços privados e de metadados de nuvem.

Para o quadro completo, veja [Como o Casama é construído](/develop/architecture).

## Código aberto

O Casama é de código aberto. Os apps do Casama, o `computerd`, os SDKs, a CLI e o servidor MCP são de código aberto (AGPL-3.0 e Apache-2.0), assim como tudo o que decide o que um bot pode fazer: as regras de segurança, o computador do bot e a proteção de rede dele. O Casama Cloud roda no Casama Engine, que não é de código aberto. O código está no [GitHub](https://github.com/casama-ai/casama), e contribuições são bem-vindas.

## Relacionados

- [Início rápido](/quick-start)
- [Auto-hospedagem](/self-hosting/)
- [Contribuir com o Casama](/develop/contributing)
- [Perguntas frequentes](/faq)
