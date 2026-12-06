# O que volta para casa

O que um Casama auto-hospedado envia para nós. Suas conversas, arquivos e memória ficam no seu servidor.

## Seu servidor

Todo servidor auto-hospedado, incluindo o do app de desktop, envia por conta própria uma única coisa ao Casama: uma **verificação diária da licença**. Ela leva sua chave de licença (que identifica sua conta do Casama ou sua empresa), o id da instância do seu servidor, a versão do engine e dois números: quantos membros e quantos bots o servidor tem. Nunca nomes, conversas, arquivos ou memória. Ela vai para `api.casama.ai` (`CASAMA_LICENSE_SERVER`) e renova sua chave. Não pode ser desativada enquanto o servidor usa uma chave online. Uma chave empresarial offline não faz essa verificação.

Se uma verificação falhar porque você está offline, nada muda até a chave acabar. Se o Casama revogar uma licença, a próxima verificação coloca o servidor no estado expirado: seus dados continuam legíveis e exportáveis, e as novas execuções de bots param.

Todo o resto que sai do servidor fica desativado, a menos que você ative:

- **Sinal de uso:** desativado por padrão. Com `TELEMETRY=on`, o servidor envia uma vez por semana um id aleatório da instância, a versão do Casama e o número de bots e usuários ativos nos últimos 7 dias.
- **Análise de produto e relatórios de erro:** desativados, a menos que você defina suas próprias chaves. Eles vão para onde você os direcionar.
- **`DO_NOT_TRACK=1`** desativa tudo o que é opcional.

Um sinal de saúde para servidores empresariais está planejado para uma versão futura: versões, digests das imagens, estado das migrações e saúde dos serviços, nunca conversas, arquivos ou memória. Ele virá ativado por padrão, com uma configuração para desativá-lo.

## Coisas que você usa

Estes recursos falam com o Casama ou com terceiros só por causa do que fazem:

| Recurso | O que sai do seu servidor | Como desativar |
| --- | --- | --- |
| A galeria | Baixa o catálogo público de `gallery.casama.ai` e as contagens de uso de `api.casama.ai`. Suas instalações não são enviadas | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | O nome, o endereço e os sinais de vida do servidor | Desativado até você ativar |
| Notificações no celular | Os apps das lojas só recebem notificações pelo relay de push do Casama, então uma notificação para o seu celular passa pelo Casama Cloud no caminho. Nada fica guardado lá: nem os tokens dos dispositivos, nem o texto | Ative as notificações privadas para enviá-las sem o texto |
| [Modelos do Casama Cloud](#casama-cloud-models) | Prompts e respostas dos bots que você trocar, só de passagem | Desativado até um admin ativar |
| [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud) | Comandos de computador e chamadas de modelo | Desativado até você adicionar uma chave |
| [Migrar para o Casama Cloud ou voltar dele](#when-you-move-to-casama-cloud) | O espaço de trabalho inteiro, uma vez | Só quando você inicia uma transferência |
| Modelos | Suas conversas vão para o provedor de modelos que você escolheu. Um modelo local as mantém na sua máquina | Sua escolha de modelo |
| Apps e busca na web | O que um bot envia aos serviços que você conecta | Suas conexões |

Entrar com sua conta do Casama para obter uma licença é um login normal no Casama Cloud, coberto pela nossa [política de privacidade](https://casama.ai/privacy).

## Modelos do Casama Cloud

Desativado até um admin do servidor ativar em **Configurações → Modelos → Casama Cloud**. A partir daí, para os bots e as tarefas que o usam:

- **Passa por ele:** as mensagens que um bot envia ao modelo, e a resposta, passam pelo Casama Cloud até o provedor do modelo. O Casama não as guarda.
- **Fica registrado:** o nome do servidor, o modelo, as contagens de tokens e o custo. Isso aparece na fatura do Cloud do espaço de trabalho que paga e na tela Uso do seu servidor. As chamadas feitas para uma pessoa levam um id opaco, para que um limite diário por pessoa funcione.
- **Também é enviado:** uma verificação diária do plano, do uso restante e das vagas, e o número de membros do servidor, vindo da verificação da licença.
- **Fica em casa:** bots, conversas, memória, arquivos e computadores. As tarefas que mantêm suas próprias chaves, como voz ao vivo, chamadas telefônicas e vídeo, nunca vão para o Casama.

Os membros de um servidor empresarial ou de teste são avisados uma vez, na primeira vez que um bot deles responde pelo Casama Cloud. Desativar interrompe tudo isso na hora. Veja [Modelos do Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Quando você migra para o Casama Cloud

Só quando você inicia uma transferência, o servidor envia o espaço de trabalho para o Casama Cloud, de servidor para servidor, uma vez: bots, conversas e execuções, memória, rotinas, arquivos, apps e os dados deles, plugins, configurações e a pasta pessoal de cada computador. As chaves de modelo e de apps de chat só vão com **Levar minhas chaves** marcado, protegidas para que só o Casama Cloud consiga lê-las. O Casama Cloud então guarda o espaço de trabalho como qualquer outro e o cobra como tal. Voltar para o seu próprio servidor envia tudo no sentido contrário. Veja [Migrar para o Casama Cloud](/self-hosting/move-to-cloud).

## Os apps oficiais

Os apps do Casama conectados ao seu servidor só enviam relatórios de falhas e um sinal anônimo por dia de que “o app foi usado hoje”. Nenhuma tela, nenhum evento, nenhum id de conta. Desativar **Configurações → Privacidade → Compartilhar dados de uso** interrompe esses envios. Veja [Privacidade e segurança](/guide/privacy).

## Veja também

- [Licenças](/self-hosting/licenses)
- [Migrar para o Casama Cloud](/self-hosting/move-to-cloud)
- [Configuração](/self-hosting/configuration#telemetry-and-observability)
- [Privacidade e segurança](/guide/privacy)
