# Szybki start

Zaloguj się i daj swojemu pierwszemu botowi zadanie. Około 15 minut.

Casama działa w Casama Cloud albo na twoim własnym komputerze lub serwerze. Większość osób zaczyna od Casama Cloud.

Pobierz [Casama Cloud](https://casama.ai/download) w aplikacji albo na [app.casama.ai](https://app.casama.ai) i przejdź do [kroku 5](#_5-meet-your-first-bot). Możesz też zacząć bez instalowania czegokolwiek: napisz do [@casama_ai_bot](https://t.me/casama_ai_bot) na Telegramie, wyślij e-mail na **get@casama.app** albo napisz do Casama na [Messengerze](https://m.me/1539129842611601). Zobacz [Aplikacje do czatu](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Albo uruchom własny serwer

Za darmo do użytku osobistego jednej osoby; do użytku biznesowego potrzebna jest [licencja](/self-hosting/licenses). Wybierz jedno:

- **Na komputerze:** w aplikacji na Maca z casama.ai albo w aplikacji na Windows lub system Linux wybierz **Uruchom na tym Macu** (**Uruchom na tym komputerze**) na ekranie logowania. Zobacz [Instalacja na komputerze](/self-hosting/desktop). Konfiguracja obejmuje kroki od 2 do 4.
- **Na serwerze:** uruchom `casama selfhost install --domain casama.example.com` (albo `--local`). Zobacz [Instalacja na serwerze](/self-hosting/server).

## 2. Zainstaluj klienta

- **Aplikacje**: iOS, iPadOS, Android, macOS, Windows, Linux i internet. Na Macu pobierz aplikację z [casama.ai/download](https://casama.ai/download), a nie z Mac App Store, jeśli chcesz, żeby boty korzystały z twojego Maca lub żeby uruchomić na nim serwer; zobacz [którą aplikację na Maca wybrać](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama` albo pobierz plik binarny ze [strony wydań](https://github.com/casama-ai/casama-releases/releases). Zobacz [CLI](/develop/cli).

## 3. Zaloguj się na swój serwer

**W aplikacji:**

1. Dotknij **Zaczynamy**.
2. Dotknij **Więcej opcji**, a potem przycisku pokazującego bieżący serwer (**Serwer:** i adres). Wpisz adres swojego serwera (na przykład `https://casama.example.com` albo adres wypisany przez `--local`) i dotknij **Połącz**.
3. Dotknij **Kontynuuj przez e-mail** → **Użyj hasła** → **Pierwszy raz tutaj? Utwórz konto** i wpisz e-mail oraz hasło.

Pierwsze konto na serwerze zostaje jego właścicielem.

::: info Linki w e-mailu, Google i Apple
Logowanie linkiem z e-maila wymaga, żeby serwer mógł wysyłać e-maile, a logowanie przez Google i Apple trzeba skonfigurować na serwerze. Nowy serwer nie ma żadnego z nich, więc zacznij od hasła. Zobacz [Konfiguracja](/self-hosting/configuration).
:::

**W CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Dodaj model

Boty potrzebują modelu. W Casama Cloud już go mają. Na własnym serwerze otwórz **Ustawienia** → **Klucze modeli** i wybierz jedno z tych:

- **Kontynuuj z ChatGPT**, żeby użyć planu ChatGPT, za który już płacisz. Wymaga to aplikacji na komputer albo `casama credential chatgpt` w CLI.
- **Dodaj klucz** dla OpenRouter, OpenAI, Anthropic, Google lub xAI.
- **Dodaj klucz** → **Serwer zgodny z OpenAI** dla lokalnego modelu udostępnianego przez Ollama, LM Studio lub vLLM. Użyj adresu, do którego serwer ma dostęp: na serwerze hostowanym samodzielnie to adres sieciowy maszyny z modelem, a nie `localhost`, dopuszczony przez `OUTBOUND_ALLOW_CIDRS` (zobacz [Konfiguracja](/self-hosting/configuration)). Wywołania lokalnego modelu nic nie kosztują.

W CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Poznaj swojego pierwszego bota

Przy pierwszym logowaniu aplikacja pyta **Jak mają się do ciebie zwracać boty?**, potem tworzy przestrzeń roboczą nazwaną twoim imieniem i osobistego bota o nazwie Casama, i otwiera jego czat. To rozmowa **Ogólny** bota, do której trafiają szybkie pytania, podsumowania i jego sugestie. Czat zaczyna się pusty, z kafelkami **Połącz swoje aplikacje** i kilkoma propozycjami startowymi, które możesz dotknąć. Wolisz skonfigurować wszystko po swojemu? Wybierz **Skonfiguruj ręcznie**, gdy przestrzeń robocza jest tworzona.

Twój pierwszy bot ma włączone wiadomości od bota: co rano wysyła podsumowanie, a w ciągu dnia szuka rzeczy, w których mógłby pomóc, i podsuwa je jako sugestie, które przyjmujesz lub odrzucasz. Zobacz [Rutyny i wyzwalacze](/guide/routines#check-ins).

W CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Daj mu prawdziwą pracę

Wypróbuj zadanie, które wymaga jego komputera:

> Znajdź pięć najczęściej oznaczanych gwiazdkami frameworków webowych w Ruście na GitHubie, porównaj ich najnowsze wydania i zapisz tabelę w `frameworks.md`.

Otwórz komputer bota, żeby zobaczyć, jak pracuje. Gdy bot chce zrobić coś ryzykownego, w czacie i jako powiadomienie pojawia się zatwierdzenie. To, co stworzy, na przykład powyższa tabela, raporty, obrazy i witryny, trafia do [Biblioteki](/guide/library).

::: tip Czy działa?
Casama jest open source. Jeśli ci się przydaje, [gwiazdka na GitHubie](https://github.com/casama-ai/casama) pomoże innym ją znaleźć.
:::

## Kolejne kroki

- Połącz swoje narzędzia: [Aplikacje i połączenia](/guide/connections)
- Ustaw harmonogram: [Rutyny i wyzwalacze](/guide/routines)
- Zdecyduj, co może robić sam: [Autonomia i zatwierdzenia](/guide/autonomy)
- Zaproś swój zespół: [Przestrzenie robocze i zespoły](/guide/workspaces)
- Dotrzyj do niego ze Slacka, Teams, Telegramu i innych: [Aplikacje do czatu](/guide/chat-apps)
- Używaj go z narzędzia do kodowania: [Połącz aplikacje AI](/guide/mcp)
