# Updates en terugdraaien

Een nieuwe self-hostrelease verschijnt samen met de serverupdates van Casama Cloud, zodat een zelf gehoste server kan draaien wat Cloud draait. Een release zet elke image vast op zijn digest.

## In de desktopapp

De app controleert elke dag of er een nieuwe release is. Is die er, kies dan **Updaten**. Dit gebeurt dan:

1. Er wordt een back-up van de server gemaakt.
2. De nieuwe images worden opgehaald.
3. Databasemigraties worden toegepast en de nieuwe versie start.
4. De app wacht tot de server meldt dat hij gezond is.

Mislukt de gezondheidscontrole, dan gaat de app terug naar de images die je eerder draaide.

## Op een server

```sh
casama selfhost update
```

Het werkt hetzelfde: back-up, ophalen, migreren, starten, gezondheidscontrole, en terug naar de vorige images als de controle mislukt. Je instellingen in `.env` en je data blijven behouden.

Heb je handmatig geïnstalleerd en gebruik je de CLI niet, maak dan eerst een back-up, pak daarna de nieuwere release uit over je installatiemap en voer `./install.sh` opnieuw uit. Dat laat `.env` staan. Op deze manier gaat het niet vanzelf terug naar de oude versie.

Uitvoeringen overleven de herstart. Uitvoeringen die wachten op een goedkeuring, een sleutel of een overname gaan weer verder, en de wachttijd telt niet mee voor de tijdslimiet van een uitvoering.

## Na een update

- Controleer de server met `casama selfhost status` en de beheerconsole.
- Computers nemen nieuwe computerimages over, met hun bestanden en inlogsessies, de volgende keer dat ze in slaap gaan en wakker worden of herstarten.

## Als een update is teruggedraaid

Je server draait weer de vorige versie. Bij terugdraaien komen de vorige images terug, niet de database: databasewijzigingen die de update al heeft doorgevoerd blijven. Start de vorige versie daar niet mee op, herstel dan de back-up van vóór de update (hieronder). Lees de logs, los op wat ze melden en probeer het opnieuw:

```sh
casama selfhost logs migrate api worker
```

De back-up van vóór de update blijft op schijf staan. Wil je ook de data terugzetten, zie dan [Herstellen](/self-hosting/operations#restore).

## Versies

Een versie ziet eruit als `2026.11.26-c20edba`: de datum en de commit waarvan hij is gebouwd. `images.env` in je installatiemap legt vast welke je draait, als `CASAMA_ENGINE_VERSION`. De nieuwste release staat op `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Gerelateerd

- [Onderhoud](/self-hosting/operations)
- [Licenties](/self-hosting/licenses)
- [Problemen oplossen](/self-hosting/troubleshooting)
