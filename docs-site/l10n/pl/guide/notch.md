# Boty w notchu i na pasku menu

Na Macu Casama informuje cię z góry ekranu, niezależnie od tego, która aplikacja jest na wierzchu: postęp bota wokół aparatu (notcha) i na pasku menu. Możesz odpowiedzieć na prośbę, zatrzymać bota albo o coś go zapytać bez otwierania okna Casama.

## Zamykanie okna

Zamknięcie okna Casama zostawia aplikację uruchomioną na pasku menu, więc boty nadal mogą się z tobą skontaktować. **Cmd+Q** kończy aplikację. Kliknij ikonę w Docku, ikonę na pasku menu albo notch, aby przywrócić okno.

## Notch

Gdy bot pracuje nad czymś, co mu zlecasz, notch rośnie, żeby pokazać jego znak i mały wskaźnik. Najedź na niego (albo kliknij), aby otworzyć listę:

- **Pracuje:** bot, to, co robi, w prostych słowach („Przeszukuje internet”), jak długo już to trwa, i **Zatrzymaj**.
- **Czeka na twoje OK:** notch otwiera się sam, nawet gdy na wierzchu jest inna aplikacja, i pokazuje, co bot prosi zrobić. **Zezwól** i **Odmów** odpowiadają od razu; prośba o wysokim ryzyku oferuje też **Otwórz**, aby najpierw przeczytać ją w całości. Nic nigdy nie jest zatwierdzane bez kliknięcia.
- **Prosi o przejęcie kontroli:** **Otwórz** prowadzi do komputera bota.
- **Zakończone:** pokazuje się przez dwie sekundy, a potem notch wraca do spoczynku.

Notch pokazuje też prośby, które pytają cię w uruchomieniu kogoś innego, na przykład w rutynie współpracownika.

### Pytaj z notcha

Otwórz notch i wpisz w polu **Zapytaj bota…**. Wiadomość trafia do bota, którego pytano ostatnio (wybierz innego z menu obok), notch się zamyka, a uruchomienie pokazuje się w notchu jak każde inne. Jeśli z botem nie da się połączyć, otwiera się okno Casama z twoją wiadomością.

Przeciągnij pliki na notch, aby zapytać o nie bota: **Upuść, aby zapytać bota** otwiera Szybkie pytanie z dołączonymi plikami.

### Rozmowa głosowa w notchu

Gdy rozmawiasz głosowo z botem, notch to pokazuje: znak bota, miernik poziomu poruszający się wraz z tym, kto mówi, i czas trwania rozmowy. Najedź na niego, aby zobaczyć **Wycisz** (lub **Włącz dźwięk**) i **Rozłącz**, które robią to samo co przyciski ekranu rozmowy. Rozłączenie zapisuje transkrypcję w czacie, jak zwykle. Kliknij nazwę bota, aby przywrócić okno rozmowy.

### Maki bez notcha

Na Macu bez notcha albo na zewnętrznym wyświetlaczu małą pastylkę zastępuje on u góry ekranu, gdy bot pracuje, i znika, gdy nic się nie dzieje.

## Pasek menu

Ikona Casama na pasku menu ma kropkę, gdy coś cię potrzebuje. Kliknij ją, aby zobaczyć tę samą listę oraz **Szybkie pytanie…**, **Otwórz Casama**, **Ustawienia…** i **Zakończ**.

## Windows i Linux: zasobnik

Windows i Linux nie mają notcha, więc ikona Casama w zasobniku niesie tę samą listę. Kliknij ją, aby zobaczyć każdego pracującego bota i to, co robi, z tymi samymi przyciskami: **Zatrzymaj**, gdy pracuje, **Zezwól** i **Odmów**, gdy prosi o OK, oraz **Otwórz**. Prośby, które pytają cię w uruchomieniu kogoś innego (rutynie współpracownika), pokazują się tu również. Podpowiedź mówi, co jest najważniejsze, a w Linuksie nazwa bota (lub **Czeka na ciebie**) pojawia się obok ikony. **Otwórz Casama** i **Szybkie pytanie…** są na dole.

W GNOME ikona potrzebuje zasobnika, w którym może się znaleźć. Ubuntu ma go jako rozszerzenie **Ubuntu AppIndicators**, które może być wyłączone: włącz je w aplikacji Rozszerzenia albo uruchom `gnome-extensions enable ubuntu-appindicators@ubuntu.com`. Czysty GNOME (Fedora i inne) wymaga rozszerzenia AppIndicator and KStatusNotifierItem Support. Bez zasobnika **Czeka na ciebie** na pasku bocznym aplikacji ma tę samą listę.

## Ustawienia

W **Ustawienia → Aplikacja**, obok **Otwieraj przy logowaniu**:

| Ustawienie | Co robi |
|---|---|
| **Pokazuj boty w notchu** | Wyłącz notch, aby zostawić tylko ikonę na pasku menu. Domyślnie włączone |
| **Otwieraj notch po najechaniu** | Wyłączone: kliknij notch, aby go otworzyć. Domyślnie włączone |

## Prywatność

- Notch nigdy nie pokazuje się na zrzutach ekranu, nagraniach ekranu ani w udostępnianiu ekranu, więc bot patrzący na twój ekran nie przeczyta z niego własnej prośby.
- Nie potrzebuje nowych uprawnień: ani dostępu do ułatwień dostępu, ani nagrywania ekranu, ani monitorowania wprowadzania.
- Działa tylko na kliknięcia. Inne aplikacje nie mogą naciskać jego przycisków.

## Ułatwienia dostępu

VoiceOver czyta każdy wiersz (bota, co robi, jak długo) i każdy przycisk. Przy włączonej opcji **Ogranicz ruch** nic nie pulsuje, a notch otwiera się i zamyka krótkim zanikaniem zamiast sprężyny.
