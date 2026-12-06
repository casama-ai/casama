# Memoria e conoscenza

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

I bot ricordano ciò che conta di te e del tuo lavoro, così non devi ripeterti: quello che dici a un bot in una chat, può ricordarlo nella successiva. La conoscenza è diversa: sono documenti che dai a un bot, come file, un sito web o un repository GitHub, in cui cerca e che cita quando sono pertinenti.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Memoria | Conoscenza |
| --- | --- | --- |
| Cosa contiene | Brevi note: fatti, preferenze, riepiloghi del lavoro passato | I tuoi documenti, divisi in passaggi |
| Da dove arriva | La scrive il bot mentre chatti | Tu aggiungi le fonti; Casama le legge |
| Come la usa il bot | Le note più pertinenti sono in ogni esecuzione | Il bot la consulta quando una domanda lo richiede e cita la fonte |
| Dove gestirla | **Memoria** | **Profilo del bot** → **Conoscenza** |

## Cosa ricordano i bot

Ogni bot ha la propria memoria; i bot non leggono mai quella degli altri. Un ricordo è di uno di questi tipi:

| Tipo | Cos'è |
| --- | --- |
| **Fatto** | Qualcosa di vero su di te, sul tuo lavoro o sulle persone con cui lavori. |
| **Preferenza** | Come preferisci che si facciano le cose, ad esempio uno stile di scrittura o un formato. |
| **Episodio** | Un riepilogo di una parte precedente di una conversazione lunga. |
| **Riepilogo** | Un riepilogo del lavoro passato. |

I ricordi vengono scritti in tre modi:

- **Dopo ogni esecuzione**, il modello economico del bot legge l'ultimo scambio e salva fino a 10 fatti e preferenze duraturi. Le chiacchiere e le richieste occasionali vengono saltate.
- **Quando lo chiedi**, il bot salva un ricordo da solo ("ricorda che sono in America/Chicago"). Salvare un ricordo non richiede mai la tua approvazione, qualunque sia l'autonomia del bot.
- **Quando una chat diventa lunga**, i messaggi più vecchi vengono riassunti quando la cronologia della chat supera circa 16.000 token (o il 70% della finestra di contesto del modello, se è più piccola), e il riepilogo viene salvato come episodio.

Un nuovo ricordo che dice quasi la stessa cosa di uno esistente lo aggiorna invece di aggiungerne una copia. Senza embedding, vengono individuati solo i duplicati esatti.

### Come ricordano i bot

All'inizio di ogni esecuzione, il bot riceve gli 8 ricordi più pertinenti al tuo messaggio, più tutti i ricordi fissati. Casama li trova in base al significato e alle parole corrispondenti, insieme.

La corrispondenza per significato richiede gli embedding. Usano la chiave API OpenAI dello spazio di lavoro, oppure la chiave OpenRouter condivisa del server (come su Casama Cloud). Senza nessuna delle due, il richiamo considera solo le parole. L'accesso con un piano ChatGPT non fornisce embedding.

## Vedere e modificare la memoria

1. Apri la chat di un bot, seleziona **Altro** (il pulsante **…**) → **Profilo del bot**, poi **Memoria**.
2. Ogni ricordo mostra il suo tipo. Scrivi nel campo di ricerca per filtrare l'elenco: ogni parola che scrivi deve corrispondere, in qualsiasi ordine.
3. Apri il menu di un ricordo per:
   - **Fissa** o **Non fissare più**: i ricordi fissati sono sempre nel contesto del bot.
   - **Modifica**: cambia il testo. Il bot usa la nuova versione la prossima volta che è pertinente.
   - **Elimina**: il ricordo sparisce per sempre.

### Aggiungi un ricordo tu stesso

1. Nella schermata **Memoria**, seleziona **Aggiungi un ricordo** (il pulsante **+**).
2. Scegli **Fatto** o **Preferenza** e scrivilo, ad esempio "Il nostro anno fiscale inizia ad aprile".
3. Seleziona **Salva**.

Viene conservato come qualsiasi ricordo salvato dal bot. Solo chi gestisce il bot può aggiungere ricordi qui. Puoi anche dirlo al bot in chat, o importare ricordi (vedi sotto).

Dalla CLI:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## Su di te

La memoria di un bot appartiene a quel bot. **Su di te** appartiene a te, e ogni bot che usi la legge, in ogni spazio di lavoro. Aprila dalla scheda in cima a **Impostazioni**.

Qui imposti anche la foto del profilo: toccala per **Scatta una foto**, **Scegli una foto** o **Rimuovi foto**. Se hai effettuato l'accesso con Google, la tua foto Google viene copiata la prima volta, e **Usa la mia foto Google** la ripristina. La tua foto compare sul tuo avatar e nell'elenco dei membri dello spazio di lavoro.

