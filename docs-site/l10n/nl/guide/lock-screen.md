# Bots op het toegangsscherm

Als je op je telefoon iets start met een bot, volgt de voortgang je naar het toegangsscherm (een Live-activiteit op een iPhone, een live melding op Android), zodat je de telefoon kunt neerleggen en toch ziet hoe het gaat.

## iPhone: Live-activiteiten

Elke uitvoering die je start, krijgt een Live-activiteit:

- **Op het toegangsscherm** (en in StandBy): de bot, wat hij doet in gewone woorden (“Op internet zoeken”), hoelang hij al bezig is en hoeveel stappen hij heeft gezet. **Stoppen** en **Openen** staan eronder.
- **In het Dynamic Island**: het kenmerk van de bot en een klein teken van hoe het gaat, met de looptijd. Houd het ingedrukt voor de bot, zijn stap en de knoppen.
- **Heeft je goedkeuring nodig**: de activiteit wordt oranje en biedt **Toestaan**, **Weigeren** en **Bekijken**. Toestaan en Weigeren beantwoord je direct daar, na Face ID of je toegangscode, zonder Casama te openen. Bekijken opent het verzoek in Casama om het helemaal te lezen. Een verzoek met een hoog risico biedt alleen Bekijken, zodat je altijd eerst de details ziet. De eigen melding van het verzoek maakt nog steeds één keer geluid; de activiteit maakt nooit geluid.
- **Klaar**: hij blijft 15 minuten op het toegangsscherm staan en verdwijnt dan vanzelf. Een uitvoering die je stopte, verdwijnt meteen.

Tik op de activiteit om de chat van de bot te openen. **Stoppen** stopt de bot direct daar, zonder Casama te openen (daar is geen Face ID voor nodig: stoppen is altijd veilig). Als Casama het niet ter plekke kan doen, bijvoorbeeld net nadat de telefoon is herstart, opent de app en doet het daar. Toestaan, Weigeren en Stoppen vereisen iOS 17 of nieuwer.

Hij blijft bij terwijl Casama gesloten is: de server stuurt elke nieuwe stap (hooguit één per paar seconden) en stuurt meteen als de bot je nodig heeft of klaar is. Als er twee minuten geen update is geweest, wordt de activiteit gedimd en staat er **Open Casama voor de laatste stand**. Uitvoeringen die nog lopen als je Casama opent, krijgen hun activiteit terug, ook die iOS na 8 uur had beëindigd.

Uitvoeringen die je op deze telefoon startte, of die nog lopen als je de app opent, worden getoond. Dat geldt ook voor uitvoeringen die je op een ander apparaat start, zoals je Mac of de webapp: een paar seconden nadat er een start, zet de server hem ook op je telefoon (zie [Bots die je elders start](#bots-you-start-elsewhere)). Routines nemen je toegangsscherm niet over.

### Uitzetten

Live-activiteiten zijn een iPhone-instelling: **Instellingen → Casama → Live-activiteiten**. Staan ze uit, dan toont de app nog steeds elke uitvoering in Casama zelf.

## Android: een live melding

Elke uitvoering die je start, krijgt één melding die blijft staan zolang de bot werkt:

- **Op Android 16 en nieuwer** wordt het een **Live-update**: een chip in de statusbalk met de looptijd (of **Wacht op jou** terwijl de bot op je wacht), en een kaart bovenaan het meldingenpaneel en op het vergrendelscherm.
- **Op oudere Android-versies**, of met Live-updates uitgezet voor Casama, is het een gewone melding die bovenaan blijft staan met de bot, zijn stap en de looptijd. Vouw hem uit voor de stappen tot nu toe.
- **Knoppen:** **Stoppen** en **Openen** terwijl hij werkt. Als hij je goedkeuring nodig heeft: **Toestaan**, **Weigeren** en **Bekijken** (een verzoek met een hoog risico biedt alleen Bekijken). Stoppen, Toestaan en Weigeren werken zonder Casama naar voren te halen, zodra de telefoon is ontgrendeld; draait Casama niet, dan openen ze de app waar je het kunt afmaken.
- **Klaar:** hij staat niet meer vast en wist zichzelf na 15 minuten. Een uitvoering die je stopte, verdwijnt meteen. Veeg hem weg en hij blijft weg voor die uitvoering.

Hij maakt nooit geluid: de eigen melding van het verzoek is degene die je waarschuwt. Hij blijft bij terwijl Casama gesloten is, via de server, op dezelfde manier als op een iPhone.

De **Bot**-widget toont de lopende bot, zijn stap en **Stoppen** zolang er iets loopt. Voor alle widgets, zie [Widgets en bediening](./widgets). Voor een horloge, zie [Casama op Apple Watch](./apple-watch) en [Casama op Wear OS](./wear-os).

### Uitzetten

Houd de melding ingedrukt, of ga naar **Instellingen → Apps → Casama → Meldingen**: zet **Bots aan het werk** uit om deze meldingen te verbergen, of zet Live-updates uit om de gewone soort te houden.

## Bots die je elders start

Start een bot op je Mac, in de webapp of op een andere telefoon, en een paar seconden later verschijnt hij ook op het toegangsscherm van deze telefoon, met dezelfde updates en hetzelfde Klaar. Een telefoon die de uitvoering al toont, krijgt er geen tweede. Op iPhone is hiervoor iOS 17.2 of nieuwer nodig.

Wil je geen uitvoeringen van andere apparaten op deze telefoon, zet dan **Instellingen → App → Bots die je elders start** uit in Casama. Uitvoeringen die je op deze telefoon start, worden nog steeds getoond. Deel je een telefoon, dan volgt hij wie er het laatst op inlogde, en stopt hij als je uitlogt.

## Wat er op het toegangsscherm staat

Op beide telefoons: de naam van de bot, zijn stap in algemene woorden en de tijden. Nooit waar hij naar zoekt, bestandsnamen, sites, berichten of waar een verzoek over gaat: dat blijft in de app. Op een zelf gehoste server met **Privémeldingen** aan verlaten zelfs de naam of stap van de bot je server niet (zie [Je server op je telefoon gebruiken](/self-hosting/remote-access#notifications)).
