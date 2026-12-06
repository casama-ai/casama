# Apps und Verbindungen

Verbindungen geben deinen Bots Tools über ihren eigenen Computer hinaus: die Apps deines Teams, jeden MCP-Server oder jede OpenAPI-Quelle, Zugangsdaten aus einem Passwortmanager und Schlüssel, die sie für dich nutzen. Jede Verbindung wird verschlüsselt gespeichert, und jeder Bot bekommt nur die Verbindungen, die du ihm gibst.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Eine App verbinden

Casama bringt einen Katalog von Apps mit, die ihre eigenen gehosteten MCP-Server betreiben, sodass du sie direkt verbindest, ohne Vermittler. Inhaber und Admins verbinden Apps für den Workspace.

1. Öffne **Einstellungen** → **Integrationen**. Der Bildschirm heißt **Apps**. Auf einem Telefon öffnet ihn auch die runde Taste neben den Tabs.
2. Wähle den Tab **Stöbern** und suche oder filtere nach Kategorie.
3. Tippe auf eine App. Das Verbindungsblatt zeigt, was Bots damit tun können.
4. Verbinde sie je nach App auf eine dieser Arten:
   - **Mit … fortfahren** (für die jeweilige App): Anmeldung mit einem Klick. Die Anmeldeseite des Anbieters öffnet sich: auf iPhone und Android im Anmeldedialog des Systems, der sich von selbst schließt, wenn du fertig bist; auf Computern und im Web in deinem Browser. Erlaube dort den Zugriff, und der Dialog aktualisiert sich von selbst.
   - **API-Schlüssel**: Folge den Schritten im Dialog, die auf die Schlüsselseite des Anbieters verlinken. Casama testet den Schlüssel beim Speichern.
   - Ohne Anmeldung: Manche Apps funktionieren, sobald du sie hinzufügst.
5. Wähle unter **Welche Bots dürfen sie nutzen?** die Bots aus und tippe dann auf **Fertig**.

Die Verbindung erscheint jetzt im Tab **Verbunden**. Du kannst eine Verbindung auch später in den Einstellungen des Bots vergeben: **Bot-Profil** → **Integrationen für diesen Bot**. Ihre Tools stehen beim nächsten Durchlauf des Bots bereit.

### Aus einem Chat verbinden

Du musst nicht in die Einstellungen. Frag einen Bot in einem beliebigen Chat („verbinde mein Google“, „kannst du meinen Posteingang lesen?“), und ist die App noch nicht verbunden, zeigt der Bot eine Karte mit einer Taste **Verbinden** für jede App, die er braucht, bis zu vier, und **Weitere Apps**, das den ganzen Katalog öffnet. Tippe auf eine Taste, um dich wie oben anzumelden. Bots melden sich nie für dich an, und kein Admin muss eine App vorher freischalten.

- Fragst du nach „Google“, bietet der Bot meist Google Kalender und Gmail an.
- Apps, die der Workspace schon hat, bekommen keine Taste. Der Bot nutzt sie stattdessen oder fügt sie sich selbst hinzu.
- Die Karte kann auch Apps aus der Galerie anbieten.

### Apps, die nicht im Katalog sind

Ein Bot kann auch eine App anbieten, die Casama nicht eingebaut hat, wenn diese App einen MCP-Server hat. Er sucht den Server in der öffentlichen MCP-Registry oder nutzt eine Adresse, die du ihm gibst, und zeigt dieselbe Karte mit einer Taste **Verbinden**.

1. Tippe auf **Verbinden**. Das Blatt zeigt die Adresse des Servers und sagt, dass Casama ihn nicht geprüft hat.
2. Melde dich an, füge einen Schlüssel ein oder verbinde einfach. Casama fragt den Server, was er braucht, du musst es also nicht wissen. Ein Server, der sich über den Browser anmeldet, nimmt auch einen Schlüssel: Tippe auf **Stattdessen Schlüssel verwenden**.
3. Schalte alle Tools aus, die dieser Bot nicht nutzen soll, und tippe dann auf **Fertig**.

