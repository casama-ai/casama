# Zu Casama Cloud umziehen

Zieh einen ganzen Workspace von deinem eigenen Server zu Casama Cloud um, oder zurück. Deine Bots, Chats, das Gedächtnis, Routinen, Dateien und Computer kommen mit. Nichts ändert sich, bis du einen Bildschirm bestätigst, der sagt, was sich ändert, und die alte Seite bleibt unverändert, bis der Umzug fertig ist.

Wenn du nur die Modelle von Casama willst und deinen Server behalten möchtest, sieh dir stattdessen [Modelle von Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models) an.

Nur der Inhaber des Workspace kann ihn umziehen.

## Zu Casama Cloud umziehen

1. Öffne **Einstellungen** und wähle **Zu Casama Cloud umziehen**.
2. Wähle **Zu Casama Cloud umziehen**, melde dich mit deinem Casama-Konto an und wähle das Ziel:
   - **Ein neuer Workspace** startet leer auf Casama Cloud, benannt nach dir.
   - **Ein Workspace, den du schon hast**, nimmt die umgezogenen Elemente neben dem auf, was schon da ist. Nichts wird überschrieben, und Namen, die kollidieren, bekommen „(umgezogen)“. Der Workspace, der schon die Cloud-Modelle bezahlt, ist eine gute Wahl.
3. Lies den Prüfbildschirm. Er ist kostenlos, ändert nichts und dauert weniger als 30 Sekunden.
4. Wähle **Umzug starten**.
5. Verfolge den Fortschritt oder schließ die App. Der Umzug läuft ohne sie weiter, und du bekommst eine Benachrichtigung, wenn er fertig ist oder dich braucht.

Der Umzug geht von deinem Server zu Casama Cloud, nie über dein Telefon.

### Der Prüfbildschirm

- **Bereit zum Umzug** zeigt die Größe und ungefähr, wie lange es dauert und wie lange deine Bots gegen Ende pausieren. Ist die Pause lang, steht das dort, und du kannst eine ruhige Zeit wählen.
- **Was mitkommt** zählt Bots, Chats, Erinnerungen, Routinen, Dateien, Computer und Personen.
- **Was dich danach braucht** listet auf, was du auf der anderen Seite tun musst (siehe unten).
- **Dieser Workspace passt nicht in das dortige Abo** zeigt, was darüber liegt und welches Abo passt: Personen, Bots, Computer oder Speicher. Wähle das Abo auf Casama Cloud und dann **Erneut prüfen**.
- **Aktualisiere zuerst diesen Server** erscheint, wenn dein Server älter ist als der, zu dem du umziehst. Aktualisiere ihn (`casama selfhost update` oder die Desktop-App) und prüfe dann erneut.
- **Meine Schlüssel mitbringen** ist standardmäßig an. Siehe unten.

### Was während eines Umzugs passiert

1. **Kopieren.** Dateien und Home-Ordner der Computer werden kopiert, während alles weiterläuft.
2. **Pausieren.** Bots, Routinen und Kanäle pausieren kurz, und der Chat ist nur lesbar. Die letzten Änderungen werden kopiert, dann wird alles umgestellt. Bei einem privaten Server dauert das typischerweise etwa 2 Minuten.
3. **Importieren.** Casama Cloud übernimmt alles, und die App wechselt von selbst zur Cloud.

Ein Absender, der während der Pause die Webhooks deines alten Servers aufruft, wird gebeten, es später erneut zu versuchen.

## Was umzieht und was nicht

| Kommt mit | Braucht dich danach |
| --- | --- |
| Bots, Chats, Läufe und Events | App-Verbindungen (Google, Slack und Ähnliche): Melde dich erneut an. Sie gehören zu den eigenen App-Registrierungen deines Servers und können nicht umziehen |
| Gedächtnis (sofort per Stichwort durchsuchbar; **Gedächtnis holt auf**, bis die Neuindexierung fertig ist, ein paar Minuten) | ChatGPT-Abos, die mit einer Person verknüpft sind: Melde dich erneut bei ChatGPT an |
| Routinen, Dateien, Apps und ihre Daten, Plugins, Einstellungen | Personen: Mitglieder werden per E-Mail-Adresse Casama-Konten zugeordnet. Andere bekommen eine Einladung per E-Mail und erscheinen als „(eingeladen)“, bis sie annehmen |
| Der Home-Ordner jedes Computers | Computer starten frisch, mit wiederhergestelltem Home-Ordner. Pakete, die du im System installiert hast, sind nicht da |
| Schlüssel für Modelle und Chat-Apps, mit **Meine Schlüssel mitbringen** | Freigaben, Vollzugriff und Gerätezugriff starten mit den Standardwerten des neuen Servers. Prüfe sie für jeden Bot |

Plugins und Apps durchlaufen bei der Ankunft dieselben Prüfungen wie eine Installation aus der Galerie.

### Meine Schlüssel mitbringen

