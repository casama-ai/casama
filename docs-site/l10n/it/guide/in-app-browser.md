# Un browser che i tuoi bot possono usare sul tuo telefono, Mac o computer Linux

I tuoi bot navigano già sul proprio computer. Su iPhone, iPad, Android, Mac (macOS 14 e successivi) e Linux (con WebKitGTK 4.1, 2.40 o successivo), possono anche usare un piccolo browser direttamente dentro Casama mentre guardi.

<ReelStrip :ids="['a1', 'a11', 'a16', 'b9']" />

## Quando viene usato

Per le normali ricerche e le routine in background, i bot continuano a usare il proprio computer così possono lavorare mentre fai altro. Casama usa o propone il browser del tuo dispositivo quando è utile:

- **Lo chiedi tu.** Di’ “apri booking.com sul mio telefono”, “sul mio Mac”, “sul mio computer” o “qui”.
- **Un sito richiede il tuo accesso o blocca il computer del bot.** Casama mostra una scheda **Scelta del browser** direttamente nella chat: **Su questo telefono / Su questo Mac / Su questo computer**, **Nel tuo Chrome** (se Casama per Chrome è online) o **Sul computer del tuo bot**, con **Ricorda per questo sito**. Anche quando un sito usa una pagina di blocco che Casama non ha riconosciuto automaticamente, il bot propone questa scheda così decidi tu.
- **Un sito che hai memorizzato per questo dispositivo.** Una volta scelto “Ricorda per questo sito” (o aggiunto un sito nelle Impostazioni), i tuoi bot lo aprono lì direttamente senza chiedere.
- **Hai scelto “Sempre questo dispositivo”.** Allora ogni pagina che un bot apre in una chat che hai aperta va in questo browser, così vedi tutto quello che fa. Il suo computer viene usato solo quando lo chiedi, per ciò che questo browser non può fare, o quando non sei nella chat (le routine continuano a girare lì).

## Il pulsante del browser

Un **pulsante a forma di globo** si trova nella barra superiore della chat di un bot, accanto al pulsante di chiamata, ovunque il browser di questo dispositivo sia pronto. Toccalo per aprire il browser: la pagina che un bot sta usando, oppure la tua navigazione con un campo per l’indirizzo. Tienilo premuto (clic destro su un computer) per **I bot navigano qui**, lo stesso interruttore di **Sempre questo dispositivo** nelle Impostazioni. Il pulsante è colorato quando è attivo.

Se hai la stessa chat aperta su più dispositivi (ad esempio il telefono e il Mac o il computer Linux), Casama apre il browser integrato sul dispositivo da cui hai inviato l’ultimo messaggio.

## Configurazione e impostazioni

Non c’è un abbinamento manuale: appena accedi su un telefono, Mac o computer Linux supportato, è pronto per tutti i tuoi bot. Puoi regolarlo in qualsiasi momento in **Impostazioni → Connessioni del dispositivo → Browser su questo telefono** (o **Browser su questo Mac** / **Browser su questo computer**):

- **Quando a un bot serve un browser:** **Sempre questo dispositivo**, **Chiedi quando serve** (predefinito), **Sempre il computer del bot** oppure **Preferisci questo dispositivo** (solo accessi e siti bloccati).
- **Bot che possono usarlo:** **Tutti i tuoi bot** (predefinito), oppure disattivalo per scegliere i singoli bot.
- **Siti:** visualizza e rimuovi i siti memorizzati (**Sempre**, **Computer del bot (non chiedere)** o **Mai**).
- **Accedi a un sito:** apri tu un sito, accedi e tocca **Consenti ai miei bot di usare questo sito**. Niente di ciò che navighi da solo viene inviato altrove.
- **Cancella dati di navigazione:** disconnette questo browser da tutti i siti.

## Mentre un bot ci lavora

