# Bots in de notch en menubalk

Op een Mac houdt Casama je op de hoogte vanaf de bovenkant van het scherm, welke app er ook vooraan staat: de voortgang van een bot rond de camera (de notch) en in de menubalk. Je kunt een verzoek beantwoorden, een bot stoppen of hem iets vragen zonder het venster van Casama te openen.

## Het venster sluiten

Als je het venster van Casama sluit, blijft de app in de menubalk draaien, zodat je bots je nog kunnen bereiken. **Cmd+Q** sluit de app af. Klik op het Dock-symbool, het symbool in de menubalk of de notch om het venster terug te halen.

## De notch

Zolang een bot aan iets werkt wat jij startte, groeit de notch om zijn kenmerk en een klein signaal te tonen. Beweeg erover (of klik erop) om de lijst te openen:

- **Bezig:** de bot, wat hij doet in gewone woorden (“Op internet zoeken”), hoelang hij al bezig is en **Stoppen**.
- **Heeft je OK nodig:** de notch gaat vanzelf open, ook als een andere app vooraan staat, en toont wat de bot wil doen. **Toestaan** en **Weigeren** beantwoorden het direct daar; een verzoek met een hoog risico biedt ook **Openen** om het eerst helemaal te lezen. Er wordt nooit iets beantwoord zonder klik.
- **Wil dat je overneemt:** **Openen** brengt je naar de computer van de bot.
- **Klaar:** het staat twee seconden in beeld, daarna gaat de notch weer in rust.

De notch toont ook verzoeken uit andermans uitvoering die jou iets vragen, zoals de routine van een collega.

### Vragen vanuit de notch

Open de notch en typ in **Vraag een bot…**. Het gaat naar de bot die je het laatst iets vroeg (kies een andere in het menu ernaast), de notch sluit en de uitvoering verschijnt in de notch zoals elke andere. Is de bot niet bereikbaar, dan opent het venster van Casama met je bericht.

Sleep bestanden naar de notch om een bot erover te vragen: **Neerzetten om een bot te vragen** opent Snelle vraag met de bestanden als bijlage.

### Een spraakgesprek in de notch

Terwijl je een spraakgesprek met een bot voert, toont de notch het: het kenmerk van de bot, een niveaumeter die meebeweegt met wie er praat, en hoelang het gesprek al duurt. Beweeg erover voor **Dempen** (of **Dempen opheffen**) en **Ophangen**, die hetzelfde doen als de knoppen van het gespreksscherm. Ophangen bewaart het transcript in de chat, zoals altijd. Klik op de naam van de bot om het gespreksvenster terug te halen.

### Macs zonder notch

Op een Mac zonder notch, of op een extern scherm, vervangt een klein pilvormig balkje hem bovenaan het scherm zolang een bot werkt, en het verdwijnt als er niets gebeurt.

## De menubalk

Het Casama-symbool in de menubalk heeft een stip zolang iets je nodig heeft. Klik erop voor dezelfde lijst, plus **Snelle vraag…**, **Casama openen**, **Instellingen…** en **Afsluiten**.

## Windows en Linux: het systeemvak

Windows en Linux hebben geen notch, dus het Casama-symbool in het systeemvak draagt dezelfde lijst. Klik erop om elke bot aan het werk te zien en wat hij doet, met dezelfde knoppen: **Stoppen** terwijl hij werkt, **Toestaan** en **Weigeren** als hij om een OK vraagt, en **Openen**. Verzoeken uit andermans uitvoering die jou iets vragen (de routine van een collega) verschijnen hier ook. De tooltip zegt wat het belangrijkst is, en op Linux staat de naam van de bot (of **Wacht op jou**) naast het symbool. **Casama openen** en **Snelle vraag…** staan onderaan.

Op GNOME heeft het symbool een systeemvak nodig om in te staan. Ubuntu levert er een mee als de extensie **Ubuntu AppIndicators**, die uit kan staan: zet hem aan in de app Extensies, of voer `gnome-extensions enable ubuntu-appindicators@ubuntu.com` uit. Standaard GNOME (Fedora en andere) heeft de extensie AppIndicator and KStatusNotifierItem Support nodig. Zonder systeemvak heeft **Wacht op jou** in de zijbalk van de app dezelfde lijst.

## Instellingen

Onder **Instellingen → App**, naast **Openen bij inloggen**:

| Instelling | Wat het doet |
|---|---|
| **Bots tonen in de notch** | Zet de notch uit om alleen het symbool in de menubalk te houden. Standaard aan |
| **De notch openen bij aanwijzen** | Uit: klik op de notch om hem te openen. Standaard aan |

## Privacy

- De notch is nooit te zien in schermafbeeldingen, schermopnames of bij schermdelen, zodat een bot die naar je scherm kijkt zijn eigen verzoek er nooit van afleest.
- Er zijn geen nieuwe rechten voor nodig: geen toegankelijkheidstoegang, geen schermopname, geen invoermonitoring.
- Hij reageert alleen op klikken. Andere apps kunnen niet op zijn knoppen drukken.

## Toegankelijkheid

VoiceOver leest elke rij voor (bot, wat hij doet, hoelang) en elke knop. Met **Beweging verminderen** aan pulseert niets, en de notch opent en sluit met een korte fade in plaats van een veereffect.
