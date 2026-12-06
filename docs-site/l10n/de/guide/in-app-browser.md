# Ein Browser, den deine Bots auf deinem Telefon, Mac oder Linux-Computer nutzen können

Deine Bots surfen schon auf ihrem eigenen Computer. Auf iPhone, iPad, Android, Mac (macOS 14 und neuer) und Linux (mit WebKitGTK 4.1, 2.40 oder neuer) können sie außerdem einen kleinen Browser direkt in Casama nutzen, während du zusiehst.

<ReelStrip :ids="['a1', 'a11', 'a16', 'b9']" />

## Wann er genutzt wird

Für normale Recherche und Routinen im Hintergrund nutzen Bots weiter ihren eigenen Computer, damit sie arbeiten können, während du anderes erledigst. Casama nutzt den Browser deines Geräts oder bietet ihn an, wenn es hilft:

- **Du bittest darum.** Sag „öffne booking.com auf meinem Telefon“, „auf meinem Mac“, „auf meinem Computer“ oder „hier“.
- **Eine Website braucht deine Anmeldung oder blockiert den Computer des Bots.** Casama zeigt direkt im Chat eine Karte **Browser-Auswahl**: **Auf diesem Telefon / Auf diesem Mac / Auf diesem Computer**, **In deinem Chrome** (wenn Casama for Chrome online ist) oder **Auf dem Computer deines Bots**, mit **Für diese Website merken**. Selbst wenn eine Website eine Sperrseite nutzt, die Casama nicht automatisch erkannt hat, bietet der Bot diese Karte an, damit du entscheidest.
- **Eine Website, die du für dieses Gerät gemerkt hast.** Sobald du „Für diese Website merken“ wählst (oder eine Website in den Einstellungen hinzufügst), öffnen deine Bots sie direkt dort, ohne zu fragen.
- **Du hast „Immer dieses Gerät“ gewählt.** Dann geht jede Seite, die ein Bot in einem Chat öffnet, den du offen hast, an diesen Browser, sodass du alles siehst, was er tut. Sein eigener Computer wird nur genutzt, wenn du darum bittest, für Dinge, die dieser Browser nicht kann, oder wenn du nicht im Chat bist (Routinen laufen dort weiter).

## Die Browser-Taste

Eine **Globus-Taste** sitzt in der oberen Leiste des Chats eines Bots, neben der Anruftaste, überall dort, wo der Browser dieses Geräts bereit ist. Tippe darauf, um den Browser zu öffnen: die Seite, die ein Bot gerade nutzt, oder sonst dein eigenes Surfen mit einem Adressfeld. Drück lange darauf (Rechtsklick auf einem Computer) für **Bots surfen hier**, derselbe Schalter wie **Immer dieses Gerät** in den Einstellungen. Die Taste ist eingefärbt, solange er an ist.

Hast du denselben Chat auf mehr als einem Gerät offen (zum Beispiel auf deinem Telefon und deinem Mac oder Linux-Computer), öffnet Casama den In-App-Browser auf dem Gerät, von dem du deine letzte Nachricht gesendet hast.

## Einrichtung und Einstellungen

Es gibt keinen manuellen Kopplungsschritt: Sobald du dich auf einem unterstützten Telefon, Mac oder Linux-Computer anmeldest, ist er für alle deine Bots bereit. Du kannst ihn jederzeit unter **Einstellungen → Geräteverbindungen → Browser auf diesem Telefon** (oder **Browser auf diesem Mac** / **Browser auf diesem Computer**) anpassen:

- **Wenn ein Bot einen Browser braucht:** **Immer dieses Gerät**, **Fragen, wenn es hilft** (Standard), **Immer der Computer des Bots** oder **Dieses Gerät bevorzugen** (nur Anmeldungen und blockierte Websites).
- **Bots, die ihn nutzen dürfen:** **Alle deine Bots** (Standard), oder schalte das aus, um einzelne Bots auszuwählen.
- **Websites:** gemerkte Websites ansehen und entfernen (**Immer**, **Computer des Bots (nicht fragen)** oder **Nie**).
- **Bei einer Website anmelden:** Öffne selbst eine Website, melde dich an und tippe auf **Meine Bots diese Website nutzen lassen**. Nichts, was du selbst ansurfst, wird irgendwohin gesendet.
- **Browserdaten löschen:** meldet diesen Browser bei jeder Website ab.

## Während ein Bot dort arbeitet

