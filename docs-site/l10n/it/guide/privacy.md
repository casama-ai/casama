# Privacy e sicurezza

Le tue chat, i tuoi ricordi e i tuoi file ti appartengono. Questa pagina spiega come esportare i tuoi dati, eliminare il tuo account, decidere per quanto tempo conservare la cronologia delle esecuzioni, crittografare i contenuti dello spazio di lavoro e proteggere il tuo accesso. Spiega anche cosa Casama non invia mai a un modello o altrove.

<ReelEmbed id="g7" />

## Schede live

Le schede live di meteo, prezzi, tassi e altro chiedono ai servizi di dati pubblici solo ciò che viene cercato (un luogo arrotondato a circa un chilometro, un ticker, una valuta, una parola; per le tariffe aeree i luoghi, le date e il numero di viaggiatori; per un pacco il numero di tracciamento), mai il tuo nome, il tuo account o la tua chat. Un monitoraggio dei prezzi conserva il viaggio e l'ultimo prezzo sul server di Casama finché non termina, e i controlli inviano solo il viaggio. Quando una scheda tariffe dice che i suoi link sono di affiliazione, **Prenota** apre prima il link della rete di affiliazione, così quella rete vede il tocco prima che si apra il sito di prenotazione. **Compare on Aviasales** funziona allo stesso modo: apre il link della rete di affiliazione con il viaggio (luoghi, date, viaggiatori e classe), poi Aviasales. La tua città per le schede (**Impostazioni > Schede**) è una città, non un indirizzo. Vedi [Schede live](/guide/live-cards).

## Segnala o blocca

Se la risposta di un bot è dannosa, tienila premuta (o fai clic destro su un computer) e scegli **Segnala risposta**. Puoi anche segnalare un bot condiviso con il tuo team dal suo profilo, un elemento della galleria dalla sua pagina e una persona da **Impostazioni > Persone**. Le segnalazioni arrivano a chi gestisce il server, che le esamina una per una e può rimuovere contenuti o sospendere uno spazio di lavoro.

Tocca una persona in **Impostazioni > Persone** per **bloccarla**. Le persone bloccate non possono invitarti in uno spazio di lavoro, e segnalare qualcuno lo blocca anche. Vedi e annulla i blocchi in **Impostazioni > Privacy > Persone bloccate**.

## Esporta i tuoi dati

1. Apri **Impostazioni** e, in **Accesso e sicurezza**, tocca **Privacy**.
2. In **I tuoi dati**, tocca **Esporta i miei dati**.
3. Salva o condividi il file ZIP. L'app mostra **Esportazione pronta** con le sue dimensioni.

Dalla CLI:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

L'esportazione viene creata con i tuoi permessi, quindi contiene esattamente ciò che puoi vedere. Contiene `account.json`, `workspaces.json` e una cartella per spazio di lavoro con file JSON per bot, conversazioni, messaggi, allegati, esecuzioni e relativi eventi, approvazioni, ricordi, competenze, routine, ticket, computer, checkpoint, connessioni, utilizzo, dati di fatturazione, membri e registro di controllo.

Non contiene mai valori segreti, chiavi dei modelli, hash dei token, token push dei dispositivi, vettori della memoria o audio vocale. Segreti e chiavi compaiono solo per nome.

L'esportazione non include ciò che i bot hanno creato nella [Libreria](/guide/library), come pagine, immagini e file conservati. Aprili o scaricali dalla Libreria. Per conservare una singola chat, esportala da sola in Markdown o JSON (`GET /v1/conversations/{id}/export`).

## Elimina il tuo account

1. Apri **Impostazioni → Privacy**.
2. In **Zona pericolosa**, tocca **Elimina il mio account**.
3. Digita la tua email per confermare.

Vieni disconnesso ovunque contemporaneamente, i tuoi dispositivi smettono di ricevere notifiche push e l'app mostra la data in cui i tuoi dati verranno cancellati. Dalla CLI:

