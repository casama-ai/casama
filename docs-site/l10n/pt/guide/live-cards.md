# Cartões ao vivo: clima, preços e mais

Pergunte a um bot sobre o clima, um preço, uma cotação de câmbio ou o horário em algum lugar, e ele responde com um **cartão com dados reais** e uma frase, não um parágrafo montado a partir de resultados de busca. Todo cartão diz de onde vêm os números e de quando são, e se mantém atualizado enquanto você olha.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## O que os bots mostram como cartões

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Pergunte sobre | Você recebe |
|---|---|
| O clima agora, hoje, amanhã, em um dia da semana ou na semana | Um cartão de clima com o céu como está, as próximas horas, a chance de chuva, o vento, o índice UV e o pôr do sol; alterne entre Agora, Hoje, Amanhã e 7 dias |
| Qualidade do ar, nascer e pôr do sol, a lua | A qualidade do ar com a faixa e os poluentes; um cartão de sol e lua com a hora dourada e a fase da lua |
| Alertas meteorológicos (EUA) | Os alertas em vigor, com o que fazer |
| Uma ação, um índice ou uma moeda (AAPL, PSEi, Bitcoin) | Um cartão de preço com um gráfico que você pode percorrer, períodos de 1 dia a 5 anos, a variação do dia e do ano; vários ao mesmo tempo formam uma lista de acompanhamento |
| Maiores variações, o mercado hoje | Maiores altas, maiores baixas e mais negociadas; principais índices, ouro, petróleo e bitcoin |
| Câmbio (USD para PHP) | Um conversor em que você pode digitar e inverter, com a tendência de 30 dias |
| O horário em outros lugares, ou um horário de reunião entre fusos | Um relógio mundial que continua andando |
| Feriados | Os próximos, com os feriadões marcados |
| Terremotos, tufões e tempestades | Um mapa e uma lista, do mais próximo para o mais distante |
| Uma palavra, uma pessoa, um lugar ou uma coisa | Um cartão de dicionário (com pronúncia) ou um resumo de enciclopédia |
| Um livro | A capa, o autor, o ano e a avaliação |
| Preços de voos em datas definidas (“voo mais barato de Manila para Tóquio de 12 a 19 de março”) | Um cartão de tarifas com preços reais, companhias aéreas, horários e escalas; uma faixa com os dias ao redor da sua data; ordene e filtre (mais barato, mais rápido, direto, horário, companhia aérea, bagagem incluída); toque em uma tarifa para ver cada voo e conexão; **Reservar** abre a página de reserva |
| O dia mais barato para voar (“quando é mais barato ir para Tóquio em março?”) | Um calendário do mês com o preço mais barato de cada dia, marcado como baixo, normal ou alto; toque em um dia para ver as tarifas dele |
| Para onde ir (“para onde posso voar saindo de Manila por menos de ₱8.000 em março?”, “lugares mais baratos no Japão”) | Um mapa e uma lista dos lugares mais baratos, uma tarifa por cidade; toque em um lugar para ver as datas dele |
| Uma opção completa (“me fale sobre a segunda”) | Cada voo, as conexões entre eles, as bagagens e qualquer coisa que mereça uma segunda olhada |
| Comprar agora ou esperar (“esse é um bom preço de Manila para Tóquio em março?”) | Um cartão de tendência de preço: a tarifa mais barata agora, a faixa normal do Google Flights para a viagem com a posição do preço de hoje nela, e como o preço mudou. Conta como uma busca no Google Flights |
| Seus monitoramentos de preço (“como estão meus monitoramentos de preço?”) | Cada viagem, hotel ou produto monitorado, com o preço atual, como ele mudou, a meta e quando termina |
| Hospedagem (“hotéis em Shinjuku de 12 a 15 de março por menos de ₱8.000”) | Um cartão de hospedagens com preços reais de vários sites de reserva: foto, estrelas, nota dos hóspedes, distância, o site mais barato e as condições dele; ordene e filtre (mais barato, mais bem avaliado, mais perto, cancelamento grátis, café da manhã), um mapa com marcadores de preço, e compare até quatro lado a lado |
| Um hotel (“quanto custa o Hotel Gracery de 12 a 15 de março?”, “me fale sobre o segundo”) | O preço de cada site de reserva para ele, com as condições (cancelamento grátis, café da manhã, pagamento no hotel), comodidades e um mapa. Peça fotos, avaliações ou o que tem por perto e a página do Google sobre ele é adicionada, o que conta como uma busca no Google |
| Quando ir (“quando Tóquio fica mais barata?”) | Preços de hotéis por mês para 3, 4 e 5 estrelas, com o mês mais barato marcado. Uma previsão, não preços ao vivo |
| Coisas para comprar (“fones sem fio por menos de ₱2.000”) | Um cartão de produtos das lojas do seu país: imagem, preço, desconto se houver, avaliação e loja; ordene e filtre por loja; compare até quatro |
| Onde está mais barato (“onde o terceiro está mais barato?”) | Um produto com o preço, o frete e o total em cada loja, do menor para o maior, com o que ele é e o que os compradores dizem |
| Reservar uma hospedagem ou comprar algo (“reserve o segundo”, ou **Reservar para mim** no cartão de um hotel, **Comprar para mim** no de um produto) | Antes de qualquer pagamento, um cartão **Confira antes de eu pagar** com o que é, o vendedor, as datas ou a quantidade e o total. Nada é pago até você tocar em **Confirmar**; **Alterar** ou **Cancelar** interrompe. Depois o bot faz a reserva ou a compra no navegador dele |
| Uma reserva ou um pedido que ele fez, ou um e-mail de confirmação que ele leu | Um cartão **Sua reserva** (site, check-in e check-out, o número de confirmação para copiar, o que foi pago) ou um cartão de pedido com o número e onde ele está: pedido feito, enviado, saiu para entrega, entregue |
| O código de rastreio de uma encomenda | Onde ela está, pela DHL ou por um serviço de rastreio quando o servidor tem esses serviços; caso contrário, botões **Rastrear em …** para a página da própria transportadora, que o bot também pode abrir no navegador do computador dele e ler para você |
| Placares e classificações (NBA, EPL, LaLiga, F1 e mais) | Os jogos de hoje com placar ao vivo, ou a tabela |
| Um link de receita, produto, filme ou evento | Um cartão com os próprios dados da página: os ingredientes reais de uma receita se ajustam ao número de porções que você escolher |

