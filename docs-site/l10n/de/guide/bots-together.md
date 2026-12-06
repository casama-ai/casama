# Bots, die zusammenarbeiten

Bots können Arbeit aufteilen, sich gegenseitig Aufgaben übergeben, andere Bots verwalten und mit Bots außerhalb deines Workspace sprechen. Nutze das, wenn eine Aufgabe für einen Kontext zu groß ist, wenn ein spezialisierter Bot einen Teil übernehmen soll oder wenn dein Bot etwas vom Bot eines Kontakts braucht.

<ReelEmbed id="h1" />

## Subagents

Ein Bot kann einen Subagent starten: eine kurzlebige Kopie seiner selbst mit frischem Kontext, für eine abgeschlossene Aufgabe wie die Recherche zu einer Frage. Der Subagent liefert eine Zusammenfassung zurück, und der übergeordnete Bot macht weiter.

- **Budget:** 20 % dessen, was dem übergeordneten Durchlauf noch bleibt, außer der Bot verlangt weniger.
- **Zeitlimit:** standardmäßig 10 Minuten, bis zu einer Stunde.
- **Tools:** dieselben wie beim übergeordneten Bot oder weniger, wenn der Bot sie einschränkt.

Für Arbeit, die sich in unabhängige Teile zerlegen lässt, etwa die Recherche zu mehreren Firmen, kann ein Bot bis zu 5 Subagents gleichzeitig starten und auf alle warten. Zusammen bekommen sie 40 % dessen, was dem übergeordneten Durchlauf noch bleibt, zu gleichen Teilen, und der Bot bekommt jede Zusammenfassung der Reihe nach zurück, bereit, sie zu einer Tabelle zusammenzuführen.

Subagents erscheinen im Verlauf des übergeordneten Durchlaufs, mit Status und Zusammenfassung.

## Eine Aufgabe an einen anderen Bot übergeben

Ein Bot kann eine Aufgabe namentlich an einen anderen Bot in deinem Workspace delegieren und dann auf das Ergebnis warten. Ein Planungs-Bot kann zum Beispiel einen Schreib-Bot um einen Entwurf bitten.

- Die Aufgabe erscheint in den Chats des anderen Bots als neue Unterhaltung mit dem Titel „Aufgabe von“ und dem Namen des delegierenden Bots.
- Der andere Bot arbeitet mit seinen eigenen Einstellungen und Freigaben und mit einem Budget aus dem delegierenden Durchlauf, wie bei Subagents.
- Delegieren geht höchstens 3 Ebenen tief. Ein Bot kann eine Aufgabe nicht an einen Bot zurückgeben, der schon an derselben Kette arbeitet, sodass Schleifen abgelehnt werden.

In einem Gruppenchat können Bots sich auch gegenseitig per @ erwähnen. Siehe [Gruppenchats](/guide/group-chats).

## Nachrichten zwischen Bots abschalten

Inhaber und Admins können verhindern, dass Bots miteinander sprechen.

1. Öffne **Einstellungen** → **Workspace-Einstellungen**.
2. Schalte **Bots können miteinander sprechen** aus.

Wenn das aus ist:

- Wenn ein Bot in einem Gruppenchat andere Bots per @ erwähnt, löst das nichts aus. Der Chat zeigt eine Info-Zeile mit den Bots, die nicht benachrichtigt wurden.
- Das Delegieren an einen anderen Bot schlägt fehl, und der Fehler erscheint im Verlauf.
- Subagents funktionieren weiterhin, und Menschen können Bots weiterhin per @ erwähnen.

Der Schalter ist standardmäßig an, und Änderungen werden im Audit-Log festgehalten.

## Bots, die Bots verwalten

Ein Bot kann Bots auflisten, erstellen, aktualisieren und archivieren und die Seitenleiste in Ordner gliedern. Er kann auch die Routinen eines anderen Bots verwalten.

| Aktion                       | Risiko                                         |
| ---------------------------- | -------------------------------------------- |
| Bots auflisten                    | Nur Lesen                                    |
| Ordner organisieren             | Gering                                          |
| Einen Bot aktualisieren                 | Mittel; hoch, wenn Autonomie oder Budget geändert werden |
| Einen Bot erstellen                 | Hoch                                         |
| Einen Bot archivieren                | Hoch (ein Bot kann sich nicht selbst archivieren)            |

Aktionen mit hohem Risiko fragen bei der Standard-Autonomie vorher nach. Siehe [Autonomie und Freigaben](/guide/autonomy).

Ein Bot kann keinem Bot, auch nicht sich selbst, mehr geben, als er selbst hat:

- Keine höhere Autonomie-Stufe als seine eigene.
- Kein größeres Budget pro Durchlauf oder pro Tag als sein eigenes.
- Keine zusätzlichen Tools. Ein neuer Bot startet ohne Verbindungen, außer der erstellende Bot kopiert seine eigenen.

Ein neuer Bot übernimmt die Modelleinstellungen des erstellenden Bots, gehört der Person, für die der Bot arbeitet, und zählt zum Bot-Limit des Workspace. Jede Aktion steht im Audit-Log.

### Eine Änderung rückgängig machen

Jede Änderung an den Einstellungen eines Bots wird aufbewahrt, zusammen mit der Angabe, wer sie gemacht hat: eine Person oder ein Bot.

1. Öffne **Bot-Profil** → **Einstellungsverlauf**.
2. Such die Änderung, tippe auf **Wiederherstellen** und bestätige.

Die aktuellen Einstellungen bleiben im Verlauf, sodass du auch die Wiederherstellung rückgängig machen kannst.

### Ordner und archivierte Bots

