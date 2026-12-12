# Installeren op je computer

De Casama-desktopapp kan met één klik een server op je eigen computer draaien. Je hebt geen terminal nodig. Een persoonlijke licentie is gratis voor persoonlijk gebruik door één persoon; voor werkgebruik heb je een [zakelijke licentie](/self-hosting/licenses) nodig.

<ReelEmbed id="i3b" />

## Welke apps dit kunnen

| App | Uitvoeren op deze computer |
| --- | --- |
| Mac, gedownload van [casama.ai/download](https://casama.ai/download) | Ja |
| Windows-desktopapp | Ja |
| Linux-desktopapp | Ja |
| Mac App Store | Nee |
| iPhone, iPad, Android, web | Nee. Ze verbinden met je server, zie [Je server op je telefoon gebruiken](/self-hosting/remote-access) |

## Wat je nodig hebt

- **Docker.** Docker Desktop op een Mac of op Windows (Windows gebruikt WSL 2), of Docker met Compose v2 op Linux. De app helpt je bij het installeren.
- **Ongeveer 10 GB vrije schijfruimte.** De eerste download is ongeveer 2,5 GB; met wat die uitpakt nemen de images ongeveer 10 GB in beslag. De bestanden van je bots nemen na verloop van tijd meer in.
- **8 GB geheugen of meer.** Reken op ongeveer 2 GB voor elke computer die draait.
- **Een Casama-account**, voor je gratis persoonlijke licentie.
- **Een model:** je eigen providersleutel, of een model dat je zelf draait, zoals een in Ollama.

## Instellen

1. Open de app. Kies op het inlogscherm **Uitvoeren op deze Mac** (**Uitvoeren op deze computer** op Windows en Linux).
2. **Docker.** De app zoekt naar Docker. Als het ontbreekt, wijst hij je naar het installatieprogramma. De installatie gaat verder zodra Docker draait.
3. **Server.** De app downloadt de nieuwste zelfhost-release, schrijft de instellingen en nieuwe geheimen, haalt de images op en start de server. De eerste start duurt een paar minuten.
4. **Licentie.** Log in met je Casama-account om je gratis persoonlijke licentie te krijgen. Heb je een zakelijke sleutel, voer die dan in.
5. **Account en model.** Maak het account aan dat je op deze server gebruikt en voeg daarna een modelsleutel of een lokaal modeladres toe.
6. **Telefoon (optioneel).** Zet [Casama Link](/self-hosting/remote-access) aan en scan de code met je telefoon.

De server luistert alleen op deze computer. Als een poort die hij nodig heeft bezet is, kiest de app een andere.

Als Docker op Linux draait maar je gebruiker het niet mag gebruiken, voer dan `sudo usermod -aG docker $USER` uit en log daarna uit en weer in.

## In plaats daarvan vanuit de terminal uitvoeren

De CLI installeert dezelfde release:

```sh
casama selfhost install --local
```

Zie [Installeren op een server](/self-hosting/server) voor elke stap.

## Houd het up-to-date

De app controleert elke dag op een nieuwe release. **Bijwerken** maakt een back-up, installeert de nieuwe versie en gaat terug naar de oude als de nieuwe niet goed start. Zie [Updates en terugdraaien](/self-hosting/updates).

## Gerelateerd

- [Zelf hosten](/self-hosting/)
- [Licenties](/self-hosting/licenses)
- [Je server op je telefoon gebruiken](/self-hosting/remote-access)
- [Wat naar huis gaat](/self-hosting/what-goes-home)
- [Probleemoplossing](/self-hosting/troubleshooting)
