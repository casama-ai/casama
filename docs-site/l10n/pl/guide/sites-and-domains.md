# Witryny i domeny

Witryna, którą zbuduje dla ciebie bot, może trafić do sieci pod adresem, który podasz komuś innemu: nazwą w domenie witryn Casama jednym dotknięciem albo na własnej domenie. Odwiedzający otwierają ją jak każdą stronę, przez HTTPS, bez logowania.

Witryna to jedna z twoich [stron](/guide/pages): ta sama strona w twojej [Bibliotece](/guide/library), z tymi samymi wersjami i zmianami. Umieszczenie jej w sieci czyni stronę publiczną.

## Umieść witrynę w sieci

<ReelEmbed id="e1" />

1. Poproś bota o witrynę, na przykład „Zrób trzystronicową witrynę dla mojej piekarni z formularzem kontaktowym”.
2. Otwórz witrynę w **Bibliotece** i dotknij **Opublikuj w sieci**.
3. Wybierz nazwę adresu. Pełny adres pokazuje się w trakcie pisania, a Casama sprawdza, czy jest wolny.
4. Dotknij **Opublikuj**.

Adres to `https://<name>.<sites domain>`, na przykład `https://crumb-bakery.<sites domain>`. Działa od razu. Gdy witryna jest w sieci, jej ekran pokazuje adres z przyciskami **Kopiuj** i **Otwórz** oraz:

- **Pozwól wyszukiwarkom ją znaleźć**: na początku wyłączone. Gdy jest wyłączone, wyszukiwarki są proszone, aby nie umieszczały witryny na liście. W planie Darmowy zostaje wyłączone.
- **Użyj własnej domeny**: umieszcza witrynę na domenie, którą ma twoja przestrzeń robocza, tam gdzie serwer to oferuje.
- **Cofnij publikację**: zdejmuje witrynę z sieci. Strona staje się prywatna, a adres zostaje twój, więc ponowna publikacja przywraca ją pod tym samym adresem.

Bot może też sam umieścić jedną ze swoich stron w sieci przez `sites.publish`. Zawsze pyta cię o zgodę, bo strona staje się publiczna.

### Nazwy adresów

- Od 3 do 40 znaków: litery od a do z, cyfry i łączniki, bez łącznika na początku i na końcu.
- Niektóre nazwy są zarezerwowane dla Casama (takie jak `www`, `mail`, `api`, `admin`, `login`, `support`), a nazw, które wyglądają jak strona logowania innej firmy (banku, firmy płatniczej, dużego serwisu pocztowego lub społecznościowego), nie można używać.
- Adres witryny możesz zmienić raz dziennie. Stara nazwa jest przechowywana przez 90 dni, więc stare linki nigdy nie pokazują cudzej witryny. Twoja przestrzeń robocza może ją odzyskać wcześniej.

### Co serwuje witryna

