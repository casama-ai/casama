---
description: "Casama op Apple Watch: beantwoord je bots, vraag ze iets met je stem en zie wie er aan het werk is. Vereist watchOS 26 en werkt ook als je iPhone niet in de buurt is."
---

# Casama op Apple Watch

Met de watch-app beantwoord je je bots, vraag je ze iets met je stem en zie je wie er aan het werk is, vanaf je pols. Hij logt zichzelf in, blijft werken als je iPhone buiten bereik is en laat alles wat lang is aan de telefoon.

Hij vereist watchOS 26 of nieuwer. Voor Wear OS-horloges, zie [Casama op Wear OS](./wear-os).

## Wat je kunt doen

| Scherm | Wat het doet |
|---|---|
| **Nu** | Het eerste scherm. Eerst **Wacht op jou**, dan elke bot die aan het werk is met zijn stap en een klok, en dan wat hierna draait. Wacht er niets: **Alles in orde**. |
| **Wacht op jou** | Beantwoord een verzoek met **Toestaan** of **Weigeren**, of een suggestie met **Doen** of **Niet nu**. |
| **Vraag** | Opent het luisteren. Zeg één ding, en de bot antwoordt. |
| **Bots** | Maximaal acht bots en hoe ver elk is. Tik op een bot om zijn laatste chat te zien. |
| **Hierna** | Routines in de volgorde waarin ze draaien, elk met **Nu uitvoeren**. |
| **Briefing** | De briefing van vanochtend, met **Voorlezen**. |
| **Instellingen** | Wie is ingelogd, de bot die **Vraag** gebruikt en de privacyschakelaars hieronder. |

Een antwoord verschijnt als platte tekst, tot ongeveer een of twee schermen. Een langer antwoord eindigt met “Gaat verder op iPhone”. Een kaart, pagina, bestand of afbeelding verschijnt als één regel met **Open op iPhone**.

**Open op iPhone** opent het in Casama op de telefoon als de app voor je geopend is. Anders komt er een melding op je telefoon die het opent als je erop tikt.

## Inloggen

**Vanaf je iPhone.** Open Casama op het horloge terwijl je op de iPhone bent ingelogd bij Casama. De telefoon logt het horloge voor je in, en beide laten dat weten. Als de iPhone-app niet draait, of er nog niemand op de telefoon is ingelogd, zegt het horloge “Open Casama op je iPhone om af te ronden” en logt het in zodra jij dat hebt gedaan. Met de [appvergrendeling](./privacy) aan vraagt de iPhone het eerst voordat hij het horloge inlogt. Als je daar nee zegt, wacht het horloge totdat je op **Opnieuw proberen** tikt.

**Met een code.** Kies op het horloge **Inloggen met een code**. Het toont een code die tien minuten geldig is. Open in Casama op je telefoon of computer **Instellingen → Horloge → Een horloge inloggen met een code**, typ hem in, controleer welk horloge erom vraagt en tik op **Inloggen**. Dit werkt met Casama Cloud. Een [zelf gehoste](/self-hosting/) server logt een horloge in via de iPhone.

Het horloge bewaart nooit je wachtwoord. Het maakt een eigen sleutel en alleen de vingerafdruk van die sleutel verlaat het horloge.

## Een verzoek beantwoorden

Als een bot je OK nodig heeft, komt er een melding op je pols met **Toestaan** en **Weigeren**. De server bepaalt wat een horloge mag toestaan:

| Het verzoek | Op het horloge |
|---|---|
| Laag risico | **Toestaan** met één tik, of **Weigeren** |
| Gemiddeld risico | **Houd ingedrukt om toe te staan**, nadat het laat zien wat er wordt verstuurd of gewijzigd, of **Weigeren** |
| Hoog risico, of een betaling | **Bekijken op iPhone**, of **Weigeren** |
| Een overname, een wachtwoord, een vraag van een gekoppelde app, een nieuwe skill | **Open op iPhone** |

