# Połącz aplikacje AI z Casama (MCP)

Casama jest serwerem MCP, więc aplikacje AI, takie jak Claude, ChatGPT, Gemini CLI, Cursor i inni klienci MCP, mogą wyświetlać twoje boty, zlecać im zadania i czytać wyniki. Użyj tego, gdy pracujesz w innej aplikacji AI i chcesz, żeby bot Casama, z własnym komputerem, pamięcią i narzędziami, zrobił część pracy.

Są dwa sposoby połączenia:

| | Hostowane, przez adres URL | Lokalnie, przez stdio |
| --- | --- | --- |
| Adres | `https://<your Casama API>/mcp` (Streamable HTTP) | Polecenie `casama-mcp` z `@casama/mcp` |
| Najlepsze dla | Aplikacji, które przyjmują tylko adres URL: internetowych i mobilnych aplikacji AI, własnych konektorów | Desktopowych narzędzi do kodowania |
| Logowanie | OAuth lub klucz API przestrzeni roboczej | Twoja sesja `casama login` lub `CASAMA_TOKEN` |
| Zakres | Jedna przestrzeń robocza | Każda przestrzeń robocza, do której należysz |

Oba sposoby dają te same narzędzia, a zatwierdzenia, reguły działania i budżety twoich botów obowiązują w obu.

