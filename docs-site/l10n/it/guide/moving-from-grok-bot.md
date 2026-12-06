# Passare da Grok Bot a Casama

Questa guida fa corrispondere i concetti di Grok Bot a quelli di Casama e ti accompagna nel trasferimento dei tuoi Bot. Il modo più rapido è incollare la configurazione di ogni Bot in Casama: nome, istruzioni, pianificazioni, competenze e app vengono trasferiti, e tu accedi di nuovo alle sue app. Puoi anche ricreare un Bot a mano.

Casama non è affiliata a xAI né a Grok Bot. Grok Bot è un marchio del rispettivo proprietario.

## Cosa corrisponde a cosa

| In Grok Bot | In Casama | Approfondisci |
| --- | --- | --- |
| Un Bot | Un bot, con istruzioni, modello, memoria, competenze, routine e computer propri | [Bot e modelli](/guide/bots) |
| Un unico computer cloud condiviso da tutti i tuoi Bot | Un computer Linux isolato per ogni bot | [Computer](/guide/computers) |
| Pianificazioni ed eventi | Routine: una volta, ripetute, riunioni, messaggi, GitHub o un webhook | [Routine e attivatori](/guide/routines) |
| Modelli e marketplace dei modelli | La galleria aperta, più Condividi come modello e Importa un bot | [Modelli, condivisione e importazione](/guide/sharing) |
| Bot di team in Slack o Teams | App di chat collegate a un bot, e spazi di lavoro per le persone | [App di chat](/guide/chat-apps), [Spazi di lavoro e team](/guide/workspaces) |
| Un flusso di lavoro che registri una volta | Insegna mostrando: registralo sul computer del bot e diventa una competenza | [Insegna mostrando](/guide/teach) |
| Regole "Chiedi prima" | Il livello di autonomia e le regole sulle azioni di un bot | [Autonomia e approvazioni](/guide/autonomy) |
| Un pacchetto di utilizzo settimanale, poi fatturazione al costo dei token | Crediti su Casama Cloud con un budget per esecuzione e al giorno, oppure le tue chiavi dei modelli in self-hosting | [Utilizzo, budget e piani](/guide/usage) |

