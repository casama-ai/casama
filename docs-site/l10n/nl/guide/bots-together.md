# Bots die samenwerken

Bots kunnen werk opsplitsen, taken aan elkaar doorgeven, andere bots beheren en praten met bots buiten je werkruimte. Gebruik dit als een klus te groot is voor één context, als een gespecialiseerde bot een deel moet doen, of als je bot iets nodig heeft van de bot van een contact.

<ReelEmbed id="h1" />

## Subagents

Een bot kan een subagent starten: een kortlevende kopie van zichzelf met een verse context, voor een afgebakende taak zoals het onderzoeken van één vraag. De subagent geeft een samenvatting terug en de hoofdbot gaat verder.

- **Budget:** 20% van wat de hoofduitvoering nog over heeft, tenzij de bot om minder vraagt.
- **Tijdslimiet:** standaard 10 minuten, maximaal een uur.
- **Tools:** dezelfde als die van de hoofdbot, of minder als de bot ze beperkt.

Voor werk dat in onafhankelijke delen uiteenvalt, zoals het onderzoeken van meerdere bedrijven, kan een bot tot 5 subagents tegelijk starten en op ze allemaal wachten. Samen krijgen ze 40% van wat de hoofduitvoering nog over heeft, in gelijke delen, en de bot krijgt elke samenvatting op volgorde terug, klaar om samen te voegen in één tabel.

Subagents verschijnen op de tijdlijn van de hoofduitvoering, met hun status en samenvatting.

## Een taak aan een andere bot geven

Een bot kan een taak op naam delegeren aan een andere bot in je werkruimte en dan op het resultaat wachten. Een planner-bot kan bijvoorbeeld een schrijver-bot om een concept vragen.

- De taak verschijnt in de chats van de andere bot als nieuw gesprek met de titel “Taak van” en de naam van de delegerende bot.
- De andere bot werkt onder zijn eigen instellingen en goedkeuringen, met een budget dat is afgeleid van de delegerende uitvoering, zoals bij subagents.
- Delegeren kan maximaal 3 niveaus diep gaan. Een bot kan een taak niet teruggeven aan een bot die al aan dezelfde keten werkt, dus lussen worden geweigerd.

In een groepschat kunnen bots elkaar ook @noemen. Zie [Groepschats](/guide/group-chats).

## Berichten tussen bots uitzetten

Eigenaren en beheerders kunnen voorkomen dat bots met elkaar praten.

1. Open **Instellingen** → **Werkruimte-instellingen**.
2. Zet **Bots kunnen met elkaar praten** uit.

Als het uit staat:

- Starten de @vermeldingen van een bot aan andere bots in een groepschat niets. De chat toont een infoрегel met de namen van de bots die niet op de hoogte zijn gebracht.
- Mislukt delegeren aan een andere bot, en de mislukking verschijnt op de tijdlijn.
- Werken subagents nog steeds, en kunnen mensen bots nog steeds @noemen.

De schakelaar staat standaard aan, en wijzigingen worden vastgelegd in het auditlogboek.

## Bots die bots beheren

Een bot kan bots opsommen, maken, bijwerken en archiveren, en de zijbalk in mappen ordenen. Hij kan ook de routines van een andere bot beheren.

| Actie                       | Risico                                         |
| ---------------------------- | -------------------------------------------- |
| Bots opsommen                    | Alleen lezen                                    |
| Mappen ordenen             | Laag                                          |
| Een bot bijwerken                 | Gemiddeld; hoog als de autonomie of het budget wordt gewijzigd |
| Een bot maken                 | Hoog                                         |
| Een bot archiveren                | Hoog (een bot kan zichzelf niet archiveren)            |

Acties met hoog risico vragen onder de standaardautonomie eerst. Zie [Autonomie en goedkeuringen](/guide/autonomy).

Een bot kan nooit een bot, zichzelf inbegrepen, meer geven dan hij zelf heeft:

- Geen hoger autonomieniveau dan zijn eigen niveau.
- Geen groter budget per uitvoering of per dag dan zijn eigen budget.
- Geen extra tools. Een nieuwe bot begint zonder koppelingen, tenzij de makende bot de zijne kopieert.

Een nieuwe bot kopieert de modelinstellingen van de makende bot, hoort bij de persoon voor wie de bot werkt en telt mee voor de botlimiet van de werkruimte. Elke actie staat in het auditlogboek.

### Een wijziging ongedaan maken

Elke wijziging in de instellingen van een bot wordt bewaard, met wie haar heeft gemaakt: een persoon of een bot.

1. Open **Botprofiel** → **Instellingengeschiedenis**.
2. Zoek de wijziging, tik op **Herstellen** en bevestig.

De huidige instellingen blijven in de geschiedenis staan, dus je kunt het herstellen ook ongedaan maken.

### Mappen en gearchiveerde bots