**Altijd toestaan** staat niet op het horloge: het verandert hoe een bot zich vanaf dan gedraagt, en dat is iets voor de telefoon. **Weigeren** werkt altijd. Een verzoek dat al iemand heeft beantwoord, zegt “Al beantwoord”.

Het horloge is ingelogd bij één werkruimte: die waar je iPhone in zit. Een melding uit een andere werkruimte van jou bereikt je pols nog steeds, zonder knoppen: er staat dat het in een andere werkruimte is, en met **Open op iPhone** ga je ernaartoe. Wissel van werkruimte op de telefoon en het horloge volgt.

Als een antwoord vanuit een melding niet doorkomt (geen verbinding, een serverprobleem), opent het verzoek op het horloge met de reden, zodat je het opnieuw kunt proberen.

**Wacht op jou** toont wat het horloge kan beantwoorden. Als er meer wacht dan het kan tonen (een nieuwe skill, een vraag van een gekoppelde app), staat erbij hoeveel er nog op je telefoon staan.

Op een horloge met Double Tap druk je met een knijpbeweging op **Toestaan** bij een verzoek met laag risico. Met VoiceOver wordt **Houd ingedrukt om toe te staan** een tik met een bevestigingsvraag.

Toestaan kan alleen als het horloge om je pols zit en ontgrendeld is. Een horloge zonder toegangscode kan lezen en weigeren, maar niet toestaan.

Kies hoeveel een horloge mag toestaan in **Instellingen → Horloge → Toestaan vanaf het horloge**: **Laag en gemiddeld risico** (de standaard), **Alleen laag risico** of **Nooit**.

## Vragen met je stem

Tik op **Vraag** en praat. Het stopt met luisteren na een moment stilte, of als je tikt. Wat het hoorde, staat even in beeld met **Ongedaan maken** en verdwijnt dan. Je eigen startzinnen staan onder de microfoon, en **Typ in plaats daarvan** opent het toetsenbord, Scribble en dicteren van het horloge.

Elke vraag start een nieuwe chat, zoals Snelle vraag op de telefoon. Met **Antwoord** op het antwoord van een bot ga je door in die chat. Als het horloge offline is, wordt de vraag bewaard en verstuurd zodra het weer online is, en dat staat op het scherm. Als de server een bewaarde vraag na een paar pogingen niet kan aannemen, laat het horloge hem vallen en meldt dat.

Dicteren en **Voorlezen** gebruiken dezelfde spraakdienst als de telefoon en kosten hetzelfde. **Praat**, een live gesprek, start nog steeds op de telefoon: bellen vanaf je pols is nog niet gebouwd.

## Op de wijzerplaat

**Complicaties** die je aan een wijzerplaat kunt toevoegen:

| Vorm | Complicatie | Toont |
|---|---|---|
| Inline | **Casama** | “2 wachten op jou”, anders de volgende routine, anders “Alles in orde” |
| Rond | **Wacht op jou** | Het aantal |
| Rond | **Vraag** | Het gezicht van een bot; tik om hem iets te vragen |
| Rond | **Credits** | Hoeveel je van deze periode hebt gebruikt |
| Hoek | **Wacht op jou** | Het aantal |
| Rechthoekig | **Wacht op jou** | Wie wat nodig heeft, met **Toestaan** bij een verzoek met laag risico en **Bekijken** voor de rest |
| Rechthoekig | **Bot** | Eén bot, hoe ver hij is en zijn stap |
| Rechthoekig | **Hierna** | De volgende routine en een aftelling |

**Slimme stapel.** Draai aan de Digital Crown op de wijzerplaat. **Wacht op jou** komt omhoog als er iets wacht, **Bezig** terwijl een bot die jij hebt gestart aan het werk is, **Hierna** vlak voor een routine en **Briefing** nadat die is aangekomen.

