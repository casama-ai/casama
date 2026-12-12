# Skills

Een skill is een set instructies die een bot laadt als een taak erom vraagt, zoals je huisstijl voor rapporten of de stappen om een spreadsheet op te schonen. Skills houden de vaste instructies van een bot kort: de bot weet altijd welke skills hij heeft en leest de volledige tekst alleen als hij er een nodig heeft.

## Hoe skills werken

Bij elke uitvoering ziet een bot de naam en de beschrijving van één regel van elke ingeschakelde skill die hij kan gebruiken. Als een taak overeenkomt met een beschrijving, laadt de bot de volledige instructies van die skill. De chat toont dit als **Skill geladen …**. Bestanden die bij de skill horen, worden gekopieerd naar `~/skills/<name>/` op de computer van de bot, zodat zijn scripts daar kunnen draaien.

Een skill hoort bij de hele werkruimte, zodat elke bot hem kan gebruiken, of bij één bot.

Je kunt er ook voor zorgen dat een bot een skill gebruikt: typ `/` in het berichtveld en kies hem. Zie [Chatten met een bot](/guide/chat).

## Het skillformaat

Casama gebruikt de open indeling van Agent Skills, dus skills die zijn geschreven voor andere apps die haar lezen, werken hier ook. Een skill is een map met een bestand `SKILL.md` en, optioneel, andere bestanden:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` begint met front matter, gevolgd door de instructies in Markdown:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Veld of regel | Vereiste |
| --- | --- |
| `name` | Kleine letters, cijfers, `-` en `_`, beginnend met een letter of cijfer, maximaal 63 tekens. |
| `description` | Eén regel. Bots lezen die om te bepalen wanneer de skill van toepassing is, dus zeg wanneer je hem moet gebruiken. |
| Extra bestanden | Maximaal 60 bestanden, elk 1 MB en samen 5 MB. |
| Scripts | Draaien alleen op de computer van een bot, nooit op de server. |

## Een skill maken

1. Ga naar **Instellingen** → **Skills** en kies **Nieuwe skill**.
2. Vul **Naam (kleine letters, koppeltekens)**, **Beschrijving van één regel** en **Instructies (Markdown)** in.
3. Kies **Opslaan**.

Skills die hier worden gemaakt, horen bij de hele werkruimte. Gebruik de schakelaar naast een skill om hem voor elke bot uit te zetten zonder hem te verwijderen. Om een skill te wijzigen of te verwijderen, selecteer je hem en kies je **Opslaan** of **Skill verwijderen**.

Je kunt een bot ook een skill aanleren door de taak één keer te doen terwijl hij meekijkt. Zie [Aanleren door te laten zien](/guide/teach).

## Installeren uit de catalogus

Casama levert een catalogus met kant-en-klare skills in zeven categorieën: Werk (vergadernotities, vergaderingsvoorbereiding, weekrapport, e-mailconcepten, inbox sorteren, beslisnota’s, een dagelijks overzicht, featurespecificaties, pdf, Word en PowerPoint), Schrijven (proeflezen, toon herschrijven, socialemediaberichten, artikelschema’s), Onderzoek (onderzoeksbriefings, vergelijkingen, factchecks, documentsamenvattingen, een tweede controle van beweringen, concurrentiebriefings), Data (CSV opschonen met een opschoonscript, spreadsheetformules, grafieken, Excel, een HTML-dashboard), Geld (budgetten doornemen, facturen controleren), Bouwen (codereview, bugrapporten, SQL, controles van webapps, systematisch debuggen) en Leven (reizen, maaltijden, cadeaus, trainingen, een onderwerp uitleggen).

De catalogus komt uit de [open galerij](https://gallery.casama.ai/#skill), dus nieuwe en verbeterde skills komen zonder app-update binnen, en iedereen kan er een voorstellen via een pull request. Als de galerij niet bereikbaar is, wordt de kopie getoond die met Casama wordt meegeleverd.

1. Ga naar **Instellingen** → **Skills** en kies **Skillcatalogus**. De catalogus opent als eigen pagina.
2. Zoek, of filter op categorie. Kies een skill om de volledige instructies te lezen.
3. Kies **Installeren** en kies dan **De hele werkruimte** of één bot. Als er nog geen bots zijn, wordt hij meteen voor de hele werkruimte geïnstalleerd. Geïnstalleerde skills tonen een vinkje.

Eigenaren en beheerders van de werkruimte kunnen voor de hele werkruimte installeren. Mensen die een bot beheren, kunnen voor die bot installeren.

## Importeren vanuit GitHub

1. Ga naar **Instellingen** → **Skills** en kies **Importeren vanuit GitHub**.
2. Plak een link naar een map met een `SKILL.md` en kies dan **Voorbeeld**.
3. Bekijk `SKILL.md` en elk bestand in de map. Binaire bestanden worden als zodanig gemarkeerd.
4. Kies onder **Installeren voor** **De hele werkruimte** of één bot en kies dan **Installeren**.

Casama installeert precies de commit die je hebt bekeken, dus een wijziging die na je controle wordt gepusht, sluipt er nooit in. De skill krijgt het label van zijn repository.

Privérepositories hebben een geheim van de werkruimte nodig met de naam `GITHUB_TOKEN` dat is toegestaan voor `api.github.com`. Zie [Apps en koppelingen](/guide/connections).

### Een GitHub-skill bijwerken

1. Kies bij **Instellingen** → **Skills** op de skill **Op updates controleren**.
2. Als er een nieuwere commit is, bekijk je de regel-voor-regelwijzigingen in `SKILL.md` en de bestanden die zijn **Toegevoegd**, **Gewijzigd** en **Verwijderd**.
3. Kies **Bijwerken**. Anders zie je **Al helemaal bijgewerkt.**

## Skills die bots schrijven

Een bot kan een skill voor zichzelf opslaan, bijvoorbeeld nadat je hem door een taak hebt geleid, en de skills die hij heeft opgeslagen verbeteren. Skills die een bot opslaat, horen bij die bot en tonen **Opgeslagen door een bot**.

- Een bot kan alleen zijn eigen skills wijzigen. Skills van de werkruimte zijn voor beheerders om te wijzigen.
- Een skill opslaan of wijzigen is een actie met een gemiddeld risico. Als hij je goedkeuring nodig heeft (zie [Autonomie en goedkeuringen](/guide/autonomy)), toont de goedkeuringskaart de hele `SKILL.md` voor een nieuwe skill, of een regel-voor-regelverschil bij een wijziging.

## Skillideeën uit het eigen werk van een bot

Bots leren ook van hoe hun uitvoeringen verlopen en stellen skills voor die jij kunt goedkeuren.

- **Een nieuwe skill.** Als een bot een taak met succes uitvoert met minstens twee tools en geen skill, en hij vergelijkbare taken eerder minstens twee keer met succes heeft gedaan, schrijft hij van maximaal vier van die uitvoeringen een skill uit: een naam, een beschrijving, de stappen en de tools die hij gebruikte. Hij stelt elk idee één keer voor.
- **Een betere skill.** Als een uitvoering die een skill gebruikte mislukt, je de bot in je volgende bericht corrigeert (“nee…”, “eigenlijk…”, “dat klopt niet”), of je op zijn antwoord reageert met 👎, 😢 of een andere ongelukkige emoji, schrijft de bot de skill om en zegt wat er is veranderd. Een 👍 of ❤️ op een antwoord betekent dat het werkte, dus een “nee” erna wordt niet gezien als correctie van dat antwoord.

Zo bekijk je ideeën:

1. Je krijgt een melding. Tik bovenaan **Chats** op **Wacht op jou**. Ideeën verschijnen als kaarten, bijvoorbeeld “Anna stelt een skill voor: weekly-report” of “Anna stelt voor weekly-report te verbeteren”.
2. Lees de stappen, de tools die hij **Gebruikt**, of de regel-voor-regelwijziging.
3. Kies **Skill opslaan** of **Wijziging toepassen**, of **Negeren**.

Ideeën wachten op de eigenaar van de bot. Om ze zonder te vragen toe te passen, voeg je een actieregel toe die `skills.create` of `skills.update` van de bot toestaat. Zie [Autonomie en goedkeuringen](/guide/autonomy).

Skills van plug-ins worden op deze manier nooit gewijzigd.

## Bekijken hoe een skill het doet

Kies bij **Instellingen** → **Skills** op een skill **Hoe het gaat** om te zien hoe vaak hij is gebruikt, hoe vaak het goed ging, mislukkingen, correcties, het laatste probleem en **Eerdere versies**. Elke wijziging van een skill, door een persoon of een bot, bewaart de oude tekst.

## Skills als bestanden

Elke skill (en routine) kan als Markdown-bestanden worden geëxporteerd, overal worden bewerkt en weer worden geïmporteerd, of worden gesynchroniseerd met een GitHub-repository. Zie [Bestanden van de werkruimte](/develop/workspace-files).

## Beperkingen

- Skillideeën verschijnen onder **Wacht op jou** en als melding, niet als kaart in de chat.
- Bij het leren tellen alleen uitvoeringen mee sinds de functie op je server is gekomen; oudere geschiedenis telt niet.
- Uitvoeringen in groepschats leiden niet tot skillideeën.
- Zonder embeddings (een OpenAI API-sleutel of de gedeelde OpenRouter-sleutel van de server) worden vergelijkbare uitvoeringen alleen op gedeelde woorden gekoppeld.
- Skills van plug-ins worden samen met de plug-in beheerd. Zie [Plug-ins](/develop/plugins).

## Gerelateerd

- [Chatten met een bot](/guide/chat)
- [Aanleren door te laten zien](/guide/teach)
- [Bestanden van de werkruimte](/develop/workspace-files)
- [Plug-ins](/develop/plugins)
- [Autonomie en goedkeuringen](/guide/autonomy)
