# Workspaces und Teams

Ein Workspace enthält deine Bots, ihre Computer, das Gedächtnis, Verbindungen, Geheimnisse, die Abrechnung und die Personen, mit denen du arbeitest. Nutze getrennte Workspaces, um Dinge auseinanderzuhalten, etwa Arbeit und Zuhause oder einen pro Team. Zwischen Workspaces wird nichts geteilt.

## Workspaces erstellen und wechseln

Dein erster Workspace wird bei deiner ersten Anmeldung für dich erstellt und nach dir benannt (zum Beispiel „Anas Bereich“). Änderst du später deinen Namen unter **Einstellungen → Über dich**, wird ein Workspace, der noch den Namen trägt, den Casama ihm gegeben hat, passend umbenannt. Einen Namen, den du selbst gewählt hast, ändert Casama nie.

Der Workspace-Wechsler sitzt auf großen Bildschirmen oben in der Seitenleiste, auf mittleren in der Navigationsleiste und auf Telefonen in der Kopfzeile. Ein Punkt darauf bedeutet, dass ein anderer Workspace offene Freigaben oder ungelesene Benachrichtigungen hat.

So erstellst du einen:

1. Öffne den Workspace-Wechsler.
2. Tippe auf **Neuer Workspace**.
3. Gib einen **Workspace-Name** ein, wähle ein **Symbol** und eine **Farbe** und bestätige.

Du wirst Inhaber des Workspace. Zum Wechseln öffne den Wechsler und wähle einen Workspace. Die App merkt sich deine Wahl auf jedem Gerät.

Über die CLI:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Um einen Workspace umzubenennen oder sein Aussehen zu ändern, öffnet ein Inhaber oder Admin **Einstellungen → Workspace-Einstellungen**.

## Rollen

Jedes Mitglied hat eine Rolle: **Inhaber**, **Admin** oder **Mitglied**. Jede Rolle kann alles, was die Rolle darunter kann.

| Rolle | Was sie kann |
| --- | --- |
| **Mitglied** | Bots erstellen und die selbst erstellten verwalten; Team-Bots nutzen; Freigaben für Bots beantworten, die es nutzen kann; Nutzung und Abo sehen; die eigenen Ruhezeiten, die Anmeldung in zwei Schritten und die eigenen Daten verwalten |
| **Admin** | Personen (per Link, Code oder E-Mail) als Mitglieder oder Admins einladen; Beitrittsanfragen freigeben; den Workspace für die eigene E-Mail-Domain öffnen; den Workspace umbenennen und sein Aussehen ändern; alle Team-Bots verwalten; Aktionsregeln für den Workspace hinzufügen; die Aufbewahrung des Durchlaufverlaufs festlegen; die Anmeldung in zwei Schritten vorschreiben; Workspace-Einstellungen verwalten, etwa ob Bots miteinander sprechen, Telefonanrufe, wo Geheimnisse und Gedächtnis gespeichert werden, Verbindungen zu KI-Apps und Workspace-Dateien; auf Casama Cloud Abos und Credits kaufen und Schlüssel für Casama Link erstellen |
| **Inhaber** | Alles oben Genannte, außerdem Verschlüsselung einschalten und Zahlungen einrichten |

Auf einem [selbst gehosteten](/self-hosting/) Server hat eine persönliche Lizenz ein Mitglied. Eine zweite Person einzuladen und einen Workspace zu teilen erfordert eine [Business-Lizenz](/self-hosting/licenses).

