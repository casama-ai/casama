# Pagamenti con approvazione

Un bot può pagare un esercente per te, ad esempio completando il checkout di un ordine su un sito web, con una carta virtuale monouso che approvi ogni volta. Le carte provengono dall'account Stripe Issuing del tuo spazio di lavoro, e il bot non vede mai il numero della carta.

## Configura i pagamenti

I proprietari dello spazio di lavoro collegano i pagamenti una volta sola.

1. In Stripe, assicurati che il tuo account abbia Issuing.
2. In Casama, apri **Impostazioni** → **Impostazioni spazio di lavoro** → **Pagamenti**.
3. Inserisci la tua **Chiave segreta Stripe (con Issuing)**.
4. In Stripe, aggiungi un webhook che punti all'indirizzo mostrato in **Indirizza qui un webhook Stripe**, per gli eventi `issuing_authorization.request` e `issuing_authorization.created`. Incolla il suo **Segreto di firma webhook** in Casama.
5. Compila i dati del titolare della carta: **Nome sulle carte**, email, indirizzo e paese.
6. Imposta i limiti (vedi sotto), poi tocca **Salva**.

Casama controlla la chiave prima di salvare, conserva crittografati la chiave e il segreto di firma, e crea il titolare della carta nel tuo account Stripe.

## Limiti di spesa

| Limite                                 | Predefinito | Cosa limita                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Limite mensile dello spazio di lavoro (USD)**   | $500    | Gli importi approvati per tutti i bot in questo mese   |
| **Limite mensile per bot (USD)**     | $200    | Gli importi approvati per ciascun bot in questo mese      |

I limiti contano gli importi delle carte emesse e usate nel mese di calendario in corso. Una richiesta che supererebbe un limite viene rifiutata prima che esista una carta. La riga **Pagamenti** mostra quanto è stato speso questo mese.

## Come funziona un pagamento

1. Il bot chiede di pagare, indicando esercente, importo, valuta e motivo.
2. Ricevi una scheda di approvazione con l'importo e l'esercente, ad esempio "per 89,50 $". Approvala o rifiutala.
3. Quando approvi, Casama emette una carta virtuale per quell'unico acquisto.
4. Il bot compila il modulo di checkout. Riceve dei segnaposto, non i dati della carta, e Casama inserisce nella pagina il numero reale, la data di scadenza e il codice di sicurezza.
5. Quando l'esercente addebita la carta, Stripe chiede a Casama di approvare l'addebito in tempo reale. Casama approva solo l'addebito corretto, poi annulla la carta.

::: warning I pagamenti chiedono sempre
Ogni pagamento ti chiede prima conferma, qualunque siano il livello di autonomia del bot, i permessi "consenti sempre" o le regole sulle azioni. Scegliere "consenti sempre" su un'approvazione di pagamento non ha alcun effetto.
:::

## Regole delle carte

Ogni carta è:

- **Monouso.** Dopo il primo addebito approvato, la carta viene annullata.
- **Limitata all'importo più il 5%**, per coprire imposte o piccole differenze.
- **Limitata a un'ora.** Le carte non usate vengono annullate automaticamente.
- **Legata all'esercente.** Un addebito viene approvato solo se una parola distintiva del nome dell'esercente approvato compare nel nome dell'esercente dell'addebito, la valuta corrisponde, l'importo rientra nel 5% e la carta è ancora valida.

Alcuni acquisti non sono mai consentiti, e nessuna regola può allentare questo divieto. Casama li rifiuta prima che esista una carta, in base all'esercente e al motivo:

- Titoli, azioni e intermediari finanziari
- Criptovalute
- Carte regalo e carte prepagate
- Trasferimenti di denaro e bonifici
- App di pagamento usate per pagare privati

Come ulteriore protezione, ogni carta blocca anche queste categorie di esercenti: intermediari mobiliari, vaglia, ricariche di carte prepagate e carte regalo, bonifici, istituti finanziari, prelievi di contanti e gioco d'azzardo.

## Dati della carta al sicuro

Il bot gestisce sempre e solo segnaposto. Casama li compila solo:

- negli strumenti che accettano segreti, come la compilazione di un modulo web o una richiesta HTTP,
- per la carta emessa per quella stessa esecuzione, finché è ancora valida.

I valori inseriti vengono ripuliti dall'output degli strumenti, così i dati della carta non raggiungono mai il modello, la cronologia o i log.

## Controlla i pagamenti

La sezione **Pagamenti** nelle impostazioni dello spazio di lavoro elenca le cinque carte più recenti, con importo, esercente, stato e motivo. Gli stati includono emessa, usata, rifiutata, scaduta e annullata.

## Limiti

- I pagamenti funzionano solo con il tuo account Stripe Issuing. Su Casama Cloud non sono disponibili carte emesse da Casama.
- Solo i proprietari possono configurare i pagamenti e cambiare i limiti.
- Il limite per bot vale per tutti i bot. Non c'è ancora un'impostazione per dare a un bot un limite diverso.
- I limiti mensili sono in dollari USA e vengono confrontati con l'importo di ogni carta così come richiesto, senza conversione di valuta.
- La connessione a Stripe segue la documentazione pubblica dell'API di Stripe ed è stata testata con un sostituto, non ancora con un account Issuing reale.

## Correlati

- [Autonomia e approvazioni](/guide/autonomy)
- [App e connessioni](/guide/connections)
- [Utilizzo e budget](/guide/usage)
- [Privacy e dati](/guide/privacy)
