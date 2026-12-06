# Dart SDK

`casama_sdk`는 Casama용 Dart 및 Flutter 라이브러리예요. [HTTP API](/develop/api) 전체에 대한 타입 지정 클라이언트, 자동 토큰 갱신이 되는 로그인, 그리고 봇의 실행을 실시간으로 스트리밍하고 연결이 끊겨도 복구하는 `watchRun`을 제공해요. [CLI](/develop/cli)도 이 라이브러리로 만들어졌어요.

타입 지정 클라이언트는 API의 OpenAPI 문서로 생성한 별도 패키지 `casama_api`에서 와요. `casama_sdk`가 이를 다시 내보내므로 import 하나로 모든 것을 쓸 수 있어요.

## 설치

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Dart 3.13 이상이 필요해요. SDK 버전을 서버의 `api_version`(`GET /v1/config`에서 확인)과 맞춰 두세요. 클라이언트는 그 서버 버전의 경로로 생성돼요.

::: details 대신 저장소 클론 사용하기
아직 릴리스되지 않은 변경 사항으로 빌드하려면, 샘플 앱처럼 `dependency_overrides`로 두 패키지가 클론을 가리키게 하세요.

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## 연결하고 로그인하기

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect`는 서버의 [공개 설정](/develop/api#public-configuration)(`casama.config`)을 불러오고, 여기에 로그인할 위치가 나와 있어요. 그 후 모든 API 호출에 액세스 토큰이 담기고, 클라이언트는 토큰이 만료되기 1분 전에 갱신해요.

| 멤버 | 하는 일 |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | 서버에 연결해요. 이미 `config`가 있으면 넘겨서 요청 하나를 아낄 수 있어요. |
| `signIn(email, password)` | 이메일과 비밀번호로 로그인하고 `AuthSession`을 돌려줘요 |
| `signUp(email, password)` | 계정을 만들어요. 서버가 먼저 확인 이메일을 보내면 `null`을 돌려줘요. 서버가 요구하면 가입 증명을 추가해요. |
| `signOut()` | 세션을 지워요 |
| `currentSession()` | 세션(곧 만료되면 갱신된 세션) 또는 `null` |
| `config` | 서버의 `PublicConfig`: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | 하위 수준 `AuthClient`: 매직 링크 코드(`sendMagicLink`, `verifyEmailOtp`), 2단계 로그인(`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | 생성된 `CasamaApi`, 그리고 원시 요청용 `api.dio` |

### 세션 유지하기

기본적으로 세션은 메모리에만 있어서, 프로그램이 시작할 때마다 로그인해요. 세션을 유지하려면 `SessionStore`를 넘기세요.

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

SDK에는 `MemorySessionStore`(기본값)와 다른 인증 라이브러리에서 세션을 읽는 `CallbackSessionStore`도 있어요. 이미 `supabase_flutter`를 쓰는 Flutter 앱은 이 방법으로 세션을 넘기고 갱신은 그 라이브러리에 맡길 수 있어요.

## 워크스페이스와 봇

