# Spazi di lavoro e team

Uno spazio di lavoro contiene i tuoi bot, i loro computer, la memoria, le connessioni, i segreti, la fatturazione e le persone con cui lavori. Usa spazi di lavoro separati per tenere le cose distinte, come lavoro e casa, o uno per team. Nulla è condiviso tra spazi di lavoro.

## Crea e cambia spazi di lavoro

Il tuo primo spazio di lavoro viene creato per te la prima volta che accedi, con il tuo nome (per esempio "Spazio di Ana"). Se in seguito cambi nome in **Impostazioni → Su di te**, uno spazio di lavoro che ha ancora il nome dato da Casama viene rinominato di conseguenza. Un nome scelto da te non viene mai cambiato.

Il selettore degli spazi di lavoro si trova in cima alla barra laterale sugli schermi grandi, nella barra di navigazione su quelli medi e nell'intestazione sui telefoni. Un pallino indica che un altro spazio di lavoro ha approvazioni in sospeso o notifiche non lette.

Per crearne uno:

1. Apri il selettore degli spazi di lavoro.
2. Tocca **Nuovo spazio di lavoro**.
3. Inserisci un **Nome dello spazio di lavoro**, scegli un'**Icona** e un **Colore**, e conferma.

Diventi il proprietario dello spazio di lavoro. Per cambiare, apri il selettore e scegli uno spazio di lavoro. L'app ricorda la tua scelta su ogni dispositivo.

Dalla CLI:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Per rinominare uno spazio di lavoro o cambiarne l'aspetto, un proprietario o un amministratore apre **Impostazioni → Impostazioni spazio di lavoro**.

## Ruoli

Ogni membro ha un ruolo: **Proprietario**, **Amministratore** o **Membro**. Ogni ruolo può fare tutto ciò che può fare il ruolo sottostante.

| Ruolo | Cosa può fare |
| --- | --- |
| **Membro** | Creare bot e gestire quelli che ha creato; usare i bot del team; rispondere alle approvazioni per i bot che può usare; vedere l'utilizzo e il piano; gestire le proprie ore di quiete, l'accesso in due passaggi e i propri dati |
| **Amministratore** | Invitare persone (tramite link, codice o email) come membri o amministratori; approvare le richieste di adesione; aprire lo spazio di lavoro al proprio dominio email; rinominare lo spazio di lavoro e cambiarne l'aspetto; gestire tutti i bot del team; aggiungere regole sulle azioni dello spazio di lavoro; impostare la conservazione della cronologia delle esecuzioni; richiedere l'accesso in due passaggi; gestire le impostazioni dello spazio di lavoro come i bot che parlano tra loro, le telefonate, dove vengono conservati segreti e memoria, le connessioni alle app IA e i file dello spazio di lavoro; acquistare piani e crediti e creare chiavi Casama Link su Casama Cloud |
| **Proprietario** | Tutto quanto sopra, più attivare la crittografia e configurare i pagamenti |

Su un server [self-hosted](/self-hosting/), una licenza personale ha un solo membro. Invitare una seconda persona e condividere uno spazio di lavoro richiedono una [licenza business](/self-hosting/licenses).

Uno spazio di lavoro ha sempre almeno un proprietario. Solo un proprietario può rendere proprietario qualcun altro, e non c'è ancora una schermata per farlo (vedi [Limiti](#limits)). I bot privati sono visibili solo alla persona che li ha creati e alle persone con cui li condivide. Vedi [Condivisione](/guide/sharing).

## Invita persone

Proprietari e amministratori invitano persone da **Impostazioni → Persone**. Il selettore degli spazi di lavoro ha una scorciatoia, **Invita persone**. Anche i membri possono aprire **Persone**, per vedere chi c'è nello spazio di lavoro.

### Il link di invito

Ogni spazio di lavoro ha un link di invito permanente. Chiunque lo apra può unirsi come membro.

