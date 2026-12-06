# Websites und Domains

Eine Website, die ein Bot für dich baut, kann ins Web, unter einer Adresse, die du jemandem nennen würdest: ein Name auf der Websites-Domain von Casama mit einem Tippen oder deine eigene Domain. Besucher öffnen sie wie jede Website, über HTTPS, ohne Anmeldung.

Eine Website ist eine deiner [Seiten](/guide/pages): dieselbe Seite in deiner [Bibliothek](/guide/library), mit denselben Versionen und Änderungen. Wenn du sie ins Web stellst, wird die Seite öffentlich.

## Eine Website ins Web stellen

<ReelEmbed id="e1" />

1. Bitte einen Bot um eine Website, zum Beispiel: „Mach eine dreiseitige Website für meine Bäckerei mit einem Kontaktformular.“
2. Öffne die Website in der **Bibliothek** und tippe auf **Im Web veröffentlichen**.
3. Wähle ihren Adressnamen. Die vollständige Adresse erscheint beim Tippen, und Casama prüft, ob sie frei ist.
4. Tippe auf **Veröffentlichen**.

Die Adresse lautet `https://<name>.<sites domain>`, zum Beispiel `https://crumb-bakery.<sites domain>`. Sie funktioniert sofort. Sobald sie im Web ist, zeigt der Bildschirm der Website die Adresse mit **Kopieren** und **Öffnen** sowie:

- **Von Suchmaschinen finden lassen**: zunächst aus. Solange es aus ist, werden Suchmaschinen gebeten, die Website nicht aufzuführen. Im Abo Kostenlos bleibt es aus.
- **Eigene Domain verwenden**: stellt die Website auf eine Domain deines Workspace, sofern der Server das anbietet.
- **Veröffentlichung aufheben**: nimmt die Website aus dem Web. Die Seite wird privat, und die Adresse bleibt deine, sodass eine erneute Veröffentlichung sie unter derselben Adresse zurückbringt.

Ein Bot kann auch eine seiner eigenen Seiten mit `sites.publish` ins Web stellen. Er fragt dich immer zuerst, weil die Seite öffentlich wird.

### Adressnamen

- 3 bis 40 Zeichen: Buchstaben a bis z, Ziffern und Bindestriche, ohne Bindestrich am Anfang oder Ende.
- Manche Namen sind für Casama reserviert (etwa `www`, `mail`, `api`, `admin`, `login`, `support`), und Namen, die wie die Anmeldeseite eines anderen Unternehmens aussehen (einer Bank, eines Zahlungsdienstleisters, einer großen E-Mail- oder Social-Media-Website), können nicht genutzt werden.
- Du kannst die Adresse einer Website einmal am Tag ändern. Der alte Name bleibt 90 Tage reserviert, damit alte Links nie die Website einer anderen Person zeigen. Dein Workspace kann ihn früher zurücknehmen.

### Was eine Website ausliefert

