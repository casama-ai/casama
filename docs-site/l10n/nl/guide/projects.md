# Projecten en het ticketbord

**Taken** is een gedeeld ticketbord voor mensen en bots. Wijs een ticket toe aan een bot en die gaat aan het werk, meldt terug in opmerkingen en zet het ticket verder. Een **project** houdt een groter stuk werk bij elkaar: de chat, het plan en de to-do’s, de bestanden en alles wat een bot ervoor heeft gemaakt.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Gebruik tickets voor losse stukken werk. Gebruik een project voor werk dat meerdere bestanden of meerdere sessies vraagt, zoals een game, een site of een reeks rapporten.

## Het ticketbord

Open **Taken** in de hoofdnavigatie. Op tablets en computers heeft het één kolom per status; op telefoons zijn tickets een lijst, gegroepeerd per status:

| Kolom | Betekenis |
| --- | --- |
| **Te doen** | Nog niet gestart. |
| **Bezig** | Iemand of een bot is ermee bezig. |
| **In beoordeling** | Een bot is klaar en een persoon moet het resultaat controleren. |
| **Geblokkeerd** | Vastgelopen. Een mislukte uitvoering van een bot komt hier terecht, met een opmerking waarom. |
| **Klaar** | Afgerond. |

Filter het bord met **Alles**, **Van mij** of **Bots**, op **Prioriteit** en op project met de projectkiezer (**Alle projecten** of één project). Om de status van een ticket te wijzigen, houd je het ingedrukt en sleep je het naar een andere kolom; op een telefoon houd je het ingedrukt en kies je waar het naartoe moet.

## Een ticket maken

1. Tik bij **Taken** op **Nieuw ticket**.
2. Vul een **Titel** en **Details** in.
3. Kies een **Prioriteit**: **Urgent**, **Hoog**, **Gemiddeld**, **Laag** of **Geen prioriteit**.
4. Kies bij **Toegewezen aan** een bot, of laat het op **Niet toegewezen** staan.
5. Zet **Beoordeling nodig** aan als een persoon het werk van de bot moet controleren voordat het als klaar telt.
6. Tik op **Nieuw ticket**.

Bots kunnen ook tickets maken, bijwerken, van opmerkingen voorzien en weergeven, dus je kunt een bot ook vragen om “dit werk op het bord te plannen”.

## Wanneer een bot aan een ticket werkt

Als je een bot toewijst, bij het maken van een ticket, bij opnieuw toewijzen of wanneer een andere bot het toewijst, start dat een uitvoering in de eigen thread van het ticket met de bot:

1. Het ticket gaat naar **Bezig**.
2. De bot gaat ermee aan de slag en meldt terug in de opmerkingen van het ticket.
3. Als de uitvoering eindigt, gaat een ticket dat nog open is naar **In beoordeling** als het beoordeeld moet worden, anders naar **Klaar**. Het antwoord van de bot wordt als opmerking toegevoegd.
4. Als de uitvoering mislukt, gaat het ticket naar **Geblokkeerd**, zegt de bot in een opmerking waarom en krijgt de eigenaar van het ticket een melding.

Een opmerking bij het ticket van een bot maakt de bot wakker, dus je kunt zijn vragen meteen beantwoorden of om wijzigingen vragen. Tickets met de hand tussen kolommen verplaatsen maakt een bot nooit wakker.

## Het ticketvenster

Tik op een ticket om het te openen. In het venster kun je:

- de **Status**, **Prioriteit** en de bot bij **Toegewezen aan** wijzigen,
- het aan jezelf toewijzen met **Ik**,
- **Beoordeling nodig** aan- of uitzetten,
- **Opmerkingen** lezen en toevoegen,
- **De thread van de bot openen** om het hele gesprek te zien,
- **Ticket verwijderen**.

## Projecten

Een project heeft alleen een naam en een bot nodig. Het bevat:

| Onderdeel | Waar je het ziet |
| --- | --- |
| **Projectchat** | Een onderwerp met de bot. Wat de bot daar maakt, hoort bij het project. |
| **Gemaakt in dit project** | De sites, games, afbeeldingen, video’s, documenten en bestanden die de bot ervoor heeft gemaakt. Ze staan ook in de [Bibliotheek](/guide/library). |
| **Plan** | De notities van de bot over wat klaar is en wat de volgende stap is. |
| **To-do’s** | Tickets op het bord die bij het project horen. |
| **Bestanden** | Eén map op de computer van de bot voor werkbestanden zoals code. |

