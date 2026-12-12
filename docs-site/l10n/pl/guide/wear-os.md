---
description: "Casama na Wear OS: odpowiadaj botom, pytaj je głosem i sprawdzaj, który pracuje, z Pixel Watch lub Galaxy Watch. Wymaga Wear OS 3 lub nowszego."
---

# Casama na Wear OS

Aplikacja na zegarek pozwala odpowiadać botom, pytać je o coś głosem i sprawdzać, który pracuje, prosto z nadgarstka. Loguje się sama, działa dalej, gdy telefon jest poza zasięgiem, a wszystko dłuższe zostawia telefonowi.

Wymaga Wear OS 3 lub nowszego (zegarek z 2021 roku lub nowszy, na przykład Pixel Watch albo Galaxy Watch). O Apple Watch przeczytasz w [Casama na Apple Watch](./apple-watch).

## Co możesz zrobić

| Ekran | Co robi |
|---|---|
| **Teraz** | Pierwszy ekran. Najpierw **Czeka na ciebie**, potem każdy pracujący bot z bieżącym krokiem i zegarem, a na końcu to, co uruchomi się dalej. Gdy nic nie czeka: **Wszystko załatwione**. |
| **Czeka na ciebie** | Odpowiedz na prośbę przyciskiem **Zezwól** lub **Odmów**, a na sugestię – **Zrób to** lub **Nie teraz**. |
| **Zapytaj** | Włącza nasłuchiwanie. Powiedz jedną rzecz, a bot odpowie. |
| **Boty** | Do ośmiu botów i informacja, na jakim etapie jest każdy. Dotknij jednego, żeby zobaczyć jego ostatni czat. |
| **Wkrótce** | Rutyny w kolejności uruchamiania, każda z przyciskiem **Uruchom teraz**. |
| **Podsumowanie** | Dzisiejsze poranne podsumowanie, z opcją **Czytaj na głos**. |
| **Ustawienia** | Kto jest zalogowany, jakiego bota używa **Zapytaj**, oraz przełączniki prywatności poniżej. |

Odpowiedź pojawia się jako zwykły tekst, mniej więcej na ekran lub dwa. Dłuższa kończy się napisem „Ciąg dalszy na telefonie”. Karta, strona, plik lub obraz pojawia się jako jedna linijka z **Otwórz na telefonie**. Przesuń w prawo, żeby zamknąć dowolny ekran.

**Otwórz na telefonie** otwiera ten ekran w Casama na twoim telefonie. Jeśli Casama nie jest tam otwarta, zostawia na telefonie powiadomienie; dotknij go, żeby przejść w to samo miejsce.

## Logowanie

**Z telefonu.** Otwórz Casama na zegarku, gdy konto jest zalogowane w Casama na telefonie. Telefon loguje zegarek za ciebie, a oba to pokazują. Jeśli aplikacja na telefonie nie działa, zegarek pokazuje „Otwórz Casama na telefonie, aby dokończyć”; otwórz ją w ciągu piętnastu minut albo dotknij **Spróbuj ponownie** na zegarku. Przy włączonej [blokadzie aplikacji](./privacy) telefon pyta, zanim zaloguje zegarek.

Nowy zegarek pyta telefon sam. Zegarek, który został wylogowany, tego nie robi: dotknij na nim **Zaloguj się**, gdy chcesz go z powrotem.

**Za pomocą kodu.** Na zegarku wybierz **Zaloguj się kodem**. Pokaże kod ważny dziesięć minut. W Casama na telefonie lub komputerze otwórz **Ustawienia → Zegarek → Zaloguj zegarek za pomocą kodu**, wpisz go, sprawdź, który zegarek o to prosi, i dotknij **Zaloguj go**. Działa to z Casama Cloud. Serwer [hostowany samodzielnie](/self-hosting/) loguje zegarek przez telefon.

Zegarek nigdy nie przechowuje twojego hasła. Tworzy własny klucz, trzyma go zaszyfrowanego na zegarku i opuszcza go tylko odcisk klucza.

## Odpowiedz na prośbę

