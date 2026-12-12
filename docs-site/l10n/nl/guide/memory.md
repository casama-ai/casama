# Geheugen en kennis

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Bots onthouden wat belangrijk is over jou en je werk, zodat je jezelf niet hoeft te herhalen: wat je een bot in de ene chat vertelt, kan hij in de volgende herinneren. Kennis is iets anders: dat zijn documenten die je een bot geeft, zoals bestanden, een website of een GitHub-repository, waarin hij zoekt en die hij citeert als ze relevant zijn.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Geheugen | Kennis |
| --- | --- | --- |
| Wat erin zit | Korte notities: feiten, voorkeuren, samenvattingen van eerder werk | Je documenten, opgesplitst in passages |
| Waar het vandaan komt | De bot schrijft het op terwijl jullie chatten | Jij voegt bronnen toe; Casama leest ze |
| Hoe de bot het gebruikt | De meest relevante notities zitten in elke uitvoering | De bot zoekt erin als een vraag erom vraagt en noemt de bron |
| Waar je het beheert | **Geheugen** | **Botprofiel** → **Kennis** |

## Wat bots onthouden

Elke bot heeft zijn eigen geheugen; bots lezen nooit dat van elkaar. Een herinnering is van een van deze soorten:

| Soort | Wat het is |
| --- | --- |
| **Feit** | Iets wat waar is over jou, je werk of de mensen met wie je werkt. |
| **Voorkeur** | Hoe je dingen graag gedaan wilt hebben, zoals een schrijfstijl of een opmaak. |
| **Gebeurtenis** | Een samenvatting van een eerder deel van een lang gesprek. |
| **Samenvatting** | Een samenvatting van eerder werk. |

Herinneringen worden op drie manieren geschreven:

- **Na elke uitvoering** leest het goedkope model van de bot de laatste uitwisseling en slaat tot 10 blijvende feiten en voorkeuren op. Kletspraat en eenmalige verzoeken worden overgeslagen.
- **Als je erom vraagt**, slaat de bot zelf een herinnering op (“onthoud dat ik in America/Chicago zit”). Een herinnering opslaan heeft nooit je goedkeuring nodig, ongeacht de autonomie van de bot.
- **Als een chat lang wordt**, worden oudere berichten samengevat zodra de geschiedenis van de chat ongeveer 16.000 tokens passeert (of 70% van het contextvenster van het model, als dat kleiner is), en de samenvatting wordt opgeslagen als gebeurtenis.

Een nieuwe herinnering die bijna hetzelfde zegt als een bestaande, werkt die bij in plaats van een kopie toe te voegen. Zonder embeddings worden alleen exacte duplicaten gevonden.

### Hoe bots zich dingen herinneren

Aan het begin van elke uitvoering krijgt de bot de 8 herinneringen die het meest bij je bericht passen, plus elke vastgezette herinnering. Casama vindt ze op betekenis en op overeenkomende woorden tegelijk.

Zoeken op betekenis heeft embeddings nodig. Die gebruiken de OpenAI API-sleutel van de werkruimte, of anders de gedeelde OpenRouter-sleutel van de server (zoals op Casama Cloud). Zonder een van beide zoekt het geheugen alleen op woorden. Inloggen met een ChatGPT-abonnement levert geen embeddings.

## Geheugen bekijken en bewerken

1. Open de chat van een bot, kies **Meer** (de **…**-knop) → **Botprofiel** en dan **Geheugen**.
2. Elke herinnering toont zijn soort. Typ in het zoekveld om de lijst te filteren: elk woord dat je typt moet overeenkomen, in willekeurige volgorde.
3. Open het menu van een herinnering voor:
   - **Vastzetten** of **Losmaken**: vastgezette herinneringen zitten altijd in de context van de bot.
   - **Bewerken**: wijzig de tekst. De bot gebruikt de nieuwe versie de volgende keer dat die relevant is.
   - **Verwijderen**: de herinnering is voorgoed weg.

### Zelf een herinnering toevoegen

1. Kies op het scherm **Geheugen** de optie **Herinnering toevoegen** (de **+**-knop).
2. Kies **Feit** of **Voorkeur** en schrijf het op, bijvoorbeeld “Ons boekjaar begint in april”.
3. Kies **Opslaan**.

Het wordt opgeslagen zoals elke herinnering die de bot opsloeg. Alleen mensen die de bot beheren, kunnen hier herinneringen toevoegen. Je kunt het de bot ook in de chat zeggen, of herinneringen importeren (hieronder).

Vanuit de CLI:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## Over jou

Het geheugen van een bot hoort bij één bot. **Over jou** hoort bij jou, en elke bot die je gebruikt leest het, in elke werkruimte. Open het via de kaart bovenaan **Instellingen**.

Hier stel je ook je profielfoto in: tik erop om **Een foto maken**, **Een foto kiezen** of **Foto verwijderen**. Als je met Google bent ingelogd, wordt je Google-foto de eerste keer gekopieerd en haalt **Mijn Google-foto gebruiken** hem terug. Je foto staat op je avatar en in de ledenlijst van de werkruimte.

