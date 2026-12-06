# Recargas guardadas

Uma recarga guardada reabastece os créditos incluídos do seu espaço de trabalho. O administrador do seu servidor pode dar uma a você depois de uma falha no serviço ou como cortesia. Ela não pode ser comprada nem conquistada.

Procure abaixo do medidor de créditos em **Uso** ou **Cobrança**. A mensagem mostra a validade exata no seu horário local. Os proprietários do espaço de trabalho podem escolher **Usar recarga** e revisar o valor da recarga antes de confirmar. Os outros membros do espaço de trabalho podem ver a recarga, mas não podem usá-la.

Uma recarga completa a franquia incluída; usá-la quando a franquia está quase cheia rende pouco crédito. Ela nunca reabastece além do que o período realmente concedeu, como o valor menor de um teste, e um segundo espaço de trabalho gratuito que não recebe créditos grátis também não recebe nada de uma recarga. Ela não mexe nos créditos comprados. Com saldo negativo, parte da recarga paga primeiro o que está devido. O crédito reabastecido expira no fim do período de cobrança atual. Uma recarga também pode liberar o limite diário de modelos ou reabastecer as horas de computador do mês, quando o administrador incluiu essas opções. A liberação do limite diário vale em todo lugar: chat, chamadas, Casama Link e avisos. A confirmação não pode ser desfeita pelo proprietário do espaço de trabalho.

Uma campanha pausada, um orçamento de campanha esgotado, a franquia do período do espaço de trabalho ou ainda não haver nada para reabastecer podem deixar uma recarga temporariamente indisponível; a linha abaixo do medidor diz o motivo. A validade continua em contagem regressiva. Se houver várias recargas guardadas, a disponível que expira primeiro é usada primeiro.

## Para proprietários de instância

Abra **Admin → Resets**. Ative as recargas guardadas, defina a franquia do período e o limite de recargas guardadas e depois crie uma campanha. Escolha o público, o início e a validade, a porcentagem de recarga, um limite por uso opcional, um orçamento total opcional e as notificações de chegada e de lembrete. Veja uma prévia do número de destinatários e da exposição máxima de créditos antes de salvar. Novas campanhas são rascunhos; escolha **Schedule** para lançá-las.

Os filtros de público se combinam. Listas de planos ou de espaços de trabalho vazias deixam esses filtros sem restrição. A lista de espaços de trabalho é fixada quando a campanha começa. Espaços de trabalho que já têm o número máximo são ignorados. Nenhuma recarga é adicionada a um espaço de trabalho que assina um plano depois do lançamento.

Campanhas em rascunho e agendadas podem ser editadas por completo. Depois do lançamento, as configurações de público e de recarga ficam fixas. Pausar interrompe o resgate, enquanto a validade continua correndo. Cancelar interrompe todas as recargas não usadas. Só rascunhos podem ser excluídos. Para mudar o público de uma campanha lançada, cancele-a e crie outra campanha.

Enquanto as recargas guardadas estão desativadas, nada é distribuído: uma campanha agendada espera e é lançada assim que elas forem ativadas (se ainda não tiver expirado), e uma recarga avulsa é recusada.

Use o campo de ID do espaço de trabalho para dar uma recarga avulsa, carregar o histórico, retirar uma recarga não usada ou desfazer a parte não gasta de uma recarga usada. **Copy CSV** copia todo o histórico de auditoria filtrado. O histórico continua depois que um rascunho ou um espaço de trabalho é excluído.

Desenvolvedores usam `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` com `CASAMA_API_URL` e `CASAMA_ACCESS_TOKEN_FILE` apontando para um arquivo de token do proprietário da instância. Isso usa a mesma autorização e o mesmo registro de auditoria do app. Não coloque o token em um argumento de comando. O endpoint `/v1/admin/limit-resets/events.csv` transmite o log filtrado completo. O endpoint de eventos JSON aceita os filtros `campaign_id`, `org_id` e `limit` para exportar um histórico mais específico.

O [bot de administração](./workspaces.md#the-admin-bot) do proprietário da instância também pode fazer tudo isso por um chat. Ele lê sem perguntar; toda alteração espera a aprovação do proprietário, e uma campanha que ele propõe sempre tem um orçamento total.

As recargas guardadas ficam ocultas em servidores com cobrança desativada.
