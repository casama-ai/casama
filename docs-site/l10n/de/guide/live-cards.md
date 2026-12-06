# Live-Karten: Wetter, Preise und mehr

Frag einen Bot nach dem Wetter, einem Preis, einem Wechselkurs oder der Uhrzeit irgendwo, und er antwortet mit einer **Karte mit echten Daten** und einem Satz, nicht mit einem Absatz, der aus Suchergebnissen zusammengestückelt ist. Jede Karte sagt, woher ihre Zahlen stammen und von wann, und hält sich auf dem neuesten Stand, während du sie ansiehst.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Was Bots als Karten zeigen

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Frag nach | Du bekommst |
|---|---|
| Das Wetter jetzt, heute, morgen, an einem Wochentag oder für die Woche | Eine Wetterkarte mit dem Himmel, wie er gerade ist, den kommenden Stunden, Regenwahrscheinlichkeit, Wind, UV und Sonnenuntergang; wechsle zwischen Jetzt, Heute, Morgen und 7 Tagen |
| Luftqualität, Sonnenaufgang und -untergang, Mond | Luftqualität mit ihrer Stufe und den Schadstoffen; eine Sonne-und-Mond-Karte mit der goldenen Stunde und der Mondphase |
| Wetterwarnungen (USA) | Die geltenden Warnungen, mit Verhaltenshinweisen |
| Eine Aktie, ein Index oder eine Kryptowährung (AAPL, PSEi, Bitcoin) | Eine Kurskarte mit einem Chart, über den du fahren kannst, Zeiträumen von 1 Tag bis 5 Jahren, der Tages- und Jahresspanne; mehrere auf einmal ergeben eine Watchlist |
| Marktbewegungen, der Markt heute | Größte Gewinner, Verlierer und meistgehandelte Werte; wichtige Indizes, Gold, Öl und Bitcoin |
| Geld umrechnen (USD in PHP) | Ein Umrechner, in den du tippen und den du umdrehen kannst, mit dem 30-Tage-Trend |
| Die Uhrzeit anderswo oder ein Meetingtermin über Zeitzonen hinweg | Eine Weltuhr, die weitertickt |
| Feiertage | Die nächsten, mit markierten langen Wochenenden |
| Erdbeben, Taifune und Stürme | Eine Karte und eine Liste, das Nächste zuerst |
| Ein Wort, eine Person, ein Ort oder eine Sache | Eine Wörterbuchkarte (mit Aussprache) oder eine Lexikon-Zusammenfassung |
| Ein Buch | Sein Cover, Autor, Jahr und seine Bewertung |
| Flugpreise zu festen Daten („günstigster Flug Manila nach Tokio 12.–19. März“) | Eine Tarifkarte mit echten Preisen, Airlines, Zeiten und Zwischenstopps; ein Streifen mit den Tagen rund um dein Datum; sortieren und filtern (am günstigsten, am schnellsten, Direktflug, Tageszeit, Airline, Gepäck inklusive); tippe auf einen Tarif, um jeden Flug und Umstieg zu sehen; **Buchen** öffnet die Buchungsseite |
| Der günstigste Tag zum Fliegen („wann ist es im März am günstigsten nach Tokio?“) | Ein Kalender des Monats mit dem günstigsten Preis für jeden Tag, markiert als niedrig, üblich oder hoch; tippe auf einen Tag für seine Tarife |
| Wohin es gehen soll („wohin kann ich im März von Manila aus für unter ₱8,000 fliegen?“, „günstigste Orte in Japan“) | Eine Karte und eine Liste der günstigsten Orte, ein Tarif pro Stadt; tippe auf einen Ort für seine Daten |
| Eine Option im Detail („erzähl mir mehr über die zweite“) | Jeder Flug, die Umstiege dazwischen, Gepäck und alles, was man sich zweimal ansehen sollte |
| Jetzt buchen oder warten („ist das ein guter Preis für Manila nach Tokio im März?“) | Eine Preistrend-Karte: der günstigste Tarif jetzt, die übliche Spanne von Google Flights für die Reise mit der Position des heutigen Preises darin und wie sich der Preis entwickelt hat. Sie zählt als eine Suche bei Google Flights |
| Deine Preisbeobachtungen („wie stehen meine Preisbeobachtungen?“) | Jede beobachtete Reise, jedes Hotel oder Produkt mit dem aktuellen Preis, seiner Entwicklung, dem Zielpreis und wann die Beobachtung endet |
| Unterkünfte („Hotels in Shinjuku vom 12. bis 15. März unter 8.000 ₱“) | Eine Unterkunftskarte mit echten Preisen von vielen Buchungsseiten: Foto, Sterne, Gästebewertung, Entfernung, die günstigste Seite und ihre Bedingungen; sortieren und filtern (am günstigsten, am besten bewertet, am nächsten, kostenlose Stornierung, Frühstück), eine Landkarte mit Preis-Pins und ein Vergleich von bis zu vier nebeneinander |
| Ein Hotel („wie viel kostet das Hotel Gracery vom 12. bis 15. März?“, „erzähl mir mehr über das zweite“) | Der Preis jeder Buchungsseite dafür mit ihren Bedingungen (kostenlose Stornierung, Frühstück, Zahlung im Hotel), Ausstattung und eine Karte. Fragst du nach Fotos, Bewertungen oder der Umgebung, kommt die Google-Seite dazu, was als eine Google-Suche zählt |
| Wann man reisen sollte („wann ist Tokio am günstigsten?“) | Hotelpreise nach Monat für 3, 4 und 5 Sterne, der günstigste Monat markiert. Eine Prognose, keine Live-Preise |
| Dinge zum Kaufen („kabellose Ohrhörer unter ₱2,000“) | Eine Produktkarte aus den Shops deines Landes: Bild, Preis, Rabatt, Bewertung und Shop; sortieren und nach Shop filtern; bis zu vier vergleichen |
| Wo es am günstigsten ist („wo ist das dritte am günstigsten?“) | Ein Produkt mit Preis, Versandkosten und Gesamtpreis in jedem Shop, das Günstigste zuerst, mit Beschreibung und dem, was Käufer sagen |
| Eine Unterkunft buchen oder etwas kaufen („buch das zweite“ oder **Für mich buchen** auf der Karte eines Hotels, **Für mich kaufen** auf der eines Produkts) | Bevor etwas bezahlt wird, eine Karte **Vor der Zahlung prüfen** mit dem, was es ist, dem Verkäufer, den Daten oder der Menge und dem Gesamtbetrag. Nichts wird bezahlt, bis du auf **Bestätigen** tippst; **Ändern** oder **Abbrechen** stoppt es. Der Bot erledigt die Buchung oder den Kauf dann in seinem Browser |
| Eine Buchung oder Bestellung, die er gemacht hat, oder eine Bestätigungs-E-Mail, die er gelesen hat | Eine Karte **Deine Buchung** (Website, Check-in und Check-out, die Bestätigungsnummer zum Kopieren, was bezahlt wurde) oder eine Bestellkarte mit Nummer und Status: bestellt, versandt, in Zustellung, zugestellt |
| Die Sendungsnummer eines Pakets | Wo es ist, von DHL oder einem Tracking-Dienst, sofern der Server sie hat; sonst Tasten **Auf … verfolgen** für die eigene Seite des Versanddienstes, die der Bot auch im Browser seines Computers öffnen und für dich lesen kann |
| Ergebnisse und Tabellen (NBA, EPL, LaLiga, F1 und mehr) | Die heutigen Spiele mit Live-Ergebnissen oder die Tabelle |
| Ein Link zu einem Rezept, Produkt, Film oder Event | Eine Karte aus den eigenen Daten der Seite: Die echten Zutaten eines Rezepts passen sich der gewählten Anzahl an Portionen an |

