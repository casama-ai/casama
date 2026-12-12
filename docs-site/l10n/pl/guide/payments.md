# Płatności z zatwierdzeniem

Bot może zapłacić za ciebie sprzedawcy, na przykład sfinalizować zamówienie w witrynie, jednorazową kartą wirtualną, którą zatwierdzasz za każdym razem. Karty pochodzą z własnego konta Stripe Issuing twojej przestrzeni roboczej, a bot nigdy nie widzi numeru karty.

## Skonfiguruj płatności

Właściciele przestrzeni roboczej łączą płatności jednorazowo.

1. W Stripe upewnij się, że twoje konto ma Issuing.
2. W Casama otwórz **Ustawienia** → **Ustawienia przestrzeni roboczej** → **Płatności**.
3. Wpisz swój **Tajny klucz Stripe (z Issuing)**.
4. W Stripe dodaj webhook wskazujący adres pokazany w sekcji **Skieruj tu webhook Stripe**, dla zdarzeń `issuing_authorization.request` i `issuing_authorization.created`. Wklej jego **Sekret podpisu webhooka** do Casama.
5. Wypełnij dane posiadacza karty: **Nazwa na kartach**, e-mail, adres i kraj.
6. Ustaw limity (zobacz niżej), a potem dotknij **Zapisz**.

Casama sprawdza klucz przed zapisaniem, przechowuje klucz i sekret podpisu w postaci zaszyfrowanej i tworzy posiadacza karty na twoim koncie Stripe.

## Limity wydatków

| Limit                                 | Domyślnie | Co ogranicza                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Limit przestrzeni roboczej na miesiąc (USD)**   | $500    | Zatwierdzone kwoty dla wszystkich botów w tym miesiącu   |
| **Limit na bota na miesiąc (USD)**     | $200    | Zatwierdzone kwoty dla każdego bota w tym miesiącu      |

Limity liczą kwoty wydanych i użytych kart w bieżącym miesiącu kalendarzowym. Prośba, która przekroczyłaby limit, jest odrzucana, zanim powstanie jakakolwiek karta. Wiersz **Płatności** pokazuje, ile wydano w tym miesiącu.

## Jak działa płatność

1. Bot prosi o zapłatę, podając sprzedawcę, kwotę, walutę i powód.
2. Dostajesz kartę zatwierdzenia z kwotą i sprzedawcą, na przykład „na $89.50”. Zatwierdź ją lub odrzuć.
3. Gdy zatwierdzisz, Casama wystawia wirtualną kartę na ten jeden zakup.
4. Bot wypełnia formularz płatności. Dostaje symbole zastępcze, a nie dane karty, a Casama wpisuje prawdziwy numer, datę ważności i kod zabezpieczający na stronie.
5. Gdy sprzedawca obciąża kartę, Stripe prosi Casama o zatwierdzenie w czasie rzeczywistym. Casama zatwierdza tylko właściwe obciążenie, a potem anuluje kartę.

::: warning Płatności zawsze pytają
Każda płatność najpierw pyta ciebie, niezależnie od poziomu autonomii bota, uprawnień „zawsze zezwalaj” lub reguł działania. Wybranie „zawsze zezwalaj” przy zatwierdzeniu płatności nie ma żadnego skutku.
:::

## Reguły kart

Każda karta jest:

- **Jednorazowa.** Po pierwszym zatwierdzonym obciążeniu karta jest anulowana.
- **Ograniczona do kwoty plus 5%**, na pokrycie podatku lub drobnych różnic.
- **Ograniczona do jednej godziny.** Niewykorzystane karty są anulowane automatycznie.
- **Powiązana ze sprzedawcą.** Obciążenie jest zatwierdzane tylko wtedy, gdy charakterystyczne słowo z nazwy zatwierdzonego sprzedawcy pojawia się w nazwie sprzedawcy obciążenia, waluta się zgadza, kwota mieści się w 5%, a karta jest nadal ważna.

Niektóre zakupy nie są nigdy dozwolone i żadna reguła tego nie złagodzi. Casama odrzuca je, zanim powstanie karta, na podstawie sprzedawcy i powodu:

- Papiery wartościowe, akcje i domy maklerskie
- Kryptowaluty
- Karty podarunkowe i przedpłacone
- Przekazy pieniężne i przelewy
- Aplikacje płatnicze używane do płacenia osobom prywatnym

Jako zabezpieczenie każda karta blokuje też te kategorie sprzedawców: brokerów papierów wartościowych, przekazy pieniężne, ładowanie kart z wartością zapisaną i kart podarunkowych, przelewy, instytucje finansowe, wypłaty gotówki i hazard.

## Zachowanie prywatności danych karty

Bot ma do czynienia tylko z symbolami zastępczymi. Casama wypełnia je wyłącznie:

- w narzędziach, które przyjmują sekrety, takich jak wypełnianie formularza internetowego lub wysyłanie żądania HTTP,
- dla karty wydanej do tego samego uruchomienia, dopóki jest ważna.

Wypełnione wartości są usuwane z wyników narzędzi, więc dane karty nigdy nie trafiają do modelu, osi czasu ani logów.

## Przeglądaj płatności

Sekcja **Płatności** w ustawieniach przestrzeni roboczej wymienia pięć najnowszych kart z kwotą, sprzedawcą, statusem i powodem. Statusy to m.in. wydana, użyta, odrzucona, wygasła i anulowana.

## Ograniczenia

- Płatności działają tylko z twoim własnym kontem Stripe Issuing. Karty wystawiane przez Casama w Casama Cloud nie są oferowane.
- Płatności konfigurować i zmieniać limity mogą tylko właściciele.
- Limit na bota dotyczy każdego bota. Nie ma jeszcze ustawienia, które dałoby jednemu botowi inny limit.
- Miesięczne limity są ustawiane w dolarach amerykańskich i porównywane z kwotą każdej karty w żądanej wysokości, bez przeliczania walut.
- Połączenie ze Stripe opiera się na publicznej dokumentacji API Stripe i zostało przetestowane na atrapie, a nie jeszcze na działającym koncie Issuing.

## Powiązane

- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Aplikacje i połączenia](/guide/connections)
- [Użycie i budżety](/guide/usage)
- [Prywatność i dane](/guide/privacy)
