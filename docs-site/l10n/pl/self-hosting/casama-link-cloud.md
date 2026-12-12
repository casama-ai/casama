# Modele, komputery i kredyty Casama Cloud

Uruchom własny serwer Casama i pozwól, żeby Casama Cloud płaciła za wywołania modeli, hostowała komputery botów albo jedno i drugie. Twoje boty, czaty, pamięć i pliki zostają na twoim serwerze.

Są dwie drogi:

- **[Droga jednego przełącznika](#use-casama-cloud-models):** włącz **Casama Cloud** w **Ustawienia → Modele**. Bez kopiowania kluczy. To pierwsza połowa tej strony.
- **[Droga z ręcznym kluczem](#the-manual-way-a-casama-link-key):** utwórz klucz Casama Link ręcznie. Potrzebujesz go do komputerów w chmurze i nadal działa dla modeli. To druga połowa.

To płatna połowa Casama Link. Darmowa połowa, czyli adres, do którego dotrze twój telefon, plus powiadomienia, jest w [Używaj serwera na telefonie](/self-hosting/remote-access). Jak obie części do siebie pasują, opisuje [przegląd Casama Link](/guide/casama-link).

Wolisz przestać prowadzić serwer? Zobacz [Przenieś do Casama Cloud](/self-hosting/move-to-cloud).

## Używaj modeli Casama Cloud

Jeden przełącznik sprawia, że twoje boty używają modeli Casama, opłacanych planem Casama Cloud. Możesz go włączyć i wyłączyć w dowolnej chwili.

1. Otwórz **Ustawienia → Modele** i wybierz **Casama Cloud**. Przełącznik widzą tylko administratorzy serwera. Inni widzą, kto płaci.
2. Zaloguj się kontem Casama. Jeśli logowanie przy licencji już się odbyło, ten krok jest pomijany.
3. Wybierz, kto płaci. Wybierz przestrzeń roboczą Casama Cloud, którą posiadasz lub prowadzisz. Jeśli nie masz żadnej, wybierz **Utwórz**.
4. Wybierz plan, chyba że przestrzeń robocza ma już taki, który to pokrywa. Albo wybierz **Najpierw wypróbuj**.
5. Sprawdź ekran podsumowania, a potem wybierz **Włącz Casama Cloud**.

Z terminala, dla serwera bez otwartej aplikacji:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` loguje do Casama Cloud twoim kontem i przekazuje serwerowi jednorazowy kod, więc twoje logowanie do Cloud nigdy nie trafia na serwer. CLI musi też być zalogowane do serwera jako jego administrator. Zobacz [CLI](/develop/cli).

### Kto płaci

Płaci wybrana przez ciebie przestrzeń robocza Casama Cloud, nigdy twoja licencja. Licencja osobista, próbna czy biznesowa nie ma tu nic do powiedzenia. Plan przestrzeni roboczej, wliczone użycie i limit dzienny są wspólne ze wszystkim innym, czego używa w Cloud, i z każdym serwerem, za który płaci. Nie ma osobnej ceny za hostowanie samodzielne. Darmowe plany Cloud się nie liczą: potrzebny jest płatny plan albo kupione kredyty.

### Darmowe użycie na próbę

**Najpierw wypróbuj** daje około $0.50 darmowego użycia, raz na konto Casama: kilkaset wiadomości. Nie wymaga zakupu. Gdy się skończy, ekran prosi o wybranie planu.

### Co jest sprawdzane

Każde wywołanie jest sprawdzane w Casama Cloud, zanim zostanie wykonane:

- **Plan.** Przestrzeń robocza ma płatny plan, kupione kredyty albo pozostałe darmowe użycie.
- **Stanowiska.** Na serwerze biznesowym lub próbnym osoby korzystające z serwera są liczone jak stanowiska w Cloud. Powyżej stanowisk planu każda dodatkowa osoba jest rozliczana według ceny dodatkowej osoby w Cloud. Ekran podsumowania mówi, ile to kosztuje, zanim potwierdzisz.
- **Limit dzienny.** Jeden limit dzienny jest wspólny dla Cloud i każdego serwera, za który płaci przestrzeń robocza, więc używanie go w dwóch miejscach nie wyda więcej niż limit.
- **Kredyty** wystarczają na wywołanie.

### Rozliczenia

Wywołania są rozliczane według ceny, jaką pobiera Casama Cloud, najpierw z wliczonego użycia przestrzeni roboczej, potem z jej kredytów. Te same wywołania widać na ekranie **Rozliczenia** przestrzeni roboczej pod nazwą twojego serwera oraz na ekranie **Użycie** twojego serwera, z pozostałym wliczonym użyciem i dzisiejszymi wydatkami względem limitu.

### Co przełącza ekran podsumowania

- **Czat i praca w tle** przełączają się dla wybranych botów. Domyślnie są to boty bez działającego klucza. Każdy bot pokazuje, czego używał wcześniej i czego używa teraz, i ostrzega, gdy nowy model może odpowiadać krócej lub mniej starannie. Jeśli nie masz pewności, spróbuj najpierw na jednym bocie.
- **Wyszukiwanie w pamięci, obrazy, czytanie na głos i dyktowanie** przełączają się tylko tam, gdzie żaden z twoich własnych kluczy nie obsługuje zadania. Pamięć to dodatkowy wybór: indeksuje się ponownie w tle, a wyszukiwanie po słowach działa, dopóki nie nadgoni.
- **Głos na żywo, rozmowy telefoniczne i wideo** nadal używają twoich własnych kluczy.

Casama wybiera model do każdego zadania i może on się zmieniać, gdy pojawiają się lepsze. Po twojej stronie nie ma nic do aktualizacji.

### Członkowie na serwerze biznesowym lub próbnym

Administratorzy wybierają, kto może używać Casama Cloud (wszyscy albo wybrane osoby), i mogą ustawić limit dzienny na osobę. Osoby widzą **Casama Cloud, płaci** i nazwę przestrzeni roboczej przy modelu bota oraz dostają powiadomienie za pierwszym razem, gdy jeden z ich botów odpowie przez nią.

### Własny klucz jako rezerwa

Włącz **Jeśli Casama Cloud się skończy lub jest niedostępna, użyj mojego klucza**, żeby twoje boty odpowiadały twoim własnym kluczem, gdy Cloud nie może. Każda taka odpowiedź mówi, że pochodzi z twojego własnego klucza. Domyślnie jest wyłączone i pojawia się tylko wtedy, gdy masz działający klucz. Rezerwę w drugą stronę (twój własny klucz zawodzi, odpowiada Cloud) można ustawić w **Gdy Casama Cloud nie może odpowiedzieć**.

### Wyłącz

Wybierz **Wyłącz** na tym samym ekranie. Wymienia każdego bota i klucz, do którego wraca: jego poprzedni klucz, jeśli nadal działa, w przeciwnym razie domyślny klucz przestrzeni roboczej, a w razie braku **Potrzebuje klucza**. Potwierdź, a modele Casama Cloud przestają działać od razu. Nic innego się nie zmienia i możesz włączyć je ponownie w dowolnej chwili.

### Kiedy się zatrzymuje

Nic nie zawodzi po cichu. Boty odpowiadają raz zwykłymi słowami, a rutyny czekają i same ruszają dalej, gdy przyczyna zostanie naprawiona. Serwer sprawdza Casama Cloud co 15 minut, gdy czeka.

| Co się stało | Co widzą osoby | Co zrobić |
| --- | --- | --- |
| Wliczone użycie lub kredyty wyczerpane | „Casama Cloud wyczerpało limit użycia na ten miesiąc.” | **Doładuj** albo **Użyj własnego klucza** |
| Osiągnięto limit dzienny | „Dzisiejszy limit Casama Cloud został wyczerpany.” Mówi, kiedy się odnowi | Poczekaj albo **Użyj własnego klucza** |
| Brak płatnego planu | „Casama Cloud wymaga planu w przestrzeni” i nazwa przestrzeni roboczej | **Zobacz plany** |
| Plan się skończył | „Plan Casama Cloud w przestrzeni” i nazwa przestrzeni roboczej „zakończył się.” Powiadomienia dostajesz 3 dni i 1 dzień wcześniej | **Odnów** albo **Użyj własnego klucza** |
| Plan nie obejmuje wszystkich | „Plan w przestrzeni” i nazwa przestrzeni roboczej „nie obejmuje wszystkich osób korzystających tu z Casama Cloud.” | Administrator: dodaj stanowiska lub zmień plan |
| Ktoś osiągnął swój limit | „Osiągnięto dzisiejszy limit Casama Cloud na tym serwerze.” | **Zapytaj administratora** albo poczekaj na odnowienie limitu |
| Ktoś nie ma uprawnień | „Administrator nie włączył jeszcze Casama Cloud dla twojego konta.” | **Zapytaj administratora** |
| Serwer odłączony lub klucz unieważniony | „Casama Cloud zostało odłączone od tego serwera.” | Administrator: **Połącz ponownie** |
| Brak połączenia z Casama Cloud | Serwer próbuje trzy razy po cichu, potem „Brak połączenia z Casama Cloud w tej chwili. Ponowna próba…” | **Użyj własnego klucza** albo poczekaj |
| Licencja serwera wygasła | Ekran licencji, jak zwykle | Odnów licencję |

Przy włączonej rezerwie każdy z tych przypadków jest obsługiwany twoim własnym kluczem i mówi o tym raz dziennie. Zanim limit zostanie osiągnięty, przy 80% wliczonego użycia lub limitu dziennego, dostajesz jeden baner i powiadomienie z **Doładuj** lub **Użyj własnego klucza**.

Co trafia do Casama Cloud: zobacz [Co trafia do Casama](/self-hosting/what-goes-home#casama-cloud-models).

## Droga ręczna: klucz Casama Link

Użyj klucza utworzonego ręcznie do komputerów w chmurze albo do modeli na serwerze, który nie ma aplikacji, w której można przestawić przełącznik. Rozliczenia są takie same jak powyżej.

### 1. Utwórz klucz w Casama Cloud

Musisz być właścicielem lub administratorem przestrzeni roboczej w chmurze.

1. W aplikacji Casama Cloud otwórz **Ustawienia → Rozliczenia**.
2. Otwórz **Opłaty według serwera, serwery Casama Link i klucze**.
3. W sekcji **Casama Link** wybierz **Nowy klucz Casama Link**.
4. Wpisz **Nazwę serwera**, na przykład `home-server`, i wybierz **Utwórz**.
5. Skopiuj klucz. Zaczyna się od `kcc_` i jest pokazywany tylko raz.

Klucz z aplikacji może obsługiwać zarówno komputery, jak i modele. Przez API możesz wybrać, co klucz może robić, za pomocą `scopes` w `POST /v1/orgs/{id}/link/keys`:

| Zakres           | Pozwala serwerowi                                  | Wydaje kredyty |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Tworzyć komputery w Casama Cloud i z nich korzystać         | Tak            |
| `models`        | Wywoływać modele przez Casama Cloud                 | Tak            |
| `remote_access` | Mieć adres `casama.link`                     | Nie             |
| `push`          | Wysyłać powiadomienia do aplikacji ze sklepów             | Nie             |

Klucz utworzony przez połączenie (`casama selfhost remote on` albo **Użyj na telefonie** w aplikacji) ma tylko `remote_access` i `push`.

### 2. Skonfiguruj swój serwer

Dodaj obie wartości do `.env`:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Potem uruchom `casama selfhost up`. API i worker oferują teraz dostawcę komputerów o nazwie `casama-cloud`.

::: tip Jeden klucz na serwer
Serwer ma jeden `CASAMA_CLOUD_KEY`. Żeby używać razem komputerów w chmurze lub kredytów i dostępu zdalnego, utwórz klucz przez API ze wszystkimi czterema zakresami, ustaw go w `.env`, a potem uruchom `casama selfhost remote on`, które zachowuje klucz mogący już mieć adres. Ponowne łączenie zastępuje klucz takim, który nie może wydawać kredytów.
:::

### 3. Używaj komputerów w chmurze

Utwórz komputer z dostawcą `casama-cloud` przez API:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

Komputer działa w Casama Cloud, a boty używają go jak każdego innego komputera: powłoka, pliki, przeglądarka, usypianie i budzenie. Jeśli serwer nie ma `CASAMA_CLOUD_KEY`, żądanie kończy się błędem `link_cloud_off`. Jeśli klucz nie ma zakresu `computers`, Casama Cloud odmawia z `computers_unavailable`. Zobacz [API](/develop/api) i [Komputery](/guide/computers).

### 4. Użyj klucza do modeli

Gdy klucz jest w `.env`, serwer odczytuje go, kiedy go potrzebuje. Jeśli wybrano drogę jednego przełącznika, pomiń ten krok: serwer ma już klucz. Żeby użyć klucza jako zwykłego klucza modelu, dodaj klucz modelu OpenRouter wskazujący na Casama Cloud, z kluczem Casama Link jako kluczem API:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Potem wybierz ten klucz i model w ustawieniach bota. Casama Cloud przekazuje wywołania do własnego dostawcy modeli (domyślnie OpenRouter) i rozlicza koszt, który ten dostawca zgłasza. Jedno wywołanie może zażądać najwyżej 32 768 tokenów wyjściowych (więcej jest ucinane do tej wartości) i potrzebuje wystarczająco kredytów na swój prompt i to wyjście. Wywołanie strumieniowe, które przerwiesz wcześniej, jest rozliczane za prompt i to, co wyszło, wraz z rozumowaniem.

### Rozliczenia komputerów i kluczy

| Co                | Jak jest rozliczane                                              |
| ------------------- | ------------------------------------------------------------ |
| Czas komputera w chmurze | Za godzinę, od utworzenia lub obudzenia do uśpienia lub usunięcia          |
| Wywołania modeli         | Zgłoszony przez dostawcę koszt, z marżą Casama Cloud     |

Użycie pojawia się na ekranie **Rozliczenia** przestrzeni roboczej w chmurze pod nazwą twojego serwera i jest odliczane od jej kredytów. Gdy kredyty się skończą, nowe komputery, budzenia, polecenia i wywołania modeli są odrzucane z `out_of_credits`, dopóki nie zostaną dodane kredyty. Wywołania modeli zatrzymują się też na ten dzień, gdy przestrzeń robocza osiągnie dzienny limit kredytów na modele. Zobacz [Użycie, budżety i plany](/guide/usage).

Komputery w chmurze podlegają planowi przestrzeni roboczej w chmurze, liczone razem z jej własnymi komputerami hostowanymi: ile komputerów może mieć i uruchomić naraz (`plan_limit`), jej godziny komputera w miesiącu (`computer_hours_exceeded`) i rozmiar komputera (większy zażądany rozmiar jest ucinany do tego z planu). Gdy przestrzeni roboczej skończą się kredyty lub godziny komputera, Casama Cloud sama usypia jej działające komputery, a następne obudzenie przywraca je z tego uśpienia.

### Unieważnij klucz

1. W Casama Cloud otwórz **Ustawienia → Rozliczenia**, a potem **Opłaty według serwera, serwery Casama Link i klucze**.
2. W sekcji **Casama Link** wybierz ikonę usuwania obok serwera.
3. Potwierdź **Unieważnij**.

Ten serwer od razu przestaje korzystać z komputerów w chmurze i kredytów. Jeśli klucz miał też adres, adres również zostaje usunięty.

### Limity

- Podgląd na żywo i terminale komputerów w chmurze nie są dostępne przez Casama Link. Boty nadal mogą korzystać z komputera.
- Aplikacja nie ma opcji wyboru dostawcy `casama-cloud` przy tworzeniu komputera. Użyj API.
- Komputer w chmurze należy do przestrzeni roboczej w chmurze, która utworzyła go jako pierwsza. Inne przestrzenie robocze w chmurze nie mogą z niego korzystać.

## Powiązane

- [Przenieś do Casama Cloud](/self-hosting/move-to-cloud)
- [Co trafia do Casama](/self-hosting/what-goes-home)
- [Przegląd Casama Link](/guide/casama-link)
- [Używaj serwera na telefonie](/self-hosting/remote-access)
- [Dostawcy komputerów](/self-hosting/computers#casama-link-computers)
- [Konfiguracja](/self-hosting/configuration#casama-link)
- [Użycie, budżety i plany](/guide/usage)
- [CLI](/develop/cli)
