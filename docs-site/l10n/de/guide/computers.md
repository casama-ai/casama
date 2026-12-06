# Computer

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Jeder Bot arbeitet auf seinem eigenen abgeschotteten Linux-Computer: eine Shell, ein Home-Ordner, der zwischen Chats erhalten bleibt, ein Browser, der angemeldet bleibt, und bei Desktop-Computern ein Bildschirm, den du ansehen und steuern kannst. Auf dieser Seite erfährst du, was auf einem Computer ist, wie er schläft und aufwacht und wie du eingreifst, wenn ein Bot Hilfe braucht.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Betreibst du deinen eigenen Server, findest du die Einrichtung der Anbieter (Docker, gVisor, E2B, Daytona) unter [Computer beim Selbst-Hosten](/self-hosting/computers).

<ReelEmbed id="g3" />

## Team-, private und persönliche Computer

| Art | Wer ihn nutzt | In der App angezeigt als |
| --- | --- | --- |
| Team-Computer | Jeder Bot im Workspace, der keinen eigenen Computer hat. Einer pro Workspace. | **Team-Computer** |
| Privater Computer | Ein Bot. Seine Dateien bleiben vom Team-Computer getrennt. | **Computer von {bot}** |
| Dein eigener Computer | Bots, die du erlaubst, über die Desktop-App. Er ist ein zweiter Ort, an dem sie arbeiten dürfen, kein Ersatz für ihren eigenen. Siehe [Dein eigener Computer](/guide/companion). | **Dieses Gerät** |