Os bots também fazem cartões a partir do que sabem ou encontraram: receitas, comparações, prós e contras, passo a passo, linhas do tempo, calculadoras de empréstimo, poupança, gorjeta e unidades, dados e sorteadores, traduções, contatos, quizzes, tabelas nutricionais e contagens regressivas. Esses mostram **Escrito pelo bot; pode estar errado**, a menos que citem a fonte.

Peça um **Resumo da manhã** ou uma **visão geral da viagem** e vários cartões aparecem juntos em uma grade. O seu resumo diário da manhã começa com um.

Se você citar um site específico ou pedir para o bot usar o seu próprio navegador (por exemplo, “pelo Google Flights” ou “abra no meu navegador”), o bot usa o que você pediu em vez de trocar por um cartão ao vivo.

## O que você pode fazer com um cartão

- **Atualizar:** os cartões na tela se atualizam sozinhos (o tempo a cada meia hora, os preços a cada minuto enquanto os mercados estão abertos). Toque no botão de atualizar para ver o mais recente agora. Isso não usa o bot nem seus créditos.
- **Outras visualizações:** toque em Hoje, Amanhã ou 7 dias em um cartão de tempo, ou de 1D a 5A em um preço.
- **Menu ⋯:** fixe o cartão nos seus widgets (ele continua se atualizando lá sozinho), copie-o como texto, compartilhe-o como imagem ou informe dados errados.

**Tarifas aéreas** vêm primeiro do Kiwi.com e, quando o Kiwi não tem nada, do Google Flights. Uma busca no Kiwi é grátis. No Casama Cloud, uma busca no Google Flights que encontra tarifas custa **US$ 0,05 em créditos** e aparece no uso da resposta; cada plano tem algumas por dia (Grátis 3, Plus 20, Pro 50, Max 100). As tarifas são verificadas de novo no site de reserva antes de você pagar, e o Casama não vende passagens.

