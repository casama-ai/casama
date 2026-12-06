# Limites

Todos os limites, tempos máximos, orçamentos e tetos padrão do Casama, o que acontece quando uma execução ou chamada chega a eles e se você pode mudá-los. Para o que acontece quando uma execução em segundo plano ou de chat termina em um limite, veja [Quando uma execução chega a um limite](/guide/usage#when-a-run-hits-a-limit); para chamadas ao vivo, veja [Quando uma chamada ao vivo termina por um limite](#when-a-live-call-ends-for-a-limit).

## Execuções, avisos e orçamentos

| Limite | Padrão | Quando é atingido | Dá para mudar? | Detalhes |
| --- | --- | --- | --- | --- |
| Etapas por execução | Por plano: Grátis 40, Plus 60, Pro 100, Max 150; 100 quando auto-hospedado | O bot diz até onde chegou, e a execução termina com `max_steps_exceeded`; toque em **Continuar** para seguir | Com o seu plano | [Uso](/guide/usage#other-limits-on-every-run) |
| Etapas por aviso (resumos e verificações) | 8 (mais 8.000 caracteres por leitura de app) | O aviso termina com `max_steps_exceeded`; resultados longos de apps são cortados | Não (fixo) | [Rotinas](/guide/routines#check-ins) |
| Tempo por execução | 30 minutos | A execução termina com `wall_time_exceeded` | Não (fixo) | [Uso](/guide/usage#other-limits-on-every-run) |
| Orçamento por execução do bot | $1 | A execução termina com `budget_exceeded` | Sim (CLI, API ou um bot que gerencia bots) | [Uso](/guide/usage#bot-budgets) |
| Orçamento diário do bot | US$ 10 (dia em UTC) | As execuções ativas param e novas execuções são recusadas (`daily_budget_exceeded`) até a meia-noite UTC | Sim (CLI, API ou um bot que gerencia bots) | [Uso](/guide/usage#bot-budgets) |
| Chamadas pagas de apps por execução (conta do Composio do servidor) | 40 chamadas | As chamadas seguintes param e o bot pergunta antes de continuar; sua próxima mensagem ganha uma nova cota. Trabalhos em massa usam ferramentas em lote | Não (fixo) | [Conexões](/guide/connections#composio-and-pipedream) |
| Orçamento e tempo dos subagentes | 20% do orçamento restante do bot principal (mínimo de US$ 0,01); 10 min por padrão (até 1 h) | O subagente para e devolve o status ao bot principal | O bot principal pode pedir menos orçamento ou definir o tempo até 1 h | [Bots juntos](/guide/bots-together#subagents) |
| Subagentes em paralelo | Até 5 ao mesmo tempo (dividindo 40% do orçamento restante) | O bot espera o lote terminar antes de começar outros | Não (fixo) | [Bots juntos](/guide/bots-together#subagents) |
| Profundidade de delegação entre bots | 3 níveis | Delegações mais profundas ou ciclos de volta para um bot que já está na cadeia são recusados | Não (fixo) | [Bots juntos](/guide/bots-together#hand-a-task-to-another-bot) |
| Proteção contra loops | A 3ª etapa idêntica seguida que altera algo é bloqueada; 5 etapas com falha seguidas encerram a execução | A execução para com `stuck_looping`, diz o que conseguiu fazer e oferece Continuar | Não (fixo) | [Autonomia](/guide/autonomy#the-loop-guard) |
| Aprovação pendente ou controle da tela | 24 horas | O pedido expira e conta como recusado ou dispensado | Não (fixo) | [Autonomia](/guide/autonomy#approvals) |
| Espera de app de IA conectado (`ask_bot`) e de agente A2A externo | 10 minutos | Quem chamou recebe `waiting_approval` ou um status de tempo esgotado | Não (fixo) | [MCP](/guide/mcp), [Bots juntos](/guide/bots-together) |
| Execuções simultâneas por espaço de trabalho | 5 execuções ativas (20 por worker) | As execuções extras esperam na fila até uma vaga liberar | Auto-hospedado: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Configuração](/self-hosting/configuration#models-and-ai-gateway) |

## Ferramentas, agentes de código e computadores

| Limite | Padrão | Quando é atingido | Dá para mudar? | Detalhes |
| --- | --- | --- | --- | --- |
| Tempo máximo de comando de shell | 10 minutos (o bot pode pedir até 1 hora) | O comando é interrompido e devolve um erro de tempo esgotado para a execução | O bot pode passar até 3.600 s por comando | [Computadores](/guide/computers#limits) |
| Tempo máximo de ação do navegador | 90 segundos | A etapa falha com um erro do navegador | Não (fixo) | [Computadores](/guide/computers#the-browser-and-sign-ins) |
| Espera pelo navegador entre chats | 90 segundos | O segundo chat ou bot segue sem o navegador ou avisa que está esperando | Não (fixo) | [Computadores](/guide/computers#the-browser-and-sign-ins) |
| Tempo máximo de ação na área de trabalho | 60 segundos | A etapa falha com um erro da área de trabalho | Não (fixo) | [Computadores](/guide/computers#limits) |
| Execução de agente de código | 30 min em um computador; 60 min na nuvem | O processo do agente ou a tarefa na nuvem é interrompido | O bot ou um agente personalizado pode definir de 1 a 120 min | [Agentes de código](/guide/coding-agents#options-the-bot-can-set) |
| Comandos auxiliares das ferramentas de código (install, git diff) | 2 minutos | A etapa auxiliar falha com um erro de tempo esgotado | Não (fixo) | [Agentes de código](/guide/coding-agents#limits) |
| Repouso do computador ocioso | 5 minutos sem uso | A pasta pessoal é salva e o computador para | Sim, por computador: 5, 15, 30 ou 60 min | [Computadores](/guide/computers#sleep-and-wake) |
| Pausa automática da visualização ao vivo | 5 minutos sem interação nem trabalho do bot | Pergunta **Ainda assistindo?** e depois pausa a transmissão para o computador poder hibernar | Não (fixo) | [Computadores](/guide/computers#live-view) |
| Devolução do controle na visualização ao vivo | 15 minutos sem interação | O controle volta para o bot automaticamente | Não (fixo) | [Computadores](/guide/computers#take-control-and-hand-back) |
| Reconexão da visualização ao vivo | ~45 segundos | Passa a usar capturas de tela, com **Tente novamente** | Não (fixo) | [Computadores](/guide/computers#live-view) |
| Pontos de restauração | Automáticos a cada 10 min; mantém os últimos 20 ou 7 dias | Exclusões rápidas pulam pontos automáticos extras; os pontos mais antigos são excluídos | O bot ou uma pessoa pode salvar um ponto de restauração manual a qualquer momento | [Computadores](/guide/computers#restore-points) |
| Zip de Baixar todos os arquivos | 1 GB (`~/workspace`) | Pastas maiores não podem ser compactadas em um único download | Não (fixo) | [Computadores](/guide/computers#manage-a-computer) |
| Tempo máximo de comando ou pergunta do app local | 10 minutos esperando a sua resposta | A pergunta expira e é tratada como recusada | Não (fixo) | [Seu próprio computador](/guide/companion) |

## Voz, chamadas ao vivo e toques de bots

Os proprietários de servidores auto-hospedados podem mudar os limites de chamadas e toques em **Console de administração → Serviços → Limites de chamadas** (ou `GET`/`PUT /v1/admin/call-limits`).

| Limite | Padrão | Quando é atingido | Dá para mudar? | Detalhes |
| --- | --- | --- | --- | --- |
| Desligamento por silêncio | 60 segundos sem fala | O app desliga (pausado enquanto uma tarefa roda ou a chamada está em espera) | Console de administração: `silence_seconds` (20–900 s) | [Voz](/guide/voice#the-call-screen) |
| Chamada ao vivo mais longa | 60 minutos | O bot avisa antes do fim, se despede e a chamada é encerrada | Console de administração: `max_call_minutes` (5–240 min) | [Voz](/guide/voice#the-call-screen) |
| Aviso antes do limite | ~60 segundos antes do limite de duração ou de gasto | O bot avisa em uma frase curta antes de encerrar | Console de administração: `warning_seconds` (15–300 s, no máximo metade da duração da chamada) | [Voz](/guide/voice#the-call-screen) |
| Limpeza de chamadas abandonadas | 60 segundos sem sinal de vida do app | O servidor encerra a chamada e fecha a cobrança (`heartbeat_seconds` 15 s, 5–60 s) | Console de administração: `abandoned_seconds` (60–900 s) | [Voz](/guide/voice#the-call-screen) |
| Chamadas ao vivo cobradas simultâneas por espaço de trabalho | 3 chamadas abertas | A nova chamada é recusada com `429 too_many_calls` | Não (fixo) | [Voz](/guide/voice) |
| Reserva para iniciar chamada ao vivo (Casama Cloud) | Pelo menos 2 minutos de créditos | A chamada é recusada (`out_of_credits`) antes de conectar | Adicione créditos ou faça upgrade do plano | [Voz](/guide/voice) |
| Tempo máximo de toque do bot | 45 segundos | Para de tocar e envia uma notificação de chamada perdida | Não (fixo) | [Voz](/guide/voice#when-a-bot-calls-you) |
| Limite diário de toques dos bots | 3 toques por dia somando todos os bots | Para de tocar, envia uma notificação e diz ao bot o motivo. Toques que não chegaram a nenhum aparelho não contam | Console de administração: `ring_daily_cap` (0–20; `0` desativa os toques) | [Voz](/guide/voice#when-a-bot-calls-you) |
| Intervalo entre toques por bot | 30 minutos entre toques | O mesmo bot espera antes de tocar de novo; em vez disso, envia uma notificação. Toques que não chegaram a nenhum aparelho não contam | Console de administração: `ring_cooldown_minutes` (0–1440 min) | [Voz](/guide/voice#when-a-bot-calls-you) |
| Passagem de ferramenta durante a voz | ~12 segundos | Ferramentas mais demoradas passam para o chat, e o bot avisa quando estiver pronto | Não (fixo) | [Voz](/guide/voice#the-call-screen) |
| Contexto e persona da chamada | Primeiros 1.500 caracteres das instruções; até 20 turnos anteriores (~600 tokens); janela móvel ao vivo de ~5 min | Os turnos ao vivo mais antigos são cortados (8.000 → 3.000 tokens); tudo continua salvo no chat | Auto-hospedado: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Voz](/guide/voice#the-call-screen), [Configuração](/self-hosting/configuration#advanced-settings) |
| Trecho de leitura em voz alta | 4.000 caracteres | Respostas mais longas são lidas até o limite | Não (fixo) | [Voz](/guide/voice) |

## Quando uma chamada ao vivo termina por um limite

Diferente das execuções de chat e de rotinas (que terminam na hora com um código de execução com falha, em [Quando uma execução chega a um limite](/guide/usage#when-a-run-hits-a-limit)), uma chamada ao vivo tenta encerrar de forma limpa, para você não ser cortado no meio de uma frase.

### Antes de uma chamada começar

No Casama Cloud (ou em qualquer servidor que aplique cobrança ou cotas), iniciar uma chamada verifica a margem disponível antes de abrir a sessão. Se um limite já foi atingido, a chamada não começa:

- **Sem créditos** (`out_of_credits`): o espaço de trabalho tem menos de 2 minutos de reserva para chamadas; o app abre a tela de créditos ou de planos.
- **Limite diário do plano** (`cloud_daily_cap`): o espaço de trabalho do Casama Cloud atingiu o teto diário de gasto com modelos e voz (zera à meia-noite UTC).
- **Cota mensal do espaço de trabalho** (`quota_exceeded`): o espaço de trabalho auto-hospedado atingiu o limite de gasto mensal.
- **Orçamento diário do bot** (`daily_budget_exceeded`): o bot atingiu o orçamento diário do dia em UTC.
- **Chamadas abertas demais** (`too_many_calls`): já há 3 chamadas cobradas ativas no espaço de trabalho.

### Durante a chamada

Nas chamadas retransmitidas (Casama Cloud, ou auto-hospedado com `LIVE_CALL_RELAY=on`), o servidor verifica o tempo restante e a margem a cada 20 segundos:

1. **Aviso (~60 segundos restantes):** o bot recebe uma instrução para avisar você, em uma frase curta, que a chamada está perto do limite.
2. **Despedida e encerramento limpo:** quando o limite é atingido (ou restam menos de 20 segundos de margem), o bot se despede em 1 ou 2 frases curtas, explica o motivo e diz que o que já começou continua no chat. Quando a reprodução termina (no máximo 30 segundos), o servidor encerra a chamada de forma limpa (o app não se reconecta automaticamente), fecha o uso e publica o cartão de resumo da chamada no chat.

| Motivo do fim (`end_reason`) | Por que a chamada terminou |
| --- | --- |
| `max_length` | Atingiu o limite de chamada mais longa (60 minutos por padrão) |
| `credits` | O espaço de trabalho ficou sem créditos |
| `daily_cap` | O plano do Casama Cloud atingiu o limite diário de gasto (zera à meia-noite UTC) |
| `quota` | O espaço de trabalho atingiu a cota mensal de gasto |
| `bot_budget` | O bot atingiu o orçamento diário (zera à meia-noite UTC) |
| `silent` | Chamada desligada por silêncio (60 s sem fala nem tarefas rodando) ou limpeza de chamada abandonada (60 s sem sinal de vida do app) |
| `hung_up` | Você (ou outra chamada que a substituiu) encerrou a chamada |

Nas chamadas conectadas direto ao Gemini com a sua própria chave do Google AI (`LIVE_CALL_RELAY=off`), o servidor não está no caminho do áudio, então o próprio app aplica o desligamento por silêncio e o encerramento da chamada mais longa, e a limpeza de chamadas abandonadas do servidor cuida dos apps que caíram.

## Notificações, espaços de trabalho e planos do Casama Cloud

| Limite | Padrão | Quando é atingido | Dá para mudar? | Detalhes |
| --- | --- | --- | --- | --- |
| Notificações proativas não urgentes | 5 por bot por dia (no fuso horário do usuário; sem contar o resumo) | As notificações extras de urgência normal esperam na sua Caixa de entrada até o próximo resumo da manhã | Não (notificações urgentes e respostas não contam) | [Atenção](/guide/attention#attention-rules-when-youre-busy) |
| Horário silencioso | Das 22:00 às 07:00 | Notificações não urgentes e avisos agendados esperam o fim do horário de silêncio | Sim, nas Configurações ou por bot | [Atenção](/guide/attention#set-quiet-hours) |
| Parcela dos avisos no limite diário (Casama Cloud) | 40% somando todos os avisos | Os avisos param pelo resto do dia para que os seus próprios chats mantenham margem | Não (fixo) | [Rotinas](/guide/routines#check-ins) |
| Códigos e links de convite do espaço de trabalho | Código: 48 horas; convite por e-mail: 7 dias; link personalizado: 1, 7 ou 30 dias ou nunca (1, 5, 25 ou usos ilimitados) | Convites vencidos são rejeitados; tentativas com convite errado bloqueiam após 10 tentativas em 10 minutos | Os administradores escolhem a validade e os usos nos links personalizados | [Espaços de trabalho](/guide/workspaces#invite-people) |
| Espaços de trabalho do Casama Cloud por pessoa | Até 5 espaços de trabalho próprios | Criar outro espaço de trabalho fica bloqueado | Não (fixo) | [Uso](/guide/usage#plans) |
| Recompensas por convidar amigos | Até 20 amigos recompensados (US$ 2 em créditos cada); o código precisa ser inserido em até 7 dias após o cadastro | Convites extras não rendem créditos | Não (fixo) | [Uso](/guide/usage#invite-friends) |
| Cotas de espaços de trabalho auto-hospedados | Ilimitado, a menos que seja definido | Bloqueia novos bots ou execuções além do gasto mensal (`quota_exceeded`) | Console de administração → **Espaços de trabalho** → **Editar cotas** | [Uso](/guide/usage#workspace-quotas) |
| Endereços de e-mail dos bots | Grátis 1, Plus 2, Pro 5, Max 15 por espaço de trabalho; registros por ano: esse número mais 3 | Registrar outro fica bloqueado | Faça upgrade ou libere um | [O endereço de e-mail de um bot](/guide/bot-email) |
| E-mails enviados pelo bot | Grátis 20, Plus 50, Pro 150, Max 300 por dia; para pessoas novas, nenhum no Grátis, depois 10, 30 e 100 | O envio para pelo resto do dia. Excluir e-mails enviados não zera a contagem | Não (fixo) | [O endereço de e-mail de um bot](/guide/bot-email#writing-to-new-people) |
| Tamanho da caixa de e-mail do bot | Grátis 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB por endereço, contando o original de cada e-mail e os arquivos dele | Um aviso aos 90%; quando cheia, novos e-mails são recusados com “mailbox full” | Exclua e-mails antigos ou faça upgrade | [O endereço de e-mail de um bot](/guide/bot-email#limits) |
| E-mails de desconhecidos guardados | 30 dias | Excluídos automaticamente | Não (fixo) | [O endereço de e-mail de um bot](/guide/bot-email) |
| O original de um e-mail (`.eml`) | 30 dias | Excluído automaticamente; o texto e os arquivos ficam | Não (fixo) | [O endereço de e-mail de um bot](/guide/bot-email#storage-and-deleting-mail) |

### Limites dos planos do Casama Cloud

| Plano | Bots | Computadores (rodando ao mesmo tempo) | Horas de computador / mês | Limite diário de modelos e voz | Pessoas | Armazenamento da Biblioteca | Servidores do Casama Link |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Grátis** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Ilimitado | 5 (2) | 100 | $10 | 3 (+extras pagos) | 50 GB | 3 |
| **Max** | Ilimitado | 10 (2) | 300 | $25 | 10 (+extras pagos) | 200 GB | 10 |

Veja em [Planos e créditos do Casama Cloud](/guide/usage#casama-cloud-plans-and-credits) as regras completas dos planos, as cotas do teste e os limites de frequência dos avisos.

## Veja também

- [Uso, orçamentos e planos](/guide/usage)
- [Voz e chamadas](/guide/voice)
- [Computadores](/guide/computers)
- [Agentes de código](/guide/coding-agents)
- [Rotinas e gatilhos](/guide/routines)
- [Autonomia e aprovações](/guide/autonomy)
- [Configuração da auto-hospedagem](/self-hosting/configuration)
