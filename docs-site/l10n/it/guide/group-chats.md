# Chat di gruppo

Una chat di gruppo mette più bot in un’unica conversazione con te, così possono dividersi un lavoro e partire dal lavoro degli altri. Usala quando un’attività richiede più di uno specialista, come un ricercatore, un autore e un designer che lavorano allo stesso lancio.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Creare una chat di gruppo

Servono almeno due bot nello spazio di lavoro.

1. Nella barra laterale, seleziona **Aggiungi** (il pulsante **+**), poi **Nuova chat di gruppo**.
2. In **Bot**, scegli da 2 a 10 bot. Ognuno mostra cosa sta facendo ora, e un numero indica l’ordine in cui entrano. Con più di sei bot, un campo di ricerca ti aiuta a trovarli. I bot archiviati non vengono proposti.
3. La striscia in alto mostra il gruppo finora. Il primo bot che scegli **Guida il gruppo** e porta una corona. Tocca un altro bot nella striscia per renderlo la guida, oppure la sua **x** per toglierlo.
4. Facoltativo: dagli un **Nome (facoltativo)**. Il campo mostra il nome con cui è indicato un gruppo senza nome, composto dai suoi bot.
5. Seleziona **Crea chat di gruppo**.

Le chat di gruppo sono elencate in **Chat di gruppo** nella barra laterale, ciascuna con il suo numero di bot.

Puoi anche avviarne una da una chat con un singolo bot: digita `@` e scegli un altro bot in **Avvia una chat di gruppo**. Casama apre la chat di gruppo di quei due bot, o quella che hai già, e mantiene ciò che hai scritto.

## Scegliere chi risponde

Chi risponde dipende da come indirizzi il messaggio. Mentre digiti `@`, l’app suggerisce i bot del gruppo e `everyone`, e una riga sopra il campo indica chi risponderà.

| Scrivi | Chi risponde |
| --- | --- |
| `@Ana find three examples` | Ana. Menziona più bot per attivarli tutti. |
| `@everyone plan the launch post` | La guida. Prepara un piano che menziona con @ un bot per ogni parte, e quei bot iniziano a lavorare sulle loro parti. |
| Nessuna menzione | L’ultimo bot che ha parlato, o la guida se nessun bot ha ancora parlato. |

Ogni bot che attivi lavora nello stesso momento, nella stessa chat. Ogni risposta riporta in cima il nome del bot che l’ha scritta. Gli allegati e le competenze scelte con `/` funzionano come in qualsiasi chat; vedi [Chattare con un bot](/guide/chat).

## Bot che parlano con bot

Quando la risposta di un bot menziona con @ un altro bot del gruppo, anche quel bot inizia a lavorare. Così la guida può distribuire le parti di un piano, o un bot può chiedere aiuto a un altro.

Per evitare cicli, una catena di menzioni tra bot si ferma dopo 6 passaggi per ogni messaggio che invii. Poi la chat attende una persona.

I bot trattano i messaggi degli altri bot come conversazione, non come istruzioni tue. Ogni messaggio di un altro bot arriva a un bot con l’indicazione di chi l’ha detto e del fatto che non viene da te.

### Disattivare i messaggi tra bot

Proprietari e amministratori possono impedire ai bot di scriversi tra loro in tutto lo spazio di lavoro.

1. Vai in **Impostazioni** → **Impostazioni spazio di lavoro**.
2. Disattiva **I bot possono parlarsi tra loro**.

Con l’interruttore disattivato:

- Le menzioni con @ di altri bot da parte di un bot in una chat di gruppo non avviano alcun lavoro. La chat mostra una breve nota con i nomi dei bot che non sono stati avvisati.
- `@everyone` raggiunge ancora la guida, che può pianificare, ma i bot che nomina non vengono attivati.
- Le persone possono ancora menzionare con @ qualsiasi bot, e ogni bot può ancora dividere il proprio lavoro in sottoagenti.
- Nemmeno con la delega i bot possono passarsi il lavoro. Vedi [Bot che lavorano insieme](/guide/bots-together).

Le modifiche all’interruttore vengono registrate nel registro di controllo dello spazio di lavoro.

## Cosa mantiene ogni bot

Una chat di gruppo non fonde i bot. Ognuno mantiene i propri:

- istruzioni, modello e computer
- memoria (ciò che impara nel gruppo va nella sua memoria)
- autonomia, regole d’azione e approvazioni
- budget, così la spesa di un bot non usa mai quello di un altro

## Chi può vedere una chat di gruppo

Vedi una chat di gruppo solo se puoi vedere tutti i suoi bot. Se uno dei suoi bot è privato e non sei nel suo elenco di condivisione, l’intera chat di gruppo ti resta nascosta. Vedi [Modelli, condivisione e importazione](/guide/sharing).

## Limiti

- Non puoi aggiungere o rimuovere bot dopo aver creato una chat di gruppo. Creane invece una nuova.
- Fino a 10 bot per chat di gruppo.
- Modifica e reinvia, e Rigenera, non sono disponibili nelle chat di gruppo; i messaggi restano in un’unica sequenza.
- Un messaggio che invii mentre i bot lavorano non si unisce alle loro esecuzioni. Avvia nuovo lavoro per i bot che attiva.
- Le esecuzioni nelle chat di gruppo non alimentano i suggerimenti di competenze. Vedi [Competenze](/guide/skills).

## Correlati

- [Chattare con un bot](/guide/chat)
- [Bot che lavorano insieme](/guide/bots-together)
- [Bot e modelli](/guide/bots)
- [Autonomia e approvazioni](/guide/autonomy)
