# Limieten

Elke standaardlimiet, time-out, elk budget en elke bovengrens in Casama, wat er gebeurt als een uitvoering of gesprek er tegenaan loopt en of je het kunt aanpassen. Voor wat er gebeurt als een uitvoering op de achtergrond of in een chat bij een limiet eindigt, zie [Als een uitvoering een limiet bereikt](/guide/usage#when-a-run-hits-a-limit); voor live gesprekken, zie [Als een live gesprek door een limiet eindigt](#when-a-live-call-ends-for-a-limit).

## Uitvoeringen, tussentijdse berichten en budgetten

| Limiet | Standaard | Bij bereiken | Kun je het aanpassen? | Details |
| --- | --- | --- | --- | --- |
| Stappen per uitvoering | Per abonnement: Gratis 40, Plus 60, Pro 100, Max 150; 100 bij zelf hosten | De bot zegt hoe ver hij kwam en de uitvoering eindigt met `max_steps_exceeded`; tik op **Doorgaan** om verder te gaan | Met je abonnement | [Gebruik](/guide/usage#other-limits-on-every-run) |
| Stappen per tussentijds bericht (briefings en blikken) | 8 (plus 8.000 tekens per app-uitlezing) | Het tussentijdse bericht eindigt met `max_steps_exceeded`; lange app-resultaten worden ingekort | Nee (vast) | [Routines](/guide/routines#check-ins) |
| Tijd per uitvoering | 30 minuten | De uitvoering eindigt met `wall_time_exceeded` | Nee (vast) | [Gebruik](/guide/usage#other-limits-on-every-run) |
| Budget per uitvoering van een bot | $1 | De uitvoering eindigt met `budget_exceeded` | Ja (CLI, API, of een bot die bots beheert) | [Gebruik](/guide/usage#bot-budgets) |
| Dagbudget van een bot | $10 (UTC-dag) | Actieve uitvoeringen stoppen en nieuwe uitvoeringen worden geweigerd (`daily_budget_exceeded`) tot middernacht UTC | Ja (CLI, API, of een bot die bots beheert) | [Gebruik](/guide/usage#bot-budgets) |
| Betaalde app-aanroepen per uitvoering (Composio-account van de server) | 40 aanroepen | Verdere aanroepen stoppen en de bot vraagt het eerst voordat hij doorgaat; je volgende bericht krijgt weer een nieuwe ruimte. Bulkwerk gebruikt batchtools | Nee (vast) | [Koppelingen](/guide/connections#composio-and-pipedream) |
| Budget en tijd van een subagent | 20% van het resterende budget van de bovenliggende bot (min. $0,01); standaard 10 min (tot 1 uur) | De subagent stopt en geeft zijn status terug aan de bovenliggende bot | De bovenliggende bot kan om minder budget vragen of een tijd instellen tot 1 uur | [Bots die samenwerken](/guide/bots-together#subagents) |
| Parallelle subagents | Tot 5 tegelijk (die samen 40% van het resterende budget delen) | De bot wacht op de batch voordat hij er meer start | Nee (vast) | [Bots die samenwerken](/guide/bots-together#subagents) |
| Delegatiediepte van bot naar bot | 3 niveaus diep | Diepere delegaties of lussen terug naar een bot die al in de keten zit, worden geweigerd | Nee (vast) | [Bots die samenwerken](/guide/bots-together#hand-a-task-to-another-bot) |
| Lusbeveiliging | De 3e identieke stap die iets wijzigt, op rij, wordt geblokkeerd; 5 mislukte stappen op rij beëindigen de uitvoering | De uitvoering stopt met `stuck_looping`, zegt wat er gelukt is en biedt Doorgaan aan | Nee (vast) | [Autonomie](/guide/autonomy#the-loop-guard) |
| Wachten op goedkeuring of overname van het scherm | 24 uur | Het verzoek verloopt en geldt als geweigerd of genegeerd | Nee (vast) | [Autonomie](/guide/autonomy#approvals) |
| Gekoppelde AI-app (`ask_bot`) en externe A2A-agent wachten | 10 minuten | De aanroeper krijgt `waiting_approval` of een time-outstatus | Nee (vast) | [MCP](/guide/mcp), [Bots die samenwerken](/guide/bots-together) |
| Gelijktijdige uitvoeringen per werkruimte | 5 actieve uitvoeringen (20 per worker) | Extra uitvoeringen wachten in de wachtrij tot er een plek vrijkomt | Zelf gehost: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Configuratie](/self-hosting/configuration#models-and-ai-gateway) |

## Tools, coding agents en computers

| Limiet | Standaard | Bij bereiken | Kun je het aanpassen? | Details |
| --- | --- | --- | --- | --- |
| Time-out voor shell-commando’s | 10 minuten (de bot kan tot 1 uur aanvragen) | Het commando wordt gestopt en geeft een time-outfout terug aan de uitvoering | De bot kan tot 3.600 s per commando meegeven | [Computers](/guide/computers#limits) |
| Time-out voor browseracties | 90 seconden | De stap mislukt met een browserfout | Nee (vast) | [Computers](/guide/computers#the-browser-and-sign-ins) |
| Wachttijd op de browservergrendeling tussen chats | 90 seconden | De tweede chat of bot gaat door zonder de browser of zegt dat hij wacht | Nee (vast) | [Computers](/guide/computers#the-browser-and-sign-ins) |
| Time-out voor bureaubladacties | 60 seconden | De stap mislukt met een bureaubladfout | Nee (vast) | [Computers](/guide/computers#limits) |
| Uitvoering van een coding agent | 30 min op een computer; 60 min in de cloud | Het agentproces of de cloudtaak wordt gestopt | Een bot of eigen agent kan 1–120 min instellen | [Coding agents](/guide/coding-agents#options-the-bot-can-set) |
| Hulpcommando’s van codetools (installeren, git diff) | 2 minuten | De hulpstap mislukt met een time-outfout | Nee (vast) | [Coding agents](/guide/coding-agents#limits) |
| Slaapstand van de computer bij inactiviteit | 5 minuten zonder gebruik | De thuismap wordt opgeslagen en de computer stopt | Ja, per computer: 5, 15, 30 of 60 min | [Computers](/guide/computers#sleep-and-wake) |
| Automatisch pauzeren van de liveweergave | 5 minuten zonder invoer of werk van de bot | Vraagt **Nog aan het kijken?** en pauzeert dan de stream zodat de computer kan slapen | Nee (vast) | [Computers](/guide/computers#live-view) |
| Besturing teruggeven in de liveweergave | 15 minuten zonder invoer | De besturing gaat automatisch terug naar de bot | Nee (vast) | [Computers](/guide/computers#take-control-and-hand-back) |
| Opnieuw verbinden van de liveweergave | ~45 seconden | Valt terug op schermafbeeldingen met **Opnieuw proberen** | Nee (vast) | [Computers](/guide/computers#live-view) |
| Herstelpunten | Automatische punten met 10 min ertussen; de laatste 20 of 7 dagen blijven bewaard | Bij snel achter elkaar verwijderen worden extra automatische punten overgeslagen; de oudste punten worden verwijderd | Een bot of een persoon kan altijd een handmatig herstelpunt opslaan | [Computers](/guide/computers#restore-points) |
| Zip met alle bestanden downloaden | 1 GB (`~/workspace`) | Grotere mappen kunnen niet in één download worden gezipt | Nee (vast) | [Computers](/guide/computers#manage-a-computer) |
| Time-out voor commando’s en vragen van de lokale companion | 10 minuten wachten op je antwoord | De vraag verloopt en geldt als geweigerd | Nee (vast) | [Je eigen computer](/guide/companion) |

## Spraak, live gesprekken en belsignalen van bots

Eigenaren van zelf gehoste servers kunnen de limieten voor gesprekken en belsignalen aanpassen in **Beheerconsole → Diensten → Gesprekslimieten** (of `GET`/`PUT /v1/admin/call-limits`).

| Limiet | Standaard | Bij bereiken | Kun je het aanpassen? | Details |
| --- | --- | --- | --- | --- |
| Ophangen bij stilte | 60 seconden zonder spraak | De app hangt op (gepauzeerd terwijl een taak loopt of het gesprek wordt vastgehouden) | Beheerconsole: `silence_seconds` (20–900 s) | [Spraak](/guide/voice#the-call-screen) |
| Langste live gesprek | 60 minuten | De bot waarschuwt voor het einde, neemt afscheid en het gesprek wordt gesloten | Beheerconsole: `max_call_minutes` (5–240 min) | [Spraak](/guide/voice#the-call-screen) |
| Waarschuwing vóór de limiet | ~60 seconden voor de duurlimiet of bestedingslimiet | De bot waarschuwt in één korte zin voordat hij afrondt | Beheerconsole: `warning_seconds` (15–300 s, maximaal de helft van de gespreksduur) | [Spraak](/guide/voice#the-call-screen) |
| Opschonen van verlaten gesprekken | 60 seconden zonder hartslagsignaal van de app | De server beëindigt het gesprek en rekent de facturering af (`heartbeat_seconds` 15 s, 5–60 s) | Beheerconsole: `abandoned_seconds` (60–900 s) | [Spraak](/guide/voice#the-call-screen) |
| Gelijktijdige betaalde live gesprekken per werkruimte | 3 open gesprekken | Een nieuw gesprek wordt geweigerd met `429 too_many_calls` | Nee (vast) | [Spraak](/guide/voice) |
| Reserve bij het starten van een live gesprek (Casama Cloud) | Minstens 2 minuten aan credits | Het gesprek wordt geweigerd (`out_of_credits`) voordat het verbindt | Voeg credits toe of upgrade je abonnement | [Spraak](/guide/voice) |
| Time-out voor het bellen van een bot | 45 seconden | Stopt met bellen en stuurt een melding over een gemist gesprek | Nee (vast) | [Spraak](/guide/voice#when-a-bot-calls-you) |
| Daglimiet voor belsignalen van bots | 3 belsignalen per dag voor alle bots samen | Stopt met bellen, stuurt een melding en vertelt de bot waarom. Belsignalen die geen enkel apparaat bereikten, tellen niet mee | Beheerconsole: `ring_daily_cap` (0–20; `0` zet belsignalen uit) | [Spraak](/guide/voice#when-a-bot-calls-you) |
| Wachttijd tussen belsignalen per bot | 30 minuten tussen belsignalen | Dezelfde bot wacht voordat hij opnieuw belt; stuurt in plaats daarvan een melding. Belsignalen die geen enkel apparaat bereikten, tellen niet mee | Beheerconsole: `ring_cooldown_minutes` (0–1440 min) | [Spraak](/guide/voice#when-a-bot-calls-you) |
| Overdracht van tools tijdens spraak | ~12 seconden | Langere tools gaan door in de chat en de bot zegt het als ze klaar zijn | Nee (vast) | [Spraak](/guide/voice#the-call-screen) |
| Gesprekscontext en persoonlijkheid | De eerste 1.500 tekens van de instructies; tot 20 eerdere beurten (~600 tokens); een live voortschrijdend venster van ~5 min | De oudste live beurten worden ingekort (8.000 → 3.000 tokens); alles blijft bewaard in de chat | Zelf gehost: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Spraak](/guide/voice#the-call-screen), [Configuratie](/self-hosting/configuration#advanced-settings) |
| Voorgelezen fragment | 4.000 tekens | Langere antwoorden worden voorgelezen tot aan de limiet | Nee (vast) | [Spraak](/guide/voice) |

## Als een live gesprek door een limiet eindigt

Anders dan chat- en routine-uitvoeringen (die meteen eindigen met een foutcode, zie [Als een uitvoering een limiet bereikt](/guide/usage#when-a-run-hits-a-limit)) probeert een live gesprek netjes af te ronden, zodat je niet midden in een zin wordt afgebroken.

### Voordat een gesprek begint

Op Casama Cloud (of een server die facturering en quota afdwingt) controleert het starten van een gesprek eerst of er ruimte is voordat de sessie opent. Is een limiet al bereikt, dan start het gesprek niet:

- **Geen credits meer** (`out_of_credits`): de werkruimte heeft minder dan 2 minuten gespreksreserve over; de app opent het scherm voor credits of het abonnement.
- **Daglimiet van het abonnement** (`cloud_daily_cap`): de Casama Cloud-werkruimte heeft de daglimiet voor model- en spraakuitgaven bereikt (reset om middernacht UTC).
- **Maandquotum van de werkruimte** (`quota_exceeded`): een zelf gehoste werkruimte heeft de maandelijkse bestedingslimiet bereikt.
- **Dagbudget van de bot** (`daily_budget_exceeded`): de bot heeft zijn dagbudget voor de UTC-dag bereikt.
- **Te veel open gesprekken** (`too_many_calls`): er zijn al 3 betaalde gesprekken actief in de werkruimte.

### Tijdens het gesprek

Bij doorgeschakelde gesprekken (Casama Cloud, of zelf gehost met `LIVE_CALL_RELAY=on`) controleert de server elke 20 seconden de resterende tijd en ruimte:

1. **Waarschuwing (~60 seconden over):** de bot krijgt een seintje om je in één korte zin te laten weten dat het gesprek zijn limiet bijna bereikt.
2. **Afscheid en netjes afsluiten:** als de limiet is bereikt (of er nog minder dan 20 seconden ruimte over is), neemt de bot in 1–2 korte zinnen afscheid, legt uit waarom en zegt dat alles wat al is gestart in de chat doorgaat. Zodra het afspelen klaar is (maximaal 30 seconden), sluit de server het gesprek netjes (de app verbindt niet automatisch opnieuw), rekent het gebruik af en plaatst de samenvattingskaart van het gesprek in de chat.

| Reden van beëindiging (`end_reason`) | Waarom het gesprek eindigde |
| --- | --- |
| `max_length` | De limiet voor het langste gesprek is bereikt (standaard 60 minuten) |
| `credits` | De werkruimte heeft geen credits meer |
| `daily_cap` | Het Casama Cloud-abonnement heeft de daglimiet voor uitgaven bereikt (reset om middernacht UTC) |
| `quota` | De werkruimte heeft het maandelijkse bestedingsquotum bereikt |
| `bot_budget` | De bot heeft zijn dagbudget bereikt (reset om middernacht UTC) |
| `silent` | Ophangen bij stilte (60 s zonder spraak of lopende taken) of opschonen van een verlaten gesprek (60 s zonder hartslagsignalen van de app) |
| `hung_up` | Jij (of een ander gesprek dat dit verving) hebt het gesprek beëindigd |

Bij gesprekken die rechtstreeks met Gemini zijn verbonden met je eigen Google AI-sleutel (`LIVE_CALL_RELAY=off`) zit de server niet in het audiopad, dus de app dwingt zelf het ophangen bij stilte en het afronden van het langste gesprek af, en de opschoonactie van de server voor verlaten gesprekken vangt apps op die zijn weggevallen.

## Meldingen, werkruimtes en Casama Cloud-abonnementen

| Limiet | Standaard | Bij bereiken | Kun je het aanpassen? | Details |
| --- | --- | --- | --- | --- |
| Proactieve pushberichten zonder haast | 5 per bot per dag (in je tijdzone; briefing niet meegeteld) | Extra pushberichten met normale urgentie wachten in je Inbox tot de volgende ochtendbriefing | Nee (dringende pushberichten en antwoorden tellen niet mee) | [Aandacht](/guide/attention#attention-rules-when-youre-busy) |
| Stille uren | 22:00 tot 07:00 | Pushberichten zonder haast en geplande tussentijdse berichten wachten tot de stille uren voorbij zijn | Ja, in Instellingen of per bot | [Aandacht](/guide/attention#set-quiet-hours) |
| Aandeel van tussentijdse berichten in de daglimiet (Casama Cloud) | 40% voor alle tussentijdse berichten samen | Tussentijdse berichten stoppen voor de rest van de dag, zodat je eigen chats ruimte houden | Nee (vast) | [Routines](/guide/routines#check-ins) |
| Uitnodigingscodes en -links voor werkruimtes | Code: 48 uur; uitnodiging per e-mail: 7 dagen; eigen link: 1, 7, 30 dagen of nooit (1, 5, 25 of onbeperkt gebruik) | Verlopen uitnodigingen worden geweigerd; bij 10 foute pogingen in 10 minuten worden uitnodigingen vergrendeld | Beheerders kiezen de geldigheid en het aantal keer gebruik bij eigen links | [Werkruimtes](/guide/workspaces#invite-people) |
| Casama Cloud-werkruimtes per persoon | Maximaal 5 werkruimtes als eigenaar | Nog een werkruimte aanmaken wordt geblokkeerd | Nee (vast) | [Gebruik](/guide/usage#plans) |
| Beloningen voor het uitnodigen van een vriend | Tot 20 beloonde vrienden ($2 aan credits elk); de code moet binnen 7 dagen na aanmelding worden ingevoerd | Extra uitnodigingen leveren geen credits op | Nee (vast) | [Gebruik](/guide/usage#invite-friends) |
| Quota van zelf gehoste werkruimtes | Onbeperkt tenzij ingesteld | Blokkeert nieuwe bots of uitvoeringen na de maandelijkse bestedingslimiet (`quota_exceeded`) | Beheerconsole → **Werkruimtes** → **Quota bewerken** | [Gebruik](/guide/usage#workspace-quotas) |
| E-mailadressen van bots | Gratis 1, Plus 2, Pro 5, Max 15 per werkruimte; aanvragen per jaar: dat aantal plus 3 | Nog een aanvragen wordt geblokkeerd | Upgrade, of geef er een vrij | [Het e-mailadres van een bot](/guide/bot-email) |
| Verstuurde e-mail van bots | Gratis 20, Plus 50, Pro 150, Max 300 per dag; naar nieuwe mensen niets bij Gratis, daarna 10, 30, 100 | Verzenden stopt voor de rest van de dag. Verzonden e-mail verwijderen zet de teller niet terug | Nee (vast) | [Het e-mailadres van een bot](/guide/bot-email#writing-to-new-people) |
| Mailboxgrootte van een bot | Gratis 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB per adres, waarbij het origineel van elke e-mail en de bijlagen meetellen | Bij 90% krijg je een bericht; als de mailbox vol is, wordt nieuwe e-mail geweigerd met “mailbox vol” | Verwijder oude e-mail, of upgrade | [Het e-mailadres van een bot](/guide/bot-email#limits) |
| E-mail van onbekenden bewaard | 30 dagen | Wordt automatisch verwijderd | Nee (vast) | [Het e-mailadres van een bot](/guide/bot-email) |
| Het origineel van een e-mail (`.eml`) | 30 dagen | Wordt automatisch verwijderd; de tekst en de bijlagen blijven | Nee (vast) | [Het e-mailadres van een bot](/guide/bot-email#storage-and-deleting-mail) |

### Bovengrenzen van Casama Cloud-abonnementen

| Abonnement | Bots | Computers (tegelijk actief) | Computeruren / maand | Daglimiet voor model en spraak | Mensen | Opslag in de Bibliotheek | Casama Link-servers |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratis** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Onbeperkt | 5 (2) | 100 | $10 | 3 (+ betaalde extra’s) | 50 GB | 3 |
| **Max** | Onbeperkt | 10 (2) | 300 | $25 | 10 (+ betaalde extra’s) | 200 GB | 10 |

Zie [Casama Cloud-abonnementen en credits](/guide/usage#casama-cloud-plans-and-credits) voor de volledige abonnementsregels, de ruimte tijdens de gratis proefperiode en de bovengrenzen voor tussentijdse berichten.

## Gerelateerd

- [Gebruik, budgetten en abonnementen](/guide/usage)
- [Spraak en gesprekken](/guide/voice)
- [Computers](/guide/computers)
- [Coding agents](/guide/coding-agents)
- [Routines en triggers](/guide/routines)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Configuratie bij zelf hosten](/self-hosting/configuration)