- Sui telefoni e nelle finestre strette, una piccola scheda nella chat mostra la pagina; toccala per la vista completa. Sugli schermi ampi (tablet, Mac e Linux), il browser si apre nel pannello laterale accanto alla chat con pulsanti a icona per **Prendi il controllo**, **Restituisci il controllo** e **Ferma**.
- Mentre un bot guida la pagina, una cornice luminosa nel colore del tuo marchio circonda la pagina e il cursore del bot mostra dove fa clic e scrive. Quando il bot si ferma per chiedere o passarti il controllo, la cornice diventa ambra fissa. (Con Riduci movimento attivo, la cornice resta fissa.)
- **Tocca o fai clic sulla pagina e il bot si mette in pausa.** Tocca **Restituisci il controllo** quando hai finito.
- Prima di un passaggio che invia, pubblica, elimina, condivide o accede, il bot chiede. Quando il tuo messaggio gli ha chiesto di registrarti o di accedere (“registrami su sitegpt.ai”), questo vale come tuo sì per il pulsante di registrazione o di accesso sul sito che ha aperto a quello scopo, solo in quell’esecuzione; tutto il resto continua a chiedere.
- **Accesso:** quando un sito chiede le credenziali, il bot mostra una scheda di accesso con **Accedi sulla pagina** (prendi il controllo e le digiti tu) o **Condividi accesso** (salvate nel caveau per quel bot e quel sito, così Casama le inserisce solo sull’host di quel sito; il bot non vede mai la password). Google, Apple, Microsoft e PayPal ti chiedono sempre di accedere tu sulla pagina.
- Acquisti e cambi di password li completi tu: il bot si ferma e ti dice cosa manca.
- I numeri di carta li digiti tu. **Codici via email:** quando un sito invia per email un codice monouso mentre il bot ti registra, il bot può trovarlo nella propria casella di posta, nel tuo Gmail o Outlook collegato, o in un codice che hai digitato nella chat. Casama lo inserisce sul sito che l’ha inviato, una volta, durante quell’esecuzione; non finisce mai in un altro sito, e il bot non lo vede mai. Qualsiasi altro campo per codici lo compili tu.
- **Tocca a te:** quando un passaggio richiede te, il bot prima dice nella chat cosa fare (ad esempio “Digita nella casella il codice ricevuto via email, poi tocca Restituisci il controllo”), la pagina mostra la stessa riga, e il bot attende **Restituisci il controllo**. Ti chiede ogni campo una sola volta.
- Un bot non vede mai password, numeri di carta o codici. Nelle sue risposte, l’email e il telefono del tuo account appaiono come “la tua email” e “il tuo telefono”.
- **Ferma** lo interrompe subito.

## Buono a sapersi

- **Telefoni:** funziona mentre quella chat è aperta sullo schermo, e tiene acceso lo schermo del telefono mentre il bot lavora. Se la connessione cade per poco o passi a un’altra app per un momento, Casama attende fino a 30 secondi che il dispositivo torni prima di fermarsi.
- **Mac e Linux:** funziona mentre la finestra di Casama è aperta, anche se è dietro un’altra app. Chiudere o ridurre a icona la finestra, oppure uscire, lo ferma. Il Mac richiede **macOS 14 o successivo**; Linux usa **WebKitGTK 4.1 (2.40 o successivo)** del computer e si avvia normalmente anche senza (Impostazioni → Connessioni del dispositivo mostra il comando di installazione per la tua distribuzione se non è installato). Su Linux X11 la pagina dal vivo appare integrata con un cursore nativo; su Wayland la vista mostra screenshot dal vivo e apre una finestra separata quando prendi il controllo o accedi.
- **Windows:** usa [Casama per Chrome](/guide/chrome) per il tuo browser con i tuoi accessi.
- Gli accessi restano nell’archivio dei cookie di Casama sul tuo dispositivo; gli accessi di Safari e Chrome non vengono condivisi.
- I siti di banche, salute, gestori di password e documenti d’identità restano esclusi a meno che tu non attivi una categoria, e in quel caso ogni visita chiede conferma.
- Uscire dall’account scollega automaticamente il tuo dispositivo. Gli amministratori dello spazio di lavoro possono disattivare la funzione in **Impostazioni spazio di lavoro → Privacy**.

## Correlati

- [Computer](/guide/computers)
- [Il tuo computer](/guide/companion)
- [Casama per Chrome](/guide/chrome)
- [Privacy e sicurezza](/guide/privacy)
