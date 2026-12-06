# Siti e domini

Un sito che un bot crea per te può andare sul web a un indirizzo che puoi comunicare a qualcuno: un nome sul dominio dei siti di Casama con un tocco, oppure il tuo dominio. I visitatori lo aprono come qualsiasi sito web, tramite HTTPS, senza accedere.

Un sito è una delle tue [pagine](/guide/pages): la stessa pagina nella tua [Libreria](/guide/library), con le stesse versioni e modifiche. Metterlo sul web rende pubblica la pagina.

## Metti un sito sul web

<ReelEmbed id="e1" />

1. Chiedi un sito a un bot, ad esempio "Crea un sito di tre pagine per la mia panetteria con un modulo di contatto."
2. Apri il sito nella **Libreria** e tocca **Pubblica sul web**.
3. Scegli il nome dell'indirizzo. L'indirizzo completo compare mentre scrivi, e Casama controlla che sia libero.
4. Tocca **Pubblica**.

L'indirizzo è `https://<name>.<sites domain>`, ad esempio `https://crumb-bakery.<sites domain>`. Funziona subito. Una volta sul web, la schermata del sito mostra l'indirizzo con **Copia** e **Apri**, e:

- **Consenti ai motori di ricerca di trovarlo**: disattivato all'inizio. Finché è disattivato, ai motori di ricerca viene chiesto di non indicizzare il sito. Sul piano Gratuito resta disattivato.
- **Usa il tuo dominio**: mette il sito su un dominio del tuo spazio di lavoro, dove il server lo offre.
- **Rimuovi dal web**: toglie il sito dal web. La pagina diventa privata e l'indirizzo resta tuo, quindi pubblicandolo di nuovo torna allo stesso indirizzo.

Un bot può anche mettere sul web una delle proprie pagine con `sites.publish`. Ti chiede sempre prima conferma, perché la pagina diventa pubblica.

### Nomi degli indirizzi

- Da 3 a 40 caratteri: lettere dalla a alla z, cifre e trattini, senza iniziare o finire con un trattino.
- Alcuni nomi sono riservati a Casama (come `www`, `mail`, `api`, `admin`, `login`, `support`), e non si possono usare nomi che sembrano la pagina di accesso di un'altra azienda (una banca, una società di pagamenti, un grande servizio email o social).
- Puoi cambiare l'indirizzo di un sito una volta al giorno. Il vecchio nome viene conservato per 90 giorni, così i vecchi link non mostrano mai il sito di qualcun altro. Il tuo spazio di lavoro può riprenderlo prima.

### Cosa serve un sito

