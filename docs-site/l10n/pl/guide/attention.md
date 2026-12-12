# Powiadomienia i uwaga

Boty dają ci znać, gdy potrzebują decyzji, gdy praca jest skończona i gdy coś zauważą. Casama decyduje, jak głośno ci o tym powiedzieć: powiadomienie push od razu, powiadomienie push później albo cicha notatka w skrzynce, która czeka na twoje następne podsumowanie. Na tej stronie ustawisz godziny ciszy, wybierzesz, które boty mogą ci przeszkadzać, i zrozumiesz, dlaczego wiadomość zabrzęczała na telefonie albo nie.

## Dokąd trafiają powiadomienia

Każde powiadomienie ląduje w jednym z trzech miejsc u góry **Czatów**:

| Gdzie | Co zawiera |
| --- | --- |
| Czat bota | To, co bot ci mówi: podsumowania, wyniki rutyn, sugestie i odpowiedzi trafiają do twojego czatu **Ogólny** z nim (albo do tematu, do którego należą). Otwarcie czatu oznacza je jako przeczytane. |
| **Czeka na ciebie** | Zatwierdzenia, prośby o przejęcie kontroli i o sekrety, sugestie i pomysły na umiejętności ze wszystkich twoich botów. Pokazuje się tylko wtedy, gdy coś czeka. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy). |
| **Aktualności** | Powiadomienia przestrzeni roboczej, które nie należą do żadnego czatu (ktoś dołączył, nieodebrane połączenia, polecenia, alerty serwera), oraz strony opublikowane przez twoje boty. Wszystko, co tworzą boty, jest też w [Bibliotece](/guide/library). |

W **Aktualnościach** stuknij **Oznacz wszystkie jako przeczytane**, żeby wyzerować licznik nieprzeczytanych. Zatwierdzenia, prośby o przejęcie kontroli i prośby o sekrety są oznaczane jako przeczytane automatycznie, gdy ktokolwiek na nie odpowie, a otwarcie czatu bota oznacza jego wyniki jako przeczytane.

Jeśli należysz do kilku przestrzeni roboczych, przełącznik przestrzeni pokazuje kropkę, gdy w innej czekają zatwierdzenia lub nieprzeczytane powiadomienia.

## Włącz powiadomienia push

Gdy aplikacja ma po raz pierwszy coś wartego powiadomienia, pokazuje **Włącz powiadomienia**.

1. Stuknij **Włącz**.
2. Zezwól na powiadomienia w systemowym oknie.

Stuknij **Nie teraz**, żeby pominąć; aplikacja zapyta ponownie później.

Push działa w aplikacjach na iOS, Android i macOS oraz w aplikacji internetowej, gdy kompilacja serwera obejmuje web push. Aplikacje na Windows i Linux pokazują powiadomienia systemowe, gdy Casama jest uruchomiona, w oknie lub w zasobniku. Nie mają usługi push, więc nic nie dociera, gdy aplikacja jest zamknięta.

Powiadomienia trafiają na konto zalogowane na telefonie. Gdy się wylogujesz, telefon przestaje dostawać powiadomienia starego konta; gdy ktoś się zaloguje, od razu zaczyna dostawać jego powiadomienia, bez restartu aplikacji.

Gdy aplikacja jest otwarta przed tobą, nic nie brzęczy. Zamiast tego baner u góry aplikacji pokazuje, co przyszło, z przyciskiem **Sprawdź** przy sprawie, która cię potrzebuje, i **Otwórz** przy odpowiedzi.

## Gdy bot odpowiada

Zapytaj bota o coś, opuść czat albo zablokuj telefon, a dostaniesz powiadomienie, gdy odpowiedź będzie gotowa. Pokazuje początek odpowiedzi, a stuknięcie otwiera czat. Jeśli bot nie mógł skończyć, powiadomienie mówi **Nie udało się dokończyć** i dlaczego.

