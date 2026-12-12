---
description: "Casama na Apple Watch: odpowiadaj swoim botom, zadawaj im pytania głosem i sprawdzaj, kto pracuje. Wymaga watchOS 26 i działa także wtedy, gdy iPhone nie jest w pobliżu."
---

# Casama na Apple Watch

Aplikacja na zegarek pozwala odpowiadać botom, zadawać im pytania głosem i sprawdzać, kto pracuje, prosto z nadgarstka. Loguje się sama, działa dalej, gdy iPhone jest poza zasięgiem, a wszystko, co długie, zostawia telefonowi.

Wymaga watchOS 26 lub nowszego. Informacje o zegarkach z Wear OS znajdziesz w [Casama na Wear OS](./wear-os).

## Co możesz zrobić

| Ekran | Co robi |
|---|---|
| **Teraz** | Pierwszy ekran. Najpierw **Czeka na ciebie**, potem każdy pracujący bot z krokiem i zegarem, a potem to, co uruchomi się dalej. Nic nie czeka: **Wszystko załatwione**. |
| **Czeka na ciebie** | Odpowiedz na prośbę przyciskiem **Zezwól** lub **Odrzuć**, a na sugestię – **Zrób to** lub **Nie teraz**. |
| **Zapytaj** | Otwiera nasłuchiwanie. Powiedz jedną rzecz, a bot odpowie. |
| **Boty** | Do ośmiu botów i to, na jakim etapie jest każdy. Stuknij jednego, by zobaczyć jego ostatni czat. |
| **Wkrótce** | Rutyny w kolejności uruchamiania, każda z przyciskiem **Uruchom teraz**. |
| **Podsumowanie** | Dzisiejsze poranne podsumowanie, z opcją **Przeczytaj na głos**. |
| **Ustawienia** | Kto jest zalogowany, bot, którego używa **Zapytaj**, i przełączniki prywatności poniżej. |

Odpowiedź pojawia się jako zwykły tekst, mniej więcej na ekran lub dwa. Dłuższa kończy się napisem „Ciąg dalszy na telefonie iPhone”. Karta, strona, plik lub obraz pojawia się jako jedna linia z opcją **Otwórz na telefonie iPhone**.

**Otwórz na telefonie iPhone** otwiera to w Casama na telefonie, gdy aplikacja jest otwarta przed tobą. W przeciwnym razie zostawia na telefonie powiadomienie, które po stuknięciu to otwiera.

## Logowanie

**Z iPhone.** Otwórz Casama na zegarku, gdy Casama jest zalogowana na iPhone. Telefon loguje zegarek za ciebie i oba urządzenia to potwierdzają. Jeśli aplikacja na iPhone nie działa albo nikt nie jest jeszcze zalogowany na telefonie, zegarek pokazuje „Otwórz Casama na telefonie iPhone, żeby dokończyć” i zaloguje się, gdy to zrobisz. Gdy włączona jest [blokada aplikacji](./privacy), iPhone zapyta, zanim zaloguje zegarek. Jeśli tam odmówisz, zegarek czeka, aż stukniesz **Spróbuj ponownie**.

**Kodem.** Na zegarku wybierz **Zaloguj się kodem**. Pokaże kod ważny dziesięć minut. W Casama na telefonie lub komputerze otwórz **Ustawienia → Zegarek → Zaloguj zegarek kodem**, wpisz go, sprawdź, który zegarek o to prosi, i stuknij **Zaloguj**. To działa z Casama Cloud. Serwer [hostowany samodzielnie](/self-hosting/) loguje zegarek przez iPhone.

Zegarek nigdy nie przechowuje twojego hasła. Tworzy własny klucz i tylko odcisk tego klucza opuszcza zegarek.

## Odpowiedz na prośbę

Gdy bot potrzebuje twojego OK, na nadgarstek przychodzi powiadomienie z przyciskami **Zezwól** i **Odrzuć**. Serwer decyduje, na co zegarek może zezwalać:

| Prośba | Na zegarku |
|---|---|
| Niskie ryzyko | **Zezwól** jednym stuknięciem albo **Odrzuć** |
| Średnie ryzyko | **Przytrzymaj, żeby zezwolić**, po tym jak zegarek pokaże, co zostanie wysłane lub zmienione, albo **Odrzuć** |
| Wysokie ryzyko albo płatność | **Sprawdź na telefonie iPhone** albo **Odrzuć** |
| Przejęcie kontroli, hasło, pytanie od połączonej aplikacji, nowa umiejętność | **Otwórz na telefonie iPhone** |