| Veld | Waar bots het gebruiken |
| --- | --- |
| **Hoe mogen bots je noemen?** | Overal. Ingevuld vanuit je naam bij het inloggen, en eenmalig gevraagd in de welkomstchat. |
| **Voornaamwoorden** (optioneel) | Overal. |
| **Hoe ik antwoorden graag zie** | Overal, bijvoorbeeld “korte antwoorden, geen emoji”. |
| **Over mij** | Alleen waar het wordt gedeeld (zie hieronder). |
| **Wat bots hebben geleerd** | Alleen waar het wordt gedeeld (zie hieronder). |

Als een bot in een chat iets over jou leert (je werk, gezin, plekken, smaak), slaat hij het op onder Over jou in plaats van in zijn eigen geheugen, dat andere mensen die die bot gebruiken kunnen zien. De chat toont **Opgeslagen in je profiel** met **Ongedaan maken**. Feiten over het werk, zoals projecten, klanten en tools, blijven in het geheugen van de bot. Bots slaan geen gezondheid, religie, politiek, seksualiteit of geldzorgen op, tenzij je ze vraagt het te onthouden. Om te voorkomen dat bots feiten over jou opslaan, zet je **Over mij leren uit chats** uit. Je kunt zelf feiten toevoegen, bewerken, vastzetten en verwijderen, en met **Importeren uit ChatGPT of Claude** vul je ze vanuit het geheugen van een andere assistent.

**Waar het wordt gedeeld:** Over mij en geleerde feiten worden alleen gebruikt in werkruimtes waar je het enige lid bent. In een teamwerkruimte staan ze uit totdat je voor die werkruimte **Gebruik wat ik heb gedeeld in …** aanzet, en ze gaan vanzelf uit als iemand anders zich bij een van je werkruimtes voegt. Alleen jij kunt Over jou zien. Het zit in je gegevensexport en wordt samen met je account verwijderd. Zolang je bij een werkruimte hoort waarvoor versleuteling in rust aan staat, wordt Over jou versleuteld met een eigen sleutel van jou.

**Sites voor volwassenen:** standaard uit. Zet het aan in Over jou, of kies **Toestaan** als een bot erom vraagt, en je bevestigt dat je 18 of ouder bent. Bots openen dan websites voor volwassenen als je erom vraagt, en tonen wat er staat als tekst, zonder afbeeldingen. Het werkt alleen als je erom vraagt vanuit Casama op het web, de desktopapp of de directe Android-download (niet de apps uit de App Store, Google Play of Mac App Store), en alleen in een chat die niemand anders leest. Nooit iets met minderjarigen, niet-consensueel materiaal of echte privépersonen, wat de instelling ook is.

## Herinneringen importeren uit ChatGPT of Claude

Als ChatGPT of Claude je al kent, neem dat dan mee.

1. Open het scherm **Geheugen** van de bot en kies de importknop (**Herinneringen importeren uit ChatGPT of Claude**).
2. **Kopieer** de prompt naar ChatGPT of Claude, plak het antwoord daarvan onder **Het antwoord** en kies **Volgende**.
3. Casama maakt van het antwoord feiten en voorkeuren. Haal het vinkje weg bij alles wat niet klopt en kies dan **Opslaan**.

Alleen mensen die de bot beheren, kunnen herinneringen importeren. Zie [Sjablonen, delen en importeren](/guide/sharing) om hele agents te importeren.

## Waar het geheugen wordt bewaard

Standaard staat het geheugen in je Casama-database. Eigenaren en beheerders van de werkruimte kunnen het in plaats daarvan in Honcho of Supermemory bewaren, met het eigen account van de werkruimte. Het geheugenscherm, de gegevensexport en het verwijderen van je account werken in beide gevallen hetzelfde.

1. Ga naar **Instellingen** → **Werkruimte-instellingen** → **Waar het geheugen wordt bewaard**.
2. Kies **Supermemory** of **Honcho** en plak de **API-sleutel**.
3. Optioneel: voor Honcho een **Honcho-werkruimte** (laat leeg om er een te gebruiken die voor deze Casama-werkruimte is gemaakt). Voor een zelf gehoste Honcho of Supermemory het **Serveradres**.
4. Zet **Huidige herinneringen overzetten** aan om de herinneringen van elke bot mee te nemen, ook de vastgezette.
5. Kies **Opslaan**. Casama controleert de verbinding voordat het opslaat.

Om terug te gaan, open je hetzelfde venster en kies je **Ingebouwd geheugen weer gebruiken**. Herinneringen die bij de aanbieder zijn opgeslagen, blijven daar, en ingebouwde herinneringen zijn nooit verwijderd.

::: warning Verwijderen bij Honcho
Honcho kan geen enkel bericht verwijderen, dus een herinnering daar verwijderen verbergt hem in plaats van hem te wissen. Als je je account verwijdert, wordt de hele Honcho-sessie van elke bot verwijderd.
:::

