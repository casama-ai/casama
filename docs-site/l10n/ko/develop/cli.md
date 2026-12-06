# CLI

`casama`는 Casama의 명령줄 클라이언트예요. 어떤 Casama 서버와도 통신할 수 있어요. 로그인하고, 워크스페이스와 멤버, 모델 키, 봇을 관리하고, 봇과 채팅하며 일하는 모습을 지켜보고, 대화, 승인, 루틴, 티켓, 지켜보기, 기억, 스킬, 플러그인, 앱, 비밀 값, 지식, 채널, 프로젝트, 라이브러리, 결제를 읽고 관리하고, 봇의 컴퓨터에 접근하고, 루틴과 스킬을 파일로 옮기고, 직접 서버를 운영할 수 있어요. 모든 명령은 스크립트용 JSON을 출력할 수 있어요.

## 설치

### Homebrew(macOS와 Linux)

```sh
brew install stackwares/tap/casama
```

### 릴리스 바이너리

[GitHub](https://github.com/casama-ai/casama-releases/releases)의 각 CLI 릴리스(`cli-v<version>` 태그)에는 플랫폼별 네이티브 바이너리와 그 옆에 SHA-256 체크섬 파일이 있어요.

| 플랫폼 | 파일 |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

바이너리는 독립 실행형이라 Dart 런타임이 필요 없어요.

### 소스에서 설치

[Dart SDK](https://dart.dev/get-dart) 3.13 이상과 저장소 클론이 있으면:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## 연결하고 로그인하기

CLI는 다른 곳을 지정하기 전까지 Casama Cloud(`https://api.casama.ai`)와 통신해요. 내 서버라면 주소를 한 번 저장한 다음 로그인하세요.

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login`은 비밀번호를 물어봐요(또는 `CASAMA_PASSWORD`를 읽어요). 계정에 2단계 로그인이 설정돼 있으면 인증 앱의 코드를 물어봐요(또는 `--code`나 `CASAMA_2FA_CODE`를 받아요). `--magic-link`를 쓰면 비밀번호 대신 일회용 코드를 이메일로 보내고 입력하라고 해요. 스크립트에서는 코드 로그인을 두 번에 나눠 실행하세요. `casama login -e <email> --magic-link </dev/null`은 이메일을 보내고 멈추고(입력에 코드가 없으니까요), 그다음 `casama login -e <email> --magic-code <code>`는 이메일을 다시 보내지 않고 로그인해요.

대부분의 명령은 한 워크스페이스 안에서 동작해요. 매번 `--org`를 넘기지 않도록 기본값을 설정하세요.

```sh
casama org list
casama org use acme
```

### 설정이 저장되는 곳

| 파일 | 내용 |
| --- | --- |
| `~/.config/casama/config.json` | 저장된 `api_url`과 기본 `org` |
| `~/.config/casama/session.json` | 내 세션(액세스 토큰과 리프레시 토큰). 나만 읽을 수 있어요 |

Windows에서는 폴더가 `%APPDATA%\casama`예요. 다른 폴더를 쓰려면(예: 서버별로) `CASAMA_CONFIG_DIR`을 설정하세요. CLI가 세션을 알아서 갱신하고, `casama logout`은 세션을 삭제해요.

API 주소는 `--api`, `CASAMA_API_URL`, 저장된 `api_url`, 마지막으로 `https://api.casama.ai`(Casama Cloud) 순서로 정해져요. `casama config`가 현재 쓰는 주소를 보여 줘요.

## 전역 옵션

| 옵션 | 의미 |
| --- | --- |
| `--api <url>` | 이 명령에 쓸 API 기본 URL |
| `--json` | 텍스트 대신 JSON 출력([스크립팅](#scripting-with-json) 참고) |
| `--version` | CLI 버전 출력 |
| `-h`, `--help` | 모든 명령의 도움말. `casama help <command>`도 가능해요 |

전역 옵션은 명령 앞에 쓰세요: `casama --json bot list`.

많은 명령이 `--org`(`-o`)를 받아요. 워크스페이스 슬러그나 id예요. 생략하면 `casama org use`로 정한 기본값을 써요. 봇은 id나 이름(대소문자 구분 없음)으로 지정할 수 있어요.

삭제, 폐기, 초기화하거나 돈을 쓰는 명령은 `--yes`(`-y`)를 넘기지 않으면 무엇을 할지만 알려 줘요. `--json`을 쓰면 `{"would": ..., "confirm": "--yes"}`를 출력해요. 긴 텍스트 옵션(`--persona`, `--instructions`, `--notes` 등)은 `@file`을 받아 파일에서 텍스트를 읽어요.

## 명령

### 계정과 로그인

| 명령 | 하는 일 |
| --- | --- |
| `casama config [--api-url <url>]` | API 주소와 설정 폴더를 보여 줘요. `--api-url`을 쓰면 주소를 저장해요 |
| `casama signup --email <email> [--password <pw>]` | 계정을 만들어요. 서버가 확인 이메일을 보내면 확인한 다음 로그인하세요. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | 로그인해요. `-e`는 `--email`의 줄임이에요. `--code`는 2단계 로그인 코드이고, `--magic-code`는 이메일로 받은 일회용 코드예요. |
| `casama logout` | 저장된 세션을 지워요 |
| `casama whoami` | 내 이메일과 워크스페이스, 각 워크스페이스에서의 역할 |
| `casama pair` | 이 CLI가 가리키는 서버에서 휴대폰을 내 계정으로 로그인시키는 QR 코드를 보여 줘요. 5분 동안 한 번만 쓸 수 있어요. 공유하지 마세요. 스캔한 사람은 누구든 내 계정으로 로그인돼요. |
| `casama account export [-o <file.zip>]` | 내가 볼 수 있는 모든 것을 JSON 파일 ZIP으로 다운로드해요(기본값 `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | 유예 기간이 지나면 내 계정과 내가 단독으로 소유한 워크스페이스를 삭제해요. `--confirm`을 넘기지 않으면 이메일을 입력하라고 해요. |

`--email`은 `CASAMA_EMAIL`에서, `--password`는 `CASAMA_PASSWORD`에서도 가져올 수 있어요.

`pair`는 Casama Cloud를 포함해 어떤 서버에서도 작동해요. 서버가 내 컴퓨터나 네트워크 안에서만 응답한다면 `pair`가 그렇다고 알려 줘요. 다른 곳에 있는 휴대폰은 먼저 [원격 접속](#self-hosting-selfhost)이 필요해요(`casama selfhost remote on`).

### 워크스페이스: `org`와 `invite`

| 명령 | 하는 일 |
| --- | --- |
| `casama org list` | 내 워크스페이스: 슬러그, 이름, 역할 |
| `casama org create <name> [--slug <slug>]` | 워크스페이스를 만들어요. 내가 소유자가 돼요 |
| `casama org use <slug or id>` | 다른 명령에 쓸 기본 워크스페이스를 설정해요 |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | 기본 워크스페이스나 `--org`로 지정한 워크스페이스에 사람을 초대해요(역할 기본값은 `member`) |
| `casama invite accept <token>` | 초대 토큰으로 워크스페이스에 참여해요 |
| `casama org members` | 워크스페이스의 사람들과 역할 |
| `casama org invites` | 대기 중인 이메일 초대 |
| `casama org invite-resend <invite id>` | 대기 중인 초대 이메일을 다시 보내요 |
| `casama org invite-revoke <invite id> [--yes]` | 대기 중인 초대를 취소해요 |
| `casama org invite-batch <file> [--role member\|admin]` | 이메일 주소 파일로 여러 사람을 초대해요 |
| `casama org invite-links` | 사람들이 참여할 수 있는 초대 링크 |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | 초대 링크를 만들어요 |
| `casama org invite-link-delete <link id> [--yes]` | 초대 링크를 꺼요 |
| `casama org requests` | 승인이 필요한 링크로 참여를 기다리는 사람들 |
| `casama org request <request id> approve\|deny` | 참여 요청을 승인하거나 거절해요 |
| `casama org rename <new name>` | 워크스페이스 이름을 바꿔요 |
| `casama org settings [key=value ...]` | 워크스페이스 설정을 보여 주거나 일부를 바꿔요 |
| `casama org mcp-keys` | 다른 도구가 MCP로 워크스페이스에 접근할 때 쓰는 키 |
| `casama org mcp-key-create <name>` | MCP 키를 만들어요. 키는 한 번만 표시돼요. |
| `casama org mcp-key-delete <key id> [--yes]` | MCP 키를 폐기해요. 그 키를 쓰는 도구는 작동을 멈춰요 |
| `casama org git-sync` | 워크스페이스 파일의 Git 동기화 상태를 보여 줘요 |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | 워크스페이스 파일과 동기화할 Git 저장소를 설정하거나 바꿔요 |
| `casama org git-sync-run` | 지금 Git과 동기화해요 |
| `casama org git-sync-off [--yes]` | Git 동기화 설정을 제거해요 |
| `casama org encryption` | 워크스페이스의 암호화 상태를 보여 줘요. 키 변경은 API로만 할 수 있어요. |

`list`, `create`, `use`를 제외한 모든 `org` 명령은 `--org`를 받아요. 서버에 이메일 제공자가 없으면 `org invite`가 `casama invite accept <token>` 줄을 출력하니, 상대에게 직접 보내 주세요.

### 모델 키: `credential`

모델 키는 서버의 금고에 저장되고 다시 표시되지 않아요. `key`는 `credential`의 별칭이에요.

| 명령 | 하는 일 |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | 키를 추가해요. `--key`가 없으면 키를 물어봐요(또는 `CASAMA_MODEL_KEY`를 읽어요). `--label` 기본값은 `Default`예요. |
| `casama credential list` | 워크스페이스의 키: id, 제공자, 라벨, 마지막 4자, 테스트 상태. ChatGPT 플랜은 대신 계정과 상태를 보여 줘요. |
| `casama credential test <id> [--model <model>]` | 토큰 하나짜리 호출로 키를 확인해요. 실패하면 1로 종료해요. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | 브라우저에서 ChatGPT 플랜을 연결해, 봇이 API 키 대신 그 플랜으로 실행되게 해요. 그 플랜은 나만 쓸 수 있어요. `--no-browser`는 링크만 출력해요. |
| `casama credential remove <id>` | 키를 삭제해요(ChatGPT 로그인은 먼저 폐기돼요) |

`add`, `list`, `chatgpt`는 `--org`를 받아요. `--provider`는 `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox` 중 하나예요. `openai_compatible`에는 `--base-url`을 넘기세요(예: `http://localhost:11434/v1`). 키는 선택 사항이에요. `chatgpt`는 `credential add`가 아니라 `credential chatgpt`로 연결하세요.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### 봇: `bot`

| 명령 | 하는 일 |
| --- | --- |
| `casama bot list` | 쓸 수 있는 봇: id, 이름, 상태, 기본 모델, 공개 범위 |
| `casama bot create <name> --credential <id> [options]` | 봇을 만들어요 |
| `casama bot show <bot>` | 봇의 모델, 자율성, 예산, 공개 범위, 페르소나 |
| `casama bot export <bot> [--out <file>] [--memories]` | 공유할 수 있는 파일로 만든 봇. 키는 담기지 않고, 기억은 `--memories`를 쓸 때만 담겨요. `--out`이 없으면 화면에 출력해요. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | `bot export`로 만든 파일로 봇을 만들어요. 끄지 않으면 기억과 루틴도 함께 가져와요. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | 다른 사람이 봇의 사본을 추가할 수 있는 링크를 만들어요. 기본적으로 30일 동안 유효해요(1~365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | 봇의 먼저 말 걸기 설정을 보여 주거나 바꿔요: 매일 브리핑 시각, 확인 간격(1~24시간), 하루 최대 지출(최대 100) |
| `casama bot starters <bot>` | 봇의 빈 채팅에 보여 줄 추천 첫 메시지 |

`bot create` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `-k`, `--credential <id>` | 봇의 모델에 쓸 모델 키(필수) |
| `-m`, `--model <model>` | 기본 모델. 키 제공자에 대한 서버 기본값을 쓰고, 기본값이 없으면(ChatGPT 플랜, 사용자 지정 엔드포인트) 키가 나열하는 첫 번째 모델을 써요. |
| `--fallback <model>` | 같은 키의 대체 모델. 여러 개는 순서대로 반복해서 지정하세요 |
| `--cheap-model <model>` | 요약, 기억, 먼저 말 걸기에 쓸 더 저렴한 모델. 지정하지 않으면 요약과 기억은 제공자의 소형 모델을 쓰고(없으면 기본 모델), 먼저 말 걸기는 기본 모델을 써요. |
| `--persona <text>` | 지침. 또는 파일에서 읽으려면 `@file.md` |
| `--autonomy <level>` | `ask_always`, `ask_risky`(기본값) 또는 `autonomous` |
| `--private` | 나만 봇을 보고 쓸 수 있어요 |
| `--run-budget <usd>` | 실행 한 번에 쓸 수 있는 최대 금액 |
| `--daily-budget <usd>` | 봇이 하루에 쓸 수 있는 최대 금액 |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### 채팅: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

메시지를 주면 `chat`은 메시지를 보내고 실행을 스트리밍한 뒤 종료해요. 메시지가 없으면 대화형 채팅을 시작하고, 빈 줄, `/exit` 또는 `/quit`으로 끝내요. 호출할 때마다 새 대화를 시작하고 그 id를 출력해요. 대화를 이어 가려면 `-c <id>`(`--conversation`)를 넘기세요.

답장은 stdout으로 나가요. 도구 단계(`→ tool`, `✓ result`, `✗ error`), 기억, 스킬, 비용 요약은 stderr로 나가므로 답변만 파이프로 넘길 수 있어요.

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

터미널에서 Ctrl+C를 한 번 누르면 실행을 취소하고, 두 번 누르면 종료해요. (Windows에서는 Ctrl+C가 실행을 취소하지 않고 CLI만 종료하니, `casama runs cancel`을 쓰세요.)

### 대화: `chats`

| 명령 | 하는 일 |
| --- | --- |
| `casama chats list <bot>` | 봇의 대화, 최신순 |
| `casama chats show <conversation id> [--limit <n>]` | 대화를 출력해요: 누가, 언제, 무엇을 말했는지. `-n`은 `--limit`의 줄임이에요. 최근 `n`개의 메시지만 보여 줘요. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | 대화를 다운로드해요(기본값 Markdown). `--out`이 없으면 화면에 출력해요. |
| `casama chats rename <conversation id> <title>` | 대화에 새 제목을 붙여요 |
| `casama chats share <conversation id> [--stop]` | 공개 읽기 전용 링크를 만들어요. `--stop`은 링크를 비활성화해요 |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | 보낸 메시지를 수정해요. 대화가 그 지점에서 갈라지고 봇이 다시 답해요. |
| `casama chats branch <conversation id> --from <message id>` | 메시지가 있는 브랜치로 전환해요(메시지를 수정하면 생겨요) |
| `casama chats message-delete <conversation id> <message id> --yes` | 메시지 하나를 삭제해요 |
| `casama chats delete <conversation id> --yes` | 대화를 삭제해요 |
| `casama chats clear <bot> --yes` | 봇의 모든 대화를 삭제해요 |

`list`와 `clear`는 `--org`를 받아요.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### 실행: `runs`

| 명령 | 하는 일 |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | `seq`(기본값 0) 이후부터 실행이 끝날 때까지 이벤트를 스트리밍해요 |
| `casama runs cancel <run id>` | 실행과 그 실행이 시작한 도우미 실행을 취소해요 |
| `casama runs show <run id>` | 실행 하나: 상태, 봇, 소요 시간, 비용 |
| `casama runs usage <run id>` | 실행이 쓴 것과 그 비용 |

`runs watch`는 놓친 이벤트를 먼저 따라잡은 다음 실시간으로 따라가고, 연결이 끊기면 알아서 다시 연결해요.

### 승인: `approvals`

| 명령 | 하는 일 |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | 봇이 요청한 승인(기본값 `pending`) |
| `casama approvals approve <approval id> [--always]` | 봇이 하려는 일을 허용해요. `--always`를 쓰면 앞으로 그 도구를 계속 허용해요 |
| `casama approvals deny <approval id>` | 거절해요 |

### 루틴: `routines`

| 명령 | 하는 일 |
| --- | --- |
| `casama routines list [--bot <bot>]` | 워크스페이스의 루틴 또는 특정 봇의 루틴 |
| `casama routines show <routine id>` | 루틴 하나: 일정, 상태, 지침 |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | 봇의 루틴을 만들어요 |
| `casama routines edit <routine id> [options]` | 루틴을 바꿔요. 넘긴 옵션만 바뀌어요. |
| `casama routines run <routine id> [--watch]` | 루틴을 지금 실행해요. `-w`는 실행이 끝날 때까지 스트리밍해요 |
| `casama routines delete <routine id> --yes` | 루틴을 삭제해요 |

`routines create`와 `routines edit` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `--name <name>` | 루틴 이름 |
| `--schedule <cron>` | cron 일정. 예: `"0 9 * * 1-5"`(평일 9시) |
| `--at <time>` | 대신 이 시각에 한 번 실행. 예: `2026-12-31T09:00:00Z` |
| `--instructions <text>` | 봇이 할 일, 또는 `@file` |
| `--timezone <zone>` | IANA 시간대. 예: `Europe/Berlin` |
| `--ends-at <date>` | 이 날짜 이후 중지 |
| `--max-runs <n>` | 이 횟수만큼 실행한 뒤 중지 |
| `--notify`, `--no-notify` | 끝나면 알림 받기 |
| `--enable`, `--disable` | `edit` 전용: 루틴 켜기 또는 끄기 |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### 티켓: `tasks`

| 명령 | 하는 일 |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | 워크스페이스의 티켓. `--all`을 넘기지 않으면 완료된 티켓은 숨겨요. `-s`는 `--status`의 줄임이에요. |
| `casama tasks add <title> [options]` | 티켓을 추가해요 |
| `casama tasks edit <id> [options]` | 티켓을 바꿔요. 넘긴 옵션만 바뀌어요. |
| `casama tasks done <id>` | 티켓을 완료로 표시해요 |
| `casama tasks comment <id> <text>` | 댓글을 추가해요 |
| `casama tasks comments <id>` | 티켓의 댓글을 보여 줘요 |
| `casama tasks delete <id> --yes` | 티켓과 댓글을 삭제해요 |

`tasks add`와 `tasks edit` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `--title <title>` | `edit` 전용: 새 제목 |
| `--bot <bot>` | 이 봇(이름 또는 id)에게 티켓 맡기기 |
| `--due <date>` | 마감일. 예: `2026-12-01` |
| `--notes <text>` | 세부 내용, 또는 `@file` |
| `--status <status>` | `todo`(`add`의 기본값), `in_progress`, `in_review`, `blocked` 또는 `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` 또는 `none` |
| `--label <label>` | `add` 전용: 라벨. 여러 개는 반복해서 지정하세요 |
| `--done` | `edit` 전용: 완료로 표시 |

### 지켜보기: `watchers`

지켜보기는 페이지를 확인하다가 바뀌면 봇을 깨워요.

| 명령 | 하는 일 |
| --- | --- |
| `casama watchers list <bot>` | 봇의 지켜보기 목록 |
| `casama watchers add <bot> <url> [options]` | 페이지를 지켜봐요 |
| `casama watchers edit <id> --pause\|--resume` | 확인을 잠시 멈추거나 다시 시작해요 |
| `casama watchers delete <id> --yes` | 지켜보기를 멈추고 삭제해요 |

`watchers add` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `--name <name>` | 지켜보기 이름(기본값: 주소) |
| `--anchor <text>` | 이 텍스트부터 비교(중요한 부분 바로 앞의 라벨) |
| `--chars <n>` | 기준 텍스트 뒤로 비교할 글자 수 |
| `--condition <words>` | 봇을 깨울 만한 변화가 무엇인지 말로 설명 |
| `--every <minutes>` | 몇 분마다 확인할지 |
| `--where server\|mine` | `server`는 공개 페이지를 읽고, `mine`은 내 브라우저에서 로그인된 페이지를 읽어요 |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### 기억: `memory`

| 명령 | 하는 일 |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | 봇의 기억. 고정된 기억이 먼저 와요(`*` 표시). `-s`는 `--search`의 줄임이에요. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | 기억의 내용을 바꾸거나, 항상 기억하도록 고정해요 |
| `casama memory delete <bot> <memory id> --yes` | 봇이 기억 하나를 잊게 해요 |
| `casama memory import <bot> <file or -> [--dry-run]` | 다른 어시스턴트가 `import-prompt`에 답한 내용에서 기억을 저장해요. `-`는 표준 입력을 읽어요. `--dry-run`은 저장될 내용만 보여 주고 아무것도 저장하지 않아요. |
| `casama memory import-prompt` | 다른 어시스턴트(ChatGPT, Claude)에 붙여 넣을 프롬프트를 출력해요. 그 어시스턴트가 나에 대해 아는 것을 나열하게 해요 |

### 사용량: `usage`

| 명령 | 하는 일 |
| --- | --- |
| `casama usage [--period day\|month]` | 하루 또는 이번 달 시작 이후 봇별 비용과 토큰(기본값 `month`). 봇이 실행되지 않은 컴퓨터 사용 시간은 별도 줄로 표시돼요. |

### 컴퓨터: `computer`

`status`를 제외한 모든 `computer` 명령은 컴퓨터 하나를 대상으로 해요. `--computer <id>`(`-c`)로 지정하거나, 생략하면 워크스페이스의 팀 컴퓨터를 써요. 모두 `--org`를 받아요.

| 명령 | 하는 일 |
| --- | --- |
| `casama computer status` | 워크스페이스의 컴퓨터: id, 이름, 상태, 프로필, 마지막 활동 |
| `casama computer start` | 컴퓨터를 시작하거나 절전 상태에서 깨워요 |
| `casama computer stop` | 파일을 저장소에 저장하고 절전 상태로 바꿔요 |
| `casama computer shell` | 컴퓨터에서 대화형 터미널을 열어요. 나가려면 `exit`을 입력하세요 |
| `casama computer files ls [path]` | 폴더 내용을 나열해요 |
| `casama computer files get <path> [-O <local file>]` | 파일을 stdout으로, 또는 `-O`(`--output`)로 파일에 다운로드해요 |
| `casama computer files put <local file> <path>` | 파일을 업로드해요 |
| `casama computer files rm <path>` | 파일을 삭제해요 |
| `casama computer checkpoints` | 되돌리기 지점, 최신순 |
| `casama computer restore <checkpoint id>` | 체크포인트로 되돌려요. 컴퓨터의 파일이 바뀌어요. |
| `casama computer checkpoint [--label <name>]` | 지금 되돌리기 지점을 만들어요(기본 라벨 `Saved from the CLI`) |
| `casama computer restart` | 절전했다가 다시 시작해요. 파일은 유지돼요. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | 파일은 유지한 채 새 시스템으로 초기화해요. `--erase`는 홈 폴더까지 비워 새 컴퓨터처럼 만들어요. `--no-checkpoint`를 쓰지 않으면 먼저 복원 지점을 저장해요. |
| `casama computer update [--force] [--yes]` | 지금 새 시스템으로 재시작해요. 파일은 유지되고, 열린 창과 프로그램은 닫혀요. `--force`는 명령이 실행 중이어도 재시작해요. |
| `casama computer processes` | 컴퓨터에서 실행 중인 프로그램 |
| `casama computer kill <pid>` | PID로 프로그램을 멈춰요(`processes` 참고) |
| `casama computer screenshot [-O <file>]` | 화면 사진을 저장해요(기본값 `screenshot.png`) |
| `casama computer vitals` | 지금의 CPU, 메모리, 디스크 사용량 |
| `casama computer storage` | 카테고리별 디스크 사용량 |
| `casama computer storage-clean [--yes]` | 캐시와 임시 파일을 지워 공간을 확보해요(`~/workspace`는 절대 지우지 않아요) |
| `casama computer history` | 컴퓨터에 있었던 일, 최신순 |
| `casama computer usage` | 이번 달 컴퓨터 사용 시간과 비용 |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

봇의 컴퓨터가 무엇인지는 [컴퓨터](/guide/computers)를 참고하세요.

### 스킬: `skills`

| 명령 | 하는 일 |
| --- | --- |
| `casama skills catalog [query]` | 설치할 수 있는 스킬. 검색하려면 단어를 덧붙이세요 |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | 카탈로그 스킬이나 GitHub URL의 스킬을 설치해요. `--bot`은 봇 하나에만 설치하고, `--gallery`는 id가 갤러리 id라는 뜻이에요. GitHub 스킬은 먼저 미리 보기를 보여 주고, `--yes`로 설치해요. |
| `casama skills stats <skill id>` | 스킬이 얼마나 자주 쓰이고 얼마나 잘 작동하는지 |
| `casama skills update <skill id> [--yes]` | 스킬의 대기 중인 업데이트를 보여 줘요. `--yes`로 적용해요 |

### 플러그인: `plugins`

플러그인은 Git 저장소의 스킬과 도구를 봇에 넣어 줘요. [플러그인](/develop/plugins)을 참고하세요.

| 명령 | 하는 일 |
| --- | --- |
| `casama plugins list --bot <bot>` | 봇에 설치된 플러그인 |
| `casama plugins preview <git url> [--commit <sha>]` | 플러그인이 무엇을 설치하고 무엇에 접근할 수 있는지 |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | 플러그인을 설치해요. 먼저 미리 보기를 보여 주고, `--yes`로 설치해요. 값 없이 `--secret NAME`만 쓰면 값을 물어봐요. `--device`는 내 컴퓨터에서 실행해요. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | 업데이트로 무엇이 바뀌는지 보여 줘요. `--yes`로 적용해요 |
| `casama plugins settings <plugin id> key=value...` | 플러그인 설정을 바꿔요 |
| `casama plugins remove <plugin id> --yes` | 봇에서 플러그인을 제거해요 |

### 앱: `apps`

| 명령 | 하는 일 |
| --- | --- |
| `casama apps list [--connected]` | 연결할 수 있는 앱(Slack, GitHub 등)과 연결된 앱. `--connected`는 내 연결만 id와 함께 보여 줘요 |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | 앱을 연결해요. 브라우저에서 로그인 화면이 열리고, 명령은 최대 3분 동안 기다려요. 방법은 앱이 제공하는 가장 좋은 방식이 기본값이에요. `--api-key`가 없으면 물어봐요. |
| `casama apps test <connection id \| app id \| name>` | 연결이 작동하는지 확인하고 도구를 나열해요 |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | 도구의 위험도를 바꿔 봇이 먼저 묻게 해요. 여러 개는 `--risk`를 반복하세요 |
| `casama apps remove <connection> --yes` | 앱 연결을 해제해요 |

### 비밀 값: `secrets`

비밀 값은 봇이 쓸 수 있는 API 키와 비밀번호예요. CLI는 값을 절대 보여 주지 않아요.

| 명령 | 하는 일 |
| --- | --- |
| `casama secrets list` | 비밀 값 이름과 쓸 수 있는 곳 |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | 비밀 값을 저장해요. `--host`는 값을 보낼 수 있는 호스트이고, 여러 개는 반복해서 지정하세요. `--bot`은 특정 봇으로 제한하며(기본값: 모든 봇), 여러 개는 반복해서 지정하세요. `--kind totp`는 2단계 인증 시드를 저장해요. `--value`가 없으면 물어보고, 입력한 내용은 화면에 표시되지 않아요. |
| `casama secrets remove <id \| name> --yes` | 비밀 값을 삭제해요 |
| `casama secrets requests [--all]` | 봇이 나에게 요청한 비밀 값. `--all`은 답했거나 만료된 요청도 포함해요 |
| `casama secrets fulfill <request id> [--value <secret>]` | 봇이 요청한 비밀 값을 줘요. `--value`가 없으면 물어봐요. |
| `casama secrets decline <request id>` | 봇의 요청을 거절해요 |

### 지식: `knowledge`

지식 소스는 봇이 검색할 수 있는 웹사이트, 저장소, 파일이에요.

| 명령 | 하는 일 |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | 워크스페이스의 지식 소스 또는 특정 봇의 지식 소스 |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | 소스를 추가해요 |
| `casama knowledge sync <id>` | 지금 소스를 다시 읽어요 |
| `casama knowledge remove <id> --yes` | 소스와 거기서 읽은 내용을 삭제해요 |

`knowledge add` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `-b`, `--bot <bot>` | 소스를 봇 하나에만 줘요(기본값: 워크스페이스 전체) |
| `--url <url>` | 읽을 웹사이트 |
| `--max-pages <n>` | 웹사이트에서 읽을 페이지 수 |
| `--repo <url>` | GitHub 저장소 URL |
| `--sync-every-hours <n>` | 저장소를 다시 읽는 간격 |
| `-f`, `--file <file>` | 업로드할 파일. 여러 개는 반복해서 지정하세요 |
| `--integration <id>` | 읽어 올 연결의 id. `--documents`와 함께 써요 |
| `--documents <json>` | `{tool, args, title}`의 JSON 목록, 또는 `@file` |

### 채널: `channels`

채널은 봇에게 연락할 수 있는 곳이에요.

| 명령 | 하는 일 |
| --- | --- |
| `casama channels list --bot <bot>` | 봇의 채널 |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | 채널을 추가해요. `<kind>`는 `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear`, `jira` 중 하나예요. 각 옵션은 반복할 수 있고, 값 없이 `--secret key`만 쓰면 값을 물어봐요. Slack은 `channels slack`을 쓰세요. |
| `casama channels slack --bot <bot> [--no-browser]` | 봇을 Slack에 연결해요. Slack 설치 페이지가 열려요. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | 채널 이름을 바꾸거나, 허용된 발신자를 교체하거나, 채널을 켜고 꺼요 |
| `casama channels events <id>` | 채널에서 최근 주고받은 메시지 |
| `casama channels remove <id> --yes` | 채널을 삭제해요 |

### 프로젝트: `projects`

프로젝트에는 목표, 계획, 마일스톤이 있고, 리드 봇이 이를 차례로 진행해요.

| 명령 | 하는 일 |
| --- | --- |
| `casama projects list` | 워크스페이스의 프로젝트 |
| `casama projects show <project id>` | 프로젝트 하나와 그 계획, 마일스톤 |
| `casama projects create <name> --bot <bot> [options]` | 봇이 이끄는 프로젝트를 시작해요 |
| `casama projects edit <project id> [options]` | 프로젝트를 바꿔요. 넘긴 옵션만 바뀌어요. |
| `casama projects approve-plan <project id>` | 제안된 계획을 승인해 봇이 작업을 시작하게 해요 |
| `casama projects signoff <project id> <milestone id>` | 끝난 마일스톤을 확인하고 승인해요 |

`projects create`와 `projects edit` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `--title <title>` | `edit` 전용: 새 이름 |
| `--status <status>` | `edit` 전용: `active`, `paused`, `cancelled` 또는 `done` |
| `--goal <text>` | 프로젝트의 목적, 또는 `@file` |
| `--done <text>` | 완료로 볼 조건, 또는 `@file` |
| `--plan <markdown>` | `edit` 전용: 계획, 또는 `@file` |
| `--budget <usd>` | USD 기준 지출 한도 |
| `--deadline <date>` | 마감일. 예: `2026-12-31` |
| `--autonomous`, `--no-autonomous` | 봇이 묻지 않고 계속 일하게 해요 |

### 라이브러리: `library`

라이브러리에는 봇이 만든 파일과 페이지가 있어요.

| 명령 | 하는 일 |
| --- | --- |
| `casama library list [options]` | 봇이 만든 파일과 페이지 |
| `casama library show <id>` | 파일이나 페이지 하나의 세부 정보 |
| `casama library download <id> [--out <path>]` | 파일이나 페이지를 이 컴퓨터에 저장해요. `-O`는 `--out`의 줄임이에요. 파일 또는 폴더를 지정해요(기본값: 현재 폴더에 항목 이름으로). |
| `casama library duplicate <id>` | 사본을 만들어요 |
| `casama library rename <id> <new title>` | 새 제목을 붙여요 |
| `casama library delete <id> --yes` | 삭제해요. 30일 동안 복원할 수 있고, 그 후에는 사라져요. |
| `casama library restore <id>` | 최근 30일 안에 삭제한 항목을 되살려요(`list --deleted` 참고) |

`library list` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `--project <id>` | 이 프로젝트만 |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` 또는 `file` |
| `-s`, `--search <words>` | 제목 검색 |
| `--bot <bot>` | 이 봇이 만든 것만 |
| `--deleted` | 최근 30일 안에 삭제한 항목 보기 |
| `--limit <n>` | 개수, 1~100 |

### 결제: `billing`

| 명령 | 하는 일 |
| --- | --- |
| `casama billing show` | 플랜, 기간, 좌석, 크레딧 |
| `casama billing usage` | 이번 달 청구 대상 사용량과 최근 크레딧 내역 |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | 플랜 결제를 시작해요(기간 기본값은 `monthly`). 플랜을 바꾸면 요금이 청구될 수 있으므로, `--yes`가 없으면 어떤 일이 일어날지만 알려 줘요. `--no-browser`를 쓰지 않으면 결제 페이지가 열려요. |
| `casama billing portal [--no-browser]` | 결제 수단과 청구서를 관리하는 페이지를 열어요. `--no-browser`를 쓰면 링크만 출력해요. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### 파일로 다루는 루틴과 스킬: `files`

| 명령 | 하는 일 |
| --- | --- |
| `casama files export <folder>` | 워크스페이스의 루틴과 스킬을 폴더에 써요 |
| `casama files import <folder> [--dry-run]` | 폴더에서 루틴과 스킬을 만들고 업데이트해요. 오류가 난 파일이 하나라도 있으면 1로 종료해요. |

둘 다 워크스페이스 관리자용이에요. `import`는 이름이 `.`으로 시작하는 파일과 폴더를 건너뛰고(그래서 `.git`은 안전해요), 아무것도 삭제하지 않으며, 만든 항목은 `+`, 업데이트한 항목은 `~`, 오류는 `!`로 출력해요. 형식은 [파일로 다루는 루틴과 스킬](/develop/workspace-files)을 참고하세요.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### 사이트와 도메인: `sites`와 `domains`

| 명령 | 하는 일 |
| --- | --- |
| `casama sites list` | 워크스페이스에 게시된 사이트 |
| `casama sites publish <page id> [--name crumb] [--indexable]` | 페이지를 `<name>.<sites zone>` 주소로 웹에 올려요. 페이지는 공개 상태가 돼요 |
| `casama sites unpublish <page id>` | 웹에서 내려요. 페이지는 다시 비공개가 돼요 |
| `casama domains list` | 도메인과 상태 |
| `casama domains show <domain>` | 호스트, 상태, 추가할 DNS 레코드와 현재 DNS에 보이는 값 |
| `casama domains connect <name> [--page <page id>]` | 소유한 도메인을 연결하고(관리자) 추가할 레코드를 출력해요 |
| `casama domains check <domain>` | 지금 DNS와 인증서를 확인해요 |
| `casama domains disconnect <domain>` | 연결을 해제해요. 구매한 도메인은 등록 상태로 남아요 |

`<domain>`은 이름이나 id예요. 도메인 구매, 갱신, 이전은 앱에서 해요. [사이트와 도메인](/guide/sites-and-domains)을 참고하세요.

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### 자체 호스팅: `selfhost`

`selfhost`는 Docker Compose로 [자체 호스팅](/self-hosting/) 서버를 설치하고 실행해요. 소스 코드가 필요 없어요. `install`이 릴리스를 다운로드해요. 다른 명령은 설치 폴더에서 실행하거나 `--dir <path>`(또는 `CASAMA_SELFHOST_DIR`)로 그 폴더를 지정하세요. `--dir`은 `selfhost` 바로 뒤에 와요: `casama selfhost --dir /srv/casama status`. 원격 접속이 켜져 있으면 `up`, `down`, `status`, `logs`에 Casama Link 커넥터(서비스 이름 `connector`)도 포함돼요.

| 명령 | 하는 일 |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | 최신 릴리스를 다운로드하고, 설정과 비밀 값을 쓰고, 이미지를 받아 서버를 시작해요 |
| `casama selfhost update` | 백업하고, 최신 릴리스를 설치하고, 상태를 확인해요. 확인에 실패하면 이전 이미지로 되돌려요 |
| `casama selfhost license` | 서버의 라이선스를 보거나 라이선스를 적용해요. [라이선스](/self-hosting/licenses)를 참고하세요 |
| `casama selfhost license personal` | Casama 계정으로 무료 개인 라이선스를 받아요 |
| `casama selfhost cloud-models on [--workspace <name>]` | 서버의 봇을 Casama Cloud의 모델로 실행하고, 비용은 내 Casama 워크스페이스 중 하나가 내요. CLI가 그 서버에 관리자로 로그인되어 있어야 해요 |
| `casama selfhost cloud-models status` / `off` | 서버가 Casama Cloud의 모델을 쓰는지, 누가 비용을 내는지 보여 줘요. `off`는 각 봇을 이전에 쓰던 키로 되돌려요 |
| `casama selfhost up` | 스택을 시작해요 |
| `casama selfhost down` | 스택을 멈춰요. 데이터는 유지돼요 |
| `casama selfhost status` | 서비스와 상태 |
| `casama selfhost logs [service...] [-f]` | 마지막 로그 200줄(기본 서비스: `api`와 `worker`). `-f`는 계속 따라가요 |
| `casama selfhost backup [options]` | 데이터베이스, Vault 키, 컴퓨터 아카이브, 라이브러리 파일, `.env`를 시각이 붙은 폴더에 백업해요 |
| `casama selfhost restore <backup folder> [--identity <key file>]` | 백업을 복원해요. 현재 데이터가 바뀌어요. |
| `casama selfhost remote on [options]` | 내 컴퓨터의 서버에 Casama Link를 통해 휴대폰에서 접속할 수 있는 주소를 줘요. 도메인도, 열린 포트도 필요 없어요. 브라우저에서 코드를 승인하면 스택이 그 주소로 재시작돼요. |
| `casama selfhost remote off [-v]` | 다시 이 컴퓨터에서만 쓰게 돼요. 연결과 주소는 다음을 위해 유지돼요. |
| `casama selfhost remote status` | 주소, 외부에서 응답하는지 여부, 응답하지 않는다면 어디서 막히는지 |
| `casama selfhost remote link [options]` | 자체 도메인이 있는 서버를 Casama Cloud에 연결해, 서버의 알림이 App Store와 Google Play에서 받은 앱에 전달되게 해요. 주소는 만들지 않아요. |

`remote on`과 `remote link` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `--name <name>` | Casama Cloud에서 이 서버를 부를 이름(기본값: 이 기기의 이름) |
| `--relink` | 이 서버에 이미 키가 있어도 다시 연결해요 |
| `--no-browser` | 링크만 출력하고 브라우저를 열지 않아요 |
| `-v`, `--verbose` | 서버가 재시작하는 동안 설치 프로그램의 출력을 보여 줘요 |
| `--cloud <url>` | 직접 운영하는 클라우드의 Casama Cloud 주소(또는 `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | `remote on` 전용. 원격 접속이 켜져 있는 동안 내가 초대한 사람이 계정을 만들 수 있게 하거나, 가입을 막아요. 생략하면 새 주소에서는 막히고, 이미 켜져 있는 주소는 그대로예요. |

`remote on`을 쓰려면 스택이 실행 중이고 내 계정이 이미 서버에 있어야 해요. 원격 접속은 가입을 막는데, 그 전까지는 처음 가입한 계정이 서버의 소유자가 돼요. 먼저 앱이나 `casama signup`으로 계정을 만드세요. 자세한 내용은 [휴대폰에서 내 서버 쓰기](/self-hosting/remote-access)를 참고하세요.

`install` 옵션: `--domain`(HTTPS가 자동 설정되는 공개 도메인) 또는 `--local`(이 기기 전용, 일반 HTTP). [서버에 설치하기](/self-hosting/server)를 참고하세요.

`backup` 옵션:

| 옵션 | 의미 |
| --- | --- |
| `--out <folder>` | 백업을 저장할 곳(기본값 `casama-backups`) |
| `--encrypt` | 모든 파일을 [age](https://age-encryption.org)로 암호화해요 |
| `--recipient <key>` | 암호화에 쓸 age 공개 키(`age1...`) 또는 SSH 공개 키. 여러 개는 반복해서 지정하세요. `CASAMA_BACKUP_RECIPIENTS`(쉼표로 구분)에서도 읽어요. |
| `--keep <n>` | `--out`에 최신 백업 `n`개만 남겨요 |
| `--keep-days <n>` | `n`일보다 오래된 백업을 지워요. `--keep`과 함께 쓰면 두 조건을 모두 벗어난 백업만 지워요. |

암호화하려면 `age` 프로그램이 설치되어 있어야 해요. 암호화된 백업을 복원하려면 `--identity`(내 age identity 파일)가 필요해요. Vault 키가 없는 백업도 복원은 되지만, 새 기기에 원래 키가 없다면 저장된 비밀 값(모델 키, 앱 로그인)을 다시 입력해야 해요. 백업 일정과 업그레이드는 [운영](/self-hosting/operations)을 참고하세요.

### 프로젝트 시작하기: `init`

`init`은 Casama 위에서 개발하기 위한 프로젝트 뼈대를 만들어요. 여기에는 코딩 에이전트에게 형식의 규칙과 한도, 작업 검사 방법, 문서 위치를 알려 주는 `AGENTS.md`가 들어 있어요. 오프라인에서도 작동하고 로그인이 필요 없어요.

| 명령 | 만드는 것 |
| --- | --- |
| `casama init plugin [folder]` | [Agent Plugins 1.0](/develop/plugins) 플러그인: `plugin.json`, `server/`에 의존성 없는 Node MCP 서버가 있는 `mcp.json`, `skills/<name>/`의 스킬, `README.md`, 플러그인 검사를 실행하는 GitHub 워크플로 |
| `casama init pack [folder]` | [팩](/develop/packs): 위 플러그인에 봇, 주간 루틴, 질문 하나가 담긴 `com.casama/`를 더한 것 |
| `casama init skill [folder]` | [스킬](/guide/skills) 하나: 폴더 이름을 딴 `SKILL.md`가 있는 폴더 |
| `casama init bot [folder]` | 샘플 스킬과 루틴이 있는 [봇 템플릿](/develop/bot-templates) `<name>.casama-bot.json` |
| `casama init routine [folder]` | `casama files import`용 [루틴 파일](/develop/workspace-files#routine-files) `<name>.md` |

폴더 기본값은 현재 폴더이고, 이름 기본값은 폴더 이름을 소문자로 바꾸고 대시로 이은 것이에요(`My Plugin`은 `my-plugin`이 돼요). `--name <name>`(`-n`)으로 직접 정할 수도 있어요. 플러그인이나 스킬이라면 이미 올바른 이름이어야 하고, 봇이나 루틴이라면 표시 이름이 되며 파일 이름도 그에 따라 정해져요. `init`은 `--force`를 넘기지 않으면 파일을 덮어쓰지 않아요. 그런 경우에는 아무것도 쓰지 않고 1로 종료해요. 쓴 파일과 다음에 할 일을 출력해요.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

모든 `AGENTS.md`는 [llms.txt](https://docs.casama.ai/llms.txt), 관련 페이지의 `.md` 버전, Claude Code용 Casama 에이전트 키트(`/plugin marketplace add casama-ai/casama`, 그다음 `/plugin install casama-dev@casama`), 그리고 `https://api.casama.ai/mcp/docs`의 문서 MCP 서버를 안내해요.

### 갤러리에서 시작하기: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]`는 갤러리의 스타터 봇을 [봇 템플릿](/develop/bot-templates)(`<id>.casama-bot.json`과 `AGENTS.md`)으로 쓰고, 모든 설정 질문을 기본 답으로 채워요. `casama init --from-gallery plugin/<id> [folder]`는 검토를 마친 갤러리 플러그인의 폴더를 갤러리가 검토한 바로 그 커밋으로 GitHub에서 복사해요. 폴더 기본값은 항목의 id예요. 다른 `init` 명령처럼 `--force`를 넘기지 않으면 파일을 덮어쓰지 않아요. id는 `casama gallery search`로 찾으세요.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### 팩: `packs`

[팩](/develop/packs)은 봇, 스킬, 루틴, 앱, 테마를 한 번의 설치로 워크스페이스에 가져와요.

| 명령 | 하는 일 |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | 팩이 가져오는 것을 보여 줘요: 봇, 스킬, 루틴, 앱, 테마, 도구, 질문, 비밀 값, 접근할 수 있는 범위 |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | 팩을 설치해요. 링크는 미리 보기에 표시된 커밋을 설치하고, 이 컴퓨터의 폴더는 파일로 전송돼요. 그 워크스페이스에서 관리자가 팩을 승인해야 하면 202로 응답해요 |
| `casama packs list` | 설치된 팩 |
| `casama packs update <pack id> [--yes] [--take kind:id]` | 새 버전을 diff로 보여 줘요. `--yes`로 적용해요. 내가 수정한 부분은 `--take`로 지정하지 않는 한 그대로 유지돼요 |
| `casama packs remove <pack id> [--delete-bots]` | 팩을 제거해요. 따로 지정하지 않으면 팩의 봇과 내가 수정한 부분은 남아요 |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | 봇을 팩 폴더나 30일짜리 공유 링크로 만들어요. 키처럼 보이는 줄은 목록으로 보여 주고, `--share`는 `--ignore-findings` 없이는 그런 줄이 있으면 거부해요 |

모두 다른 워크스페이스 명령처럼 `--org`를 받아요.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### 갤러리: `gallery`

| 명령 | 하는 일 |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | [갤러리](https://gallery.casama.ai)에서 스킬, 앱, 루틴, 봇, 플러그인, 세트, 테마를 검색해요. `--type`(`-t`)은 여러 번 줄 수 있어요: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. 일치하는 항목마다 종류와 id, 설명, 페이지를 출력해요. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | 인터넷이 없는 서버를 위해 갤러리 사본을 다운로드해요. 모든 카탈로그 파일, `manifest.json`, `manifest.sig`, 각 항목의 파일이 포함돼요. |

`mirror`는 무엇이든 쓰기 전에 모든 카탈로그 파일을 `manifest.json`의 SHA-256과, 각 항목의 파일을 카탈로그 레코드의 해시와 대조해요. 공개 키(`--public-key` 또는 `CASAMA_GALLERY_PUBLIC_KEY`)가 있으면 카탈로그의 Ed25519 서명인 `manifest.sig`도 확인하고, 서명이 없거나 틀리면 거부해요. 키가 없으면 사본의 서명을 확인하지 않았다고 알려 줘요. `--json-only`는 항목 파일을 건너뛰어요. 폴더를 HTTP로 제공하고 서버의 `GALLERY_URL`을 그 주소로 설정하세요([설정](/self-hosting/configuration) 참고).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

두 명령 모두 로그인이 필요 없어요. `--gallery <url>`(또는 `CASAMA_GALLERY_URL`)로 두 명령과 `init --from-gallery`가 같은 구조의 다른 카탈로그를 가리키게 할 수 있어요.

## JSON으로 스크립팅하기

`--json`을 쓰면 명령이 결과를 stdout에 JSON으로 출력해요. 보통 API의 응답 본문 그대로예요.

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat`과 `runs watch`는 한 줄에 실행 이벤트 봉투 하나씩(JSON Lines) 출력하며, [HTTP API의 이벤트](/develop/api#the-event-envelope)와 형태가 같아요.

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- 오류는 stderr에 `{"error": "<code>", "message": "..."}` 형태로 나가요. 코드는 API의 problem 코드가 있으면 그것을 쓰고(`forbidden`, `run_finished` 등), 없으면 CLI 자체 코드 중 하나예요: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error`, 그리고 `http_<status>`(예: `http_502`. 서버가 problem 본문이 아닌 오류로 응답했다는 뜻으로, 프록시나 잘못된 주소 때문인 경우가 많아요). 최근 명령에는 `file_not_found`(없는 `@file`이나 파일 인수), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails`(`org invite-batch`가 주소를 찾지 못함), `bad_bot_file`(`bot import`), `connect_failed`, `connect_timeout`, `connect_expired`(`apps connect`)가 추가됐어요. `selfhost`는 `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running`, `no_account`를 추가하고, `selfhost remote`는 Casama Cloud의 코드(`plan_limit`, `suspended`, `link_expired`, `unreachable` 등)를 그대로 전달해요. `init`은 `file_exists`를 추가해요. `gallery`와 `init --from-gallery`는 `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source`, `plugin_too_big`을 추가해요.
- 입력 요청(비밀번호, 2단계 인증 코드)은 환경 변수를 먼저 읽으므로 스크립트가 입력을 기다리며 멈추지 않아요: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### 환경 변수

| 변수 | 용도 |
| --- | --- |
| `CASAMA_API_URL` | `--api`가 없을 때 쓰는 API 주소 |
| `CASAMA_CONFIG_DIR` | `~/.config/casama` 대신 쓸 설정 폴더 |
| `CASAMA_EMAIL` | `login`과 `signup`의 `--email` |
| `CASAMA_PASSWORD` | `login`과 `signup`의 비밀번호 |
| `CASAMA_2FA_CODE` | `login`의 2단계 로그인 코드 |
| `CASAMA_MODEL_KEY` | `credential add`의 키 |
| `CASAMA_APP_KEY` | `--api-key`가 없을 때 `apps connect --method api_key`에 쓰는 API 키 |
| `CASAMA_SECRET_VALUE` | `--value`가 없을 때 `secrets add`와 `secrets fulfill`에 쓰는 값 |
| `CASAMA_SELFHOST_DIR` | `selfhost`의 설치 폴더 |
| `CASAMA_BACKUP_RECIPIENTS` | `selfhost backup --encrypt`의 age 수신자 |
| `CASAMA_CLOUD_URL` | `--cloud`가 없을 때 `selfhost remote`에 쓰는 Casama Cloud 주소 |
| `CASAMA_GALLERY_URL` | `--gallery`가 없을 때 `gallery`와 `init --from-gallery`에 쓰는 갤러리 주소 |
| `CASAMA_GALLERY_PUBLIC_KEY` | `--public-key`가 없을 때 `gallery mirror`가 `manifest.sig`를 확인하는 공개 키 |

## 종료 코드

| 코드 | 의미 |
| --- | --- |
| 0 | 성공 |
| 1 | 오류(stderr에 출력), 실패한 실행(`chat`, `runs watch`), 작동하지 않는 키(`credential test`), 또는 오류가 있는 파일(`files import`) |
| 64 | 잘못된 사용법: 인수가 빠졌거나 알 수 없는 옵션 |
| 130 | 실행 중에 Ctrl+C를 두 번 누름 |

대부분의 `selfhost` 명령은 실행한 프로그램(`docker`)의 코드로 종료해요.

## 관련 문서

- [HTTP API](/develop/api): CLI가 호출하는 API
- [Dart SDK](/develop/sdk): CLI의 기반 라이브러리
- [파일로 다루는 루틴과 스킬](/develop/workspace-files)
- [자체 호스팅](/self-hosting/)
- [컴퓨터](/guide/computers)
