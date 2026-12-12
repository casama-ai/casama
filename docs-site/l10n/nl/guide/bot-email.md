# Het e-mailadres van een bot

Elke bot kan een eigen e-mailadres hebben, zoals `ada@example.com`. Geef hem er een en mensen kunnen hem mailen; hij leest de mail en antwoordt in dezelfde thread, met bestanden. Stuur hem alles door: rekeningen, boekingen, nieuwsbrieven. Elke thread verschijnt ook als chat in de Casama-app.

Dit is een dienst van Casama Cloud. Er is niets in te stellen: geen account, geen DNS, geen webhook. (Zelf gehoste servers houden de [chatapp voor je eigen e-mail](/guide/chat-apps), waarbij het adres op je eigen domein staat.)

<ReelEmbed id="b8" />

## Een adres claimen

Open de bot, ga dan naar **Botprofiel** → **E-mailadres** en kies een naam. Of vraag de bot gewoon om zelf een adres te regelen: hij stelt een naam voor en jij keurt het volledige adres goed voordat er iets wordt geclaimd.

Een paar regels:

- Eén adres per bot. Een werkruimte heeft er zoveel als haar abonnement toestaat.
- Namen worden vergeven op volgorde van aanvraag, binnen heel Casama Cloud.
- **Een naam kan later niet worden gewijzigd**, en een vrijgegeven naam wordt nooit opnieuw uitgegeven. Kies dus zorgvuldig.
- Het adres is voor de bot: er is geen login voor, en je kunt het niet als je eigen mailbox gebruiken.

Direct na het claimen stuurt de bot je een welkomstmail vanaf zijn nieuwe adres. Antwoord erop, of stuur hem iets door, en zie de thread als chat verschijnen. E-mailthreads krijgen per uitvoering één compleet antwoord (met eventuele bestanden als bijlage) in plaats van tussentijdse updates; als een klus langer dan een minuut duurt, stuurt de bot één korte “ben ermee bezig”-mail terwijl hij werkt.

## Wie antwoord krijgt

Een bot beantwoordt alleen mail van jou en de mensen op zijn lijst met **Toegestane afzenders**. Mail van anderen wordt bewaard en getoond, maar start niets: geen uitvoering, geen antwoord. Voeg mensen toe onder **Botprofiel** → **E-mailadres** → **Toegestane afzenders**, of tik op **Toestaan** bij hun mail in de Activiteit van de chatapp.

Afzenders worden gecontroleerd, niet op hun woord vertrouwd. Een mail telt alleen als mail van de afzender als het domein van de afzender dat bevestigt; een mail die een toegestaan adres claimt zonder bevestiging wordt als een vreemde behandeld. Als je doorstuurt vanaf een tweede adres (bijvoorbeeld een werkadres), voeg dat adres dan ook toe, anders blijft de bot stil.

Automatische mail — bounces, afwezigheidsberichten, mailinglijsten — wordt nooit beantwoord.

## Als de werkruimte rust

Een werkruimte die 30 dagen door niemand is gebruikt, gaat rusten. Mail van jou en van je toegestane afzenders telt als gebruik van de werkruimte, dus ze wordt wakker en de bot antwoordt. Mail van vreemden telt niet mee: zolang de werkruimte rust, wordt die bewaard maar start niets. Zie [Inactieve accounts](/guide/privacy#inactive-accounts).

## Pauzeren, verplaatsen en vrijgeven

- **Pauzeren** laat de bot stoppen met antwoorden en versturen; mail wordt nog wel ontvangen en bewaard.
- **Verplaatsen** geeft het adres en de bijbehorende mail aan een andere bot in de werkruimte.
- **Vrijgeven** stopt het ontvangen voorgoed. De mail wordt na 30 dagen verwijderd en de naam wordt nooit opnieuw uitgegeven. Vrijgeven kan altijd; een werkruimte kan per jaar maximaal de adreslimiet van haar abonnement plus 3 adressen claimen.

Een bot verwijderen laat zijn adres op dezelfde manier vervallen.

## Routines op mail

<ReelEmbed id="b8b" />

Een routine met een **Berichten**-trigger kan het adres in de gaten houden: bonnetjes opslaan die naar `ada+receipts@example.com` worden gemaild, of je één overzicht sturen van de nieuwsbrieven van de week. Het deel `+tag` is slechts een label: iedereen kan elke tag gebruiken. Routines horen alleen bevestigde afzenders, tenzij je ze iedereen laat horen.

## Schrijven naar nieuwe mensen

Vraag de bot iemand nieuws te mailen en hij toont je eerst de hele mail: elke ontvanger, het onderwerp en de tekst. Je keurt één keer per mail goed, op elk autonomieniveau. Hun antwoorden komen terug in dezelfde chat. Een eerste mail aan iemand nieuws eindigt met één regel die zegt wat het is.

Voor mail aan nieuwe mensen gelden daglimieten (zie [Limieten](/guide/limits)), en met het Gratis-abonnement kun je er geen versturen. Mail die bounct of te vaak wordt gemeld, pauzeert het adres vanzelf; de eigenaar van de instantie kan de pauze opheffen vanuit Admin. Iemand die “stop” of “uitschrijven” antwoordt, krijgt geen mail meer van dat adres.

## Aanmelden bij diensten

<ReelEmbed id="b8c" />

Een bot kan zich met zijn eigen adres aanmelden voor dingen en de verificatiecode zelf lezen: vraag het hem, keur de aanmelding goed en hij laat het weten als de code binnenkomt. Gebruik het adres van een bot nooit als herstel-adres voor een bank, een domeinregistrar of een beheerdersaccount.

## Opslag en mail verwijderen

Het scherm Mail toont hoe vol de mailbox is, zoals **312 MB van 500 MB**. Een mail telt mee met zijn origineel en zijn bijlagen. Dertig dagen nadat een mail is binnengekomen, wordt het originele exemplaar verwijderd; de tekst en bijlagen blijven staan en de ruimte komt terug.

Om ruimte te maken, verwijder je zelf mail:

- **Eén mail:** open hem en tik op **Verwijderen**.
- **Meerdere, of hele threads:** **⋯ → Selecteren**, kies ze (of houd een thread ingedrukt) en tik dan op **Verwijderen**.
- **Oude mail:** **⋯ → Oudere mail verwijderen**, en kies dan ouder dan 30 dagen, 6 maanden of een jaar.

Verwijderde mail is voorgoed weg. Bestanden die de bot al in een chat heeft gezet, blijven in die chat. Bots kunnen geen mail verwijderen. Verwijderen zet de daglimiet voor versturen niet terug.

Je krijgt een bericht als de mailbox voor 90% vol is. Als hij vol is, wordt nieuwe mail geweigerd totdat je wat verwijdert of upgradet.

## Beperkingen

| | Gratis | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Adressen per werkruimte | 1 | 2 | 5 | 15 |
| Mails per dag | 20 | 50 | 150 | 300 |
| Mails aan nieuwe mensen per dag | geen | 10 | 30 | 100 |
| Mailbox per adres | 100 MB | 500 MB | 1 GB | 2 GB |

Zie [Limieten](/guide/limits) voor de rest. Door mail gestarte uitvoeringen gebruiken de credits van de eigenaar zoals elke uitvoering; versturen zelf kost niets. Casama Cloud begrenst ook hoeveel mail alle werkruimtes samen per dag versturen; als die grens is bereikt, mislukt een verzending met “Mail is op dit moment druk” en werkt het enkele uren later weer.
