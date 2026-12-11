# App di chat

Le app di chat permettono alle persone di raggiungere un bot dagli strumenti di messaggistica che già usano: Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams e Discord. Il bot risponde nello stesso thread, e ogni conversazione compare anche nell’app Casama. Linear e Jira funzionano allo stesso modo: assegna una issue al bot e risponde con un commento (vedi [Dai a un bot una issue di Linear o Jira](#give-a-bot-a-linear-or-jira-issue)).

## Il bot Telegram di Casama

Su Casama Cloud non ti serve un bot Telegram tuo. Casama ne gestisce uno per tutti, e lo colleghi con un tocco:

1. Apri **Impostazioni** → **App di chat** → **Collega Telegram**, oppure apri un bot, poi **Profilo del bot** → **Avanzate** → **App di chat** → **Usa il bot Telegram di Casama**.
2. Si apre Telegram. Premi **Avvia**. Fallo con il tuo account Telegram: il link collega a te qualunque Telegram lo apra.
3. L’app mostra **Telegram è collegato**.

Oppure inizia da Telegram: scrivi a [@casama_ai_bot](https://t.me/casama_ai_bot) l’email del tuo account Casama. Casama invia un link a quell’indirizzo; aprilo e tocca **Collega** entro 15 minuti. Il bot dà la stessa risposta sia che l’indirizzo abbia un account sia che non ce l’abbia.

### Nuovo su Casama?

Puoi iscriverti da Telegram. Non ti serve prima l’app.

1. Scrivi a [@casama_ai_bot](https://t.me/casama_ai_bot) e invia il tuo indirizzo email.
2. Il bot dice di aver appena inviato un link al tuo indirizzo. Il link collega questo Telegram al tuo account Casama, o ne crea uno se sei nuovo, e funziona per 15 minuti. Il bot dice la stessa cosa sia che l’indirizzo abbia un account sia che non ce l’abbia.
3. Apri il link nell’email. Se sei nuovo, la pagina mostra cosa succederà. Tocca **Configura il mio account**.
4. Casama crea il tuo account, un primo spazio di lavoro (“Lo spazio di Ana”) e un primo bot chiamato Casama, e collega questo Telegram a te. Inizia subito a chattare su Telegram.

Aprire il link da solo non cambia nulla, quindi uno scanner della posta non può configurare niente. Per usare le app in seguito, accedi con lo stesso indirizzo email ([casama.ai/download](https://casama.ai/download)).

Finché la lista d’attesa di Casama Cloud è attiva, toccare il link senza un invito mette invece il tuo indirizzo nella [lista d’attesa](/guide/getting-an-invite). Il bot te lo dice: “Sei nella lista d’attesa di Casama.” Quando vieni ammesso, ti scrive su Telegram. Invia di nuovo la tua email e configura il tuo account.

Hai un codice di invito? Invialo al bot come messaggio (il codice di 6 caratteri di un amico, un codice come SHOWHN-DEC8 o un codice monouso `XXXX-XXXX`), oppure apri un link `t.me/casama_ai_bot?start=CODE`. Il bot dice “Codice di invito accettato”. Poi invia la tua email. Il codice resta valido per un giorno. Un codice esaurito ti porta comunque vicino alla cima della lista d’attesa.

Puoi richiedere 3 email all’ora da un account Telegram e 3 al giorno per un indirizzo. Gli indirizzi email usa e getta non ricevono email.

Dopo di che:

- I tuoi messaggi vanno nella tua chat **Generale** con il bot, la stessa chat dell’app, così puoi continuare in entrambi i posti. Le risposte tornano su Telegram solo per i messaggi che hai inviato da Telegram.
- I pulsanti **Approva** e **Rifiuta** compaiono in Telegram quando il bot ha bisogno del tuo OK. Le esecuzioni avviate da Telegram chiedono sempre come al solito, anche quando lo spazio di lavoro ha l’accesso completo attivo.
- Foto, file e messaggi vocali funzionano in entrambe le direzioni.
- Con più di un bot, inizia un messaggio con **@Nome** per inviarlo una volta a un altro bot, oppure invia **/bots** per cambiare. Ogni risposta inizia poi con il nome del bot.
- **/stop** ferma ciò che il bot sta facendo. **/help** elenca i comandi. **/disconnect** (oppure **Impostazioni** → **App di chat** → **Scollega Telegram**) lo scollega; la cronologia della chat resta.
- Un account Telegram appartiene a un solo account Casama. Collegarlo di nuovo da un altro account o spazio di lavoro lo sposta.
- Chi non si è collegato riceve una breve nota su come collegarsi o iscriversi, e nient’altro.

I server self-hosted possono gestire un proprio bot condiviso, con la stessa procedura di iscrizione secondo le regole del server (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` la disattiva). Crea un bot con @BotFather e imposta `TELEGRAM_HOSTED_BOT_TOKEN` e `TELEGRAM_HOSTED_WEBHOOK_SECRET` (una qualsiasi stringa casuale di almeno 16 caratteri). Senza, collega un tuo bot per ogni bot come descritto sotto.

## Scrivi a Casama: get@casama.app

Su Casama Cloud puoi iniziare anche via email. Scrivi a **get@casama.app** su qualsiasi cosa, da qualsiasi app di posta. Non c’è nulla da installare.

1. Casama risponde una volta, nello stesso thread, con un pulsante **Configura il mio account**.
2. Toccalo, poi tocca **Configura il mio account** nella pagina che si apre. Casama crea il tuo account, un primo spazio di lavoro e un bot chiamato Casama, e poi risponde all’email che hai inviato.
3. Dopo di che, scrivi a get@casama.app quando vuoi. La posta dal tuo indirizzo va nella tua chat Generale con Casama, la stessa chat dell’app, e la risposta torna via email. I file che alleghi arrivano insieme, e i file che il bot crea vengono allegati alla sua risposta.

Hai già un account Casama? Scrivi dal suo indirizzo email. Casama risponde invece con un pulsante **Collega**; toccalo una volta, e quell’indirizzo è collegato.

- **Un altro bot:** inizia l’oggetto o la prima riga con il suo nome, come `@Max what's on today?`.
- **Approvazioni:** quando un bot ha bisogno del tuo OK, la richiesta aspetta nell’app. Una risposta “sì” via email non approva nulla.
- **Chi riceve risposta:** Casama risponde solo alla posta il cui dominio di invio la conferma (SPF, DKIM o DMARC), mai alle risposte automatiche o alle mailing list, e invia al massimo un’email di configurazione al giorno (tre a settimana) a un indirizzo. Nessuno può far scrivere Casama a un indirizzo che ha solo digitato.
- **Lista d’attesa:** finché la lista d’attesa di Casama Cloud è attiva, il tocco mette un nuovo indirizzo nella lista d’attesa. Casama gli invia un nuovo link quando vieni ammesso. Metti un codice di invito nell’oggetto della tua prima email per saltare la fila.
- **Stop:** rispondi `stop` a una qualsiasi email di Casama, oppure scrivi all’assistenza per scollegare l’indirizzo.

I server self-hosted con posta in hosting possono offrire lo stesso: imposta `EMAIL_SIGNUP_NAME` (ad esempio `get`) e, se vuoi, `EMAIL_SIGNUP_DAILY_MAX` (email di configurazione al giorno, 300 per impostazione predefinita).

## WhatsApp (agente personale)

Collega il tuo account WhatsApp a un bot con la funzione nativa **Agenti di terze parti** di WhatsApp ([Assistenza WhatsApp](https://faq.whatsapp.com/1022679690578731/)): non servono un account Meta Business, un ID del numero di telefono o un URL webhook pubblico:

1. In WhatsApp vai su **Impostazioni** → **Agenti** → **Aggiungi un agente**, dagli un nome (e, se vuoi, una foto) e tocca **Aggiungi**. *(Disponibile nei paesi supportati; fino a 5 agenti per account WhatsApp.)*
2. Apri la chat del nuovo agente, tocca **Info chat** → **Chiave API** e copia la chiave.
3. In Casama apri il bot → **Profilo del bot** → **Avanzate** → **App di chat** → **Collega WhatsApp**, incolla la chiave API e tocca **Collega WhatsApp**.
4. Scrivi un messaggio al tuo nuovo agente in WhatsApp.

Poi:

- Solo tu puoi scrivere al tuo agente (chat 1:1, niente gruppi). I tuoi messaggi arrivano nella chat **Generale** del bot, e le risposte tornano su WhatsApp solo per i messaggi che hai inviato da WhatsApp.
- Foto, audio, video e documenti funzionano in entrambe le direzioni (fino a 5 MB per le immagini e 16 MB per gli altri file).
- Quando un passaggio richiede la tua approvazione, Casama ti invia una notifica push e un breve messaggio su WhatsApp, così puoi controllarlo nell'app.
- Se rigeneri la chiave in WhatsApp o reinstalli WhatsApp, apri il canale WhatsApp in **App di chat** e tocca **Aggiorna chiave API**.
- **Nota sulla privacy:** le conversazioni con agenti di terze parti sono gestite da Meta per conto dell'agente e non sono protette dalla crittografia end-to-end.

Ti serve invece un numero aziendale per più clienti? Tocca **+** in **App di chat**, scegli **WhatsApp** e passa a **Business Cloud API (webhook)**.

## Casama su Messenger

Su Casama Cloud puoi anche scrivere alla Pagina Facebook di Casama su Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama dice di essere un assistente IA e ti chiede il tuo indirizzo email.

1. Invia il tuo indirizzo email nella chat. Casama ti invia un link valido per 15 minuti: **Configura il mio account** per un nuovo indirizzo, **Collega** per uno che ha già un account. La risposta nella chat è la stessa in entrambi i casi.
2. Tocca il pulsante nella pagina che il link apre. Casama crea l’account se serve e collega il tuo account Messenger.
3. I tuoi messaggi vanno poi nella tua chat Generale con il bot, e le sue risposte tornano su Messenger. Foto e file funzionano in entrambe le direzioni.

- Inizia un messaggio con **@Nome** per inviarlo una volta a un altro bot.
- Le approvazioni aspettano nell’app. Invia **stop** o **disconnect** per scollegarti.
- Messenger permette a una Pagina di rispondere solo entro 24 ore dal tuo ultimo messaggio, quindi aggiornamenti e avvisi non arrivano su Messenger.
- Un account Messenger appartiene a un solo account Casama. Collegarlo da un altro account lo sposta.

I server self-hosted possono gestire un proprio bot per Pagine: crea un’app Meta con il prodotto Messenger, collega una Pagina e imposta `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` e `MESSENGER_HOSTED_VERIFY_TOKEN` (una qualsiasi stringa casuale di almeno 16 caratteri). Punta il webhook dell’app a `https://<your server>/hooks/messenger/hosted` con quel token di verifica, iscritto a `messages` e `messaging_postbacks`.

## Come funziona

- Ogni app di chat è collegata a un solo bot.
- Un bot risponde solo alle persone nell’elenco **Mittenti consentiti** dell’app di chat. I messaggi di chiunque altro non ricevono risposta e vengono registrati nell’**Attività** dell’app di chat come “Ignorato: non è nell’elenco consentiti”.
- Ogni thread esterno diventa una conversazione Casama, intitolata con l’app e il mittente o l’oggetto, come “Telegram: Ana”. I messaggi successivi in quel thread continuano la stessa conversazione.
- Ogni messaggio arriva al bot preceduto dalla sua provenienza, come `(Telegram, from Ana)`, e avvia un’esecuzione. Quando il bot dice qualcosa prima di mettersi al lavoro (“Ci penso io, sto ritagliando.”), quella riga va subito nel thread; quando l’esecuzione finisce, segue la risposta finale. I thread email sono l’eccezione: l’email riceve solo la risposta finale completa (con i file allegati), più una breve email “ci sto lavorando” se un lavoro dura più di 60 secondi.
- Se un’app consegna lo stesso messaggio due volte (Slack, ad esempio, riprova dopo qualche secondo), il bot risponde una volta sola.
- La conversazione appartiene alla persona che ha collegato l’app di chat, e le esecuzioni agiscono per suo conto. Quella persona vede queste chat nell’app.

## Collega un’app di chat

Per collegare un’app di chat devi gestire il bot.

1. Apri il bot, poi **Profilo del bot** → **Avanzate** → **App di chat**.
2. Tocca **Collega un’app di chat**.
3. Scegli l’**App** e dai alla connessione un **Nome**.
4. Incolla le credenziali dalle impostazioni sviluppatore dell’app (vedi la tabella sotto). Vengono conservate cifrate e non vengono più mostrate.
5. In **Mittenti consentiti**, aggiungine uno per riga: indirizzi email (o `*@example.com` per un intero dominio), numeri di telefono o ID utente. Puoi lasciarlo vuoto e aggiungere persone in seguito; fino ad allora il bot non risponde a nessuno.
6. Tocca **Aggiungi**.
7. Casama mostra l’**Indirizzo webhook**. Incollalo nelle impostazioni webhook dell’app. Telegram è l’eccezione: Casama imposta il webhook per te.

| App       | Cosa incolli                                                                  | Dove va il webhook                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Token bot** da @BotFather                                                   | Impostato automaticamente                                          |
| Email     | **Indirizzo email**, **Chiave API** di Resend e il **Segreto di firma** del webhook     | Un webhook in entrata di Resend per le email ricevute                |
| SMS       | **Numero di telefono**, **Account SID** e **Token di autenticazione** di Twilio                     | Il webhook dei messaggi in arrivo del numero in Twilio            |
| Slack     | **Token bot** e **Segreto di firma**                                            | Request URL di Event Subscriptions, iscritto a `message.im`, `app_mention`, `reaction_added` e `reaction_removed` |
| WhatsApp  | **ID numero di telefono**, **Token di accesso** e **App secret** dalla Cloud API      | URL di callback del webhook Meta, con il **Token di verifica**       |
| Messenger | **Token di accesso pagina** e **App secret**                                        | URL di callback del webhook Meta, con il **Token di verifica**       |
| Feishu    | **ID app**, **App secret**, **Chiave di crittografia** e **Token di verifica**          | Il request URL della sottoscrizione agli eventi dell’app                   |
| iMessage  | Niente; scegli il tuo **Mac**                                                      | Nessuno                                                       |
| Microsoft Teams | L’**ID app** e il client secret (**App secret**) del bot Azure             | L’endpoint di messaggistica del bot Azure                         |
| Discord   | **ID app** (application id), **Chiave pubblica** e **Token bot**                   | L’Interactions Endpoint URL dell’applicazione                |
| Linear    | **L’ID utente del bot nel tracker**, una **Chiave API** e il **Segreto di firma** del webhook | Un webhook di Linear per issue e commenti           |
| Jira      | **Indirizzo sito (https://…)**, **Email account**, **L’ID utente del bot nel tracker**, una **Chiave API** (token API) e il **Segreto di firma** del webhook | Un webhook di Jira per issue creata, issue aggiornata e commento creato |

Per WhatsApp e Messenger, Casama genera un **Token di verifica** per la configurazione di Meta e lo mostra una sola volta, subito dopo il collegamento. Copialo in quel momento.

Le richieste di ogni app vengono verificate prima che succeda qualsiasi cosa: il token segreto di Telegram, la firma in stile Svix sull’email, la firma di Twilio sugli SMS, le richieste firmate di Slack, l’`X-Hub-Signature-256` di Meta, la firma delle richieste di Feishu, il token firmato di Microsoft su Teams, la firma Ed25519 di Discord, `Linear-Signature` e l’`X-Hub-Signature` di Jira. Una richiesta che non supera la verifica viene rifiutata. Feishu deve avere una chiave di crittografia impostata; Casama decifra i suoi messaggi.

::: tip
Non sai che aspetto abbia l’ID di un mittente? Collega l’app con **Mittenti consentiti** vuoto, poi chiedi a quella persona di scrivere al bot. Il messaggio compare in **Attività** come ignorato, con il suo ID. Tocca **Consenti** sul messaggio per aggiungerla a **Mittenti consentiti**.
:::

## Mittenti consentiti

La corrispondenza è esatta e non distingue maiuscole e minuscole. `*@example.com` corrisponde a qualsiasi indirizzo email di quel dominio.

| App       | Usa                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | L’ID utente numerico Telegram della persona                                  |
| Email     | Il suo indirizzo email, o `*@example.com`                                |
| SMS       | Il suo numero di telefono in formato internazionale, come `+13125550123`     |
| Slack     | Il suo ID utente Slack                                                    |
| WhatsApp  | Il suo numero WhatsApp come lo invia Meta: solo cifre, senza `+`            |
| Messenger | Il suo ID mittente specifico della pagina                                            |
| Feishu    | Il suo open id                                                          |
| iMessage  | Il numero di telefono o l’indirizzo email da cui scrive                    |
| Microsoft Teams | Il suo object id di Microsoft Entra                                  |
| Discord   | Il suo ID utente Discord                                                  |
| Linear    | Il suo ID utente Linear                                                   |
| Jira      | Il suo account id Atlassian                                             |

Per cambiare l’elenco in seguito, tocca l’app di chat nella schermata **App di chat**, modifica **Mittenti consentiti** e tocca **Salva**.

In un’app di chat email con il tuo indirizzo, i mittenti consentiti vengono confrontati con la riga Da. Il webhook di Resend non contiene i risultati della verifica del mittente, quindi Casama legge i risultati che la sua API per le email ricevute riporta quando recupera il corpo del messaggio, e il bot segnala in Attività quando il dominio del mittente non è stato confermato. L’[indirizzo in hosting](/guide/bot-email) di un bot invece rifiuta la posta non confermata, anziché limitarsi a segnalarla.

## Thread e risposte

| App       | Una conversazione per                                         | Come torna la risposta                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Chat, o ogni argomento in un gruppo con argomenti                   | Un messaggio nella stessa chat, nello stesso argomento |
| Email     | Mittente più oggetto (`Re:` e `Fwd:` vengono ignorati)           | Un’email di risposta con `Re:` e le intestazioni di thread |
| SMS       | Numero di telefono                                                 | Un SMS                                |
| Slack     | Thread di Slack                                                 | Una risposta in quel thread                        |
| WhatsApp  | Numero di telefono                                                 | Un messaggio WhatsApp                            |
| Messenger | Mittente                                                       | Un messaggio Messenger                           |
| Feishu    | Chat                                                         | Un messaggio nella stessa chat                    |
| iMessage  | Contatto                                                       | Un iMessage dal tuo Mac                     |
| Microsoft Teams | Chat di Teams o conversazione di canale                     | Una risposta nella stessa conversazione              |
| Discord   | Canale                                                      | Una risposta al comando `/ask`, o un messaggio nel canale dopo 15 minuti |
| Linear    | Issue                                                        | Un commento sulla issue                        |
| Jira      | Issue                                                        | Un commento sulla issue                        |

Le risposte vengono inviate nel formato di ciascuna app, così grassetto, link, elenchi e codice si vedono correttamente invece dei simboli `**` e `#`: Telegram ed email ricevono testo formattato, Slack e WhatsApp i loro segni di formattazione, Jira il suo formato di documento, e SMS, iMessage, Messenger e Feishu testo semplice pulito con i link scritti come “testo (url)”. Discord, Teams e Linear mostrano il Markdown così com’è. Le tabelle diventano testo allineato dove l’app non le supporta.

Mentre il bot lavora, Telegram e Messenger mostrano che sta scrivendo. In Telegram, una reazione 👀 sul tuo messaggio indica che è arrivato (su Slack succede lo stesso con una reazione a forma di occhi).

Le risposte lunghe vengono inviate in più parti, divise a un paragrafo, una riga, una frase o una parola, così non si taglia nulla. Ogni parte rientra nel limite dell’app: 1.600 caratteri su SMS, 2.000 su Messenger e Discord, 4.096 su Telegram e WhatsApp, 10.000 su Feishu, 25.000 su Teams, 39.000 su Slack, 30.000 su Jira e 50.000 su Linear.

## File, foto e messaggi vocali

I file funzionano in entrambe le direzioni, come nell’app Casama.

- **Dal bot:** immagini, video, audio e file contenuti in una risposta arrivano nella chat dopo il testo, come foto, video e documenti dove l’app li supporta. Questo vale per i contenuti multimediali che il bot crea e per i file del suo computer a cui la risposta rimanda. Con un solo file e una risposta breve, il testo diventa la didascalia del file. Una risposta invia fino a 10 file.
- **Quando un’app non può accettare un file** (troppo grande, di un tipo che rifiuta o più di 10), il bot invia invece un link al file, con nome e dimensione. Gli SMS inviano le immagini fino a 5 MB tramite MMS e tutto il resto come link. Teams mostra in chat le immagini fino a 1 MB e invia gli altri file come link.
- **Al bot:** foto, file e messaggi vocali che le persone inviano vengono salvati come allegati nell’app, così il bot può guardare un’immagine o leggere un PDF. Ogni file può arrivare a 25 MB (il limite di Telegram per i bot è di 20 MB), fino a 10 per messaggio, e contano nella quota giornaliera di allegati (300 file e 1 GB) della persona che ha collegato l’app di chat. Un file che non riesce ad arrivare raggiunge comunque il bot come nota che dice quale file e perché. Sticker, posizioni e contatti non vengono ancora inoltrati.
- **I messaggi vocali** vengono anche trasformati in testo quando lo spazio di lavoro può trascriverli, così il bot risponde a ciò che è stato detto.
- **Su Discord**, aggiungi al comando slash un’opzione di allegato facoltativa per inviare un file al bot.

Al bot viene detto in quale app di chat si trova, e che i suoi file vengono consegnati lì.

**Sui link:** un link a un file funziona per chiunque lo abbia, senza accedere, per 7 giorni. Va sempre e solo nella chat per cui è stato creato. Eliminare il file in Casama disattiva i suoi link.

Se una risposta non può essere inviata, l’errore compare sull’app di chat nell’elenco e nella sua **Attività**.

## Reazioni

Le reazioni funzionano in entrambe le direzioni su Telegram, Slack e WhatsApp:

- **In entrata:** quando qualcuno nell’elenco consentiti reagisce a un messaggio nell’app di chat, la reazione compare su quel messaggio nella chat di Casama, con il nome che ha nell’app di chat. Il bot la vede la prossima volta che lavora nella chat. Se la reazione viene tolta lì, viene tolta anche in Casama. Le reazioni ai messaggi inviati prima dell’arrivo di questa funzione non vengono abbinate.
- **In uscita:** quando il bot reagisce a un messaggio, la reazione viene aggiunta allo stesso messaggio nell’app di chat. Telegram consente solo il proprio set di emoji per le reazioni: 😂 viene inviata come 🤣 e 😮 come 😱, e un’emoji senza un equivalente vicino non viene inviata lì (compare comunque in Casama).

Note per ciascuna app:

- **Telegram:** nei gruppi, le reazioni arrivano al bot solo se è amministratore. Le app di chat collegate prima dell’arrivo delle reazioni vengono aggiornate al prossimo messaggio in arrivo.
- **Slack:** la tua app Slack ha bisogno dello scope `reactions:read` e degli eventi bot `reaction_added` e `reaction_removed`. L’app Slack di Casama li richiede; gli spazi di lavoro che l’hanno installata prima devono installarla di nuovo.
- **WhatsApp:** le reazioni arrivano come messaggi di reazione di WhatsApp; niente da configurare.

Discord, Messenger, Teams, Feishu, iMessage, email, SMS, Linear e Jira non trasmettono le reazioni.

## Bot che scrivono per primi

Un bot può iniziare un nuovo messaggio tramite una delle sue app di chat, ad esempio per dirti che un lavoro lungo è finito. Può scrivere solo alle persone nell’elenco consentiti di quell’app di chat, e l’invio è un’azione ad alto rischio, quindi con l’autonomia predefinita ti chiede prima. Vedi [Autonomia e approvazioni](/guide/autonomy).

## Routine sui messaggi

Una routine può partire quando arriva un messaggio corrispondente. Filtra per app di chat, mittente (`*@example.com` funziona), oggetto o testo del messaggio. Senza un filtro sul mittente, una routine sente solo le persone nell’elenco consentiti dell’app di chat. Con un filtro, sente anche quel mittente quando non è nell’elenco: ad esempio, una routine può archiviare ogni fattura che un fornitore invia via email, anche se il fornitore non può chattare con il bot. Un messaggio che avvia una routine non riceve anche una risposta. Nel pannello della routine, scegli **Messaggi**. Vedi [Routine](/guide/routines).

## Approvazioni nella chat

Quando un’esecuzione avviata da Telegram, Slack o Discord ha bisogno della tua approvazione, la richiesta viene pubblicata anche nella chat con i pulsanti **Approva** e **Rifiuta**. Solo le persone nell’elenco consentiti dell’app di chat possono premerli; la decisione conta come presa dalla persona che ha collegato l’app di chat, e i pulsanti vengono sostituiti dal nome di chi ha approvato o rifiutato. La notifica abituale e la scheda nell’app continuano a funzionare. In Telegram non c’è niente da configurare: Casama chiede direttamente a Telegram le pressioni dei pulsanti. In Discord le pressioni arrivano allo stesso Interactions Endpoint URL dei comandi.

## Slack

In Slack, le persone possono scrivere direttamente al bot o @menzionarlo in un canale. La menzione viene rimossa prima che il bot legga il messaggio. Una reazione a forma di occhi sul messaggio indica che è arrivato.

Quando un’esecuzione avviata da un thread di Slack ha bisogno della tua approvazione, la richiesta viene pubblicata anche in quel thread con i pulsanti **Approva** e **Rifiuta**. Solo le persone nell’elenco consentiti dell’app di chat possono premerli; la decisione conta come presa dalla persona che ha collegato l’app di chat, e il messaggio dice poi chi ha approvato o rifiutato. La notifica abituale e la scheda nell’app continuano a funzionare. Quando invece decidi nell’app Casama (o la richiesta scade), il thread riceve una riga che lo dice, come “Approvato in Casama da Oliver.” I passaggi ad alto rischio non hanno mai pulsanti in un’app di chat: si decidono in Casama.

Le app di chat non possono mostrare le schede che un bot disegna nell’app Casama. Quando la risposta di un bot ne contiene una, l’app di chat riceve invece le sue parole: la domanda, le opzioni contrassegnate da lettere e cosa rispondere.

Per usare i pulsanti con la tua app Slack, attiva **Interactivity** nelle impostazioni dell’app Slack e imposta il suo request URL sull’**Indirizzo webhook** seguito da `/interact`. Dai al token del bot gli scope `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` e `reactions:write`, e iscriviti agli eventi bot `app_mention`, `message.im`, `reaction_added` e `reaction_removed`.

### Installa l’app Slack di Casama

Un server può gestire una propria app Slack, così le persone collegano Slack con un clic invece di incollare un token del bot. Chi gestisce il server registra l’app Slack e imposta `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` e `SLACK_SIGNING_SECRET`. Gli indirizzi dell’app Slack, sull’indirizzo API pubblico del server, sono:

| Impostazione Slack              | Indirizzo                |
| -------------------------- | ---------------------- |
| URL di reindirizzamento OAuth         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| Request URL di Interactivity  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` restituisce l’indirizzo di accesso di Slack. Dopo che lo hai approvato in Slack, l’app di chat viene creata per quel bot, con te nel suo elenco consentiti. Ogni spazio di lavoro Slack parla con un solo bot Casama tramite l’app del server; installarla di nuovo per un altro dei tuoi bot la sposta. Se lo spazio di lavoro parla già con il bot di qualcun altro (un altro account, o quello di un collega), l’installazione viene rifiutata e non cambia nulla: prima quella persona deve rimuovere Slack dalle app di chat del suo bot. Senza quelle impostazioni, la richiesta risponde che il server non ha un’app Slack, e colleghi la tua app Slack con un token del bot come descritto sopra. Nell’app, è **Aggiungi a Slack** in cima alle **App di chat** di un bot. Un manifest pronto per l’app Slack si trova in `infra/slack/` nel repository.

All’inizio puoi parlare con il bot solo tu. Aggiungi gli ID utente Slack dei colleghi all’elenco consentiti, oppure apri l’app di chat e attiva **Chiunque in questo spazio di lavoro Slack**: così tutti in quello spazio di lavoro Slack possono parlargli, ma non gli ospiti di altri spazi di lavoro in un canale condiviso (Slack Connect). I pulsanti di approvazione funzionano comunque solo per le persone nell’elenco consentiti.

## Microsoft Teams

Le persone scrivono al bot nelle chat e nei canali di Teams. In un canale, @menzionalo; la menzione viene rimossa prima che il bot legga il messaggio.

1. In Azure, crea un bot Azure e un client secret per esso.
2. In Casama, collega **Microsoft Teams** con l’**ID app** del bot e il client secret come **App secret**.
3. Incolla l’**Indirizzo webhook** come endpoint di messaggistica del bot Azure, e aggiungi il canale Teams al bot Azure.

## Discord

### Il bot Discord di Casama

Su Casama Cloud non ti serve un’applicazione Discord tua. Casama ne gestisce una per tutti.

1. Apri **Impostazioni** → **App di chat** → **Collega Discord**, oppure **App di chat** di un bot → **Usa il bot Discord di Casama**.
2. L’accesso a Discord si apre nel browser. Autorizza Casama. In questo modo i comandi di Casama vengono aggiunti al tuo account Discord; il bot non viene aggiunto a nessun server.
3. Il bot Casama ti invia un messaggio diretto. Rispondi lì come faresti con una persona.

Oppure inizia da Discord: aggiungi Casama al tuo account Discord con il suo [link di installazione](https://discord.com/oauth2/authorize?client_id=1575022225692827819) (o **Add App** sul profilo del bot Casama), poi invia al bot l’email del tuo account Casama, in un messaggio diretto o come domanda di `/ask`. Casama invia un link a quell’indirizzo; aprilo e tocca **Collega** entro 15 minuti. Il bot dà la stessa risposta sia che l’indirizzo abbia un account sia che non ce l’abbia.

#### Nuovo su Casama?

Puoi iscriverti da Discord senza l’app. Invia al bot Casama il tuo indirizzo email allo stesso modo. Il link che Casama ti invia configura il tuo account: tocca **Configura il mio account** e Casama crea il tuo account, un primo spazio di lavoro e un primo bot chiamato Casama, e collega a te questo account Discord. Finché la lista d’attesa di Casama Cloud è attiva, il link senza invito aggiunge il tuo indirizzo alla [lista d’attesa](https://casama.ai/waitlist); Casama ti scrive quando vieni ammesso, e allora invii di nuovo la tua email al bot. Il bot invia al massimo 3 email all’ora a un account Discord e 3 al giorno a un indirizzo, e nessuna agli indirizzi usa e getta.

I tuoi messaggi vanno nella tua chat **Generale**, la stessa dell’app. Puoi anche usare **/ask** ovunque in Discord (un server, un altro messaggio diretto): solo tu vedi la risposta, a meno che non attivi la sua opzione **share**. Inizia un messaggio con **@Nome** per inviarlo una volta a un altro bot. **/bots** sceglie con quale bot parli, **/stop** ferma ciò che sta facendo, **/help** elenca i comandi e **/disconnect** scollega Discord. Quando un bot ha bisogno del tuo OK, nel messaggio diretto compaiono i pulsanti **Approva** e **Rifiuta**. Le esecuzioni avviate da Discord chiedono sempre, anche quando lo spazio di lavoro ha l’accesso completo attivo.

Un account Discord appartiene a un solo account Casama; collegarlo di nuovo da un altro account lo sposta. Se Discord non permette al bot di scriverti per primo (a volte serve un server in comune), `/ask` funziona comunque, e aggiungere Casama al tuo account con il link di installazione permette al bot di raggiungerti.

Per offrire lo stesso sul tuo server, registra un’applicazione Discord (i passaggi sono in `infra/discord/` nel repository) e imposta `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` e `DISCORD_BOT_TOKEN` sull’API e sul worker. Il worker tiene aperta una connessione Gateway per i messaggi diretti; con più worker, solo uno la mantiene.

### La tua applicazione Discord

Discord consegna i messaggi normali solo ai bot che tengono aperta una connessione attiva, cosa che un server webhook non fa. Per questo le persone parlano con il tuo bot tramite un comando slash, come `/ask`, con un’opzione di testo per la domanda.

1. Nel Discord Developer Portal, copia l’**Application ID** e la **Public key** dell’applicazione, e il token del bot.
2. In Casama, collega **Discord** inserendoli come **ID app**, **Chiave pubblica** e **Token bot**.
3. Incolla l’**Indirizzo webhook** come **Interactions Endpoint URL** dell’applicazione.
4. Registra un comando slash per l’applicazione con un’opzione di tipo stringa.

Discord mostra “sta pensando…” mentre il bot lavora. La risposta arriva come risposta al comando se è pronta entro 15 minuti, altrimenti come messaggio nel canale.

## Dai a un bot una issue di Linear o Jira

Collega Linear o Jira come app di chat e potrai affidare una issue a un bot come faresti con un collega.

- **Assegna una issue** all’utente del tracker che rappresenta il bot, oppure creala già assegnata. Il bot inizia a lavorare con il titolo e la descrizione della issue.
- **Commenta** una issue assegnata al bot per continuare la conversazione. Ogni issue è una conversazione Casama, quindi il bot mantiene il contesto.
- **La risposta del bot** viene pubblicata come commento sulla issue. Le modifiche fatte dal bot stesso vengono ignorate, così non risponde ai propri commenti.

Chi assegna le issue o commenta deve essere nell’elenco **Mittenti consentiti**, con il proprio ID utente Linear o account id Atlassian.

### Linear

1. Crea un utente Linear per il bot e copia il suo ID utente. Crea una **API key** personale per quell’utente; il bot la usa per commentare.
2. Nelle impostazioni di Linear, aggiungi un webhook per **Issues** e **Comments** che punti all’**Indirizzo webhook**, e copia il suo segreto di firma.
3. In Casama, collega **Linear** con **L’ID utente del bot nel tracker**, la **Chiave API** e il **Segreto di firma**.

### Jira Cloud

1. Crea un account Atlassian per il bot e un token API per esso.
2. In Casama, collega **Jira** con il tuo **Indirizzo sito (https://…)**, l’**Email account** dell’account del bot, il suo account id come **L’ID utente del bot nel tracker**, il token API come **Chiave API** e un **Segreto di firma** inventato da te.
3. Nelle impostazioni di sistema di Jira, aggiungi un webhook verso l’**Indirizzo webhook** con quel segreto, per issue creata, issue aggiornata e commento creato.

Il bot non cambia lo stato della issue mentre lavora; dice a che punto sono le cose nel suo commento.

Per far usare invece Linear o Jira a un bot come strumento (cercare issue, aprirne di nuove), collega l’app da [App e connessioni](/guide/connections).

## iMessage

iMessage non ha un’API per bot, quindi il lavoro lo fa il tuo Mac tramite l’app desktop.

1. Sul Mac, apri l’app desktop e attiva **Usa questo computer per i bot**.
2. In **Cosa possono fare i bot**, consenti **Messaggi (iMessage)**.
3. Dai all’app desktop l’accesso completo al disco nelle Impostazioni di Sistema di macOS, così può leggere Messaggi.
4. Nelle **App di chat** del bot, collega **iMessage** e scegli il tuo **Mac**.

Il tuo Mac legge i nuovi messaggi e invia le risposte tramite Messaggi. Casama controlla i nuovi messaggi ogni minuto. Il primo controllo fissa solo un punto di partenza, quindi ai vecchi messaggi non si risponde mai. Vengono letti solo i messaggi uno a uno; le chat di gruppo vengono ignorate. Solo il proprietario del Mac può collegarlo, e solo i bot autorizzati su quel Mac possono usarlo. Foto e file funzionano in entrambe le direzioni quando il Mac ha l’app desktop più recente; fino ad allora, i file del bot arrivano come link. Vedi [Il tuo computer](/guide/companion).

## Gestisci un’app di chat

Nella schermata **App di chat**:

- Usa l’interruttore accanto a un’app di chat per disattivarla e riattivarla.
- Tocca un’app di chat per vedere il suo **Indirizzo webhook**, modificare **Mittenti consentiti** e leggere la sua **Attività**: con risposta, inviato, routine avviata, ignorato o non riuscito. Tocca **Consenti** su un messaggio ignorato per far entrare quel mittente.
- Tocca **Scollega** per rimuoverla. Le credenziali salvate vengono eliminate.

## Limiti

- Feishu non ha un’installazione con un clic. Slack ce l’ha solo sui server che gestiscono una propria app Slack, e per ora solo tramite l’API.
- I pulsanti di approvazione ci sono solo in Telegram e Slack. Altrove, le approvazioni arrivano nell’app come al solito.
- Su Discord, il bot sente solo il suo comando slash, non i messaggi normali.
- Le chat di gruppo su WhatsApp e iMessage non sono supportate.
- iMessage richiede che il tuo Mac sia acceso, con l’app desktop in esecuzione.
- Gli adattatori seguono la documentazione pubblica di ciascun provider e sono stati testati con dei sostituti, non ancora con ogni provider reale. Teams e Discord sono stati testati solo con richieste di prova firmate.
- Se il tuo server è dietro un proxy, imposta `PUBLIC_API_URL` perché firme e indirizzi webhook usino il tuo indirizzo pubblico. Vedi [Configurazione](/self-hosting/configuration).

## Argomenti correlati

- [L’indirizzo email di un bot](/guide/bot-email)
- [Chat](/guide/chat)
- [Routine](/guide/routines)
- [Il tuo computer](/guide/companion)
- [Autonomia e approvazioni](/guide/autonomy)
- [Voce e chiamate](/guide/voice)
