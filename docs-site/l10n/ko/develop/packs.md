# 팩

팩은 봇의 스킬과 도구 이상을 가져오는 [플러그인](./plugins.md)이에요. 봇 전체, 루틴, 연결할 앱, 워크스페이스 스킬, 테마를 한 번의 설치로 설정해요. 그래도 GitHub에 있는 Agent Plugins 1.0 폴더 하나예요. 추가 부분은 이 형식을 읽는 다른 앱이 무시하는 `com.casama/` 폴더에 있으므로, 팩은 다른 곳에서도 일반 플러그인으로 계속 작동해요.

사람들은 갤러리의 **팩** 선반에서 팩을 찾거나, **갤러리 > 링크로 팩 추가**에 GitHub 링크를 붙여 넣어요. 설치하기 전에 모든 봇, 스킬, 루틴, 앱, 테마를 보고, 원하지 않는 것은 체크를 해제하고, 팩의 질문에 답하고, 팩이 접근할 수 있는 범위를 확인할 수 있어요. Casama는 미리 본 바로 그 커밋을 설치해요.

예제 [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack)에서 시작하거나 뼈대를 만드세요.

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## 폴더

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| 필드 | 하는 일 |
|---|---|
| `format`, `version` | 항상 `"casama.pack"`과 `1`. 더 새로운 버전은 이전 서버가 잘못 읽지 않고 거부해요 |
| `title` | 사람들에게 보이는 이름, 최대 64자. 없으면 플러그인의 `name`을 읽기 쉽게 바꿔 써요(`stand-up-kit` → "Stand up kit"). 업데이트할 때는 플러그인의 `name`이 계속 팩의 식별자예요 |
| `icon` | 선반에 쓸 Lucide 아이콘 이름 |
| `summary` | 한 줄, 최대 160자 |
| `inputs` | 설치할 때 묻는 질문 최대 6개, 갤러리 형식(`text`, `number`, `time`, `choice`...)이에요. 페르소나, 스타터, 루틴 지침과 일정의 `{{key}}`가 답으로 채워져요. `time` 답은 `{{key.hour}}`와 `{{key.minute}}`도 제공해요 |
| `needs.apps` | 팩과 가장 잘 맞는 기본 제공 앱 또는 갤러리 앱. 설치 후 연결하라는 안내가 나와요 |
| `includes` | 함께 설치되는 갤러리 항목 최대 12개(`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), 또는 `url`과 `commit`으로 지정한 다른 플러그인 |
| `workspace_skills` | 봇이 아니라 워크스페이스 전체에 들어가는 `skills/`의 스킬. 어떤 봇도 지정하지 않은 스킬도 워크스페이스로 가요 |
| `examples` | 선반에 표시되는, 물어볼 만한 것 최대 3개 |

일치하는 질문이 없는 자리표시자가 있으면 팩이 거부되고, 아무 데서도 쓰지 않는 질문은 경고가 돼요. 카드 파일(`com.casama/cards/`)은 설치할 때 채워지지 않아요. 카드의 `{{result…}}` 바인딩은 도구가 실행될 때마다 그 결과로 채워져요([도구용 카드](./plugins.md#cards-for-your-tools)).

### 봇

`com.casama/bots/<id>.json`은 갤러리의 봇 형식에 봇이 팩에서 받는 것을 더한 형식이에요.

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills`는 `skills/` 아래 폴더를, `routines`는 `com.casama/routines/` 아래 파일을, `tools`는 `mcp.json`의 서버를 가리켜요. 도구를 지정한 봇이 플러그인의 서버를 받고, 아무 봇도 지정하지 않으면 팩의 모든 봇이 서버를 받아요.
- `autonomy`는 `ask_always` 또는 `ask_risky`예요. 팩의 봇은 절대 완전 자율로 시작하지 않아요. `autonomous`는 경고와 함께 `ask_risky`로 낮춰져요.
- `rules`는 봇이 할 수 있는 일을 좁히기만 해요. `ask`(먼저 물어보기) 또는 `hand_off`(사람이 직접 하기)이고, `tool`, `group` 또는 `category`(`send`, `pay`, `delete`, `publish`, `share`, `sign_in`)로 일치시켜요. 허용하는 규칙은 건너뛰어요. 최대 20개.
- `knowledge`는 봇이 읽는 소스 최대 5개예요. `website`(`https` 주소, `max_pages`는 최대 200, 기본값 20) 또는 `github`(`github.com` 저장소)예요. 매일 동기화되며 비용이 조금 들어서, 미리 보기에서 페이지 수를 보여 줘요.

### 루틴

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

루틴은 그 루틴을 나열한 봇에서 실행되고, 없으면 사람이 고른 봇, 그것도 없으면 팩의 첫 번째 봇에서 실행돼요. Casama가 검토하지 않은 팩의 루틴은 꺼진 상태로 시작해요.

### 앱과 테마

`com.casama/apps/<id>/app.json`은 갤러리의 앱 형식에 `name`을 더한 형식이에요. 팩의 앱은 워크스페이스의 앱 목록에 `<pack>.<id>`로 추가돼요. 다른 호스트와 통신하는 기본 제공 앱이나 갤러리 앱의 이름은 쓸 수 없어요.

테마는 갤러리의 테마, 색 구성표, 배경화면 파일에 `name`을 더한 것이에요. 설치 후 기기에서 선택지로 제공될 뿐, 스스로 누군가의 화면 모양을 바꾸지는 않아요.

## 접근할 수 있는 범위

미리 보기와 `plugin-check`는 작성자의 말이 아니라 파일을 보고 다음을 계산해요.

- 코드를 실행하는지, 몇 개의 봇 컴퓨터에서 실행하는지
- 서버, 앱, 지식이 통신하는 모든 호스트
- 요청하는 비밀 값과 설정
- 기본 답을 기준으로 루틴이 일주일에 실행하는 예약 실행 횟수
- 봇이 읽는 지식 소스와 페이지 수

접근 범위가 넓어지는 업데이트(새 호스트, 비밀 값, 서버)는 설치 전에 다시 물어봐요.

## 설치, 업데이트, 제거

- **설치**하면 일반 봇, 스킬, 루틴, 연결이 만들어져요. 봇에는 직접 만든 봇과 같은 한도와 모델 정책이 적용돼요. 워크스페이스 스킬에는 관리자가 필요하고, 그 외의 사람에게는 메모와 함께 건너뛰어요. 워크스페이스의 갤러리 규칙(**설정 > 갤러리**)이 적용돼요. 디렉터리 팩은 플러그인 항목(`plugin/<id>`)으로, 링크는 저장소(`repo/<owner>:<repo>`)로, 파일이나 공유 링크는 이름(`pack/<name>`)으로 판단해요. 관리자의 승인이 필요하면 요청 전체가 관리자를 기다려요.
- **업데이트**하면 모든 봇, 스킬, 루틴, 앱, 테마, 서버의 diff를 보여 줘요. 내가 수정한 부분은 팩의 버전을 고르지 않는 한 그대로 유지되고, 새 버전에서 빠진 것은 내게 남아요.
- **제거**하면 팩의 도구와 내가 바꾸지 않은 항목이 사라져요. 봇은 지워 달라고 하지 않는 한 남고, 내가 수정한 것도 남아요.

## 팩으로 공유하기

누구나 봇을 팩으로 만들 수 있어요. 앱의 **팩으로 공유**, `casama packs export`, 또는 `POST /v1/orgs/{id}/packs/export`를 쓰세요. 봇의 페르소나, 스킬(파일 포함), 예약된 루틴, 쓰는 앱(이름만, 로그인 정보는 절대 아님), 플러그인(링크와 커밋), 그리고 원하면 이 기기의 테마가 담겨요. 기억, 채팅, 파일, 비밀 값은 절대 들어가지 않아요. 공유하기 전에 모든 파일에서 키처럼 보이는 것과 워크스페이스의 비밀 값을 검사해요.

공유 링크(`POST /v1/orgs/{id}/packs/share`)는 로그인한 누구에게나 30일 동안 유효하며, 일찍 끝내거나 신고할 수 있어요.

## 검사하기

```sh
npx @casama/plugin-check my-kit --strict
```

팩의 봇, 스킬, 루틴, 앱, 스타일, 규칙, 질문, 접근 범위를 출력하고, Casama가 거부할 내용이 있으면 실패해요. `casama init`이 만드는 GitHub 워크플로는 푸시할 때마다 같은 검사를 실행해요.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | 팩이 가져오는 것: `url`(과 `commit`), `gallery_id`, `share_token` 또는 `files`를 주세요 |
| `POST /v1/packs` | 설치: 같은 소스에 `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`을 더해요. 201은 설치됨, 202는 관리자 대기 중 |
| `GET /v1/packs?org_id=` | 설치된 팩과 각 항목, 내가 수정했는지 여부 |
| `GET`/`POST /v1/packs/{id}/update` | 새 버전의 diff. `commit`, `take_theirs`, `confirm_reach`로 적용해요 |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | 제거 |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | 팩으로 공유 |
| `GET`/`DELETE /v1/pack-shares/{token}` | 공유 링크 미리 보기, 링크 끝내기 |
| `GET /v1/gallery/packs` | 팩 선반 |

그 밖에: [CLI](./cli.md)의 `casama packs preview|install|list|update|remove|export`, [TypeScript 클라이언트](./typescript.md)의 `client.packs`, [Dart SDK](./sdk.md)의 `client.packs`, MCP의 `list_packs`, `preview_pack`, `install_pack`.

## 제한

봇 5개, 스킬 30개, 루틴 20개, 앱 12개, 테마 12개, includes 12개, 질문 6개, 규칙 20개, 봇당 지식 소스 5개. 플러그인 한도(파일 400개, 10MB)는 폴더 전체에 적용돼요.
