# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link łączy serwer Casama, który prowadzisz sam, z przestrzenią roboczą w Casama Cloud. Dawniej nazywał się Casama Connect, a jego płatna część Cloud Connect.

Ma dwie części. Możesz używać jednej z nich albo obu.

| Część | Co daje twojemu serwerowi | Koszt | Od czego zacząć |
| --- | --- | --- | --- |
| **Zdalny dostęp** | Adres `https://….casama.link`, do którego telefon dotrze bez domeny i otwartych portów, logowanie przez zeskanowanie kodu i powiadomienia w aplikacjach z App Store i Google Play | Darmowy w każdym planie. Podgląd wideo na żywo poza komputerem jest dostępny od planu Plus. | [Używaj swojego serwera na telefonie](/self-hosting/remote-access) |
| **Komputery w chmurze i kredyty** | Komputery botów działające w Casama Cloud i wywołania modeli opłacane z kredytów Casama Cloud | Rozliczane na przestrzeń roboczą w chmurze | [Komputery w chmurze i kredyty](/self-hosting/casama-link-cloud) |

Casama Link wymaga konta Casama Cloud. Zobacz [Zakładanie konta](/guide/getting-an-invite).

Twoje boty, czaty, pamięć i pliki w obu przypadkach zostają na twoim serwerze. Casama Cloud zachowuje zapis o połączonym serwerze (jego nazwę, adres i kiedy ostatnio się zgłosił) i przekazuje to, czego potrzebuje używana przez ciebie część: powiadomienia dla zdalnego dostępu, polecenia komputera i wywołania modeli dla części płatnej.

<ReelEmbed id="i2" />

## Którego potrzebuję?

- **Mój serwer działa na moim komputerze Mac lub PC i chcę z niego korzystać na telefonie.** Zdalny dostęp. Uruchom `casama selfhost remote on` albo wybierz **Używaj na telefonie** w **Ustawienia → Casama Link** w aplikacji na komputer.
- **Mój serwer ma własną domenę, ale powiadomienia nie docierają do aplikacji ze sklepów.** Tylko część powiadomień zdalnego dostępu: `casama selfhost remote link`. Zobacz [Połączenie bez adresu](/self-hosting/remote-access#link-without-an-address).
- **Nie chcę hostować komputerów botów ani zarządzać kluczami modeli.** Komputery w chmurze i kredyty.
- **Komputer mojego serwera nie może uruchamiać komputerów botów.** Komputery w chmurze dają jego botom miejsce do pracy. Zobacz [Komputery w chmurze i kredyty](/self-hosting/casama-link-cloud).

## Klucze

Każdy połączony serwer ma jeden klucz (`kcc_…`) w `CASAMA_CLOUD_KEY`. To, co klucz może robić, zależy od tego, jak powstał:

| Utworzony przez | Może | Zużywa kredyty |
| --- | --- | --- |
| Połączenie (`casama selfhost remote on` lub `remote link` albo aplikacja na komputer) | Utrzymywać adres i wysyłać powiadomienia | Nie |
| **Nowy klucz Casama Link** na ekranie Rozliczenia w Casama Cloud | Komputery w chmurze, kredyty na modele | Tak |
| API (`POST /v1/orgs/{id}/link/keys` z `scopes`) | Dowolna mieszanka czterech | Jeśli obejmuje komputery lub modele |

Właściciele i administratorzy przestrzeni roboczej widzą swoje połączone serwery i klucze w Casama Cloud w **Ustawienia → Rozliczenia**, w **Opłaty według serwera, serwery Casama Link i klucze**. Cofnięcie klucza od razu powstrzymuje ten serwer przed jego używaniem i usuwa jego adres, jeśli go miał.

## Powiązane

- [Używaj swojego serwera na telefonie](/self-hosting/remote-access)
- [Komputery w chmurze i kredyty](/self-hosting/casama-link-cloud)
- [Własny serwer](/self-hosting/)
- [Użycie, budżety i plany](/guide/usage)
- [Prywatność i bezpieczeństwo](/guide/privacy)
