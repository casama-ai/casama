# Agent-to-Agent (A2A)

[A2A](https://a2a-protocol.org) to otwarty protokół, dzięki któremu agenci AI przekazują sobie zadania. Casama obsługuje go w obie strony:

- **Opublikuj bota**, aby zewnętrzni agenci (asystent innej firmy, twój własny framework agentów, skrypt) mogli dawać mu zadania.
- **Wywołuj zewnętrznych agentów** z bota, jako narzędzie, którego używa jak każdego innego.

Casama implementuje A2A w wersji 1.0 przez swoje powiązanie JSON-RPC: karty agentów pod `/.well-known/agent-card.json`, metody `SendMessage`, `GetTask`, `CancelTask` i `ListTasks` oraz wiadomości tekstowe. Strumieniowanie i powiadomienia push nie są jeszcze dostępne; karta agenta to mówi.

## Opublikuj bota

Publikowanie jest wyłączone, dopóki go nie włączysz, w dwóch krokach:

1. **Włącz A2A dla przestrzeni roboczej.** Właściciel lub administrator włącza **Agent-to-agent (A2A)** w ustawieniach przestrzeni roboczej albo ustawia `a2a_enabled` przez `PATCH /v1/orgs/{id}/settings`. Wyłączenie go później cofa publikację każdego bota.
2. **Opublikuj bota.** Osoba, która zarządza botem, włącza **Publikuj jako agenta A2A** w jego ustawieniach albo wywołuje API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   Publikowanie przy wyłączonym przełączniku przestrzeni roboczej zwraca 409 `a2a_off`. `GET /v1/bots/{id}/a2a` odczytuje ten sam stan. Publikowanie i cofanie publikacji są zapisywane w dzienniku audytu.

### Utwórz klucz API przestrzeni roboczej

Wywołujący uwierzytelniają się **kluczem API przestrzeni roboczej**, takim samym kluczem `ksk_...`, jakiego używa [hostowany punkt końcowy MCP](/guide/mcp). Właściciel lub administrator tworzy go w ustawieniach przestrzeni roboczej w sekcji **Połącz aplikacje AI** albo przez API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

Pole `key` w odpowiedzi jest pokazywane tylko raz. Klucz unieważnisz przez `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Klucz **działa jako osoba, która go utworzyła**, tylko w tej przestrzeni roboczej. Zadanie wysłane z nim działa więc jak wiadomość od tej osoby: z zwykłymi zatwierdzeniami bota, budżetami i regułami działań, zapisane w dzienniku audytu i tylko na botach, z których ta osoba może korzystać. Klucz przestaje działać, gdy jego osoba opuści przestrzeń roboczą.

::: tip
Twórz klucze z konta, którego dostęp odpowiada temu, do czego wywołujący ma mieć dostęp, i daj każdemu wywołującemu osobny klucz, aby móc unieważnić jeden bez psucia pozostałych.
:::

### Karta agenta

Karta opublikowanego bota jest publiczna (nie zawiera nic tajnego), więc każdy klient A2A może ją znaleźć:

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

Opis to początek instrukcji bota (do 500 znaków), więc pierwsze wiersze instrukcji pisz z myślą o zewnętrznych czytelnikach. Bot, który nie jest opublikowany, odpowiada 404.

## Wyślij botowi zadanie

Każde wywołanie to `POST` JSON-RPC 2.0 na `/a2a/{bot id}` z kluczem jako tokenem bearer. Nagłówek `A2A-Version` jest opcjonalny; jeśli go wyślesz, musi mieć wartość `1` lub `1.x`.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- Wiadomość wymaga `role: "ROLE_USER"` i co najmniej jednej części z `text`. Części tekstowe są łączone; inne rodzaje części są ignorowane.
- Zadanie staje się uruchomieniem w rozmowie z botem, utworzonej przez osobę przypisaną do klucza, więc pojawia się w aplikacji jak każdy inny czat.
- **Domyślnie blokujące.** Wywołanie czeka do 55 sekund, aż bot skończy albo będzie potrzebował zatwierdzenia. Jeśli nadal pracuje, dostajesz zadanie w obecnym stanie; odpytuj `GetTask`. Przekaż `"configuration": {"returnImmediately": true}` w `params`, aby dostać zadanie od razu.
- **Kolejne wiadomości.** Wyślij `contextId` z zadania (musi być UUID) w następnej wiadomości, aby kontynuować tę samą rozmowę, dzięki czemu bot pamięta, o czym rozmawialiście. Możesz też wysłać `taskId`, aby kontynuować rozmowę tego zadania.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Wynikiem jest zadanie. Odpowiedź przychodzi jako artefakt o nazwie `answer` i jako końcowa wiadomość statusu, gdy stan to `TASK_STATE_COMPLETED`.

| Status uruchomienia w Casama | Stan zadania |
| --- | --- |
| W kolejce | `TASK_STATE_SUBMITTED` |
| Działa, czeka na zatwierdzenie, czeka na przejęcie kontroli przez osobę | `TASK_STATE_WORKING` |
| Zakończone | `TASK_STATE_COMPLETED` |
| Nie powiodło się | `TASK_STATE_FAILED` |
| Anulowano | `TASK_STATE_CANCELED` |

Gdy bot czeka, aż jego właściciel zatwierdzi krok, stan pozostaje `TASK_STATE_WORKING` z komunikatem statusu „Waiting for the bot's owner to approve a step.” Zatwierdzenia odbywają się w Casama, nie przez A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Anuluje uruchomienie i zwraca zadanie jako `TASK_STATE_CANCELED`. Zadanie, które już się zakończyło, odpowiada błędem `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Zwraca `{"tasks": [...], "nextPageToken": ""}`: zadania, które osoba przypisana do klucza wysłała do tego bota, od najnowszych, opcjonalnie tylko te z jednego `contextId`. `pageSize` wynosi od 1 do 100 (domyślnie 50). Nie ma kolejnych stron.

### Błędy

Błędy wracają jako błędy JSON-RPC:

| Kod | Status HTTP | Znaczenie |
| --- | --- | --- |
| `-32600` | 404 | Brak opublikowanego bota o tym identyfikatorze |
| `-32600` | 401 | Brakujący, unieważniony lub błędny klucz albo klucz z innej przestrzeni roboczej |
| `-32600` | 403 | Osoba przypisana do klucza nie może używać tego bota |
| `-32600` | 200 | To nie jest poprawne żądanie JSON-RPC |
| `-32700` | 200 | Treść nie jest JSON-em |
| `-32601` | 200 | Nieznana metoda |
| `-32602` | 200 | Błędne parametry, na przykład wiadomość bez `ROLE_USER` lub bez tekstu |
| `-32001` | 200 | Nie znaleziono zadania (albo nie jest twoje) |
| `-32002` | 200 | Zadanie już się zakończyło i nie można go anulować |
| `-32009` | 200 | Nieobsługiwana wersja `A2A-Version` |
| `-32603` | 200 | Coś poszło nie tak na serwerze |

## Wywołuj zewnętrznych agentów z bota

Każdy agent, który publikuje kartę agenta A2A 1.0 z interfejsem JSON-RPC, może stać się narzędziem dla twoich botów, także botów na innym serwerze Casama.

**W aplikacji:** dodaj połączenie rodzaju **Agent AI (A2A)**, wpisz adres agenta lub adres URL jego karty agenta oraz jego token dostępu, jeśli go wymaga. Potem podłącz to połączenie do botów, które mają z niego korzystać.

**Przez API:** utwórz integrację z `kind: "a2a"`, a potem podłącz ją do bota:

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| Pole | Znaczenie |
| --- | --- |
| `name` | Małe litery, cyfry i `_`, zaczynając od litery, do 40 znaków |
| `config.url` | Adres agenta (Casama dodaje `/.well-known/agent-card.json`) lub pełny adres URL jego karty agenta (kończący się na `.json`) |
| `secret` | Opcjonalne. Wysyłane jako `Authorization: Bearer <secret>`. Przechowywane w sejfie, nigdy nie zwracane. |

Integracje dodają tylko właściciele i administratorzy. Casama od razu odczytuje kartę agenta, aby sprawdzić połączenie.

### Co dostaje bot

Jedno narzędzie, `a2a.<name>.send`, opisane na podstawie opisu i umiejętności z karty agenta, z tymi danymi wejściowymi:

| Dane wejściowe | Znaczenie |
| --- | --- |
| `task` | Co zrobić, ze wszystkim, czego agent potrzebuje (wymagane) |
| `context_id` | Kontynuuj wcześniejszą rozmowę z tym agentem |
| `task_id` | Odpowiedz na zadanie, które poprosiło o więcej danych |

Narzędzie wysyła zadanie, a potem sprawdza je co 1,5 sekundy, aż się zakończy, będzie potrzebowało danych albo upłynie 10 minut. Zwraca odpowiedź agenta (jego artefakty lub ostatnią wiadomość statusu) oraz `context_id` do kolejnych wiadomości i informuje, gdy agent potrzebuje więcej danych, zakończył się błędem lub odmówił.

Narzędzie ma **średnie ryzyko**, więc przy domyślnej autonomii bot może zapytać przed jego użyciem, na przykład po przeczytaniu niezaufanej treści. Ryzyko zmienisz jak dla narzędzia każdego połączenia. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

### Połącz dwa serwery Casama

Aby bot na jednym serwerze mógł używać bota na innym:

1. Na drugim serwerze opublikuj bota i utwórz klucz API przestrzeni roboczej.
2. Na swoim dodaj połączenie A2A z adresem opublikowanego bota (`https://other.example.com/a2a/<bot id>`) i kluczem jako tokenem dostępu.

Dla dwóch osób, które sobie ufają, prostsze są [połączone boty](/guide/bots-together#linked-bots): każda strona zaprasza lub przyjmuje zaproszenie w aplikacji, bez publikowania i kluczy. Połączenie też mówi A2A pod spodem, z własnym tokenem dla połączenia zamiast klucza API przestrzeni roboczej, więc połączony bot odpowiada pod tym samym adresem `/a2a/{bot id}`, niezależnie od tego, czy jest opublikowany.

## Limity

| Co | Limit |
| --- | --- |
| Czekanie w `SendMessage` | 55 sekund, potem odpytuj `GetTask` |
| Rozmiar strony `ListTasks` | 100 (domyślnie 50) |
| Opis na karcie | 500 znaków |
| Czekanie na narzędzie zewnętrznego agenta | 10 minut |
| Opis narzędzia z karty | 1024 znaki |
| Części wiadomości | Tylko tekst, w obie strony |

## Powiązane

- [Hostowany MCP](/guide/mcp): drugi sposób na używanie botów z zewnątrz, z tymi samymi kluczami
- [Połączenia](/guide/connections): dodawanie i podłączanie połączeń
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Boty pracujące razem](/guide/bots-together)
- [API HTTP](/develop/api)
