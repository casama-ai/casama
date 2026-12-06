# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link verbindet einen Casama-Server, den du selbst betreibst, mit einem Workspace in Casama Cloud. Früher hieß es Casama Connect und sein kostenpflichtiger Teil Cloud Connect.

Es besteht aus zwei Teilen. Du kannst einen davon nutzen oder beide.

| Teil | Was es deinem Server bringt | Kosten | Wo du anfängst |
| --- | --- | --- | --- |
| **Fernzugriff** | Eine Adresse `https://….casama.link`, die dein Telefon ohne Domain oder offene Ports erreicht, Anmeldung durch Scannen eines Codes und Benachrichtigungen in den Apps aus dem App Store und Google Play | Kostenlos in jedem Abo. Live-Video, wenn du nicht am Computer bist, gibt es ab Plus. | [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access) |
| **Cloud-Computer und Credits** | Bot-Computer, die auf Casama Cloud laufen, und Modellaufrufe, die aus Credits von Casama Cloud bezahlt werden | Wird dem Cloud-Workspace in Rechnung gestellt | [Cloud-Computer und Credits](/self-hosting/casama-link-cloud) |

Casama Link braucht ein Konto bei Casama Cloud. Siehe [Registrieren](/guide/getting-an-invite).

Deine Bots, Chats, dein Gedächtnis und deine Dateien bleiben so oder so auf deinem Server. Casama Cloud speichert einen Eintrag über den verknüpften Server (seinen Namen, seine Adresse und wann er sich zuletzt gemeldet hat) und leitet weiter, was der genutzte Teil braucht: Benachrichtigungen beim Fernzugriff, Computerbefehle und Modellaufrufe beim kostenpflichtigen Teil.

<ReelEmbed id="i2" />

## Welchen Teil brauche ich?

- **Mein Server läuft auf meinem Mac oder PC, und ich will ihn vom Telefon aus nutzen.** Fernzugriff. Führe `casama selfhost remote on` aus oder wähle in der Desktop-App unter **Einstellungen → Casama Link** die Option **Auf deinem Telefon nutzen**.
- **Mein Server hat eine eigene Domain, aber Benachrichtigungen erreichen die Apps aus den Stores nicht.** Nur der Benachrichtigungsteil des Fernzugriffs: `casama selfhost remote link`. Siehe [Verknüpfen ohne Adresse](/self-hosting/remote-access#link-without-an-address).
- **Ich will keine Bot-Computer hosten oder Modellschlüssel verwalten.** Cloud-Computer und Credits.
- **Die Hardware meines Servers kann keine Bot-Computer betreiben.** Cloud-Computer geben seinen Bots einen Ort zum Laufen. Siehe [Cloud-Computer und Credits](/self-hosting/casama-link-cloud).

## Schlüssel

Jeder verknüpfte Server hat einen Schlüssel (`kcc_…`) in `CASAMA_CLOUD_KEY`. Was der Schlüssel darf, hängt davon ab, wie er erstellt wurde:

| Erstellt über | Darf | Verbraucht Credits |
| --- | --- | --- |
| Verknüpfen (`casama selfhost remote on` oder `remote link` oder die Desktop-App) | Eine Adresse halten, Benachrichtigungen senden | Nein |
| **Neuer Casama Link-Schlüssel** im Abrechnungsbildschirm von Casama Cloud | Cloud-Computer, Modell-Credits | Ja |
| Die API (`POST /v1/orgs/{id}/link/keys` mit `scopes`) | Jede Kombination der vier | Wenn er Computer oder Modelle umfasst |

Inhaber und Admins des Workspace sehen ihre verknüpften Server und Schlüssel in Casama Cloud unter **Einstellungen → Abrechnung**, in **Kosten nach Server, Casama Link-Server und Schlüssel**. Widerrufst du einen Schlüssel, kann dieser Server ihn sofort nicht mehr nutzen, und seine Adresse wird entfernt, falls er eine hatte.

## Verwandte Themen

- [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access)
- [Cloud-Computer und Credits](/self-hosting/casama-link-cloud)
- [Selbst hosten](/self-hosting/)
- [Nutzung, Budgets und Abos](/guide/usage)
- [Datenschutz und Sicherheit](/guide/privacy)
