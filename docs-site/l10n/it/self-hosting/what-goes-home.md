# Cosa arriva a noi

Cosa ci invia un Casama self-hosted. Le tue chat, i tuoi file e la tua memoria restano sul tuo server.

## Il tuo server

Ogni server self-hosted, compreso quello dell'app desktop, invia di sua iniziativa una sola cosa a Casama: un **controllo giornaliero della licenza**. Contiene la tua chiave di licenza (che indica il tuo account Casama o la tua azienda), l'id di istanza del server, la versione dell'engine e due numeri: quanti membri e quanti bot ha il server. Mai nomi, chat, file o memoria. Va a `api.casama.ai` (`CASAMA_LICENSE_SERVER`) e rinnova la tua chiave. Non può essere disattivato finché il server usa una chiave online. Una chiave aziendale offline non effettua controlli.

Se un controllo non riesce perché sei offline, non cambia nulla finché la chiave non scade. Se Casama revoca una licenza, il controllo successivo mette il server nello stato scaduto: i tuoi dati restano leggibili ed esportabili, e le nuove esecuzioni dei bot si fermano.

Tutto il resto dal server è disattivato a meno che tu non lo attivi:

- **Ping di utilizzo:** disattivato per impostazione predefinita. Con `TELEMETRY=on`, il server invia una volta a settimana un id di istanza casuale, la versione di Casama e il numero di bot e utenti attivi negli ultimi 7 giorni.
- **Analisi del prodotto e report degli errori:** disattivati a meno che tu non imposti le tue chiavi. Vanno dove li indirizzi tu.
- **`DO_NOT_TRACK=1`** disattiva tutto ciò che è facoltativo.

Un heartbeat di stato per i server aziendali è previsto in una release futura: versioni, digest delle immagini, stato delle migrazioni e stato dei servizi, mai chat, file o memoria. Sarà attivo per impostazione predefinita, con un'impostazione per disattivarlo.

## Elementi che usi

Questi comunicano con Casama o con altri solo per via di ciò che fanno:

| Funzione | Cosa esce dal tuo server | Come disattivarlo |
| --- | --- | --- |
| La galleria | Scarica il catalogo pubblico da `gallery.casama.ai` e i conteggi di utilizzo da `api.casama.ai`. Le tue installazioni non vengono inviate | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | Il nome del server, il suo indirizzo e i controlli periodici | Disattivato finché non lo attivi |
| Notifiche sul telefono | Le app degli store possono ricevere notifiche solo tramite il relay push di Casama, quindi una notifica per il tuo telefono passa per Casama Cloud lungo la strada. Lì non viene memorizzato nulla: né i token dei dispositivi, né il testo | Attiva le notifiche private per inviarle senza il testo |
| [Modelli di Casama Cloud](#casama-cloud-models) | Prompt e risposte dei bot che sposti, solo in transito | Disattivato finché un amministratore non lo attiva |
| [Computer cloud e crediti](/self-hosting/casama-link-cloud) | Comandi dei computer e chiamate ai modelli | Disattivato finché non aggiungi una chiave |
| [Passare a o da Casama Cloud](#when-you-move-to-casama-cloud) | L'intero spazio di lavoro, una volta | Solo quando avvii uno spostamento |
| Modelli | Le tue conversazioni vanno al provider del modello che hai scelto. Un modello locale le tiene sulla tua macchina | Il modello che scegli |
| App e ricerca web | Ciò che un bot invia ai servizi che colleghi | Le tue connessioni |

Accedere con il tuo account Casama per ottenere una licenza è un normale accesso a Casama Cloud, coperto dalla nostra [informativa sulla privacy](https://casama.ai/privacy).

## Modelli di Casama Cloud

Disattivati finché un amministratore del server non li attiva in **Impostazioni → Modelli → Casama Cloud**. Da quel momento, per i bot e i lavori che li usano:

- **In transito:** i messaggi che un bot invia al modello, e la sua risposta, passano per Casama Cloud fino al provider del modello. Casama non li memorizza.
- **Registrati:** il nome del server, il modello, il numero di token e il costo. Compaiono nella fattura Cloud dello spazio di lavoro che paga e nella schermata Utilizzo del tuo server. Le chiamate fatte per una persona portano un id opaco, così può funzionare un limite giornaliero per persona.
- **Inviati anche:** un controllo giornaliero del piano, dell'utilizzo rimasto e dei posti, e il numero di membri del server dal controllo della licenza.
- **Restano a casa:** bot, chat, memoria, file e computer. I lavori che usano le tue chiavi, come la voce in diretta, le telefonate e i video, non passano mai per Casama.

I membri di un server aziendale o di prova vengono avvisati una volta, la prima volta che un loro bot risponde tramite Casama Cloud. Disattivarlo ferma tutto questo in un colpo solo. Vedi [Modelli di Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Quando passi a Casama Cloud

Solo quando avvii uno spostamento, il server invia lo spazio di lavoro a Casama Cloud, da server a server, una volta: bot, chat ed esecuzioni, memoria, routine, file, app e i loro dati, plugin, impostazioni e la cartella home di ogni computer. Le chiavi dei modelli e delle app di chat vanno solo con **Porta le mie chiavi** selezionato, sigillate in modo che solo Casama Cloud possa leggerle. Casama Cloud poi memorizza lo spazio di lavoro come qualsiasi altro spazio di lavoro e lo fattura come tale. Tornare sul tuo server lo invia nella direzione opposta. Vedi [Spostare su Casama Cloud](/self-hosting/move-to-cloud).

## Le app ufficiali

Le app Casama collegate al tuo server inviano solo i report sugli arresti anomali e un ping anonimo al giorno "l'app è stata usata oggi". Niente schermate, niente eventi, nessun id dell'account. Disattivare **Impostazioni → Privacy → Condividi dati di utilizzo** li ferma. Vedi [Privacy e sicurezza](/guide/privacy).

## Vedi anche

- [Licenze](/self-hosting/licenses)
- [Sposta su Casama Cloud](/self-hosting/move-to-cloud)
- [Configurazione](/self-hosting/configuration#telemetry-and-observability)
- [Privacy e sicurezza](/guide/privacy)
