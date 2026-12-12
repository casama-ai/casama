# Chatapps

Met chatapps kunnen mensen een bot bereiken via de berichtentools die ze al gebruiken: Telegram, e-mail, sms, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams en Discord. De bot antwoordt in dezelfde thread, en elk gesprek verschijnt ook in de Casama-app. Linear en Jira werken op dezelfde manier: wijs een issue aan de bot toe en hij antwoordt met een opmerking (zie [Een bot een Linear- of Jira-issue geven](#give-a-bot-a-linear-or-jira-issue)).

## De Telegram-bot van Casama

Op Casama Cloud heb je geen eigen Telegram-bot nodig. Casama draait er een voor iedereen, en je koppelt hem met één tik:

1. Open **Instellingen** → **Chatapps** → **Telegram koppelen**, of open een bot en ga dan naar **Botprofiel** → **Geavanceerd** → **Chatapps** → **Telegram-bot van Casama gebruiken**.
2. Telegram opent. Druk op **Start**. Doe dit met je eigen Telegram-account: de link koppelt de Telegram die hem opent aan jou.
3. De app toont **Telegram is gekoppeld**.

Of begin in Telegram: stuur [@casama_ai_bot](https://t.me/casama_ai_bot) het e-mailadres van je Casama-account. Casama mailt dat adres een link; open hem en tik binnen 15 minuten op **Koppelen**. De bot geeft hetzelfde antwoord, of het adres nu een account heeft of niet.

### Nieuw bij Casama?

Je kunt je aanmelden vanuit Telegram. Je hebt de app niet eerst nodig.

1. Stuur een bericht naar [@casama_ai_bot](https://t.me/casama_ai_bot) met je e-mailadres.
2. De bot zegt dat hij net een link naar je adres heeft gemaild. De link koppelt deze Telegram aan je Casama-account, of maakt er een aan als je nieuw bent, en werkt 15 minuten. De bot zegt hetzelfde, of het adres nu een account heeft of niet.
3. Open de link in de e-mail. Als je nieuw bent, toont de pagina wat er gaat gebeuren. Tik op **Mijn account instellen**.
4. Casama maakt je account, een eerste werkruimte (“ruimte van Ana”) en een eerste bot genaamd Casama, en koppelt deze Telegram aan jou. Begin meteen te chatten in Telegram.

Alleen de link openen verandert niets, dus een mailscanner kan niets instellen. Om de apps later te gebruiken, log je in met hetzelfde e-mailadres ([casama.ai/download](https://casama.ai/download)).

Zolang de wachtlijst van Casama Cloud aan staat, zet een tik op de link zonder uitnodiging je adres in plaats daarvan op de [wachtlijst](/guide/getting-an-invite). De bot laat het je weten: “Je staat op de wachtlijst van Casama.” Als je wordt toegelaten, stuurt hij je een bericht in Telegram. Stuur je e-mailadres opnieuw en hij stelt je account in.

Heb je een uitnodigingscode? Stuur hem als bericht naar de bot (een code van 6 tekens van een vriend, een code zoals SHOWHN-DEC8, of een eenmalige `XXXX-XXXX`-code), of open een `t.me/casama_ai_bot?start=CODE`-link. De bot zegt “Uitnodigingscode geaccepteerd”. Stuur daarna je e-mailadres. De code wordt een dag bewaard. Een code die op is, zet je nog steeds dicht bij de voorkant van de wachtlijst.

Je kunt 3 e-mails per uur aanvragen vanaf één Telegram-account en 3 per dag voor één adres. Wegwerpadressen krijgen geen e-mail.

Daarna:

- Je berichten gaan naar je chat **Algemeen** met de bot, dezelfde chat als in de app, zodat je op beide plekken kunt doorgaan. Antwoorden gaan alleen terug naar Telegram voor berichten die je vanuit Telegram stuurde.
- In Telegram verschijnen de knoppen **Goedkeuren** en **Weigeren** als de bot je OK nodig heeft. Uitvoeringen die vanuit Telegram zijn gestart, vragen altijd zoals gewoonlijk, ook als Volledige toegang in de werkruimte aan staat.
- Foto's, bestanden en spraakberichten werken in beide richtingen.
- Met meer dan één bot begin je een bericht met **@Naam** om het één keer naar een andere bot te sturen, of stuur je **/bots** om te wisselen. Elk antwoord begint dan met de naam van de bot.
- **/stop** stopt wat de bot doet. **/help** toont de opdrachten. **/disconnect** (of **Instellingen** → **Chatapps** → **Telegram ontkoppelen**) ontkoppelt hem; je chatgeschiedenis blijft staan.
- Eén Telegram-account hoort bij één Casama-account. Als je hem opnieuw koppelt vanuit een ander account of een andere werkruimte, wordt hij verplaatst.
- Mensen die niet zijn gekoppeld, krijgen een kort bericht over hoe ze kunnen koppelen of zich aanmelden, en verder niets.

Zelf gehoste servers kunnen hun eigen gedeelde bot draaien, met dezelfde aanmeldprocedure onder de eigen regels van die server (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` zet hem uit). Maak een bot met @BotFather en stel `TELEGRAM_HOSTED_BOT_TOKEN` en `TELEGRAM_HOSTED_WEBHOOK_SECRET` in (een willekeurige tekenreeks van 16 of meer tekens). Zonder die instellingen koppel je per bot je eigen bot, zoals hieronder.

## Mail Casama: get@casama.app

Op Casama Cloud kun je ook per e-mail beginnen. Schrijf over alles naar **get@casama.app**, vanuit elke mailapp. Je hoeft niets te installeren.

1. Casama antwoordt één keer, in dezelfde thread, met een knop **Mijn account instellen**.
2. Tik erop en tik dan op de pagina die opent op **Mijn account instellen**. Casama maakt je account, een eerste werkruimte en een bot genaamd Casama, en beantwoordt dan de e-mail die je stuurde.
3. Daarna schrijf je gewoon op elk moment naar get@casama.app. Mail van je adres gaat naar je chat Algemeen met Casama, dezelfde chat als in de app, en het antwoord komt per e-mail terug. Bestanden die je bijvoegt, gaan mee, en bestanden die de bot maakt, zitten als bijlage bij zijn antwoord.

Heb je al een Casama-account? Schrijf vanaf het e-mailadres ervan. Casama antwoordt dan met een knop **Koppelen**; tik er één keer op en dat adres is gekoppeld.

- **Een andere bot:** begin het onderwerp of de eerste regel met zijn naam, zoals `@Max what's on today?`.
- **Goedkeuringen:** als een bot je OK nodig heeft, wacht het verzoek in de app. Een e-mailantwoord met “ja” keurt niets goed.
- **Wie antwoord krijgt:** Casama schrijft alleen terug naar mail waarvan het verzendende domein de afzender bevestigt (SPF, DKIM of DMARC), nooit naar automatische antwoorden of mailinglijsten, en stuurt per adres maximaal één setupmail per dag (drie per week). Niemand kan Casama een adres laten mailen dat hij alleen heeft getypt.
- **Wachtlijst:** zolang de wachtlijst van Casama Cloud aan staat, zet de tik een nieuw adres op de wachtlijst. Casama mailt het een nieuwe link als je wordt toegelaten. Zet een uitnodigingscode in het onderwerp van je eerste mail om de rij over te slaan.
- **Stoppen:** antwoord `stop` op een van de e-mails van Casama, of schrijf naar support om het adres te ontkoppelen.

Zelf gehoste servers met gehoste mail kunnen hetzelfde aanbieden: stel `EMAIL_SIGNUP_NAME` in (bijvoorbeeld `get`) en eventueel `EMAIL_SIGNUP_DAILY_MAX` (setupmails per dag, standaard 300).

## WhatsApp (Personal Agent)

Koppel je eigen WhatsApp-account aan een bot met de eigen functie **Agents van derden** van WhatsApp ([WhatsApp-help](https://faq.whatsapp.com/1022679690578731/)) – zonder Meta Business-account, telefoonnummer-id of openbare webhook-URL:

1. Ga in WhatsApp naar **Instellingen** → **Agents** → **Een agent toevoegen**, geef hem een naam (en eventueel een foto) en tik op **Toevoegen**. *(Beschikbaar in ondersteunde landen; maximaal 5 agents per WhatsApp-account.)*
2. Open de chat van de nieuwe agent, tik op **Chatinfo** → **API-sleutel** en kopieer de sleutel.
3. Open in Casama de bot → **Botprofiel** → **Geavanceerd** → **Chatapps** → **WhatsApp koppelen**, plak de API-sleutel en tik op **WhatsApp koppelen**.
4. Stuur een bericht naar je nieuwe agent in WhatsApp.

Daarna:

- Alleen jij kunt je agent een bericht sturen (1-op-1-chat; geen groepen). Je berichten komen in de chat **Algemeen** van de bot, en antwoorden gaan alleen terug naar WhatsApp voor berichten die je vanuit WhatsApp stuurde.
- Foto's, audio, video's en documenten werken in beide richtingen (tot 5 MB voor afbeeldingen, 16 MB voor andere bestanden).
- Als een stap je goedkeuring nodig heeft, stuurt Casama je een pushmelding en een kort bericht in WhatsApp, zodat je het in de app kunt bekijken.
- Als je de sleutel in WhatsApp opnieuw genereert of WhatsApp opnieuw installeert, open je het WhatsApp-kanaal in **Chatapps** en tik je op **API-sleutel bijwerken**.
- **Privacyopmerking:** gesprekken met agents van derden worden namens de agent door Meta beheerd en zijn niet end-to-end versleuteld.

Heb je in plaats daarvan een zakelijk nummer voor meerdere klanten nodig? Tik op **+** in **Chatapps**, kies **WhatsApp** en schakel over naar **Business Cloud API (webhook)**.

## Casama in Messenger

Op Casama Cloud kun je ook de Facebook-pagina van Casama een bericht sturen in Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama zegt dat het een AI-assistent is en vraagt om je e-mailadres.

1. Stuur je e-mailadres in de chat. Casama mailt je een link die 15 minuten werkt: **Mijn account instellen** voor een nieuw adres, **Koppelen** voor een adres dat al een account heeft. Het antwoord in de chat is in beide gevallen hetzelfde.
2. Tik op de knop op de pagina die de link opent. Casama maakt zo nodig het account en koppelt je Messenger-account.
3. Je berichten gaan dan naar je chat Algemeen met je bot, en zijn antwoorden komen terug in Messenger. Foto's en bestanden werken in beide richtingen.

- Begin een bericht met **@Naam** om het één keer naar een andere bot te sturen.
- Goedkeuringen wachten in de app. Stuur **stop** of **disconnect** om te ontkoppelen.
- Messenger laat een pagina alleen antwoorden binnen 24 uur na je laatste bericht, dus tussentijdse berichten en waarschuwingen gaan niet naar Messenger.
- Eén Messenger-account hoort bij één Casama-account. Als je hem vanuit een ander account koppelt, wordt hij verplaatst.

Zelf gehoste servers kunnen hun eigen paginabot draaien: maak een Meta-app met het product Messenger, koppel een pagina en stel `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` en `MESSENGER_HOSTED_VERIFY_TOKEN` in (een willekeurige tekenreeks van 16 of meer tekens). Laat de webhook van de app verwijzen naar `https://<your server>/hooks/messenger/hosted` met dat verificatietoken, met een abonnement op `messages` en `messaging_postbacks`.

## Hoe het werkt

- Elke chatapp is gekoppeld aan één bot.
- Een bot antwoordt alleen mensen op de lijst **Toegestane afzenders** van de chatapp. Berichten van anderen krijgen geen antwoord en worden in de **Activiteit** van de chatapp vastgelegd als “Genegeerd: niet op de lijst met toegestane afzenders”.
- Elke externe thread wordt één Casama-gesprek, met de app en de afzender of het onderwerp als titel, zoals “Telegram: Ana”. Vervolgberichten in die thread zetten hetzelfde gesprek voort.
- Elk bericht bereikt de bot met ervoor waar het vandaan kwam, zoals `(Telegram, from Ana)`, en start een uitvoering. Als de bot iets zegt voordat hij aan het werk gaat (“Ben ermee bezig, ik snijd nu bij.”), gaat die regel meteen naar de thread; als de uitvoering klaar is, volgt het eindantwoord. E-mailthreads vormen de uitzondering: e-mail krijgt alleen het complete eindantwoord (met bestanden als bijlage), plus één korte “ben ermee bezig”-mail als een klus langer dan 60 seconden duurt.
- Als een app hetzelfde bericht twee keer aflevert (Slack probeert het bijvoorbeeld na een paar seconden opnieuw), beantwoordt de bot het één keer.
- Het gesprek hoort bij de persoon die de chatapp heeft gekoppeld, en uitvoeringen handelen namens die persoon. Die persoon ziet deze chats in de app.

## Een chatapp koppelen

Je moet de bot beheren om een chatapp te koppelen.

1. Open de bot en ga dan naar **Botprofiel** → **Geavanceerd** → **Chatapps**.
2. Tik op **Chatapp koppelen**.
3. Kies de **App** en geef de koppeling een **Naam**.
4. Plak de inloggegevens uit de ontwikkelaarsinstellingen van de app (zie de tabel hieronder). Ze worden versleuteld opgeslagen en nooit meer getoond.
5. Voeg onder **Toegestane afzenders** er één per regel toe: e-mailadressen (of `*@example.com` voor een heel domein), telefoonnummers of gebruikers-id's. Je kunt het leeg laten en later mensen toevoegen; tot die tijd antwoordt de bot niemand.
6. Tik op **Toevoegen**.
7. Casama toont het **Webhookadres**. Plak het in de webhookinstellingen van de app. Telegram is de uitzondering: Casama stelt zijn webhook voor je in.

| App       | Wat je plakt                                                                  | Waar de webhook heen gaat                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Bot-token** van @BotFather                                                   | Automatisch ingesteld                                          |
| E-mail     | **E-mailadres**, Resend-**API-sleutel** en het **Signing secret** van de webhook     | Een inkomende Resend-webhook voor ontvangen e-mail                |
| Sms       | Twilio-**telefoonnummer**, **Account SID** en **Auth token**                     | De webhook van het nummer voor inkomende berichten in Twilio            |
| Slack     | **Bot-token** en **Signing secret**                                            | Request-URL van Event Subscriptions, met een abonnement op `message.im`, `app_mention`, `reaction_added` en `reaction_removed` |
| WhatsApp  | **Phone number ID**, **Access token** en **App secret** uit de Cloud API      | Callback-URL van de Meta-webhook, met het **Verify token**       |
| Messenger | **Paginatoegangstoken** en **App secret**                                        | Callback-URL van de Meta-webhook, met het **Verify token**       |
| Feishu    | **App ID**, **App secret**, **Encrypt key** en **Verification token**          | De request-URL voor het eventabonnement van de app                   |
| iMessage  | Niets; kies je **Mac**                                                      | Geen                                                       |
| Microsoft Teams | De **App ID** en het clientgeheim (**App secret**) van de Azure-bot             | Het berichteneindpunt van de Azure-bot                         |
| Discord   | **App ID** (applicatie-id), **Public key** en **Bot-token**                   | De Interactions Endpoint URL van de applicatie                |
| Linear    | **De gebruikers-id van de bot in de tracker**, een **API-sleutel** en het **Signing secret** van de webhook | Een Linear-webhook voor issues en opmerkingen           |
| Jira      | **Site-adres (https://…)**, **E-mailadres van account**, **De gebruikers-id van de bot in de tracker**, een **API-sleutel** (API-token) en het **Signing secret** van de webhook | Een Jira-webhook voor aangemaakte issues, bijgewerkte issues en aangemaakte opmerkingen |

Voor WhatsApp en Messenger genereert Casama een **Verify token** voor de setup bij Meta en toont het één keer, direct nadat je hebt gekoppeld. Kopieer het dan.

De verzoeken van elke app worden gecontroleerd voordat er iets gebeurt: het geheime token van Telegram, de handtekening in Svix-stijl op e-mail, de handtekening van Twilio op sms, de ondertekende verzoeken van Slack, `X-Hub-Signature-256` van Meta, de verzoekhandtekening van Feishu, het ondertekende token van Microsoft bij Teams, de Ed25519-handtekening van Discord, `Linear-Signature` en `X-Hub-Signature` van Jira. Een verzoek dat de controle niet doorstaat, wordt geweigerd. Bij Feishu moet een encrypt key zijn ingesteld; Casama ontsleutelt de berichten.

::: tip
Weet je niet hoe de id van een afzender eruitziet? Koppel met een lege lijst **Toegestane afzenders** en vraag die persoon dan de bot een bericht te sturen. Het bericht verschijnt in **Activiteit** als genegeerd, met zijn of haar id. Tik erop op **Toestaan** om de persoon aan **Toegestane afzenders** toe te voegen.
:::

## Toegestane afzenders

De vergelijking is exact en negeert hoofdletters. `*@example.com` komt overeen met elk e-mailadres op dat domein.

| App       | Gebruik                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | De numerieke Telegram-gebruikers-id van de persoon                                  |
| E-mail     | Hun e-mailadres, of `*@example.com`                                |
| Sms       | Hun telefoonnummer in internationaal formaat, zoals `+13125550123`     |
| Slack     | Hun Slack-gebruikers-id                                                    |
| WhatsApp  | Hun WhatsApp-nummer zoals Meta het verstuurt: alleen cijfers, geen `+`            |
| Messenger | Hun paginagebonden afzender-id                                            |
| Feishu    | Hun open id                                                          |
| iMessage  | Het telefoonnummer of e-mailadres waarmee ze berichten sturen                    |
| Microsoft Teams | Hun Microsoft Entra-object-id                                  |
| Discord   | Hun Discord-gebruikers-id                                                  |
| Linear    | Hun Linear-gebruikers-id                                                   |
| Jira      | Hun Atlassian-account-id                                             |

Om de lijst later te wijzigen, tik je op het scherm **Chatapps** op de chatapp, bewerk je **Toegestane afzenders** en tik je op **Opslaan**.

Bij een chatapp voor je eigen e-mail worden toegestane afzenders vergeleken op de regel Van. De webhook van Resend bevat geen resultaten van afzendercontroles, dus Casama leest de resultaten die de API voor ontvangen e-mail meldt als het de inhoud ophaalt, en de bot meldt in Activiteit als het domein van de afzender niet kon worden bevestigd. Het [gehoste adres](/guide/bot-email) van een bot weigert onbevestigde mail in plaats van die alleen te markeren.

## Threads en antwoorden

| App       | Eén gesprek per                                         | Hoe het antwoord terugkomt                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Chat, of elk onderwerp in een groep met onderwerpen                   | Een bericht in dezelfde chat, in hetzelfde onderwerp |
| E-mail     | Afzender plus onderwerp (`Re:` en `Fwd:` worden genegeerd)           | Een antwoordmail met `Re:` en threadingheaders |
| Sms       | Telefoonnummer                                                 | Een sms                                |
| Slack     | Slack-thread                                                 | Een antwoord in die thread                        |
| WhatsApp  | Telefoonnummer                                                 | Een WhatsApp-bericht                            |
| Messenger | Afzender                                                       | Een Messenger-bericht                           |
| Feishu    | Chat                                                         | Een bericht in dezelfde chat                    |
| iMessage  | Handle                                                       | Een iMessage vanaf je Mac                     |
| Microsoft Teams | Teams-chat of kanaalgesprek                     | Een antwoord in hetzelfde gesprek              |
| Discord   | Kanaal                                                      | Een antwoord op de opdracht `/ask`, of een kanaalbericht na 15 minuten |
| Linear    | Issue                                                        | Een opmerking bij de issue                        |
| Jira      | Issue                                                        | Een opmerking bij de issue                        |

Antwoorden worden verstuurd in het eigen formaat van elke app, zodat vet, links, lijsten en code goed worden getoond in plaats van kale `**` en `#`: Telegram en e-mail krijgen opgemaakte tekst, Slack en WhatsApp hun eigen opmaaktekens, Jira zijn documentformaat, en sms, iMessage, Messenger en Feishu schone platte tekst met links geschreven als “tekst (url)”. Discord, Teams en Linear tonen Markdown zoals het is. Tabellen worden uitgelijnde tekst waar de app er geen heeft.

Terwijl de bot werkt, tonen Telegram en Messenger dat hij typt. In Telegram laat een 👀-reactie op je bericht zien dat het is aangekomen (Slack doet hetzelfde met een ogen-reactie).

Lange antwoorden worden in delen verstuurd, gesplitst bij een alinea, regel, zin of woord, zodat er niets wordt afgekapt. Elk deel past binnen de limiet van de app: 1.600 tekens bij sms, 2.000 bij Messenger en Discord, 4.096 bij Telegram en WhatsApp, 10.000 bij Feishu, 25.000 bij Teams, 39.000 bij Slack, 30.000 bij Jira en 50.000 bij Linear.

## Bestanden, foto's en spraakberichten

Bestanden gaan in beide richtingen, zoals in de Casama-app.

- **Van de bot:** afbeeldingen, video, audio en bestanden die een antwoord bevat, komen na de tekst in de chat, als foto's, video's en documenten waar de app die heeft. Dat geldt voor media die de bot maakt en bestanden van zijn computer waar het antwoord naar linkt. Bij één bestand en een kort antwoord gaat de tekst mee als bijschrift van het bestand. Een antwoord verstuurt maximaal 10 bestanden.
- **Als een app een bestand niet kan aannemen** (te groot, een type dat hij weigert, of meer dan 10), stuurt de bot in plaats daarvan een link ernaar, met naam en grootte. Sms verstuurt afbeeldingen tot 5 MB per mms en al het andere als link. Teams toont afbeeldingen tot 1 MB in de chat en verstuurt andere bestanden als links.
- **Naar de bot:** foto's, bestanden en spraakberichten die mensen sturen, worden bewaard zoals bijlagen in de app, zodat de bot een afbeelding kan bekijken of een pdf kan lezen. Elk bestand mag maximaal 25 MB zijn (de eigen limiet van Telegram voor bots is 20 MB), met maximaal 10 per bericht, en ze tellen mee voor de dagelijkse bijlageruimte (300 bestanden en 1 GB) van de persoon die de chatapp heeft gekoppeld. Een bestand dat niet kan doorkomen, bereikt de bot nog steeds als notitie met welk bestand en waarom. Stickers, locaties en contacten worden nog niet doorgegeven.
- **Spraakberichten** worden ook omgezet in tekst als de werkruimte kan transcriberen, zodat de bot antwoordt op wat er is gezegd.
- **Op Discord** geef je de slash-opdracht een optionele bijlageoptie om de bot een bestand te sturen.

De bot krijgt te horen in welke chatapp hij zit en dat zijn bestanden daar worden afgeleverd.

**Over links:** een bestandslink werkt voor iedereen die hem heeft, zonder in te loggen, gedurende 7 dagen. Hij gaat altijd alleen naar de chat waarvoor hij is gemaakt. Als je het bestand in Casama verwijdert, werken de links ervan niet meer.

Als een antwoord niet kan worden verstuurd, staat de fout bij de chatapp in de lijst en in zijn **Activiteit**.

## Reacties

Reacties gaan in beide richtingen in Telegram, Slack en WhatsApp:

- **Binnenkomend:** als iemand op de lijst met toegestane afzenders reageert op een bericht in de chatapp, verschijnt de reactie op dat bericht in de Casama-chat, onder zijn of haar naam in de chatapp. De bot ziet het de volgende keer dat hij in de chat werkt. Als je de reactie daar intrekt, wordt hij ook in Casama ingetrokken. Reacties op berichten die vóór deze functie zijn verstuurd, worden niet gekoppeld.
- **Uitgaand:** als de bot op een bericht reageert, wordt de reactie aan hetzelfde bericht in de chatapp toegevoegd. Telegram staat alleen zijn eigen set reactie-emoji toe: 😂 wordt verstuurd als 🤣 en 😮 als 😱, en een emoji waarvoor niets in de buurt komt, wordt daar niet verstuurd (hij verschijnt wel in Casama).

Opmerkingen per app:

- **Telegram:** in groepen bereiken reacties de bot alleen als hij beheerder is. Chatapps die zijn gekoppeld voordat er reacties waren, worden omgezet bij het volgende bericht dat binnenkomt.
- **Slack:** je eigen Slack-app heeft de scope `reactions:read` en de botevents `reaction_added` en `reaction_removed` nodig. De Slack-app van Casama vraagt erom; werkruimtes die hem eerder hebben geïnstalleerd, moeten hem opnieuw installeren.
- **WhatsApp:** reacties komen binnen als reactieberichten van WhatsApp; er is niets in te stellen.

Discord, Messenger, Teams, Feishu, iMessage, e-mail, sms, Linear en Jira geven geen reacties door.

## Bots die het eerste bericht sturen

Een bot kan via een van zijn chatapps een nieuw bericht starten, bijvoorbeeld om je te laten weten dat een lange klus klaar is. Hij kan alleen mensen op de lijst met toegestane afzenders van die chatapp een bericht sturen, en versturen is een actie met hoog risico, dus onder de standaardautonomie vraagt hij het eerst aan jou. Zie [Autonomie en goedkeuringen](/guide/autonomy).

## Routines op berichten

Een routine kan starten als er een passend bericht binnenkomt. Filter op chatapp, afzender (`*@example.com` werkt), onderwerp of berichttekst. Zonder afzenderfilter hoort een routine alleen mensen op de lijst met toegestane afzenders van de chatapp. Met een filter hoort hij ook die afzender als die niet op de lijst staat: een routine kan bijvoorbeeld elke factuur opslaan die een leverancier mailt, ook al kan de leverancier niet met de bot chatten. Een bericht dat een routine start, wordt niet ook beantwoord. Kies in het routinescherm **Berichten**. Zie [Routines](/guide/routines).

## Goedkeuringen in de chat

Als een uitvoering die vanuit Telegram, Slack of Discord is gestart je goedkeuring nodig heeft, wordt het verzoek ook in de chat geplaatst met de knoppen **Goedkeuren** en **Weigeren**. Alleen mensen op de lijst met toegestane afzenders van de chatapp kunnen erop drukken; de beslissing geldt als genomen door de persoon die de chatapp heeft gekoppeld, en de knoppen worden vervangen door wie het heeft goedgekeurd of geweigerd. De gebruikelijke melding en de kaart in de app werken nog steeds. In Telegram is er niets in te stellen: Casama vraagt Telegram zelf om de knopdrukken. In Discord komen de drukken binnen op dezelfde Interactions Endpoint URL als de opdrachten.

## Slack

In Slack kunnen mensen de bot rechtstreeks een bericht sturen of hem @noemen in een kanaal. De vermelding wordt verwijderd voordat de bot het bericht leest. Een ogen-reactie op het bericht laat zien dat het is aangekomen.

Als een uitvoering die vanuit een Slack-thread is gestart je goedkeuring nodig heeft, wordt het verzoek ook in die thread geplaatst met de knoppen **Goedkeuren** en **Weigeren**. Alleen mensen op de lijst met toegestane afzenders van de chatapp kunnen erop drukken; de beslissing geldt als genomen door de persoon die de chatapp heeft gekoppeld, en het bericht zegt dan wie het heeft goedgekeurd of geweigerd. De gebruikelijke melding en de kaart in de app werken nog steeds. Als je in plaats daarvan in de Casama-app beslist (of het verzoek verloopt), krijgt de thread een regel die dat zegt, zoals “Goedgekeurd in Casama door Oliver.” Stappen met hoog risico hebben in een chatapp nooit knoppen: die worden in Casama beslist.

Chatapps kunnen de kaarten die een bot in de Casama-app tekent niet tonen. Als het antwoord van een bot daar een kaart heeft, krijgt de chatapp in plaats daarvan de woorden ervan: de vraag, de opties met letters en wat je moet antwoorden.

Om de knoppen met je eigen Slack-app te gebruiken, zet je **Interactivity** aan in de instellingen van de Slack-app en stel je de request-URL in op het **Webhookadres** gevolgd door `/interact`. Geef het bot-token de scopes `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` en `reactions:write`, en neem een abonnement op de botevents `app_mention`, `message.im`, `reaction_added` en `reaction_removed`.

### De Slack-app van Casama installeren

Een server kan zijn eigen Slack-app draaien, zodat mensen Slack met één klik koppelen in plaats van een bot-token te plakken. Wie de server beheert, registreert de Slack-app en stelt `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` en `SLACK_SIGNING_SECRET` in. De adressen van de Slack-app zijn, op het openbare API-adres van de server:

| Slack-instelling              | Adres                |
| -------------------------- | ---------------------- |
| OAuth-redirect-URL         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| Request-URL voor Interactivity  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` geeft het inlogadres van Slack terug. Nadat je het in Slack hebt goedgekeurd, wordt de chatapp voor die bot gemaakt, met jou op de lijst met toegestane afzenders. Elke Slack-werkruimte praat via de app van de server met één Casama-bot; opnieuw installeren voor een andere bot van jezelf verplaatst hem. Als de werkruimte al met de bot van iemand anders praat (een ander account, of een collega), wordt de installatie geweigerd en verandert er niets: die persoon verwijdert eerst Slack uit de chatapps van zijn of haar bot. Zonder die instellingen antwoordt het verzoek dat de server geen Slack-app heeft, en koppel je je eigen Slack-app met een bot-token zoals hierboven. In de app is het **Toevoegen aan Slack** bovenaan de **Chatapps** van een bot. Een kant-en-klaar manifest voor een Slack-app staat in `infra/slack/` in de repository.

In eerste instantie mag alleen jij met de bot praten. Voeg de Slack-gebruikers-id's van collega's toe aan de lijst met toegestane afzenders, of open de chatapp en zet **Iedereen in deze Slack-werkruimte** aan: dan kan iedereen in die Slack-werkruimte met de bot praten, maar geen gasten uit andere werkruimtes in een gedeeld kanaal (Slack Connect). Goedkeuringsknoppen werken nog steeds alleen voor mensen op de lijst met toegestane afzenders.

## Microsoft Teams

Mensen sturen de bot een bericht in Teams-chats en -kanalen. In een kanaal @noem je hem; de vermelding wordt verwijderd voordat de bot het bericht leest.

1. Maak in Azure een Azure-bot en een clientgeheim ervoor.
2. Koppel in Casama **Microsoft Teams** met de **App ID** van de bot en het clientgeheim als **App secret**.
3. Plak het **Webhookadres** als berichteneindpunt van de Azure-bot en voeg het Teams-kanaal toe aan de Azure-bot.

## Discord

### De Discord-bot van Casama

Op Casama Cloud heb je geen eigen Discord-applicatie nodig. Casama draait er een voor iedereen.

1. Open **Instellingen** → **Chatapps** → **Discord koppelen**, of de **Chatapps** van een bot → **Discord-bot van Casama gebruiken**.
2. Het inloggen van Discord opent in je browser. Sta Casama toe. Dit voegt de opdrachten van Casama toe aan je Discord-account; het voegt de bot niet aan een server toe.
3. De Casama-bot stuurt je een privébericht. Antwoord daar zoals je aan een persoon zou antwoorden.

Of begin in Discord: voeg Casama toe aan je Discord-account met de [installatielink](https://discord.com/oauth2/authorize?client_id=1575022225692827819) (of **App toevoegen** op het profiel van de Casama-bot) en stuur de bot dan het e-mailadres van je Casama-account, in een privébericht of als vraag bij `/ask`. Casama mailt dat adres een link; open hem en tik binnen 15 minuten op **Koppelen**. De bot geeft hetzelfde antwoord, of het adres nu een account heeft of niet.

#### Nieuw bij Casama?

Je kunt je aanmelden vanuit Discord zonder de app. Stuur de Casama-bot op dezelfde manier je e-mailadres. De link die Casama je mailt, stelt je account in: tik op **Mijn account instellen** en Casama maakt je account, een eerste werkruimte en een eerste bot genaamd Casama, en koppelt dit Discord-account aan jou. Zolang de wachtlijst van Casama Cloud aan staat, zet de link zonder uitnodiging je adres op de [wachtlijst](https://casama.ai/waitlist); Casama mailt je als je binnen bent, en dan stuur je je e-mailadres opnieuw naar de bot. De bot stuurt maximaal 3 e-mails per uur naar één Discord-account en 3 per dag naar één adres, en geen naar wegwerpadressen.

Je berichten gaan naar je chat **Algemeen**, dezelfde chat als in de app. Je kunt ook overal in Discord **/ask** gebruiken (een server, een andere privéchat): alleen jij ziet het antwoord, tenzij je de optie **share** aanzet. Begin een bericht met **@Naam** om het één keer naar een andere bot te sturen. **/bots** kiest met welke bot je praat, **/stop** stopt waar hij mee bezig is, **/help** toont de opdrachten en **/disconnect** koppelt Discord los. Als een bot je OK nodig heeft, verschijnen de knoppen **Goedkeuren** en **Weigeren** in de privéchat. Uitvoeringen die vanuit Discord zijn gestart, vragen altijd, ook als Volledige toegang in de werkruimte aan staat.

Eén Discord-account hoort bij één Casama-account; als je het opnieuw koppelt vanuit een ander account, wordt het verplaatst. Als Discord de bot niet toestaat je eerst een bericht te sturen (daarvoor is soms een gedeelde server nodig), werkt `/ask` nog steeds, en met de installatielink Casama aan je account toevoegen laat de bot je bereiken.

Om hetzelfde op je eigen server aan te bieden, registreer je een Discord-applicatie (stappen in `infra/discord/` in de repository) en stel je `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` en `DISCORD_BOT_TOKEN` in op de API en de worker. De worker houdt één Gateway-verbinding open voor privéberichten; bij meerdere workers houdt er maar één hem vast.

### Je eigen Discord-applicatie

Discord levert gewone berichten alleen af aan bots die een live verbinding open houden, wat een webhookserver niet doet. Mensen praten dus met je eigen bot via een slash-opdracht, zoals `/ask`, met één tekstoptie voor de vraag.

1. Kopieer in het Discord Developer Portal de **Application ID** en **Public key** van de applicatie, en het token van de bot.
2. Koppel in Casama **Discord** met die gegevens als **App ID**, **Public key** en **Bot-token**.
3. Plak het **Webhookadres** als **Interactions Endpoint URL** van de applicatie.
4. Registreer een slash-opdracht voor de applicatie met één stringoptie.

Discord toont “denkt na…” terwijl de bot werkt. Het antwoord beantwoordt de opdracht als het binnen 15 minuten klaar is, en komt anders als bericht in het kanaal.

## Een bot een Linear- of Jira-issue geven

Koppel Linear of Jira als chatapp en je kunt een bot een issue geven zoals je dat bij een collega zou doen.

- **Wijs een issue toe** aan de trackergebruiker die voor de bot staat, of maak het toegewezen aan. De bot begint te werken met de titel en beschrijving van de issue.
- **Reageer** op een issue van de bot om het gesprek voort te zetten. Elke issue is één Casama-gesprek, dus de bot houdt de context.
- **Het antwoord van de bot** wordt als opmerking bij de issue geplaatst. Wijzigingen die de bot zelf maakt, worden genegeerd, zodat hij niet op zijn eigen opmerkingen antwoordt.

Mensen die issues toewijzen of reageren, moeten op de lijst **Toegestane afzenders** staan, met hun Linear-gebruikers-id of Atlassian-account-id.

### Linear

1. Maak een Linear-gebruiker voor de bot en kopieer zijn gebruikers-id. Maak een persoonlijke **API-sleutel** voor die gebruiker; de bot plaatst er opmerkingen mee.
2. Voeg in de instellingen van Linear een webhook toe voor **Issues** en **Comments** die naar het **Webhookadres** verwijst, en kopieer het signing secret ervan.
3. Koppel in Casama **Linear** met **De gebruikers-id van de bot in de tracker**, de **API-sleutel** en het **Signing secret**.

### Jira Cloud

1. Maak een Atlassian-account voor de bot en een API-token ervoor.
2. Koppel in Casama **Jira** met je **Site-adres (https://…)**, het **E-mailadres van account** van het botaccount, zijn account-id als **De gebruikers-id van de bot in de tracker**, het API-token als **API-sleutel** en een **Signing secret** dat je zelf bedenkt.
3. Voeg in de systeeminstellingen van Jira een webhook toe naar het **Webhookadres** met dat geheim, voor aangemaakte issues, bijgewerkte issues en aangemaakte opmerkingen.

De bot verandert de status van de issue niet terwijl hij werkt; hij zegt in zijn opmerking hoe het ervoor staat.

Wil je dat een bot Linear of Jira als tool gebruikt (issues zoeken, nieuwe aanmaken), koppel de app dan via [Apps en koppelingen](/guide/connections).

## iMessage

iMessage heeft geen bot-API, dus je eigen Mac doet het werk via de desktop-app.

1. Open op je Mac de desktop-app en zet **Deze computer voor bots gebruiken** aan.
2. Sta onder **Wat bots mogen doen** **Berichten (iMessage)** toe.
3. Geef de desktop-app Volledige schijftoegang in de Systeeminstellingen van macOS, zodat hij Berichten kan lezen.
4. Koppel in de **Chatapps** van de bot **iMessage** en kies je **Mac**.

Je Mac leest nieuwe berichten en verstuurt antwoorden via Berichten. Casama controleert elke minuut op nieuwe berichten. De eerste controle legt alleen een beginpunt vast, dus oude berichten worden nooit beantwoord. Alleen één-op-één-berichten worden gelezen; groepschats blijven met rust. Alleen de eigenaar van de Mac kan hem koppelen, en alleen bots die op die Mac zijn toegestaan, kunnen hem gebruiken. Foto's en bestanden gaan in beide richtingen zodra de Mac de nieuwste desktop-app heeft; tot die tijd komen de bestanden van de bot als links aan. Zie [Je eigen computer](/guide/companion).

## Een chatapp beheren

Op het scherm **Chatapps**:

- Gebruik de schakelaar naast een chatapp om hem uit en aan te zetten.
- Tik op een chatapp om zijn **Webhookadres** te zien, **Toegestane afzenders** te bewerken en zijn **Activiteit** te lezen: beantwoord, verstuurd, een routine gestart, genegeerd of mislukt. Tik bij een genegeerd bericht op **Toestaan** om die afzender toe te laten.
- Tik op **Ontkoppelen** om hem te verwijderen. De opgeslagen inloggegevens worden verwijderd.

## Beperkingen

- Feishu heeft geen installatie met één klik. Slack heeft die alleen op servers die hun eigen Slack-app draaien, en voorlopig alleen via de API.
- Goedkeuringsknoppen zijn er alleen in Telegram en Slack. Elders komen goedkeuringen zoals gewoonlijk in de app binnen.
- Op Discord hoort de bot alleen zijn slash-opdracht, geen gewone berichten.
- Groepschats op WhatsApp en iMessage worden niet ondersteund.
- iMessage vereist dat je Mac aan staat, met de desktop-app actief.
- De adapters volgen de openbare docs van elke aanbieder en zijn getest tegen stand-ins, nog niet tegen elke live aanbieder. Teams en Discord zijn alleen met ondertekende testverzoeken getest.
- Als je server achter een proxy staat, stel dan `PUBLIC_API_URL` in zodat handtekeningen en webhookadressen je openbare adres gebruiken. Zie [Configuratie](/self-hosting/configuration).

## Gerelateerd

- [Het e-mailadres van een bot](/guide/bot-email)
- [Chat](/guide/chat)
- [Routines](/guide/routines)
- [Je eigen computer](/guide/companion)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Spraak en gesprekken](/guide/voice)