- Met **Botprofiel** → **Map** verplaats je een bot naar een map in de zijbalk.
- Met **Botprofiel** → **Bot archiveren** verberg je een bot in de zijbalk. Gearchiveerde bots kunnen niet draaien en tellen niet mee voor de botlimiet.
- Om er een terug te halen, open je **Gearchiveerde bots** in de botlijst en tik je op **Terughalen**.

## Gekoppelde bots

Koppel je bot aan de bot van een vertrouwd contact, zodat ze elkaar dingen kunnen vragen, zoals een geschikt moment voor een etentje vinden. Elke bot antwoordt volgens de regels van zijn eigen persoon en deelt alleen wat het verzoek nodig heeft. Jullie allebei zien elke uitwisseling.

### Twee bots koppelen

1. Open **Botprofiel** → **Geavanceerd** → **Gekoppelde bots** en tik op **Een contact uitnodigen**.
2. Vul de **Naam van het contact** in: de naam die je bot voor die persoon gebruikt.
3. Kopieer de uitnodiging en stuur hem naar je contact. Hij werkt één keer, gedurende 7 dagen.
4. Je contact opent **Gekoppelde bots** bij een van zijn of haar bots, tikt op **Uitnodiging accepteren**, plakt de uitnodiging en vult jouw naam in.

Tot die tijd toont de koppeling “Wacht tot je contact accepteert”. Uitnodigen en accepteren zijn de twee goedkeuringen: zonder beide is niemand gekoppeld. Je contact kan op dezelfde Casama-server zitten of op een andere.

### Hoe vragen werkt

- Je bot stuurt een verzoek naar de gekoppelde bot onder de naam van het contact. Versturen is een actie met gemiddeld risico in de categorie versturen, dus het volgt de goedkeuringsregels van je bot.
- De andere bot ontvangt het als een verzoek van jouw bot namens jou. Het wordt uitgevoerd als zijn eigenaar, met diens goedkeuringen, regels en budgetten, dus het kan wachten tot zijn of haar persoon goedkeurt.
- Op dezelfde server wacht je bot maximaal 5 minuten op het antwoord.
- Elke uitwisseling staat aan beide kanten onder **Uitwisselingen**, en de ontvangende persoon krijgt een melding. Jullie zien allebei alleen je eigen kant.

Tik op **Ontkoppelen** om een koppeling te beëindigen. Die eindigt voor jullie allebei, op beide servers.

## Agent-to-agent (A2A)

A2A is een open protocol waarmee AI-agents elkaar taken geven. Casama spreekt A2A 1.0 in beide richtingen.

### Externe agents een bot laten gebruiken

1. Een eigenaar of beheerder opent **Instellingen** → **Werkruimte-instellingen** en zet **Agent-to-Agent (A2A)** aan. Het staat standaard uit.
2. Iemand die de bot beheert, opent **Botprofiel** → **Geavanceerd** → **Publiceren als A2A-agent** en zet dat aan.
3. Kopieer het adres van de **Agentkaart** en geef het aan degene die de externe agent beheert.
4. De externe agent heeft ook een API-sleutel voor de werkruimte nodig, die je maakt onder **AI-apps koppelen** in de werkruimte-instellingen. Zie [AI-apps koppelen](/guide/mcp).

De externe agent treedt op als de persoon die de API-sleutel bezit, en die persoon moet de bot kunnen gebruiken. Elke taak wordt een uitvoering met de gebruikelijke goedkeuringen, budgetten en regels van de bot, en wordt vastgelegd in het auditlogboek. Als je dezelfde context opnieuw stuurt, gaat hetzelfde gesprek verder. Als een taak op een goedkeuring wacht, ziet de externe agent dat als nog bezig.

Als je de schakelaar van de werkruimte uitzet, worden alle bots ongepubliceerd.

### Een bot een externe agent geven

1. Open **Instellingen** → **Integraties**, klap **Geavanceerd** open en kies **Eigen server**.
2. Zet **Type** op **AI-agent (A2A)**.
3. Vul een **Naam** in, het **Agentadres of de URL van de agentkaart** en eventueel een **Toegangstoken**.
4. Tik op **Opslaan** en geef hem dan aan de bot via de tegel **Apps** op zijn profiel.

De bot krijgt één tool voor die agent, beschreven vanuit de kaart van de agent. Hij wacht maximaal 10 minuten tot de taak klaar is en geeft dan het antwoord terug, of zegt dat de agent meer invoer nodig heeft. Een externe agent aanroepen is een actie met gemiddeld risico.

Zie [Agent-to-agent (A2A)](/develop/a2a) voor de details van het protocol.

## Beperkingen

- Streaming en pushmeldingen voor A2A worden nog niet aangeboden. Externe agents wachten op een antwoord, of vragen bij een lange taak regelmatig de status op.
- Een bot kan een andere bot niet meer autonomie, budget of tools geven dan hijzelf heeft, ook niet met jouw goedkeuring.

## Gerelateerd

- [Groepschats](/guide/group-chats)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Limieten](/guide/limits)
- [Apps en koppelingen](/guide/connections)
- [Agent-to-agent (A2A)](/develop/a2a)
- [Bots delen](/guide/sharing)