**Zawsze zezwalaj** nie ma na zegarku: zmienia to, jak bot zachowuje się odtąd, więc jest to sprawa dla telefonu. **Odrzuć** działa zawsze. Prośba, na którą ktoś już odpowiedział, pokazuje „Już odpowiedziano”.

Zegarek jest zalogowany do jednej przestrzeni roboczej – tej, w której jest twój iPhone. Powiadomienie z innej twojej przestrzeni roboczej nadal dociera na nadgarstek, bez przycisków: informuje, że dotyczy innej przestrzeni roboczej, a **Otwórz na telefonie iPhone** przenosi cię do niej. Przełącz przestrzeń roboczą na telefonie, a zegarek za nią podąży.

Jeśli odpowiedź z powiadomienia nie dojdzie (brak połączenia, problem z serwerem), prośba otwiera się na zegarku i mówi dlaczego, żeby można było spróbować ponownie.

**Czeka na ciebie** pokazuje to, na co zegarek może odpowiedzieć. Gdy czeka więcej, niż się mieści (nowa umiejętność, pytanie od połączonej aplikacji), zegarek mówi, ile jest jeszcze na telefonie.

Na zegarku z funkcją Double Tap zaciśnięcie palców naciska **Zezwól** przy prośbie o niskim ryzyku. Przy włączonym VoiceOver **Przytrzymaj, żeby zezwolić** zamienia się w stuknięcie z pytaniem o potwierdzenie.

Zezwalanie wymaga zegarka na nadgarstku i odblokowanego. Zegarek bez ustawionego kodu może czytać i odrzucać, ale nie zezwalać.

Wybierz, na ile zegarek może zezwalać, w **Ustawienia → Zegarek → Zezwalanie z zegarka**: **Niskie i średnie ryzyko** (domyślnie), **Tylko niskie ryzyko** albo **Nigdy**.

## Pytanie głosem

Stuknij **Zapytaj** i mów. Nasłuchiwanie kończy się po chwili ciszy albo po stuknięciu. To, co zegarek usłyszał, widać przez moment z opcją **Cofnij**, a potem znika. Twoje własne gotowe prośby są pod mikrofonem, a **Wpisz zamiast mówić** otwiera klawiaturę zegarka, pismo odręczne Scribble i dyktowanie.

Każde pytanie zaczyna nowy czat, tak jak szybkie pytanie na telefonie. **Odpowiedz** przy odpowiedzi bota kontynuuje ten czat. Jeśli zegarek jest offline, pytanie jest zachowywane i wysyłane po powrocie, a ekran o tym informuje. Jeśli serwer nie przyjmie zachowanego pytania po kilku próbach, zegarek je porzuca i daje ci znać.

Dyktowanie i **Przeczytaj na głos** używają tej samej usługi głosowej co telefon i kosztują tyle samo. **Rozmowa**, czyli połączenie na żywo, nadal zaczyna się na telefonie: rozmowy na nadgarstku jeszcze nie ma.

## Na tarczy zegarka

**Komplikacje**, które możesz dodać do tarczy:

| Kształt | Komplikacja | Pokazuje |
|---|---|---|
| Liniowa | **Casama** | „Czeka na ciebie: 2”, w przeciwnym razie następna rutyna, a w przeciwnym razie „Wszystko załatwione” |
| Okrągła | **Czeka na ciebie** | Liczba |
| Okrągła | **Zapytaj** | Awatar bota; stuknij, żeby go o coś zapytać |
| Okrągła | **Kredyty** | Ile kredytów zużyto w tym okresie |
| Narożna | **Czeka na ciebie** | Liczba |
| Prostokątna | **Czeka na ciebie** | Kto czego potrzebuje, z przyciskiem **Zezwól** przy prośbie o niskim ryzyku i **Sprawdź** przy pozostałych |
| Prostokątna | **Bot** | Jeden bot, jego stan i bieżący krok |
| Prostokątna | **Wkrótce** | Następna rutyna i odliczanie |

**Inteligentny stos.** Obróć Digital Crown na tarczy. **Czeka na ciebie** pojawia się, gdy coś czeka, **Pracuje** – gdy pracuje bot uruchomiony przez ciebie, **Wkrótce** – tuż przed rutyną, a **Podsumowanie** – po jego nadejściu.

