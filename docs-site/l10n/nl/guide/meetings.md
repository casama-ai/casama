# Vergadernotities

Casama stuurt geen bot mee in je gesprekken. In plaats daarvan werkt een bot met de notities die je vergaderapp al maakt, of met je agenda, en maakt daar een samenvatting, besluiten en actiepunten van die je later kunt terugvinden.

## Een notitie-app koppelen

Koppel de app die je vergaderingen opneemt of uitschrijft en geef hem dan aan de bot. Deze komen uit de [open galerij](https://gallery.casama.ai/#app) en koppel je met één klik:

| App | Wat een bot kan lezen |
| --- | --- |
| Fireflies | Vergadertranscripten en samenvattingen |
| Granola | Vergadernotities en transcripten |
| Circleback | Vergadernotities en actiepunten |
| Otter | Vergadertranscripten en samenvattingen |
| Fathom | Opnames, notities en samenvattingen |
| tl;dv | Opnames en notities |
| MeetGeek | Opnames en samenvattingen |
| Krisp | Vergadernotities en transcripten |
| Plaud | Opnames, transcripten en samenvattingen |

1. Open **Instellingen** → **Koppelingen**, kies het tabblad **Verkennen** en zoek je app.
2. Koppel hem en kies welke bots hem mogen gebruiken. Zie [Apps en koppelingen](/guide/connections).

Je kunt een bot in de chat ook gewoon vragen hem te koppelen; die toont dan een knop **Koppelen**.

Zonder notitie-app kan een bot nog steeds werken met je agenda-afspraken en met notities die je hem stuurt.

## Elke avond de notities van de dag opbergen

Het routine-idee **Vergadernotities** doet dit voor je, elke werkdag om 18:00:

- Het verzamelt de notities van de dag uit je gekoppelde notitie-app, of anders uit de afspraken van vandaag en alles wat je de bot stuurde.
- Voor elke vergadering schrijft het een samenvatting van drie regels, de besluiten en de actiepunten met eigenaren en data.
- Het slaat per vergadering één Markdown-bestand op in de teammap `shared/meetings/` en linkt ze in het antwoord.
- Het vraagt je eerst voordat het iets naar iemand stuurt.

Zo stel je het in:

1. Open de chat van de bot, open het menu **Meer** en tik op **Botprofiel**, en dan op **Routines**.
2. Tik op **Nieuwe routine** en dan op **Vergadernotities** onder **Ideeën**.
3. Pas de instructies of de tijd aan als je wilt en tik op **Aanmaken**.

Zie [Routines](/guide/routines) voor het bewerken, pauzeren en beëindigen van routines.

## Direct na elke vergadering

Een vergaderroutine kan ook een vaste tijd na het einde van elke vergadering draaien, zoals “5 minuten nadat elke stand-up is afgelopen”, zodat de notities klaarstaan terwijl de vergadering nog vers is.

In de app tellen **Vergaderingen**-routines vanaf het begin van de vergadering (tot **15 min** erna). Om vanaf het einde te tellen, maak je de routine via de [API](/develop/api) met `anchor: "end"` op de agenda-trigger:

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Stuur het naar `POST /v1/routines`. `offset_minutes` telt vanaf het einde, dus `5` is vijf minuten nadat de vergadering is afgelopen. De andere agendafilters werken zoals in de app. Zie [Vergadertriggers](/guide/routines#meeting-triggers).

## Beperkingen

- Casama heeft geen vergaderbot die gesprekken binnenkomt en opneemt. Gebruik daarvoor een notitie-app.
- Tellen vanaf het einde van een vergadering stel je alleen via de API in; de app biedt het nog niet aan.
- De koppelingen met notitie-apps volgen de openbare documentatie van elke aanbieder en zijn niet allemaal met echte accounts uitgeprobeerd.

## Gerelateerd

- [Routines](/guide/routines)
- [Apps en koppelingen](/guide/connections)
- [Computers](/guide/computers)
- [Bibliotheek](/guide/library)