## Prima di iniziare

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Scegli dove far girare Casama.** Casama Cloud ha un piano gratuito, e i bot usano modelli scelti da Casama. Sul tuo server porti una chiave di un modello e puoi usare qualsiasi fornitore, un piano ChatGPT o modelli locali. Vedi [self-hosting](/self-hosting/) e [prezzi](https://casama.ai/pricing).
2. **Raccogli ciò che ha ogni Bot.** Da Grok Bot, annota le istruzioni di ogni Bot, le sue pianificazioni, le app che usa e i canali in cui risponde. Se hai condiviso un Bot come modello, la sua configurazione è nel link del modello.
3. **Togli i segreti da ciò che copi.** Non incollare chiavi o password nelle istruzioni. Casama conserva le credenziali separatamente, e queste non viaggiano mai dentro un modello.

## Incolla la configurazione di un Bot

1. In Casama, seleziona **Aggiungi**, poi **Importa un agente**, poi **Incolla la configurazione di un bot**, e scegli **Grok Bot**.
2. **Copia** il prompt e invialo al tuo Grok Bot. Risponde con la sua configurazione in un formato fisso.
3. Incolla l'intera risposta in Casama e seleziona **Avanti**.
4. Controlla nome, istruzioni, routine, competenze e ricordi, togli la spunta a ciò che non vuoi e importa.

Le pianificazioni diventano routine. Gli eventi non vengono trasferiti, e una nota indica per ciascuno l'attivatore Casama più simile. Le righe che sembrano chiavi o password vengono rimosse. Vedi [Incolla la configurazione di un bot](/guide/sharing#paste-a-bot-s-setup) per il formato e per cosa diventa cosa.

Se il tuo Bot non risponde nel formato, incolla invece le sue istruzioni da Grok Bot: diventeranno le istruzioni del nuovo bot.

## Bot a mano

1. Nella barra laterale, seleziona **Aggiungi**, poi **Nuovo bot**.
2. In **Personalità**, scegli un punto di partenza o lascia **Vuoto**, poi incolla le istruzioni di Grok Bot in **Istruzioni**. La galleria ha [bot iniziali](https://gallery.casama.ai/#bot) per i lavori più comuni.
3. Dagli un nome e, su un server self-hosted, scegli una chiave del modello e un modello in **Avanzate**.
4. Imposta quanto spesso chiede prima di agire. I nuovi bot partono con **Chiedi per azioni rischiose**.

La differenza principale: ogni bot ha il proprio computer. In Grok Bot, un unico computer con un solo insieme di file e accessi è condiviso da tutti i Bot di una persona. In Casama il computer, i file e gli accessi di un bot appartengono a quel bot, e puoi guardarlo dal vivo e prendere il controllo. I bot di uno spazio di lavoro che non hanno un computer proprio usano il computer del team dello spazio di lavoro, uno per spazio di lavoro. Vedi [Computer](/guide/computers).

Puoi impostare un tetto di spesa per ogni bot, per esecuzione e al giorno, nel suo profilo. Vedi [Bot e modelli](/guide/bots#budgets-and-run-limits).

## Pianificazioni ed eventi diventano routine

Chiedilo al bot in chat ("Ogni giorno feriale alle 9:00, riassumi la mia casella di posta") e crea la routine da solo, oppure apri il profilo del bot, poi **Routine**, poi **Nuova routine**.

- Una pianificazione diventa **Ripetizione**, o **Una volta** per un singolo orario.
- Un evento diventa **Riunioni** o **Messaggi**, oppure un attivatore webhook o GitHub in **Avanzate**.
- Puoi impostare una routine perché termini in una data o dopo un certo numero di esecuzioni.

Casama non promette una corrispondenza esatta per ogni tipo di evento di Grok Bot. Confronta ciascuno con l'elenco degli attivatori in [Routine e attivatori](/guide/routines). La galleria ha [idee](https://gallery.casama.ai/#routine) di routine, come un piano mattutino o una revisione settimanale.

## I modelli diventano la galleria

Grok Bot condivide un Bot come link che qualcun altro aggiunge come copia. Casama fa lo stesso con **Profilo del bot**, poi **Avanzate**, poi **Condividi come modello**: salva un file o copia un link, valido per 30 giorni. Chi lo riceve vede cosa include, poi lo importa. Chiavi e accessi non sono mai inclusi in un modello.

Per partire invece da un bot, una routine, una competenza o un'app già pronti, sfoglia la [galleria](https://gallery.casama.ai). Gli elementi corrispondenti ai modelli di Grok Bot sono elencati in [Modelli di Grok Bot e gli equivalenti Casama](https://casama.ai/compare/grok-bot-templates).

## I Bot di team in Slack o Teams diventano app di chat

In Casama un'app di chat collega un bot a uno strumento di messaggistica: Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams o Discord.

1. Apri il bot, poi **Profilo del bot**, **Avanzate**, **App di chat**, **Collega un'app di chat**.
2. Scegli Slack o Microsoft Teams e incolla le credenziali della tua app Slack o del tuo bot Azure. L'app di chat mostra un indirizzo webhook da incollare nello strumento.
3. In **Mittenti consentiti**, aggiungi le persone che possono parlare con il bot. Finché non lo fai, non risponde a nessuno.

L'app Slack o Teams la crei tu, perché Casama non ne installa una per te. Ogni thread diventa una conversazione che le persone dello spazio di lavoro vedono anche nell'app Casama. Perché più persone condividano un bot dentro Casama, invitale in uno [spazio di lavoro](/guide/workspaces): di default tutti lì possono chattare con un bot, e puoi rendere un bot privato per le persone che scegli. I ruoli sono Proprietario, Amministratore e Membro. Puoi anche mettere più bot in una [chat di gruppo](/guide/group-chats).

## I flussi di lavoro registrati diventano insegnamento

Grok Bot può imparare un flusso di lavoro da una registrazione. Anche Casama, su un bot con un computer desktop:

1. Apri il computer del bot, poi **Apri vista dal vivo**, poi **Prendi il controllo**.
2. Apri **Altro**, poi **Insegna un'attività**, e svolgi l'attività una volta. Segna tutto ciò che è sensibile come segreto.
3. Tocca **Ferma**. Il bot prepara una bozza di competenza dai tuoi passaggi, e tu la controlli, la salvi e la provi.

Puoi anche salvare i passaggi come sequenza che gira senza il modello. Vedi [Insegna mostrando](/guide/teach).

## L'indirizzo email di un Bot diventa l'indirizzo email di un bot

Grok Bot assegna a ogni account un solo indirizzo, condiviso da tutti i suoi Bot. Casama dà a ogni bot il suo: apri il bot, poi **Profilo del bot** → **Indirizzo email**, e scegli un nome. La posta che mandi tu arriva come un messaggio in chat a cui il bot risponde; quella degli sconosciuti viene conservata, ma non avvia nulla. Gli indirizzi con il segno più (`ada+shop@`) danno a ogni lavoro un canale tutto suo, e le routine possono tenerli d’occhio. Vedi [L’indirizzo email di un bot](/guide/bot-email).

## Cosa cambia

- **Modelli.** Su Casama Cloud il modello lo sceglie Casama. Su un server self-hosted lo scegli tu, per ogni bot.
- **Hosting.** Grok Bot gira solo nel cloud di xAI. Casama gira su Casama Cloud, oppure sul tuo computer o server (gratis per uso personale; licenza a pagamento per le aziende).
- **Spesa.** Casama mostra quanto è costata ogni risposta, e un'esecuzione si ferma quando raggiunge il suo budget.
- **Maturità.** Casama è nuova e ha una community più piccola di Grok Bot.

## Prossimi passi

- Prezzi a confronto: [Prezzi di Grok Bot](https://casama.ai/compare/grok-bot-pricing) e [Grok Bot è gratis?](https://casama.ai/compare/is-grok-bot-free)
- Il confronto completo: [Casama e Grok Bot a confronto](https://casama.ai/compare/casama-vs-grok-bot)