## Kennis toevoegen

Geef een bot documenten om in te zoeken en hij antwoordt daarmee en noemt de bron.

1. Open **Botprofiel** → **Kennis** en kies dan **Kennis toevoegen**.
2. Kies wat je toevoegt:
   - **Bestanden**: kies **Bestanden kiezen** en selecteer pdf-, Word- (`.docx`), Markdown-, HTML-, CSV- of tekstbestanden, tot 50 tegelijk.
   - **Website**: vul het **Websiteadres** in. Casama leest tot 50 pagina’s op dezelfde site.
   - **GitHub**: plak een **GitHub-link** naar een repository. Casama leest tot 300 van de Markdown-, tekst-, HTML- en CSV-bestanden ervan.
3. Eigenaren en beheerders van de werkruimte kunnen **Delen met elke bot in de werkruimte** aanzetten.
4. Kies **Toevoegen**.

Bronnen worden binnen ongeveer een minuut gelezen. Bij elke bron staat **Wacht om gelezen te worden**, **Lezen…**, het aantal documenten en passages, of waarom hij niet gelezen kon worden. Met **Nu synchroniseren** lees je een bron opnieuw, met **Verwijderen** haal je hem weg.

Pdf’s worden pagina voor pagina gelezen, en de eigen titel van een pdf wordt gebruikt als die er is. Een gescande pdf heeft geen tekst om te lezen, dus die mislukt met “Deze pdf heeft geen tekst om te lezen, waarschijnlijk omdat het een scan is” in plaats van leeg te worden toegevoegd. Upload een versie met selecteerbare tekst.

Websitecrawls volgen de `robots.txt` van de site en melden zich als `CasamaBot`. Privérepositories gebruiken het `GITHUB_TOKEN`-geheim van de werkruimte (toegestaan voor `api.github.com`). Zie [Apps en koppelingen](/guide/connections).

### Hoe kennis actueel blijft

- Geüploade bestanden worden één keer gelezen.
- Websites, repositories en koppelingsbronnen worden elke 24 uur ververst. Via de API kun je bij het toevoegen van een bron elk interval van 1 tot 168 uur kiezen (`sync_every_hours`).
- Bij een verversing worden alleen passages die veranderd zijn opnieuw ge-embed, en een bron zonder wijzigingen wordt helemaal niet herschreven, dus vaak verversen van een site die zelden verandert kost bijna niets.
- Een bron die mislukt, wordt na 6 uur opnieuw geprobeerd. Eén onleesbaar bestand wordt gemeld zonder de rest te stoppen.

### Hoe bots kennis gebruiken

Als een vraag erom vraagt, zoekt de bot in zijn eigen bronnen en de gedeelde bronnen van de werkruimte, met dezelfde zoekactie op betekenis en woorden als bij het geheugen. De resultaten komen terug als genummerde passages met het document, de plek daarin (een kop, een pagina of rijen van een CSV) en een link, en de bot wordt gevraagd ze te citeren. In de chat noemt de zoekstap de bronnen die hij gebruikte.

Iedereen die met een bot kan chatten, deelt zijn kennis, omdat bronnen bij de bot of de werkruimte horen, niet bij een persoon. Alleen de beheerders van de bot kunnen zijn bronnen wijzigen, en alleen beheerders kunnen gedeelde bronnen wijzigen.

## Versleuteling

Met versleuteling in rust aan worden herinneringen en kennispassages versleuteld voordat ze worden opgeslagen. Zoeken werkt dan op betekenis, niet op exacte woorden in versleutelde tekst. Zie [Privacy en beveiliging](/guide/privacy).

## Beperkingen

- **Gescande pdf’s** kunnen niet worden gelezen: tekstherkenning (OCR) wordt niet ondersteund.
- **Koppelingsbronnen** (het indexeren van wat een gekoppelde app zoals Notion of Google Drive teruggeeft) werken alleen via de API (`POST /v1/knowledge-sources` met `kind: connection`). Wijzigingen in de app worden bij de volgende verversing opgepikt, niet meteen.
- De app kan niet wijzigen hoe vaak een bron wordt ververst, en het interval kan niet worden gewijzigd nadat een bron is toegevoegd.
- De app kan de paginalimiet van een website niet wijzigen. Via de API gaat `max_pages` tot 200.
- Honcho en Supermemory herkennen alleen exacte dubbele herinneringen, geen bijna-dubbele. Herinneringen kunnen niet van een aanbieder terug naar het ingebouwde geheugen worden verplaatst.
- Zoeken in de chat toont bronnen bij de zoekstap, niet als aparte lijst onder het antwoord.

## Gerelateerd

- [Chatten met een bot](/guide/chat)
- [Sjablonen, delen en importeren](/guide/sharing)
- [Privacy en beveiliging](/guide/privacy)
- [Bots en modellen](/guide/bots)