- Strona jest stroną główną, pod `/`. Pozostałe pliki witryny są pod własnymi ścieżkami: `/about.html`, `/img/logo.png`. Link do `/about` otwiera `about.html` (lub `about/index.html`).
- Plik `404.html` w plikach witryny jest pokazywany dla adresów, które nie istnieją.
- `robots.txt` i `sitemap.xml` są tworzone za ciebie, chyba że witryna ma własne. Gdy wyszukiwarki nie są dopuszczone, `robots.txt` prosi je, aby trzymały się z daleka.
- Formularze działają na każdej stronie witryny, która przyjmuje dane. Odpowiedzi trafiają do Casama, nigdy na inny serwer. Zobacz [Strony przyjmujące dane](/guide/pages#pages-that-take-input).
- Witryna ładuje tylko własne pliki. Skrypty, style, czcionki i obrazy z innych witryn się nie ładują; zwykłe linki do innych witryn działają.
- Strony aktualizują się dla odwiedzających w ciągu minuty od zmiany.

### Poproś bota o dobrą witrynę

Boty wiedzą, jak zbudować witrynę dla sieci: jeden `index.html`, linki względne, tytuł i opis na każdej stronie, `favicon.ico` i własny `404.html`, jeśli chcesz. Aby potwierdzić własność w Google Search Console, poproś bota o dodanie metatagu lub pliku, który poda Google.

### Plakietka i zgłoszenia

Każda witryna pod adresem Casama pokazuje w rogu mały link **Zrobione w Casama · Zgłoś**. Odwiedzający używają **Zgłoś**, aby powiadomić Casama o phishingu, złośliwym oprogramowaniu lub czymkolwiek nielegalnym. Gdy trzy różne osoby zgłoszą witrynę, przechodzi w tryb offline pod każdym adresem naraz, dopóki ktoś jej nie sprawdzi. Strona samej domeny witryn też przyjmuje zgłoszenia według adresu.

## Użyj własnej domeny

Witryna może też otwierać się pod domeną, którą ma twoja przestrzeń robocza, taką jak `www.crumbbakery.com`. Administratorzy przestrzeni roboczej łączą domeny w **Ustawienia** → **Domeny** albo z ekranu witryny przez **Użyj własnej domeny**.

1. Dotknij **Połącz domenę, którą posiadasz** i wpisz domenę: `crumbbakery.com`, `www.crumbbakery.com` albo subdomenę, taką jak `shop.crumbbakery.com`. Wybierz witrynę, którą ma pokazywać.
2. Casama pokazuje rekordy DNS do dodania, każdy z przyciskiem **Kopiuj**. Dodaj je tam, gdzie prowadzone jest DNS twojej domeny (często u firmy, w której ją kupiono). Gdy Casama zna tę firmę, kroki są napisane pod nią.
3. Casama sprawdza sama: co minutę przez pierwszą godzinę, potem co godzinę. **Sprawdź ponownie** sprawdza teraz. Przy każdym rekordzie widać, czy Casama już go znajduje.
4. Gdy rekordy zostaną znalezione, domena dostaje certyfikat (zwykle w kilka minut), a potem pokazuje **Aktywna**. Odwiedzający adres Casama witryny są od tej chwili kierowani na twoją domenę.

### `www` i domena bez przedrostka

Wpisanie `crumbbakery.com` lub `www.crumbbakery.com` łączy obie. `www` zawsze działa: to jeden rekord CNAME. To, czy samo `crumbbakery.com` może otwierać witrynę, zależy od twojej firmy DNS:

| Twoje DNS | Co dodać dla `crumbbakery.com` |
|---|---|
| Cloudflare | CNAME w katalogu głównym (Cloudflare go spłaszcza), ustawiony na **Tylko DNS**, plus rekord TXT |
| Cokolwiek innego | Włącz **przekierowanie** z `crumbbakery.com` na `https://www.crumbbakery.com` u swojego rejestratora |

Ekran domeny mówi, co ma zastosowanie. Jeden host jest **główny**; każdy inny host witryny kieruje odwiedzających do niego. **Ustaw jako główny** to zmienia.

### Utrzymanie połączenia

- Rekordy zostają na miejscu, dopóki domena pokazuje twoją witrynę. Casama raz dziennie sprawdza, że nadal tam są. Jeśli brakuje ich przez 7 dni z rzędu, domena zostaje **odłączona** i dostajesz e-mail. Przywróć je i dotknij **Sprawdź ponownie**.
- Rekordy, które nigdy się nie znajdą, są porzucane po 7 dniach, a certyfikat, który nie nadchodzi, po 72 godzinach; domena pokazuje **Wymaga uwagi** i dlaczego. **Sprawdź ponownie** zaczyna od początku.
- Domena należy do jednej przestrzeni roboczej naraz. Jeśli inna przestrzeń robocza zaczęła ją łączyć, ale nigdy nie dodała rekordów, możesz ją przejąć po godzinie. Jeśli inna przestrzeń robocza już to udowodniła, Casama pokazuje rekord TXT do dodania, który dowodzi, że domena jest twoja, a potem ją przenosi.
- **Odłącz** usuwa połączoną domenę z Casama. Usuń jej rekordy także u swojej firmy DNS.

Bot może skierować jedną ze swoich witryn na domenę, którą przestrzeń robocza już ma, przez `domains.connect`. Zawsze najpierw pyta o zgodę. Boty nie mogą łączyć, kupować ani przenosić domen.

## Kup domenę

W Casama Cloud administratorzy przestrzeni roboczej w płatnym planie mogą kupić domenę dla witryny bez dotykania DNS.

1. W **Ustawienia** → **Domeny** dotknij **Znajdź domenę** i wpisz nazwę lub kilka słów. Casama pokazuje nazwy z każdym sprzedawanym końcem (.com .net .org .co .io .app .dev .xyz .me .info), z ceną za pierwszy rok i ceną odnowienia. Zajęte i premium nazwy są wyszarzone.
2. Dotknij **Kup**. Za pierwszym razem uzupełnij dane rejestrującego: osoby lub firmy, na którą domena jest zarejestrowana. E-mail zaczyna się od adresu twojego konta. Zaznacz, że akceptujesz [warunki domen](/guide/domain-terms).
3. Zapłać w przeglądarce. Przy włączonym **Odnawiaj automatycznie** płatność zachowuje też twoją metodę płatności do odnowień, a późniejsze zakupy są z niej pobierane bez kroku w przeglądarce.
4. Casama rejestruje domenę, ustawia jej DNS i kieruje ją na wybraną witrynę. Działa po kilku minutach, bez niczego do dodania z twojej strony.

Co warto wiedzieć:

- **Ceny są przed podatkiem**; dostawca płatności dolicza podatek tam, gdzie obowiązuje. Cena odnowienia jest wyliczana z kosztu rejestratora danego dnia i pokazywana na ekranie domeny oraz w powiadomieniu miesiąc wcześniej.
- **Sprzedaż jest ostateczna po zarejestrowaniu domeny.** Jeśli płatnej domeny nie da się zarejestrować (ktoś inny był pierwszy, jej cena wzrosła albo rejestrator ją odrzucił), Casama sama zwraca pełną kwotę i cię o tym informuje.
- **Potwierdź e-mail rejestrującego.** W ciągu 15 dni rejestrator wysyła e-mail na adres rejestrującego; otwórz go i potwierdź. Wymagają tego zasady domen, a domena nie działa, dopóki tego nie zrobisz. Ekran domeny pokazuje ten krok, dopóki nie zostanie wykonany.
- Domena jest rejestrowana na jeden rok naraz i odnawia się co roku. Dane rejestracyjne są prywatne: rejestrator ukrywa je w publicznych zapytaniach bez opłaty.
- Przestrzeń robocza może kupić 3 domeny w pierwszych 30 dniach i 10 miesięcznie potem. Pierwszy zakup zupełnie nowej przestrzeni roboczej jest sprawdzany przez Casama przed rejestracją, co może potrwać kilka godzin.
- Kupowanie i odnawianie pokazują się w sieci, w aplikacji na komputer oraz w aplikacjach na iPhone'a, iPada i Maca w amerykańskim App Store. W aplikacji na Androida i w aplikacjach z App Store gdzie indziej możesz zobaczyć swoje domeny, połączyć je, zarządzać nimi i wyłączyć automatyczne odnawianie; kupuj lub odnawiaj je z Casama w sieci albo w aplikacji na komputer.

Boty mogą sprawdzać nazwy i ceny przez `domains.search`, a ich odpowiedź linkuje do **Znajdź domenę**. Domenę może kupić tylko człowiek.

## Utrzymaj kupioną domenę

Wszystko o kupionej domenie jest na jej ekranie w **Ustawienia** → **Domeny**.

### Odnawianie

- **Odnawiaj automatycznie** (domyślnie włączone) obciąża metodę płatności zapisaną przy zakupie około dwóch tygodni przed wygaśnięciem domeny, po cenie odnowienia z tego dnia. Jeśli obciążenie się nie powiedzie, Casama informuje cię i próbuje ponownie 10, 7 i 3 dni wcześniej.
- Dostajesz powiadomienie i e-mail miesiąc wcześniej (z ceną i informacją, czy zostanie pobrana opłata), tydzień wcześniej i dzień wcześniej. To wymagane powiadomienia o czymś, co posiadasz, więc przychodzą nawet przy wyłączonych innych e-mailach.
- **Odnów teraz** odnawia na rok w dowolnej chwili, w przeglądarce. Wcześniejsze odnowienie nigdy nie traci dni: rok jest dodawany do bieżącej daty wygaśnięcia.
- Przy wyłączonym **Odnawiaj automatycznie** nadal dostajesz każde powiadomienie i nic nie jest pobierane.

### Jeśli wygaśnie

- W dniu wygaśnięcia domena przestaje działać, a razem z nią witryna na niej.
- Przez 25 dni potem nadal można ją odnowić po zwykłej cenie przez **Odnów teraz**. Dostajesz przypomnienie 3 i 20 dni później.
- Potem rejestrator ją odbiera. Może jeszcze dać się przywrócić przez jakiś czas, za opłatą za przywrócenie, po napisaniu do wsparcia; nie jest to gwarantowane.

### Rekordy DNS

**Rekordy DNS** pokazują rekordy domeny, czytane na żywo od rejestratora. Dodawaj, zmieniaj lub usuwaj rekordy A, AAAA, CNAME, MX, TXT i SRV: dla poczty u innego dostawcy (MX, SPF, DKIM, DMARC), subdomeny skierowanej gdzie indziej albo rekordu weryfikacji witryny. Rekordy, których używa twoja witryna Casama, są oznaczone i zablokowane; usuwa je dopiero odłączenie witryny.

Pokazanie innej witryny na subdomenie (`shop.bakery.com`) nie wymaga rekordów: połącz ją, a Casama sama doda jej rekord.

### Dane kontaktowe i e-mail rejestrującego

**Dane kontaktowe** zmieniają dane rejestrującego dla każdej domeny kupionej przez przestrzeń roboczą. Zmieniony e-mail trzeba potwierdzić ponownie: rejestrator wysyła e-mail na nowy adres. Dopóki e-mail rejestrującego nie zostanie potwierdzony, ekran domeny pokazuje ten krok, z przyciskiem **Wyślij ponownie**, a Casama przypomina po 3, 7 i 12 dniach od zakupu.

### Przenoszenie domeny do innego rejestratora

1. Na ekranie domeny dotknij **Przenieś do innego rejestratora**. Nowa domena nie może zostać przeniesiona przez 60 dni od zakupu (zasada domen); ekran podaje datę.
2. Właściciel przestrzeni roboczej wpisuje nazwę domeny, aby potwierdzić. Może się pojawić prośba o ponowne zalogowanie.
3. Casama odblokowuje domenę i raz pokazuje jej kod transferu. Podaj go nowemu rejestratorowi. Właściciel dostaje e-mail, że wydano kod, a administratorzy powiadomienie.
4. **Zablokuj ponownie** blokuje ją znowu, jeśli zmienisz zdanie; Casama blokuje ją ponownie po 14 dniach, jeśli transfer się nie rozpoczął.

Gdy przeniesienie się kończy, domena pokazuje się jako połączona: witryna działa, dopóki DNS domeny u nowego rejestratora nadal wskazuje tutaj.

### Usuwanie przestrzeni roboczej z kupionymi domenami

Domeny pozostają zarejestrowane na swojego rejestrującego do wygaśnięcia, ale przestają się odnawiać, a ich witryny przechodzą w tryb offline. Rejestrujący dostaje jeden e-mail o tym i może poprosić wsparcie o kod transferu, aby je przenieść.

## Ograniczenia

| | Darmowy | Plus | Pro | Max |
|---|---|---|---|---|
| Aktywne witryny | 1 | 3 | 10 | 50 |
| Domeny (połączone lub kupione) | 0 | 1 | 5 | 20 |
| Wyszukiwarki mogą wyświetlać witrynę | Nie | Tak | Tak | Tak |

Gdy dojdziesz do limitu, cofnij publikację jednej witryny, zanim opublikujesz kolejną, albo ulepsz plan. Serwery na własnym serwerze nie mają limitów.

Jeśli twój plan się zmieni, a przestrzeń robocza ma więcej domen, niż obejmuje, przez 14 dni nic się nie zmienia; dowiadujesz się o tym pierwszego i dziesiątego dnia. Potem najnowsze domeny ponad limit zostają **wstrzymane**: odwiedzający są kierowani na własny adres Casama witryny, który nadal działa. Nic nie jest usuwane, a ulepszenie przywraca je w ciągu godziny.

Witryna przestaje działać od razu, gdy jej strona zostanie ustawiona jako prywatna, usunięta z Biblioteki, zdjęta po zgłoszeniach albo gdy jej przestrzeń robocza zostanie zawieszona. Cofnięcie usunięcia ją przywraca.

## Kto może publikować

Każdy, kto może zmieniać stronę: osoba, dla której ją zrobiono, i osoby zarządzające botem. W Casama Cloud trzeba mieć potwierdzony adres e-mail.

## Serwery na własnym serwerze

Adresy witryn są wyłączone, dopóki serwer nie ma domeny witryn, a połączone domeny wymagają, by serwer robił dla nich certyfikaty. Zobacz [Konfiguracja](/self-hosting/configuration#sites-and-domains). Na serwerze na własnym serwerze rekord TXT jest zawsze wymagany.
