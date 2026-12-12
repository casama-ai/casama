# Opgeslagen resets

Een opgeslagen reset vult de inbegrepen credits van je werkruimte weer aan. De beheerder van je server kan je er een geven na een storing of als gebaar van goede wil. Je kunt hem niet kopen of verdienen.

Kijk onder de creditmeter bij **Gebruik** of **Facturering**. Het bericht toont de exacte vervaldatum in je lokale tijd. Eigenaren van de werkruimte kunnen **Reset gebruiken** kiezen en het aanvulbedrag bekijken voordat ze bevestigen. Andere leden van de werkruimte zien de reset wel, maar kunnen hem niet gebruiken.

Een reset vult het inbegrepen tegoed aan; als je hem gebruikt terwijl het bijna vol is, levert dat weinig credit op. Hij vult nooit meer aan dan de periode daadwerkelijk toekende, zoals het kleinere bedrag van een proefperiode, en een tweede gratis werkruimte die geen gratis credits krijgt, krijgt er ook geen van een reset. Gekochte credit blijft ongemoeid. Bij een negatief saldo betaalt een deel van de aanvulling eerst af wat er verschuldigd is. Aangevulde credit vervalt aan het einde van de huidige factureringsperiode. Een reset kan ook de modellimiet van de dag wissen of de computeruren van de maand aanvullen als de beheerder die opties heeft opgenomen. Een gewiste daglimiet geldt overal: chat, spraakgesprekken, Casama Link en tussentijdse berichten. De bevestiging kan door de eigenaar van de werkruimte niet ongedaan worden gemaakt.

Een gepauzeerde campagne, een uitgeput campagnebudget, de periodetoelage van de werkruimte of nog niets om aan te vullen kan een reset tijdelijk onbeschikbaar maken; de rij onder de meter zegt welke. De vervaldatum blijft aftellen. Als er meerdere resets zijn opgeslagen, wordt de beschikbare reset die het eerst vervalt als eerste gebruikt.

## Voor eigenaren van instanties

Open **Beheer → Resets**. Zet opgeslagen resets aan, stel de periodetoelage en de limiet voor vastgehouden resets in en maak dan een campagne. Kies de doelgroep, start en vervaldatum, aanvulpercentage, optionele limiet per gebruik, optioneel totaalbudget en meldingen over aankomst en herinneringen. Bekijk het aantal ontvangers en de maximale creditblootstelling voordat je opslaat. Nieuwe campagnes zijn concepten; kies **Inplannen** om ze te starten.

Doelgroepfilters kruisen elkaar. Lege abonnements- of werkruimtelijsten laten die filters onbeperkt. De lijst met werkruimtes ligt vast wanneer de campagne start. Werkruimtes die het maximumaantal al hebben, worden overgeslagen. Aan een werkruimte die zich na de start abonneert, wordt geen reset toegevoegd.

Concepten en geplande campagnes kunnen volledig worden bewerkt. Na de start liggen de doelgroep en de aanvulinstellingen vast. Pauzeren stopt het inwisselen terwijl de vervaldatum doorloopt. Annuleren stopt elke ongebruikte reset. Alleen concepten kunnen worden verwijderd. Om de doelgroep van een gestarte campagne te wijzigen, annuleer je hem en maak je een andere campagne.

Zolang opgeslagen resets uit staan, wordt er niets uitgedeeld: een geplande campagne wacht en start zodra ze aan staan (als hij niet is verlopen), en een losse reset wordt geweigerd.

Gebruik het veld voor de werkruimte-id om een losse reset te geven, de geschiedenis te laden, een ongebruikte reset terug te nemen of de niet-bestede aanvulling van een gebruikte reset ongedaan te maken. **CSV kopiëren** kopieert de volledige gefilterde auditgeschiedenis. De geschiedenis blijft bestaan nadat een concept of werkruimte is verwijderd.

Ontwikkelaars gebruiken `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` met `CASAMA_API_URL` en `CASAMA_ACCESS_TOKEN_FILE` die wijzen naar een tokenbestand van een instantie-eigenaar. Dit gebruikt dezelfde autorisatie en hetzelfde auditspoor als de app. Zet het token niet in een opdrachtargument. Het eindpunt `/v1/admin/limit-resets/events.csv` streamt het volledige gefilterde logboek. Het JSON-eindpunt voor gebeurtenissen accepteert de filters `campaign_id`, `org_id` en `limit` om een gerichtere geschiedenis te exporteren.

De [beheerbot](./workspaces.md#the-admin-bot) van de eigenaar van de instantie kan dit allemaal ook vanuit een chat doen. Hij leest zonder te vragen; elke wijziging wacht op goedkeuring van de eigenaar, en een campagne die hij voorstelt, heeft altijd een totaalbudget.

Opgeslagen resets zijn verborgen op servers waarop facturering is uitgeschakeld.
