# Klient TypeScript

`@casama/client` to biblioteka TypeScript i JavaScript dla Casama. Daje typowanego klienta całego [API HTTP](/develop/api) oraz pomocniki do zadawania pytań botowi i czekania na jego odpowiedź, śledzenia uruchomienia na żywo i podejmowania decyzji o zatwierdzeniach. Edytor uzupełnia każdą ścieżkę, parametr i pole, a kompilator je sprawdza.

Typy są generowane z dokumentu OpenAPI tego API, a żądania przechodzą przez [openapi-fetch](https://openapi-ts.dev/openapi-fetch/), cienką typowaną warstwę nad `fetch`. Działa wszędzie tam, gdzie działa `fetch`: w Node 20 lub nowszym, Bun, Deno, przeglądarkach i środowiskach brzegowych.

## Instalacja

```sh
npm i @casama/client
```

Utrzymuj wersję klienta zgodną z `api_version` Twojego serwera (z `GET /v1/config`): klient jest generowany z tras tej wersji serwera.

## Połączenie

```ts
import { createCasamaClient } from "@casama/client";

const casama = createCasamaClient({
  apiUrl: "https://casama.example.com",
  token: process.env.CASAMA_TOKEN,
});

const { data: me } = await casama.GET("/v1/me");
console.log(`Signed in as ${me?.email}`);
```

`apiUrl` domyślnie wskazuje Casama Cloud, `https://api.casama.ai`.

| Opcja | Co robi |
| --- | --- |
| `apiUrl` | Adres API serwera |
| `token` | Stały token dostępu, wysyłany jako `Authorization: Bearer` |
| `getToken` | Funkcja wywoływana przed każdym żądaniem po bieżący token. Użyj jej, gdy tokeny się odświeżają. |
| `fetch` | Twój własny `fetch`, do testów, proxy lub ponawiania |
| `headers` | Dodatkowe nagłówki w każdym żądaniu |

## Logowanie

API przyjmuje token logowania Casama: token dostępu z serwera Supabase Auth wskazanego w `GET /v1/config` (zobacz [Uwierzytelnianie](/develop/api#authentication)). Najłatwiej go zdobyć i utrzymywać świeżym za pomocą `@supabase/supabase-js`:

```ts
import { createClient } from "@supabase/supabase-js";
import { createCasamaClient } from "@casama/client";

const apiUrl = "https://casama.example.com";
const { data: config } = await createCasamaClient({ apiUrl }).GET("/v1/config");
const supabase = createClient(config!.supabase_url, config!.supabase_anon_key);
await supabase.auth.signInWithPassword({ email: "ana@example.com", password: "correct-horse-battery" });

const casama = createCasamaClient({
  apiUrl,
  getToken: async () => (await supabase.auth.getSession()).data.session?.access_token,
});
```

Supabase odświeża sesję za Ciebie, a `getToken` podaje klientowi bieżący token przy każdym żądaniu. W szybkim skrypcie wystarczy `token` ze skopiowanym tokenem; działa około godziny.

Klucze API przestrzeni roboczej (`ksk_...`) nie działają w API HTTP. Służą do [hostowanego endpointu MCP](/guide/mcp) i wywołań [agent–agent](/develop/a2a).

## Lista przestrzeni roboczych i botów

Surowe wywołania podają ścieżkę tak, jak występuje w [dokumentacji API](/api/). Zwracają `{ data, error, response }`:

```ts
const { data: orgs } = await casama.GET("/v1/orgs");
const org = orgs!.items.find((o) => o.slug === "acme")!;

const { data: bots, error } = await casama.GET("/v1/bots", {
  params: { query: { org_id: org.id } },
});
if (error) throw new Error(error.detail ?? error.code);
for (const b of bots.items) console.log(`${b.name}: ${b.status}`);
```

## Zapytaj bota

`ask` rozpoczyna rozmowę (lub ją kontynuuje), wysyła Twoją wiadomość, czeka na koniec uruchomienia i zwraca odpowiedź:

```ts
const reply = await casama.ask(botId, "Which invoices are overdue?");
console.log(reply.text);
console.log(reply.run.status, `$${reply.run.cost_usd.toFixed(4)}`);

// Carry on in the same conversation.
const more = await casama.ask(botId, "Draft a reminder for the oldest one.", {
  conversationId: reply.conversationId,
});
```

| Opcja | Co robi |
| --- | --- |
| `conversationId` | Kontynuuje tę rozmowę. Bez niego `ask` zaczyna nową. |
| `title` | Tytuł nowej rozmowy |
| `timeoutMs` | Przestaje czekać po tym czasie (domyślnie 10 minut) i zwraca to, co dotarło, z `timedOut: true` |
| `onEvent` | Wywoływane dla każdego zdarzenia w chwili jego nadejścia, na przykład do wypisywania odpowiedzi na żywo |
| `onApproval` | Wywoływane, gdy bot prosi o zatwierdzenie (zobacz [niżej](#approvals)) |
| `message` | Dodatkowe pola wiadomości, takie jak `attachments` lub `skills` |
| `transport` | `sse` (domyślnie) strumieniuje uruchomienie; `poll` co `pollIntervalMs` pyta o nowe zdarzenia |
| `signal` | `AbortSignal`, żeby zrezygnować wcześniej |

Wynik zawiera `text` (tekst zakończonych wiadomości bota), `run` (stan, tokeny, koszt i ewentualny błąd), `runId`, `conversationId`, `messageId`, wszystkie widziane `events` oraz `timedOut`. Każda wiadomość niesie `Idempotency-Key`, więc ponowienie nigdy nie wysyła jej dwa razy.

Wypisuj odpowiedź w miarę pisania:

```ts
await casama.ask(botId, "Write a haiku about invoices.", {
  onEvent: (e) => {
    if (e.type === "message.delta") process.stdout.write(e.payload.text);
  },
});
```

## Obserwowanie uruchomienia

`watchRun` śledzi uruchomienie, które zacząłeś w inny sposób, na przykład przez `POST /v1/conversations/{id}/messages`, rutynę albo inną aplikację:

```ts
for await (const e of casama.watchRun(runId)) {
  switch (e.type) {
    case "message.delta":
      process.stdout.write(e.payload.text);
      break;
    case "tool.started":
      console.log(`\n[tool] ${e.payload.tool}`);
      break;
    case "run.failed":
      console.log(`\nFailed: ${e.payload.message} (${e.payload.error_code})`);
      break;
  }
}
```

- **Najpierw nadrabianie.** Dostajesz wszystko, co już się wydarzyło, a potem zdarzenia na żywo, gdy się pojawiają.
- **W kolejności, raz.** Zdarzenia przychodzą według `seq`, bez powtórzeń.
- **Ponowne łączenie.** Gdy strumień się zerwie, łączy się ponownie z narastającym odstępem (250 ms, podwajany do 8 sekund) i wznawia po ostatnim zdarzeniu. Po 8 niepowodzeniach z rzędu (`maxRetries`) rzuca błąd. Błędy klienta, takie jak 404 `run_not_found`, rzucają od razu.
- **Kończy się wraz z uruchomieniem.** Pętla kończy się po `run.completed`, `run.failed` lub `run.cancelled`.

`switch (e.type)` zawęża `e.payload` do pól danego zdarzenia. Nowszy serwer może wysyłać typy zdarzeń, których ta wersja nie wymienia; ignoruj to, czego nie znasz. Żeby wznowić później, przekaż ostatnie obsłużone `seq` jako `afterSeq`. Każdy typ opisuje [strona API HTTP](/develop/api#event-types).

## Zatwierdzenia

Gdy bot potrzebuje, żeby człowiek zatwierdził krok, uruchomienie czeka na zdarzenie `approval.requested`. Daj `ask` funkcję `onApproval`, a odpowie za Ciebie:

```ts
const reply = await casama.ask(botId, "Clean up the old build folders.", {
  onApproval: async (req) => {
    const ok = await confirm(`Allow ${req.tool} (${req.risk} risk)?`);
    return ok ? "approved" : "denied";
  },
});
```

Zwróć `{ decision: "approved", alwaysAllow: true }`, żeby przestać pytać o to narzędzie dla tego bota. Odrzucenie przerywa tylko ten krok. Bez `onApproval` `ask` wraca, gdy tylko uruchomienie zaczyna czekać, z prośbą w `pendingApproval`; zdecyduj o niej później przez `decideApproval`:

```ts
if (reply.pendingApproval) {
  await casama.decideApproval(reply.pendingApproval.approval_id, "approved");
}
```

Wszystko, co czeka, wyświetlisz przez `casama.GET("/v1/approvals", { params: { query: { org_id: org.id, status: "pending" } } })`. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

## Anulowanie uruchomienia

```ts
await casama.cancelRun(runId);
```

Uruchomienie zatrzymuje się w ciągu około dwóch sekund, a `watchRun` kończy się z `run.cancelled`.

## Witryny i domeny

```ts
const site = await casama.sites.publish(pageId, { label: "crumb" });
console.log(site.address_url); // https://crumb.<sites zone>

const { domain, claim } = await casama.domains.connect(orgId, "bakery.com", { pageId });
for (const r of domain?.records ?? []) console.log(r.type, r.name, "→", r.value);
await casama.domains.check(domain!.id); // at most once every 10 seconds
```

Dostępne są też `sites.list`, `sites.checkAddress`, `sites.unpublish`, `domains.list`, `domains.get`, `domains.setSite`, `domains.disconnect` i `domains.search` (nazwy i ceny; zakup odbywa się w aplikacji). Zobacz [Witryny i domeny](/guide/sites-and-domains).

## Paczki

```ts
const from = { url: "https://github.com/casama-ai/casama/tree/main/packs/dev-kit" };
const preview = await casama.packs.preview(orgId, from);
console.log(preview.bots.map((b) => b.name), preview.reach);
// A link installs the commit the preview showed unless you pass one.
const result = await casama.packs.install(orgId, { ...from, commit: preview.commit ?? undefined }, {
  inputs: { repo: "acme/api" },
});
```

Dostępne są też `packs.list`, `packs.checkUpdate`, `packs.update`, `packs.remove` (boty zostają, chyba że podasz `{ deleteBots: true }`), `packs.export` i `packs.share`. Zobacz [Paczki](/develop/packs).

## Błędy

Pomocniki (`ask`, `watchRun`, `decideApproval`, `cancelRun`, `sites`, `domains`) rzucają `CasamaError`, zbudowany ze [szczegółów problemu](/develop/api#errors) z API. Dopasowuj po `code`, który jest stabilny:

```ts
import { CasamaError } from "@casama/client";

try {
  await casama.cancelRun(runId);
} catch (e) {
  if (e instanceof CasamaError && e.code === "run_finished") {
    console.log("Already done.");
  } else if (e instanceof CasamaError) {
    console.log(`${e.code}: ${e.detail ?? e.title}`);
    for (const f of e.errors) console.log(`  ${f.path}: ${f.message}`);
  } else {
    throw e; // a network error, not an API answer
  }
}
```

| Pole | Znaczenie |
| --- | --- |
| `status` | Status HTTP |
| `code` | Stabilny kod, taki jak `bot_not_found` lub `rate_limited`. `http_502` i podobne, gdy odpowiedź nie była szczegółami problemu (strona błędu z proxy). |
| `detail`, `title` | Zdania dla ludzi |
| `errors` | Dla `validation_failed`: jeden wpis na każde błędne pole |
| `retryAfter` | Dla 429: liczba sekund do odczekania |
| `requestId` | `x-request-id`; podaj go, gdy zgłaszasz problem |

Surowe wywołania nie rzucają błędów API; zwracają `error`. Owiń je w `casama.unwrap`, żeby dostać `data` albo rzucony `CasamaError`:

```ts
const run = await casama.unwrap(casama.GET("/v1/runs/{id}", { params: { path: { id: runId } } }));
console.log(run.status, run.tokens_in, run.tokens_out);
```

## Surowe wywołania typowane

Cała reszta [dokumentacji API](/api/) to surowe wywołania: `GET`, `POST`, `PUT`, `PATCH` i `DELETE`, z parametrami ścieżki i treścią sprawdzanymi względem schematu.

```ts
const { data: conversation } = await casama.POST("/v1/conversations", {
  body: { bot_id: botId, title: "From TypeScript" },
});

const { data: sent } = await casama.POST("/v1/conversations/{id}/messages", {
  params: { path: { id: conversation!.id } },
  headers: { "idempotency-key": crypto.randomUUID() },
  body: { text: "Summarise this week's tickets." },
});

const { data: page } = await casama.GET("/v1/runs/{id}/events", {
  params: { path: { id: sent!.run_id }, query: { after_seq: 0, limit: 500 } },
});
```

Typy schematu są również eksportowane, do Twoich własnych funkcji:

```ts
import type { Schemas, RunEvent } from "@casama/client";

type Bot = Schemas["Bot"];
function show(e: RunEvent) { /* ... */ }
```

`casama.api` to bazowy klient openapi-fetch, przydatny dla middleware, takiego jak logowanie czy ponawianie: `casama.api.use({ onResponse: ({ response }) => console.log(response.status) })`.

## Powiązane

- [API HTTP](/develop/api): uwierzytelnianie, błędy i protokół zdarzeń
- [Dokumentacja API](/api/): każdy endpoint, tu każdy jako surowe wywołanie
- [Dart SDK](/develop/sdk): to samo dla Dart i Flutter
- [Hostowany MCP](/guide/mcp): używaj botów z aplikacji AI bez kodu
