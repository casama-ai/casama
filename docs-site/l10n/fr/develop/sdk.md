# SDK Dart

`casama_sdk` est la bibliothèque Dart et Flutter de Casama. Elle vous donne un client typé pour toute l'[API HTTP](/develop/api), la connexion avec actualisation automatique du jeton, et `watchRun`, qui diffuse en direct l'exécution d'un bot et se remet des coupures de connexion. La [CLI](/develop/cli) repose dessus.

Le client typé provient d'un package distinct, `casama_api`, généré à partir du document OpenAPI de l'API. `casama_sdk` le réexporte : un seul import vous donne donc tout.

## Installation

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Il nécessite Dart 3.13 ou ultérieur. Gardez la version du SDK alignée sur l'`api_version` de votre serveur (fournie par `GET /v1/config`) : le client est généré à partir des routes de cette version du serveur.

::: details Utiliser plutôt un clone du dépôt
Pour compiler avec des modifications non publiées, faites pointer les deux packages vers un clone avec `dependency_overrides`, comme le fait l'app d'exemple :

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Se connecter

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` charge la [configuration publique](/develop/api#public-configuration) du serveur (`casama.config`), qui indique où se connecter. Ensuite, chaque appel à l'API transmet votre jeton d'accès, et le client l'actualise une minute avant son expiration.

| Membre | Ce qu'il fait |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Se connecter à un serveur. Passez `config` si vous l'avez déjà, pour économiser une requête. |
| `signIn(email, password)` | Se connecter avec une adresse e-mail et un mot de passe ; renvoie une `AuthSession` |
| `signUp(email, password)` | Créer un compte. Renvoie `null` quand le serveur envoie d'abord un e-mail de confirmation. Ajoute une preuve d'inscription quand le serveur en demande une. |
| `signOut()` | Oublier la session |
| `currentSession()` | La session, actualisée si elle est sur le point d'expirer, ou `null` |
| `config` | La `PublicConfig` du serveur : `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | L'`AuthClient` de plus bas niveau : codes de lien magique (`sendMagicLink`, `verifyEmailOtp`), connexion en deux étapes (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | Le `CasamaApi` généré, et `api.dio` pour les requêtes brutes |

### Conserver la session

Par défaut, la session est gardée en mémoire : votre programme se reconnecte donc à chaque démarrage. Passez un `SessionStore` pour la conserver :

```dart
class FileStore implements SessionStore {
  FileStore(this.file);
  final File file;

  @override
  Future<AuthSession?> load() async => file.existsSync()
      ? AuthSession.fromAuthResponse(jsonDecode(file.readAsStringSync()))
      : null;

  @override
  Future<void> save(AuthSession s) async => file.writeAsStringSync(jsonEncode(s.toJson()));

  @override
  Future<void> clear() async {
    if (file.existsSync()) file.deleteSync();
  }
}

final casama = await CasamaClient.connect(url, sessions: FileStore(File('session.json')));
```

Le SDK propose aussi `MemorySessionStore` (par défaut) et `CallbackSessionStore`, qui lit la session depuis une autre bibliothèque d'authentification. Une app Flutter qui utilise déjà `supabase_flutter` peut ainsi lui transmettre sa session et laisser cette bibliothèque l'actualiser.

## Espaces de travail et bots

Le client a une propriété par domaine de l'API, nommée d'après les tags de la référence : `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` et d'autres. Quelques noms diffèrent de leur tag : `signInCodes` (le tag `auth`, codes de connexion à scanner), `casamaLink` (`casama-link`), `imports` (`import`) et `localComputer` (`local computer`). Les domaines sans propriété, comme `webhooks` et `gallery`, sont sur le client généré : `casama.api.getWebhooksApi()`.

Chaque méthode renvoie une `Response` Dio ; le corps analysé se trouve dans `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Créer un bot avec une clé de modèle :

```dart
final key = (await casama.credentials.createCredential(
  createCredentialRequest: CreateCredentialRequest(
    orgId: org.id,
    provider: ProviderId.openrouter,
    label: 'Main',
    apiKey: openRouterKey,
  ),
)).data!;

