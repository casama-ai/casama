# Meldingen en aandacht

Bots laten je weten wanneer ze een beslissing nodig hebben, wanneer werk klaar is en wanneer ze iets opmerken. Casama bepaalt hoe nadrukkelijk het je dat laat weten: nu een pushmelding, later een pushmelding, of een rustige notitie in je inbox die wacht op je volgende briefing. Gebruik deze pagina om stille uren in te stellen, te kiezen welke bots je mogen onderbreken en te begrijpen waarom een bericht je telefoon wel of niet liet trillen.

## Waar meldingen terechtkomen

Elke melding komt terecht op een van drie plekken bovenaan **Chats**:

| Waar | Wat erin zit |
| --- | --- |
| De chat van een bot | Wat een bot je vertelt: briefings, routineresultaten, suggesties en zijn antwoorden komen in je **Algemeen**-chat met hem (of het onderwerp waar ze bij horen). Als je de chat opent, worden ze als gelezen gemarkeerd. |
| **Wacht op jou** | Goedkeuringen, overnames en geheimverzoeken, suggesties en skill-ideeën, van al je bots. Het verschijnt alleen zolang er iets wacht. Zie [Autonomie en goedkeuringen](/guide/autonomy). |
| **Updates** | Werkruimtemeldingen die bij geen enkele chat horen (iemand is toegetreden, gemiste gesprekken, doorverwijzingen, serverwaarschuwingen) en de pagina's die je bots hebben gepubliceerd. Alles wat bots maken, staat ook in de [Bibliotheek](/guide/library). |

Tik in **Updates** op **Alles als gelezen markeren** om het aantal ongelezen items te wissen. Goedkeuringen, overnameverzoeken en geheimverzoeken worden automatisch als gelezen gemarkeerd zodra iemand ze beantwoordt, en als je de chat van een bot opent, worden zijn resultaten als gelezen gemarkeerd.

Als je bij meerdere werkruimtes hoort, toont de werkruimtewisselaar een stip als een andere werkruimte openstaande goedkeuringen of ongelezen meldingen heeft.

## Pushmeldingen aanzetten

De eerste keer dat de app iets heeft wat je moet weten, toont hij **Meldingen aanzetten**.

1. Tik op **Aanzetten**.
2. Sta meldingen toe in de vraag van je systeem.

Tik op **Niet nu** om over te slaan; de app biedt het later opnieuw aan.

Push werkt in de iOS-, Android- en macOS-apps, en in de web-app als de build van de server web push bevat. De Windows- en Linux-apps tonen systeemmeldingen zolang Casama draait, in het venster of in het systeemvak. Ze hebben geen pushdienst, dus er komt niets binnen terwijl de app gesloten is.

Meldingen gaan naar het account dat op de telefoon is ingelogd. Als je uitlogt, krijgt die telefoon de meldingen van het oude account niet meer; als iemand inlogt, krijgt hij meteen de meldingen van die persoon, zonder de app opnieuw te starten.

Zolang de app voor je geopend is, trilt er niets. In plaats daarvan toont een banner bovenaan de app wat er is binnengekomen, met **Bekijken** voor iets wat jou nodig heeft en **Openen** voor een antwoord.

## Als een bot antwoordt

Vraag een bot iets, verlaat de chat of vergrendel je telefoon, en je krijgt een melding als het antwoord klaar is. Die toont het begin van het antwoord, en als je erop tikt, opent de chat. Als de bot het niet kon afronden, zegt de melding **Niet gelukt** en waarom.

- Alleen voor dingen die je in een chat hebt gevraagd (of door een bot te noemen), en alleen als de bot er minstens 10 seconden over deed. Een snel antwoord komt binnen terwijl je nog kijkt.
- Nooit voor de chat die je open hebt staan, op geen enkel van je apparaten. Als de chat op je Mac open is, blijft ook je telefoon stil.
- Eén melding per chat: een nieuwer antwoord vervangt het oudere, en als je de chat opent, verdwijnt de melding.
- Antwoorden tellen niet mee voor de daglimiet van een bot, omdat je erom hebt gevraagd. Stille uren houden ze nog wel tegen, en een antwoord dat je dan al hebt gelezen, wordt helemaal niet gepusht.
- In een gedeelde chat krijgt alleen de persoon die het vroeg de melding.
- Antwoorden in chatapps zoals Telegram of Slack komen van die apps, niet van Casama.

Zet **Antwoordtekst verbergen** aan (zie hieronder) om de tekst van antwoorden van je vergrendelscherm te houden. De melding zegt dan alleen welke bot heeft geantwoord.

## Kies wat er gepusht wordt

