# App e connessioni

Le connessioni danno ai tuoi bot strumenti oltre il loro computer: le app del tuo team, qualsiasi server MCP o sorgente OpenAPI, credenziali da un gestore di password e chiavi che usano per te. Ogni connessione è salvata in forma cifrata, e ogni bot riceve solo le connessioni che gli dai.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Collegare un’app

Casama include un catalogo di app che gestiscono i propri server MCP ospitati, così le colleghi direttamente senza intermediari. Proprietari e amministratori collegano le app per lo spazio di lavoro.

1. Apri **Impostazioni** → **Integrazioni**. La schermata si chiama **App**. Su un telefono, la si apre anche con il pulsante rotondo accanto alle schede.
2. Scegli la scheda **Sfoglia**, poi cerca o filtra per categoria.
3. Tocca un’app. Il pannello di collegamento mostra cosa possono farci i bot.
4. Collegala in uno di questi modi, a seconda dell’app:
   - **Continua con** l’app: accesso con un clic. Si apre la pagina di accesso del fornitore: su iPhone e Android nel pannello di accesso del sistema, che si chiude da solo al termine; su computer e web nel tuo browser. Approva l’accesso lì e il pannello si aggiorna da solo.
   - **Chiave API**: segui i passaggi nel pannello, che rimandano alla pagina delle chiavi del fornitore. Casama verifica la chiave quando la salvi.
   - Nessun accesso: alcune app funzionano non appena le aggiungi.
5. In **Quali bot possono usarla?**, scegli i bot, poi tocca **Fine**.

La connessione ora appare nella scheda **Collegate**. Puoi anche dare una connessione a un bot in seguito dalle sue impostazioni: **Profilo del bot** → **Integrazioni per questo bot**. I suoi strumenti compaiono alla successiva esecuzione del bot.

### Collegare da una chat

Non devi andare nelle Impostazioni. Chiedi a un bot in qualsiasi chat (“collega il mio Google”, “puoi leggere la mia casella di posta?”) e, se l’app non è ancora collegata, il bot mostra una scheda con un pulsante **Collega** per ogni app di cui ha bisogno, fino a quattro, e **Altre app**, che apre il catalogo completo. Tocca un pulsante per accedere come sopra. I bot non accedono mai al posto tuo, e nessun amministratore deve prima abilitare un’app.

- Chiedi “Google” e il bot di solito propone Google Calendar e Gmail.
- Le app che lo spazio di lavoro ha già non hanno un pulsante. Il bot le usa, oppure le aggiunge a sé stesso.
- La scheda può proporre anche app della galleria.

### App che non sono nel catalogo

Un bot può anche proporre un’app che Casama non include, quando quell’app ha un server MCP. Cerca il server nel registro MCP pubblico, o usa un indirizzo che gli dai, e mostra la stessa scheda con un pulsante **Collega**.

1. Tocca **Collega**. Il pannello mostra l’indirizzo del server e dice che Casama non l’ha verificato.
2. Accedi, incolla una chiave o collega e basta. Casama chiede al server cosa gli serve, quindi non devi saperlo tu. Un server che usa l’accesso dal browser accetta anche una chiave: tocca **Usa invece una chiave**.
3. Disattiva gli strumenti che non vuoi che quel bot usi, poi tocca **Fine**.

La connessione appartiene allo spazio di lavoro e appare in **Impostazioni** → **Integrazioni** come **Aggiunta in chat da** quel bot. All’inizio la riceve solo quel bot.

- Collega solo un server di cui ti fidi. Chiunque può gestirne uno e inserirlo nel registro pubblico.
- I suoi strumenti contano sempre almeno come rischio medio, qualunque cosa il server dica di loro, quindi si applicano le tue impostazioni di approvazione.
- Quando l’indirizzo contiene una chiave, il bot lo omette dalla scheda e lo digiti tu nel pannello. Viene salvato cifrato e non compare mai nella chat.
- Un server che gira sul tuo computer apre il modulo di aggiunta su quel computer, già compilato. Vedi [Il tuo computer](/guide/companion).
- Solo proprietari e amministratori possono collegare un server, come per le app.