클라이언트에는 API 영역마다 레퍼런스의 태그 이름을 딴 속성이 하나씩 있어요: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` 등. 몇몇 이름은 태그와 달라요: `signInCodes`(`auth` 태그, 스캔해서 로그인하는 코드), `casamaLink`(`casama-link`), `imports`(`import`), `localComputer`(`local computer`). `webhooks`, `gallery`처럼 속성이 없는 영역은 생성된 클라이언트에 있어요: `casama.api.getWebhooksApi()`.

각 메서드는 Dio `Response`를 돌려주고, 파싱된 본문은 `.data`에 있어요.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

모델 키로 봇 만들기:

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

## 메시지를 보내고 실행 스트리밍하기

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

- **먼저 따라잡아요.** `afterSeq` 이후의 이벤트를 요청하므로, 이미 일어난 모든 일을 받은 다음 실시간 이벤트를 받아요.
- **순서대로, 한 번씩.** 이벤트는 엄격하게 `seq` 순서로 도착하고, 중복은 버려요.
- **다시 연결해요.** 연결이 끊기면 백오프(250ms부터 두 배씩 최대 8초)로 다시 연결하고, 마지막으로 전달한 이벤트 이후부터 이어 가요. 연속으로 `maxRetries`번 실패하면 스트림이 오류와 함께 끝나요. 클라이언트 오류(408과 429를 제외한 4xx)는 즉시 스트림을 끝내요.
- **실행과 함께 끝나요.** 스트림은 `run.completed`, `run.failed` 또는 `run.cancelled` 후에 닫혀요.

나중에 다시 지켜보려면(예: 프로그램을 재시작한 뒤) 마지막으로 처리한 `seq`를 `afterSeq`로 넘기세요.

### 실행 이벤트 유형

각 이벤트는 `RunEventItem`이에요. 이벤트 유형마다 하위 클래스가 하나씩 있는 sealed 클래스라서, `switch`로 모든 유형을 처리했는지 확인할 수 있어요. 모든 항목에는 `seq`, `type`, `runId`, 원시 `envelope`가 있고, 알려진 유형이라면 `payload`에 필드가 담긴 타입 지정 `event`도 있어요.

| 클래스 | 이벤트 유형 |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | 이 SDK 버전이 모르는 유형 |

다른 유형용 클래스도 있어요(`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). 새 서버는 이전 SDK가 모르는 유형을 보낼 수 있는데, 이런 이벤트는 앱을 망가뜨리지 않고 `UnknownRunEventItem`으로 도착해요. 각 유형은 [HTTP API 페이지](/develop/api#event-types)에 설명되어 있어요.

### 나만의 이벤트 소스

`RunEventBuffer`는 `watchRun`의 순서 정렬 로직이에요. 어떤 소스(Realtime 구독, `GET /v1/runs/{id}/events`의 페이지)에서든 이벤트를 넣으면 중복을 버리고 `seq` 순서로 내보내요. `addAll`은 따라잡기 이벤트 페이지 같은 목록을 받아요. `hasGap`은 이벤트가 빠져서 그 구간을 가져와야 할 때를 알려 줘요.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## 승인

봇이 단계를 승인할 사람이 필요하면 `ApprovalRequestedItem`을 받아요. 승인하거나 거절하면 실행이 계속돼요.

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

`alwaysAllow: true`를 설정하면 그 봇에서 그 도구에 대해 더 이상 묻지 않아요. 거절하면 그 단계만 실패해요. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')`는 대기 중인 모든 항목을 나열해요. [자율성과 승인](/guide/autonomy)을 참고하세요.

## 실행 취소하기

```dart
await casama.runs.cancelRun(id: runId);
```

실행은 약 2초 안에 멈추고 `watchRun`은 `RunCancelledItem`으로 끝나요.

## 오류

API 호출은 Dio의 `DioException`을 던져요. `problemOf`는 이를 고정된 `code`가 있는 API의 [problem details](/develop/api#errors)로 바꿔 줘요.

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

로그인 실패는 인증 서버의 `message`와 `statusCode`가 담긴 `AuthException`을 던져요.

## 기타 도우미

| 메서드 | 하는 일 |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | 봇의 컴퓨터에 파일을 업로드해요 |
| `downloadComputerFile(computerId, path)` | 파일을 바이트로 다운로드해요 |
| `terminalEndpoint(computerId, {cols, rows})` | 대화형 터미널용 WebSocket URL과 헤더 |
| `transcribe(botId, audio, {mime, language})` | 워크스페이스의 음성 인식 키로 음성 녹음을 텍스트로 바꿔요 |

사이트와 도메인(D-329)도 다른 API처럼 생성된 API예요: `client.sites`(`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`)와 `client.domains`(`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains`, 구매한 도메인용 `listDomainRecords`, `addDomainRecord`, `renewDomain` 등). [사이트와 도메인](/guide/sites-and-domains)을 참고하세요.

[팩](/develop/packs)은 `client.packs`예요: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack`, `listGalleryPacks`.

두 라이브러리는 `dart:io`가 필요해서 별도로 import하며 웹에서는 작동하지 않아요.

- `package:casama_sdk/chatgpt_sign_in.dart`에는 `casama credential chatgpt`처럼 브라우저로 ChatGPT 플랜을 연결하는 `signInWithChatGpt`가 있어요. 루프백 포트에서 로그인 결과가 돌아오기를 기다리고, `timeout`(기본값 10분)이 지나면 포기해요. 토큰은 서버에 남아요. OpenAI는 서버에서 사용자의 첫 로그인 코드를 거부하므로(서버가 `chatgpt_sign_in_retry`로 응답해요), 함수가 직접 두 번째 로그인을 시작해 같은 브라우저 탭을 OpenAI로 한 번 다시 보내요. 그 밖의 오류는 받은 그대로 던져요.
- `package:casama_sdk/casama_link.dart`는 자체 호스팅 서버용 Casama Link로, `casama selfhost remote`와 데스크톱 앱이 함께 쓰는 부분이에요. Casama Cloud 호출용 `CasamaLinkClient`와, 서버를 연결하고 폴더 안 스택의 원격 접속을 켜고 끄는 `RemoteAccessSetup`이 있어요. [휴대폰에서 내 서버 쓰기](/self-hosting/remote-access)를 참고하세요.

## 샘플 앱

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample)은 내 앱처럼 `casama_sdk`에 의존하는 작은 외부 프로그램이에요. 가입(또는 로그인)하고, 워크스페이스를 만들고, OpenRouter 키를 추가하고, 봇을 만들고, 메시지 하나를 보내 실행을 스트리밍해요.

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` 기본값은 내 컴퓨터에서 실행 중인 서버인 `http://localhost:8787`이에요. `--model`로 모델을 고르고, 생략하면 서버의 OpenRouter 키 기본 모델을 써요.

패키지에는 `dart/casama_sdk/example/example.dart`에 더 짧은 예제도 있어요. 기존 대화에 메시지를 보내고 답장을 출력해요.

## 관련 문서

- [HTTP API](/develop/api): 인증, 오류, 이벤트 프로토콜
- [API 레퍼런스](/api/): 클라이언트 메서드와 일대일로 대응되는 모든 엔드포인트
- [CLI](/develop/cli): 이 SDK로 만들어졌어요
- [자율성과 승인](/guide/autonomy)