| Campo | Dove lo usano i bot |
| --- | --- |
| **Come devono chiamarti i bot?** | Ovunque. Viene compilato con il nome del tuo accesso e chiesto una volta nella chat di benvenuto. |
| **Pronomi** (facoltativo) | Ovunque. |
| **Come preferisco le risposte** | Ovunque, ad esempio "risposte brevi, niente emoji". |
| **Su di me** | Solo dove è condiviso (vedi sotto). |
| **Cosa hanno imparato i bot** | Solo dove è condiviso (vedi sotto). |

Quando un bot impara qualcosa su di te in chat (il tuo lavoro, la famiglia, i luoghi, i gusti), lo salva in “Su di te” invece che nella propria memoria, che le altre persone che usano quel bot possono vedere. La chat mostra **Salvato nel tuo profilo** con **Annulla**. I fatti sul lavoro, come progetti, clienti e strumenti, restano nella memoria del bot. I bot non salvano informazioni su salute, religione, politica, sessualità o problemi economici, a meno che tu non chieda di ricordarle. Per impedire ai bot di salvare fatti su di te, disattiva **Impara su di me dalle chat**. Puoi anche aggiungere, modificare, fissare ed eliminare i fatti direttamente, e **Importa da ChatGPT o Claude** li compila dalla memoria di un altro assistente.

**Dove è condiviso:** Su di me e i fatti imparati vengono usati solo negli spazi di lavoro in cui sei l'unico membro. In uno spazio di lavoro di team sono disattivati finché non attivi **Usa ciò che ho condiviso in …** per quello spazio di lavoro, e si disattivano da soli quando qualcun altro entra in uno dei tuoi spazi di lavoro. Solo tu puoi vedere Su di te. È incluso nell'esportazione dei tuoi dati e viene eliminato con il tuo account. Finché fai parte di uno spazio di lavoro con la crittografia dei dati inattivi attiva, Su di te è crittografato con una chiave tutta tua.

**Siti per adulti:** disattivati di default. Attivali in Su di te, oppure seleziona **Consenti** quando un bot lo chiede, e conferma di avere almeno 18 anni. I bot aprono allora siti per adulti quando lo chiedi, e ne elencano i contenuti come testo, senza immagini. Funziona solo quando lo chiedi da Casama sul web, dall'app desktop o dal download diretto per Android (non dalle app dell'App Store, di Google Play o del Mac App Store), e solo in una chat che nessun altro legge. Niente che coinvolga minori, materiale non consensuale o persone private reali, qualunque sia l'impostazione.

## Importa ricordi da ChatGPT o Claude

Se ChatGPT o Claude ti conoscono già, porta qui quello che sanno.

1. Apri la schermata **Memoria** del bot e seleziona il pulsante di importazione (**Importa ricordi da ChatGPT o Claude**).
2. **Copia** il prompt in ChatGPT o Claude, poi incolla la risposta in **La sua risposta** e seleziona **Avanti**.
3. Casama trasforma la risposta in fatti e preferenze. Togli la spunta a ciò che è sbagliato, poi seleziona **Salva**.

Solo chi gestisce il bot può importare ricordi. Vedi [Modelli, condivisione e importazione](/guide/sharing) per importare agenti interi.

## Dove viene conservata la memoria

Di default, la memoria si trova nel tuo database di Casama. Proprietari e amministratori dello spazio di lavoro possono invece conservarla in Honcho o Supermemory, con l'account dello spazio di lavoro. La schermata della memoria, l'esportazione dei dati e l'eliminazione dell'account funzionano allo stesso modo in entrambi i casi.

1. Vai in **Impostazioni** → **Impostazioni spazio di lavoro** → **Dove viene conservata la memoria**.
2. Scegli **Supermemory** o **Honcho** e incolla la **Chiave API**.
3. Facoltativo: per Honcho, uno **Spazio di lavoro Honcho** (lascia vuoto per usarne uno creato per questo spazio di lavoro Casama). Per un Honcho o un Supermemory self-hosted, il suo **Indirizzo del server**.
4. Attiva **Copia i ricordi attuali** per portare con te i ricordi di tutti i bot, compresi quelli fissati.
5. Seleziona **Salva**. Casama controlla la connessione prima di salvare.

Per tornare indietro, apri lo stesso pannello e scegli **Usa di nuovo la memoria integrata**. I ricordi salvati nel fornitore restano lì, e quelli della memoria integrata non sono mai stati rimossi.

::: warning Eliminazioni in Honcho
Honcho non può eliminare un singolo messaggio, quindi eliminare un ricordo lì lo nasconde invece di cancellarlo. Eliminare il tuo account elimina l'intera sessione Honcho di ogni bot.
:::

