# Betalingen met goedkeuring

Een bot kan namens jou een winkelier betalen, bijvoorbeeld een bestelling afrekenen op een website, met een virtuele kaart voor eenmalig gebruik die je elke keer goedkeurt. De kaarten komen van het eigen Stripe Issuing-account van je werkruimte en de bot ziet het kaartnummer nooit.

## Betalingen instellen

Eigenaren van de werkruimte koppelen betalingen eenmalig.

1. Zorg ervoor dat je account in Stripe Issuing heeft.
2. Open in Casama **Instellingen** → **Werkruimte-instellingen** → **Betalingen**.
3. Vul je **Stripe-geheime sleutel (met Issuing)** in.
4. Voeg in Stripe een webhook toe die wijst naar het adres onder **Wijs hier een Stripe-webhook naartoe**, voor de gebeurtenissen `issuing_authorization.request` en `issuing_authorization.created`. Plak het **Webhook-ondertekeningsgeheim** ervan in Casama.
5. Vul de gegevens van de kaarthouder in: **Naam op kaarten**, e-mailadres, adres en land.
6. Stel de limieten in (zie hieronder) en tik op **Opslaan**.

Casama controleert de sleutel voordat het opslaat, bewaart de sleutel en het ondertekeningsgeheim versleuteld en maakt de kaarthouder aan in je Stripe-account.

## Bestedingslimieten

| Limiet                                 | Standaard | Wat het begrenst                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Limiet van de werkruimte per maand (USD)**   | $500    | Goedgekeurde bedragen voor alle bots samen deze maand   |
| **Limiet per bot per maand (USD)**     | $200    | Goedgekeurde bedragen voor elke bot deze maand      |

Limieten tellen de bedragen van uitgegeven en gebruikte kaarten in de huidige kalendermaand. Een verzoek dat boven een limiet zou uitkomen, wordt geweigerd voordat er een kaart bestaat. De rij **Betalingen** toont hoeveel er deze maand is uitgegeven.

## Hoe een betaling werkt

1. De bot vraagt om te betalen, met de winkelier, het bedrag, de valuta en de reden.
2. Je krijgt een goedkeuringskaart met het bedrag en de winkelier, zoals “voor $89,50”. Keur hem goed of wijs hem af.
3. Als je goedkeurt, geeft Casama een virtuele kaart uit voor die ene aankoop.
4. De bot vult het afrekenformulier in. Hij krijgt plaatshouders, geen kaartgegevens, en Casama vult het echte nummer, de vervaldatum en de beveiligingscode in op de pagina.
5. Als de winkelier de kaart belast, vraagt Stripe Casama in realtime om goedkeuring. Casama keurt alleen de juiste afschrijving goed en annuleert daarna de kaart.

::: warning Betalingen vragen altijd om toestemming
Elke betaling vraagt eerst aan jou, ongeacht het autonomieniveau van de bot, “altijd toestaan”-rechten of actieregels. “Altijd toestaan” kiezen bij een betalingsgoedkeuring heeft geen effect.
:::

## Kaartregels

Elke kaart is:

- **Voor eenmalig gebruik.** Na de eerste goedgekeurde afschrijving wordt de kaart geannuleerd.
- **Beperkt tot het bedrag plus 5%**, voor belasting of kleine verschillen.
- **Beperkt tot één uur.** Ongebruikte kaarten worden automatisch geannuleerd.
- **Gekoppeld aan de winkelier.** Een afschrijving wordt alleen goedgekeurd als een kenmerkend woord uit de naam van de goedgekeurde winkelier voorkomt in de winkeliersnaam van de afschrijving, de valuta overeenkomt, het bedrag binnen de 5% valt en de kaart nog geldig is.

Sommige aankopen zijn nooit toegestaan, en geen enkele regel kan dat versoepelen. Casama weigert deze voordat er een kaart bestaat, op basis van de winkelier en de reden:

- Effecten, aandelen en brokers
- Crypto
- Cadeaubonnen en prepaidkaarten
- Geldoverdrachten en overschrijvingen
- Betaalapps die worden gebruikt om particulieren te betalen

Als vangnet blokkeert elke kaart ook deze winkeliercategorieën: effectenbrokers, postwissels, opwaarderingen van prepaid- en cadeaukaarten, overschrijvingen, financiële instellingen, contante uitbetalingen en gokken.

## Kaartgegevens privé houden

De bot gaat alleen om met plaatshouders. Casama vult ze alleen in:

- in tools die geheimen accepteren, zoals het invullen van een webformulier of het doen van een HTTP-verzoek,
- voor de kaart die voor diezelfde uitvoering is uitgegeven, zolang die nog geldig is.

Ingevulde waarden worden uit de uitvoer van tools gewist, zodat kaartgegevens het model, de tijdlijn of de logboeken nooit bereiken.

## Betalingen bekijken

Het onderdeel **Betalingen** in de werkruimte-instellingen toont de vijf meest recente kaarten, met bedrag, winkelier, status en reden. Statussen zijn onder meer uitgegeven, gebruikt, geweigerd, verlopen en geannuleerd.

## Beperkingen

- Betalingen werken alleen met je eigen Stripe Issuing-account. Door Casama uitgegeven kaarten op Casama Cloud worden niet aangeboden.
- Alleen eigenaren kunnen betalingen instellen en de limieten wijzigen.
- De limiet per bot geldt voor elke bot. Er is nog geen instelling om één bot een andere limiet te geven.
- Maandlimieten worden in Amerikaanse dollars ingesteld en vergeleken met het bedrag van elke kaart zoals aangevraagd, zonder valutaomrekening.
- De Stripe-koppeling volgt de openbare API-documentatie van Stripe en is getest tegen een stand-in, nog niet tegen een live Issuing-account.

## Gerelateerd

- [Autonomie en goedkeuringen](/guide/autonomy)
- [Apps en koppelingen](/guide/connections)
- [Gebruik en budgetten](/guide/usage)
- [Privacy en gegevens](/guide/privacy)