Open **Instellingen** en tik onder **App** op **Meldingen**. Elke soort heeft een schakelaar. Een soort die uit staat, komt nog steeds in de app terecht; er trilt alleen niets.

| Soort | Wat het omvat |
| --- | --- |
| **Antwoorden** | Antwoord klaar en niet gelukt |
| **Wacht op jou** | Goedkeuringen, wachtwoorden en overnames waarop je bots wachten, en gemiste gesprekken. Als dit uit staat, wachten bots totdat je de app opent. |
| **Routines en briefings** | Routineresultaten, je ochtendbriefing en berichten die een bot je stuurt |
| **Suggesties en tussentijdse berichten** | Wat je bots aanbieden te doen |
| **Account** | Credits die opraken, projecten, Casama Link en je server |

Op Android is elke soort ook een eigen meldingskanaal, zodat je het geluid of het belang ervan in de systeeminstellingen kunt wijzigen.

## Goedkeuren vanuit de melding

Goedkeuringsmeldingen hebben de knoppen **Goedkeuren** en **Weigeren** op iPhone, Mac en Android. Je moet het apparaat eerst ontgrendelen. De app opent bij de goedkeuring en toont het antwoord. Goedkeuringen met hoog risico hebben alleen **Bekijken**, dat ze opent zodat je eerst alles kunt lezen.

Op een horloge zijn de knoppen **Toestaan** en **Weigeren** en werken ze zonder de telefoon: zie [Casama op Apple Watch](./apple-watch) en [Casama op Wear OS](./wear-os).

::: tip Zelf hosten
Push heeft een Firebase-project nodig: de server heeft zijn serviceaccount nodig en de apps moeten met hetzelfde project zijn gebouwd. Zonder dat werkt de inbox in de app nog steeds. Zie [Configuratie](/self-hosting/configuration).
:::

## Stille uren instellen

Stille uren houden pushmeldingen 's nachts tegen (of wanneer je maar wilt). De app loopt nog steeds vol; de pushmeldingen komen binnen als het venster eindigt. Ze staan **standaard aan, van 22:00 tot 07:00** in je tijdzone, die je telefoon volgt. Bots voeren in die tijd ook hun geplande tussentijdse berichten niet uit; je ochtendbriefing dekt de nacht.

Om ze te wijzigen:

1. Open **Instellingen** en tik onder **App** op **Stille uren**.
2. Zet stille uren aan of uit.
3. Stel **Van** en **Tot** in. Het venster mag over middernacht gaan, bijvoorbeeld van 22:00 tot 07:00.
4. Tik op **Opslaan**.

Als de stille uren eindigen, stuurt Casama de pushmeldingen die hebben gewacht, behalve die je al in de app hebt gelezen.

### Per bot kiezen

1. Open de chat van de bot, tik op zijn naam en tik op **Meldingen van deze bot**. Je kunt de bot ook vragen stiller te worden; zichzelf stiller maken gebeurt meteen, maar teruggaan naar je gebruikelijke uren vraagt eerst je toestemming.
2. Kies er een:

| Optie | Wat het doet |
| --- | --- |
| **Mijn stille uren volgen** (standaard) | Gebruikt je stille uren uit Instellingen |
| **Mij altijd een melding sturen** | Deze bot pusht ook tijdens je stille uren |
| **Eigen stille uren** | Deze bot gebruikt zijn eigen venster in plaats van het jouwe |

Deze instellingen zijn alleen van jou. Andere mensen in de werkruimte stellen die zelf in.

## Wat je onderbreekt, en wanneer

Meldingen vallen in drie groepen.

**Dringende meldingen pushen meteen**, ook tijdens stille uren:

- Goedkeuringen vanuit een chat of spraakgesprek, omdat iemand in het gesprek zit te wachten.
- Gemiste gesprekken van een bot.
- Proactieve berichten die een bot als dringend heeft gemarkeerd, zoals een dringende suggestie.

**Directe updates volgen de stille uren**: goedkeuringen van routines en ander achtergrondwerk, berichten die een bot je stuurt, overname- en geheimverzoeken en dergelijke. Ze pushen nu, of als je stille uren eindigen.

**Proactieve berichten volgen aandachtsregels.** Dit zijn berichten waar je op dat moment niet om hebt gevraagd: routineresultaten, suggesties uit tussentijdse berichten en dergelijke. De push van een suggestie komt van de bot, in zijn eigen woorden (“Zal ik om 7 uur een rit naar de show voor je boeken?”), en sommige wachten tot het moment waarop ze ertoe doen, zoals een uur voor een evenement. Elk heeft een urgentie:

| Urgentie | Wat er gebeurt |
| --- | --- |
| Dringend | Pusht meteen, ook tijdens stille uren |
| Normaal | Pusht, tenzij je het druk hebt (zie hieronder). Tijdens stille uren wacht de push tot het venster eindigt. |
| Laag | Pusht nooit. Het wacht in je inbox op je volgende briefing. |

## Aandachtsregels: als je het druk hebt

Een proactief bericht met normale urgentie pusht niet zolang een van deze dingen waar is. Het gaat naar je inbox en wacht in plaats daarvan op je volgende briefing.

| Je hebt het druk als | Hoe Casama dat weet |
| --- | --- |
| Focus staat aan | De laatste Focus-gebeurtenis van je apparaten in de afgelopen 12 uur is “aan” |
| Je rijdt | De laatste rijgebeurtenis in de afgelopen 3 uur is “aan” |
| Je zit in een vergadering | Een gebeurtenis met een tijdstip in de agenda die je vanaf je apparaten deelt, is nu aan de gang |
| De bot heeft vandaag genoeg gezegd | Die bot heeft vandaag in jouw tijdzone al 5 niet-dringende pushmeldingen gestuurd (de ochtendbriefing telt niet mee) |

Gegevens over Focus, rijden en agenda komen van wat je deelt onder **Instellingen → Geavanceerd → Apparaatkoppelingen**. Zie [Je apparaten](/guide/devices). De daglimiet telt per bot, dus één spraakzame bot gebruikt die van een ander niet op.

### Je briefing bevat wat heeft gewacht

Je ochtendbriefing komt van de **Tussentijdse berichten** van een bot (in zijn **Botprofiel**). Als een briefing draait, bevat hij de berichten die de afgelopen 36 uur hebben gewacht, elk met de reden waarom het wachtte, zodat er niets verloren gaat. Zie [Routines](/guide/routines).

## Waarom zie ik dit?

Proactieve berichten in de inbox hebben een infoknop. Tik erop om **Waarom zie ik dit?** te openen, dat toont:

- De regel die het stuurde: een routine en zijn trigger in woorden (bijvoorbeeld “als je thuis aankomt”), je ochtendbriefing of een suggestie uit een tussentijds bericht.
- **Gebruikt:** de soorten apparaatgegevens waar de bot naar keek, als dat zo was.
- **Urgentie:** laag, normaal of dringend.
- Waarom het wachtte, als dat zo was. Bijvoorbeeld: “Dit heeft gewacht terwijl je in een vergadering zat en kwam mee met je briefing.”

Om minder van een bot te horen, tik je op **Minder zoals dit**. De bot slaat een vastgezette voorkeur op om dit alleen te sturen als het er echt toe doet, of het in je briefing op te nemen. Alleen jij kunt dit voor je eigen meldingen doen.

## De maandelijkse e-mail van Casama

Op Casama Cloud kun je maximaal één e-mail per maand krijgen over wat er nieuw is en wat eraan komt in Casama. Hij staat uit tenzij je hem aanzet.

1. Open **Instellingen** en zoek onder **App** de **maandelijkse e-mail van Casama**.
2. Zet hem aan of uit.

Je kunt ook het vakje aanvinken als je een account maakt, of de kleine kaart boven je chats beantwoorden. Elke e-mail heeft een link om je af te melden, en daar afmelden zet de schakelaar ook in de app uit. Als je je account verwijdert, word je van de lijst gehaald. Zelf gehoste servers tonen de optie niet.

## Beperkingen

- Stille uren volgen de tijdzone die je apparaten doorgeven. De app slaat die op nadat je bent ingelogd en telkens als je terugkomt, dus open na een reis de app één keer om je stille uren, briefing en de routines van je oude zone naar de nieuwe te verplaatsen.
- Berichten die op een briefing wachten, worden alleen door een briefing bezorgd. Als bij geen enkele bot **Tussentijdse berichten** aan staat, blijven ze zonder push in je inbox.
- Focus en rijden hebben een apparaat nodig dat ze doorgeeft. Zie [Je apparaten](/guide/devices) voor welke platforms dat doen.
- Op Windows en Linux worden meldingen alleen getoond zolang Casama draait (in het venster of in het systeemvak). Ze hebben geen knoppen Goedkeuren of Weigeren.
- De badge op het appicoon (iPhone en Mac) telt wat op je wacht: goedkeuringen, overnames en ongelezen meldingen.

## Gerelateerd

- [Autonomie, goedkeuringen en actieregels](/guide/autonomy)
- [Routines](/guide/routines)
- [Je apparaten](/guide/devices)
- [Spraak](/guide/voice)
