# Coding-Agents

Ein Bot kann eine Programmieraufgabe an einen dafür gebauten Coding-Agent übergeben (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code oder [einen, den du selbst hinzufügst](#add-your-own-agent)) und danach mit einer Zusammenfassung, den geänderten Dateien und, bei Cloud-Agents, einem Pull-Request-Link berichten. Nutze das, wenn eine Aufgabe echte Softwarearbeit ist, etwa einen Bug quer durch ein Repository zu beheben, und du sie lieber einem Coding-Agent überlässt als den allgemeinen Tools des Bots.

## Wo der Agent läuft

Wo, bestimmst du, indem du den Bot fragst („nutze Claude Code auf meinem Computer, um …“). Es gibt drei Orte. Das hängt nicht von **Läuft auf** ab, außer dass bei **Nur der Computer des Bots** keine Coding-Agents auf deinem Computer genutzt werden (siehe [Wo ein Bot arbeitet](/guide/companion#where-a-bot-works)):

| Wo | Was er nutzt | Schlüssel und Anmeldungen | Agents |
| --- | --- | --- | --- |
| Dein Computer | Dein eigener Rechner über die [Desktop-App](/guide/companion) | Deine eigenen Anmeldungen; es werden keine Schlüssel weitergegeben | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, deine eigenen |
| Der Computer des Bots | Der abgeschottete [Computer](/guide/computers) des Bots | Ein API-Schlüssel aus einem benannten Geheimnis | Claude Code, Codex und Cursor |
| Cloud | Die Cloud-Agents von Cursor, die an einem GitHub-Repository arbeiten | Geheimnis `CURSOR_API_KEY` | Cursor |

## Einen Coding-Agent auf deinem Computer nutzen

Der Agent arbeitet in deinen geteilten Ordnern mit deinen eigenen Anmeldungen, und die Bildschirmeinblendung zeigt, wie er arbeitet.

1. Installiere das Kommandozeilen-Tool des Agents auf deinem Computer und melde dich darin an: `claude`, `codex`, `cursor-agent`, `pi`, `t3` von T3 Code oder `kimi`.
2. Öffne in der Desktop-App **Einstellungen → Erweitert → Diesen Computer für Bots nutzen**, erlaube den Bot unter **Erlaubte Bots** und teile den Projektordner unter **Geteilte Ordner**.
3. Prüfe unter **Coding-Agents**, ob dein Agent aufgeführt ist. Siehst du „Coding-Agents laufen als Befehle und brauchen deshalb eingeschaltetes Befehle ausführen.“, tippe auf **Einschalten**.
4. Steht neben dem Agent **Erlauben**, tippe einmal darauf. Siehe [Neue Agents brauchen ein einmaliges Erlauben](#new-agents-need-one-allow).
5. Frag den Bot, zum Beispiel: „Nutze Claude Code auf meinem Computer, um die fehlschlagenden Tests in `~/code/app` zu reparieren.“

Die App sucht die Agents in deinem `PATH` und in den üblichen Installationsordnern, etwa `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` und `~/.npm-global/bin`.

### T3 Code

T3 Code führt die Aufgabe als neuen Thread in der App T3 Code aus, sodass du dort zusehen und eingreifen kannst. Lass T3 Code geöffnet, während der Bot arbeitet. Die Aufgabe nutzt das Standardmodell und die Berechtigungen des Projekts in T3 Code. Nenne den Ordner in deiner Anfrage: Gehört er noch zu keinem T3-Code-Projekt, wird er als Projekt hinzugefügt. Hält T3 Code an, um eine Frage zu stellen, sagt dir der Bot Bescheid, und du antwortest in diesem Thread.

### Kimi Code

Kimi Code läuft mit `kimi -p <task> --output-format stream-json` und deiner eigenen Kimi-Anmeldung, nur auf deinem Computer. Es bearbeitet Dateien und führt Befehle aus, ohne zu fragen, wie Cursor und Pi, sodass nur deine geteilten Ordner und **Befehle ausführen** es begrenzen. Es braucht auf jedem Computer ein einmaliges Erlauben.

### Neue Agents brauchen ein einmaliges Erlauben

Die Liste der Coding-Agents von Casama stammt aus seiner signierten Galerie ([Format](/develop/gallery-format#coding-agents)), sodass neue Agents ohne App-Update erscheinen können. Claude Code, Codex, Cursor, Pi und T3 Code laufen immer, wenn **Befehle ausführen** an ist. Jeder andere Agent, etwa Kimi Code, braucht außerdem auf jedem Computer einmal **Erlauben**, bevor ein Bot ihn dort nutzen kann: Öffne **Coding-Agents** und tippe daneben auf **Erlauben**. Bis dahin wird einem Bot, der ihn anfordert, gesagt, dass du auf Erlauben tippen sollst.

## Eigenen Agent hinzufügen

Nutzt du einen Coding-Agent, den Casama nicht aufführt, füge ihn unter **Coding-Agents → Eigenen hinzufügen** hinzu:

| Feld | Was du einträgst |
| --- | --- |
| Name | Wie du und der Bot ihn nennt, zum Beispiel „Aider“. |
| Befehlsname | Das Programm, etwa `aider`. Nur der Name, nie ein Pfad. |
| Befehl | Der vollständige Befehl, mit `{task}` an der Stelle der Aufgabe, zum Beispiel `aider --message {task} --yes`. Casama setzt die Aufgabe in Anführungszeichen. Jeder Befehl darin beginnt mit dem Befehlsnamen. Du kannst auch `{folder}` verwenden sowie `{result_file}`, wenn der Agent seine Antwort in eine Datei schreibt. |
| Antwort lesen | Das Ende seiner Ausgabe; eine JSON-Zeile mit einem Feld `result`; ein Strom von JSON-Zeilen; ein JSON-Feld, das du benennst; oder in eine Datei geschrieben. |
| Zeitlimit | 1 bis 120 Minuten. Standard ist 30. |

Tippe vor dem Speichern auf **Testen**. Das bittet den Agent auf diesem Computer, nur mit dem Wort pong zu antworten, und zeigt, was er ausgegeben hat, damit du prüfen kannst, ob der Befehl und die Antwort-Einstellung funktionieren.

Deine eigenen Agents tragen das Label **Deine**. Sie:

- laufen nur auf dem Computer, auf dem du sie hinzugefügt hast, und nur für dich;
- können von niemand anderem im Workspace gesehen oder geändert werden, auch nicht von Admins;
- brauchen kein Erlauben (du hast sie hinzugefügt), aber weiterhin eingeschaltetes **Befehle ausführen**.

## Einen Coding-Agent auf dem Computer des Bots nutzen

Beim ersten Mal installiert der Bot das Kommandozeilen-Tool des Agents auf seinem Computer. Den API-Schlüssel gibt er nur an diesen einen Befehl weiter, und der Schlüssel wird wie jedes Geheimnis in der Ausgabe geschwärzt.

1. Öffne **Einstellungen → Erweitert → Geheimnisse** und füge ein Geheimnis hinzu, das der Bot nutzen kann, benannt nach dem Agent:

   | Agent | Name des Geheimnisses |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Frag den Bot, zum Beispiel: „Klone `https://github.com/example/app` und lass Codex dem Registrierungsformular eine Eingabeprüfung hinzufügen.“

Fehlt das Geheimnis, erfährt der Bot, welches er hinzufügen lassen soll.

## Einen Cloud-Agent von Cursor nutzen

Die Cloud-Agents von Cursor arbeiten in der Cloud von Cursor an einem GitHub-Repository und können am Ende einen Pull Request öffnen.

1. Füge in **Einstellungen → Erweitert → Geheimnisse** ein Geheimnis namens `CURSOR_API_KEY` hinzu.
2. Frag den Bot mit der URL des Repositorys, zum Beispiel: „Lass einen Cloud-Agent von Cursor Issue 42 in `https://github.com/example/app` beheben und einen Pull Request öffnen.“

## Was du zurückbekommst

Die Ausgabe des Agents läuft während der Arbeit live in die Zeitleiste des Durchlaufs. Wenn er fertig ist, bekommt der Bot:

- die Zusammenfassung des Agents (sein Endergebnis, wenn er eines meldet, sonst das Ende seiner Ausgabe),
- die seit dem Start geänderten Dateien laut `git diff --stat`, einschließlich dessen, was er committet hat,
- neue Dateien, die er erstellt und nicht committet hat,
- den Branch, an dem er gearbeitet hat, falls einer genannt wurde,
- bei Cloud-Agents den Pull-Request-Link.

Wenn du den Durchlauf abbrichst, stoppt der Agent, auch ein Cloud-Agent. Auf einem Computer wird der Prozess des Agents beendet, sodass er nach dem Stoppen nicht weiterarbeitet.

## Optionen, die der Bot setzen kann

| Option | Bedeutung |
| --- | --- |
| Ordner | Der Projektordner. Auf deinem Computer muss er in einem geteilten Ordner liegen. |
| Branch | Ein Branch, an dem gearbeitet wird. Ein bestehender Branch wird so ausgecheckt, wie er ist; ein fehlender wird angelegt. Bei Codex auf deinem Computer werden seine Änderungen für ihn auf diesem Branch committet. |
| Repository | Nur Cloud: die URL des GitHub-Repositorys. Für Cloud-Agents erforderlich. |
| Pull Request öffnen | Nur Cloud: am Ende einen Pull Request öffnen. |
| Zeitlimit | 1 bis 120 Minuten. Standard sind 30 Minuten auf einem Computer und 60 Minuten in der Cloud. |

## Freigaben und Sicherheit

Eine Programmieraufgabe zu übergeben ist eine Aktion mit mittlerem Risiko, und mit hohem, wenn dabei ein Pull Request geöffnet werden kann; sie folgt daher den Einstellungen für [Autonomie](/guide/autonomy) und Freigaben deines Bots.

Wie viel jeder Agent selbstständig tun darf, hängt davon ab, wo er läuft:

- Auf deinem Computer läuft Claude Code mit `--permission-mode acceptEdits` und eingeschalteter eigener Sandbox, sodass es Dateien bearbeiten und Befehle ausführen kann (Tests, git), ohne zu fragen, während die Sandbox seine Schreibzugriffe im Projektordner hält. Codex läuft mit `--sandbox workspace-write`, was dasselbe tut, nur dass `.git` schreibgeschützt bleibt, sodass Codex nicht committen kann. Ist ein Branch genannt, committet Casama die Änderungen von Codex darauf, wenn Codex fertig ist, und zwar nur die Dateien, die Codex geändert hat; Dateien, die du schon vorher geändert hattest, bleiben, wie sie waren. Cursor läuft mit `--force` und Pi so, wie es ist: Keines hält Befehle im Projekt, sie können also jeden Befehl mit den Rechten deines Benutzers ausführen. Deine geteilten Ordner und die Berechtigung **Befehle ausführen** der Desktop-App gelten trotzdem, und Aktionen mit hohem Risiko auf deinem Computer fragen immer.
- Auf dem Computer des Bots läuft Claude Code mit `--dangerously-skip-permissions` und Codex mit `--dangerously-bypass-approvals-and-sandbox`, da der Computer eine Sandbox ist.

## Grenzen

- Einrichtungs- und git-Hilfsbefehle rund um einen Coding-Agent (etwa das Installieren seiner CLI oder das Prüfen von `git diff`) brechen nach 2 Minuten ab. Der Lauf des Coding-Agents selbst nutzt das oben genannte Zeitlimit von 1–120 Minuten (standardmäßig 30 Minuten auf einem Computer, 60 in der Cloud).
- Pi, T3 Code, Kimi Code und deine eigenen Agents laufen nur auf deinem Computer, mit deinen eigenen Anmeldungen. Auf dem Computer des Bots lassen sie sich noch nicht einrichten.
- Gemini CLI, OpenCode und Cline sind noch nicht aufgeführt: Sie haben noch keinen echten Durchlauf bestanden.
- Cloud-Agents gibt es nur von Cursor. Andere Agents können hinzukommen, wenn sie eine API zum Starten einer Aufgabe veröffentlichen.
- Codex auf dem Computer des Bots braucht einen `OPENAI_API_KEY`; die Anmeldung mit einem ChatGPT-Abo wird dort noch nicht unterstützt.
- Nur Cloud-Agents öffnen Pull Requests. Auf einem Computer arbeitet der Agent auf einem Branch, und du oder der Bot pusht ihn.
- Die Unterstützung der Cloud-Agents von Cursor wurde anhand der öffentlichen Dokumentation von Cursor gebaut und gegen einen Ersatzdienst getestet, noch nicht gegen Cursor selbst.

## Verwandte Themen

- [Dein eigener Computer](/guide/companion)
- [Computer](/guide/computers)
- [Autonomie und Freigaben](/guide/autonomy)
- [Projekte und das Ticket-Board](/guide/projects)
- [Grenzen](/guide/limits)