Gdy bot potrzebuje twojego OK, zegarek pokazuje własne powiadomienie z **Zezwól** i **Odmów**. To serwer decyduje, na co może zezwolić zegarek:

| Prośba | Na zegarku |
|---|---|
| Niskie ryzyko | **Zezwól** jednym dotknięciem albo **Odmów** |
| Średnie ryzyko | **Przytrzymaj, by zezwolić**, po tym jak pokaże, co zostanie wysłane lub zmienione, albo **Odmów** |
| Wysokie ryzyko lub płatność | **Sprawdź na telefonie** albo **Odmów** |
| Przejęcie kontroli, hasło, pytanie od połączonej aplikacji, nowa umiejętność | **Otwórz na telefonie** |

**Zawsze zezwalaj** nie ma na zegarku: zmienia sposób działania bota na przyszłość, a to należy do telefonu. **Odmów** działa zawsze. Prośba, na którą ktoś już odpowiedział, pokazuje „Już odpowiedziano”. Z TalkBack **Przytrzymaj, by zezwolić** zamienia się w dotknięcie z pytaniem do potwierdzenia.

**Zrób to** przy sugestii ją uruchamia. Jeśli nie da się jej uruchomić, sugestia zostaje: gdy skończą się kredyty, zegarek pokazuje „Brak kredytów”, a z każdego innego powodu oferuje **Otwórz na telefonie**, gdzie Casama podaje przyczynę.

Wybierz, na ile zegarek może zezwalać, w **Ustawienia → Zegarek → Zezwalaj z zegarka**: **Niskie i średnie ryzyko** (domyślnie), **Tylko niskie ryzyko** albo **Nigdy**.

Gdy aplikacja na zegarku ma własne powiadomienia, Casama każe systemowi nie pokazywać na zegarku kopii z telefonu, więc prośba pojawia się raz. Jeśli wyłączysz powiadomienia Casama na zegarku, kopie z telefonu znów pojawią się na zegarku.

Zegarek jest zalogowany do jednej przestrzeni roboczej, tej, którą wybrano na telefonie. Prośba, sugestia lub odpowiedź z innej z twoich przestrzeni roboczych nadal pojawia się na zegarku, z **Otwórz na telefonie** i bez innych przycisków: odpowiedz na nią na telefonie.

Jeśli czeka więcej rzeczy, niż zegarek może pokazać (nowa umiejętność, pytanie od połączonej aplikacji), lista **Czeka na ciebie** mówi, ile jeszcze jest na telefonie.

## Pytanie głosem

Dotknij **Zapytaj** i mów. Przestaje słuchać po chwili ciszy albo gdy dotkniesz. To, co usłyszał, pokazuje się na chwilę z przyciskiem **Cofnij**, po czym znika. Twoje własne propozycje startowe są pod mikrofonem, a **Wpisz zamiast tego** otwiera głosowe i klawiaturowe wprowadzanie zegarka.

Każde pytanie zaczyna nowy czat, tak jak szybkie pytanie na telefonie. **Odpowiedz**, w powiadomieniu lub przy odpowiedzi bota, kontynuuje ten czat. Jeśli zegarek jest offline, pytanie lub odpowiedź są zachowywane i wysyłane po powrocie sieci, a ekran o tym mówi. Jeśli nic nie usłyszano, pokazuje „Nie dosłyszano” i niczego nie wysyła. Zachowane pytanie, którego serwer nie przyjmie, jest usuwane, a zegarek mówi, które.

Dyktowanie i **Czytaj na głos** korzystają z tej samej usługi głosowej co telefon i kosztują tyle samo. **Rozmawiaj**, czyli rozmowa na żywo, nadal zaczyna się na telefonie: rozmowy na nadgarstku jeszcze nie ma.

## Kafelki i komplikacje

**Kafelki.** Przesuń w lewo od tarczy zegarka i dotknij **+**, żeby dodać:

| Kafelek | Pokazuje | Przycisk |
|---|---|---|
| **Czeka na ciebie** | Liczba i pierwsza prośba | **Zezwól** przy niskim ryzyku, **Otwórz na telefonie** przy tym, na co odpowie tylko telefon, w pozostałych przypadkach **Sprawdź** |
| **Zapytaj** | Twarz bota i dwie propozycje startowe | **Mów** |
| **Wkrótce** | Następna rutyna i ta po niej | **Uruchom teraz** |
| **Bot** | Jeden bot, jego stan, ostatnia linijka | **Zapytaj** |