Die Verbindung gehört dem Workspace und erscheint unter **Einstellungen** → **Integrationen** als **Im Chat hinzugefügt von** diesem Bot. Zunächst bekommt nur dieser Bot sie.

- Verbinde nur einen Server, dem du vertraust. Jeder kann einen betreiben und in der öffentlichen Registry eintragen.
- Seine Tools gelten immer mindestens als mittleres Risiko, egal was der Server über sie sagt, sodass deine Freigabeeinstellungen greifen.
- Enthält die Adresse ihren eigenen Schlüssel, lässt der Bot die Adresse auf der Karte weg, und du tippst sie im Dialog ein. Sie wird verschlüsselt gespeichert und erscheint nie im Chat.
- Ein Server, der auf deinem eigenen Computer läuft, öffnet das Formular zum Hinzufügen auf diesem Computer, schon ausgefüllt. Siehe [Dein eigener Computer](/guide/companion).
- Wie bei Apps können nur Inhaber und Admins einen Server verbinden.

### Eine App mit `@` erwähnen

Tippe in einem beliebigen Chat `@`, um einen Bot direkt auf eine verbundene App zu lenken – zum Beispiel *„Such in `@Gmail` nach Rechnungen von `@Stripe`.“* Casama lädt die Tools dieser App im ersten Schritt, sodass der Bot keinen Schritt mit der Suche danach verbraucht.

- **Direkte Chats:** Ein einzelnes `@` öffnet immer eine Liste. Sie zeigt die Apps, die diesem Bot zugeordnet sind (einschließlich einzelner Apps, die über Composio oder Pipedream verbunden sind), dann beliebte Apps, die du verbinden kannst, sodass auch ein Bot ohne Apps etwas zur Auswahl hat. Inhaber und Admins des Workspace sehen außerdem **Zu diesem Bot hinzufügen** für Apps, die schon anderswo im Workspace verbunden sind, und nach zwei getippten Buchstaben bietet **Verbinden** Katalog-Apps an, die du noch nicht verbunden hast.
- **Aus einem direkten Chat einen Gruppenchat starten:** Dieselbe Liste zeigt deine anderen Bots unter **Gruppenchat starten**. Wähle einen, und Casama öffnet den Gruppenchat der beiden Bots (den bestehenden, falls du ihn schon hast), mit übernommenem Entwurf und dem Namen des Bots darin. Siehe [Gruppenchats](/guide/group-chats).
- **Gruppenchats:** Dasselbe `@`-Menü listet zuerst **Bots** und dann **Apps** der Bots der Gruppe auf. Haben ein Bot und eine App denselben Namen, tragen beide Zeilen das Kennzeichen **Bot** oder **App**, damit du die richtige wählen kannst.
- **Im Eingabefeld:** Eine Erwähnung, die zählt (ein Bot in der Gruppe oder eine App, die der Bot hat), erscheint beim Tippen fett und hervorgehoben. Ein `@word`, das auf nichts passt, bleibt normaler Text.
- **Chat-Apps:** Auch `@Gmail` oder `@Linear` aus Telegram, Slack, Teams oder iMessage funktioniert, wenn der Name zu einer der verbundenen Apps des Bots passt.
- Pro Nachricht lassen sich bis zu drei Apps erwähnen. Tippe in einer gesendeten Nachricht auf ein `@App`-Etikett, um die Seite seiner Verbindung zu öffnen.

### Zwei Konten einer App

Um ein zweites Konto derselben App zu verbinden, etwa ein berufliches und ein privates Gmail, tippe im Tab **Stöbern** erneut auf die App und verbinde das andere Konto. Die zweite Verbindung wird nach der ersten mit einer Nummer benannt, etwa `gmail_2`, und hat eigene Tools (`mcp.gmail_2.…`), sodass du jedes Konto anderen Bots geben kannst.

Das funktioniert bei Apps, die mit ihrer eigenen Anmeldung oder einem API-Schlüssel verbunden sind. Apps, die über **Über Composio anmelden** verbunden sind, teilen sich pro Workspace eine Composio-Verbindung und haben daher jeweils nur ein Konto.

### Der Katalog

Jede App-Kachel zeigt, wie sie sich verbindet: **Ein Klick**, **API-Schlüssel**, **Keine Anmeldung** oder **Einrichtung nötig**.