Bots erstellen auch Karten aus dem, was sie wissen oder gefunden haben: Rezepte, Vergleiche, Vor- und Nachteile, Schritte, Zeitleisten, Rechner für Kredite, Ersparnisse, Trinkgeld und Einheiten, Würfel und Zufallsauswahl, Übersetzungen, Kontakte, Quiz, Nährwertangaben und Countdowns. Auf diesen steht **Vom Bot geschrieben; kann Fehler enthalten**, außer sie nennen ihre Quelle.

Bitte um ein **Morgen-Briefing** oder eine **Reise auf einen Blick**, und mehrere Karten erscheinen zusammen in einem Raster. Dein tägliches Morgen-Briefing beginnt mit einem.

Nennst du eine bestimmte Website oder bittest den Bot, deinen eigenen Browser zu nutzen (zum Beispiel „über Google Flights“ oder „öffne es in meinem Browser“), nutzt der Bot, worum du gebeten hast, statt es durch eine Live-Karte zu ersetzen.

## Was du mit einer Karte machen kannst

- **Aktualisieren:** Karten auf dem Bildschirm aktualisieren sich von selbst (Wetter jede halbe Stunde, Preise jede Minute, solange die Märkte offen sind). Tippe auf die Aktualisieren-Taste für den neuesten Stand. Das nutzt weder den Bot noch deine Credits.
- **Andere Ansichten:** Tippe auf einer Wetterkarte auf Heute, Morgen oder 7 Tage oder bei einem Kurs auf 1D bis 5Y.
- **⋯-Menü:** Hefte die Karte an deine Widgets an (dort aktualisiert sie sich von selbst weiter), kopiere sie als Text, teile sie als Bild oder melde falsche Daten.

