# Modelli, condivisione e importazione

Puoi passare un bot ad altri in due modi: condividerne una copia come modello che chiunque può importare nel proprio spazio di lavoro, oppure dare alle persone del tuo spazio di lavoro accesso al bot stesso. Puoi anche portare un bot da un'altra app di agenti.

| Vuoi | Usa |
| --- | --- |
| Dare a qualcuno una copia di un bot da configurare come proprio | [Condividi come modello](#share-a-bot-as-a-template) |
| Permettere ai colleghi di chattare con uno dei tuoi bot, modificarlo o gestirlo | [Condivisione](#share-a-bot-with-people) |
| Spostare un agente da OpenClaw o Hermes Agent | [Importa un agente](#import-an-agent) |
| Spostare un bot da Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark o Instinct | [Incolla la configurazione di un bot](#paste-a-bot-s-setup) |
| Portare ciò che ChatGPT o Claude sanno di te | [Importa ricordi](#import-memories-from-chatgpt-or-claude) |
| Condividere una pagina, un'immagine, un documento o un file creato da un bot | [Condividi ciò che creano i bot](#share-what-bots-make) |
| Condividi una chat | [Condividi o esporta una chat](#share-or-export-a-chat) |

## Condividi un bot come modello

Un modello è una copia della configurazione di un bot: istruzioni, competenze, routine e servizi che usa. Non contiene mai chiavi, segreti o accessi.

1. Apri **Profilo del bot** → **Avanzate** → **Condividi come modello**.
2. Facoltativo: spunta **Includi ricordi**. Lascialo disattivato a meno che tu non ti fidi di chi riceve il modello, perché contiene ciò che il bot ha imparato su di te e sul tuo lavoro.
3. Scegli come condividerlo:
   - **Salva come file** salva un file `.casama-bot.json`.
   - **Copia link** crea un link e lo copia. I link funzionano per 30 giorni.

Chiunque possa vedere il bot può salvarlo come file. Creare un link, e includere i ricordi, spetta a chi gestisce il bot. Ogni condivisione viene registrata nel registro di controllo.

Cosa contiene un modello:

| Incluso | Mai incluso |
| --- | --- |
| Nome, descrizione e istruzioni | Chiavi dei modelli e scelta del modello |
| Livello di autonomia | Segreti e password |
| La sua mascotte integrata | Accessi alle app (token OAuth) |
| Le competenze del bot, con i loro file | Competenze dello spazio di lavoro |
| Le sue routine ripetute | Routine singole |
| Le app e i servizi che usa, solo per nome | |
| I ricordi, solo se hai spuntato **Includi ricordi** | |

I modelli usano il formato aperto `casama.bot`, che è anche quello accettato dal repository dei modelli della community. Vedi [Modelli di bot](/develop/bot-templates) per il formato del file.

## Importa un bot

1. Apri il modello:
   - **Un file:** seleziona **Aggiungi** (il pulsante **+**) → **Importa un bot**, poi scegli il file.
   - **Un link:** aprilo. Funziona per chiunque abbia effettuato l'accesso a Casama, in qualsiasi spazio di lavoro.
2. Controlla **Cosa include**: le istruzioni, le competenze, le routine, le app da **Collega dopo l'importazione** e quanti ricordi ha.
3. Scegli se **Pianifica le sue routine** e se **Mantieni i suoi ricordi**.
4. Su un server self-hosted, in **Modello**, scegli una **Chiave del modello** del tuo spazio di lavoro e un **Modello**. Il modello predefinito della chiave è già compilato. Casama Cloud sceglie il modello per te e salta questo passaggio.
5. Seleziona **Importa un bot**.

Il nuovo bot appartiene a te, e le sue routine girano nel tuo fuso orario. Casama non può accedere alle app al posto tuo, quindi se il modello ne usa qualcuna, in Integrazioni vedi quali collegare. L'importazione conta per il limite di bot del tuo spazio di lavoro.

## Condividi un bot con le persone

Di default, tutti nello spazio di lavoro possono chattare con un bot. Rendilo privato per scegliere esattamente chi può vederlo, o aggiungi le persone che devono poterlo modificare.

1. Apri **Profilo del bot** → **Condivisione**.
2. Attiva **Privato** per nascondere il bot a tutti tranne te e le persone che elenchi.
3. In **Persone**, aggiungi membri dello spazio di lavoro. Ognuno parte con **Può chattare**.
4. Cambia l'accesso di ogni persona, o rimuovila con **×**.
5. Seleziona **Salva**.

| Accesso | Cosa può fare |
| --- | --- |
| **Può chattare** | Vedere il bot e chattarci. |
| **Può modificare** | Anche cambiarne impostazioni, memoria, conoscenza e le altre cose che possono cambiare i gestori di un bot. |
| **Può gestire** | Anche cambiare chi ha accesso. |

Chi ha creato il bot e gli amministratori dello spazio di lavoro possono sempre cambiare la condivisione. Si possono elencare solo i membri dello spazio di lavoro, e ogni modifica viene registrata nel registro di controllo. L'accesso si può dare anche a un intero ruolo (ad esempio a chiunque sia amministratore o superiore) tramite l'API; queste voci compaiono come **Tutti coloro che sono …**.

Dalla CLI, `casama bot create --private` crea un bot che puoi vedere solo tu.

### Un bot che lavora per qualcuno usa solo le sue cose

Quando più persone usano un bot, il bot agisce per chi ha avviato il lavoro, e usa solo ciò che quella persona può usare:

- Gli strumenti locali (server MCP) sul computer di qualcuno vengono offerti solo nelle sue esecuzioni.
- Un bot il cui computer è il computer personale di qualcuno non lo usa nelle esecuzioni di altre persone.
- I gestori di password personali e i piani ChatGPT funzionano allo stesso modo.

La conoscenza appartiene al bot o allo spazio di lavoro, quindi la condividono tutti quelli che possono chattare con il bot.

## Importa un agente

Porta un agente da OpenClaw o Hermes Agent: personalità, competenze, pianificazioni e ricordi. Controlli tutto prima che il bot venga creato, e chiavi e file di impostazioni non vengono mai letti.

1. Seleziona **Aggiungi** (il pulsante **+**) → **Importa un agente**.
2. Nell'app desktop, scegli **Scegli la sua cartella**. Ovunque, puoi scegliere **Carica uno ZIP della sua cartella** (funziona sia uno ZIP dell'intera cartella home sia solo della sua cartella di lavoro).
3. Controlla cosa è stato trovato. Modifica il **Nome**, leggi la personalità e togli la spunta a competenze, routine o ricordi che non vuoi. I file non importati sono elencati con il motivo.
4. Su un server self-hosted, scegli una **Chiave del modello** e un **Modello**. Poi seleziona **Importa un agente**.

Cosa diventa cosa:

| Da | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Personalità | `SOUL.md` e `AGENTS.md`; `IDENTITY.md` dà il nome | `SOUL.md`, più `AGENTS.md` o `.hermes.md` |
| Fatti | `MEMORY.md` | `memories/MEMORY.md` |
| Preferenze | `USER.md` | `memories/USER.md` |
| Episodi | Le 60 note giornaliere più recenti in `memory/` | |
| Competenze | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Routine | Job programmati in `cron/jobs.json` | Job programmati in `cron/jobs.json` |

Nel frattempo:

- **Mai letti:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, database, sessioni, log e cronologia delle esecuzioni.
- **Non trasformati in routine, con una nota:** job in pausa, singoli, terminati e illeggibili. I job girano nel tuo fuso orario.
- **Corretti:** i nomi di competenze non validi vengono rinominati, così `Weekly Report` diventa `weekly-report`.
- Gli **altri file** (come `HEARTBEAT.md` o note) possono essere copiati in `~/imported/openclaw/` o `~/imported/hermes/` sul computer del nuovo bot. Spunta **Copia … altri file** per farlo.

L'importazione passa per gli stessi controlli e limiti di un modello, quindi c'è un solo modo per creare un bot dall'esterno di Casama.

## Incolla la configurazione di un bot

Porta un bot da Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet o Cowork, Hark Pro, Instinct o qualsiasi altra app il cui bot sappia descriversi. Il tuo vecchio bot risponde a un prompt con la sua configurazione, e tu incolli la risposta in Casama. Non viene letto nulla dai server dell'altra app.

1. Seleziona **Aggiungi** (il pulsante **+**) → **Importa un agente** → **Incolla la configurazione di un bot**.
2. Scegli dove si trova ora il tuo bot. **Copia** il prompt e invialo al tuo vecchio bot.
3. Incolla tutta la sua risposta in **2. Incolla la sua risposta**, poi seleziona **Avanti**.
4. Controlla cosa è stato trovato, togli la spunta a ciò che non vuoi e seleziona **Importa un agente**.

Il prompt chiede un formato fisso:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

Cosa diventa cosa:

| Nella risposta | In Casama |
| --- | --- |
| `NAME`, `ABOUT` | Il nome e la descrizione del bot |
| `INSTRUCTIONS` | Le sue istruzioni |
| `ASK_FIRST` | Un elenco "Chiedimi prima di" nelle sue istruzioni; una regola come "qualsiasi cosa" lo imposta per chiedere ogni volta |
| `SCHEDULE` | Routine. Gli orari possono essere `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` o `every 30 minutes`, e girano nel tuo fuso orario |
| `EVENT` | Non trasformati in routine. Una nota indica l'attivatore più simile: Riunioni, Messaggi, GitHub o un webhook |
| `SKILL` | Competenze, con i passaggi come istruzioni della competenza |
| `APP` | Mostrate come app da collegare dopo l'importazione |
| `MEMORY`, `PREFERENCE` | Ricordi |

Nel frattempo:

- **Le chiavi vengono rimosse.** Le righe che sembrano chiavi, token, password o numeri di carta vengono scartate prima di leggere qualsiasi cosa, con una nota che dice quante sono.
- **Il Markdown va bene.** Etichette in grassetto, titoli come `## Schedules`, elenchi puntati e blocchi di codice funzionano tutti.
- **Va bene qualsiasi testo.** Se il testo incollato non segue il formato, ad esempio un testo copiato da una pagina di impostazioni, diventa tutto istruzioni del bot, con una nota.
- **Cosa non viene trasferito:** il computer, i file e gli accessi dell'altra app. Accedi di nuovo alle app del bot in Integrazioni.
- **ChatGPT Dots** non ha pianificazioni, e non puoi elencarne i ricordi uno per uno, quindi un'importazione da Dots contiene soprattutto le istruzioni.
- **Hark Pro** non ha memoria nel SEE, nel Regno Unito o in Svizzera, quindi un'importazione da lì non ha ricordi.
- **Instinct** funziona tramite SMS, quindi il suo prompt è breve e chiede righe semplici senza formattazione. Se la risposta arriva in più messaggi, incollali tutti insieme nella casella.

Si applicano gli stessi controlli e limiti di un modello.

## Importa ricordi da ChatGPT o Claude

1. Apri la schermata **Memoria** del bot e seleziona il pulsante di importazione.
2. **Copia** il prompt in ChatGPT o Claude, poi incolla la risposta in **La sua risposta** e seleziona **Avanti**.
3. Togli la spunta a ciò che è sbagliato, poi seleziona **Salva**.

Vedi [Memoria e conoscenza](/guide/memory).

## Condividi ciò che creano i bot

Pagine, immagini, video, suoni, documenti e file creati da un bot vengono conservati nella [Libreria](/guide/library), e ognuno si può condividere singolarmente.

1. Apri l'elemento nella Libreria.
2. In **Chi può vederlo**, scegli **Solo io**, **Spazio di lavoro** o **Chiunque abbia il link**.

**Chiunque abbia il link** crea un link pubblico che chiunque può aprire senza accedere. Rendendolo di nuovo pubblico si crea un nuovo link, e quello vecchio smette di funzionare. Uno spazio di lavoro può creare al massimo 20 nuovi link pubblici al giorno, e ogni elemento pubblico ha un link con cui i visitatori possono segnalarlo. Vedi [Libreria](/guide/library) per i dettagli.

Per mettere un sito sul web a un indirizzo proprio, o sul tuo dominio, vedi [Siti e domini](/guide/sites-and-domains).

## Condividi o esporta una chat

Tramite l'[API HTTP](/develop/api) puoi:

- **Esportare una chat** in Markdown o JSON (`GET /v1/conversations/{id}/export`). L'esportazione contiene solo ciò che puoi vedere.
- **Condividere un link in sola lettura** a una chat (`POST /v1/conversations/{id}/share` con `public: true`). Il link mostra la chat come la vedeva chi l'ha avviata, con gli allegati elencati solo per nome. Condividendo di nuovo si ottiene un nuovo link; `public: false` lo disattiva. Solo chi ha avviato la chat o chi gestisce il bot può condividerla, e una chat che contiene dati personali di un dispositivo non può essere resa pubblica.

L'app non ha ancora pulsanti per queste funzioni.

## Limiti

- Un modello contiene al massimo 30 competenze, 20 routine, 200 ricordi e 20.000 caratteri di istruzioni. Le importazioni di agenti che superano questi limiti vengono ridotte, con una nota.
- I caricamenti di agenti possono arrivare a 50 MB e 3.000 file.
- I link di condivisione dei modelli non si possono revocare dall'app; scadono dopo 30 giorni.
- L'app condivide un bot solo con singoli membri. L'accesso per ruolo richiede l'API (`PUT /v1/bots/{id}/access`).
- Le versioni più recenti di OpenClaw conservano i job programmati in un database, che non viene letto, quindi quei job non vengono trasferiti.
- Gli altri file vengono conservati per un giorno dopo l'importazione di un agente. Se il nuovo bot non ha ancora un computer, non si possono copiare; dagli un computer e importa di nuovo.

## Correlati

- [Pacchetti](/guide/packs): condividi più bot con le loro competenze e routine in un solo link
- [Modelli di bot](/develop/bot-templates)
- [Bot e modelli](/guide/bots)
- [Memoria e conoscenza](/guide/memory)
- [Spazi di lavoro e team](/guide/workspaces)
