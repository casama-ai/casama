# Die E-Mail-Adresse eines Bots

Jeder Bot kann seine eigene E-Mail-Adresse haben, etwa `ada@example.com`. Gib ihm eine, und andere können ihm per E-Mail schreiben; er liest die Mails und antwortet im selben Verlauf, auch mit Dateien. Leite ihm alles weiter: Rechnungen, Buchungen, Newsletter. Jeder Verlauf erscheint außerdem als Chat in der Casama-App.

Das ist ein Dienst von Casama Cloud. Nichts einzurichten: kein Konto, kein DNS, kein Webhook. (Selbst gehostete Server behalten die [Chat-App mit eigener E-Mail](/guide/chat-apps), bei der die Adresse auf deiner eigenen Domain liegt.)

<ReelEmbed id="b8" />

## Eine Adresse sichern

Öffne den Bot, dann **Bot-Profil** → **E-Mail-Adresse**, und wähle einen Namen. Oder bitte den Bot einfach, sich selbst eine Adresse zu holen: Er schlägt einen Namen vor, und du gibst die vollständige Adresse frei, bevor etwas reserviert wird.

Ein paar Regeln:

- Eine Adresse pro Bot. Ein Workspace hat so viele, wie sein Abo erlaubt.
- Namen werden in ganz Casama Cloud nach dem Prinzip „Wer zuerst kommt …“ vergeben.
- **Ein Name lässt sich später nicht ändern**, und ein freigegebener Name wird nie wieder vergeben. Wähle also sorgfältig.
- Die Adresse ist für den Bot: Es gibt kein Login dafür, und du kannst sie nicht als eigenes Postfach nutzen.

Gleich nach dem Sichern schickt dir der Bot eine Willkommensmail von seiner neuen Adresse. Antworte darauf oder leite ihm etwas weiter und sieh zu, wie der Verlauf als Chat erscheint. E-Mail-Verläufe bekommen pro Durchlauf eine vollständige Antwort (mit allen Dateien im Anhang) statt Schritt-für-Schritt-Updates; dauert eine Aufgabe länger als eine Minute, schickt der Bot während der Arbeit eine kurze „Bin dran“-Mail.

## Wer Antworten bekommt

Ein Bot beantwortet nur Mails von dir und den Personen auf seiner Liste **Erlaubte Absender**. Mails von allen anderen werden aufbewahrt und angezeigt, lösen aber nichts aus: keinen Durchlauf, keine Antwort. Füge Personen unter **Bot-Profil** → **E-Mail-Adresse** → **Erlaubte Absender** hinzu oder tippe in der Aktivität der Chat-App bei ihrer Mail auf **Erlauben**.

Absender werden geprüft, nicht einfach beim Wort genommen. Eine Mail zählt nur dann als von ihrem Absender, wenn dessen Domain das bestätigt; eine Mail, die eine erlaubte Adresse ohne Bestätigung vorgibt, wird wie eine von Fremden behandelt. Leitest du von einer zweiten Adresse weiter (etwa einer Arbeitsadresse), füge auch diese hinzu, sonst bleibt der Bot still.

Automatische Mails – Unzustellbarkeitsmeldungen, Abwesenheitsnotizen, Mailinglisten – werden nie beantwortet.

## Wenn der Workspace ruht