**Komplikacje.** Dotknij tarczy zegarka i przytrzymaj, żeby dodać:

- **Czeka na ciebie**: liczba (krótki tekst) albo pierwsza prośba (długi tekst).
- **Kredyty**: ile z tego okresu zostało zużyte.
- **Zapytaj**: twarz bota; dotknij, żeby go zapytać.

**Ustawienia → Zegarek** w Casama na telefonie pokazuje, jak dodać każdą z nich.

Bot, którego uruchomisz z zegarka, pojawia się też na tarczy zegarka, gdy pracuje, i znika po zakończeniu. W Wear OS 7 to Live Update.

Kafelki i komplikacje odświeżają się według zegara i za każdym razem, gdy działa aplikacja na zegarku. Ten, który nie mógł się odświeżyć, mówi, jak jest stary. Widżetów Wear jeszcze nie ma; kafelki działają na każdym obsługiwanym zegarku. Serwer nie wypycha jeszcze odświeżeń do kafelka ani komplikacji.

## Prywatność

- Gdy nadgarstek jest opuszczony, zostają liczby, nazwy botów i zegary, a twoje słowa są ukryte. To **Ukrywaj szczegóły, gdy nadgarstek jest opuszczony** w **Ustawieniach** zegarka, domyślnie włączone.
- **Pokazuj szczegóły na zegarku** w Casama na telefonie (**Ustawienia → Zegarek**) wyłącza to, co napisały boty, na każdym zegarku: zegarek pokazuje wtedy tylko liczby i nazwy botów. Jest wyłączone, gdy działa blokada aplikacji, dopóki go nie włączysz.
- **Ukrywaj treść odpowiedzi** (Ustawienia → Powiadomienia) ukrywa treść odpowiedzi na zegarku tak samo jak na telefonie.
- Nic z nagrania nie zostaje na zegarku. Zegarek zachowuje ostatnie podsumowanie i ostatni pokazany czat, a oba kasuje po wylogowaniu.

## Usuń zegarek

W Casama na telefonie otwórz **Ustawienia → Zegarek**, znajdź zegarek w sekcji **Zalogowane zegarki** i dotknij **Usuń**. Zegarek wylogowuje się od razu. Możesz też dotknąć **Wyloguj z tego zegarka** na zegarku albo wylogować się z Casama na telefonie. Kafelki i komplikacje usuniętego zegarka pokazują „Otwórz Casama, aby się zalogować”. Zegarek pozostaje wylogowany, dopóki nie dotkniesz **Zaloguj się** na zegarku.

## Własny serwer

Zegarek łączy się z twoim własnym serwerem, więc serwer musi być dostępny z zegarka. Poza domem użyj adresu [Casama Link](./casama-link). Zaloguj się przez telefon, bo zegarek sam nie pozna adresu serwera. Adres musi zaczynać się od `https` albo być zwykłym `http` w twojej sieci domowej (`localhost`, nazwa `.local` lub adres taki jak `192.168.1.10`); przy każdym innym adresie zegarek zamiast się zalogować, mówi, że nie może dotrzeć do twojego serwera. Powiadomienia push idą przez przekaźnik Casama Cloud, tak jak na telefonie; przy włączonych powiadomieniach prywatnych nie niosą żadnych słów, a resztę zegarek pobiera sam.

## Limity

- Zegarek to nie cała aplikacja. Nie ma ustawień botów, Biblioteki ani rozliczeń.
- Zatwierdzeń na zegarku nie da się jeszcze wyłączyć dla całej przestrzeni roboczej. Każda osoba ustawia własne.
- To nowość: nie sprawdzono jej jeszcze na każdym zegarku.

## Powiązane

- [Casama na Apple Watch](./apple-watch)
- [Widżety i kontrolki](./widgets)
- [Boty na ekranie blokady](./lock-screen)
- [Powiadomienia i uwaga](./attention)