final bot = (await casama.bots.createBot(
  createBotRequest: CreateBotRequest(
    orgId: org.id,
    name: 'Invoicer',
    personaMd: 'You chase unpaid invoices politely.',
    modelPolicy: ModelPolicy(
      primary: ModelChoice(
        credentialId: key.id,
        model: casama.config.defaultModels['openrouter']!,
      ),
    ),
  ),
)).data!;
```

## Envoyer un message et suivre l'exécution en flux

```dart
final conversation = (await casama.chat.createConversation(
  createConversationRequest: CreateConversationRequest(botId: bot.id),
)).data!;

final sent = (await casama.chat.sendMessage(
  id: conversation.id,
  sendMessageRequest: SendMessageRequest(text: 'Which invoices are overdue?'),
)).data!;

await for (final e in watchRun(casama, sent.runId)) {
  switch (e) {
    case MessageDeltaItem(:final event):
      stdout.write(event.payload.text);
    case ToolStartedItem(:final event):
      print('\n[tool] ${event.payload.tool}');
    case RunFailedItem(:final event):
      print('\nFailed: ${event.payload.message} (${event.payload.errorCode})');
    case RunCompletedItem():
      print('');
    default:
      break;
  }
}
```

### `watchRun`

```dart
Stream<RunEventItem> watchRun(CasamaClient client, String runId, {int afterSeq = 0, int maxRetries = 8})
```

- **D'abord le rattrapage.** Il demande les événements postérieurs à `afterSeq` : vous recevez donc tout ce qui s'est déjà passé, puis les événements en direct à mesure qu'ils arrivent.
- **Dans l'ordre, une seule fois.** Les événements arrivent strictement dans l'ordre de `seq`, sans doublons.
- **Reconnexion.** Si la connexion tombe, il se reconnecte avec un backoff (250 ms, doublé jusqu'à 8 secondes) et reprend après le dernier événement transmis. Après `maxRetries` échecs consécutifs, le flux se termine avec l'erreur. Les erreurs client (4xx, sauf 408 et 429) y mettent fin immédiatement.
- **Se termine avec l'exécution.** Le flux se ferme après `run.completed`, `run.failed` ou `run.cancelled`.

Pour reprendre le suivi plus tard, par exemple après un redémarrage de votre programme, passez le dernier `seq` traité dans `afterSeq`.

### Types d'événements d'exécution

Chaque événement est un `RunEventItem`, une classe scellée avec une sous-classe par type d'événement : `switch` peut ainsi vérifier que vous les avez tous traités. Chaque élément a `seq`, `type`, `runId`, l'`envelope` brute et, pour les types connus, un `event` typé dont le `payload` contient les champs.

| Classe | Type d'événement |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Un type que cette version du SDK ne connaît pas |

Il existe aussi des classes pour les autres types (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Un serveur plus récent peut envoyer des types qu'un SDK plus ancien ne connaît pas ; ils arrivent sous forme de `UnknownRunEventItem` au lieu de faire planter votre app. La [page de l'API HTTP](/develop/api#event-types) décrit chaque type.

### Votre propre source d'événements

`RunEventBuffer` est la logique d'ordonnancement derrière `watchRun` : fournissez-lui des événements de n'importe quelle source (un abonnement Realtime, une page de `GET /v1/runs/{id}/events`) et il les restitue dans l'ordre de `seq`, sans doublons. `addAll` accepte une liste, comme une page d'événements de rattrapage. `hasGap` vous indique quand un événement manque et que vous devez récupérer le trou.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Approbations

Quand le bot a besoin qu'une personne approuve une étape, vous recevez un `ApprovalRequestedItem`. Approuvez-la ou refusez-la, et l'exécution continue :

```dart
await for (final e in watchRun(casama, runId)) {
  if (e is ApprovalRequestedItem) {
    final p = e.event.payload;
    final ok = await askUser('Allow ${p.tool} (${p.risk.value} risk)?');
    await casama.approvals.decideApproval(
      id: p.approvalId,
      approvalDecisionRequest: ApprovalDecisionRequest(
        decision: ok
            ? ApprovalDecisionRequestDecisionEnum.approved
            : ApprovalDecisionRequestDecisionEnum.denied,
      ),
    );
  }
}
```

Définissez `alwaysAllow: true` pour ne plus demander pour cet outil sur ce bot. Un refus ne fait échouer que cette étape. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` liste tout ce qui attend. Voir [Autonomie et approbations](/guide/autonomy).

