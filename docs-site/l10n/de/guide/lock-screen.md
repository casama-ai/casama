# Bots auf dem Sperrbildschirm

Wenn du auf deinem Handy etwas mit einem Bot startest, folgt dir der Fortschritt auf den Sperrbildschirm (als Live-Aktivität auf dem iPhone, als Live-Benachrichtigung auf Android). So kannst du das Handy weglegen und trotzdem sehen, wie es läuft.

## iPhone: Live-Aktivitäten

Jeder Durchlauf, den du startest, bekommt eine Live-Aktivität:

- **Auf dem Sperrbildschirm** (und im Standby-Modus): der Bot, was er gerade tut, in Alltagssprache („Sucht im Web“), wie lange er schon dabei ist und wie viele Schritte er gemacht hat. Darunter sitzen **Stoppen** und **Öffnen**.
- **In der Dynamic Island**: das Zeichen des Bots und ein kleiner Hinweis, wie es läuft, mit der Laufzeit. Halte sie gedrückt, um den Bot, seinen Schritt und die Schaltflächen zu sehen.
- **Braucht dein OK**: Die Aktivität wird orange und bietet **Erlauben**, **Ablehnen** und **Prüfen**. Erlauben und Ablehnen antworten direkt dort, nach Face ID oder deinem Code, ohne Casama zu öffnen. Prüfen öffnet die Anfrage in Casama, damit du sie vollständig lesen kannst. Eine Anfrage mit hohem Risiko bietet nur Prüfen, damit du immer zuerst die Details siehst. Die eigene Benachrichtigung der Anfrage vibriert trotzdem einmal; die Aktivität macht nie einen Ton.
- **Fertig**: Sie bleibt 15 Minuten auf dem Sperrbildschirm und verschwindet dann von selbst. Ein Durchlauf, den du gestoppt hast, verschwindet sofort.

Tippe auf die Aktivität, um den Chat des Bots zu öffnen. **Stoppen** stoppt den Bot direkt dort, ohne Casama zu öffnen (dafür braucht es kein Face ID: Stoppen ist immer sicher). Wenn Casama das nicht direkt erledigen kann, zum Beispiel kurz nach einem Neustart des Handys, öffnet sich die App und erledigt es dort. Erlauben, Ablehnen und Stoppen brauchen iOS 17 oder neuer.

Sie bleibt aktuell, auch wenn Casama geschlossen ist: Der Server schickt jeden neuen Schritt (höchstens einen alle paar Sekunden) und meldet sich sofort, wenn der Bot dich braucht oder fertig ist. Kommt zwei Minuten lang kein Update, wird die Aktivität abgedunkelt und zeigt **Öffne Casama für den neuesten Stand**. Durchläufe, die noch laufen, wenn du Casama öffnest, bekommen ihre Aktivität zurück, auch solche, die iOS nach 8 Stunden beendet hat.

Angezeigt werden Durchläufe, die du auf diesem Handy gestartet hast oder die noch laufen, wenn du die App öffnest. Ebenso Durchläufe, die du auf einem anderen Gerät startest, etwa auf deinem Mac oder in der Web-App: Ein paar Sekunden nach dem Start legt der Server sie auch auf dein Handy (siehe [Bots, die du woanders startest](#bots-you-start-elsewhere)). Routinen belegen deinen Sperrbildschirm nicht.

### Ausschalten

Live-Aktivitäten sind eine iPhone-Einstellung: **Einstellungen → Casama → Live-Aktivitäten**. Sind sie aus, zeigt die App trotzdem jeden Durchlauf in Casama.

## Android: eine Live-Benachrichtigung

Jeder Durchlauf, den du startest, bekommt eine Benachrichtigung, die bleibt, solange der Bot arbeitet:

- **Ab Android 16** wird sie zu einem **Live-Update**: ein Chip in der Statusleiste mit der Laufzeit (oder **Braucht dich**, solange der Bot auf dich wartet) und eine Karte oben in der Benachrichtigungsleiste und auf dem Sperrbildschirm.
- **Auf älteren Android-Versionen**, oder wenn Live-Updates für Casama ausgeschaltet sind, ist es eine normale Benachrichtigung, die oben bleibt, mit dem Bot, seinem Schritt und der Laufzeit. Klappe sie auf, um die bisherigen Schritte zu sehen.
- **Schaltflächen:** **Stoppen** und **Öffnen**, solange er arbeitet. Wenn er dein OK braucht: **Erlauben**, **Ablehnen** und **Prüfen** (eine Anfrage mit hohem Risiko bietet nur Prüfen). Stoppen, Erlauben und Ablehnen funktionieren, ohne Casama in den Vordergrund zu holen, sobald das Handy entsperrt ist; läuft Casama nicht, öffnen sie die App dort, wo du den Schritt abschließen kannst.
- **Fertig:** Sie ist nicht mehr angepinnt und verschwindet nach 15 Minuten von selbst. Ein Durchlauf, den du gestoppt hast, verschwindet sofort. Wischst du sie weg, bleibt sie für diesen Durchlauf weg.

Sie macht nie einen Ton: Die eigene Benachrichtigung der Anfrage ist diejenige, die dich informiert. Sie bleibt aktuell, auch wenn Casama geschlossen ist, über den Server, genau wie auf dem iPhone.

Das Widget **Bot** zeigt den laufenden Bot, seinen Schritt und **Stoppen**, solange etwas läuft. Alle Widgets findest du unter [Widgets und Steuerelemente](./widgets). Für die Uhr siehe [Casama auf der Apple Watch](./apple-watch) und [Casama auf Wear OS](./wear-os).

### Ausschalten

Drücke lange auf die Benachrichtigung oder geh zu **Einstellungen → Apps → Casama → Benachrichtigungen**: Schalte **Bots bei der Arbeit** aus, um diese Benachrichtigungen auszublenden, oder schalte Live-Updates aus, um die normale Art zu behalten.

## Bots, die du woanders startest

Starte einen Bot auf deinem Mac, in der Web-App oder auf einem anderen Handy, und ein paar Sekunden später erscheint er auch auf dem Sperrbildschirm dieses Handys, mit denselben Updates und demselben Fertig. Ein Handy, das den Durchlauf schon zeigt, bekommt keinen zweiten. Auf dem iPhone braucht das iOS 17.2 oder neuer.

Um Durchläufe von anderen Geräten von diesem Handy fernzuhalten, schalte in Casama **Einstellungen → App → Bots, die du woanders startest** aus. Durchläufe, die du auf diesem Handy startest, werden weiterhin angezeigt. Wenn ihr euch ein Handy teilt, gilt es für die Person, die sich zuletzt darauf angemeldet hat, und es endet, wenn du dich abmeldest.

## Was auf dem Sperrbildschirm erscheint

Auf beiden Handys: der Name des Bots, sein Schritt in allgemeinen Worten und die Zeiten. Nie, wonach er sucht, Dateinamen, Websites, Nachrichten oder worum es bei einer Anfrage geht: Das bleibt in der App. Auf einem selbst gehosteten Server mit eingeschalteten **Privaten Benachrichtigungen** verlassen nicht einmal der Name des Bots oder sein Schritt deinen Server (siehe [Deinen Server auf dem Handy nutzen](/self-hosting/remote-access#notifications)).
