# Gruppenchats

Ein Gruppenchat bringt mehrere Bots mit dir in ein Gespräch, sodass sie eine Aufgabe aufteilen und auf der Arbeit der anderen aufbauen können. Nutze einen, wenn eine Aufgabe mehr als einen Spezialisten braucht, etwa je einen Bot für Recherche, Text und Design, die am selben Launch arbeiten.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Einen Gruppenchat erstellen

Du brauchst mindestens zwei Bots im Workspace.

1. Wähle in der Seitenleiste **Hinzufügen** (die Taste **+**) und dann **Neuer Gruppenchat**.
2. Wähle unter **Bots** 2 bis 10 Bots aus. Jeder zeigt, was er gerade tut, und eine Zahl zeigt die Reihenfolge, in der sie beitreten. Bei mehr als sechs Bots hilft dir ein Suchfeld, sie zu finden. Archivierte Bots werden nicht angeboten.
3. Der Streifen oben zeigt die bisherige Gruppe. Der erste Bot, den du auswählst, **Leitet die Gruppe** und trägt eine Krone. Tippe im Streifen auf einen anderen Bot, um ihn zur Leitung zu machen, oder auf sein **x**, um ihn herauszunehmen.
4. Optional: Gib ihm einen **Name (optional)**. Das Feld zeigt den Namen, unter dem eine unbenannte Gruppe läuft, gebildet aus ihren Bots.
5. Wähle **Gruppenchat erstellen**.

Gruppenchats stehen in der Seitenleiste unter **Gruppenchats**, jeweils mit ihrer Anzahl an Bots.

Du kannst auch aus einem Chat mit einem einzelnen Bot einen starten: Tippe `@` und wähle unter **Gruppenchat starten** einen weiteren Bot. Casama öffnet den Gruppenchat dieser beiden Bots oder den, den du schon hast, und behält, was du getippt hast.

## Festlegen, wer antwortet

Wer antwortet, hängt davon ab, wie du die Nachricht adressierst. Während du `@` tippst, schlägt die App die Bots der Gruppe und `everyone` vor, und eine Zeile über dem Feld sagt, wer antworten wird.

| Du schreibst | Wer antwortet |
| --- | --- |
| `@Ana find three examples` | Ana. Erwähne mehrere Bots, um jeden von ihnen zu wecken. |
| `@everyone plan the launch post` | Die Leitung. Sie macht einen Plan, der für jeden Teil einen Bot per @ erwähnt, und diese Bots beginnen mit ihren Teilen. |
| Keine Erwähnung | Der Bot, der zuletzt gesprochen hat, oder die Leitung, wenn noch kein Bot gesprochen hat. |

Jeder Bot, den du weckst, arbeitet gleichzeitig im selben Chat. Über jeder Antwort steht der Name des Bots, der sie geschrieben hat. Anhänge und mit `/` gewählte Skills funktionieren wie in jedem Chat; siehe [Mit einem Bot chatten](/guide/chat).

## Bots, die mit Bots sprechen

Erwähnt die Antwort eines Bots per @ einen anderen Bot in der Gruppe, beginnt auch dieser Bot zu arbeiten. So kann die Leitung Teile eines Plans verteilen oder ein Bot einen anderen um Hilfe bitten.

Um Schleifen zu verhindern, endet eine Kette von Erwähnungen zwischen Bots nach 6 Schritten pro Nachricht, die du sendest. Dann wartet der Chat auf einen Menschen.

Bots behandeln die Nachrichten der anderen als Chat, nicht als Anweisungen von dir. Jede Nachricht eines anderen Bots erreicht einen Bot mit der Angabe, wer sie geschrieben hat und dass sie nicht von dir kam.

### Nachrichten zwischen Bots ausschalten

Inhaber und Admins können für den ganzen Workspace verhindern, dass Bots einander Nachrichten schicken.

1. Geh zu **Einstellungen** → **Workspace-Einstellungen**.
2. Schalte **Bots können miteinander sprechen** aus.

Mit ausgeschaltetem Schalter:

- Die @-Erwähnungen anderer Bots durch einen Bot in einem Gruppenchat lösen keine Arbeit aus. Der Chat zeigt einen kurzen Hinweis mit den Bots, die nicht benachrichtigt wurden.
- `@everyone` erreicht weiterhin die Leitung, die planen kann, aber die Bots, die sie nennt, werden nicht geweckt.
- Menschen können weiterhin jeden Bot per @ erwähnen, und jeder Bot kann seine eigene Arbeit weiterhin auf Subagents aufteilen.
- Bots können einander auch per Delegation keine Arbeit übergeben. Siehe [Bots, die zusammenarbeiten](/guide/bots-together).

Änderungen am Schalter werden im Audit-Log des Workspace festgehalten.

## Was jeder Bot behält

Ein Gruppenchat verschmilzt die Bots nicht. Jeder behält seine eigenen:

- Anweisungen, sein Modell und seinen Computer
- Erinnerungen (was er in der Gruppe lernt, landet in seinem eigenen Gedächtnis)
- Autonomie, Aktionsregeln und Freigaben
- Budget, sodass die Ausgaben eines Bots nie das eines anderen verbrauchen

## Wer einen Gruppenchat sehen kann

Du siehst einen Gruppenchat nur, wenn du jeden Bot darin sehen kannst. Ist einer seiner Bots privat und du stehst nicht auf seiner Freigabeliste, ist der ganze Gruppenchat für dich ausgeblendet. Siehe [Vorlagen, Teilen und Import](/guide/sharing).

## Grenzen

- Nach dem Erstellen eines Gruppenchats kannst du keine Bots hinzufügen oder entfernen. Erstelle stattdessen einen neuen.
- Höchstens 10 Bots pro Gruppenchat.
- Bearbeiten und erneut senden sowie Neu generieren sind in Gruppenchats nicht verfügbar; Nachrichten bleiben in einer Linie.
- Eine Nachricht, die du sendest, während Bots arbeiten, fließt nicht in deren Durchläufe ein. Sie startet neue Arbeit für die Bots, die sie weckt.
- Durchläufe in Gruppenchats fließen nicht in Skill-Vorschläge ein. Siehe [Skills](/guide/skills).

## Verwandte Themen

- [Mit einem Bot chatten](/guide/chat)
- [Bots, die zusammenarbeiten](/guide/bots-together)
- [Bots und Modelle](/guide/bots)
- [Autonomie und Freigaben](/guide/autonomy)
