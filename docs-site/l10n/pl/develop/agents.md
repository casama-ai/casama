# Twórz z agentami AI

Jeśli tworzysz na Casama z agentem programistycznym, takim jak Claude Code, Codex czy Cursor, daj mu to, a będzie odpowiadać na podstawie prawdziwej dokumentacji i API zamiast zgadywać. Każda opcja jest bezpłatna i nie wymaga konta Casama.

| Co | Daje twojemu agentowi | Konfiguracja |
| --- | --- | --- |
| [Zestaw dla agentów](#the-agent-kit) | Umiejętności dla wtyczek, API, A2A, szablonów botów, galerii i repozytorium Casama oraz serwer dokumentacji | Jedno polecenie w Claude Code |
| [Serwer dokumentacji (MCP)](#the-docs-server) | Przeszukuje dokumentację, czyta dowolną stronę, sprawdza dowolną operację API | Jeden adres URL |
| [Dokumentacja jako markdown](#docs-as-markdown) | `llms.txt`, kopia każdej strony w markdown, dokument OpenAPI | Nic |
| [Galeria](#check-the-gallery-first) | Gotowe umiejętności, aplikacje, rutyny, boty, wtyczki i style do wykorzystania przed budowaniem od zera | `gallery_search` albo zwykły JSON |
| [Projekty startowe](#starter-projects) | Wtyczka, umiejętność, bot lub rutyna jako punkt wyjścia, z plikiem `AGENTS.md` | `casama init` |
| [Sprawdzanie wtyczek](#check-a-plugin) | Te same kontrole, które Casama uruchamia przy instalacji | `npx @casama/plugin-check` |
| [Klient TypeScript](/develop/typescript) | Typowane wywołania każdej trasy API | `npm i @casama/client` |

## Zestaw dla agentów

Zestaw dla agentów to zbiór umiejętności, po jednej na zadanie, oraz serwer dokumentacji. Umiejętność zawiera dokładne formaty, limity i kroki do swojego zadania, a agent ładuje ją tylko wtedy, gdy zadanie tego wymaga.

| Umiejętność | Do czego |
| --- | --- |
| `casama-overview` | Czym jest Casama, jej pojęcia, gdzie jest dokumentacja i którą umiejętność załadować dalej |
| `casama-plugin` | Pisanie, sprawdzanie i publikowanie [wtyczki](/develop/plugins) |
| `casama-api` | Wywoływanie [API HTTP](/develop/api): logowanie, czat z botem, śledzenie uruchomień, zatwierdzenia, [webhooki](/develop/webhooks), pakiety SDK i CLI |
| `casama-a2a` | Publikowanie bota przez [A2A](/develop/a2a) albo wywoływanie zewnętrznego agenta |
| `casama-bot-template` | [Szablony botów](/develop/bot-templates) oraz [rutyny i umiejętności jako pliki](/develop/workspace-files) |
| `casama-gallery` | Dodawanie aplikacji, umiejętności, botów startowych, pomysłów na rutyny, wtyczek i motywów do [galerii](https://gallery.casama.ai) |
| `casama-sites` | Publikowanie stron jako [witryn](/guide/sites-and-domains) pod własnym adresem, łączenie domen, odczyt rekordów DNS i stanów |
| `casama-contribute` | Zmienianie samej Casama. Zobacz też [Współtwórz Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor i inne narzędzia:** skopiuj foldery z [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) tam, skąd twoje narzędzie czyta umiejętności (dla Codex to `~/.codex/skills`), i dodaj serwer dokumentacji poniżej.

**Bot Casama:** zestaw jest też wtyczką Casama. W ustawieniach bota, w sekcji **Wtyczki**, wklej `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## Serwer dokumentacji

`https://api.casama.ai/mcp/docs` to serwer MCP (Streamable HTTP) z narzędziami do dokumentacji. Nie wymaga logowania i nie widzi żadnego konta.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) i inne narzędzia przyjmujące JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Narzędzie | Co robi |
| --- | --- |
| `search_docs` | Przeszukuje dokumentację po słowach kluczowych i zwraca najlepiej pasujące sekcje |
| `read_doc` | Jedna strona jako markdown albo jedna jej sekcja |
| `list_doc_pages` | Każda strona, z tytułem i adresem |
| `get_api_operation` | Znajduje operacje API po operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) lub słowach kluczowych i pokazuje ich parametry, treść żądania i odpowiedzi jako typy |

Lokalny serwer, `npx -y @casama/mcp`, ma te same narzędzia plus `check_plugin` i `gallery_search` oraz narzędzia do pracy z twoimi botami po zalogowaniu. Z `--docs-only` działa bez logowania. Zobacz [Połącz aplikacje AI](/guide/mcp#docs-tools-for-building-on-casama).

Serwer hostowany samodzielnie odpowiada też pod `/mcp/docs`, na podstawie dokumentacji, która z nim przyszła.

## Dokumentacja jako markdown

| Adres | Co tam jest |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Spis wszystkich stron, z jednowierszowym streszczeniem i linkiem do wersji w markdown ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Dowolna strona jako markdown: dodaj `.md` do jej adresu, na przykład [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Wszystkie strony w jednym pliku, około 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | API HTTP jako OpenAPI 3.1. Twój własny serwer udostępnia swoją wersję pod `/openapi.json`. |

Przyciski na górze każdej strony robią to samo ręcznie: **Kopiuj stronę** kopiuje jej markdown, a **Otwórz w Claude** i **Otwórz w ChatGPT** zaczynają czat, który ją czyta.

## Najpierw zajrzyj do galerii

Zanim twój agent napisze nową umiejętność, bota, rutynę, wtyczkę czy styl, niech zajrzy do [galerii](https://gallery.casama.ai): ktoś mógł to już zrobić, a element z galerii jest sprawdzony i gotowy do dodania.

- **MCP:** narzędzie `gallery_search` z `npx -y @casama/mcp` przyjmuje zwykłe słowa i opcjonalnie rodzaje do przeszukania (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Zwraca najlepsze dopasowania z tym, do czego każde ma dostęp, czego potrzebuje, i jego stroną.
- **Terminal:** `casama gallery search "summarize unread email"` albo zacznij od bota lub wtyczki przez `casama init --from-gallery bot/<id>` (lub `plugin/<id>`). Zobacz [CLI](/develop/cli#the-gallery-gallery).
- **Zwykły JSON**, bez logowania:

| Plik | Co zawiera |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Motywy, schematy kolorów, tapety i umiejętności |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Aplikacje, z którymi mogą się łączyć boty |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Boty startowe |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Pomysły na rutyny |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Sprawdzone wtyczki, każda przypięta do commita |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Zestawy startowe elementów, które pasują do siebie |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Autorzy i ich elementy |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | SHA-256 każdego z powyższych plików, podpisane Ed25519 w `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Ile osób używa każdego elementu, co jest na topie i jak często jego uruchomienia się kończą, pod kluczem `<type>/<id>`. Małe liczby są pomijane. |

Każdy element ma stronę pod `https://gallery.casama.ai/i/<type>/<id>/` z przyciskiem **Otwórz w Casama**. Formaty elementów opisuje [Format katalogu galerii](/develop/gallery-format).

Boty w Casama robią to samo: gdy ktoś prosi o coś, do czego bot nie ma umiejętności ani aplikacji, bot przeszukuje galerię i proponuje dopasowanie jako kartę z przyciskiem **Dodaj**.

## Projekty startowe

[CLI](/develop/cli) zapisuje punkt wyjścia, który od razu przechodzi kontrole Casama:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Każdy zawiera plik `AGENTS.md`, który mówi twojemu agentowi programistycznemu, jakie są zasady formatu, jak sprawdzić pracę i gdzie jest dokumentacja. `init` nie wymaga logowania i nigdy nie nadpisuje pliku, chyba że podasz `--force`.

Przykłady w repozytorium też go mają: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) i [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Sprawdź wtyczkę

```sh
npx @casama/plugin-check . --strict
```

Uruchamia ten sam kod, który Casama uruchamia przy instalacji wtyczki, i kończy z kodem 1, gdy Casama by ją odrzuciła (z `--strict` także wtedy, gdy by cokolwiek pominęła). Agenci mogą go uruchamiać po każdej zmianie i poprawiać to, co zgłasza. W CI użyj GitHub Action, jak opisano w [Wtyczki](/develop/plugins#check-your-plugin).

## Wskazówki do pracy z agentem

- Poproś, aby najpierw załadował `casama-overview` albo przeczytał `llms.txt`, zanim cokolwiek zaplanuje.
- Niech przeszuka galerię, zanim zbuduje umiejętność, bota, rutynę lub wtyczkę.
- Przy pracy z API niech sprawdza każdą operację przez `get_api_operation` zamiast pisać treści żądań z pamięci. API zmienia się między wersjami; dokument OpenAPI nie kłamie.
- Wskaż mu swój własny serwer: lokalny serwer MCP czyta `CASAMA_API_URL`, a `/openapi.json` na twoim serwerze opisuje dokładnie to, co na nim działa.
- Przy wtyczkach włącz sprawdzanie wtyczki do pętli: pisz, sprawdzaj, poprawiaj, a potem commituj.

## Powiązane

- [API HTTP](/develop/api)
- [Wtyczki](/develop/plugins)
- [Połącz aplikacje AI (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [Klient TypeScript](/develop/typescript)
