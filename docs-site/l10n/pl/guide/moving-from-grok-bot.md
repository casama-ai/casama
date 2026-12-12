# Przejście z Grok Bot na Casama

Ten przewodnik przypisuje pojęcia z Grok Bot do pojęć Casama i prowadzi przez przeniesienie twoich botów. Najszybciej jest wkleić konfigurację każdego bota do Casama: jego nazwa, instrukcje, harmonogramy, umiejętności i aplikacje zostaną przeniesione, a do jego aplikacji zalogujesz się ponownie. Możesz też odtworzyć bota ręcznie.

Casama nie jest powiązana z xAI ani z Grok Bot. Grok Bot jest znakiem towarowym swojego właściciela.

## Co odpowiada czemu

| W Grok Bot | W Casama | Czytaj |
| --- | --- | --- |
| Bot | Bot z własnymi instrukcjami, modelem, pamięcią, umiejętnościami, rutynami i komputerem | [Boty i modele](/guide/bots) |
| Jeden komputer w chmurze współdzielony przez wszystkie twoje boty | Odizolowany komputer z systemem Linux dla każdego bota | [Komputery](/guide/computers) |
| Harmonogramy i zdarzenia | Rutyny: jednorazowe, powtarzalne, spotkania, wiadomości, GitHub lub webhook | [Rutyny i wyzwalacze](/guide/routines) |
| Szablony i rynek szablonów | Otwarta galeria oraz Udostępnij jako szablon i Importuj bota | [Szablony, udostępnianie i import](/guide/sharing) |
| Zespołowe boty w Slacku lub Teams | Aplikacje do czatu połączone z botem oraz przestrzenie robocze dla ludzi | [Aplikacje do czatu](/guide/chat-apps), [Przestrzenie robocze i zespoły](/guide/workspaces) |
| Przepływ, który nagrywasz raz | Naucz, pokazując: nagraj to na komputerze bota, a stanie się umiejętnością | [Naucz, pokazując](/guide/teach) |
| Reguły „Najpierw pytaj” | Poziom autonomii bota i reguły działania | [Autonomia i zatwierdzenia](/guide/autonomy) |
| Tygodniowa pula użycia, potem rozliczanie według kosztu tokenów | Kredyty w Casama Cloud z budżetem na uruchomienie i na dzień albo własne klucze modeli na własnym serwerze | [Użycie, budżety i plany](/guide/usage) |

