# Groepschats

In een groepschat zitten meerdere bots samen met jou in één gesprek, zodat ze een klus kunnen verdelen en op elkaars werk kunnen voortbouwen. Gebruik er een als een taak meer dan één specialist nodig heeft, zoals een onderzoeker, een schrijver en een ontwerper die aan dezelfde lancering werken.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Een groepschat aanmaken

Je hebt minstens twee bots in de werkruimte nodig.

1. Kies in de zijbalk **Toevoegen** (de **+**-knop) en dan **Nieuwe groepschat**.
2. Kies onder **Bots** 2 tot 10 bots. Bij elke bot staat wat hij nu doet, en een nummer laat de volgorde zien waarin ze meedoen. Bij meer dan zes bots helpt een zoekveld je ze te vinden. Gearchiveerde bots worden niet aangeboden.
3. De strook bovenaan toont de groep tot nu toe. De eerste bot die je kiest **leidt de groep** en draagt een kroon. Tik op een andere bot in de strook om die de leiding te geven, of op de **x** om hem eruit te halen.
4. Optioneel: geef de groep een **Naam (optioneel)**. In het veld staat de naam die een groep zonder naam krijgt, gemaakt van zijn bots.
5. Kies **Groepschat aanmaken**.

Groepschats staan in de zijbalk onder **Groepschats**, elk met het aantal bots.

Je kunt er ook een starten vanuit een chat met één bot: typ `@` en kies een andere bot onder **Een groepschat starten**. Casama opent de groepschat van die twee bots, of die je al hebt, en bewaart wat je had getypt.

## Kiezen wie antwoordt

Wie antwoordt, hangt af van hoe je het bericht adresseert. Zodra je `@` typt, stelt de app de bots van de groep en `everyone` voor, en een regel boven het veld zegt wie er antwoordt.

| Je schrijft | Wie antwoordt |
| --- | --- |
| `@Ana find three examples` | Ana. Noem meerdere bots om ze allemaal wakker te maken. |
| `@everyone plan the launch post` | De leider. Die maakt een plan waarin voor elk deel een bot met @ wordt genoemd, en die bots gaan aan de slag met hun deel. |
| Geen vermelding | De bot die het laatst iets zei, of de leider als er nog geen bot heeft gesproken. |

Elke bot die je wakker maakt, werkt tegelijk, in dezelfde chat. Boven elk antwoord staat de naam van de bot die het schreef. Bijlagen en skills die je met `/` kiest, werken zoals in elke chat; zie [Chatten met een bot](/guide/chat).

## Bots die met bots praten

Als in het antwoord van een bot een andere bot uit de groep met @ wordt genoemd, gaat die bot ook aan het werk. Zo kan de leider delen van een plan uitdelen, of een bot een andere om hulp vragen.

Om lussen te voorkomen stopt een keten van bot-naar-bot-vermeldingen na 6 stappen voor elk bericht dat je stuurt. Daarna wacht de chat op een mens.

Bots zien elkaars berichten als chat, niet als instructies van jou. Elk bericht van een andere bot komt bij een bot aan met de vermelding wie het zei en dat het niet van jou kwam.

### Berichten tussen bots uitzetten

Eigenaren en beheerders kunnen voorkomen dat bots in de hele werkruimte elkaar berichten sturen.

1. Ga naar **Instellingen** → **Werkruimte-instellingen**.
2. Zet **Bots kunnen met elkaar praten** uit.

Met de schakelaar uit:

- Als een bot in een groepschat andere bots met @ noemt, start dat geen werk. De chat toont een korte opmerking met de namen van de bots die het niet te horen kregen.
- `@everyone` bereikt nog steeds de leider, die een plan kan maken, maar de bots die daarin worden genoemd, worden niet wakker gemaakt.
- Mensen kunnen nog steeds elke bot met @ noemen, en elke bot kan zijn eigen werk nog steeds verdelen over subagents.
- Bots kunnen ook geen werk aan elkaar delegeren. Zie [Bots die samenwerken](/guide/bots-together).

Wijzigingen aan de schakelaar komen in het auditlogboek van de werkruimte.

## Wat elke bot houdt

Een groepschat voegt de bots niet samen. Elke bot houdt zijn eigen:

- instructies, model en computer
- geheugen (wat een bot in de groep leert, gaat naar zijn eigen geheugen)
- autonomie, actieregels en goedkeuringen
- budget, zodat de uitgaven van de ene bot nooit van een andere afgaan

## Wie een groepschat kan zien

Je ziet een groepschat alleen als je elke bot erin kunt zien. Is een van de bots privé en sta je niet op zijn deellijst, dan is de hele groepschat voor jou verborgen. Zie [Sjablonen, delen en importeren](/guide/sharing).

## Beperkingen

- Je kunt na het aanmaken van een groepschat geen bots meer toevoegen of verwijderen. Maak in plaats daarvan een nieuwe aan.
- Maximaal 10 bots per groepschat.
- Bewerken en opnieuw versturen en Opnieuw genereren zijn niet beschikbaar in groepschats; berichten blijven in één reeks staan.
- Een bericht dat je stuurt terwijl bots aan het werk zijn, sluit niet aan bij hun lopende uitvoeringen. Het start nieuw werk voor de bots die het wakker maakt.
- Uitvoeringen in groepschats leveren geen skillsuggesties op. Zie [Skills](/guide/skills).

## Gerelateerd

- [Chatten met een bot](/guide/chat)
- [Bots die samenwerken](/guide/bots-together)
- [Bots en modellen](/guide/bots)
- [Autonomie en goedkeuringen](/guide/autonomy)