## Annuler une exécution

```dart
await casama.runs.cancelRun(id: runId);
```

L'exécution s'arrête en deux secondes environ et `watchRun` se termine par un `RunCancelledItem`.

## Erreurs

Les appels à l'API lèvent une `DioException` de Dio. `problemOf` la transforme en [problem details](/develop/api#errors) de l'API, avec un `code` stable :

```dart
try {
  await casama.runs.cancelRun(id: runId);
} on DioException catch (e) {
  final problem = problemOf(e);
  if (problem?.code == 'run_finished') {
    print('Already done.');
  } else if (problem != null) {
    print('${problem.code}: ${problem.detail ?? problem.title}');
    for (final field in problem.errors ?? const []) {
      print('  ${field.path}: ${field.message}');
    }
  } else {
    rethrow; // a network error, not an API answer
  }
}
```

Les échecs de connexion lèvent une `AuthException`, avec le `message` et le `statusCode` du serveur d'authentification.

## Autres utilitaires

| Méthode | Ce qu'elle fait |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Téléverser un fichier sur l'ordinateur d'un bot |
| `downloadComputerFile(computerId, path)` | Télécharger un fichier sous forme d'octets |
| `terminalEndpoint(computerId, {cols, rows})` | L'URL WebSocket et les en-têtes d'un terminal interactif |
| `transcribe(botId, audio, {mime, language})` | Transformer un enregistrement vocal en texte avec la clé de reconnaissance vocale de l'espace de travail |

Les sites et noms de domaine (D-329) sont des API générées comme les autres : `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) et `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains`, et pour les noms de domaine achetés `listDomainRecords`, `addDomainRecord`, `renewDomain` et les autres). Voir [Sites et noms de domaine](/guide/sites-and-domains).

Les [packs](/develop/packs) correspondent à `client.packs` : `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` et `listGalleryPacks`.

Deux autres bibliothèques nécessitent `dart:io` : ce sont donc des imports séparés, qui ne fonctionnent pas sur le web :

- `package:casama_sdk/chatgpt_sign_in.dart` fournit `signInWithChatGpt`, qui connecte un forfait ChatGPT via le navigateur, comme le fait `casama credential chatgpt`. Il écoute sur un port local le retour de la connexion et abandonne au bout de `timeout` (10 minutes par défaut). Les jetons restent sur le serveur. OpenAI refuse le code de la toute première connexion d'une personne sur un serveur (le serveur répond `chatgpt_sign_in_retry`) : la fonction lance donc elle-même une seconde connexion et renvoie le même onglet du navigateur vers OpenAI, une seule fois ; toute autre erreur est levée telle quelle.
- `package:casama_sdk/casama_link.dart` est Casama Link pour un serveur auto-hébergé, la partie commune à `casama selfhost remote` et à l'app de bureau : `CasamaLinkClient` pour les appels à Casama Cloud, et `RemoteAccessSetup`, qui relie un serveur et active ou désactive l'accès à distance pour la stack d'un dossier. Voir [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access).

## L'app d'exemple

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) est un petit programme externe qui dépend de `casama_sdk` comme le ferait votre app. Il crée un compte (ou se connecte), crée un espace de travail, ajoute une clé OpenRouter, crée un bot, envoie un message et suit l'exécution en flux :

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` vaut par défaut `http://localhost:8787`, un serveur qui tourne sur votre machine. `--model` choisit le modèle ; sans lui, c'est celui du serveur par défaut pour les clés OpenRouter.

Le package contient aussi un exemple plus court dans `dart/casama_sdk/example/example.dart` : envoyer un message dans une conversation existante et afficher la réponse.

## Voir aussi

- [API HTTP](/develop/api) : authentification, erreurs et protocole d'événements
- [Référence de l'API](/api/) : tous les endpoints, qui correspondent un à un aux méthodes du client
- [CLI](/develop/cli) : construite sur ce SDK
- [Autonomie et approbations](/guide/autonomy)
