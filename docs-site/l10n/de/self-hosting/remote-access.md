# Deinen Server auf dem Telefon nutzen (Casama Link)

Ein Casama-Server auf deinem eigenen Mac oder PC antwortet normalerweise nur auf diesem Computer. Casama Link gibt ihm eine `https://`-Adresse, die dein Telefon von überall erreicht – ohne Domain, ohne Router-Einstellungen und ohne offene Ports. Du meldest dich auf dem Telefon an, indem du einen Code scannst, und Benachrichtigungen erreichen die Casama-Apps aus dem App Store und von Google Play.

Diese Seite führt dich von einem Server auf deinem Computer bis zu deinem Telefon, das bei ihm angemeldet ist, und erklärt dann, was wohin geht, was es kostet und wie du es abschaltest. Casama Link kann einem selbst gehosteten Server auch die Computer und Modell-Credits von Casama Cloud geben; dieser Teil ist kostenpflichtig und hat eine eigene Seite: [Cloud-Computer und Credits](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Bevor du anfängst

Du brauchst:

- **Einen Server auf diesem Computer**, gestartet über die Einrichtung **Auf diesem Mac ausführen** der Desktop-App oder mit `--local` installiert. Siehe [Auf deinem Computer installieren](/self-hosting/desktop) und [Auf einem Server installieren](/self-hosting/server).
- **Dein Konto auf diesem Server.** Der Fernzugriff lässt sich nicht einschalten, solange sich niemand registriert hat, denn er schließt die Registrierung, und das erste Konto würde sonst dem gehören, der die Adresse zuerst findet.
- **Ein kostenloses Konto bei Casama Cloud**, in dem du Inhaber oder Admin eines Workspace bist. Du kannst eines anlegen, während du die Verknüpfung freigibst: siehe [Registrierung](/guide/getting-an-invite).
- **Ausgehenden Port 7844, TCP und UDP.** Der Container `connector` baut darüber eine Verbindung zu Cloudflare auf. Die meisten Heimnetzwerke erlauben das. Manche Firmennetzwerke und VPNs nicht.
- **Eine Casama Cloud, die Adressen vergibt.** Die CLI und die App nutzen `https://api.casama.ai`. Vergibt diese Cloud keine Adressen, bricht die Verknüpfung mit „Diese Casama Cloud vergibt keine Adressen.“ ab.

Ein Server, der schon eine eigene `https://`-Domain hat, braucht keine Adresse. Er kann sich trotzdem [nur für Benachrichtigungen verknüpfen](#link-without-an-address).

## Einrichten

### 1. Fernzugriff einschalten

**In der Desktop-App**, auf dem Computer, auf dem der Server läuft:

1. Öffne **Einstellungen** und dann **Casama Link** (unter „Verbindungen“). Die Zeile erscheint nur für den Inhaber der Instanz des Servers.
2. Wähle **Auf deinem Telefon nutzen**.
3. Dein Browser öffnet die Seite **Server verknüpfen** von Casama Cloud. Melde dich an, wenn du gefragt wirst, prüfe, dass dort derselbe Code wie in der App steht, wähle den Workspace und dann **Verknüpfen**.
4. Die App durchläuft **Diesen Server verknüpfen**, **Adresse erhalten**, **Server neu starten** und **Verbinden**. Der Neustart dauert etwa eine Minute.
5. Wenn alles fertig ist, zeigt die App einen QR-Code für dein Telefon.

Die Schaltfläche **Auf deinem Telefon nutzen** erscheint nur, wenn die App mit dem Server verbunden ist, den sie selbst installiert hat. Bei einem Server, den du anders installiert hast, zeigt der Bildschirm den Befehl unten.

**In einem Terminal**, im Installationsordner des Servers:

```sh
casama selfhost remote on
```

Er gibt einen Code und einen Link aus und öffnet den Link in einem Browser. Gib dort den Code frei (er gilt 15 Minuten). Der Befehl holt dann die Adresse, startet den Stack damit neu, wartet bis zu drei Minuten auf den Connector und gibt die Adresse aus.

| Option            | Funktion                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Wie dieser Server in Casama Cloud heißen soll. Standard: der Name der Maschine.              |
| `--invites`       | Lässt Personen, die du per E-Mail einlädst, ein Konto anlegen. Siehe [Wer sich registrieren kann](#who-can-sign-up). |
| `--no-invites`    | Schließt die Registrierung wieder.                                                               |
| `--relink`        | Verknüpft erneut, auch wenn der Server einen Schlüssel hat, zum Beispiel nachdem er widerrufen wurde.         |
| `--no-browser`    | Gibt nur den Link aus. Praktisch über SSH.                                               |
| `--cloud <url>`   | Nutzt eine andere Casama Cloud (Standard `CASAMA_CLOUD_URL`, dann `https://api.casama.ai`). |
| `-v`, `--verbose` | Zeigt die Ausgabe des Installers, während der Server neu startet.                              |

Prüfe es jederzeit:

```sh
casama selfhost remote status
```

Es sagt, ob die Adresse von außen antwortet, und wenn nicht, wo es hängt: beim Eintrag bei Casama Cloud, beim Connector oder bei der Adresse selbst.

### 2. Anmeldung in zwei Schritten einschalten

Die Adresse ist aus dem ganzen Internet erreichbar. Schalte die Anmeldung in zwei Schritten für dein Konto unter **Einstellungen → Anmeldung in zwei Schritten** ein, damit ein erratenes Passwort nicht reicht. Der Casama Link-Bildschirm erinnert dich daran, bis du es tust.

### 3. Auf deinem Telefon anmelden

1. Installiere Casama aus dem App Store oder von Google Play.
2. Scanne den Code:
   - mit der Kamera des Telefons und öffne dann den Link, oder
   - wähle auf dem Anmeldebildschirm der App **Code von deinem Computer scannen**.
3. Die App fragt, ob du dich bei der Adresse deines Servers anmelden willst (**Bei … anmelden?**). Wähle **Anmelden**.

Der Code enthält die Adresse des Servers und einen einmaligen Anmeldecode. Er funktioniert einmal, fünf Minuten lang, und wenn ein neuer Code angezeigt wird, verfällt der alte. Wer ihn scannt, ist als du angemeldet, also teile kein Bild davon. Jedes Mal, wenn ein Code genutzt wird, bekommt dein Konto einen Hinweis „Neue Anmeldung“. Hat dein Konto die Anmeldung in zwei Schritten, fragt das Telefon trotzdem nach dem zweiten Schritt.

So zeigst du wieder einen Code an:

- in der App: **Einstellungen → Auf anderem Gerät anmelden** oder **Anmeldecode zeigen** auf dem Casama Link-Bildschirm, oder
- in einem Terminal, in dem die CLI angemeldet ist: `casama pair`.

Beides funktioniert auf jedem Casama-Server, auch auf Casama Cloud. Du kannst die Adresse auch von Hand eingeben: Wähle auf dem Anmeldebildschirm des Telefons **Weitere Optionen** und dann **Server**.

### 4. Den Computer wach halten

Telefone erreichen den Server nur, solange der Computer an, wach und online ist. Schalte auf einem Mac auf dem Casama Link-Bildschirm **Diesen Mac wach halten, solange er am Strom hängt** ein. Das hält den Mac wach, solange Casama offen und das Ladegerät angeschlossen ist. Auf anderen Systemen änderst du die Energieeinstellungen des Computers selbst.

## So funktioniert’s

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **Verknüpfen.** Dein Server bittet Casama Cloud um einen Code. Ein Inhaber oder Admin eines Workspace gibt ihn frei, und der Server holt einmal einen Schlüssel ab (`kcc_…`). Dieser Schlüssel kann eine Adresse halten und Benachrichtigungen senden. Die Credits des Workspace kann er nicht ausgeben.
2. **Die Adresse.** Casama Cloud erstellt einen Cloudflare-Tunnel für deinen Server und zwei Namen auf `casama.link`: `https://<12 random characters>.casama.link` für die App und denselben Namen mit angehängtem `-p` für die [Seiten](/guide/pages) der Bots, die auf ihrem eigenen Origin bleiben.
3. **Der Connector.** Der Container `connector` (`cloudflared` von Cloudflare, mit fester Version) hält den Tunnel offen. Er baut nur ausgehende Verbindungen auf, und nichts auf deinem Computer wird im Netzwerk veröffentlicht. Die API holt das Geheimnis des Tunnels bei Casama Cloud ab und gibt es über ein privates Docker-Volume an den Connector weiter.
4. **Der Datenverkehr deines Telefons** geht zur Edge von Cloudflare und durch den Tunnel zu deinem Computer. Er läuft nie über die Server von Casama.
5. **Meldungen.** Jede Stunde teilt der Server Casama Cloud mit, dass er da ist. Wurde der Tunnel von Cloudflare neu erstellt, holt der Server das neue Geheimnis. Bleibt der Connector fünf Minuten lang getrennt, fordert der Server den Tunnel erneut an. Verliert er den Kontakt zu Casama Cloud, legt das nie eine funktionierende Adresse lahm: Das gespeicherte Geheimnis hält den Connector am Laufen.
6. **Die App auf dem Computer des Servers selbst** nutzt weiter die lokale Adresse (`CASAMA_LOCAL_URL`, zum Beispiel `http://localhost:8080`). Sie bleibt angemeldet und funktioniert ohne Internet. Nur andere Geräte nutzen die öffentliche Adresse.

### Wer was sehen kann

| Teil                     | Wer es sehen kann                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Deine Chats, Dateien und API-Aufrufe | Dein Server und Cloudflare während der Übertragung: TLS endet an der Edge von Cloudflare, wie bei jeder Website hinter Cloudflare, und der Tunnel zu deinem Computer ist erneut verschlüsselt. Die Server von Casama transportieren oder speichern sie nie. |
| Anmeldecodes            | Nur dein Server. Der Code steht im Teil des Links nach `#`, den Browser nicht an `casama.ai` senden, und das Telefon löst ihn bei deinem Server ein. Casama Cloud kann sich nicht bei deinem Server anmelden. |
| Benachrichtigungen            | Casama Cloud gibt sie mit ihrem Text an Firebase und Apple weiter, sofern **Private Benachrichtigungen** nicht eingeschaltet ist. Den Text und die Geräte-Tokens speichert es nicht. |
| Live-Video von unterwegs     | Das Relay leitet Video weiter, das es nicht lesen kann: WebRTC verschlüsselt es zwischen dem Computer des Bots und deinem Telefon. |
| Der Eintrag deines Servers     | Casama Cloud speichert den Workspace, mit dem er verknüpft ist, seinen Namen und seine ID, seine Adresse, die Plattform und Version, die er meldet, und wann er sich zuletzt gemeldet hat. |

Was Casama Cloud kann: Es betreibt die Tunnel und die `casama.link`-Namen in seinem eigenen Cloudflare-Konto und kann deshalb eine Adresse abschalten oder woandershin richten. Was durch den Tunnel geht, kann es nicht lesen. Wenn du überhaupt keinen Dritten im Weg haben willst, gib dem Server deine eigene Domain oder nutze stattdessen ein privates Netzwerk wie ein VPN.

## Wer sich registrieren kann

Das Einschalten des Fernzugriffs setzt `DISABLE_SIGNUP=true`, denn jeder, der die Adresse kennt, erreicht den Anmeldebildschirm. Wer schon ein Konto hat, meldet sich wie gewohnt an; allen anderen zeigt die App „Dieser Server nimmt keine neuen Konten an.“

Um mehr Personen hereinzulassen, schalte auf dem Casama Link-Bildschirm **Eingeladenen Personen die Registrierung erlauben** ein (oder führe `casama selfhost remote on --invites` aus). Dann kann nur eine E-Mail-Adresse mit einer offenen Einladung zu einem Workspace auf deinem Server ein Konto anlegen. Der Registrierungs-Hook des Servers prüft das, bevor das Konto angelegt wird, und lehnt die Registrierung ab, wenn die Prüfung nicht laufen kann. Um diese Einstellung zu ändern, startet der Server neu.

## Benachrichtigungen

Die Apps aus dem App Store und von Google Play nehmen nur Benachrichtigungen an, die mit dem eigenen Firebase-Schlüssel von Casama gesendet werden, und Anrufsignale auf dem iPhone nur mit dem eigenen Apple-Schlüssel von Casama. Ein verknüpfter Server ohne eigenen Firebase-Schlüssel (`FCM_SERVICE_ACCOUNT`) übergibt seine Benachrichtigungen und Anrufsignale daher an Casama Cloud, das sie weiterschickt.

**Private Benachrichtigungen** (auf dem Casama Link-Bildschirm, nur für den Inhaber der Instanz) behält den Text auf deinem Server. Das Telefon zeigt dann „Neue Aktivität“, Anrufsignale zeigen „Casama“ statt des Namens des Bots, und die App lädt den Rest von deinem Server, wenn du sie öffnest. Der Schalter wirkt innerhalb von Sekunden, ohne Neustart.

Der Fortschritt eines Bots auf dem Sperrbildschirm (eine Live-Aktivität auf dem iPhone oder die Live-Benachrichtigung von Android) läuft auf demselben Weg, sodass er auch bei geschlossener App aktuell bleibt. Mit eingeschalteten privaten Benachrichtigungen erfährt Casama Cloud nur, ob der Bot arbeitet, dich braucht oder fertig ist: Das Telefon zeigt das in eigenen Worten, ohne den Namen oder den Schritt des Bots. Ein Server, der gar nicht pushen kann, aktualisiert den Sperrbildschirm trotzdem, solange die App offen ist.

Ohne Verknüpfung füllt ein selbst gehosteter Server trotzdem den Posteingang in der App; er kann nur nicht an die Store-Apps pushen.

## Live-Ansicht abseits des Computers

Die Live-Ansicht des Desktops eines Bots ist Video über ein Relay. Das eigene Relay deines Servers lauscht nur auf deinem Computer, daher gilt:

| Wo du zusiehst                           | Was du bekommst                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| Auf dem Computer, auf dem der Server läuft       | Live-Video, wie immer. Kein Internet nötig.                         |
| Überall sonst, mit Casama Cloud-Abo Plus und höher | Live-Video über das Relay von Casama Cloud, und du kannst die Steuerung übernehmen. |
| Überall sonst, Abo Kostenlos                   | Der Bildschirm als Screenshot etwa einmal pro Sekunde.                    |

„Überall sonst“ schließt ein Telefon im selben WLAN ein: Es erreicht den Server ebenfalls über die öffentliche Adresse. Es zählt das Abo des Workspace von Casama Cloud, mit dem der Server verknüpft ist. Der Casama Link-Bildschirm (**Live-Ansicht von unterwegs**) und `casama selfhost remote status` zeigen, was gilt.

So wird das Relay erreicht: Dein Telefon verbindet sich direkt damit. Der Computer eines Bots hat außer dem Egress-Proxy keinen Weg ins Internet, daher leitet der Container `turn` bei eingeschaltetem Fernzugriff einen weiteren Port (3479, nie veröffentlicht) an dieses Relay weiter und nirgendwo sonst hin. Das Relay akzeptiert nur kurzlebige Zugangsdaten, die dein Server von Casama Cloud bekommt. Sie gelten bis zu 12 Stunden, und ein Server kann sie höchstens 24-mal am Tag anfordern.

## Wenn das Telefon den Server nicht erreicht

Antwortet der Server nicht mehr, während die App offen ist, zeigt eine Leiste über der App **Dein Casama-Server ist nicht erreichbar** oder **Dein Server ist offline**, wenn Cloudflare geantwortet hat, dein Computer aber nicht (der Computer schläft, ist aus oder ohne Internet). Die App prüft alle 10 Sekunden erneut und wenn du sie wieder in den Vordergrund holst, und lädt von selbst neu, sobald der Server antwortet. **Erneut versuchen** prüft sofort.

## Server pro Abo

Ein Workspace von Casama Cloud kann gleichzeitig so viele Server verknüpfen:

| Abo | Server | Live-Video abseits des Computers |
| ---- | ------- | --------------------------------- |
| Kostenlos | 1       | Nein (Screenshots)                  |
| Plus | 1       | Ja                               |
| Pro  | 3       | Ja                               |
| Max  | 10      | Ja                               |

Die Adresse, die Anmeldung per QR-Code und Benachrichtigungen sind in jedem Abo kostenlos. Siehe [Nutzung, Budgets und Abos](/guide/usage).

## Grenzen

- Uploads über die Adresse sind auf je 100 MB begrenzt, und eine Antwort muss innerhalb von 100 Sekunden beginnen. Das sind die Limits von Cloudflare.
- Die Adresse ist zufällig, aber nicht geheim. Behandle den Server als öffentlich: ein gutes Passwort und die Anmeldung in zwei Schritten.
- Benachrichtigungen über Casama Cloud sind pro Server auf 2.000 Geräte pro Stunde begrenzt.
- Bei einem Server, der sich 14 Tage lang nicht gemeldet hat, kann der Tunnel stillgelegt werden. Die Adresse bleibt, und der Tunnel kommt innerhalb einer Minute zurück, sobald der Server wieder startet.
- Eine Adresse, die du abgeschaltet hast, oder ein entfernter Server behält seinen Namen 90 Tage lang reserviert.
- Adressen, die für Phishing oder Malware genutzt werden, werden abgeschaltet. Melde eine auf [casama.link](https://casama.link/#report) oder an `security@casama.ai`.

## Ausschalten

In der App: **Einstellungen → Casama Link → Ausschalten**. In einem Terminal:

```sh
casama selfhost remote off
```

Die Adresse antwortet nicht mehr, der Connector stoppt, und der Server antwortet wieder nur auf diesem Computer. Jede Einstellung, die der Fernzugriff geändert hat, kehrt zu ihrem vorherigen Wert zurück, auch die Registrierung. Der Server bleibt verknüpft: Schaltest du es wieder ein, bekommt er dieselbe Adresse.

Um die Verknüpfung ganz zu lösen, entferne den Server in deinem Workspace von Casama Cloud: **Einstellungen → Abrechnung**, öffne **Kosten nach Server, Casama Link-Server und Schlüssel**, such ihn unter **Verknüpfte Server** und wähle **Entfernen**. Das gibt seinen Platz im Abo frei, auch wenn der Server offline oder weg ist.

## Ohne Adresse verknüpfen

Ein Server mit eigener Domain hat schon eine Adresse, kann aber ohne eigenen Firebase-Schlüssel die Store-Apps nicht benachrichtigen. Verknüpfe ihn nur für Benachrichtigungen und Anrufsignale mit Casama Cloud:

```sh
casama selfhost remote link
```

Er zeigt einen Code zur Freigabe, speichert den Schlüssel und startet den Server neu. Daran, wer den Server erreichen kann, ändert sich nichts: keine Adresse, kein Tunnel, und die Registrierung bleibt, wie sie ist. **Private Benachrichtigungen** funktioniert genauso. `remote link` nimmt `--name`, `--cloud`, `--relink`, `--no-browser` und `--verbose`.

## Was gesetzt wird

`casama selfhost remote on` und die Desktop-App schreiben diese Werte in `.env` und führen dann den Installer erneut aus, der den Container `connector` startet (Compose-Profil `link`). Von Hand bearbeiten solltest du sie nicht müssen.

| Name                     | Was es enthält                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` oder `off`. `on` startet den Connector und die Relay-Weiterleitung.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | Die Verknüpfung mit Casama Cloud. Ein verknüpfter Schlüssel hält eine Adresse und sendet Benachrichtigungen. Geld ausgeben kann er nicht. |
| `CASAMA_INSTANCE_ID`     | Die ID dieses Servers bei Casama Cloud. Dieselbe ID bekommt dieselbe Adresse zurück.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | Die öffentliche Adresse und die für die Seiten der Bots.               |
| `CASAMA_LOCAL_URL`       | Die Adresse auf diesem Computer, die seine eigene App weiter nutzt.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Wer ein Konto anlegen kann. Siehe [Wer sich registrieren kann](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, damit Rate-Limits den echten Aufrufer zählen. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | Die vorherigen Werte, damit das Ausschalten sie genau wiederherstellt.            |

`casama selfhost up`, `down` und `logs` fügen das Profil `link` von selbst hinzu, solange der Fernzugriff an ist.

## Fehlerbehebung

Fang mit `casama selfhost remote status` an und sieh dann unter [Fernzugriff](/self-hosting/troubleshooting#remote-access-casama-link) in der Fehlerbehebung nach. Sie folgt dem Weg der Anfrage: Telefon, Cloudflare, Connector und Casama Cloud.

## Siehe auch

- [Übersicht zu Casama Link](/guide/casama-link)
- [Cloud-Computer und Credits](/self-hosting/casama-link-cloud)
- [Self-Hosting](/self-hosting/)
- [Konfiguration](/self-hosting/configuration#casama-link)
- [Fehlerbehebung](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