**Flugpreise** kommen zuerst von Kiwi.com und von Google Flights, wenn Kiwi nichts findet. Eine Kiwi-Suche ist kostenlos. Auf Casama Cloud kostet eine Google-Flights-Suche, die Preise findet, **0,05 $ an Credits** und erscheint in der Nutzung der Antwort; jedes Abo hat ein paar pro Tag (Kostenlos 3, Plus 20, Pro 50, Max 100). Die Preise werden vor dem Bezahlen noch einmal auf der Buchungswebsite geprüft, und Casama verkauft keine Tickets.

Das Navigieren in einer Flugkarte wartet nicht auf den Bot. Tippe im Streifen einer Flugpreiskarte auf einen anderen Tag, im Kalender auf einen Tag oder die Pfeile oder auf der Kartenansicht auf einen Ort, und die App fragt direkt beim Server nach. Das ist kostenlos und dauert etwa eine Sekunde. Dabei wird immer Kiwi.com genutzt, nie Google Flights. **Im Chat öffnen** im Panel bittet den Bot um diese Suche, sodass du eine Flugpreiskarte bekommst, die du beobachten kannst.

Ein Kalender gilt für einen einfachen Flug oder für eine Hin- und Rückreise mit fester Dauer („für 5 Nächte“): Der Preis jedes Tages gilt für den Abflug an diesem Tag. Die Preise eines Kalenders werden bis zu 6 Stunden gespeichert; die Preise des gewählten Tages sind aktuell.

Erkunden funktioniert für „überall“ (du kannst nur Ausland oder nur Inland angeben und ein Budget nennen) oder für ein einzelnes Land. Regionen wie „Europa“ werden nicht unterstützt.

Ein Flugpreis kann Warnungen tragen: **Getrennte Tickets** (verschiedene Airlines auf einer Strecke eines Kiwi.com-Preises, sodass ein verpasster Anschluss eventuell nicht abgedeckt ist; bitte um „keine getrennten Tickets“, um diese auszuschließen), ein Umstieg über Nacht, ein Flughafenwechsel und ein Umstieg unter einer Stunde oder über 8 Stunden.

Wenn du nach Flügen fragst, ohne zu sagen wohin oder wann, zeigt der Bot ein kurzes Formular: Orte mit Flughafensuche (oder **Überall**), Daten oder einen **Ganzen Monat**, Reisende und Klasse. **Suche bearbeiten** auf jeder Flugkarte öffnet dasselbe Formular, schon ausgefüllt. Du kannst auch nach einem Budget fragen, nach nur bestimmten oder ohne bestimmte Airlines, einer Abflugtageszeit, einem eingerechneten Aufgabegepäck oder einer maximalen Reisedauer.

