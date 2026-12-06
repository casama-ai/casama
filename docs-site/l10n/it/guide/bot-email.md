# L’indirizzo email di un bot

Ogni bot può avere un proprio indirizzo email, come `ada@example.com`. Dagliene uno e le persone potranno scrivergli via email; legge la posta e risponde nello stesso thread, con i file. Inoltragli qualsiasi cosa: bollette, prenotazioni, newsletter. Ogni thread compare anche come chat nell’app Casama.

È un servizio di Casama Cloud. Niente da configurare: nessun account, nessun DNS, nessun webhook. (I server self-hosted mantengono l’[app di chat email con il tuo indirizzo](/guide/chat-apps), in cui l’indirizzo è sul tuo dominio.)

<ReelEmbed id="b8" />

## Richiedi un indirizzo

Apri il bot, poi **Profilo del bot** → **Indirizzo email**, e scegli un nome. Oppure chiedi semplicemente al bot di procurarsi un indirizzo: propone un nome e tu approvi l’indirizzo completo prima che venga registrato.

Alcune regole:

- Un indirizzo per bot. Uno spazio di lavoro ne ha quanti ne consente il suo piano.
- I nomi vengono assegnati a chi arriva prima, su tutto Casama Cloud.
- **Un nome non si può cambiare in seguito**, e un nome rilasciato non viene mai riassegnato. Sceglilo con cura.
- L’indirizzo è per il bot: non ha credenziali di accesso e non puoi usarlo come tua casella di posta.

Subito dopo la richiesta, il bot ti invia un’email di benvenuto dal suo nuovo indirizzo. Rispondi, o inoltragli qualcosa, e guarda il thread comparire come chat. I thread email ricevono una risposta completa per esecuzione (con gli eventuali file allegati) invece di aggiornamenti passo per passo; se un lavoro richiede più di un minuto, il bot invia una breve email “ci sto lavorando” mentre lavora.

## Chi riceve risposta

Un bot risponde solo alla posta che arriva da te e dalle persone nel suo elenco **Mittenti consentiti**. La posta di chiunque altro viene conservata e mostrata, ma non avvia nulla: nessuna esecuzione, nessuna risposta. Aggiungi persone in **Profilo del bot** → **Indirizzo email** → **Mittenti consentiti**, o tocca **Consenti** sulla loro email nell’Attività dell’app di chat.

I mittenti vengono verificati, non si crede sulla parola. Un’email conta come inviata dal suo mittente solo quando il dominio del mittente lo conferma; una che dichiara un indirizzo consentito senza conferma viene trattata come proveniente da uno sconosciuto. Se inoltri da un secondo indirizzo (ad esempio quello di lavoro), aggiungi anche quello, altrimenti il bot resta in silenzio.

Alla posta automatica (rimbalzi, risposte di fuori sede, mailing list) non si risponde mai.

## Quando lo spazio di lavoro è a riposo

Uno spazio di lavoro che nessuno usa da 30 giorni va a riposo. La posta da te e dai tuoi mittenti consentiti conta come uso dello spazio di lavoro, quindi lo risveglia e il bot risponde. La posta degli sconosciuti non conta: mentre lo spazio di lavoro è a riposo viene conservata ma non avvia nulla. Vedi [Account inattivi](/guide/privacy#inactive-accounts).

## Metti in pausa, sposta e rilascia

- **Metti in pausa** impedisce al bot di rispondere e inviare; la posta viene comunque ricevuta e conservata.
- **Sposta** dà l’indirizzo e la sua posta a un altro bot dello spazio di lavoro.
- **Rilascia** smette di ricevere per sempre. La sua posta viene eliminata dopo 30 giorni, e il nome non viene mai riassegnato. Puoi sempre rilasciare un indirizzo; uno spazio di lavoro può richiedere al massimo il limite di indirizzi del suo piano più 3 indirizzi all’anno.

Eliminare il bot ritira il suo indirizzo allo stesso modo.

## Routine sulla posta

<ReelEmbed id="b8b" />

Una routine con un attivatore **Messaggi** può tenere d’occhio l’indirizzo: archiviare le ricevute inviate a `ada+receipts@example.com`, o mandarti un unico riassunto delle newsletter della settimana. La parte `+tag` è solo un’etichetta: chiunque può usare qualsiasi tag. Le routine sentono solo i mittenti confermati, a meno che tu non le lasci sentire tutti.

## Scrivere a persone nuove

Chiedi al bot di scrivere a qualcuno di nuovo e ti mostra prima l’intera email: ogni destinatario, l’oggetto e il testo. Approvi una volta per ogni email, a qualsiasi livello di autonomia. Le risposte tornano nella stessa chat. Una prima email a qualcuno di nuovo termina con una riga che spiega di cosa si tratta.

La posta a persone nuove ha limiti giornalieri (vedi [Limiti](/guide/limits)), e il piano Gratuito non può inviarne. La posta che rimbalza o viene segnalata troppo spesso mette in pausa l’indirizzo da sola; il proprietario dell’istanza può togliere la pausa da Admin. Chi risponde “stop” o “unsubscribe” non riceve più posta da quell’indirizzo.

## Iscriversi a servizi

<ReelEmbed id="b8c" />

Un bot può iscriversi a dei servizi con il proprio indirizzo e leggere da solo il codice di verifica: chiediglielo, approva l’iscrizione, e ti avvisa quando arriva il codice. Non usare mai l’indirizzo di un bot come indirizzo di recupero per una banca, un registrar di domini o un account di amministrazione.

## Spazio di archiviazione ed eliminazione della posta

La schermata Posta mostra quanto è piena la casella, ad esempio **312 MB di 500 MB**. Un’email conta con l’originale e i suoi allegati. Trenta giorni dopo l’arrivo di un’email, la sua copia originale viene eliminata; il testo e gli allegati restano, e lo spazio si libera.

Per fare spazio, elimina la posta tu stesso:

- **Una email:** aprila e tocca **Elimina**.
- **Diverse email, o interi thread:** **⋯ → Seleziona**, sceglile (o tieni premuto un thread), poi **Elimina**.
- **Posta vecchia:** **⋯ → Elimina posta più vecchia**, poi più vecchia di 30 giorni, 6 mesi o un anno.

La posta eliminata sparisce per sempre. I file che il bot ha già messo in una chat restano in quella chat. I bot non possono eliminare la posta. Eliminare non azzera il limite giornaliero di invio.

Ricevi un avviso quando la casella è piena al 90%. Quando è piena, la nuova posta viene rifiutata finché non ne elimini un po’ o passi a un piano superiore.

## Limiti

| | Gratuito | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Indirizzi per spazio di lavoro | 1 | 2 | 5 | 15 |
| Email al giorno | 20 | 50 | 150 | 300 |
| Email a persone nuove al giorno | nessuna | 10 | 30 | 100 |
| Casella per indirizzo | 100 MB | 500 MB | 1 GB | 2 GB |

Vedi [Limiti](/guide/limits) per il resto. Le esecuzioni avviate dalla posta consumano i crediti del proprietario come qualsiasi esecuzione; l’invio in sé non viene addebitato. Casama Cloud limita anche la quantità di posta che tutti gli spazi di lavoro inviano insieme in un giorno; quando si raggiunge il limite, un invio fallisce con “La posta è occupata in questo momento” e torna a funzionare qualche ora dopo.
