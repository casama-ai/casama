# Seiten

Eine Seite ist eine kleine Webseite, die ein Bot für dich veröffentlicht: ein Bericht, ein Dashboard, ein Tracker, eine Website oder ein Spiel. Frag nach einer, wenn eine Antwort besser als etwas zum Ansehen, Behalten, Spielen oder Teilen funktioniert als als Chatnachricht: eine wöchentliche Verkaufsübersicht, ein Projekt-Tracker, ein Reiseplan, ein Anmeldeformular, ein kleines Browserspiel. Seiten öffnen sich in deinem Browser, bleiben privat, bis du sie teilst, und werden in der [Bibliothek](/guide/library) aufbewahrt.

## Einen Bot um eine Seite bitten

<ReelStrip :ids="['e1', 'e2']" />

Frag im Chat, zum Beispiel: „Mach eine Seite, die unsere offenen Bugs nach Schweregrad auflistet, und aktualisiere sie jeden Morgen.“

Der Bot schreibt die Seite und veröffentlicht sie. Die Antwort zeigt eine Seitenkarte (**Seite · Zum Öffnen tippen**). Tippe darauf, um die Seite zu öffnen. Unter dem Veröffentlichungsschritt des Bots öffnet **In Bibliothek zeigen** die Bibliothek bei den Websites und Spielen dieses Bots. Wenn du später in einem Chat nach einer bestehenden Seite fragst, gibt der Bot sie wieder als Karte zum Antippen heraus.

Eine neue Seite ist privat, es sei denn, der Bot wurde gebeten, sie mit dem Workspace zu teilen.

Eine Seite kann sich nach Zeitplan selbst aktualisieren. Der Bot verknüpft eine Routine, die die Daten der Seite aktualisiert, während das Layout gleich bleibt.

Um eine Seite zu ändern, bitte den Bot darum oder öffne sie in der Bibliothek und tippe auf **Ändern**. Der Bot kann das Layout ersetzen, nur die Daten aktualisieren oder ändern, wer sie sehen kann. Bots können nur ihre eigenen Seiten ändern.

## Websites und Spiele

Für eine Website oder ein Spiel mit eigenen Bildern, Sounds, Skripten und Styles baut der Bot auf seinem Computer einen Ordner mit einer `index.html` und veröffentlicht den ganzen Ordner. Frag nach „einem kleinen Spiel, das ich im Browser spielen kann“ oder „einer einseitigen Website für mein Geschäft“.

- Eine Website oder ein Spiel kann bis zu 300 Dateien und insgesamt 25 MB haben.
- Ihre Dateien laden nur von der Seitenadresse von Casama. Nichts von anderen Websites kann geladen werden.
- In der Bibliothek ist die Hauptschaltfläche eines Spiels **Spielen**; andere Seiten zeigen **Öffnen**.
- Wenn du die Seite erneut als einzelne HTML-Datei veröffentlichst, fallen ihre Dateien weg.

Um eine Website unter einer Adresse ins Web zu stellen, die man eintippen kann, etwa `crumb-bakery.<sites domain>`, oder auf deiner eigenen Domain, nutze **Im Web veröffentlichen**. Siehe [Websites und Domains](/guide/sites-and-domains).

