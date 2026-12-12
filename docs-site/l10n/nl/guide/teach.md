# Aanleren door te laten zien

In plaats van instructies te schrijven, kun je een bot laten zien hoe hij een taak moet doen. Doe het zelf één keer op de desktopcomputer van de bot terwijl Casama elke stap opneemt, en de bot maakt van de opname een [skill](/guide/skills) die hij opnieuw kan gebruiken. Je kunt de stappen ook opslaan als stappenreeks die zonder het model draait, wat sneller en goedkoper is voor taken die niet veranderen.

## Voordat je begint

- De bot heeft een desktop-[computer](/guide/computers) nodig. Gebruik op een computer zonder bureaublad eerst **Overschakelen naar bureaublad**.
- Aanleren gebeurt in de live weergave, en alleen terwijl jij de controle hebt.

## Een taak aanleren

1. Open de computer van de bot en tik op **Live weergave openen**.
2. Tik op **Overnemen**.
3. Open **Meer** (**⋯**) en tik op **Een taak aanleren**. Kies op een teamcomputer **Welke bot moet dit leren?**
4. Er verschijnt een rode banner **Opname**. Doe de taak zoals je normaal zou doen. De banner toont de laatste stap die is opgeslagen.
5. Als je iets gevoeligs typt dat niet in een wachtwoordveld staat, tik je direct na het typen op **Markeren als geheim**, geef je het een **Naam** zoals `EMPLOYEE_ID` en tik je op **Opslaan**.
6. Tik op **Stoppen** als je klaar bent.

De bot schrijft dan een conceptskill op basis van je opname in een nieuwe chat met de naam “Aanleren: concept van een skill”, en de app opent het scherm **Nieuwe skill** terwijl hij bezig is (“Skill schrijven op basis van je opname…”).

## De skill bekijken en opslaan

Het scherm **Nieuwe skill** toont het concept van de bot:

- **Naam (kleine letters, koppeltekens)** en **Beschrijving van één regel**,
- **Instructies**, inclusief een sectie Invoer en een sectie Succescontroles,
- **Wat je liet zien**: de opgenomen stappen, met geheimen die alleen bij naam worden getoond.

Controleer de stappen, invoer en succescontroles en kies dan:

| Knop | Wat het doet |
| --- | --- |
| **Opslaan** | Voegt de skill toe aan de bot. |
| **Opslaan en proberen** | Voegt de skill toe en opent een chat waarin de bot wordt gevraagd hem nu te gebruiken. |
| **Ook opslaan als stappenreeks** | Slaat de opname ook op als stappenreeks (zie hieronder). |
| **Weggooien** | Verwijdert de opname: elke stap, snapshot en schermafbeelding die is vastgelegd. |

Als de bot geen concept kon schrijven, zegt het scherm dat. Je kunt de skill nog steeds zelf schrijven aan de hand van de opgenomen stappen, of hem weggooien.

## Wat wordt opgenomen

| Jij doet | Opgenomen als |
| --- | --- |
| Klik | Eén stap, op die positie. |
| Typen | Eén stap, totdat je klikt, een speciale toets indrukt of 1,5 seconde pauzeert. |
| Scrollen | Gegroepeerd in één stap, op dezelfde manier als typen. |
| Speciale toetsen en sneltoetsen | Een eigen stap, zoals `Tab` of `Ctrl+c`. |

Na elke stap legt Casama vast hoe het scherm eruitziet: de toegankelijkheidssnapshot van het bureaublad (of de browser van de bot), het adres van de browser en een schermafbeelding. Alles wat het niet kan vastleggen, wordt overgeslagen.

## Privacy en geheimen

De live weergave houdt normaal alles wat je doet buiten bereik van de bot. Aanleren is de enige uitzondering en Casama maakt dat duidelijk:

