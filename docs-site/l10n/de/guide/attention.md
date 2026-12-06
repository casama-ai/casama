# Benachrichtigungen und Aufmerksamkeit

Bots sagen dir Bescheid, wenn sie eine Entscheidung brauchen, wenn Arbeit erledigt ist und wenn ihnen etwas auffällt. Casama entscheidet, wie laut: eine Push-Benachrichtigung jetzt, ein Push später oder ein leiser Hinweis in deinem Posteingang, der auf dein nächstes Briefing wartet. Auf dieser Seite legst du Ruhezeiten fest, wählst, welche Bots dich unterbrechen dürfen, und erfährst, warum dein Telefon bei einer Nachricht vibriert hat oder eben nicht.

## Wo Benachrichtigungen landen

Jede Benachrichtigung landet an einer von drei Stellen oben in **Chats**:

| Wo | Was dort steht |
| --- | --- |
| Der Chat eines Bots | Was ein Bot dir mitteilt: Briefings, Ergebnisse von Routinen, Vorschläge und seine Antworten landen in deinem Chat **Allgemein** mit ihm (oder in dem Thema, zu dem sie gehören). Wenn du den Chat öffnest, werden sie als gelesen markiert. |
| **Braucht dich** | Freigaben, Übernahme- und Geheimnisanfragen, Vorschläge und Skill-Ideen über all deine Bots hinweg. Erscheint nur, solange etwas wartet. Siehe [Autonomie und Freigaben](/guide/autonomy). |
| **Updates** | Workspace-Hinweise, die zu keinem Chat gehören (jemand ist beigetreten, verpasste Anrufe, Empfehlungen, Server-Warnungen), und die Seiten, die deine Bots veröffentlicht haben. Alles, was Bots erstellen, findest du auch in der [Bibliothek](/guide/library). |

Tippe in **Updates** auf **Alle als gelesen markieren**, um den Zähler für Ungelesenes zu leeren. Freigaben, Übernahmeanfragen und Geheimnisanfragen werden automatisch als gelesen markiert, sobald jemand sie beantwortet, und wenn du den Chat eines Bots öffnest, werden seine Ergebnisse als gelesen markiert.

Gehörst du zu mehreren Workspaces, zeigt der Workspace-Wechsler einen Punkt, wenn ein anderer Workspace offene Freigaben oder ungelesene Benachrichtigungen hat.

## Push-Benachrichtigungen aktivieren

Sobald die App dir zum ersten Mal etwas Wichtiges mitzuteilen hat, zeigt sie **Benachrichtigungen aktivieren**.

1. Tippe auf **Einschalten**.
2. Erlaube Benachrichtigungen in der Abfrage deines Systems.

Tippe auf **Nicht jetzt**, um das zu überspringen; die App fragt später noch einmal.

Push funktioniert in den Apps für iOS, Android und macOS sowie in der Web-App, wenn der Build des Servers Web-Push enthält. Die Apps für Windows und Linux zeigen Systembenachrichtigungen, solange Casama läuft, im Fenster oder in der Taskleiste. Sie haben keinen Push-Dienst, also kommt nichts an, während die App geschlossen ist.

Benachrichtigungen gehen an das Konto, das auf dem Telefon angemeldet ist. Meldest du dich ab, bekommt das Telefon keine Benachrichtigungen des alten Kontos mehr; meldet sich jemand an, bekommt es sofort deren Benachrichtigungen, ohne dass die App neu gestartet werden muss.

Solange die App vor dir geöffnet ist, vibriert nichts. Stattdessen zeigt ein Banner oben in der App, was angekommen ist, mit **Prüfen** für etwas, das dich braucht, und **Öffnen** für eine Antwort.

## Wenn ein Bot antwortet

Frag einen Bot etwas, verlass den Chat oder sperr dein Telefon, und du bekommst eine Benachrichtigung, sobald die Antwort fertig ist. Sie zeigt den Anfang der Antwort, und ein Tippen darauf öffnet den Chat. Konnte der Bot nicht fertig werden, steht in der Benachrichtigung **Nicht abgeschlossen** und der Grund.