1. Apri **Impostazioni → Persone**.
2. Sotto **Link di invito**, tocca **Copia link** o **Condividi**. Per invitare qualcuno nella stessa stanza, o per passare dal computer al telefono, tocca **Codice QR** e fallo scansionare.

Il link resta lo stesso, quindi puoi copiarlo di nuovo ogni volta che ti serve. Per disattivarlo, tocca **Reimposta link**. Il vecchio link smette subito di funzionare e ne ottieni uno nuovo; chi è già dentro resta dentro.

Attiva **Chiedimi prima che le persone si uniscano** per rendere il link sicuro da pubblicare in un luogo semi-pubblico. Chi lo usa chiede allora di unirsi, e la sua richiesta attende sotto **In attesa di unirsi**, dove un proprietario o un amministratore tocca **Approva** o **Rifiuta**. Gli amministratori ricevono una notifica per ogni richiesta.

### Un codice di invito

Per leggerlo ad alta voce durante una chiamata o digitarlo su un altro dispositivo, tocca **Ottieni un codice**. Ottieni un codice breve come `7F3Q-9XWD`. Vale 48 ore e non è pignolo su come viene digitato: minuscole, spazi o la lettera O al posto dello zero funzionano tutti. I codici escludono le lettere che si somigliano.

### Via email

1. Sotto **Invita via email**, incolla uno o più indirizzi, separati da virgole o da a capo.
2. Attiva **Invita come amministratori** se devono essere amministratori.
3. Tocca **Invia invito** (o **Invia 3 inviti**).

Cosa succede dopo dipende dal fatto che il server possa inviare email:

- **Con l'email configurata**, ogni persona riceve un'email con un link. Vale 7 giorni, solo per l'indirizzo a cui è stato inviato.
- **Senza email**, l'app elenca ogni persona con il suo link. Copialo e invialo tu stesso.

Gli inviti non ancora accettati sono elencati sotto **Inviti non ancora accettati**. Apri il menu accanto a uno per **Invia di nuovo** (un nuovo link, valido altri 7 giorni) o **Annulla invito**.

Dalla CLI:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Unisciti tramite dominio email

Se hai effettuato l'accesso con un'email di lavoro verificata, attiva **Chiunque abbia un'email verificata @example.com può unirsi** sotto **Unisciti tramite dominio email**. Le persone con un indirizzo verificato di quel dominio vedono allora lo spazio di lavoro senza invito: alle nuove persone viene proposto prima che venga creato il loro primo spazio di lavoro, e tutti gli altri lo trovano sotto **Spazi di lavoro a cui puoi unirti** nel selettore degli spazi di lavoro. Gli amministratori ricevono una notifica quando qualcuno si unisce in questo modo.

Puoi aprire uno spazio di lavoro solo al tuo dominio, e mai a domini condivisi come gmail.com o outlook.com.

### Link personalizzati

Sotto **Link personalizzati**, crea un link con il suo **Ruolo** (**Membro** o **Amministratore**), **Scade** (1, 7 o 30 giorni, o **Mai**) e **Utilizzi** (1, 5, 25 o **Illimitati**). Copialo o condividilo subito: per sicurezza, un link personalizzato non viene mostrato di nuovo. L'elenco mostra ogni link e codice con il suo ruolo, gli utilizzi e se è **Revocato**; tocca **Revoca** per disattivarne uno.

### Unirsi

Apri il link. Casama mostra prima lo spazio di lavoro: il nome, chi ti ha invitato, quanti membri ha e il ruolo che otterresti. Tocca **Unisciti** (o **Chiedi di unirti** quando un amministratore approva le nuove persone). Dopo esserti unito, arrivi a una pagina di benvenuto con i bot dello spazio di lavoro.

