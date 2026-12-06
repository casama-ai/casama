# Uso, orçamentos e planos

O Casama acompanha o que cada bot gasta com modelos, computadores na nuvem e outros serviços medidos. Use esta página para ver para onde vai o dinheiro, limitar quanto um bot pode gastar e entender os planos e créditos do Casama Cloud. Se você hospeda o próprio servidor, não há planos do Casama Cloud nem telas de pagamento: você paga diretamente seus provedores e define seus próprios limites.

## Ver uso e custo

1. Abra **Configurações**. A linha **Uso** mostra o gasto com modelos neste mês.
2. Toque em **Uso**.
3. Escolha um período: **Hoje**, **Esta semana**, **Este mês** ou **Este ano**.

Os números são buscados toda vez que você abre **Uso**. Para buscá-los de novo com a tela aberta, toque no botão de atualizar no topo ou puxe para baixo.

No Casama Cloud, um medidor de créditos fica no topo (veja [Créditos](#credits)). A tela mostra:

| Seção | O que mostra |
| --- | --- |
| **Gasto**, **Execuções** | Totais do período, em dólares |
| **Gasto por dia** | Gasto por dia (por mês quando você escolhe **Este ano**) |
| **Por bot** | Gasto por bot. **Sem vínculo com um bot** cobre o uso que não tem bot. |
| **Por modelo** | Gasto por modelo. **Computadores e outros** cobre o uso que não é de modelos. |
| **Por origem** | Gasto e execuções conforme a origem do trabalho: **Chats**, **Apps de chat**, **Rotinas**, **API e outros agentes** ou **Outro** (uso sem vínculo com uma execução) |
| **Por pessoa** | Só para administradores do espaço de trabalho: gasto e execuções por quem iniciou o trabalho. **Automático** é o trabalho que ninguém iniciou diretamente. |
| **Tudo medido** | Cada tipo medido, como **Modelos de IA** (entrada e saída juntas), **Tempo de computador na nuvem**, **Visualização ao vivo** e **Ler em voz alta** |

### Filtrar o uso

Abaixo do período, chips restringem todos os números da tela:

- **Todos os bots**: um bot (aparece quando o espaço de trabalho tem mais de um).
- **Todos os modelos**: um modelo (aparece quando mais de um foi usado).
- **Todas as origens**: chats, apps de chat, rotinas ou a API.
- **Todos**: **Apenas eu** ou, para administradores, qualquer membro que iniciou um trabalho.

Você também pode tocar em uma linha de **Por bot**, **Por modelo**, **Por origem** ou **Por pessoa** para filtrar por ela. Os filtros se somam, por exemplo as rotinas de um bot em um modelo. Toque em **Limpar** para ver tudo de novo. As exportações e **Perguntar a um bot sobre isto** usam os números filtrados e dizem o que foi filtrado.

Para guardar uma cópia, toque em **Exportar CSV**. A contagem de tokens e **Exportar JSON** ficam em **Avançado**.

::: tip
Os custos são estimativas a partir da contagem de tokens e dos preços publicados. A fatura do seu provedor de modelos é a palavra final.
:::

Pela CLI:

```sh
casama usage --period day    # or month (the default)
```

Ele mostra o total e o custo e os tokens de cada bot. Para uma saída legível por máquina, coloque `--json` antes do comando: `casama --json usage`.

## Ver quanto custou cada resposta

Para ver quanto custa cada resposta enquanto você conversa, ative **Configurações > Mostrar uso nas respostas**. Fica desativado por padrão e é salvo em cada dispositivo.

Com isso ativado, uma linha pequena aparece abaixo da última mensagem de cada resposta, por exemplo `$0.0420 · 18.2K tokens · 32s`. Enquanto o bot trabalha, a linha vai contando. Ela inclui as execuções auxiliares que o bot iniciou para aquela resposta. Toque na linha para ver:

- o que saiu dos seus créditos e o que suas próprias chaves ou seu plano do ChatGPT gastaram;
- os tokens, quanto tempo a resposta levou e quantas etapas o bot fez;
- cada item medido, como a entrada e a saída de cada modelo, o tempo de computador na nuvem e as buscas na web.

**Abrir execução**, nessa janela, mostra a linha do tempo completa da resposta. Qualquer pessoa que pode ver o chat pode ver os custos dele. Os mesmos números vêm de `GET /v1/runs/{id}/usage`.

## Perguntar a um bot sobre o seu uso

1. Na tela **Uso**, toque em **Perguntar a um bot sobre isto**.
2. Em **Qual bot deve olhar isso?**, escolha um bot.

O Casama inicia um novo chat com esse bot e envia um resumo do período. O bot também pode conferir os números ao vivo: todo bot tem uma ferramenta de uso somente leitura que informa o gasto do espaço de trabalho em um dia, semana, mês ou ano, por bot, modelo, dia e tipo medido. Você pode perguntar a qualquer bot “quanto gastamos esta semana?” a qualquer momento.

## Orçamentos dos bots

Todo bot tem dois limites de gasto:

| Limite | Padrão | O que acontece quando é atingido |
| --- | --- | --- |
| Por execução | $1 | A execução para com “Esta execução atingiu o orçamento” |
| Por dia | $10 | As execuções do bot param, e novas são recusadas até o dia seguinte (meia-noite UTC) |

Defina-os ao criar um bot com a CLI:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Ou passe `budget` (`per_run_usd`, `daily_usd`) ao criar um bot pela [API](/develop/api).

Um bot que gerencia outros bots pode definir orçamentos para os bots que cria ou edita, mas nunca acima do próprio. Quando um bot passa trabalho para um subagente, o subagente recebe 20% do que resta na execução principal (no mínimo um centavo).

### Outros limites em toda execução

| Limite | Valor |
| --- | --- |
| Etapas por execução | Por plano: Grátis 40, Plus 60, Pro 100, Max 150; 100 quando auto-hospedado (8 para [avisos](/guide/routines#check-ins)) |
| Tempo por execução | 30 minutos |
| Ações repetidas | Veja [a proteção contra loops](/guide/autonomy#the-loop-guard) |

Quando uma execução de chat fica sem etapas ou sem tempo, o bot diz o que conseguiu fazer e o que falta, e **Continuar** aparece abaixo da resposta dele. Toque para iniciar uma nova execução que retoma a tarefa daquele ponto.

Os projetos têm orçamento e prazo próprios. Veja [Projetos](/guide/projects). Para ver todos os tempos limite, proteções de chamadas e limites do espaço de trabalho em um só lugar, veja [Limites](/guide/limits).

## Cotas do espaço de trabalho

Em um servidor auto-hospedado, o proprietário da instância pode limitar cada espaço de trabalho no console de administração:

1. Abra **Configurações → Console de administração → Espaços de trabalho**.
2. Encontre o espaço de trabalho e toque em **Editar cotas**.
3. Defina **Max bots** e **Limite mensal de gastos (USD)**. Deixe um campo em branco para não ter limite.
4. Toque em **Salvar**.

O limite mensal conta o gasto do espaço de trabalho desde o início do mês corrente (UTC). Veja [Espaços de trabalho e equipes](/guide/workspaces#the-admin-console).

## Quando uma execução atinge um limite

Os limites são verificados quando uma execução começa e antes de cada etapa de modelo. Uma execução que atinge um deles termina como falha, com uma mensagem clara e um código estável (para chamadas ao vivo, veja [Quando uma chamada ao vivo termina por um limite](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Código | Significado |
| --- | --- |
| `budget_exceeded` | A execução atingiu o orçamento por execução |
| `daily_budget_exceeded` | O bot atingiu o orçamento diário |
| `quota_exceeded` | O espaço de trabalho atingiu o limite mensal de gastos |
| `out_of_credits` | Um espaço de trabalho do Casama Cloud ficou sem créditos |
| `cloud_daily_cap` | Um espaço de trabalho do Casama Cloud atingiu o [limite diário](#daily-limit) do plano. Ele é zerado à meia-noite UTC. |
| `computer_hours_exceeded` | Um espaço de trabalho do Casama Cloud usou as horas de computador do mês, então o computador dele não pode iniciar. O chat continua funcionando com créditos. |
| `plan_limit` | Um espaço de trabalho do Casama Cloud passou de um limite do plano, como quantos computadores podem rodar |
| `max_steps_exceeded` | A execução usou todas as etapas |
| `wall_time_exceeded` | A execução ficou sem tempo |
| `stuck_looping` | O bot continuou falhando do mesmo jeito e parou. **Continuar** retoma de onde ele parou |
| `no_model_configured` | O bot não tem modelo. Adicione uma chave de modelo e escolha um modelo em **Perfil do bot**. |
| `own_provider_required` | Os modelos do Casama não estão disponíveis no seu plano agora. Adicione sua própria chave de modelo em **Configurações → Modelos** ou faça upgrade do plano. |
| `own_provider_limit` | Sua própria chave de modelo atingiu o limite de requisições ou o teto de gastos no provedor dela. Confira sua conta nesse provedor ou ative **Se meu provedor falhar, usar modelos do Casama** na chave. |

## Planos e créditos do Casama Cloud

No Casama Cloud, cada espaço de trabalho tem um plano. Abra **Configurações → Cobrança** para vê-lo.

- **Seu plano** mostra o plano, como ele é cobrado (**Cobrado na web**, **Cobrado pela App Store** ou **Cobrado pelo Google Play**), quando ele renova ou termina, seu saldo de **Créditos** e o medidor de créditos.
- **Planos** lista o que cada plano inclui: um número de bots, horas de computador por mês, créditos por mês e endereços de e-mail para bots.
- **Créditos** (só planos pagos) lista os pacotes de créditos que você pode comprar.
- **Pessoas extras** (Pro e Max, assinaturas na web) define por quantas pessoas você paga além das incluídas no plano.
- A linha de uso mostra o que os bots usaram neste mês e quanto custou. Cada cobrança, com o servidor de onde veio, fica em **Avançado**.

Proprietários e administradores podem mudar de plano e comprar créditos. Os membros veem o plano e o uso.

### Planos

| Plano | Preço | Créditos por mês | Bots | Computadores (rodando ao mesmo tempo) | Horas de computador por mês | Pessoas | Armazenamento da Biblioteca |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Grátis** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | US$ 15 por mês ou US$ 150 por ano | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | US$ 49 por mês ou US$ 490 por ano | $15 | Ilimitado | 5 (2) | 100 | 3 | 50 GB |
| **Max** | US$ 99 por mês ou US$ 899 por ano | $30 | Ilimitado | 10 (2) | 300 | 10 | 200 GB |

Cada plano também dá aos bots [endereços de e-mail próprios](/guide/bot-email):

| Plano | Endereços | E-mails por dia | E-mails para pessoas novas por dia | Caixa de correio por endereço |
| --- | --- | --- | --- | --- |
| **Grátis** | 1 | 20 | nenhum (respostas para você e para as pessoas que você permitir) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro e Max também podem ser pagos por semana (US$ 7,99, US$ 19,99 e US$ 39,99). Um plano semanal tem os mesmos limites do mensal e recebe um quarto dos créditos dele a cada semana paga; ele não tem teste grátis, e pessoas extras não são vendidas nele.

Cada plano também limita quanto os bots podem gastar na chave de modelo do próprio Casama em um dia (US$ 0,25 no Grátis, US$ 5 no Plus, US$ 10 no Pro e US$ 25 no Max). Planos maiores também ganham computadores maiores: 1 vCPU e 1 GB de memória no Grátis e no Plus, 2 no Pro e 4 no Max. Os planos podem mudar, então **Cobrança** sempre mostra os atuais.

O armazenamento da Biblioteca conta o que os bots guardam na [Biblioteca](/guide/library). Com o [Casama Link](/guide/casama-link), o Grátis e o Plus conectam um servidor auto-hospedado, o Pro três e o Max dez, e a visualização ao vivo fora de casa vem a partir do Plus.

**Rodando ao mesmo tempo:** iniciar outro computador coloca para dormir um que ninguém usou nos últimos 2 minutos. Se todos estiverem em uso, o início é recusado até um ficar livre.

**Teste do Pro:** o Pro é grátis por 7 dias, uma vez por pessoa, se você nunca teve uma assinatura. Durante o teste grátis, o espaço de trabalho recebe US$ 2 em créditos e 10 horas de computador; o primeiro pagamento completa o mês até US$ 15.

**Uma vez por pessoa** significa uma vez por caixa de entrada de e-mail: contas na mesma caixa de entrada (como `you+work@gmail.com`, ou o Gmail com pontos) compartilham o US$ 1 por mês do Grátis, o teste e as recompensas por convite, e excluir uma conta e se cadastrar de novo não os reinicia. Os créditos do Grátis vão para o primeiro espaço de trabalho gratuito da primeira conta dessa caixa de entrada.

Uma pessoa é um membro do espaço de trabalho. O Grátis e o Plus têm uma, o proprietário, então convidar alguém exige o Pro ou o Max. Na web, o Pro e o Max podem adicionar mais pessoas por US$ 12 por mês cada (US$ 120 por ano). Uma pessoa pode ser proprietária de até cinco espaços de trabalho no Casama Cloud.

### Créditos

Créditos são dólares: 1 crédito = US$ 1. O medidor de créditos no topo de **Uso** e no cartão do plano em **Cobrança** mostra seu saldo (por exemplo **Créditos: US$ 7,80**), uma barra de quanto dos créditos deste mês você já usou e, aproximadamente, quantas execuções a mais isso paga com o seu custo habitual. A barra fica âmbar em 80% e vermelha quando não sobra nada.

**Histórico de créditos**, em **Configurações → Cobrança**, mostra de onde veio o saldo: os créditos mais recentes adicionados ou retirados fora o uso, como os créditos mensais, um pacote de créditos, uma recompensa por convite ou bônus de boas-vindas, um reembolso ou créditos que expiraram. O custo de cada chat fica em **Uso**, não aqui.

Os créditos pagam tudo o que o Casama Cloud roda para você: modelos de IA na chave do Casama, tempo de computador na nuvem, visualização ao vivo, chamadas ao vivo, imagens e vídeo, leitura em voz alta e ditado, e apps conectados pela conta de conector do próprio Casama. O uso é descontado do saldo a cada minuto. Toda execução no Casama Cloud precisa de créditos, porque até uma execução curta pode usar alguns desses itens.

Os créditos pertencem ao espaço de trabalho, não a uma pessoa. A maioria deles não dura para sempre:

| Créditos | Valem até |
| --- | --- |
| Os créditos incluídos de um mês | O fim do mês seguinte |
| Pacotes de créditos comprados na web ou no app para desktop, e recompensas | 12 meses |
| Pacotes de créditos comprados na App Store ou no Google Play | Nunca expiram |

Os créditos que acabam primeiro são gastos primeiro. Só o seu espaço de trabalho Grátis mais antigo recebe os créditos mensais do Grátis.

Uma execução que falha por causa do Casama ou de um provedor de modelos não custa créditos de modelo: o uso de modelo dela é dispensado, ou reembolsado se já tiver sido descontado. O tempo de computador continua sendo cobrado, já que o computador rodou. Execuções que param em um limite, entram em loop ou que você mesmo interrompe são cobradas normalmente.

Quando o saldo de um espaço de trabalho fica abaixo de US$ 1 depois de um uso recente, os proprietários recebem uma notificação, no máximo uma vez por semana.

### Limite diário

Cada plano também tem um limite diário para o que o Casama Cloud gasta por você em um dia: modelos na chave do Casama, chamadas ao vivo, imagens, leitura em voz alta e apps. O tempo de computador não conta aqui; ele tem as próprias horas mensais.

| Plano | Limite diário |
| --- | --- |
| Grátis | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

O limite para as execuções sozinho, mesmo com créditos sobrando. Abaixo do medidor de créditos, **Limite de hoje** mostra quanto foi gasto hoje em relação a ele (por exemplo **US$ 0,10 de US$ 0,25**) e quando ele é zerado. Ele fica vermelho quando o limite é atingido. O dia recomeça à meia-noite UTC. Para passar dele, faça upgrade.

### Telas de planos

Quando um espaço de trabalho esgota algo que o plano inclui, a tela de planos se abre por cima do que você estava fazendo, com o motivo (por exemplo “Seu plano permite 3 bots. Faça upgrade para adicionar mais.”) e os planos pagos lado a lado. Feche-a para voltar para onde estava, como uma folha **Novo bot** preenchida pela metade. Os membros são orientados a pedir o upgrade a um proprietário ou administrador. Isso acontece quando:

- O saldo de créditos está em zero ou abaixo. Novas execuções são recusadas até você adicionar créditos ou mudar de plano.
- O espaço de trabalho usou as horas de computador do mês e um bot precisa do computador. Só o computador para; o chat continua funcionando com créditos. **Uso** mostra as horas abaixo dos créditos.
- Criar outro bot ou computador, ou adicionar outro membro, ultrapassaria o limite do plano.
- O trabalho de um bot atinge outro limite do plano, como o limite diário nos modelos do Casama.

Um espaço de trabalho pago que fica sem créditos recebe uma folha de pacotes de créditos, com **Ver planos** abaixo.

No plano Grátis, **Cobrança** também mostra um banner **Fazer upgrade para o Pro** que abre a tela de planos.

### Onde você pode comprar

| Onde você usa o app | Assinaturas | Pacotes de créditos |
| --- | --- | --- |
| iPhone, iPad e o app da Mac App Store | Compra dentro do app. Nos EUA, também um link de checkout na web. | Compra dentro do app |
| Android | Google Play | Google Play |
| Web, Windows, Linux e o app para Mac baixado da web | Checkout na web | Checkout na web |

Os pacotes de créditos vêm com US$ 10 e US$ 25 em créditos, para espaços de trabalho em um plano pago. Na web, eles custam o valor de face. Na App Store e no Google Play, custam um pouco mais, porque as lojas ficam com uma parte.

Para gerenciar ou cancelar uma assinatura, toque em **Gerenciar assinatura**. O Casama verifica de novo automaticamente as renovações da App Store e do Google Play antes de um período expirar, então normalmente você não precisa restaurar depois de uma renovação ou mudança de plano; **Restaurar compras** continua disponível como alternativa manual se você reinstalou o app em um celular. Cancelar uma assinatura de loja mantém o acesso até o fim do período pago; um reembolso o encerra.

**Compras de teste** (como as do TestFlight ou de testadores de licença do Play) ativam os recursos do plano com limites de testador (US$ 3 em créditos por mês, US$ 1 por dia, 1 computador, 5 horas de computador) e não gastam seu teste grátis real.

### Mudança de plano e códigos de desconto

Se você já paga na web e muda de plano no Casama, uma folha de confirmação abre antes de o seu cartão ser cobrado. Ela mostra o que é cobrado agora (com impostos), qualquer crédito pela parte não usada do período atual, o preço de renovação e a próxima data de cobrança, e pede o bloqueio do app, se houver um configurado. Nada é cobrado até você tocar em **Confirmar e pagar**.

- **Novos assinantes** podem informar um código de desconto direto na página de checkout na web.
- **Assinantes atuais na web** podem tocar em **Tem um código?** na folha de confirmação da mudança de plano para ver uma prévia do total com desconto e das condições de renovação antes de confirmar.
- **Onde o campo de código aparece:** só no app web, nas versões para desktop baixadas diretamente e nas versões para Android fora do Play. Os apps da App Store e do Google Play nunca mostram um campo de código de desconto ou de presente; os assinantes das lojas mudam de plano e resgatam códigos de oferta na própria loja.

### Convidar amigos

No Casama Cloud, todo mundo tem um código e um link de convite pessoais em **Configurações → Convidar amigos**. Quando uma pessoa amiga se cadastra com o seu código e termina o primeiro chat, cada um de vocês ganha US$ 2 de uso grátis em créditos. Você pode ganhar recompensas por até 20 pessoas. A recompensa aparece em **Uso grátis ganho**, na mesma tela, e como uma linha em **Histórico de créditos**, em **Configurações → Cobrança**. Toque no botão de atualizar no topo (ou puxe para baixo) para ver uma nova recompensa.

Uma pessoa amiga que se cadastrou sem o seu link ainda pode informar o seu código em **Tem o código de um amigo?**, até uma semana depois do cadastro. Servidores auto-hospedados não mostram convites.

### Planos grátis pelo Casama

Às vezes o Casama dá a um espaço de trabalho um plano pago de graça, por um número definido de meses: por e-mail ou com um código de presente (`G-XXXXX-XXXXX`, ou um link casama.ai/g/). **Configurações → Cobrança** passa a mostrar **Grátis pelo Casama** e a data em que termina. O plano funciona como um pago, com os limites e os créditos mensais dele; não há nada para gerenciar ou cancelar. Um plano grátis vai para um espaço de trabalho de que você é proprietário: por e-mail, o mais antigo; com um código, o que você escolher.

- **Resgate um código** no app web ou no app para desktop baixado do casama.ai: **Configurações → Cobrança → Tem um código de presente?**, ou abra o link. Os apps da App Store e do Google Play não aceitam códigos, mas o plano aparece neles depois do resgate. Uma pessoa só pode resgatar um código de presente na vida.
- **Na última semana**, você recebe um lembrete, por push e por e-mail, e **Manter o Pro** (ou o nome do plano) na tela de cobrança para começar a pagar antes de ele terminar. Antes dessa semana, o mesmo plano não pode ser comprado; outro plano pode.
- **Quando ele termina**, o espaço de trabalho volta para o Grátis. Os créditos já dados ficam. Comprar qualquer plano durante um plano grátis o substitui.

## Auto-hospedagem: sem planos do Casama Cloud

<ReelStrip :ids="['g6', 'g6b']" />

A cobrança fica desativada em um servidor auto-hospedado, a menos que você a ative. **Configurações → Cobrança** fica oculta, e os limites dos planos do Casama Cloud não se aplicam. O que o seu servidor permite vem da [licença](/self-hosting/licenses) dele: uma licença pessoal cobre um membro. Os orçamentos dos bots e as cotas que o proprietário da instância definir continuam valendo.

## Limites

- O app ainda não edita os orçamentos dos bots. Defina-os na criação com a CLI ou a API, ou peça a um bot que gerencia bots para reduzi-los. Alterar o orçamento de um bot existente não está disponível no app nem na CLI.
- `casama usage` só aceita `day` e `month`. Use o app para semanas e anos.
- Os custos de uso são estimativas, não faturas.
- Os preços são só em dólares americanos.

## Relacionados

- [Limites](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Autonomia, aprovações e regras de ação](/guide/autonomy)
- [Projetos](/guide/projects)
- [Espaços de trabalho e equipes](/guide/workspaces)
- [Configuração da auto-hospedagem](/self-hosting/configuration)

## Recargas guardadas

Um administrador pode dar ao seu espaço de trabalho uma recarga única. Veja [Recargas guardadas](/guide/saved-resets) para saber como usar uma, a validade e os controles do proprietário da instância.