Navegar por um cartão de voo não espera o bot. Toque em outro dia na faixa de um cartão de tarifas, em um dia ou nas setas de um calendário, ou em um lugar no cartão de mapa, e o app consulta o servidor diretamente. É grátis e leva cerca de um segundo. Essas consultas sempre usam o Kiwi.com, nunca o Google Flights. **Abrir no chat** na folha de opções pede essa busca ao bot, para você receber um cartão de tarifas que pode monitorar.

Um calendário serve para só ida ou para uma viagem de ida e volta com duração definida (“por 5 noites”): o preço de cada dia é para sair naquele dia. Os preços de um calendário ficam guardados por até 6 horas; as tarifas do próprio dia são atualizadas.

Explorar funciona para “qualquer lugar” (você pode dizer só exterior ou só seu país e informar um orçamento) ou para um país. Regiões como “Europa” não são aceitas.

Uma tarifa pode trazer avisos: **Passagens separadas** (companhias aéreas diferentes em um trecho de uma tarifa do Kiwi.com, então uma conexão perdida pode não ter cobertura; peça “sem passagens separadas” para deixá-las de fora), uma escala com pernoite, uma troca de aeroporto e uma escala de menos de uma hora ou de mais de 8 horas.

Quando você pede voos sem dizer para onde ou quando, o bot mostra um formulário curto: lugares com busca de aeroporto (ou **Qualquer lugar**), datas ou um **Mês inteiro**, viajantes e classe. **Editar busca** em qualquer cartão de voo abre o mesmo formulário já preenchido. Você também pode pedir um orçamento, só certas companhias aéreas ou sem elas, um horário de saída, uma bagagem despachada incluída no preço ou um tempo máximo de viagem.

Quando a resposta vem do Google Flights, o cartão de tarifas também mostra o histórico de preços do Google para a rota em um pequeno gráfico.

**Encomendas** com número da DHL são consultadas no serviço da própria DHL, que é grátis. Para outras transportadoras, o Casama Cloud consulta um serviço de rastreamento: uma consulta que encontra a encomenda custa **US$ 0,02 em créditos**, uma que não encontra nada é grátis, e consultar de novo dentro de uma hora ou atualizar o cartão não custa nada. Cada plano tem algumas consultas pagas por dia (Grátis 3, Plus 15, Pro 40, Max 80). Quando isso não está disponível, o cartão leva à página de rastreamento da própria transportadora.

**Monitorar um preço:** toque em **Monitorar preço** em um cartão de tarifas, no cartão de um hotel ou no cartão de um produto, ou peça ao bot para monitorá-lo. Você pode definir um preço a esperar ou deixar em branco para qualquer queda grande (10% ou mais). O Casama verifica a viagem a cada poucas horas, de graça, e envia uma notificação quando o preço cai, no máximo uma vez por dia. Um monitoramento termina após a data de partida ou em 60 dias; encerre antes no cartão ou em **Configurações > Cartões**. Hotéis e produtos são verificados duas vezes por dia. Um produto é monitorado na Shopify ou na própria página da loja; quando essa página não pode ser lida, o cartão avisa que não dá para monitorá-lo. Um espaço de trabalho pode monitorar 10 preços ao mesmo tempo. A linha de monitoramento do cartão e o cartão de monitoramentos mostram como a tarifa mudou desde que você começou a monitorar. Cada pessoa vê só os próprios monitoramentos, inclusive em um chat compartilhado.

Alguns links de reserva podem ser links de afiliado. Quando são, o cartão avisa que o Casama pode receber uma comissão; o preço que você paga é o mesmo.

Os preços das bolsas de valores têm atraso de cerca de 15 minutos, e os cartões avisam isso. Nada em um cartão é recomendação financeira, e nenhum cartão compra ou vende nada.

## Cidade natal e unidades

Abra **Configurações > Cartões**:

- **Cidade natal** é usada quando você pergunta sem citar um lugar (“vai chover mais tarde?”). Só a cidade fica guardada, nunca seu endereço. Sem ela, os bots usam a cidade principal do seu fuso horário.
- **Unidades** de temperatura, vento, chuva e distância. Até você escolher, elas seguem seu fuso horário.
- **Vermelho indica alta** mostra preços em alta em vermelho, como fazem os mercados da China, do Japão e da Coreia.
- **Fontes de dados** lista os serviços por trás dos cartões, com os respectivos créditos.

