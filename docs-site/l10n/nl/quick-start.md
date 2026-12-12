# Snel aan de slag

Log in en geef je eerste bot een taak. Ongeveer 15 minuten.

Casama draait op Casama Cloud, of op je eigen computer of server. De meeste mensen beginnen met Casama Cloud.

Haal [Casama Cloud](https://casama.ai/download) in de app of op [app.casama.ai](https://app.casama.ai) en ga door naar [stap 5](#_5-meet-your-first-bot). Je kunt ook beginnen zonder iets te installeren door [@casama_ai_bot](https://t.me/casama_ai_bot) een bericht te sturen op Telegram, te mailen naar **get@casama.app**, of Casama een bericht te sturen op [Messenger](https://m.me/1539129842611601). Zie [Chatapps](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Of draai je eigen server

Gratis voor persoonlijk gebruik door één persoon; voor zakelijk gebruik is een [licentie](/self-hosting/licenses) nodig. Kies er een:

- **Op je computer:** kies in de Mac-app van casama.ai, of de Windows- of Linux-app, op het inlogscherm **Op deze Mac draaien** (**Op deze computer draaien**). Zie [Installeren op je computer](/self-hosting/desktop). De installatie dekt stap 2 tot en met 4.
- **Op een server:** voer `casama selfhost install --domain casama.example.com` uit (of `--local`). Zie [Installeren op een server](/self-hosting/server).

## 2. Installeer een client

- **Apps**: iOS, iPadOS, Android, macOS, Windows, Linux en het web. Haal op een Mac de app van [casama.ai/download](https://casama.ai/download) en niet uit de Mac App Store als je wilt dat bots je Mac gebruiken of er een server op wilt draaien; zie [welke Mac-app je moet kiezen](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama`, of download een binary van de [releasepagina](https://github.com/casama-ai/casama-releases/releases). Zie [CLI](/develop/cli).

## 3. Log in bij je server

**In de app:**

1. Tik op **Laten we beginnen**.
2. Tik op **Meer opties** en dan op de knop die de huidige server toont (**Server:** gevolgd door een adres). Voer het adres van je server in (bijvoorbeeld `https://casama.example.com`, of het adres dat `--local` heeft afgedrukt) en tik op **Verbinden**.
3. Tik op **Doorgaan met e-mail** → **In plaats daarvan een wachtwoord gebruiken** → **Nieuw hier? Maak een account aan** en voer een e-mailadres en wachtwoord in.

Het eerste account op een server wordt de eigenaar ervan.

::: info E-maillinks, Google en Apple
Inloggen met een gemailde link vereist dat de server e-mail kan versturen, en inloggen met Google en Apple moet op de server zijn ingesteld. Een nieuwe server heeft geen van beide, dus begin met een wachtwoord. Zie [Configuratie](/self-hosting/configuration).
:::

**Met de CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Voeg een model toe

Bots hebben een model nodig. Op Casama Cloud hebben ze er al een. Open op je eigen server **Instellingen** → **Modelsleutels** en kies er een:

- **Doorgaan met ChatGPT** om een ChatGPT-abonnement te gebruiken waar je al voor betaalt. Hiervoor heb je de desktopapp nodig, of `casama credential chatgpt` in de CLI.
- **Sleutel toevoegen** voor OpenRouter, OpenAI, Anthropic, Google of xAI.
- **Sleutel toevoegen** → **OpenAI-compatibele server** voor een lokaal model dat door Ollama, LM Studio of vLLM wordt geserveerd. Gebruik een adres dat de server kan bereiken: op een zelf gehoste server is dat het netwerkadres van de modelmachine in plaats van `localhost`, toegestaan met `OUTBOUND_ALLOW_CIDRS` (zie [Configuratie](/self-hosting/configuration)). Aanroepen van een lokaal model kosten niets.

Met de CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Maak kennis met je eerste bot

De eerste keer dat je inlogt, vraagt de app **Hoe moeten bots je noemen?**, maakt dan een werkruimte die naar jou is vernoemd en een persoonlijke bot genaamd Casama, en opent de chat. Dit is het gesprek **Algemeen** van de bot, waar snelle vragen, briefings en suggesties van de bot terechtkomen. De chat begint leeg, met tegels om **Koppel je apps** te kiezen en een paar startverzoeken waarop je kunt tikken. Liever zelf instellen? Kies **Zelf instellen** terwijl de werkruimte wordt gemaakt.

Je eerste bot heeft tussentijdse berichten aan: elke ochtend stuurt de bot een briefing en overdag zoekt de bot naar dingen waarbij die kan helpen en biedt die aan als suggesties die je accepteert of negeert. Zie [Routines en triggers](/guide/routines#check-ins).

Met de CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Geef de bot echt werk

Probeer een taak die de computer van de bot nodig heeft:

> Zoek de vijf Rust-webframeworks met de meeste sterren op GitHub, vergelijk hun nieuwste releases en sla een tabel op in `frameworks.md`.

Open de computer van de bot om mee te kijken. Wil de bot iets riskants doen, dan verschijnt er een goedkeuring in de chat en als melding. Wat de bot maakt, zoals de tabel hierboven, rapporten, afbeeldingen en sites, wordt bewaard in de [Bibliotheek](/guide/library).

::: tip Werkt het?
Casama is open source. Als je er iets aan hebt, helpt een [ster op GitHub](https://github.com/casama-ai/casama) anderen om het te vinden.
:::

## Volgende stappen

- Koppel je tools: [Apps en koppelingen](/guide/connections)
- Zet het op een schema: [Routines en triggers](/guide/routines)
- Bepaal wat de bot zelf mag doen: [Autonomie en goedkeuringen](/guide/autonomy)
- Nodig je team uit: [Werkruimtes en teams](/guide/workspaces)
- Bereik de bot via Slack, Teams, Telegram en meer: [Chatapps](/guide/chat-apps)
- Gebruik de bot vanuit je codeertool: [AI-apps koppelen](/guide/mcp)
