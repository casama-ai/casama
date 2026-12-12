# Notatki ze spotkań

Casama nie wysyła bota na twoje rozmowy. Zamiast tego bot pracuje na notatkach, które twoja aplikacja do spotkań już robi, albo na twoim kalendarzu, i zamienia je w podsumowanie, decyzje i zadania do wykonania, które możesz znaleźć później.

## Połącz aplikację do notatek

Połącz aplikację, która nagrywa lub transkrybuje twoje spotkania, a potem daj ją botowi. Te pochodzą z [otwartej galerii](https://gallery.casama.ai/#app) i łączą się jednym kliknięciem:

| Aplikacja | Co może czytać bot |
| --- | --- |
| Fireflies | Transkrypcje i podsumowania spotkań |
| Granola | Notatki i transkrypcje ze spotkań |
| Circleback | Notatki ze spotkań i zadania do wykonania |
| Otter | Transkrypcje i podsumowania spotkań |
| Fathom | Nagrania, notatki i podsumowania |
| tl;dv | Nagrania i notatki |
| MeetGeek | Nagrania i podsumowania |
| Krisp | Notatki i transkrypcje ze spotkań |
| Plaud | Nagrania, transkrypcje i podsumowania |

1. Otwórz **Ustawienia** → **Integracje**, wybierz kartę **Przeglądaj** i wyszukaj swoją aplikację.
2. Połącz ją i wybierz, które boty mogą z niej korzystać. Zobacz [Aplikacje i połączenia](/guide/connections).

Możesz też po prostu poprosić bota w czacie o jej połączenie; pokaże przycisk **Połącz**.

Bez aplikacji do notatek bot nadal może pracować na wydarzeniach z twojego kalendarza i notatkach, które mu wyślesz.

## Porządkuj notatki z dnia co wieczór

Pomysł na rutynę **Notatki ze spotkań** robi to za ciebie w każdy dzień roboczy o 18:00:

- Zbiera notatki z dnia z twojej połączonej aplikacji do notatek, a jeśli jej nie ma, z dzisiejszych wydarzeń w kalendarzu i wszystkiego, co wyślesz botowi.
- Dla każdego spotkania pisze trzywierszowe podsumowanie, decyzje i zadania z osobami odpowiedzialnymi i terminami.
- Zapisuje jeden plik Markdown na spotkanie w folderze zespołu `shared/meetings/` i linkuje je w odpowiedzi.
- Pyta cię, zanim cokolwiek komukolwiek wyśle.

Aby to ustawić:

1. Otwórz czat bota, otwórz menu **Więcej** i dotknij **Profil bota**, a potem **Rutyny**.
2. Dotknij **Nowa rutyna**, a potem **Notatki ze spotkań** w sekcji **Pomysły**.
3. Zmień instrukcje lub godzinę, jeśli chcesz, i dotknij **Utwórz**.

O edytowaniu, wstrzymywaniu i kończeniu rutyn przeczytasz w [Rutyny](/guide/routines).

## Zaraz po każdym spotkaniu

Rutyna spotkaniowa może też uruchamiać się w ustalonym czasie po zakończeniu każdego spotkania, na przykład „5 minut po końcu każdego standupu”, żeby notatki były gotowe, gdy spotkanie jest jeszcze świeże.

W aplikacji rutyny **Spotkania** liczą czas od początku spotkania (do **15 min** później). Aby liczyć od końca, utwórz rutynę przez [API](/develop/api) z `anchor: "end"` w jej wyzwalaczu kalendarza:

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Wyślij to na `POST /v1/routines`. `offset_minutes` liczy od końca, więc `5` to pięć minut po zakończeniu spotkania. Pozostałe filtry kalendarza działają tak jak w aplikacji. Zobacz [Wyzwalacze spotkań](/guide/routines#meeting-triggers).

## Ograniczenia

- Casama nie ma bota spotkaniowego, który dołącza do rozmów i je nagrywa. Do tego użyj aplikacji do notatek.
- Liczenie od końca spotkania ustawia się tylko przez API; aplikacja jeszcze tego nie oferuje.
- Połączenia z aplikacjami do notatek opierają się na publicznej dokumentacji każdego dostawcy i nie wszystkie zostały wypróbowane na prawdziwych kontach.

## Powiązane

- [Rutyny](/guide/routines)
- [Aplikacje i połączenia](/guide/connections)
- [Komputery](/guide/computers)
- [Biblioteka](/guide/library)
