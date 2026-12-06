---
description: "Cos'è Casama: colleghi IA open source (bot) con i propri computer Linux in sandbox, memoria e programmi, che chiedono prima di fare qualcosa di rischioso."
---

# Cos’è Casama

Casama ti dà colleghi IA, chiamati bot, che continuano a lavorare dopo che hai chiuso la chat. Ogni bot ha le sue istruzioni, memoria, competenze e un computer Linux in sandbox. Può fare ricerche, scrivere, programmare, navigare ed eseguire attività secondo un programma, e chiede prima di fare qualcosa di rischioso. Usalo su Casama Cloud, o eseguilo sul tuo computer o server con le tue chiavi dei modelli, e raggiungi i tuoi bot dalle app su ogni piattaforma, dal terminale, dalle app di chat o dai tuoi strumenti IA per il coding.

Questa pagina spiega le idee principali. Per provarlo, vai all'[Avvio rapido](/quick-start), o sfoglia l'[elenco completo e ricercabile delle funzioni](https://casama.ai/features).

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## Le idee principali

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Spazi di lavoro

Uno **spazio di lavoro** contiene i tuoi bot, le chat, le connessioni e le chiavi dei modelli. Puoi far parte di più spazi, per esempio uno personale e uno per il tuo team. Ognuno in uno spazio di lavoro ha un ruolo (proprietario, amministratore o membro) che decide cosa può cambiare. Vedi [Spazi di lavoro e team](/guide/workspaces).

### Bot

Un **bot** è un collega con:

- **Istruzioni**: chi è e come lavora, scritte da te, partendo da una personalità, o proposte dal bot stesso in un breve colloquio di configurazione.
- **Un modello**: qualsiasi modello per cui hai una chiave (incluso un modello locale o un piano ChatGPT), con alternative di riserva se uno non è disponibile. Su Casama Cloud, il modello lo sceglie Casama.
- **Memoria**: fatti e preferenze che salva mentre lavora e richiama nelle chat successive.
- **Competenze**: istruzioni riutilizzabili per le attività che svolge spesso, caricate quando sono pertinenti.
- **Un computer**: il suo computer isolato per file, codice e web.
- **Limiti**: un livello di autonomia, budget e gli strumenti che può usare.

Vedi [Bot e modelli](/guide/bots).

### Chat ed esecuzioni

Parli con un bot in una **chat**. Ogni bot ha con te una conversazione principale, chiamata **Generale**, dove arrivano domande veloci, riepiloghi mattutini, risultati delle routine e i suoi suggerimenti. I lavori più grandi hanno i propri **argomenti**, che pubblicano un risultato di una riga in Generale quando finiscono. Vedi [Chattare con un bot](/guide/chat).

Ogni volta che un bot lavora a qualcosa, da un messaggio, un programma o un webhook, avvia un'**esecuzione**. Un'esecuzione è una sequenza di passaggi: il modello ragiona, chiama strumenti, legge i risultati e risponde. Ogni passaggio viene registrato nella cronologia dell'esecuzione, così puoi vedere cosa ha fatto il bot, quanto è costato e perché. Le esecuzioni sopravvivono ai riavvii: se il server si ferma a metà, l'esecuzione riprende dall'ultimo passaggio completato.

### Strumenti e rischio

I bot agiscono tramite **strumenti**: comandi della shell, file, il browser, la memoria, le connessioni alle app, i server MCP e altro. Ogni strumento ha un livello di rischio (basso, medio o alto). L'impostazione di **autonomia** del bot decide quali azioni fa da solo e quali attendono la tua **approvazione**. Le approvazioni ti raggiungono nell'app, con una notifica push, e in Telegram e Slack come pulsanti nella chat. Vedi [Autonomia e approvazioni](/guide/autonomy).

### Computer

Ogni bot lavora su un **computer**: un computer Linux isolato con shell, file e browser, e facoltativamente un desktop completo. I computer vanno in sospensione quando sono inattivi e si risvegliano con tutto intatto. Puoi guardarne uno dal vivo, prendere il controllo e tornare a un punto di ripristino creato prima di un comando distruttivo. I bot possono anche navigare direttamente nell'app Casama sul tuo telefono, Mac o computer Linux mentre guardi, o lavorare sul tuo computer tramite l'app desktop. Vedi [Computer](/guide/computers), [Browser integrato](/guide/in-app-browser) e [Il tuo computer](/guide/companion).

### Routine e aggiornamenti

Una **routine** avvia un'esecuzione senza di te: secondo un programma, quando arriva un webhook, prima o dopo una riunione, quando arriva un messaggio o quando il telefono dice che sei arrivato da qualche parte. Una routine può fermarsi in una data o dopo un certo numero di esecuzioni.

Gli **aggiornamenti** permettono a un bot di farsi avanti per primo. Invia un riepilogo mattutino, esamina la posta e il calendario collegati durante il giorno e offre ciò che potrebbe fare come suggerimenti con i pulsanti **Fallo** e **Non ora**. Il tuo primo bot li ha attivi, e le notifiche non urgenti aspettano la fine delle ore di quiete (dalle 22:00 alle 07:00 di default). Vedi [Routine e attivatori](/guide/routines) e [Notifiche e attenzione](/guide/attention).

### La Libreria e i progetti

Tutto ciò che un bot ti consegna, come siti e giochi, report, documenti, immagini, video e suoni, viene conservato nella **Libreria**, con versioni, ricerca e link di condivisione. Un **progetto** tiene insieme un lavoro: la sua chat, il piano, le cose da fare e ciò che è stato creato per esso. Un sito nella Libreria può andare sul web al proprio indirizzo, sul dominio dei siti di Casama o sul tuo. Vedi [La Libreria](/guide/library), [Progetti e ticket](/guide/projects) e [Siti e domini](/guide/sites-and-domains).

### Lontano dall'app

Non serve avere davanti la finestra di Casama per sapere cosa sta facendo un bot. Una notifica push ti avvisa quando una risposta è pronta. Un bot al lavoro compare nel notch e nella barra dei menu del Mac, e sulla schermata di blocco del telefono come Attività in tempo reale o notifica dal vivo di Android, da cui puoi fermarlo o rispondere a una richiesta. Casama per Chrome porta i tuoi bot nella pagina in cui ti trovi. Vedi [Notifiche e attenzione](/guide/attention), [Bot nel notch e nella barra dei menu](/guide/notch), [Bot sulla schermata di blocco](/guide/lock-screen) e [Casama per Chrome](/guide/chrome).

### Connessioni

Le **connessioni** permettono a un bot di usare gli altri tuoi strumenti: app integrate come GitHub, Notion, Slack e Google, app per le note delle riunioni, qualsiasi server MCP, plugin, app di chat, gestori di password e i tuoi dispositivi. I segreti sono conservati in una cassaforte e non vengono mai mostrati al modello. Vedi [App e connessioni](/guide/connections).

## Modi per eseguire Casama

| Opzione | Cos'è |
| --- | --- |
| **Self-hosted** | L'intero stack sul tuo computer o server. Gratis per l'uso personale di una persona; una licenza a pagamento per l'uso aziendale. Il motore è closed source e si installa come immagini container firmate. Vedi [Self-hosting](/self-hosting/). |
| **Casama Cloud** | Il servizio ospitato su [casama.ai](https://casama.ai). Un piano gratuito, poi Plus (15 $ al mese), Pro (49 $) e Max (99 $), pagati con i crediti. Facoltativo. Vedi [Utilizzo, budget e piani](/guide/usage). |
| **Casama Link** | Collega un server self-hosted a un account Casama Cloud. Gratis: un indirizzo come `https://k7qm2xfd9abc.casama.link` che il tuo telefono può raggiungere senza dominio né porte aperte, accesso con la scansione di un codice QR e notifiche nelle app degli store. A pagamento: i computer e i crediti per i modelli di Casama Cloud per il tuo server. Vedi [Usa il tuo server sul telefono](/self-hosting/remote-access) e [Casama Link](/guide/casama-link). |

## Dove lo usi

- **App** per iOS, iPadOS, Android, macOS, Windows, Linux e il web.
- La **CLI `casama`** per il terminale e gli script. Vedi [CLI](/develop/cli).
- **App di chat**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, email e SMS. Assegna a un bot un issue di Linear o Jira e ci lavora. Vedi [App di chat](/guide/chat-apps).
- **Voce**: chiamate dal vivo nell'app e telefonate. Vedi [Voce e chiamate](/guide/voice).
- **App IA e strumenti di coding** tramite MCP. Vedi [Collega le app IA](/guide/mcp).
- L'**API HTTP** e il **Dart SDK** per il tuo software. Vedi [API HTTP](/develop/api).

## Come si combina il tutto

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- L'**API** gestisce le richieste, verifica chi sei e mette in coda il lavoro.
- Il **worker** esegue i bot: chiama i modelli, esegue gli strumenti e registra ogni passaggio. Le esecuzioni sono durevoli, quindi dopo un crash si riprende dall'ultimo passaggio completato.
- **Postgres** conserva tutto, con la sicurezza a livello di riga su ogni tabella, così uno spazio di lavoro non può mai leggere i dati di un altro. Gli aggiornamenti dal vivo raggiungono le app tramite Realtime.
- Il **sandbox supervisor** avvia e ferma i computer. È l'unica parte con accesso a Docker (o a un altro fornitore di computer). I computer raggiungono internet solo tramite un proxy in uscita che blocca gli indirizzi privati e quelli dei metadati cloud.

Per il quadro completo, vedi [Come è costruita Casama](/develop/architecture).

## Open source

Casama è open source. Le app di Casama, `computerd`, gli SDK, la CLI e il server MCP sono open source (AGPL-3.0 e Apache-2.0), così come tutto ciò che decide cosa può fare un bot: le regole di sicurezza, il computer del bot e la sua protezione di rete. Casama Cloud funziona sul Casama Engine, che non è open source. Il codice è su [GitHub](https://github.com/casama-ai/casama), e i contributi sono benvenuti.

## Correlati

- [Avvio rapido](/quick-start)
- [Self-hosting](/self-hosting/)
- [Contribuisci a Casama](/develop/contributing)
- [Domande frequenti](/faq)
