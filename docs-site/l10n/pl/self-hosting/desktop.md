# Instalacja na komputerze

Aplikacja Casama na komputer potrafi jednym kliknięciem uruchomić serwer na twoim własnym komputerze. Nie potrzebujesz terminala. Licencja osobista jest bezpłatna do osobistego użytku jednej osoby; do pracy potrzebna jest [licencja firmowa](/self-hosting/licenses).

<ReelEmbed id="i3b" />

## Które aplikacje to potrafią

| Aplikacja | Uruchom na tym komputerze |
| --- | --- |
| Mac, pobrany z [casama.ai/download](https://casama.ai/download) | Tak |
| Aplikacja na Windows | Tak |
| Aplikacja na Linux | Tak |
| Mac App Store | Nie |
| iPhone, iPad, Android, przeglądarka | Nie. Łączą się z twoim serwerem, zobacz [Używaj serwera na telefonie](/self-hosting/remote-access) |

## Czego potrzebujesz

- **Docker.** Docker Desktop na Macu lub w Windows (Windows używa WSL 2) albo Docker z Compose v2 w systemie Linux. Aplikacja pomaga go zainstalować.
- **Około 10 GB wolnego miejsca na dysku.** Pierwsze pobranie to około 2,5 GB; po rozpakowaniu obrazy zajmują około 10 GB. Pliki twoich botów z czasem zajmują więcej.
- **8 GB pamięci lub więcej.** Licz około 2 GB na każdy działający komputer.
- **Konto Casama**, do bezpłatnej licencji osobistej.
- **Model:** własny klucz dostawcy albo model, który sam uruchamiasz, na przykład w Ollamie.

## Konfiguracja

1. Otwórz aplikację. Na ekranie logowania wybierz **Uruchom na tym Macu** (**Uruchom na tym komputerze** w Windows i systemie Linux).
2. **Docker.** Aplikacja szuka Dockera. Jeśli go brakuje, wskazuje instalator. Konfiguracja trwa dalej, gdy Docker działa.
3. **Serwer.** Aplikacja pobiera najnowsze wydanie do własnego serwera, zapisuje ustawienia i nowe sekrety, pobiera obrazy i uruchamia serwer. Pierwszy start trwa kilka minut.
4. **Licencja.** Zaloguj się kontem Casama, żeby dostać bezpłatną licencję osobistą. Jeśli masz klucz firmowy, wpisz go zamiast tego.
5. **Konto i model.** Utwórz konto, którego używasz na tym serwerze, a potem dodaj klucz modelu albo adres modelu lokalnego.
6. **Telefon (opcjonalnie).** Włącz [Casama Link](/self-hosting/remote-access) i zeskanuj kod telefonem.

Serwer nasłuchuje tylko na tym komputerze. Jeśli potrzebny mu port jest zajęty, aplikacja wybiera inny.

W systemie Linux, jeśli Docker działa, ale twój użytkownik nie ma do niego dostępu, uruchom `sudo usermod -aG docker $USER`, a potem wyloguj się i zaloguj ponownie.

## Uruchom to zamiast tego z terminala

CLI instaluje to samo wydanie:

```sh
casama selfhost install --local
```

Wszystkie kroki znajdziesz w [Instalacji na serwerze](/self-hosting/server).

## Utrzymuj aktualność

Aplikacja codziennie sprawdza, czy jest nowe wydanie. **Zaktualizuj** robi kopię zapasową, instaluje nową wersję i wraca do starej, jeśli nowa nie startuje prawidłowo. Zobacz [Aktualizacje i wycofywanie](/self-hosting/updates).

## Powiązane

- [Własny serwer](/self-hosting/)
- [Licencje](/self-hosting/licenses)
- [Używaj serwera na telefonie](/self-hosting/remote-access)
- [Co wraca do domu](/self-hosting/what-goes-home)
- [Rozwiązywanie problemów](/self-hosting/troubleshooting)