Die Zeile **Beliebt** beginnt mit Alltags-Apps: Gmail, Google Kalender, Google Drive, Google Docs, Google Sheets, Notion, Slack und Zapier (die Google-Apps nur, wo dieser Server Google verbinden kann). Dann die Kategorien in dieser Reihenfolge:

| Kategorie        | Apps                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Kalender, Drive, Docs, Sheets, Slides, Kontakte                          |
| Produktivität    | Notion, Slack, Asana, monday.com, Box, Jira & Confluence, Zoho, Zoho Mail und Zoho MCP    |
| Daten & Suche   | Exa, Airtable, TrustMRR                                                                |
| Automatisierung      | Zapier, Composio, Pipedream                                                            |
| Design          | Figma, Webflow                                                                         |
| Vertrieb & Support | HubSpot, Intercom, Zoho CRM und Zoho Desk                                                 |
| Zahlungen        | Stripe, RevenueCat, Superwall, Adapty und Zoho Books                                      |
| Entwicklung       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog und Hugging Face |

Cloudflare Docs funktioniert ohne Anmeldung. Hugging Face, Context7, Exa und TrustMRR funktionieren ohne Anmeldung und nehmen optional einen API-Schlüssel an.

### Zoho

**Zoho** verbindet Zoho Mail, CRM, Desk und Books mit einer Anmeldung: Du meldest dich bei Zoho an, stimmst zu, und Casama findet heraus, welche der vier dein Konto hat. Bots bekommen nur dafür Tools: Mails suchen, lesen, senden und ablegen; CRM-Einträge und Notizen finden, erstellen und aktualisieren; Desk-Tickets auflisten, aktualisieren und beantworten; in Books Rechnungen, Eingangsrechnungen und Kunden auflisten, Kunden anlegen, Rechnungsentwürfe erstellen und Rechnungen versenden. Das Senden von E-Mails, Antworten an Kunden und das Versenden einer Rechnung fragen immer zuerst bei dir nach. Fehlen deinem Konto einige der Apps, bittet Zoho dich, vor dem Zustimmen „I understand I cannot grant all permissions“ anzuhaken; das ist so vorgesehen. Jedes Zoho-Rechenzentrum funktioniert (USA, EU, Indien, Australien, Japan, Vereinigtes Königreich, Kanada, Saudi-Arabien, VAE, Singapur); China noch nicht. Es gelten die eigenen täglichen API-Limits von Zoho (Zoho Books: 1.000 Aufrufe pro Tag im kostenlosen Tarif). Um den Zugriff zu entziehen, entferne die Verbindung in Casama oder widerrufe Casama in deinem Zoho-Konto unter **Connected Apps**.

Auf einem Server ohne eigenen Zoho-Client erscheinen dieselben vier Apps einzeln als **Zoho Mail, Zoho CRM, Zoho Desk und Zoho Books**, über die Anmeldung von Composio (auf Servern, deren Admin einen Composio-Schlüssel hinzugefügt hat).

