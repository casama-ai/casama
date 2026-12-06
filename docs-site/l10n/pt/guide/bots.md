# Bots e modelos

Um bot é um colega de IA com as próprias instruções, modelo, memória, habilidades, rotinas e computador. Crie um bot para cada tipo de trabalho que você delega, como um assistente de e-mail, um pesquisador ou um programador, e dê a cada um o modelo e os limites que combinam com o trabalho.

<ReelStrip :ids="['g6', 'g6b']" />

## O que um bot tem

| Parte | O que é |
| --- | --- |
| Nome e imagem | Uma imagem própria, um mascote de nuvem ou iniciais, que aparece na barra lateral, em cada resposta, nas chamadas, nos widgets e no relógio. |
| Instruções | Instruções permanentes (o prompt de sistema dele): o papel, como ele trabalha, o estilo e os limites. |
| Modelo | Uma chave de modelo do seu espaço de trabalho mais um id de modelo. Um bot também pode ter modelos reserva e um modelo mais barato para etapas internas. No Casama Cloud, o Casama escolhe o modelo e você não precisa de chave. |
| Autonomia | Com que frequência ele pergunta antes de agir. Veja [Autonomia e aprovações](/guide/autonomy). |
| Orçamento | Um teto de custo por execução e por dia. Veja [Orçamentos e limites de execução](#budgets-and-run-limits). |
| Computador | Onde ele roda comandos, navega e guarda arquivos. Veja [Computadores](/guide/computers). |
| Memória, habilidades, rotinas | O que ele lembra, as instruções que pode carregar e o trabalho que faz sozinho mais tarde. |

## Criar um bot

No Casama Cloud, os bots rodam com os modelos do próprio Casama, então não há nada para configurar antes. Em um servidor auto-hospedado, você precisa de uma chave de modelo; se o seu espaço de trabalho não tiver nenhuma, a janela **Novo bot** mostra ali mesmo o formulário para adicionar uma.

1. Na barra lateral, selecione **Adicionar** (o botão **+**) e depois **Novo bot**.
2. Em **Persona**, toque em uma das opções rápidas, ou em **Ver tudo** para ver todas as personas (veja [Personas e bots iniciais](#personas-and-starter-bots)). Deixe em **Em branco** para começar do zero. O cartão abaixo das opções mostra a persona e guarda as **Instruções** dela; edite como quiser.
3. Em **Nome e ícone**, digite um **Nome do bot** e escolha **Imagem** (uma sua), um mascote de nuvem ou **Iniciais**. Se você deixar o nome vazio, o bot se chama Chief.
4. Só em servidores auto-hospedados: a chave de modelo e o modelo que o Casama escolheu para você ficam em **Avançado**. Mude ali, se quiser.
5. Selecione **Criar**. O chat do bot abre, pronto para a sua primeira mensagem.

Bots novos começam com a autonomia **Perguntar em ações arriscadas** (a menos que uma persona defina outro nível), ficam visíveis para todo mundo no espaço de trabalho e recebem um orçamento de US$ 1 por execução e US$ 10 por dia.

Pela CLI, `casama bot create` aceita as mesmas opções e mais algumas que o app não mostra:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Omita `--model` para usar o modelo padrão do servidor para o provedor da chave. Veja todas as flags em [CLI](/develop/cli).

## Adicionar uma chave de modelo

Em um servidor auto-hospedado, os bots pensam com as chaves dos seus próprios provedores de modelos. As chaves pertencem a um espaço de trabalho, ficam guardadas criptografadas e nunca mais são mostradas depois que você as salva.

No Casama Cloud, esta tela se chama **Modelos** (ou **Chaves de serviço** quando os provedores de modelos próprios estão desativados). Em **Quem executa seus bots**, os administradores do espaço de trabalho podem manter **Casama** (incluído no seu plano, usando os [créditos](/guide/usage#credits) do espaço de trabalho) ou mudar o padrão do espaço de trabalho para **Seu próprio provedor**, para que os bots rodem com a sua própria chave de API sem gastar créditos. Cada bot pode seguir o padrão do espaço de trabalho, continuar no Casama ou usar uma chave específica.

1. Vá em **Configurações** → **Chaves de modelo** (**Modelos** no Casama Cloud).
2. Em **Adicionar chave**, escolha um **Provedor**, dê um **Rótulo** à chave e cole a **Chave de API**. Para o seu próprio servidor, digite também a **URL base** dele, por exemplo `http://localhost:11434/v1`.
3. Selecione **Adicionar chave**.
4. Para testar, abra o menu **Mais** da chave e escolha **Testar chave**. O Casama faz uma chamada de um token e mostra **A chave funciona** com o modelo e o tempo que levou.

Cada chave mostra **Funcionando**, **Com falha** ou **Não testada**. **Remover** exclui uma chave; os bots que a usam param de funcionar até você dar outra chave a eles.

Estes provedores podem rodar um bot:

| Provedor | Observações |
| --- | --- |
| OpenRouter | Recomendado. Uma chave dá acesso a modelos de vários provedores. |
| OpenAI | A primeira chave da OpenAI também dá ao espaço de trabalho embeddings para a pesquisa em memória e conhecimento. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| Servidor compatível com OpenAI | Ollama, LM Studio, vLLM ou qualquer servidor com uma API no estilo da OpenAI. Precisa de uma **URL base**. As chamadas dele ficam registradas em Uso a US$ 0. Veja [Modelos locais](#local-models). |
| ChatGPT | Seu plano do ChatGPT, conectado fazendo login em vez de usar uma chave. Veja abaixo. |

A mesma tela também aceita chaves que dão outras habilidades aos bots, mas não rodam um bot: Brave Search, Tavily, Parallel e Serper (pesquisa na web; sua própria chave é tentada primeiro, depois a pesquisa do servidor), Treg (dados pagos) e Google Maps e Mapbox (tempos de deslocamento). Imagens usam uma chave da OpenRouter, assim como vídeo, leitura em voz alta e ditado. Uma chave do Google AI serve só para chamadas ao vivo.

Pela CLI: `casama credential add --provider openrouter --label Default`.

## Modelos locais

Um modelo no seu próprio computador ou rede (Ollama, LM Studio, vLLM) roda seus bots de graça, em um servidor auto-hospedado. Adicione-o como **Servidor compatível com OpenAI** com a URL base dele, por exemplo `http://127.0.0.1:11434/v1` para o Ollama na mesma máquina.

- **Imagens:** modelos abertos que leem imagens são reconhecidos pelo nome (Gemma 3 e 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral e outros), então as imagens que você envia chegam até eles. Marque qualquer outro na chave dele: `casama credential set <id> --vision-model my-model`.
- **Pesquisa na memória:** baixe um modelo de embeddings e indique-o na chave, e a pesquisa em memória e conhecimento passa a encontrar pelo significado, na sua própria máquina: `ollama pull embeddinggemma`, depois `casama credential set <id> --embedding-model embeddinggemma`. Sem isso, a pesquisa encontra por palavras.
- **O que ainda precisa da internet ou de outra chave:** páginas web e pesquisa, apps na nuvem, apps de chat, notificações push no celular, criar imagens e vídeo, leitura em voz alta e ditado (uma chave da OpenRouter) e chamadas ao vivo (uma chave do Google AI).
- **Velocidade:** cada resposta envia as instruções e as ferramentas do bot, alguns milhares de tokens. Em um notebook, um modelo de 12B leva um minuto ou mais por resposta.

## Conectar um plano do ChatGPT

Com um plano do ChatGPT elegível, você pode rodar seus bots com o plano em vez de uma chave de API. As chamadas de modelo deles contam nos limites do seu plano, e só você pode usá-lo.

1. Abra o app para computador (macOS, Windows ou Linux).
2. Vá em **Configurações** → **Chaves de modelo** e selecione **Continuar com ChatGPT**.
3. Entre no ChatGPT pelo navegador e permita o uso do plano. A chave aparece como **Plano do ChatGPT**.

Pela CLI, rode `casama credential chatgpt`. Celulares e o app web não conseguem iniciar o login, porque a OpenAI só volta para um endereço no mesmo computador; eles indicam o app para computador ou a CLI.

Como um plano do ChatGPT funciona no Casama:

- **Só você pode usá-lo.** Uma execução usa o seu plano só quando age por você: uma mensagem que você enviou, uma rotina que você criou ou um trabalho iniciado a partir delas. Nas execuções de qualquer outra pessoa, o bot passa para o próximo modelo, ou a execução falha com uma mensagem dizendo que o plano não é dela.
- **Limites do plano.** Quando você atinge o limite do seu plano, a execução para. Para continuar com o próximo modelo do bot (o que pode custar dinheiro), ative **Usar o próximo modelo do bot no limite do meu plano** no menu da chave. O chat mostra “Mudou para o próximo modelo” quando isso acontece.
- **Custo.** O uso do plano fica registrado em Uso a US$ 0.
- **Status.** A chave mostra **Conectado**, **Uso do plano desativado** (você entrou, mas não permitiu o uso do plano) ou **Entrar novamente** (o login parou de funcionar; use **Reconectar** no app para computador).
- **Gerenciar uso** abre as configurações do ChatGPT. **Remover** também revoga o login.
- O plano não oferece embeddings. Sem uma chave de API da OpenAI (ou uma chave compatível com OpenAI com um modelo de embeddings definido pela API), a pesquisa em memória e conhecimento usa só correspondência de texto completo, a menos que o servidor tenha uma chave compartilhada da OpenRouter.

Servidores auto-hospedados oferecem login com o ChatGPT por padrão; servidores com cobrança ativada, não. O administrador do servidor controla isso com `CHATGPT_SIGN_IN` (veja [Configuração](/self-hosting/configuration)).

## Escolher um modelo

Em um servidor auto-hospedado, o campo **Modelo** abre **Escolher modelo**, uma lista pesquisável dos modelos que a chave selecionada pode usar. O Casama Cloud não mostra campos de modelo.

- Os modelos **Recomendados** vêm primeiro, depois **Todos os modelos**.
- A lista vem ao vivo do provedor: o catálogo da OpenRouter; as listas de modelos da OpenAI, xAI, Anthropic e Google; ou `<base URL>/models` em um servidor compatível com OpenAI. Modelos de embeddings, imagem, áudio e lote ficam de fora. As listas ficam em cache por 10 minutos.
- Se não for possível acessar o provedor, você vê “Mostrando modelos sugeridos” com o motivo.
- Você sempre pode digitar qualquer id de modelo e escolher **Usar “…”**.

Para mudar o modelo de um bot depois, abra o perfil dele, mude **Chave de modelo** ou **Modelo** e selecione **Salvar alterações**.

### O modelo padrão

Onde quer que o Casama sugira um modelo, ele usa:

| Chave | Modelo padrão | Id do modelo |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Os outros provedores não têm padrão, então você escolhe um modelo. O Casama nunca substitui um modelo que você escolheu. Um administrador do servidor pode mudar as sugestões com `DEFAULT_MODEL_OPENROUTER` e `DEFAULT_MODEL_OPENAI`.

Esses padrões integrados rodam com esforço de raciocínio **médio**, a menos que o bot defina outro. Pela API, cada escolha de modelo aceita um `reasoning_effort` opcional: `none`, `low`, `medium`, `high`, `xhigh` ou `max`.

### Modelos reserva e baratos

Cada bot tem um modelo principal, até cinco modelos reserva em ordem e um modelo barato opcional.

- **Os modelos reserva** assumem quando uma chamada de modelo falha com um erro que vale a pena tentar de novo (limites de taxa, erros do provedor ou nenhuma resposta em 60 segundos) antes de qualquer resposta começar.
- **O modelo barato** cuida das etapas internas: extração de memórias, resumos e títulos de conversas. Sem ele, o Casama usa o modelo pequeno do mesmo provedor, com o modelo principal como reserva: DeepSeek V4.1 Flash 1017 na OpenRouter, GPT-6 Luna na OpenAI, Claude Haiku 5.5 na Anthropic e Gemini 3.5 Flash-Lite no Google. Os outros provedores usam o modelo principal.

Defina os modelos reserva e o modelo barato com `casama bot create` ou pela API (`model_policy`).

## Personas e bots iniciais

Uma persona preenche o nome, o mascote e as instruções de um bot com um toque. Você pode editar tudo antes e depois de criar o bot. Algumas personas também trazem habilidades ou rotinas.

1. Na janela **Novo bot**, toque em uma opção rápida em **Persona**, ou em **Ver tudo**.
2. Em **Escolha uma persona**, pesquise ou navegue por grupo, e selecione **Prévia** para ler as **Instruções** de uma persona e o que **Experimente perguntar**.
3. Selecione **Usar …**.

Para trocar as instruções de um bot existente, abra o perfil dele e selecione **Carregar uma persona**. Só as instruções mudam; habilidades e rotinas continuam como estão.

| Grupo | Personas |
| --- | --- |
| Trabalho | Assistente pessoal (Casama), Assistente, Briefing (rotina de resumo da manhã), Suporte, Vendas, Produto, Ops (rotina de verificação de saúde a cada hora), Triagem de e-mail (rotina de e-mail nas manhãs de dias úteis), Prospecção ativa, Triagem de recrutamento, Coordenador |
| Pesquisa | Pesquisador (habilidade de relatório de pesquisa), Analista, Tutor |
| Desenvolvimento | Programador (habilidade de alteração de código), QA, Designer, Triagem de bugs |
| Criar | Redator, Marketing, Social (rotina de plano de conteúdo semanal), Tradutor |
| Vida | Viagem, Orçamento, Coach, Chef, Conciliador de despesas |

**Assistente pessoal** vem primeiro em todo lugar: é o próprio Casama, o assistente completo para e-mail e agenda, pesquisa, tarefas do dia a dia, planos e coisas para criar, e o bot que ele cria se chama Casama. Cada uma das outras personas preenche um nome de pessoa próprio, como Anna para Assistente ou Rome para Viagem, e nenhuma das personas do Casama repete um nome.

O Coordenador planeja trabalhos maiores, divide-os em tickets e os passa para outros bots. Veja [Bots trabalhando juntos](/guide/bots-together).

Mais personas vêm da [galeria aberta](https://gallery.casama.ai/#bot), como Parceiro de estudos e Organizador da casa, e mostram **Por** e o nome de quem as criou. As novas aparecem sem precisar atualizar o app. Qualquer pessoa pode propor uma por pull request em [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery); uma persona da galeria pergunta antes de agir, pelo menos antes de ações arriscadas.

## Seu primeiro bot

Quando você entra pela primeira vez e ainda não participa de nenhum espaço de trabalho, o Casama primeiro pergunta **Como os bots devem chamar você?** Depois cria um espaço de trabalho com o seu nome (“Espaço de &lt;seu nome&gt;”) e um bot privado chamado Casama, e abre o chat dele. Ele começa com as instruções da persona **Assistente pessoal**, que você pode editar como as de qualquer bot. Quem entra por convite pula essa etapa. Para criar ou entrar em um espaço de trabalho e adicionar uma chave passo a passo, escolha **Configurar manualmente** enquanto o espaço está sendo criado.

O chat abre vazio, do mesmo jeito que o de um bot novo: “Diga oi para o Casama.”, blocos para **Conecte seus apps** e alguns pedidos iniciais em que você pode tocar. Esse chat é a conversa [Geral](/guide/chat) do seu bot, onde os resumos e as sugestões dele também chegam.

- No Casama Cloud, o bot já tem um modelo. Em um servidor auto-hospedado, ele usa a primeira chave que tiver um modelo padrão. Se ainda não houver chave, adicione uma antes em **Configurações** → **Chaves de modelo**; caso contrário, sua primeira mensagem falha com um botão **Adicionar chave de modelo**.
- O primeiro bot começa com os [avisos](/guide/routines#check-ins) ativados, para poder chamar você quando algo precisar da sua atenção.
- Faça a [entrevista de configuração](#the-setup-interview) quando quiser, para que o bot proponha as próprias instruções, rotinas e conexões.

## A entrevista de configuração

A entrevista de configuração são algumas perguntas rápidas, depois das quais o bot propõe as próprias instruções, rotinas e as contas a conectar. Um bot novo já abre direto em um chat vazio, então você pode simplesmente começar a digitar; faça a entrevista quando quiser.

1. Abra o perfil do bot e selecione **Executar configuração novamente** (em **Avançado**).
2. Responda de três a seis perguntas em cartões interativos: o trabalho, como você gosta que as coisas sejam escritas, as ferramentas e contas que ele deve usar e algum horário.
3. Revise a proposta no cartão de aprovação: novas instruções, até cinco memórias, até cinco rotinas (agendadas no seu fuso horário) e as conexões a adicionar.
4. Aprove. O bot não pode entrar em contas por você, então ele diz quais você deve conectar.

Você pode fazer a entrevista quantas vezes quiser. Bots criados por outros bots também começam com a configuração pendente.

::: tip
A proposta é de alto risco, então espera por você em **Perguntar antes de agir** e **Perguntar em ações arriscadas**. Um bot em **Agir por conta própria** aplica sem perguntar.
:::

## Perfil do bot

Abra o chat de um bot e toque no nome dele, ou selecione **Mais** (o botão **…**) e depois **Perfil do bot**. Mude o nome, o ícone, as instruções, o modelo (só em servidores auto-hospedados) ou a autonomia, e selecione **Salvar alterações**.

### Dar uma imagem ao seu bot

Um bot pode usar qualquer imagem: uma foto, o logo da sua equipe, um personagem que você desenhou ou um que o Casama desenha para ele.

1. No perfil do bot, toque na imagem grande no topo (ela tem um ícone de câmera), ou toque em **Imagem**, a primeira opção em **Ícone**.
2. Escolha **Tirar foto** (celulares), **Escolher foto**, **Colar imagem** (quando houver uma na área de transferência) ou **Criar uma com IA**.
3. Mova e ajuste o tamanho da imagem sob a moldura. Arraste para mover; faça pinça, role ou use o controle deslizante para dar zoom; toque duas vezes para ampliar um ponto. **Girar** e **Espelhar** ficam na barra de ferramentas, e **Redefinir** volta ao início. As pequenas prévias mostram como ela fica na barra lateral, no tema claro e no escuro, enquanto você a move.
4. Selecione **Concluído**. A nova imagem aparece na hora; **Desfazer** na mensagem traz a antiga de volta.

Outros jeitos:

- **Arraste uma imagem** da sua área de trabalho para a imagem do bot (Mac, Windows, Linux, o app web e iPad).
- **Colar**: toque na imagem do bot e pressione Cmd+V (Ctrl+V no Windows e no Linux).
- **De um chat ou da Biblioteca**: abra uma imagem e selecione **Usar como imagem de Ada** (ou **Usar como imagem de um bot** para escolher o bot).
- **Peça ao bot**: “use esta imagem como sua imagem”, com uma imagem no chat, ou “desenhe uma nova imagem para você”. Ele só pode fazer isso para alguém que o gerencia, e “desfazer” volta atrás.

A janela também lista as imagens **Recentes** do bot (um toque volta para uma delas), **Recortar novamente** (abre a imagem como era antes do recorte, onde você deixou a moldura) e **Remover imagem**, que volta para o mascote que ele tinha antes, ou para as iniciais.

Imagens com partes transparentes, como logos, podem ficar menores dentro da moldura. Em **Plano de fundo**, escolha **Nenhum** (sem fundo, como um mascote), a cor do próprio bot, **Branco** ou **Preto**.

**Criar uma com IA** oferece estilos como **Casama Cloud** (um novo mascote de nuvem), **3D suave**, **Aquarela**, **Ícone plano**, **Pixel Art**, **Traço** e **Foto**. Descreva o que ela mostra, ou deixe vazio e o Casama deduz a partir do nome e das instruções do bot. Cada toque desenha duas; cada uma custa os mesmos créditos de imagem que qualquer imagem que o Casama cria, depois da mesma verificação de segurança.

As cores do bot (no chat, nas chamadas, nos widgets) vêm da imagem dele. A imagem de um bot fica no espaço de trabalho dele: um modelo, pacote ou card A2A do bot usa o mascote que ele tinha antes. Até 20 imagens novas por dia por bot.

Os blocos no topo abrem **Computador**, **Memória**, **Rotinas**, **Apps** (quais integrações do espaço de trabalho ele pode usar) e **Biblioteca** (tudo o que ele criou; veja [Biblioteca](/guide/library)) do bot. Abaixo deles:

| Linha | O que faz |
| --- | --- |
| **Pasta** | Agrupa bots na barra lateral. |
| **Compartilhamento** | Quem pode conversar com ele, editá-lo ou gerenciá-lo. Veja [Modelos, compartilhamento e importação](/guide/sharing). |
| **Computador** | Qual computador o bot usa. **Automático** significa o computador privado dele, se tiver um; caso contrário, o computador da equipe. |
| **Voz** | A voz de leitura em voz alta e as ferramentas que ele tem nas chamadas. Veja [Voz e chamadas](/guide/voice). |
| **Conhecimento** | Documentos que ele pode pesquisar e citar. Veja [Memória e conhecimento](/guide/memory). |
| **Avisos**, **Notificações deste bot** | O resumo da manhã e as sugestões dele, e o horário silencioso dele. |

Em **Avançado**:

| Linha | O que faz |
| --- | --- |
| **Regras de ação**, **Monitoramentos** | O que ele pode fazer sem perguntar e o que ele fica de olho. |
| **Plugins** | Habilidades e ferramentas de pacotes de plugins. Veja [Plugins](/develop/plugins). |
| **Apps de chat**, **Bots vinculados**, **Publicar como agente A2A** | Apps de chat de fora, bots de contatos de confiança e agentes de fora. |
| **Compartilhar como modelo** | Um arquivo ou link com as instruções, habilidades e rotinas dele. |
| **Atividade** | Cada execução, passo a passo. |
| **Replays** | Etapas gravadas que ele executa sem pensar. Veja [Ensinar mostrando](/guide/teach#replays). |
| **Histórico de configurações** | Cada mudança nas configurações dele e quem a fez, com **Restaurar estas configurações**. |
| **Executar configuração novamente** | Começa uma nova entrevista de configuração. |

No final:

| Linha | O que faz |
| --- | --- |
| **Excluir todos os chats** | Exclui todos os chats com o bot que você pode excluir. Chats em grupo e chats em que ele está trabalhando ficam, assim como as memórias, os registros de uso e o que ele criou. Veja [Excluir um chat](/guide/chat#delete-a-chat). |
| **Arquivar bot** | Tira o bot da barra lateral e faz ele parar de rodar. Os chats e o histórico ficam guardados; traga-o de volta em **Adicionar** → **Bots arquivados**. |

## Orçamentos e limites de execução

Cada execução é verificada contra os limites quando começa e de novo antes de cada etapa do modelo. Uma execução que atinge um limite para, falha com uma mensagem clara e mantém tudo o que fez até ali.

| Limite | Padrão | Código de erro |
| --- | --- | --- |
| Custo de uma execução | $1 | `budget_exceeded` |
| Custo de um bot por dia (UTC) | $10 | `daily_budget_exceeded` |
| Cota mensal de custo do espaço de trabalho | Nenhuma | `quota_exceeded` |
| Etapas do modelo em uma execução | Conforme o plano (Grátis 40, Plus 60, Pro 100, Max 150; 100 em servidores auto-hospedados) | `max_steps_exceeded` |
| Tempo de uma execução | 30 minutos | `wall_time_exceeded` |
| Nenhum modelo definido | | `no_model_configured` |

Nos planos hospedados, uma execução também pode parar com `out_of_credits` ou `computer_hours_exceeded`. Veja cotas e gastos em [Uso, orçamentos e planos](/guide/usage).

Quando uma execução de chat fica sem etapas ou sem tempo, o bot não fica em silêncio: ele responde mais uma vez, sem ferramentas, com o que conseguiu fazer, o que o travou e o que ele sugere.

O tempo esperando por você (uma aprovação, um segredo ou o controle da tela) não conta para os 30 minutos. Como a verificação acontece entre as etapas, uma etapa pode levar uma execução um pouco além do limite. O custo de hoje de um bot aparece no cartão dele na lista de bots.

## Como os bots carregam ferramentas

Um bot com muitas integrações pode ter centenas de ferramentas. Enviar todas as definições em cada chamada gasta tokens, então, quando um bot tem mais de 30 ferramentas disponíveis, ele começa com as ferramentas principais (memória, habilidades, tarefas, notificações, cartões e configuração) mais um índice de uma linha dos outros grupos de ferramentas. Ele carrega um grupo quando precisa e o mantém pelo resto da execução.

Você pode ver isso como uma etapa no chat. Nada mais muda: o bot ainda pode usar qualquer ferramenta permitida. Administradores do servidor podem mudar o limite com `LAZY_TOOLS_THRESHOLD` (`0` desativa).

## Bots que mudam a própria configuração

Peça uma nova habilidade a um bot e muitas vezes ele mesmo consegue configurá-la. Qualquer coisa que amplie o alcance dele sempre mostra antes um cartão de aprovação, sejam quais forem a autonomia ou as regras. Qualquer coisa que só o deixe mais cauteloso ou mais quieto acontece na hora.

| Um bot pode | Como ele pede |
| --- | --- |
| Adicionar um servidor MCP para si mesmo: um remoto pelo endereço https, ou um que roda no próprio computador com um comando como `npx -y some-mcp-server` | Sempre pergunta |
| Oferecer um app que não vem integrado, pelo servidor MCP dele (ele pode procurar um no registro público de MCP) | Mostra um cartão com **Conectar**. Você entra ou cola uma chave ali. Veja [Apps que não estão no catálogo](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Começar a usar uma das conexões do espaço de trabalho, opcionalmente só algumas das ferramentas dela | Sempre pergunta |
| Sugerir um plugin | Mostra um cartão que abre a tela de instalação do plugin, onde você o revisa e digita as chaves necessárias |
| Sugerir um novo visual para o app (um tema, cores, fontes, claro ou escuro) | Mostra um cartão. **Aplicar** muda o visual só naquele aparelho, com **Desfazer** |
| Adicionar uma regra de ação para si mesmo | **Perguntar antes** e **Passar para mim** valem na hora. Regras **Prosseguir** sempre perguntam, e ele nunca pode liberar pagamentos ou logins |
| Adicionar um site ou repositório do GitHub ao conhecimento dele | Como qualquer outra ação de risco médio |
| Parar de notificar você, ou definir o próprio horário silencioso | Ficar mais quieto vale na hora. Voltar ao seu horário de sempre pede confirmação |
| Remover um servidor que adicionou, parar de usar uma conexão, remover o próprio conhecimento | Nunca pergunta |

A chave de um servidor entra como `{{secret:NAME}}`, vinda de **Configurações** → **Avançado** → **Segredos**. Se o segredo ainda não existir, o bot pede a você no chat primeiro, e ele precisa estar liberado para o host do servidor. As novas ferramentas chegam a partir da próxima mensagem do bot.

Os bots não podem mudar a cobrança, os membros, as chaves de criptografia, os segredos, o compartilhamento, nem a própria autonomia ou orçamento.

## Limites

- Um bot guarda a própria cópia de uma chave que ele passa a um servidor. Se você mudar o segredo depois, remova o servidor e deixe o bot adicioná-lo de novo.
- Um servidor que um bot roda no próprio computador aceita só configurações simples, não segredos. Para um que precise de uma chave, use um plugin.
- O app não tem campos para orçamentos, modelos reserva, o modelo barato ou o esforço de raciocínio. Defina isso com `casama bot create` ao criar o bot, ou pela API. Um bot também pode mudar o orçamento de outro bot com a ferramenta `bots.update`, mas nunca acima do próprio.
- O login com o ChatGPT só funciona pelo app para computador ou pela CLI. O Casama hospedado precisa da aprovação da OpenAI antes de poder oferecê-lo.

## Veja também

- [Conversar com um bot](/guide/chat)
- [Autonomia e aprovações](/guide/autonomy)
- [Uso, orçamentos e planos](/guide/usage)
- [Modelos, compartilhamento e importação](/guide/sharing)
- [CLI](/develop/cli)