Je kunt op twee manieren aan een project werken:

- **Samen, in de chat.** Zo begint elk nieuw project. Er gebeurt niets tenzij je erom vraagt.
- **Op zichzelf.** De bot stelt een plan op dat jij goedkeurt en werkt dan in sessies tot het doel is bereikt. Zie [Laat de bot er zelf aan werken](#let-the-bot-work-on-it-by-itself).

### Een project starten

Er zijn drie manieren:

- **Vanuit een onderwerp.** Open in een onderwerp het **…**-menu van de chat en tik op **Dit een project maken**. Het onderwerp wordt de chat van het project en wat de bot daar al heeft gemaakt, wordt onder het project ingedeeld. Algemeen kan geen project worden.
- **Vanuit de lijst.** Open bij **Taken** de projectkiezer en tik op **Projecten beheren**, dan op **Nieuw project**. Vul een **Naam** in, kies de **Leidende bot** en tik op **Project maken**. Het project krijgt een nieuw onderwerp als chat.
- **Door het de bot te vragen.** Vraag erom (“start een project hiervoor”), of laat de bot er een starten als het werk duidelijk meerdere bestanden vraagt. In een onderwerp wordt het onderwerp de chat van het project. In Algemeen wordt alleen wat de bot in dat antwoord maakt onder het project ingedeeld.

Om een project een geschilderde **Omslag** te geven, kies je er een bij **Nieuw project** of onder **Omslag** op het projectscherm (met **Geen** verwijder je hem). Hij verschijnt in de projectlijst, op de kaart in de Bibliotheek en bovenaan het projectscherm.

### Een project vinden

- **Bibliotheek** heeft bovenaan een rij **Projecten**, met één kaart per project. Tik op een kaart om het project te openen, of op **Alles tonen** voor de lijst.
- Een onderwerp dat de chat van een project is, toont bovenaan een **Project**-label en heeft **Project openen** in het **…**-menu.
- Iets in de Bibliotheek toont het project waar het bij hoort. Tik erop om het project te openen.

Een project is geen map: wat erbij hoort, staat nog steeds in het hoofdraster van de Bibliotheek. Om alleen de dingen van één project te zien, open je het project en tik je op **Alles tonen** naast **Gemaakt in dit project**.

### Iets naar een project of eruit verplaatsen

Dingen delen zichzelf in: alles wat een bot maakt in de chat van een project, of terwijl hij aan een project werkt, hoort erbij. Om dat met de hand te wijzigen, open je het ding in de **Bibliotheek**, open je het **…**-menu en tik je op **Naar project verplaatsen**. Kies een project, of **Geen project** om het eruit te halen.

### Bestanden en code

De bot bewaart de werkbestanden van een project in één map op zijn computer. **Bestanden** op het projectscherm opent die map. Hij is leeg totdat de bot daar iets in opslaat.

Code en andere werkbestanden blijven op de computer. Ze komen in de Bibliotheek als de bot er een in een antwoord linkt, of de map bewaart als één zipbestand met het label **Bron** (vraag hem erom als hij dat nog niet heeft gedaan). Opnieuw bewaren maakt een nieuwe versie van hetzelfde item. De Bibliotheek wordt door de server bijgehouden, dus die kopie overleeft een reset van de computer. Zie [Bestanden van de computer van de bot](/guide/library#files-from-the-bot-s-computer).

### Een project afronden

Tik bij een project waar je samen aan werkt op **Markeren als klaar**. Tik op **Heropenen** om het weer op te pakken.

### Laat de bot er zelf aan werken

Zet de schakelaar **Laat Anna er zelf aan werken** aan (met de naam van je bot) op het projectscherm of in het venster **Nieuw project**. Er wordt gevraagd om:

1. het **Doel**,
2. **Klaar als**: hoe je weet dat het project af is (optioneel),
3. een **Budget** in dollars (optioneel).

Tik op **Planning starten**. De bot stelt in de projectchat een plan op: mijlpalen met tickets, wie ze het best kan doen, welke mijlpalen jouw akkoord nodig hebben en een uitgeschreven plan. Je krijgt een melding als het klaar is. Zolang je het niet goedkeurt, vervangt de bot de voorgestelde tickets als je hem opnieuw om een plan vraagt. Er start niets voordat je goedkeurt.

Zet de schakelaar uit om weer samen eraan te werken. Er start niets meer vanzelf; een sessie die al loopt, wordt afgemaakt. Als je hem later weer aanzet, gaat het verder met het plan dat je hebt goedgekeurd.

### Goedkeuren en meekijken

Het projectscherm toont:

- de status (**Plannen**, **Actief**, **Gepauzeerd**, **Geblokkeerd**, **Klaar** of **Geannuleerd**) en, als die er is, de reden,
- **Plan goedkeuren**, zolang een plan op jou wacht,
- **Pauzeren** of **Hervatten**,
- **Gemaakt in dit project**,
- het **Doel** en de uitgaven ten opzichte van het **Budget**,
- **Mijlpalen**, met de afgeronde tickets van het totaal en **Goedkeuren** waar er een op jou wacht,
- het **Plan**, de **Tickets** en een **Tijdlijn** van elke uitvoering,
- **Bestanden**,
- **Projectchat**, die het gesprek met de leidende bot opent.

Tik op **Plan goedkeuren** om het project actief te maken.

### Hoe een project zelf draait

Zodra het plan is goedgekeurd, controleert Casama elke minuut elk actief project dat zelf werkt. Als er nog niets voor loopt, doet het de volgende stap:

1. **Pauzeren** als het project zijn budget heeft bereikt of zijn deadline is gepasseerd. Je krijgt een bericht in de projectchat en een melding.
2. **Afgeronde mijlpalen sluiten.** Een mijlpaal die akkoord nodig heeft, wacht tot je op **Goedkeuren** tikt.
3. **Een sessie starten** voor maximaal 10 tickets die klaarstaan in de huidige mijlpaal, met de hoogste prioriteit eerst. In een sessie werkt de leidende bot zelf aan tickets of geeft ze aan andere bots, houdt statussen actueel en werkt het plan bij.
4. **Afronden.** Als elk ticket klaar is, controleert een laatste sessie de klaarcriteria en markeert het project als **Klaar**. Als niet aan de criteria is voldaan, gaat het project naar **Geblokkeerd** zodat jij beslist.

De leidende bot kan het project ook pauzeren en je een vraag stellen; je krijgt een melding en het project toont **Geblokkeerd** totdat je in de projectchat antwoordt en op **Hervatten** tikt.

Sessies zijn gewone uitvoeringen, dus de gebruikelijke stap- en tijdslimieten gelden. Elke uitvoering voor het project telt mee voor de uitgaven: sessies, ticketuitvoeringen, werk dat een bot delegeert en je eigen berichten in de projectchat. De voortgang staat in de database, dus een project gaat na een herstart van de server verder waar het was gebleven.

## Wie wat kan doen

- Een project dat vanuit de lijst is gemaakt, is zichtbaar voor iedereen in de werkruimte.
- Een project dat uit je eigen chat is voortgekomen (gemaakt vanuit een onderwerp, of daar door een bot gestart) is zichtbaar voor jou en voor mensen die die chat kunnen openen.
- Tickets staan op het gedeelde bord, dus iedereen in de werkruimte ziet de to-do’s van een project.
- De eigenaar van het project, beheerders van de werkruimte en mensen die de leidende bot beheren, kunnen het plan goedkeuren, mijlpalen goedkeuren, pauzeren, hervatten, afronden en zelfstandig werken aan- of uitzetten.

## Beperkingen

- De app stelt nog geen deadline in voor een project, hernoemt het niet en annuleert het niet. Alle drie kunnen via de [API](/develop/api) (`PATCH /v1/projects/{id}`), waarmee je ook het budget en het plan wijzigt.
- Een project heeft één leidende bot en de chat is met die bot.
- Ticketlabels en vervaldatums bestaan in de API, maar worden niet op het bord getoond.

## Gerelateerd

- [De Bibliotheek](/guide/library)
- [Routines](/guide/routines)
- [Bots die samenwerken](/guide/bots-together)
- [Gebruik en budgetten](/guide/usage)
- [Groepschats](/guide/group-chats)
- [API](/develop/api)
