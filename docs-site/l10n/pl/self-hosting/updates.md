# Aktualizacje i cofanie

Nowe wydanie dla własnego serwera pojawia się razem z aktualizacjami serwera Casama Cloud, więc serwer hostowany samodzielnie może uruchamiać to, co działa w Cloud. Wydanie przypina każdy obraz po jego skrócie (digest).

## W aplikacji na komputerze

Aplikacja codziennie sprawdza, czy jest nowe wydanie. Gdy jest, wybierz **Aktualizuj**. Wtedy:

1. Tworzy kopię zapasową serwera.
2. Pobiera nowe obrazy.
3. Stosuje migracje bazy danych i uruchamia nową wersję.
4. Czeka, aż serwer zgłosi, że działa poprawnie.

Jeśli kontrola stanu się nie powiedzie, aplikacja wraca do obrazów, których używałeś wcześniej.

## Na serwerze

```sh
casama selfhost update
```

Robi to samo: kopia zapasowa, pobranie, migracja, uruchomienie, kontrola stanu i powrót do poprzednich obrazów, jeśli kontrola się nie powiedzie. Twoje ustawienia w `.env` i dane zostają.

Jeśli instalowałeś ręcznie i nie używasz CLI, najpierw zrób kopię zapasową, potem rozpakuj nowsze wydanie na folder instalacji i uruchom `./install.sh` ponownie. Zachowa `.env`. Ta droga nie wraca sama do starej wersji.

Uruchomienia przetrwają restart. Uruchomienia czekające na zatwierdzenie, klucz lub przejęcie kontroli podejmują pracę na nowo, a czas oczekiwania nie wlicza się do limitu czasu uruchomienia.

## Po aktualizacji

- Sprawdź serwer przez `casama selfhost status` i konsolę administratora.
- Komputery przejmują nowe obrazy komputerów, razem ze swoimi plikami i logowaniami, przy następnym uśpieniu i obudzeniu albo restarcie.

## Jeśli aktualizacja została cofnięta

Twój serwer znów działa na poprzedniej wersji. Cofnięcie przywraca poprzednie obrazy, a nie bazę danych: zmiany w bazie, które aktualizacja już zrobiła, zostają. Jeśli poprzednia wersja się z nimi nie uruchamia, przywróć kopię zapasową zrobioną przed aktualizacją (niżej). Przeczytaj logi, popraw to, co zgłaszają, i spróbuj ponownie:

```sh
casama selfhost logs migrate api worker
```

Kopia zapasowa zrobiona przed aktualizacją zostaje na dysku. Aby przywrócić także dane, zobacz [Przywracanie](/self-hosting/operations#restore).

## Wersje

Wersja wygląda tak: `2026.11.26-c20edba`: data i commit, z którego ją zbudowano. Plik `images.env` w folderze instalacji zapisuje tę, której używasz, jako `CASAMA_ENGINE_VERSION`. Najnowsze wydanie znajdziesz pod adresem `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Powiązane

- [Operacje](/self-hosting/operations)
- [Licencje](/self-hosting/licenses)
- [Rozwiązywanie problemów](/self-hosting/troubleshooting)
