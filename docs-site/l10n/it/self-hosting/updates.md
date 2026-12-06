# Aggiornamenti e rollback

Una nuova release self-host esce insieme agli aggiornamenti del server di Casama Cloud, così un server self-hosted può eseguire ciò che esegue Cloud. Una release fissa ogni immagine tramite il suo digest.

## Nell'app desktop

L'app controlla ogni giorno se c'è una nuova release. Quando ce n'è una, scegli **Aggiorna**. L'app:

1. Esegue il backup del server.
2. Scarica le nuove immagini.
3. Applica le migrazioni del database e avvia la nuova versione.
4. Aspetta che il server segnali di essere in buono stato.

Se il controllo di stato non riesce, l'app torna alle immagini che usavi prima.

## Su un server

```sh
casama selfhost update
```

Fa lo stesso: backup, download, migrazione, avvio, controllo di stato e ritorno alle immagini precedenti se il controllo non riesce. Le tue impostazioni in `.env` e i tuoi dati vengono mantenuti.

Se hai installato a mano e non usi la CLI, fai prima un backup, poi estrai la release più recente sopra la tua cartella di installazione ed esegui di nuovo `./install.sh`. Mantiene `.env`. In questo modo non si torna da soli alla versione precedente.

Le esecuzioni sopravvivono al riavvio. Le esecuzioni in attesa di un'approvazione, di una chiave o di un intervento manuale riprendono, e il tempo trascorso in attesa non conta nel limite di tempo di un'esecuzione.

## Dopo un aggiornamento

- Controlla il server con `casama selfhost status` e la console di amministrazione.
- I computer adottano le nuove immagini, con i loro file e i loro accessi, la prossima volta che vanno in sospensione e si riattivano o si riavviano.

## Se un aggiornamento è stato annullato

Il tuo server esegue di nuovo la versione precedente. Un rollback ripristina le immagini precedenti, non il database: le modifiche al database già fatte dall'aggiornamento restano. Se la versione precedente non si avvia con esse, ripristina il backup fatto prima dell'aggiornamento (vedi sotto). Leggi i log, correggi ciò che segnalano e riprova:

```sh
casama selfhost logs migrate api worker
```

Il backup fatto prima dell'aggiornamento resta sul disco. Per ripristinare anche i dati, vedi [Ripristino](/self-hosting/operations#restore).

## Versioni

Una versione ha la forma `2026.11.26-c20edba`: la data e il commit da cui è stata creata. `images.env` nella tua cartella di installazione registra quella che usi, come `CASAMA_ENGINE_VERSION`. La release più recente è elencata in `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Vedi anche

- [Operazioni](/self-hosting/operations)
- [Licenze](/self-hosting/licenses)
- [Risoluzione dei problemi](/self-hosting/troubleshooting)