**Sterowanie** (Centrum sterowania, Inteligentny stos i przycisk czynności w Apple Watch Ultra): **Zapytaj Casama**, **Porozmawiaj z botem**, **Uruchom rutynę**.

**Siri.** Powiedz „Zapytaj Casama”, „Uruchom moje poranne podsumowanie w Casama” (z nazwą rutyny) albo „Co czeka na mnie w Casama”.

**Ustawienia → Zegarek** w Casama na iPhone pokazuje, jak dodać każdą z nich. Dotknij tarczy zegarka i przytrzymaj, stuknij **Edytuj**, a potem wybierz Casama.

Komplikacje odświeżają się według własnego harmonogramu zegarka i za każdym razem, gdy działa aplikacja na zegarku. Komplikacja, która nie mogła się odświeżyć przez pół godziny, przestaje pokazywać to, co wiedziała, jakby było aktualne: duża podaje, jak stare są dane („stan z 9:12”), i traci działający zegar oraz przycisk **Zezwól**, a mała pokazuje znak Casama. Serwer nie wysyła jeszcze odświeżeń na tarczę zegarka.

## Prywatność

- Przy opuszczonym nadgarstku zostają liczby, nazwy botów i zegary, a twoje słowa są ukryte. To **Ukryj szczegóły przy opuszczonym nadgarstku** w **Ustawieniach** zegarka, domyślnie włączone.
- **Pokazuj szczegóły na zegarku** w Casama na iPhone (**Ustawienia → Zegarek**) wyłącza na każdym zegarku to, co napisały boty: zegarek pokazuje wtedy tylko liczby i nazwy botów. Jest wyłączone, gdy włączona jest blokada aplikacji, dopóki go nie włączysz. Gdy jest wyłączone, powiadomienie otwarte na zegarku pokazuje bota i „Wymaga zgody” bez treści. Pierwszy rzut oka na powiadomienie, które iPhone przekazuje zegarkowi, rysuje system na podstawie kopii z telefonu, więc ukryj podglądy powiadomień także na iPhone.
- **Ukryj treść odpowiedzi** (Ustawienia → Powiadomienia) ukrywa treść odpowiedzi na zegarku tak samo jak na telefonie.
- Nic z nagrania nie jest przechowywane na zegarku. Zachowuje ostatnie podsumowanie i ostatni pokazany czat, a oba usuwa po wylogowaniu.

## Usuń zegarek

W Casama na iPhone otwórz **Ustawienia → Zegarek**, znajdź zegarek w sekcji **Zalogowane zegarki** i stuknij **Usuń**. Wylogowuje się od razu. Możesz też stuknąć **Wyloguj się z tego zegarka** na zegarku albo wylogować się z Casama na telefonie. Komplikacje usuniętego zegarka pokazują „Otwórz Casama, żeby się zalogować”. Wylogowany zegarek pozostaje wylogowany, dopóki nie stukniesz na nim **Zaloguj się**.

## Własny serwer

Zegarek łączy się z twoim własnym serwerem, więc serwer musi być dla niego osiągalny. Poza domem użyj adresu [Casama Link](./casama-link). Zaloguj się przez iPhone, bo zegarek sam nie pozna adresu serwera. Zegarek wymaga https, z wyjątkiem serwera w twojej sieci domowej (adres w rodzaju `192.168.1.20`, nazwa `.local` albo nazwa bez domeny), z którym łączy się także przez http. Powiadomienia push idą przez przekaźnik Casama Cloud, tak jak na telefonie; przy włączonych powiadomieniach prywatnych nie niosą treści, a resztę zegarek pobiera sam.

## Ograniczenia

- Zegarek to nie cała aplikacja. Nie ma ustawień botów, Biblioteki ani rozliczeń.
- Zatwierdzeń na zegarku nie można jeszcze wyłączyć dla całej przestrzeni roboczej. Każdy ustawia je sam.
- Apple Watch, który zostaje na watchOS 10 lub wcześniejszym, zachowuje tylko lustrzane powiadomienia i nic więcej.
- To nowość: nie wypróbowano jej jeszcze na każdym zegarku.

## Powiązane

- [Casama na Wear OS](./wear-os)
- [Widżety i sterowanie](./widgets)
- [Boty na ekranie blokady](./lock-screen)
- [Powiadomienia i uwaga](./attention)