- Tylko w sprawach, o które pytasz na czacie (albo przez wspomnienie bota), i tylko gdy bot potrzebował co najmniej 10 sekund. Szybka odpowiedź przychodzi, gdy jeszcze patrzysz.
- Nigdy dla czatu, który masz otwarty, na żadnym z twoich urządzeń. Jeśli czat jest otwarty na komputerze Mac, telefon też milczy.
- Jedno powiadomienie na czat: nowsza odpowiedź zastępuje starszą, a otwarcie czatu je usuwa.
- Odpowiedzi nie wliczają się do dziennego limitu bota, bo sam o nie prosisz. Cisza nocna nadal je wstrzymuje, a odpowiedź, którą do tego czasu przeczytasz, w ogóle nie wywołuje powiadomienia push.
- We wspólnym czacie powiadomienie dostaje tylko osoba, która zapytała.
- Odpowiedzi w aplikacjach do czatu, takich jak Telegram czy Slack, pochodzą z tych aplikacji, nie z Casama.

Żeby treść odpowiedzi nie pojawiała się na ekranie blokady, włącz **Ukryj treść odpowiedzi** (zobacz niżej). Powiadomienie mówi wtedy tylko, który bot odpowiedział.

## Wybierz, co wysyła powiadomienia push

Otwórz **Ustawienia**, a w sekcji **Aplikacja** stuknij **Powiadomienia**. Każdy rodzaj ma przełącznik. Wyłączony rodzaj nadal ląduje w aplikacji, tylko nie brzęczy.

| Rodzaj | Co obejmuje |
| --- | --- |
| **Odpowiedzi** | Odpowiedź gotowa i nie udało się dokończyć |
| **Czeka na ciebie** | Zatwierdzenia, hasła i przejęcia kontroli, na które czekają twoje boty, oraz nieodebrane połączenia. Gdy jest wyłączone, boty czekają, aż otworzysz aplikację. |
| **Rutyny i podsumowania** | Wyniki rutyn, twoje poranne podsumowanie i wiadomości, które wysyła ci bot |
| **Sugestie i wiadomości od bota** | To, co boty proponują zrobić |
| **Konto** | Kończące się kredyty, projekty, Casama Link i twój serwer |

Na Androidzie każdy rodzaj jest też osobnym kanałem powiadomień, więc możesz zmienić jego dźwięk lub ważność w ustawieniach systemu.

## Zatwierdzanie z powiadomienia

Powiadomienia o zatwierdzeniu mają przyciski **Zatwierdź** i **Odrzuć** na iPhone, komputerze Mac i Androidzie. Najpierw musisz odblokować urządzenie. Aplikacja otwiera się na zatwierdzeniu i pokazuje odpowiedź. Zatwierdzenia wysokiego ryzyka mają tylko **Sprawdź**, co je otwiera, żeby można było najpierw przeczytać wszystko.

Na zegarku przyciski to **Zezwól** i **Odrzuć** i działają bez telefonu: zobacz [Casama na Apple Watch](./apple-watch) i [Casama na Wear OS](./wear-os).

::: tip Własny serwer
Push wymaga projektu Firebase: serwer potrzebuje jego konta serwisowego, a aplikacje muszą być zbudowane z tym samym projektem. Bez tego skrzynka w aplikacji nadal działa. Zobacz [Konfiguracja](/self-hosting/configuration).
:::

## Ustaw ciszę nocną

Cisza nocna wstrzymuje powiadomienia push na noc (albo kiedy wybierzesz). Aplikacja nadal się wypełnia; powiadomienia dochodzą po zakończeniu okna. Są **domyślnie włączone, od 22:00 do 07:00** w twojej strefie czasowej, która podąża za telefonem. Boty w tym czasie nie uruchamiają też zaplanowanych wiadomości od bota; twoje poranne podsumowanie obejmuje noc.

Żeby ją zmienić:

1. Otwórz **Ustawienia**, a w sekcji **Aplikacja** stuknij **Cisza nocna**.
2. Włącz lub wyłącz ciszę nocną.
3. Ustaw **Od** i **Do**. Okno może przekraczać północ, na przykład od 22:00 do 07:00.
4. Stuknij **Zapisz**.

Gdy cisza nocna się kończy, Casama wysyła powiadomienia push, które czekały, z wyjątkiem tych, które zostały już przeczytane w aplikacji.

### Wybierz dla bota

1. Otwórz czat bota, stuknij jego nazwę i stuknij **Powiadomienia od tego bota**. Możesz też poprosić bota, żeby ucichł; uciszenie następuje od razu, ale powrót do twoich zwykłych godzin najpierw pyta ciebie.
2. Wybierz jedno:

| Opcja | Co robi |
| --- | --- |
| **Przestrzegaj mojej ciszy nocnej** (domyślnie) | Używa twojej ciszy nocnej z ustawień |
| **Zawsze mnie powiadamiaj** | Ten bot wysyła powiadomienia push nawet w czasie twojej ciszy nocnej |
| **Własna cisza nocna** | Ten bot używa własnego okna zamiast twojego |

Te ustawienia są tylko twoje. Inne osoby w przestrzeni roboczej ustawiają własne.

## Co ci przeszkadza i kiedy

Powiadomienia dzielą się na trzy grupy.

**Pilne wysyłają powiadomienie od razu**, nawet w czasie ciszy nocnej:

- Zatwierdzenia z czatu lub rozmowy głosowej, bo ktoś czeka w rozmowie.
- Nieodebrane połączenia od bota.
- Wiadomości inicjowane przez bota, które oznaczył jako pilne, na przykład pilna sugestia.

**Bezpośrednie aktualizacje podlegają ciszy nocnej**: zatwierdzenia z rutyn i innej pracy w tle, wiadomości, które wysyła ci bot, prośby o przejęcie kontroli i o sekrety oraz podobne. Przychodzą od razu albo gdy kończy się twoja cisza nocna.

**Wiadomości inicjowane przez boty podlegają regułom uwagi.** To wiadomości, o które nie prosisz w danej chwili: wyniki rutyn, sugestie z wiadomości od bota i podobne. Powiadomienie o sugestii pochodzi od bota, jego własnymi słowami („Zarezerwować przejazd na pokaz na 19:00?”), a niektóre czekają do chwili, gdy mają znaczenie, na przykład godzinę przed wydarzeniem. Każda ma pilność:

| Pilność | Co się dzieje |
| --- | --- |
| Pilna | Wysyła powiadomienie od razu, nawet w czasie ciszy nocnej |
| Zwykła | Wysyła powiadomienie, chyba że jesteś zajęty (zobacz niżej). W czasie ciszy nocnej powiadomienie czeka na koniec okna. |
| Niska | Nigdy nie wysyła powiadomienia. Czeka w skrzynce na twoje następne podsumowanie. |

## Reguły uwagi: gdy jesteś zajęty

Wiadomość inicjowana przez bota o zwykłej pilności nie wysyła powiadomienia, gdy spełnione jest którekolwiek z tych. Trafia do skrzynki i czeka na twoje następne podsumowanie.

| Jesteś zajęty, gdy | Skąd Casama to wie |
| --- | --- |
| Włączony jest tryb Skupienia | Ostatnie zdarzenie Skupienia z twoich urządzeń z ostatnich 12 godzin to „włączone” |
| Prowadzisz samochód | Ostatnie zdarzenie jazdy z ostatnich 3 godzin to „włączone” |
| Jesteś na spotkaniu | W kalendarzu, który udostępniasz z urządzeń, trwa teraz wydarzenie z określonym czasem |
| Bot odezwał się dziś już dość razy | Ten bot wysłał już dziś 5 niepilnych powiadomień push, w twojej strefie czasowej (poranne podsumowanie się nie liczy) |