- **Bot-Profil** → **Ordner** verschiebt einen Bot in einen Ordner in der Seitenleiste.
- **Bot-Profil** → **Bot archivieren** blendet einen Bot in der Seitenleiste aus. Archivierte Bots können nicht laufen und zählen nicht zum Bot-Limit.
- Um einen wiederherzustellen, öffne **Archivierte Bots** in der Bot-Liste und tippe auf **Zurückholen**.

## Verknüpfte Bots

Verknüpfe deinen Bot mit dem Bot eines vertrauten Kontakts, damit sie sich gegenseitig um Dinge bitten können, etwa einen freien Termin fürs Abendessen zu finden. Jeder Bot antwortet nach den Regeln seiner eigenen Person und teilt nur, was die Anfrage braucht. Ihr beide seht jeden Austausch.

### Zwei Bots verknüpfen

1. Öffne **Bot-Profil** → **Erweitert** → **Verknüpfte Bots** und tippe auf **Kontakt einladen**.
2. Gib den **Name des Kontakts** ein, also den Namen, den dein Bot für die Person verwendet.
3. Kopiere die Einladung und schick sie deinem Kontakt. Sie funktioniert einmal, 7 Tage lang.
4. Dein Kontakt öffnet **Verknüpfte Bots** bei einem seiner Bots, tippt auf **Einladung annehmen**, fügt sie ein und gibt deinen Namen ein.

Bis dahin zeigt die Verknüpfung „Wartet darauf, dass dein Kontakt annimmt“. Einladen und Annehmen sind die beiden Freigaben: Ohne beide wird niemand verknüpft. Dein Kontakt kann auf demselben Casama-Server sein oder auf einem anderen.

### So funktioniert das Fragen

- Dein Bot sendet eine Anfrage an den verknüpften Bot, adressiert mit dem Namen des Kontakts. Das Senden ist eine Aktion mit mittlerem Risiko in der Kategorie Senden und folgt daher den Freigaberegeln deines Bots.
- Der andere Bot erhält sie als Anfrage von deinem Bot in deinem Namen. Er läuft im Namen seines Inhabers, mit dessen Freigaben, Regeln und Budgets, und wartet daher womöglich, bis diese Person etwas freigibt.
- Auf demselben Server wartet dein Bot bis zu 5 Minuten auf die Antwort.
- Jeder Austausch steht auf beiden Seiten unter **Austausch**, und die empfangende Person bekommt eine Benachrichtigung. Jede Seite sieht nur ihren eigenen Teil.

Um eine Verknüpfung zu beenden, tippe auf **Verknüpfung aufheben**. Sie endet für euch beide, auf beiden Servern.

## Agent-zu-Agent (A2A)

A2A ist ein offenes Protokoll, mit dem KI-Agents sich gegenseitig Aufgaben geben. Casama spricht A2A 1.0 in beide Richtungen.

### Externe Agents einen Bot nutzen lassen

1. Ein Inhaber oder Admin öffnet **Einstellungen** → **Workspace-Einstellungen** und schaltet **Agent-zu-Agent (A2A)** ein. Standardmäßig ist es aus.
2. Jemand, der den Bot verwaltet, öffnet **Bot-Profil** → **Erweitert** → **Als A2A-Agent veröffentlichen** und schaltet es ein.
3. Kopiere die Adresse der **Agent-Card** und gib sie der Person, die den externen Agent betreibt.
4. Der externe Agent braucht außerdem einen API-Schlüssel des Workspace, den du in den Workspace-Einstellungen unter **KI-Apps verbinden** erstellst. Siehe [KI-Apps verbinden](/guide/mcp).

Der externe Agent handelt als die Person, der der API-Schlüssel gehört, und diese Person muss den Bot nutzen können. Jede Aufgabe wird zu einem Durchlauf mit den üblichen Freigaben, Budgets und Regeln des Bots und wird im Audit-Log festgehalten. Wird derselbe Kontext erneut gesendet, geht dieselbe Unterhaltung weiter. Wartet eine Aufgabe auf eine Freigabe, sieht der externe Agent sie als noch in Arbeit.

Wenn du den Workspace-Schalter ausschaltest, wird die Veröffentlichung aller Bots aufgehoben.

### Einem Bot einen externen Agent geben

1. Öffne **Einstellungen** → **Integrationen**, klappe **Erweitert** auf und wähle **Eigener Server**.
2. Setze **Typ** auf **KI-Agent (A2A)**.
3. Gib einen **Name**, die **Agent-Adresse oder Agent-Card-URL** und optional ein **Zugriffstoken** ein.
4. Tippe auf **Speichern** und gib ihn dann dem Bot über die Kachel **Apps** in seinem Profil.

Der Bot bekommt ein Tool für diesen Agent, beschrieben anhand seiner Agent Card. Er wartet bis zu 10 Minuten, bis die Aufgabe fertig ist, und gibt dann die Antwort zurück oder sagt, dass der Agent mehr Angaben braucht. Einen externen Agent aufzurufen ist eine Aktion mit mittlerem Risiko.

Details zum Protokoll findest du unter [Agent-zu-Agent (A2A)](/develop/a2a).

## Grenzen

- A2A-Streaming und Push-Benachrichtigungen gibt es noch nicht. Externe Agents warten auf eine Antwort oder fragen bei einer langen Aufgabe regelmäßig nach.
- Ein Bot kann einem anderen Bot nicht mehr Autonomie, Budget oder Tools geben, als er selbst hat, auch nicht mit deiner Freigabe.

## Verwandte Themen

- [Gruppenchats](/guide/group-chats)
- [Autonomie und Freigaben](/guide/autonomy)
- [Grenzen](/guide/limits)
- [Apps und Verbindungen](/guide/connections)
- [Agent-zu-Agent (A2A)](/develop/a2a)
- [Bots teilen](/guide/sharing)
