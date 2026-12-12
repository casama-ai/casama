# Werkruimtes en teams

Een werkruimte bevat je bots, hun computers, geheugen, koppelingen, geheimen, facturering en de mensen met wie je samenwerkt. Gebruik aparte werkruimtes om dingen gescheiden te houden, zoals werk en thuis, of één per team. Er wordt niets gedeeld tussen werkruimtes.

## Werkruimtes aanmaken en wisselen

Je eerste werkruimte wordt voor je gemaakt zodra je voor het eerst inlogt en is naar jou vernoemd (bijvoorbeeld “Ana’s werkruimte”). Als je later je naam wijzigt onder **Instellingen → Over jou**, wordt een werkruimte die nog de naam heeft die Casama gaf, hernoemd. Een naam die je zelf hebt gekozen, wordt nooit veranderd.

De werkruimtewisselaar staat bovenaan de zijbalk op grote schermen, in de zijbalk met iconen op middelgrote en in de kop op telefoons. Een stip erop betekent dat een andere werkruimte openstaande goedkeuringen of ongelezen meldingen heeft.

Zo maak je er een:

1. Open de werkruimtewisselaar.
2. Tik op **Nieuwe werkruimte**.
3. Voer een **Naam van de werkruimte** in, kies een **Icoon** en een **Kleur**, en bevestig.

Je wordt de eigenaar van de werkruimte. Om te wisselen open je de wisselaar en kies je een werkruimte. De app onthoudt je keuze op elk apparaat.

Vanuit de CLI:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Om een werkruimte te hernoemen of het uiterlijk te wijzigen, opent een eigenaar of beheerder **Instellingen → Werkruimte-instellingen**.

## Rollen

Elk lid heeft één rol: **Eigenaar**, **Beheerder** of **Lid**. Elke rol kan alles wat de rol eronder kan.

| Rol | Wat de rol kan |
| --- | --- |
| **Lid** | Bots maken en de bots beheren die ze hebben gemaakt; teambots gebruiken; goedkeuringen beantwoorden voor bots die ze kunnen gebruiken; het gebruik en het abonnement zien; hun eigen stille uren, tweestapsverificatie en gegevens beheren |
| **Beheerder** | Mensen uitnodigen (via link, code of e-mail) als leden of beheerders; verzoeken om deel te nemen goedkeuren; de werkruimte openstellen voor hun e-maildomein; de werkruimte hernoemen en het uiterlijk wijzigen; elke teambot beheren; actieregels voor de werkruimte toevoegen; de bewaartermijn van de uitvoeringsgeschiedenis instellen; tweestapsverificatie verplicht stellen; werkruimte-instellingen beheren, zoals bots die met elkaar praten, telefoongesprekken, waar geheimen en geheugen worden bewaard, koppelingen met AI-apps en bestanden van de werkruimte; abonnementen en credits kopen en Casama Link-sleutels aanmaken op Casama Cloud |
| **Eigenaar** | Alles hierboven, plus versleuteling aanzetten en betalingen instellen |

Op een [zelf gehoste](/self-hosting/) server heeft een persoonlijke licentie één lid. Voor het uitnodigen van een tweede persoon en het delen van een werkruimte is een [zakelijke licentie](/self-hosting/licenses) nodig.

