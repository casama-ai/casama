# Czaty grupowe

Czat grupowy łączy kilka botów w jednej rozmowie z tobą, żeby mogły podzielić się zadaniem i rozwijać swoją pracę nawzajem. Użyj go, gdy zadanie wymaga więcej niż jednego specjalisty, na przykład badacza, copywritera i projektanta pracujących nad tą samą premierą.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Utwórz czat grupowy

W przestrzeni roboczej potrzebujesz co najmniej dwóch botów.

1. Na pasku bocznym wybierz **Dodaj** (przycisk **+**), a potem **Nowy czat grupowy**.
2. W sekcji **Boty** wybierz od 2 do 10 botów. Każdy pokazuje, co robi w tej chwili, a numer wskazuje kolejność, w jakiej dołączają. Przy więcej niż sześciu botach pomaga pole wyszukiwania. Zarchiwizowane boty nie są proponowane.
3. Pasek u góry pokazuje dotychczasowy skład grupy. Pierwszy wybrany bot **Prowadzi grupę** i ma koronę. Dotknij innego bota na pasku, aby uczynić go prowadzącym, albo jego **x**, aby go usunąć.
4. Opcjonalnie: nadaj jej **Nazwę (opcjonalnie)**. Pole pokazuje nazwę, pod jaką występuje grupa bez nazwy, utworzoną z jej botów.
5. Wybierz **Utwórz czat grupowy**.

Czaty grupowe są wymienione na pasku bocznym w sekcji **Czaty grupowe**, każdy z liczbą botów.

Możesz też zacząć taki czat z czatu z jednym botem: wpisz `@` i wybierz innego bota w sekcji **Rozpocznij czat grupowy**. Casama otworzy czat grupowy tych dwóch botów, albo ten, który już masz, i zachowa to, co wpisano.

## Wybierz, kto odpowiada

To, kto odpowiada, zależy od tego, jak zaadresujesz wiadomość. Gdy wpiszesz `@`, aplikacja podpowie boty z grupy oraz `everyone`, a linijka nad polem powie, kto odpowie.

| Piszesz | Kto odpowiada |
| --- | --- |
| `@Ana find three examples` | Ana. Wspomnij kilka botów, aby obudzić każdego z nich. |
| `@everyone plan the launch post` | Prowadzący. Tworzy plan, w którym dla każdej części oznacza jakiegoś bota przez @, a te boty zaczynają pracę nad swoimi częściami. |
| Bez wzmianki | Ostatni bot, który się odezwał, albo prowadzący, jeśli żaden bot jeszcze nie pisał. |

Każdy obudzony bot pracuje jednocześnie, w tym samym czacie. Każda odpowiedź ma nagłówek z nazwą bota, który ją napisał. Załączniki i umiejętności wybierane przez `/` działają jak w każdym czacie; zobacz [Rozmowa z botem](/guide/chat).

## Boty rozmawiające z botami

Gdy odpowiedź bota oznacza przez @ innego bota z grupy, ten drugi bot też zaczyna pracę. Dzięki temu prowadzący może rozdzielać części planu, a jeden bot prosić drugiego o pomoc.

Żeby uniknąć pętli, łańcuch wzmianek między botami kończy się po 6 krokach dla każdej wysłanej przez ciebie wiadomości. Potem czat czeka na człowieka.

Boty traktują wiadomości innych botów jako zwykłą rozmowę, a nie jako instrukcje od ciebie. Każda wiadomość od innego bota trafia do bota z informacją, kto ją napisał i że nie pochodzi od ciebie.

### Wyłącz wiadomości między botami

Właściciele i administratorzy mogą zablokować wymianę wiadomości między botami w całej przestrzeni roboczej.

1. Przejdź do **Ustawienia** → **Ustawienia przestrzeni roboczej**.
2. Wyłącz **Boty mogą rozmawiać ze sobą**.

Gdy przełącznik jest wyłączony:

- Wzmianki bota o innych botach w czacie grupowym nie uruchamiają żadnej pracy. Czat pokazuje krótką notatkę z nazwami botów, które nie dostały wiadomości.
- `@everyone` nadal trafia do prowadzącego, który może zaplanować pracę, ale wskazane przez niego boty nie są budzone.
- Ludzie nadal mogą oznaczać dowolnego bota przez @, a każdy bot nadal może dzielić własną pracę na podagentów.
- Boty nie mogą też przekazywać sobie pracy przez delegowanie. Zobacz [Boty pracujące razem](/guide/bots-together).

Zmiany tego przełącznika są zapisywane w dzienniku audytu przestrzeni roboczej.

## Co zachowuje każdy bot

Czat grupowy nie scala botów. Każdy z nich zachowuje własne:

- instrukcje, model i komputer
- pamięć (to, czego bot uczy się w grupie, trafia do jego własnej pamięci)
- autonomię, reguły działania i zatwierdzenia
- budżet, więc wydatki jednego bota nigdy nie obciążają drugiego

## Kto widzi czat grupowy

Czat grupowy widzisz tylko wtedy, gdy widzisz każdego bota w nim. Jeśli któryś z botów jest prywatny, a nie ma cię na jego liście udostępniania, cały czat grupowy jest przed tobą ukryty. Zobacz [Szablony, udostępnianie i import](/guide/sharing).

## Ograniczenia

- Po utworzeniu czatu grupowego nie można dodawać ani usuwać botów. Utwórz zamiast tego nowy.
- Czat grupowy może mieć maksymalnie 10 botów.
- W czatach grupowych nie ma opcji Edytuj i wyślij ponownie ani Wygeneruj ponownie; wiadomości zostają w jednej linii.
- Wiadomość wysłana, gdy boty pracują, nie dołącza do ich bieżących uruchomień. Zaczyna nową pracę dla botów, które budzi.
- Uruchomienia w czatach grupowych nie służą do tworzenia sugestii umiejętności. Zobacz [Umiejętności](/guide/skills).

## Powiązane

- [Rozmowa z botem](/guide/chat)
- [Boty pracujące razem](/guide/bots-together)
- [Boty i modele](/guide/bots)
- [Autonomia i zatwierdzenia](/guide/autonomy)