- Die Seite ist die Startseite, unter `/`. Die anderen Dateien der Website liegen unter ihren eigenen Pfaden: `/about.html`, `/img/logo.png`. Ein Link auf `/about` öffnet `about.html` (oder `about/index.html`).
- Eine `404.html` in den Dateien der Website wird für Adressen angezeigt, die nicht existieren.
- `robots.txt` und `sitemap.xml` werden für dich erstellt, sofern die Website keine eigenen hat. Solange Suchmaschinen nicht erlaubt sind, bittet `robots.txt` sie, fernzubleiben.
- Formulare funktionieren auf jeder Seite einer Website, die Eingaben annimmt. Antworten gehen an Casama, nie an einen anderen Server. Siehe [Seiten, die Eingaben annehmen](/guide/pages#pages-that-take-input).
- Eine Website lädt nur ihre eigenen Dateien. Skripte, Styles, Schriften und Bilder von anderen Websites werden nicht geladen; normale Links zu anderen Websites funktionieren.
- Seiten aktualisieren sich für Besucher innerhalb einer Minute nach einer Änderung.

### Einen Bot um eine gute Website bitten

Bots wissen, wie man eine Website fürs Web baut: eine `index.html`, relative Links, ein Titel und eine Beschreibung auf jeder Seite, eine `favicon.ico` und, wenn du willst, eine eigene `404.html`. Um die Inhaberschaft gegenüber der Google Search Console nachzuweisen, bitte den Bot, das Meta-Tag oder die Datei hinzuzufügen, die Google dir gibt.

### Das Badge und Meldungen

Jede Website unter einer Casama-Adresse zeigt in einer Ecke einen kleinen Link **Made with Casama · Report**. Besucher nutzen **Report**, um Casama über Phishing, Malware oder Illegales zu informieren. Wenn drei verschiedene Personen eine Website melden, geht sie auf allen Adressen gleichzeitig offline, bis jemand sie prüft. Die eigene Seite der Websites-Domain nimmt Meldungen ebenfalls nach Adresse entgegen.

## Eigene Domain verwenden

Eine Website kann auch unter einer Domain öffnen, die deinem Workspace gehört, etwa `www.crumbbakery.com`. Admins des Workspace verbinden Domains unter **Einstellungen** → **Domains** oder auf dem Bildschirm einer Website mit **Eigene Domain verwenden**.

1. Tippe auf **Eigene Domain verbinden** und gib die Domain ein: `crumbbakery.com`, `www.crumbbakery.com` oder eine Subdomain wie `shop.crumbbakery.com`. Wähle die Website, die sie zeigen soll.
2. Casama zeigt die DNS-Einträge, die du hinzufügen musst, jeweils mit **Kopieren**. Füge sie dort hinzu, wo das DNS deiner Domain verwaltet wird (oft bei dem Unternehmen, bei dem du sie gekauft hast). Kennt Casama dieses Unternehmen, sind die Schritte darauf zugeschnitten.
3. Casama prüft von selbst: in der ersten Stunde jede Minute, danach jede Stunde. **Erneut prüfen** prüft sofort. Neben jedem Eintrag siehst du, ob Casama ihn schon findet.
4. Sobald die Einträge gefunden sind, bekommt die Domain ihr Zertifikat (meist innerhalb weniger Minuten) und zeigt dann **Live**. Besucher der Casama-Adresse der Website werden ab dann auf deine Domain weitergeleitet.

### `www` und die Domain ohne Präfix

Wenn du `crumbbakery.com` oder `www.crumbbakery.com` eingibst, werden beide verbunden. `www` funktioniert immer: Es ist ein CNAME-Eintrag. Ob `crumbbakery.com` selbst die Website öffnen kann, hängt von deinem DNS-Anbieter ab:

| Dein DNS | Was du für `crumbbakery.com` hinzufügst |
|---|---|
| Cloudflare | Ein CNAME auf der Root-Ebene (Cloudflare flacht ihn ab), auf **DNS only** gesetzt, plus den TXT-Eintrag |
| Alles andere | Schalte bei deinem Registrar eine **Weiterleitung** von `crumbbakery.com` auf `https://www.crumbbakery.com` ein |

Der Bildschirm der Domain sagt, was zutrifft. Ein Host ist der **primäre**; jeder andere Host der Website leitet Besucher dorthin weiter. **Als primär festlegen** ändert das.

### Verbunden bleiben

- Die Einträge bleiben bestehen, solange die Domain deine Website zeigt. Casama prüft einmal am Tag, ob sie noch da sind. Fehlen sie 7 Tage in Folge, wird die Domain **getrennt**, und du bekommst eine E-Mail. Trag sie wieder ein und tippe auf **Erneut prüfen**.
- Einträge, die nie gefunden werden, werden nach 7 Tagen aufgegeben, ein Zertifikat, das nie kommt, nach 72 Stunden; die Domain zeigt dann **Erfordert Aufmerksamkeit** und den Grund. **Erneut prüfen** fängt von vorn an.
- Eine Domain gehört jeweils zu einem Workspace. Hat ein anderer Workspace begonnen, sie zu verbinden, aber nie die Einträge hinzugefügt, kannst du sie nach einer Stunde übernehmen. Hat ein anderer Workspace sie nachgewiesen, zeigt Casama einen TXT-Eintrag, mit dem du nachweist, dass sie dir gehört, und verschiebt sie dann.
- **Trennen** entfernt eine verbundene Domain aus Casama. Entferne ihre Einträge auch bei deinem DNS-Anbieter.

Ein Bot kann eine seiner eigenen Websites mit `domains.connect` auf eine Domain richten, die der Workspace schon hat. Er fragt immer zuerst. Bots können keine Domains verbinden, kaufen oder verschieben.

## Eine Domain kaufen

Auf Casama Cloud können Admins eines Workspace mit bezahltem Abo eine Domain für eine Website kaufen, ohne DNS anzufassen.

1. Tippe unter **Einstellungen** → **Domains** auf **Domain finden** und gib einen Namen oder ein paar Wörter ein. Casama zeigt Namen mit jeder Endung, die es verkauft (.com .net .org .co .io .app .dev .xyz .me .info), mit dem Preis für das erste Jahr und dem Verlängerungspreis. Vergebene und Premium-Namen sind ausgegraut.
2. Tippe auf **Kaufen**. Beim ersten Mal gibst du die Angaben zum Domaininhaber ein: die Person oder das Unternehmen, auf die die Domain registriert wird. Als E-Mail ist zunächst die deines Kontos eingetragen. Setze das Häkchen, dass du die [Domain-Bedingungen](/guide/domain-terms) akzeptierst.
3. Bezahle im Browser. Ist **Automatisch verlängern** an, speichert die Zahlung auch deine Zahlungsmethode für Verlängerungen, und spätere Käufe werden ohne Browserschritt darüber abgerechnet.
4. Casama registriert die Domain, richtet ihr DNS ein und lässt sie auf die gewählte Website zeigen. Sie ist in wenigen Minuten live, ohne dass du etwas hinzufügen musst.

Gut zu wissen:

- **Preise verstehen sich zzgl. Steuern**; der Zahlungsanbieter schlägt Steuern auf, wo sie anfallen. Der Verlängerungspreis wird aus den Kosten des Registrars am jeweiligen Tag berechnet und auf dem Bildschirm der Domain sowie im Hinweis einen Monat vorher angezeigt.
- **Käufe sind endgültig, sobald eine Domain registriert ist.** Kann eine bezahlte Domain nicht registriert werden (jemand anderes war schneller, ihr Preis ist gestiegen oder der Registrar hat sie abgelehnt), erstattet Casama dir von selbst den vollen Betrag und informiert dich.
- **Bestätige die E-Mail-Adresse des Domaininhabers.** Innerhalb von 15 Tagen schickt der Registrar eine E-Mail an die Adresse des Domaininhabers; öffne sie und bestätige. Die Domain-Regeln verlangen das, und die Domain funktioniert nicht, bis es erledigt ist. Der Bildschirm der Domain zeigt den Schritt, bis er erledigt ist.
- Eine Domain wird jeweils für ein Jahr registriert und verlängert sich jedes Jahr. Die Registrierungsdaten sind privat: Der Registrar entfernt sie kostenlos aus öffentlichen Abfragen.
- Ein Workspace kann in seinen ersten 30 Tagen 3 Domains kaufen und danach 10 pro Monat. Den ersten Kauf eines brandneuen Workspace prüft Casama vor der Registrierung, was ein paar Stunden dauern kann.
- Kaufen und Verlängern gibt es im Web, in der Desktop-App und in den Apps für iPhone, iPad und Mac aus dem App Store in den USA. In der Android-App und in den App-Store-Apps anderer Länder kannst du deine Domains sehen, verbinden und verwalten und die automatische Verlängerung ausschalten; kaufen oder verlängern kannst du sie über Casama im Web oder in der Desktop-App.

Bots können mit `domains.search` Namen und Preise nachschlagen, und ihre Antwort verlinkt auf **Domain finden**. Nur eine Person kann eine Domain kaufen.

## Eine gekaufte Domain behalten

Alles zu einer gekauften Domain findest du auf ihrem Bildschirm unter **Einstellungen** → **Domains**.

### Verlängern

- **Automatisch verlängern** (standardmäßig an) belastet etwa zwei Wochen vor Ablauf der Domain die beim Kauf gespeicherte Zahlungsmethode zum Verlängerungspreis dieses Tages. Schlägt die Belastung fehl, informiert dich Casama und versucht es 10, 7 und 3 Tage vorher erneut.
- Du bekommst einen Hinweis und eine E-Mail einen Monat vorher (mit dem Preis und der Angabe, ob abgebucht wird), eine Woche vorher und am Tag davor. Das sind Pflichthinweise zu etwas, das dir gehört, daher kommen sie auch an, wenn andere E-Mails ausgeschaltet sind.
- **Jetzt verlängern** verlängert jederzeit um ein Jahr, im Browser. Frühes Verlängern kostet nie Tage: Das Jahr wird an das aktuelle Ablaufdatum angehängt.
- Ist **Automatisch verlängern** aus, bekommst du trotzdem jeden Hinweis, und nichts wird abgebucht.

### Wenn sie abläuft

- Am Ablaufdatum funktioniert die Domain nicht mehr, und die Website darauf ebenfalls nicht.
- Danach kann sie noch 25 Tage lang mit **Jetzt verlängern** zum normalen Preis verlängert werden. Du bekommst 3 Tage und 20 Tage danach eine Erinnerung.
- Danach nimmt der Registrar sie zurück. Eine Zeit lang lässt sie sich eventuell noch gegen eine Wiederherstellungsgebühr über den Support wiederherstellen; das ist nicht garantiert.

### DNS-Einträge

**DNS-Einträge** zeigt die Einträge der Domain, live vom Registrar gelesen. Füge A-, AAAA-, CNAME-, MX-, TXT- und SRV-Einträge hinzu, ändere oder lösche sie: für E-Mail bei einem anderen Anbieter (MX, SPF, DKIM, DMARC), eine Subdomain, die woanders hinzeigt, oder einen Eintrag zur Website-Verifizierung. Die Einträge, die deine Casama-Website nutzt, sind markiert und gesperrt; sie werden entfernt, indem du die Website trennst.

Um eine andere Website auf einer Subdomain (`shop.bakery.com`) zu zeigen, brauchst du keine Einträge: Verbinde sie, und Casama fügt ihren Eintrag selbst hinzu.

### Kontaktdaten und die E-Mail-Adresse des Domaininhabers

**Kontaktdaten** ändert die Angaben zum Domaininhaber für jede Domain, die der Workspace gekauft hat. Eine geänderte E-Mail-Adresse muss erneut bestätigt werden: Der Registrar schickt eine E-Mail an die neue Adresse. Bis die E-Mail-Adresse des Domaininhabers bestätigt ist, zeigt der Bildschirm der Domain den Schritt mit **Erneut senden**, und Casama erinnert dich 3, 7 und 12 Tage nach dem Kauf.

### Eine Domain zu einem anderen Registrar umziehen

1. Tippe auf dem Bildschirm der Domain auf **Zu einem anderen Registrar umziehen**. Eine neue Domain kann 60 Tage nach dem Kauf nicht umziehen (eine Domain-Regel); der Bildschirm nennt das Datum.
2. Die Person mit Inhaber-Rolle im Workspace gibt zur Bestätigung den Namen der Domain ein. Eventuell wirst du gebeten, dich erneut anzumelden.
3. Casama entsperrt die Domain und zeigt ihren Transfercode einmal an. Gib ihn an den neuen Registrar weiter. Die Inhaberin oder der Inhaber bekommt eine E-Mail, dass ein Code ausgestellt wurde, und die Admins einen Hinweis.
4. **Wieder sperren** sperrt sie erneut, falls du es dir anders überlegst; Casama sperrt sie nach 14 Tagen wieder, wenn kein Transfer begonnen hat.

Ist der Umzug abgeschlossen, wird die Domain als verbunden angezeigt: Die Website bleibt online, solange das DNS der Domain beim neuen Registrar noch hierher zeigt.

### Einen Workspace mit gekauften Domains löschen

Die Domains bleiben bis zu ihrem Ablauf auf den Domaininhaber registriert, verlängern sich aber nicht mehr, und ihre Websites gehen offline. Der Domaininhaber bekommt eine E-Mail dazu und kann beim Support den Transfercode anfordern, um sie umzuziehen.

## Grenzen

| | Kostenlos | Plus | Pro | Max |
|---|---|---|---|---|
| Live-Websites | 1 | 3 | 10 | 50 |
| Domains (verbunden oder gekauft) | 0 | 1 | 5 | 20 |
| Suchmaschinen dürfen eine Website aufführen | Nein | Ja | Ja | Ja |

Hast du das Limit erreicht, nimm eine Website offline, bevor du eine weitere veröffentlichst, oder führe ein Upgrade durch. Selbst gehostete Server haben keine Limits.

Ändert sich dein Abo und hat dein Workspace mehr Domains, als es enthält, ändert sich 14 Tage lang nichts; du wirst am ersten und am zehnten Tag informiert. Danach werden die neuesten Domains über dem Limit **pausiert**: Besucher werden auf die eigene Casama-Adresse der Website geleitet, die weiterhin funktioniert. Nichts wird gelöscht, und ein Upgrade bringt sie innerhalb einer Stunde zurück.

Eine Website wird sofort nicht mehr ausgeliefert, wenn ihre Seite privat gemacht, aus der Bibliothek gelöscht oder nach Meldungen entfernt wird oder wenn ihr Workspace gesperrt wird. Wird eine Löschung rückgängig gemacht, kommt sie zurück.

## Wer veröffentlichen darf

Alle, die die Seite ändern dürfen: die Person, für die sie erstellt wurde, und die Personen, die den Bot verwalten. Auf Casama Cloud musst du deine E-Mail-Adresse bestätigt haben.

## Selbst gehostete Server

Website-Adressen sind aus, bis der Server eine Websites-Domain hat, und verbundene Domains brauchen einen Server, der Zertifikate für sie erstellt. Siehe [Konfiguration](/self-hosting/configuration#sites-and-domains). Auf einem selbst gehosteten Server ist der TXT-Eintrag immer erforderlich.