Wenn Google Flights geantwortet hat, zeigt die Flugpreiskarte auch den Preisverlauf der Strecke von Google als kleines Diagramm.

**Sendungen** werden bei DHL-Nummern über den eigenen Dienst von DHL nachverfolgt, und das ist kostenlos. Für andere Versanddienstleister fragt Casama Cloud einen Tracking-Dienst: Eine Abfrage, die die Sendung findet, kostet **0,02 $ an Credits**, eine ohne Treffer ist kostenlos, und eine erneute Abfrage innerhalb einer Stunde oder das Aktualisieren der Karte kostet nichts. Jedes Abo hat ein paar bezahlte Abfragen pro Tag (Kostenlos 3, Plus 15, Pro 40, Max 80). Wenn das nicht verfügbar ist, verlinkt die Karte die Tracking-Seite des Versanddienstleisters.

**Einen Preis beobachten:** Tippe auf einer Flugpreiskarte, auf der Karte eines Hotels oder eines Produkts auf **Preis beobachten**, oder bitte den Bot, ihn zu beobachten. Du kannst einen Zielpreis festlegen oder das Feld leer lassen, um bei jedem großen Preisrückgang (10 % oder mehr) benachrichtigt zu werden. Casama prüft die Reise alle paar Stunden kostenlos und schickt dir eine Benachrichtigung, wenn der Preis sinkt, höchstens einmal am Tag. Eine Beobachtung endet nach dem Abflugdatum oder nach 60 Tagen; beende sie früher auf der Karte oder unter **Einstellungen > Karten**. Hotels und Produkte werden zweimal täglich geprüft. Ein Produkt wird über Shopify oder auf der eigenen Seite seines Shops beobachtet; wenn diese Seite nicht gelesen werden kann, sagt die Karte, dass es nicht beobachtet werden kann. Ein Workspace kann 10 Preise gleichzeitig beobachten. Die Beobachtungszeile der Karte und die Beobachtungskarte zeigen, wie sich der Preis seit Beginn der Beobachtung verändert hat. Jede Person sieht nur ihre eigenen Beobachtungen, auch in einem geteilten Chat.

Manche Buchungslinks können Affiliate-Links sein. Dann sagt die Karte, dass Casama eine Provision erhalten kann; der Preis, den du zahlst, bleibt gleich.

Börsenkurse sind um etwa 15 Minuten verzögert, und die Karten sagen das auch. Nichts auf einer Karte ist eine Finanzberatung, und keine Karte kauft oder verkauft etwas.

## Heimatstadt und Einheiten

Öffne **Einstellungen > Karten**:

- **Heimatstadt** wird genutzt, wenn du fragst, ohne einen Ort zu nennen („regnet es später?“). Gespeichert wird nur eine Stadt, nie deine Adresse. Ohne Heimatstadt nehmen Bots die wichtigste Stadt deiner Zeitzone.
- **Einheiten** für Temperatur, Wind, Regen und Entfernung. Bis du sie auswählst, richten sie sich nach deiner Zeitzone.
- **Rot bedeutet steigend** zeigt steigende Preise in Rot, wie an den Börsen in China, Japan und Korea.
- **Datenquellen** listet die Dienste hinter den Karten auf, mit ihren Quellenangaben.

## Datenschutz

Wenn eine Karte erstellt oder aktualisiert wird, bekommt der Datendienst nur das, was nachgeschlagen wird: einen auf etwa einen Kilometer gerundeten Ort, ein Tickersymbol, eine Währung, ein Wort, eine Reise (Orte, Daten, Anzahl der Reisenden), einen Aufenthalt (Ort, Daten, Gäste) oder das, wonach du suchst, und dein Land. Er bekommt nie deinen Namen, dein Konto oder deinen Chat. Siehe [Datenschutz und Sicherheit](/guide/privacy).

## Selbst hosten

