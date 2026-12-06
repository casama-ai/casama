# Conexões do dispositivo e saúde

As conexões do dispositivo permitem que seus bots usem dados pessoais do seu celular ou computador, como sua agenda, seus contatos e resumos diários de saúde. Use isso quando quiser que um bot planeje de acordo com a sua agenda, procure um contato ou perceba que você dormiu menos que o normal. Os dados são só seus: nem os administradores do espaço de trabalho podem vê-los.

## Compartilhar dados de um aparelho

1. No aparelho, abra **Configurações** → **Avançado** → **Conexões do dispositivo**.
2. Ative um tipo de dado. O aviso de permissão do sistema só aparece nesse momento.
3. Se quiser, defina **Manter por** e **Apenas modelos privados** (veja abaixo).

Cada tipo fica desativado até você ativá-lo. Ativar um tipo ainda não dá acesso a nenhum bot.

## Deixar um bot ler os dados

Na primeira vez que um bot precisa de um tipo de dado, ele pede no chat: “Anna gostaria de usar a sua agenda”. Toque em **Permitir** ou **Agora não**. O bot continua de qualquer forma.

Você também pode permitir um bot antes de ele pedir: em **Conexões do dispositivo**, abra **Avançado** e, abaixo do tipo, toque em **Permitir um bot** e escolha um. Os bots permitidos também aparecem ali. Toque no **×** ao lado de um bot para bloqueá-lo.

As regras:

- Um bot só lê os dados do seu aparelho em execuções que agem por você: os seus próprios chats e as suas próprias rotinas. Um colega conversando com o mesmo bot não recebe nada.
- Você só pode permitir bots aos quais tem acesso.
- Se o seu aparelho esteve online nos últimos 15 minutos, o bot primeiro pede a ele uma leitura nova e espera até 10 segundos. Caso contrário, recebe os resumos guardados mais recentes, com a idade deles.
- Cada leitura aparece na linha do tempo da execução: qual tipo, quantos itens, quais datas e quais aparelhos.
- Os dados do aparelho chegam ao bot marcados como não confiáveis, já que títulos de eventos e textos parecidos vêm de outras pessoas.

## Quando a permissão do celular está desativada

Permitir um bot é uma chave; a permissão do próprio celular é outra. Se o Casama não consegue ler sua localização, agendas, contatos ou dados de saúde porque a permissão do celular está desativada, o bot mostra um cartão com um botão que abre o aviso do sistema ou a página de configurações certa. Se você tocar nele em outro aparelho, seu celular recebe uma notificação: toque nela ali para terminar. Configurações → Permissões lista todas as permissões que o Casama usa no aparelho em que você está.

Três permissões não funcionam como as outras:

