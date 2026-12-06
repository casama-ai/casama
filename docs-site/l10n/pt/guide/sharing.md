# Modelos, compartilhamento e importação

Você pode passar um bot adiante de duas formas: compartilhar uma cópia como modelo que qualquer pessoa pode importar para o próprio espaço de trabalho, ou dar às pessoas do seu espaço de trabalho acesso ao próprio bot. Você também pode trazer um bot de outro app de agentes.

| Você quer | Use |
| --- | --- |
| Dar a alguém uma cópia de um bot para configurar como seu | [Compartilhar como modelo](#share-a-bot-as-a-template) |
| Deixar colegas conversarem com um dos seus bots, editá-lo ou gerenciá-lo | [Compartilhamento](#share-a-bot-with-people) |
| Trazer um agente do OpenClaw ou do Hermes Agent | [Importar um agente](#import-an-agent) |
| Trazer um bot do Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark ou Instinct | [Colar a configuração de um bot](#paste-a-bot-s-setup) |
| Trazer o que o ChatGPT ou o Claude sabem sobre você | [Importar memórias](#import-memories-from-chatgpt-or-claude) |
| Compartilhar uma página, imagem, documento ou arquivo que um bot criou | [Compartilhar o que os bots criam](#share-what-bots-make) |
| Compartilhar um chat | [Compartilhar ou exportar um chat](#share-or-export-a-chat) |

## Compartilhar um bot como modelo

Um modelo é uma cópia da configuração de um bot: as instruções, as habilidades, as rotinas e os serviços que ele usa. Ele nunca contém chaves, segredos ou logins.

1. Abra **Perfil do bot** → **Avançado** → **Compartilhar como modelo**.
2. Opcional: marque **Incluir memórias**. Deixe desmarcado a menos que você confie em quem vai receber, já que isso leva o que o bot aprendeu sobre você e seu trabalho.
3. Escolha como compartilhar:
   - **Salvar como arquivo** salva um arquivo `.casama-bot.json`.
   - **Copiar link** cria um link e o copia. Os links funcionam por 30 dias.

Qualquer pessoa que pode ver o bot pode salvá-lo como arquivo. Criar um link e incluir memórias é para quem gerencia o bot. Todo compartilhamento fica registrado no log de auditoria.

O que um modelo leva:

| Incluído | Nunca incluído |
| --- | --- |
| Nome, descrição e instruções | Chaves de modelo e a escolha do modelo |
| Nível de autonomia | Segredos e senhas |
| O mascote integrado dele | Logins em apps (tokens OAuth) |
| As habilidades do próprio bot, com os arquivos delas | Habilidades do espaço de trabalho |
| As rotinas que se repetem | Rotinas de uma vez só |
| Os apps e serviços que ele usa, só pelo nome | |
| Memórias, só se você marcou **Incluir memórias** | |

Os modelos usam o formato aberto `casama.bot`, que também é o aceito pelo repositório de modelos da comunidade. Veja [Modelos de bot](/develop/bot-templates) para o formato do arquivo.

## Importar um bot

1. Abra o modelo:
   - **Um arquivo:** selecione **Adicionar** (o botão **+**) → **Importar bot** e escolha o arquivo.
   - **Um link:** abra-o. Ele funciona para qualquer pessoa com login no Casama, em qualquer espaço de trabalho.
2. Revise **O que vem junto**: as instruções, as habilidades, as rotinas, os apps para **Conectar após importar** e quantas memórias ele tem.
3. Escolha se quer **Agendar rotinas dele** e **Manter as memórias dele**.
4. Em um servidor auto-hospedado, em **Modelo**, escolha uma **Chave de modelo** do seu espaço de trabalho e um **Modelo**. O modelo padrão da chave já vem preenchido. O Casama Cloud escolhe o modelo para você e pula esta etapa.
5. Selecione **Importar bot**.

O novo bot pertence a você, e as rotinas dele rodam no seu fuso horário. O Casama não consegue entrar em apps por você, então, se o modelo usar algum, você vê quais conectar em Integrações. Importar conta para o limite de bots do seu espaço de trabalho.

## Compartilhar um bot com pessoas

Por padrão, todos no espaço de trabalho podem conversar com um bot. Deixe-o privado para escolher exatamente quem pode vê-lo, ou adicione pessoas que devem poder alterá-lo.

1. Abra **Perfil do bot** → **Compartilhamento**.
2. Ative **Privado** para ocultar o bot de todos, exceto você e as pessoas que você listar.
3. Em **Pessoas**, adicione membros do espaço de trabalho. Cada um começa com **Pode conversar**.
4. Mude o acesso de cada pessoa ou remova-a com **×**.
5. Selecione **Salvar**.

| Acesso | O que a pessoa pode fazer |
| --- | --- |
| **Pode conversar** | Ver o bot e conversar com ele. |
| **Pode editar** | Também alterar as configurações, a memória, o conhecimento e outras coisas que quem gerencia um bot pode alterar. |
| **Pode gerenciar** | Também mudar quem tem acesso. |

Quem criou o bot e os administradores do espaço de trabalho sempre podem mudar o compartilhamento. Só membros do espaço de trabalho podem ser listados, e toda mudança fica registrada no log de auditoria. O acesso também pode ser dado a uma função inteira (por exemplo, todos que são administradores ou acima) pela API; essas entradas aparecem como **Todos que têm a função …**.

Pela CLI, `casama bot create --private` cria um bot que só você pode ver.

### Um bot trabalhando para alguém usa só as coisas dessa pessoa

Quando várias pessoas usam um bot, ele age por quem iniciou o trabalho e usa só o que essa pessoa pode usar:

- Ferramentas locais (servidores MCP) no próprio computador de alguém só são oferecidas nas execuções dessa pessoa.
- Um bot cujo computador é o computador pessoal de alguém não o usa nas execuções de outras pessoas.
- Gerenciadores de senhas pessoais e planos do ChatGPT funcionam do mesmo jeito.

O conhecimento pertence ao bot ou ao espaço de trabalho, então todos que podem conversar com o bot o compartilham.

## Importar um agente

Traga um agente do OpenClaw ou do Hermes Agent: a persona, as habilidades, os agendamentos e as memórias. Você revisa tudo antes de o bot ser criado, e chaves e arquivos de configuração nunca são lidos.

1. Selecione **Adicionar** (o botão **+**) → **Importar um agente**.
2. No app para desktop, escolha **Escolher a pasta**. Em qualquer lugar, você pode escolher **Enviar um ZIP da pasta** (funciona tanto um ZIP da pasta pessoal inteira quanto um só da pasta do espaço de trabalho dele).
3. Revise o que foi encontrado. Edite o **Nome**, leia a persona e desmarque qualquer habilidade, rotina ou memória que não quiser. Os arquivos que não foram importados aparecem listados com o motivo.
4. Em um servidor auto-hospedado, escolha uma **Chave de modelo** e um **Modelo**. Depois selecione **Importar um agente**.

O que vira o quê:

| De | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Persona | `SOUL.md` e `AGENTS.md`; `IDENTITY.md` dá o nome | `SOUL.md`, mais `AGENTS.md` ou `.hermes.md` |
| Fatos | `MEMORY.md` | `memories/MEMORY.md` |
| Preferências | `USER.md` | `memories/USER.md` |
| Episódios | As 60 notas diárias mais recentes em `memory/` | |
| Habilidades | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Rotinas | Tarefas agendadas em `cron/jobs.json` | Tarefas agendadas em `cron/jobs.json` |

No caminho:

- **Nunca lidos:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, bancos de dados, sessões, logs e histórico de execuções.
- **Não viram rotinas, com uma nota:** tarefas pausadas, avulsas, concluídas e ilegíveis. As tarefas rodam no seu fuso horário.
- **Corrigidos:** nomes de habilidades inválidos são renomeados, então `Weekly Report` vira `weekly-report`.
- **Outros arquivos** (como `HEARTBEAT.md` ou notas) podem ser copiados para `~/imported/openclaw/` ou `~/imported/hermes/` no computador do novo bot. Marque **Copiar … outros arquivos** para fazer isso.

A importação passa pela mesma revisão e pelos mesmos limites de um modelo, então há uma única forma de criar um bot vindo de fora do Casama.

## Colar a configuração de um bot

Traga um bot do Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet ou Cowork, Hark Pro, Instinct ou de qualquer outro app cujo bot consiga se descrever. Seu bot antigo responde a um prompt com a configuração dele, e você cola a resposta no Casama. Nada é lido dos servidores do outro app.

1. Selecione **Adicionar** (o botão **+**) → **Importar um agente** → **Colar configuração de um bot**.
2. Escolha onde seu bot está agora. **Copie** o prompt e envie para o seu bot antigo.
3. Cole a resposta inteira dele em **2. Cole a resposta dele** e selecione **Próximo**.
4. Revise o que foi encontrado, desmarque o que não quiser e selecione **Importar um agente**.

O prompt pede um formato fixo:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

O que vira o quê:

| Na resposta | No Casama |
| --- | --- |
| `NAME`, `ABOUT` | O nome e a descrição do bot |
| `INSTRUCTIONS` | As instruções dele |
| `ASK_FIRST` | Uma lista “Confirme comigo antes” nas instruções; uma regra como “qualquer coisa” faz o bot perguntar sempre |
| `SCHEDULE` | Rotinas. Os horários podem ser `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` ou `every 30 minutes` e rodam no seu fuso horário |
| `EVENT` | Não viram rotinas. Uma nota indica o gatilho mais próximo: Reuniões, Mensagens, GitHub ou um webhook |
| `SKILL` | Habilidades, com os passos como instruções da habilidade |
| `APP` | Aparecem como apps a conectar após importar |
| `MEMORY`, `PREFERENCE` | Memórias |

No caminho:

- **As chaves são removidas.** Linhas que parecem chaves, tokens, senhas ou números de cartão são descartadas antes de qualquer leitura, com uma nota dizendo quantas.
- **Markdown funciona.** Rótulos em negrito, títulos como `## Schedules`, listas com marcadores e blocos de código funcionam.
- **Qualquer texto funciona.** Se o conteúdo colado não seguir o formato, por exemplo um texto copiado de uma página de configurações, tudo vira as instruções do bot, com uma nota.
- **O que não vem junto:** o computador, os arquivos e os logins do outro app. Entre de novo nos apps do bot em Integrações.
- O **ChatGPT Dots** não tem agendamentos, e não é possível listar as memórias dele uma a uma, então uma importação do Dots traz basicamente as instruções.
- O **Hark Pro** não tem memória no EEE, no Reino Unido nem na Suíça, então uma importação feita de lá não tem memórias.
- O **Instinct** funciona por mensagem de texto, então o prompt dele é curto e pede linhas simples, sem formatação. Se a resposta vier em várias mensagens, cole todas juntas na caixa.

Valem a mesma revisão e os mesmos limites de um modelo.

## Importar memórias do ChatGPT ou Claude

1. Abra a tela **Memória** do bot e selecione o botão de importar.
2. **Copie** o prompt no ChatGPT ou no Claude, depois cole a resposta em **A resposta dele** e selecione **Próximo**.
3. Desmarque o que estiver errado e selecione **Salvar**.

Veja [Memória e conhecimento](/guide/memory).

## Compartilhar o que os bots criam

Páginas, imagens, vídeos, sons, documentos e arquivos que um bot cria ficam na [Biblioteca](/guide/library), e cada um pode ser compartilhado separadamente.

1. Abra o item na Biblioteca.
2. Em **Quem pode ver**, escolha **Só eu**, **Espaço de trabalho** ou **Qualquer pessoa com o link**.

**Qualquer pessoa com o link** gera um link público que qualquer pessoa pode abrir sem login. Tornar o item público de novo gera um novo link, e o antigo para de funcionar. Um espaço de trabalho pode criar no máximo 20 novos links públicos por dia, e todo item público tem um link para quem o vê denunciá-lo. Veja [Biblioteca](/guide/library) para mais detalhes.

Para colocar um site na web em um endereço próprio, ou no seu próprio domínio, veja [Sites e domínios](/guide/sites-and-domains).

## Compartilhar ou exportar um chat

Pela [API HTTP](/develop/api), você pode:

- **Exportar um chat** em Markdown ou JSON (`GET /v1/conversations/{id}/export`). A exportação tem só o que você pode ver nele.
- **Compartilhar um link somente leitura** para um chat (`POST /v1/conversations/{id}/share` com `public: true`). O link mostra o chat como quem o iniciou o via, com os anexos listados só pelo nome. Compartilhar de novo gera um novo link; `public: false` o desativa. Só a pessoa que iniciou o chat ou quem gerencia o bot pode compartilhá-lo, e um chat que contém dados pessoais de um dispositivo não pode ser tornado público.

O app ainda não tem botões para isso.

## Limites

- Um modelo contém no máximo 30 habilidades, 20 rotinas, 200 memórias e 20.000 caracteres de instruções. Importações de agentes acima desses limites são cortadas, com uma nota.
- Os envios de agentes podem ter até 50 MB e 3.000 arquivos.
- Links de compartilhamento de modelos não podem ser revogados pelo app; eles expiram depois de 30 dias.
- O app só compartilha um bot com membros individuais. O acesso por função exige a API (`PUT /v1/bots/{id}/access`).
- As versões mais novas do OpenClaw guardam as tarefas agendadas em um banco de dados, que não é lido, então essas tarefas não vêm junto.
- Outros arquivos ficam guardados por um dia depois da importação de um agente. Se o novo bot ainda não tiver computador, eles não podem ser copiados; dê um computador a ele e importe de novo.

## Relacionados

- [Pacotes](/guide/packs): compartilhe vários bots com as habilidades e rotinas deles em um só link
- [Modelos de bot](/develop/bot-templates)
- [Bots e modelos](/guide/bots)
- [Memória e conhecimento](/guide/memory)
- [Espaços de trabalho e equipes](/guide/workspaces)
