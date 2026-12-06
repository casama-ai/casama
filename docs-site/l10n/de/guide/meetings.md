# Besprechungsnotizen

Casama schickt keinen Bot in deine Anrufe. Stattdessen arbeitet ein Bot mit den Notizen, die deine Meeting-App ohnehin macht, oder mit deinem Kalender und macht daraus eine Zusammenfassung, Entscheidungen und Aufgaben, die du später wiederfindest.

## Eine Notizen-App verbinden

Verbinde die App, die deine Meetings aufzeichnet oder transkribiert, und gib sie dann dem Bot. Diese kommen aus der [offenen Galerie](https://gallery.casama.ai/#app) und lassen sich mit einem Klick verbinden:

| App | Was ein Bot lesen kann |
| --- | --- |
| Fireflies | Meeting-Transkripte und Zusammenfassungen |
| Granola | Besprechungsnotizen und Transkripte |
| Circleback | Besprechungsnotizen und Aufgaben |
| Otter | Meeting-Transkripte und Zusammenfassungen |
| Fathom | Aufnahmen, Notizen und Zusammenfassungen |
| tl;dv | Aufnahmen und Notizen |
| MeetGeek | Aufnahmen und Zusammenfassungen |
| Krisp | Besprechungsnotizen und Transkripte |
| Plaud | Aufnahmen, Transkripte und Zusammenfassungen |

1. Öffne **Einstellungen** → **Integrationen**, wähle den Tab **Durchsuchen** und such nach deiner App.
2. Verbinde sie und wähle, welche Bots sie nutzen dürfen. Siehe [Apps und Verbindungen](/guide/connections).

Du kannst auch einfach einen Bot im Chat bitten, sie zu verbinden; er zeigt dann eine Schaltfläche **Verbinden**.

Ohne Notizen-App kann ein Bot trotzdem mit deinen Kalenderterminen und den Notizen arbeiten, die du ihm schickst.

## Die Notizen des Tages jeden Abend ablegen

Die Routine-Idee **Besprechungsnotizen** erledigt das für dich an jedem Werktag um 18 Uhr:

- Sie sammelt die Notizen des Tages aus deiner verbundenen Notizen-App, sonst aus den heutigen Kalenderterminen und allem, was du dem Bot geschickt hast.
- Für jedes Meeting schreibt sie eine dreizeilige Zusammenfassung, die Entscheidungen und die Aufgaben mit Verantwortlichen und Terminen.
- Sie speichert pro Meeting eine Markdown-Datei im Teamordner `shared/meetings/` und verlinkt sie in ihrer Antwort.
- Sie fragt dich, bevor sie irgendetwas an irgendwen schickt.

So richtest du sie ein:

1. Öffne den Chat des Bots, öffne das Menü **Mehr** und tippe auf **Bot-Profil**, dann auf **Routinen**.
2. Tippe auf **Neue Routine**, dann unter **Ideen** auf **Besprechungsnotizen**.
3. Ändere bei Bedarf die Anweisungen oder die Uhrzeit und tippe dann auf **Erstellen**.

Unter [Routinen](/guide/routines) erfährst du, wie du Routinen bearbeitest, pausierst und beendest.

## Direkt nach jedem Meeting

Eine Meeting-Routine kann auch eine feste Zeit nach dem Ende jedes Meetings laufen, etwa „5 Minuten nach dem Ende jedes Standups“, damit die Notizen fertig sind, solange das Meeting noch frisch ist.

In der App zählen **Termine**-Routinen ab dem Beginn des Meetings (bis zu **15 Min.** danach). Um ab dem Ende zu zählen, erstelle die Routine über die [API](/develop/api) mit `anchor: "end"` in ihrem Kalender-Auslöser:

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

Schick sie an `POST /v1/routines`. `offset_minutes` zählt ab dem Ende, `5` heißt also fünf Minuten nach dem Ende des Meetings. Die anderen Kalenderfilter funktionieren wie in der App. Siehe [Meeting-Auslöser](/guide/routines#meeting-triggers).

## Grenzen

- Casama hat keinen Meeting-Bot, der Anrufen beitritt und sie aufzeichnet. Nutze dafür eine Notizen-App.
- Das Zählen ab dem Ende eines Meetings lässt sich nur über die API einstellen; die App bietet es noch nicht an.
- Die Verbindungen zu Notizen-Apps folgen der öffentlichen Dokumentation der jeweiligen Anbieter und wurden nicht alle mit echten Konten getestet.

## Verwandte Themen

- [Routinen](/guide/routines)
- [Apps und Verbindungen](/guide/connections)
- [Computer](/guide/computers)
- [Bibliothek](/guide/library)
