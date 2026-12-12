---
description: "Casama op Wear OS: beantwoord je bots, stel ze vragen met je stem en zie wie er aan het werk is, vanaf een Pixel Watch of Galaxy Watch. Werkt met Wear OS 3 of nieuwer."
---

# Casama op Wear OS

Met de horlogeapp beantwoord je je bots, stel je ze met je stem iets en zie je wie er aan het werk is, allemaal vanaf je pols. De app logt zichzelf in, blijft werken als je telefoon buiten bereik is en laat alles wat lang is aan de telefoon over.

Je hebt Wear OS 3 of nieuwer nodig (een horloge uit 2021 of later, zoals een Pixel Watch of een Galaxy Watch). Voor Apple Watch, zie [Casama op Apple Watch](./apple-watch).

## Wat je kunt doen

| Scherm | Wat het doet |
|---|---|
| **Nu** | Het eerste scherm. Eerst **Wacht op jou**, dan elke bot die aan het werk is met de stap waarmee de bot bezig is en een klok, en dan wat hierna draait. Wacht er niets: **Alles rustig**. |
| **Wacht op jou** | Beantwoord een verzoek met **Toestaan** of **Weigeren**, of een suggestie met **Doen** of **Niet nu**. |
| **Vraag** | Opent het luisteren. Zeg één ding en de bot antwoordt. |
| **Bots** | Maximaal acht bots en hoe het ermee staat. Tik op een bot om de laatste chat te zien. |
| **Hierna** | Routines in de volgorde waarin ze draaien, elk met **Nu uitvoeren**. |
| **Briefing** | De briefing van vanochtend, met **Voorlezen**. |
| **Instellingen** | Wie er is ingelogd, de bot die **Vraag** gebruikt en de privacyschakelaars hieronder. |

Een antwoord verschijnt als gewone tekst, tot ongeveer een of twee schermen. Een langer antwoord eindigt met “Gaat verder op telefoon”. Een kaart, een pagina, een bestand of een afbeelding verschijnt als één regel met **Open op telefoon**. Veeg naar rechts om een scherm te sluiten.

**Open op telefoon** opent dat scherm in Casama op je telefoon. Staat Casama daar niet open, dan komt er een melding op de telefoon; tik erop om naar dezelfde plek te gaan.

## Inloggen

**Vanaf je telefoon.** Open Casama op het horloge terwijl je op de telefoon bent ingelogd bij Casama. De telefoon logt het horloge voor je in en beide laten dat weten. Draait de app niet op de telefoon, dan zegt het horloge “Open Casama op je telefoon om af te ronden”; open de app binnen vijftien minuten of tik op het horloge op **Opnieuw proberen**. Als de [appvergrendeling](./privacy) aanstaat, vraagt de telefoon eerst toestemming voordat die het horloge inlogt.

Een nieuw horloge vraagt het zelf aan de telefoon. Een horloge dat was uitgelogd doet dat niet: tik op het horloge op **Inloggen** als je het weer wilt gebruiken.

**Met een code.** Kies op het horloge **Inloggen met een code**. Het horloge toont een code die tien minuten geldig is. Open Casama op je telefoon of computer, ga naar **Instellingen → Horloge → Een horloge inloggen met een code**, typ de code in, controleer welk horloge het vraagt en tik op **Inloggen**. Dit werkt met Casama Cloud. Een [zelf gehoste](/self-hosting/) server logt een horloge in via de telefoon.

Het horloge bewaart nooit je wachtwoord. Het maakt een eigen sleutel, bewaart die versleuteld op het horloge en alleen de vingerafdruk van de sleutel verlaat het horloge.

## Een verzoek beantwoorden

Heeft een bot je akkoord nodig, dan toont het horloge een eigen melding met **Toestaan** en **Weigeren**. De server bepaalt wat een horloge mag toestaan:

| Het verzoek | Op het horloge |
|---|---|
| Laag risico | **Toestaan** met één tik, of **Weigeren** |
| Gemiddeld risico | **Ingedrukt houden om toe te staan**, nadat het horloge laat zien wat er wordt verstuurd of gewijzigd, of **Weigeren** |
| Hoog risico, of een betaling | **Bekijken op telefoon**, of **Weigeren** |
| Een overname, een wachtwoord, een vraag van een gekoppelde app, een nieuwe skill | **Open op telefoon** |

**Altijd toestaan** staat niet op het horloge: dat verandert hoe een bot zich voortaan gedraagt, en dat doe je op de telefoon. **Weigeren** werkt altijd. Een verzoek dat al is beantwoord, zegt “Al beantwoord”. Met TalkBack wordt **Ingedrukt houden om toe te staan** een tik met een vraag om te bevestigen.

Met **Doen** bij een suggestie start je die. Kan die niet starten, dan blijft de suggestie staan: zijn je credits op, dan zegt het horloge “Geen credits meer”, en om een andere reden biedt het **Open op telefoon** aan, waar Casama zegt wat er aan de hand is.

Kies hoeveel een horloge mag toestaan onder **Instellingen → Horloge → Toestaan vanaf het horloge**: **Laag en gemiddeld risico** (de standaard), **Alleen laag risico** of **Nooit**.

Zodra de horlogeapp eigen meldingen heeft, zegt Casama tegen het systeem dat de kopie van de telefoon niet op het horloge getoond hoeft te worden, zodat je een verzoek één keer ziet. Zet je meldingen voor Casama op het horloge uit, dan verschijnen de kopieën van de telefoon weer op het horloge.

Het horloge is ingelogd bij één werkruimte: die je telefoon had geselecteerd. Een verzoek, suggestie of antwoord uit een andere werkruimte van jou verschijnt nog wel op het horloge, met **Open op telefoon** en geen andere knoppen: beantwoord het op de telefoon.

