# Licenties

Een zelf gehoste Casama-server draait onder een licentiesleutel. Er zijn drie soorten.

| | Persoonlijk | Proef | Zakelijk |
| --- | --- | --- | --- |
| **Voor wie** | Eén persoon, persoonlijk gebruik, op je eigen computer of server | Casama beoordelen voor een bedrijf | Werk en bedrijven |
| **Prijs** | Gratis | Gratis | $29 per actieve gebruiker per maand, of $24 per maand bij jaarlijkse facturering. [Neem contact met ons op](mailto:partners@casama.ai) |
| **Hoe je het krijgt** | Log in met je Casama-account | Vraag het aan op [casama.ai/self-hosted](https://casama.ai/self-hosted); de sleutel komt per e-mail | Schrijf naar [partners@casama.ai](mailto:partners@casama.ai); de sleutel komt per e-mail |
| **Looptijd** | 30 dagen, verlengt zichzelf online | 30 dagen | Volgens afspraak |
| **Mensen** | Eén lid | Bepaald door de sleutel | Actieve gebruikers tot aan het aantal plekken |

## Persoonlijk

De persoonlijke licentie is gratis. Hij is voor één persoon en voor persoonlijk gebruik, niet voor werk of een bedrijf. Hij geldt voor je eigen computer of je eigen server.

Hij bevat wat een Casama Cloud Pro-gebruiker heeft, zonder de modellen van Casama Cloud: één lid, zoveel bots als je machine draait, je eigen providersleutels en OpenAI-compatibele endpoints (ook lokale), en een [Casama Link](/self-hosting/remote-access)-adres.

Werkruimte delen, single sign-on en auditexport hebben een zakelijke licentie nodig. Een tweede persoon uitnodigen vraagt erom.

**Om hem te krijgen** log je in met je Casama-account wanneer je server erom vraagt. In de desktopapp is dit een stap van de installatie. Gebruik op een server de Casama-app die ermee is verbonden, of voer `casama selfhost license personal` uit. Als je nog geen Casama-account hebt, kun je er in dezelfde stap een maken: een persoonlijke licentie aanvragen laat je e-mailadres door de uitnodigingslijst heen.

## Zakelijk

Een bedrijf heeft voor elke actieve gebruiker een betaalde licentie nodig: $29 per actieve gebruiker per maand, of $24 per maand bij jaarlijkse facturering. Een actieve gebruiker is een lid dat de server die maand heeft gebruikt. Schrijf naar [partners@casama.ai](mailto:partners@casama.ai). Een jaarlicentie kan single sign-on, doorsturen van het auditlogboek en een offlinesleutel toevoegen.

### Eerst proberen

Vul je e-mailadres in op [casama.ai/self-hosted](https://casama.ai/self-hosted) en we mailen je een proefsleutel voor 30 dagen. De sleutel koppelt zich de eerste keer dat hij verlengt aan je server.

### Plekken

Een zakelijke licentie telt actieve gebruikers. Als elke plek bezet is, mislukt het toevoegen van een lid met `license_seats` totdat je meer plekken hebt of iemand verwijdert.

### Offlinesleutels

Een offlinesleutel, onderdeel van een jaarlicentie, verlengt niet online. Voer hem in zoals elke andere sleutel. Vraag een nieuwe aan voordat hij verloopt.

## Een sleutel invoeren

Doe een van deze dingen:

- Open de Casama-app die met je server is verbonden en kies ervoor een zakelijke sleutel in te voeren.
- Voer `casama selfhost license` uit op de server.
- Zet hem in `.env` als `CASAMA_LICENSE_KEY` en voer dan `casama selfhost up` uit.

Zolang een server geen licentie heeft, kan iedereen die erbij kan de eerste invoeren. Daarna kan alleen een eigenaar van de instantie hem wijzigen. Een sleutel die je in de app of met de CLI instelt, wordt in de database opgeslagen en gaat voor op die in `.env` als hij nieuwer is.

## Verlenging

Persoonlijke en proefsleutels gelden 30 dagen. Vanaf dag 20 verlengt de server ze op de achtergrond bij `api.casama.ai`. Daarvoor is af en toe uitgaand HTTPS nodig. De verlenging verstuurt alleen wat [Wat naar huis gaat](/self-hosting/what-goes-home) opsomt.

## Als een licentie afloopt

Je gegevens worden nooit vergrendeld. Inloggen, lezen, exporteren en back-ups blijven werken.

| Wanneer | Wat er gebeurt |
| --- | --- |
| Vóór het verloopt | Alles werkt |
| 14 dagen na het verlopen (respijtperiode) | Alles werkt, en een banner zegt hoe je kunt verlengen |
| Na de respijtperiode | Nieuwe uitvoeringen van bots stoppen met `license_expired`. Lezen, exporteren en back-ups blijven werken |

Verleng of voer een nieuwe sleutel in en bots werken weer.

## Verhuizen naar een nieuwe computer

Je krijgt één persoonlijke licentie per account. Om te verhuizen installeer je Casama op de nieuwe computer of server en log je in met hetzelfde Casama-account. De licentie verhuist daarheen en de oude server stopt met verlengen. De sleutel van de oude server geldt tot hij verloopt, daarna gaat de respijtperiode in.

Om je gegevens mee te nemen, [maak je een back-up](/self-hosting/operations#back-up-your-server) van de oude server en herstel je die op de nieuwe.

## Je licentie controleren

De app toont de status van de licentie. `casama selfhost license` toont hem in een terminal. De server antwoordt ook zonder inloggen:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Het geeft de status terug (`setup`, `active`, `grace` of `expired`), de editie, wanneer de sleutel verloopt, wanneer de respijtperiode eindigt, de leden en plekken, en de engineversie.

## Voorwaarden

De licentie staat niet toe de licentiecontrole te verwijderen of te omzeilen, een sleutel te delen, of de engine als gehoste dienst aan anderen aan te bieden. De volledige voorwaarden komen bij de licentie, en [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) noemt wat open source is.

## Gerelateerd

- [Zelf hosten](/self-hosting/)
- [Updates en terugdraaien](/self-hosting/updates)
- [Wat naar huis gaat](/self-hosting/what-goes-home)
