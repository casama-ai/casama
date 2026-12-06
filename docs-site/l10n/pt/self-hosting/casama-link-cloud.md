# Modelos, computadores e créditos do Casama Cloud

Rode seu próprio servidor do Casama e deixe o Casama Cloud pagar pelas chamadas de modelo, hospedar os computadores dos bots, ou as duas coisas. Seus bots, conversas, memória e arquivos continuam no seu servidor.

Há duas formas de começar:

- **[O jeito com um só botão](#use-casama-cloud-models):** ative o **Casama Cloud** em **Configurações → Modelos**. Nenhuma chave para copiar. A primeira metade desta página.
- **[O jeito com chave manual](#the-manual-way-a-casama-link-key):** crie uma chave do Casama Link manualmente. Você precisa dela para computadores na nuvem, e ela também funciona para modelos. A segunda metade.

Esta é a metade paga do Casama Link. A metade grátis, um endereço que seu celular consegue acessar mais as notificações, está em [Usar seu servidor no celular](/self-hosting/remote-access). Veja a [visão geral do Casama Link](/guide/casama-link) para entender como as duas se encaixam.

Quer parar de manter um servidor? Veja [Migrar para o Casama Cloud](/self-hosting/move-to-cloud).

## Usar os modelos do Casama Cloud

Um único botão faz seus bots usarem os modelos do Casama, pagos por um plano do Casama Cloud. Você pode ativar ou desativar quando quiser.

1. Abra **Configurações → Modelos** e escolha **Casama Cloud**. Só os admins do servidor veem o botão. As outras pessoas veem quem paga.
2. Entre com sua conta do Casama. Se você já entrou para ativar sua licença, esta etapa é pulada.
3. Escolha quem paga. Escolha um espaço de trabalho do Casama Cloud que você tem ou administra. Se não tiver nenhum, escolha **Criar um**.
4. Escolha um plano, a menos que o espaço de trabalho já tenha um que cubra isso. Ou escolha **Testar antes**.
5. Confira a tela de revisão e escolha **Ativar o Casama Cloud**.

Pelo terminal, para um servidor sem nenhum app aberto:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` entra no Casama Cloud com sua conta e entrega ao servidor um código de uso único, assim seu login no Cloud nunca chega ao servidor. A CLI também precisa estar conectada ao servidor como admin. Veja [CLI](/develop/cli).

### Quem paga

Quem paga é o espaço de trabalho do Casama Cloud que você escolher, nunca a sua licença. Uma licença pessoal, de teste ou empresarial não interfere nisso. O plano do espaço de trabalho, o uso incluído e o limite diário são compartilhados com tudo o que ele usa no Cloud e com cada servidor que ele paga. Não existe um preço separado para auto-hospedagem. Planos grátis do Cloud não valem: é preciso um plano pago ou créditos comprados.

### Uso grátis para testar

**Testar antes** dá cerca de US$ 0,50 de uso grátis, uma vez por conta do Casama: algumas centenas de mensagens. Não exige nenhuma compra. Quando acabar, a tela pede que você escolha um plano.

### O que é verificado

Cada chamada é verificada no Casama Cloud antes de rodar:

- **Plano.** O espaço de trabalho tem um plano pago, créditos comprados ou uso grátis restante.
- **Vagas.** Em um servidor empresarial ou de teste, as pessoas que usam o servidor contam como vagas no Cloud. Acima das vagas do plano, cada pessoa a mais é cobrada pelo preço de pessoa extra do Cloud. A tela de revisão mostra quanto isso custa antes de você confirmar.
- **Limite diário.** Um único limite diário é compartilhado pelo Cloud e por cada servidor que o espaço de trabalho paga, então usar em dois lugares não gasta mais que o limite.
- Há **créditos** suficientes para a chamada.

### Cobrança

As chamadas são cobradas pelo preço do Casama Cloud, primeiro do uso incluído do espaço de trabalho e depois dos créditos dele. As mesmas chamadas aparecem na tela **Cobrança** do espaço de trabalho com o nome do seu servidor, e na tela **Uso** do seu servidor, com o uso incluído restante e o gasto de hoje em relação ao limite.

### O que a tela de revisão troca

- **Conversa e trabalho em segundo plano** trocam para os bots que você escolher. Por padrão, são os bots sem nenhuma chave funcionando. Cada bot mostra o que usava antes e o que usa agora, e avisa quando o novo modelo pode responder de forma mais curta ou menos cuidadosa. Se estiver em dúvida, teste com um bot primeiro.
- **Busca na memória, imagens, leitura em voz alta e ditado** trocam só onde nenhuma das suas próprias chaves cobre a tarefa. A memória é uma escolha à parte: ela é reindexada em segundo plano, e a busca continua funcionando por palavras enquanto isso.
- **Voz ao vivo, chamadas telefônicas e vídeo** continuam usando suas próprias chaves.

O Casama escolhe o modelo para cada tarefa, e ele pode mudar conforme surgem modelos melhores. Você não precisa atualizar nada.

### Membros em um servidor empresarial ou de teste

Os admins escolhem quem pode usar o Casama Cloud (todo mundo ou pessoas escolhidas) e podem definir um limite diário por pessoa. As pessoas veem **Casama Cloud, pago por** com o nome do espaço de trabalho no modelo de um bot, e recebem um aviso na primeira vez que um dos bots delas responde por ele.

### Sua própria chave como alternativa

Ative **Se o Casama Cloud acabar ou ficar inacessível, usar minha própria chave** para que seus bots respondam com sua própria chave quando o Cloud não puder. Cada resposta assim informa que veio da sua própria chave. Fica desativado por padrão e só aparece quando você tem uma chave funcionando. Uma alternativa no sentido contrário (sua chave falha e o Cloud responde) pode ser definida em **Quando o Casama Cloud não puder responder**.

### Desativar

Escolha **Desativar** na mesma tela. Ela lista cada bot e a chave para a qual ele volta: a chave anterior, se ainda funcionar; senão, a chave padrão do espaço de trabalho; senão, **Precisa de uma chave**. Confirme, e os modelos do Casama Cloud param na hora. Nada mais muda, e você pode ativar de novo quando quiser.

### Quando ele para

Nada falha em silêncio. Os bots respondem uma vez em palavras simples, e as rotinas esperam e continuam sozinhas quando a causa é resolvida. Enquanto espera, o servidor verifica o Casama Cloud a cada 15 minutos.

| O que aconteceu | O que as pessoas veem | O que fazer |
| --- | --- | --- |
| Uso incluído ou créditos esgotados | “O Casama Cloud ficou sem uso disponível neste mês.” | **Recarregar** ou **Usar minha própria chave** |
| Limite diário atingido | “O limite de hoje do Casama Cloud acabou.” A mensagem diz quando ele é renovado | Esperar ou **Usar minha própria chave** |
| Sem plano pago | “O Casama Cloud precisa de um plano em” o espaço de trabalho | **Ver planos** |
| Plano encerrado | “O plano do Casama Cloud em” o espaço de trabalho “foi encerrado.” Você recebe avisos 3 dias e 1 dia antes | **Renovar** ou **Usar minha própria chave** |
| O plano não cobre todo mundo | “O plano em” o espaço de trabalho “não cobre todas as pessoas que usam o Casama Cloud aqui.” | Admin: adicione vagas ou mude o plano |
| Uma pessoa atingiu o limite | “Você atingiu o limite diário do Casama Cloud neste servidor.” | **Pedir a um admin** ou esperar a renovação |
| Uma pessoa não tem permissão | “Seu administrador ainda não ativou o Casama Cloud para você.” | **Pedir a um admin** |
| Servidor desconectado ou chave revogada | “O Casama Cloud foi desconectado deste servidor.” | Admin: **Reconectar** |
| O Casama Cloud está inacessível | O servidor tenta três vezes em silêncio e depois mostra “Não foi possível acessar o Casama Cloud agora. Tentando de novo.” | **Usar minha própria chave** ou esperar |
| Licença do servidor expirada | A tela de licença, como de costume | Renove a licença |

Com a alternativa ativada, cada um desses casos é respondido com sua própria chave, e isso é informado uma vez por dia. Antes de atingir um limite, em 80% do uso incluído ou do limite diário, você recebe um banner e uma notificação com **Recarregar** ou **Usar minha própria chave**.

O que vai para o Casama Cloud: veja [O que volta para casa](/self-hosting/what-goes-home#casama-cloud-models).

## O jeito manual: uma chave do Casama Link

Use uma chave criada manualmente para computadores na nuvem, ou para modelos em um servidor sem app para ativar o botão. A cobrança é a mesma descrita acima.

### 1. Crie uma chave no Casama Cloud

Você precisa ser dono ou admin do espaço de trabalho na nuvem.

1. No app do Casama Cloud, abra **Configurações → Cobrança**.
2. Abra **Cobranças por servidor, servidores do Casama Link e chaves**.
3. Em **Casama Link**, escolha **Nova chave do Casama Link**.
4. Digite um **Nome do servidor**, como `home-server`, e escolha **Criar**.
5. Copie a chave. Ela começa com `kcc_` e só aparece uma vez.

Uma chave criada no app pode usar tanto computadores quanto modelos. Pela API, você escolhe o que uma chave pode fazer com `scopes` em `POST /v1/orgs/{id}/link/keys`:

| Escopo           | Permite ao servidor                                  | Gasta créditos |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Criar e usar computadores no Casama Cloud         | Sim            |
| `models`        | Chamar modelos pelo Casama Cloud                 | Sim            |
| `remote_access` | Manter um endereço `casama.link`                     | Não             |
| `push`          | Enviar notificações para os apps das lojas             | Não             |

Uma chave criada ao vincular (`casama selfhost remote on`, ou **Usar no celular** no app) tem só `remote_access` e `push`.

### 2. Configure seu servidor

Adicione os dois valores ao `.env`:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Depois rode `casama selfhost up`. A API e o worker agora oferecem um provedor de computadores chamado `casama-cloud`.

::: tip Uma chave por servidor
Um servidor guarda uma única `CASAMA_CLOUD_KEY`. Para usar computadores na nuvem ou créditos junto com o acesso remoto, crie a chave pela API com os quatro escopos, coloque-a no `.env` e rode `casama selfhost remote on`, que mantém uma chave que já pode ter um endereço. Vincular de novo troca a chave por uma que não pode gastar créditos.
:::

### 3. Use computadores na nuvem

Crie um computador com o provedor `casama-cloud` pela API:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

O computador roda no Casama Cloud, e os bots o usam como qualquer outro computador: shell, arquivos, navegador, suspender e retomar. Se o servidor não tiver `CASAMA_CLOUD_KEY`, a requisição falha com `link_cloud_off`. Se a chave não tiver o escopo `computers`, o Casama Cloud recusa com `computers_unavailable`. Veja [API](/develop/api) e [Computadores](/guide/computers).

### 4. Use a chave para modelos

Com a chave no `.env`, o servidor a lê quando precisa. Se você usou o jeito com um só botão, pule esta etapa: o servidor já tem uma chave. Para usar a chave como uma chave de modelo comum, adicione uma chave de modelo do OpenRouter que aponte para o Casama Cloud, com a chave do Casama Link como chave de API:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Depois escolha essa chave e um modelo nas configurações de um bot. O Casama Cloud repassa as chamadas para o próprio provedor de modelos (OpenRouter por padrão) e cobra o custo que esse provedor informa. Uma chamada pode pedir no máximo 32.768 tokens de saída (o que passar disso é cortado), e precisa de créditos suficientes para o prompt e essa saída. Uma chamada em streaming que você interrompe antes é cobrada pelo prompt e pelo que já saiu, incluindo o raciocínio.

### Cobrança de computadores e chaves

| O quê                | Como é cobrado                                              |
| ------------------- | ------------------------------------------------------------ |
| Tempo de computador na nuvem | Por hora, da criação ou retomada até suspender ou excluir          |
| Chamadas de modelo         | O custo informado pelo provedor, com a margem do Casama Cloud     |

O uso aparece na tela **Cobrança** do espaço de trabalho na nuvem com o nome do seu servidor e é descontado dos créditos dele. Quando os créditos acabam, novos computadores, retomadas, comandos e chamadas de modelo são recusados com `out_of_credits` até que créditos sejam adicionados. As chamadas de modelo também param pelo resto do dia quando o espaço de trabalho atinge o limite diário de créditos de modelo. Veja [Uso, orçamentos e planos](/guide/usage).

Os computadores na nuvem seguem o plano do espaço de trabalho na nuvem, contados junto com os computadores hospedados dele: quantos computadores ele pode ter e rodar ao mesmo tempo (`plan_limit`), as horas de computador do mês (`computer_hours_exceeded`) e o tamanho do computador (um tamanho maior que o do plano é reduzido ao do plano). Quando o espaço de trabalho fica sem créditos ou sem horas de computador, o próprio Casama Cloud suspende os computadores em execução, e a próxima retomada os restaura a partir dessa suspensão.

### Revogar uma chave

1. No Casama Cloud, abra **Configurações → Cobrança** e depois **Cobranças por servidor, servidores do Casama Link e chaves**.
2. Em **Casama Link**, escolha o ícone de excluir ao lado do servidor.
3. Confirme **Revogar**.

Esse servidor para de usar computadores na nuvem e créditos na hora. Se a chave também tinha um endereço, o endereço é removido também.

### Limites

- A visualização ao vivo e os terminais de computadores na nuvem não estão disponíveis pelo Casama Link. Os bots ainda podem usar o computador.
- O app não tem opção para escolher o provedor `casama-cloud` ao criar um computador. Use a API.
- Um computador na nuvem pertence ao espaço de trabalho na nuvem que o criou primeiro. Outros espaços de trabalho na nuvem não podem usá-lo.

## Veja também

- [Migrar para o Casama Cloud](/self-hosting/move-to-cloud)
- [O que volta para casa](/self-hosting/what-goes-home)
- [Visão geral do Casama Link](/guide/casama-link)
- [Usar seu servidor no celular](/self-hosting/remote-access)
- [Provedores de computadores](/self-hosting/computers#casama-link-computers)
- [Configuração](/self-hosting/configuration#casama-link)
- [Uso, orçamentos e planos](/guide/usage)
- [CLI](/develop/cli)