Dane o Skupieniu, jeździe i kalendarzu pochodzą z tego, co udostępniasz w **Ustawienia → Zaawansowane → Połączenia urządzenia**. Zobacz [Twoje urządzenia](/guide/devices). Dzienny limit liczy się osobno dla każdego bota, więc jeden gadatliwy bot nie zużywa limitu innego.

### Podsumowanie niesie to, co czekało

Twoje poranne podsumowanie pochodzi z opcji **Wiadomości od bota** (w **Profilu bota**). Gdy podsumowanie się uruchamia, zawiera wiadomości, które czekały w ciągu ostatnich 36 godzin, każdą z powodem, dla którego czekała, żeby nic nie przepadło. Zobacz [Rutyny](/guide/routines).

## Dlaczego to widzę?

Wiadomości inicjowane przez boty w skrzynce mają przycisk informacji. Stuknij go, żeby otworzyć **Dlaczego to widzę?**, co pokazuje:

- Regułę, która ją wysłała: rutynę i jej wyzwalacz słowami (na przykład „gdy przyjdziesz do domu”), twoje poranne podsumowanie albo sugestię z wiadomości od bota.
- **Wykorzystane:** rodzaje danych z urządzeń, na które bot patrzył, jeśli jakieś.
- **Pilność:** niska, zwykła lub pilna.
- Dlaczego czekała, jeśli czekała. Na przykład: „Czekała, gdy trwało twoje spotkanie, i przyszła z podsumowaniem”.

Żeby słyszeć mniej od bota, stuknij **Mniej takich**. Bot zapisuje przypiętą preferencję, by wysyłać takie wiadomości tylko wtedy, gdy naprawdę mają znaczenie, albo włączać je do twojego podsumowania. Tylko ty możesz to zrobić dla własnych powiadomień.

## Miesięczny e-mail od Casama

W Casama Cloud możesz dostawać najwyżej jeden e-mail miesięcznie o tym, co nowego i co dalej w Casama. Jest wyłączony, dopóki go nie włączysz.

1. Otwórz **Ustawienia**, a w sekcji **Aplikacja** znajdź **Miesięczny e-mail od Casama**.
2. Włącz go lub wyłącz.

Możesz też zaznaczyć pole przy zakładaniu konta albo odpowiedzieć na małą kartę nad czatami. Każdy e-mail ma link do wypisania się, a wypisanie się tam wyłącza też przełącznik w aplikacji. Usunięcie konta zdejmuje cię z listy. Własne serwery nie pokazują tej opcji.

## Ograniczenia

- Cisza nocna podąża za strefą czasową zgłaszaną przez twoje urządzenia. Aplikacja zapisuje ją po zalogowaniu i za każdym razem, gdy do niej wrócisz, więc po podróży otwórz aplikację raz, żeby przenieść ciszę nocną, podsumowanie i rutyny ze starej strefy do nowej.
- Wiadomości czekające na podsumowanie są dostarczane tylko przez podsumowanie. Jeśli żaden bot nie ma włączonych **Wiadomości od bota**, zostają w skrzynce bez powiadomienia push.
- Skupienie i jazda wymagają urządzenia, które je zgłasza. Zobacz [Twoje urządzenia](/guide/devices), na jakich platformach to działa.
- W Windows i Linux powiadomienia pokazują się tylko wtedy, gdy Casama jest uruchomiona (w oknie lub w zasobniku). Nie mają przycisków Zatwierdź i Odrzuć.
- Plakietka na ikonie aplikacji (iPhone i Mac) zlicza to, co na ciebie czeka: zatwierdzenia, przejęcia kontroli i nieprzeczytane powiadomienia.

## Powiązane

- [Autonomia, zatwierdzenia i zasady działań](/guide/autonomy)
- [Rutyny](/guide/routines)
- [Twoje urządzenia](/guide/devices)
- [Głos](/guide/voice)