Ein Workspace, den 30 Tage niemand genutzt hat, ruht. Mails von dir und deinen erlaubten Absendern zählen als Nutzung des Workspace, also wacht er auf, und der Bot antwortet. Mails von Fremden zählen nicht: Solange der Workspace ruht, werden sie aufbewahrt, lösen aber nichts aus. Siehe [Inaktive Konten](/guide/privacy#inactive-accounts).

## Pausieren, verschieben und freigeben

- **Pausieren** hält den Bot vom Antworten und Senden ab; Mails werden weiterhin empfangen und aufbewahrt.
- **Verschieben** gibt die Adresse samt ihren Mails an einen anderen Bot im Workspace.
- **Freigeben** beendet den Empfang endgültig. Die Mails werden nach 30 Tagen gelöscht, und der Name wird nie wieder vergeben. Freigeben kannst du jederzeit; ein Workspace kann pro Jahr höchstens das Adresslimit seines Abos plus 3 Adressen sichern.

Wenn du den Bot löschst, wird seine Adresse auf dieselbe Weise stillgelegt.

## Routinen für Mails

<ReelEmbed id="b8b" />

Eine Routine mit dem Auslöser **Nachrichten** kann die Adresse beobachten: Belege ablegen, die an `ada+receipts@example.com` geschickt werden, oder dir eine Zusammenfassung der Newsletter der Woche schicken. Der Teil `+tag` ist nur eine Kennzeichnung: Jeder kann jedes Tag verwenden. Routinen hören nur auf bestätigte Absender, außer du lässt sie auf alle hören.

## Neuen Personen schreiben

Bitte den Bot, jemand Neuem zu schreiben, und er zeigt dir zuerst die ganze Mail: jeden Empfänger, den Betreff und den Text. Du gibst jede Mail einmal frei, auf jeder Autonomie-Stufe. Die Antworten kommen in denselben Chat zurück. Eine erste Mail an jemand Neuen endet mit einer Zeile, die sagt, worum es sich handelt.

Mails an neue Personen haben Tageslimits (siehe [Grenzen](/guide/limits)), und im Kostenlos-Abo kann man keine senden. Mails, die zu oft unzustellbar sind oder gemeldet werden, pausieren die Adresse von selbst; der Inhaber der Instanz kann die Pause im Admin-Bereich aufheben. Wer mit „stop“ oder „abbestellen“ antwortet, bekommt von dieser Adresse keine Mails mehr.

## Bei Diensten registrieren

<ReelEmbed id="b8c" />

Ein Bot kann sich mit seiner eigenen Adresse für Dinge registrieren und den Bestätigungscode selbst lesen: Bitte ihn darum, gib die Registrierung frei, und er meldet sich, wenn der Code ankommt. Nutze die Adresse eines Bots nie als Wiederherstellungsadresse für eine Bank, einen Domain-Registrar oder ein Admin-Konto.

## Speicherplatz und Mails löschen

Der Bildschirm „Mail“ zeigt, wie voll das Postfach ist, etwa **312 MB von 500 MB**. Eine Mail zählt mit ihrem Original und ihren Anhängen. Dreißig Tage nach dem Eingang einer Mail wird ihre Originalkopie gelöscht; Text und Anhänge bleiben, und der Platz wird wieder frei.

Um Platz zu schaffen, lösch Mails selbst:

- **Eine Mail:** Öffne sie und tippe auf **Löschen**.
- **Mehrere oder ganze Verläufe:** **⋯ → Auswählen**, markiere sie (oder halte einen Verlauf gedrückt) und dann **Löschen**.
- **Alte Mails:** **⋯ → Ältere E-Mails löschen**, dann älter als 30 Tage, 6 Monate oder ein Jahr.

Gelöschte Mails sind endgültig weg. Dateien, die der Bot schon in einen Chat gelegt hat, bleiben in diesem Chat. Bots können keine Mails löschen. Löschen setzt das tägliche Sendelimit nicht zurück.

Du bekommst einen Hinweis, wenn das Postfach zu 90 % voll ist. Ist es voll, werden neue Mails abgewiesen, bis du welche löschst oder upgradest.

## Grenzen

| | Kostenlos | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Adressen pro Workspace | 1 | 2 | 5 | 15 |
| Mails pro Tag | 20 | 50 | 150 | 300 |
| Mails an neue Personen pro Tag | keine | 10 | 30 | 100 |
| Postfach pro Adresse | 100 MB | 500 MB | 1 GB | 2 GB |

Den Rest findest du unter [Grenzen](/guide/limits). Durch Mails gestartete Durchläufe verbrauchen die Credits des Inhabers wie jeder andere Durchlauf; das Senden selbst kostet nichts. Casama Cloud begrenzt außerdem, wie viele Mails alle Workspaces zusammen pro Tag senden; ist das erreicht, schlägt ein Senden mit „Mail ist gerade ausgelastet“ fehl und klappt ein paar Stunden später wieder.
