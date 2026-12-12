# Umiejętności

Umiejętność to zestaw instrukcji, który bot ładuje, gdy wymaga tego zadanie, na przykład twój styl raportów albo kroki czyszczenia arkusza. Umiejętności skracają stałe instrukcje bota: bot zawsze wie, jakie ma umiejętności, i czyta pełny tekst tylko wtedy, gdy któraś jest mu potrzebna.

## Jak działają umiejętności

Przy każdym uruchomieniu bot widzi nazwę i jednozdaniowy opis każdej włączonej umiejętności, której może użyć. Gdy zadanie pasuje do opisu, bot ładuje pełne instrukcje tej umiejętności. Czat pokazuje to jako **Załadowano umiejętność …**. Pliki, które idą z umiejętnością, są kopiowane do `~/skills/<name>/` na komputerze bota, więc jej skrypty mogą tam działać.

Umiejętność należy albo do całej przestrzeni roboczej, więc może jej używać każdy bot, albo do jednego bota.

Możesz też upewnić się, że bot użyje umiejętności: wpisz `/` w polu wiadomości i wybierz ją. Zobacz [Rozmowa z botem](/guide/chat).

## Format umiejętności

Casama używa otwartego układu Agent Skills, więc umiejętności napisane dla innych aplikacji, które go czytają, działają i tutaj. Umiejętność to folder z plikiem `SKILL.md` i, opcjonalnie, innymi plikami:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` zaczyna się od front matter, potem idą instrukcje w Markdown:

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

| Pole lub reguła | Wymaganie |
| --- | --- |
| `name` | Małe litery, cyfry, `-` i `_`, zaczynając od litery lub cyfry, do 63 znaków. |
| `description` | Jeden wiersz. Boty czytają go, aby zdecydować, kiedy umiejętność ma zastosowanie, więc napisz, kiedy jej użyć. |
| Dodatkowe pliki | Do 60 plików, po 1 MB każdy i 5 MB łącznie. |
| Skrypty | Uruchamiają się tylko na komputerze bota, nigdy na serwerze. |

## Utwórz umiejętność

1. Przejdź do **Ustawienia** → **Umiejętności** i wybierz **Nowa umiejętność**.
2. Uzupełnij **Nazwa (małe litery, myślniki)**, **Opis w jednym wierszu** i **Instrukcje (Markdown)**.
3. Wybierz **Zapisz**.

Umiejętności utworzone tutaj należą do całej przestrzeni roboczej. Przełącznikiem obok umiejętności wyłączysz ją dla każdego bota bez usuwania. Aby zmienić lub usunąć umiejętność, wybierz ją, a potem **Zapisz** lub **Usuń umiejętność**.

Możesz też nauczyć bota umiejętności, wykonując zadanie raz, gdy on patrzy. Zobacz [Naucz, pokazując](/guide/teach).

## Zainstaluj z katalogu

Casama dostarcza katalog gotowych umiejętności w siedmiu kategoriach: Praca (notatki ze spotkań, przygotowanie do spotkań, raport tygodniowy, szkice e-maili, segregowanie skrzynki, notatki decyzyjne, dzienne podsumowanie, specyfikacje funkcji, PDF, Word i PowerPoint), Pisanie (korekta, zmiana tonu, posty w mediach społecznościowych, zarysy artykułów), Badania (podsumowania badań, porównania, sprawdzanie faktów, streszczenia dokumentów, druga weryfikacja twierdzeń, podsumowania konkurencji), Dane (czyszczenie CSV skryptem czyszczącym, formuły arkuszy, wykresy, Excel, pulpit HTML), Pieniądze (przeglądy budżetu, kontrola faktur), Budowanie (przegląd kodu, zgłoszenia błędów, SQL, sprawdzanie aplikacji internetowych, systematyczne debugowanie) i Życie (podróże, posiłki, prezenty, treningi, nauczanie tematu).

Katalog pochodzi z [otwartej galerii](https://gallery.casama.ai/#skill), więc nowe i ulepszone umiejętności docierają bez aktualizacji aplikacji, a każdy może zaproponować własną przez pull request. Gdy galeria jest nieosiągalna, pokazywana jest kopia dostarczana z Casama.

1. Przejdź do **Ustawienia** → **Umiejętności** i wybierz **Katalog umiejętności**. Katalog otwiera się jako osobna strona.
2. Szukaj albo filtruj według kategorii. Wybierz umiejętność, aby przeczytać jej pełne instrukcje.
3. Wybierz **Zainstaluj**, a potem **Cała przestrzeń robocza** albo jednego bota. Gdy nie ma jeszcze botów, instaluje od razu dla całej przestrzeni roboczej. Zainstalowane umiejętności pokazują ptaszek.

Właściciele i administratorzy przestrzeni roboczej mogą instalować dla całej przestrzeni roboczej. Osoby zarządzające botem mogą instalować dla tego bota.

## Importuj z GitHuba

1. Przejdź do **Ustawienia** → **Umiejętności** i wybierz **Importuj z GitHuba**.
2. Wklej link do folderu, który zawiera `SKILL.md`, a potem wybierz **Podgląd**.
3. Przejrzyj `SKILL.md` i każdy plik w folderze. Pliki binarne są tak oznaczone.
4. W sekcji **Zainstaluj dla** wybierz **Cała przestrzeń robocza** albo jednego bota, a potem **Zainstaluj**.

Casama instaluje dokładnie ten commit, który obejrzano w podglądzie, więc zmiana wypchnięta po twoim przeglądzie nigdy się nie wkradnie. Umiejętność jest oznaczona swoim repozytorium.

Prywatne repozytoria wymagają sekretu przestrzeni roboczej o nazwie `GITHUB_TOKEN`, dopuszczonego dla `api.github.com`. Zobacz [Aplikacje i połączenia](/guide/connections).

### Zaktualizuj umiejętność z GitHuba

1. W **Ustawienia** → **Umiejętności** wybierz **Sprawdź aktualizacje** przy umiejętności.
2. Jeśli jest nowszy commit, przejrzyj zmiany wiersz po wierszu w `SKILL.md` i pliki **Dodane**, **Zmienione** i **Usunięte**.
3. Wybierz **Zaktualizuj**. W przeciwnym razie zobaczysz **Już aktualne.**

## Umiejętności pisane przez boty

Bot może zapisać umiejętność dla siebie, na przykład po tym, jak przeprowadzisz go przez zadanie, i ulepszać zapisane umiejętności. Umiejętności zapisane przez bota należą do tego bota i pokazują **Zapisane przez bota**.

- Bot może zmieniać tylko własne umiejętności. Umiejętności przestrzeni roboczej mogą zmieniać administratorzy.
- Zapisanie lub zmiana umiejętności to działanie średniego ryzyka. Gdy wymaga twojego zatwierdzenia (zobacz [Autonomia i zatwierdzenia](/guide/autonomy)), karta zatwierdzenia pokazuje całe `SKILL.md` dla nowej umiejętności albo różnice wiersz po wierszu dla zmiany.

## Pomysły na umiejętności z własnej pracy bota

Boty uczą się też z przebiegu swoich uruchomień i proponują umiejętności do twojego zatwierdzenia.

- **Nowa umiejętność.** Gdy bot poradzi sobie z zadaniem, używając co najmniej dwóch narzędzi i żadnej umiejętności, a podobne zadania udały mu się już co najmniej dwa razy wcześniej, opisuje umiejętność z maksymalnie czterech takich uruchomień: nazwę, opis, kroki i użyte narzędzia. Proponuje każdy pomysł raz.
- **Lepsza umiejętność.** Gdy uruchomienie, które użyło umiejętności, kończy się porażką, poprawiasz bota w następnej wiadomości („nie…”, „właściwie…”, „to błąd”) albo reagujesz na jego odpowiedź emotikoną 👎, 😢 lub inną smutną, bot przepisuje umiejętność i mówi, co się zmieniło. 👍 lub ❤️ przy odpowiedzi znaczy, że zadziałało, więc „nie” po nim nie jest traktowane jako poprawka tej odpowiedzi.

Aby przejrzeć pomysły:

1. Dostajesz powiadomienie. Dotknij **Czeka na ciebie** u góry **Czatów**. Pomysły pokazują się jako karty, na przykład „Anna proponuje umiejętność: weekly-report” albo „Anna proponuje ulepszyć weekly-report”.
2. Przeczytaj kroki, narzędzia, których **Używa**, albo zmianę wiersz po wierszu.
3. Wybierz **Zapisz umiejętność** lub **Zastosuj zmianę**, albo **Odrzuć**.

Pomysły czekają na właściciela bota. Aby stosować je bez pytania, dodaj regułę działania, która zezwala botowi na `skills.create` lub `skills.update`. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

Umiejętności z wtyczek nigdy nie są zmieniane w ten sposób.

## Zobacz, jak radzi sobie umiejętność

W **Ustawienia** → **Umiejętności** wybierz **Jak sobie radzi** przy umiejętności, aby zobaczyć, ile razy jej użyto, jak często poszło dobrze, porażki, poprawki, ostatni problem i **Wcześniejsze wersje**. Każda zmiana umiejętności, przez człowieka lub bota, zachowuje stary tekst.

## Umiejętności jako pliki

Każdą umiejętność (i rutynę) można wyeksportować jako pliki Markdown, edytować gdziekolwiek i zaimportować z powrotem albo synchronizować z repozytorium GitHub. Zobacz [Pliki przestrzeni roboczej](/develop/workspace-files).

## Ograniczenia

- Pomysły na umiejętności pojawiają się w **Czeka na ciebie** i jako powiadomienie, nie jako karta na czacie.
- Uczenie się liczy tylko uruchomienia od czasu, gdy funkcja trafiła na twój serwer; starsza historia się nie liczy.
- Uruchomienia w czatach grupowych nie prowadzą do pomysłów na umiejętności.
- Bez osadzeń (klucza API OpenAI albo wspólnego klucza OpenRouter serwera) podobne uruchomienia są dopasowywane tylko po wspólnych słowach.
- Umiejętnościami z wtyczek zarządza się razem z wtyczką. Zobacz [Wtyczki](/develop/plugins).

## Powiązane

- [Rozmowa z botem](/guide/chat)
- [Naucz, pokazując](/guide/teach)
- [Pliki przestrzeni roboczej](/develop/workspace-files)
- [Wtyczki](/develop/plugins)
- [Autonomia i zatwierdzenia](/guide/autonomy)
