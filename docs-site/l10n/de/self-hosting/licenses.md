# Lizenzen

Ein selbst gehosteter Casama-Server läuft mit einem Lizenzschlüssel. Es gibt drei Arten.

| | Privat | Testphase | Business |
| --- | --- | --- | --- |
| **Für wen** | Eine Person, private Nutzung, auf deinem eigenen Computer oder Server | Casama für ein Unternehmen testen | Arbeit und Unternehmen |
| **Preis** | Kostenlos | Kostenlos | 29 $ pro aktivem Nutzer und Monat oder 24 $ pro Monat bei jährlicher Abrechnung. [Kontakt](mailto:partners@casama.ai) |
| **So bekommst du sie** | Mit deinem Casama-Konto anmelden | Auf [casama.ai/self-hosted](https://casama.ai/self-hosted) anfragen; der Schlüssel kommt per E-Mail | An [partners@casama.ai](mailto:partners@casama.ai) schreiben; der Schlüssel kommt per E-Mail |
| **Gültig** | 30 Tage, erneuert sich online selbst | 30 Tage | Nach Vereinbarung |
| **Personen** | Ein Mitglied | Vom Schlüssel festgelegt | Aktive Nutzer bis zur Zahl der Plätze |

## Privat

Die private Lizenz ist kostenlos. Sie gilt für eine Person und für die private Nutzung, nicht für die Arbeit oder ein Unternehmen. Sie deckt deinen eigenen Computer oder deinen eigenen Server ab.

Sie enthält, was ein Pro-Nutzer von Casama Cloud hat, ohne die Modelle von Casama Cloud: ein Mitglied, so viele Bots, wie deine Maschine schafft, deine eigenen Anbieterschlüssel und OpenAI-kompatiblen Endpunkte (auch lokale) und eine [Casama Link](/self-hosting/remote-access)-Adresse.

Workspace-Freigabe, Single Sign-on und Audit-Export brauchen eine Business-Lizenz. Wer eine zweite Person einlädt, wird nach einer gefragt.

**So bekommst du sie:** Melde dich mit deinem Casama-Konto an, wenn dein Server danach fragt. In der Desktop-App ist das ein Schritt der Einrichtung. Auf einem Server nutzt du die damit verbundene Casama-App oder führst `casama selfhost license personal` aus. Hast du noch kein Casama-Konto, kannst du im selben Schritt eines anlegen: Wer eine private Lizenz anfordert, kommt mit seiner E-Mail-Adresse an der Einladungsliste vorbei.

## Business

Ein Unternehmen braucht eine kostenpflichtige Lizenz für jeden aktiven Nutzer: 29 $ pro aktivem Nutzer und Monat oder 24 $ pro Monat bei jährlicher Abrechnung. Ein aktiver Nutzer ist ein Mitglied, das den Server in diesem Monat genutzt hat. Schreib an [partners@casama.ai](mailto:partners@casama.ai). Eine Jahreslizenz kann Single Sign-on, Weiterleitung des Audit-Logs und einen Offline-Schlüssel hinzufügen.

### Zuerst testen

Gib deine E-Mail-Adresse auf [casama.ai/self-hosted](https://casama.ai/self-hosted) ein, und wir schicken dir per E-Mail einen Testschlüssel für 30 Tage. Der Schlüssel bindet sich bei der ersten Erneuerung an deinen Server.

### Plätze

Eine Business-Lizenz zählt aktive Nutzer. Sind alle Plätze belegt, schlägt das Hinzufügen eines Mitglieds mit `license_seats` fehl, bis du mehr Plätze hast oder jemanden entfernst.

### Offline-Schlüssel

Ein Offline-Schlüssel, Teil einer Jahreslizenz, erneuert sich nicht online. Gib ihn wie jeden anderen Schlüssel ein. Fordere einen neuen an, bevor er abläuft.

## Einen Schlüssel eingeben

Mach eines davon:

- Öffne die mit deinem Server verbundene Casama-App und wähle die Eingabe eines Business-Schlüssels.
- Führe `casama selfhost license` auf dem Server aus.
- Trag ihn als `CASAMA_LICENSE_KEY` in `.env` ein und führe dann `casama selfhost up` aus.

Solange ein Server keine Lizenz hat, kann jeder, der ihn erreicht, die erste eingeben. Danach kann nur ein Inhaber der Instanz sie ändern. Ein Schlüssel, den du in der App oder mit der CLI setzt, wird in der Datenbank gespeichert und hat Vorrang vor dem in `.env`, wenn er neuer ist.

## Erneuerung

Persönliche und Testschlüssel gelten 30 Tage. Ab Tag 20 erneuert der Server sie im Hintergrund bei `api.casama.ai`. Dafür braucht er ab und zu ausgehendes HTTPS. Die Erneuerung sendet nur, was unter [Was an Casama gesendet wird](/self-hosting/what-goes-home) aufgeführt ist.

## Wenn eine Lizenz abläuft

Deine Daten werden nie gesperrt. Anmelden, Lesen, Exportieren und Backups funktionieren weiter.

| Wann | Was passiert |
| --- | --- |
| Vor dem Ablauf | Alles funktioniert |
| 14 Tage nach dem Ablauf (Kulanzzeit) | Alles funktioniert, und ein Banner zeigt, wie du verlängerst |
| Nach der Kulanzzeit | Neue Bot-Läufe stoppen mit `license_expired`. Lesen, Export und Backups funktionieren weiter |

Verlängere oder gib einen neuen Schlüssel ein, und die Bots arbeiten wieder.

## Umzug auf einen neuen Computer

Du bekommst eine private Lizenz pro Konto. Für einen Umzug installierst du Casama auf dem neuen Computer oder Server und meldest dich mit demselben Casama-Konto an. Die Lizenz zieht dorthin um, und der alte Server erneuert sie nicht mehr. Der Schlüssel des alten Servers gilt bis zu seinem Ablauf, danach greift die Kulanzzeit.

Um deine Daten mitzunehmen, [sichere](/self-hosting/operations#back-up-your-server) den alten Server und stelle ihn auf dem neuen wieder her.

## Deine Lizenz prüfen

Die App zeigt den Zustand der Lizenz. `casama selfhost license` zeigt ihn im Terminal. Der Server antwortet auch ohne Anmeldung:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Die Antwort enthält den Zustand (`setup`, `active`, `grace` oder `expired`), die Edition, wann der Schlüssel abläuft, wann die Kulanzzeit endet, die Mitglieder und Plätze sowie die Engine-Version.

## Bedingungen

Die Lizenz erlaubt nicht, die Lizenzprüfung zu entfernen oder zu umgehen, einen Schlüssel weiterzugeben oder die Engine anderen als gehosteten Dienst anzubieten. Die vollständigen Bedingungen liegen der Lizenz bei, und [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) listet auf, was Open Source ist.

## Siehe auch

- [Self-Hosting](/self-hosting/)
- [Updates und Rollback](/self-hosting/updates)
- [Was nach Hause geht](/self-hosting/what-goes-home)