Um einem selbst gehosteten Server die Zoho-App mit einer Anmeldung zu geben, erstelle unter [api-console.zoho.com](https://api-console.zoho.com) einen Client vom Typ **Server-based Applications** mit `<your API address>/oauth/callback` als Weiterleitungs-URI. Schalte unter **Settings** *Use the same OAuth credentials for all data centers* und jedes Rechenzentrum ein. Setze dann `ZOHO_OAUTH_CLIENT_ID` und `ZOHO_OAUTH_CLIENT_SECRET`.

Für jede andere Zoho-App oder auf einem Server ohne Composio verbindet **Zoho MCP** über deinen eigenen Zoho-MCP-Server, der mit einem Zoho-Konto kostenlos ist. Öffne [mcp.zoho.com](https://mcp.zoho.com), erstelle einen Server und füge die Tools hinzu, die der Bot aus Zoho Mail, CRM, Desk, Projects, Books und anderen Zoho-Apps nutzen darf. Kopiere dann die MCP-URL von der Seite **Connect** des Servers und füge sie in Casama ein. Die URL enthält deinen Schlüssel, deshalb bewahrt Casama sie als Geheimnis auf und zeigt sie nie wieder an. Wenn ein Bot zum ersten Mal ein Zoho-Tool nutzt, antwortet Zoho eventuell mit einem Link zur Anmeldung bei dieser App. Um zu ändern, welche Tools der Bot hat, bearbeite den Server auf mcp.zoho.com; um den Zugriff zu entziehen, erzeuge dort den Schlüssel neu.

Weitere Apps kommen aus der [offenen Galerie](https://gallery.casama.ai/#app), etwa Canva und DeepWiki. Sie stehen in derselben Liste, mit denselben Kacheln, und neue erscheinen ohne App-Update.

### Eine App zum Katalog hinzufügen

Alle können den gehosteten MCP-Server eines Anbieters für den Katalog aller vorschlagen:

1. Forke [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Füge unter `apps/` einen Ordner mit `item.json`, `app.json` und, wenn du willst, dem einfarbigen `logo.svg` des Anbieters hinzu. Die README der Galerie listet jedes Feld auf.
3. Führe `node check.mjs` aus und öffne dann einen Pull Request.

Casama prüft den Server vor dem Mergen anhand der eigenen Dokumentation des Anbieters. Nach dem Merge erscheint die App innerhalb von etwa 15 Minuten für alle in den Verbindungen. Akzeptiert werden nur Server, die der Anbieter selbst betreibt; für jeden anderen Server nutze [einen eigenen Server](#add-a-custom-server).

### Wenn eine App „Einrichtung nötig“ anzeigt

Manche Anbieter lassen Apps sich nicht selbst für die Anmeldung mit einem Klick registrieren. Für diese registriert die Person, die deinen Casama-Server betreibt, einmalig einen OAuth-Client beim Anbieter. Das Verbindungsblatt sagt das und zeigt die zu registrierende Weiterleitungsadresse, nämlich `<your API address>/oauth/callback`.

| App                                          | Was der Server braucht                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Kalender, Drive, Docs, Sheets, Slides, Kontakte | `GOOGLE_OAUTH_CLIENT_ID` und `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box und Figma    | Ein Eintrag in `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk, Books in einem)         | `ZOHO_OAUTH_CLIENT_ID` und `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Bis das erledigt ist, gibt es zwei andere Wege:

- **Der Server hat einen Composio-Schlüssel** (`COMPOSIO_API_KEY`, wie auf Casama Cloud): Diese Apps zeigen **Über Composio anmelden**. Ein Klick, und du meldest dich bei der App selbst an; Composio verwaltet die Verbindung über das Konto des Servers, und der Bot bekommt die Tools der App.
- **Kein Composio-Schlüssel:** Das Verbindungsblatt bietet **Composio**, **Pipedream** oder **Zapier** mit einem Klick an (melde dich dort mit deinem eigenen Konto an); bitte dann deinen Bot, die App darüber zu nutzen.

Anbieter schicken Leute nur zu `https`- oder `localhost`-Adressen zurück. Ein Server auf einer privaten Netzwerkadresse über `http` (lokale Entwicklung) nutzt `http://localhost:<port>/oauth/callback`, schließ die Anmeldung also in einem Browser auf diesem Rechner ab. Setze `OAUTH_REDIRECT_URL`, um eine andere Adresse zu nutzen.

`MCP_OAUTH_CLIENTS` ist JSON, nach App-ID geordnet:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub akzeptiert auch ein fein abgestuftes Personal Access Token und funktioniert daher ohne diese Einrichtung. Wohin Servereinstellungen gehören, steht unter [Konfiguration](/self-hosting/configuration).

## Eine Verbindung verwalten

Tippe im Tab **Verbunden** auf eine Verbindung, um ihre Seite zu öffnen. Dort kannst du:

- ihren Zustand sehen (**Bereit** oder **Erfordert Aufmerksamkeit**) und **Verbindung testen**, was auch ihre Tool-Liste aktualisiert.
- **Erneut verbinden**, wenn eine Anmeldung abgelaufen ist oder widerrufen wurde.
- **Bots mit Zugriff** ändern.
- unter **Tools** die Freigabestufe jedes Tools festlegen:

| Stufe             | Was passiert                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Nur Lesen**     | Läuft selbstständig.                                                                    |
| **Nimmt Änderungen vor** | Läuft bei der Standard-Autonomie selbstständig, fragt aber vorher, nachdem der Bot etwas nicht Vertrauenswürdiges gelesen hat, da es Daten hinaussenden könnte. Fragt unter **Vor dem Handeln fragen** jedes Mal. |
| **Fragt immer**   | Wartet jedes Mal auf dich.                                                           |

- **Trennen**. Bots verlieren sofort ihre Tools, und die gespeicherte Anmeldung wird gelöscht.

Angemeldete Verbindungen erneuern ihre Tokens automatisch kurz vor dem Ablauf.

In der Zeitleiste eines Durchlaufs sind Tools aus einer Verbindung nach ihr benannt, etwa `mcp.github.create_issue`.

## Google-Berechtigungen

Casama nutzt die eigenen MCP-Server von Google und fordert so wenig an wie möglich:

| Verbindung          | Google-Scopes                                               | Was ein Bot tun kann                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | E-Mails suchen und lesen, Antworten entwerfen, Verläufe mit Labels versehen |
| **Google Kalender** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Deinen Terminplan sehen, Termine erstellen und verschieben, freie Zeit finden |
| **Google Drive**    | `drive.file`                                                | Nur Dateien, die du auswählst oder die der Bot erstellt        |
| **Google Docs**     | `documents`                                                 | Dokumente lesen und bearbeiten                            |
| **Google Sheets**   | `spreadsheets`                                              | Tabellen lesen und aktualisieren                       |
| **Google Slides**   | `presentations`                                             | Präsentationen lesen und bearbeiten                        |
| **Google Kontakte** | `contacts.readonly`, `directory.readonly`                   | Personen nachschlagen                                     |

Der Gmail-Server von Google kann keine E-Mails senden: Der Bot schreibt Entwürfe, und du sendest sie aus Gmail. Jede Google-App ist eine eigene Verbindung mit eigener Zustimmung.

::: warning Google Developer Preview
Die MCP-Server von Google sind in der Developer Preview. Tool-Aufrufe funktionieren erst, wenn das Google-Cloud-Projekt deines Servers im [Workspace Developer Preview Program](https://developers.google.com/workspace/preview) angemeldet ist, wofür ein Google-Workspace-Konto nötig ist. Schalte beim Einrichten des Google-Clients **Use this client for an AI-powered agent** ein, aktiviere für jedes Produkt die API und die MCP-API (zum Beispiel `gmail.googleapis.com` und `gmailmcp.googleapis.com`) und füge deine Weiterleitungsadresse hinzu.
:::

Auf Casama Cloud verbindet sich Gmail über die Google-Anmeldung von Composio, bis die Server von Google allgemein verfügbar sind.

## Composio und Pipedream

Composio und Pipedream melden sich jeweils für dich bei Hunderten oder Tausenden Apps an, sodass du nie mit den Schlüsseln dieser Apps hantieren musst. Am schnellsten geht es mit der Kachel **Composio** oder **Pipedream** im Katalog: ein Klick, mit deinem Konto dort anmelden, und jede App wird verbunden, wenn ein Bot sie zum ersten Mal braucht.

Willst du lieber deinen eigenen API-Schlüssel oder dein eigenes Pipedream-Connect-Projekt nutzen:

1. Öffne **Einstellungen** → **Integrationen** → **Stöbern** und scroll zu **Weitere Verbindungswege**.
2. Tippe auf **Composio** oder **Pipedream**.
3. Tippe auf **Kostenlosen Schlüssel holen**, um die Website des Anbieters zu öffnen, und füge dann deinen Schlüssel ein. Pipedream braucht eine **Projekt-ID**, eine **Client-ID** und ein **Client-Secret**.
4. Tippe auf **Verbinden**.
5. Tippe auf **App hinzufügen**, durchsuche das Verzeichnis des Anbieters und tippe neben einer App auf **Verbinden**. Die eigene Anmeldeseite des Anbieters öffnet sich.

Verbundene Konten erscheinen mit ihrem Status: verbunden, ausstehend oder Fehler.

Für Massenarbeit an Apps, die über das Composio-Konto des Servers verbunden sind (etwa viele E-Mails aufräumen), nutzen Bots Batch-Tools, wo es sie gibt, und halten nach 40 kostenpflichtigen App-Aufrufen in einem Durchlauf an, um zu fragen, damit eine Schleife nicht unbemerkt Kosten anhäuft. Deine nächste Nachricht startet ein neues Kontingent.

## Einen eigenen Server hinzufügen

Verbinde einen beliebigen MCP-Server, eine OpenAPI-Spezifikation oder einen anderen KI-Agent.

1. Öffne **Einstellungen** → **Integrationen** und tippe dann auf **Eigener Server**.
2. Wähle einen **Typ**:

| Typ               | Was du ausfüllst                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **MCP-Server**     | **Server-URL** und optional einen **Authorization-Header**                       |
| **OpenAPI**        | **OpenAPI-Spec-URL**, optional eine **Basis-URL** und optional den Namen eines Geheimnisses  |
| **KI-Agent (A2A)** | **Agent-Adresse oder Agent-Card-URL** und optional ein **Zugriffstoken**          |
| Composio           | Toolkits, etwa `github, gmail`, und ein API-Schlüssel                              |
| Pipedream Connect  | Projekt-ID, Client-ID, Client-Secret und Apps                                  |

3. Gib ihm einen **Name**: Kleinbuchstaben, Ziffern und Unterstriche. Seine Tools werden danach benannt.
4. Tippe auf **Speichern** und gib ihn dann über seine Seite oder über **Integrationen für diesen Bot** an Bots.

MCP-Server können Streamable HTTP oder das ältere SSE nutzen. Bei OpenAPI verweist der Name des Geheimnisses auf ein Geheimnis aus **Einstellungen** → **Erweitert** → **Geheimnisse** und wird als Bearer-Token gesendet.

Ein Bot kann auch selbst einen MCP-Server für sich hinzufügen, siehe [Bots, die ihre eigene Einrichtung ändern](/guide/bots#bots-that-change-their-own-setup).

MCP-Server, die auf deinem eigenen Computer laufen, werden in der Desktop-App hinzugefügt. Siehe [Dein eigener Computer](/guide/companion). Zu Agents siehe [Bots, die zusammenarbeiten](/guide/bots-together).

## Geheimnisse

Ein Geheimnis ist ein Token oder Passwort, das ein Bot in eine Anfrage einsetzen kann, ohne es je zu sehen. Jedes Geheimnis wird nur an die Hosts gesendet, die du erlaubst.

1. Öffne **Einstellungen** → **Erweitert** → **Geheimnisse** und tippe auf **Geheimnis hinzufügen**.
2. Wähle **Schlüssel oder Passwort**.
3. Gib einen **Name** in Großbuchstaben ein, etwa `GITHUB_TOKEN`, und den **Wert**.
4. Liste unter **Erlaubte Hosts** auf, wohin es gehen darf, kommagetrennt, etwa `api.github.com`.
5. Tippe auf **Speichern**.

Bots schreiben `{{secret:GITHUB_TOKEN}}` in eine Anfrage. Casama setzt den echten Wert nur ein, wenn die Anfrage an einen erlaubten Host oder eine seiner Subdomains geht, und lehnt sonst ab. Geheimnisse lassen sich in `http.request` (Header oder Body) verwenden und mit `browser.fill` in Webseiten eintippen. Eingesetzte Werte werden aus der Ausgabe von Tools entfernt, sodass sie nie das Modell oder die Zeitleiste erreichen.

Inhaber und Admins fügen Geheimnisse hinzu. Admins können Geheimnisse auch im eigenen Infisical-Projekt des Workspace aufbewahren: **Einstellungen** → **Workspace-Einstellungen** → **Wo Geheimnisse aufbewahrt werden**.

### Wenn ein Bot nach einem Geheimnis fragt

Braucht ein Bot einen Schlüssel, den du nicht gespeichert hast, kann er im Chat danach fragen. Eine geschützte Karte erscheint: „Anna braucht einen Stripe-Schlüssel“, mit den Hosts, für die er gedacht ist, und dem Grund des Bots.

1. Füge den Wert in das maskierte Feld ein. Das Feld macht nie Vorschläge, korrigiert nichts automatisch und lernt nichts.
2. Tippe auf **Speichern** oder **Ablehnen**.

Der Wert geht direkt in den Tresor, beschränkt auf diesen Bot und diese Hosts. Der Bot erfährt nur, dass das Geheimnis gespeichert wurde und wie er es nutzt. Der Durchlauf wartet bis zu 24 Stunden auf eine Antwort.

Die Person, die den Durchlauf gestartet hat, oder ein Admin kann antworten. Ein Bot kann nur nach Hosts unter einer Domain fragen, etwa `api.stripe.com` und `files.stripe.com`. Gibt es schon ein Geheimnis mit diesem Namen, kann nur ein Admin es ersetzen.

## Anmeldecodes

Bots können sich bei Websites mit Zwei-Faktor-Codes anmelden, ohne den Zwei-Faktor-Schlüssel zu besitzen.

1. Öffne **Einstellungen** → **Erweitert** → **Geheimnisse** → **Geheimnis hinzufügen** und wähle **Anmeldecode**.
2. Füge den Zwei-Faktor-Schlüssel oder den otpauth://-Link der Website in **Einrichtungsschlüssel, otpauth://-Link oder der Code, den du jetzt siehst** ein. Auf einem Telefon tippst du stattdessen auf **QR-Code scannen**. Der Name wird anhand der Website vorgeschlagen.
3. Füge die **Erlaubte Hosts** hinzu und tippe auf **Speichern**.

Bots schreiben `{{totp:NAME}}` und bekommen den aktuellen Code in dem Moment, in dem das Tool läuft, nur auf den erlaubten Hosts. Der Schlüssel selbst verlässt nie den Tresor: `{{secret:NAME}}` auf einen Anmeldecode wird abgelehnt. Ein Bot kann auch im Chat nach einem Anmeldecode fragen, mit derselben Karte.

Bei einer Zwei-Faktor-Abfrage zeigt der Bot eine Code-Karte, nie eine Übernahme. Füge den Einrichtungsschlüssel ein (damit der Bot jeden späteren Code erzeugen kann) oder den Code, den du gerade siehst. Eine Nachricht, die nur aus einem 6- bis 8-stelligen Code besteht und gesendet wird, während eine Code-Karte offen ist oder der Bot sich anmeldet, beantwortet sie ebenfalls, und der Chat zeigt Punkte statt der Ziffern. Einmalcodes werden gelöscht, wenn der Durchlauf endet.

Codes, die eine Website bei einer Registrierung per E-Mail schickt, funktionieren genauso: Der Bot sieht in seinem eigenen Postfach, deinem verbundenen Gmail oder Outlook (eine Suche nach diesem Absender, seit Beginn des Durchlaufs) und im Chat nach und bekommt nur einen Platzhalter zurück. Casama tippt den Code nur in die Website ein, die ihn gesendet hat (dieselbe Domain, etwa `sitegpt.ai` für `app.sitegpt.ai`), einmal, während dieses Durchlaufs.

Casama unterstützt zeitbasierte Codes: SHA-1, SHA-256 oder SHA-512, 6 bis 8 Ziffern, mit Intervallen von 10 bis 300 Sekunden.

## Passwortmanager

Bots können sich mit Zugangsdaten aus 1Password oder Bitwarden anmelden. Sie sehen nie ein Passwort.

1. Öffne **Einstellungen** → **Workspace-Einstellungen** → **Passwortmanager**.
2. Tippe auf **Passwortmanager verbinden** und wähle einen:
   - **1Password**: deine **Adresse des Connect-Servers** und das **Connect-Token** eines Dienstkontos.
   - **Bitwarden**: deine **bw-serve-Adresse** und optional ein **Zugriffstoken**. Das nutzt die Vault Management API von Bitwarden für die Sammlungen deiner Organisation.
3. Wähle **Nur ich** oder, als Admin, **Für den ganzen Workspace**.
4. Hak unter **Tresore, die Bots nutzen dürfen** die Tresore oder Sammlungen an. Bevor du das tust, ist nichts verfügbar.

Casama prüft das Token vor dem Speichern und zeigt es nie wieder an.

So nutzen Bots Zugangsdaten:

- Ein Bot listet Zugangsdaten nach Namen auf, jeweils mit ihren Websites und der Angabe, ob sie Einmalcodes haben.
- Er schreibt `{{login:Name:username}}`, `{{login:Name:password}}` oder `{{login:Name:otp}}` in `browser.fill`.
- Casama setzt den Wert nur ein, wenn die Seite auf einer der eigenen Websites dieser Zugangsdaten oder deren Subdomains liegt. Anderswo lehnt es ab und nennt die Websites der Zugangsdaten.
- Eingesetzte Werte werden aus der Ausgabe entfernt.

Ein Passwortmanager mit **Nur ich** funktioniert nur in Durchläufen, die für dich handeln, etwa deinen eigenen Chats und deinen eigenen Routinen.

## Kostenpflichtige Datendienste

Bots können über den Katalog von Treg einzelne Aufrufe kostenpflichtiger Daten-APIs kaufen (Orte, E-Mails, SEO und mehr).

1. Öffne **Einstellungen** → **Modellschlüssel** (**Dienstschlüssel** auf Casama Cloud) → **Schlüssel hinzufügen**.
2. Wähle **Treg** als **Anbieter** und füge deinen Treg-Schlüssel ein.

Ein Bot durchsucht den Katalog, und jedes Ergebnis zeigt seinen Preis. Der Kauf eines Aufrufs fragt bei der Standard-Autonomie vorher nach, mit Dienst und Preis auf der Freigabekarte, etwa „für 0,0040 $ pro Aufruf“. Treg rechnet direkt mit deinem eigenen Konto ab, ohne Aufschlag von Casama, und jeder Aufruf erscheint in der [Nutzung](/guide/usage). Ein Aufruf kann nicht viel mehr kosten als der freigegebene Preis, und fehlgeschlagene Aufrufe werden nicht berechnet.

## Plugins

Ein Plugin bündelt Skills und MCP-Tools in einer Installation von GitHub. Öffne **Bot-Profil** → **Plugins**, um eines hinzuzufügen. Plugin-Server laufen auf dem Computer des Bots, nie auf den Servern von Casama. Wie du eines baust, steht unter [Plugins bauen](/develop/plugins).

## Grenzen

- Die Verbindungen zu Composio und Pipedream folgen den öffentlichen API-Dokumentationen der Anbieter und wurden noch nicht mit echten Konten geprüft.
- Die Verbindung zu Treg folgt den öffentlichen Anleitungen von Treg und wurde noch nicht mit einem echten Konto geprüft. Datenaufrufe mit Credits von Casama Cloud zu kaufen, wird nicht angeboten.
- Apps aus der Galerie können weder die Google-Anmeldung noch einen vom Inhaber des Servers registrierten Anmelde-Client noch Composio nutzen. Diese Apps sind eingebaut.
- Ein Workspace kann bis zu 25 Server enthalten, die aus Chats hinzugefügt wurden. Entferne einen, um einen weiteren hinzuzufügen.
- Ein in einem Chat angebotener Server, der sich über den Browser anmeldet, muss neue Apps sich selbst registrieren lassen (die meisten tun das). Einer, der das nicht tut, wird mit einem Schlüssel verbunden.
- Der Bitwarden Secrets Manager wird nicht unterstützt. Nutze benannte Geheimnisse für Schlüssel-Wert-Geheimnisse.
- In der App steht ein Geheimnis jedem Bot im Workspace zur Verfügung. Ein Geheimnis auf bestimmte Bots zu beschränken, geht nur über die API.

## Verwandte Themen

- [Autonomie und Freigaben](/guide/autonomy)
- [Dein eigener Computer](/guide/companion)
- [Bots, die zusammenarbeiten](/guide/bots-together)
- [Plugins bauen](/develop/plugins)
- [Datenschutz und Daten](/guide/privacy)