Code und andere Arbeitsdateien bleiben auf dem Computer des Bots. Um eine Kopie zu behalten, die den Computer überdauert, bitte den Bot, den Ordner in deiner Bibliothek abzulegen. Siehe [Projekte](/guide/projects#files-and-code).

## Seiten, die Eingaben annehmen

Eine Seite kann Antworten sammeln, etwa eine Anmeldeliste, eine Zu- oder Absage, ein Feedbackformular oder ein Quiz. Frag danach und sag, was mit jeder Antwort passieren soll: „Mach eine Zusage-Seite für das Abendessen am Samstag und sag mir jedes Mal Bescheid, wenn jemand antwortet.“

- Antworten gehen nur an die eigene Adresse der Seite, nie an eine andere Website.
- Jede Antwort kann bis zu 64 KB groß sein. Auf einer öffentlichen Seite kann jede Person bis zu 20 Antworten pro Stunde senden.
- Der Bot liest die Antworten, wenn du fragst („wer hat sich bisher angemeldet?“). Wenn du ihm gesagt hast, was er mit jeder Antwort tun soll, startet eine Routine für jede neue einen Durchlauf. Siehe [Routinen](/guide/routines).
- Antworten können die Person, für die die Seite erstellt wurde, und die Personen, die den Bot verwalten, über den Bot lesen. In einem Workspace, der seine Inhalte verschlüsselt, werden sie wie andere Inhalte verschlüsselt. Siehe [Datenschutz](/guide/privacy#encrypt-workspace-content).

Bots sind angewiesen, auf einer Seite nie nach Passwörtern, Kartennummern oder anderen Secrets zu fragen. Behandle Antworten von einer öffentlichen Seite, als kämen sie von Fremden.

Eine Seite nimmt nur Eingaben an, wenn der Bot sie so veröffentlicht. Andere Seiten können nichts senden.

## Seiten finden und öffnen

- **Alle Seiten:** Öffne die **Bibliothek** und wähle **Websites & Spiele**.
- **Die Seiten eines Bots:** Öffne sein **Bot-Profil** → **Bibliothek**.
- **Aus einem Chat:** Tippe auf die Seitenkarte oder drücke lange darauf (oder klicke mit der rechten Maustaste) und wähle **In Bibliothek zeigen**.

Seiten öffnen sich im Browser, nie in den eigenen Bildschirmen der App:

| Plattform | Wo sich eine Seite öffnet |
| --- | --- |
| iOS | Safari View Controller, in der App |
| Android | Chrome Custom Tabs, in der App |
| macOS, Windows, Linux | Dein Standardbrowser |
| Web | Ein neuer Tab |

Für private Seiten und Workspace-Seiten bekommt die App einen Einmal-Link, der 60 Sekunden lang und nur für dich funktioniert. Dein Browser behält dann 30 Minuten lang Zugriff auf genau diese Seite. Der Zugriff wird bei jedem Laden erneut geprüft, sodass das Entziehen des Zugriffs sofort wirkt.

## Eine Seite teilen

Jede Seite hat eine von drei Sichtbarkeitsstufen:

| Sichtbarkeit | Wer sie öffnen kann |
| --- | --- |
| **Nur ich** | Die Person, für die die Seite erstellt wurde, plus die Personen, die den Bot verwalten. |
| **Workspace** | Alle, die den Bot sehen können. |
| **Alle mit dem Link** | Alle mit dem öffentlichen Link, angemeldet oder nicht. |

So machst du eine Seite öffentlich:

1. Öffne die Seite in der **Bibliothek**, dann das Menü **…** → **Wer es sehen kann** → **Alle mit dem Link**.
2. Bestätige **Öffentlich machen**. Der **Öffentliche Link** erscheint und wird für dich kopiert.

Öffentliche Links sind vor Suchmaschinen verborgen, und auf jeder öffentlichen Seite können Besucher sie melden. Um einen Link zurückzunehmen, stell die Seite auf **Nur ich** oder **Workspace**; der alte Link funktioniert dann nicht mehr. Wenn du sie wieder öffentlich machst, entsteht ein neuer Link.

Auch ein Bot kann eine Seite teilen. Eine Seite öffentlich zu machen ist eine Aktion mit hohem Risiko, sie mit dem Workspace zu teilen eine mit mittlerem Risiko. Beides folgt der Autonomie des Bots und jeder Aktionsregel für **Teilen und Einladungen**. Siehe [Autonomie und Freigaben](/guide/autonomy).

Alle, die eine Seite öffnen können, können sie exportieren. Ihre Sichtbarkeit ändern oder sie löschen dürfen die Person, für die sie erstellt wurde, die Personen, die den Bot verwalten, und die Admins des Workspace. Wenn eine Seite öffentlich gemacht oder zurückgenommen wird, wird das im Audit-Log festgehalten.

Zu öffentlichen Links und Berichten siehe [Etwas teilen](/guide/library#share-something).

## Als PDF exportieren

Öffne die Seite in der **Bibliothek**, dann das Menü **…** → **PDF exportieren**. Die PDF ist dieselbe Seite, vom Server gedruckt, und öffnet sich dort, wo sich Seiten öffnen.

## Eine Seite löschen

Öffne die Seite in der **Bibliothek**, dann das Menü **…** → **Löschen**. Sie verschwindet sofort aus der Bibliothek, und **Rückgängig** holt sie zurück. Nach 30 Tagen wird sie endgültig entfernt.

Bis dahin funktioniert ein öffentlicher Link zu ihr weiter, und ihre Aktualisierungsroutine läuft weiter. Um beides sofort zu stoppen, stell die Seite auf **Nur ich** und schalte die Routine unter **Routinen** aus, bevor du sie löschst.

## Was eine Seite kann und was nicht

Eine Seite ist ein HTML-Dokument mit einem JSON-Datenblock, plus eigenen Dateien bei einer Website oder einem Spiel. Dieselbe Seite bedient die App, öffentliche Links und den PDF-Export.

- **Keine Anfragen nach außen.** Seiten können keine Skripte, Styles, Bilder oder Daten von anderen Websites laden. Eine Seite aus einer Datei muss ihre Bilder und Schriften einbetten; eine Website oder ein Spiel lädt sie aus den eigenen Dateien. Nur [Seiten, die Eingaben annehmen](#pages-that-take-input), können etwas senden, und nur an ihre eigene Adresse.
- **Keine Casama-Aktionen.** Schaltflächen auf einer Seite können weder Casama noch den Bot aufrufen. Um auf etwas zu reagieren, das du siehst, geh zurück in den Chat.
- **Design.** Seiten übernehmen nicht das Design deiner App. Bots werden gebeten, die hellen und dunklen Farben zu nutzen, die Casama bereitstellt, sodass Seiten dem hellen oder dunklen Modus deines Systems folgen.
- **Größe.** Das HTML darf bis zu 2 MB groß sein, die Daten bis zu 1 MB. Die Dateien einer Website oder eines Spiels dürfen noch einmal bis zu 25 MB umfassen.
- **Versionen.** Casama bewahrt die letzten 20 Versionen jeder Seite auf.
- **Speicher.** Seiten zählen auf Casama Cloud zum Bibliotheksspeicher des Workspace. Siehe [Speicher](/guide/library#storage).

## Für Selbsthoster

Seiten werden unter einer eigenen Adresse ausgeliefert, getrennt von der App, sodass eine Seite nie deine Casama-Sitzung berühren kann. Setze `PAGES_URL` auf ihre öffentliche Adresse und `PAGES_PORT`, um sie aus dem API-Prozess auszuliefern. Die Dateien einer Website oder eines Spiels liegen im Objektspeicher der Bibliothek; siehe [Die Bibliothek für Selbsthoster](/guide/library#for-self-hosters). Der PDF-Export läuft in einem eigenen Container: Schalte das Compose-Profil `pdf` ein und setze `PDF_RENDERER_URL=http://pdf:3000`. Siehe [Seiten-PDFs](/self-hosting/configuration#page-pdfs).

## Grenzen

- Auf einem selbst gehosteten Server schlägt **PDF exportieren** fehl, bis die Server-Admins das Profil `pdf` einschalten.
- Die App legt kein Ablaufdatum für öffentliche Links fest, stellt keine alten Versionen wieder her und listet keine Antworten einer Seite auf. Ablaufdatum und alte Versionen gibt es über die API (`PATCH /v1/pages/{id}` mit `expires_in_days` und `POST /v1/pages/{id}/revert`); frag den Bot nach den Antworten.
- Websites können keinen Code auf einem Server ausführen. Zu eigenen Domains siehe [Websites und Domains](/guide/sites-and-domains).
- Wenn eine Website erneut veröffentlicht wird, bleiben die Dateien ihrer älteren Versionen gespeichert, bis die Seite gelöscht wird.

## Verwandte Themen

- [Die Bibliothek](/guide/library)
- [Mit einem Bot chatten](/guide/chat)
- [Routinen](/guide/routines)
- [Autonomie und Freigaben](/guide/autonomy)
- [API](/develop/api)
