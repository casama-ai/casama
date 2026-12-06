# Ricariche salvate

Una ricarica salvata ripristina i crediti inclusi del tuo spazio di lavoro. L'amministratore del tuo server può dartene una dopo un disservizio o come gesto di cortesia. Non si può acquistare né guadagnare.

Guarda sotto l'indicatore dei crediti in **Utilizzo** o **Fatturazione**. Il messaggio mostra la scadenza esatta nella tua ora locale. I proprietari dello spazio di lavoro possono scegliere **Usa ricarica** e controllare l'importo della ricarica prima di confermare. Gli altri membri dello spazio di lavoro vedono la ricarica ma non possono usarla.

Una ricarica integra la quota inclusa; usarla quando è quasi piena dà pochi crediti. Non ricarica mai oltre ciò che il periodo ha effettivamente concesso, come la quota più piccola di una prova, e un secondo spazio di lavoro gratuito che non riceve crediti gratuiti non ne riceve nemmeno da una ricarica. Non tocca i crediti acquistati. Con un saldo negativo, parte della ricarica salda prima ciò che è dovuto. I crediti ricaricati scadono alla fine del periodo di fatturazione corrente. Una ricarica può anche azzerare il limite giornaliero dei modelli o ripristinare le ore di computer del mese, se l'amministratore ha incluso queste opzioni. Un limite giornaliero azzerato vale ovunque: chat, chiamate vocali, Casama Link e aggiornamenti. Il proprietario dello spazio di lavoro non può annullare la conferma.

Una campagna in pausa, un budget della campagna esaurito, la quota del periodo dello spazio di lavoro o il fatto che non ci sia ancora nulla da ricaricare possono rendere una ricarica temporaneamente non disponibile; la riga sotto l'indicatore dice quale motivo. La scadenza continua comunque a scorrere. Se sono salvate più ricariche, viene usata per prima quella disponibile che scade prima.

## Per i proprietari dell'istanza

Apri **Admin → Resets**. Abilita le ricariche salvate, imposta la quota del periodo e il limite di ricariche conservabili, poi crea una campagna. Scegli il pubblico, l'inizio e la scadenza, la percentuale di ricarica, un tetto facoltativo per utilizzo, un budget totale facoltativo e le notifiche di arrivo e promemoria. Visualizza in anteprima il numero di destinatari e l'esposizione massima in crediti prima di salvare. Le nuove campagne sono bozze; scegli **Schedule** per avviarle.

I filtri del pubblico si combinano tra loro. Elenchi di piani o di spazi di lavoro vuoti lasciano quei filtri senza restrizioni. L'elenco degli spazi di lavoro viene fissato all'avvio della campagna. Gli spazi di lavoro che hanno già il numero massimo vengono saltati. Nessuna ricarica viene aggiunta a uno spazio di lavoro che si abbona dopo l'avvio.

Le campagne in bozza e programmate si possono modificare completamente. Dopo l'avvio, pubblico e impostazioni di ricarica sono fissi. La pausa ferma l'utilizzo, mentre la scadenza continua a scorrere. L'annullamento ferma tutte le ricariche non usate. Solo le bozze si possono eliminare. Per cambiare il pubblico di una campagna avviata, annullala e creane un'altra.

Finché le ricariche salvate sono disattivate, non viene distribuito nulla: una campagna programmata aspetta e parte appena vengono attivate (se non è scaduta), e una ricarica singola viene rifiutata.

Usa il campo dell'ID dello spazio di lavoro per dare una ricarica singola, caricare la cronologia, ritirare una ricarica non usata o annullare la parte non spesa di una ricarica usata. **Copia CSV** copia l'intera cronologia di controllo filtrata. La cronologia resta anche dopo l'eliminazione di una bozza o di uno spazio di lavoro.

Gli sviluppatori usano `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` con `CASAMA_API_URL` e `CASAMA_ACCESS_TOKEN_FILE` che punta a un file con il token di un proprietario dell'istanza. Usa le stesse autorizzazioni e la stessa traccia di controllo dell'app. Non mettere il token in un argomento del comando. L'endpoint `/v1/admin/limit-resets/events.csv` trasmette l'intero registro filtrato. L'endpoint JSON degli eventi accetta i filtri `campaign_id`, `org_id` e `limit` per esportare una cronologia più mirata.

Il [bot amministratore](./workspaces.md#the-admin-bot) del proprietario dell'istanza può fare tutto questo anche da una chat. Legge senza chiedere; ogni modifica aspetta l'approvazione del proprietario, e una campagna che propone ha sempre un budget totale.

Le ricariche salvate sono nascoste sui server con la fatturazione disattivata.