## Aggiungi conoscenza

Dai a un bot dei documenti in cui cercare e risponderà basandosi su di essi, citando la fonte.

1. Apri **Profilo del bot** → **Conoscenza**, poi **Aggiungi conoscenza**.
2. Scegli cosa aggiungere:
   - **File**: seleziona **Scegli file** e scegli file PDF, Word (`.docx`), Markdown, HTML, CSV o di testo, fino a 50 alla volta.
   - **Sito web**: inserisci l'**Indirizzo sito web**. Casama legge fino a 50 pagine dello stesso sito.
   - **GitHub**: incolla un **Link GitHub** a un repository. Casama legge fino a 300 dei suoi file Markdown, di testo, HTML e CSV.
3. Proprietari e amministratori dello spazio di lavoro possono attivare **Condividi con ogni bot nello spazio di lavoro**.
4. Seleziona **Aggiungi**.

Le fonti vengono lette entro circa un minuto. Ognuna mostra **In attesa di lettura**, **Lettura…**, il numero di documenti e passaggi, o il motivo per cui non è stato possibile leggerla. Usa **Sincronizza ora** per leggere di nuovo una fonte, o **Elimina** per rimuoverla.

I PDF vengono letti pagina per pagina, e se un PDF ha un titolo proprio viene usato quello. Un PDF scansionato non ha testo da leggere, quindi fallisce con "This PDF has no text to read, probably because it's a scan" invece di essere aggiunto vuoto. Carica una versione con testo selezionabile.

La scansione dei siti web segue il `robots.txt` del sito e si identifica come `CasamaBot`. I repository privati usano il segreto `GITHUB_TOKEN` dello spazio di lavoro (consentito per `api.github.com`). Vedi [App e connessioni](/guide/connections).

### Come la conoscenza resta aggiornata

- I file caricati vengono letti una volta sola.
- Siti web, repository e fonti da connessioni si aggiornano ogni 24 ore. Tramite l'API puoi scegliere qualsiasi intervallo da 1 a 168 ore quando aggiungi una fonte (`sync_every_hours`).
- Un aggiornamento ricalcola gli embedding solo dei passaggi cambiati, e una fonte senza modifiche non viene riscritta affatto, quindi aggiornare spesso un sito che cambia raramente non costa quasi nulla.
- Una fonte che fallisce viene riprovata dopo 6 ore. Un file illeggibile viene segnalato senza fermare gli altri.

### Come i bot usano la conoscenza

Quando una domanda lo richiede, il bot cerca nelle proprie fonti e in quelle condivise dello spazio di lavoro, con la stessa ricerca per significato e parole della memoria. I risultati tornano come passaggi numerati con il documento, il punto in cui si trovano (un titolo, una pagina o righe di un CSV) e un link, e al bot viene chiesto di citarli. Nella chat, il passaggio di ricerca elenca le fonti usate.

Tutti quelli che possono chattare con un bot ne condividono la conoscenza, perché le fonti appartengono al bot o allo spazio di lavoro, non a una persona. Solo chi gestisce il bot può cambiarne le fonti, e solo gli amministratori possono cambiare quelle condivise.

## Crittografia

Con la crittografia dei dati inattivi attiva, i ricordi e i passaggi della conoscenza vengono crittografati prima di essere salvati. La ricerca trova allora le corrispondenze per significato, non per parole esatte nel testo crittografato. Vedi [Privacy e sicurezza](/guide/privacy).

## Limiti

- I **PDF scansionati** non si possono leggere: il riconoscimento del testo (OCR) non è supportato.
- Le **fonti da connessioni** (l'indicizzazione di ciò che restituisce un'app collegata come Notion o Google Drive) funzionano solo tramite l'API (`POST /v1/knowledge-sources` con `kind: connection`). Le modifiche nell'app vengono recepite al prossimo aggiornamento, non subito.
- L'app non può cambiare la frequenza di aggiornamento di una fonte, e l'intervallo non si può cambiare dopo aver aggiunto la fonte.
- L'app non può cambiare il limite di pagine di un sito web. Tramite l'API, `max_pages` arriva fino a 200.
- Honcho e Supermemory individuano solo i ricordi duplicati esatti, non quelli quasi uguali. I ricordi non si possono riportare da un fornitore alla memoria integrata.
- La ricerca nella chat mostra le fonti nel passaggio di ricerca, non in un elenco separato sotto la risposta.

## Correlati

- [Chattare con un bot](/guide/chat)
- [Modelli, condivisione e importazione](/guide/sharing)
- [Privacy e sicurezza](/guide/privacy)
- [Bot e modelli](/guide/bots)
