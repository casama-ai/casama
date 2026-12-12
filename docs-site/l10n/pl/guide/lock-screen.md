# Boty na ekranie blokady

Gdy zaczynasz coś z botem na telefonie, jego postęp podąża za tobą na ekran blokady (Aktywność na żywo na telefonie iPhone, powiadomienie na żywo w Androidzie), więc możesz odłożyć telefon i nadal widzieć, jak idzie.

## iPhone: Aktywności na żywo

Każde uruchomienie, które zaczniesz, dostaje Aktywność na żywo:

- **Na ekranie blokady** (i w StandBy): bot, to, co robi, w prostych słowach („Przeszukuje internet”), jak długo już to trwa i ile wykonał kroków. Pod spodem są **Zatrzymaj** i **Otwórz**.
- **W Dynamic Island**: znak bota i mały wskaźnik, jak mu idzie, z czasem pracy. Dotknij i przytrzymaj, aby zobaczyć bota, jego krok i przyciski.
- **Czeka na twoje OK**: aktywność robi się pomarańczowa i oferuje **Zezwól**, **Odmów** i **Sprawdź**. Zezwól i Odmów działają od razu na miejscu, po Face ID lub kodzie, bez otwierania Casama. Sprawdź otwiera prośbę w Casama, aby przeczytać ją w całości. Prośba o wysokim ryzyku oferuje tylko Sprawdź, więc zawsze najpierw widzisz jej szczegóły. Powiadomienie samej prośby nadal raz zawibruje; aktywność nigdy nie wydaje dźwięku.
- **Zakończone**: zostaje na ekranie blokady przez 15 minut, a potem znika samo. Uruchomienie, które zatrzymasz, znika od razu.

Dotknij aktywności, aby otworzyć czat bota. **Zatrzymaj** zatrzymuje bota od razu, bez otwierania Casama (nie wymaga Face ID: zatrzymanie jest zawsze bezpieczne). Jeśli Casama nie może tego zrobić na miejscu, na przykład tuż po restarcie telefonu, otwiera się i robi to w aplikacji. Zezwól, Odmów i Zatrzymaj wymagają iOS 17 lub nowszego.

Nadąża także, gdy Casama jest zamknięta: serwer wysyła każdy nowy krok (najwyżej jeden na kilka sekund) i od razu wysyła, gdy bot cię potrzebuje albo kończy. Jeśli przez dwie minuty nie przyszła żadna aktualizacja, aktywność przygasa i pokazuje **Otwórz Casama po najnowsze**. Uruchomienia, które nadal trwają po otwarciu Casama, odzyskują swoją aktywność, także te, które iOS zakończył po 8 godzinach.

Pokazywane są uruchomienia, które zaczęły się na tym telefonie lub nadal trwają po otwarciu aplikacji. Tak samo uruchomienia zaczęte na innym urządzeniu, takim jak Mac lub aplikacja internetowa: kilka sekund po rozpoczęciu serwer pokazuje je także na twoim telefonie (zobacz [Boty uruchomione gdzie indziej](#bots-you-start-elsewhere)). Rutyny nie zajmują twojego ekranu blokady.

### Wyłączanie

Aktywności na żywo to ustawienie iPhone'a: **Ustawienia → Casama → Aktywności na żywo**. Po ich wyłączeniu aplikacja nadal pokazuje każde uruchomienie wewnątrz Casama.

## Android: powiadomienie na żywo

Każde uruchomienie, które zaczniesz, dostaje jedno powiadomienie, które zostaje, dopóki bot pracuje:

- **W Androidzie 16 i nowszym** staje się **Aktualizacją na żywo**: znaczkiem na pasku stanu z czasem pracy (lub **Czeka na ciebie**, gdy bot czeka na ciebie) oraz kartą na górze panelu powiadomień i na ekranie blokady.
- **W starszym Androidzie** albo przy wyłączonych Aktualizacjach na żywo dla Casama to zwykłe powiadomienie, które zostaje na górze z botem, jego krokiem i czasem pracy. Rozwiń je, aby zobaczyć dotychczasowe kroki.
- **Przyciski:** **Zatrzymaj** i **Otwórz**, dopóki bot pracuje. Gdy potrzebuje twojego OK: **Zezwól**, **Odmów** i **Sprawdź** (prośba o wysokim ryzyku oferuje tylko Sprawdź). Zatrzymaj, Zezwól i Odmów działają bez wysuwania Casama na wierzch, gdy telefon jest odblokowany; jeśli Casama nie jest uruchomiona, otwierają ją tam, gdzie możesz dokończyć.
- **Zakończone:** przestaje być przypięte i czyści się samo po 15 minutach. Uruchomienie, które zatrzymasz, znika od razu. Jeśli je przesuniesz, nie wróci dla tego uruchomienia.

Nigdy nie wydaje dźwięku: informuje cię powiadomienie samej prośby. Nadąża także przy zamkniętej Casama, z serwera, tak samo jak na telefonie iPhone.

Widżet **Bot** pokazuje działającego bota, jego krok i **Zatrzymaj**, gdy coś trwa. Wszystkie widżety opisuje [Widżety i sterowanie](./widgets). O zegarkach przeczytasz w [Casama na Apple Watch](./apple-watch) i [Casama na Wear OS](./wear-os).

### Wyłączanie

Przytrzymaj powiadomienie albo przejdź do **Ustawienia → Aplikacje → Casama → Powiadomienia**: wyłącz **Boty przy pracy**, aby ukryć te powiadomienia, albo wyłącz Aktualizacje na żywo, aby zostawić zwykłe.

## Boty uruchomione gdzie indziej

Uruchom bota na Macu, w aplikacji internetowej albo na innym telefonie, a kilka sekund później pojawi się także na ekranie blokady tego telefonu, z tymi samymi aktualizacjami i tym samym Zakończone. Telefon, który już pokazuje uruchomienie, nie dostaje drugiego. Na telefonie iPhone wymaga to iOS 17.2 lub nowszego.

Aby uruchomienia z innych urządzeń nie pojawiały się na tym telefonie, wyłącz w Casama **Ustawienia → Aplikacja → Boty uruchomione gdzie indziej**. Uruchomienia zaczęte na tym telefonie nadal się pokazują. Jeśli dzielisz telefon, obsługuje on osobę, która zalogowała się na nim ostatnio, i przestaje, gdy się wylogujesz.

## Co pokazuje ekran blokady

Na obu telefonach: nazwa bota, jego krok ogólnymi słowami i czasy. Nigdy to, czego szuka, nazwy plików, witryny, wiadomości ani temat prośby: to zostaje w aplikacji. Na własnym serwerze z włączonymi **Powiadomieniami prywatnymi** z serwera nie wychodzi nawet nazwa bota ani jego krok (zobacz [Używaj serwera na telefonie](/self-hosting/remote-access#notifications)).