Ein Workspace hat immer mindestens einen Inhaber. Nur ein Inhaber kann jemand anderen zum Inhaber machen, und dafür gibt es noch keinen Bildschirm (siehe [Grenzen](#limits)). Private Bots sind nur für die Person sichtbar, die sie erstellt hat, und für die Personen, mit denen sie sie teilt. Siehe [Teilen](/guide/sharing).

## Personen einladen

Inhaber und Admins laden Personen unter **Einstellungen → Personen** ein. Der Workspace-Wechsler hat eine Abkürzung, **Personen einladen**. Auch Mitglieder können **Personen** öffnen, um zu sehen, wer im Workspace ist.

### Der Einladungslink

Jeder Workspace hat einen festen Einladungslink. Alle, die ihn öffnen, können als Mitglied beitreten.

1. Öffne **Einstellungen → Personen**.
2. Tippe unter **Einladungslink** auf **Link kopieren** oder **Teilen**. Um jemanden im selben Raum einzuladen oder vom Computer aufs Telefon zu wechseln, tippe auf **QR-Code** und lass ihn scannen.

Der Link bleibt gleich, sodass du ihn jederzeit erneut kopieren kannst. Damit er nicht mehr funktioniert, tippe auf **Link zurücksetzen**. Der alte Link funktioniert sofort nicht mehr, und du bekommst einen neuen; wer schon drin ist, bleibt drin.

Schalte **Mich fragen, bevor Personen beitreten** ein, damit du den Link gefahrlos an halböffentlichen Orten posten kannst. Wer ihn nutzt, fragt dann um Beitritt an, und die Anfrage wartet unter **Wartet auf Beitritt**, wo ein Inhaber oder Admin auf **Freigeben** oder **Ablehnen** tippt. Admins bekommen für jede Anfrage eine Benachrichtigung.

### Ein Einladungscode

Zum Vorlesen in einem Anruf oder zum Eintippen auf einem anderen Gerät tippe auf **Code anfordern**. Du bekommst einen kurzen Code wie `7F3Q-9XWD`. Er gilt 48 Stunden und ist bei der Eingabe nicht wählerisch: Kleinbuchstaben, Leerzeichen oder der Buchstabe O statt einer Null funktionieren alle. Codes lassen Buchstaben weg, die sich ähneln.

### Per E-Mail

1. Füge unter **Per E-Mail einladen** eine oder mehrere Adressen ein, getrennt durch Kommas oder Zeilenumbrüche.
2. Schalte **Als Admins einladen** ein, wenn sie Admins sein sollen.
3. Tippe auf **Einladung senden** (oder **3 Einladungen senden**).

Was dann passiert, hängt davon ab, ob der Server E-Mails senden kann:

- **Mit eingerichteter E-Mail** bekommt jede Person eine E-Mail mit einem Link. Er gilt 7 Tage, nur für die Adresse, an die er gesendet wurde.
- **Ohne E-Mail** listet die App jede Person mit ihrem Link auf. Kopiere ihn und schick ihn ihnen selbst.

Einladungen, die noch nicht angenommen wurden, stehen unter **Noch nicht angenommene Einladungen**. Öffne das Menü daneben für **Erneut senden** (ein neuer Link, weitere 7 Tage gültig) oder **Einladung abbrechen**.

Über die CLI:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Über E-Mail-Domain beitreten

Wenn du dich mit einer bestätigten geschäftlichen E-Mail-Adresse angemeldet hast, schalte unter **Über E-Mail-Domain beitreten** die Option **Jeder mit einer bestätigten @example.com-E-Mail kann beitreten** ein. Personen mit einer bestätigten Adresse dieser Domain sehen den Workspace dann ohne Einladung: Neuen Personen wird er angeboten, bevor ihr erster Workspace erstellt wird, und alle anderen finden ihn unter **Workspaces, denen du beitreten kannst** im Workspace-Wechsler. Admins bekommen eine Benachrichtigung, wenn jemand auf diese Weise beitritt.

Du kannst einen Workspace nur für deine eigene Domain öffnen und nie für gemeinsam genutzte wie gmail.com oder outlook.com.

### Eigene Links

Erstelle unter **Eigene Links** einen Link mit eigener **Rolle** (**Mitglied** oder **Admin**), **Läuft ab** (1, 7 oder 30 Tage oder **Nie**) und **Verwendungen** (1, 5, 25 oder **Unbegrenzt**). Kopiere oder teile ihn sofort: Aus Sicherheitsgründen wird ein eigener Link nicht noch einmal angezeigt. Die Liste zeigt jeden Link und Code mit Rolle, Verwendungen und ob er **Widerrufen** ist; tippe auf **Widerrufen**, um einen zu stoppen.

### Beitreten

Öffne den Link. Casama zeigt zuerst den Workspace: seinen Namen, wer dich eingeladen hat, wie viele Mitglieder er hat und welche Rolle du bekämst. Tippe auf **Beitreten** (oder **Beitritt anfragen**, wenn ein Admin neue Personen freigibt). Nach dem Beitritt landest du auf einer Willkommensseite mit den Bots des Workspace.

- **Noch nicht angemeldet:** Tippe auf **Zum Beitreten anmelden**. Casama merkt sich die Einladung und zeigt sie nach der Anmeldung erneut, auch wenn die App neu gestartet wurde.
- **Einen Code oder Link in einer Nachricht bekommen:** Öffne den Workspace-Wechsler, tippe auf **Mit Link oder Code beitreten** und füge ihn ein oder tippe ihn ab. Auf Telefonen kannst du auch den QR-Code scannen. Unter Android und am Desktop wird ein kopierter Link von selbst eingefügt.
- **Der Link gehört zu einem anderen Server:** Die App bietet an, zu ihm zu wechseln.

Die Person, die die Einladung erstellt hat, bekommt eine Benachrichtigung, wenn du beitrittst.

**Links in der App öffnen.** Ist die App installiert, öffnet ein Einladungslink sie direkt, sobald der Server die Link-Dateien der App veröffentlicht (siehe [Konfiguration](/self-hosting/configuration)). Andernfalls öffnet der Link eine Seite im Browser mit **In Casama öffnen**. Auf einem selbst gehosteten Server ohne die Web-App kommt diese Seite von der API.

## Anmeldung in zwei Schritten für Admins vorschreiben

Inhaber und Admins können die Anmeldung in zwei Schritten für alle mit Admin-Rechten im Workspace vorschreiben.

1. Richte die Anmeldung in zwei Schritten zuerst für dich selbst ein. Siehe [Datenschutz und Sicherheit](/guide/privacy#two-step-sign-in).
2. Öffne **Einstellungen → Anmeldung in zwei Schritten**.
3. Schalte unter **Workspace** die Option **Anmeldung in zwei Schritten für Inhaber und Admins vorschreiben** ein.

Du kannst sie nur in einer Sitzung einschalten, in der du dich mit deinem Code angemeldet hast, sodass du dich nicht selbst aussperren kannst. Sobald sie aktiv ist:

- Inhaber und Admins, die sich nicht mit einem Code angemeldet haben, behalten nur Mitgliederzugriff. Die Einstellungen fordern sie auf, die Anmeldung in zwei Schritten einzurichten oder sich erneut mit ihrem Code anzumelden.
- Mitglieder sind nicht betroffen.

## App-Sperre vorschreiben

Inhaber und Admins können die [App-Sperre](/guide/privacy#app-lock) auf jedem Gerät vorschreiben, das Casama mit dem Workspace öffnet.

1. Schalte die App-Sperre zuerst auf deinem eigenen Gerät ein.
2. Öffne **Einstellungen → App-Sperre**.
3. Schalte unter **Workspace** die Option **App-Sperre voraussetzen** ein.

Sobald sie aktiv ist, sieht ein Mitglied, auf dessen Gerät die Sperre nicht eingeschaltet ist, vor allem anderen **App-Sperre einschalten** und kann die Sperre nicht ausschalten, solange es im Workspace ist. Mitglieder im Web brauchen einen Passkey, daher lässt sich ein Server ohne Passkeys nicht im Browser nutzen, solange die Vorgabe gilt.

Die Vorgabe wird von der App geprüft. Sie hält die eigenen Geräte eines Mitglieds gesperrt; jemanden, der die API oder eine ältere App nutzt, kann sie nicht aufhalten.

## Enterprise-Single-Sign-on (SAML)

SAML-Single-Sign-on ist eine Business-Funktion. Es braucht eine Lizenz, die es enthält (eine jährliche Business-Lizenz; bei Selbsthosting gehört der Schlüssel in `CASAMA_LICENSE_KEY` oder in die App), und beim Selbsthosting `SUPABASE_SERVICE_ROLE_KEY` mit im Auth-Dienst aktiviertem SAML. Ohne gültigen Schlüssel antworten die Enterprise-Endpunkte mit `402 license_required`; der Rest von Casama funktioniert wie gewohnt.

Inhaber und Admins richten es über die API ein:

1. Hol dir für jede E-Mail-Domain einen Verifizierungseintrag: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Füge den zurückgegebenen TXT-Eintrag (`casama-verification=...`) zum DNS dieser Domain hinzu.
3. Registriere deinen Identitätsanbieter mit seiner Metadaten-URL (oder XML) und deinen Domains:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Personen melden sich an, indem sie auf dem Anmeldebildschirm auf **Mit SSO fortfahren** tippen und ihre geschäftliche E-Mail-Adresse eingeben. Casama leitet sie an deinen Identitätsanbieter weiter.

`GET /v1/orgs/{id}/sso` zeigt die Einrichtung, und `DELETE` entfernt sie. Eine Domain kann nur zum SSO eines einzigen Workspace gehören.

Mit derselben Lizenz können Inhaber und Admins außerdem das Audit-Log des Workspace als CSV oder JSON herunterladen (`GET /v1/orgs/{id}/audit-log/export`, optional mit `from`, `to` und `format=json`; standardmäßig die letzten 90 Tage).

## Die Admin-Konsole

Auf einem selbst gehosteten Server hat die Person, der die Instanz gehört, eine Admin-Konsole für den ganzen Server. Instanz-Inhaber ist jede Person, die in `INSTANCE_ADMIN_EMAILS` steht, oder, wenn das nicht gesetzt ist, die erste Person, die sich registriert.

Öffne **Einstellungen → Admin console**. Die Konsole sperrt sich nach kurzer Inaktivität (angezeigt im Countdown-Chip) und wird mit jeweils einer Methode entsperrt: der Bildschirmsperre deines Geräts (einschließlich Face ID, Fingerabdruck oder Touch ID / Mac-Passwort bei signierten Mac-Builds), Passkey, PIN, Passwort oder E-Mail-Code.

Die Bereiche sind unter **Money**, **People** und **System** gruppiert (eine seitliche Liste mit Hinweis-Badges auf breiten Bildschirmen oder eine Übersichtsseite auf Telefonen; drücke **Cmd+K** / **Ctrl+K**, um direkt zu einem Bereich zu springen):

| Gruppe | Bereiche und was du dort tun kannst |
| --- | --- |
| **Overview** | Summen wie Bots, **Computers running** und **Personal computers online**; Punkte, die Aufmerksamkeit brauchen; Steuerung inaktiver Konten; Serverkapazität; die Casama-Version und Update-Hinweise |
| **Growth** | Registrierungen und aktive Personen pro Tag, Bot-Durchläufe nach Art mit Fehlschlägen, erste Schritte neuer Personen (Bot erstellt, Nachricht gesendet, nützliches Ergebnis bekommen, zurückgekommen), wöchentliche Rückkehr-Gruppen, zahlende Abonnenten und Monatsumsatz zum Listenpreis, warum Durchläufe fehlgeschlagen sind, und Antwortgeschwindigkeit, über 7, 30 oder 90 Tage. Konten, die unter **Users** als **Count as team** markiert sind (und die Inhaber des Servers), werden nicht mitgezählt |
| **Money** | **Pricing** (Abo-Namen, Preise, Limits, Store-Produkte, Credit-Pakete und Standardwerte der Bezahlschranke), **Costs** (Ausgaben nach Dienst, Schlüssel, App, Modell und Workspace mit CSV-Export), **Vendors** (Guthaben, Kontingente und Verlängerungsdaten der Anbieter), **Resets** ([gespeicherte Resets](/guide/saved-resets)), **Free plans** (Freiabos und Geschenkcodes) und **Domains** (Domain-Bestellungen und -Verlängerungen) |
| **People** | **Users** (Konten, Workspaces, letzte Anmeldung, Inaktivitätsstatus, **Keep** und **Count as team**), **Workspaces** (Mitglieder, Bots, **Edit quotas**, **Suspend** / **Lift suspension**), **Waitlist** (Warteschlange und Einladungen), **Support** (offene Tickets), **Reports** (Inhaltsmeldungen) und **Abuse** (verdächtige Aktivität) |
| **System** | **Services** (Status optionaler Dienste, **App settings** für Mindestversionen, Wartung, Ankündigungen, Feature-Flags und Links, **Email words** für Willkommens- und Digest-Texte sowie Anruflimits) |

Update-Hinweise erscheinen nur, wenn der Server `UPDATE_CHECK_URL` setzt; sonst sucht der Server nie nach Updates.

### Der Admin-Bot

Die Person, der die Instanz gehört, kann einen ihrer eigenen Bots den Server aus einem Chat heraus mitverwalten lassen: Konten und die Warteliste nachschlagen, Personen hereinlassen, Konten sperren und entsperren, Workspaces suspendieren oder wieder freischalten, [gespeicherte Resets](./saved-resets.md) verwalten und Freiabos vergeben. Der Bot schlägt immer nur vor; **jede Änderung wartet auf die Freigabe des Inhabers in der App**, egal was Autonomie, Vollzugriff oder Aktionsregeln des Bots sagen.

Das funktioniert nur, wenn all das zutrifft:

- `INSTANCE_ADMIN_EMAILS` ist gesetzt (der Rückfall auf „die erste Person, die sich registriert“ zählt nicht), und die E-Mail-Adresse des Inhabers ist bestätigt;
- der Inhaber hat es für diesen Bot eingeschaltet (`PUT /v1/admin/admin-bot` mit `{"enabled": true, "bot_id": "..."}` oder `scripts/admin-bot.sh on BOT_ID`);
- alle im Workspace des Bots sind Instanz-Inhaber;
- es ist der eigene Einzelchat des Inhabers mit dem Bot in der Casama-App: keine Routine, keine Meldung, kein Gruppenchat, kein Anruf und keine Chat-App wie Telegram oder Slack.

Admin-Freigaben lassen sich nicht von einer Watch, einem Widget, einer Benachrichtigung, einer Chat-App oder einem MCP-Client aus beantworten und können nicht „immer erlaubt“ werden. Jede Aktion prüft ihre Freigabe erneut, wenn sie ausgeführt wird, mit höchstens 25 Personen pro Aktion und 60 Aktionen pro Stunde. Jede Aktion steht im Audit-Log als `admin_bot.<action>`.

Eine Sperre verhindert die Anmeldung, beendet die Sitzungen der Person und suspendiert die Workspaces, die nur ihr gehören. Workspaces, die sie mit anderen teilt, laufen für alle anderen weiter. Das Entsperren hebt die Sperre und diese Suspendierungen auf.

Bei gespeicherten Resets kann der Bot ohne Nachfrage zeigen, ob sie eingeschaltet sind, jede Kampagne mit ihren Zahlen, die Resets und den Verlauf eines Workspace, das Protokoll und eine Vorschau, wen eine Verteilung erreichen würde und was sie kosten könnte. Jede Änderung zeigt zuerst eine Freigabekarte: gespeicherte Resets ein- oder ausschalten und ihre Limits, eine Kampagne erstellen (immer mit Gesamtbudget), eine bearbeiten, planen, pausieren, fortsetzen, abbrechen oder löschen, einem Workspace einen Reset geben sowie einen Reset zurücknehmen oder rückgängig machen. Es gelten dieselben Regeln wie unter Admin → Resets, und das Protokoll der gespeicherten Resets nennt den Inhaber, der freigegeben hat.

Bei Freiabos (Casama Cloud) kann der Bot ohne Nachfrage den Schalter, laufende Freiabos und Geschenkcodes auflisten. Ein Abo vergeben, eines verlängern, eines beenden, einen Geschenkcode erstellen und einen deaktivieren oder wieder aktivieren zeigt jeweils zuerst eine Freigabekarte. Ein neuer Geschenkcode erscheint einmal, im Ergebnis im eigenen Chat des Inhabers.

## Einschränken, wer sich registrieren kann

Auf einem selbst gehosteten Server kannst du Registrierungen schließen oder nur bestimmte Personen zulassen:

- `DISABLE_SIGNUP=true` macht den Server nur mit Einladung zugänglich, sobald die ersten Konten existieren.
- `SIGNUP_ALLOWED_EMAILS` lässt nur aufgeführte E-Mail-Adressen oder Domains zu (zum Beispiel `ana@example.com,@example.com`). Das gilt für jede Anmeldemethode, auch Google. Dafür muss der Registrierungs-Hook eingerichtet sein; ohne ihn werden Registrierungen abgelehnt, statt für alle offen zu sein.

Siehe [Konfiguration](/self-hosting/configuration).

## Grenzen

- **Personen** listet Mitglieder auf, aber die Rolle einer Person ändern, ein Mitglied entfernen oder einen Workspace verlassen ist in der App und in der CLI noch nicht möglich.
- Beitreten über die E-Mail-Domain braucht eine bestätigte E-Mail-Adresse und nimmt nur Mitglieder auf.
- Falsche Einladungen sind auf 10 Versuche in 10 Minuten pro Person begrenzt (oder pro Adresse, wenn nicht angemeldet).
- Auf Casama Cloud begrenzen die Plätze des Abos, wie viele Personen ein Workspace haben kann. Kostenlos und Plus haben einen Platz, den Inhaber; bei Pro und Max lassen sich weitere kaufen. Siehe [Nutzung, Budgets und Abos](/guide/usage#plans).
- Auf Casama Cloud kann eine Person bis zu fünf Workspaces besitzen.
- Die Anmeldung mit SSO fügt niemanden zu einem Workspace hinzu. Lade Personen wie gewohnt ein.
- Für die SSO-Einrichtung und den Export des Audit-Logs gibt es in der App keine Bildschirme; nutze die API.

## Verwandte Themen

- [Datenschutz und Sicherheit](/guide/privacy)
- [Teilen](/guide/sharing)
- [Nutzung, Budgets und Abos](/guide/usage)
- [Konfiguration beim Selbsthosting](/self-hosting/configuration)
- [API](/develop/api)