- **Non hai ancora effettuato l'accesso:** tocca **Accedi per unirti**. Casama ricorda l'invito e te lo mostra di nuovo dopo l'accesso, anche se l'app è stata riavviata.
- **Hai ricevuto un codice o un link in un messaggio:** apri il selettore degli spazi di lavoro, tocca **Unisciti con un link o un codice** e incollalo o digitalo. Sui telefoni puoi anche scansionare il codice QR. Su Android e desktop, un link che hai copiato viene inserito da solo.
- **Il link è per un altro server:** l'app propone di passare a quel server.

La persona che ha creato l'invito riceve una notifica quando ti unisci.

**Aprire i link nell'app.** Quando l'app è installata, un link di invito la apre direttamente una volta che il server pubblica i file di collegamento dell'app (vedi [Configurazione](/self-hosting/configuration)). Altrimenti il link apre una pagina nel browser con **Apri in Casama**. Su un server self-hosted senza l'app web, quella pagina viene dall'API.

## Richiedi l'accesso in due passaggi per gli amministratori

Proprietari e amministratori possono richiedere l'accesso in due passaggi per chiunque abbia poteri di amministratore nello spazio di lavoro.

1. Prima configura l'accesso in due passaggi per te stesso. Vedi [Privacy e sicurezza](/guide/privacy#two-step-sign-in).
2. Apri **Impostazioni → Accesso in due passaggi**.
3. Sotto **Spazio di lavoro**, attiva **Richiedi l'accesso in due passaggi per proprietari e amministratori**.

Puoi attivarlo solo da una sessione in cui hai effettuato l'accesso con il codice, così non puoi chiuderti fuori. Una volta attivo:

- Proprietari e amministratori che non hanno effettuato l'accesso con un codice mantengono solo l'accesso da membro. Le impostazioni dicono loro di configurare l'accesso in due passaggi o di accedere di nuovo con il codice.
- I membri non sono interessati.

## Richiedi il blocco app

