# Privacy en beveiliging

Je chats, herinneringen en bestanden zijn van jou. Deze pagina laat zien hoe je je gegevens exporteert, je account verwijdert, bepaalt hoelang de uitvoeringsgeschiedenis wordt bewaard, de inhoud van een werkruimte versleutelt en je login beschermt. Ook leggen we uit wat Casama nooit naar een model of ergens anders naartoe stuurt.

<ReelEmbed id="g7" />

## Live-kaarten

Weer-, prijs-, koers- en andere live-kaarten vragen openbare gegevensdiensten alleen om wat wordt opgezocht (een plek afgerond op ongeveer een kilometer, een ticker, een valuta, een woord; bij vliegtarieven de plekken, data en het aantal reizigers; bij een pakket het trackingnummer), nooit je naam, account of chat. Een gevolgde prijs bewaart de reis en de laatste prijs op de server van Casama tot hij eindigt, en bij de controles wordt alleen de reis meegestuurd. Als een tarievenkaart zegt dat de links affiliatelinks zijn, opent **Boeken** eerst de link van het affiliatenetwerk, zodat dat netwerk de tik ziet voordat de boekingssite opent. **Vergelijken op Aviasales** werkt op dezelfde manier: het opent de link van het affiliatenetwerk met de reis (plekken, data, reizigers en klasse) en dan Aviasales. Je thuisstad voor kaarten (**Instellingen > Kaarten**) is een stad, geen adres. Zie [Live-kaarten](/guide/live-cards).

## Melden of blokkeren

Als het antwoord van een bot schadelijk is, houd je het ingedrukt (of klik je met de rechtermuisknop op een computer) en kies je **Antwoord melden**. Je kunt ook een bot melden die met je team is gedeeld, via zijn profiel, een galerij-item via zijn pagina en een persoon via **Instellingen > Mensen**. Meldingen gaan naar de mensen die de server beheren, die elke melding beoordelen en inhoud kunnen verwijderen of een werkruimte kunnen opschorten.

Tik op een persoon in **Instellingen > Mensen** om diegene te **blokkeren**. Geblokkeerde mensen kunnen je niet uitnodigen voor een werkruimte, en iemand melden blokkeert die persoon ook. Bekijk en maak blokkades ongedaan via **Instellingen > Privacy > Geblokkeerde mensen**.

## Je gegevens exporteren

1. Open **Instellingen** en tik onder **Inloggen en beveiliging** op **Privacy**.
2. Tik onder **Je gegevens** op **Mijn gegevens exporteren**.
3. Sla het zipbestand op of deel het. De app toont **Export klaar** met de grootte.

Vanuit de CLI:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

De export wordt gemaakt met je eigen rechten, dus hij bevat precies wat je kunt zien. Hij bevat `account.json`, `workspaces.json` en een map per werkruimte met JSON-bestanden voor bots, gesprekken, berichten, bijlagen, uitvoeringen en hun gebeurtenissen, goedkeuringen, herinneringen, skills, routines, tickets, computers, herstelpunten, koppelingen, gebruik, factureringsgegevens, leden en het auditlogboek.

Hij bevat nooit geheime waarden, modelsleutels, tokenhashes, push-tokens van apparaten, geheugenvectoren of spraakaudio. Geheimen en sleutels staan er alleen met naam in.

De export bevat niet wat bots in de [Bibliotheek](/guide/library) hebben gemaakt, zoals pagina’s, afbeeldingen en bewaarde bestanden. Open of download die vanuit de Bibliotheek. Om één chat te bewaren, exporteer je hem apart als Markdown of JSON (`GET /v1/conversations/{id}/export`).

## Je account verwijderen

1. Open **Instellingen → Privacy**.
2. Tik onder **Gevarenzone** op **Mijn account verwijderen**.
3. Typ je e-mailadres ter bevestiging.

Je wordt overal tegelijk uitgelogd, je apparaten ontvangen geen pushmeldingen meer en de app toont de datum waarop je gegevens worden gewist. Vanuit de CLI:

```sh
casama account delete --confirm ana@example.com
```

