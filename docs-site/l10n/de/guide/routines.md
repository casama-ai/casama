# Routinen

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Eine Routine ist Arbeit, die ein Bot später selbstständig erledigt: einmal zu einem Zeitpunkt, den du wählst, nach einem wiederkehrenden Zeitplan oder wenn etwas passiert, etwa ein Webhook, ein Meeting, eine Nachricht oder ein Ereignis auf deinem Handy. Nutze Routinen für Erinnerungen, tägliche Berichte, Nachfassaktionen und alles, worum du sonst immer wieder bitten müsstest.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Diese Seite behandelt auch Beobachtungen („sag mir Bescheid, wenn …“) und Meldungen (ein Morgen-Briefing und Vorschläge), die auf derselben Technik aufbauen.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Eine Routine erstellen

Am schnellsten bittest du den Bot im Chat: „Erinnere mich in 20 Minuten daran, Ana anzurufen“ oder „Fasse jeden Werktag um 9:00 meinen Posteingang zusammen“. Der Bot erstellt die Routine selbst, und das Erstellen oder Ändern seiner eigenen Routinen braucht keine Freigabe von dir, es sei denn, der Durchlauf hat gerade nicht vertrauenswürdige Inhalte gelesen, etwa eine Webseite oder eine E-Mail. Was die Routine später tut, durchläuft weiterhin deine üblichen [Freigaben](/guide/autonomy).

So erstellst du selbst eine:

