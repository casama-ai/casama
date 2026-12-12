# Wat naar ons gaat

Wat een zelf gehoste Casama naar ons stuurt. Je chats, bestanden en geheugen blijven op je server.

## Je server

Elke zelf gehoste server, ook die van de desktopapp, stuurt uit zichzelf één ding naar Casama: een **dagelijkse licentiecontrole**. Die bevat je licentiesleutel (waarin je Casama-account of je bedrijf staat), de instantie-ID van je server, de engineversie en twee getallen: hoeveel leden en hoeveel bots de server heeft. Nooit namen, chats, bestanden of geheugen. De controle gaat naar `api.casama.ai` (`CASAMA_LICENSE_SERVER`) en verlengt je sleutel. Je kunt hem niet uitzetten zolang de server een online sleutel gebruikt. Een offline zakelijke sleutel doet geen controle.

Mislukt een controle omdat je offline bent, dan verandert er niets totdat de sleutel verloopt. Trekt Casama een licentie in, dan zet de volgende controle de server in de status verlopen: je data blijft leesbaar en exporteerbaar, en nieuwe uitvoeringen van bots stoppen.

Al het andere van de server staat uit, tenzij je het aanzet:

- **Gebruiksping:** standaard uit. Met `TELEMETRY=on` stuurt de server één keer per week een willekeurige instantie-ID, de Casama-versie en het aantal bots en gebruikers dat in de afgelopen 7 dagen actief was.
- **Productanalyse en foutrapporten:** uit, tenzij je je eigen sleutels instelt. Ze gaan naar waar jij ze naartoe stuurt.
- **`DO_NOT_TRACK=1`** zet alles uit wat optioneel is.

Voor zakelijke servers staat een statussignaal gepland voor een latere release: versies, image-digests, migratiestatus en servicegezondheid, nooit chats, bestanden of geheugen. Het staat standaard aan, met één instelling om het uit te zetten.

## Dingen die je gebruikt

Deze nemen alleen contact op met Casama of met anderen vanwege wat ze doen:

| Functie | Wat je server verlaat | Uitzetten |
| --- | --- | --- |
| De galerij | Downloadt de openbare catalogus van `gallery.casama.ai` en gebruiksaantallen van `api.casama.ai`. Je installaties worden niet verstuurd | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | De naam en het adres van de server, en de controles | Uit totdat je het aanzet |
| Telefoonmeldingen | De apps uit de stores kunnen alleen meldingen krijgen via het pushrelay van Casama, dus een melding voor je telefoon loopt onderweg via Casama Cloud. Daar wordt niets opgeslagen: niet de apparaattokens, niet de tekst | Zet privémeldingen aan om ze zonder de woorden te versturen |
| [Modellen van Casama Cloud](#casama-cloud-models) | Prompts en antwoorden van de bots die je omschakelt, onderweg doorgegeven | Uit totdat een beheerder het aanzet |
| [Cloudcomputers en credits](/self-hosting/casama-link-cloud) | Computeropdrachten en modelaanroepen | Uit totdat je een sleutel toevoegt |
| [Verhuizen naar of van Casama Cloud](#when-you-move-to-casama-cloud) | De hele werkruimte, één keer | Alleen als je een verhuizing start |
| Modellen | Je gesprekken gaan naar de modelprovider die je hebt gekozen. Een lokaal model houdt ze op je eigen machine | Je keuze van model |
| Apps en zoeken op het web | Wat een bot verstuurt naar de services die je koppelt | Je koppelingen |

Inloggen met je Casama-account om een licentie te krijgen is een gewone login bij Casama Cloud, waarvoor ons [privacybeleid](https://casama.ai/privacy) geldt.

## Modellen van Casama Cloud

Uit totdat een serverbeheerder het aanzet onder **Instellingen → Modellen → Casama Cloud**. Dan geldt voor de bots en taken die het gebruiken:

- **Doorgegeven:** de berichten die een bot naar het model stuurt, en het antwoord, lopen via Casama Cloud naar de modelprovider. Casama slaat ze niet op.
- **Vastgelegd:** de naam van de server, het model, het aantal tokens en de kosten. Ze staan op de Cloud-rekening van de betalende werkruimte en op het Gebruik-scherm van je server. Aanroepen die voor een persoon worden gedaan, dragen een ondoorzichtige ID, zodat een dagelijkse limiet per persoon kan werken.
- **Ook verstuurd:** een dagelijkse controle van het abonnement, het resterende gebruik en de plekken, en het aantal leden van de server uit de licentiecontrole.
- **Blijft thuis:** bots, chats, geheugen, bestanden en computers. Taken die je eigen sleutels gebruiken, zoals live spraak, telefoongesprekken en video, gaan nooit naar Casama.

Leden van een zakelijke server of proefserver krijgen één keer te horen, de eerste keer dat een bot van hen via Casama Cloud antwoordt. Als je het uitzet, stopt dit allemaal meteen. Zie [Modellen van Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Als je naar Casama Cloud verhuist

Alleen als je een verhuizing start, stuurt de server de werkruimte één keer van server naar server naar Casama Cloud: bots, chats en uitvoeringen, geheugen, routines, bestanden, apps en hun data, plug-ins, instellingen en de thuismap van elke computer. Model- en chatappsleutels gaan alleen mee als **Mijn sleutels meenemen** is aangevinkt, en zijn dan zo versleuteld dat alleen Casama Cloud ze kan lezen. Casama Cloud bewaart de werkruimte daarna zoals elke andere werkruimte en factureert hem ook zo. Terugverhuizen naar je eigen server stuurt hem de andere kant op. Zie [Verhuizen naar Casama Cloud](/self-hosting/move-to-cloud).

## De officiële apps

De Casama-apps die met je server zijn verbonden, sturen alleen crashrapporten en één anoniem “de app is vandaag gebruikt”-signaal per dag. Geen schermen, geen events, geen account-ID. Zet je **Instellingen → Privacy → Gebruiksgegevens delen** uit, dan stoppen ze. Zie [Privacy en beveiliging](/guide/privacy).

## Gerelateerd

- [Licenties](/self-hosting/licenses)
- [Verhuizen naar Casama Cloud](/self-hosting/move-to-cloud)
- [Configuratie](/self-hosting/configuration#telemetry-and-observability)
- [Privacy en beveiliging](/guide/privacy)
