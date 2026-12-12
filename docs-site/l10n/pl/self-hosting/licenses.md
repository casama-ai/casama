# Licencje

Casama hostowana samodzielnie działa na kluczu licencji. Są trzy rodzaje.

| | Osobista | Próbna | Firmowa |
| --- | --- | --- | --- |
| **Dla kogo** | Jedna osoba, użytek osobisty, na własnym komputerze lub serwerze | Ocena Casama dla firmy | Praca i firmy |
| **Cena** | Za darmo | Za darmo | $29 za aktywnego użytkownika miesięcznie albo $24 miesięcznie przy płatności rocznej. [Napisz do nas](mailto:partners@casama.ai) |
| **Jak to dostać** | Zaloguj się kontem Casama | Poproś na [casama.ai/self-hosted](https://casama.ai/self-hosted); klucz przychodzi e-mailem | Napisz na [partners@casama.ai](mailto:partners@casama.ai); klucz przychodzi e-mailem |
| **Obowiązuje** | 30 dni, odnawia się sama online | 30 dni | Jak uzgodniono |
| **Osoby** | Jeden członek | Ustawiane przez klucz | Aktywni użytkownicy do liczby stanowisk |

## Licencja osobista

Licencja osobista jest bezpłatna. Jest dla jednej osoby i do użytku osobistego, nie do pracy ani firmy. Obejmuje twój własny komputer lub twój własny serwer.

Zawiera to, co ma użytkownik Casama Cloud Pro, bez modeli Casama Cloud: jednego członka, tyle botów, ile uciągnie twoja maszyna, własne klucze dostawców i punkty końcowe zgodne z OpenAI (także lokalne) oraz adres [Casama Link](/self-hosting/remote-access).

Udostępnianie przestrzeni roboczej, jednokrotne logowanie i eksport audytu wymagają licencji firmowej. Zaproszenie drugiej osoby o nią poprosi.

**Żeby ją dostać**, zaloguj się kontem Casama, gdy poprosi o to twój serwer. W aplikacji na komputer to krok konfiguracji. Na serwerze użyj aplikacji Casama połączonej z nim albo uruchom `casama selfhost license personal`. Jeśli nie masz jeszcze konta Casama, możesz je założyć w tym samym kroku: prośba o licencję osobistą wpuszcza twój adres e-mail ponad listę zaproszeń.

## Licencja firmowa

Firma potrzebuje płatnej licencji dla każdego aktywnego użytkownika: $29 za aktywnego użytkownika miesięcznie albo $24 miesięcznie przy płatności rocznej. Aktywny użytkownik to członek, który korzystał z serwera w danym miesiącu. Napisz na [partners@casama.ai](mailto:partners@casama.ai). Licencja roczna może dodać jednokrotne logowanie, przekazywanie dziennika audytu i klucz offline.

### Najpierw wypróbuj

Wpisz swój adres e-mail na [casama.ai/self-hosted](https://casama.ai/self-hosted), a wyślemy ci klucz próbny na 30 dni. Klucz wiąże się z twoim serwerem przy pierwszym odnowieniu.

### Stanowiska

Licencja firmowa liczy aktywnych użytkowników. Gdy wszystkie stanowiska są zajęte, dodanie członka kończy się błędem `license_seats`, dopóki nie dokupisz stanowisk albo kogoś nie usuniesz.

### Klucze offline

Klucz offline, część licencji rocznej, nie odnawia się online. Wpisz go jak każdy inny klucz. Poproś o nowy, zanim wygaśnie.

## Wpisz klucz

Zrób jedno z tych:

- Otwórz aplikację Casama połączoną z twoim serwerem i wybierz wpisanie klucza firmowego.
- Uruchom `casama selfhost license` na serwerze.
- Wpisz go do `.env` jako `CASAMA_LICENSE_KEY`, a potem uruchom `casama selfhost up`.

Dopóki serwer nie ma licencji, pierwszą może wpisać każdy, kto się z nim połączy. Potem zmienić ją może tylko właściciel instancji. Klucz ustawiony w aplikacji albo przez CLI jest zapisany w bazie danych i wygrywa z kluczem w `.env`, gdy jest nowszy.

## Odnowienie

Klucze osobiste i próbne działają 30 dni. Od 20. dnia serwer odnawia je w tle na `api.casama.ai`. Od czasu do czasu potrzebuje wychodzącego HTTPS. Odnowienie wysyła tylko to, co wymienia [Co wraca do domu](/self-hosting/what-goes-home).

## Gdy licencja wygaśnie

Twoje dane nigdy nie są zablokowane. Logowanie, odczyt, eksport i kopie zapasowe nadal działają.

| Kiedy | Co się dzieje |
| --- | --- |
| Przed wygaśnięciem | Wszystko działa |
| 14 dni po wygaśnięciu (okres karencji) | Wszystko działa, a baner mówi, jak odnowić |
| Po okresie karencji | Nowe uruchomienia botów zatrzymują się z `license_expired`. Odczyt, eksport i kopie zapasowe nadal działają |

Odnów albo wpisz nowy klucz, a boty znowu działają.

## Przenoszenie na nowy komputer

Dostajesz jedną licencję osobistą na konto. Żeby się przenieść, zainstaluj Casama na nowym komputerze lub serwerze i zaloguj się tym samym kontem Casama. Licencja przechodzi tam, a stary serwer przestaje ją odnawiać. Klucz starego serwera działa do wygaśnięcia, a potem obowiązuje okres karencji.

Żeby zabrać swoje dane, [zrób kopię zapasową](/self-hosting/operations#back-up-your-server) starego serwera i przywróć ją na nowym.

## Sprawdź swoją licencję

Aplikacja pokazuje stan licencji. `casama selfhost license` pokazuje go w terminalu. Serwer odpowiada też bez logowania:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Zwraca stan (`setup`, `active`, `grace` albo `expired`), edycję, kiedy klucz wygasa, kiedy kończy się okres karencji, członków i stanowiska oraz wersję silnika.

## Warunki

Licencja nie pozwala usuwać ani obchodzić sprawdzania licencji, udostępniać klucza ani oferować silnika innym jako usługi hostowanej. Pełne warunki dostajesz z licencją, a [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) wymienia, co jest open source.

## Powiązane

- [Własny serwer](/self-hosting/)
- [Aktualizacje i wycofywanie](/self-hosting/updates)
- [Co wraca do domu](/self-hosting/what-goes-home)
