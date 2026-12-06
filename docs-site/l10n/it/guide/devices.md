# Connessioni del dispositivo e salute

Le connessioni del dispositivo permettono ai tuoi bot di usare dati personali dal tuo telefono o computer, come calendario, contatti e riepiloghi giornalieri sulla salute. Usale quando vuoi che un bot pianifichi in base ai tuoi impegni, cerchi un contatto o si accorga che hai dormito meno del solito. I dati sono solo tuoi: nemmeno gli amministratori dello spazio di lavoro possono vederli.

## Condividere dati da un dispositivo

1. Sul dispositivo, apri **Impostazioni** → **Avanzate** → **Connessioni del dispositivo**.
2. Attiva un tipo di dati. La richiesta di permesso del sistema appare solo in questo momento.
3. Se vuoi, imposta **Conserva per** e **Solo modelli privati** (vedi sotto).

Ogni tipo è disattivato finché non lo attivi. Attivare un tipo non dà ancora accesso a nessun bot.

## Permettere a un bot di leggerli

La prima volta che un bot ha bisogno di un tipo di dati, lo chiede nella chat: “Anna vorrebbe usare il tuo calendario”. Tocca **Consenti** o **Non ora**. Il bot prosegue in entrambi i casi.

Puoi anche consentire un bot prima che lo chieda: in **Connessioni del dispositivo**, apri **Avanzate**, poi sotto il tipo tocca **Consenti a un bot** e scegline uno. Anche i bot consentiti appaiono lì. Tocca **×** accanto a un bot per fermarlo.

Le regole:

- Un bot legge i dati del tuo dispositivo solo nelle esecuzioni che agiscono per te: le tue chat e le tue routine. Un collega che chatta con lo stesso bot non ottiene nulla.
- Puoi consentire solo bot a cui hai accesso.
- Se il tuo dispositivo è stato online negli ultimi 15 minuti, il bot gli chiede prima una lettura aggiornata e attende fino a 10 secondi. Altrimenti riceve i riepiloghi salvati più recenti, con la loro età.
- Ogni lettura appare nella cronologia dell’esecuzione: quale tipo, quanti elementi, quali date e quali dispositivi.
- I dati del dispositivo arrivano al bot contrassegnati come non attendibili, perché i titoli del calendario e testi simili provengono da altre persone.

## Quando il permesso del telefono è disattivato

Consentire un bot è un interruttore; il permesso del telefono è un altro. Se Casama non può leggere la tua posizione, i calendari, i contatti o la salute perché il permesso del telefono è disattivato, il bot mostra una scheda con un pulsante che apre la richiesta del sistema o la pagina delle impostazioni giusta. Se lo tocchi su un altro dispositivo, il tuo telefono riceve una notifica: toccala lì per completare. Impostazioni → Permessi elenca tutti i permessi che Casama usa sul dispositivo che stai usando.

Tre permessi non funzionano come gli altri:

