# Overstappen van Grok Bot naar Casama

Deze handleiding legt de ideeën van Grok Bot naast die van Casama en loodst je door het verhuizen van je Bots. De snelste manier is de configuratie van elke Bot in Casama te plakken: zijn naam, instructies, schema’s, skills en apps komen mee, en je logt opnieuw in bij zijn apps. Je kunt een Bot ook met de hand opnieuw opbouwen.

Casama is niet verbonden aan xAI of Grok Bot. Grok Bot is een handelsmerk van de eigenaar.

## Wat waarmee overeenkomt

| In Grok Bot | In Casama | Lezen |
| --- | --- | --- |
| Een Bot | Een bot, met eigen instructies, model, geheugen, skills, routines en computer | [Bots en modellen](/guide/bots) |
| Eén cloudcomputer die al je Bots delen | Een Linux-computer in een sandbox voor elke bot | [Computers](/guide/computers) |
| Schema’s en gebeurtenissen | Routines: eenmalig, herhalend, vergaderingen, berichten, GitHub of een webhook | [Routines en triggers](/guide/routines) |
| Sjablonen en de sjablonenmarkt | De open galerij, plus Delen als sjabloon en Een bot importeren | [Sjablonen, delen en importeren](/guide/sharing) |
| Team-Bots in Slack of Teams | Chatapps gekoppeld aan een bot, en werkruimtes voor de mensen | [Chatapps](/guide/chat-apps), [Werkruimtes en teams](/guide/workspaces) |
| Een workflow die je één keer opneemt | Leer het door voor te doen: neem het op op de computer van de bot en het wordt een skill | [Aanleren door voor te doen](/guide/teach) |
| “Eerst vragen”-regels | Het autonomieniveau en de actieregels van een bot | [Autonomie en goedkeuringen](/guide/autonomy) |
| Een wekelijks gebruikstegoed, daarna afrekenen tegen tokenkosten | Credits op Casama Cloud met een budget per uitvoering en per dag, of je eigen modelsleutels als je zelf host | [Gebruik, budgetten en abonnementen](/guide/usage) |