Wachten er meer dingen dan het horloge kan tonen (een nieuwe skill, een vraag van een gekoppelde app), dan zegt de lijst **Wacht op jou** hoeveel er nog meer op je telefoon staan.

## Vragen met je stem

Tik op **Vraag** en praat. Het horloge stopt met luisteren na een moment stilte, of als je tikt. Wat het hoorde, staat even in beeld met **Ongedaan maken** en verdwijnt dan. Je eigen startverzoeken staan onder de microfoon en **Typ in plaats daarvan** opent de spraak- en toetsenbordinvoer van het horloge.

Elke vraag start een nieuwe chat, net als een snelle vraag op de telefoon. **Antwoord**, in een melding of bij het antwoord van een bot, zet die chat voort. Is het horloge offline, dan wordt de vraag of het antwoord bewaard en verstuurd zodra het weer online is, en het scherm zegt dat. Is er niets gehoord, dan staat er “Niet verstaan” en wordt er niets verstuurd. Een bewaarde vraag die de server niet aanneemt, wordt verwijderd en het horloge zegt welke.

Dicteren en **Voorlezen** gebruiken dezelfde spraakdienst als de telefoon en kosten hetzelfde. **Praten**, een live spraakgesprek, start nog op de telefoon: een gesprek op je pols is nog niet gebouwd.

## Tegels en complicaties

**Tegels.** Veeg vanaf de wijzerplaat naar links en tik op **+** om er een toe te voegen:

| Tegel | Toont | Knop |
|---|---|---|
| **Wacht op jou** | Het aantal en het eerste verzoek | **Toestaan** bij laag risico, **Open op telefoon** voor wat alleen de telefoon kan beantwoorden, anders **Bekijken** |
| **Vraag** | Het gezicht van een bot en twee startverzoeken | **Spreek** |
| **Hierna** | De volgende routine en die daarna | **Nu uitvoeren** |
| **Bot** | Eén bot, hoe het ermee staat en de laatste regel | **Vraag** |

**Complicaties.** Houd de wijzerplaat ingedrukt om er een toe te voegen:

- **Wacht op jou**: het aantal (korte tekst) of het eerste verzoek (lange tekst).
- **Credits**: hoeveel je van deze periode hebt gebruikt.
- **Vraag**: het gezicht van een bot; tik om de bot iets te vragen.

**Instellingen → Horloge** in Casama op je telefoon laat zien hoe je ze toevoegt.

Een bot die je vanaf het horloge hebt gestart, staat ook op de wijzerplaat zolang de bot bezig is en verdwijnt als die klaar is. Op Wear OS 7 is dit een Live-update.

Tegels en complicaties worden ververst op een timer en telkens als de horlogeapp draait. Een tegel die niet kon verversen, zegt hoe oud de gegevens zijn. Wear-widgets zijn nog niet gebouwd; tegels werken op elk ondersteund horloge. De server pusht nog geen verversingen naar een tegel of complicatie.

## Privacy

- Met je pols omlaag blijven aantallen, botnamen en klokken zichtbaar en worden je woorden verborgen. Dit is **Details verbergen als mijn pols omlaag is** in de **Instellingen** van het horloge, standaard aan.
- **Details tonen op het horloge** in Casama op je telefoon (**Instellingen → Horloge**) zet uit wat bots hebben geschreven op elk horloge: het horloge toont dan alleen aantallen en botnamen. De optie staat uit zolang de appvergrendeling aanstaat, totdat je hem aanzet.
- **Antwoordtekst verbergen** (Instellingen → Meldingen) verbergt de antwoordtekst op het horloge, net als op de telefoon.
- Van een opname blijft niets op het horloge bewaard. Het bewaart de laatste samenvatting en de laatste chat die het toonde, en wist beide als je het uitlogt.

## Een horloge verwijderen

Open in Casama op je telefoon **Instellingen → Horloge**, zoek het horloge onder **Ingelogde horloges** en tik op **Verwijderen**. Het horloge wordt meteen uitgelogd. Je kunt ook op het horloge op **Uitloggen op dit horloge** tikken, of uitloggen bij Casama op de telefoon. De tegels en complicaties van een verwijderd horloge zeggen “Open Casama om in te loggen”. Het blijft uitgelogd totdat je op het horloge op **Inloggen** tikt.

## Zelf hosten

Een horloge praat met je eigen server, dus de server moet bereikbaar zijn vanaf het horloge. Gebruik onderweg een [Casama Link](./casama-link)-adres. Log in via de telefoon, want een horloge kan het adres van een server niet zelf achterhalen. Het adres moet beginnen met `https`, of gewoon `http` zijn op je thuisnetwerk (`localhost`, een `.local`-naam of een adres zoals `192.168.1.10`); bij elk ander adres zegt het horloge dat het je server niet kan bereiken in plaats van in te loggen. Pushmeldingen lopen via de relay van Casama Cloud, net als bij de telefoon; met privémeldingen aan bevatten ze geen woorden en haalt het horloge de rest zelf op.

## Limieten

- Het horloge is niet de hele app. Er zijn geen instellingen voor bots, geen Bibliotheek en geen facturering.
- Goedkeuringen op het horloge kunnen nog niet voor een hele werkruimte worden uitgezet. Iedereen stelt ze zelf in.
- Dit is nieuw: het is nog niet op elk horloge getest.

## Gerelateerd

- [Casama op Apple Watch](./apple-watch)
- [Widgets en bedieningselementen](./widgets)
- [Bots op het toegangsscherm](./lock-screen)
- [Meldingen en aandacht](./attention)