- La pagina è la home page, su `/`. Gli altri file del sito sono nei propri percorsi: `/about.html`, `/img/logo.png`. Un link a `/about` apre `about.html` (o `about/index.html`).
- Un `404.html` tra i file del sito viene mostrato per gli indirizzi che non esistono.
- `robots.txt` e `sitemap.xml` vengono creati per te, a meno che il sito non abbia i propri. Finché i motori di ricerca non sono consentiti, `robots.txt` chiede loro di stare alla larga.
- I moduli funzionano su ogni pagina di un sito che raccoglie dati. Le risposte vanno a Casama, mai a un altro server. Vedi [Pagine che raccolgono dati](/guide/pages#pages-that-take-input).
- Un sito carica solo i propri file. Script, stili, font e immagini da altri siti non si caricano; i normali link ad altri siti funzionano.
- Le pagine si aggiornano per i visitatori entro un minuto da una modifica.

### Chiedi a un bot un buon sito

Ai bot viene spiegato come costruire un sito per il web: un `index.html`, link relativi, un titolo e una descrizione su ogni pagina, un `favicon.ico` e un `404.html` personalizzato se lo vuoi. Per dimostrare la proprietà a Google Search Console, chiedi al bot di aggiungere il meta tag o il file che ti dà Google.

### Il badge e le segnalazioni

Ogni sito su un indirizzo Casama mostra in un angolo un piccolo link **Made with Casama · Report**. I visitatori usano **Report** per segnalare a Casama phishing, malware o qualsiasi cosa illegale. Quando tre persone diverse segnalano un sito, va offline su tutti gli indirizzi contemporaneamente finché qualcuno non lo controlla. Anche la pagina del dominio dei siti accetta segnalazioni per indirizzo.

## Usa il tuo dominio

Un sito può aprirsi anche su un dominio di proprietà del tuo spazio di lavoro, come `www.crumbbakery.com`. Gli amministratori dello spazio di lavoro collegano i domini in **Impostazioni** → **Domini**, oppure dalla schermata di un sito con **Usa il tuo dominio**.

1. Tocca **Collega un tuo dominio** e digita il dominio: `crumbbakery.com`, `www.crumbbakery.com` o un sottodominio come `shop.crumbbakery.com`. Scegli il sito che deve mostrare.
2. Casama mostra i record DNS da aggiungere, ciascuno con **Copia**. Aggiungili dove viene gestito il DNS del tuo dominio (spesso l'azienda da cui l'hai acquistato). Quando Casama conosce quell'azienda, i passaggi sono scritti apposta.
3. Casama controlla da sola: ogni minuto per la prima ora, poi ogni ora. **Controlla di nuovo** controlla subito. Accanto a ogni record vedi se Casama riesce già a trovarlo.
4. Una volta trovati i record, il dominio riceve il suo certificato (di solito in pochi minuti), poi mostra **Online**. Da quel momento i visitatori dell'indirizzo Casama del sito vengono reindirizzati al tuo dominio.

### `www` e il dominio principale

Digitare `crumbbakery.com` o `www.crumbbakery.com` li collega entrambi. `www` funziona sempre: è un solo record CNAME. Se `crumbbakery.com` da solo possa aprire il sito dipende dalla tua azienda DNS:

| Il tuo DNS | Cosa aggiungi per `crumbbakery.com` |
|---|---|
| Cloudflare | Un CNAME alla radice (Cloudflare lo appiattisce), impostato su **DNS only**, più il record TXT |
| Qualsiasi altro | Attiva l'**inoltro** da `crumbbakery.com` a `https://www.crumbbakery.com` presso il tuo registrar |

La schermata del dominio dice quale caso si applica. Un host è il **principale**; tutti gli altri host del sito reindirizzano lì i visitatori. **Rendi principale** lo cambia.

### Mantenerlo collegato

- I record restano al loro posto finché il dominio mostra il tuo sito. Casama controlla una volta al giorno che ci siano ancora. Se mancano per 7 giorni di fila, il dominio viene **scollegato** e ricevi un'email. Rimettili e tocca **Controlla di nuovo**.
- I record mai trovati vengono abbandonati dopo 7 giorni, e un certificato che non arriva dopo 72 ore; il dominio mostra **Richiede attenzione** e il motivo. **Controlla di nuovo** ricomincia da capo.
- Un dominio appartiene a un solo spazio di lavoro alla volta. Se un altro spazio di lavoro ha iniziato a collegarlo ma non ha mai aggiunto i record, puoi subentrare dopo un'ora. Se un altro spazio di lavoro ne ha dimostrato la proprietà, Casama mostra un record TXT da aggiungere che dimostra che è tuo, e poi lo sposta.
- **Scollega** rimuove un dominio collegato da Casama. Rimuovi anche i suoi record presso la tua azienda DNS.

Un bot può indirizzare uno dei propri siti a un dominio che lo spazio di lavoro ha già con `domains.connect`. Chiede sempre prima conferma. I bot non possono collegare, acquistare o spostare domini.

## Acquista un dominio

Su Casama Cloud, gli amministratori di uno spazio di lavoro con un piano a pagamento possono acquistare un dominio per un sito senza toccare il DNS.

1. In **Impostazioni** → **Domini**, tocca **Trova un dominio** e digita un nome o qualche parola. Casama mostra i nomi per ogni estensione che vende (.com .net .org .co .io .app .dev .xyz .me .info), con il prezzo del primo anno e quello di rinnovo. I nomi già presi e quelli premium sono in grigio.
2. Tocca **Acquista**. La prima volta, compila i dati dell'intestatario: la persona o l'azienda a cui viene registrato il dominio. L'email iniziale è quella del tuo account. Spunta l'accettazione dei [termini dei domini](/guide/domain-terms).
3. Paga nel browser. Con **Rinnova automaticamente** attivo, il pagamento salva anche il tuo metodo di pagamento per i rinnovi, e gli acquisti successivi vengono addebitati lì senza passare dal browser.
4. Casama registra il dominio, ne imposta il DNS e lo indirizza al sito che hai scelto. È online in pochi minuti, senza nulla da aggiungere da parte tua.

Cosa sapere:

- **I prezzi sono al netto delle imposte**; il fornitore dei pagamenti aggiunge le imposte dove previste. Il prezzo di rinnovo viene calcolato dal costo del registrar in quel giorno e mostrato nella schermata del dominio e nell'avviso inviato un mese prima.
- **Le vendite sono definitive una volta registrato il dominio.** Se un dominio pagato non può essere registrato (qualcun altro l'ha preso prima, il prezzo è aumentato o il registrar l'ha rifiutato), Casama ti rimborsa per intero da sola e ti avvisa.
- **Conferma l'email dell'intestatario.** Entro 15 giorni il registrar invia un'email all'indirizzo dell'intestatario; aprila e conferma. Le regole sui domini lo richiedono, e il dominio smette di funzionare finché non lo fai. La schermata del dominio mostra il passaggio finché non è completato.
- Un dominio viene registrato per un anno alla volta e si rinnova ogni anno. I dati di registrazione sono privati: il registrar li oscura dalle ricerche pubbliche senza costi.
- Uno spazio di lavoro può acquistare 3 domini nei primi 30 giorni e 10 al mese in seguito. Il primo acquisto di uno spazio di lavoro appena creato viene controllato da Casama prima della registrazione, il che può richiedere qualche ora.
- Acquisto e rinnovo sono disponibili sul web, nell'app desktop e nelle app per iPhone, iPad e Mac dell'App Store statunitense. Nell'app Android, e nelle app dell'App Store di altri paesi, puoi vedere, collegare e gestire i tuoi domini e disattivare il rinnovo automatico; per acquistarli o rinnovarli usa Casama sul web o l'app desktop.

I bot possono cercare nomi e prezzi con `domains.search`, e la loro risposta rimanda a **Trova un dominio**. Solo una persona può acquistare un dominio.

## Gestisci un dominio acquistato

Tutto ciò che riguarda un dominio acquistato si trova nella sua schermata in **Impostazioni** → **Domini**.

### Rinnovo

- **Rinnova automaticamente** (attivo di default) addebita il metodo di pagamento salvato all'acquisto circa due settimane prima della scadenza del dominio, al prezzo di rinnovo di quel giorno. Se l'addebito non va a buon fine, Casama ti avvisa e riprova 10, 7 e 3 giorni prima.
- Ricevi un avviso e un'email un mese prima (con il prezzo e l'indicazione se verrà addebitato), una settimana prima e il giorno prima. Sono avvisi obbligatori su qualcosa che possiedi, quindi arrivano anche quando le altre email sono disattivate.
- **Rinnova ora** rinnova per un anno in qualsiasi momento, nel browser. Rinnovare in anticipo non fa mai perdere giorni: l'anno viene aggiunto alla data di scadenza attuale.
- Con **Rinnova automaticamente** disattivato ricevi comunque tutti gli avvisi e non viene addebitato nulla.