```sh
casama account delete --confirm ana@example.com
```

### Cosa viene eliminato

| Cosa | Quando |
| --- | --- |
| Le tue sessioni, i dispositivi per le notifiche push e i dati condivisi dei dispositivi | Subito |
| I rinnovi dei piani che paghi sul web | Subito (vedi [Piani a pagamento](#paid-plans)) |
| Gli spazi di lavoro di cui sei l'unico proprietario, con i loro bot, chat e computer (compresi gli snapshot dei computer) | Dopo il periodo di tolleranza |
| Il tuo account | Dopo il periodo di tolleranza |
| La tua partecipazione agli spazi di lavoro che hanno un altro proprietario | Dopo il periodo di tolleranza; lo spazio di lavoro e i suoi dati restano |

Il periodo di tolleranza è impostato dal server con `ACCOUNT_DELETION_GRACE_DAYS` (da 0 a 30 giorni, predefinito 7). La schermata di conferma mostra la data esatta.

::: warning
Uno spazio di lavoro di cui sei l'unico proprietario viene eliminato con il tuo account, anche se lo usano altre persone. Non esiste ancora una schermata per rendere proprietario qualcun altro, quindi chiedi prima aiuto se lo spazio di lavoro deve restare.
:::

### Piani a pagamento

- **I piani acquistati sul web vengono annullati per te.** Questo riguarda gli spazi di lavoro di cui sei l'unico proprietario e qualsiasi altro piano fatturato al tuo indirizzo email. Il piano non si rinnoverà, e una prova gratuita non si trasformerà in un addebito. I pagamenti già effettuati non vengono rimborsati. Un pagamento ancora in errore o in sospeso viene annullato subito.
- **I piani acquistati nell'App Store o su Google Play continuano a essere addebitati finché non li annulli lì.** Solo tu puoi annullarli. Quando elimini l'account ti viene indicato quali si rinnovano ancora, con un link, e l'email di conferma lo ripete: [Abbonamenti App Store](https://apps.apple.com/account/subscriptions) o [Abbonamenti Google Play](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Questo elenco riguarda gli spazi di lavoro di cui sei l'unico proprietario, quindi se hai acquistato un piano per uno spazio di lavoro condiviso, controlla anche il tuo store.

Ricevi un'email che conferma l'eliminazione, con la data in cui i tuoi dati verranno cancellati.

## Immagini

Le foto del profilo e le immagini dei bot vengono ritagliate sul tuo dispositivo. Il server ne rimuove i metadati (la fotocamera, il luogo in cui è stata scattata una foto) prima di salvarle, e le serve solo tramite un indirizzo che cambia a ogni nuova immagine e viene dato solo a chi può vedere il profilo o il bot. Un bot conserva le ultime cinque immagini e le copie non ritagliate delle due più recenti (per **Ritaglia di nuovo**); vengono eliminate insieme al bot. Vedi [Dai un'immagine al tuo bot](/guide/bots#give-your-bot-a-picture).

## Account inattivi

Uno spazio di lavoro che nessuno usa da 30 giorni va a riposo: le sue routine, i monitoraggi, le sincronizzazioni programmate e le esecuzioni attivate dalle email si mettono in pausa, e non viene eliminato nulla. Si risveglia quando un membro apre Casama, qualcuno scrive al bot in un'app di chat collegata o viene usata la chiave API dello spazio di lavoro. Le routine riprendono dalla loro prossima esecuzione, senza recuperare quelle perse. Le email all'indirizzo di un bot contano come utilizzo quando arrivano dai mittenti consentiti del bot e il dominio del mittente le conferma, lo stesso controllo che decide se il bot risponde. Le email dall'indirizzo del tuo account contano come utilizzo di Casama da parte tua. Le email di sconosciuti, o non confermate, non contano mai; mentre uno spazio di lavoro è a riposo vengono conservate ma non avviano nulla.

Due passaggi successivi rimuovono dati. Dopo 6 mesi di inutilizzo, vengono rimossi i file salvati dei computer dello spazio di lavoro (il computer resta e riparte da zero). Dopo 12 mesi in cui la persona non usa Casama (24 mesi se ha mai pagato), l'account viene rimosso con la normale eliminazione dell'account, seguita da un periodo di tolleranza di 7 giorni in cui accedere la annulla.

Su un server self-hosted tutto è **Off** di default. Il proprietario dell'istanza imposta ogni passaggio su **Off**, **Report** o **On** in **Admin → Overview → Inactive accounts**. **Report** si limita a contare cosa succederebbe, e la scheda mostra i numeri. **Admin → Users** mostra lo stato di ogni account e ha un interruttore **Keep**. Un passaggio impostato su **On** agisce solo 14 giorni dopo che il proprietario ha premuto **Email everyone about the rule**. Il job gira ogni giorno alle 04:05 UTC.

Non vengono mai toccati: gli spazi di lavoro a pagamento, le concessioni attive del piano Gratuito, i crediti acquistati non scaduti, gli account che detengono un dominio acquistato tramite Casama, gli amministratori dell'istanza, gli account contrassegnati con **Keep**, gli autori di elementi della galleria e gli spazi di lavoro con una segnalazione di contenuto aperta.

## Conservazione della cronologia delle esecuzioni

Ogni esecuzione conserva una cronologia degli eventi: chiamate agli strumenti, output ed errori. Proprietari e amministratori dello spazio di lavoro scelgono per quanto tempo conservarla.

1. Apri **Impostazioni → Privacy**.
2. In **Spazio di lavoro**, imposta **Conserva cronologia esecuzioni per**: 30, 90, 180, 365 o 730 giorni.

Il valore predefinito è 180 giorni. Gli eventi delle esecuzioni più vecchi vengono eliminati automaticamente ogni giorno. Tramite l'API puoi impostare qualsiasi valore da 7 a 3650 giorni (`run_event_retention_days`).

Le email all'[indirizzo email](/guide/bot-email) di un bot vengono conservate come i contenuti delle chat: sigillate allo stesso modo, eliminate con lo spazio di lavoro e mai usate per analisi statistiche. Le email di sconosciuti scadono dopo 30 giorni. Liberare un indirizzo ne elimina le email dopo 30 giorni, ed eliminare il bot, lo spazio di lavoro o l'account le elimina insieme al resto dei dati.

## Crittografa i contenuti dello spazio di lavoro

I proprietari dello spazio di lavoro possono crittografare i contenuti prima che vengano salvati nel database, con una chiave che appartiene allo spazio di lavoro.

1. Apri **Impostazioni → Impostazioni spazio di lavoro**.
2. In **Crittografa contenuti**, tocca **Attiva** e conferma.

Lo stato mostra **Attivazione: crittografia di ciò che è già salvato** mentre i contenuti esistenti vengono crittografati in background, poi **Attiva, con la chiave del server** o **Attiva, con AWS KMS**. Disattivandola, tutto viene decrittografato allo stesso modo, poi la chiave viene eliminata quando non la usa più nulla.

Cosa viene crittografato: messaggi, dettagli degli eventi delle esecuzioni, ricordi, riepiloghi delle conversazioni, ticket e relativi commenti, pagine (con le loro versioni) e testo della conoscenza.

Cosa cambia quando è attiva:

- La ricerca per parole esatte non trova più il testo dentro i contenuti crittografati. Titoli e nomi vengono ancora trovati, e la ricerca nella memoria e nella conoscenza funziona ancora per significato.
- Se lo spazio di lavoro viene eliminato, la sua chiave viene distrutta e i contenuti non si possono recuperare.
- Non devi conservare né copiare alcuna chiave. Casama crea la chiave dello spazio di lavoro e la cifra con la chiave del server.

Per ruotarla, tocca **Ruota chiave**. La chiave dello spazio di lavoro viene ricifrata con la chiave attuale del server; i contenuti restano leggibili e non viene ricrittografato nulla.

Se pensi che una copia del database sia trapelata, ruotare non basta: chi ha la copia e la vecchia chiave del server potrebbe ancora aprirla. Un proprietario può invece sostituire la chiave dello spazio di lavoro tramite l'API (`POST /v1/orgs/{id}/encryption/replace-key`). I nuovi contenuti usano subito la nuova chiave, e quelli esistenti passano alla nuova chiave in background; nel frattempo tutto resta leggibile. Questo sostituisce anche le chiavi di Su di te dei membri dello spazio di lavoro. Su un server self-hosted, il proprietario dell'istanza può sostituire tutte le chiavi del server in una volta. Nell'app non c'è ancora un pulsante per farlo.

::: tip Self-hosting
La crittografia richiede `CONTENT_ENCRYPTION_KEY` (32 byte, base64) o una chiave AWS KMS sul server. `install.sh` genera la chiave per le nuove installazioni e la aggiunge in quelle più vecchie alla successiva esecuzione. Senza chiave, l'impostazione mostra **Non disponibile: questo server non ha una chiave di crittografia configurata**. Vedi [Configurazione](/self-hosting/configuration).
:::

## Accesso in due passaggi

L'accesso in due passaggi chiede un codice a 6 cifre da un'app di autenticazione ogni volta che accedi.

1. Apri **Impostazioni → Accesso in due passaggi**.
2. Tocca **Configura un'app di autenticazione**.
3. Scansiona il codice QR con un'app di autenticazione (come 1Password, Google Authenticator o Authy), oppure digita la **Chiave di configurazione**.
4. Inserisci il **Codice a 6 cifre** e tocca **Verifica**.

Puoi aggiungere più di un autenticatore con **Aggiungi un altro autenticatore**, e rinominare o rimuovere ciascuno. Rimuovere il tuo unico autenticatore disattiva l'accesso in due passaggi.

Dopo che hai inserito la password, l'app chiede **Inserisci il codice** prima di ogni altra cosa. Anche la CLI chiede il codice, oppure lo prende da `casama login --code` o dalla variabile d'ambiente `CASAMA_2FA_CODE`.

Gli spazi di lavoro possono richiedere l'accesso in due passaggi a proprietari e amministratori. Vedi [Spazi di lavoro e team](/guide/workspaces#require-two-step-sign-in-for-admins).

## Passkey

Una passkey ti fa accedere con Face ID, un'impronta o il blocco schermo, senza password né email.

1. Apri **Impostazioni** e, in **Accesso e sicurezza**, tocca **Passkey**.
2. Tocca **Aggiungi una passkey** e segui le indicazioni del dispositivo.

Ogni telefono, computer o gestore di password conserva la propria passkey. Aggiungine altre con **Aggiungi un'altra passkey**, e rinomina o rimuovi ciascuna.

## Blocco app

Il blocco app ti chiede di sbloccare Casama quando si apre e dopo un periodo di assenza, così chi ha in mano il tuo telefono sbloccato o siede al tuo computer non può leggere le tue chat.

1. Apri **Impostazioni** e, in **Accesso e sicurezza**, tocca **Blocco app**.
2. Attiva **Blocca Casama** e supera il controllo una volta.

Cosa lo sblocca dipende dal dispositivo:

| Dispositivo | Si sblocca con |
| --- | --- |
| iPhone e iPad | Face ID, Touch ID o il codice |
| Android (9 e versioni successive) | La tua impronta, il volto o il blocco schermo |
| Mac | Touch ID o la password del Mac |
| Windows | Windows Hello |
| Linux, Android 8 e dispositivi senza blocco schermo | Un PIN a 6 cifre a tua scelta |
| Web | Una delle tue [passkey](#passkeys) (Casama propone di aggiungerne una) |

**Blocca dopo** imposta per quanto tempo Casama può restare inattiva prima di chiedere di nuovo: **Subito**, 1, 5 o 15 minuti, o 1 ora. Inattiva significa in background o ridotta a icona e, su un computer, anche dietro altre app o mentre il computer è in sospensione o lo schermo è bloccato.

Mentre il blocco è attivo:

- Il selettore delle app mostra una copertina neutra invece delle tue chat. Su Android 13 e versioni successive, lo fanno anche le app recenti. Su Android puoi anche attivare **Blocca screenshot**, che esclude Casama da screenshot, registrazioni dello schermo e condivisione dello schermo.
- Il tuo accesso viene conservato nel portachiavi del dispositivo invece che nel file delle impostazioni dell'app.
- Link, condivisioni e tocchi sulle notifiche aprono comunque la loro pagina, che compare quando sblocchi. Le chiamate squillano comunque, e la schermata di blocco indica quando ce n'è una in attesa.
- Il notch del Mac, la barra dei menu e l'area di notifica di Windows e Linux non inviano nulla e non rispondono alle richieste. **Consenti**, **Rifiuta** e le domande a un bot aprono invece Casama. **Ferma** funziona comunque.
- Consenti e Rifiuta nella schermata di blocco di un telefono e nelle notifiche richiedono comunque Face ID, il codice o il blocco schermo, come prima.
- I [widget](./widgets) mostrano solo conteggi, nomi dei bot e orari, e i loro pulsanti aprono Casama, a meno che tu non attivi **Mostra dettagli nei widget** in Impostazioni → Widget. Un widget **Lavagna** mostra solo il nome di ogni lavagna e il bot.
- Il tuo [orologio](./apple-watch) mostra solo conteggi e nomi dei bot, non ciò che hanno scritto i bot, finché non attivi **Mostra dettagli sull’orologio** in Impostazioni → Orologio. Un orologio ha una propria chiave che può rispondere alle richieste a rischio basso e medio e a nulla di più; rimuovila in Impostazioni → Orologio.

Se lo sblocco non funziona (hai rimosso il codice del dispositivo o hai sbagliato il PIN cinque volte), tocca **Esci** nella schermata di blocco e accedi di nuovo. Uscire dalla schermata di blocco disattiva il blocco su quel dispositivo. Il blocco appartiene a un account su un dispositivo: chi accede con un altro account sullo stesso dispositivo lo trova disattivato.

Il blocco protegge Casama su quel dispositivo. Non crittografa la copia offline delle tue chat nell'app e non sostituisce il blocco schermo del dispositivo.

### Conferma azioni rischiose

Con **Conferma azioni rischiose** attiva (l'impostazione predefinita, con o senza il blocco app), Casama ti chiede di sbloccare di nuovo prima di:

- eliminare il tuo account o esportare i tuoi dati,
- creare una chiave per app IA, una chiave Casama Link o un link a un bot,
- aprire il portale di fatturazione o cambiare i posti aggiuntivi,
- ruotare la chiave di crittografia dello spazio di lavoro,
- consentire una richiesta ad alto rischio (rifiutare non chiede mai conferma),
- prendere il controllo di un computer.

Dove il dispositivo non ha nulla con cui chiedere (nessun blocco schermo, nessun PIN, nessuna passkey sul web), queste azioni procedono senza controllo. Una richiesta ad alto rischio consentita dal notch del Mac o dall'area di notifica si apre in Casama, quindi il controllo avviene lì.

### Nascondi testo risposta

**Nascondi testo risposta**, nella stessa pagina, fa sì che le notifiche delle risposte dicano quale bot ha risposto, senza le sue parole. È lo stesso interruttore di **Impostazioni → Notifiche** e vale per tutti i tuoi dispositivi.

Gli spazi di lavoro possono richiedere il blocco app. Vedi [Spazi di lavoro e team](/guide/workspaces#require-the-app-lock).

## Siri e Spotlight

**In arrivo con il prossimo aggiornamento dell'app.** Le app negli store non hanno ancora Siri e Spotlight.

Su un iPhone o un Mac, Siri può fare una domanda a un bot, eseguire una routine e dire cosa ti aspetta (vedi [Chat](/guide/chat#siri)). Su iOS 27 e macOS 27 può anche inviare o preparare un messaggio per un bot, cercare in Casama e aprire una chat. Ciò che Siri legge ad alta voce esce da Casama: Siri e Apple Intelligence di Apple gestiscono la risposta del bot come qualsiasi altra cosa che Siri dice. Siri ti chiede prima di sbloccare il dispositivo.

- Un messaggio che invii a voce arriva al bot come qualsiasi messaggio che scrivi.
- Con il blocco app attivo, o con **Nascondi testo risposta** attivo, Siri dice quale bot ha risposto, mai cosa ha detto. Con il blocco app attivo, Siri non invia nulla: Casama si apre invece dietro la sua schermata di blocco.
- **Impostazioni → Privacy → Mostra in Spotlight e Siri** (attiva di default) permette a Spotlight e Siri di trovare per nome i tuoi bot, le routine e le chat su questo dispositivo. Vengono inclusi solo i nomi dei bot, i nomi delle routine e i titoli delle chat, mai ciò che si dice in una chat. Mentre il blocco app è attivo non viene incluso nulla, quindi Siri non può trovare i tuoi bot per mandare loro un messaggio a voce. L'elenco viene svuotato quando esci dall'account, cambi spazio di lavoro o disattivi l'interruttore.

## Link pubblici

Tutto ciò che condividi con un link pubblico può essere aperto da chiunque abbia il link, senza accedere. Questo vale per gli elementi della Libreria, le pagine e i link alle chat in sola lettura. Un link pubblico a una chat mostra la chat come la vedeva chi l'ha avviata, ed elenca gli allegati per nome senza renderli disponibili. Una chat che contiene dati personali del tuo dispositivo non può essere resa pubblica.

Per gli elementi della Libreria e le chat, rendere di nuovo pubblico qualcosa crea un nuovo link, e quello vecchio smette di funzionare. Le pagine pubbliche e gli elementi della Libreria possono essere segnalati da chiunque. Dopo le segnalazioni di tre persone diverse, l'elemento viene nascosto finché il proprietario dell'istanza del server non lo esamina. Vedi [Condivisione](/guide/sharing) e la [Libreria](/guide/library).

## Cosa i modelli non vedono mai

- **Segreti.** I bot fanno riferimento ai segreti con segnaposto come `{{secret:NAME}}`. Casama inserisce il valore reale solo quando una richiesta va a un host consentito dal segreto, dopo che il modello ha scritto la chiamata. I seed per l'accesso in due passaggi producono sempre e solo codici. I valori segreti noti vengono sostituiti con `[secret:NAME]` prima che qualcosa raggiunga il modello, la cronologia dell'esecuzione o i log.
- **Chiavi dei modelli e token delle connessioni.** Restano nel vault del server e vengono usati dal server, non dal bot.

Vedi [Autonomia, approvazioni e regole sulle azioni](/guide/autonomy#untrusted-content) per come Casama gestisce i contenuti non attendibili.

## Tracciamento delle esecuzioni

Ogni esecuzione riceve un id di traccia, mostrato nella cronologia dell'esecuzione con **Copia**. Se il server usa un collector OpenTelemetry, ogni esecuzione, passaggio del modello e chiamata a uno strumento diventa uno span con modello, conteggio dei token, costo, nome dello strumento, rischio ed esito. Gli span non contengono mai prompt, messaggi, argomenti o risultati.

Un server self-hosted può anche inviare le chiamate ai modelli a Langfuse per il debug. Queste includono input e output del modello, con segreti e chiavi dei modelli rimossi. Gli spazi di lavoro possono escludersi con l'impostazione `llm_tracing` dello spazio di lavoro tramite l'[API](/develop/api).

## Telemetria e statistiche di utilizzo

- **Ping di utilizzo:** disattivato di default. Un server self-hosted invia solo il [rinnovo della licenza](/self-hosting/what-goes-home), a meno che il proprietario non imposti `TELEMETRY=on`. In quel caso, una volta a settimana invia anche un id casuale dell'istanza, la versione di Casama e il numero di bot e utenti attivi negli ultimi 7 giorni. Nient'altro. La console di amministrazione mostra se è attivo.
- **Statistiche del prodotto:** su Casama Cloud, l'app e il server ufficiali raccolgono metriche di utilizzo (visualizzazioni delle schermate, traguardi raggiunti, riepiloghi dell'attività giornaliera) in PostHog, e gli stessi eventi (senza i riepiloghi per spazio di lavoro) in Google Analytics 4, per migliorare l'app. Google Analytics funziona senza id pubblicitari, Google Signals o personalizzazione degli annunci. Un unico interruttore li copre entrambi: puoi escluderti in qualsiasi momento in **Impostazioni → Privacy → Condividi dati di utilizzo**. Sui server self-hosted le statistiche del prodotto sono completamente disattivate, a meno che il proprietario del server non imposti esplicitamente `PRODUCT_ANALYTICS=on` e fornisca le chiavi di PostHog o Google Analytics (`ANALYTICS_PROVIDERS` sceglie quali).
- **Chi viene contato:** una persona viene identificata solo dal suo id account, solo su Casama Cloud e solo finché il suo interruttore è attivo. Gli amministratori dello spazio di lavoro possono anche disattivare i dati di utilizzo per un intero spazio di lavoro in **Impostazioni → Privacy → Dati di utilizzo per questo spazio di lavoro**. Il lavoro automatico (routine, monitoraggi, app di chat) viene contato per spazio di lavoro, mai come attività di una persona. Eliminare il tuo account elimina anche le tue statistiche.
- **Sul server di qualcun altro:** l'app ufficiale collegata a un server self-hosted invia segnalazioni di arresto anomalo e un ping anonimo al giorno che dice "l'app è stata usata oggi". Niente schermate, niente eventi, niente id account.
- **Segnalazioni di errore:** un'app invia le segnalazioni di arresto anomalo a un servizio alla volta: Sentry, PostHog o, nelle app ufficiali per iOS, Android, Wear OS e macOS, Firebase Crashlytics (Apple Watch e l'estensione del browser usano Sentry, e nell'estensione è disponibile anche PostHog). Quale servizio viene usato può cambiare senza un aggiornamento dell'app; le segnalazioni restano le stesse, senza il tuo id account. Le segnalazioni non contengono mai testo dei messaggi, prompt, segreti, dati personali del dispositivo, URL delle pagine del browser o indirizzi email. Disattivare **Condividi dati di utilizzo** (o **Condividi segnalazioni di arresto** sull'orologio o nell'estensione del browser) ferma anche le segnalazioni di arresto anomalo ed elimina quelle di Crashlytics non ancora inviate. Le build che crei tu non inviano nulla, a meno che tu non configuri le tue chiavi.
- **I siti web di Casama:** casama.ai, questa documentazione, la galleria e la pagina della web app inviano gli errori degli script a Sentry: l'errore, l'indirizzo della pagina senza la query e il tuo browser. Non viene caricato nulla finché una pagina non si rompe, non viene salvato nulla sul tuo dispositivo e non viene inviato nulla quando il browser invia Do Not Track o Global Privacy Control.

## Misurare i nostri annunci

Casama si pubblicizza su Facebook e Instagram di Meta. Casama non mostra mai annunci dentro Casama. Per capire quali annunci funzionano, il server di Casama Cloud comunica a Meta quando qualcuno arrivato da uno di quegli annunci si iscrive alla lista d’attesa, crea un account, inizia a usare Casama, avvia una prova o paga. Le regole complete sono nell'[informativa sulla privacy](https://casama.ai/privacy#ads).

- **Cosa riceve Meta:** il nome e l'orario del passaggio e, per un pagamento, importo e valuta. Per una visita al sito web, anche l'id del clic sull'annuncio (`fbclid`), l'indirizzo IP e il browser. Per le app per iPhone, iPad e Android, l'id anonimo di Meta per l'app e i dettagli dell'app e del dispositivo; su Android anche l'install referrer di Google Play e, finché l'interruttore è attivo, l'ID pubblicità tramite l'SDK di Meta; su iPhone e iPad, l'identificatore pubblicitario tramite l'SDK di Meta solo dopo che hai consentito il tracciamento.
- L'**SDK di Meta** nelle app per iPhone, iPad e Android segnala solo installazioni e aperture dell'app.
- **iPhone e iPad chiedono prima.** Una volta, dopo le prime schermate di configurazione, l'app mostra la richiesta di tracciamento di Apple. Solo dopo **Consenti** l'SDK di Meta entra in funzione e il server comunica a Meta i tuoi passaggi. Dopo **Chiedi all'app di non tracciare** (o nessuna risposta), niente su di te arriva a Meta in alcun modo. L'app segnala comunque la sua installazione a SKAdNetwork di Apple, che fornisce solo totali anonimi. Cambia la risposta nell'app Impostazioni (Casama → Consenti tracciamento); **Impostazioni → Privacy → Consenti tracciamento** in Casama la mostra.
- **Cosa Meta non riceve mai:** nomi, indirizzi email (con o senza hash), chat, file, contenuti di bot o spazi di lavoro, dati del dispositivo, dati sulla salute o dati utente di Google.
- **Quando non arriva nulla a Meta:** nel SEE, nel Regno Unito e in Svizzera; dall'app per iPhone e iPad senza Consenti; dalle app per Mac, Windows, Linux e orologio e dall'estensione del browser; dai server self-hosted e dalle build della community; quando un browser invia Global Privacy Control o Do Not Track.
- **L'interruttore:** **Impostazioni → Privacy → Aiutaci a misurare i nostri annunci**, attivo di default dove la legge lo consente. Disattivare **Condividi dati di utilizzo** disattiva anche questo, e lo stesso vale se un amministratore disattiva i dati di utilizzo per lo spazio di lavoro.
- **casama.ai** continua a non impostare cookie e a non eseguire script pubblicitari o di tracciamento: non c'è alcun Meta Pixel. Il sito conserva le etichette con cui è arrivata una visita (`utm_*`, `fbclid`) e il nome host del sito di provenienza nel session storage della scheda, e le trasmette quando ti iscrivi alla lista d’attesa o apri l'app.

## Limiti

- L'app non ha una schermata per cambiare i ruoli dei membri, quindi rendere proprietario qualcun altro prima di eliminare il tuo account non è ancora possibile nell'app.
- Una volta richiesta, un'eliminazione non si può annullare dall'app.
- L'esclusione `llm_tracing` non ha un interruttore nell'app.

## Prevenzione degli abusi del piano Gratuito

Casama Cloud conserva hash con chiave di indirizzi email normalizzati, domini email personalizzati, identificatori di installazione dell'app e identificatori di account OAuth per impedire richieste gratuite ripetute e autoinviti. Conserva indirizzi IP e prefissi di rete sottoposti a hash per un massimo di 30 giorni. Gli hash delle richieste possono sopravvivere all'eliminazione dell'account per impedire richieste duplicate. I server self-hosted non eseguono questi controlli di Cloud.

## Domande sui tuoi dati

Scrivi a [privacy@casama.ai](mailto:privacy@casama.ai) per domande o richieste sulla privacy riguardanti i dati conservati da Casama Cloud. Su un server self-hosted, chiedi a chi lo gestisce.

## Correlati

- [Spazi di lavoro e team](/guide/workspaces)
- [Autonomia, approvazioni e regole sulle azioni](/guide/autonomy)
- [Memoria](/guide/memory)
- [Configurazione self-hosted](/self-hosting/configuration)
- [Operazioni](/self-hosting/operations)
