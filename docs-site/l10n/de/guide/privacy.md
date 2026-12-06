# Datenschutz und Sicherheit

Deine Chats, Erinnerungen und Dateien gehören dir. Diese Seite zeigt, wie du deine Daten exportierst, dein Konto löschst, festlegst, wie lange der Durchlaufverlauf aufbewahrt wird, Workspace-Inhalte verschlüsselst und deine Anmeldung schützt. Sie erklärt auch, was Casama nie an ein Modell oder irgendwohin sonst schickt.

<ReelEmbed id="g7" />

## Live-Karten

Wetter-, Preis-, Kurs- und andere Live-Karten fragen öffentliche Datendienste nur nach dem, was nachgeschlagen wird (ein auf etwa einen Kilometer gerundeter Ort, ein Tickersymbol, eine Währung, ein Wort; bei Flugpreisen die Orte, Daten und die Anzahl der Reisenden; bei einer Sendung ihre Sendungsnummer), nie nach deinem Namen, Konto oder Chat. Eine Preisbeobachtung speichert die Reise und den letzten Preis auf dem Server von Casama, bis sie endet, und die Prüfungen senden nur die Reise. Wenn eine Flugpreiskarte sagt, dass ihre Links Affiliate-Links sind, öffnet **Buchen** zuerst den Link des Affiliate-Netzwerks, sodass dieses Netzwerk das Tippen sieht, bevor sich die Buchungswebsite öffnet. **Bei Aviasales vergleichen** funktioniert genauso: Es öffnet den Link des Affiliate-Netzwerks mit der Reise (Orte, Daten, Reisende und Klasse) und dann Aviasales. Deine Heimatstadt für Karten (**Einstellungen > Karten**) ist eine Stadt, keine Adresse. Siehe [Live-Karten](/guide/live-cards).

## Melden oder blockieren

Wenn die Antwort eines Bots schädlich ist, drücke lange darauf (oder klicke am Computer mit der rechten Maustaste) und wähle **Antwort melden**. Du kannst auch einen mit deinem Team geteilten Bot über sein Profil melden, einen Galerie-Eintrag über seine Seite und eine Person über **Einstellungen > Personen**. Meldungen gehen an die Personen, die den Server betreiben; sie prüfen jede einzelne und können Inhalte entfernen oder einen Workspace sperren.

Tippe unter **Einstellungen > Personen** auf eine Person, um sie zu **blockieren**. Blockierte Personen können dich nicht in einen Workspace einladen, und wenn du jemanden meldest, wird diese Person ebenfalls blockiert. Blockierungen siehst und hebst du auf unter **Einstellungen > Datenschutz > Blockierte Personen**.

## Deine Daten exportieren

1. Öffne **Einstellungen** und tippe unter **Anmeldung & Sicherheit** auf **Datenschutz**.
2. Tippe unter **Deine Daten** auf **Meine Daten exportieren**.
3. Speichere oder teile die ZIP-Datei. Die App zeigt **Export bereit** mit der Größe an.

Über die CLI:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

Der Export wird mit deinen eigenen Berechtigungen erstellt und enthält also genau das, was du sehen kannst. Er enthält `account.json`, `workspaces.json` und einen Ordner pro Workspace mit JSON-Dateien für Bots, Unterhaltungen, Nachrichten, Anhänge, Durchläufe und ihre Ereignisse, Freigaben, Erinnerungen, Skills, Routinen, Tickets, Computer, Checkpoints, Verbindungen, Nutzung, Abrechnungsdaten, Mitglieder und das Audit-Log.

Er enthält nie Secret-Werte, Modellschlüssel, Token-Hashes, Push-Tokens von Geräten, Gedächtnisvektoren oder Sprachaufnahmen. Secrets und Schlüssel erscheinen nur mit ihrem Namen.

Der Export enthält nicht, was Bots in der [Bibliothek](/guide/library) erstellt haben, etwa Seiten, Bilder und aufbewahrte Dateien. Öffne oder lade sie aus der Bibliothek herunter. Um einen einzelnen Chat zu behalten, exportiere ihn für sich als Markdown oder JSON (`GET /v1/conversations/{id}/export`).

## Dein Konto löschen

1. Öffne **Einstellungen → Datenschutz**.
2. Tippe unter **Gefahrenbereich** auf **Mein Konto löschen**.
3. Gib zur Bestätigung deine E-Mail-Adresse ein.