### Se scade

- Alla data di scadenza il dominio smette di funzionare, e con lui il sito che ospita.
- Per i 25 giorni successivi si può ancora rinnovare al prezzo normale con **Rinnova ora**. Ricevi un promemoria 3 giorni e 20 giorni dopo.
- Dopo, il registrar lo riprende. Per un certo periodo potrebbe ancora essere recuperabile, pagando una tariffa di ripristino, scrivendo all'assistenza; non è garantito.

### Record DNS

**Record DNS** mostra i record del dominio, letti in tempo reale dal registrar. Aggiungi, modifica o elimina record A, AAAA, CNAME, MX, TXT e SRV: per l'email presso un altro fornitore (MX, SPF, DKIM, DMARC), un sottodominio indirizzato altrove o un record di verifica del sito. I record usati dal tuo sito Casama sono contrassegnati e bloccati; per rimuoverli devi scollegare il sito.

Mostrare un altro sito su un sottodominio (`shop.bakery.com`) non richiede record: collegalo, e Casama aggiunge il suo record da sola.

### Dettagli di contatto e email dell'intestatario

**Dettagli di contatto** cambia i dati dell'intestatario per tutti i domini acquistati dallo spazio di lavoro. Un'email modificata va confermata di nuovo: il registrar invia un'email al nuovo indirizzo. Finché l'email dell'intestatario non è confermata, la schermata del dominio mostra il passaggio, con **Invia di nuovo**, e Casama te lo ricorda 3, 7 e 12 giorni dopo l'acquisto.

