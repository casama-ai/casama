# Note delle riunioni

Casama non manda un bot nelle tue chiamate. Un bot lavora invece dalle note che la tua app per le riunioni già prende, o dal tuo calendario, e le trasforma in un riepilogo, decisioni e azioni da fare che puoi ritrovare in seguito.

## Collega un'app per le note

Collega l'app che registra o trascrive le tue riunioni, poi assegnala al bot. Queste arrivano dalla [galleria aperta](https://gallery.casama.ai/#app) e si collegano con un clic:

| App | Cosa può leggere un bot |
| --- | --- |
| Fireflies | Trascrizioni e riepiloghi delle riunioni |
| Granola | Note e trascrizioni delle riunioni |
| Circleback | Note delle riunioni e azioni da fare |
| Otter | Trascrizioni e riepiloghi delle riunioni |
| Fathom | Registrazioni, note e riepiloghi |
| tl;dv | Registrazioni e note |
| MeetGeek | Registrazioni e riepiloghi |
| Krisp | Note e trascrizioni delle riunioni |
| Plaud | Registrazioni, trascrizioni e riepiloghi |

1. Apri **Impostazioni** → **Integrazioni**, scegli la scheda **Sfoglia** e cerca la tua app.
2. Collegala e scegli quali bot possono usarla. Vedi [App e connessioni](/guide/connections).

Puoi anche chiedere semplicemente a un bot in chat di collegarla; mostrerà un pulsante **Collega**.

Senza un'app per le note, un bot può comunque lavorare dagli eventi del calendario e dalle note che gli invii.

## Archivia le note del giorno ogni sera

L'idea di routine **Note delle riunioni** lo fa per te ogni giorno feriale alle 18:00:

- Raccoglie le note del giorno dalla tua app per le note collegata, oppure dagli eventi del calendario di oggi e da ciò che hai inviato al bot.
- Per ogni riunione scrive un riepilogo di tre righe, le decisioni e le azioni da fare con responsabili e date.
- Salva un file Markdown per riunione nella cartella del team, `shared/meetings/`, e li collega nella sua risposta.
- Ti chiede conferma prima di inviare qualcosa a chiunque.

Per configurarla:

1. Apri la chat del bot, apri il menu **Altro** e tocca **Profilo del bot**, poi **Routine**.
2. Tocca **Nuova routine**, poi **Note delle riunioni** in **Idee**.
3. Se vuoi, cambia le istruzioni o l'orario, poi tocca **Crea**.

Vedi [Routine](/guide/routines) per modificare, mettere in pausa e terminare le routine.

## Subito dopo ogni riunione

Una routine per le riunioni può anche partire a un tempo fisso dopo la fine di ogni riunione, ad esempio "5 minuti dopo la fine di ogni standup", così le note sono pronte mentre la riunione è ancora fresca.

Nell'app, le routine **Riunioni** contano dall'inizio della riunione (fino a **15 min** dopo). Per contare dalla fine, crea la routine tramite l'[API](/develop/api) con `anchor: "end"` sul suo attivatore di calendario:

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Inviala a `POST /v1/routines`. `offset_minutes` conta dalla fine, quindi `5` significa cinque minuti dopo la fine della riunione. Gli altri filtri del calendario funzionano come nell'app. Vedi [Attivatori delle riunioni](/guide/routines#meeting-triggers).

## Limiti

- Casama non ha un bot per le riunioni che entra nelle chiamate e le registra. Per quello usa un'app per le note.
- Il conteggio dalla fine di una riunione si imposta solo tramite l'API; l'app non lo offre ancora.
- Le connessioni alle app per le note seguono la documentazione pubblica di ciascun fornitore e non sono state tutte provate con account reali.

## Correlati

- [Routine](/guide/routines)
- [App e connessioni](/guide/connections)
- [Computer](/guide/computers)
- [Libreria](/guide/library)