Du wirst sofort überall abgemeldet, deine Geräte bekommen keine Push-Benachrichtigungen mehr, und die App zeigt das Datum, an dem deine Daten gelöscht werden. Über die CLI:

```sh
casama account delete --confirm ana@example.com
```

### Was gelöscht wird

| Was | Wann |
| --- | --- |
| Deine Sitzungen, Push-Geräte und geteilten Gerätedaten | Sofort |
| Verlängerungen von Abos, die du im Web bezahlst | Sofort (siehe [Bezahlte Abos](#paid-plans)) |
| Workspaces, in denen du der einzige Inhaber bist, mit ihren Bots, Chats und Computern (einschließlich Computer-Snapshots) | Nach der Kulanzfrist |
| Dein Konto | Nach der Kulanzfrist |
| Deine Mitgliedschaft in Workspaces, die einen weiteren Inhaber haben | Nach der Kulanzfrist; der Workspace und seine Daten bleiben |

Die Kulanzfrist legt der Server mit `ACCOUNT_DELETION_GRACE_DAYS` fest (0 bis 30 Tage, Standard 7). Der Bestätigungsbildschirm zeigt das genaue Datum.

::: warning
Ein Workspace, in dem du der einzige Inhaber bist, wird mit deinem Konto gelöscht, auch wenn andere Personen ihn nutzen. Es gibt noch keinen Bildschirm, um jemand anderen zum Inhaber zu machen. Hol dir also vorher Hilfe, wenn der Workspace bestehen bleiben soll.
:::

### Bezahlte Abos

- **Im Web gekaufte Abos werden für dich gekündigt.** Das gilt für die Workspaces, die nur dir gehören, und für jedes andere Abo, das auf deine E-Mail-Adresse abgerechnet wird. Das Abo verlängert sich nicht, und aus einer kostenlosen Testphase wird keine Abbuchung. Bereits geleistete Zahlungen werden nicht erstattet. Eine Zahlung, die noch fehlschlägt oder zurückgehalten wird, wird sofort storniert.
- **Im App Store oder bei Google Play gekaufte Abos werden weiter abgerechnet, bis du sie dort kündigst.** Nur du kannst sie kündigen. Beim Löschen deines Kontos erfährst du, welche sich noch verlängern, mit einem Link, und die Bestätigungs-E-Mail wiederholt das: [App-Store-Abos](https://apps.apple.com/account/subscriptions) oder [Google-Play-Abos](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Diese Liste umfasst die Workspaces, die nur dir gehören. Wenn du also ein Abo für einen geteilten Workspace gekauft hast, prüfe auch deinen Store.

Du bekommst eine E-Mail, die die Löschung bestätigt, mit dem Datum, an dem deine Daten gelöscht werden.

## Bilder

Profilfotos und Bilder von Bots werden auf deinem Gerät zugeschnitten. Der Server entfernt ihre Metadaten (die Kamera, den Aufnahmeort eines Fotos), bevor er sie speichert, und liefert sie nur über eine Adresse aus, die sich mit jedem neuen Bild ändert und nur an Personen gegeben wird, die das Profil oder den Bot sehen können. Ein Bot behält seine letzten fünf Bilder und die unbeschnittenen Kopien der neuesten zwei (für **Neu zuschneiden**); sie werden mit dem Bot gelöscht. Siehe [Gib deinem Bot ein Bild](/guide/bots#give-your-bot-a-picture).

## Inaktive Konten

Ein Workspace, den 30 Tage lang niemand genutzt hat, ruht: Seine Routinen, Beobachtungen, geplanten Synchronisierungen und durch E-Mail ausgelösten Durchläufe pausieren, und nichts wird gelöscht. Er wacht auf, wenn ein Mitglied Casama öffnet, jemand dem Bot in einer verbundenen Chat-App schreibt oder der API-Schlüssel des Workspace genutzt wird. Routinen machen ab ihrem nächsten Termin weiter, ohne verpasste Durchläufe nachzuholen. Mail an die Adresse eines Bots zählt als Nutzung, wenn sie von den erlaubten Absendern des Bots kommt und die Domain des Absenders sie bestätigt – dieselbe Prüfung, die entscheidet, ob der Bot antwortet. Mail von der Adresse deines eigenen Kontos zählt so, als würdest du Casama nutzen. Mail von Fremden oder unbestätigte Mail zählt nie; solange ein Workspace ruht, wird sie aufbewahrt, startet aber nichts.

Zwei spätere Schritte entfernen Daten. Nach 6 Monaten ohne Nutzung werden die gespeicherten Dateien der Computer des Workspace entfernt (der Computer selbst bleibt und startet frisch). Nach 12 Monaten, in denen die Person Casama nicht nutzt (24 Monate, wenn sie jemals bezahlt hat), wird das Konto über die normale Kontolöschung entfernt, gefolgt von einer 7-tägigen Kulanzfrist, in der eine Anmeldung die Löschung abbricht.

Auf einem selbst gehosteten Server ist standardmäßig alles **Off**. Die Person, der die Instanz gehört, stellt jeden Schritt unter **Admin → Overview → Inactive accounts** auf **Off**, **Report** oder **On**. **Report** zählt nur, was passieren würde, und die Karte zeigt die Zahlen. **Admin → Users** zeigt den Status jedes Kontos und hat einen Schalter **Keep**. Ein Schritt auf **On** greift erst 14 Tage, nachdem die Person **Email everyone about the rule** gedrückt hat. Der Job läuft täglich um 04:05 UTC.

Bezahlte Workspaces, aktive Freischaltungen des kostenlosen Abos, nicht abgelaufene gekaufte Credits, Konten mit einer über Casama gekauften Domain, Instanz-Admins, mit **Keep** markierte Konten, Autoren von Galerie-Einträgen und Workspaces mit einer offenen Inhaltsmeldung werden nie angetastet.

## Aufbewahrung des Durchlaufverlaufs

Jeder Durchlauf führt ein Protokoll seiner Ereignisse: Tool-Aufrufe, Ausgaben und Fehler. Inhaber und Admins eines Workspace legen fest, wie lange es aufbewahrt wird.

1. Öffne **Einstellungen → Datenschutz**.
2. Stelle unter **Workspace** die Option **Durchlaufverlauf aufbewahren für** ein: 30, 90, 180, 365 oder 730 Tage.

Standard sind 180 Tage. Ältere Durchlaufereignisse werden täglich automatisch gelöscht. Über die API kannst du jeden Wert von 7 bis 3650 Tagen festlegen (`run_event_retention_days`).

Mail an die [E-Mail-Adresse](/guide/bot-email) eines Bots wird wie Chat-Inhalt gespeichert: genauso verschlüsselt, mit dem Workspace gelöscht und nie für Analysen genutzt. Mail von Fremden läuft nach 30 Tagen ab. Wird eine Adresse freigegeben, wird ihre Mail nach 30 Tagen gelöscht, und wer den Bot, den Workspace oder das Konto löscht, löscht sie mit den übrigen Daten.

## Workspace-Inhalte verschlüsseln

Inhaber eines Workspace können Inhalte verschlüsseln, bevor sie in der Datenbank gespeichert werden, mit einem Schlüssel, der zum Workspace gehört.

1. Öffne **Einstellungen → Workspace-Einstellungen**.
2. Tippe unter **Inhalte verschlüsseln** auf **Aktivieren** und bestätige.

Der Status zeigt **Wird aktiviert: Bereits Gespeichertes wird verschlüsselt**, während vorhandene Inhalte im Hintergrund verschlüsselt werden, dann **Ein, mit dem Schlüssel des Servers** oder **Ein, mit AWS KMS**. Beim Ausschalten wird alles auf dieselbe Weise entschlüsselt und der Schlüssel dann gelöscht, sobald ihn nichts mehr nutzt.

Was verschlüsselt wird: Nachrichten, Details von Durchlaufereignissen, Erinnerungen, Zusammenfassungen von Unterhaltungen, Tickets und ihre Kommentare, Seiten (mit ihren Versionen) und Wissenstexte.

Was sich ändert, wenn sie an ist:

- Die Suche nach exakten Wörtern findet keinen Text mehr in verschlüsselten Inhalten. Titel und Namen werden weiterhin gefunden, und die Gedächtnis- und Wissenssuche funktioniert weiterhin nach Bedeutung.
- Wird der Workspace gelöscht, wird sein Schlüssel vernichtet, und die Inhalte lassen sich nicht wiederherstellen.
- Du musst keinen Schlüssel aufbewahren oder kopieren. Casama erstellt den Schlüssel des Workspace und verschlüsselt ihn mit dem Schlüssel des Servers.

Zum Rotieren tippe auf **Schlüssel rotieren**. Damit wird der Workspace-Schlüssel mit dem aktuellen Schlüssel des Servers neu verschlüsselt; die Inhalte bleiben lesbar, und nichts wird neu verschlüsselt.

Wenn du vermutest, dass eine Kopie der Datenbank nach außen gelangt ist, reicht Rotieren nicht: Wer die Kopie und den alten Serverschlüssel hat, könnte sie immer noch öffnen. Eine Person mit Inhaber-Rolle kann stattdessen den Schlüssel des Workspace über die API ersetzen (`POST /v1/orgs/{id}/encryption/replace-key`). Neue Inhalte nutzen sofort den neuen Schlüssel, und vorhandene Inhalte werden im Hintergrund darauf umgestellt; alles bleibt währenddessen lesbar. Dabei werden auch die „Über dich“-Schlüssel der Mitglieder des Workspace ersetzt. Auf einem selbst gehosteten Server kann die Person, der die Instanz gehört, alle Schlüssel des Servers auf einmal ersetzen. Eine Schaltfläche dafür gibt es in der App noch nicht.

::: tip Selbst hosten
Die Verschlüsselung braucht `CONTENT_ENCRYPTION_KEY` (32 Bytes, Base64) oder einen AWS-KMS-Schlüssel auf dem Server. `install.sh` erzeugt den Schlüssel bei neuen Installationen und ergänzt ihn bei älteren, wenn es das nächste Mal läuft. Ohne Schlüssel zeigt die Einstellung **Nicht verfügbar: Auf diesem Server ist kein Verschlüsselungsschlüssel eingerichtet**. Siehe [Konfiguration](/self-hosting/configuration).
:::

## Anmeldung in zwei Schritten

Die Anmeldung in zwei Schritten fragt bei jeder Anmeldung nach einem 6-stelligen Code aus einer Authenticator-App.

1. Öffne **Einstellungen → Anmeldung in zwei Schritten**.
2. Tippe auf **Authenticator-App einrichten**.
3. Scanne den QR-Code mit einer Authenticator-App (etwa 1Password, Google Authenticator oder Authy) oder gib den **Einrichtungsschlüssel** ein.
4. Gib den **6-stelligen Code** ein und tippe auf **Bestätigen**.

Mit **Weiteren Authenticator hinzufügen** kannst du mehr als einen Authenticator hinzufügen und jeden umbenennen oder entfernen. Wenn du deinen einzigen Authenticator entfernst, wird die Anmeldung in zwei Schritten ausgeschaltet.

Nachdem du dein Passwort eingegeben hast, fragt die App vor allem anderen **Code eingeben**. Die CLI fragt ebenfalls nach dem Code oder nimmt ihn aus `casama login --code` oder der Umgebungsvariable `CASAMA_2FA_CODE`.

Workspaces können die Anmeldung in zwei Schritten für Inhaber und Admins verlangen. Siehe [Workspaces und Teams](/guide/workspaces#require-two-step-sign-in-for-admins).

## Passkeys

Mit einem Passkey meldest du dich per Face ID, Fingerabdruck oder Bildschirmsperre an, ohne Passwort oder E-Mail.

1. Öffne **Einstellungen** und tippe unter **Anmeldung & Sicherheit** auf **Passkeys**.
2. Tippe auf **Passkey hinzufügen** und folge der Aufforderung deines Geräts.

Jedes Handy, jeder Computer und jeder Passwortmanager hat einen eigenen Passkey. Füge mit **Weiteren Passkey hinzufügen** weitere hinzu und benenne jeden um oder entferne ihn.

## App-Sperre

Die App-Sperre fordert dich auf, Casama beim Öffnen und nach einer Abwesenheit zu entsperren. So kann niemand, der dein entsperrtes Handy in der Hand hat oder an deinem Computer sitzt, deine Chats lesen.

1. Öffne **Einstellungen** und tippe unter **Anmeldung & Sicherheit** auf **App-Sperre**.
2. Schalte **Casama sperren** ein und bestehe die Prüfung einmal.

Womit du entsperrst, hängt vom Gerät ab:

| Gerät | Entsperren mit |
| --- | --- |
| iPhone und iPad | Face ID, Touch ID oder dein Code |
| Android (ab 9) | Dein Fingerabdruck, dein Gesicht oder deine Bildschirmsperre |
| Mac | Touch ID oder das Passwort deines Mac |
| Windows | Windows Hello |
| Linux, Android 8 und Geräte ohne Bildschirmsperre | Eine 6-stellige PIN, die du wählst |
| Web | Einer deiner [Passkeys](#passkeys) (Casama bietet an, einen hinzuzufügen) |

**Sperren nach** legt fest, wie lange Casama weg sein darf, bevor es wieder fragt: **Sofort**, 1, 5 oder 15 Minuten oder 1 Stunde. Weg heißt im Hintergrund oder minimiert, und am Computer auch hinter anderen Apps oder während der Computer schläft oder sein Bildschirm gesperrt ist.

Solange die Sperre an ist:

- Der App-Umschalter zeigt eine neutrale Abdeckung statt deiner Chats. Ab Android 13 gilt das auch für „Zuletzt verwendet“. Unter Android kannst du außerdem **Screenshots blockieren** einschalten, womit Casama in Screenshots, Bildschirmaufnahmen und bei der Bildschirmfreigabe nicht erscheint.
- Deine Anmeldung wird im Schlüsselbund des Geräts statt in der Einstellungsdatei der App gespeichert.
- Links, geteilte Inhalte und angetippte Benachrichtigungen öffnen weiterhin ihre Seite, die nach dem Entsperren erscheint. Anrufe klingeln weiterhin, und der Sperrbildschirm zeigt an, wenn einer wartet.
- Die Notch des Mac, die Menüleiste und der Infobereich unter Windows und Linux senden nichts und beantworten keine Anfragen. **Erlauben**, **Ablehnen** und das Fragen eines Bots öffnen stattdessen Casama. **Stoppen** funktioniert weiterhin.
- Erlauben und Ablehnen auf dem Sperrbildschirm eines Handys und in Benachrichtigungen brauchen wie bisher Face ID, deinen Code oder die Bildschirmsperre.
- [Widgets](./widgets) zeigen nur Anzahlen, Bot-Namen und Zeiten, und ihre Schaltflächen öffnen Casama, es sei denn, du schaltest unter Einstellungen → Widgets **Details in Widgets anzeigen** ein. Ein **Leinwand**-Widget zeigt nur den Namen und den Bot jeder Leinwand.
- Deine [Uhr](./apple-watch) zeigt nur Anzahlen und Bot-Namen, nicht, was Bots geschrieben haben, bis du unter Einstellungen → Watch **Details auf der Watch anzeigen** einschaltest. Eine Uhr hat einen eigenen Schlüssel, der Anfragen mit niedrigem und mittlerem Risiko beantworten kann und nichts darüber; entferne ihn unter Einstellungen → Watch.

Wenn das Entsperren nicht funktioniert (du hast den Code des Geräts entfernt oder fünfmal die falsche PIN eingegeben), tippe auf dem Sperrbildschirm auf **Abmelden** und melde dich erneut an. Wenn du dich über den Sperrbildschirm abmeldest, wird die Sperre auf diesem Gerät ausgeschaltet. Die Sperre gehört zu einem Konto auf einem Gerät: Meldet sich jemand anderes auf demselben Gerät an, ist sie für diese Person aus.

Die Sperre schützt Casama auf diesem Gerät. Sie verschlüsselt nicht die Offline-Kopie deiner Chats in der App, und sie ersetzt nicht die eigene Bildschirmsperre deines Geräts.

### Riskante Aktionen bestätigen

Ist **Riskante Aktionen bestätigen** an (der Standard, mit oder ohne App-Sperre), bittet Casama dich, erneut zu entsperren, bevor du:

- dein Konto löschst oder deine Daten exportierst,
- einen Schlüssel für KI-Apps, einen Schlüssel für Casama Link oder einen Bot-Link erstellst,
- das Abrechnungsportal öffnest oder zusätzliche Plätze änderst,
- den Verschlüsselungsschlüssel des Workspace rotierst,
- eine Anfrage mit hohem Risiko erlaubst (Ablehnen fragt nie),
- die Steuerung eines Computers übernimmst.

Wo das Gerät keine Möglichkeit zur Abfrage hat (keine Bildschirmsperre, keine PIN, kein Passkey im Web), geht es ohne Prüfung weiter. Eine Anfrage mit hohem Risiko, die über die Notch des Mac oder den Infobereich erlaubt wird, öffnet sich in Casama, sodass die Prüfung dort stattfindet.

### Antworttext verbergen

**Antworttext verbergen** auf derselben Seite sorgt dafür, dass Benachrichtigungen zu Antworten nur sagen, welcher Bot geantwortet hat, ohne seine Worte. Es ist derselbe Schalter wie unter **Einstellungen → Benachrichtigungen** und gilt für alle deine Geräte.

Workspaces können die App-Sperre verlangen. Siehe [Workspaces und Teams](/guide/workspaces#require-the-app-lock).

## Siri und Spotlight

**Kommt mit dem nächsten App-Update.** Die Apps in den Stores haben Siri und Spotlight noch nicht.

Auf einem iPhone oder Mac kann Siri einen Bot fragen, eine Routine ausführen und sagen, was dich braucht (siehe [Chat](/guide/chat#siri)). Unter iOS 27 und macOS 27 kann Siri außerdem eine Nachricht an einen Bot senden oder entwerfen, Casama durchsuchen und einen Chat öffnen. Was Siri vorliest, verlässt Casama: Siri und Apple Intelligence von Apple behandeln die Antwort des Bots wie alles, was Siri sagt. Siri bittet dich, zuerst das Gerät zu entsperren.

- Eine Nachricht, die du per Sprache sendest, geht an den Bot wie jede Nachricht, die du tippst.
- Ist die App-Sperre an oder **Antworttext verbergen** an, sagt Siri, welcher Bot geantwortet hat, nie, was er gesagt hat. Bei eingeschalteter App-Sperre sendet Siri nichts: Casama öffnet sich stattdessen hinter seinem Sperrbildschirm.
- **Einstellungen → Datenschutz → In Spotlight und Siri anzeigen** (standardmäßig an) lässt Spotlight und Siri deine Bots, Routinen und Chats auf diesem Gerät per Name finden. Aufgenommen werden nur Bot-Namen, Routinennamen und Chattitel, nie, was in einem Chat gesagt wird. Solange die App-Sperre an ist, wird nichts aufgenommen, daher kann Siri deine Bots nicht finden, um ihnen per Sprache eine Nachricht zu schicken. Die Liste wird geleert, wenn du dich abmeldest, den Workspace wechselst oder den Schalter ausschaltest.

## Öffentliche Links

Alles, was du mit einem öffentlichen Link teilst, kann jede Person mit dem Link öffnen, ohne sich anzumelden. Das gilt für Bibliothekseinträge, Seiten und schreibgeschützte Chat-Links. Ein öffentlicher Chat-Link zeigt den Chat so, wie ihn die Person gesehen hat, die ihn begonnen hat, und listet Anhänge nur mit Namen auf, ohne sie auszuliefern. Ein Chat, der deine persönlichen Gerätedaten enthält, kann nicht öffentlich gemacht werden.

Wenn du Bibliothekseinträge und Chats erneut öffentlich machst, gibt es einen neuen Link, und der alte funktioniert nicht mehr. Öffentliche Seiten und Bibliothekseinträge kann jede Person melden. Nach Meldungen von drei verschiedenen Personen wird der Eintrag ausgeblendet, bis die Person, der die Instanz des Servers gehört, ihn prüft. Siehe [Teilen](/guide/sharing) und die [Bibliothek](/guide/library).

## Was Modelle nie sehen

- **Geheimnisse.** Bots verweisen auf Geheimnisse mit Platzhaltern wie `{{secret:NAME}}`. Casama setzt den echten Wert erst ein, wenn eine Anfrage an einen Host geht, den das Geheimnis erlaubt, nachdem das Modell den Aufruf geschrieben hat. Seeds für die Anmeldung in zwei Schritten erzeugen immer nur Codes. Bekannte geheime Werte werden durch `[secret:NAME]` ersetzt, bevor irgendetwas das Modell, das Durchlaufprotokoll oder die Logs erreicht.
- **Modellschlüssel und Verbindungstokens.** Diese bleiben im Tresor des Servers und werden vom Server genutzt, nicht vom Bot.

Wie Casama mit nicht vertrauenswürdigen Inhalten umgeht, steht unter [Autonomie, Freigaben und Aktionsregeln](/guide/autonomy#untrusted-content).

## Durchlauf-Tracing

Jeder Durchlauf bekommt eine Trace-ID, die im Durchlaufprotokoll mit **Kopieren** angezeigt wird. Betreibt der Server einen OpenTelemetry-Collector, wird jeder Durchlauf, jeder Modellschritt und jeder Tool-Aufruf zu einem Span mit Modell, Token-Anzahl, Kosten, Tool-Name, Risiko und Ergebnis. Spans enthalten nie Prompts, Nachrichten, Argumente oder Ergebnisse.

Ein selbst gehosteter Server kann Modellaufrufe zum Debuggen auch an Langfuse senden. Diese enthalten Ein- und Ausgaben des Modells, ohne Secrets und Modellschlüssel. Workspaces können das über die Workspace-Einstellung `llm_tracing` in der [API](/develop/api) abschalten.

## Telemetrie und Nutzungsanalysen

- **Nutzungs-Ping:** standardmäßig aus. Ein selbst gehosteter Server sendet nur seine [Lizenzverlängerung](/self-hosting/what-goes-home), es sei denn, die Person, der er gehört, setzt `TELEMETRY=on`. Dann sendet er einmal pro Woche außerdem eine zufällige Instanz-ID, die Casama-Version und die Anzahl der in den letzten 7 Tagen aktiven Bots und Nutzer. Sonst nichts. Die Admin-Konsole zeigt, ob es an ist.
- **Produktanalysen:** Auf Casama Cloud erfassen die offizielle App und der Server Nutzungsmetriken (Bildschirmaufrufe, erreichte Meilensteine, tägliche Aktivitätszusammenfassungen) in PostHog und dieselben Ereignisse (ohne die Workspace-Zusammenfassungen) in Google Analytics 4, um die App zu verbessern. Google Analytics läuft ohne Werbe-IDs, Google Signals oder personalisierte Werbung. Ein Schalter deckt beides ab: Du kannst jederzeit unter **Einstellungen → Datenschutz → Nutzungsdaten teilen** widersprechen. Auf selbst gehosteten Servern sind Produktanalysen komplett abgeschaltet, es sei denn, die Person, der der Server gehört, setzt ausdrücklich `PRODUCT_ANALYTICS=on` und hinterlegt PostHog- oder Google-Analytics-Schlüssel (`ANALYTICS_PROVIDERS` wählt aus, welche).
- **Wer gezählt wird:** Eine Person wird nur über ihre Konto-ID identifiziert, nur auf Casama Cloud und nur, solange ihr Schalter an ist. Admins eines Workspace können Nutzungsdaten auch für einen ganzen Workspace unter **Einstellungen → Datenschutz → Nutzungsdaten für diesen Workspace** ausschalten. Automatisierte Arbeit (Routinen, Beobachtungen, Chat-Apps) wird pro Workspace gezählt, nie als aktive Person. Wenn du dein Konto löschst, werden auch deine Analysedaten gelöscht.
- **Auf dem Server einer anderen Person:** Die offizielle App, die mit einem selbst gehosteten Server verbunden ist, sendet Absturzberichte und einen anonymen Ping pro Tag, dass die App heute genutzt wurde. Keine Bildschirme, keine Ereignisse, keine Konto-ID.
- **Fehlerberichte:** Eine App sendet Absturzberichte an jeweils einen Dienst: Sentry, PostHog oder, in den offiziellen Apps für iOS, Android, Wear OS und macOS, Firebase Crashlytics (Apple Watch und die Browsererweiterung nutzen Sentry, in der Erweiterung ist auch PostHog möglich). Welcher es ist, kann sich ohne App-Update ändern; die Berichte selbst bleiben gleich, ohne deine Konto-ID. Berichte enthalten nie Nachrichtentext, Prompts, Secrets, persönliche Gerätedaten, URLs von Browserseiten oder E-Mail-Adressen. Wenn du **Nutzungsdaten teilen** (oder **Absturzberichte teilen** auf deiner Uhr oder in der Browsererweiterung) ausschaltest, werden auch keine Absturzberichte mehr gesendet, und noch nicht gesendete Crashlytics-Berichte werden gelöscht. Builds, die du selbst erstellst, senden nichts, es sei denn, du konfigurierst eigene Schlüssel.
- **Die Websites von Casama:** casama.ai, diese Dokumentation, die Galerie und die Seite der Web-App senden Skriptfehler an Sentry: den Fehler, die Seitenadresse ohne Query und deinen Browser. Nichts wird geladen, bis eine Seite einen Fehler hat, nichts wird auf deinem Gerät gespeichert, und nichts wird gesendet, wenn dein Browser Do Not Track oder Global Privacy Control sendet.

## Wie wir unsere Anzeigen messen

Casama wirbt für sich auf Facebook und Instagram von Meta. Casama zeigt nie Werbung in Casama. Um zu erfahren, welche Anzeigen funktionieren, teilt der Server von Casama Cloud Meta mit, wenn jemand, der über eine dieser Anzeigen gekommen ist, sich auf die Warteliste setzt, ein Konto erstellt, Casama zu nutzen beginnt, eine Testphase startet oder bezahlt. Die vollständigen Regeln stehen in der [Datenschutzerklärung](https://casama.ai/privacy#ads).

- **Was Meta bekommt:** den Namen und den Zeitpunkt des Schritts und bei einer Zahlung ihren Betrag und ihre Währung. Bei einem Besuch der Website außerdem die Klick-ID der Anzeige (`fbclid`), die IP-Adresse und den Browser. Bei den Apps für iPhone, iPad und Android die anonyme ID von Meta für die App sowie App- und Gerätedetails; unter Android außerdem den Installations-Referrer von Google Play und, solange der Schalter an ist, die Werbe-ID über das SDK von Meta; auf iPhone und iPad die Werbe-ID über das SDK von Meta nur, nachdem du Tracking erlaubt hast.
- **Das SDK von Meta** in den Apps für iPhone, iPad und Android meldet nur Installationen und App-Starts.
- **iPhone und iPad fragen zuerst.** Einmal, nach den ersten Einrichtungsbildschirmen, zeigt die App die Tracking-Abfrage von Apple. Nur nach **Erlauben** läuft das SDK von Meta und teilt der Server Meta deine Schritte mit. Nach **App bitten, kein Tracking durchzuführen** (oder ohne Antwort) geht auf keinem Weg etwas über dich an Meta. Die App meldet ihre Installation trotzdem an SKAdNetwork von Apple, das nur anonyme Summen liefert. Ändere die Antwort in der Einstellungen-App (Casama → Tracking erlauben); **Einstellungen → Datenschutz → Tracking erlauben** in Casama zeigt sie an.
- **Was Meta nie bekommt:** Namen, E-Mail-Adressen (gehasht oder nicht), Chats, Dateien, Inhalte von Bots oder Workspaces, Gerätedaten, Gesundheitsdaten oder Google-Nutzerdaten.
- **Wann nichts an Meta geht:** im EWR, im Vereinigten Königreich und in der Schweiz; aus der App für iPhone und iPad ohne Erlauben; aus den Apps für Mac, Windows, Linux und Uhren und aus der Browsererweiterung; von selbst gehosteten Servern und Community-Builds; wenn ein Browser Global Privacy Control oder Do Not Track sendet.
- **Der Schalter:** **Einstellungen → Datenschutz → Bei der Messung unserer Anzeigen helfen**, standardmäßig an, wo das Gesetz es erlaubt. Wenn du **Nutzungsdaten teilen** ausschaltest, wird er ebenfalls ausgeschaltet, genauso wie wenn ein Admin Nutzungsdaten für den Workspace ausschaltet.
- **casama.ai** setzt weiterhin keine Cookies und führt keine Werbe- oder Tracking-Skripte aus: Es gibt kein Meta Pixel. Die Website speichert die Kennzeichnungen, mit denen ein Besuch ankam (`utm_*`, `fbclid`), und den Hostnamen der verweisenden Website im Sitzungsspeicher des Tabs und gibt sie weiter, wenn du dich auf die Warteliste setzt oder die App öffnest.

## Grenzen

- Die App hat keinen Bildschirm, um Rollen von Mitgliedern zu ändern. Jemand anderen zum Inhaber zu machen, bevor du dein Konto löschst, ist in der App daher noch nicht möglich.
- Eine einmal beantragte Löschung lässt sich in der App nicht rückgängig machen.
- Für den Widerspruch über `llm_tracing` gibt es keinen Schalter in der App.

## Schutz vor Missbrauch des kostenlosen Abos

Casama Cloud speichert verschlüsselte Hashes normalisierter E-Mail-Adressen, eigener E-Mail-Domains, Kennungen von App-Installationen und OAuth-Kontokennungen, um wiederholte Gratis-Inanspruchnahmen und Selbstempfehlungen zu verhindern. Gehashte IP-Adressen und Netzwerkpräfixe werden bis zu 30 Tage gespeichert. Hashes von Inanspruchnahmen können die Kontolöschung überdauern, um doppelte Inanspruchnahmen zu verhindern. Selbst gehostete Server führen diese Cloud-Prüfungen nicht aus.

## Fragen zu deinen Daten

Schreib an [privacy@casama.ai](mailto:privacy@casama.ai) bei Fragen zum Datenschutz oder Anfragen zu Daten, die Casama Cloud speichert. Bei einem selbst gehosteten Server frag die Person, die ihn betreibt.

## Verwandte Themen

- [Workspaces und Teams](/guide/workspaces)
- [Autonomie, Freigaben und Aktionsregeln](/guide/autonomy)
- [Gedächtnis](/guide/memory)
- [Konfiguration beim Selbsthosten](/self-hosting/configuration)
- [Betrieb](/self-hosting/operations)
