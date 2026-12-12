# Aplikacje do czatu

Aplikacje do czatu pozwalają dotrzeć do bota z komunikatorów, których już używasz: Telegram, e-mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams i Discord. Bot odpowiada w tym samym wątku, a każda rozmowa pojawia się też w aplikacji Casama. Linear i Jira działają tak samo: przypisz zgłoszenie do bota, a odpowie komentarzem (zobacz [Daj botowi zgłoszenie z Linear lub Jira](#give-a-bot-a-linear-or-jira-issue)).

## Bot Casama w Telegram

W Casama Cloud nie potrzebujesz własnego bota Telegram. Casama prowadzi jednego dla wszystkich, a ty łączysz go jednym stuknięciem:

1. Otwórz **Ustawienia** → **Aplikacje do czatu** → **Połącz Telegram**, albo otwórz bota, potem **Profil bota** → **Zaawansowane** → **Aplikacje do czatu** → **Użyj bota Telegram Casama**.
2. Otwiera się Telegram. Naciśnij **Start**. Zrób to na własnym koncie Telegram: link łączy z tobą to konto Telegram, które go otworzy.
3. Aplikacja pokazuje **Telegram jest połączony**.

Albo zacznij w Telegram: wyślij [@casama_ai_bot](https://t.me/casama_ai_bot) e-mail ze swojego konta Casama. Casama wysyła na ten adres link; otwórz go i stuknij **Połącz** w ciągu 15 minut. Bot daje tę samą odpowiedź, niezależnie od tego, czy adres ma konto.

### Nie znasz jeszcze Casama?

Możesz zarejestrować się z poziomu Telegram. Nie potrzebujesz najpierw aplikacji.

1. Napisz do [@casama_ai_bot](https://t.me/casama_ai_bot) i wyślij swój adres e-mail.
2. Bot mówi, że właśnie wysłał na twój adres link. Link łączy ten Telegram z twoim kontem Casama albo je zakłada, jeśli jesteś nowy, i działa 15 minut. Bot mówi to samo, niezależnie od tego, czy adres ma konto.
3. Otwórz link w e-mailu. Jeśli jesteś nowy, strona pokazuje, co się stanie. Stuknij **Skonfiguruj moje konto**.
4. Casama tworzy twoje konto, pierwszą przestrzeń roboczą („przestrzeń Any”) i pierwszego bota o nazwie Casama, i łączy ten Telegram z tobą. Od razu możesz zacząć czatować w Telegram.

Samo otwarcie linku niczego nie zmienia, więc skaner poczty nie może niczego skonfigurować. Żeby później korzystać z aplikacji, zaloguj się tym samym adresem e-mail ([casama.ai/download](https://casama.ai/download)).

Gdy lista oczekujących Casama Cloud jest włączona, stuknięcie linku bez zaproszenia zapisuje twój adres na [listę oczekujących](/guide/getting-an-invite). Bot mówi ci: „Jesteś na liście oczekujących Casama.” Gdy cię wpuszczą, wysyła wiadomość w Telegram. Wyślij e-mail ponownie, a założy twoje konto.

Masz kod zaproszenia? Wyślij go botowi jako wiadomość (6-znakowy kod znajomego, kod taki jak SHOWHN-DEC8 albo jednorazowy kod `XXXX-XXXX`) albo otwórz link `t.me/casama_ai_bot?start=CODE`. Bot mówi „Kod zaproszenia przyjęty”. Potem wyślij e-mail. Kod jest przechowywany przez dzień. Kod, który się wyczerpał, nadal stawia cię blisko początku listy oczekujących.

Z jednego konta Telegram możesz poprosić o 3 e-maile na godzinę, a dla jednego adresu o 3 na dzień. Jednorazowe adresy e-mail nie dostają e-maili.

Potem:

- Twoje wiadomości trafiają do czatu **Ogólny** z botem, tego samego co w aplikacji, więc możesz kontynuować w dowolnym miejscu. Odpowiedzi wracają do Telegram tylko na wiadomości wysłane z Telegram.
- Przyciski **Zatwierdź** i **Odrzuć** pojawiają się w Telegram, gdy bot potrzebuje twojego OK. Uruchomienia zaczęte z Telegram zawsze pytają jak zwykle, nawet gdy przestrzeń robocza ma włączony Pełny dostęp.
- Zdjęcia, pliki i notatki głosowe działają w obie strony.
- Przy więcej niż jednym bocie zacznij wiadomość od **@Nazwa**, żeby jednorazowo wysłać ją do innego bota, albo wyślij **/bots**, żeby przełączyć. Każda odpowiedź zaczyna się wtedy od nazwy bota.
- **/stop** zatrzymuje to, co robi bot. **/help** wyświetla polecenia. **/disconnect** (albo **Ustawienia** → **Aplikacje do czatu** → **Odłącz Telegram**) odłącza go; historia czatu zostaje.
- Jedno konto Telegram należy do jednego konta Casama. Ponowne połączenie z innego konta lub przestrzeni roboczej je przenosi.
- Osoby, które się nie połączyły, dostają krótką notatkę o tym, jak się połączyć lub zarejestrować, i nic więcej.

Własne serwery mogą prowadzić własnego wspólnego bota z tym samym procesem rejestracji, według własnych zasad serwera (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` go wyłącza). Utwórz bota przez @BotFather i ustaw `TELEGRAM_HOSTED_BOT_TOKEN` i `TELEGRAM_HOSTED_WEBHOOK_SECRET` (dowolny losowy ciąg co najmniej 16 znaków). Bez nich połącz własnego bota osobno dla każdego bota, jak niżej.

## Napisz do Casama: get@casama.app

W Casama Cloud możesz też zacząć e-mailem. Napisz na **get@casama.app** o czymkolwiek, z dowolnej aplikacji pocztowej. Nie trzeba niczego instalować.

1. Casama odpowiada raz, w tym samym wątku, z przyciskiem **Skonfiguruj moje konto**.
2. Stuknij go, a potem stuknij **Skonfiguruj moje konto** na stronie, która się otworzy. Casama tworzy twoje konto, pierwszą przestrzeń roboczą i bota o nazwie Casama, a potem odpowiada na wysłany przez ciebie e-mail.
3. Potem po prostu pisz na get@casama.app, kiedy chcesz. Poczta z twojego adresu trafia do twojego czatu Ogólny z Casama, tego samego co w aplikacji, a odpowiedź wraca e-mailem. Załączone pliki idą razem, a pliki stworzone przez bota są dołączane do jego odpowiedzi.

Masz już konto Casama? Napisz z jego adresu e-mail. Casama odpowie przyciskiem **Połącz**; stuknij go raz, a ten adres zostanie połączony.

- **Inny bot:** zacznij temat lub pierwszy wiersz od jego nazwy, na przykład `@Max what's on today?`.
- **Zatwierdzenia:** gdy bot potrzebuje twojego OK, prośba czeka w aplikacji. Odpowiedź „tak” e-mailem niczego nie zatwierdza.
- **Kto dostaje odpowiedź:** Casama odpisuje tylko na pocztę, której domena nadawcy to potwierdza (SPF, DKIM lub DMARC), nigdy na automatyczne odpowiedzi ani listy mailingowe, i wysyła na jeden adres najwyżej jeden e-mail konfiguracyjny dziennie (trzy tygodniowo). Nikt nie może sprawić, żeby Casama wysłała pocztę na adres, który tylko wpisał.
- **Lista oczekujących:** gdy lista oczekujących Casama Cloud jest włączona, stuknięcie zapisuje nowy adres na listę oczekujących. Casama wyśle na niego nowy link, gdy cię wpuszczą. Wpisz kod zaproszenia w temacie pierwszego e-maila, żeby pominąć kolejkę.
- **Stop:** odpowiedz `stop` na dowolny e-mail od Casama albo napisz do wsparcia, żeby odłączyć adres.

Własne serwery z hostowaną pocztą mogą oferować to samo: ustaw `EMAIL_SIGNUP_NAME` (na przykład `get`) i opcjonalnie `EMAIL_SIGNUP_DAILY_MAX` (e-maile konfiguracyjne dziennie, domyślnie 300).

## WhatsApp (agent osobisty)

Połącz własne konto WhatsApp z botem za pomocą natywnej funkcji WhatsApp **Agenci zewnętrzni** ([Pomoc WhatsApp](https://faq.whatsapp.com/1022679690578731/)) – bez konta Meta Business, identyfikatora numeru telefonu ani publicznego adresu webhooka:

1. W WhatsApp przejdź do **Ustawienia** → **Agenci** → **Dodaj agenta**, nadaj mu nazwę (i opcjonalne zdjęcie) i stuknij **Dodaj**. *(Dostępne w obsługiwanych krajach; do 5 agentów na konto WhatsApp.)*
2. Otwórz czat nowego agenta, stuknij **Informacje o czacie** → **Klucz API** i skopiuj klucz.
3. W Casama otwórz bota → **Profil bota** → **Zaawansowane** → **Aplikacje do czatu** → **Połącz WhatsApp**, wklej klucz API i stuknij **Połącz WhatsApp**.
4. Wyślij wiadomość do nowego agenta w WhatsApp.

Potem:

- Tylko ty możesz pisać do swojego agenta (czat 1:1; bez grup). Twoje wiadomości trafiają do czatu **Ogólny** bota, a odpowiedzi wracają do WhatsApp tylko na wiadomości wysłane z WhatsApp.
- Zdjęcia, audio, filmy i dokumenty działają w obie strony (do 5 MB dla obrazów, 16 MB dla innych plików).
- Gdy krok wymaga twojego zatwierdzenia, Casama wysyła powiadomienie push i krótką notatkę w WhatsApp, żeby można było je sprawdzić w aplikacji.
- Jeśli wygenerujesz klucz ponownie w WhatsApp albo zainstalujesz WhatsApp od nowa, otwórz kanał WhatsApp w **Aplikacje do czatu** i stuknij **Zaktualizuj klucz API**.
- **Uwaga o prywatności:** rozmowy z agentami zewnętrznymi są zarządzane przez Meta w imieniu agenta i nie są szyfrowane end-to-end.

Potrzebujesz zamiast tego numeru firmowego dla wielu klientów? Stuknij **+** w **Aplikacje do czatu**, wybierz **WhatsApp** i przełącz na **Business Cloud API (webhook)**.

## Casama w Messenger

W Casama Cloud możesz też napisać do strony Casama na Facebooku w Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama mówi, że jest asystentem AI, i prosi o twój adres e-mail.

1. Wyślij swój adres e-mail na czacie. Casama wysyła ci link ważny 15 minut: **Skonfiguruj moje konto** dla nowego adresu, **Połącz** dla adresu, który ma już konto. Odpowiedź na czacie jest w obu przypadkach taka sama.
2. Stuknij przycisk na stronie, którą otwiera link. Casama tworzy konto, jeśli trzeba, i łączy twoje konto Messenger.
3. Twoje wiadomości trafiają wtedy do czatu Ogólny z twoim botem, a jego odpowiedzi wracają w Messenger. Zdjęcia i pliki działają w obie strony.

- Zacznij wiadomość od **@Nazwa**, żeby jednorazowo wysłać ją do innego bota.
- Zatwierdzenia czekają w aplikacji. Wyślij **stop** lub **disconnect**, żeby odłączyć.
- Messenger pozwala stronie odpowiadać tylko w ciągu 24 godzin od twojej ostatniej wiadomości, więc wiadomości od bota i alerty nie trafiają do Messenger.
- Jedno konto Messenger należy do jednego konta Casama. Połączenie z innego konta je przenosi.

Własne serwery mogą prowadzić własnego bota strony: utwórz aplikację Meta z produktem Messenger, połącz stronę i ustaw `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` i `MESSENGER_HOSTED_VERIFY_TOKEN` (dowolny losowy ciąg co najmniej 16 znaków). Skieruj webhook aplikacji na `https://<your server>/hooks/messenger/hosted` z tym tokenem weryfikacyjnym, zasubskrybowany na `messages` i `messaging_postbacks`.

## Jak to działa

- Każda aplikacja do czatu jest połączona z jednym botem.
- Bot odpowiada tylko osobom z listy **Dozwoleni nadawcy** aplikacji do czatu. Wiadomości od kogokolwiek innego nie dostają odpowiedzi i są zapisywane w **Aktywności** aplikacji do czatu jako „Zignorowano: nie ma na liście dozwolonych”.
- Każdy zewnętrzny wątek staje się jedną rozmową Casama, zatytułowaną nazwą aplikacji i nadawcy lub tematem, na przykład „Telegram: Ana”. Kolejne wiadomości w tym wątku kontynuują tę samą rozmowę.
- Każda wiadomość dociera do bota z przedrostkiem mówiącym, skąd pochodzi, na przykład `(Telegram, from Ana)`, i zaczyna uruchomienie. Gdy bot coś powie, zanim zacznie pracować („Już się tym zajmuję, przycinam.”), ta linijka trafia do wątku od razu; gdy uruchomienie się kończy, następuje jego końcowa odpowiedź. Wątki e-mailowe są wyjątkiem: e-mail dostaje tylko końcową, kompletną odpowiedź (z załączonymi plikami) plus jeden krótki e-mail „jestem na tym”, jeśli zadanie trwa dłużej niż 60 sekund.
- Jeśli aplikacja dostarczy tę samą wiadomość dwa razy (na przykład Slack ponawia po kilku sekundach), bot odpowie na nią raz.
- Rozmowa należy do osoby, która połączyła aplikację do czatu, a uruchomienia działają w jej imieniu. Ta osoba widzi te czaty w aplikacji.

## Połącz aplikację do czatu

Żeby połączyć aplikację do czatu, musisz zarządzać botem.

1. Otwórz bota, potem **Profil bota** → **Zaawansowane** → **Aplikacje do czatu**.
2. Stuknij **Połącz aplikację do czatu**.
3. Wybierz **Aplikację** i nadaj połączeniu **Nazwę**.
4. Wklej dane logowania z ustawień deweloperskich aplikacji (zobacz tabelę niżej). Są przechowywane w formie zaszyfrowanej i nigdy więcej nie są pokazywane.
5. W sekcji **Dozwoleni nadawcy** dodaj po jednym w wierszu: adresy e-mail (albo `*@example.com` dla całej domeny), numery telefonów lub identyfikatory użytkowników. Możesz zostawić puste i dodać osoby później; do tego czasu bot nie odpowiada nikomu.
6. Stuknij **Dodaj**.
7. Casama pokazuje **Adres webhooka**. Wklej go w ustawieniach webhooka aplikacji. Wyjątkiem jest Telegram: Casama ustawia jego webhook za ciebie.

| Aplikacja       | Co wklejasz                                                                  | Dokąd idzie webhook                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Token bota** z @BotFather                                                   | Ustawiany automatycznie                                          |
| E-mail     | **Adres e-mail**, **Klucz API** Resend i **Sekret podpisu** webhooka     | Webhook przychodzący Resend dla odebranych e-maili                |
| SMS       | **Numer telefonu** Twilio, **Account SID** i **Auth token**                     | Webhook wiadomości przychodzących numeru w Twilio            |
| Slack     | **Token bota** i **Sekret podpisu**                                            | Adres URL żądania Event Subscriptions, zasubskrybowany na `message.im`, `app_mention`, `reaction_added` i `reaction_removed` |
| WhatsApp  | **Identyfikator numeru telefonu**, **Token dostępu** i **Sekret aplikacji** z Cloud API      | Adres URL wywołania zwrotnego webhooka Meta, z **Tokenem weryfikacyjnym**       |
| Messenger | **Token dostępu strony** i **Sekret aplikacji**                                        | Adres URL wywołania zwrotnego webhooka Meta, z **Tokenem weryfikacyjnym**       |
| Feishu    | **App ID**, **App secret**, **Encrypt key** i **Verification token**          | Adres URL żądania subskrypcji zdarzeń aplikacji                   |
| iMessage  | Nic; wybierz swój **Mac**                                                      | Brak                                                       |
| Microsoft Teams | **App ID** bota Azure i jego klucz tajny klienta (**App secret**)             | Punkt końcowy wiadomości bota Azure                         |
| Discord   | **App ID** (identyfikator aplikacji), **Public key** i **Bot token**                   | Adres URL Interactions Endpoint aplikacji                |
| Linear    | **Identyfikator użytkownika bota w trackerze**, **klucz API** i **Sekret podpisu** webhooka | Webhook Linear dla zgłoszeń i komentarzy           |
| Jira      | **Adres witryny (https://…)**, **E-mail konta**, **Identyfikator użytkownika bota w trackerze**, **klucz API** (token API) i **Sekret podpisu** webhooka | Webhook Jira dla utworzenia zgłoszenia, aktualizacji zgłoszenia i utworzenia komentarza |

W WhatsApp i Messenger Casama generuje **Token weryfikacyjny** do konfiguracji w Meta i pokazuje go raz, zaraz po połączeniu. Skopiuj go wtedy.

Żądania każdej aplikacji są sprawdzane, zanim cokolwiek się wydarzy: tajny token Telegram, podpis w stylu Svix w e-mailu, podpis Twilio w SMS-ach, podpisane żądania Slack, `X-Hub-Signature-256` od Meta, podpis żądania Feishu, podpisany token Microsoft w Teams, podpis Ed25519 Discord, `Linear-Signature` i `X-Hub-Signature` Jira. Żądanie, które nie przejdzie sprawdzenia, jest odrzucane. W Feishu musi być ustawiony klucz szyfrowania; Casama odszyfrowuje jego wiadomości.

::: tip
Nie wiesz, jak wygląda identyfikator nadawcy? Połącz z pustą listą **Dozwoleni nadawcy**, a potem poproś tę osobę o wiadomość do bota. Wiadomość pojawi się w **Aktywności** jako zignorowana, razem z jej identyfikatorem. Stuknij **Zezwól**, żeby dodać ją do **Dozwoleni nadawcy**.
:::

## Dozwoleni nadawcy

Dopasowanie jest dokładne i nie rozróżnia wielkości liter. `*@example.com` pasuje do każdego adresu e-mail w tej domenie.

| Aplikacja       | Co wpisać                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | Numeryczny identyfikator użytkownika Telegram tej osoby                                  |
| E-mail     | Jej adres e-mail albo `*@example.com`                                |
| SMS       | Jej numer telefonu w formacie międzynarodowym, na przykład `+13125550123`     |
| Slack     | Jej identyfikator użytkownika Slack                                                    |
| WhatsApp  | Jej numer WhatsApp w takiej postaci, w jakiej wysyła go Meta: same cyfry, bez `+`            |
| Messenger | Jej identyfikator nadawcy ograniczony do strony                                            |
| Feishu    | Jej open id                                                          |
| iMessage  | Numer telefonu lub adres e-mail, z którego pisze                    |
| Microsoft Teams | Jej identyfikator obiektu Microsoft Entra                                  |
| Discord   | Jej identyfikator użytkownika Discord                                                  |
| Linear    | Jej identyfikator użytkownika Linear                                                   |
| Jira      | Jej identyfikator konta Atlassian                                             |

Żeby później zmienić listę, stuknij aplikację do czatu na ekranie **Aplikacje do czatu**, edytuj **Dozwoleni nadawcy** i stuknij **Zapisz**.

W aplikacji do czatu z własnym e-mailem dozwoleni nadawcy są dopasowywani po linii From. Webhook Resend nie zawiera wyników sprawdzania nadawcy, więc Casama odczytuje wyniki z API odebranej poczty Resend, gdy pobiera treść, a bot informuje w Aktywności, gdy nie udało się potwierdzić domeny nadawcy. [Hostowany adres](/guide/bot-email) bota odrzuca niepotwierdzoną pocztę, zamiast ją tylko oznaczać.

## Wątki i odpowiedzi

| Aplikacja       | Jedna rozmowa na                                         | Jak wraca odpowiedź                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Czat albo każdy temat w grupie z tematami                   | Wiadomość w tym samym czacie i w tym samym temacie |
| E-mail     | Nadawca i temat (`Re:` i `Fwd:` są pomijane)           | E-mail z odpowiedzią z `Re:` i nagłówkami wątku |
| SMS       | Numer telefonu                                                 | Wiadomość tekstowa                                |
| Slack     | Wątek Slack                                                 | Odpowiedź w tym wątku                        |
| WhatsApp  | Numer telefonu                                                 | Wiadomość WhatsApp                            |
| Messenger | Nadawca                                                       | Wiadomość w Messenger                           |
| Feishu    | Czat                                                         | Wiadomość w tym samym czacie                    |
| iMessage  | Identyfikator                                                       | Wiadomość iMessage z twojego komputera Mac                     |
| Microsoft Teams | Rozmowa na czacie lub w kanale Teams                     | Odpowiedź w tej samej rozmowie              |
| Discord   | Kanał                                                      | Odpowiedź na polecenie `/ask` albo wiadomość na kanale po 15 minutach |
| Linear    | Zgłoszenie                                                        | Komentarz do zgłoszenia                        |
| Jira      | Zgłoszenie                                                        | Komentarz do zgłoszenia                        |

Odpowiedzi są wysyłane w formacie każdej aplikacji, więc pogrubienie, linki, listy i kod wyglądają poprawnie, zamiast pokazywać surowe `**` i `#`: Telegram i e-mail dostają tekst sformatowany, Slack i WhatsApp własne znaczniki, Jira swój format dokumentu, a SMS, iMessage, Messenger i Feishu czysty tekst z linkami zapisanymi jako „tekst (url)”. Discord, Teams i Linear pokazują Markdown bez zmian. Tabele stają się wyrównanym tekstem tam, gdzie aplikacja ich nie ma.

Gdy bot pracuje, Telegram i Messenger pokazują, że pisze. W Telegram reakcja 👀 na twoją wiadomość oznacza, że dotarła (Slack robi to samo reakcją z oczami).

Długie odpowiedzi są wysyłane w częściach, dzielonych na akapicie, linii, zdaniu lub słowie, żeby nic nie zostało ucięte. Każda część mieści się w limicie aplikacji: 1600 znaków w SMS, 2000 w Messenger i Discord, 4096 w Telegram i WhatsApp, 10 000 w Feishu, 25 000 w Teams, 39 000 w Slack, 30 000 w Jira i 50 000 w Linear.

## Pliki, zdjęcia i notatki głosowe

Pliki idą w obie strony, tak jak w aplikacji Casama.

- **Od bota:** obrazy, wideo, audio i pliki dołączone do odpowiedzi trafiają na czat po tekście, jako zdjęcia, filmy i dokumenty, tam gdzie aplikacja je ma. Dotyczy to multimediów, które bot tworzy, i plików z jego komputera, do których odpowiedź prowadzi linkiem. Przy jednym pliku i krótkiej odpowiedzi tekst idzie jako podpis pliku. Jedna odpowiedź wysyła do 10 plików.
- **Gdy aplikacja nie przyjmie pliku** (za duży, niedozwolony typ albo więcej niż 10), bot wysyła zamiast niego link, z nazwą i rozmiarem. SMS wysyła obrazy do 5 MB przez MMS, a wszystko inne jako link. Teams pokazuje na czacie obrazy do 1 MB, a inne pliki wysyła jako linki.
- **Do bota:** zdjęcia, pliki i notatki głosowe, które ludzie wysyłają, są zapisywane jak załączniki w aplikacji, więc bot może obejrzeć obraz albo przeczytać PDF. Każdy plik może mieć do 25 MB (limit Telegram dla botów to 20 MB), do 10 na wiadomość, i liczą się do dziennego limitu załączników (300 plików i 1 GB) osoby, która połączyła aplikację do czatu. Plik, który nie może dotrzeć, i tak trafia do bota jako notatka z informacją, który to plik i dlaczego. Naklejki, lokalizacje i kontakty nie są jeszcze przekazywane.
- **Notatki głosowe** są też zamieniane na tekst, gdy przestrzeń robocza potrafi transkrybować, więc bot odpowiada na to, co zostało powiedziane.
- **W Discord** dodaj do polecenia slash opcjonalną opcję załącznika, żeby wysłać botowi plik.

Bot wie, w której aplikacji do czatu się znajduje i że jego pliki są tam dostarczane.

**O linkach:** link do pliku działa dla każdego, kto go ma, bez logowania, przez 7 dni. Trafia zawsze tylko do czatu, dla którego został stworzony. Usunięcie pliku w Casama sprawia, że jego linki przestają działać.

Jeśli nie da się wysłać odpowiedzi, błąd widać przy aplikacji do czatu na liście i w jej **Aktywności**.

## Reakcje

Reakcje idą w obie strony w Telegram, Slack i WhatsApp:

- **Do Casama:** gdy ktoś z listy dozwolonych zareaguje na wiadomość w aplikacji do czatu, reakcja pojawia się przy tej wiadomości na czacie Casama, pod jego nazwą z aplikacji do czatu. Bot zobaczy ją przy następnej pracy na czacie. Cofnięcie jej tam cofa ją też w Casama. Reakcje na wiadomości wysłane przed pojawieniem się tej funkcji nie są dopasowywane.
- **Z Casama:** gdy bot zareaguje na wiadomość, reakcja jest dodawana do tej samej wiadomości w aplikacji do czatu. Telegram dopuszcza tylko własny zestaw emoji reakcji: 😂 jest wysyłane jako 🤣, a 😮 jako 😱, a emoji bez bliskiego odpowiednika nie jest tam wysyłane (nadal widać je w Casama).

Uwagi dla poszczególnych aplikacji:

- **Telegram:** w grupach reakcje docierają do bota tylko wtedy, gdy jest administratorem. Aplikacje do czatu połączone przed pojawieniem się reakcji są przełączane przy następnej wiadomości.
- **Slack:** twoja własna aplikacja Slack potrzebuje zakresu `reactions:read` oraz zdarzeń bota `reaction_added` i `reaction_removed`. Aplikacja Slack Casama o nie prosi; przestrzenie robocze, które zainstalowały ją wcześniej, muszą zainstalować ją ponownie.
- **WhatsApp:** reakcje przychodzą jako wiadomości reakcji WhatsApp; nic nie trzeba ustawiać.

Discord, Messenger, Teams, Feishu, iMessage, e-mail, SMS, Linear i Jira nie przekazują reakcji.

## Boty piszące pierwsze

Bot może zacząć nową wiadomość przez jedną ze swoich aplikacji do czatu, na przykład żeby powiedzieć ci, że długie zadanie jest gotowe. Może pisać tylko do osób z listy dozwolonych tej aplikacji, a wysyłanie to działanie wysokiego ryzyka, więc przy domyślnej autonomii najpierw pyta ciebie. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

## Rutyny na wiadomościach

Rutyna może startować, gdy nadejdzie pasująca wiadomość. Filtruj według aplikacji do czatu, nadawcy (działa `*@example.com`), tematu lub treści wiadomości. Bez filtra nadawcy rutyna słyszy tylko osoby z listy dozwolonych aplikacji do czatu. Z filtrem słyszy też tego nadawcę, gdy nie ma go na liście: na przykład rutyna może archiwizować każdą fakturę, którą dostawca wyśle e-mailem, choć dostawca nie może rozmawiać z botem. Wiadomość, która uruchamia rutynę, nie dostaje odpowiedzi. W arkuszu rutyny wybierz **Wiadomości**. Zobacz [Rutyny](/guide/routines).

## Zatwierdzenia na czacie

Gdy uruchomienie zaczęte z Telegram, Slack lub Discord potrzebuje twojego zatwierdzenia, prośba jest też publikowana na czacie z przyciskami **Zatwierdź** i **Odrzuć**. Mogą je nacisnąć tylko osoby z listy dozwolonych aplikacji do czatu; decyzja liczy się jako podjęta przez osobę, która połączyła aplikację do czatu, a przyciski są zastępowane informacją, kto zatwierdził lub odrzucił. Zwykłe powiadomienie i karta w aplikacji nadal działają. W Telegram nic nie trzeba ustawiać: Casama sama pyta Telegram o naciśnięcia przycisków. W Discord naciśnięcia trafiają na ten sam adres URL Interactions Endpoint co polecenia.

## Slack

W Slack ludzie mogą pisać do bota bezpośrednio albo wspomnieć go przez @ na kanale. Wzmianka jest usuwana, zanim bot przeczyta wiadomość. Reakcja z oczami na wiadomości pokazuje, że dotarła.

Gdy uruchomienie zaczęte z wątku Slack potrzebuje twojego zatwierdzenia, prośba jest też publikowana w tym wątku z przyciskami **Zatwierdź** i **Odrzuć**. Mogą je nacisnąć tylko osoby z listy dozwolonych aplikacji do czatu; decyzja liczy się jako podjęta przez osobę, która połączyła aplikację do czatu, a wiadomość podaje potem, kto zatwierdził lub odrzucił. Zwykłe powiadomienie i karta w aplikacji nadal działają. Gdy zdecydujesz w aplikacji Casama (albo prośbie skończy się czas), wątek dostaje linijkę z taką informacją, na przykład „Zatwierdzone w Casama przez Oliver.” Kroki wysokiego ryzyka nigdy nie mają przycisków w aplikacji do czatu: decyduje się o nich w Casama.

Aplikacje do czatu nie potrafią pokazać kart, które bot rysuje w aplikacji Casama. Gdy odpowiedź bota ma tam kartę, aplikacja do czatu dostaje zamiast niej same słowa: pytanie, opcje oznaczone literami i to, co odpowiedzieć.

Żeby używać przycisków z własną aplikacją Slack, włącz **Interactivity** w ustawieniach aplikacji Slack i ustaw jej adres URL żądania na **Adres webhooka** z dopisanym `/interact`. Nadaj tokenowi bota zakresy `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` i `reactions:write` oraz zasubskrybuj zdarzenia bota `app_mention`, `message.im`, `reaction_added` i `reaction_removed`.

### Zainstaluj aplikację Slack Casama

Serwer może prowadzić własną aplikację Slack, żeby ludzie łączyli Slack jednym kliknięciem, zamiast wklejać token bota. Kto prowadzi serwer, rejestruje aplikację Slack i ustawia `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` i `SLACK_SIGNING_SECRET`. Adresy aplikacji Slack to, na publicznym adresie API serwera:

| Ustawienie Slack              | Adres                |
| -------------------------- | ---------------------- |
| Adres URL przekierowania OAuth         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| Adres URL żądania Interactivity  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` zwraca adres logowania Slack. Gdy zatwierdzisz go w Slack, aplikacja do czatu jest tworzona dla tego bota, a ty trafiasz na jej listę dozwolonych. Każda przestrzeń robocza Slack rozmawia z jednym botem Casama przez aplikację serwera; ponowna instalacja dla innego z twoich botów go przenosi. Jeśli przestrzeń robocza już rozmawia z cudzym botem (z innego konta albo współpracownika), instalacja jest odrzucana i nic się nie zmienia: ta osoba musi najpierw usunąć Slack z aplikacji do czatu swojego bota. Bez tych ustawień żądanie odpowiada, że serwer nie ma aplikacji Slack, a ty łączysz własną aplikację Slack z tokenem bota, jak wyżej. W aplikacji to **Dodaj do Slacka** na górze **Aplikacji do czatu** bota. Gotowy manifest aplikacji Slack jest w `infra/slack/` w repozytorium.

Na początku tylko ty możesz rozmawiać z botem. Dodaj identyfikatory użytkowników Slack współpracowników do listy dozwolonych albo otwórz aplikację do czatu i włącz **Każdy w tej przestrzeni roboczej Slacka**: wtedy każdy w tej przestrzeni roboczej Slack może z nim rozmawiać, ale nie goście z innych przestrzeni roboczych we wspólnym kanale (Slack Connect). Przyciski zatwierdzania nadal działają tylko dla osób z listy dozwolonych.

## Microsoft Teams

Ludzie piszą do bota na czatach i kanałach Teams. Na kanale wspomnij go przez @; wzmianka jest usuwana, zanim bot przeczyta wiadomość.

1. W Azure utwórz bota Azure i klucz tajny klienta dla niego.
2. W Casama połącz **Microsoft Teams** z **App ID** bota i kluczem tajnym klienta jako **App secret**.
3. Wklej **Adres webhooka** jako punkt końcowy wiadomości bota Azure i dodaj kanał Teams do bota Azure.

## Discord

### Bot Discord Casama

W Casama Cloud nie potrzebujesz własnej aplikacji Discord. Casama prowadzi jedną dla wszystkich.

1. Otwórz **Ustawienia** → **Aplikacje do czatu** → **Połącz Discord** albo **Aplikacje do czatu** bota → **Użyj bota Discord Casama**.
2. Logowanie Discord otwiera się w przeglądarce. Zezwól Casama. To dodaje polecenia Casama do twojego konta Discord; nie dodaje bota do żadnego serwera.
3. Bot Casama wysyła ci wiadomość bezpośrednią. Odpowiadaj tam jak osobie.

Albo zacznij w Discord: dodaj Casama do swojego konta Discord przez [link instalacyjny](https://discord.com/oauth2/authorize?client_id=1575022225692827819) (lub **Add App** w profilu bota Casama), a potem wyślij botowi adres e-mail ze swojego konta Casama, w wiadomości bezpośredniej albo jako pytanie `/ask`. Casama wysyła na ten adres link; otwórz go i stuknij **Połącz** w ciągu 15 minut. Bot daje tę samą odpowiedź, niezależnie od tego, czy adres ma konto.

#### Nie znasz jeszcze Casama?

Możesz zarejestrować się z poziomu Discord, bez aplikacji. Wyślij botowi Casama swój adres e-mail w ten sam sposób. Link, który Casama wyśle ci e-mailem, zakłada twoje konto: stuknij **Skonfiguruj moje konto**, a Casama utworzy konto, pierwszą przestrzeń roboczą i pierwszego bota o nazwie Casama oraz połączy to konto Discord z tobą. Gdy lista oczekujących Casama Cloud jest włączona, link bez zaproszenia dodaje twój adres do [listy oczekujących](https://casama.ai/waitlist); Casama wyśle e-mail, gdy cię wpuszczą, a wtedy wyślij botowi swój e-mail ponownie. Bot wysyła najwyżej 3 e-maile na godzinę do jednego konta Discord i 3 na dzień na jeden adres, a na jednorazowe adresy nie wysyła wcale.

Twoje wiadomości trafiają do czatu **Ogólny**, tego samego co w aplikacji. Możesz też użyć **/ask** w dowolnym miejscu w Discord (na serwerze, w innej wiadomości bezpośredniej): odpowiedź widzisz tylko ty, chyba że włączysz opcję **share**. Zacznij wiadomość od **@Nazwa**, żeby jednorazowo wysłać ją do innego bota. **/bots** wybiera bota, z którym rozmawiasz, **/stop** zatrzymuje to, co robi, **/help** wyświetla polecenia, a **/disconnect** odłącza Discord. Gdy bot potrzebuje twojego OK, w wiadomości bezpośredniej pojawiają się przyciski **Zatwierdź** i **Odrzuć**. Uruchomienia zaczęte z Discord zawsze pytają, nawet gdy przestrzeń robocza ma włączony Pełny dostęp.

Jedno konto Discord należy do jednego konta Casama; ponowne połączenie z innego konta je przenosi. Jeśli Discord nie pozwala botowi napisać do ciebie pierwszemu (czasem potrzebny jest wspólny serwer), `/ask` nadal działa, a dodanie Casama do konta przez link instalacyjny pozwala botowi się z tobą skontaktować.

Żeby zaoferować to samo na własnym serwerze, zarejestruj aplikację Discord (kroki w `infra/discord/` w repozytorium) i ustaw `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` i `DISCORD_BOT_TOKEN` w API i workerze. Worker utrzymuje jedno otwarte połączenie Gateway dla wiadomości bezpośrednich; przy kilku workerach trzyma je tylko jeden.

### Twoja własna aplikacja Discord

Discord dostarcza zwykłe wiadomości tylko botom, które utrzymują otwarte połączenie na żywo, czego serwer webhooków nie robi. Dlatego z twoim własnym botem rozmawia się przez polecenie slash, takie jak `/ask`, z jedną opcją tekstową na pytanie.

1. W Discord Developer Portal skopiuj **Application ID** i **Public key** aplikacji oraz token bota.
2. W Casama połącz **Discord** z tymi wartościami jako **App ID**, **Public key** i **Bot token**.
3. Wklej **Adres webhooka** jako **Interactions Endpoint URL** aplikacji.
4. Zarejestruj dla aplikacji polecenie slash z jedną opcją tekstową.

Discord pokazuje „myśli…”, gdy bot pracuje. Odpowiedź odpowiada na polecenie, jeśli jest gotowa w ciągu 15 minut, a w przeciwnym razie przychodzi jako wiadomość na kanale.

## Daj botowi zgłoszenie z Linear lub Jira

Połącz Linear lub Jira jako aplikację do czatu i możesz przekazać botowi zgłoszenie tak, jak współpracownikowi.

- **Przypisz zgłoszenie** użytkownikowi trackera, który reprezentuje bota, albo utwórz je od razu jako przypisane. Bot zaczyna pracę od tytułu i opisu zgłoszenia.
- **Skomentuj** zgłoszenie, które ma bot, żeby kontynuować rozmowę. Każde zgłoszenie to jedna rozmowa Casama, więc bot zachowuje kontekst.
- **Odpowiedź bota** jest publikowana jako komentarz do zgłoszenia. Zmiany, które bot sam wprowadza, są ignorowane, więc nie odpowiada na własne komentarze.

Osoby, które przypisują zgłoszenia lub komentują, muszą być na liście **Dozwoleni nadawcy**, według identyfikatora użytkownika Linear lub identyfikatora konta Atlassian.

### Linear

1. Utwórz użytkownika Linear dla bota i skopiuj jego identyfikator. Utwórz dla tego użytkownika osobisty **klucz API**; bot komentuje przy jego użyciu.
2. W ustawieniach Linear dodaj webhook dla **Issues** i **Comments** wskazujący na **Adres webhooka** i skopiuj jego sekret podpisu.
3. W Casama połącz **Linear** z **Identyfikatorem użytkownika bota w trackerze**, **kluczem API** i **Sekretem podpisu**.

### Jira Cloud

1. Utwórz dla bota konto Atlassian i token API.
2. W Casama połącz **Jira** z **Adresem witryny (https://…)**, **E-mailem konta** bota, identyfikatorem jego konta jako **Identyfikatorem użytkownika bota w trackerze**, tokenem API jako **kluczem API** i wymyślonym przez ciebie **Sekretem podpisu**.
3. W ustawieniach systemowych Jira dodaj webhook na **Adres webhooka** z tym sekretem, dla utworzenia zgłoszenia, aktualizacji zgłoszenia i utworzenia komentarza.

Bot nie zmienia statusu zgłoszenia w trakcie pracy; w komentarzu pisze, jak wygląda sytuacja.

Żeby bot używał Linear lub Jira jako narzędzia (szukał zgłoszeń, zakładał nowe), połącz aplikację w [Aplikacje i połączenia](/guide/connections).

## iMessage

iMessage nie ma API dla botów, więc pracę wykonuje twój własny Mac przez aplikację na komputer.

1. Na komputerze Mac otwórz aplikację na komputer i włącz **Użyj tego komputera dla botów**.
2. W sekcji **Co boty mogą robić** zezwól na **Wiadomości (iMessage)**.
3. Nadaj aplikacji na komputer Pełny dostęp do dysku w Ustawieniach systemowych macOS, żeby mogła czytać Wiadomości.
4. W **Aplikacjach do czatu** bota połącz **iMessage** i wybierz swój **Mac**.

Twój Mac odczytuje nowe wiadomości i wysyła odpowiedzi przez aplikację Wiadomości. Casama sprawdza nowe wiadomości co minutę. Pierwsze sprawdzenie tylko ustala punkt startowy, więc na stare wiadomości nigdy nie ma odpowiedzi. Czytane są tylko wiadomości jeden do jednego; czaty grupowe są pomijane. Połączyć go może tylko właściciel Maca i tylko boty dozwolone na tym Macu mogą z niego korzystać. Zdjęcia i pliki idą w obie strony, gdy Mac ma najnowszą aplikację na komputer; do tego czasu pliki bota docierają jako linki. Zobacz [Twój własny komputer](/guide/companion).

## Zarządzanie aplikacją do czatu

Na ekranie **Aplikacje do czatu**:

- Przełącznik obok aplikacji do czatu włącza ją i wyłącza.
- Stuknij aplikację do czatu, żeby zobaczyć jej **Adres webhooka**, edytować **Dozwolonych nadawców** i czytać jej **Aktywność**: odpowiedziano, wysłano, uruchomiono rutynę, zignorowano lub błąd. Stuknij **Zezwól** przy zignorowanej wiadomości, żeby wpuścić tego nadawcę.
- Stuknij **Odłącz**, żeby ją usunąć. Jej zapisane dane logowania są usuwane.

## Ograniczenia

- Feishu nie ma instalacji jednym kliknięciem. Slack ma ją tylko na serwerach z własną aplikacją Slack i na razie tylko przez API.
- Przyciski zatwierdzania są tylko w Telegram i Slack. Gdzie indziej zatwierdzenia przychodzą jak zwykle do aplikacji.
- W Discord bot słyszy tylko swoje polecenie slash, a nie zwykłe wiadomości.
- Czaty grupowe w WhatsApp i iMessage nie są obsługiwane.
- iMessage wymaga włączonego Maca z uruchomioną aplikacją na komputer.
- Adaptery stosują się do publicznej dokumentacji każdego dostawcy i były testowane na zastępnikach, jeszcze nie na każdym dostawcy na żywo. Teams i Discord testowano tylko podpisanymi żądaniami testowymi.
- Jeśli twój serwer stoi za proxy, ustaw `PUBLIC_API_URL`, żeby podpisy i adresy webhooków używały twojego publicznego adresu. Zobacz [Konfiguracja](/self-hosting/configuration).

## Powiązane

- [Adres e-mail bota](/guide/bot-email)
- [Czat](/guide/chat)
- [Rutyny](/guide/routines)
- [Twój własny komputer](/guide/companion)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Głos i rozmowy](/guide/voice)