- Opnemen gebeurt alleen zolang jij de controle hebt, en elke stap controleert dat opnieuw. Als je de controle kwijtraakt, stopt de opname.
- De rode banner **Opname** met **Stoppen** blijft de hele tijd in beeld.
- Tekst die in een wachtwoordveld wordt getypt, wordt nooit opgeslagen. De stap wordt een benoemde plaatshouder zoals `{{secret:PASSWORD}}`, en de bot vraagt om de waarde als hij de skill gebruikt.
- **Markeren als geheim** verwijdert de tekst die je het laatst hebt getypt uit de opname en maakt er een benoemde geheime invoer van. Je kunt geheimen alleen markeren vóór **Stoppen**, omdat **Stoppen** de opname naar het model stuurt.
- Alleen jij kunt je opnames zien. Het starten van een opname wordt vastgelegd in het auditlogboek van de werkruimte.
- Eén opname tegelijk per computer.

De bot krijgt de opname als tekst: stappen gegroepeerd per paginaadres, elk met het begin van de schermsnapshot erna. Schermafbeeldingen worden voor jou bewaard, maar niet naar het model gestuurd.

## Stappenreeksen

Een stappenreeks is een opgenomen reeks browser- of bureaubladstappen die de bot precies zo uitvoert, zonder het model aan te roepen. Het is sneller en goedkoper dan de bot de taak elke keer zelf te laten uitzoeken. Als een stap niet meer werkt, neemt de bot het vanaf die stap over en kan hij de stappenreeks bijwerken.

Elke stap kan bevatten:

- **Parameters** voor waarden die per uitvoering veranderen, met standaardwaarden.
- **Geheimen** als plaatshouders `{{secret:NAME}}`, elk beperkt tot de site waar het bij hoort.
- **Doelen** die worden gevonden via de rol en het label van een element in plaats van via de positie, zodat de stap nog werkt als de pagina opnieuw laadt.
- **Controles**, zoals “het adres bevat…” of “het scherm toont…”.

### Een stappenreeks opslaan

- **Vanuit een aanleeropname:** tik op het scherm **Nieuwe skill** op **Ook opslaan als stappenreeks**. Klikken worden klikken op de opgenomen positie, getypte tekst wordt een parameter met wat je typte als standaardwaarde (geheimen blijven plaatshouders) en elk paginaadres wordt een controle.
- **Vanuit een chat:** vraag de bot nadat hij een browser- of bureaubladtaak heeft gedaan, de stappen die hij nam op te slaan als stappenreeks. Hij slaat de stappen op met doelen, controles en parameters en weigert gewone tekst op te slaan die in wachtwoordvelden is getypt.

### Een stappenreeks uitvoeren

1. Open het **Botprofiel → Geavanceerd → Stappenreeksen** van de bot.
2. Tik bij de stappenreeks op **Uitvoeren**.
3. Controleer de waarden die worden ingevuld en voer daarna uit. De chat van de uitvoering opent.

De bot kan een stappenreeks ook zelf uitvoeren tijdens een chat. Elke stappenreeks toont uit hoeveel stappen hij bestaat, hoe vaak hij is uitgevoerd en bij hoeveel uitvoeringen hulp nodig was.

### Als een stap mislukt

Een ontbrekend element, een mislukte controle of een toolfout stopt de stappenreeks bij die stap. De bot krijgt te horen waar en waarom hij stopte, plus wat al was gedaan, en gaat vanaf daar met het model verder. Daarna kan hij aanbieden de stappenreeks bij te werken. Een uitvoering van een stappenreeks gaat nog steeds door je goedkeuringsregels, zoals gewoonlijk.

Om een stappenreeks te verwijderen, gebruik je **Verwijderen** bij **Botprofiel → Geavanceerd → Stappenreeksen**.

## Beperkingen

- Aanleren vraagt een desktopcomputer en de live weergave.
- Klikken uit een aanleeropname zijn schermposities, geen elementen, dus ze hebben meestal als eerste de hulp van de bot nodig als een scherm verandert. Stappenreeksen die de bot vanuit een chat opslaat, gebruiken wel elementen.
- Schermafbeeldingen uit een opname worden nog niet naar het model gestuurd.
- Items uit wachtwoordmanagers in stappenreeksen worden nog niet ondersteund.

## Gerelateerd

- [Skills](/guide/skills)
- [Computers](/guide/computers)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Routines](/guide/routines)