### Trasferire un dominio a un altro registrar

1. Nella schermata del dominio, tocca **Trasferisci a un altro registrar**. Un nuovo dominio non può essere trasferito per 60 giorni dall'acquisto (una regola sui domini); la schermata indica la data.
2. Il proprietario dello spazio di lavoro digita il nome del dominio per confermare. Potrebbe esserti chiesto di accedere di nuovo.
3. Casama sblocca il dominio e mostra una volta il codice di trasferimento. Dallo al nuovo registrar. Il proprietario riceve un'email che segnala l'emissione del codice, e gli amministratori un avviso.
4. **Blocca di nuovo** lo blocca di nuovo se cambi idea; Casama lo blocca di nuovo dopo 14 giorni se non è partito alcun trasferimento.

Al termine del trasferimento, il dominio risulta collegato: il sito resta online finché il DNS del dominio presso il nuovo registrar punta ancora qui.

### Eliminare uno spazio di lavoro con domini acquistati

I domini restano registrati al loro intestatario fino alla scadenza, ma smettono di rinnovarsi e i loro siti vanno offline. L'intestatario riceve un'email che lo comunica, e può chiedere all'assistenza il codice di trasferimento per spostarli.

## Limiti

| | Gratuito | Plus | Pro | Max |
|---|---|---|---|---|
| Siti online | 1 | 3 | 10 | 50 |
| Domini (collegati o acquistati) | 0 | 1 | 5 | 20 |
| I motori di ricerca possono indicizzare un sito | No | Sì | Sì | Sì |

Quando sei al limite, rimuovi un sito dal web prima di pubblicarne un altro, oppure passa a un piano superiore. I server self-hosted non hanno limiti.

Se il tuo piano cambia e il tuo spazio di lavoro ha più domini di quelli inclusi, per 14 giorni non cambia nulla; ricevi un avviso il primo e il decimo giorno. Poi i domini più recenti oltre il limite vengono **messi in pausa**: i visitatori vengono reindirizzati all'indirizzo Casama del sito, che continua a funzionare. Non viene eliminato nulla, e passando a un piano superiore tornano attivi entro un'ora.

Un sito smette subito di essere servito quando la sua pagina viene resa privata, eliminata dalla Libreria, rimossa dopo le segnalazioni, o quando il suo spazio di lavoro viene sospeso. Annullare un'eliminazione lo ripristina.

## Chi può pubblicare

Chiunque possa modificare la pagina: la persona per cui è stata creata e chi gestisce il bot. Su Casama Cloud devi aver confermato il tuo indirizzo email.

## Server self-hosted

Gli indirizzi dei siti sono disattivati finché il server non ha un dominio per i siti, e i domini collegati richiedono che il server generi i loro certificati. Vedi [Configurazione](/self-hosting/configuration#sites-and-domains). Su un server self-hosted il record TXT è sempre obbligatorio.
