# Zahlungen mit Freigabe

Ein Bot kann einen Händler für dich bezahlen, etwa eine Bestellung auf einer Website abschließen, mit einer virtuellen Einmalkarte, die du jedes Mal freigibst. Die Karten kommen aus dem eigenen Stripe-Issuing-Konto deines Workspace, und der Bot sieht nie die Kartennummer.

## Zahlungen einrichten

Inhaber eines Workspace verbinden Zahlungen einmalig.

1. Stell in Stripe sicher, dass dein Konto Issuing hat.
2. Öffne in Casama **Einstellungen** → **Workspace-Einstellungen** → **Zahlungen**.
3. Gib deinen **Geheimen Stripe-Schlüssel (mit Issuing)** ein.
4. Füge in Stripe einen Webhook hinzu, der auf die Adresse unter **Richte einen Stripe-Webhook auf diese Adresse** zeigt, für die Ereignisse `issuing_authorization.request` und `issuing_authorization.created`. Füge sein **Webhook-Signaturgeheimnis** in Casama ein.
5. Gib die Angaben zum Karteninhaber ein: **Name auf Karten**, E-Mail, Adresse und Land.
6. Leg die Limits fest (siehe unten) und tippe dann auf **Speichern**.

Casama prüft den Schlüssel vor dem Speichern, speichert Schlüssel und Signaturgeheimnis verschlüsselt und legt den Karteninhaber in deinem Stripe-Konto an.

## Ausgabelimits

| Limit                                 | Standard | Was es begrenzt                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Workspace-Limit pro Monat (USD)**   | $500    | Freigegebene Beträge aller Bots in diesem Monat   |
| **Limit pro Bot und Monat (USD)**     | $200    | Freigegebene Beträge jedes Bots in diesem Monat      |

Limits zählen die Beträge ausgegebener und genutzter Karten im laufenden Kalendermonat. Eine Anfrage, die ein Limit überschreiten würde, wird abgelehnt, bevor überhaupt eine Karte existiert. Die Zeile **Zahlungen** zeigt, wie viel in diesem Monat ausgegeben wurde.

## So funktioniert eine Zahlung

1. Der Bot bittet darum, zu zahlen, mit Händler, Betrag, Währung und Grund.
2. Du bekommst eine Freigabekarte mit Betrag und Händler, etwa „für 89,50 $“. Gib sie frei oder lehne sie ab.
3. Wenn du freigibst, stellt Casama eine virtuelle Karte für genau diesen einen Kauf aus.
4. Der Bot füllt das Bestellformular aus. Er bekommt Platzhalter, keine Kartendaten, und Casama trägt die echte Nummer, das Ablaufdatum und den Sicherheitscode in die Seite ein.
5. Wenn der Händler die Karte belastet, bittet Stripe Casama in Echtzeit um Freigabe. Casama gibt nur die richtige Belastung frei und sperrt die Karte danach.

::: warning Zahlungen fragen immer
Jede Zahlung fragt dich zuerst, unabhängig von der Autonomiestufe des Bots, „Immer erlauben“-Freigaben oder Aktionsregeln. „Immer erlauben“ bei einer Zahlungsfreigabe zu wählen, hat keine Wirkung.
:::

## Kartenregeln

Jede Karte ist:

- **Einmalig nutzbar.** Nach der ersten freigegebenen Belastung wird die Karte gesperrt.
- **Auf den Betrag plus 5 % begrenzt**, um Steuern oder kleine Abweichungen abzudecken.
- **Auf eine Stunde begrenzt.** Ungenutzte Karten werden automatisch gesperrt.
- **An den Händler gebunden.** Eine Belastung wird nur freigegeben, wenn ein markantes Wort aus dem Namen des freigegebenen Händlers im Händlernamen der Belastung vorkommt, die Währung passt, der Betrag innerhalb der 5 % liegt und die Karte noch gültig ist.

Manche Käufe sind nie erlaubt, und keine Regel kann das lockern. Casama lehnt sie ab, bevor eine Karte existiert, anhand von Händler und Grund:

- Wertpapiere, Aktien und Broker
- Krypto
- Geschenkkarten und Prepaid-Karten
- Geldtransfers und Überweisungen
- Zahlungs-Apps, mit denen Privatpersonen bezahlt werden

Als zusätzliche Absicherung blockiert jede Karte außerdem diese Händlerkategorien: Wertpapiermakler, Zahlungsanweisungen, das Aufladen von Guthaben- und Geschenkkarten, Überweisungen, Finanzinstitute, Bargeldauszahlungen und Glücksspiel.

## Kartendaten privat halten

Der Bot hat immer nur mit Platzhaltern zu tun. Casama setzt die echten Werte nur ein:

- in Tools, die Secrets annehmen, etwa beim Ausfüllen eines Webformulars oder bei einer HTTP-Anfrage,
- für die Karte, die genau diesem Durchlauf ausgestellt wurde, solange sie gültig ist.

Eingesetzte Werte werden aus der Tool-Ausgabe entfernt, sodass Kartendaten nie das Modell, das Durchlaufprotokoll oder die Logs erreichen.

## Zahlungen prüfen

Der Bereich **Zahlungen** in den Workspace-Einstellungen listet die fünf neuesten Karten mit Betrag, Händler, Status und Grund auf. Mögliche Status sind ausgestellt, genutzt, abgelehnt, abgelaufen und storniert.

## Grenzen

- Zahlungen funktionieren nur mit deinem eigenen Stripe-Issuing-Konto. Von Casama ausgestellte Karten auf Casama Cloud werden nicht angeboten.
- Nur Inhaber können Zahlungen einrichten und die Limits ändern.
- Das Limit pro Bot gilt für jeden Bot. Es gibt noch keine Einstellung, um einem einzelnen Bot ein anderes Limit zu geben.
- Monatliche Limits werden in US-Dollar festgelegt und mit dem angefragten Betrag jeder Karte verglichen, ohne Währungsumrechnung.
- Die Stripe-Anbindung folgt der öffentlichen API-Dokumentation von Stripe und wurde gegen eine Simulation getestet, noch nicht gegen ein echtes Issuing-Konto.

## Verwandte Themen

- [Autonomie und Freigaben](/guide/autonomy)
- [Apps und Verbindungen](/guide/connections)
- [Nutzung und Budgets](/guide/usage)
- [Datenschutz und Daten](/guide/privacy)