Een werkruimte heeft altijd minstens één eigenaar. Alleen een eigenaar kan iemand anders eigenaar maken, en daar is nog geen scherm voor (zie [Limieten](#limits)). Privébots zijn alleen zichtbaar voor de persoon die ze heeft gemaakt en de mensen met wie die ze deelt. Zie [Delen](/guide/sharing).

## Mensen uitnodigen

Eigenaren en beheerders nodigen mensen uit via **Instellingen → Mensen**. De werkruimtewisselaar heeft een snelkoppeling, **Mensen uitnodigen**. Leden kunnen **Mensen** ook openen om te zien wie er in de werkruimte zit.

### De uitnodigingslink

Elke werkruimte heeft één vaste uitnodigingslink. Iedereen die de link opent, kan als lid deelnemen.

1. Open **Instellingen → Mensen**.
2. Tik onder **Uitnodigingslink** op **Link kopiëren** of **Delen**. Om iemand in dezelfde ruimte uit te nodigen, of om van je computer naar je telefoon te gaan, tik je op **QR-code** en laat je de ander die scannen.

De link blijft hetzelfde, dus je kunt hem opnieuw kopiëren wanneer je wilt. Om hem te laten stoppen, tik je op **Link resetten**. De oude link stopt meteen en je krijgt een nieuwe; mensen die er al in zitten, blijven erin.

Zet **Vraag me voordat mensen deelnemen** aan om de link veilig ergens halfopenbaar te kunnen plaatsen. Mensen die de link gebruiken, vragen dan om deel te nemen en hun verzoek wacht onder **Wacht om deel te nemen**, waar een eigenaar of beheerder op **Goedkeuren** of **Weigeren** tikt. Beheerders krijgen voor elk verzoek een melding.

### Een uitnodigingscode

Om voor te lezen tijdens een gesprek of in te typen op een ander apparaat, tik je op **Code ophalen**. Je krijgt een korte code zoals `7F3Q-9XWD`. Die werkt 48 uur en is niet kieskeurig over hoe je hem typt: kleine letters, spaties of de letter O in plaats van een nul werken allemaal. In codes ontbreken letters die op elkaar lijken.

### Per e-mail

1. Plak onder **Uitnodigen per e-mail** een of meer adressen, gescheiden door komma's of nieuwe regels.
2. Zet **Uitnodigen als beheerders** aan als ze beheerder moeten worden.
3. Tik op **Uitnodiging versturen** (of **3 uitnodigingen versturen**).

Wat er daarna gebeurt, hangt ervan af of de server e-mail kan versturen:

- **Met e-mail ingesteld** krijgt iedereen een e-mail met een link. Die werkt 7 dagen en alleen voor het adres waarnaar hij is verstuurd.
- **Zonder e-mail** toont de app elke persoon met de bijbehorende link. Kopieer de link en stuur hem zelf naar die persoon.

Uitnodigingen die nog niet zijn geaccepteerd, staan onder **Nog niet geaccepteerde uitnodigingen**. Open het menu naast een uitnodiging om **Opnieuw versturen** (een nieuwe link, nog 7 dagen geldig) of **Uitnodiging annuleren** te kiezen.

Vanuit de CLI:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Deelnemen via e-maildomein

Als je bent ingelogd met een geverifieerd werk-e-mailadres, zet je onder **Deelnemen via e-maildomein** de optie **Iedereen met een geverifieerd @example.com-e-mailadres kan deelnemen** aan. Mensen met een geverifieerd adres bij dat domein zien de werkruimte dan zonder uitnodiging: nieuwe mensen krijgen die aangeboden voordat hun eerste werkruimte wordt gemaakt en alle anderen vinden die onder **Werkruimtes waaraan je kunt deelnemen** in de werkruimtewisselaar. Beheerders krijgen een melding als iemand zo deelneemt.

Je kunt een werkruimte alleen openstellen voor je eigen domein, nooit voor gedeelde domeinen zoals gmail.com of outlook.com.

### Aangepaste links

Maak onder **Aangepaste links** een link met een eigen **Rol** (**Lid** of **Beheerder**), **Verloopt** (1, 7 of 30 dagen, of **Nooit**) en **Gebruiken** (1, 5, 25 of **Onbeperkt**). Kopieer of deel de link meteen: uit veiligheid wordt een aangepaste link niet opnieuw getoond. De lijst toont elke link en code met de rol, het aantal gebruiken en of die **Ingetrokken** is; tik op **Intrekken** om er een te stoppen.

### Deelnemen

Open de link. Casama toont eerst de werkruimte: de naam, wie je heeft uitgenodigd, hoeveel leden er zijn en de rol die je zou krijgen. Tik op **Deelnemen** (of **Vraag om deel te nemen** als een beheerder nieuwe mensen goedkeurt). Na het deelnemen kom je op een welkomstpagina met de bots van de werkruimte.

- **Nog niet ingelogd:** tik op **Inloggen om deel te nemen**. Casama onthoudt de uitnodiging en toont die opnieuw nadat je bent ingelogd, ook als de app opnieuw is gestart.
- **Een code of link in een bericht:** open de werkruimtewisselaar, tik op **Deelnemen met een link of code** en plak of typ die. Op telefoons kun je ook de QR-code scannen. Op Android en desktop wordt een link die je hebt gekopieerd vanzelf ingevuld.
- **De link is voor een andere server:** de app biedt aan om daarnaar over te schakelen.

Wie de uitnodiging heeft gemaakt, krijgt een melding als je deelneemt.

**Links in de app openen.** Als de app is geïnstalleerd, opent een uitnodigingslink die direct zodra de server de linkbestanden van de app publiceert (zie [Configuratie](/self-hosting/configuration)). Anders opent de link een pagina in de browser met **Openen in Casama**. Op een zelf gehoste server zonder de webapp komt die pagina van de API.

## Inloggen in twee stappen verplichten voor beheerders

Eigenaren en beheerders kunnen inloggen in twee stappen verplichten voor iedereen met beheerrechten in de werkruimte.

1. Stel eerst inloggen in twee stappen voor jezelf in. Zie [Privacy en beveiliging](/guide/privacy#two-step-sign-in).
2. Open **Instellingen → Inloggen in twee stappen**.
3. Zet onder **Werkruimte** de optie **Inloggen in twee stappen verplichten voor eigenaren en beheerders** aan.

Je kunt dit alleen aanzetten vanuit een sessie waarin je met je code bent ingelogd, zodat je jezelf niet kunt buitensluiten. Zodra het aanstaat:

- Eigenaren en beheerders die niet met een code zijn ingelogd, houden alleen toegang als lid. Instellingen vertelt hun dat ze inloggen in twee stappen moeten instellen of opnieuw moeten inloggen met hun code.
- Leden merken er niets van.

## Het appslot verplichten

Eigenaren en beheerders kunnen het [appslot](/guide/privacy#app-lock) verplichten op elk apparaat dat Casama opent met de werkruimte.

1. Zet eerst het appslot aan op je eigen apparaat.
2. Open **Instellingen → Appslot**.
3. Zet onder **Werkruimte** de optie **Appslot verplichten** aan.

Zodra het aanstaat, ziet een lid van wie het apparaat het slot niet aan heeft eerst **Zet het appslot aan** en kan het slot niet uitzetten zolang die persoon in de werkruimte zit. Leden op het web hebben een passkey nodig, dus een server zonder passkeys kan niet vanuit een browser worden gebruikt zolang de verplichting aanstaat.

De verplichting wordt door de app gecontroleerd. Die houdt de eigen apparaten van een lid vergrendeld; ze kan niemand tegenhouden die de API of een oudere app gebruikt.

## Single sign-on voor bedrijven (SAML)

SAML single sign-on is een zakelijke functie. Je hebt een licentie nodig die het bevat (een jaarlijkse zakelijke licentie; zelf gehost gaat de sleutel in `CASAMA_LICENSE_KEY` of in de app) en, als je zelf host, `SUPABASE_SERVICE_ROLE_KEY` met SAML ingeschakeld in de authenticatieservice. Zonder geldige sleutel antwoorden de enterprise-endpoints met `402 license_required`; de rest van Casama werkt gewoon.

Eigenaren en beheerders stellen het in via de API:

1. Haal een verificatierecord op voor elk e-maildomein: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Voeg het teruggegeven TXT-record (`casama-verification=...`) toe aan de DNS van dat domein.
3. Registreer je identiteitsprovider met de metadata-URL (of XML) en je domeinen:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Mensen loggen in door op het inlogscherm op **Doorgaan met SSO** te tikken en hun werk-e-mailadres in te voeren. Casama stuurt ze door naar je identiteitsprovider.

`GET /v1/orgs/{id}/sso` toont de instelling en `DELETE` verwijdert die. Een domein kan maar bij de SSO van één werkruimte horen.

Met dezelfde licentie kunnen eigenaren en beheerders ook het auditlogboek van de werkruimte downloaden als CSV of JSON (`GET /v1/orgs/{id}/audit-log/export`, met optioneel `from`, `to` en `format=json`; standaard de laatste 90 dagen).

## De beheerconsole

Op een zelf gehoste server heeft de eigenaar van de instantie een beheerconsole voor de hele server. De eigenaar van de instantie is iedereen die in `INSTANCE_ADMIN_EMAILS` staat, of de eerste persoon die zich aanmeldt als die niet is ingesteld.

Open **Instellingen → Beheerconsole**. De console vergrendelt zichzelf na korte inactiviteit (te zien in de aftelchip) en ontgrendelt met één methode tegelijk: de schermvergrendeling van je apparaat (inclusief Face ID, vingerafdruk, of Touch ID / Mac-wachtwoord op ondertekende Mac-builds), passkey, pincode, wachtwoord of e-mailcode.

Secties zijn gegroepeerd onder **Geld**, **Mensen** en **Systeem** (een zijlijst met aandachtsbadges op brede schermen, of een overzichtsstartpagina op telefoons; druk op **Cmd+K** / **Ctrl+K** om direct naar een sectie te springen):

| Groep | Secties en wat je kunt doen |
| --- | --- |
| **Overzicht** | Totalen zoals bots, **Draaiende computers** en **Persoonlijke computers online**; items die aandacht nodig hebben; bediening voor inactieve accounts; servercapaciteit; de Casama-versie en updatemeldingen |
| **Groei** | Aanmeldingen en actieve mensen per dag, botuitvoeringen per soort met mislukkingen, eerste stappen van nieuwe mensen (een bot gemaakt, een bericht gestuurd, een bruikbaar resultaat gekregen, teruggekomen), wekelijkse groepen terugkerende mensen, betalende abonnees en maandelijkse omzet tegen de catalogusprijs, waarom uitvoeringen mislukten, en antwoordsnelheid, over 7, 30 of 90 dagen. Accounts die in **Gebruikers** als **Telt als team** zijn gemarkeerd (en de eigenaren van de server) worden buiten beschouwing gelaten |
| **Geld** | **Prijzen** (abonnementsnamen, prijzen, limieten, storeproducten, creditpakketten en standaardinstellingen van de betaalmuur), **Kosten** (uitgaven per dienst, sleutel, app, model en werkruimte met CSV-export), **Leveranciers** (saldi, quota en verlengdata van providers), **Resets** ([opgeslagen resets](/guide/saved-resets)), **Gratis abonnementen** (cadeau-abonnementen en cadeaucodes) en **Domeinen** (domeinbestellingen en verlengingen) |
| **Mensen** | **Gebruikers** (accounts, werkruimtes, laatste login, inactieve status, **Behouden** en **Telt als team**), **Werkruimtes** (leden, bots, **Quota bewerken**, **Opschorten** / **Opschorting opheffen**), **Wachtlijst** (wachtrij en uitnodigingen), **Support** (open tickets), **Rapporten** (inhoudsrapporten) en **Misbruik** (verdachte activiteit) |
| **Systeem** | **Services** (status van optionele services, **Appinstellingen** voor minimumversies, onderhoud, aankondigingen, functievlaggen en links, **E-mailteksten** voor welkomst- en samenvattingsmails, en gesprekslimieten) |

Updatemeldingen verschijnen alleen als de server `UPDATE_CHECK_URL` instelt; anders controleert de server nooit op updates.

### De beheerbot

De eigenaar van de instantie kan een van de eigen bots laten helpen de server te beheren vanuit een chat: accounts en de wachtlijst opzoeken, mensen toelaten, accounts blokkeren en deblokkeren, werkruimtes opschorten of de opschorting opheffen, [opgeslagen resets](./saved-resets.md) beheren en gratis abonnementen geven. De bot stelt alleen voor; **elke wijziging wacht op de goedkeuring van de eigenaar in de app**, wat de autonomie, Volledige toegang of actieregels van de bot ook zeggen.

Het werkt alleen als dit allemaal klopt:

- `INSTANCE_ADMIN_EMAILS` is ingesteld (de terugvaloptie “eerste persoon die zich aanmeldt” telt niet) en het e-mailadres van de eigenaar is bevestigd;
- de eigenaar heeft het voor die bot aangezet (`PUT /v1/admin/admin-bot` met `{"enabled": true, "bot_id": "..."}`, of `scripts/admin-bot.sh on BOT_ID`);
- iedereen in de werkruimte van de bot is eigenaar van de instantie;
- het is de eigen één-op-één-chat van de eigenaar met de bot in de Casama-app: geen routine, tussentijds bericht, groepschat, gesprek of chatapp zoals Telegram of Slack.

Goedkeuringen voor beheer kunnen niet worden beantwoord vanaf een horloge, een widget, een melding, een chatapp of een MCP-client en kunnen niet “altijd toegestaan” worden. Elke actie controleert de goedkeuring opnieuw als die wordt uitgevoerd, voor maximaal 25 mensen per actie en 60 acties per uur. Elke actie staat in het auditlogboek als `admin_bot.<action>`.

Een blokkade stopt het inloggen, beëindigt de sessies van de persoon en schort de werkruimtes op die alleen die persoon bezit. Werkruimtes die de persoon met anderen deelt, blijven voor alle anderen draaien. Deblokkeren heft de blokkade en die opschortingen op.

Voor opgeslagen resets kan de bot, zonder te vragen, tonen of ze aanstaan en elke campagne met de aantallen, de resets en de geschiedenis van één werkruimte, het logboek, en een voorbeeld van wie een uitdeling zou bereiken en wat die kan kosten. Elke wijziging toont eerst een goedkeuringskaart: opgeslagen resets aan- of uitzetten en hun limieten, een campagne maken (altijd met een totaalbudget), bewerken, plannen, pauzeren, hervatten, annuleren of verwijderen, één werkruimte een reset geven, en een reset terugnemen of ongedaan maken. Ze volgen dezelfde regels als Beheer → Resets, en het logboek van opgeslagen resets noemt de eigenaar die het heeft goedgekeurd.

Voor gratis abonnementen (Casama Cloud) kan de bot, zonder te vragen, de schakelaar, lopende gratis abonnementen en cadeaucodes tonen. Een abonnement geven, verlengen, beëindigen, een cadeaucode maken en een cadeaucode uit- of weer aanzetten tonen elk eerst een goedkeuringskaart. Een nieuwe cadeaucode verschijnt één keer, in het resultaat in de eigen chat van de eigenaar.

## Beperken wie zich kan aanmelden

Op een zelf gehoste server kun je aanmeldingen sluiten of alleen bepaalde mensen toestaan:

- `DISABLE_SIGNUP=true` maakt de server alleen-op-uitnodiging zodra de eerste accounts bestaan.
- `SIGNUP_ALLOWED_EMAILS` staat alleen e-mailadressen of domeinen op de lijst toe (bijvoorbeeld `ana@example.com,@example.com`). Het geldt voor elke inlogmethode, ook Google. De aanmeldhook moet zijn ingesteld; zonder die hook worden aanmeldingen geweigerd in plaats van voor iedereen open te staan.

Zie [Configuratie](/self-hosting/configuration).

## Limieten

- **Mensen** toont leden, maar iemands rol wijzigen, een lid verwijderen of een werkruimte verlaten kan nog niet in de app of de CLI.
- Deelnemen via e-maildomein vereist een geverifieerd e-mailadres en neemt alleen leden aan.
- Verkeerde uitnodigingen zijn beperkt tot 10 pogingen in 10 minuten per persoon (of per adres, als je bent uitgelogd).
- Op Casama Cloud bepalen de plekken van het abonnement hoeveel mensen een werkruimte kan hebben. Gratis en Plus hebben één plek, die van de eigenaar; Pro en Max kunnen er meer kopen. Zie [Gebruik, budgetten en abonnementen](/guide/usage#plans).
- Op Casama Cloud kan één persoon maximaal vijf werkruimtes bezitten.
- Inloggen met SSO voegt niemand toe aan een werkruimte. Nodig mensen uit zoals gewoonlijk.
- Voor het instellen van SSO en het exporteren van het auditlogboek zijn er geen schermen in de app; gebruik de API.

## Gerelateerd

- [Privacy en beveiliging](/guide/privacy)
- [Delen](/guide/sharing)
- [Gebruik, budgetten en abonnementen](/guide/usage)
- [Configuratie voor zelf hosten](/self-hosting/configuration)
- [API](/develop/api)
