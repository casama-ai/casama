# Avvio rapido

Accedi e dai un compito al tuo primo bot. Circa 15 minuti.

Casama funziona su Casama Cloud, o sul tuo computer o server. La maggior parte delle persone inizia con Casama Cloud.

Scarica [Casama Cloud](https://casama.ai/download) nell'app o su [app.casama.ai](https://app.casama.ai), e passa al [passaggio 5](#_5-meet-your-first-bot). Puoi anche iniziare senza installare nulla scrivendo a [@casama_ai_bot](https://t.me/casama_ai_bot) su Telegram, inviando un'email a **get@casama.app** o scrivendo a Casama su [Messenger](https://m.me/1539129842611601). Vedi [App di chat](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Oppure esegui il tuo server

Gratis per l'uso personale di una persona; l'uso aziendale richiede una [licenza](/self-hosting/licenses). Scegline uno:

- **Sul tuo computer:** nell'app per Mac da casama.ai, o nell'app per Windows o Linux, scegli **Esegui su questo Mac** (**Esegui su questo computer**) nella schermata di accesso. Vedi [Installa sul tuo computer](/self-hosting/desktop). La configurazione copre i passaggi da 2 a 4.
- **Su un server:** esegui `casama selfhost install --domain casama.example.com` (o `--local`). Vedi [Installa su un server](/self-hosting/server).

## 2. Installa un client

- **App**: iOS, iPadOS, Android, macOS, Windows, Linux e il web. Su Mac, scarica l'app da [casama.ai/download](https://casama.ai/download) invece che dal Mac App Store se vuoi che i bot usino il tuo Mac o vuoi eseguirci un server; vedi [quale app per Mac scaricare](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama`, o scarica un binario dalla [pagina delle release](https://github.com/casama-ai/casama-releases/releases). Vedi [CLI](/develop/cli).

## 3. Accedi al tuo server

**Nell’app:**

1. Tocca **Andiamo**.
2. Tocca **Altre opzioni**, poi il pulsante che mostra il server attuale (**Server:** seguito da un indirizzo). Inserisci l'indirizzo del tuo server (per esempio `https://casama.example.com`, o l'indirizzo stampato da `--local`) e tocca **Connetti**.
3. Tocca **Continua con l'email** → **Usa invece una password** → **Prima volta qui? Crea un account**, e inserisci un'email e una password.

Il primo account su un server ne diventa il proprietario.

::: info Link via email, Google e Apple
Accedere con un link inviato via email richiede che il server invii email, e l'accesso con Google e Apple richiede che siano configurati sul server. Un nuovo server non ha né l'uno né l'altro, quindi inizia con una password. Vedi [Configurazione](/self-hosting/configuration).
:::

**Con la CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Aggiungi un modello

I bot hanno bisogno di un modello. Su Casama Cloud ne hanno già uno. Sul tuo server, apri **Impostazioni** → **Chiavi dei modelli** e scegli una di queste opzioni:

- **Continua con ChatGPT** per usare un piano ChatGPT che paghi già. Richiede l'app desktop, o `casama credential chatgpt` nella CLI.
- **Aggiungi chiave** per OpenRouter, OpenAI, Anthropic, Google o xAI.
- **Aggiungi chiave** → **Server compatibile con OpenAI** per un modello locale servito da Ollama, LM Studio o vLLM. Usa un indirizzo che il server può raggiungere: su un server self-hosted, è l'indirizzo di rete della macchina del modello invece di `localhost`, consentito con `OUTBOUND_ALLOW_CIDRS` (vedi [Configurazione](/self-hosting/configuration)). Le chiamate a un modello locale non costano nulla.

Con la CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Conosci il tuo primo bot

La prima volta che accedi, l'app chiede **Come devono chiamarti i bot?**, poi crea uno spazio di lavoro con il tuo nome e un bot personale chiamato Casama, e apre la sua chat. È la conversazione **Generale** del bot, dove arrivano domande veloci, riepiloghi e i suoi suggerimenti. La chat parte vuota, con riquadri per **Collega le tue app** e alcune richieste iniziali che puoi toccare. Preferisci configurare tutto da solo? Scegli **Configura manualmente** mentre viene creato lo spazio di lavoro.

Il tuo primo bot ha gli aggiornamenti attivi: ogni mattina invia un riepilogo, e durante il giorno cerca cose in cui potrebbe aiutarti e te le propone come suggerimenti da accettare o ignorare. Vedi [Routine e attivatori](/guide/routines#check-ins).

Con la CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Dagli un lavoro vero

Prova un'attività che richiede il suo computer:

> Trova i cinque framework web Rust con più stelle su GitHub, confronta le loro ultime release e salva una tabella in `frameworks.md`.

Apri il computer del bot per guardarlo lavorare. Quando vuole fare qualcosa di rischioso, compare un'approvazione nella chat e come notifica. Ciò che crea, come la tabella qui sopra, report, immagini e siti, viene conservato nella [Libreria](/guide/library).

::: tip Funziona?
Casama è open source. Se ti è utile, una [stella su GitHub](https://github.com/casama-ai/casama) aiuta altre persone a trovarla.
:::

## Prossimi passi

- Collega i tuoi strumenti: [App e connessioni](/guide/connections)
- Mettilo in programma: [Routine e attivatori](/guide/routines)
- Decidi cosa può fare da solo: [Autonomia e approvazioni](/guide/autonomy)
- Invita il tuo team: [Spazi di lavoro e team](/guide/workspaces)
- Raggiungilo da Slack, Teams, Telegram e altro: [App di chat](/guide/chat-apps)
- Usalo dal tuo strumento di coding: [Collega le app IA](/guide/mcp)