Proprietari e amministratori possono richiedere il [blocco app](/guide/privacy#app-lock) su ogni dispositivo che apre Casama con lo spazio di lavoro.

1. Prima attiva il blocco app sul tuo dispositivo.
2. Apri **Impostazioni → Blocco app**.
3. Sotto **Spazio di lavoro**, attiva **Richiedi il blocco app**.

Una volta attivo, un membro il cui dispositivo non ha il blocco attivo vede **Attiva il blocco app** prima di ogni altra cosa, e non può disattivare il blocco finché fa parte dello spazio di lavoro. I membri sul web hanno bisogno di una passkey, quindi un server senza passkey non può essere usato da un browser mentre il requisito è attivo.

Il requisito è controllato dall'app. Mantiene bloccati i dispositivi di un membro; non può fermare chi usa l'API o una versione più vecchia dell'app.

## Single sign-on aziendale (SAML)

Il single sign-on SAML è una funzione business. Richiede una licenza che la includa (una licenza business annuale; in self-hosting, la chiave va in `CASAMA_LICENSE_KEY` o nell'app) e, in self-hosting, `SUPABASE_SERVICE_ROLE_KEY` con SAML abilitato nel servizio di autenticazione. Senza una chiave valida, gli endpoint enterprise rispondono `402 license_required`; il resto di Casama funziona come al solito.

Proprietari e amministratori lo configurano tramite l'API:

1. Ottieni un record di verifica per ogni dominio email: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Aggiungi il record TXT restituito (`casama-verification=...`) al DNS di quel dominio.
3. Registra il tuo identity provider con il suo URL dei metadati (o XML) e i tuoi domini:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Le persone accedono toccando **Continua con SSO** nella schermata di accesso e inserendo la loro email di lavoro. Casama le manda al tuo identity provider.

`GET /v1/orgs/{id}/sso` mostra la configurazione e `DELETE` la rimuove. Un dominio può appartenere al SSO di un solo spazio di lavoro.

Con la stessa licenza, proprietari e amministratori possono anche scaricare il registro di controllo dello spazio di lavoro in CSV o JSON (`GET /v1/orgs/{id}/audit-log/export`, con `from`, `to` e `format=json` facoltativi; di default gli ultimi 90 giorni).

## La console di amministrazione

Su un server self-hosted, il proprietario dell'istanza ha una console di amministrazione per l'intero server. Il proprietario dell'istanza è chiunque sia elencato in `INSTANCE_ADMIN_EMAILS`, o la prima persona che si registra quando non è impostato.

Apri **Impostazioni → Admin console**. La console si blocca da sola dopo un breve periodo di inattività (mostrato nel chip del conto alla rovescia) e si sblocca con un metodo alla volta: il blocco schermo del dispositivo (inclusi Face ID, impronta digitale o Touch ID / password del Mac sulle build per Mac firmate), passkey, PIN, password o codice via email.

Le sezioni sono raggruppate sotto **Money**, **People** e **System** (un elenco laterale con badge di attenzione sugli schermi larghi, o una home di panoramica sui telefoni; premi **Cmd+K** / **Ctrl+K** per andare direttamente a una sezione):

| Gruppo | Sezioni e cosa puoi fare |
| --- | --- |
| **Overview** | Totali come bot, **Computers running** e **Personal computers online**; elementi che richiedono attenzione; controlli per gli account inattivi; capacità del server; la versione di Casama e gli avvisi di aggiornamento |
| **Growth** | Registrazioni e persone attive per giorno, esecuzioni dei bot per tipo con i fallimenti, primi passi delle nuove persone (hanno creato un bot, inviato un messaggio, ottenuto un risultato utile, sono tornate), gruppi settimanali di ritorno, abbonati paganti e ricavi mensili a prezzo di listino, perché le esecuzioni sono fallite e velocità di risposta, su 7, 30 o 90 giorni. Gli account segnati **Count as team** in **Users** (e i proprietari del server) sono esclusi |
| **Money** | **Pricing** (nomi dei piani, prezzi, limiti, prodotti negli store, pacchetti di crediti e impostazioni predefinite del paywall), **Costs** (spesa per servizio, chiave, app, modello e spazio di lavoro con esportazione CSV), **Vendors** (saldi dei fornitori, quote e date di rinnovo), **Resets** ([ricariche salvate](/guide/saved-resets)), **Free plans** (omaggi e codici regalo) e **Domains** (ordini e rinnovi di domini) |
| **People** | **Users** (account, spazi di lavoro, ultimo accesso, stato di inattività, **Keep** e **Count as team**), **Workspaces** (membri, bot, **Edit quotas**, **Suspend** / **Lift suspension**), **Waitlist** (coda e inviti), **Support** (ticket aperti), **Reports** (segnalazioni di contenuti) e **Abuse** (attività sospette) |
| **System** | **Services** (stato dei servizi facoltativi, **App settings** per versioni minime, manutenzione, annunci, feature flag e link, **Email words** per i testi di benvenuto e del riepilogo, e limiti delle chiamate) |

Gli avvisi di aggiornamento compaiono solo quando il server imposta `UPDATE_CHECK_URL`; altrimenti il server non cerca mai aggiornamenti.

### Il bot amministratore

Il proprietario dell'istanza può far aiutare uno dei propri bot a gestire il server da una chat: cercare account e la lista d'attesa, far entrare persone, bannare e sbannare account, sospendere o riattivare spazi di lavoro, gestire le [ricariche salvate](./saved-resets.md) e concedere piani gratuiti. Il bot si limita sempre a proporre; **ogni modifica attende l'approvazione del proprietario nell'app**, qualunque cosa dicano l'autonomia del bot, l'Accesso completo o le regole d’azione.

Funziona solo quando tutte queste condizioni sono vere:

- `INSTANCE_ADMIN_EMAILS` è impostato (il ripiego sulla "prima persona che si registra" non conta) e l'email del proprietario è confermata;
- il proprietario lo ha attivato per quel bot (`PUT /v1/admin/admin-bot` con `{"enabled": true, "bot_id": "..."}`, o `scripts/admin-bot.sh on BOT_ID`);
- tutti nello spazio di lavoro del bot sono proprietari dell'istanza;
- è la chat privata del proprietario con il bot nell'app Casama: non una routine, un aggiornamento, una chat di gruppo, una chiamata o un'app di chat come Telegram o Slack.

Alle approvazioni di amministrazione non si può rispondere da un orologio, un widget, una notifica, un'app di chat o un client MCP, e non possono essere "consentite sempre". Ogni azione ricontrolla la sua approvazione quando viene eseguita, al massimo 25 persone per azione e 60 azioni all'ora. Ogni azione è nel registro di controllo come `admin_bot.<action>`.

Un ban blocca l'accesso, termina le sessioni della persona e sospende gli spazi di lavoro di cui è l'unico proprietario. Gli spazi di lavoro che condivide continuano a funzionare per tutti gli altri. Togliere il ban rimuove il ban e quelle sospensioni.

Per le ricariche salvate il bot può, senza chiedere, mostrare se sono attive e ogni campagna con i suoi conteggi, le ricariche e la cronologia di uno spazio di lavoro, il registro e un'anteprima di chi raggiungerebbe una distribuzione e quanto potrebbe costare. Ogni modifica mostra prima una scheda di approvazione: attivare o disattivare le ricariche salvate e i loro limiti, creare una campagna (sempre con un budget totale), modificarne, pianificarne, metterne in pausa, riprenderne, annullarne o eliminarne una, dare una ricarica a uno spazio di lavoro, e ritirare o annullare una ricarica. Seguono le stesse regole di Admin → Resets, e il registro delle ricariche salvate indica il proprietario che ha approvato.

Per i piani gratuiti (Casama Cloud) il bot può, senza chiedere, elencare l'interruttore, i piani gratuiti attivi e i codici regalo. Concedere un piano, prolungarne uno, terminarne uno, creare un codice regalo e disattivarne o riattivarne uno mostrano ciascuno prima una scheda di approvazione. Un nuovo codice regalo compare una sola volta, nel risultato all'interno della chat del proprietario.

## Limita chi può registrarsi

Su un server self-hosted puoi chiudere le registrazioni o consentirle solo a certe persone:

- `DISABLE_SIGNUP=true` rende il server accessibile solo su invito una volta che esistono i primi account.
- `SIGNUP_ALLOWED_EMAILS` consente solo le email o i domini elencati (per esempio `ana@example.com,@example.com`). Si applica a ogni metodo di accesso, Google incluso. Richiede che l'hook di registrazione sia configurato; senza, le registrazioni vengono rifiutate invece di essere aperte a tutti.

Vedi [Configurazione](/self-hosting/configuration).

## Limiti

- **Persone** elenca i membri, ma cambiare il ruolo di qualcuno, rimuovere un membro o lasciare uno spazio di lavoro non è ancora disponibile nell'app né nella CLI.
- Unirsi tramite dominio email richiede un indirizzo email verificato e accetta solo membri.
- Gli inviti errati sono limitati a 10 tentativi in 10 minuti per persona (o per indirizzo, quando non hai effettuato l'accesso).
- Su Casama Cloud, i posti del piano limitano quante persone può avere uno spazio di lavoro. Gratuito e Plus hanno un posto, il proprietario; Pro e Max possono acquistarne altri. Vedi [Utilizzo, budget e piani](/guide/usage#plans).
- Su Casama Cloud, una persona può possedere fino a cinque spazi di lavoro.
- Accedere con SSO non aggiunge nessuno a uno spazio di lavoro. Invita le persone come al solito.
- La configurazione SSO e l'esportazione del registro di controllo non hanno schermate nell'app; usa l'API.

## Correlati

- [Privacy e sicurezza](/guide/privacy)
- [Condivisione](/guide/sharing)
- [Utilizzo, budget e piani](/guide/usage)
- [Configurazione self-hosting](/self-hosting/configuration)
- [API](/develop/api)
