# Coding agents

Een bot kan een codeertaak doorgeven aan een speciale coding agent (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code of [een die je zelf toevoegt](#add-your-own-agent)) en daarna terugmelden met een samenvatting, de bestanden die zijn gewijzigd en, bij cloudagents, een link naar een pull request. Gebruik het als een taak echt softwarewerk is, zoals een bug oplossen in een hele repository, en je liever een coding agent het laat doen dan de algemene tools van de bot.

## Waar de agent draait

Je kiest waar door het de bot te vragen (“gebruik Claude Code op mijn computer om …”). Er zijn drie plekken. Dit hangt niet af van **Werkt op**, behalve dat coding agents op je computer niet worden gebruikt als **Alleen de computer van de bot** is gekozen (zie [Waar een bot werkt](/guide/companion#where-a-bot-works)):

| Waar | Wat het gebruikt | Sleutels en logins | Agents |
| --- | --- | --- | --- |
| Je computer | Je eigen machine via de [desktop-app](/guide/companion) | Je eigen logins; er worden geen sleutels doorgegeven | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, je eigen agent |
| De computer van de bot | De [computer](/guide/computers) van de bot in een afgeschermde omgeving | Een API-sleutel uit een geheim met een naam | Claude Code, Codex en Cursor |
| Cloud | De cloudagents van Cursor, werkend op een GitHub-repository | Geheim `CURSOR_API_KEY` | Cursor |

## Een coding agent op je computer gebruiken

De agent werkt in je gedeelde mappen met je eigen logins, en de overlay op het scherm laat zien dat de agent bezig is.

1. Installeer de opdrachtregeltool van de agent op je computer en log erin in: `claude`, `codex`, `cursor-agent`, `pi`, `t3` van T3 Code of `kimi`.
2. Open in de desktop-app **Instellingen → Geavanceerd → Deze computer voor bots gebruiken**, sta de bot toe onder **Toegestane bots** en deel de projectmap onder **Gedeelde mappen**.
3. Controleer onder **Coding agents** of je agent in de lijst staat. Als je “Coding agents draaien als opdrachten, dus Opdrachten uitvoeren moet aan staan.” ziet, tik je op **Aanzetten**.
4. Als er **Toestaan** naast de agent staat, tik je er één keer op. Zie [Nieuwe agents hebben één keer Toestaan nodig](#new-agents-need-one-allow).
5. Vraag het de bot, bijvoorbeeld: “Gebruik Claude Code op mijn computer om de mislukte tests in `~/code/app` op te lossen.”

De app zoekt de agents op je `PATH` en in de gebruikelijke installatiemappen, zoals `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` en `~/.npm-global/bin`.

### T3 Code

T3 Code voert de taak uit als nieuwe thread in de T3 Code-app, zodat je kunt meekijken en daar kunt ingrijpen. Laat T3 Code open staan terwijl de bot werkt. De taak gebruikt het standaardmodel en de rechten van het project in T3 Code. Noem de map in je verzoek: als die nog geen deel van een T3 Code-project is, wordt hij als zodanig toegevoegd. Als T3 Code stopt om een vraag te stellen, vertelt de bot het je en beantwoord je die in die thread.

### Kimi Code

Kimi Code draait met `kimi -p <task> --output-format stream-json` en je eigen Kimi-login, alleen op je computer. Het bewerkt bestanden en voert opdrachten uit zonder te vragen, zoals Cursor en Pi, dus je gedeelde mappen en **Opdrachten uitvoeren** beperken het. Het heeft op elke computer één keer Toestaan nodig.

### Nieuwe agents hebben één keer Toestaan nodig

De lijst met coding agents van Casama komt uit de ondertekende galerij ([formaat](/develop/gallery-format#coding-agents)), dus nieuwe agents kunnen verschijnen zonder app-update. Claude Code, Codex, Cursor, Pi en T3 Code draaien zodra **Opdrachten uitvoeren** aan staat. Elke andere agent, zoals Kimi Code, heeft op elke computer ook één keer **Toestaan** nodig voordat een bot hem daar kan gebruiken: open **Coding agents** en tik op **Toestaan** naast de agent. Tot dan krijgt een bot die erom vraagt te horen dat jij op Toestaan moet tikken.

## Je eigen agent toevoegen

Als je een coding agent gebruikt die Casama niet in de lijst heeft, voeg je hem toe onder **Coding agents → Zelf toevoegen**:

| Veld | Wat je invult |
| --- | --- |
| Naam | Hoe jij en de bot de agent noemen, bijvoorbeeld “Aider”. |
| Opdrachtnaam | Het programma, zoals `aider`. Alleen de naam, nooit een pad. |
| Opdracht | De volledige opdracht, met `{task}` op de plek van de taak, bijvoorbeeld `aider --message {task} --yes`. Casama plaatst er aanhalingstekens omheen. Elke opdracht erin begint met de opdrachtnaam. Je kunt ook `{folder}` gebruiken, en `{result_file}` als de agent het antwoord naar een bestand schrijft. |
| Antwoord lezen | Het einde van de uitvoer; een JSON-regel met een veld `result`; een stroom JSON-regels; een JSON-veld dat je noemt; of geschreven naar een bestand. |
| Tijdlimiet | 1 tot 120 minuten. Standaard 30. |

Tik op **Test** voordat je opslaat. Dat vraagt de agent om op deze computer alleen het woord pong te antwoorden en toont wat er is afgedrukt, zodat je kunt controleren of de opdracht en de antwoordinstelling werken.

Je eigen agents hebben het label **Van jou**. Ze:

- draaien alleen op de computer waarop je ze hebt toegevoegd, en alleen voor jou;
- kunnen door niemand anders in de werkruimte worden gezien of gewijzigd, beheerders inbegrepen;
- hebben geen Toestaan nodig (je hebt ze zelf toegevoegd), maar hebben wel **Opdrachten uitvoeren** aan nodig.

## Een coding agent op de computer van de bot gebruiken

De eerste keer installeert de bot de opdrachtregeltool van de agent op zijn computer. De bot geeft de API-sleutel alleen door aan die ene opdracht, en de sleutel wordt uit de uitvoer weggelaten, zoals elk geheim.

1. Open **Instellingen → Geavanceerd → Geheimen** en voeg een geheim toe dat de bot kan gebruiken, genoemd naar de agent:

   | Agent | Naam van het geheim |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Vraag het de bot, bijvoorbeeld: “Clone `https://github.com/example/app` en laat Codex invoercontrole toevoegen aan het aanmeldformulier.”

Als het geheim ontbreekt, krijgt de bot te horen welk geheim hij moet toevoegen.

## Een Cursor-cloudagent gebruiken

De cloudagents van Cursor werken aan een GitHub-repository in de cloud van Cursor en kunnen een pull request openen als ze klaar zijn.

1. Voeg een geheim met de naam `CURSOR_API_KEY` toe in **Instellingen → Geavanceerd → Geheimen**.
2. Vraag het de bot met de URL van de repository, bijvoorbeeld: “Laat een Cursor-cloudagent issue 42 oplossen in `https://github.com/example/app` en een pull request openen.”

## Wat je terugkrijgt

De uitvoer van de agent stroomt tijdens het werk in de tijdlijn van de uitvoering. Als de agent klaar is, krijgt de bot:

- de samenvatting van de agent (het eindresultaat als de agent dat meldt, anders het einde van de uitvoer),
- de bestanden die sinds de start zijn gewijzigd, uit `git diff --stat`, inclusief wat de agent heeft gecommit,
- nieuwe bestanden die de agent heeft gemaakt en niet heeft gecommit,
- de branch waarop de agent werkte, als er een was opgegeven,
- bij cloudagents, de link naar de pull request.

Als je de uitvoering annuleert, stopt de agent, ook een cloudagent. Op een computer wordt het proces van de agent beëindigd, zodat de agent niet doorwerkt nadat je de uitvoering hebt gestopt.

## Opties die de bot kan instellen

| Optie | Betekenis |
| --- | --- |
| Map | De projectmap. Op je computer moet die in een gedeelde map staan. |
| Branch | Een branch om op te werken. Een bestaande branch wordt uitgecheckt zoals hij is; een ontbrekende wordt aangemaakt. Voor Codex op je computer worden de wijzigingen voor Codex op deze branch gecommit. |
| Repository | Alleen cloud: de URL van de GitHub-repository. Vereist voor cloudagents. |
| Een pull request openen | Alleen cloud: een pull request openen als de agent klaar is. |
| Timeout | 1 tot 120 minuten. Standaard 30 minuten op een computer en 60 minuten in de cloud. |

## Goedkeuringen en veiligheid

Een codeertaak doorgeven is een actie met gemiddeld risico, en met hoog risico als er een pull request kan worden geopend, dus het volgt de instellingen voor [autonomie](/guide/autonomy) en goedkeuring van je bot.

Hoeveel elke agent zelf mag doen, hangt af van waar hij draait:

- Op je computer draait Claude Code met `--permission-mode acceptEdits` en zijn eigen sandbox aan, zodat het bestanden kan bewerken en opdrachten kan uitvoeren (tests, git) zonder te vragen, terwijl de sandbox de schrijfacties binnen de projectmap houdt. Codex draait met `--sandbox workspace-write`, wat hetzelfde doet, behalve dat `.git` alleen-lezen blijft, zodat Codex niet kan committen. Als er een branch is genoemd, commit Casama de wijzigingen van Codex erop zodra Codex klaar is, alleen de bestanden die Codex heeft gewijzigd; bestanden die je al had gewijzigd voordat Codex begon, blijven zoals ze waren. Cursor draait met `--force`, en Pi zoals het is: geen van beide houdt opdrachten binnen het project, dus ze kunnen elke opdracht uitvoeren met de toegang van jouw gebruiker. Je gedeelde mappen en de toestemming **Opdrachten uitvoeren** van de desktop-app blijven gelden, en acties met hoog risico op je computer vragen altijd.
- Op de computer van de bot draait Claude Code met `--dangerously-skip-permissions` en Codex met `--dangerously-bypass-approvals-and-sandbox`, omdat de computer een sandbox is.

## Beperkingen

- Setup- en git-hulpopdrachten rond een coding agent (zoals het installeren van de CLI of het controleren van `git diff`) verlopen na 2 minuten. De uitvoering van de coding agent zelf gebruikt de timeout van 1–120 minuten hierboven (standaard 30 minuten op een computer, 60 in de cloud).
- Pi, T3 Code, Kimi Code en je eigen agents draaien alleen op je computer, met je eigen logins. Ze kunnen nog niet op de computer van de bot worden ingesteld.
- Gemini CLI, OpenCode en Cline staan nog niet in de lijst: ze hebben nog geen echte uitvoering doorstaan.
- Cloudagents zijn alleen van Cursor. Andere agents kunnen worden toegevoegd zodra ze een API publiceren om een taak te starten.
- Codex op de computer van de bot heeft een `OPENAI_API_KEY` nodig; inloggen met een ChatGPT-abonnement wordt daar nog niet ondersteund.
- Alleen cloudagents openen pull requests. Op een computer werkt de agent op een branch, en jij of de bot pusht die.
- De ondersteuning voor de cloudagents van Cursor is gebouwd op basis van de openbare documentatie van Cursor en getest tegen een stand-inservice, nog niet tegen Cursor zelf.

## Gerelateerd

- [Je eigen computer](/guide/companion)
- [Computers](/guide/computers)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Projecten en het ticketbord](/guide/projects)
- [Beperkingen](/guide/limits)
