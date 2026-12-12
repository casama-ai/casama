# CLI

`casama` is de opdrachtregelclient voor Casama. Hij praat met elke Casama-server: inloggen, werkruimtes en hun mensen beheren, modelsleutels en bots, chatten met een bot en hem zien werken, gesprekken, goedkeuringen, routines, taken, melders, geheugen, skills, plug-ins, apps, geheimen, kennis, kanalen, projecten, de Bibliotheek en facturering lezen en beheren, bij de computer van een bot komen, routines en skills als bestanden verplaatsen en je eigen server draaien. Elke opdracht kan JSON printen voor scripts.

## Installeren

### Homebrew (macOS en Linux)

```sh
brew install stackwares/tap/casama
```

### Releasebestanden

Elke CLI-release op [GitHub](https://github.com/casama-ai/casama-releases/releases) (getagd `cli-v<version>`) heeft een native binary voor elk platform, met een SHA-256-checksumbestand ernaast:

| Platform | Bestand |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

De binary is op zichzelf staand: je hebt geen Dart-runtime nodig.

### Vanuit de broncode

Met de [Dart SDK](https://dart.dev/get-dart) 3.13 of nieuwer en een kloon van de repository:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Verbinden en inloggen

De CLI praat met Casama Cloud (`https://api.casama.ai`) totdat je hem ergens anders heen wijst. Sla voor je eigen server het adres één keer op en log dan in:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` vraagt om je wachtwoord (of leest `CASAMA_PASSWORD`). Heeft je account inloggen in twee stappen, dan vraagt hij om de code uit je authenticator-app (of neemt `--code`, of `CASAMA_2FA_CODE`). Met `--magic-link` mailt hij je een eenmalige code en vraagt hij je die in te typen, in plaats van een wachtwoord te gebruiken. In een script log je met een code in twee runs in: `casama login -e <email> --magic-link </dev/null` verstuurt de e-mail en stopt (er is geen code op de invoer), daarna logt `casama login -e <email> --magic-code <code>` in zonder opnieuw te mailen.

De meeste opdrachten werken in één werkruimte. Stel een standaard in, zodat je niet elke keer `--org` hoeft mee te geven:

```sh
casama org list
casama org use acme
```

### Waar instellingen staan

| Bestand | Wat erin zit |
| --- | --- |
| `~/.config/casama/config.json` | Het opgeslagen `api_url` en de standaard-`org` |
| `~/.config/casama/session.json` | Je sessie (toegangs- en vernieuwingstokens), alleen door jou te lezen |

Op Windows is de map `%APPDATA%\casama`. Zet `CASAMA_CONFIG_DIR` om een andere map te gebruiken, bijvoorbeeld een per server. De CLI vernieuwt de sessie zelf; `casama logout` verwijdert hem.

Het API-adres komt, in deze volgorde, uit: `--api`, `CASAMA_API_URL`, het opgeslagen `api_url` en ten slotte `https://api.casama.ai` (Casama Cloud). `casama config` toont het adres dat in gebruik is.

## Globale opties

| Optie | Betekenis |
| --- | --- |
| `--api <url>` | Basis-URL van de API voor deze opdracht |
| `--json` | JSON printen in plaats van tekst (zie [Scripten](#scripting-with-json)) |
| `--version` | De versie van de CLI printen |
| `-h`, `--help` | Help voor elke opdracht, ook `casama help <command>` |

Zet globale opties vóór de opdracht: `casama --json bot list`.

Veel opdrachten nemen `--org` (`-o`): een slug of ID van een werkruimte. Zonder die optie gebruiken ze de standaard van `casama org use`. Bots kunnen met hun ID of naam worden aangeduid (hoofdletterongevoelig).

Opdrachten die iets verwijderen, intrekken, resetten of geld uitgeven, zeggen alleen wat ze zouden doen, tenzij je `--yes` (`-y`) meegeeft. Met `--json` printen ze `{"would": ..., "confirm": "--yes"}`. Lange tekstopties (`--persona`, `--instructions`, `--notes` en dergelijke) accepteren `@file` om de tekst uit een bestand te lezen.

## Opdrachten

### Account en inloggen

| Opdracht | Wat het doet |
| --- | --- |
| `casama config [--api-url <url>]` | Toon het API-adres en de configuratiemap; met `--api-url` sla je het adres op |
| `casama signup --email <email> [--password <pw>]` | Maak een account aan. Stuurt de server een bevestigingsmail, bevestig dan en log in. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Inloggen. `-e` is een afkorting van `--email`. `--code` is de code voor inloggen in twee stappen; `--magic-code` is de eenmalige code uit de e-mail. |
| `casama logout` | De opgeslagen sessie vergeten |
| `casama whoami` | Je e-mailadres en je werkruimtes met je rol in elk |
| `casama pair` | Toon een QR-code die een telefoon als jou inlogt, op de server waar deze CLI naar wijst. Hij werkt één keer, vijf minuten lang. Deel hem niet: wie hem scant, is als jou ingelogd. |
| `casama account export [-o <file.zip>]` | Download alles wat je kunt zien als ZIP met JSON-bestanden (standaard `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Verwijder je account en de werkruimtes waarvan je de enige eigenaar bent, na een bedenktijd. Vraagt je je e-mailadres in te typen, tenzij je `--confirm` meegeeft. |

`--email` kan ook uit `CASAMA_EMAIL` komen, en `--password` uit `CASAMA_PASSWORD`.

`pair` werkt met elke server, ook Casama Cloud. Antwoordt de server alleen op je eigen computer of netwerk, dan zegt `pair` dat: een telefoon ergens anders heeft eerst [externe toegang](#self-hosting-selfhost) nodig (`casama selfhost remote on`).

### Werkruimtes: `org` en `invite`

| Opdracht | Wat het doet |
| --- | --- |
| `casama org list` | Je werkruimtes: slug, naam en rol |
| `casama org create <name> [--slug <slug>]` | Maak een werkruimte aan; jij wordt de eigenaar |
| `casama org use <slug or id>` | Stel de standaardwerkruimte voor andere opdrachten in |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Nodig iemand uit voor de standaardwerkruimte, of voor `--org` (de rol is standaard `member`) |
| `casama invite accept <token>` | Sluit je aan bij een werkruimte met een uitnodigingstoken |
| `casama org members` | De mensen in de werkruimte en hun rollen |
| `casama org invites` | Openstaande uitnodigingen per e-mail |
| `casama org invite-resend <invite id>` | Verstuur een openstaande uitnodigingsmail opnieuw |
| `casama org invite-revoke <invite id> [--yes]` | Annuleer een openstaande uitnodiging |
| `casama org invite-batch <file> [--role member\|admin]` | Nodig veel mensen uit met een bestand met e-mailadressen |
| `casama org invite-links` | Uitnodigingslinks waarmee mensen zich kunnen aansluiten |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Maak een uitnodigingslink |
| `casama org invite-link-delete <link id> [--yes]` | Zet een uitnodigingslink uit |
| `casama org requests` | Mensen die wachten om zich aan te sluiten via een link die goedkeuring vraagt |
| `casama org request <request id> approve\|deny` | Keur een aanvraag om je aan te sluiten goed of af |
| `casama org rename <new name>` | Wijzig de naam van de werkruimte |
| `casama org settings [key=value ...]` | Toon de instellingen van de werkruimte, of wijzig er een paar |
| `casama org mcp-keys` | Sleutels waarmee andere tools via MCP bij de werkruimte komen |
| `casama org mcp-key-create <name>` | Maak een MCP-sleutel. De sleutel wordt één keer getoond. |
| `casama org mcp-key-delete <key id> [--yes]` | Trek een MCP-sleutel in; tools die hem gebruiken, stoppen met werken |
| `casama org git-sync` | Toon de Git-synchronisatie van de werkruimtebestanden |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Stel de Git-repository in waarmee de werkruimtebestanden synchroniseren, of wijzig die |
| `casama org git-sync-run` | Nu met Git synchroniseren |
| `casama org git-sync-off [--yes]` | Verwijder de Git-synchronisatie-instelling |
| `casama org encryption` | Toon de versleutelingsstatus van de werkruimte. Sleutelwijzigingen kunnen alleen via de API. |

Alle `org`-opdrachten behalve `list`, `create` en `use` nemen `--org`. Heeft de server geen e-mailprovider, dan print `org invite` de regel `casama invite accept <token>` die je zelf naar de persoon stuurt.

### Modelsleutels: `credential`

Modelsleutels worden in de kluis van de server bewaard en nooit meer getoond. `key` is een alias voor `credential`.

| Opdracht | Wat het doet |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Voeg een sleutel toe. Vraagt erom (of leest `CASAMA_MODEL_KEY`) als `--key` ontbreekt. `--label` is standaard `Default`. |
| `casama credential list` | Sleutels in de werkruimte: id, provider, label, laatste 4 tekens en teststatus. Een ChatGPT-abonnement toont in plaats daarvan zijn account en status. |
| `casama credential test <id> [--model <model>]` | Controleer een sleutel met een aanroep van één token. Stopt met code 1 als dat mislukt. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Koppel je ChatGPT-abonnement in de browser, zodat je bots erop kunnen draaien in plaats van op een API-sleutel. Alleen jij kunt het abonnement gebruiken. `--no-browser` print alleen de link. |
| `casama credential remove <id>` | Verwijder een sleutel (een ChatGPT-login wordt eerst ingetrokken) |

`add`, `list` en `chatgpt` nemen `--org`. `--provider` is een van: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Geef bij `openai_compatible` `--base-url` mee (bijvoorbeeld `http://localhost:11434/v1`); de sleutel is optioneel. Koppel `chatgpt` met `credential chatgpt`, niet met `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Bots: `bot`

| Opdracht | Wat het doet |
| --- | --- |
| `casama bot list` | Bots die je kunt gebruiken: id, naam, status, primair model en zichtbaarheid |
| `casama bot create <name> --credential <id> [options]` | Maak een bot aan |
| `casama bot show <bot>` | Model, autonomie, budget, zichtbaarheid en persoonlijkheid van een bot |
| `casama bot export <bot> [--out <file>] [--memories]` | De bot als deelbaar bestand. Zonder sleutels, en herinneringen alleen met `--memories`. Print het, tenzij `--out` is opgegeven. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Maak een bot aan uit een bestand dat door `bot export` is gemaakt. Herinneringen en routines gaan mee, tenzij je ze uitzet. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Maak een link waarmee iemand anders een kopie van de bot kan toevoegen. Werkt standaard 30 dagen (1 tot 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Toon de proactieve tussentijdse berichten van de bot, of wijzig ze: het tijdstip van de dagelijkse briefing, hoe vaak er wordt gescand (1 tot 24 uur) en het maximum aan uitgaven per dag (tot 100) |
| `casama bot starters <bot>` | De voorgestelde eerste berichten voor de lege chat van de bot |

Opties voor `bot create`:

| Optie | Betekenis |
| --- | --- |
| `-k`, `--credential <id>` | Modelsleutel voor de modellen van de bot (verplicht) |
| `-m`, `--model <model>` | Primair model. Standaard het standaardmodel van de server voor de provider van de sleutel, of, als dat er niet is (een ChatGPT-abonnement, een eigen endpoint), het eerste model dat de sleutel toont. |
| `--fallback <model>` | Een terugvalmodel op dezelfde sleutel; herhaal voor meer, in volgorde |
| `--cheap-model <model>` | Een goedkoper model voor samenvattingen, geheugen en tussentijdse berichten. Zonder dit gebruiken samenvattingen en geheugen het kleine model van de provider (met het primaire model als terugval) en gebruiken tussentijdse berichten het primaire. |
| `--persona <text>` | Instructies, of `@file.md` om ze uit een bestand te lezen |
| `--autonomy <level>` | `ask_always`, `ask_risky` (standaard) of `autonomous` |
| `--private` | Alleen jij kunt de bot zien en gebruiken |
| `--run-budget <usd>` | Het meeste dat één uitvoering mag uitgeven |
| `--daily-budget <usd>` | Het meeste dat de bot per dag mag uitgeven |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Chat: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Met een bericht verstuurt `chat` het, streamt de uitvoering en stopt. Zonder bericht start hij een interactieve chat; een lege regel, `/exit` of `/quit` beëindigt hem. Elke aanroep start een nieuw gesprek en print de id ervan; geef `-c <id>` (`--conversation`) mee om er een voort te zetten.

Het antwoord gaat naar stdout. Toolstappen (`→ tool`, `✓ result`, `✗ error`), herinneringen, skills en de kostensamenvatting gaan naar stderr, zodat je het antwoord alleen kunt doorsturen:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

Druk in een terminal één keer op Ctrl+C om de uitvoering te annuleren, twee keer om te stoppen. (Op Windows stopt Ctrl+C de CLI zonder de uitvoering te annuleren; gebruik `casama runs cancel`.)

### Gesprekken: `chats`

| Opdracht | Wat het doet |
| --- | --- |
| `casama chats list <bot>` | De gesprekken van een bot, de nieuwste eerst |
| `casama chats show <conversation id> [--limit <n>]` | Print een gesprek: wie, wanneer en wat er werd gezegd. `-n` is een afkorting van `--limit`: alleen de laatste `n` berichten. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Download een gesprek (standaard Markdown). Print het, tenzij `--out` is opgegeven. |
| `casama chats rename <conversation id> <title>` | Geef een gesprek een nieuwe titel |
| `casama chats share <conversation id> [--stop]` | Maak een openbare alleen-leeslink; met `--stop` werkt de link niet meer |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Bewerk een verstuurd bericht. Het gesprek splitst zich daar en de bot antwoordt opnieuw. |
| `casama chats branch <conversation id> --from <message id>` | Schakel over naar de tak met een bericht (ontstaan door een bericht te bewerken) |
| `casama chats message-delete <conversation id> <message id> --yes` | Verwijder één bericht |
| `casama chats delete <conversation id> --yes` | Verwijder een gesprek |
| `casama chats clear <bot> --yes` | Verwijder alle gesprekken van een bot |

`list` en `clear` nemen `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Uitvoeringen: `runs`

| Opdracht | Wat het doet |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Stream de gebeurtenissen van een uitvoering tot hij eindigt, beginnend na `seq` (standaard 0) |
| `casama runs cancel <run id>` | Annuleer een uitvoering en de hulpuitvoeringen die hij startte |
| `casama runs show <run id>` | Eén uitvoering: status, bot, timing en kosten |
| `casama runs usage <run id>` | Wat een uitvoering gebruikte en wat het kostte |

`runs watch` haalt gebeurtenissen in die je hebt gemist, volgt dan live en verbindt zichzelf opnieuw als de verbinding wegvalt.

### Goedkeuringen: `approvals`

| Opdracht | Wat het doet |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Goedkeuringen waar bots om vragen (standaard `pending`) |
| `casama approvals approve <approval id> [--always]` | Sta toe wat een bot wil doen; `--always` staat die tool ook voortaan toe |
| `casama approvals deny <approval id>` | Weiger het |

### Routines: `routines`

| Opdracht | Wat het doet |
| --- | --- |
| `casama routines list [--bot <bot>]` | Routines in de werkruimte, of die van één bot |
| `casama routines show <routine id>` | Eén routine: schema, status en instructies |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Maak een routine voor een bot |
| `casama routines edit <routine id> [options]` | Wijzig een routine. Alleen de opties die je meegeeft, veranderen. |
| `casama routines run <routine id> [--watch]` | Voer een routine nu uit; met `-w` wordt de uitvoering gestreamd tot hij eindigt |
| `casama routines delete <routine id> --yes` | Verwijder een routine |

Opties voor `routines create` en `routines edit`:

| Optie | Betekenis |
| --- | --- |
| `--name <name>` | Naam van de routine |
| `--schedule <cron>` | Cron-schema, zoals `"0 9 * * 1-5"` (op werkdagen om 9 uur) |
| `--at <time>` | Voer in plaats daarvan één keer uit op dit tijdstip, zoals `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Wat de bot moet doen, of `@file` |
| `--timezone <zone>` | IANA-zone, zoals `Europe/Berlin` |
| `--ends-at <date>` | Stoppen na deze datum |
| `--max-runs <n>` | Stoppen na dit aantal uitvoeringen |
| `--notify`, `--no-notify` | Je een melding sturen als het klaar is |
| `--enable`, `--disable` | Alleen bij `edit`: zet de routine aan of uit |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Taken: `tasks`

| Opdracht | Wat het doet |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Taken in de werkruimte. Afgeronde taken blijven verborgen, tenzij je `--all` meegeeft. `-s` is een afkorting van `--status`. |
| `casama tasks add <title> [options]` | Een taak toevoegen |
| `casama tasks edit <id> [options]` | Een taak wijzigen. Alleen de opties die je meegeeft, veranderen. |
| `casama tasks done <id>` | Een taak als afgerond markeren |
| `casama tasks comment <id> <text>` | Een opmerking toevoegen |
| `casama tasks comments <id>` | De opmerkingen bij een taak tonen |
| `casama tasks delete <id> --yes` | Een taak en de bijbehorende opmerkingen verwijderen |

Opties voor `tasks add` en `tasks edit`:

| Optie | Betekenis |
| --- | --- |
| `--title <title>` | Alleen bij `edit`: nieuwe titel |
| `--bot <bot>` | Geef de taak aan deze bot (naam of id) |
| `--due <date>` | Deadline, zoals `2026-12-01` |
| `--notes <text>` | Details, of `@file` |
| `--status <status>` | `todo` (standaard bij `add`), `in_progress`, `in_review`, `blocked` of `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` of `none` |
| `--label <label>` | Alleen bij `add`: een label; herhaal voor meer |
| `--done` | Alleen bij `edit`: markeer als afgerond |

### Melders: `watchers`

Een melder controleert een pagina en wekt een bot als die verandert.

| Opdracht | Wat het doet |
| --- | --- |
| `casama watchers list <bot>` | De melders van een bot |
| `casama watchers add <bot> <url> [options]` | Een pagina in de gaten houden |
| `casama watchers edit <id> --pause\|--resume` | Even niet meer controleren, of weer beginnen |
| `casama watchers delete <id> --yes` | Een melder stoppen en verwijderen |

Opties voor `watchers add`:

| Optie | Betekenis |
| --- | --- |
| `--name <name>` | Een naam voor de melder (standaard: het adres) |
| `--anchor <text>` | Vergelijk vanaf deze tekst (een label vlak voor het deel dat telt) |
| `--chars <n>` | Hoeveel tekens na het ankerpunt er worden vergeleken |
| `--condition <words>` | Wat telt als een verandering die de moeite waard is om de bot voor te wekken, in woorden |
| `--every <minutes>` | Controleer om de zoveel minuten |
| `--where server\|mine` | `server` leest openbare pagina's; `mine` leest pagina's waarvoor je bent ingelogd in je eigen browser |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Geheugen: `memory`

| Opdracht | Wat het doet |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | De herinneringen van een bot, vastgezette eerst (gemarkeerd met `*`). `-s` is een afkorting van `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | De tekst van een herinnering wijzigen, of hem vastzetten zodat hij altijd onthouden blijft |
| `casama memory delete <bot> <memory id> --yes` | Een bot één herinnering laten vergeten |
| `casama memory import <bot> <file or -> [--dry-run]` | Herinneringen opslaan uit het antwoord dat een andere assistent op `import-prompt` gaf; `-` leest de standaardinvoer. `--dry-run` toont wat er zou worden opgeslagen en slaat niets op. |
| `casama memory import-prompt` | Een prompt afdrukken om in een andere assistent (ChatGPT, Claude) te plakken, zodat die opsomt wat hij over je weet |

### Gebruik: `usage`

| Opdracht | Wat het doet |
| --- | --- |
| `casama usage [--period day\|month]` | Kosten en tokens per bot sinds het begin van de dag of maand (standaard `month`). Computertijd die geen bot heeft gebruikt, staat op een eigen regel. |

### Computers: `computer`

Elke `computer`-opdracht behalve `status` werkt op één computer: `--computer <id>` (`-c`), of de teamcomputer van de werkruimte als je die weglaat. Ze nemen allemaal `--org`.

| Opdracht | Wat het doet |
| --- | --- |
| `casama computer status` | Computers in de werkruimte: id, naam, status, profiel en laatste activiteit |
| `casama computer start` | De computer starten, of uit de slaapstand halen |
| `casama computer stop` | De bestanden opslaan en de computer in slaapstand zetten |
| `casama computer shell` | Een interactieve terminal erin openen; typ `exit` om te sluiten |
| `casama computer files ls [path]` | De inhoud van een map tonen |
| `casama computer files get <path> [-O <local file>]` | Een bestand downloaden naar stdout, of naar een bestand met `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Een bestand uploaden |
| `casama computer files rm <path>` | Een bestand verwijderen |
| `casama computer checkpoints` | Herstelpunten, nieuwste eerst |
| `casama computer restore <checkpoint id>` | Teruggaan naar een herstelpunt. Dit vervangt de bestanden van de computer. |
| `casama computer checkpoint [--label <name>]` | Nu een herstelpunt maken (standaardlabel `Saved from the CLI`) |
| `casama computer restart` | In slaapstand zetten en opnieuw starten. Bestanden blijven bewaard. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Terugzetten naar een schoon systeem, met behoud van je bestanden. `--erase` maakt ook de thuismap leeg, zoals bij een nieuwe computer. Eerst wordt een herstelpunt opgeslagen, tenzij je `--no-checkpoint` gebruikt. |
| `casama computer update [--force] [--yes]` | Nu opnieuw starten op het nieuwere systeem. Bestanden blijven bewaard; geopende vensters en programma's sluiten. `--force` start ook opnieuw terwijl er een opdracht draait. |
| `casama computer processes` | Programma's die op de computer draaien |
| `casama computer kill <pid>` | Een programma stoppen via de PID (zie `processes`) |
| `casama computer screenshot [-O <file>]` | Een afbeelding van het scherm opslaan (standaard `screenshot.png`) |
| `casama computer vitals` | CPU-, geheugen- en schijfgebruik op dit moment |
| `casama computer storage` | Gebruikte schijfruimte, per categorie |
| `casama computer storage-clean [--yes]` | Ruimte vrijmaken door caches en tijdelijke bestanden te verwijderen (nooit `~/workspace`) |
| `casama computer history` | Wat er met de computer is gebeurd, nieuwste eerst |
| `casama computer usage` | Computertijd en kosten van deze maand |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Zie [Computers](/guide/computers) voor wat de computer van een bot is.

### Skills: `skills`

| Opdracht | Wat het doet |
| --- | --- |
| `casama skills catalog [query]` | Skills die je kunt installeren; voeg woorden toe om te zoeken |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Een skill uit de catalogus of een skill van een GitHub-URL installeren. `--bot` installeert alleen voor één bot; `--gallery` betekent dat de id een galerij-id is. Een GitHub-skill toont eerst een voorbeeld; met `--yes` installeer je hem. |
| `casama skills stats <skill id>` | Hoe vaak een skill wordt gebruikt en hoe vaak hij werkt |
| `casama skills update <skill id> [--yes]` | De openstaande update van een skill tonen; met `--yes` pas je hem toe |

### Plug-ins: `plugins`

Plug-ins zetten skills en tools uit een Git-repository op een bot. Zie [Plug-ins](/develop/plugins).

| Opdracht | Wat het doet |
| --- | --- |
| `casama plugins list --bot <bot>` | De plug-ins die op een bot zijn geïnstalleerd |
| `casama plugins preview <git url> [--commit <sha>]` | Wat een plug-in zou installeren en waar hij bij kan |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Een plug-in installeren. Eerst wordt het voorbeeld getoond; met `--yes` installeer je. Een kale `--secret NAME` vraagt om de waarde. Met `--device` draait hij op je eigen computer. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Toon wat een update verandert; met `--yes` pas je hem toe |
| `casama plugins settings <plugin id> key=value...` | De instellingen van een plug-in wijzigen |
| `casama plugins remove <plugin id> --yes` | Een plug-in van zijn bot verwijderen |

### Apps: `apps`

| Opdracht | Wat het doet |
| --- | --- |
| `casama apps list [--connected]` | Apps die je kunt koppelen (Slack, GitHub, ...) en welke gekoppeld zijn; `--connected` toont alleen je eigen koppelingen, met hun id's |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Een app koppelen. Het inloggen opent in je browser en de opdracht wacht er maximaal 3 minuten op. De methode is standaard de beste die de app biedt; zonder `--api-key` wordt erom gevraagd. |
| `casama apps test <connection id \| app id \| name>` | Controleren of een koppeling werkt en de bijbehorende tools tonen |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Wijzig hoe riskant een tool is, zodat bots eerst vragen; herhaal `--risk` voor meer |
| `casama apps remove <connection> --yes` | Een app loskoppelen |

### Geheimen: `secrets`

Geheimen zijn API-sleutels en wachtwoorden die bots kunnen gebruiken. De CLI toont hun waarden nooit.

| Opdracht | Wat het doet |
| --- | --- |
| `casama secrets list` | Namen van geheimen en waar ze mogen worden gebruikt |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Een geheim opslaan. `--host` is een host waarnaar het mag worden gestuurd; herhaal voor meer. `--bot` beperkt het tot één bot (standaard: alle); herhaal voor meer. `--kind totp` slaat een seed voor tweestapsverificatie op. Zonder `--value` wordt erom gevraagd en wordt er niets getoond. |
| `casama secrets remove <id \| name> --yes` | Een geheim verwijderen |
| `casama secrets requests [--all]` | Geheimen waar bots je om vragen; met `--all` ook beantwoorde en verlopen verzoeken |
| `casama secrets fulfill <request id> [--value <secret>]` | Geef een bot het geheim waar hij om vroeg. Zonder `--value` wordt erom gevraagd. |
| `casama secrets decline <request id>` | Een bot nee zeggen |

### Kennis: `knowledge`

Kennisbronnen zijn websites, repositories en bestanden waarin bots kunnen zoeken.

| Opdracht | Wat het doet |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | De kennisbronnen van de werkruimte, of die van één bot |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Een bron toevoegen |
| `casama knowledge sync <id>` | Een bron nu opnieuw lezen |
| `casama knowledge remove <id> --yes` | Een bron en wat eruit is gelezen verwijderen |

Opties voor `knowledge add`:

| Optie | Betekenis |
| --- | --- |
| `-b`, `--bot <bot>` | Geef de bron alleen aan één bot (standaard: de hele werkruimte) |
| `--url <url>` | Een website om te lezen |
| `--max-pages <n>` | Aantal pagina's dat van de website wordt gelezen |
| `--repo <url>` | Een GitHub-repository-URL |
| `--sync-every-hours <n>` | De repository zo vaak opnieuw lezen |
| `-f`, `--file <file>` | Een bestand om te uploaden; herhaal voor meer |
| `--integration <id>` | Een koppelings-id om uit te lezen, te gebruiken met `--documents` |
| `--documents <json>` | Een JSON-lijst van `{tool, args, title}`, of `@file` |

### Kanalen: `channels`

Kanalen zijn de plekken waar een bot bereikbaar is.

| Opdracht | Wat het doet |
| --- | --- |
| `casama channels list --bot <bot>` | De kanalen van een bot |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Een kanaal toevoegen. `<kind>` is `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` of `jira`. Elke optie mag je herhalen; een kale `--secret key` vraagt om de waarde. Gebruik voor Slack `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Een bot aan Slack koppelen. Hiermee wordt de installatiepagina van Slack geopend. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Een kanaal hernoemen, de toegestane afzenders vervangen, of het aan- of uitzetten |
| `casama channels events <id>` | Recente berichten van en naar een kanaal |
| `casama channels remove <id> --yes` | Een kanaal verwijderen |

### Projecten: `projects`

Een project heeft een doel, een plan en mijlpalen waar een leidende bot doorheen werkt.

| Opdracht | Wat het doet |
| --- | --- |
| `casama projects list` | De projecten van de werkruimte |
| `casama projects show <project id>` | Eén project met zijn plan en mijlpalen |
| `casama projects create <name> --bot <bot> [options]` | Een project starten onder leiding van een bot |
| `casama projects edit <project id> [options]` | Een project wijzigen. Alleen de opties die je meegeeft, veranderen. |
| `casama projects approve-plan <project id>` | Het voorgestelde plan goedkeuren zodat de bot aan de slag gaat |
| `casama projects signoff <project id> <milestone id>` | Een afgeronde mijlpaal accorderen |

Opties voor `projects create` en `projects edit`:

| Optie | Betekenis |
| --- | --- |
| `--title <title>` | Alleen bij `edit`: nieuwe naam |
| `--status <status>` | Alleen bij `edit`: `active`, `paused`, `cancelled` of `done` |
| `--goal <text>` | Waar het project voor is, of `@file` |
| `--done <text>` | Wanneer het als afgerond geldt, of `@file` |
| `--plan <markdown>` | Alleen bij `edit`: het plan, of `@file` |
| `--budget <usd>` | Bestedingslimiet in USD |
| `--deadline <date>` | Deadline, zoals `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Laat de bot doorwerken zonder te vragen |

### Bibliotheek: `library`

De Bibliotheek bevat de bestanden en pagina's die je bots hebben gemaakt.

| Opdracht | Wat het doet |
| --- | --- |
| `casama library list [options]` | Bestanden en pagina's die bots hebben gemaakt |
| `casama library show <id>` | Details van één bestand of pagina |
| `casama library download <id> [--out <path>]` | Een bestand of pagina op deze computer opslaan. `-O` is een afkorting van `--out`: een bestand of map (standaard: de naam van het item, in de huidige map). |
| `casama library duplicate <id>` | Een kopie maken |
| `casama library rename <id> <new title>` | Geef het een nieuwe titel |
| `casama library delete <id> --yes` | Verwijder het. Je kunt het 30 dagen herstellen, daarna is het weg. |
| `casama library restore <id>` | Haal iets terug dat in de afgelopen 30 dagen is verwijderd (zie `list --deleted`) |

Opties voor `library list`:

| Optie | Betekenis |
| --- | --- |
| `--project <id>` | Alleen dit project |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` of `file` |
| `-s`, `--search <words>` | De titels doorzoeken |
| `--bot <bot>` | Alleen wat deze bot heeft gemaakt |
| `--deleted` | Toon wat in de afgelopen 30 dagen is verwijderd |
| `--limit <n>` | Hoeveel, van 1 tot 100 |

### Facturering: `billing`

| Opdracht | Wat het doet |
| --- | --- |
| `casama billing show` | Abonnement, periode, plekken en credits |
| `casama billing usage` | Factureerbaar gebruik van deze maand en recente creditboekingen |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Start de checkout voor een abonnement (de periode is standaard `monthly`). Een wijziging van je abonnement kan kosten met zich meebrengen, dus zonder `--yes` meldt de opdracht alleen wat er zou gebeuren. De betaalpagina wordt geopend, tenzij je `--no-browser` gebruikt. |
| `casama billing portal [--no-browser]` | Open de pagina om betaalmethoden en facturen te beheren. Met `--no-browser` wordt alleen de link afgedrukt. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Routines en skills als bestanden: `files`

| Opdracht | Wat het doet |
| --- | --- |
| `casama files export <folder>` | De routines en skills van de werkruimte naar een map schrijven |
| `casama files import <folder> [--dry-run]` | Routines en skills maken en bijwerken vanuit een map. Stopt met code 1 als een bestand een fout had. |

Beide zijn voor beheerders van de werkruimte. `import` slaat bestanden en mappen over waarvan de naam met `.` begint (dus `.git` is veilig), verwijdert nooit iets en drukt `+` af voor aangemaakt, `~` voor bijgewerkt en `!` voor fouten. Zie [Routines en skills als bestanden](/develop/workspace-files) voor het formaat.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Sites en domeinen: `sites` en `domains`

| Opdracht | Wat het doet |
| --- | --- |
| `casama sites list` | De gepubliceerde sites van de werkruimte |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Zet een pagina op het web op `<name>.<sites zone>`; de pagina wordt openbaar |
| `casama sites unpublish <page id>` | Haal hem van het web; de pagina wordt weer privé |
| `casama domains list` | Domeinen en hun status |
| `casama domains show <domain>` | Hosts, statussen en de DNS-records om toe te voegen, met wat DNS nu laat zien |
| `casama domains connect <name> [--page <page id>]` | Een domein koppelen dat van jou is (beheerders) en de toe te voegen records afdrukken |
| `casama domains check <domain>` | DNS en het certificaat nu controleren |
| `casama domains disconnect <domain>` | Koppel het los; een gekocht domein blijft geregistreerd |

`<domain>` is een naam of een id. Een domein kopen, verlengen of verhuizen doe je in de app. Zie [Sites en domeinen](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Zelf hosten: `selfhost`

`selfhost` installeert en draait een [zelf gehoste](/self-hosting/) server met Docker Compose. Er is geen broncode voor nodig: `install` downloadt de release. Voer de andere opdrachten uit vanuit je installatiemap, of wijs ernaar met `--dir <path>` (of `CASAMA_SELFHOST_DIR`). `--dir` komt direct na `selfhost`: `casama selfhost --dir /srv/casama status`. Als toegang op afstand aan staat, nemen `up`, `down`, `status` en `logs` ook de Casama Link-connector mee (de service heet `connector`).

| Opdracht | Wat het doet |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Download de nieuwste release, schrijf de instellingen en geheimen weg, haal de images op en start de server |
| `casama selfhost update` | Een back-up maken, de nieuwste release installeren en de gezondheid controleren; gaat terug naar de vorige images als de controle mislukt |
| `casama selfhost license` | De licentie van de server bekijken, of er een geven. Zie [Licenties](/self-hosting/licenses) |
| `casama selfhost license personal` | Haal de gratis Persoonlijke licentie op met je Casama-account |
| `casama selfhost cloud-models on [--workspace <name>]` | Laat de bots van de server draaien op de modellen van Casama Cloud, betaald door een van je Casama-werkruimtes. Je moet met de CLI als beheerder bij de server zijn ingelogd |
| `casama selfhost cloud-models status` / `off` | Of de server de modellen van Casama Cloud gebruikt en wie betaalt; met `off` gaat elke bot terug naar de sleutel die hij eerder gebruikte |
| `casama selfhost up` | De stack starten |
| `casama selfhost down` | De stack stoppen; gegevens blijven bewaard |
| `casama selfhost status` | Services en hun gezondheid |
| `casama selfhost logs [service...] [-f]` | De laatste 200 logregels (standaardservices: `api` en `worker`); met `-f` volg je ze |
| `casama selfhost backup [options]` | Een back-up maken van de database, de Vault-sleutel, computerarchieven, de bestanden van de Bibliotheek en `.env` in een map met tijdstempel |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Een back-up terugzetten. Dit vervangt de huidige gegevens. |
| `casama selfhost remote on [options]` | Geef een server op je eigen computer een adres dat je telefoon kan bereiken, via Casama Link: geen domein, geen open poorten. Keur een code goed in een browser; de stack start opnieuw met het adres. |
| `casama selfhost remote off [-v]` | Terug naar alleen deze computer. De koppeling en het adres blijven bewaard voor de volgende keer. |
| `casama selfhost remote status` | Het adres, of het van buitenaf antwoordt en, zo niet, waar het stopt |
| `casama selfhost remote link [options]` | Koppel een server met een eigen domein aan Casama Cloud, zodat de meldingen ervan de apps uit de App Store en Google Play bereiken. Er wordt geen adres gemaakt. |

Opties voor `remote on` en `remote link`:

| Optie | Betekenis |
| --- | --- |
| `--name <name>` | Hoe je deze server noemt in Casama Cloud (standaard: de naam van deze machine) |
| `--relink` | Opnieuw koppelen, ook als deze server al een sleutel heeft |
| `--no-browser` | Alleen de link afdrukken; niet proberen een browser te openen |
| `-v`, `--verbose` | De uitvoer van het installatieprogramma tonen terwijl de server opnieuw start |
| `--cloud <url>` | Het adres van Casama Cloud, voor een cloud die je zelf draait (of `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Alleen bij `remote on`. Laat mensen die je hebt uitgenodigd een account maken terwijl toegang op afstand aan staat, of sluit aanmeldingen. Weggelaten: gesloten voor een nieuw adres, ongewijzigd voor een adres dat al aan staat. |

`remote on` heeft een draaiende stack nodig en je eigen account al op de server: toegang op afstand sluit aanmeldingen, en tot die tijd is het eerste account dat zich aanmeldt de eigenaar van de server. Maak het eerst aan in de app of met `casama signup`. Zie [Je server gebruiken op je telefoon](/self-hosting/remote-access) voor meer.

`install`-opties: `--domain` (openbaar domein met automatische HTTPS) of `--local` (alleen deze machine, gewoon HTTP). Zie [Installeren op een server](/self-hosting/server).

`backup`-opties:

| Optie | Betekenis |
| --- | --- |
| `--out <folder>` | Waar back-ups naartoe gaan (standaard `casama-backups`) |
| `--encrypt` | Elk bestand versleutelen met [age](https://age-encryption.org) |
| `--recipient <key>` | Een openbare age-sleutel (`age1...`) of openbare SSH-sleutel om voor te versleutelen; herhaal voor meer. Wordt ook gelezen uit `CASAMA_BACKUP_RECIPIENTS` (gescheiden door komma's). |
| `--keep <n>` | Alleen de nieuwste `n` back-ups in `--out` bewaren |
| `--keep-days <n>` | Back-ups ouder dan `n` dagen verwijderen. Samen met `--keep` verdwijnt een back-up pas als hij buiten allebei valt. |

Versleuteling vereist dat het programma `age` is geïnstalleerd. Een versleutelde back-up heeft `--identity` (je age-identiteitsbestand) nodig om te worden teruggezet. Een back-up zonder de Vault-sleutel kan worden teruggezet, maar opgeslagen geheimen (modelsleutels, app-logins) moet je opnieuw invoeren, tenzij de nieuwe machine de oorspronkelijke sleutel al heeft. Zie [Beheer](/self-hosting/operations) voor back-upschema's en upgrades.

### Een project starten: `init`

`init` zet een project op om op Casama te bouwen, met een `AGENTS.md` die je codeeragent de regels en beperkingen van het formaat vertelt, hoe hij zijn werk controleert en waar de documentatie staat. Het werkt offline en vereist geen aanmelding.

| Opdracht | Wat het maakt |
| --- | --- |
| `casama init plugin [folder]` | Een [Agent Plugins 1.0](/develop/plugins)-plug-in: `plugin.json`, `mcp.json` met een MCP-server in Node zonder afhankelijkheden in `server/`, een skill in `skills/<name>/`, een `README.md` en een GitHub-workflow die de plug-incontrole uitvoert |
| `casama init pack [folder]` | Een [pakket](/develop/packs): de plug-in hierboven plus `com.casama/` met een bot, een wekelijkse routine en één vraag |
| `casama init skill [folder]` | Eén [skill](/guide/skills): de map met een `SKILL.md` die naar de map is vernoemd |
| `casama init bot [folder]` | Een [botsjabloon](/develop/bot-templates), `<name>.casama-bot.json`, met een voorbeeldskill en een voorbeeldroutine |
| `casama init routine [folder]` | Een [routinebestand](/develop/workspace-files#routine-files), `<name>.md`, voor `casama files import` |

De map is standaard de huidige, en de naam standaard de naam van de map, in kleine letters met streepjes (`My Plugin` wordt `my-plugin`). Met `--name <name>` (`-n`) stel je die zelf in: voor een plug-in of skill moet het al een geldige naam zijn; voor een bot of routine is het de weergavenaam en krijgt het bestand daar zijn naam van. `init` overschrijft nooit een bestand tenzij je `--force` meegeeft; anders schrijft het niets en stopt het met code 1. Het toont de bestanden die het heeft geschreven en wat je daarna kunt doen.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Elke `AGENTS.md` verwijst naar [llms.txt](https://docs.casama.ai/llms.txt), de `.md`-versie van de betreffende pagina, de agentkit van Casama voor Claude Code (`/plugin marketplace add casama-ai/casama`, daarna `/plugin install casama-dev@casama`) en de docs-MCP-server op `https://api.casama.ai/mcp/docs`.

### Beginnen vanuit de galerij: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` schrijft een starterbot uit de galerij als [botsjabloon](/develop/bot-templates) (`<id>.casama-bot.json` en een `AGENTS.md`), waarbij elke installatievraag is ingevuld met het standaardantwoord. `casama init --from-gallery plugin/<id> [folder]` kopieert de map van een gecontroleerde galerijplug-in vanaf GitHub, op precies de commit die de galerij heeft gecontroleerd. De map is standaard de id van het item. Net als de andere `init`-opdrachten overschrijft het nooit een bestand tenzij je `--force` meegeeft. Vind id's met `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Pakketten: `packs`

[Pakketten](/develop/packs) brengen bots, skills, routines, apps en stijlen in één installatie naar een werkruimte.

| Opdracht | Wat het doet |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Toont wat een pakket meebrengt: bots, skills, routines, apps, stijlen, tools, vragen, geheimen en waar het bij kan |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Installeert het. Een link installeert de commit die het voorbeeld toont; een map op deze computer wordt als bestanden verstuurd. Antwoordt met 202 als een beheerder pakketten in die werkruimte moet goedkeuren |
| `casama packs list` | Geïnstalleerde pakketten |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Toont de nieuwere versie als diff; met `--yes` pas je die toe. Wat je zelf hebt bewerkt, blijft van jou, tenzij `--take` het noemt |
| `casama packs remove <pack id> [--delete-bots]` | Verwijdert het; de bijbehorende bots en wat je hebt bewerkt blijven staan, tenzij je anders aangeeft |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Zet bots om in een pakketmap, of in een deellink van 30 dagen. Regels die op sleutels lijken worden vermeld; `--share` weigert ze, tenzij je `--ignore-findings` gebruikt |

Ze nemen allemaal `--org` aan, zoals de andere werkruimteopdrachten.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### De galerij: `gallery`

| Opdracht | Wat het doet |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Zoekt in de [galerij](https://gallery.casama.ai) naar skills, apps, routines, bots, plug-ins, sets en stijlen. `--type` (`-t`) mag je meer dan eens opgeven: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Toont per treffer de soort en id, de beschrijving en de pagina. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Downloadt een kopie van de galerij voor een server zonder internet: elk catalogusbestand, `manifest.json`, `manifest.sig` en de bestanden van elk item. |

`mirror` controleert elk catalogusbestand aan de hand van de SHA-256 in `manifest.json`, en de bestanden van elk item aan de hand van de hash in het bijbehorende catalogusrecord, voordat het iets wegschrijft. Met een openbare sleutel (`--public-key`, of `CASAMA_GALLERY_PUBLIC_KEY`) controleert het ook `manifest.sig`, de Ed25519-handtekening van de catalogus, en weigert het een ontbrekende of onjuiste. Zonder sleutel meldt het dat de kopie niet op handtekening is gecontroleerd. `--json-only` slaat de itembestanden over. Serveer de map via HTTP en stel de `GALLERY_URL` van de server in op het adres ervan (zie [Configuratie](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Beide opdrachten vereisen geen aanmelding. Met `--gallery <url>` (of `CASAMA_GALLERY_URL`) wijs je ze, en `init --from-gallery`, naar een andere catalogus met dezelfde indeling.

## Scripten met JSON

Met `--json` toont een opdracht het resultaat als JSON op stdout, meestal de eigen antwoordbody van de API:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` en `runs watch` tonen één envelop met een uitvoeringsgebeurtenis per regel (JSON Lines), in dezelfde vorm als de [gebeurtenissen van de HTTP-API](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Fouten gaan naar stderr als `{"error": "<code>", "message": "..."}`. De code is de probleemcode van de API als die er is (`forbidden`, `run_finished`, ...), of een van de eigen codes van de CLI: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` en `http_<status>` (bijvoorbeeld `http_502`: de server antwoordde met een fout die geen probleembody was, vaak een proxy of een verkeerd adres). De nieuwere opdrachten voegen `file_not_found` toe (een `@file` of bestandsargument dat er niet is), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` vond geen adressen), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` en `connect_expired` (`apps connect`). `selfhost` voegt `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` en `no_account` toe, en `selfhost remote` geeft de codes van Casama Cloud door (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` voegt `file_exists` toe. `gallery` en `init --from-gallery` voegen `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` en `plugin_too_big` toe.
- Prompts (wachtwoord, tweestapscode) lezen eerst omgevingsvariabelen, zodat scripts nooit op invoer wachten: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Omgevingsvariabelen

| Variabele | Gebruikt voor |
| --- | --- |
| `CASAMA_API_URL` | API-adres, als `--api` niet is opgegeven |
| `CASAMA_CONFIG_DIR` | Configuratiemap in plaats van `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` voor `login` en `signup` |
| `CASAMA_PASSWORD` | Wachtwoord voor `login` en `signup` |
| `CASAMA_2FA_CODE` | Code voor inloggen in twee stappen voor `login` |
| `CASAMA_MODEL_KEY` | Sleutel voor `credential add` |
| `CASAMA_APP_KEY` | API-sleutel voor `apps connect --method api_key`, als `--api-key` niet is opgegeven |
| `CASAMA_SECRET_VALUE` | Waarde voor `secrets add` en `secrets fulfill`, als `--value` niet is opgegeven |
| `CASAMA_SELFHOST_DIR` | Installatiemap voor `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | age-ontvangers voor `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | Adres van Casama Cloud voor `selfhost remote`, als `--cloud` niet is opgegeven |
| `CASAMA_GALLERY_URL` | Galerijadres voor `gallery` en `init --from-gallery`, als `--gallery` niet is opgegeven |
| `CASAMA_GALLERY_PUBLIC_KEY` | Openbare sleutel waarmee `gallery mirror` `manifest.sig` controleert, als `--public-key` niet is opgegeven |

## Afsluitcodes

| Code | Betekenis |
| --- | --- |
| 0 | Gelukt |
| 1 | Een fout (getoond op stderr), een uitvoering die is mislukt (`chat`, `runs watch`), een falende sleutel (`credential test`), of bestanden met fouten (`files import`) |
| 64 | Onjuist gebruik: een ontbrekend argument of een onbekende optie |
| 130 | Je hebt tijdens een uitvoering twee keer op Ctrl+C gedrukt |

De meeste `selfhost`-opdrachten stoppen met de code van het programma dat ze hebben uitgevoerd (`docker`).

## Gerelateerd

- [HTTP-API](/develop/api): wat de CLI aanroept
- [Dart-SDK](/develop/sdk): de bibliotheek waarop de CLI is gebouwd
- [Routines en skills als bestanden](/develop/workspace-files)
- [Zelf hosten](/self-hosting/)
- [Computers](/guide/computers)