- **Salute su iPhone:** iOS mostra il suo pannello Salute una sola volta e non dice mai a un’app quali letture sono state rifiutate. Dopo, **Apri Salute** apre l’app Salute: tocca la tua foto, poi **App**, poi **Casama**, e attiva ciò che i tuoi bot possono leggere. La riga risulta attiva appena Casama riesce a leggere i tuoi passi.
- **Salute su Android:** l’app su Google Play non include ancora Salute (vedi [Dati sulla salute](#health-data)). In una build che la include, la riga verifica cosa ha davvero concesso Health Connect e propone di installare Health Connect quando manca.
- **Posizione sempre su iPhone:** la riga chiede **Sempre** oltre a **Mentre usi l’app**. iOS offre questo passaggio una sola volta; dopo, la riga apre Impostazioni.

## Cosa condivide ogni piattaforma

| Tipo              | iOS | Android | macOS | Windows | Linux | Cosa viene condiviso                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Calendario          | Sì | Sì     |       |         |       | Un riepilogo al giorno, da ieri fino a 30 giorni avanti |
| Contatti          | Sì | Sì     | Sì   |         |       | Nomi, numeri di telefono e indirizzi email             |
| Dati sulla salute       | Sì | Sì     |       |         |       | Riepiloghi giornalieri e degli allenamenti (vedi sotto)              |
| Luoghi            | Sì | Sì     |       |         |       | Arrivo e partenza da luoghi con nome (iOS); in quale luogo con nome ti trovi mentre Casama è aperta (Android) |
| Notifiche     |     | Sì     |       |         |       | Notifiche delle app che scegli                     |
| Attività sul computer |     |         | Sì   | Sì     | Sì   | Minuti per app e titoli delle finestre principali, per ora      |

L’app web non condivide dati del dispositivo. I riepiloghi del calendario contengono fino a 100 eventi al giorno. I dati vengono aggiornati quando l’app si apre o torna in primo piano.

Luoghi e notifiche servono soprattutto per gli attivatori del dispositivo, come “quando esco dal lavoro”. Vedi [Routine](/guide/routines). L’attività sul computer fa parte del contesto del desktop. Vedi [Il tuo computer](/guide/companion).

## Bot che aggiungono eventi

Un bot può aggiungere un evento al tuo calendario. Con l’autonomia predefinita lo fa senza chiedere; imposta il bot su **Chiedi prima di agire** se vuoi approvarli uno per uno. L’evento va nel calendario scrivibile predefinito del dispositivo visto più di recente. Se quel dispositivo non risponde entro 20 secondi, al bot viene detto che succederà la prossima volta che il dispositivo sarà online.

## Dati sulla salute

Salute collega Apple Salute su iPhone e iPad. Su Android legge Health Connect, ma per ora l’app su Google Play non lo include e tornerà in una versione successiva; una build che crei tu lo attiva con `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh`. Condivide solo riepiloghi, mai letture grezze come una serie di battiti cardiaci o le fasi del sonno. Il server rifiuta qualsiasi altra cosa.

| Riepilogo | Cosa contiene                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Giorno     | Inizio, fine, minuti e minuti per fase del sonno; passi; energia attiva; numero di allenamenti; frequenza cardiaca a riposo; variabilità della frequenza cardiaca; peso |
| Allenamento | Attività, inizio, fine, minuti, energia, distanza e frequenza cardiaca media                                             |

Il tuo dispositivo crea da solo questi riepiloghi. Il sonno conta per la mattina in cui termina. I caricamenti coprono gli ultimi 7 giorni ogni volta che l’app si apre o torna in primo piano, così una mattina persa viene recuperata.

**Monitoraggio del ciclo**, **Glicemia** e **Pressione sanguigna** sono interruttori separati sotto Salute, disattivati di default. I relativi permessi di sistema vengono chiesti solo quando li attivi, e il server li scarta a meno che tu non l’abbia fatto.

Quando un bot legge i dati sulla salute, ogni giorno viene confrontato con i tuoi 30 giorni precedenti (con almeno 5 giorni precedenti), in parole semplici: “più basso del solito”, “nella tua norma” o “più alto del solito”. I bot non danno mai consigli medici.

::: warning Dati sulla salute e crittografia
Su Casama Cloud, i dati sulla salute vengono salvati solo quando la crittografia a riposo è attiva per uno spazio di lavoro di tua proprietà. Altrimenti il caricamento viene rifiutato con “I dati sulla salute richiedono la crittografia a riposo”. I server in self-hosting decidono con `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` o `off`; `auto` la richiede quando la fatturazione è attiva). Vedi [Privacy e dati](/guide/privacy).
:::

## Impostazioni di privacy per tipo

| Impostazione                  | Cosa fa                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Conserva per**             | Per quanto tempo vengono conservate le letture: **Solo dal vivo**, 7, 30 o 90 giorni, oppure un anno dove è il valore predefinito |
| **Solo modelli privati**  | Possono leggerli solo i bot i cui modelli girano tutti su questa macchina o su una rete privata            |

I valori predefiniti sono un anno per calendario, contatti e salute, e 90 giorni per luoghi e notifiche. Con **Solo dal vivo**, una lettura aggiornata va al bot senza essere salvata.

**Solo modelli privati** considera ogni modello nella configurazione del bot, compresi quelli di riserva. Ognuno deve usare una chiave il cui indirizzo sia locale o privato, come `localhost`, un intervallo di IP privati o un nome `.local` o `.internal`.

## Disattivare e dimenticare

- Disattivare un tipo elimina le sue letture salvate.
- **Dimentica questo dispositivo**, in **I tuoi altri dispositivi**, elimina tutto ciò che quel dispositivo ha condiviso.
- Le letture scadute vengono eliminate automaticamente.
- Un’esportazione per la privacy include i tuoi dispositivi, le letture e i permessi dei bot, ed eliminare il tuo account rimuove subito i dati del dispositivo.

Ogni lettura del dispositivo è cifrata a riposo con la chiave dello spazio di lavoro più vecchio di tua proprietà con la crittografia attiva, se ce n’è uno.

## Limiti

- Promemoria e foto non hanno ancora un raccoglitore nell’app, quindi non compaiono in **Connessioni del dispositivo**. Un bot che chiede di aggiungere un promemoria non può completarlo.
- Il calendario su macOS, Windows e Linux non viene ancora raccolto.
- Non c’è aggiornamento in background per calendario, contatti e salute. I dati si aggiornano quando apri l’app.
- Non tutti i raccoglitori sono già stati verificati su telefoni reali.

## Correlati

- [Routine](/guide/routines)
- [Il tuo computer](/guide/companion)
- [Privacy e dati](/guide/privacy)
- [Autonomia e approvazioni](/guide/autonomy)
