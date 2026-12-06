---
description: "Was Casama ist: Open-Source-KI-Teamkollegen (Bots) mit eigenen abgeschotteten Linux-Computern, Gedächtnis und Zeitplänen, die vor allem Riskanten fragen."
---

# Was ist Casama

Casama gibt dir KI-Teamkollegen, genannt Bots, die weiterarbeiten, nachdem du den Chat geschlossen hast. Jeder Bot hat eigene Anweisungen, ein Gedächtnis, Skills und einen abgeschotteten Linux-Computer. Er kann recherchieren, schreiben, programmieren, im Web surfen und Aufgaben nach Zeitplan ausführen, und er fragt, bevor er etwas Riskantes tut. Nutze es auf Casama Cloud oder betreibe es auf deinem eigenen Computer oder Server mit deinen eigenen Modellschlüsseln, und erreiche deine Bots über Apps auf jeder Plattform, das Terminal, Chat-Apps oder deine KI-Coding-Tools.

Diese Seite erklärt die Grundideen. Zum Ausprobieren geh zum [Schnellstart](/quick-start) oder stöbere im [vollständigen, durchsuchbaren Funktionsverzeichnis](https://casama.ai/features).

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## Die Grundideen

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Workspaces

Ein **Workspace** enthält deine Bots, Chats, Verbindungen und Modellschlüssel. Du kannst zu mehreren gehören, etwa einem persönlichen und einem für dein Team. Alle in einem Workspace haben eine Rolle (Inhaber, Admin oder Mitglied), die bestimmt, was sie ändern dürfen. Siehe [Workspaces und Teams](/guide/workspaces).

### Bots

Ein **Bot** ist ein Teamkollege mit:

- **Anweisungen**: wer er ist und wie er arbeitet, von dir geschrieben, ausgehend von einer Persona oder vom Bot selbst in einem kurzen Einrichtungsgespräch vorgeschlagen.
- **Einem Modell**: jedes Modell, für das du einen Schlüssel hast (auch ein lokales Modell oder ein ChatGPT-Abo), mit Ausweichmodellen, falls eines nicht verfügbar ist. Auf Casama Cloud wählt Casama das Modell.
- **Gedächtnis**: Fakten und Vorlieben, die er beim Arbeiten speichert und in späteren Chats abruft.
- **Skills**: wiederverwendbare Anweisungen für Aufgaben, die er oft erledigt, geladen, wenn sie relevant sind.
- **Einem Computer**: einer eigenen, abgeschotteten Umgebung für Dateien, Code und das Web.
- **Limits**: eine Autonomiestufe, Budgets und die Tools, die er nutzen darf.

Siehe [Bots und Modelle](/guide/bots).

### Chats und Durchläufe

Du sprichst mit einem Bot in einem **Chat**. Jeder Bot hat eine Hauptunterhaltung mit dir, **Allgemein** genannt, in der schnelle Fragen, Morgen-Briefings, Ergebnisse von Routinen und seine Vorschläge landen. Größere Arbeiten bekommen eigene **Themen**, die nach Abschluss ein einzeiliges Ergebnis in Allgemein posten. Siehe [Mit einem Bot chatten](/guide/chat).

Jedes Mal, wenn ein Bot an etwas arbeitet, ausgelöst durch eine Nachricht, einen Zeitplan oder einen Webhook, startet er einen **Durchlauf**. Ein Durchlauf ist eine Folge von Schritten: Das Modell denkt nach, ruft Tools auf, liest die Ergebnisse und antwortet. Jeder Schritt wird in der Zeitleiste des Durchlaufs festgehalten, sodass du siehst, was der Bot getan hat, was es gekostet hat und warum. Durchläufe überstehen Neustarts: Stoppt der Server mitten in einem Durchlauf, geht der Durchlauf ab seinem letzten abgeschlossenen Schritt weiter.

### Tools und Risiko

Bots handeln über **Tools**: Shell-Befehle, Dateien, den Browser, das Gedächtnis, App-Verbindungen, MCP-Server und mehr. Jedes Tool hat eine Risikostufe (gering, mittel oder hoch). Die **Autonomie**-Einstellung des Bots entscheidet, welche Aktionen er selbst ausführt und welche auf deine **Freigabe** warten. Freigaben erreichen dich in der App, mit einer Push-Benachrichtigung, und in Telegram und Slack als Schaltflächen im Chat. Siehe [Autonomie und Freigaben](/guide/autonomy).

### Computer

Jeder Bot arbeitet auf einem **Computer**: einem isolierten Linux-System mit Shell, Dateien und Browser und optional einem vollständigen Desktop. Computer schlafen, wenn sie untätig sind, und wachen mit allem unverändert auf. Du kannst live zusehen, die Kontrolle übernehmen und einen Checkpoint wiederherstellen, der vor einem zerstörerischen Befehl angelegt wurde. Bots können außerdem direkt in der Casama-App auf deinem Telefon, Mac oder Linux-Computer surfen, während du zusiehst, oder über die Desktop-App auf deinem eigenen Computer arbeiten. Siehe [Computer](/guide/computers), [In-App-Browser](/guide/in-app-browser) und [Dein eigener Computer](/guide/companion).

### Routinen und Meldungen

Eine **Routine** startet einen Durchlauf ohne dich: nach Zeitplan, wenn ein Webhook eintrifft, vor oder nach einem Meeting, wenn eine Nachricht hereinkommt oder wenn dein Telefon meldet, dass du irgendwo angekommen bist. Eine Routine kann an einem Datum oder nach einer Anzahl von Durchläufen enden.

Mit **Meldungen** kommt ein Bot von sich aus auf dich zu. Er schickt ein Morgen-Briefing, schaut tagsüber in deine verbundenen E-Mails und deinen Kalender und bietet an, was er tun könnte, als Vorschläge mit den Schaltflächen **Machen** und **Nicht jetzt**. Bei deinem ersten Bot sind sie eingeschaltet, und nicht dringende Benachrichtigungen warten die Ruhezeiten ab (standardmäßig 22:00 bis 07:00). Siehe [Routinen und Auslöser](/guide/routines) und [Benachrichtigungen und Aufmerksamkeit](/guide/attention).

### Die Bibliothek und Projekte

Alles, was ein Bot dir übergibt, etwa Websites und Spiele, Berichte, Dokumente, Bilder, Videos und Sounds, wird in der **Bibliothek** aufbewahrt, mit Versionen, Suche und Links zum Teilen. Ein **Projekt** hält eine Arbeit zusammen: ihren Chat, Plan, ihre To-dos und was dafür erstellt wurde. Eine Website in der Bibliothek kann unter eigener Adresse ins Web gehen, auf der Website-Domain von Casama oder deiner eigenen. Siehe [Die Bibliothek](/guide/library), [Projekte und Tickets](/guide/projects) und [Websites und Domains](/guide/sites-and-domains).

### Fern der App

Du brauchst das Fenster von Casama nicht vor dir, um zu wissen, was ein Bot tut. Eine Push-Nachricht sagt dir, wenn eine Antwort bereit ist. Ein arbeitender Bot erscheint in der Notch und Menüleiste deines Mac und auf dem Sperrbildschirm deines Telefons als Live-Aktivität oder Android-Live-Benachrichtigung, wo du ihn stoppen oder eine Anfrage beantworten kannst. Casama für Chrome bringt deine Bots auf die Seite, auf der du gerade bist. Siehe [Benachrichtigungen und Aufmerksamkeit](/guide/attention), [Bots in der Notch und Menüleiste](/guide/notch), [Bots auf dem Sperrbildschirm](/guide/lock-screen) und [Casama für Chrome](/guide/chrome).

### Verbindungen

Mit **Verbindungen** kann ein Bot deine anderen Tools nutzen: integrierte Apps wie GitHub, Notion, Slack und Google, Apps für Besprechungsnotizen, jeden MCP-Server, Plugins, Chat-Apps, Passwortmanager und deine Geräte. Geheimnisse werden in einem Tresor gespeichert und dem Modell nie gezeigt. Siehe [Apps und Verbindungen](/guide/connections).

## Möglichkeiten, Casama zu betreiben

| Option | Was es ist |
| --- | --- |
| **Selbst gehostet** | Der komplette Stack auf deinem eigenen Computer oder Server. Kostenlos für die private Nutzung durch eine Person; eine kostenpflichtige Lizenz für die geschäftliche Nutzung. Die Engine ist nicht quelloffen und wird als signierte Container-Images installiert. Siehe [Selbst hosten](/self-hosting/). |
| **Casama Cloud** | Der gehostete Dienst unter [casama.ai](https://casama.ai). Ein kostenloses Abo, dann Plus (15 $ im Monat), Pro (49 $) und Max (99 $), bezahlt aus Credits. Optional. Siehe [Nutzung, Budgets und Abos](/guide/usage). |
| **Casama Link** | Verbindet einen selbst gehosteten Server mit einem Konto bei Casama Cloud. Kostenlos: eine Adresse wie `https://k7qm2xfd9abc.casama.link`, die dein Telefon ohne Domain oder offene Ports erreicht, Anmeldung per QR-Code-Scan und Benachrichtigungen in den Store-Apps. Kostenpflichtig: die Computer und Modell-Credits von Casama Cloud für deinen Server. Siehe [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access) und [Casama Link](/guide/casama-link). |

## Wo du es nutzt

- **Apps** für iOS, iPadOS, Android, macOS, Windows, Linux und das Web.
- Die **`casama`-CLI** für das Terminal und Skripte. Siehe [CLI](/develop/cli).
- **Chat-Apps**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, E-Mail und SMS. Weise einem Bot ein Issue in Linear oder Jira zu, und er arbeitet daran. Siehe [Chat-Apps](/guide/chat-apps).
- **Sprache**: Live-Anrufe in der App und Telefonanrufe. Siehe [Sprache und Anrufe](/guide/voice).
- **KI-Apps und Coding-Tools** über MCP. Siehe [KI-Apps verbinden](/guide/mcp).
- Die **HTTP-API** und das **Dart-SDK** für deine eigene Software. Siehe [HTTP-API](/develop/api).

## Wie alles zusammenpasst

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- Die **API** verarbeitet Anfragen, prüft, wer du bist, und reiht Arbeit in die Warteschlange ein.
- Der **Worker** führt Bots aus: Er ruft Modelle auf, führt Tools aus und hält jeden Schritt fest. Durchläufe sind dauerhaft, sodass nach einem Absturz beim letzten abgeschlossenen Schritt weitergemacht wird.
- **Postgres** speichert alles, mit Row-Level-Security auf jeder Tabelle, sodass ein Workspace nie die Daten eines anderen lesen kann. Live-Updates erreichen die Apps über Realtime.
- Der **Sandbox-Supervisor** startet und stoppt Computer. Er ist der einzige Teil mit Zugriff auf Docker (oder einen anderen Computer-Anbieter). Computer erreichen das Internet nur über einen Egress-Proxy, der private Adressen und Cloud-Metadaten-Adressen blockiert.

Das vollständige Bild findest du unter [So ist Casama gebaut](/develop/architecture).

## Open Source

Casama ist Open Source. Die Apps von Casama, `computerd`, die SDKs, die CLI und der MCP-Server sind Open Source (AGPL-3.0 und Apache-2.0), und ebenso alles, was entscheidet, was ein Bot tun darf: die Sicherheitsregeln, der Computer des Bots und sein Netzwerkschutz. Casama Cloud läuft auf der Casama Engine, die nicht Open Source ist. Der Code liegt auf [GitHub](https://github.com/casama-ai/casama), und Beiträge sind willkommen.

## Verwandte Themen

- [Schnellstart](/quick-start)
- [Selbst hosten](/self-hosting/)
- [Zu Casama beitragen](/develop/contributing)
- [FAQ](/faq)