### Menzionare un’app con `@`

Digita `@` in qualsiasi chat per indirizzare un bot direttamente a un’app collegata, ad esempio *“Cerca in `@Gmail` le fatture di `@Stripe`.”* Casama carica gli strumenti di quell’app al primo turno, così il bot non spreca un passaggio a cercarli.

- **Chat dirette:** un semplice `@` apre sempre un elenco. Mostra le app collegate a questo bot (comprese le singole app collegate tramite Composio o Pipedream), poi le app popolari che puoi collegare, così anche un bot senza app ha qualcosa da scegliere. Proprietari e amministratori dello spazio di lavoro vedono anche **Aggiungi a questo bot** per le app già collegate altrove nello spazio di lavoro e, dopo due lettere digitate, **Collega** propone le app del catalogo che non hai ancora collegato.
- **Avviare una chat di gruppo da una chat diretta:** lo stesso elenco mostra gli altri tuoi bot sotto **Avvia una chat di gruppo**. Scegline uno e Casama apre la chat di gruppo dei due bot (quella esistente se ce l’hai già), con la tua bozza riportata e il nome del bot al suo interno. Vedi [Chat di gruppo](/guide/group-chats).
- **Chat di gruppo:** lo stesso menu `@` elenca prima i **Bot**, poi le **App** dei bot del gruppo. Se un bot e un’app hanno lo stesso nome, entrambe le righe hanno l’etichetta **Bot** o **App** così puoi scegliere quella giusta.
- **Nel campo di scrittura:** una menzione valida (un bot del gruppo, o un’app che il bot ha) appare in grassetto ed evidenziata mentre la digiti. Un `@word` che non corrisponde a nulla resta testo normale.
- **App di chat:** digitare `@Gmail` o `@Linear` da Telegram, Slack, Teams o iMessage funziona anche quando il nome corrisponde a una delle app collegate del bot.
- Si possono menzionare fino a tre app per messaggio. Tocca una pillola `@App` in un messaggio inviato per aprire la pagina della sua connessione.

### Due account della stessa app

Per collegare un secondo account della stessa app, ad esempio un Gmail di lavoro e uno personale, tocca di nuovo l’app nella scheda **Sfoglia** e collega l’altro account. La seconda connessione prende il nome della prima con un numero, come `gmail_2`, e ha i propri strumenti (`mcp.gmail_2.…`), così puoi dare ciascun account a bot diversi.

Funziona per le app collegate con il proprio accesso o una chiave API. Le app collegate con **Accedi tramite Composio** condividono una sola connessione Composio per spazio di lavoro, quindi hanno un account ciascuna.

### Il catalogo

Ogni riquadro di app mostra come si collega: **Un clic**, **Chiave API**, **Nessun accesso** o **Richiede configurazione**.

La riga **Popolari** inizia con le app di tutti i giorni: Gmail, Google Calendar, Google Drive, Google Docs, Google Sheets, Notion, Slack e Zapier (le app Google solo dove questo server può collegare Google). Poi le categorie, in quest’ordine:

| Categoria        | App                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Calendar, Drive, Docs, Sheets, Slides e Contacts                          |
| Produttività    | Notion, Slack, Asana, monday.com, Box, Jira e Confluence, Zoho, Zoho Mail e Zoho MCP    |
| Dati e ricerca   | Exa, Airtable e TrustMRR                                                                |
| Automazione      | Zapier, Composio e Pipedream                                                            |
| Design          | Figma e Webflow                                                                         |
| Vendite e assistenza | HubSpot, Intercom, Zoho CRM e Zoho Desk                                                 |
| Pagamenti        | Stripe, RevenueCat, Superwall, Adapty e Zoho Books                                      |
| Sviluppo       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog e Hugging Face |

Cloudflare Docs funziona senza accesso. Hugging Face, Context7, Exa e TrustMRR funzionano senza accesso e accettano anche una chiave API facoltativa.

