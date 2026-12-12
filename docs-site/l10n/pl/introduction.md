---
description: "Czym jest Casama: współpracownicy AI na otwartym kodzie (boty) z własnymi izolowanymi komputerami z systemem Linux, pamięcią i harmonogramami, którzy pytają przed każdym ryzykownym krokiem."
---

# Czym jest Casama

Casama daje ci współpracowników AI, zwanych botami, którzy pracują dalej po zamknięciu czatu. Każdy bot ma własne instrukcje, pamięć, umiejętności i izolowany komputer z systemem Linux. Potrafi badać, pisać, programować, przeglądać sieć i wykonywać zadania według harmonogramu, a przed czymkolwiek ryzykownym pyta. Korzystaj z niego w Casama Cloud albo uruchom go na własnym komputerze lub serwerze z własnymi kluczami do modeli, a swoje boty znajdziesz w aplikacjach na każdej platformie, w terminalu, w aplikacjach do czatu lub w narzędziach do kodowania z AI.

Ta strona wyjaśnia główne pomysły. Żeby to wypróbować, przejdź do [Szybkiego startu](/quick-start) albo przejrzyj [pełny, przeszukiwalny katalog funkcji](https://casama.ai/features).

<FilmEmbed />

## Główne pomysły

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Przestrzenie robocze

**Przestrzeń robocza** zawiera twoje boty, czaty, połączenia i klucze modeli. Możesz należeć do kilku, na przykład osobistej i jednej dla zespołu. Każdy w przestrzeni roboczej ma rolę (właściciel, administrator lub członek), która decyduje, co może zmieniać. Zobacz [Przestrzenie robocze i zespoły](/guide/workspaces).

### Boty

**Bot** to współpracownik, który ma:

- **Instrukcje**: kim jest i jak działa, napisane przez ciebie, oparte na osobowości albo zaproponowane przez samego bota w krótkim wywiadzie na start.
- **Model**: dowolny model, do którego masz klucz (w tym model lokalny lub plan ChatGPT), z modelami zapasowymi na wypadek niedostępności. W Casama Cloud model wybiera Casama.
- **Pamięć**: fakty i preferencje, które zapisuje w trakcie pracy i przywołuje w późniejszych czatach.
- **Umiejętności**: instrukcje wielokrotnego użytku do zadań, które wykonuje często, ładowane, gdy są potrzebne.
- **Komputer**: jego własna izolowana maszyna na pliki, kod i sieć.
- **Limity**: poziom autonomii, budżety i narzędzia, z których może korzystać.

Zobacz [Boty i modele](/guide/bots).

### Czaty i uruchomienia

Z botem rozmawiasz w **czacie**. Każdy bot ma jedną główną rozmowę z tobą, zwaną **Ogólny**, do której trafiają szybkie pytania, poranne podsumowania, wyniki rutyn i jego sugestie. Większe zadania dostają własne **tematy**, które po zakończeniu wysyłają do Ogólnego jednowierszowy wynik. Zobacz [Czat z botem](/guide/chat).

Za każdym razem, gdy bot pracuje nad czymś, z wiadomości, harmonogramu lub webhooka, zaczyna **uruchomienie**. Uruchomienie to ciąg kroków: model myśli, wywołuje narzędzia, czyta wyniki i odpowiada. Każdy krok jest zapisywany na osi czasu uruchomienia, więc widzisz, co bot zrobił, ile to kosztowało i dlaczego. Uruchomienia przetrwają restarty: jeśli serwer zatrzyma się w trakcie, uruchomienie jest kontynuowane od ostatniego zakończonego kroku.

### Narzędzia i ryzyko

Boty działają przez **narzędzia**: polecenia powłoki, pliki, przeglądarkę, pamięć, połączenia z aplikacjami, serwery MCP i nie tylko. Każde narzędzie ma poziom ryzyka (niski, średni lub wysoki). Ustawienie **autonomii** bota decyduje, które działania wykonuje sam, a które czekają na twoje **zatwierdzenie**. Zatwierdzenia docierają do ciebie w aplikacji, w powiadomieniu push oraz w Telegramie i Slacku jako przyciski w czacie. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

### Komputery

Każdy bot pracuje na **komputerze**: izolowanej maszynie z systemem Linux, z powłoką, plikami i przeglądarką, a opcjonalnie z pełnym pulpitem. Komputery usypiają, gdy nic się nie dzieje, i budzą się z nienaruszoną zawartością. Możesz oglądać jeden na żywo, przejąć kontrolę i przywrócić punkt przywracania zapisany przed destrukcyjnym poleceniem. Boty mogą też przeglądać sieć wprost w aplikacji Casama na twoim telefonie, Macu lub komputerze z systemem Linux, gdy ty patrzysz, albo pracować na twojej własnej maszynie przez aplikację na komputer. Zobacz [Komputery](/guide/computers), [Wbudowana przeglądarka](/guide/in-app-browser) i [Twój własny komputer](/guide/companion).

### Rutyny i wiadomości od bota

**Rutyna** rozpoczyna uruchomienie bez ciebie: według harmonogramu, gdy nadejdzie webhook, przed spotkaniem lub po nim, gdy przyjdzie wiadomość albo gdy telefon wykryje, że jesteś w danym miejscu. Rutyna może się zakończyć w określonym dniu albo po określonej liczbie uruchomień.

**Wiadomości od bota** pozwalają mu odezwać się pierwszemu. Wysyła poranne podsumowanie, w ciągu dnia przegląda twoją połączoną pocztę i kalendarz, a to, co mógłby zrobić, podsuwa jako sugestie z przyciskami **Zrób to** i **Nie teraz**. Twój pierwszy bot ma je włączone, a niepilne powiadomienia czekają do końca godzin ciszy (domyślnie od 22:00 do 07:00). Zobacz [Rutyny i wyzwalacze](/guide/routines) i [Powiadomienia i uwaga](/guide/attention).

### Biblioteka i projekty

Wszystko, co bot ci przekaże, jak witryny i gry, raporty, dokumenty, zdjęcia, filmy i dźwięki, trafia do **Biblioteki**, z wersjami, wyszukiwaniem i linkami do udostępniania. **Projekt** trzyma razem jedną pracę: jej czat, plan, zadania do zrobienia i to, co dla niej powstało. Witryna z Biblioteki może trafić do sieci pod własnym adresem, w domenie witryn Casama lub w twojej własnej. Zobacz [Biblioteka](/guide/library), [Projekty i zgłoszenia](/guide/projects) i [Witryny i domeny](/guide/sites-and-domains).

### Poza aplikacją

Nie musisz mieć okna Casama przed sobą, żeby wiedzieć, co robi bot. Powiadomienie push mówi, kiedy odpowiedź jest gotowa. Pracujący bot widać we wcięciu ekranu i na pasku menu Maca oraz na ekranie blokady telefonu jako Aktywność na żywo lub powiadomienie na żywo na Androidzie, gdzie możesz go zatrzymać albo odpowiedzieć na prośbę. Casama dla Chrome przynosi twoje boty na stronę, na której jesteś. Zobacz [Powiadomienia i uwaga](/guide/attention), [Boty we wcięciu ekranu i na pasku menu](/guide/notch), [Boty na ekranie blokady](/guide/lock-screen) i [Casama dla Chrome](/guide/chrome).

### Połączenia

**Połączenia** pozwalają botowi korzystać z twoich innych narzędzi: wbudowanych aplikacji, takich jak GitHub, Notion, Slack i Google, aplikacji do notatek ze spotkań, dowolnego serwera MCP, wtyczek, aplikacji do czatu, menedżerów haseł i twoich urządzeń. Sekrety są przechowywane w sejfie i nigdy nie są pokazywane modelowi. Zobacz [Aplikacje i połączenia](/guide/connections).

## Sposoby uruchomienia Casama

| Opcja | Czym jest |
| --- | --- |
| **Na własnym serwerze** | Cały stos na twoim własnym komputerze lub serwerze. Za darmo do użytku osobistego jednej osoby; płatna licencja do użytku biznesowego. Silnik jest zamknięty i instaluje się jako podpisane obrazy kontenerów. Zobacz [Własny serwer](/self-hosting/). |
| **Casama Cloud** | Usługa hostowana pod adresem [casama.ai](https://casama.ai). Plan Darmowy, a potem Plus ($15 miesięcznie), Pro ($49) i Max ($99), opłacane z kredytów. Opcjonalnie. Zobacz [Użycie, budżety i plany](/guide/usage). |
| **Casama Link** | Łączy serwer hostowany samodzielnie z kontem Casama Cloud. Bezpłatnie: adres w rodzaju `https://k7qm2xfd9abc.casama.link`, do którego telefon dotrze bez domeny i otwartych portów, logowanie skanowaniem kodu QR i powiadomienia w aplikacjach ze sklepów. Płatnie: komputery Casama Cloud i kredyty na modele dla twojego serwera. Zobacz [Używaj serwera na telefonie](/self-hosting/remote-access) i [Casama Link](/guide/casama-link). |

## Gdzie z tego korzystasz

- **Aplikacje** na iOS, iPadOS, Androida, macOS, Windows, system Linux i do przeglądarki.
- **CLI `casama`** do terminala i skryptów. Zobacz [CLI](/develop/cli).
- **Aplikacje do czatu**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, e-mail i SMS. Przypisz botowi zgłoszenie z Linear lub Jira, a zajmie się nim. Zobacz [Aplikacje do czatu](/guide/chat-apps).
- **Głos**: rozmowy na żywo w aplikacji i rozmowy telefoniczne. Zobacz [Głos i rozmowy](/guide/voice).
- **Aplikacje AI i narzędzia do kodowania** przez MCP. Zobacz [Połącz aplikacje AI](/guide/mcp).
- **HTTP API** i **Dart SDK** do własnego oprogramowania. Zobacz [HTTP API](/develop/api).

## Jak to się składa w całość

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- **API** obsługuje żądania, sprawdza, kim jesteś, i kolejkuje pracę.
- **Worker** uruchamia boty: wywołuje modele, uruchamia narzędzia i zapisuje każdy krok. Uruchomienia są trwałe, więc po awarii wznawiają się od ostatniego zakończonego kroku.
- **Postgres** przechowuje wszystko, z zabezpieczeniami na poziomie wierszy w każdej tabeli, więc jedna przestrzeń robocza nigdy nie odczyta danych innej. Aktualizacje na żywo docierają do aplikacji przez Realtime.
- **Nadzorca piaskownicy** uruchamia i zatrzymuje komputery. Tylko on ma dostęp do Dockera (lub innego dostawcy komputerów). Komputery łączą się z internetem wyłącznie przez proxy wyjściowe, które blokuje adresy prywatne i adresy metadanych chmury.

Pełny obraz znajdziesz w [Jak zbudowano Casama](/develop/architecture).

## Otwarty kod

Casama jest open source. Aplikacje Casama, `computerd`, SDK, CLI i serwer MCP mają otwarty kod (AGPL-3.0 i Apache-2.0), tak samo jak wszystko, co decyduje o tym, co bot może zrobić: reguły bezpieczeństwa, komputer bota i jego strażnik sieciowy. Casama Cloud działa na Casama Engine, który nie jest open source. Kod jest na [GitHubie](https://github.com/casama-ai/casama), a wkład mile widziany.

## Powiązane

- [Szybki start](/quick-start)
- [Własny serwer](/self-hosting/)
- [Współtwórz Casama](/develop/contributing)
- [FAQ](/faq)
