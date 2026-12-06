# Pagamentos com aprovação

Um bot pode pagar um comerciante por você, como finalizar um pedido em um site, com um cartão virtual de uso único que você aprova a cada vez. Os cartões vêm da conta Stripe Issuing do seu próprio espaço de trabalho, e o bot nunca vê o número do cartão.

## Configurar pagamentos

Os proprietários do espaço de trabalho conectam os pagamentos uma vez.

1. No Stripe, confirme que sua conta tem o Issuing.
2. No Casama, abra **Configurações** → **Configurações do espaço de trabalho** → **Pagamentos**.
3. Informe sua **Chave secreta do Stripe (com Issuing)**.
4. No Stripe, adicione um webhook apontando para o endereço mostrado em **Aponte um webhook do Stripe para cá**, para os eventos `issuing_authorization.request` e `issuing_authorization.created`. Cole o **Segredo de assinatura do webhook** dele no Casama.
5. Preencha os dados do titular do cartão: **Nome nos cartões**, e-mail, endereço e país.
6. Defina os limites (veja abaixo) e toque em **Salvar**.

O Casama verifica a chave antes de salvar, guarda a chave e o segredo de assinatura criptografados e cria o titular do cartão na sua conta do Stripe.

## Limites de gastos

| Limite                                 | Padrão | O que ele limita                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Limite do espaço de trabalho por mês (USD)**   | $500    | Valores aprovados para todos os bots neste mês   |
| **Limite por bot por mês (USD)**     | $200    | Valores aprovados para cada bot neste mês      |

Os limites contam os valores dos cartões emitidos e usados no mês corrente. Um pedido que ultrapassaria um limite é recusado antes de qualquer cartão existir. A linha **Pagamentos** mostra quanto foi gasto neste mês.

## Como um pagamento funciona

1. O bot pede para pagar, informando o comerciante, o valor, a moeda e o motivo.
2. Você recebe um cartão de aprovação com o valor e o comerciante, como “de US$ 89,50”. Aprove ou recuse.
3. Quando você aprova, o Casama emite um cartão virtual para aquela compra.
4. O bot preenche o formulário de pagamento. Ele recebe marcadores, não os dados do cartão, e o Casama preenche na página o número real, a data de validade e o código de segurança.
5. Quando o comerciante cobra o cartão, o Stripe pede ao Casama para aprovar em tempo real. O Casama aprova só a cobrança certa e depois cancela o cartão.

::: warning Pagamentos sempre pedem aprovação
Todo pagamento pergunta a você antes, sejam quais forem o nível de autonomia do bot, as permissões “sempre permitir” ou as regras de ação. Escolher “sempre permitir” em uma aprovação de pagamento não tem efeito.
:::

## Regras do cartão

Cada cartão é:

- **De uso único.** Depois da primeira cobrança aprovada, o cartão é cancelado.
- **Limitado ao valor mais 5%**, para cobrir impostos ou pequenas diferenças.
- **Limitado a uma hora.** Cartões não usados são cancelados automaticamente.
- **Vinculado ao comerciante.** Uma cobrança só é aprovada se uma palavra distintiva do nome do comerciante aprovado aparecer no nome do comerciante da cobrança, a moeda bater, o valor estiver dentro dos 5% e o cartão ainda for válido.

Algumas compras nunca são permitidas, e nenhuma regra pode flexibilizar isso. O Casama as recusa antes de um cartão existir, com base no comerciante e no motivo:

- Valores mobiliários, ações e corretoras
- Cripto
- Vale-presentes e cartões pré-pagos
- Transferências de dinheiro e transferências bancárias
- Apps de pagamento usados para pagar pessoas físicas

Como proteção extra, todo cartão também bloqueia estas categorias de comerciantes: corretoras de valores, ordens de pagamento, recargas de valor armazenado e de vale-presentes, transferências bancárias, instituições financeiras, saques em dinheiro e jogos de azar.

## Dados do cartão protegidos

O bot só lida com marcadores. O Casama só os preenche:

- em ferramentas que aceitam segredos, como preencher um formulário web ou fazer uma requisição HTTP,
- para o cartão emitido para aquela mesma execução, enquanto ele ainda for válido.

Os valores preenchidos são apagados da saída das ferramentas, então os dados do cartão nunca chegam ao modelo, à linha do tempo ou aos logs.

## Revisar pagamentos

A seção **Pagamentos** nas configurações do espaço de trabalho lista os cinco cartões mais recentes, com valor, comerciante, status e motivo. Os status incluem emitido, usado, recusado, expirado e cancelado.

## Limites

- Os pagamentos só funcionam com a sua própria conta Stripe Issuing. Cartões emitidos pelo Casama no Casama Cloud não são oferecidos.
- Só proprietários podem configurar pagamentos e alterar os limites.
- O limite por bot vale para todos os bots. Ainda não há uma configuração para dar a um bot um limite diferente.
- Os limites mensais são definidos em dólares americanos e comparados com o valor de cada cartão como foi pedido, sem conversão de moeda.
- A conexão com o Stripe segue a documentação pública da API do Stripe e foi testada com uma simulação, ainda não com uma conta Issuing real.

## Relacionados

- [Autonomia e aprovações](/guide/autonomy)
- [Apps e conexões](/guide/connections)
- [Uso e orçamentos](/guide/usage)
- [Privacidade e dados](/guide/privacy)