## Privacidade

Quando um cartão é criado ou atualizado, o serviço de dados recebe só o que é consultado: um lugar arredondado para cerca de um quilômetro, um código de ação, uma moeda, uma palavra, uma viagem (lugares, datas, quantos viajantes), uma hospedagem (o lugar, as datas, os hóspedes) ou o que você está procurando para comprar e seu país. Ele nunca recebe seu nome, sua conta ou seu chat. Veja [Privacidade e segurança](/guide/privacy).

## Auto-hospedagem

Os cartões ao vivo funcionam sem chaves: tempo, câmbio, cripto, terremotos, tempestades, feriados e referências vêm de serviços públicos gratuitos. Servidores que cobram das pessoas precisam das próprias chaves para alguns deles, porque alguns serviços gratuitos são só para uso não comercial. Veja `LIVE_*` em `.env.example`.

As tarifas aéreas funcionam sem chave pelo servidor MCP do Kiwi.com. Para adicionar o Google Flights, defina `LIVE_SERPAPI_KEY` (uma chave da SerpApi) e mantenha `LIVE_SERPAPI_MONTHLY_CAP` dentro do seu plano da SerpApi; `LIVE_FARES=off` desativa as tarifas. Os monitoramentos de preço não precisam de mais nada; eles usam só o Kiwi.com. Para ganhar com reservas, defina `LIVE_FARES_AFFILIATE_URL` com o link da sua rede de afiliados, com `{url}` onde entra a página de reserva (`LIVE_FARES_AFFILIATE_HOSTS` lista os sites de reserva a que ele se aplica, padrão `kiwi.com`). Para um botão **Comparar no Aviasales** em cada cartão de tarifas, defina `LIVE_FARES_COMPARE_URL` com seu link de afiliado, com `{url}` onde entra a página de busca do Aviasales, por exemplo um link `https://tp.media/r?marker=…&trs=…&p=4114&u={url}` da Travelpayouts.

Os preços de hotéis funcionam sem chave pelo servidor MCP do trivago, e os preços de produtos pelo catálogo da Shopify. Com `LIVE_SERPAPI_KEY` definida, o Google Hotels responde quando o trivago não consegue, e o Google Shopping responde primeiro às buscas de produtos (é a única fonte com todas as lojas de um país); cada busca no Google conta para `LIVE_SERPAPI_MONTHLY_CAP` e, em servidores que cobram, custa créditos ao espaço de trabalho, como uma busca no Google Flights. `LIVE_STAYS=off` e `LIVE_PRODUCTS=off` as desativam; `LIVE_STAYS_ORDER` e `LIVE_PRODUCTS_ORDER` definem a ordem (`trivago`, `google`, `shopify`). A Shopify pergunta quem está chamando: `LIVE_SHOPIFY_PROFILE_URL` indica um arquivo público que informa isso (o do Casama, por padrão). Os monitoramentos de preço de hotéis e produtos usam só as fontes gratuitas. Para ganhar com links, defina `LIVE_STAYS_COMPARE_URL` (um link **Comparar no Booking.com**, um link de afiliado com `{url}`) ou `LIVE_PRODUCTS_AFFILIATE` (links de lojas por host, em JSON); os cartões que têm um avisam isso.

O calendário, o cartão de lugares, a faixa de dias e os toques neles precisam do Kiwi.com (o padrão). Um servidor configurado com `LIVE_FARES_ORDER=serpapi` mantém só o cartão de tarifas e seus detalhes. Não há nada novo para configurar.

O rastreamento de encomendas funciona sem chave: o cartão leva à página de rastreamento da transportadora. Para ter o status ao vivo, defina `LIVE_DHL_KEY` (a API gratuita Shipment Tracking da DHL, em developer.dhl.com, 250 chamadas por dia, para números da DHL), `LIVE_SHIP24_KEY` (Ship24, qualquer transportadora; o plano gratuito tem 100 chamadas por mês, então mantenha `LIVE_SHIP24_MONTHLY_CAP` dentro do seu plano) ou `LIVE_17TRACK_KEY` (17TRACK, pago, qualquer transportadora). Os bots também podem oferecer o servidor MCP de rastreamento gratuito da AfterShip para uso pessoal.