Budujesz coś na Casama? [Narzędzia dokumentacji](#docs-tools-for-building-on-casama) pozwalają agentowi kodującemu przeszukiwać tę dokumentację i opis API, bez logowania.

Ta strona dotyczy aplikacji AI korzystających z Casama. Aby twoje boty mogły używać innych serwerów MCP jako narzędzi, zobacz [Połączenia](/guide/connections).

<ReelEmbed id="i1" />

## Znajdź swój adres

1. Otwórz **Ustawienia → Ustawienia przestrzeni roboczej** i przejdź do **Zaawansowane**.
2. W sekcji **Połącz aplikacje AI** skopiuj adres.

To adres twojego API z dopiskiem `/mcp`, na przykład `https://api.example.com/mcp`. Osoby hostujące samodzielnie mogą ustawić ogłaszany adres przez `PUBLIC_API_URL`; w przeciwnym razie Casama używa adresu, pod którym przyszło żądanie.

## Dodaj Casama do swojej aplikacji AI

W Casama Cloud adres to `https://api.casama.ai/mcp`. Na własnym serwerze użyj [swojego adresu](#find-your-address). Każda z poniższych aplikacji loguje się przez OAuth: wybierasz przestrzeń roboczą i dotykasz **Zezwól** w Casama, jak w [Hostowanie z OAuth](#hosted-with-oauth-recommended).

| Aplikacja | Gdzie to dodać |
| --- | --- |
| Claude (claude.ai i aplikacja desktopowa) | **Ustawienia → Konektory → Dodaj własny konektor**. Podaj nazwę (Casama) i adres, a potem **Połącz**. |
| ChatGPT | Włącz tryb programisty w **Ustawienia → Aplikacje → Ustawienia zaawansowane**, a potem utwórz aplikację z adresem i logowaniem OAuth. |
| Gemini (aplikacja Gemini) | Włącz **Tryb programisty** w ustawieniach aplikacji Gemini, a potem dodaj zdalny serwer MCP z tym adresem. Zobacz [Używaj Casama w Gemini](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini` lub `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Potem `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`, a potem `/mcp`, aby się zalogować. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Dodaj adres w `mcpServers` w pliku `~/.cursor/mcp.json` jako `"url"`. |

Nazwy menu zmieniają się wraz z aktualizacjami tych aplikacji; szukaj „konektorów”, „aplikacji” lub „serwerów MCP”. Aplikacje, które nie umieją logować się przez OAuth, mogą użyć [klucza API](#hosted-with-an-api-key).

Wypróbuj to prośbą w stylu:

- „Pokaż moje boty Casama.”
- „Poproś mojego bota badawczego, żeby porównał trzy systemy CRM dla pięcioosobowej piekarni, i daj mi tabelę.”
- „Czy któryś z moich botów Casama ma kroki czekające na moje zatwierdzenie?”

## Hostowane z OAuth (zalecane)

1. W swojej aplikacji AI dodaj własny konektor lub zdalny serwer MCP i podaj mu adres:

   ```text
   https://api.example.com/mcp
   ```

2. Aplikacja sama znajduje logowanie Casama, rejestruje się i otwiera Casama w twojej przeglądarce.
3. Na ekranie, który mówi, że aplikacja chce korzystać z Casama, wybierz **Przestrzeń roboczą** i dotknij **Zezwól** (albo **Odmów**).
4. Gdy zobaczysz **Gotowe. Możesz wrócić do aplikacji AI.**, wróć do aplikacji.

Aplikacja działa jako ty, tylko w tej jednej przestrzeni roboczej. Jej token dostępu działa godzinę. Aplikacja odnawia go tokenem odświeżania, który działa 60 dni i jest wymieniany przy każdym użyciu. Połączenia są zapisywane w dzienniku audytu przestrzeni roboczej.

## Hostowane z kluczem API

Użyj klucza dla aplikacji, które nie obsługują OAuth, albo dla skryptów. Klucze tworzą właściciele i administratorzy.

1. Otwórz **Ustawienia → Ustawienia przestrzeni roboczej → Zaawansowane → Połącz aplikacje AI**.
2. Dotknij **Nowy klucz API**, wpisz **Nazwę** i dotknij **Utwórz**.
3. Skopiuj klucz (zaczyna się od `ksk_`). Nie będzie pokazany ponownie.

Klucz działa jako osoba, która go utworzyła, tylko w tej przestrzeni roboczej. Możesz go tam w każdej chwili unieważnić. Klucz lub połączenie OAuth przestaje też działać, jeśli ta osoba opuści przestrzeń roboczą.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Każdy klient obsługujący Streamable HTTP z własnymi nagłówkami działa tak samo.

## Lokalnie przez stdio

Lokalny serwer działa na twoim komputerze i używa tego samego logowania co CLI Casama. `@casama/mcp` jest też wpisany w oficjalnym rejestrze MCP jako `ai.casama/casama`, więc narzędzia przeglądające rejestr mogą dodać go stamtąd.

1. Zaloguj się przez CLI:

   ```sh
   casama login
   ```

2. Dodaj serwer do swojego narzędzia. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Dowolne narzędzie przyjmujące konfigurację w JSON:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Zmienna środowiskowa | Co robi |
| --- | --- |
| `CASAMA_API_URL` | Twoje API Casama. Domyślnie: adres z `casama config`, a w razie braku `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Token dostępu używany zamiast zapisanej sesji CLI |
| `CASAMA_CONFIG_DIR` | Gdzie szukać zapisanej sesji i konfiguracji CLI |
| `CASAMA_DOCS_URL` | Skąd narzędzia dokumentacji czytają dokumentację. Domyślnie: `https://docs.casama.ai` |

Przy sesji CLI serwer odświeża twoje logowanie, gdy trzeba. Zobacz [CLI](/develop/cli).

## Narzędzia

**Odczytuje** oznacza, że narzędzie tylko czyta. **Zmienia** oznacza, że może coś zmienić w Casama, a **Działa** oznacza, że może doprowadzić do działań poza Casama. Każde narzędzie mówi aplikacji AI, którym z nich jest, więc aplikacje mogą zapytać cię przed wywołaniem takiego, które coś zmienia lub działa.

| Narzędzie | Rodzaj | Co robi |
| --- | --- | --- |
| `list_workspaces` | Odczytuje | Przestrzenie robocze, do których należysz, wraz z twoją rolą |
| `list_bots` | Odczytuje | Boty w przestrzeni roboczej wraz z ich statusem. Przyjmuje opcjonalny slug, nazwę lub identyfikator przestrzeni roboczej. |
| `ask_bot` | Działa | Wysyła wiadomość do bota (według nazwy lub identyfikatora) i czeka, aż uruchomienie się zakończy, się nie powiedzie albo będzie potrzebować zatwierdzenia. Zwraca odpowiedź, użyte narzędzia, koszt oraz identyfikatory rozmowy i uruchomienia. Podaj `conversation_id`, aby kontynuować wątek, i `wait_seconds` (5–120), aby czekać krócej: bot, który wciąż pracuje, odpowie wtedy „nadal pracuje” wraz z identyfikatorem uruchomienia, a gdy skończy, dostaniesz powiadomienie. Bot może używać swojego komputera i połączonych aplikacji; ryzykowne kroki czekają na zatwierdzenie. |
| `get_run` | Odczytuje | Status i koszt uruchomienia oraz jego ostatnie zdarzenia: wywołania narzędzi, wyniki i błędy |
| `react_to_message` | Zmienia | Reaguje na wiadomość jednym emoji albo cofa twoją reakcję (`remove`). Bez `message_id` reaguje na ostatnią odpowiedź bota w rozmowie. 👍 lub 👎 mówi botowi, czy odpowiedź się sprawdziła. |
| `what_needs_me` | Odczytuje | Co na ciebie czeka: zatwierdzenia, przejęcia i sugestie, każde z linkiem, który otwiera to w Casama |
| `list_approvals` | Odczytuje | Działania czekające na zatwierdzenie w przestrzeni roboczej |
| `decide_approval` | Działa | Zatwierdza lub odrzuca oczekujące działanie. Bot od razu kontynuuje albo pomija krok. Gemini nigdy nie decyduje: dostaje zamiast tego link do zatwierdzenia ([dlaczego](#use-casama-in-gemini)). |
| `list_routines` | Odczytuje | Rutyny twoich botów wraz z harmonogramem i następnym uruchomieniem. Przyjmuje opcjonalnego bota. |
| `run_routine` | Działa | Uruchamia rutynę teraz, według nazwy lub identyfikatora. Podaj `request_id`, żeby ponowienie w ciągu minuty nie uruchomiło jej dwa razy. Wynik trafia do Casama, tak jak przy zaplanowanym uruchomieniu. |
| `list_sites` | Odczytuje | Strony opublikowane w internecie pod własnym adresem, z ich hostami i stanami |
| `list_domains`, `get_domain` | Odczytuje | Połączone i kupione domeny: witryna, którą każda pokazuje, jej stan, rekordy DNS do dodania wraz z tym, co DNS pokazuje teraz |
| `check_domain` | Zmienia | Sprawdza teraz DNS i certyfikat domeny (administratorzy) |
| `connect_domain` | Zmienia | Łączy domenę należącą do przestrzeni roboczej, opcjonalnie z opublikowaną witryną; odpowiada rekordami do dodania (administratorzy) |
| `search_domains` | Odczytuje | Nazwy z dostępnością i cenami. Kupić je może tylko człowiek, w aplikacji. |
| `list_packs` | Odczytuje | Paczki zainstalowane w przestrzeni roboczej |
| `preview_pack` | Odczytuje | Co doda paczka z GitHuba lub katalogu wtyczek oraz commit do zainstalowania |
| `install_pack` | Zmienia | Instaluje paczkę z podglądanego commita. Sekrety są dodawane w aplikacji, nigdy przez MCP. |

Oba serwery mają też [narzędzia dokumentacji](#docs-tools-for-building-on-casama), a lokalny ma także `check_plugin` i `gallery_search`.

`ask_bot` czeka do 10 minut, chyba że podasz `wait_seconds`. Jeśli bot potrzebuje zatwierdzenia, wynik mówi `waiting_approval`; zatwierdź to w aplikacji Casama albo przez `decide_approval`, jeśli twoja przestrzeń robocza na to pozwala.

## Narzędzia dokumentacji do budowania na Casama

Dla osób budujących na Casama i ich agentów kodujących jest serwer tylko z dokumentacją pod adresem `https://api.casama.ai/mcp/docs`. Nie wymaga logowania i nie widzi żadnego konta. Serwer na własnym serwerze też taki ma, pod `/mcp/docs`, i czyta dokumentację dostarczoną z tym serwerem.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Narzędzie | Co robi |
| --- | --- |
| `search_docs` | Przeszukuje tę dokumentację według słów kluczowych i zwraca najlepiej pasujące sekcje wraz z ich adresem |
| `read_doc` | Jedna strona jako markdown, według ścieżki (`/develop/plugins`) lub adresu. Podaj `section`, aby dostać jedną sekcję. |
| `list_doc_pages` | Każda strona z tytułem i adresem |
| `get_api_operation` | Wyszukuje w [API HTTP](/develop/api) według operationId (`sendMessage`), `METHOD /path` lub słów kluczowych i pokazuje parametry, treść żądania i odpowiedzi jako typy |
| `check_plugin` | Tylko serwer lokalny: sprawdza folder [wtyczki](/develop/plugins) tak, jak robi to Casama przy instalacji |
| `gallery_search` | Tylko serwer lokalny: przeszukuje [galerię](https://gallery.casama.ai) w poszukiwaniu gotowych umiejętności, aplikacji, rutyn, botów, wtyczek, zestawów startowych i stylów, żeby agent użył istniejącego, zanim zacznie budować |

Serwer lokalny ma te narzędzia również. Aby uruchomić tylko je, bez logowania:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Inne sposoby, w jakie agenci mogą poznać Casama, opisuje [Buduj z agentami AI](/develop/agents).

## Zezwalaj na zatwierdzenia z aplikacji AI

Domyślnie połączone aplikacje nie mogą zatwierdzać ani odrzucać działań twoich botów, więc bot nie może uzyskać zatwierdzenia własnego ryzykownego kroku od aplikacji, która o niego poprosiła.

Aby to zmienić, właściciel lub administrator otwiera **Ustawienia → Ustawienia przestrzeni roboczej → Zaawansowane → Połącz aplikacje AI** i włącza **Zezwalaj na zatwierdzenia z aplikacji AI**.

| Połączenie | Może używać `decide_approval` |
| --- | --- |
| OAuth lub klucz API | Tylko gdy **Zezwalaj na zatwierdzenia z aplikacji AI** jest włączone |
| Lokalne stdio z twoim własnym logowaniem | Tak, jak aplikacja |
| Gemini (logowanie Połączonych aplikacji Google) | Nigdy. Dostaje link do zatwierdzenia w Casama |

Tak czy inaczej, krok wysokiego ryzyka nadal zatrzymuje się i czeka na decyzję. Zobacz [Autonomia, zatwierdzenia i reguły działania](/guide/autonomy).

## Używaj Casama w Gemini

Gemini loguje się do Casama przez OAuth tak jak aplikacje wyżej. Logowanie Google wraca przez jego własne adresy Połączonych aplikacji (`oauth-redirect.googleusercontent.com`), a Casama pokazuje Gemini jako znaną aplikację na ekranie **Zezwól**. Dziś możesz dodać Casama przez **Tryb programisty** w aplikacji Gemini:

1. Włącz Tryb programisty w ustawieniach aplikacji Gemini.
2. Dodaj zdalny serwer MCP z adresem `https://api.casama.ai/mcp` (albo [własnym](#find-your-address)).
3. Zaloguj się do Casama, gdy Gemini o to poprosi, wybierz przestrzeń roboczą i dotknij **Zezwól**.

Potem zapytaj na przykład:

- „@Casama zapytaj Research, co zostało na liście premiery”
- „@Casama co na mnie czeka?”
- „Uruchom moje poranne podsumowanie w Casama”

Zatwierdzenia zostają w Casama. Gemini może wyświetlić, co na ciebie czeka, ale `decide_approval` nigdy nie decyduje za Gemini, nawet gdy [Zezwalaj na zatwierdzenia z aplikacji AI](#allow-approvals-from-ai-apps) jest włączone: odpowiada linkiem, który otwiera zatwierdzenie w Casama, gdzie je sprawdzasz. Gemini odłączasz jak każdą inną aplikację, w sekcji [połączone aplikacje](#see-and-disconnect-connected-apps).

## Co widzi połączona aplikacja

Połączona aplikacja działa jako ty, w jednej przestrzeni roboczej i tylko przez [narzędzia](#tools) wyżej. Podlega tym samym regułom co aplikacja Casama, więc sięga tylko tego, do czego ty masz tam dostęp. Żadne narzędzie nie czyta sekretów twoich połączeń, niczego nie kupuje ani nie zmienia rozliczeń, a `decide_approval` jest odrzucane, chyba że właściciel lub administrator [na to zezwoli](#allow-approvals-from-ai-apps). To, co aplikacja robi z odczytanymi danymi, reguluje jej własna polityka prywatności. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy) oraz [casama.ai/privacy](https://casama.ai/privacy).

## Zobacz i odłącz połączone aplikacje

Otwórz **Ustawienia → Ustawienia przestrzeni roboczej**, przejdź do **Zaawansowane** i znajdź **Połączone aplikacje AI**. Lista pokazuje każdą aplikację połączoną przez logowanie, wraz z datą ostatniego użycia. Właściciele i administratorzy widzą połączone aplikacje wszystkich osób w przestrzeni roboczej, razem z informacją, kto je połączył.

Dotknij **Odłącz** obok aplikacji. Traci ona dostęp do przestrzeni roboczej od razu: jej następne żądanie jest odrzucane i nie może odnowić logowania. Aby znów jej używać, połącz ją ponownie z poziomu aplikacji. Usunięcie Casama wewnątrz aplikacji też kończy jej dostęp.

Klucz API przestaje działać, gdy tylko zostanie unieważniony w **Połącz aplikacje AI**, a opuszczenie przestrzeni roboczej odcina każde połączenie, które do niej utworzono. Pytania: [support@casama.ai](mailto:support@casama.ai).

## Ograniczenia

- Serwer lokalny wymaga Node.js 20 lub nowszego.
- Połączenia OAuth i klucze API nie liczą się jako logowanie dwuetapowe. W przestrzeni roboczej, która wymaga od administratorów logowania dwuetapowego, dostają one tylko dostęp członka.
- Sekcja **Połącz aplikacje AI** jest widoczna tylko dla właścicieli i administratorów.
- Logowanie OAuth przyjmuje tylko aplikacje, których adres przekierowania to `https` lub `localhost`.

## Katalogi

Casama jest w [oficjalnym rejestrze MCP](https://registry.modelcontextprotocol.io/) jako `ai.casama/casama` i w katalogach, które z niego czytają:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Powiązane

- [Połączenia](/guide/connections)
- [Autonomia, zatwierdzenia i reguły działania](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Buduj z agentami AI](/develop/agents)
- [Rozmowa z zewnętrznymi agentami (A2A)](/develop/a2a)
