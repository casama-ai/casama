# Competenze

Una competenza è un insieme di istruzioni che un bot carica quando un'attività lo richiede, come lo stile della casa per i report o i passaggi per sistemare un foglio di calcolo. Le competenze mantengono brevi le istruzioni permanenti di un bot: il bot sa sempre quali competenze ha, e legge il testo completo solo quando gliene serve una.

## Come funzionano le competenze

A ogni esecuzione, un bot vede il nome e la descrizione di una riga di ogni competenza attiva che può usare. Quando un'attività corrisponde a una descrizione, il bot carica le istruzioni complete di quella competenza. La chat lo mostra come **Competenza … caricata**. Gli eventuali file della competenza vengono copiati in `~/skills/<name>/` sul computer del bot, così i suoi script possono girare lì.

Una competenza appartiene o all'intero spazio di lavoro, così ogni bot può usarla, o a un singolo bot.

Puoi anche assicurarti che un bot usi una competenza: digita `/` nel campo del messaggio e sceglila. Vedi [Chattare con un bot](/guide/chat).

## Il formato delle competenze

Casama usa la struttura aperta Agent Skills, quindi le competenze scritte per altre app che la leggono funzionano anche qui. Una competenza è una cartella con un file `SKILL.md` e, facoltativamente, altri file:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` inizia con il front matter, poi le istruzioni in Markdown:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Campo o regola | Requisito |
| --- | --- |
| `name` | Lettere minuscole, cifre, `-` e `_`, iniziando con una lettera o una cifra, fino a 63 caratteri. |
| `description` | Una riga. I bot la leggono per decidere quando la competenza si applica, quindi indica quando usarla. |
| File aggiuntivi | Fino a 60 file, 1 MB ciascuno e 5 MB in totale. |
| Script | Girano solo sul computer di un bot, mai sul server. |

## Crea una competenza

1. Vai in **Impostazioni** → **Competenze** e seleziona **Nuova competenza**.
2. Compila **Nome (minuscole, trattini)**, **Descrizione in una riga** e **Istruzioni (Markdown)**.
3. Seleziona **Salva**.

Le competenze create qui appartengono all'intero spazio di lavoro. Usa l'interruttore accanto a una competenza per disattivarla per tutti i bot senza eliminarla. Per modificare o rimuovere una competenza, selezionala, poi **Salva** o **Elimina competenza**.

Puoi anche insegnare una competenza a un bot svolgendo l'attività una volta mentre ti guarda. Vedi [Insegna mostrando](/guide/teach).

## Installa dal catalogo

Casama include un catalogo di competenze pronte in sette categorie: Lavoro (note delle riunioni, preparazione delle riunioni, report settimanale, bozze di email, smistamento della posta, promemoria decisionali, un riassunto giornaliero, specifiche di funzionalità, PDF, Word e PowerPoint), Scrittura (correzione di bozze, riscrittura del tono, post social, scalette di articoli), Ricerca (sintesi di ricerca, confronti, verifica dei fatti, riassunti di documenti, una seconda verifica delle affermazioni, analisi della concorrenza), Dati (pulizia di CSV con uno script di pulizia, formule per fogli di calcolo, grafici, Excel, una dashboard HTML), Soldi (revisione del budget, controllo delle fatture), Sviluppo (revisione del codice, segnalazioni di bug, SQL, verifiche di web app, debug sistematico) e Vita (viaggi, pasti, regali, allenamenti, insegnare un argomento).

Il catalogo arriva dalla [galleria aperta](https://gallery.casama.ai/#skill), quindi competenze nuove e migliorate arrivano senza aggiornare l'app, e chiunque può proporne una con una pull request. Quando la galleria non è raggiungibile, viene mostrata la copia inclusa in Casama.

1. Vai in **Impostazioni** → **Competenze** e seleziona **Catalogo competenze**. Il catalogo si apre in una pagina a sé.
2. Cerca, o filtra per categoria. Seleziona una competenza per leggerne le istruzioni complete.
3. Seleziona **Installa**, poi scegli **Tutto lo spazio di lavoro** o un singolo bot. Se non hai ancora bot, la installa subito per tutto lo spazio di lavoro. Le competenze installate mostrano un segno di spunta.

Proprietari e amministratori dello spazio di lavoro possono installare per tutto lo spazio di lavoro. Chi gestisce un bot può installare per quel bot.

## Importa da GitHub

1. Vai in **Impostazioni** → **Competenze** e seleziona **Importa da GitHub**.
2. Incolla il link a una cartella che contiene un `SKILL.md`, poi seleziona **Anteprima**.
3. Controlla `SKILL.md` e ogni file della cartella. I file binari sono contrassegnati come tali.
4. In **Installa per**, scegli **Tutto lo spazio di lavoro** o un singolo bot, poi seleziona **Installa**.

Casama installa esattamente il commit che hai visto in anteprima, così una modifica pubblicata dopo il tuo controllo non può mai intrufolarsi. La competenza è etichettata con il suo repository.

I repository privati richiedono un segreto dello spazio di lavoro chiamato `GITHUB_TOKEN` consentito per `api.github.com`. Vedi [App e connessioni](/guide/connections).

### Aggiorna una competenza da GitHub

1. In **Impostazioni** → **Competenze**, seleziona **Cerca aggiornamenti** sulla competenza.
2. Se c'è un commit più recente, controlla le modifiche riga per riga a `SKILL.md` e i file **Aggiunti**, **Modificati** e **Rimossi**.
3. Seleziona **Aggiorna**. Altrimenti vedi **Già aggiornata.**

## Competenze scritte dai bot

Un bot può salvare una competenza per sé, ad esempio dopo che gli hai mostrato come svolgere un'attività, e migliorare le competenze che ha salvato. Le competenze salvate da un bot appartengono a quel bot e mostrano **Salvata da un bot**.

- Un bot può modificare solo le proprie competenze. Le competenze dello spazio di lavoro le modificano gli amministratori.
- Salvare o modificare una competenza è un'azione a rischio medio. Quando richiede la tua approvazione (vedi [Autonomia e approvazioni](/guide/autonomy)), la scheda di approvazione mostra l'intero `SKILL.md` per una nuova competenza, o le differenze riga per riga per una modifica.

## Idee di competenze dal lavoro del bot

I bot imparano anche da come vanno le loro esecuzioni e ti suggeriscono competenze da approvare.

- **Una nuova competenza.** Quando un bot porta a termine un'attività usando almeno due strumenti e nessuna competenza, e ha già svolto con successo attività simili almeno due volte prima, scrive una competenza basandosi su un massimo di quattro di quelle esecuzioni: un nome, una descrizione, i passaggi e gli strumenti usati. Suggerisce ogni idea una sola volta.
- **Una competenza migliore.** Quando un'esecuzione che ha usato una competenza fallisce, se correggi il bot nel messaggio successivo ("no…", "in realtà…", "è sbagliato") o reagisci alla sua risposta con 👎, 😢 o un'altra emoji scontenta, il bot riscrive la competenza e dice cosa è cambiato. Un 👍 o un ❤️ su una risposta significa che ha funzionato, quindi un "no" dopo di esso non viene preso come correzione di quella risposta.

Per esaminare le idee:

1. Ricevi una notifica. Tocca **In attesa** in cima a **Chat**. Le idee compaiono come schede, ad esempio "Anna suggerisce una competenza: weekly-report" o "Anna suggerisce di migliorare weekly-report".
2. Leggi i passaggi, gli strumenti che **usa** o la modifica riga per riga.
3. Seleziona **Salva competenza** o **Applica modifica**, oppure **Ignora**.

Le idee aspettano il proprietario del bot. Per applicarle senza chiedere, aggiungi una regola sulle azioni che consenta `skills.create` o `skills.update` del bot. Vedi [Autonomia e approvazioni](/guide/autonomy).

Le competenze dei plugin non vengono mai modificate in questo modo.

## Vedi come va una competenza

In **Impostazioni** → **Competenze**, seleziona **Come sta andando** su una competenza per vedere quante volte è stata usata, quanto spesso è andata bene, i fallimenti, le correzioni, l'ultimo problema e le **Versioni precedenti**. Ogni modifica a una competenza, da parte di una persona o di un bot, conserva il testo precedente.

## Competenze come file

Ogni competenza (e routine) può essere esportata come file Markdown, modificata ovunque e reimportata, oppure tenuta sincronizzata con un repository GitHub. Vedi [File dello spazio di lavoro](/develop/workspace-files).

## Limiti

- Le idee di competenze compaiono in **In attesa** e come notifica, non come scheda nella chat.
- L'apprendimento conta solo le esecuzioni da quando la funzione è arrivata sul tuo server; la cronologia precedente non conta.
- Le esecuzioni nelle chat di gruppo non generano idee di competenze.
- Senza embedding (una chiave API OpenAI, o la chiave OpenRouter condivisa del server), le esecuzioni simili vengono abbinate solo in base alle parole in comune.
- Le competenze dei plugin si gestiscono con il plugin. Vedi [Plugin](/develop/plugins).

## Correlati

- [Chattare con un bot](/guide/chat)
- [Insegna mostrando](/guide/teach)
- [File dello spazio di lavoro](/develop/workspace-files)
- [Plugin](/develop/plugins)
- [Autonomia e approvazioni](/guide/autonomy)
