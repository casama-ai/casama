# Apparaatkoppelingen en gezondheid

Met apparaatkoppelingen kunnen je bots persoonlijke gegevens van je telefoon of computer gebruiken, zoals je agenda, contacten en dagelijkse gezondheidssamenvattingen. Gebruik ze als je wilt dat een bot rekening houdt met je agenda, een contact opzoekt, of merkt dat je minder sliep dan gewoonlijk. De gegevens zijn alleen van jou: zelfs beheerders van de werkruimte kunnen ze niet zien.

## Gegevens van een apparaat delen

1. Open op het apparaat **Instellingen** → **Geavanceerd** → **Apparaatkoppelingen**.
2. Zet een soort gegevens aan. De toestemmingsvraag van het systeem verschijnt pas op dat moment.
3. Stel eventueel **Bewaren voor** en **Alleen privémodellen** in (zie hieronder).

Elk soort staat uit tot je het aanzet. Een soort aanzetten geeft nog geen enkele bot toegang.

## Een bot het laten lezen

De eerste keer dat een bot een soort gegevens nodig heeft, vraagt de bot het in de chat: “Anna wil je agenda gebruiken”. Tik op **Toestaan** of **Niet nu**. De bot gaat in beide gevallen door.

Je kunt een bot ook toestaan voordat de bot erom vraagt: open in **Apparaatkoppelingen** **Geavanceerd**, tik onder de soort op **Een bot toestaan** en kies er een. Toegestane bots staan daar ook. Tik op **×** naast een bot om hem te stoppen.

De regels:

- Een bot leest je apparaatgegevens alleen in uitvoeringen die voor jou handelen: je eigen chats en je eigen routines. Een collega die met dezelfde bot chat, krijgt niets.
- Je kunt alleen bots toestaan waar je toegang toe hebt.
- Als je apparaat de laatste 15 minuten online was, vraagt de bot het eerst om een verse meting en wacht maximaal 10 seconden. Anders krijgt de bot de meest recente opgeslagen samenvattingen, met hun leeftijd.
- Elke leesactie staat in de tijdlijn van de uitvoering: welke soort, hoeveel items, welke data en welke apparaten.
- Apparaatgegevens bereiken de bot gemarkeerd als niet-vertrouwd, omdat agendatitels en vergelijkbare tekst van andere mensen komen.

## Als de toestemming van de telefoon uit staat

Een bot toestaan is één schakelaar; de eigen toestemming van je telefoon is een andere. Als Casama je locatie, agenda's, contacten of gezondheid niet kan lezen omdat de toestemming van de telefoon uit staat, toont de bot een kaart met een knop die de systeemvraag of de juiste instellingenpagina opent. Als je erop tikt op een ander apparaat, krijgt je telefoon een melding: tik daar om af te ronden. Instellingen → Toestemmingen toont elke toestemming die Casama gebruikt op het apparaat waarop je zit.

Drie toestemmingen werken anders dan de rest:

- **Gezondheid op iPhone:** iOS toont het Gezondheid-venster maar één keer en vertelt een app nooit welke leesacties zijn geweigerd. Daarna opent **Gezondheid openen** de Gezondheid-app: tik op je foto, dan op **Apps**, dan op **Casama**, en zet aan wat je bots mogen lezen. De rij staat op aan zodra Casama je stappen kan lezen.
- **Gezondheid op Android:** de app op Google Play heeft Gezondheid nog niet (zie [Gezondheidsgegevens](#health-data)). In een build die het wel heeft, controleert de rij wat Health Connect echt heeft toegestaan, en biedt aan Health Connect te installeren als het ontbreekt.
- **Altijd-locatie op iPhone:** de rij vraagt om **Altijd** bovenop **Tijdens gebruik van de app**. iOS biedt die upgrade één keer aan; daarna opent de rij Instellingen.

## Wat elk platform deelt

| Soort              | iOS | Android | macOS | Windows | Linux | Wat er wordt gedeeld                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Agenda          | Ja | Ja     |       |         |       | Eén samenvatting per dag, van gisteren tot 30 dagen vooruit |
| Contacten          | Ja | Ja     | Ja   |         |       | Namen, telefoonnummers en e-mailadressen             |
| Gezondheidsgegevens       | Ja | Ja     |       |         |       | Samenvattingen per dag en per training (zie hieronder)              |
| Plekken            | Ja | Ja     |       |         |       | Aankomen op en vertrekken van plekken met een naam (iOS); op welke plek met een naam je bent terwijl Casama open is (Android) |
| Meldingen     |     | Ja     |       |         |       | Meldingen van apps die je kiest                     |
| Computeractiviteit |     |         | Ja   | Ja     | Ja   | Minuten per app en de belangrijkste venstertitels, per uur      |

De web-app deelt geen apparaatgegevens. Agendasamenvattingen bevatten maximaal 100 afspraken per dag. Gegevens worden ververst als de app opent of weer op de voorgrond komt.

Plekken en meldingen sturen vooral apparaattriggers aan, zoals “als ik van mijn werk vertrek”. Zie [Routines](/guide/routines). Computeractiviteit maakt deel uit van de desktopcontext. Zie [Je eigen computer](/guide/companion).

## Bots die afspraken toevoegen

Een bot kan een afspraak aan je agenda toevoegen. Bij de standaardautonomie doet hij dat zonder te vragen; zet de bot op **Vragen voor actie** als je elke afspraak zelf wilt goedkeuren. De afspraak komt in de standaardagenda van het apparaat dat je het laatst hebt gebruikt en waarin geschreven mag worden. Reageert dat apparaat niet binnen 20 seconden, dan krijgt de bot te horen dat het gebeurt zodra het apparaat weer online is.

## Gezondheidsgegevens

Gezondheid koppelt Apple Gezondheid op iPhone en iPad. Op Android leest Casama Health Connect, maar de app op Google Play laat dat voorlopig weg en het komt in een latere versie terug; een build die je zelf maakt zet het aan met `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh`. Er worden alleen samenvattingen gedeeld, nooit ruwe metingen zoals een hartslagreeks of slaapsegmenten. De server weigert al het andere.

| Samenvatting | Wat erin zit                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Dag     | Begin- en eindtijd van je slaap, minuten en minuten per slaapfase; stappen; actieve energie; aantal workouts; hartslag in rust; hartslagvariabiliteit; gewicht |
| Workout | Activiteit, begin, einde, minuten, energie, afstand en gemiddelde hartslag                                             |

Je apparaat maakt deze samenvattingen zelf. Slaap telt mee voor de ochtend waarop die eindigt. Bij elke keer dat de app opent of terugkomt worden de laatste 7 dagen geüpload, zodat een gemiste ochtend wordt ingehaald.

**Cyclustracking**, **Bloedglucose** en **Bloeddruk** zijn aparte schakelaars onder Gezondheid en staan standaard uit. De bijbehorende systeemrechten worden pas gevraagd als je ze aanzet, en de server verwerpt deze gegevens tenzij je dat hebt gedaan.

Als een bot gezondheidsgegevens leest, wordt elke dag vergeleken met je eigen voorgaande 30 dagen (met minstens 5 eerdere dagen), in gewone woorden: “lager dan normaal”, “ongeveer normaal” of “hoger dan normaal”. Bots geven nooit medisch advies.

::: warning Gezondheidsgegevens en versleuteling
Op Casama Cloud worden gezondheidsgegevens alleen opgeslagen als versleuteling in rust aan staat voor een werkruimte van jou. Anders wordt de upload geweigerd met “Health data needs encryption at rest”. Zelf gehoste servers bepalen dit met `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` of `off`; bij `auto` is het verplicht zodra facturering aan staat). Zie [Privacy en gegevens](/guide/privacy).
:::

## Privacyinstellingen per soort

| Instelling                  | Wat het doet                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Bewaren voor**             | Hoe lang metingen bewaard blijven: **Alleen live**, 7, 30 of 90 dagen, of een jaar waar dat de standaard is |
| **Alleen privémodellen**  | Alleen bots waarvan alle modellen op deze machine of in een privénetwerk draaien, kunnen het lezen            |

De standaard is een jaar voor agenda, contacten en gezondheid, en 90 dagen voor plekken en meldingen. Bij **Alleen live** gaat een verse meting naar de bot zonder te worden opgeslagen.

**Alleen privémodellen** telt elk model in de configuratie van de bot mee, ook de reservemodellen. Elk model moet een sleutel gebruiken met een lokaal of privéadres, zoals `localhost`, een privé-IP-bereik of een naam op `.local` of `.internal`.

## Uitzetten en vergeten

- Als je een soort uitzet, worden de opgeslagen metingen ervan verwijderd.
- **Dit apparaat vergeten**, onder **Je andere apparaten**, verwijdert alles wat dat apparaat heeft gedeeld.
- Verlopen metingen worden automatisch verwijderd.
- Een privacyexport bevat je apparaten, metingen en botrechten, en als je je account verwijdert, verdwijnen de apparaatgegevens meteen.

Elke apparaatmeting wordt in rust versleuteld met de sleutel van de oudste werkruimte van jou waarvoor versleuteling aan staat, als je er een hebt.

## Beperkingen

- Voor herinneringen en foto’s is er in de app nog geen verzamelaar, dus ze staan niet onder **Apparaatkoppelingen**. Een bot die vraagt om een herinnering toe te voegen, kan dat niet afronden.
- De agenda op macOS, Windows en Linux wordt nog niet verzameld.
- Agenda, contacten en gezondheid worden niet op de achtergrond ververst. De gegevens worden bijgewerkt als je de app opent.
- De verzamelaars zijn nog niet allemaal op echte telefoons getest.

## Gerelateerd

- [Routines](/guide/routines)
- [Je eigen computer](/guide/companion)
- [Privacy en gegevens](/guide/privacy)
- [Autonomie en goedkeuringen](/guide/autonomy)
