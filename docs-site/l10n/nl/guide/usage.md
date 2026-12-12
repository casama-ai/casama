# Gebruik, budgetten en abonnementen

Casama houdt bij wat elke bot uitgeeft aan modellen, cloudcomputers en andere gemeten diensten. Gebruik deze pagina om te zien waar het geld naartoe gaat, te begrenzen wat een bot kan uitgeven en de abonnementen en credits van Casama Cloud te begrijpen. Als je zelf host, zijn er geen Cloud-abonnementen of betaalmuren: je betaalt je providers rechtstreeks en stelt je eigen limieten in.

## Gebruik en kosten bekijken

1. Open **Instellingen**. De rij **Gebruik** toont de modeluitgaven van deze maand.
2. Tik op **Gebruik**.
3. Kies een periode: **Vandaag**, **Deze week**, **Deze maand** of **Dit jaar**.

De cijfers worden opgehaald elke keer dat je **Gebruik** opent. Om ze opnieuw op te halen terwijl het open is, tik je op de verversknop bovenaan of trek je omlaag.

Op Casama Cloud staat bovenaan een creditmeter (zie [Credits](#credits)). Het scherm toont:

| Onderdeel | Wat het toont |
| --- | --- |
| **Uitgaven**, **Uitvoeringen** | Totalen voor de periode, in dollars |
| **Uitgaven per dag** | Uitgaven per dag (per maand als je **Dit jaar** kiest) |
| **Per bot** | Uitgaven per bot. **Niet aan een bot gekoppeld** omvat gebruik zonder bot. |
| **Per model** | Uitgaven per model. **Computers en overig** omvat gebruik dat niet van een model is. |
| **Per bron** | Uitgaven en uitvoeringen naar waar het werk vandaan kwam: **Chats**, **Chatapps**, **Routines**, **API en andere agents** of **Overig** (gebruik dat niet aan een uitvoering is gekoppeld) |
| **Per persoon** | Alleen voor beheerders van de werkruimte: uitgaven en uitvoeringen naar wie het werk is begonnen. **Automatisch** is werk dat niemand rechtstreeks heeft gestart. |
| **Alles gemeten** | Elke gemeten soort, zoals **AI-modellen** (invoer en uitvoer samen), **Cloudcomputertijd**, **Live weergave** en **Voorlezen** |

### Gebruik filteren

Onder de periode beperken chips elk cijfer op het scherm:

- **Alle bots**: één bot (getoond als de werkruimte er meer dan één heeft).
- **Alle modellen**: één model (getoond als er meer dan één is gebruikt).
- **Alle bronnen**: chats, chatapps, routines of de API.
- **Iedereen**: **Alleen ik** of, voor beheerders, elk lid dat werk heeft gestart.

Je kunt ook op een rij onder **Per bot**, **Per model**, **Per bron** of **Per persoon** tikken om daarop te filteren. Filters tellen op, bijvoorbeeld de routines van één bot op één model. Tik op **Wissen** om weer alles te zien. Exports en **Een bot hierover vragen** gebruiken de gefilterde cijfers en zeggen wat er is gefilterd.

Tik op **CSV exporteren** om een kopie te bewaren. Tokenaantallen en **JSON exporteren** staan onder **Geavanceerd**.

::: tip
Kosten zijn schattingen op basis van tokenaantallen en gepubliceerde prijzen. De rekening van je modelprovider heeft het laatste woord.
:::

Vanuit de CLI:

```sh
casama usage --period day    # or month (the default)
```

Het toont het totaal en de kosten en tokens van elke bot. Voor machineleesbare uitvoer zet je `--json` vóór de opdracht: `casama --json usage`.

## Zien wat elk antwoord kostte

Om te zien wat elk antwoord kost terwijl je chat, zet je **Instellingen > Gebruik tonen bij antwoorden** aan. Het staat standaard uit en wordt per apparaat opgeslagen.

Als het aan staat, staat onder het laatste bericht van elk antwoord een kleine regel, bijvoorbeeld `$0.0420 · 18.2K tokens · 32s`. Terwijl de bot bezig is, telt de regel op. Hij omvat alle hulpuitvoeringen die de bot voor dat antwoord heeft gestart. Tik op de regel om te zien:

- wat van je credits af ging en wat je eigen sleutels of ChatGPT-abonnement hebben uitgegeven;
- tokens, hoelang het antwoord duurde en hoeveel stappen de bot zette;
- elk gemeten onderdeel, zoals modelinvoer en -uitvoer per model, cloudcomputertijd en zoekopdrachten op het web.

**De uitvoering openen** vanuit dat venster toont de volledige tijdlijn van het antwoord. Iedereen die de chat kan zien, kan de kosten ervan zien. Dezelfde cijfers komen uit `GET /v1/runs/{id}/usage`.

## Een bot vragen naar je gebruik

1. Tik op het scherm **Gebruik** op **Een bot hierover vragen**.
2. Kies onder **Welke bot moet hiernaar kijken?** een bot.

Casama start een nieuwe chat met die bot en stuurt een samenvatting van de periode. De bot kan ook zelf actuele cijfers opvragen: elke bot heeft een alleen-lezentool voor gebruik die de uitgaven van de werkruimte rapporteert voor een dag, week, maand of jaar, per bot, model, dag en gemeten soort. Je kunt elke bot altijd vragen “wat hebben we deze week uitgegeven?”.

## Budgetten van bots

Elke bot heeft twee bestedingslimieten:

| Limiet | Standaard | Wat er gebeurt als hij is bereikt |
| --- | --- | --- |
| Per uitvoering | $1 | De uitvoering stopt met “Deze uitvoering heeft haar budget bereikt” |
| Per dag | $10 | De uitvoeringen van de bot stoppen en nieuwe worden geweigerd tot de volgende dag (middernacht UTC) |

Stel ze in als je een bot maakt met de CLI:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Of geef `budget` (`per_run_usd`, `daily_usd`) mee als je een bot maakt via de [API](/develop/api).

Een bot die andere bots beheert, kan budgetten instellen voor de bots die hij maakt of bewerkt, maar nooit hoger dan zijn eigen budget. Als een bot werk aan een subagent geeft, krijgt de subagent 20% van wat de bovenliggende uitvoering nog heeft (minstens één cent).

### Andere limieten bij elke uitvoering

| Limiet | Waarde |
| --- | --- |
| Stappen per uitvoering | Per abonnement: Gratis 40, Plus 60, Pro 100, Max 150; 100 bij zelf hosten (8 voor [tussentijdse berichten](/guide/routines#check-ins)) |
| Tijd per uitvoering | 30 minuten |
| Herhaalde acties | Zie [de lusbeveiliging](/guide/autonomy#the-loop-guard) |

Als een chatuitvoering zonder stappen of tijd komt te zitten, vertelt de bot je wat hij heeft gedaan en wat er nog ligt, en verschijnt onder zijn antwoord **Doorgaan**. Tik erop om een nieuwe uitvoering te starten die de taak vanaf daar oppakt.

Projecten hebben hun eigen budget en deadline. Zie [Projecten](/guide/projects). Voor alle timeouts, aanroepbeveiligingen en quota van de werkruimte op één plek, zie [Limieten](/guide/limits).

## Quota van de werkruimte

Op een zelf gehoste server kan de eigenaar van de instantie elke werkruimte begrenzen in de beheerconsole:

1. Open **Instellingen → Beheerconsole → Werkruimtes**.
2. Zoek de werkruimte en tik op **Quota bewerken**.
3. Stel **Max bots** en **Maandelijkse bestedingslimiet (USD)** in. Laat een veld leeg voor geen limiet.
4. Tik op **Opslaan**.

De maandlimiet telt de uitgaven van de werkruimte sinds het begin van de kalendermaand (UTC). Zie [Werkruimtes en teams](/guide/workspaces#the-admin-console).

## Als een uitvoering een limiet raakt

Limieten worden gecontroleerd als een uitvoering start en vóór elke modelstap. Een uitvoering die er een raakt, eindigt als mislukt met een duidelijk bericht en een vaste code (voor live gesprekken, zie [Wanneer een live gesprek eindigt door een limiet](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Code | Betekenis |
| --- | --- |
| `budget_exceeded` | De uitvoering heeft haar budget per uitvoering bereikt |
| `daily_budget_exceeded` | De bot heeft zijn daagse budget bereikt |
| `quota_exceeded` | De werkruimte heeft de maandelijkse bestedingslimiet bereikt |
| `out_of_credits` | Een Casama Cloud-werkruimte heeft geen credits meer |
| `cloud_daily_cap` | Een Casama Cloud-werkruimte heeft de [daglimiet](#daily-limit) van haar abonnement bereikt. Hij wordt om middernacht UTC gereset. |
| `computer_hours_exceeded` | Een Casama Cloud-werkruimte heeft haar computeruren voor de maand gebruikt, dus haar computer kan niet starten. De chat blijft werken op credits. |
| `plan_limit` | Een Casama Cloud-werkruimte zit boven een abonnementslimiet, zoals hoeveel computers kunnen draaien |
| `max_steps_exceeded` | De uitvoering heeft al haar stappen gebruikt |
| `wall_time_exceeded` | De uitvoering had geen tijd meer |
| `stuck_looping` | De bot bleef op dezelfde manier falen en stopte. **Verdergaan** pakt het op waar hij stopte |
| `no_model_configured` | De bot heeft geen model. Voeg een modelsleutel toe en kies een model in het **Botprofiel**. |
| `own_provider_required` | De modellen van Casama zijn nu niet beschikbaar op je abonnement. Voeg je eigen modelsleutel toe bij **Instellingen → Modellen** of upgrade je abonnement. |
| `own_provider_limit` | Je eigen modelsleutel heeft bij zijn provider de snelheidslimiet of het bestedingsplafond bereikt. Controleer je account bij die provider, of zet **Als mijn provider uitvalt, gebruik de modellen van Casama** aan bij de sleutel. |

## Casama Cloud-abonnementen en credits

Op Casama Cloud heeft elke werkruimte een abonnement. Open **Instellingen → Facturering** om het te zien.

- **Je abonnement** toont het abonnement, hoe het wordt gefactureerd (**Gefactureerd via het web**, **Gefactureerd via de App Store** of **Gefactureerd via Google Play**), wanneer het wordt verlengd of eindigt, je **Credits**-saldo en de creditmeter.
- **Abonnementen** toont wat elk abonnement omvat: een aantal bots, computeruren per maand, credits per maand en e-mailadressen voor bots.
- **Credits** (alleen betaalde abonnementen) toont de creditpakketten die je kunt kopen.
- **Extra personen** (Pro en Max, webabonnementen) stelt in voor hoeveel mensen je betaalt bovenop die van het abonnement zelf.
- De rij Gebruik toont wat bots deze maand hebben gebruikt en wat het kostte. Elke afschrijving, met de server waar hij vandaan kwam, staat onder **Geavanceerd**.

Eigenaren en beheerders kunnen abonnementen wijzigen en credits kopen. Leden zien het abonnement en het gebruik.

### Abonnementen

| Abonnement | Prijs | Credits per maand | Bots | Computers (tegelijk actief) | Computeruren per maand | Mensen | Opslag in de Bibliotheek |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratis** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | $15 per maand of $150 per jaar | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | $49 per maand of $490 per jaar | $15 | Onbeperkt | 5 (2) | 100 | 3 | 50 GB |
| **Max** | $99 per maand of $899 per jaar | $30 | Onbeperkt | 10 (2) | 300 | 10 | 200 GB |

Elk abonnement geeft bots ook [hun eigen e-mailadressen](/guide/bot-email):

| Abonnement | Adressen | E-mails per dag | E-mails naar nieuwe mensen per dag | Mailbox per adres |
| --- | --- | --- | --- | --- |
| **Gratis** | 1 | 20 | geen (antwoorden aan jou en de mensen die je toestaat) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro en Max kunnen ook per week worden betaald ($7,99, $19,99 en $39,99). Een weekabonnement heeft dezelfde limieten als het maandabonnement en krijgt elke betaalde week een kwart van de credits; het heeft geen gratis proefperiode en er worden geen extra personen op verkocht.

Elk abonnement begrenst ook wat de bots kunnen uitgeven aan de eigen modelsleutel van Casama in één dag ($0,25 bij Gratis, $5 bij Plus, $10 bij Pro en $25 bij Max). Grotere abonnementen krijgen ook grotere computers: 1 vCPU en 1 GB geheugen bij Gratis en Plus, 2 bij Pro en 4 bij Max. Abonnementen kunnen veranderen, dus **Facturering** toont altijd de huidige.

Opslag in de Bibliotheek telt wat bots in de [Bibliotheek](/guide/library) bewaren. Met [Casama Link](/guide/casama-link) koppelen Gratis en Plus één zelf gehoste server, Pro drie en Max tien, en live weergave buitenshuis komt met Plus en hoger.

**Tegelijk actief:** als je nog een computer start, gaat er een die twee minuten door niemand is gebruikt in slaap. Als ze allemaal in gebruik zijn, wordt de start geweigerd totdat er een vrij is.

**Pro-proefperiode:** Pro is 7 dagen gratis, één keer per persoon, als je nog nooit een abonnement hebt gehad. Tijdens de proefperiode krijgt de werkruimte $2 aan credits en 10 computeruren; de eerste betaling vult de maand aan tot $15.

**Eén keer per persoon** betekent één keer per e-mailinbox: accounts op dezelfde inbox (zoals `you+work@gmail.com`, of Gmail met punten) delen de $1 per maand van Gratis, de proefperiode en de beloningen voor uitnodigingen, en een account verwijderen en je opnieuw aanmelden begint ze niet opnieuw. De credits van Gratis gaan naar de eerste gratis werkruimte van het eerste account van de inbox.

Een persoon is een lid van de werkruimte. Gratis en Plus hebben er één, de eigenaar, dus iemand uitnodigen vraagt Pro of Max. Op het web kunnen Pro en Max meer mensen toevoegen voor $12 per maand per persoon ($120 per jaar). Eén persoon kan op Casama Cloud tot vijf werkruimtes bezitten.

### Credits

Credits zijn dollars: 1 credit = $1. De creditmeter bovenaan **Gebruik** en op de abonnementskaart bij **Facturering** toont je saldo (bijvoorbeeld **Credits: $7,80**), een balk van hoeveel van de credits van deze maand je hebt gebruikt en ongeveer hoeveel uitvoeringen je daarmee nog kunt doen tegen je gebruikelijke kosten. De balk wordt oranje bij 80% en rood als er niets meer over is.

**Creditgeschiedenis** bij **Instellingen → Facturering** laat zien waar het saldo vandaan kwam: de laatste credits die zijn toegevoegd of weggenomen anders dan door gebruik, zoals de maandelijkse credits, een creditpakket, een beloning voor een uitnodiging of welkomstbonus, een terugbetaling of credits die zijn verlopen. De kosten van elke chat staan bij **Gebruik**, niet hier.

Credits betalen alles wat Casama Cloud voor je draait: AI-modellen op de sleutel van Casama, cloudcomputertijd, live weergave, live gesprekken, afbeeldingen en video, voorlezen en dicteren, en apps die zijn gekoppeld via het eigen connectoraccount van Casama. Gebruik wordt elke minuut van het saldo afgetrokken. Elke uitvoering op Casama Cloud heeft credits nodig, omdat zelfs een korte uitvoering er een deel van kan gebruiken.

Credits horen bij de werkruimte, niet bij een persoon. De meeste gelden niet eeuwig:

| Credits | Geldig tot |
| --- | --- |
| De inbegrepen credits van een maand | Het einde van de volgende maand |
| Creditpakketten die zijn gekocht op het web of in de desktop-app, en beloningen | 12 maanden |
| Creditpakketten die zijn gekocht in de App Store of Google Play | Ze verlopen nooit |

Credits die het eerst aflopen, worden het eerst besteed. Alleen je oudste Gratis-werkruimte krijgt de maandelijkse credits van Gratis.

Een uitvoering die mislukt door Casama of een modelprovider kost geen modelcredits: het modelgebruik wordt kwijtgescholden, of terugbetaald als het al was afgeschreven. Computertijd wordt nog wel in rekening gebracht, omdat de computer heeft gedraaid. Uitvoeringen die bij een limiet stoppen, in een lus raken of die je zelf stopt, worden gewoon in rekening gebracht.

Als het saldo van een werkruimte na recent gebruik onder $1 zakt, krijgen de eigenaren een melding, hoogstens één keer per week.

### Daglimiet

Elk abonnement heeft ook een daglimiet voor wat Casama Cloud voor je uitgeeft in een dag: modellen op de sleutel van Casama, live gesprekken, afbeeldingen, voorlezen en apps. Computertijd telt hier niet mee; die heeft zijn eigen maandelijkse uren.

| Abonnement | Daglimiet |
| --- | --- |
| Gratis | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

De limiet stopt uitvoeringen op zichzelf, ook als er nog credits zijn. Onder de creditmeter toont **Limiet van vandaag** wat er vandaag is uitgegeven ten opzichte van de limiet (bijvoorbeeld **$0,10 van $0,25**) en wanneer hij wordt gereset. Hij wordt rood als de limiet is bereikt. De dag wordt om middernacht UTC gereset. Om erdoorheen te komen, upgrade je.

### Betaalmuren

Als een werkruimte iets opmaakt wat haar abonnement omvat, opent de betaalmuur bovenop wat je aan het doen was, met de reden (bijvoorbeeld “Je abonnement staat 3 bots toe. Upgrade om er meer toe te voegen.”) en de betaalde abonnementen naast elkaar. Sluit hem om terug te gaan naar waar je was, zoals een half ingevuld venster **Nieuwe bot**. Leden wordt gevraagd een eigenaar of beheerder te laten upgraden. Dit gebeurt als:

- Het creditsaldo nul of lager is. Nieuwe uitvoeringen worden geweigerd totdat je credits toevoegt of van abonnement wisselt.
- De werkruimte haar computeruren voor de maand heeft gebruikt en een bot zijn computer nodig heeft. Alleen de computer stopt; de chat blijft werken op credits. **Gebruik** toont de uren onder de credits.
- Het maken van nog een bot of computer, of het toevoegen van nog een lid, over de limiet van het abonnement zou gaan.
- Het werk van een bot een andere abonnementslimiet raakt, zoals de daglimiet voor de modellen van Casama.

Een betalende werkruimte die geen credits meer heeft, krijgt in plaats daarvan een venster met creditpakketten, met daaronder **Abonnementen bekijken**.

In het Gratis-abonnement toont **Facturering** ook een banner **Upgraden naar Pro** die de betaalmuur opent.

### Waar je kunt kopen

| Waar je de app gebruikt | Abonnementen | Creditpakketten |
| --- | --- | --- |
| iPhone, iPad en de app uit de Mac App Store | In-app-aankoop. In de VS ook een link naar afrekenen op het web. | In-app-aankoop |
| Android | Google Play | Google Play |
| Web, Windows, Linux en de Mac-app van het web | Afrekenen op het web | Afrekenen op het web |

Creditpakketten zijn er van $10 en $25 aan credits, voor werkruimtes met een betaald abonnement. Op het web kosten ze hun nominale waarde. In de App Store en Google Play kosten ze iets meer, omdat de stores een deel houden.

Om een abonnement te beheren of op te zeggen, tik je op **Abonnement beheren**. Casama controleert verlengingen in de App Store en Google Play automatisch opnieuw voordat een periode verloopt, dus je hoeft na een verlenging of abonnementswijziging normaal niet te herstellen; **Aankopen herstellen** blijft beschikbaar als handmatige terugvaloptie als je de app op een telefoon opnieuw hebt geïnstalleerd. Een abonnement bij een store opzeggen houdt de toegang tot het einde van de betaalde periode; een terugbetaling beëindigt het.

**Testaankopen** (zoals TestFlight of Play-licentietesters) zetten de functies van het abonnement aan met testlimieten ($3 aan credits per maand, $1 per dag, 1 computer, 5 computeruren) en gebruiken je echte gratis proefperiode niet op.

### Abonnementen wijzigen en kortingscodes

Als je al via het web betaalt en in Casama van abonnement wisselt, opent er een bevestigingsvenster voordat je kaart wordt belast. Het toont wat nu wordt afgeschreven (met belasting), het tegoed voor het ongebruikte deel van je huidige periode, de verlengingsprijs en de volgende factureringsdatum, en vraagt om je appslot als er een is ingesteld. Er wordt niets afgeschreven totdat je op **Bevestigen en betalen** tikt.

- **Nieuwe abonnees** kunnen een kortingscode rechtstreeks invoeren op de afrekenpagina op het web.
- **Wie al via het web betaalt**, kan op het bevestigingsscherm bij een abonnementswijziging op **Heb je een code?** tikken. Zo zie je het totaalbedrag met korting en de verlengingsvoorwaarden voordat je bevestigt.
- **Waar het codeveld staat:** alleen in de webapp, in direct gedownloade desktopversies en in Android-versies buiten Google Play. In de App Store- en Google Play-apps zie je nooit een veld voor een kortings- of cadeaucode; wie via een store abonneert, wijzigt het abonnement en wisselt aanbiedingscodes in bij de store zelf.

### Vrienden uitnodigen

Op Casama Cloud heeft iedereen een persoonlijke uitnodigingscode en -link onder **Instellingen → Vrienden uitnodigen**. Meldt een vriend zich aan met jouw code en rondt die persoon de eerste chat af, dan krijgen jullie allebei $2 aan gratis gebruik als credits. Je kunt beloningen verdienen voor maximaal 20 vrienden. De beloning staat onder **Verdiend gratis gebruik** op hetzelfde scherm en als regel in de **Creditgeschiedenis** onder **Instellingen → Facturering**. Tik op de verversknop bovenaan (of trek omlaag) om een nieuwe beloning te zien.

Een vriend die zich zonder jouw link heeft aangemeld, kan jouw code binnen een week na het aanmelden nog invoeren onder **Code van een vriend?**. Zelf gehoste servers tonen geen uitnodigingen.

### Gratis abonnementen van Casama

Casama geeft een werkruimte soms een betaald abonnement cadeau, voor een bepaald aantal maanden: per e-mail of met een cadeaucode (`G-XXXXX-XXXXX` of een casama.ai/g/-link). Onder **Instellingen → Facturering** staat dan **Gratis van Casama** met de einddatum. Het abonnement werkt als een betaald abonnement, met dezelfde limieten en maandelijkse credits; je hoeft niets te beheren of op te zeggen. Een gratis abonnement komt op een werkruimte waarvan je eigenaar bent: bij een e-mail de oudste, bij een code de werkruimte die je kiest.

- **Wissel een code in** in de webapp of de desktopapp die je van casama.ai downloadt: **Instellingen → Facturering → Heb je een cadeaucode?**, of open de link. De App Store- en Google Play-apps nemen geen codes aan, maar het abonnement verschijnt er wel zodra de code is ingewisseld. Een persoon kan maar één cadeaucode inwisselen, ooit.
- **In de laatste week** krijg je één herinnering, per pushmelding en e-mail, en staat op het factureringsscherm **Pro behouden** (of de naam van het abonnement) om te beginnen met betalen voordat het afloopt. Vóór die week kun je hetzelfde abonnement niet kopen; een ander abonnement wel.
- **Als het afloopt**, gaat de werkruimte terug naar het Gratis-abonnement. Credits die je al hebt gekregen, blijven staan. Koop je tijdens een gratis abonnement een abonnement, dan vervangt dat het gratis abonnement.

## Zelf hosten: geen Cloud-abonnementen

<ReelStrip :ids="['g6', 'g6b']" />

Facturering staat uit op een zelf gehoste server, tenzij je het aanzet. **Instellingen → Facturering** is verborgen en de limieten van Cloud-abonnementen gelden niet. Wat je server toestaat, komt uit de [licentie](/self-hosting/licenses): een persoonlijke licentie dekt één lid. Botbudgetten en eventuele quota die de eigenaar van de instantie instelt, blijven wel gelden.

## Limieten

- De app kan botbudgetten nog niet bewerken. Stel ze in bij het aanmaken, met de CLI of de API, of vraag een bot die bots beheert om ze te verlagen. Het budget van een bestaande bot wijzigen kan niet in de app en niet in de CLI.
- `casama usage` ondersteunt alleen `day` en `month`. Gebruik de app voor weken en jaren.
- Gebruikskosten zijn schattingen, geen facturen.
- Prijzen staan alleen in Amerikaanse dollars.

## Gerelateerd

- [Limieten](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Autonomie, goedkeuringen en actieregels](/guide/autonomy)
- [Projecten](/guide/projects)
- [Werkruimtes en teams](/guide/workspaces)
- [Configuratie voor zelf hosten](/self-hosting/configuration)

## Opgeslagen resets

Een beheerder kan je werkruimte eenmalig bijvullen. In [Opgeslagen resets](/guide/saved-resets) lees je hoe je er een gebruikt, wanneer die verloopt en wat de eigenaar van de instantie kan instellen.