- Nur für Dinge, die du in einem Chat gefragt hast (oder indem du einen Bot erwähnt hast), und nur, wenn der Bot mindestens 10 Sekunden gebraucht hat. Eine schnelle Antwort kommt, während du noch hinschaust.
- Nie für den Chat, den du gerade offen hast, auf keinem deiner Geräte. Ist der Chat auf deinem Mac offen, bleibt auch dein Telefon still.
- Eine Benachrichtigung pro Chat: Eine neuere Antwort ersetzt die ältere, und wenn du den Chat öffnest, verschwindet sie.
- Antworten zählen nicht zum Tageslimit eines Bots, da du sie angefragt hast. Ruhezeiten halten sie trotzdem zurück, und eine Antwort, die du bis dahin schon gelesen hast, wird gar nicht gepusht.
- In einem geteilten Chat bekommt nur die Person die Benachrichtigung, die gefragt hat.
- Antworten in Chat-Apps wie Telegram oder Slack kommen von diesen Apps, nicht von Casama.

Damit der Antworttext nicht auf deinem Sperrbildschirm erscheint, schalte **Antworttext verbergen** ein (siehe unten). Die Benachrichtigung sagt dann nur, welcher Bot geantwortet hat.

## Wählen, was gepusht wird

Öffne **Einstellungen** und tippe unter **App** auf **Benachrichtigungen**. Jede Art hat einen eigenen Schalter. Eine ausgeschaltete Art landet trotzdem in der App; sie vibriert nur nicht.

| Art | Was sie umfasst |
| --- | --- |
| **Antworten** | Antwort fertig und nicht abgeschlossen |
| **Braucht dich** | Freigaben, Passwörter und Übernahmen, auf die deine Bots warten, sowie verpasste Anrufe. Ist das aus, warten Bots, bis du die App öffnest. |
| **Routinen und Briefings** | Ergebnisse von Routinen, dein Morgen-Briefing und Nachrichten, die ein Bot dir schickt |
| **Vorschläge und Meldungen** | Was deine Bots dir anbieten |
| **Konto** | Niedriger Credit-Stand, Projekte, Casama Link und dein Server |

Unter Android ist jede Art außerdem ein eigener Benachrichtigungskanal, sodass du Ton oder Wichtigkeit in den Systemeinstellungen ändern kannst.

## Direkt in der Benachrichtigung freigeben

Benachrichtigungen zu Freigaben haben auf iPhone, Mac und Android die Tasten **Freigeben** und **Ablehnen**. Du musst das Gerät zuerst entsperren. Die App öffnet sich bei der Freigabe und zeigt die Antwort. Freigaben mit hohem Risiko haben nur **Prüfen**, das sie öffnet, damit du zuerst alles lesen kannst.

Auf einer Watch heißen die Tasten **Erlauben** und **Ablehnen** und funktionieren ohne das Telefon: siehe [Casama auf der Apple Watch](./apple-watch) und [Casama auf Wear OS](./wear-os).

::: tip Selbst hosten
Push braucht ein Firebase-Projekt: Der Server braucht dessen Dienstkonto, und die Apps müssen mit demselben Projekt gebaut sein. Ohne funktioniert der Posteingang in der App trotzdem. Siehe [Konfiguration](/self-hosting/configuration).
:::

## Ruhezeit festlegen

Die Ruhezeit hält Pushes über Nacht zurück (oder wann immer du willst). Die App füllt sich trotzdem; die Pushes kommen, wenn das Zeitfenster endet. Sie ist **standardmäßig an, von 22:00 bis 07:00 Uhr** in deiner Zeitzone, die deinem Telefon folgt. Bots führen in dieser Zeit auch ihre geplanten Meldungen nicht aus; dein Morgen-Briefing fasst die Nacht zusammen.

So änderst du sie:

1. Öffne **Einstellungen** und tippe unter **App** auf **Ruhezeit**.
2. Schalte die Ruhezeit ein oder aus.
3. Leg **Von** und **Bis** fest. Das Zeitfenster darf über Mitternacht gehen, zum Beispiel 22:00 bis 07:00 Uhr.
4. Tippe auf **Speichern**.

Wenn die Ruhezeit endet, sendet Casama die Pushes, die gewartet haben, außer denen, die du in der App schon gelesen hast.

### Pro Bot wählen

1. Öffne den Chat des Bots, tippe auf seinen Namen und dann auf **Benachrichtigungen von diesem Bot**. Du kannst den Bot auch bitten, leiser zu sein; leiser stellen kann er sich sofort, aber bevor er zu deinen üblichen Zeiten zurückkehrt, fragt er dich.
2. Wähle eine Option:

| Option | Was sie bewirkt |
| --- | --- |
| **Meiner Ruhezeit folgen** (Standard) | Nutzt deine Ruhezeit aus den Einstellungen |
| **Mich immer benachrichtigen** | Dieser Bot pusht auch während deiner Ruhezeit |
| **Eigene Ruhezeit** | Dieser Bot nutzt sein eigenes Zeitfenster statt deines |

Diese Einstellungen gelten nur für dich. Andere im Workspace legen ihre eigenen fest.

## Was dich unterbricht und wann

Benachrichtigungen fallen in drei Gruppen.

**Dringende kommen sofort**, auch während der Ruhezeit:

- Freigaben aus einem Chat oder Sprachanruf, weil im Gespräch jemand wartet.
- Verpasste Anrufe von einem Bot.
- Proaktive Nachrichten, die ein Bot als dringend markiert hat, etwa ein dringender Vorschlag.

**Direkte Updates folgen der Ruhezeit**: Freigaben aus Routinen und anderer Hintergrundarbeit, Nachrichten, die ein Bot dir schickt, Übernahme- und Geheimnisanfragen und Ähnliches. Sie kommen sofort oder wenn deine Ruhezeit endet.

**Proaktive Nachrichten folgen Aufmerksamkeitsregeln.** Das sind Nachrichten, um die du in dem Moment nicht gebeten hast: Ergebnisse von Routinen, Vorschläge aus Meldungen und Ähnliches. Der Push zu einem Vorschlag kommt vom Bot, in seinen eigenen Worten („Soll ich dir für 19 Uhr eine Fahrt zur Show buchen?“), und manche warten bis zu dem Zeitpunkt, an dem sie wichtig werden, etwa eine Stunde vor einem Termin. Jede hat eine Dringlichkeit:

| Dringlichkeit | Was passiert |
| --- | --- |
| Dringend | Kommt sofort, auch während der Ruhezeit |
| Normal | Wird gepusht, außer du bist beschäftigt (siehe unten). Während der Ruhezeit wartet der Push, bis das Zeitfenster endet. |
| Niedrig | Wird nie gepusht. Wartet in deinem Posteingang auf dein nächstes Briefing. |

## Aufmerksamkeitsregeln: wenn du beschäftigt bist

Eine proaktive Nachricht mit normaler Dringlichkeit wird nicht gepusht, solange einer dieser Punkte zutrifft. Sie landet stattdessen in deinem Posteingang und wartet auf dein nächstes Briefing.

| Du bist beschäftigt, wenn | Woher Casama das weiß |
| --- | --- |
| Ein Fokus aktiv ist | Das letzte Fokus-Ereignis deiner Geräte in den letzten 12 Stunden ist „an“ |
| Du fährst | Das letzte Fahr-Ereignis in den letzten 3 Stunden ist „an“ |
| Du in einem Meeting bist | Ein Termin mit Uhrzeit in dem Kalender, den du von deinen Geräten teilst, findet gerade statt |
| Der Bot heute genug gesagt hat | Dieser Bot hat heute schon 5 nicht dringende Pushes gesendet, in deiner Zeitzone (das Morgen-Briefing zählt nicht) |