- **Saúde no iPhone:** o iOS mostra a janela do Saúde só uma vez e nunca diz a um app quais leituras foram recusadas. Depois disso, **Abrir Saúde** abre o app Saúde: toque na sua foto, depois em **Apps**, depois em **Casama**, e ative o que seus bots podem ler. A linha aparece como ativada assim que o Casama consegue ler seus passos.
- **Saúde no Android:** o app no Google Play ainda não tem Saúde (veja [Dados de saúde](#health-data)). Em uma versão compilada com esse recurso, a linha verifica o que o Health Connect realmente concedeu e oferece instalar o Health Connect quando ele não estiver presente.
- **Localização Sempre no iPhone:** a linha pede **Sempre** além de **Durante o uso**. O iOS oferece essa mudança uma vez; depois disso, a linha abre os Ajustes.

## O que cada plataforma compartilha

| Tipo              | iOS | Android | macOS | Windows | Linux | O que é compartilhado                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Agenda          | Sim | Sim     |       |         |       | Um resumo por dia, de ontem até 30 dias à frente |
| Contatos          | Sim | Sim     | Sim   |         |       | Nomes, números de telefone e endereços de e-mail             |
| Dados de saúde       | Sim | Sim     |       |         |       | Resumos diários e de treinos (veja abaixo)              |
| Lugares            | Sim | Sim     |       |         |       | Chegada e saída de lugares com nome (iOS); em qual lugar com nome você está enquanto o Casama está aberto (Android) |
| Notificações     |     | Sim     |       |         |       | Notificações dos apps que você escolher                     |
| Atividade no computador |     |         | Sim   | Sim     | Sim   | Minutos por app e principais títulos de janelas, por hora      |

O app web não compartilha dados do aparelho. Os resumos da agenda guardam até 100 eventos por dia. Os dados são atualizados quando o app abre ou volta para o primeiro plano.

Lugares e notificações servem principalmente para gatilhos do aparelho, como “quando eu sair do trabalho”. Veja [Rotinas](/guide/routines). A atividade no computador faz parte do contexto do computador. Veja [Seu próprio computador](/guide/companion).

## Bots que adicionam eventos

Um bot pode adicionar um evento à sua agenda. Na autonomia padrão, ele faz isso sem perguntar; coloque o bot em **Perguntar antes de agir** se quiser aprovar cada um. O evento vai para a agenda padrão editável do aparelho visto por último. Se esse aparelho não responder em 20 segundos, o bot é avisado de que o evento será criado quando o aparelho voltar a ficar online.

## Dados de saúde

O Saúde conecta o app Saúde da Apple no iPhone e no iPad. No Android, ele lê o Health Connect, mas o app no Google Play deixa isso de fora por enquanto, e o recurso volta em uma versão futura; uma versão que você mesmo compila o ativa com `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh`. Ele compartilha só resumos, nunca leituras brutas, como uma série de frequência cardíaca ou segmentos de sono. O servidor recusa qualquer outra coisa.

| Resumo | O que contém                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Dia     | Início, fim, minutos e minutos por fase do sono; passos; energia ativa; número de treinos; frequência cardíaca em repouso; variabilidade da frequência cardíaca; peso |
| Treino | Atividade, início, fim, minutos, energia, distância e frequência cardíaca média                                             |

O seu aparelho monta esses resumos sozinho. O sono conta para a manhã em que termina. Os envios cobrem os últimos 7 dias cada vez que o app abre ou volta, então uma manhã perdida é recuperada.

**Monitoramento de ciclo**, **Glicemia** e **Pressão arterial** são chaves separadas em Saúde, desativadas por padrão. As permissões do sistema delas só são pedidas quando você as ativa, e o servidor as descarta a menos que você tenha ativado.

Quando um bot lê dados de saúde, cada dia é comparado com os seus próprios 30 dias anteriores (com pelo menos 5 dias anteriores), em palavras simples: “abaixo do seu normal”, “perto do seu normal” ou “acima do seu normal”. Os bots nunca dão conselhos médicos.

::: warning Dados de saúde e criptografia
No Casama Cloud, os dados de saúde só são guardados quando a criptografia em repouso está ativada em um espaço de trabalho de que você é proprietário. Caso contrário, o envio é recusado com “Os dados de saúde precisam de criptografia em repouso”. Servidores auto-hospedados decidem com `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` ou `off`; `auto` exige criptografia quando a cobrança está ativada). Veja [Privacidade e dados](/guide/privacy).
:::

## Configurações de privacidade por tipo

| Configuração                  | O que faz                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Manter por**             | Por quanto tempo as leituras ficam guardadas: **Apenas ao vivo**, 7, 30 ou 90 dias, ou um ano, quando esse é o padrão |
| **Apenas modelos privados**  | Só bots cujos modelos rodam todos nesta máquina ou em uma rede privada podem ler os dados            |

O padrão é um ano para agenda, contatos e saúde, e 90 dias para lugares e notificações. Com **Apenas ao vivo**, uma leitura nova vai para o bot sem ser guardada.

**Apenas modelos privados** conta todos os modelos da configuração do bot, incluindo os modelos reserva. Cada um precisa usar uma chave cujo endereço seja local ou privado, como `localhost`, uma faixa de IP privada ou um nome `.local` ou `.internal`.

## Desativar e esquecer

- Desativar um tipo exclui as leituras guardadas dele.
- **Esquecer este dispositivo**, em **Seus outros dispositivos**, exclui tudo o que aquele aparelho compartilhou.
- As leituras vencidas são excluídas automaticamente.
- Uma exportação de privacidade inclui seus aparelhos, leituras e permissões de bots, e excluir sua conta remove os dados dos aparelhos na hora.

Cada leitura de aparelho é criptografada em repouso com a chave do espaço de trabalho mais antigo de que você é proprietário e que tem a criptografia ativada, quando houver um.

## Limites

- Lembretes e fotos ainda não têm coletor no app, então não aparecem em **Conexões do dispositivo**. Um bot que pede para adicionar um lembrete não consegue concluir.
- A agenda no macOS, no Windows e no Linux ainda não é coletada.
- Não há atualização em segundo plano para agenda, contatos e saúde. Os dados são atualizados quando você abre o app.
- Nem todos os coletores foram verificados em celulares reais ainda.

## Veja também

- [Rotinas](/guide/routines)
- [Seu próprio computador](/guide/companion)
- [Privacidade e dados](/guide/privacy)
- [Autonomia e aprovações](/guide/autonomy)