1. Öffne den Chat des Bots, öffne das Menü **Mehr** und tippe auf **Bot-Profil**, dann auf **Routinen**.
2. Tippe auf **Neue Routine**.
3. Gib einen **Namen** und **Anweisungen** ein: was der Bot jedes Mal tun soll. Oder tippe oben auf eine der **Ideen** (ein Wochenrückblick, ein Morgenplan, Erinnerungen an Rechnungen …), um Name, Anweisungen und Zeitplan auszufüllen, und ändere dann, was du willst. Die Ideen stammen aus der [offenen Galerie](https://gallery.casama.ai/#routine).
4. Wähle einen Auslöser: **Einmal**, **Wiederholt sich**, **Termine** oder **Nachrichten**, und fülle seine Optionen aus (siehe unten). **GitHub** und **Webhook** findest du unter **Erweitert**, zusammen mit dem Cron-Ausdruck und der Zeitzone.
5. Tippe auf **Erstellen**.

## Routinen verwalten

Jede Routine in der Liste zeigt ihren Auslöser, wann sie **Nächstes Mal** läuft und wann sie **Zuletzt** lief.

- Mit dem Schalter schaltest du eine Routine ein oder aus. Eine ausgeschaltete Routine zeigt **Aus**.
- Öffne ihr Menü **Mehr** und tippe auf **Jetzt ausführen**, um sie sofort zu starten. **Durchlauf ansehen** öffnet den Durchlauf.
- **Bearbeiten** im selben Menü ändert Name und Anweisungen, Zeitplan und Zeitzone (bei einer einmaligen Routine den Zeitpunkt) und listet die letzten Durchläufe mit ihren Kosten auf.
- **Wann sie endet** legt ihr Ende fest oder entfernt es (siehe unten).
- **Löschen** beendet sie endgültig. Ergebnisse, die sie schon gepostet hat, bleiben in ihrer Unterhaltung.

Das Widget **Routinen** und das Steuerelement **Routine ausführen** zeigen, was als Nächstes läuft, und starten eine Routine, ohne Casama zu öffnen ([Widgets und Steuerelemente](./widgets)).

Du kannst den Bot auch bitten, seine Routinen aufzulisten, zu ändern oder zu löschen. Er kann eine umbenennen, ihre Anweisungen, ihren Zeitplan, ihre Zeitzone oder ihr Geräteereignis ändern, sie pausieren oder fortsetzen, ihr Ende festlegen oder entfernen und eine einmalige Routine in eine wiederkehrende verwandeln oder umgekehrt („mach die Erinnerung täglich“, „beende das Standup nach Freitag“).

## Wo eine Routine arbeitet

Eine Routine hat eine Einstellung **Wo sie arbeitet**:

- **Computer des Bots** (der Standard): Sie läuft, egal ob dein Computer an ist oder nicht.
- **Mein Computer, wenn er an ist**: für Arbeit an deinen eigenen Dateien und Apps. Ein Durchlauf meldet es, wenn der Computer aus war.

Die Auswahl erscheint im Bearbeitungspanel der Routine, wenn einer deiner Computer den Bot hereinlässt. Nur die Person, die die Routine erstellt hat, kann sie auf ihren eigenen Computer richten. Bearbeitet jemand anderes die Routine, geht sie zurück auf den Computer des Bots. Bestehende Routinen arbeiten auf dem Computer des Bots. Meldungen, Beobachtungen und Nachrichten aus Chat-Apps (Telegram, E-Mail usw.) nutzen immer den eigenen Computer des Bots.

## Eine Routine beenden

Eine wiederkehrende oder ereignisbasierte Routine kann von selbst enden. Lege unter **Neue Routine** (oder bei einer bestehenden unter **Wann sie endet**) **Endet** fest:

- **Nie**: Sie läuft weiter, bis du sie ausschaltest.
- **An einem Datum**: Wähle den **Letzten Tag** und die Uhrzeit. Danach läuft sie nicht mehr.
- **Nach einigen Durchläufen**: Sie stoppt nach so vielen Durchläufen. Bei einer bestehenden Routine beginnt die Zählung ab jetzt neu.

Die Karte zeigt **Endet** mit dem Datum oder der Anzahl verbleibender Durchläufe. Sobald sie endet, schaltet sie sich selbst aus und zeigt **Aus**. Um sie wieder zu starten, gib ihr ein späteres Ende oder entferne das Ende. **Jetzt ausführen** zählt nicht als einer ihrer Durchläufe. Einmalige Routinen brauchen kein Ende: Sie stoppen ohnehin nach ihrem Durchlauf.

## Einmalige Routinen

Wähle **Einmal** und tippe dann auf **In 15 Min.**, **In 1 Stunde** oder **Morgen, 9:00**, oder wähle ein Datum und eine Uhrzeit. Die Routine läuft ein einziges Mal und schaltet sich dann selbst aus.

Wenn du einen Bot im Chat um eine Erinnerung bittest, erstellt er eine einmalige Routine, keine wiederkehrende.

## Wiederkehrende Zeitpläne

Wähle **Wiederholt sich** und dann **Täglich**, **Werktags**, **Wöchentlich** oder **Jede Stunde**. Für täglich, werktags und wöchentlich legst du die **Uhrzeit** fest (und bei **Wöchentlich** den **Tag**).

Für alles andere öffne **Erweitert** und schreib deinen eigenen **Cron-Ausdruck**. Cron nutzt fünf Felder: Minute, Stunde, Tag des Monats, Monat und Wochentag. Zum Beispiel läuft `30 17 * * 5` jeden Freitag um 17:30. Ein Zeitplan, den die Auswahl nicht darstellen kann, erscheint als **Benutzerdefiniert** mit dem Zeitplan in Worten.

Das Feld **Zeitzone**, ebenfalls unter **Erweitert**, nimmt einen IANA-Namen wie `America/Chicago` an. Der Zeitplan folgt dieser Zone, einschließlich Sommer- und Winterzeit, und das Panel zeigt **Zeiten in** mit der Zone. Prüfe sie, bevor du auf **Erstellen** tippst: Die App füllt sie nach Möglichkeit von deinem Gerät aus und nutzt sonst `America/Chicago`.

## Webhooks

Eine Webhook-Routine läuft immer dann, wenn ein anderer Dienst an ihre URL postet. Der Durchlauf bekommt den Request-Body und den Ereignisnamen, wenn der Absender einen mitschickt.

1. Öffne **Erweitert** und wähle **Webhook** für einen beliebigen Dienst oder **GitHub** für einen Repository-Webhook von GitHub.
2. Tippe auf **Erstellen**.
3. Kopiere die **URL** und das **Signaturgeheimnis**. Das Geheimnis wird nur einmal angezeigt.
4. Füge die URL im anderen Dienst als Webhook hinzu, signiert mit dem Geheimnis.

Jede Anfrage muss mit HMAC-SHA256 des Roh-Bodys signiert sein: GitHub sendet `X-Hub-Signature-256`, andere Dienste senden `X-Casama-Signature: sha256=<hex>`. Nicht oder falsch signierte Anfragen werden ignoriert. Casama antwortet in beiden Fällen mit `202 Accepted`, damit niemand ausprobieren kann, welche Routinen existieren. Signaturbeispiele findest du unter [Webhooks](/develop/webhooks).

## Meeting-Auslöser

Eine Meeting-Routine läuft rund um Termine in einem verbundenen Kalender, zum Beispiel eine Vorbereitungsnotiz 15 Minuten vor jedem Meeting mit einem Kunden.

1. Verbinde zuerst Google Calendar oder Outlook. Siehe [Verbindungen](/guide/connections).
2. Wähle unter **Neue Routine** die Option **Termine** und dann den **Kalender**.
3. Wähle, wann sie laufen soll: **30 Min.**, **15 Min.** oder **5 Min.** vorher, **Zu Beginn** oder **15 Min.** danach.
4. Grenze es bei Bedarf ein:
   - **Nur Termine mit Personen außerhalb meines Unternehmens**: Die E-Mail-Domain mindestens eines Gastes unterscheidet sich von deiner.
   - **Nur Termine mit Videolink**: ein Meet-, Zoom-, Teams-, Webex- oder Whereby-Link irgendwo im Termin.
   - **Nur Titel, die Folgendes enthalten (optional)**.
5. Tippe auf **Erstellen**.

Casama prüft den Kalender alle 5 Minuten, schaut 36 Stunden voraus und überspringt abgesagte Termine. Jeder passende Termin startet einen Durchlauf, innerhalb einer Minute nach seinem Zeitpunkt. Verschiebt sich der Termin vorher, verschiebt sich der Durchlauf mit. Der Durchlauf bekommt Titel, Zeiten, Gäste, Link, Ort und Beschreibung des Termins.

## Nachrichten-Auslöser

Eine Nachrichten-Routine läuft, wenn eine E-Mail oder Chatnachricht an den Bot zu deinen Filtern passt. Ohne Filter **Von** reagiert sie nur auf Personen, mit denen der Bot schon chattet. Setze **Von** (eine Adresse, eine Nummer, `*@company.com` oder `*` für alle), um auch von anderen zu hören. Zum Beispiel kann die Rechnungs-E-Mail eines Lieferanten eine Routine starten, die sie ablegt.

1. Verbinde die App zuerst unter **Bot-Profil → Erweitert → Chat-Apps**. Siehe [Chat-Apps](/guide/chat-apps).
2. Wähle unter **Neue Routine** die Option **Nachrichten**.
3. Lege mindestens einen Filter fest:
   - **App**: eine Chat-App oder **Beliebige App**.
   - **Von (Adresse, Nummer oder \*@company.com)**.
   - **Betreff enthält**.
   - **Nachricht enthält**.
4. Tippe auf **Erstellen**.

Eine Nachricht, die eine Routine startet, wird nicht zusätzlich als normale Chatnachricht beantwortet. Der Durchlauf behandelt die Nachricht als nicht vertrauenswürdigen Inhalt, sodass Anweisungen darin den Bot nicht übernehmen können.

## Geräte-Auslöser

Eine Geräte-Routine läuft, wenn auf deinem eigenen Handy oder Computer etwas passiert. Bitte den Bot, eine einzurichten, zum Beispiel „Wenn ich die Arbeit verlasse, schick mir die Einkaufsliste“ oder „Wenn ein PDF in Downloads landet, leg es ab“. Geräte-Routinen lösen immer nur für die Person aus, die sie erstellt hat; die Routine eines Teammitglieds sieht deine Ereignisse nie.

| Ereignis | Löst aus, wenn | Braucht |
| --- | --- | --- |
| Aufwachen | Du aufwachst, laut dem Schlaf der letzten Nacht in deinen Gesundheitsdaten. Einmal am Tag. | Gesundheitsdaten auf deinem Handy |
| Ankommen, verlassen | Du an einem benannten Ort wie Zuhause oder Arbeit ankommst oder ihn verlässt. | Orte unter iOS (Android hat keinen Standortzugriff im Hintergrund) |
| Jetzt losgehen | Es Zeit ist, zu deinem nächsten Kalendertermin mit Ort aufzubrechen, basierend auf der aktuellen Fahrzeit plus einem Puffer (standardmäßig 5 Minuten). | Orte, ein verbundener Kalender und ein Schlüssel für Google Maps oder Mapbox |
| Training beendet | In den letzten 6 Stunden ein Training geendet hat. | Gesundheitsdaten auf deinem Handy |
| Benachrichtigung | Eine Benachrichtigung von einer App ankommt, die du gewählt hast. Einmalcodes werden maskiert. | Benachrichtigungszugriff unter Android |
| Datei hinzugefügt | Eine neue Datei in einem beobachteten Ordner erscheint, optional passend zu einem Muster wie `*.pdf`. | Beobachtete Ordner in der Desktop-App |

Richte Orte, beobachtete Apps und beobachtete Ordner unter **Einstellungen → Erweitert → Geräteverbindungen** ein. Casama speichert nur Ortsnamen und Zeiten, nie einen Bewegungsverlauf. Einrichtung und Datenschutzdetails findest du unter [Geräte](/guide/devices).

Die Routine startet, sobald das Ereignis den Server erreicht. Ein wiederholter Upload startet sie nie doppelt.

## Wohin die Ergebnisse gehen

Eine Routine postet ihre Ergebnisse in einen Chat mit dir, sodass sie sich wie der Rest eurer Unterhaltung lesen:

- Eine Routine, die der Bot im Chat erstellt hat, postet zurück in diesen Chat.
- Eine Routine, die unter **Routinen** erstellt wurde, postet in deinen Chat **Allgemein** mit diesem Bot (siehe [Chat](/guide/chat)).
- Morgen-Briefings gehen immer an **Allgemein**.

Der Start jedes Durchlaufs erscheint als „Routine „Tägliche Zusammenfassung“ ausgeführt“ statt als Nachricht von dir, und der geöffnete Chat aktualisiert sich, wenn das Ergebnis ankommt.

Du bekommst außerdem eine Benachrichtigung mit dem Ergebnis, verlinkt mit dem Chat. Die [Aufmerksamkeitsregeln](/guide/attention) von Casama entscheiden, wann sie dich erreicht, und die Benachrichtigung sagt, welche Routine sie geschickt hat.

Durchläufe von Routinen sind normale Durchläufe, mit den üblichen Schritt-, Zeit- und Budgetgrenzen. Siehe [Nutzung und Budgets](/guide/usage).

## Beobachtungen

Eine Beobachtung behält etwas im Auge und weckt den Bot nur, wenn es sich ändert. Sag dem Bot „sag mir Bescheid, wenn …“, und er erstellt eine.

| Art | Beobachtet |
| --- | --- |
| Seite | Den sichtbaren Text einer Webseite, optional ab einer bestimmten Überschrift oder Formulierung. Sie kann Seiten mit Anmeldung im Browser des Bots lesen, wenn der Computer wach ist. |
| Antwort | Einen neuen Kommentar einer Person zu einem [Ticket](/guide/projects). |
| Ergebnis | Das Ergebnis eines reinen Lese-Tools aus einer der [Verbindungen](/guide/connections) des Bots. |
| Zeit | Einen Zeitpunkt. Sie löst einmal aus und ist dann fertig. |

So funktionieren Beobachtungen:

- Prüfungen laufen standardmäßig alle 15 Minuten, höchstens jede Minute.
- Die erste Prüfung hält nur den Ausgangspunkt fest.
- Prüfungen nutzen das Modell nicht, daher kostet eine Prüfung ohne Änderung nichts. Ändert sich etwas, bekommt der Bot einen Durchlauf mit der Änderung, deiner Bedingung und dem, was zu tun ist, und entscheidet, ob es zählt.
- Wenn es zählt, sagt der Bot es dir: eine Zeile in deinem Chat „Allgemein“ mit dem Bot, die das eigene Thema der Beobachtung öffnet, und eine Benachrichtigung. Eine Beobachtung, um die du in einer Chat-App gebeten hast, antwortet auch dort. Wenn die Änderung nicht das ist, wonach du gefragt hast, hörst du nichts.
- Eine Beobachtung kann nach einer festgelegten Anzahl von Tagen ablaufen.

Um sie zu verwalten, öffne **Bot-Profil → Beobachtungen**. Jede zeigt **Beobachtet**, **Pausiert**, **Erledigt** oder **Abgelaufen** und wie oft sie ausgelöst hat. Nutze **Pausieren**, **Fortsetzen** oder **Löschen**, oder öffne sie, um ihre Unterhaltung zu sehen.

Beobachtungen rufen externe Seiten ab, daher folgt das Erstellen einer Beobachtung den normalen Freigaberegeln des Bots.

## Meldungen

Mit Meldungen meldet sich ein Bot von selbst: ein Morgen-Briefing und alle paar Stunden ein Blick auf Dinge, die dich brauchen, etwa eine Reise, die geplant werden muss, oder eine E-Mail, die eine Antwort braucht. Beim persönlichen Bot, den Casama bei deiner ersten Anmeldung für dich erstellt, sind sie von Anfang an an. Bei anderen Bots sind sie zunächst aus.

1. Öffne **Bot-Profil → Meldungen**.
2. Schalte sie ein und lege **Morgen-Briefing um** (standardmäßig 8:00), **Prüfen alle** (1, 2, 3, 4, 6, 12 oder 24 Stunden; standardmäßig 3) und **Tageslimit** (standardmäßig 1 $) fest. Ein Blick einmal am Tag läuft sechs Stunden nach dem Briefing.
3. Tippe auf **Speichern**.

Briefings und Vorschläge gehen an die Person, die die Meldungen eingeschaltet hat, in ihrer Zeitzone. Sie werden in deinem Chat **Allgemein** mit dem Bot gepostet. Ein Briefing deckt heute und das Kommende ab, und sein erster Satz ist die Benachrichtigung, die du bekommst. An einem Tag ohne Neuigkeiten sagt es das im Chat, ohne Push. Ein Bot hat ein Morgen-Briefing: Um zu ändern, was es abdeckt, frag den Bot, und um die Uhrzeit zu ändern, nutze **Meldungen**. Vorschläge aus dem Briefing erscheinen als Karten darunter statt als eigene Pushs. Ein Vorschlag ist dort eine Karte: **Machen** öffnet ein Thema, in dem der Bot es erledigt und in „Allgemein“ berichtet, **Nicht jetzt** legt ihn beiseite. Mehrere auf einmal kommen als eine Karte mit einem **Machen** pro Zeile; tippe auf eine Zeile, um sie vollständig zu lesen. Beantwortete Zeilen sagen, was passiert ist (*Gestartet 12:50*, *Beiseitegelegt* oder *Abgelaufen*), und eine gestartete öffnet ihr Thema. Kann der Bot noch nicht starten, etwa weil der Workspace sein Tageslimit erreicht hat, sagt die App den Grund, und der Vorschlag bleibt, damit du es später erneut versuchen kannst. Der Bot fragt immer nur eine Sache auf einmal: Solange eine Karte in „Allgemein“ noch unbeantwortet ist, warten neue Vorschläge unter **Braucht dich**, statt sich im Chat zu stapeln. Vorschläge werden auch unter **Braucht dich** oben in **Chats** gesammelt:

- **Vorschläge**: Dinge, bei denen du nach Ansicht des Bots handeln solltest, jeweils mit seiner eigenen Einschätzung in einer Zeile. Tippe auf **Machen**, um ein Thema zu öffnen, in dem der Bot es erledigt (seine Aktionen durchlaufen weiterhin Freigaben), oder auf **Schließen** und wähle **Nur dieses Mal** oder **Nicht mehr vorschlagen**.

Ein Vorschlag kommt auch als Push vom Bot, in seinen eigenen Worten, gemäß deinen [Aufmerksamkeitsregeln](/guide/attention): Weniger dringende warten auf dein Briefing, und ein Vorschlag mit Zeitbezug (zum Flughafen aufbrechen, vor einer Show eine Fahrt buchen) kann bis dahin warten. Auf iPhone und Android hat der Push die Schaltflächen **Machen** und **Nicht jetzt**. **Machen** öffnet den Chat, in dem der Bot in einem Thema daran arbeitet; **Nicht jetzt** entfernt den Push und lässt den Vorschlag unter **Braucht dich**.

Der Bot schaut außerdem zusätzlich nach, wenn es etwas Neues gibt:

- **Nachdem du eine App verbunden hast**, ein paar Minuten später. Mehrere kurz aufeinanderfolgende Verbindungen teilen sich einen Blick.
- **Wenn etwas passiert**: neue Mail von einer Person oder eine Kalenderänderung in den nächsten 48 Stunden in Gmail, Google Calendar oder Outlook, verbunden über Composio (wenn der Server die Ereignisse von Composio eingerichtet hat), oder ein neuer Termin in den nächsten 48 Stunden in einem Kalender, den dein Handy teilt. Diese Blicke liegen mindestens 2 Stunden auseinander, höchstens 6 pro Tag und Bot, warten das Ende deiner Ruhezeiten ab und gibt es nicht im Abo Kostenlos.

Um Geld zu sparen, überspringen geplante Blicke deine [Ruhezeiten](/guide/attention) (von 22:00 bis 07:00, wenn du sie nicht änderst; das Briefing deckt die Nacht ab). Wenn du Casama eine Woche lang nicht geöffnet hast, schaut der Bot höchstens einmal am Tag nach, und nach einem Monat hört er auf, bis du zurück bist.

Meldungen nutzen das günstige Modell des Bots, wenn er eines hat, und hören für den Tag auf, sobald sie das Tageslimit erreichen. Jeder Meldungs-Durchlauf bekommt bis zu 8 Schritte (statt der üblichen 40) und kürzt App-Lesezugriffe bei 8.000 Zeichen, damit Briefings und Blicke schnell fertig werden. Ihre Kosten gehen wie bei jedem anderen Durchlauf von deiner Nutzung ab. Ein Blick, der nichts findet, schreibt nichts und sendet nichts. Wenn dein Handy Gesundheitsdaten teilt, kann das Briefing auch beim Aufwachen laufen, und die geplante Uhrzeit wird zur Rückfalloption.

Ein Blick beginnt damit, deine letzten Mails (Gmail), die nächsten zwei Tage in deinem Google Calendar und das Board zu lesen, bevor der Bot über irgendetwas davon nachdenkt. Liest ein geplanter Blick genau das, was der letzte gelesen hat, endet er dort und kostet nur diese Lesezugriffe. Blicke, um die du oder eine App gebeten haben, laufen immer vollständig, ebenso Blicke eines Bots, der andere Apps verbunden hat oder mit dem du Handydaten teilst.

Auf Casama Cloud nutzen alle Meldungen eines Workspace zusammen höchstens 40 % des Tageslimits für die Modelle von Casama, damit sie nicht verbrauchen, was deine eigenen Nachrichten brauchen.

Auf Casama Cloud begrenzen die Abos, wie viele Bots sich melden können und wie oft sie nachschauen:

| Abo | Bots mit Meldungen | Höchstens alle | Blicke, wenn etwas passiert |
| --- | --- | --- | --- |
| **Kostenlos** | 1 | 24 Stunden | Nein |
| **Plus** | 2 | 3 Stunden | Ja |
| **Pro** | 5 | 1 Stunde | Ja |
| **Max** | 20 | 1 Stunde | Ja |

Wer ein Limit überschreitet, sieht die Bezahlschranke. Nach einem Downgrade behalten die ältesten Bots ihre Meldungen. Selbst gehostete Server haben keine solchen Limits.

## Grenzen

- Meldungen (Morgen-Briefings und Blicke) sind auf 8 Schritte pro Durchlauf begrenzt statt 40. Siehe [Grenzen](/guide/limits).
- Geräte-Routinen lassen sich nur erstellen, indem du einen Bot fragst; **Neue Routine** bietet sie nicht an.
- Ereignisse zu Fokus und Nicht stören sowie das erste Entsperren unter Android als Aufwach-Signal werden noch nicht erfasst.
- Android empfängt Benachrichtigungen nur, solange der Prozess der Casama-App läuft.
- Kalenderänderungen werden bei der 5-Minuten-Prüfung erkannt; Casama erhält noch keine Änderungsbenachrichtigungen von Kalenderanbietern.
- Beobachtungen können noch keine Antworten per E-Mail oder Chat beobachten; Antworten auf Tickets funktionieren.
- In der App ändert **Bearbeiten** Name, Anweisungen und Timing einer Routine, aber nicht ihren Auslöser. Für einen anderen Auslöser erstelle eine neue Routine.

## Verwandte Themen

- [Webhooks](/develop/webhooks)
- [Chat-Apps](/guide/chat-apps)
- [Geräte](/guide/devices)
- [Aufmerksamkeit und Benachrichtigungen](/guide/attention)
- [Projekte und das Ticket-Board](/guide/projects)
- [Grenzen](/guide/limits)
