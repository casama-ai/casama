# Von Grok Bot zu Casama wechseln

Dieser Leitfaden ordnet die Konzepte von Grok Bot denen von Casama zu und zeigt, wie du deine Bots umziehst. Am schnellsten geht es, wenn du die Einrichtung jedes Bots in Casama einfügst: Name, Anweisungen, Zeitpläne, Skills und Apps kommen mit, und du meldest dich erneut bei seinen Apps an. Du kannst einen Bot auch von Hand neu aufbauen.

Casama ist nicht mit xAI oder Grok Bot verbunden. Grok Bot ist eine Marke ihres Inhabers.

## Was wem entspricht

| In Grok Bot | In Casama | Mehr dazu |
| --- | --- | --- |
| Ein Bot | Ein Bot, mit eigenen Anweisungen, Modell, Gedächtnis, Skills, Routinen und Computer | [Bots und Modelle](/guide/bots) |
| Ein Cloud-Computer, den sich alle deine Bots teilen | Ein abgeschotteter Linux-Computer für jeden Bot | [Computer](/guide/computers) |
| Zeitpläne und Ereignisse | Routinen: einmalig, wiederkehrend, Termine, Nachrichten, GitHub oder ein Webhook | [Routinen und Auslöser](/guide/routines) |
| Vorlagen und der Vorlagen-Marktplatz | Die offene Galerie, dazu „Als Vorlage teilen“ und „Bot importieren“ | [Vorlagen, Teilen und Import](/guide/sharing) |
| Team-Bots in Slack oder Teams | Chat-Apps, die mit einem Bot verbunden sind, und Workspaces für die Personen | [Chat-Apps](/guide/chat-apps), [Workspaces und Teams](/guide/workspaces) |
| Ein Workflow, den du einmal aufzeichnest | Durch Vormachen beibringen: Zeichne es auf dem Computer des Bots auf, und es wird zu einem Skill | [Durch Vormachen beibringen](/guide/teach) |
| „Vorher fragen“-Regeln | Die Autonomiestufe und die Aktionsregeln eines Bots | [Autonomie und Freigaben](/guide/autonomy) |
| Ein wöchentliches Nutzungskontingent, danach Abrechnung zu Token-Kosten | Credits auf Casama Cloud mit einem Budget pro Durchlauf und pro Tag, oder deine eigenen Modellschlüssel, wenn du selbst hostest | [Nutzung, Budgets und Abos](/guide/usage) |