### Wat er wordt verwijderd

| Wat | Wanneer |
| --- | --- |
| Je sessies, pushapparaten en gedeelde apparaatgegevens | Meteen |
| Verlengingen van abonnementen die je via het web betaalt | Meteen (zie [Betaalde abonnementen](#paid-plans)) |
| Werkruimtes waarvan jij de enige eigenaar bent, met hun bots, chats en computers (inclusief computersnapshots) | Na de bedenktijd |
| Je account | Na de bedenktijd |
| Je lidmaatschap van werkruimtes die een andere eigenaar hebben | Na de bedenktijd; de werkruimte en de gegevens ervan blijven bestaan |

De bedenktijd wordt door de server ingesteld met `ACCOUNT_DELETION_GRACE_DAYS` (0 tot 30 dagen, standaard 7). Het bevestigingsscherm toont de exacte datum.

::: warning
Een werkruimte waarvan jij de enige eigenaar bent, wordt samen met je account verwijderd, ook als andere mensen hem gebruiken. Er is nog geen scherm om iemand anders eigenaar te maken, dus vraag eerst om hulp als de werkruimte moet blijven.
:::

### Betaalde abonnementen

- **Abonnementen die je via het web hebt gekocht, worden voor je opgezegd.** Dit geldt voor de werkruimtes waarvan alleen jij eigenaar bent en elk ander abonnement dat op je e-mailadres wordt gefactureerd. Het abonnement wordt niet verlengd en een gratis proefperiode wordt geen betaling. Betalingen die al zijn gedaan, worden niet terugbetaald. Een betaling die nog mislukt of in de wacht staat, wordt meteen geannuleerd.
- **Abonnementen die je in de App Store of Google Play hebt gekocht, blijven doorlopen tot je ze daar opzegt.** Alleen jij kunt ze opzeggen. Bij het verwijderen van je account zie je welke nog worden verlengd, met een link, en de bevestigingsmail herhaalt dat: [Abonnementen in de App Store](https://apps.apple.com/account/subscriptions) of [Abonnementen in Google Play](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Deze lijst betreft de werkruimtes waarvan alleen jij eigenaar bent, dus als je een abonnement voor een gedeelde werkruimte hebt gekocht, controleer dan ook je store.

Je krijgt een e-mail die de verwijdering bevestigt, met de datum waarop je gegevens worden gewist.

## Afbeeldingen

Profielfoto’s en afbeeldingen van bots worden op je apparaat bijgesneden. De server verwijdert hun metagegevens (de camera, de plek waar een foto is gemaakt) voordat hij ze opslaat, en serveert ze alleen via een adres dat bij elke nieuwe afbeelding verandert en alleen wordt gegeven aan mensen die het profiel of de bot kunnen zien. Een bot bewaart zijn laatste vijf afbeeldingen en de niet-bijgesneden versies van zijn nieuwste twee (voor **Opnieuw bijsnijden**); ze worden samen met de bot verwijderd. Zie [Geef je bot een afbeelding](/guide/bots#give-your-bot-a-picture).

## Inactieve accounts

Een werkruimte die 30 dagen door niemand is gebruikt, gaat rusten: de routines, melders, geplande synchronisaties en door e-mail gestarte uitvoeringen pauzeren, en er wordt niets verwijderd. Hij wordt wakker als een lid Casama opent, iemand de bot een bericht stuurt in een gekoppelde chatapp of de API-sleutel van de werkruimte wordt gebruikt. Routines gaan door vanaf hun volgende tijdstip, zonder uitvoeringen in te halen. E-mail naar het adres van een bot telt als gebruik als hij komt van de toegestane afzenders van de bot en het domein van de afzender het bevestigt, dezelfde controle die bepaalt of de bot antwoordt. E-mail van het adres van je eigen account telt als jij die Casama gebruikt. E-mail van onbekenden of onbevestigde e-mail telt nooit; zolang een werkruimte rust, wordt hij bewaard maar start hij niets.

Twee latere stappen verwijderen gegevens. Na 6 maanden zonder gebruik worden de opgeslagen bestanden van de computers van de werkruimte verwijderd (de computer zelf blijft en begint opnieuw). Na 12 maanden waarin de persoon Casama niet heeft gebruikt (24 maanden als die ooit heeft betaald), wordt het account verwijderd via de gewone accountverwijdering, gevolgd door een bedenktijd van 7 dagen waarin inloggen het annuleert.

Op een zelf gehoste server staat alles standaard **Uit**. De eigenaar van de instantie zet elke stap op **Uit**, **Melden** of **Aan** in **Beheer → Overzicht → Inactieve accounts**. **Melden** telt alleen wat er zou gebeuren, en de kaart toont de aantallen. **Beheer → Gebruikers** toont de status van elk account en heeft een schakelaar **Houden**. Een stap die op **Aan** staat, gaat pas 14 dagen nadat de eigenaar op **Iedereen mailen over de regel** drukt aan het werk. De taak draait dagelijks om 04:05 UTC.

Betaalde werkruimtes, actieve toekenningen van het Gratis-abonnement, niet-verlopen gekochte credits, accounts met een domein dat via Casama is gekocht, beheerders van de instantie, accounts die zijn gemarkeerd met **Houden**, auteurs van galerij-items en werkruimtes met een openstaande inhoudsmelding worden nooit aangeraakt.

## Bewaartijd van de uitvoeringsgeschiedenis

Elke uitvoering bewaart een tijdlijn van gebeurtenissen: aanroepen van tools, uitvoer en fouten. Eigenaren en beheerders van de werkruimte kiezen hoelang die bewaard blijft.

1. Open **Instellingen → Privacy**.
2. Stel onder **Werkruimte** **Uitvoeringsgeschiedenis bewaren** in: 30, 90, 180, 365 of 730 dagen.

De standaard is 180 dagen. Oudere uitvoeringsgebeurtenissen worden elke dag automatisch verwijderd. Via de API kun je elke waarde van 7 tot 3650 dagen instellen (`run_event_retention_days`).

E-mail naar het [e-mailadres](/guide/bot-email) van een bot wordt opgeslagen zoals chatinhoud: op dezelfde manier verzegeld, samen met de werkruimte verwijderd en nooit gebruikt voor analyses. E-mail van onbekenden verloopt na 30 dagen. Een adres vrijgeven verwijdert de e-mail ervan na 30 dagen, en het verwijderen van de bot, werkruimte of het account verwijdert die samen met de rest van de gegevens.

## De inhoud van een werkruimte versleutelen

Eigenaren van de werkruimte kunnen inhoud versleutelen voordat die in de database wordt opgeslagen, met een sleutel die bij de werkruimte hoort.

1. Open **Instellingen → Werkruimte-instellingen**.
2. Tik onder **Inhoud versleutelen** op **Aanzetten** en bevestig.

De status toont **Aanzetten: wat al is opgeslagen wordt versleuteld** terwijl bestaande inhoud op de achtergrond wordt versleuteld, en dan **Aan, met de sleutel van de server** of **Aan, met AWS KMS**. Uitzetten ontsleutelt alles op dezelfde manier en verwijdert daarna de sleutel zodra niets hem meer gebruikt.

Wat er wordt versleuteld: berichten, details van uitvoeringsgebeurtenissen, herinneringen, samenvattingen van gesprekken, tickets en hun opmerkingen, pagina’s (met hun versies) en kennistekst.

Wat er verandert als het aan staat:

- Zoeken op exacte woorden vindt geen tekst meer in versleutelde inhoud. Titels en namen worden nog gevonden, en zoeken in geheugen en kennis werkt nog steeds op betekenis.
- Als de werkruimte wordt verwijderd, wordt de sleutel vernietigd en kan de inhoud niet worden hersteld.
- Je hoeft zelf geen sleutel te bewaren of te kopiëren. Casama maakt de sleutel van de werkruimte en verpakt hem met de sleutel van de server.

Om te roteren, tik je op **Sleutel roteren**. Dit verpakt de werkruimtesleutel opnieuw met de huidige sleutel van de server; de inhoud blijft leesbaar en er wordt niets opnieuw versleuteld.

Denk je dat een kopie van de database is uitgelekt? Dan is roteren niet genoeg: wie de kopie en de oude serversleutel heeft, kan hem nog steeds openen. Een eigenaar kan in dat geval de sleutel van de werkruimte vervangen via de API (`POST /v1/orgs/{id}/encryption/replace-key`). Nieuwe inhoud gebruikt meteen de nieuwe sleutel en bestaande inhoud gaat op de achtergrond over; ondertussen blijft alles leesbaar. Dit vervangt ook de Over jou-sleutels van de leden van de werkruimte. Op een zelf gehoste server kan de eigenaar van de instantie alle sleutels op de server in één keer vervangen. Hiervoor is in de app nog geen knop.

::: tip Zelf hosten
Voor versleuteling heb je op de server `CONTENT_ENCRYPTION_KEY` (32 bytes, base64) of een AWS KMS-sleutel nodig. `install.sh` maakt de sleutel aan bij nieuwe installaties en vult hem bij oudere in de volgende keer dat het script draait. Zonder sleutel staat bij de instelling **Niet beschikbaar: deze server heeft geen versleutelingssleutel ingesteld**. Zie [Configuratie](/self-hosting/configuration).
:::

## Inloggen in twee stappen

Bij inloggen in twee stappen vraagt Casama elke keer dat je inlogt om een 6-cijferige code uit een authenticator-app.

1. Open **Instellingen → Inloggen in twee stappen**.
2. Tik op **Authenticator-app instellen**.
3. Scan de QR-code met een authenticator-app (zoals 1Password, Google Authenticator of Authy), of typ de **Instelsleutel** in.
4. Vul de **6-cijferige code** in en tik op **Verifiëren**.

Je kunt meer dan één authenticator toevoegen met **Nog een authenticator toevoegen** en elke authenticator hernoemen of verwijderen. Als je je enige authenticator verwijdert, wordt inloggen in twee stappen uitgezet.

Nadat je je wachtwoord hebt ingevoerd, vraagt de app eerst **Voer je code in**. De CLI vraagt ook om de code, of haalt hem uit `casama login --code` of de omgevingsvariabele `CASAMA_2FA_CODE`.

Werkruimtes kunnen inloggen in twee stappen verplicht stellen voor eigenaren en beheerders. Zie [Werkruimtes en teams](/guide/workspaces#require-two-step-sign-in-for-admins).

## Passkeys

Met een passkey log je in met Face ID, een vingerafdruk of je schermvergrendeling, zonder wachtwoord of e-mail.

1. Open **Instellingen** en tik onder **Inloggen en beveiliging** op **Passkeys**.
2. Tik op **Een passkey toevoegen** en volg de aanwijzingen van je apparaat.

Elke telefoon, computer of wachtwoordmanager bewaart een eigen passkey. Voeg er meer toe met **Nog een passkey toevoegen** en hernoem of verwijder elke passkey.

## Appslot

Het appslot vraagt je Casama te ontgrendelen wanneer de app opent en na een tijd weg te zijn geweest, zodat iemand die je ontgrendelde telefoon vasthoudt of achter je computer zit, je chats niet kan lezen.

1. Open **Instellingen** en tik onder **Inloggen en beveiliging** op **Appslot**.
2. Zet **Casama vergrendelen** aan en doorsta de controle één keer.

Wat het ontgrendelt, hangt af van het apparaat:

| Apparaat | Ontgrendelt met |
| --- | --- |
| iPhone en iPad | Face ID, Touch ID of je toegangscode |
| Android (9 en later) | Je vingerafdruk, gezicht of schermvergrendeling |
| Mac | Touch ID of het wachtwoord van je Mac |
| Windows | Windows Hello |
| Linux, Android 8 en apparaten zonder schermvergrendeling | Een 6-cijferige pincode die je zelf kiest |
| Web | Een van je [passkeys](#passkeys) (Casama biedt aan er een toe te voegen) |

Met **Vergrendelen na** stel je in hoelang Casama weg mag zijn voordat het opnieuw vraagt: **Meteen**, 1, 5 of 15 minuten, of 1 uur. Weg betekent op de achtergrond of geminimaliseerd, en op een computer ook achter andere apps of terwijl de computer slaapt of het scherm is vergrendeld.

Zolang het slot aan staat:

- De appkiezer toont een neutrale afdekking in plaats van je chats. Op Android 13 en later doet het overzicht van recente apps dat ook. Op Android kun je ook **Schermafbeeldingen blokkeren** aanzetten, waardoor Casama niet in schermafbeeldingen, schermopnames en schermdelen komt.
- Je login wordt bewaard in de sleutelhanger van het apparaat in plaats van in het instellingenbestand van de app.
- Links, deelacties en tikken op meldingen openen nog steeds hun pagina, die verschijnt zodra je ontgrendelt. Gesprekken gaan nog steeds over en het toegangsscherm laat zien wanneer er een wacht.
- De notch van de Mac, de menubalk en het systeemvak van Windows en Linux versturen niets en beantwoorden geen verzoeken. **Toestaan**, **Weigeren** en een bot iets vragen openen Casama in plaats daarvan. **Stoppen** werkt nog steeds.
- Toestaan en Weigeren op het toegangsscherm van een telefoon en in meldingen vragen nog steeds om Face ID, je toegangscode of de schermvergrendeling, zoals eerder.
- [Widgets](./widgets) tonen alleen aantallen, botnamen en tijden, en hun knoppen openen Casama, tenzij je **Details tonen in widgets** aanzet bij Instellingen → Widgets. Een **Canvas**-widget toont alleen de naam en de bot van elk canvas.
- Je [horloge](./apple-watch) toont alleen aantallen en botnamen, niet wat bots hebben geschreven, totdat je **Details tonen op de horloge** aanzet bij Instellingen → Horloge. Een horloge heeft een eigen sleutel waarmee verzoeken met laag en gemiddeld risico kunnen worden beantwoord, en niets daarboven; verwijder hem bij Instellingen → Horloge.

Als ontgrendelen niet kan (je hebt de toegangscode van het apparaat verwijderd of vijf keer de verkeerde pincode ingetypt), tik je op het toegangsscherm op **Uitloggen** en log je opnieuw in. Uitloggen vanaf het toegangsscherm zet het slot op dat apparaat uit. Het slot hoort bij één account op één apparaat: als iemand anders op hetzelfde apparaat inlogt, begint die met het slot uit.

Het slot beschermt Casama op dat apparaat. Het versleutelt de offlinekopie van je chats in de app niet en vervangt de eigen schermvergrendeling van je apparaat niet.

### Risicovolle acties bevestigen

Met **Risicovolle acties bevestigen** aan (de standaard, met of zonder appslot) vraagt Casama je opnieuw te ontgrendelen voordat je:

- je account verwijdert of je gegevens exporteert,
- een AI-appsleutel, een Casama Link-sleutel of een botlink maakt,
- het factureringsportaal opent of extra plekken wijzigt,
- de versleutelingssleutel van de werkruimte roteert,
- een verzoek met hoog risico toestaat (weigeren vraagt nooit),
- de controle over een computer overneemt.

Waar het apparaat niets heeft om mee te vragen (geen schermvergrendeling, geen pincode, geen passkey op het web), gaan deze acties zonder controle door. Een verzoek met hoog risico dat je toestaat via de notch van de Mac of het systeemvak opent in Casama, zodat de controle daar plaatsvindt.

### Antwoordtekst verbergen

Met **Antwoordtekst verbergen** op dezelfde pagina zeggen antwoordmeldingen welke bot heeft geantwoord, zonder de woorden zelf. Het is dezelfde schakelaar als in **Instellingen → Meldingen** en geldt voor al je apparaten.

Werkruimtes kunnen het appslot verplicht stellen. Zie [Werkruimtes en teams](/guide/workspaces#require-the-app-lock).

## Siri en Spotlight

**Komt met de volgende app-update.** De apps in de stores hebben Siri en Spotlight nog niet.

Op een iPhone of Mac kan Siri een bot iets vragen, een routine starten en zeggen wat op jou wacht (zie [Chat](/guide/chat#siri)). Op iOS 27 en macOS 27 kan Siri ook een bericht naar een bot sturen of opstellen, Casama doorzoeken en een chat openen. Wat Siri voorleest, verlaat Casama: Siri en Apple Intelligence van Apple behandelen het antwoord van de bot zoals ze alles behandelen wat Siri zegt. Siri vraagt je eerst het apparaat te ontgrendelen.

- Een bericht dat je met je stem verstuurt, gaat naar de bot zoals elk bericht dat je typt.
- Met het appslot aan, of **Antwoordtekst verbergen** aan, zegt Siri welke bot heeft geantwoord, nooit wat die zei. Met het appslot aan verstuurt Siri niets: Casama opent in plaats daarvan achter zijn toegangsscherm.
- Met **Instellingen → Privacy → Tonen in Spotlight en Siri** (standaard aan) kunnen Spotlight en Siri je bots, routines en chats op naam vinden op dit apparaat. Alleen botnamen, routinenamen en chattitels worden toegevoegd, nooit wat er in een chat wordt gezegd. Zolang het appslot aan staat, wordt er niets toegevoegd, dus Siri kan je bots niet vinden om ze met je stem een bericht te sturen. De lijst wordt leeggemaakt als je uitlogt, van werkruimte wisselt of de schakelaar uitzet.

## Openbare links

Alles wat je met een openbare link deelt, kan door iedereen met de link worden geopend, zonder in te loggen. Dat geldt voor items in de Bibliotheek, pagina’s en alleen-lezenlinks naar chats. Een openbare chatlink toont de chat zoals de starter hem zag en noemt bijlagen bij naam zonder ze te serveren. Een chat met je persoonlijke apparaatgegevens kan niet openbaar worden gemaakt.

Als je iets uit de Bibliotheek of een chat opnieuw openbaar maakt, krijg je een nieuwe link en werkt de oude niet meer. Iedereen kan openbare pagina’s en items uit de Bibliotheek melden. Na meldingen van drie verschillende mensen wordt het item verborgen totdat de eigenaar van de serverinstantie ernaar kijkt. Zie [Delen](/guide/sharing) en de [Bibliotheek](/guide/library).

## Wat modellen nooit zien

- **Geheimen.** Bots verwijzen naar geheimen met plaatshouders zoals `{{secret:NAME}}`. Casama vult de echte waarde pas in als een verzoek naar een host gaat die het geheim toestaat, nadat het model de aanroep heeft geschreven. Seeds voor twee stappen leveren alleen codes op. Bekende geheime waarden worden vervangen door `[secret:NAME]` voordat iets het model, de tijdlijn van de uitvoering of de logboeken bereikt.
- **Modelsleutels en koppelingstokens.** Deze blijven in de kluis van de server en worden gebruikt door de server, niet door de bot.

Zie [Autonomie, goedkeuringen en actieregels](/guide/autonomy#untrusted-content) voor hoe Casama omgaat met niet-vertrouwde inhoud.

## Uitvoeringen traceren

Elke uitvoering krijgt een trace-id, dat op de tijdlijn van de uitvoering wordt getoond met **Kopiëren**. Als de server een OpenTelemetry-collector draait, wordt elke uitvoering, elke modelstap en elke toolaanroep een span met het model, het aantal tokens, de kosten, de toolnaam, het risico en de uitkomst. Spans bevatten nooit prompts, berichten, argumenten of resultaten.

Een zelf gehoste server kan modelaanroepen ook naar Langfuse sturen voor foutopsporing. Die bevatten de invoer en uitvoer van het model, met geheimen en modelsleutels verwijderd. Werkruimtes kunnen zich hiervoor afmelden met de werkruimte-instelling `llm_tracing` via de [API](/develop/api).

## Telemetrie en gebruiksanalyse

- **Gebruikssignaal:** standaard uit. Een zelf gehoste server stuurt alleen zijn [licentieverlenging](/self-hosting/what-goes-home), tenzij de eigenaar `TELEMETRY=on` instelt. Dan stuurt hij ook één keer per week een willekeurig instantie-id, de Casama-versie en het aantal bots en gebruikers dat in de afgelopen 7 dagen actief was. Verder niets. De beheerconsole toont of het aan staat.
- **Productanalyse:** Op Casama Cloud sturen de officiële app en server gebruiksgegevens (schermweergaven, voltooide mijlpalen, dagelijkse activiteitsoverzichten) naar PostHog, en dezelfde gebeurtenissen (zonder de overzichten van de werkruimte) naar Google Analytics 4, om de app te verbeteren. Google Analytics draait zonder advertentie-id’s, Google Signals of advertentiepersonalisatie. Eén schakelaar geldt voor beide: je kunt je op elk moment afmelden bij **Instellingen → Privacy → Gebruiksgegevens delen**. Op zelf gehoste servers is productanalyse volledig uitgeschakeld, tenzij de eigenaar van de server expliciet `PRODUCT_ANALYTICS=on` instelt en sleutels voor PostHog of Google Analytics levert (`ANALYTICS_PROVIDERS` bepaalt welke).
- **Wie er wordt geteld:** een persoon wordt alleen geïdentificeerd met zijn account-id, alleen op Casama Cloud en alleen zolang zijn schakelaar aan staat. Beheerders van de werkruimte kunnen gebruiksgegevens ook voor een hele werkruimte uitzetten bij **Instellingen → Privacy → Gebruiksgegevens voor deze werkruimte**. Geautomatiseerd werk (routines, melders, chatapps) wordt per werkruimte geteld, nooit als een persoon die actief is. Als je je account verwijdert, worden ook je analysegegevens verwijderd.
- **Op de server van iemand anders:** de officiële app die met een zelf gehoste server is verbonden, stuurt crashrapporten en één anoniem “de app is vandaag gebruikt”-signaal per dag. Geen schermen, geen gebeurtenissen, geen account-id.
- **Foutrapporten:** Een app stuurt crashrapporten naar één dienst tegelijk: Sentry, PostHog of, in de officiële iOS-, Android-, Wear OS- en macOS-apps, Firebase Crashlytics (Apple Watch en de browserextensie gebruiken Sentry, met in de extensie ook PostHog beschikbaar). Welke dienst dat is, kan veranderen zonder app-update; de rapporten zelf blijven hetzelfde, zonder je account-id. Rapporten bevatten nooit berichttekst, prompts, geheimen, persoonlijke apparaatgegevens, pagina-URL’s uit de browser of e-mailadressen. Als je **Gebruiksgegevens delen** uitzet (of **Crashrapporten delen** op je horloge of in de browserextensie), stopt ook het sturen van crashrapporten en worden Crashlytics-rapporten die nog niet zijn verstuurd verwijderd. Builds die je zelf maakt, sturen niets tenzij je je eigen sleutels instelt.
- **De websites van Casama:** casama.ai, deze documentatie, de galerij en de pagina van de web-app sturen scriptfouten naar Sentry: de fout, het paginaadres zonder de query en je browser. Er wordt niets geladen totdat een pagina kapotgaat, er wordt niets op je apparaat opgeslagen en er wordt niets verstuurd als je browser Do Not Track of Global Privacy Control meestuurt.

## Onze advertenties meten

Casama maakt reclame voor zichzelf op Facebook en Instagram van Meta. Casama toont nooit advertenties in Casama zelf. Om te leren welke advertenties werken, meldt de server van Casama Cloud aan Meta wanneer iemand die via een van die advertenties kwam, zich aanmeldt voor de wachtlijst, een account maakt, Casama gaat gebruiken, een proefperiode start of betaalt. De volledige regels staan in het [privacybeleid](https://casama.ai/privacy#ads).

- **Wat Meta krijgt:** de naam en het tijdstip van de stap en, bij een betaling, het bedrag en de valuta. Bij een bezoek aan de website ook de klik-id van de advertentie (`fbclid`), het IP-adres en de browser. Bij de apps voor iPhone, iPad en Android de anonieme id van Meta voor de app en gegevens over de app en het apparaat; op Android ook de installatieverwijzing van Google Play en, zolang de schakelaar aan staat, de advertentie-id via de SDK van Meta; op iPhone en iPad de advertentie-identificatie via de SDK van Meta, alleen nadat je tracking hebt toegestaan.
- **De SDK van Meta** in de apps voor iPhone, iPad en Android meldt alleen installaties en het openen van de app.
- **iPhone en iPad vragen eerst.** Eén keer, na de eerste installatieschermen, toont de app de trackingvraag van Apple. Pas na **Toestaan** draait de SDK van Meta en vertelt de server Meta over je stappen. Na **Vraag de app niet om te volgen** (of geen antwoord) gaat er langs geen enkele route iets over jou naar Meta. De app meldt zijn installatie nog wel aan SKAdNetwork van Apple, dat alleen anonieme totalen geeft. Wijzig het antwoord in de Instellingen-app (Casama → Tracking toestaan); **Instellingen → Privacy → Tracking toestaan** in Casama toont het.
- **Wat Meta nooit krijgt:** namen, e-mailadressen (gehasht of niet), chats, bestanden, inhoud van bots of werkruimtes, apparaatgegevens, gezondheidsgegevens of Google-gebruikersgegevens.
- **Wanneer er niets naar Meta gaat:** in de EER, het VK en Zwitserland; vanuit de app voor iPhone en iPad zonder Toestaan; vanuit de apps voor Mac, Windows, Linux en horloge en de browserextensie; vanuit zelf gehoste servers en communitybuilds; wanneer een browser Global Privacy Control of Do Not Track meestuurt.
- **De schakelaar:** **Instellingen → Privacy → Help onze advertenties te meten**, standaard aan waar de wet dat toestaat. Als je **Gebruiksgegevens delen** uitzet, gaat deze ook uit, en dat gebeurt ook als een beheerder van de werkruimte gebruiksgegevens voor de werkruimte uitzet.
- **casama.ai** zet nog steeds geen cookies en draait geen advertentie- of trackingscripts: er is geen Meta Pixel. De site bewaart de labels waarmee een bezoek binnenkwam (`utm_*`, `fbclid`) en de hostnaam van de verwijzende site in de sessieopslag van het tabblad, en geeft ze door als je je aanmeldt voor de wachtlijst of de app opent.

## Beperkingen

- De app heeft geen scherm om rollen van leden te wijzigen, dus iemand anders eigenaar maken voordat je je account verwijdert, kan in de app nog niet.
- Een verwijdering kan niet meer ongedaan worden gemaakt vanuit de app zodra hij is aangevraagd.
- Voor het afmelden van `llm_tracing` is er in de app geen schakelaar.

## Misbruik van het gratis niveau voorkomen

Casama Cloud bewaart gehashte sleutels van genormaliseerde e-mailadressen, eigen e-maildomeinen, installatie-id’s van apps en OAuth-account-id’s om herhaalde gratis claims en zelfverwijzingen te voorkomen. Gehashte IP-adressen en netwerkprefixen worden maximaal 30 dagen bewaard. Hashes van claims kunnen het verwijderen van een account overleven om dubbele claims te voorkomen. Zelf gehoste servers voeren deze Cloud-controles niet uit.

## Vragen over je gegevens

Mail [privacy@casama.ai](mailto:privacy@casama.ai) voor privacyvragen of verzoeken over gegevens die Casama Cloud bewaart. Vraag het op een zelf gehoste server aan degene die hem beheert.

## Gerelateerd

- [Werkruimtes en teams](/guide/workspaces)
- [Autonomie, goedkeuringen en actieregels](/guide/autonomy)
- [Geheugen](/guide/memory)
- [Configuratie voor zelf hosten](/self-hosting/configuration)
- [Beheer](/self-hosting/operations)