### Zoho

**Zoho** collega Zoho Mail, CRM, Desk e Books con un solo accesso: accedi a Zoho, approvi, e Casama individua quali delle quattro ha il tuo account. I bot ricevono strumenti solo per quelle: cercare, leggere, inviare e archiviare la posta; trovare, creare e aggiornare record e note del CRM; elencare, aggiornare e rispondere ai ticket di Desk; elencare fatture, fatture passive e clienti in Books, creare clienti e bozze di fatture, e inviare fatture. L’invio di email, la risposta a un cliente e l’invio di una fattura ti chiedono sempre conferma prima. Se al tuo account mancano alcune app, Zoho ti chiede di spuntare “I understand I cannot grant all permissions” prima di approvare; è normale. Funziona qualsiasi data center di Zoho (Stati Uniti, UE, India, Australia, Giappone, Regno Unito, Canada, Arabia Saudita, Emirati Arabi Uniti, Singapore); la Cina non ancora. Si applicano i limiti API giornalieri di Zoho (Zoho Books: 1.000 chiamate al giorno nel suo piano gratuito). Per revocare l’accesso, rimuovi la connessione in Casama, oppure revoca Casama in **Connected Apps** nel tuo account Zoho.

Su un server senza un proprio client Zoho, le stesse quattro app appaiono come **Zoho Mail, Zoho CRM, Zoho Desk e Zoho Books**, una alla volta, tramite l’accesso di Composio (sui server in cui l’amministratore ha aggiunto una chiave Composio).