## Bevor du anfängst

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Wähle, wo Casama läuft.** Casama Cloud hat ein kostenloses Abo, und Bots laufen auf Modellen, die Casama auswählt. Auf deinem eigenen Server bringst du einen Modellschlüssel mit und kannst jeden Anbieter, ein ChatGPT-Abo oder lokale Modelle nutzen. Siehe [Selbst hosten](/self-hosting/) und [Preise](https://casama.ai/pricing).
2. **Sammle, was jeder Bot hat.** Schreib dir aus Grok Bot für jeden Bot die Anweisungen, Zeitpläne, genutzten Apps und die Kanäle auf, in denen er antwortet. Wenn du einen Bot als Vorlage geteilt hast, steckt seine Konfiguration im Vorlagen-Link.
3. **Entferne Secrets aus dem, was du kopierst.** Füge keine Schlüssel oder Passwörter in Anweisungen ein. Casama speichert Zugangsdaten getrennt, und sie reisen nie in einer Vorlage mit.

## Bot-Setup einfügen

1. Wähle in Casama **Hinzufügen**, dann **Agent importieren**, dann **Bot-Setup einfügen**, und wähle **Grok Bot**.
2. **Kopiere** den Prompt und schick ihn an deinen Grok Bot. Er antwortet mit seinem Setup in einem festen Format.
3. Füge die ganze Antwort in Casama ein und wähle **Weiter**.
4. Prüfe Name, Anweisungen, Routinen, Skills und Erinnerungen, entferne das Häkchen bei allem, was du nicht willst, und importiere.

Zeitpläne werden zu Routinen. Ereignisse kommen nicht mit; ein Hinweis nennt für jedes den nächstliegenden Casama-Auslöser. Zeilen, die wie Schlüssel oder Passwörter aussehen, werden entfernt. Unter [Bot-Setup einfügen](/guide/sharing#paste-a-bot-s-setup) findest du das Format und was woraus wird.

Wenn dein Bot nicht im Format antwortet, füge stattdessen seine Anweisungen aus Grok Bot ein: Sie werden zu den Anweisungen des neuen Bots.

## Bots von Hand

1. Wähle in der Seitenleiste **Hinzufügen**, dann **Neuer Bot**.
2. Wähle unter **Persona** einen Ausgangspunkt oder lass es bei **Leer**, und füge dann die Grok-Bot-Anweisungen unter **Anweisungen** ein. Die Galerie hat [Starter-Bots](https://gallery.casama.ai/#bot) für häufige Aufgaben.
3. Gib ihm einen Namen und wähle auf einem selbst gehosteten Server unter **Erweitert** einen Modellschlüssel und ein Modell.
4. Leg fest, wie oft er fragt, bevor er handelt. Neue Bots starten mit **Bei riskanten Aktionen fragen**.

Der wichtigste Unterschied: Jeder Bot hat seinen eigenen Computer. In Grok Bot teilen sich alle Bots einer Person einen Computer und einen Satz Dateien und Anmeldungen. In Casama gehören Computer, Dateien und Anmeldungen eines Bots diesem Bot, und du kannst ihm live zusehen und übernehmen. Bots in einem Workspace ohne eigenen Computer nutzen den Team-Computer des Workspace, von dem es einen pro Workspace gibt. Siehe [Computer](/guide/computers).

Du kannst für jeden Bot in seinem Profil eine Kostengrenze festlegen, pro Durchlauf und pro Tag. Siehe [Bots und Modelle](/guide/bots#budgets-and-run-limits).

## Zeitpläne und Ereignisse werden zu Routinen

Bitte den Bot im Chat („Fasse jeden Werktag um 9:00 meinen Posteingang zusammen“), und er erstellt die Routine selbst, oder öffne das Profil des Bots, dann **Routinen**, dann **Neue Routine**.

- Ein Zeitplan wird zu **Wiederholt sich** oder zu **Einmal** für einen einzelnen Zeitpunkt.
- Ein Ereignis wird zu **Termine** oder **Nachrichten** oder zu einem Webhook- oder GitHub-Auslöser unter **Erweitert**.
- Du kannst eine Routine an einem Datum oder nach einer Anzahl von Durchläufen enden lassen.

Casama verspricht nicht für jeden Ereignistyp von Grok Bot eine exakte Entsprechung. Prüfe jeden anhand der Liste der Auslöser unter [Routinen und Auslöser](/guide/routines). Die Galerie hat Routine-[Ideen](https://gallery.casama.ai/#routine), etwa einen Morgenplan oder einen Wochenrückblick.

## Vorlagen werden zur Galerie

Grok Bot teilt einen Bot als Link, den jemand anderes als Kopie hinzufügt. Casama macht das Gleiche über **Bot-Profil**, dann **Erweitert**, dann **Als Vorlage teilen**: Speichere eine Datei oder kopiere einen Link, gültig für 30 Tage. Die Empfänger sehen, was mitkommt, und importieren es dann. Schlüssel und Anmeldungen kommen nie mit einer Vorlage mit.

Um stattdessen mit einem fertigen Bot, einer Routine, einem Skill oder einer App zu starten, stöbere in der [Galerie](https://gallery.casama.ai). Die passenden Einträge zu den Vorlagen von Grok Bot stehen unter [Grok-Bot-Vorlagen und die Casama-Entsprechungen](https://casama.ai/compare/grok-bot-templates).

## Team-Bots in Slack oder Teams werden zu Chat-Apps

In Casama verbindet eine Chat-App einen Bot mit einem Messaging-Tool: Telegram, E-Mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams oder Discord.

1. Öffne den Bot, dann **Bot-Profil**, **Erweitert**, **Chat-Apps**, **Chat-App verbinden**.
2. Wähle Slack oder Microsoft Teams und füge die Zugangsdaten aus deiner Slack-App oder deinem Azure-Bot ein. Die Chat-App zeigt eine Webhook-Adresse, die du zurück in das Tool einfügst.
3. Füge unter **Erlaubte Absender** die Personen hinzu, die mit dem Bot sprechen dürfen. Bis du das tust, antwortet er niemandem.

Die Slack- oder Teams-App erstellst du selbst, denn Casama installiert keine für dich. Jeder Thread wird zu einer Unterhaltung, die Personen im Workspace auch in der Casama-App sehen. Damit mehrere Personen einen Bot in Casama teilen, lade sie in einen [Workspace](/guide/workspaces) ein: Standardmäßig können dort alle mit einem Bot chatten, und du kannst einen Bot auf ausgewählte Personen beschränken. Die Rollen sind Inhaber, Admin und Mitglied. Du kannst auch mehrere Bots in einen [Gruppenchat](/guide/group-chats) holen.

## Aufgezeichnete Workflows werden zum Beibringen

Grok Bot kann einen Workflow aus einer einzigen Aufzeichnung lernen. Casama kann das auch, bei einem Bot mit Desktop-Computer:

1. Öffne den Computer des Bots, dann **Live-Ansicht öffnen**, dann **Steuerung übernehmen**.
2. Öffne **Mehr**, dann **Aufgabe beibringen**, und erledige die Aufgabe einmal. Markiere alles Sensible als Secret.
3. Tippe auf **Stoppen**. Der Bot entwirft aus deinen Schritten einen Skill, und du prüfst, speicherst und testest ihn.

Du kannst die Schritte auch als Wiedergabe speichern, die ohne das Modell läuft. Siehe [Durch Vormachen beibringen](/guide/teach).

## Die E-Mail-Adresse eines Grok Bots wird zur E-Mail-Adresse eines Bots

Grok Bot gibt jedem Konto eine einzige Adresse, die sich alle seine Bots teilen. Casama gibt jedem Bot seine eigene: Öffne den Bot, dann **Bot-Profil** → **E-Mail-Adresse**, und wähle einen Namen. Mails von dir kommen als Chatnachricht an, auf die der Bot antwortet; Mails von Fremden werden aufbewahrt, lösen aber nichts aus. Adressen mit Pluszeichen (`ada+shop@`) geben jeder Aufgabe ihren eigenen Kanal, und Routinen können sie beobachten. Siehe [Die E-Mail-Adresse eines Bots](/guide/bot-email).

## Was anders ist

- **Modelle.** Auf Casama Cloud wählt Casama das Modell. Auf einem selbst gehosteten Server wählst du es, pro Bot.
- **Hosting.** Grok Bot läuft nur in der Cloud von xAI. Casama läuft auf Casama Cloud oder auf deinem eigenen Computer oder Server (kostenlos für die private Nutzung; eine kostenpflichtige Lizenz für Unternehmen).
- **Ausgaben.** Casama zeigt, was jede Antwort gekostet hat, und ein Durchlauf stoppt, wenn er sein Budget erreicht.
- **Reife.** Casama ist neu und hat eine kleinere Community als Grok Bot.

## Weiter

- Preise im Vergleich: [Grok-Bot-Preise](https://casama.ai/compare/grok-bot-pricing) und [Ist Grok Bot kostenlos?](https://casama.ai/compare/is-grok-bot-free)
- Der vollständige Vergleich: [Casama vs. Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
