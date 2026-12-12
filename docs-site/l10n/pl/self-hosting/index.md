# Własny serwer

Casama działa w Casama Cloud albo na twoim własnym komputerze lub serwerze. Na własnym serwerze jedna maszyna z Dockerem uruchamia cały stos: Supabase (Postgres, Auth, REST i Realtime), API i workera Casama, nadzorcę piaskownic i proxy wyjściowe dla komputerów botów, przekaźnik TURN do podglądu na żywo oraz Caddy do HTTPS. Przynosisz własne klucze modeli albo model, który sam uruchamiasz.

## Osobiste i firmowe

| | Osobiste | Firmowe |
| --- | --- | --- |
| **Dla kogo** | Jedna osoba, użytek osobisty. Nie do pracy ani firmy | Praca i firmy |
| **Cena** | Za darmo | $29 za aktywnego użytkownika miesięcznie albo $24 miesięcznie przy płatności rocznej. [Napisz do nas](mailto:partners@casama.ai) |
| **Jak to dostać** | Zaloguj się kontem Casama | Klucz firmowy. Klucz próbny na 30 dni dostaniesz na [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Osoby** | Jeden członek | Aktywni użytkownicy do liczby stanowisk w licencji |
| **Boty** | Tyle, ile uciągnie twoja maszyna | Tyle, ile uciągnie twoja maszyna |
| **Modele** | Własne klucze dostawców i punkty końcowe zgodne z OpenAI, także lokalne, za darmo. Albo [modele Casama Cloud](/self-hosting/casama-link-cloud) z dowolnym planem Cloud | Własne klucze dostawców i punkty końcowe zgodne z OpenAI, za darmo. Albo [modele Casama Cloud](/self-hosting/casama-link-cloud) z dowolnym planem Cloud |
| **Udostępnianie przestrzeni roboczej, SSO, eksport audytu** | Nie | Firmowe. SSO i przekazywanie audytu przychodzą z licencjami rocznymi |

Licencja osobista zawiera adres [Casama Link](/self-hosting/remote-access) dla twojego telefonu. Licencja odnawia się sama online. Gdy któraś wygaśnie, twoje dane zostają twoje do odczytu i eksportu. Zobacz [Licencje](/self-hosting/licenses).

## Co jest otwarte, a co zamknięte

Aplikacje Casama, `computerd`, pakiety SDK, CLI i serwer MCP są open source (AGPL-3.0 i Apache-2.0), podobnie jak wszystko, co decyduje o tym, co bot może robić: reguły bezpieczeństwa, komputer bota i jego strażnik sieciowy. Casama Cloud działa na silniku Casama Engine, który nie jest open source.

Żeby uruchomić silnik samodzielnie, instalujesz go jako podpisane obrazy kontenerów na mocy licencji. Obrazy nie wymagają logowania do rejestru. Otwarte części, w tym obrazy komputerów i proxy wyjściowe, są budowane z publicznego kodu źródłowego. Zobacz [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Dwa sposoby instalacji

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Na komputerze](/self-hosting/desktop):** jedno kliknięcie w aplikacji na Maca pobranej z casama.ai albo w aplikacji na Windows lub Linux.
- **[Na serwerze](/self-hosting/server):** wydanie do własnego serwera z GitHuba, instalowane przez `install.sh` albo `casama selfhost install`.

Potem zobacz [Aktualizacje i wycofywanie](/self-hosting/updates), [Co wraca do domu](/self-hosting/what-goes-home), [Konfiguracja](/self-hosting/configuration) i [Obsługa](/self-hosting/operations).

## Co dostajesz

Instalacja uruchamia te usługi przez Docker Compose (projekt `casama-selfhost`, więc nigdy nie koliduje z innym stosem Casama na tej samej maszynie):

| Usługa         | Co robi                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | Jedyny publiczny adres. Sam zdobywa certyfikaty TLS i kieruje żądania do API, Supabase albo aplikacji internetowej. |
| `api`           | API Casama (port 8787 wewnątrz stosu) oraz Strony na porcie 8790.                                         |
| `worker`        | Uruchamia boty: czaty, rutyny, pamięć, połączenia i zaplanowane zadania.                                          |
| `db`            | Supabase Postgres 17. Trzyma wszystkie dane, w tym zaszyfrowane sekrety w Supabase Vault.                         |
| `auth`          | Supabase Auth (konta, logowanie, logowanie dwuetapowe, SAML SSO).                                               |
| `rest`          | PostgREST, używany przez aplikacje do odczytów.                                                                       |
| `realtime`      | Supabase Realtime, który strumieniuje do aplikacji aktualizacje czatów i uruchomień.                                           |
| `kong`          | Brama Supabase przed Auth, REST i Realtime.                                                    |
| `migrate`       | Działa raz przy każdym starcie. Czeka na Auth i Realtime, a potem stosuje migracje bazy danych Casama.             |
| `supervisor`    | Tworzy, usypia i budzi komputery botów. Jedyna usługa z dostępem do gniazda Dockera.                   |
| `egress`        | Jedyna droga komputerów do internetu. Blokuje adresy prywatne, pętli zwrotnej i metadanych chmury.        |
| `turn`          | Przekaźnik coturn do podglądu na żywo komputerów z pulpitem.                                                           |

Opcjonalne profile Compose dodają kolejne:

| Profil      | Usługi                                   | Włącz przez                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter i Grafana      | Opcja instalatora `--monitoring`                |
| `search`     | SearXNG, darmowe wyszukiwanie w sieci dla botów          | Opcja instalatora `--search`                            |
| `backup`     | Codzienne kopie zapasowe poza serwerem                     | Opcja instalatora `--backups`                           |
| `link`       | `connector`: tunel Casama Link, publiczny adres bez domeny | `casama selfhost remote on`, zobacz [Używaj serwera na telefonie](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, do **Eksportuj PDF** na stronach     | Zobacz [PDF-y Stron](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, magazyn obiektów zgodny z S3    | Zobacz [Magazyn obiektów](/self-hosting/configuration#object-storage) |

Jak przepływa żądanie:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

Komputery botów to kontenery Dockera o nazwach `casama-c-<id>`. Działają jako użytkownik inny niż root, z systemem plików root tylko do odczytu, bez uprawnień systemu Linux, z limitami CPU, pamięci i procesów oraz w sieci prywatnej, z której jedyną drogą na zewnątrz jest proxy wyjściowe. Szczegóły i uruchamianie komputerów na E2B, Daytona, Kubernetes i innych znajdziesz w [Dostawcach komputerów](/self-hosting/computers).

## Powiązane

- [Instalacja na komputerze](/self-hosting/desktop)
- [Instalacja na serwerze](/self-hosting/server)
- [Licencje](/self-hosting/licenses)
- [Aktualizacje i wycofywanie](/self-hosting/updates)
- [Co wraca do domu](/self-hosting/what-goes-home)
- [Konfiguracja](/self-hosting/configuration)
- [Obsługa](/self-hosting/operations)
- [Dostawcy komputerów](/self-hosting/computers)
- [Używaj serwera na telefonie](/self-hosting/remote-access)
- [Modele, komputery i kredyty Casama Cloud](/self-hosting/casama-link-cloud)
- [Przejdź do Casama Cloud](/self-hosting/move-to-cloud)
- [Rozwiązywanie problemów](/self-hosting/troubleshooting)
- [Szybki start](/quick-start)
- [CLI](/develop/cli)
- [Agent AI na własnym serwerze z Dockerem, krok po kroku](https://casama.ai/learn/how-to-self-host-an-ai-agent) (na casama.ai)
