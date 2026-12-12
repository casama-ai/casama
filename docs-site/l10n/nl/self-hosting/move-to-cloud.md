# Verhuizen naar Casama Cloud

Verhuis een hele werkruimte van je eigen server naar Casama Cloud, of terug. Je bots, chats, geheugen, routines, bestanden en computers gaan mee. Er verandert niets totdat je een scherm bevestigt dat zegt wat er gaat veranderen, en de oude kant blijft intact totdat de verhuizing klaar is.

Wil je alleen de modellen van Casama en je server houden, zie dan [Casama Cloud-modellen](/self-hosting/casama-link-cloud#use-casama-cloud-models).

Alleen de eigenaar van de werkruimte kan hem verhuizen.

## Verhuizen naar Casama Cloud

1. Open **Instellingen** en kies **Verhuizen naar Casama Cloud**.
2. Kies **Verhuizen naar Casama Cloud**, log in met je Casama-account en kies waar het naartoe gaat:
   - **Een nieuwe werkruimte** begint leeg op Casama Cloud, met jouw naam.
   - **Een werkruimte die je al hebt** neemt de verhuisde items op naast wat er al is. Niets wordt overschreven, en namen die botsen krijgen “(verhuisd)”. De werkruimte die al voor Cloud-modellen betaalt, is een goede keuze.
3. Lees het controlescherm. Het is gratis, verandert niets en duurt minder dan 30 seconden.
4. Kies **Verhuizing starten**.
5. Volg de voortgang, of sluit de app. De verhuizing gaat zonder de app door en je krijgt een melding zodra hij klaar is of op jou wacht.

De verhuizing gaat van je server naar Casama Cloud, nooit via je telefoon.

### Het controlescherm

- **Klaar om te verhuizen** toont de omvang en ongeveer hoe lang het duurt, en hoe lang je bots tegen het einde pauzeren. Als de pauze lang is, staat dat erbij, en kun je een rustig moment kiezen.
- **Wat er meegaat** telt bots, chats, herinneringen, routines, bestanden, computers en mensen.
- **Wat daarna op jou wacht** somt op wat je aan de andere kant doet (zie hieronder).
- **Deze werkruimte past niet in het abonnement daar** toont wat er te veel is en welk abonnement past: mensen, bots, computers of opslag. Kies het abonnement op Casama Cloud en kies dan **Opnieuw controleren**.
- **Werk eerst deze server bij** verschijnt als je server ouder is dan die waarnaar je verhuist. Werk hem bij (`casama selfhost update`, of de desktopapp) en controleer dan opnieuw.
- **Mijn sleutels meenemen** staat standaard aan. Zie hieronder.

### Wat er tijdens een verhuizing gebeurt

1. **Kopiëren.** Bestanden en thuismappen van computers worden gekopieerd terwijl alles blijft werken.
2. **Pauzeren.** Bots, routines en kanalen pauzeren een korte tijd en chat wordt alleen-lezen. De laatste wijzigingen worden gekopieerd en dan schakelt alles over. Meestal ongeveer 2 minuten voor een persoonlijke server.
3. **Importeren.** Casama Cloud neemt het op en de app schakelt zelf over naar Cloud.

Een afzender die tijdens de pauze de webhooks van je oude server aanroept, krijgt te horen dat hij het later opnieuw moet proberen.

## Wat er verhuist en wat niet

| Gaat mee | Wacht daarna op jou |
| --- | --- |
| Bots, chats, uitvoeringen en events | App-koppelingen (Google, Slack en dergelijke): log er opnieuw bij in. Ze horen bij de eigen app-registraties van je server en kunnen niet mee |
| Geheugen (direct doorzoekbaar op woorden; **Geheugen loopt bij** totdat het opnieuw indexeren klaar is, een paar minuten) | ChatGPT-abonnementen die aan een persoon zijn gekoppeld: log opnieuw in bij ChatGPT |
| Routines, bestanden, apps en hun gegevens, plug-ins, instellingen | Mensen: leden worden op e-mailadres aan Casama-accounts gekoppeld. Anderen krijgen een uitnodiging per e-mail en staan als “(uitgenodigd)” totdat ze accepteren |
| De thuismap van elke computer | Computers starten schoon, met de thuismap hersteld. Pakketten die je op het systeem hebt geïnstalleerd, zijn er niet |
| Model- en chatapp-sleutels, met **Mijn sleutels meenemen** | Goedkeuringen, volledige toegang en apparaattoegang beginnen met de standaardwaarden van de nieuwe server. Controleer ze voor elke bot |

Plug-ins en apps doorlopen bij aankomst dezelfde controles als een installatie uit de galerij.

### Mijn sleutels meenemen

Met **Mijn sleutels meenemen** aan reizen je modelsleutels en chatapp-sleutels (Telegram, Slack enzovoort) van server naar server, verzegeld zodat alleen de nieuwe server ze kan lezen. Een Telegram-bot wordt naar zijn nieuwe thuis gewezen als zijn sleutel meekomt. Met de optie uit voeg je de sleutels aan de andere kant opnieuw toe. Het controlescherm zegt hoeveel sleutels meegaan.

## De pauze

Voor een gemiddelde persoonlijke server duurt de pauze minder dan 5 minuten, en het controlescherm vertelt je eerst het echte getal. Zolang hij duurt, wachten bots, routines en kanalen, en is chat alleen-lezen. Een afzender die tijdens de pauze je webhooks aanroept, krijgt een antwoord “probeer het later opnieuw” en probeert het nog eens. Niets draait twee keer: na het overschakelen draait maar één server je routines en kanalen.

## De oude server daarna

- Hij wordt **alleen-lezen**, met “Deze werkruimte is verhuisd” en een knop om in te loggen bij Casama Cloud, of om **De oude kopie te bekijken**.
- Zijn routines, kanalen en Casama Cloud-modellen staan uit.
- Gedurende 30 dagen **stuurt hij binnenkomende webhooks door** naar Casama Cloud, zolang hij blijft draaien. Geef elke afzender het nieuwe webhookadres zodra je kunt; de checklist somt ze op.
- Andere apparaten die erbij zijn ingelogd, zien **Deze werkruimte is verhuisd**, met één tik om over te schakelen.
- Verwijder hem na 30 dagen. In de desktopapp is dat één tik.
- Apps die te oud zijn om van verhuizingen te weten, tonen nog steeds een eenvoudig bericht: “Deze werkruimte is verhuisd. Werk de app bij of log in op casama.ai”.

Een werkruimte verhuist één keer. Dezelfde verhuizing opnieuw starten zegt wanneer hij al verhuisd is, in plaats van een kopie te maken.

## Als er iets misgaat

Als een verhuizing stopt, zegt het scherm **De verhuizing is gestopt** en “Hier is niets veranderd: deze werkruimte blijft werken.” Je oude server gaat vanzelf door, de half gemaakte kopie aan de andere kant wordt verwijderd en er wordt niets in rekening gebracht. Kies **Opnieuw proberen**: het gaat verder waar het stopte en houdt wat al is aangekomen. Als de verhuiscode is verlopen, vraagt het om een nieuwe.

## Verhuizen naar mijn eigen server

Voor mensen die Casama Cloud willen verlaten, of willen verhuizen tussen twee eigen servers.

1. Open op de server die de werkruimte gaat ontvangen **Instellingen** en kies **Een werkruimte hierheen halen**. Het toont het adres van de server en een verhuiscode. De code werkt één keer, tot het getoonde tijdstip. Nog geen server? Kies in de desktopapps die er een kunnen installeren (de Mac-app van casama.ai, Windows en Linux) eerst **Casama Server installeren**. De apps voor de Mac App Store, iOS, Android en het web nemen alleen het adres aan van een server die al draait.
2. Open op de werkruimte die je verhuist **Instellingen** en kies **Verhuizen naar mijn eigen server**.
3. Voer het adres en de verhuiscode in en kies dan **Controleren**.
4. Lees het controlescherm zoals hierboven en kies dan **Verhuizing starten**.

Dezelfde controle, pauze en omschakeling vinden plaats, in de andere richting. Daarna:

- De Casama Cloud-werkruimte wordt 30 dagen alleen-lezen en volgt daarna de gebruikelijke respijtperiode voor verwijdering. Zie [Privacy en beveiliging](/guide/privacy).

## Abonnementen

Abonnementen blijven waar ze zijn. Een verhuizing verplaatst nooit een betaling.

- **Verhuizen naar Casama Cloud:** je bots draaien op het Cloud-abonnement van de werkruimte. Als je voor de oude server een zakelijke licentie hebt betaald, zeg die dan op zodra je hem niet meer nodig hebt. Zie [Licenties](/self-hosting/licenses).
- **Terug verhuizen naar je eigen server:** je Casama Cloud-abonnement blijft verlengen. Kies **Abonnement beheren** op het laatste scherm en zeg het op zodra alles op zijn plek staat. Als je de modellen van Casama op je server wilt, houd het dan en zet Casama Cloud-modellen aan.
- **Abonnementen die in een appstore zijn gekocht** kan Casama niet opzeggen. **Abonnement beheren** opent de abonnementspagina van de store.

## Gerelateerd

- [Casama Cloud-modellen, computers en credits](/self-hosting/casama-link-cloud)
- [Wat naar huis gaat](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Licenties](/self-hosting/licenses)
- [Updates en terugdraaien](/self-hosting/updates)
- [Beheer](/self-hosting/operations)