Ein Bot ohne Einstellung nutzt seinen privaten Computer, falls er einen hat, sonst den Team-Computer. Um einen anderen zu wählen, öffne **Bot-Profil → Computer** des Bots und wähle **Automatisch** oder einen bestimmten Computer. Diese Liste zeigt nur Computer, die dem Bot gehören können. Dein eigener Computer ist nicht darin: Er hat seine eigene Zeile, **Dein Computer**, in der du festlegst, wo der Bot für dich arbeitet. Siehe [Wo ein Bot arbeitet](/guide/companion#where-a-bot-works).

Workspace-Admins verwalten den Team-Computer. Wer einen Bot verwaltet, verwaltet auch seinen privaten Computer. Bots teilen sich nie einen Computer über Workspaces hinweg.

## Einen privaten Computer erstellen

1. Öffne **Einstellungen → Erweitert → Computer**.
2. Tippe auf **Neuer Computer**.
3. Wähle unter **Für Bot** den Bot und gib dem Computer einen **Name**.
4. Schalte **Mit Desktop** ein, wenn du einen Bildschirm willst, den du live ansehen kannst. Das braucht mehr Arbeitsspeicher.
5. Tippe auf **Erstellen**.

Die Karte jedes Computers beschreibt ihn: wem er gehört, sein System und seine Größe (zum Beispiel `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), ein Etikett **Gesichert**, wenn seine Dateien im gestoppten Zustand erhalten bleiben, und wann er zuletzt genutzt wurde. In derselben Liste bietet das Menü **Mehr** jedes Computers **Verwalten**, **Neu starten**, **Zurücksetzen…**, **Live-Ansicht** (Desktop-Computer), **Zu Desktop wechseln** oder **Zu Headless wechseln**, **Umbenennen** und **Löschen**. Das Löschen eines Computers löscht auch seine Dateien, Snapshots und Wiederherstellungspunkte. Der Team-Computer hat keine Option **Löschen**.

## Was auf einem Computer ist

Jeder Computer startet aus dem Image von Casama, das auf Ubuntu 24.04 basiert:

| Bereich | Enthalten |
| --- | --- |
| Shell und Tools | bash, git, curl, wget, jq, ripgrep, zip und unzip, nano, vim, OpenSSH-Client, ffmpeg, Build-Tools |
| Sprachen | Node.js 24, Python 3 mit pip und venv |
| Dokumente | LibreOffice, pandoc, Poppler, qpdf und Tesseract, für die Skills für PDF, Word, Excel und PowerPoint |
| Browser | Chromium, vom Bot über agent-browser gesteuert |
| Nur Desktop-Computer | Ein Desktop mit Taskleiste (**Browser**, **Terminal**, **Texteditor**), Bedienungshilfen-Tools, damit der Bot Apps nutzen kann, und der Streamer für die Live-Ansicht |

Der Bot arbeitet als Benutzer ohne Sonderrechte namens `casama`, und sein Home-Ordner ist der einzige Ort, der erhalten bleibt. Beim Standardanbieter Docker ist der Rest des Dateisystems schreibgeschützt, also installiere zusätzliche Tools in den Home-Ordner: `pip install` installiert für den Benutzer, und `npm install -g` installiert unter `~/.npm-global`. `/tmp` ist ein Zwischenspeicher mit 1 GB, der geleert wird, wenn der Computer schläft.

Standardmäßig bekommt ein Computer beim Anbieter Docker 1 CPU und 1 GB Arbeitsspeicher. Der Betreiber deines Servers kann diese Standards ändern.

Auf Casama Cloud legt dein Abo fest, wie groß jeder Computer ist und wie viele gleichzeitig laufen können:

| Abo | Größe jedes Computers | Gleichzeitig laufend |
| --- | --- | --- |
| **Kostenlos** | 1 CPU, 1 GB | 1 |
| **Plus** | 1 CPU, 1 GB | 1 |
| **Pro** | 2 CPUs, 2 GB | 2 |
| **Max** | 4 CPUs, 4 GB | 2 |

Bist du am Limit und braucht etwas einen weiteren Computer, schickt Casama einen schlafen, den 2 Minuten lang niemand genutzt hat. Sind alle laufenden Computer in Gebrauch, startet der neue nicht, und die App bietet ein größeres Abo an. Siehe [Nutzung und Abos](/guide/usage). Selbst gehostete Server haben keine solchen Grenzen.

## Headless- und Desktop-Computer

Neue Computer sind **Headless**, außer du schaltest einen Desktop ein. Ein Headless-Computer hat eine Shell, Dateien und einen Browser, aber keinen Bildschirm. Sein Tab **Bildschirm** zeigt die geöffnete Browserseite des Bots, alle 5 Sekunden aktualisiert, und bleibt leer, bis der Bot eine Seite öffnet.

Während ein Bot in einem Chat, den du offen hast, auf seinem Computer arbeitet, zeigt ein **Cursor** in der Farbe des Bots, wo er gleich klicken oder tippen wird: Er gleitet zur Stelle, zeigt bei einem Klick einen Ring und drei Punkte, während Text eingegeben wird. Du siehst ihn im Tab Bildschirm, in der Live-Ansicht und auf der kleinen Bildschirmansicht im Chat. Die App zeichnet ihn über das Bild; er ist nicht der echte Mauszeiger des Computers und zeigt nie, was getippt wird. Er verschwindet, wenn der Bot fertig ist oder du die Steuerung übernimmst. Mit „Bewegung reduzieren“ gleitet er nicht.

Ein **Desktop**-Computer fügt einen echten Bildschirm hinzu, den du live ansehen und steuern kannst, und der Bot kann Desktop-Apps nutzen. Auf einem Desktop-Computer läuft der Browser des Bots als sichtbares Fenster, sodass du beim Übernehmen genau das siehst, was der Bot sieht.

Zum Wechseln tippst du im Tab Bildschirm auf **Zu Desktop wechseln** oder nutzt **Zu Desktop wechseln** bzw. **Zu Headless wechseln** im Menü **Mehr** des Computers. Ein laufender Computer startet im neuen Profil neu, und seine Dateien bleiben erhalten.

Bittet dich ein Bot auf einem Headless-Computer, zu übernehmen, etwa um dich anzumelden, stellt Casama diesen Computer für dich auf das Desktop-Profil um und öffnet die aktuelle Seite des Bots in einem sichtbaren Fenster neu. Wenn er nach der Übernahme das nächste Mal schläft, geht er zurück auf Headless, da ein Desktop mehr Arbeitsspeicher braucht. Ein Desktop, den du selbst gewählt hast, bleibt ein Desktop.

## Das Computer-Panel

Öffne den Computer eines Bots auf einem dieser Wege:

- Tippe in einem Chat auf einem breiten Bildschirm ganz rechts in der Kopfzeile auf **Computer zeigen**. Das Panel öffnet sich neben dem Chat.
- Öffne in einem Chat auf einem Telefon oder in einem schmalen Fenster das Menü **Mehr** und tippe auf **Computer**. Während der Bot auf seinem Computer arbeitet, erscheint in der Kopfzeile des Chats außerdem eine Computer-Taste mit einem Live-Punkt.
- Wähle unter **Einstellungen → Erweitert → Computer** im Menü eines Computers **Verwalten**.

Das Panel zeigt Name und Zustand des Computers, mit **Ruhezustand** oder **Aufwecken**, und vier Tabs: **Bildschirm**, **Terminal**, **Dateien** und **Verwalten**. Solange der Computer an ist, zeigt die Kopfzeile kleine Anzeigen für CPU, Arbeitsspeicher und Festplatte; die Festplatte wird bei 80 % gelb und bei 90 % rot, und ein Tippen auf eine Anzeige öffnet **Verwalten**.

Auf breiten Bildschirmen kannst du die Seitenleiste in der Größe ändern: Zieh an ihrem linken Rand. Sie bleibt zwischen 360 px und 60 % des Fensters, und der Chat behält immer mindestens 420 px. Doppelklick auf den Rand setzt sie zurück. Die Breite wird auf diesem Gerät gespeichert.

### Zustände, die du siehst

Der angezeigte Zustand wird jedes Mal, wenn die App Computer auflistet, mit der Sandbox abgeglichen, sodass ein Computer, der **Läuft** anzeigt, auch wirklich läuft. Das Panel aktualisiert sich selbst, solange es sichtbar ist: alle 3 Sekunden, während der Computer aufwacht, sonst alle 10 Sekunden, und noch einmal, wenn du zur App zurückkehrst.

| Zustand | Bedeutung |
| --- | --- |
| **Wird eingerichtet** | Der Computer wird zum ersten Mal erstellt. |
| **Startet** | Er wacht auf und stellt seine Dateien wieder her. |
| **Läuft** / **Inaktiv** | Er ist wach und bereit. |
| **Geht in den Ruhezustand** | Seine Dateien werden gespeichert, bevor er stoppt. |
| **Schläft** | Seine Dateien sind gespeichert, und er läuft nicht. Er wacht bei Bedarf auf. |
| **Gestoppt** | Er wurde gestoppt. |
| **Fehler** | Etwas ist schiefgegangen. Das Panel zeigt den Fehler, und **Erneut versuchen** versucht es noch einmal. |

## Schlafen und aufwachen

Ein Computer geht nach 5 Minuten in den Ruhezustand, wenn kein Bot auf ihm arbeitet, keine Befehle laufen und niemand ihn nutzt. Nutzen heißt, im Terminal oder in der Live-Ansicht zu tippen oder zu klicken, während du in der App bist; eine Live-Ansicht oder ein Terminal, das im Hintergrund offen bleibt, zählt nicht. Um für einen Computer eine längere Wartezeit (15, 30 oder 60 Minuten) zu wählen, stell unter **Verwalten** die Option **Geht in den Ruhezustand nach** ein. Eine längere Wartezeit kostet mehr. Der Ruhezustand speichert den Home-Ordner (deine Dateien, den Workspace des Bots und sein Browserprofil) und stoppt den Computer, sodass ein schlafender Computer nichts kostet.

Er wacht von selbst auf, wenn ein Bot ihn das nächste Mal braucht oder du die Live-Ansicht öffnest. Du kannst auch im Panel auf **Aufwecken** tippen oder auf **Ruhezustand**, um ihn sofort schlafen zu schicken. Alles im Home-Ordner kommt zurück, auch Anmeldungen im Browser.

### Updates

Ist ein neueres System (neue Tools und Fehlerbehebungen) bereit, zeigt ein laufender Computer unter seiner Kopfzeile **Update verfügbar**, und das Menü **⋯** der Live-Ansicht hat **Computer aktualisieren**. Ein Update startet den Computer neu: Deine Dateien bleiben, offene Fenster und laufende Programme werden geschlossen. Den Zeitpunkt wählst du: **Jetzt aktualisieren** oder **Später**, um die Karte einen Tag lang auszublenden. Arbeitet ein Bot auf dem Computer oder läuft noch ein Befehl, sagt die App das und fragt, bevor sie weitermacht. Ein Computer aktualisiert sich außerdem von selbst, wann immer er schläft und aufwacht, sodass die Karte bei den meisten nie lange zu sehen ist. Nichts aktualisiert einen Computer, während du oder ein Bot ihn nutzt.

## Dateien

Der Tab **Dateien** zeigt den Home-Ordner des Computers. Du kannst Ordner öffnen, **Nach oben** gehen, eine Datei **Herunterladen**, Dateien von deinem Gerät **Hochladen** und Dateien **Löschen**. Dateien, die deine Bots erstellen, und Dateien, die du hochlädst, erscheinen beide hier.

Dateien, die du in einem Chat anhängst, werden nach `~/workspace/uploads` auf den Computer des Bots hochgeladen. Verlinkt ein Bot eine Datei, die er erstellt hat, etwa `[report.md](workspace/report.md)`, tippe auf den Link, um sie in der Vorschau anzusehen und zu öffnen, zu speichern oder zu teilen. Siehe [Chat](/guide/chat).

Der Tab **Terminal** öffnet eine Shell auf demselben Computer, den die Bots nutzen, sodass du sehen und reparieren kannst, was sie getan haben. Tippe auf **Verbinden**, um eine Sitzung zu starten.

### Gesicherte Dateien eines ungenutzten Workspace

Hat niemand den Workspace 6 Monate lang genutzt, werden die gesicherten Dateien seiner Cloud-Computer (der gesicherte Home-Ordner und die Wiederherstellungspunkte) entfernt. Du bekommst 14 Tage und 3 Tage vorher eine E-Mail und eine Push-Benachrichtigung. Der Computer bleibt und startet neu, mit einem Hinweis, was passiert ist. Um deine Dateien zu behalten, lade sie vorher herunter: Öffne bei einem schlafenden Computer **Verwalten → Deine Daten** und tippe auf **Gespeicherte Dateien herunterladen**, um ein `.tar.gz` des Home-Ordners zu bekommen. Das weckt den Computer nicht. Siehe [Inaktive Konten](/guide/privacy#inactive-accounts).

## Der Browser und Anmeldungen

Der Browser des Bots speichert sein Profil im Home-Ordner, sodass Cookies und Anmeldungen Ruhezustand, Aufwachen und Wiederherstellungen überstehen. Melde dich einmal an, und der Bot bleibt angemeldet.

Ein Computer hat einen Browser und einen Bildschirm, also nutzt sie immer nur eine Arbeit gleichzeitig. Arbeitet der Bot in zwei Chats gleichzeitig und brauchen beide den Browser, wartet der zweite bis zu anderthalb Minuten auf den ersten; ist der Browser dann noch belegt, macht der Bot mit dem weiter, was ihn nicht braucht, oder sagt dir, dass er wartet. Auf einem Team-Computer gilt dasselbe zwischen Bots.

Braucht eine Website dich, zum Beispiel für ein CAPTCHA, einen Passkey oder eine Freigabe auf deinem Telefon, kann der Bot dich bitten, zu übernehmen. Das machst du selbst in der Live-Ansicht, und nichts, was du tippst, erreicht den Bot. Auf iPhone, iPad, Android, Mac und Linux kann ein Bot auch anbieten, die Website direkt auf deinem Gerät im [In-App-Browser](/guide/in-app-browser) von Casama zu öffnen. Ein Zwei-Faktor-Code ist etwas anderes: Dafür zeigt der Bot eine Code-Karte, nie eine Übernahme (siehe [Anmeldecodes](./connections.md#sign-in-codes)). Mehr unter [Steuerung übernehmen](#take-control-and-hand-back).

## Einen Computer verwalten

Im Tab **Verwalten** reparierst du einen Computer, siehst, was er kostet und enthält, und legst fest, wann er schläft. Ein Blick darauf weckt den Computer nie und hält ihn nicht wach; manche Teile füllen sich nur, während er an ist.

| Abschnitt | Was er bewirkt |
| --- | --- |
| **Funktioniert etwas nicht richtig?** | Lösungen, die du der Reihe nach versuchst: **Neu starten** (etwa 20 Sekunden, nichts geht verloren), **System zurücksetzen** (ein frisches System; `~/workspace` bleibt) und **Alles löschen** (wie neu). |
| **Wiederherstellungspunkte** | Gesicherte Kopien des Home-Ordners. Tippe bei einem auf **Wiederherstellen** oder auf **Jetzt Wiederherstellungspunkt speichern**. |
| **Speicherplatz** | Was die Festplatte füllt: deine Dateien, Apps und Tools, Caches, der Browser und Sonstiges. **Freigeben** entfernt nur Caches, nie deine Dateien, Tools, Einstellungen oder Anmeldungen. |
| **Läuft gerade** | Programme auf dem Computer, die aktivsten zuerst. **Stopp** beendet eines; die eigenen Bestandteile des Computers lassen sich nicht stoppen. |
| **Geht in den Ruhezustand nach** | 5, 15, 30 oder 60 Minuten ohne Nutzung. |
| **Diesen Monat** | Wie lange der Computer an war, was er gekostet hat und ein Balken pro Tag. |
| **Genutzt von** | Die Bots, die diesen Computer nutzen. Auf der Seite eines persönlichen Computers heißt dieselbe Liste **Erlaubte Bots**. |
| **Verlauf** | Was passiert ist, in ganzen Sätzen: aufgewacht, in den Ruhezustand gegangen, neu gestartet, zurückgesetzt, Wiederherstellungspunkt gespeichert, und wer es getan hat. |
| **Alle Dateien herunterladen** | Ein Zip von `~/workspace`, bis zu 1 GB. |

Ein Bot behält seinen eigenen Cloud-Computer, auch wenn du ihn auf deinen lässt. Schalte einen Bot unter **Erlaubte Bots** ein, und er kann auch auf deinem Computer arbeiten, aber nur bei Aufgaben, die du startest. Öffne den Bot und wähle **Läuft auf**: **Automatisch** (sein eigener Computer, außer eine Aufgabe braucht deinen), **Nur der Computer des Bots** oder **Nur mein Computer**. Für die letzte Option muss dein Computer an sein.

Ein Zurücksetzen speichert zuerst einen Wiederherstellungspunkt „Vor dem Zurücksetzen“ (standardmäßig an) und zeigt, was bleibt und was entfernt wird. Beim Löschen musst du außerdem den Namen des Computers eintippen. Das Zurücksetzen läuft im Hintergrund und zeigt seine Schritte; danach stellt **Rückgängig** alles aus diesem Wiederherstellungspunkt wieder her. Nur wer den Bot verwaltet (oder beim Team-Computer die Admins), kann ihn zurücksetzen.

Geht ein Computer kaputt, zeigt der Chat **Neu starten** und weitere Lösungen. Ein Bot kann seinen eigenen Computer auch neu starten, wenn er hängt.

## Wiederherstellungspunkte

Ein Wiederherstellungspunkt (auch Checkpoint genannt) sichert den Home-Ordner des Computers, damit du eine Änderung rückgängig machen kannst. Der Bot speichert automatisch einen vor Befehlen, die Daten zerstören, etwa `rm -r` oder `rm -f`, `git reset --hard`, `git clean -f`, Force-Pushes, das Deinstallieren von Paketen, `dd`, `mkfs` und `truncate -s 0`. Bots können vor riskanter Arbeit auch gezielt einen speichern.

Das Speichern kopiert den ganzen Home-Ordner, deshalb liegen automatische Wiederherstellungspunkte mindestens zehn Minuten auseinander, auf einem Computer mit großem Home-Ordner noch weiter. Ein Befehl, der kurz nach dem Speichern eines Punkts etwas löscht, läuft, ohne einen weiteren zu speichern. Wiederherstellungspunkte, die du oder der Bot anfordern, werden immer gespeichert.

So stellst du einen wieder her:

1. Öffne das Computer-Panel und geh zu **Verwalten**.
2. Tippe unter **Wiederherstellungspunkte** neben dem gewünschten auf **Wiederherstellen**.
3. Bestätige. Dateien, die seitdem geändert wurden, werden ersetzt.

Checkpoints erscheinen auch im Chat und in der Zeitleiste des Durchlaufs mit einer Taste **Wiederherstellen**.

Jeder Computer behält seine letzten 20 Wiederherstellungspunkte oder die der letzten 7 Tage, je nachdem, was weniger ist. Ältere werden gelöscht.

## Live-Ansicht

Die Live-Ansicht überträgt den Bildschirm eines Desktop-Computers per WebRTC in die App. Öffne sie im Tab **Bildschirm** (**Live-Ansicht öffnen** oder **Aufwecken und live zusehen**, wenn er schläft), über **Live-Ansicht** im Menü eines Computers oder aus der Hilfeanfrage eines Bots. Das Öffnen weckt einen schlafenden Computer.

Der Bildschirm des Computers steht an erster Stelle. Ein Status-Chip in der Kopfzeile zeigt **Live**, **Screenshots**, **Verbinde…**, **Verbindung wird wiederhergestellt…** oder **Pausiert**, im Live-Betrieb mit der Latenz; tippe darauf für Details. Auf breiten Bildschirmen läuft die Live-Ansicht direkt in der Seitenleiste. Tippe auf **Vollbild**, um sie zu vergrößern, und auf **Zurück in die Seitenleiste**, um zurückzukehren. Dreh ein Telefon quer für einen größeren Bildschirm: Die Bedienelemente wandern in die schwarzen Balken daneben.

Blockiert dein Netzwerk Live-Video, wechselt die Ansicht auf **Screenshots**, die sich etwa einmal pro Sekunde aktualisieren.

Bricht das Live-Video ab, nachdem es schon lief (der Server startet für ein Update neu oder das Netzwerk hakt kurz), zeigt der Chip **Verbindung wird wiederhergestellt…**, und die Ansicht versucht es etwa 45 Sekunden lang erneut, in der Zwischenzeit mit Screenshots. Klappt das nicht, bleibt sie bei Screenshots mit **Erneut versuchen**. Hattest du die Steuerung, bekommst du sie zurück.

Nach 5 Minuten ohne Eingabe, wenn kein Bot auf dem Computer arbeitet, fragt die Live-Ansicht **Schaust du noch zu?**. Ohne Antwort zeigt sie **Zum Stromsparen pausiert**, damit der Computer schlafen kann; **Fortsetzen** weckt ihn wieder. Der Stream pausiert auch, solange die App im Hintergrund ist.

### Das Dock

Die Bedienelemente sitzen unten in einem Dock, in Reichweite deines Daumens. Während du zusiehst, zeigt es, wer den Bildschirm hat, und **Steuerung übernehmen**. Während du die Steuerung hast:

| Aktion | Was sie bewirkt |
| --- | --- |
| **Tastatur** | Öffnet die Tastatur deines Telefons. Enter tippt auf dem Computer die Eingabetaste. Nur Touchscreens. |
| **Rechtsklick beim nächsten Tippen** | Macht dein nächstes Tippen zu einem Rechtsklick. Nur Touchscreens. |
| **Einsetzen** | Sendet die Zwischenablage deines Geräts an den Computer und drückt Strg+V. |
| **Kopieren** | Drückt Strg+C auf dem Computer und legt den kopierten Text in die Zwischenablage deines Geräts. |
| **Terminal und Dateien** | Lässt den Bot sein Terminal und seine Dateien weiter nutzen, während du den Bildschirm hast. Aus, bis du es einschaltest. |
| **Zurückgeben** | Gibt die Steuerung an den Bot zurück. |

**Mehr** (**⋯**) enthält **Screenshot speichern** und, während du die Steuerung hast, **Aufgabe beibringen**.

## Steuerung übernehmen und zurückgeben

Du kannst dem Bot jederzeit Maus und Tastatur abnehmen.

1. Tippe in der Live-Ansicht auf **Steuerung übernehmen**. Der Status wechselt zu **Du hast die Steuerung**.
2. Erledige, was nötig ist, etwa eine Anmeldung.
3. Tippe auf **Zurückgeben**. Optional fügst du eine **Notiz für den Bot** hinzu, zum Beispiel „Ich habe mich angemeldet, mach weiter“.
4. Bestätige mit **Zurückgeben**.

Während du die Steuerung hast, ist der Bot pausiert. Seine Browser- und Desktop-Aktionen warten, ebenso seine Shell- und Dateibefehle. Nichts, was du tippst oder siehst, wird an den Bot gesendet. Gibst du zurück, liest der Bot deine Notiz und sieht sich den Bildschirm neu an, bevor er weitermacht. Während er wartet, steht im Chat **Wartet darauf, dass du den Bildschirm zurückgibst…**.

Hat der Bot in der Zwischenzeit Terminal- oder Dateiarbeit zu tun, tippe im Dock auf **Terminal und Dateien**. Er macht damit weiter, und der Chat sagt das, während seine Browser- und Desktop-Aktionen weiter auf dich warten. Lass es aus, wenn du etwas Privates tippst: Von einem Terminal aus könnte ein Bot den Bildschirm ansehen.

Die Steuerung geht nach 15 Minuten ohne Eingabe von dir von selbst an den Bot zurück. Nur eine Person kann gleichzeitig die Steuerung haben. Andere sehen **Jemand anderes steuert gerade** und können nur zusehen.

### Wenn ein Bot um Hilfe bittet

Ein Bot kann dich bitten, zu übernehmen, zum Beispiel auf einer Anmeldeseite oder bei einem CAPTCHA. Du bekommst eine Benachrichtigung, und der Chat zeigt die Anfrage mit **Steuerung übernehmen**. Die Live-Ansicht zeigt „Der Bot fragt: …“ mit dem Grund. Übernimm und gib zurück wie oben, oder tippe auf **Schließen**, um abzulehnen. Eine Anfrage, die niemand beantwortet, läuft nach 24 Stunden ab.

Auf einer gewöhnlichen Anmeldeseite (E-Mail oder Benutzername und Passwort) zeigt die Karte außerdem **Login teilen**. Tippe darauf, gib die Zugangsdaten in die Karte ein und tippe auf **Speichern und anmelden**. Der Bot meldet sich dann selbst an:

- Die Zugangsdaten gehen in den Tresor. Der Bot sieht sie nie; er schreibt nur einen Platzhalter, der auf dieser Website und ihren Subdomains ausgefüllt wird, nirgendwo sonst.
- **Für das nächste Mal merken** ist zunächst an, damit der Bot die Zugangsdaten später wieder nutzen kann. Schaltest du es aus, werden sie gelöscht, wenn diese Aufgabe endet. Gespeicherte Zugangsdaten stehen in den Workspace-Einstellungen bei deinen anderen Geheimnissen, wo du sie löschen kannst.
- Nur der Bot, der gefragt hat, kann sie nutzen.
- Zugangsdaten, die du dir merken lassen hast, lassen sich bei einer späteren Aufgabe wiederfinden, und nur auf dieser Website.
- Zeigt die Website dann ein CAPTCHA, eine Prüfseite oder fragt nach einem Code, bittet dich der Bot doch, zu übernehmen.

Google, Apple, Microsoft, Banken und reine CAPTCHAs bieten immer nur **Steuerung übernehmen**: Sie blockieren automatische Anmeldungen oder verlangen Prüfungen, die nur du erledigen kannst.

## Ordner auf dem Team-Computer

Auf einem Team-Computer arbeitet jeder Bot in seinem eigenen Ordner, `~/workspace/bots/<name>`, und `~/workspace/shared` enthält, was die Bots gemeinsam nutzen. Beide werden angelegt, wenn der Bot sie zum ersten Mal braucht.

- Der Ordnername stammt vom Namen des Bots, etwa `research-bot`, mit `-2`, `-3` und so weiter, wenn zwei Bots kollidieren würden. Er bleibt, wenn du den Bot umbenennst, damit seine Dateien nicht wandern.
- Die Befehle des Bots starten in seinem eigenen Ordner. Pfade, die mit `shared/` oder `bots/` beginnen, zeigen in den Workspace, sodass jeder Bot den gemeinsamen Ordner auf dieselbe Weise erreicht.
- Das ist eine Konvention, keine Mauer. Bots auf einem Team-Computer teilen sich einen Linux-Benutzer und können technisch die Ordner der anderen erreichen. Gib einem Bot einen privaten Computer, wenn er echte Trennung braucht.

### Gleichzeitige Desktop-Nutzer

Ein Team-Computer hat einen Bildschirm. **Gleichzeitige Desktop-Nutzer** (1 bis 10, Standard 1) begrenzt, wie viele Bots gleichzeitig Desktop-Tools nutzen. Ist der Bildschirm belegt, arbeiten andere Bots mit Shell, Dateien und Browser weiter. Admins ändern das im Menü **Mehr** des Team-Computers unter **Einstellungen → Erweitert → Computer**.

## Netzwerk und ausgehender Verkehr

Beim Standardanbieter Docker hat ein Computer keinen direkten Weg ins Internet. Sein gesamter Verkehr läuft über den Egress-Proxy von Casama, der:

- ausgehendes HTTP und HTTPS zu öffentlichen Adressen erlaubt.
- private, Loopback-, Link-Local- (einschließlich Cloud-Metadaten), CGNAT-, Multicast- und reservierte Adressen ablehnt. Er prüft die Adresse, mit der er sich tatsächlich verbindet, sodass DNS-Tricks ihn nicht umgehen können.
- keinen Weg für anderen Verkehr hat. SSH und andere Protokolle außer HTTP erreichen das Internet nicht, also klone Repositorys über HTTPS.
- Grenzen für Verbindungen und Bandbreite pro Computer anwendet.

Computer können sich weder gegenseitig noch die internen Dienste von Casama erreichen.

## Computer über die CLI nutzen

Die [CLI](/develop/cli) arbeitet standardmäßig mit dem Team-Computer, oder mit `--computer` mit einem anderen:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Grenzen

- Shell-Befehle brechen standardmäßig nach 10 Minuten ab; ein Bot kann für einen Befehl bis zu 1 Stunde anfordern.
- Browser-Aktionen brechen nach 90 Sekunden ab, Desktop-Aktionen nach 60 Sekunden.
- Die Festplattengröße von 10 GB wird beim Anbieter Docker noch nicht durchgesetzt.
- Wiederherstellungspunkte sichern jedes Mal den ganzen Home-Ordner statt nur der Änderungen.
- Persönliche Computer (dein eigener, über die Desktop-App) haben keinen Tab **Verwalten**. Siehe [Dein eigener Computer](/guide/companion).
- Bots arbeiten überwiegend mit dem Bedienungshilfen-Baum des Bildschirms und Snapshots der Seite. Screenshots, die sie machen, werden als Dateien gespeichert, und Modelle, die Bilder lesen, sehen außerdem die neuesten zwei eines Durchlaufs.
- Bei E2B und Daytona haben Computer ihren eigenen Internetzugang, sodass die Sperre privater Adressbereiche durch den Egress-Proxy dort nicht greift.
- In der App gibt es keine Einstellung für Listen erlaubter oder gesperrter Domains pro Workspace.

Alle Zeitlimits und Obergrenzen in Casama findest du unter [Grenzen](/guide/limits).

## Verwandte Themen

- [Dein eigener Computer](/guide/companion)
- [In-App-Browser](/guide/in-app-browser)
- [Durch Vormachen beibringen](/guide/teach)
- [Coding-Agents](/guide/coding-agents)
- [Computer beim Selbst-Hosten](/self-hosting/computers)
- [Autonomie und Freigaben](/guide/autonomy)
- [Grenzen](/guide/limits)
- [Computer-Use-Agents, denen du zusehen und die du übernehmen kannst](https://casama.ai/learn/what-is-a-computer-use-agent) (auf casama.ai)