Fokus-, Fahr- und Kalenderdaten stammen aus dem, was du unter **Einstellungen → Erweitert → Geräteverbindungen** teilst. Siehe [Deine Geräte](/guide/devices). Das Tageslimit gilt pro Bot, damit ein gesprächiger Bot nicht das Kontingent eines anderen aufbraucht.

### Dein Briefing bringt mit, was gewartet hat

Dein Morgen-Briefing kommt aus den **Meldungen** eines Bots (in seinem **Bot-Profil**). Wenn ein Briefing läuft, enthält es die Nachrichten, die in den letzten 36 Stunden gewartet haben, jeweils mit dem Grund, warum sie gewartet haben, damit nichts verloren geht. Siehe [Routinen](/guide/routines).

## Warum sehe ich das?

Proaktive Nachrichten im Posteingang haben eine Info-Taste. Tippe darauf, um **Warum sehe ich das?** zu öffnen. Dort siehst du:

- Die Regel, die sie gesendet hat: eine Routine und ihr Auslöser in Worten (zum Beispiel „wenn du zu Hause ankommst“), dein Morgen-Briefing oder ein Vorschlag aus einer Meldung.
- **Genutzt:** die Arten von Gerätedaten, die der Bot angesehen hat, falls welche.
- **Dringlichkeit:** niedrig, normal oder dringend.
- Warum sie gewartet hat, falls ja. Zum Beispiel: „Sie hat gewartet, während du in einem Meeting warst, und kam mit deinem Briefing.“

Willst du weniger von einem Bot hören, tippe auf **Weniger davon**. Der Bot speichert eine angeheftete Vorliebe, solche Nachrichten nur zu senden, wenn sie wirklich wichtig sind, oder sie in dein Briefing aufzunehmen. Das kannst nur du für deine eigenen Benachrichtigungen tun.

## Monatliche E-Mail von Casama

Auf Casama Cloud kannst du höchstens eine E-Mail pro Monat darüber bekommen, was neu ist und was als Nächstes in Casama kommt. Sie ist aus, solange du sie nicht einschaltest.

1. Öffne **Einstellungen** und suche unter **App** nach **Monatliche E-Mail von Casama**.
2. Schalte sie ein oder aus.

Du kannst auch beim Erstellen eines Kontos das Kästchen ankreuzen oder die kleine Karte über deinen Chats beantworten. Jede E-Mail hat einen Link zum Abbestellen, und wenn du dort abbestellst, wird auch der Schalter in der App ausgeschaltet. Wenn du dein Konto löschst, wirst du von der Liste genommen. Selbst gehostete Server zeigen die Option nicht.

## Grenzen

- Die Ruhezeit folgt der Zeitzone, die deine Geräte melden. Die App speichert sie nach der Anmeldung und jedes Mal, wenn du sie wieder öffnest. Öffne die App nach einer Reise also einmal, damit deine Ruhezeit, dein Briefing und die Routinen in deiner alten Zone in die neue wechseln.
- Nachrichten, die auf ein Briefing warten, werden nur über ein Briefing zugestellt. Hat kein Bot **Meldungen** eingeschaltet, bleiben sie ohne Push in deinem Posteingang.
- Fokus und Fahren brauchen ein Gerät, das sie meldet. Unter [Deine Geräte](/guide/devices) steht, welche Plattformen das tun.
- Unter Windows und Linux erscheinen Benachrichtigungen nur, solange Casama läuft (im Fenster oder in der Taskleiste). Sie haben keine Tasten zum Freigeben oder Ablehnen.
- Das Kennzeichen am App-Symbol (iPhone und Mac) zählt, was auf dich wartet: Freigaben, Übernahmen und ungelesene Benachrichtigungen.

## Verwandte Themen

- [Autonomie, Freigaben und Aktionsregeln](/guide/autonomy)
- [Routinen](/guide/routines)
- [Deine Geräte](/guide/devices)
- [Sprache](/guide/voice)