Per dare a un server in self-hosting l’app Zoho con accesso unico, crea un client **Server-based Applications** su [api-console.zoho.com](https://api-console.zoho.com) con `<your API address>/oauth/callback` come redirect URI. In **Settings**, attiva *Use the same OAuth credentials for all data centers* e ogni data center. Poi imposta `ZOHO_OAUTH_CLIENT_ID` e `ZOHO_OAUTH_CLIENT_SECRET`.

Per qualsiasi altra app Zoho, o su un server senza Composio, **Zoho MCP** si collega tramite il tuo server Zoho MCP, gratuito con un account Zoho. Apri [mcp.zoho.com](https://mcp.zoho.com), crea un server e aggiungi gli strumenti che il bot può usare da Zoho Mail, CRM, Desk, Projects, Books e altre app Zoho. Poi copia l’URL MCP dalla pagina **Connect** del server e incollalo in Casama. L’URL contiene la tua chiave, quindi Casama lo conserva come segreto e non lo mostra mai più. La prima volta che un bot usa uno strumento Zoho, Zoho potrebbe rispondere con un link per accedere a quell’app. Per cambiare gli strumenti del bot, modifica il server su mcp.zoho.com; per revocare l’accesso, rigenera lì la chiave.

Altre app arrivano dalla [galleria aperta](https://gallery.casama.ai/#app), come Canva e DeepWiki. Si trovano nello stesso elenco, con gli stessi riquadri, e quelle nuove compaiono senza aggiornare l’app.

### Aggiungere un’app al catalogo

Chiunque può proporre il server MCP ospitato di un fornitore per il catalogo di tutti:

1. Fai un fork di [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Aggiungi una cartella in `apps/` con `item.json`, `app.json` e, se vuoi, il `logo.svg` monocromatico del fornitore. Il README della galleria elenca ogni campo.
3. Esegui `node check.mjs`, poi apri una pull request.

Casama verifica il server sulla documentazione del fornitore prima del merge. Una volta unito, l’app compare in Connessioni per tutti entro circa 15 minuti. Sono accettati solo server gestiti dal fornitore stesso; per qualsiasi altro server, usa [un server personalizzato](#add-a-custom-server).

### Quando un’app dice “Richiede configurazione”

Alcuni fornitori non permettono alle app di registrarsi da sole per l’accesso con un clic. Per quelle, chi gestisce il tuo server Casama registra una volta un client OAuth presso il fornitore. Il pannello di collegamento lo indica e mostra l’indirizzo di reindirizzamento da registrare, che è `<your API address>/oauth/callback`.

| App                                          | Cosa serve al server                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Calendar, Drive, Docs, Sheets, Slides e Contacts | `GOOGLE_OAUTH_CLIENT_ID` e `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box e Figma    | Una voce in `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk e Books in uno)         | `ZOHO_OAUTH_CLIENT_ID` e `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Finché non è fatto, ci sono altri due modi per collegarsi:

- **Il server ha una chiave Composio** (`COMPOSIO_API_KEY`, come su Casama Cloud): queste app mostrano **Accedi tramite Composio**. Un clic e accedi all’app stessa; Composio gestisce la connessione con l’account del server, e il bot riceve gli strumenti dell’app.
- **Nessuna chiave Composio:** il pannello di collegamento propone **Composio**, **Pipedream** o **Zapier** con un clic (accedi lì con il tuo account), poi chiedi al tuo bot di usare l’app tramite quel servizio.

I fornitori rimandano le persone solo a indirizzi `https` o `localhost`. Un server su un indirizzo di rete privata via `http` (sviluppo locale) usa `http://localhost:<port>/oauth/callback`, quindi completa l’accesso in un browser su quella macchina. Imposta `OAUTH_REDIRECT_URL` per usare un altro indirizzo.

`MCP_OAUTH_CLIENTS` è un JSON con chiave l’id dell’app:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub accetta anche un token di accesso personale fine-grained, quindi funziona senza questa configurazione. Vedi [Configurazione](/self-hosting/configuration) per sapere dove vanno le impostazioni del server.

## Gestire una connessione

Tocca una connessione nella scheda **Collegate** per aprirne la pagina. Da lì puoi:

- Vederne lo stato (**Pronto** o **Richiede attenzione**) e usare **Prova la connessione**, che aggiorna anche il suo elenco di strumenti.
- Usare **Riconnetti** quando un accesso è scaduto o è stato revocato.
- Cambiare **Bot con accesso**.
- Impostare il livello di approvazione di ogni strumento in **Strumenti**:

| Livello             | Cosa succede                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Sola lettura**     | Viene eseguito in autonomia.                                                                    |
| **Apporta modifiche** | Con l’autonomia predefinita viene eseguito in autonomia, ma chiede prima se il bot ha letto qualcosa di non attendibile, perché potrebbe inviare dati all’esterno. Chiede ogni volta con **Chiedi prima di agire**. |
| **Chiede sempre**   | Ti aspetta ogni volta.                                                           |

- **Scollega**. I bot perdono subito l’accesso ai relativi strumenti e l’accesso salvato viene eliminato.

Le connessioni con accesso aggiornano automaticamente i loro token poco prima che scadano.

Nella cronologia di un’esecuzione, gli strumenti di una connessione prendono il suo nome, come `mcp.github.create_issue`.

## Permessi Google

Casama usa i server MCP di Google e chiede il minimo indispensabile:

| Connessione          | Ambiti Google                                               | Cosa può fare un bot                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify` e `gmail.compose`                             | Cercare e leggere email, preparare bozze di risposta, etichettare le conversazioni |
| **Google Calendar** | `calendar.events`, `calendar.calendarlist.readonly` e `calendar.events.freebusy` | Vedere i tuoi impegni, creare e spostare eventi, trovare tempo libero |
| **Google Drive**    | `drive.file`                                                | Solo i file che scegli o che il bot crea        |
| **Google Docs**     | `documents`                                                 | Leggere e modificare documenti                            |
| **Google Sheets**   | `spreadsheets`                                              | Leggere e aggiornare fogli di calcolo                       |
| **Google Slides**   | `presentations`                                             | Leggere e modificare presentazioni                        |
| **Google Contacts** | `contacts.readonly` e `directory.readonly`                   | Cercare persone                                     |

Il server Gmail di Google non può inviare email: il bot scrive bozze e tu le invii da Gmail. Ogni app Google è una connessione a sé con il proprio consenso.

::: warning Google Developer Preview
I server MCP di Google sono in Developer Preview. Le chiamate agli strumenti funzionano solo dopo che il progetto Google Cloud del tuo server è iscritto al [Workspace Developer Preview Program](https://developers.google.com/workspace/preview), che richiede un account Google Workspace. Quando configuri il client Google, attiva **Use this client for an AI-powered agent**, abilita l’API e l’API MCP di ogni prodotto (ad esempio `gmail.googleapis.com` e `gmailmcp.googleapis.com`) e aggiungi il tuo indirizzo di reindirizzamento.
:::

Su Casama Cloud, Gmail si collega tramite l’accesso Google di Composio finché i server di Google non saranno disponibili per tutti.

## Composio e Pipedream

Composio e Pipedream accedono per te a centinaia o migliaia di app, così non devi mai gestire le chiavi di quelle app. Il modo più rapido è il riquadro **Composio** o **Pipedream** nel catalogo: un clic, accedi lì con il tuo account, e ogni app viene collegata la prima volta che un bot ne ha bisogno.

Se preferisci usare la tua chiave API o il tuo progetto Pipedream Connect:

1. Apri **Impostazioni** → **Integrazioni** → **Sfoglia** e scorri fino a **Altri modi per collegarsi**.
2. Tocca **Composio** o **Pipedream**.
3. Tocca **Ottieni una chiave gratuita** per aprire il sito del provider, poi incolla la tua chiave. Pipedream richiede un **ID progetto**, un **Client ID** e un **Client secret**.
4. Tocca **Collega**.
5. Tocca **Aggiungi un’app**, cerca nel catalogo del provider e tocca **Collega** accanto a un’app. Si apre la pagina di accesso del provider.

Gli account collegati appaiono con il loro stato: collegato, in attesa o errore.

Per il lavoro in blocco sulle app collegate tramite l’account Composio del server (come ripulire molte email), i bot usano strumenti batch dove disponibili e si fermano a chiedere dopo 40 chiamate a pagamento in una singola esecuzione, così un ciclo non può accumulare costi senza che te ne accorga. Il tuo messaggio successivo avvia una nuova quota.

## Aggiungere un server personalizzato

Collega qualsiasi server MCP, una specifica OpenAPI o un altro agente IA.

1. Apri **Impostazioni** → **Integrazioni**, poi tocca **Server personalizzato**.
2. Scegli un **Tipo**:

| Tipo               | Cosa compili                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **Server MCP**     | **URL del server** e un **Authorization header** facoltativo                       |
| **OpenAPI**        | **URL specifica OpenAPI**, un **URL di base** facoltativo e il nome facoltativo di un segreto  |
| **Agente IA (A2A)** | **Indirizzo agente o URL scheda agente** e un **Token di accesso** facoltativo          |
| Composio           | Toolkit, come `github, gmail`, e una chiave API                              |
| Pipedream Connect  | ID progetto, client ID, client secret e app                                  |

3. Dagli un **Nome**: lettere minuscole, numeri e trattini bassi. I suoi strumenti prendono il suo nome.
4. Tocca **Salva**, poi assegnalo ai bot dalla sua pagina o da **Integrazioni per questo bot**.

I server MCP possono usare Streamable HTTP o il vecchio SSE. Per OpenAPI, il nome del segreto si riferisce a un segreto in **Impostazioni** → **Avanzate** → **Segreti** e viene inviato come bearer token.

Un bot può anche aggiungere un server MCP per sé stesso, vedi [Bot che cambiano la propria configurazione](/guide/bots#bots-that-change-their-own-setup).

I server MCP che girano sul tuo computer si aggiungono dall’app desktop. Vedi [Il tuo computer](/guide/companion). Per gli agenti, vedi [Bot che lavorano insieme](/guide/bots-together).

## Segreti

Un segreto è un token o una password che un bot può inserire in una richiesta senza mai vederlo. Ogni segreto viene inviato solo agli host che consenti.

1. Apri **Impostazioni** → **Avanzate** → **Segreti** e tocca **Aggiungi segreto**.
2. Scegli **Chiave o password**.
3. Inserisci un **Nome** in maiuscolo, come `GITHUB_TOKEN`, e il **Valore**.
4. In **Host consentiti**, elenca dove può essere inviato, separando con virgole, come `api.github.com`.
5. Tocca **Salva**.

I bot scrivono `{{secret:GITHUB_TOKEN}}` in una richiesta. Casama inserisce il valore reale solo quando la richiesta va a un host consentito o a un suo sottodominio, altrimenti la rifiuta. I segreti si possono usare in `http.request` (intestazioni o corpo) e digitare nelle pagine web con `browser.fill`. I valori inseriti vengono rimossi dall’output degli strumenti, quindi non raggiungono mai il modello né la cronologia.

Proprietari e amministratori aggiungono i segreti. Gli amministratori possono anche conservare i segreti nel progetto Infisical dello spazio di lavoro: **Impostazioni** → **Impostazioni spazio di lavoro** → **Dove vengono conservati i segreti**.

### Quando un bot chiede un segreto

Se un bot ha bisogno di una chiave che non hai salvato, può chiederla nella chat. Appare una scheda protetta: “Anna ha bisogno di una chiave Stripe”, con gli host a cui è destinata e il motivo del bot.

1. Incolla il valore nel campo mascherato. Il campo non suggerisce, non corregge e non memorizza mai.
2. Tocca **Salva** oppure **Rifiuta**.

Il valore va direttamente nel caveau, limitato a quel bot e a quegli host. Il bot sa solo che il segreto è stato salvato e come usarlo. L’esecuzione attende una risposta fino a 24 ore.

Può rispondere chi ha avviato l’esecuzione o un amministratore. Un bot può chiedere solo host di un unico dominio, come `api.stripe.com` e `files.stripe.com`. Se esiste già un segreto con quel nome, solo un amministratore può sostituirlo.

## Codici di accesso

I bot possono accedere ai siti che usano codici di verifica in due passaggi, senza possedere la chiave della verifica in due passaggi.

1. Apri **Impostazioni** → **Avanzate** → **Segreti** → **Aggiungi segreto** e scegli **Codice di accesso**.
2. Incolla la chiave della verifica in due passaggi del sito o il link otpauth:// in **Chiave di configurazione, link otpauth:// o il codice che vedi ora**. Su un telefono, tocca invece **Scansiona codice QR**. Il nome viene suggerito in base al sito.
3. Aggiungi gli **Host consentiti** e tocca **Salva**.

I bot scrivono `{{totp:NAME}}` e ottengono il codice attuale nel momento in cui lo strumento viene eseguito, solo sugli host consentiti. La chiave stessa non lascia mai il caveau: `{{secret:NAME}}` su un codice di accesso viene rifiutato. Un bot può anche chiedere un codice di accesso nella chat, con la stessa scheda.

Davanti a una richiesta di verifica in due passaggi il bot mostra una scheda del codice, mai una presa di controllo. Incolla la chiave di configurazione (così il bot può generare tutti i codici successivi) o il codice che vedi ora. Anche un messaggio che contiene solo un codice da 6 a 8 cifre, inviato mentre è aperta una scheda del codice o mentre il bot sta accedendo, vale come risposta, e la chat mostra dei puntini al posto delle cifre. I codici monouso vengono eliminati al termine dell’esecuzione.

I codici che un sito invia per email durante una registrazione funzionano allo stesso modo: il bot guarda nella propria casella di posta, nel tuo Gmail o Outlook collegato (una sola ricerca per quel mittente, dall’inizio dell’esecuzione) e nella chat, e riceve solo un segnaposto. Casama digita il codice solo nel sito che l’ha inviato (lo stesso dominio, come `sitegpt.ai` per `app.sitegpt.ai`), una volta, durante quell’esecuzione.

Casama supporta i codici basati sul tempo: SHA-1, SHA-256 o SHA-512, da 6 a 8 cifre, con periodi da 10 a 300 secondi.

## Gestori di password

I bot possono accedere con le credenziali di 1Password o Bitwarden. Non vedono mai una password.

1. Apri **Impostazioni** → **Impostazioni spazio di lavoro** → **Gestori di password**.
2. Tocca **Collega un gestore di password** e scegline uno:
   - **1Password**: il tuo **Indirizzo server Connect** e il **Token Connect** di un account di servizio.
   - **Bitwarden**: il tuo **Indirizzo bw serve** e un **Token di accesso** facoltativo. Usa la Vault Management API di Bitwarden per le raccolte della tua organizzazione.
3. Scegli **Solo io** oppure, come amministratore, **Per l’intero spazio di lavoro**.
4. In **Caveau che i bot possono usare**, spunta i caveau o le raccolte. Finché non lo fai, non è disponibile nulla.

Casama verifica il token prima di salvarlo e non lo mostra mai più.

Come i bot usano le credenziali:

- Un bot elenca le credenziali per nome, con i siti di ciascuna e se hanno codici monouso.
- Scrive `{{login:Name:username}}`, `{{login:Name:password}}` o `{{login:Name:otp}}` in `browser.fill`.
- Casama inserisce il valore solo quando la pagina è su uno dei siti di quelle credenziali o su un loro sottodominio. Altrove lo rifiuta e indica i siti delle credenziali.
- I valori inseriti vengono rimossi dall’output.

Un gestore di password **Solo io** funziona solo nelle esecuzioni che agiscono per te, come le tue chat e le tue routine.

## Servizi di dati a pagamento

I bot possono acquistare singole chiamate ad API di dati a pagamento (luoghi, email, SEO e altro) tramite il catalogo di Treg.

1. Apri **Impostazioni** → **Chiavi dei modelli** (**Chiavi di servizio** su Casama Cloud) → **Aggiungi chiave**.
2. Scegli **Treg** come **Provider** e incolla la tua chiave Treg.

Un bot cerca nel catalogo, e ogni risultato mostra il suo prezzo. Con l’autonomia predefinita, acquistare una chiamata richiede prima conferma, con il servizio e il prezzo sulla scheda di approvazione, come “per 0,0040 $ a chiamata”. Treg addebita direttamente sul tuo account, senza ricarichi di Casama, e ogni chiamata appare in [Utilizzo](/guide/usage). Una chiamata non può costare molto più del prezzo approvato, e le chiamate non riuscite non vengono addebitate.

## Plugin

Un plugin raggruppa competenze e strumenti MCP in un’unica installazione da GitHub. Apri **Profilo del bot** → **Plugin** per aggiungerne uno. I server dei plugin girano sul computer del bot, mai sui server di Casama. Per crearne uno, vedi [Creare plugin](/develop/plugins).

## Limiti

- Le connessioni Composio e Pipedream seguono la documentazione API pubblica dei provider e non sono ancora state verificate con account reali.
- La connessione Treg segue le guide pubbliche di Treg e non è ancora stata verificata con un account reale. L’acquisto di chiamate di dati con i crediti di Casama Cloud non è disponibile.
- Le app della galleria non possono usare l’accesso Google, un client di accesso registrato dal proprietario del server o Composio. Quelle app sono integrate.
- Uno spazio di lavoro può contenere fino a 25 server aggiunti dalle chat. Rimuovine uno per aggiungerne un altro.
- Un server proposto in una chat che usa l’accesso dal browser deve consentire alle nuove app di registrarsi da sole (la maggior parte lo fa). Uno che non lo consente si collega con una chiave.
- Bitwarden Secrets Manager non è supportato. Usa segreti con nome per i segreti chiave-valore.
- Nell’app, un segreto è disponibile per tutti i bot dello spazio di lavoro. Limitare un segreto a determinati bot è possibile solo tramite l’API.

## Correlati

- [Autonomia e approvazioni](/guide/autonomy)
- [Il tuo computer](/guide/companion)
- [Bot che lavorano insieme](/guide/bots-together)
- [Creare plugin](/develop/plugins)
- [Privacy e dati](/guide/privacy)