## Zanim zaczniesz

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Wybierz, gdzie działa Casama.** Casama Cloud ma plan darmowy, a boty działają na modelach wybranych przez Casama. Na własnym serwerze podajesz klucz modelu i możesz użyć dowolnego dostawcy, planu ChatGPT lub modeli lokalnych. Zobacz [hostowanie na własnym serwerze](/self-hosting/) i [cennik](https://casama.ai/pricing).
2. **Zbierz to, co ma każdy bot.** Z Grok Bot zapisz instrukcje każdego bota, jego harmonogramy, używane aplikacje i kanały, w których odpowiada. Jeśli udostępniasz bota jako szablon, jego konfigurację masz w linku do szablonu.
3. **Usuń sekrety z tego, co kopiujesz.** Nie wklejaj kluczy ani haseł do instrukcji. Casama przechowuje dane logowania osobno i nigdy nie podróżują one w szablonie.

## Wklej konfigurację bota

1. W Casama wybierz **Dodaj**, potem **Importuj agenta**, potem **Wklej konfigurację bota** i wybierz **Grok Bot**.
2. **Skopiuj** prompt i wyślij go swojemu botowi w Grok Bot. Odpowie swoją konfiguracją w ustalonym formacie.
3. Wklej całą odpowiedź do Casama i wybierz **Dalej**.
4. Sprawdź nazwę, instrukcje, rutyny, umiejętności i zapisy w pamięci, odznacz to, czego nie chcesz, i zaimportuj.

Harmonogramy stają się rutynami. Zdarzenia nie są przenoszone, a notatka wskazuje najbliższy wyzwalacz Casama dla każdego z nich. Linie wyglądające jak klucze lub hasła są usuwane. Format i to, co w co się zamienia, opisuje [Wklej konfigurację bota](/guide/sharing#paste-a-bot-s-setup).

Jeśli twój bot nie odpowiada w tym formacie, wklej zamiast tego jego instrukcje z Grok Bot: staną się instrukcjami nowego bota.

## Boty ręcznie

1. Na pasku bocznym wybierz **Dodaj**, potem **Nowy bot**.
2. W sekcji **Osobowość** wybierz punkt wyjścia albo zostaw **Pusta**, a potem wklej instrukcje z Grok Bot do **Instrukcje**. Galeria ma [boty startowe](https://gallery.casama.ai/#bot) do typowych zadań.
3. Nadaj mu nazwę, a na własnym serwerze wybierz klucz modelu i model w sekcji **Zaawansowane**.
4. Ustaw, jak często pyta przed działaniem. Nowe boty zaczynają od **Pytaj przy ryzykownych działaniach**.

Główna różnica: każdy bot ma własny komputer. W Grok Bot jeden komputer oraz jeden zestaw plików i logowań jest wspólny dla wszystkich botów danej osoby. W Casama komputer, pliki i logowania bota należą do tego bota, a ty możesz oglądać go na żywo i przejmować kontrolę. Boty w przestrzeni roboczej, które nie mają własnego komputera, używają komputera zespołu tej przestrzeni, jednego na przestrzeń. Zobacz [Komputery](/guide/computers).

Dla każdego bota możesz ustawić limit kosztów, na uruchomienie i na dzień, w jego profilu. Zobacz [Boty i modele](/guide/bots#budgets-and-run-limits).

## Harmonogramy i zdarzenia stają się rutynami

Poproś bota w czacie („W każdy dzień roboczy o 9:00 podsumuj moją skrzynkę”), a sam utworzy rutynę, albo otwórz profil bota, potem **Rutyny**, potem **Nowa rutyna**.

- Harmonogram staje się **Powtarzaj** albo **Raz** dla pojedynczego terminu.
- Zdarzenie staje się **Spotkania** lub **Wiadomości**, albo wyzwalaczem webhooka lub GitHub w sekcji **Zaawansowane**.
- Rutynę możesz ustawić tak, by kończyła się w określonym dniu lub po kilku uruchomieniach.

Casama nie obiecuje dopasowania jeden do jednego dla każdego typu zdarzenia z Grok Bot. Sprawdź każde z nich z listą wyzwalaczy w [Rutyny i wyzwalacze](/guide/routines). Galeria ma [pomysły](https://gallery.casama.ai/#routine) na rutyny, takie jak poranny plan czy przegląd tygodnia.

## Szablony stają się galerią

Grok Bot udostępnia bota jako link, który ktoś inny dodaje jako kopię. Casama robi to samo przez **Profil bota**, potem **Zaawansowane**, potem **Udostępnij jako szablon**: zapisz plik albo skopiuj link, ważny 30 dni. Odbiorcy widzą, co jest w zestawie, a potem go importują. Klucze i logowania nigdy nie wchodzą do szablonu.

Aby zacząć od gotowego bota, rutyny, umiejętności lub aplikacji, przeglądaj [galerię](https://gallery.casama.ai). Odpowiedniki szablonów Grok Bot wymienia [Szablony Grok Bot i ich odpowiedniki w Casama](https://casama.ai/compare/grok-bot-templates).

## Zespołowe boty w Slacku lub Teams stają się aplikacjami do czatu

W Casama aplikacja do czatu łączy jednego bota z jednym komunikatorem: Telegram, e-mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams lub Discord.

1. Otwórz bota, potem **Profil bota**, **Zaawansowane**, **Aplikacje do czatu**, **Połącz aplikację do czatu**.
2. Wybierz Slack lub Microsoft Teams i wklej dane logowania z aplikacji Slack lub bota Azure. Aplikacja do czatu pokaże adres webhooka, który wkleisz z powrotem w narzędziu.
3. W sekcji **Dozwoleni nadawcy** dodaj osoby, które mogą rozmawiać z botem. Dopóki tego nie zrobisz, nie odpowiada nikomu.

Aplikację Slack lub Teams tworzysz samodzielnie, bo Casama nie instaluje jej za ciebie. Każdy wątek staje się jedną rozmową, którą osoby z przestrzeni roboczej widzą też w aplikacji Casama. Aby kilka osób mogło współdzielić bota w Casama, zaproś je do [przestrzeni roboczej](/guide/workspaces): domyślnie każdy tam może rozmawiać z botem, a bota możesz ustawić jako prywatnego dla wybranych osób. Role to Właściciel, Administrator i Członek. Kilka botów możesz też umieścić w jednym [czacie grupowym](/guide/group-chats).

## Nagrane przepływy stają się nauką

Grok Bot potrafi nauczyć się przepływu z jednego nagrania. Casama też, na bocie z komputerem z pulpitem:

1. Otwórz komputer bota, potem **Otwórz podgląd na żywo**, potem **Przejmij kontrolę**.
2. Otwórz **Więcej**, potem **Naucz zadania** i wykonaj zadanie raz. Oznacz wszystko, co wrażliwe, jako sekret.
3. Dotknij **Zatrzymaj**. Bot przygotuje szkic umiejętności z twoich kroków, a ty go przejrzysz, zapiszesz i wypróbujesz.

Możesz też zapisać kroki jako sekwencję, która działa bez modelu. Zobacz [Naucz, pokazując](/guide/teach).

## Adres e-mail bota staje się adresem e-mail bota

Grok Bot daje każdemu kontu jeden adres, wspólny dla wszystkich jego botów. Casama daje każdemu botowi własny: otwórz bota, potem **Profil bota** → **Adres e-mail** i wybierz nazwę. Wiadomość od ciebie jest wiadomością czatu, na którą bot odpowiada; wiadomości od nieznajomych są przechowywane, ale niczego nie uruchamiają. Adresy ze znakiem plus (`ada+shop@`) dają każdemu zadaniu osobny pas, a rutyny mogą je obserwować. Zobacz [Adres e-mail bota](/guide/bot-email).

## Co jest inne

- **Modele.** W Casama Cloud model wybiera Casama. Na własnym serwerze wybierasz go ty, dla każdego bota.
- **Hostowanie.** Grok Bot działa tylko w chmurze xAI. Casama działa w Casama Cloud albo na twoim własnym komputerze lub serwerze (bezpłatnie do użytku osobistego; płatna licencja dla firm).
- **Wydatki.** Casama pokazuje, ile kosztowała każda odpowiedź, a uruchomienie zatrzymuje się po osiągnięciu budżetu.
- **Dojrzałość.** Casama jest nowa i ma mniejszą społeczność niż Grok Bot.

## Dalej

- Ceny obok siebie: [Cennik Grok Bot](https://casama.ai/compare/grok-bot-pricing) i [Czy Grok Bot jest darmowy?](https://casama.ai/compare/is-grok-bot-free)
- Pełne porównanie: [Casama kontra Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