## Voordat je begint

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Kies waar Casama draait.** Casama Cloud heeft een gratis abonnement en bots draaien op modellen die Casama kiest. Op je eigen server breng je een modelsleutel mee en kun je elke aanbieder gebruiken, een ChatGPT-abonnement of lokale modellen. Zie [zelf hosten](/self-hosting/) en [prijzen](https://casama.ai/pricing).
2. **Verzamel wat elke Bot heeft.** Schrijf vanuit Grok Bot de instructies van elke Bot op, zijn schema’s, de apps die hij gebruikt en de kanalen waarin hij antwoordt. Als je een Bot als sjabloon hebt gedeeld, staat de configuratie ervan in de sjabloonlink.
3. **Haal geheimen weg uit wat je kopieert.** Plak geen sleutels of wachtwoorden in instructies. Casama bewaart inloggegevens apart, en ze reizen nooit mee in een sjabloon.

## De configuratie van een Bot plakken

1. Kies in Casama **Toevoegen**, dan **Een agent importeren**, dan **De configuratie van een bot plakken**, en kies **Grok Bot**.
2. **Kopieer** de prompt en stuur hem naar je Grok Bot. Die antwoordt met zijn configuratie in een vast formaat.
3. Plak het hele antwoord in Casama en kies **Volgende**.
4. Controleer de naam, instructies, routines, skills en herinneringen, haal het vinkje weg bij wat je niet wilt en importeer.

Schema’s worden routines. Gebeurtenissen komen niet mee, en een notitie noemt voor elk de dichtstbijzijnde Casama-trigger. Regels die op sleutels of wachtwoorden lijken, worden verwijderd. Zie [De configuratie van een bot plakken](/guide/sharing#paste-a-bot-s-setup) voor het formaat en wat wat wordt.

Antwoordt je Bot niet in het formaat, plak dan zijn instructies uit Grok Bot: die worden de instructies van de nieuwe bot.

## Bots met de hand

1. Kies in de zijbalk **Toevoegen** en dan **Nieuwe bot**.
2. Kies onder **Persoonlijkheid** een beginpunt of laat het op **Leeg** staan, en plak dan de instructies van de Grok Bot in **Instructies**. De galerij heeft [starterbots](https://gallery.casama.ai/#bot) voor veelvoorkomende klussen.
3. Geef hem een naam en kies op een zelf gehoste server onder **Geavanceerd** een modelsleutel en model.
4. Stel in hoe vaak hij het vraagt voordat hij handelt. Nieuwe bots beginnen op **Vragen bij riskante acties**.

Het belangrijkste verschil: elke bot heeft zijn eigen computer. In Grok Bot delen alle Bots van een persoon één computer en één set bestanden en logins. In Casama horen de computer, bestanden en logins van een bot bij die bot, en kun je live meekijken en overnemen. Bots in een werkruimte die geen eigen computer hebben, gebruiken de teamcomputer van de werkruimte, er is er één per werkruimte. Zie [Computers](/guide/computers).

Je kunt in het profiel van elke bot een kostenlimiet instellen, per uitvoering en per dag. Zie [Bots en modellen](/guide/bots#budgets-and-run-limits).

## Schema’s en gebeurtenissen worden routines

Vraag het de bot in de chat (“Elke werkdag om 9:00 mijn inbox samenvatten”) en hij maakt de routine zelf, of open het profiel van de bot, dan **Routines** en dan **Nieuwe routine**.

- Een schema wordt **Herhaalt**, of **Eenmalig** voor één keer.
- Een gebeurtenis wordt **Vergaderingen** of **Berichten**, of een webhook- of GitHub-trigger onder **Geavanceerd**.
- Je kunt een routine laten eindigen op een datum of na een aantal uitvoeringen.

Casama belooft niet dat elk type gebeurtenis van Grok Bot één-op-één overeenkomt. Controleer ze stuk voor stuk aan de hand van de triggerlijst in [Routines en triggers](/guide/routines). De galerij heeft routine-[ideeën](https://gallery.casama.ai/#routine), zoals een ochtendplanning of weekoverzicht.

## Sjablonen worden de galerij

Grok Bot deelt een Bot als link die iemand anders als kopie toevoegt. Casama doet hetzelfde met **Botprofiel**, dan **Geavanceerd**, dan **Delen als sjabloon**: sla een bestand op of kopieer een link, 30 dagen geldig. Ontvangers zien wat erbij zit en importeren het dan. Sleutels en logins komen nooit mee met een sjabloon.

Wil je liever beginnen met een kant-en-klare bot, routine, skill of app, blader dan door de [galerij](https://gallery.casama.ai). De passende items voor de sjablonen van Grok Bot staan op [Sjablonen van Grok Bot en de Casama-equivalenten](https://casama.ai/compare/grok-bot-templates).

## Team-Bots in Slack of Teams worden chatapps

In Casama koppelt een chatapp één bot aan één berichtendienst: Telegram, e-mail, sms, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams of Discord.

1. Open de bot, dan **Botprofiel**, **Geavanceerd**, **Chatapps**, **Een chatapp koppelen**.
2. Kies Slack of Microsoft Teams en plak de inloggegevens van je Slack-app of Azure-bot. De chatapp toont een webhookadres dat je terugplakt in de tool.
3. Voeg onder **Toegestane afzenders** de mensen toe die met de bot mogen praten. Tot je dat doet, antwoordt hij niemand.

Je maakt de Slack- of Teams-app zelf, want Casama installeert er geen voor je. Elke thread wordt één gesprek dat mensen in de werkruimte ook in de Casama-app zien. Wil je dat meerdere mensen binnen Casama een bot delen, nodig ze dan uit voor een [werkruimte](/guide/workspaces): standaard kan iedereen daar met een bot chatten, en je kunt een bot privé maken voor gekozen mensen. De rollen zijn Eigenaar, Beheerder en Lid. Je kunt ook meerdere bots in één [groepschat](/guide/group-chats) zetten.

## Opgenomen workflows worden aanleren

Grok Bot kan een workflow leren van één opname. Casama kan dat ook, op een bot met een bureaubladcomputer:

1. Open de computer van de bot, dan **Liveweergave openen**, dan **Overnemen**.
2. Open **Meer**, dan **Een taak aanleren**, en doe de taak één keer. Markeer alles wat gevoelig is als geheim.
3. Tik op **Stoppen**. De bot maakt van je stappen een concept voor een skill en jij bekijkt, bewaart en probeert die.

Je kunt de stappen ook opslaan als stappenreeks die zonder het model draait. Zie [Aanleren door voor te doen](/guide/teach).

## Het e-mailadres van een Bot wordt het e-mailadres van een bot

Grok Bot geeft elk account één adres dat al zijn Bots delen. Casama geeft elke bot een eigen adres: open de bot, dan **Botprofiel** → **E-mailadres**, en kies een naam. Mail van jou is een chatbericht dat de bot beantwoordt; mail van onbekenden wordt bewaard maar start niets. Adressen met een plusteken (`ada+shop@`) geven elke klus een eigen baan, en routines kunnen ze in de gaten houden. Zie [Het e-mailadres van een bot](/guide/bot-email).

## Wat anders is

- **Modellen.** Op Casama Cloud kiest Casama het model. Op een zelf gehoste server kies je het zelf, per bot.
- **Hosting.** Grok Bot draait alleen in de cloud van xAI. Casama draait op Casama Cloud, of op je eigen computer of server (gratis voor persoonlijk gebruik; een betaalde licentie voor zakelijk gebruik).
- **Uitgaven.** Casama toont wat elk antwoord kostte, en een uitvoering stopt als hij zijn budget bereikt.
- **Volwassenheid.** Casama is nieuw en heeft een kleinere community dan Grok Bot.

## Volgende stap

- Prijzen naast elkaar: [Prijzen van Grok Bot](https://casama.ai/compare/grok-bot-pricing) en [Is Grok Bot gratis?](https://casama.ai/compare/is-grok-bot-free)
- De volledige vergelijking: [Casama vs Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
