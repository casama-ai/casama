# Gespeicherte Resets

Ein gespeicherter Reset füllt die enthaltenen Credits deines Workspace wieder auf. Die Administration deines Servers kann dir nach einem Ausfall oder aus Kulanz einen geben. Er kann nicht gekauft oder verdient werden.

Schau unter der Credit-Anzeige in **Nutzung** oder **Abrechnung** nach. Die Meldung zeigt den genauen Ablauf in deiner Ortszeit. Inhaber eines Workspace können **Reset nutzen** wählen und die Auffüllmenge vor dem Bestätigen prüfen. Andere Mitglieder des Workspace sehen den Reset, können ihn aber nicht nutzen.

Ein Reset füllt das enthaltene Kontingent auf; wer ihn nutzt, solange das Kontingent noch fast voll ist, bekommt kaum Credits dazu. Er füllt nie über das hinaus auf, was der Zeitraum tatsächlich gewährt hat, etwa die kleinere Menge einer Testphase, und ein zweiter kostenloser Workspace, der keine kostenlosen Credits bekommt, bekommt auch durch einen Reset keine. Gekaufte Credits bleiben unberührt. Bei einem negativen Saldo begleicht ein Teil der Auffüllung zuerst den offenen Betrag. Aufgefüllte Credits verfallen am Ende des aktuellen Abrechnungszeitraums. Ein Reset kann außerdem das Tageslimit für Modelle aufheben oder die Computerstunden des Monats auffüllen, wenn die Administration diese Optionen eingeschlossen hat. Ein aufgehobenes Tageslimit gilt überall: im Chat, bei Sprachanrufen, in Casama Link und bei Meldungen. Die Bestätigung kann von der Person mit Inhaber-Rolle nicht rückgängig gemacht werden.

Eine pausierte Kampagne, ein ausgeschöpftes Kampagnenbudget, das Kontingent des Workspace für den Zeitraum oder noch nichts zum Auffüllen kann einen Reset vorübergehend unverfügbar machen; die Zeile unter der Anzeige sagt, was davon zutrifft. Sein Ablauf läuft weiter. Sind mehrere Resets gespeichert, wird zuerst der verfügbare genutzt, der am frühesten abläuft.

## Für Instanzinhaber

Öffne **Admin → Resets**. Aktiviere gespeicherte Resets, lege das Kontingent pro Zeitraum und das Limit gehaltener Resets fest und erstelle dann eine Kampagne. Wähle Zielgruppe, Start und Ablauf, Auffüllprozentsatz, optional eine Obergrenze pro Nutzung, optional ein Gesamtbudget sowie Benachrichtigungen bei Eingang und zur Erinnerung. Sieh dir vor dem Speichern die Anzahl der Empfänger und das maximale Credit-Risiko an. Neue Kampagnen sind Entwürfe; wähle **Schedule**, um sie zu starten.

Zielgruppenfilter wirken als Schnittmenge. Leere Abo- oder Workspace-Listen schränken diese Filter nicht ein. Die Workspace-Liste wird beim Start der Kampagne festgelegt. Workspaces, die bereits die Höchstzahl haben, werden übersprungen. Ein Workspace, der nach dem Start ein Abo abschließt, bekommt keinen Reset.

Entwürfe und geplante Kampagnen lassen sich vollständig bearbeiten. Nach dem Start sind Zielgruppe und Auffülleinstellungen festgelegt. Pausieren stoppt das Einlösen, während der Ablauf weiterläuft. Abbrechen stoppt jeden ungenutzten Reset. Nur Entwürfe können gelöscht werden. Um die Zielgruppe einer gestarteten Kampagne zu ändern, brich sie ab und erstelle eine neue.

Solange gespeicherte Resets ausgeschaltet sind, wird nichts verteilt: Eine geplante Kampagne wartet und startet, sobald sie eingeschaltet werden (sofern sie nicht abgelaufen ist), und ein einzelner Reset wird abgelehnt.

Über das Feld für die Workspace-ID kannst du einen einzelnen Reset vergeben, den Verlauf laden, einen ungenutzten Reset zurücknehmen oder die nicht ausgegebene Auffüllung eines genutzten Resets rückgängig machen. **CSV kopieren** kopiert den vollständigen gefilterten Audit-Verlauf. Der Verlauf bleibt erhalten, wenn ein Entwurf oder Workspace gelöscht wird.

Entwickler nutzen `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` mit `CASAMA_API_URL` und `CASAMA_ACCESS_TOKEN_FILE`, das auf eine Token-Datei der Person mit Instanzinhaber-Rolle zeigt. Dabei gelten dieselbe Autorisierung und derselbe Audit-Trail wie in der App. Gib das Token nicht als Befehlsargument an. Der Endpunkt `/v1/admin/limit-resets/events.csv` streamt das vollständige gefilterte Log. Der JSON-Ereignis-Endpunkt akzeptiert die Filter `campaign_id`, `org_id` und `limit`, um gezieltere Verläufe zu exportieren.

Der [Admin-Bot](./workspaces.md#the-admin-bot) der Person, der die Instanz gehört, kann all das auch aus einem Chat erledigen. Er liest, ohne zu fragen; jede Änderung wartet auf die Freigabe der Inhaberin oder des Inhabers, und eine Kampagne, die er vorschlägt, hat immer ein Gesamtbudget.

Auf Servern mit ausgeschalteter Abrechnung sind gespeicherte Resets ausgeblendet.
