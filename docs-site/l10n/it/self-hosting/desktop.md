# Installa sul tuo computer

L'app desktop di Casama può avviare un server sul tuo computer con un clic. Non serve un terminale. Una licenza personale è gratuita per l'uso personale di una persona; l'uso lavorativo richiede una [licenza aziendale](/self-hosting/licenses).

<ReelEmbed id="i3b" />

## Quali app possono farlo

| App | Esegui su questo computer |
| --- | --- |
| Mac, scaricata da [casama.ai/download](https://casama.ai/download) | Sì |
| App desktop per Windows | Sì |
| App desktop per Linux | Sì |
| Mac App Store | No |
| iPhone, iPad, Android, web | No. Si collegano al tuo server, vedi [Usa il tuo server sul telefono](/self-hosting/remote-access) |

## Cosa ti serve

- **Docker.** Docker Desktop su Mac o su Windows (Windows usa WSL 2), oppure Docker con Compose v2 su Linux. L'app ti aiuta a installarlo.
- **Circa 10 GB di spazio libero su disco.** Il primo download è di circa 2,5 GB; una volta estratte, le immagini occupano circa 10 GB. I file dei tuoi bot occupano altro spazio con il tempo.
- **8 GB di memoria o più.** Calcola circa 2 GB per ogni computer in esecuzione.
- **Un account Casama**, per la tua licenza personale gratuita.
- **Un modello:** la chiave di un tuo provider, oppure un modello che esegui tu, ad esempio in Ollama.

## Configurazione

1. Apri l'app. Nella schermata di accesso, scegli **Esegui su questo Mac** (**Esegui su questo computer** su Windows e Linux).
2. **Docker.** L'app cerca Docker. Se manca, ti indica il programma di installazione. La configurazione prosegue quando Docker è in esecuzione.
3. **Server.** L'app scarica la release self-host più recente, scrive le impostazioni e i nuovi segreti, scarica le immagini e avvia il server. Il primo avvio richiede qualche minuto.
4. **Licenza.** Accedi con il tuo account Casama per ottenere la licenza personale gratuita. Se hai una chiave aziendale, inseriscila invece.
5. **Account e modello.** Crea l'account che usi su questo server, poi aggiungi una chiave modello o l'indirizzo di un modello locale.
6. **Telefono (facoltativo).** Attiva [Casama Link](/self-hosting/remote-access) e scansiona il codice con il telefono.

Il server è in ascolto solo su questo computer. Se una porta che gli serve è occupata, l'app ne sceglie un'altra.

Su Linux, se Docker è in esecuzione ma il tuo utente non può usarlo, esegui `sudo usermod -aG docker $USER`, poi esci e accedi di nuovo.

## Avvialo invece dal terminale

La CLI installa la stessa release:

```sh
casama selfhost install --local
```

Vedi [Installa su un server](/self-hosting/server) per tutti i passaggi.

## Tienilo aggiornato

L'app cerca una nuova release ogni giorno. **Aggiorna** fa un backup, installa la nuova versione e torna a quella vecchia se la nuova non si avvia correttamente. Vedi [Aggiornamenti e rollback](/self-hosting/updates).

## Vedi anche

- [Self-hosting](/self-hosting/)
- [Licenze](/self-hosting/licenses)
- [Usa il tuo server sul telefono](/self-hosting/remote-access)
- [Cosa torna a casa](/self-hosting/what-goes-home)
- [Risoluzione dei problemi](/self-hosting/troubleshooting)