Mit **Meine Schlüssel mitbringen** reisen deine Modellschlüssel und die Schlüssel deiner Chat-Apps (Telegram, Slack und so weiter) von Server zu Server, so versiegelt, dass nur der neue Server sie lesen kann. Ein Telegram-Bot wird auf sein neues Zuhause umgestellt, wenn sein Schlüssel mitkommt. Ist es aus, fügst du die Schlüssel auf der anderen Seite erneut hinzu. Der Prüfbildschirm sagt, wie viele Schlüssel mitgehen.

## Die Pause

Bei einem typischen privaten Server dauert die Pause weniger als 5 Minuten, und der Prüfbildschirm nennt dir vorher die echte Zahl. Währenddessen warten Bots, Routinen und Kanäle, und der Chat ist nur lesbar. Ein Absender, der in dieser Zeit deine Webhooks aufruft, bekommt die Antwort „später erneut versuchen“ und versucht es noch einmal. Nichts läuft doppelt: Nach der Umstellung führt nur ein Server deine Routinen und Kanäle aus.

## Der alte Server danach

- Er wird **schreibgeschützt**, mit „Dieser Workspace ist umgezogen“ und einer Schaltfläche, um dich bei Casama Cloud anzumelden oder **Alte Kopie ansehen**.
- Seine Routinen, Kanäle und Modelle von Casama Cloud sind aus.
- 30 Tage lang **leitet er eingehende Webhooks** an Casama Cloud weiter, solange er läuft. Gib jedem Absender die neue Webhook-Adresse, sobald du kannst; die Checkliste führt sie auf.
- Andere Geräte, die bei ihm angemeldet sind, sehen **Dieser Workspace ist umgezogen** und können mit einem Tippen wechseln.
- Entferne ihn nach 30 Tagen. In der Desktop-App ist das ein Tippen.
- Apps, die zu alt sind, um Umzüge zu kennen, zeigen eine einfache Meldung: „Dieser Workspace ist umgezogen. Aktualisiere die App oder melde dich auf casama.ai an“.

Ein Workspace zieht einmal um. Startest du denselben Umzug erneut, wird angezeigt, wann er schon umgezogen ist, statt eine Kopie anzulegen.

## Wenn etwas schiefgeht

Stoppt ein Umzug, zeigt der Bildschirm **Der Umzug wurde gestoppt** und „Hier hat sich nichts geändert: Dieser Workspace arbeitet weiter.“ Dein alter Server läuft von selbst weiter, die halb fertige Kopie auf der anderen Seite wird entfernt, und nichts wird berechnet. Wähle **Erneut versuchen**: Der Umzug macht dort weiter, wo er gestoppt hat, und behält, was schon angekommen ist. Ist der Umzugscode abgelaufen, wirst du nach einem neuen gefragt.

## Auf meinen eigenen Server umziehen

Für alle, die Casama Cloud verlassen oder zwischen zwei eigenen Servern umziehen wollen.

1. Öffne auf dem Server, der den Workspace aufnehmen soll, **Einstellungen** und wähle **Workspace hierher holen**. Dort stehen die Adresse des Servers und ein Umzugscode. Der Code funktioniert einmal, bis zur angezeigten Zeit. Noch kein Server? Wähle in den Desktop-Apps, die einen installieren können (die Mac-App von casama.ai, Windows und Linux), zuerst **Casama Server installieren**. Die Apps aus dem Mac App Store, für iOS, Android und das Web nehmen nur die Adresse eines Servers, der schon läuft.
2. Öffne im Workspace, den du umziehst, **Einstellungen** und wähle **Auf eigenen Server umziehen**.
3. Gib die Adresse und den Umzugscode ein und wähle dann **Prüfen**.
4. Lies den Prüfbildschirm wie oben und wähle dann **Umzug starten**.

Dieselbe Prüfung, Pause und Umstellung laufen in die andere Richtung. Danach:

- Der Workspace von Casama Cloud ist 30 Tage lang schreibgeschützt und folgt dann der üblichen Frist für das Löschen. Siehe [Datenschutz und Sicherheit](/guide/privacy).

## Abos

Abos bleiben, wo sie sind. Ein Umzug verschiebt nie eine Zahlung.

- **Umzug zu Casama Cloud:** Deine Bots laufen über das Cloud-Abo des Workspace. Hast du für den alten Server eine Business-Lizenz bezahlt, kündige sie, sobald du sie nicht mehr brauchst. Siehe [Lizenzen](/self-hosting/licenses).
- **Umzug zurück auf deinen eigenen Server:** Dein Abo von Casama Cloud verlängert sich weiter. Wähle auf dem letzten Bildschirm **Abo verwalten** und kündige es, sobald du dich eingerichtet hast. Willst du die Modelle von Casama auf deinem Server, behalte es und schalte die Modelle von Casama Cloud ein.
- **Abos, die in einem App Store gekauft wurden**, kann Casama nicht kündigen. **Abo verwalten** öffnet die Abo-Seite des Stores.

## Siehe auch

- [Modelle, Computer und Credits von Casama Cloud](/self-hosting/casama-link-cloud)
- [Was nach Hause geht](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Lizenzen](/self-hosting/licenses)
- [Updates und Rollback](/self-hosting/updates)
- [Betrieb](/self-hosting/operations)