- Auf Telefonen und in schmalen Fenstern zeigt eine kleine Karte im Chat die Seite; tippe darauf für die volle Ansicht. Auf breiten Bildschirmen (Tablets, Mac und Linux) öffnet sich der Browser in der Seitenleiste neben dem Chat, mit Symboltasten für **Übernehmen**, **Zurückgeben** und **Stopp**.
- Während ein Bot die Seite steuert, umgibt ein leuchtender Rahmen in deiner Markenfarbe die Seite, und der Cursor des Bots zeigt, wo er klickt und tippt. Wenn der Bot pausiert, um zu fragen oder zu übergeben, wird der Rahmen gleichmäßig bernsteinfarben. (Mit „Bewegung reduzieren“ bleibt der Rahmen ruhig.)
- **Berühre oder klicke die Seite an, und der Bot pausiert.** Tippe auf **Zurückgeben**, wenn du fertig bist.
- Vor einem Schritt, der etwas sendet, postet, löscht, teilt oder dich anmeldet, fragt der Bot. Hat deine Nachricht ihn gebeten, dich zu registrieren oder anzumelden („registriere mich auf sitegpt.ai“), gilt das als dein Ja für die Registrierungs- oder Anmeldetaste auf der Website, die er dafür geöffnet hat, nur in diesem Durchlauf; alles andere fragt weiterhin.
- **Anmelden:** Wenn eine Website nach einem Login fragt, zeigt der Bot eine Anmeldekarte mit **Auf Seite anmelden** (du übernimmst und tippst es selbst ein) oder **Login teilen** (im Tresor für diesen Bot und diese Website gespeichert, sodass Casama es nur auf dem Host dieser Website ausfüllt; der Bot sieht das Passwort nie). Google, Apple, Microsoft und PayPal bitten dich immer, dich selbst auf der Seite anzumelden.
- Käufe und Passwortänderungen schließt du selbst ab: Der Bot hält an und sagt dir, was noch fehlt.
- Kartennummern tippst du selbst ein. **E-Mail-Codes:** Wenn eine Website einen Einmalcode per E-Mail schickt, während der Bot dich registriert, kann der Bot ihn in seinem eigenen Postfach, deinem verbundenen Gmail oder Outlook oder in einem Code finden, den du im Chat eingegeben hast. Casama füllt ihn einmal, während dieses Durchlaufs, auf der Website aus, die ihn gesendet hat; er gelangt nie in eine andere Website, und der Bot sieht ihn nie. Jedes andere Codefeld füllst du selbst aus.
- **Du bist dran:** Wenn ein Schritt dich braucht, sagt der Bot zuerst im Chat, was zu tun ist (zum Beispiel „Gib den Code aus deiner E-Mail in das Feld ein und tippe dann auf Zurückgeben“), die Seite zeigt dieselbe Zeile, und der Bot wartet auf **Zurückgeben**. Er fragt dich nach jedem Feld nur einmal.
- Ein Bot sieht nie Passwörter, Kartennummern oder Codes. In seinen Antworten erscheinen deine eigene Konto-E-Mail und Telefonnummer als „deine E-Mail“ und „dein Telefon“.
- **Stopp** beendet es sofort.

## Gut zu wissen

- **Telefone:** Funktioniert, solange dieser Chat auf dem Bildschirm offen ist, und hält den Bildschirm deines Telefons wach, während der Bot arbeitet. Bricht deine Verbindung kurz ab oder wechselst du kurz weg, wartet Casama bis zu 30 Sekunden, bis das Gerät zurückkommt, bevor es anhält.
- **Mac und Linux:** Funktioniert, solange das Casama-Fenster offen ist, auch wenn es hinter einer anderen App liegt. Das Schließen oder Minimieren des Fensters oder das Beenden hält es an. Mac braucht **macOS 14 oder neuer**; Linux nutzt **WebKitGTK 4.1 (2.40 oder neuer)** des Computers und startet ohne es ganz normal (Einstellungen → Geräteverbindungen zeigt den Installationsbefehl für deine Distribution, wenn es nicht installiert ist). Unter Linux X11 erscheint die Live-Seite eingebettet mit einem nativen Cursor; unter Wayland zeigt die Ansicht Live-Screenshots und öffnet ein eigenes Fenster, wenn du übernimmst oder dich anmeldest.
- **Windows:** Nutze [Casama for Chrome](/guide/chrome) für deinen eigenen angemeldeten Browser.
- Anmeldungen bleiben im eigenen Cookie-Speicher von Casama auf deinem Gerät; Anmeldungen aus Safari und Chrome werden nicht geteilt.
- Websites für Banking, Gesundheit, Passwortmanager und amtliche Ausweise bleiben aus, außer du schaltest eine Art ein, und dann fragt jeder Besuch nach.
- Beim Abmelden wird die Kopplung deines Geräts automatisch aufgehoben. Workspace-Admins können die Funktion unter **Workspace-Einstellungen → Datenschutz** ausschalten.

## Verwandte Themen

- [Computer](/guide/computers)
- [Dein eigener Computer](/guide/companion)
- [Casama for Chrome](/guide/chrome)
- [Datenschutz und Sicherheit](/guide/privacy)
