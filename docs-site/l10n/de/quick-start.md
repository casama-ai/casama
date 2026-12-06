# Schnellstart

Melde dich an und gib deinem ersten Bot eine Aufgabe. Etwa 15 Minuten.

Casama läuft auf Casama Cloud oder auf deinem eigenen Computer oder Server. Die meisten beginnen mit Casama Cloud.

Hol dir [Casama Cloud](https://casama.ai/download) in der App oder unter [app.casama.ai](https://app.casama.ai) und spring zu [Schritt 5](#_5-meet-your-first-bot). Du kannst auch ganz ohne Installation starten, indem du [@casama_ai_bot](https://t.me/casama_ai_bot) auf Telegram schreibst, eine E-Mail an **get@casama.app** sendest oder Casama auf [Messenger](https://m.me/1539129842611601) schreibst. Siehe [Chat-Apps](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Oder betreibe deinen eigenen Server

Kostenlos für die private Nutzung durch eine Person; die geschäftliche Nutzung braucht eine [Lizenz](/self-hosting/licenses). Wähle eine Variante:

- **Auf deinem Computer:** Wähle in der Mac-App von casama.ai oder in der Windows- oder Linux-App auf dem Anmeldebildschirm **Auf diesem Mac ausführen** (**Auf diesem Computer ausführen**). Siehe [Auf deinem Computer installieren](/self-hosting/desktop). Die Einrichtung deckt die Schritte 2 bis 4 ab.
- **Auf einem Server:** Führe `casama selfhost install --domain casama.example.com` (oder `--local`) aus. Siehe [Auf einem Server installieren](/self-hosting/server).

## 2. Einen Client installieren

- **Apps**: iOS, iPadOS, Android, macOS, Windows, Linux und das Web. Hol dir die App auf einem Mac von [casama.ai/download](https://casama.ai/download) statt aus dem Mac App Store, wenn Bots deinen Mac nutzen sollen oder du einen Server darauf betreiben willst; siehe [welche Mac-App du nehmen solltest](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama` oder lade eine Binärdatei von der [Releases-Seite](https://github.com/casama-ai/casama-releases/releases) herunter. Siehe [CLI](/develop/cli).

## 3. Bei deinem Server anmelden

**In der App:**

1. Tippe auf **Los geht’s**.
2. Tippe auf **Weitere Optionen**, dann auf die Schaltfläche, die den aktuellen Server zeigt (**Server:** gefolgt von einer Adresse). Gib die Adresse deines Servers ein (zum Beispiel `https://casama.example.com` oder die Adresse, die `--local` ausgegeben hat) und tippe auf **Verbinden**.
3. Tippe auf **Mit E-Mail fortfahren** → **Stattdessen Passwort verwenden** → **Neu hier? Konto erstellen** und gib eine E-Mail-Adresse und ein Passwort ein.

Das erste Konto auf einem Server wird sein Inhaber.

::: info E-Mail-Links, Google und Apple
Die Anmeldung mit einem per E-Mail gesendeten Link setzt voraus, dass der Server E-Mails senden kann, und die Anmeldung mit Google und Apple muss auf dem Server eingerichtet sein. Ein neuer Server hat beides nicht, also beginne mit einem Passwort. Siehe [Konfiguration](/self-hosting/configuration).
:::

**Mit der CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Ein Modell hinzufügen

Bots brauchen ein Modell. Auf Casama Cloud haben sie bereits eines. Öffne auf deinem eigenen Server **Einstellungen** → **Modellschlüssel** und wähle eine dieser Möglichkeiten:

- **Mit ChatGPT fortfahren**, um ein ChatGPT-Abo zu nutzen, für das du bereits bezahlst. Das braucht die Desktop-App oder `casama credential chatgpt` in der CLI.
- **Schlüssel hinzufügen** für OpenRouter, OpenAI, Anthropic, Google oder xAI.
- **Schlüssel hinzufügen** → **OpenAI-kompatibler Server** für ein lokales Modell, das von Ollama, LM Studio oder vLLM bereitgestellt wird. Nutze eine Adresse, die der Server erreichen kann: Auf einem selbst gehosteten Server ist das die Netzwerkadresse des Modellrechners statt `localhost`, erlaubt mit `OUTBOUND_ALLOW_CIDRS` (siehe [Konfiguration](/self-hosting/configuration)). Aufrufe eines lokalen Modells kosten nichts.

Mit der CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Lerne deinen ersten Bot kennen

Bei deiner ersten Anmeldung fragt die App **Wie sollen Bots dich nennen?**, erstellt dann einen nach dir benannten Workspace und einen persönlichen Bot namens Casama und öffnet seinen Chat. Das ist die Unterhaltung **Allgemein** des Bots, in der schnelle Fragen, Briefings und seine Vorschläge landen. Der Chat beginnt leer, mit Kacheln für **Verbinde deine Apps** und ein paar Startanfragen, die du antippen kannst. Willst du lieber alles selbst einrichten? Wähle **Manuell einrichten**, während der Workspace erstellt wird.

Bei deinem ersten Bot sind Meldungen eingeschaltet: Jeden Morgen schickt er ein Briefing, und tagsüber sucht er nach Dingen, bei denen er helfen könnte, und bietet sie als Vorschläge an, die du annimmst oder verwirfst. Siehe [Routinen und Auslöser](/guide/routines#check-ins).

Mit der CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Gib ihm echte Arbeit

Probier eine Aufgabe, die seinen Computer braucht:

> Finde die fünf Rust-Web-Frameworks mit den meisten Sternen auf GitHub, vergleiche ihre neuesten Releases und speichere eine Tabelle in `frameworks.md`.

Öffne den Computer des Bots, um ihm bei der Arbeit zuzusehen. Will er etwas Riskantes tun, erscheint eine Freigabe im Chat und als Benachrichtigung. Was er erstellt, etwa die Tabelle oben, Berichte, Bilder und Websites, wird in der [Bibliothek](/guide/library) aufbewahrt.

::: tip Funktioniert es?
Casama ist Open Source. Wenn es dir hilft, hilft ein [Stern auf GitHub](https://github.com/casama-ai/casama) anderen Menschen, es zu finden.
:::

## Nächste Schritte

- Verbinde deine Tools: [Apps und Verbindungen](/guide/connections)
- Leg einen Zeitplan fest: [Routinen und Auslöser](/guide/routines)
- Entscheide, was er selbst tun darf: [Autonomie und Freigaben](/guide/autonomy)
- Lade dein Team ein: [Workspaces und Teams](/guide/workspaces)
- Erreiche ihn über Slack, Teams, Telegram und mehr: [Chat-Apps](/guide/chat-apps)
- Nutze ihn aus deinem Coding-Tool: [KI-Apps verbinden](/guide/mcp)
