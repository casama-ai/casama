# 플러그인

플러그인은 한 번의 설치로 봇에게 새 스킬과 도구를 줘요. Casama는 개방형 [Agent Plugins 1.0](https://agent-plugins.org) 형식을 읽으므로, 플러그인은 `plugin.json`이 있고 선택적으로 `mcp.json`(도구 서버)과 `skills/` 폴더가 있는 GitHub 폴더예요. 이 형식을 읽는 다른 앱용으로 만든 플러그인도 Casama에서 작동해요.

사람들은 봇 설정의 **플러그인**에 GitHub 링크를 붙여 넣어 플러그인을 설치해요. 무언가 실행되기 전에 플러그인이 추가하는 것을 확인할 수 있고, Casama는 검토한 바로 그 커밋을 설치해요.

플러그인은 봇 전체, 루틴, 앱, 테마를 워크스페이스에 가져올 수도 있어요. 이것이 [팩](./packs.md)이며, 같은 폴더에 `com.casama/` 폴더를 추가한 것이에요.

가장 빠른 시작 방법은 예제 [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin)이에요. 스탠드업 스킬과 시크릿 하나를 쓰는 작은 메모 서버가 들어 있어요.

## 플러그인의 구성

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema`는 위의 1.0.0 주소여야 해요. 다른 버전은 거부돼요.
- `name`: 영문 소문자, 숫자, 점, 대시로 최대 64자이며, 문자나 숫자로 시작하고 끝나야 하고, `--`나 `..`를 쓸 수 없어요. 버전 사이에 바꿀 수 없어요. 이름이 바뀐 업데이트는 거부돼요.
- `version`, `description`, `homepage`, `repository`, `license`는 문자열이고, `keywords`는 문자열 목록이며, `author`에는 `name`, `email`, `url`만 있어요.
- 다른 최상위 필드는 경고와 함께 무시돼요. 앱별 설정은 `extensions` 아래에 두세요.

### 스킬

`skills/` 바로 아래 폴더 중 `SKILL.md`가 있는 폴더가 각각 스킬이며, 개방형 [Agent Skills](https://agentskills.io) 구조를 따라요.

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: 영문 소문자, 숫자, `-`, `_`로 최대 63자. 폴더 이름을 쓰세요.
- `description`은 필수이고, Casama는 처음 300자를 보관해요. 봇이 스킬을 고를 때 이 설명을 보므로, 언제 써야 하는지 적으세요.
- 스킬의 다른 파일은 실행 권한 비트를 유지한 채 봇의 컴퓨터(`~/skills/<name>/`)로 함께 가요. 파일은 최대 60개, 각각 1MB, 합계 5MB까지이고, 이름은 문자, 숫자, `.`, `_`, `-`, `/`로 이루어져야 해요.
- 문제가 있는 스킬은 경고와 함께 건너뛰고, 플러그인의 나머지는 그대로 설치돼요.

### MCP 서버(mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

서버는 두 종류예요.

| 종류 | 실행 위치 | 필드 |
| --- | --- | --- |
| `stdio` | 봇의 컴퓨터 안에서, Casama가 시작해요 | `command`, `args`, `env`, `cwd` |
| `streamable-http` 또는 `sse` | 내 서버, Casama가 호출해요 | `url`, `headers` |

`stdio` 서버 규칙:

- `command`는 프로그램 하나(`node`, `python3`)이거나 `./`로 시작하는 플러그인 안의 경로(`./bin/server`)예요. 셸 명령줄이나 공백은 쓸 수 없어요.
- `${PLUGIN_ROOT}`(플러그인 파일이 있는 곳)와 `${PLUGIN_DATA}`(업데이트해도 유지되는 폴더)는 `args`, `env` 값, `cwd`에서만 채워져요. 서버는 이 값을 `PLUGIN_ROOT`와 `PLUGIN_DATA` 환경 변수로도 받으며, `env`에서 이 둘을 직접 설정할 수는 없어요.
- `cwd`는 플러그인 폴더나 데이터 폴더 안이어야 해요. 없으면 서버는 `PLUGIN_ROOT`에서 시작해요.

원격 서버 규칙:

- `url`은 https를 써야 하고(일반 http는 `localhost`, `127.x`, `::1`에만 허용), 사용자 이름, 비밀번호, `#fragment`가 없어야 해요.
- 헤더 이름은 올바르고 중복되지 않아야 해요.

다른 필드가 있거나 규칙을 어긴 서버는 경고와 함께 건너뛰어요. 문제가 있는 `mcp.json`(JSON이 아니거나, 다른 `$schema`이거나, `mcpServers`가 없거나, 다른 최상위 필드가 있음)은 플러그인의 서버만 끄고, 스킬은 그대로 설치돼요.

## 비밀 값

이 형식에는 비밀 값을 선언하는 방법이 없고, `env`나 `headers`에 비밀 값을 넣는 것도 금지해요. Casama는 자체 확장 아래에 이 기능을 추가해요.

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: 영문 대문자, 숫자, `_`로 이루어지고 문자로 시작하며 최대 64자.
- `server`: `mcp.json`에 있는 서버의 키.
- `stdio` 서버라면 `env`에 값이 들어갈 환경 변수 이름을 적어요. 원격 서버라면 `header`에 헤더 이름을 적고, `format`(선택 사항, `{{value}}`를 포함해야 해요)으로 형태를 정해요.
- `description`은 설치하는 사람에게 보여요(처음 300자). 값을 어디서 구할 수 있는지 적으세요.
- 올바른 `name`, 알려진 `server`, 또는 서버에 필요한 `env`나 `header`가 없는 비밀 값은 경고와 함께 무시돼요.

설치하는 사람은 설치 전에 모든 비밀 값을 입력하라는 요청을 받아요. 값은 Casama의 금고에 저장되며, 플러그인 설정에 저장되거나 모델에 보이는 일은 절대 없고, 업데이트 후에도 유지돼요.

## 설정

폴더 이름이나 지역처럼 비밀이 아닌 값은 설정이에요. 비밀 값 옆에 선언하고, 기본값으로 채워지며, 나중에 플러그인 페이지(또는 `PATCH /v1/plugins/{id}/settings`)에서 수정할 수 있고, 금고가 아니라 연결의 설정에 저장돼요.

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

규칙은 비밀 값과 같아요. `stdio` 서버는 `env`, 원격 서버는 `header`(와 선택 사항인 `format`)를 써요. 설정은 최대 20개이고, 비밀 값과 같은 이름을 쓸 수 없으며, 값은 최대 500자의 한 줄이에요. 설정은 업데이트 후에도 유지돼요.

## 봇의 컴퓨터

`stdio` 서버는 Casama 서버가 아니라 봇의 샌드박스 Linux 컴퓨터 안에서 실행돼요. 이 환경에 맞게 작성하세요.

- **Ubuntu 24.04**에 **Node.js 24**, **Python 3**(`pip`과 `venv` 포함), bash, git, curl, jq, ripgrep, 그리고 Chromium과 Playwright가 있어요. 그 밖의 것은 플러그인 안에 넣어 배포하세요.
- 권한 없는 사용자(`casama`)로 실행돼요. 계속 유지되고 쓸 수 있는 곳은 홈 폴더와 `/tmp`뿐이에요. 플러그인 파일은 `~/.casama/plugins/<name>/`에, 데이터는 `~/.casama/plugin-data/<name>/`에 있어요.
- **아무것도 대신 설치해 주지 않아요.** Casama는 플러그인 파일을 복사할 뿐, `npm install`이나 `pip install`을 실행하지 않아요. 서버를 파일 하나로 번들링하거나(Node라면 `esbuild --bundle --platform=node`) 필요한 것을 커밋하세요. `npx`도 작동하지만 처음 시작할 때 패키지를 다운로드하며, 서버는 **30초** 안에 `initialize`에 응답해야 해요.
- **네트워크**는 사설 주소와 클라우드 메타데이터 주소를 차단하는 이그레스 프록시를 거쳐요. 플러그인의 로컬 서버는 설계상 사설 네트워크에 접근할 수 없어요.
- 컴퓨터는 기본적으로 5분 동안 유휴 상태면 절전하고(15, 30, 60분으로 바꿀 수 있어요), 유휴 서버는 10분 후 멈춰요. 다음 호출 때 Casama가 다시 시작해요. 상태는 메모리가 아니라 `PLUGIN_DATA`에 보관하세요.
- 로그는 stderr에 쓰세요. stdout은 MCP 채널이에요(한 줄에 JSON-RPC 메시지 하나).
- 실행 파일은 git에서 실행 가능으로 표시하거나(`git update-index --chmod=+x bin/server`), `node`나 `python3`로 시작하세요.

## 개인 컴퓨터에서

플러그인을 설치하는 사람이 **로컬 도구 (MCP)**를 켠 Casama 데스크톱 앱을 페어링해 두었고 그 컴퓨터가 온라인이면, 플러그인의 `stdio` 서버를 봇의 컴퓨터 대신 그 컴퓨터에서 실행하도록 고를 수 있어요(`POST /v1/plugins` 또는 `POST /v1/packs`의 `device_id`). 원격 서버는 영향을 받지 않아요. 이 경우:

- Casama는 패키지를 그 컴퓨터의 `~/.casama/plugins/<name>/`에 복사하고, 데이터는 `~/.casama/plugin-data/<name>/`에 둬요. `${PLUGIN_ROOT}`, `${PLUGIN_DATA}`, `./` 경로는 그곳을 기준으로 해요. 이 폴더들은 사용자가 봇과 공유한 폴더 밖에 있으므로 봇이 코드를 수정할 수 없어요.
- 비밀 값과 설정은 봇의 컴퓨터에서와 똑같이 환경을 채워요. 명령은 사용자의 macOS, Windows 또는 Linux에서 거기 설치된 것으로 실행되므로, 서버에 무엇이 필요한지 알려 주세요.
- 그 사람을 대신하는 실행만 이 도구를 쓸 수 있어요. 다른 사람의 채팅에서는 도구가 제공되지 않고, 봇이 그 이유를 알려 줘요. 컴퓨터가 오프라인이면 호출 결과가 그렇다고 알려 줘요.
- 그 사람만 플러그인을 업데이트하거나 설정을 바꿀 수 있어요. 봇을 관리하는 사람은 누구나 플러그인을 제거할 수 있고, 제거하면 컴퓨터에서도 사라져요.
- 플러그인 페이지에는 "(컴퓨터 이름)에서 실행"이라고 표시돼요.

## 도구와 승인

Casama는 설치할 때(`stdio` 도구를 나열하려고 봇의 컴퓨터를 시작해요)와 업데이트할 때마다 각 서버의 도구를 나열해요. 각 도구의 위험도는 MCP 주석에서 정해져요.

| 주석 | 위험도 |
| --- | --- |
| `readOnlyHint: true` | 낮음 |
| `destructiveHint: true` | 높음 |
| 둘 다 없음 | 보통 |

봇의 자율성 설정이 어떤 위험도에 먼저 승인이 필요한지 정하고([자율성과 승인](/guide/autonomy) 참고), 다른 연결과 마찬가지로 어떤 도구든 위험도를 바꿀 수 있어요. 주석은 정직하게 다세요. 묻지 않고 실행되는 읽기 전용 도구가 있으면 플러그인을 쓰기 편해져요.

## 도구용 카드

도구의 결과는 보통 봇을 거쳐 텍스트로 사용자에게 전달돼요. 플러그인은 대신 카드로 보여 줄 수 있어요. 도구마다 파일 하나, `com.casama/cards/<tool>.json`에 앱이 이미 그리는 카탈로그의 카드를 지정해요. 새 위젯, HTML, 웹 뷰는 없어요. 카드는 앱 고유의 모양으로 네이티브하게 그려져요.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`**은 필수이고 값은 `1`이에요. 더 새로운 형식은 건너뛰므로, 이전 버전의 Casama는 텍스트를 보여 줘요.
- **`card`**는 카탈로그의 컴포넌트 하나이고, 파일의 나머지는 그 필드예요. `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, 라이브 카드(`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` 등. 플러그인이 채우는 카드는 그 플러그인을 출처로 표시하며 Casama가 새로 고치지 않아요), 조합 카드(`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` 등), 또는 기본 컴포넌트(`Text`, `Image`, `Video`, …)가 있어요. 필드는 봇의 `ui.show` 도구가 받는 것과 같아요([`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts)에 나열되어 있고, 봇은 `ui.catalog` 도구로 이 레퍼런스를 읽어요). 기본 컴포넌트 여러 개로 레이아웃을 만들려면 대신 `"components": [ … ]`를 주세요(평평한 목록이며, 하나는 `"id": "root"`여야 해요).
- **바인딩.** `{{result.path}}`는 도구의 결과를 읽어요. MCP `structuredContent`가 있으면 그것을, 없으면 텍스트를 JSON으로 파싱한 값을 읽어요. 경로는 `result.a.b`나 `result.items[0].name` 형태예요. 바인딩 하나만으로 된 문자열은 값의 유형(숫자, 목록, `true`)을 유지하므로, `"labels": "{{result.days}}"`로 차트에 라벨을 줄 수 있어요. 값이 없는 바인딩은 선택 필드를 비우고, 다른 텍스트 안에서는 빈 문자열이 돼요.
- **목록.** 카드의 목록(`rows`, `items`, `events`, `messages`, `markers`, …)에서 `"each": "result.items"`가 있는 행은 항목마다 한 번씩 반복되며, `{{item.x}}`와 `{{index}}`(0부터)를 쓸 수 있어요. `"max"`로 개수를 제한해요(기본값 20, 최대 60).
- **`when`**(선택 사항)은 경로예요. 그 경로에 값이 있을 때만(없음, 빈 값, `false`, 빈 목록이 아닐 때) 카드가 표시되고, 그렇지 않으면 결과는 텍스트로 남아요.
- **버튼**은 카드에 원래 있는 버튼이고, 봇 카드의 모든 버튼처럼 사용자의 답을 메시지로 보내요. 카드는 절대 도구를 호출하지 않으므로 승인과 규칙은 그대로 적용돼요.

도구가 실행되면 Casama는 카드를 채우고, 봇의 `ui.show`를 확인하는 방식으로 채워진 카드를 확인한 다음, 답장 아래에 보여 줘요. 봇은 이전처럼 일반 결과를 받고, 카드로 표시되었다는 한 줄도 함께 받으므로 같은 내용을 반복하지 않아요. 카드가 채워지지 않거나 확인을 통과하지 못하면(필수 필드 누락, ISO 8601이 아닌 시각, 너무 많은 행) 결과는 텍스트로 남고 이유는 서버 로그에 기록돼요. 카드의 컴포넌트가 생기기 전의 앱은 카드를 건너뛰므로, 봇이 텍스트로도 한 줄 말하게 하세요.

검사기는 컴포넌트가 카탈로그에 없는 카드, 채울 수 없는 바인딩(`{{env.HOME}}`, 닫히지 않은 `{{`, `each` 행 밖의 `{{item.x}}`), 종류가 잘못된 필드를 거부해요. 거부된 카드는 경고와 함께 건너뛰므로(플러그인은 그대로 설치돼요) `plugin-check --strict`는 실패해요. plugin-check는 어떤 도구에 카드가 있는지도 나열해요. 카드가 텍스트 문구에 의존하지 않도록 도구에서 `structuredContent`를 돌려주세요. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit)은 풀 리퀘스트 하나를 Details 카드로, 여러 개를 Results로 보여 줘요.

## 플러그인 검사하기

`casama-plugin-check`는 Casama가 설치할 때 실행하는 것과 같은 검사를 실행하고, 설치는 되지만 봇의 컴퓨터에서 실패할 만한 것(없는 파일, 이미지에 없는 프로그램, 실행 권한이 없는 스크립트, 커밋하지 않은 파일)에 대한 팁도 알려 줘요.

GitHub에서는 플러그인의 워크플로에 추가하세요.

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Casama가 플러그인을 거부할 상황이면 실패하고, (기본값 `strict: true`에서는) 무언가를 건너뛰거나 무시할 상황에서도 실패해요. 로컬에서는(Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

코딩 에이전트는 [Casama MCP 서버](/guide/mcp#docs-tools-for-building-on-casama)의 `check_plugin` 도구로 같은 검사를 실행할 수 있어요.

결과를 JSON으로 받으려면 `--json`을, GitHub Action의 기본 동작처럼 Casama가 무언가를 건너뛰거나 무시할 때도 실패하게 하려면 `--strict`를 추가하세요.

## 게시하고 설치하기

1. 플러그인을 **공개** GitHub 저장소에 푸시하세요. 저장소 전체일 수도 있고, 그 안의 폴더 하나일 수도 있어요.
2. 링크를 공유하세요: `https://github.com/you/my-plugin`, 또는 폴더나 브랜치라면 `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. Casama에서 봇 설정 → **플러그인** → **플러그인 추가**를 열고 링크를 붙여 넣으세요. Casama가 스킬, 각 서버의 명령이나 주소, 통신하는 호스트, 필요한 비밀 값, 경고를 보여 준 다음 그 커밋을 그대로 설치해요.

**플러그인 디렉터리:** 봇의 **플러그인 추가** 시트에는 [공개 갤러리](https://gallery.casama.ai/#plugin)의 **검토된 플러그인**도 나와요. 내 플러그인을 등록하려면 저장소 폴더와 검토할 정확한 커밋을 지정한 `plugins/<id>/plugin.json`으로 [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery)에 풀 리퀘스트를 여세요. 디렉터리에서 추가하는 사람은 그 커밋을 받아요. 새 버전은 `commit`을 바꾸는 또 다른 풀 리퀘스트예요.

봇이 채팅에서 플러그인을 제안할 수도 있어요. 카드를 누르면 같은 설치 시트가 열리므로, 사용자는 여전히 플러그인이 추가하는 것을 확인하고 비밀 값을 입력해요.

**업데이트:** 새 커밋을 푸시하세요. 사람들은 플러그인 페이지에서 **업데이트 확인**을 눌러, 업데이트하기 전에 무엇이 바뀌었는지(추가, 변경, 삭제된 스킬과 서버, 새 호스트, 새 비밀 값) 확인해요. 릴리스에 태그를 달고 `version`을 최신으로 유지하면 변경 사항을 읽기 쉬워요.

**설치 제거**는 플러그인의 스킬, 파일, 서버, 비밀 값을 삭제해요.

### API로 설치하기

앱의 단계는 [HTTP API](/develop/api)에 대응되며, 스크립트로 플러그인을 테스트할 때 편해요. 먼저 미리 보세요. 미리 보기가 설치할 커밋을 알려 줘요.

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

응답에는 `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts`, `warnings`가 있어요. 시크릿마다 값을 넣어 그 커밋을 봇에 설치하세요.

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| 엔드포인트 | 하는 일 |
| --- | --- |
| `GET /v1/plugin-directory` | 갤러리의 검토된 플러그인과 각각 고정된 커밋 |
| `POST /v1/plugins/preview` | GitHub URL의 플러그인이 최신 커밋 또는 넘긴 `commit`에서 무엇을 추가할지 |
| `POST /v1/plugins` | 커밋에 고정해 봇에 설치해요 |
| `GET /v1/plugins?bot_id=...` | 봇의 플러그인과 각 서버의 상태, 도구 |
| `GET /v1/plugins/{id}/update` | 최신 커밋과 바뀔 내용 |
| `POST /v1/plugins/{id}/update` | 특정 커밋으로 업데이트해요(`commit`, 새 비밀 값이 있으면 `secrets`도) |
| `DELETE /v1/plugins/{id}` | 설치 제거 |

## 제한

- 플러그인당 파일 최대 400개, 10MB. 심볼릭 링크는 제외돼요.
- 카드 최대 100개, 각각 64KB, 카드 하나에 컴포넌트 60개.
- 공개 GitHub 저장소, 또는 워크스페이스에 `api.github.com`용으로 허용된 `GITHUB_TOKEN` 비밀 값이 있으면 비공개 저장소.
- 플러그인은 워크스페이스 전체가 아니라 봇별로 설치돼요([팩](./packs.md)은 여러 봇을 한 번에 설정할 수 있어요).
- `stdio` 서버는 봇의 컴퓨터에서 실행되거나, 데스크톱 앱을 통해 설치한 사람의 컴퓨터에서 실행돼요([개인 컴퓨터에서](#on-a-person-s-own-computer) 참고). 한 컴퓨터에서 같은 플러그인을 쓰는 두 봇은 폴더를 공유하므로, 마지막으로 설치하거나 업데이트한 버전이 그 폴더에 있어요.

## 관련 문서

- [팩](./packs.md): 봇, 루틴, 앱, 테마를 가져오는 플러그인
- [스킬](/guide/skills)
- [호스팅 MCP](/guide/mcp)
- [컴퓨터](/guide/computers): `stdio` 서버가 실행되는 환경
- [자율성과 승인](/guide/autonomy)
- [연결](/guide/connections)