**Bediening** (Bedieningscentrum, de Slimme stapel en de actieknop op Apple Watch Ultra): **Vraag Casama**, **Praat met een bot**, **Voer een routine uit**.

**Siri.** Zeg “Vraag Casama”, “Voer mijn ochtendbriefing uit in Casama” (met de naam van een routine) of “Wat wacht op mij in Casama”.

**Instellingen → Horloge** in Casama op je iPhone laat zien hoe je elk onderdeel toevoegt. Houd je wijzerplaat ingedrukt, tik op **Wijzig** en kies Casama.

Complicaties vernieuwen volgens het eigen schema van het horloge en telkens als de watch-app draait. Een complicatie die een half uur niet kon vernieuwen, toont niet langer wat hij wist alsof het nu is: een grote geeft aan hoe oud hij is (“per 9:12”) en laat zijn lopende klok en zijn knop **Toestaan** weg, en een kleine toont het Casama-logo. De server stuurt nog geen vernieuwingen naar een wijzerplaat.

## Privacy

- Met je pols omlaag blijven aantallen, botnamen en klokken staan en worden je woorden verborgen. Dit is **Details verbergen als mijn pols omlaag is** in de **Instellingen** van het horloge, standaard aan.
- Met **Details tonen op het horloge** in Casama op je iPhone (**Instellingen → Horloge**) schakel je uit wat bots op elk horloge hebben geschreven: het horloge toont dan alleen aantallen en botnamen. Het staat uit zolang de appvergrendeling aan staat, totdat je het aanzet. Als het uit staat, toont een melding die op het horloge is geopend de bot en “Wacht op je OK” zonder de woorden. De eerste blik op een melding die je iPhone doorgeeft aan het horloge wordt door het systeem getekend vanuit de kopie op de telefoon, dus verberg ook op de iPhone de voorbeelden van meldingen.
- **Antwoordtekst verbergen** (Instellingen → Meldingen) verbergt antwoordtekst op het horloge zoals op de telefoon.
- Van een opname wordt niets op het horloge bewaard. Het houdt de laatste samenvatting en de laatste chat die het toonde, en wist beide als je uitlogt.

## Een horloge verwijderen

Open in Casama op je iPhone **Instellingen → Horloge**, zoek het horloge onder **Ingelogde horloges** en tik op **Verwijderen**. Het logt meteen uit. Je kunt ook op het horloge op **Uitloggen van dit horloge** tikken, of uitloggen bij Casama op de telefoon. De complicaties van een verwijderd horloge zeggen “Open Casama om in te loggen”. Een uitgelogd horloge blijft uitgelogd totdat je erop op **Inloggen** tikt.

## Zelf hosten

Een horloge praat met je eigen server, dus de server moet bereikbaar zijn vanaf het horloge. Gebruik onderweg een [Casama Link](./casama-link)-adres. Log in via de iPhone, want een horloge kan het adres van een server niet zelf achterhalen. Het horloge vraagt om https, behalve voor een server op je thuisnetwerk (een adres zoals `192.168.1.20`, een `.local`-naam of een kale naam), die het ook via http bereikt. Pushberichten lopen via de relay van Casama Cloud, net als bij de telefoon; met privémeldingen aan bevatten ze geen woorden en haalt het horloge de rest zelf op.

## Beperkingen

- Het horloge is niet de hele app. Er zijn geen instellingen voor bots, geen Bibliotheek en geen facturering.
- Goedkeuringen op het horloge kun je nog niet voor een hele werkruimte uitzetten. Iedereen stelt dit zelf in.
- Een Apple Watch die op watchOS 10 of ouder blijft, houdt alleen de gespiegelde meldingen.
- Dit is nieuw: het is nog niet op elk horloge geprobeerd.

## Gerelateerd

- [Casama op Wear OS](./wear-os)
- [Widgets en bediening](./widgets)
- [Bots op het toegangsscherm](./lock-screen)
- [Meldingen en aandacht](./attention)