Live-Karten funktionieren ohne Schlüssel: Wetter, Kurse, Krypto, Erdbeben, Stürme, Feiertage und Nachschlagewissen kommen von kostenlosen öffentlichen Diensten. Server, die Personen etwas berechnen, brauchen für einige davon eigene Schlüssel, weil manche kostenlosen Dienste nur für nicht kommerzielle Nutzung gedacht sind. Siehe `LIVE_*` in `.env.example`.

Flugpreise funktionieren ohne Schlüssel über den MCP-Server von Kiwi.com. Um Google Flights hinzuzufügen, setze `LIVE_SERPAPI_KEY` (einen SerpApi-Schlüssel) und halte `LIVE_SERPAPI_MONTHLY_CAP` unter deinem SerpApi-Kontingent; `LIVE_FARES=off` schaltet Flugpreise ab. Preisbeobachtungen brauchen nichts weiter; sie nutzen nur Kiwi.com. Um an Buchungen zu verdienen, setze `LIVE_FARES_AFFILIATE_URL` auf den Link deines Affiliate-Netzwerks, mit `{url}` an der Stelle der Buchungsseite (`LIVE_FARES_AFFILIATE_HOSTS` listet die Buchungswebsites, für die er gilt, Standard `kiwi.com`). Für eine Schaltfläche **Bei Aviasales vergleichen** unter jeder Flugpreiskarte setze `LIVE_FARES_COMPARE_URL` auf deinen Affiliate-Link, mit `{url}` an der Stelle der Aviasales-Suchseite, zum Beispiel einen Travelpayouts-Link `https://tp.media/r?marker=…&trs=…&p=4114&u={url}`.

Hotelpreise funktionieren ohne Schlüssel über den MCP-Server von trivago, Produktpreise über den Katalog von Shopify. Mit gesetztem `LIVE_SERPAPI_KEY` antwortet Google Hotels, wenn trivago nicht kann, und Google Shopping beantwortet Produktsuchen zuerst (es ist die einzige Quelle mit allen Shops eines Landes); jede Google-Suche zählt auf `LIVE_SERPAPI_MONTHLY_CAP` und kostet den Workspace auf abrechnenden Servern Credits wie eine Google-Flights-Suche. `LIVE_STAYS=off` und `LIVE_PRODUCTS=off` schalten sie ab; `LIVE_STAYS_ORDER` und `LIVE_PRODUCTS_ORDER` legen die Reihenfolge fest (`trivago`, `google`, `shopify`). Shopify will wissen, wer anfragt: `LIVE_SHOPIFY_PROFILE_URL` nennt eine öffentliche Datei, die das angibt (standardmäßig die von Casama). Preisbeobachtungen für Hotels und Produkte nutzen nur die kostenlosen Quellen. Um an Links zu verdienen, setze `LIVE_STAYS_COMPARE_URL` (einen Link **Bei Booking.com vergleichen**, ein Affiliate-Link mit `{url}`) oder `LIVE_PRODUCTS_AFFILIATE` (Shop-Links nach Host, als JSON); Karten mit einem solchen Link weisen darauf hin.

Der Kalender, die Ortskarte, der Tagesstreifen und das Tippen darauf brauchen Kiwi.com (den Standard). Ein Server mit `LIVE_FARES_ORDER=serpapi` behält nur die Flugpreiskarte und ihre Details. Es gibt nichts Neues einzurichten.

Die Sendungsverfolgung funktioniert ohne Schlüssel: Die Karte verlinkt die Tracking-Seite des Versanddienstleisters. Für einen Live-Status setze `LIVE_DHL_KEY` (die kostenlose Shipment Tracking API von DHL auf developer.dhl.com, 250 Aufrufe pro Tag, für DHL-Nummern), `LIVE_SHIP24_KEY` (Ship24, alle Versanddienstleister; das kostenlose Kontingent umfasst 100 Aufrufe im Monat, halte `LIVE_SHIP24_MONTHLY_CAP` also darunter) oder `LIVE_17TRACK_KEY` (17TRACK, kostenpflichtig, alle Versanddienstleister). Bots können für die private Nutzung auch den kostenlosen Tracking-MCP-Server von AfterShip anbieten.
