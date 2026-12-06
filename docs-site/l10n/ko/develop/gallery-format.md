# 갤러리 카탈로그 형식

[갤러리](https://gallery.casama.ai)는 누구나 [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery)에 풀 리퀘스트를 보내 항목을 추가할 수 있는 폴더 모음이에요. 검사기가 이 폴더들을 Casama 서버, 앱, 웹 갤러리가 읽는 몇 개의 JSON 파일로 바꿔요. 이 페이지에서는 폴더 구조, 모든 `item.json` 필드, 스킬 테스트, 스타터 세트, 검사기가 쓰는 파일을 설명해요. 같은 구조의 폴더라면 모두 올바른 카탈로그이므로, 직접 카탈로그를 운영할 수도 있어요.

## 폴더

각 항목은 id(영문 소문자, 숫자, 대시)로 이름 붙인 폴더예요.

| 종류 | 폴더 | `item.json` 옆의 파일 | 라이선스 |
| --- | --- | --- | --- |
| 테마 | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| 색 구성표 | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| 배경화면 | `wallpapers/<id>/` | `wallpaper.json`과 이미지 | CC0-1.0, CC-BY-4.0 |
| 스킬 | `skills/<id>/` | `SKILL.md`, 스킬이 쓰는 파일, 선택 사항인 `tests.json` | MIT, Apache-2.0 |
| 앱 | `apps/<id>/` | `app.json`, 선택 사항인 `logo.svg` | CC0-1.0 |
| 스타터 봇 | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0, CC-BY-4.0 중 하나 |
| 루틴 아이디어 | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0, CC-BY-4.0 중 하나 |
| 플러그인 | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| 스타터 세트 | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

종류별 문서(`theme.json`, `app.json`, `bot.json` 등)는 카탈로그의 [README](https://github.com/stackwares/casama-gallery#readme)에 설명되어 있어요.

### 커버 그림

스킬, 스타터 봇, 루틴 아이디어, 플러그인, 스타터 세트는 `item.json` 옆에 선택 사항인 그림 커버 `cover.webp`를 둘 수 있어요. 실제 WebP 이미지여야 하고, 정사각형에 한 변이 256~1024px, 크기는 최대 80KB예요. 커버는 표시용일 뿐이라 항목의 `files`, `sha256`, `size`에 포함되지 않아요. 그래서 커버를 추가하거나 바꿔도 항목의 해시가 바뀌거나 업데이트로 표시되지 않아요. 커버가 있으면 색인 레코드에 `cover`가 들어가고(예: 카탈로그 루트 기준 `"sets/founder-kit/cover.webp"`), 서버는 카탈로그 자체 주소의 절대 URL을 앱에 넘겨요. 앱은 이 커버를 갤러리 카드와 선택 화면에 보여 줘요.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| 필드 | 형태 | 규칙 |
| --- | --- | --- |
| `name` | string | 1~60자. |
| `author` | `{ name, url?, handle? }` | `name`은 최대 80자, `url`은 https. `handle`(`[a-z0-9-]`, 최대 39자)은 작성자의 항목을 작성자 페이지 하나로 묶어요. 없으면 이름의 슬러그로 묶어요. |
| `license` | string | 위에 나온 해당 종류의 라이선스 중 하나. |
| `tags` | string[] | 최대 8개, 각각 `[a-z0-9-]` 최대 24자. |
| `category`, `icon` | string | 스킬의 카탈로그 카테고리(스킬은 필수)와 Lucide 아이콘 이름. |
| `featured` | boolean | 추천 항목으로 표시돼요. |
| `pick` | string | 최대 140자: 추천하는 이유. `featured: true`일 때만 써요. |
| `retired` | boolean | 목록에서 숨겨져요. 이미 추가한 사람은 계속 쓸 수 있어요. |
| `replaced_by` | `{ type, id }` | 지원이 끝난 항목 대신 쓸 항목. 실제로 있어야 해요. |
| `version` | integer | 1부터 시작해요. 사람들이 업데이트해야 할 정도로 항목이 바뀌면 올리세요. |
| `added` | `YYYY-MM-DD` | **필수.** 갤러리에 추가된 날짜. |
| `updated` | `YYYY-MM-DD` | 선택 사항. 기본값은 가장 최근 변경 기록 날짜이고, 없으면 `added`예요. |
| `changelog` | `[{ version, date, note, breaking? }]` | 최신순으로, 버전이 내려가는 순서이며 맨 위 버전은 `version`과 같아야 해요. `version`이 1보다 크면 필수예요. `note`는 최대 160자. `breaking: true`면 앱이 업데이트 전에 물어봐요. |
| `examples` | string[] | 사람들이 써 볼 수 있는 최대 160자의 프롬프트 1~3개. 스킬, 앱, 봇용이에요. |
| `access` | object | 항목이 다룰 수 있는 범위. 스킬, 앱, 루틴, 봇, 플러그인용이에요. 아래를 참고하세요. |
| `needs` | `{ apps?, skills? }` | 루틴이나 봇에 먼저 필요한 것. 아래를 참고하세요. |
| `inputs` | question[] | 루틴이나 봇을 추가할 때 묻는 질문, 최대 6개. 아래를 참고하세요. |
| `remix_of` | `{ type, id }` | 바탕이 된 갤러리 항목. 실제로 있어야 해요. |
| `min_app`, `min_server` | `x.y.z` | 이 항목을 쓸 수 있는 최소 앱 또는 서버 버전. 이전 앱은 항목을 숨기고, 이전 서버는 항목을 빼요. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | 이 날짜 사이에 시즌 행에 표시돼요. 연말을 넘어갈 수 있어요(`12-01`부터 `01-06`까지). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads`와 `writes`: 항목을 추가하는 사람을 위해 쓴, 각각 최대 40자인 쉬운 표현 최대 8개("files you share", "creates and edits Word files").
- `runs_code`와 `computer`: 코드를 실행하는지, 봇의 컴퓨터가 필요한지. 스크립트(`.py`, `.sh`, `.js` 같은 파일)를 가져오는 스킬은 항상 둘 다 참이 되며, `false`라고 하면 오류예요.
- `credits`: `none`, `low`, `medium` 또는 `high`. 실행 한 번의 대략적인 비용이에요.

업데이트로 `access`가 넓어지면(새로운 읽기나 쓰기, 또는 없던 코드 실행) 앱이 차이를 보여 주고 업데이트 전에 물어봐요.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps`는 갤러리 앱 id 또는 기본 제공 앱 id(`gmail`, `google_calendar`, `slack`, `github` 등)예요. `skills`는 갤러리 스킬 id예요. 항목을 설치하면 스킬도 함께 설치되고, 앱마다 연결하는 과정을 안내해요.

### inputs

루틴이나 봇을 추가할 때 묻는 질문이에요. 각 답이 루틴의 `instructions_md`나 봇의 `persona`, `starters`에 있는 `{{key}}`를 채워요.

| 필드 | 규칙 |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, 고유해야 해요. |
| `label` | 1~60자. |
| `type` | `text`, `choice`, `time`(`HH:MM`, 24시간제) 또는 `timezone`(`Europe/Berlin`, `UTC`). |
| `options` | `choice` 전용: 최대 60자인 선택지 2~8개. |
| `default` | 필수, 1~120자, 유형에 맞아야 해요. 양식이 이 값으로 시작하고, 입력 기능이 생기기 전의 서버는 이 값을 써요. |
| `help` | 선택 사항, 최대 120자. |

이름이 `time`인 `time` 입력은 루틴의 일정도 정할 수 있어요.

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

모든 자리표시자에는 입력이 있어야 하고, 모든 입력은 사용되어야 해요. 답에는 `{`나 `}`를 쓸 수 없어요.

## 스킬 테스트

스킬 폴더에는 1~5개의 케이스가 담긴 `tests.json`을 둘 수 있어요.

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt`는 최대 500자, 쉬운 말로 쓴 평가 기준인 `expect`는 최대 300자예요. 이 파일은 다른 파일처럼 스킬의 일부예요. Casama 저장소에서 `node scripts/gallery-skill-tests.mts`는 스킬을 불러온 상태로 각 프롬프트를 실행하고, 모델이 답을 `expect`와 대조하게 해요(`OPENROUTER_API_KEY`가 필요하고, `GALLERY_TEST_MODEL`과 `GALLERY_JUDGE_MODEL`로 모델을 골라요). 결과는 `tested.json`에 써요.

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

현재 버전에서 통과한 스킬은 레코드에 `tested: { version, date }`가 붙고, 앱은 이를 **검토 완료**로 보여 줘요.

## 스타터 세트

`sets/<id>/set.json`은 사람들이 자주 함께 추가하는 항목을 묶어요.

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description`은 최대 200자, `icon`은 Lucide 이름이고, `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin` 유형의 항목 2~12개가 들어가요. 각 항목은 갤러리에 있고 지원이 끝나지 않은 것이어야 해요. 세트의 `tags`(`item.json`에 있음)는 온보딩에서 매칭 단어로도 쓰여요. 누군가 하고 싶다고 말한 내용과 태그 단어가 겹치는 세트가 추천돼요. 세트에는 태그를 3개 이상 달아 주세요.

## 목록

`lists/<id>.json`에는 Casama가 기본 제공 사본 대신 읽는 콘텐츠가 들어 있어요(D-372). 항목이 아니라서 폴더나 `item.json`이 없고, `name`, `version`, `updated` 날짜와 목록의 필드만 있어요. 읽을 수 없는 목록이나 빠진 필드는 기본 제공 사본을 쓰고, 갤러리 텍스트는 앱에서 영어로만 표시돼요.

| 파일 | 내용 |
| --- | --- |
| `search-words.json` | `words`: 갤러리 검색이 추가로 일치시키는 단어. `{ "email": ["mail", "inbox"] }`처럼 키당 최대 12개. 앱, 봇의 `gallery.search`, MCP 서버가 읽어요. |
| `welcome.json` | `focus`: 고정 id(`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`)별 환영 채팅 선택지. 각각 `label`, `intro`, `first_task`(`label`, `placeholder`, `prefix`), 최대 4개의 `starters`(봇 id), 4개의 `apps`가 있어요. |
| `starters.json` | 빈 화면 스타터: `library`(`id`, `label`, `prompt`, Lucide `icon`, `hue` 최대 9개), `tasks`와 `support`(`id`, `text` 최대 6개). |
| `app-curation.json` | 기본 제공 앱 전용 표시 필드: `apps`(`id`, 선택 사항인 `name`, `description`, `color`, `featured`), `order`, `starter_apps`(빈 채팅용 id 최대 8개). 로그인, 권한 범위, 서버 주소는 코드에 남아요. |

검사기는 이를 `lists.json`에 `{ type: "list", id, name, version, updated, document }` 레코드로 써요. 서버는 메인 갤러리의 `lists.json`만 읽고, 추가한 카탈로그에서는 절대 읽지 않아요.

Casama에 기본 제공되는 스타터 봇 26개도 각자의 id로 `bots/`에 있으며, 갤러리 사본이 기본 제공 사본보다 우선해요.

## 팩

팩은 다른 플러그인처럼 등록돼요. 검토를 마친 커밋에 고정된 `plugins/<id>/plugin.json` 항목이에요. 그 커밋의 폴더에 `com.casama/pack.json`이 있으면 서버는 이를 **팩** 선반에 내용과 함께 보여 줘요(내용은 폴더에서 계산되고 커밋별로 캐시돼요). 스타터 세트도 같은 선반에 나타나요. 디렉터리 팩을 설치하면 플러그인 항목의 사용량과 보상에 반영돼요. 형식은 [팩](/develop/packs)을 참고하세요.

## 검사기가 쓰는 파일

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| 파일 | 내용 |
| --- | --- |
| `index.json` | 테마, 색 구성표, 배경화면, 스킬. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | 나머지 종류, 종류마다 파일 하나. |
| `lists.json` | [목록](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | 먼저 말 걸기와 설정용 프롬프트: `{ schema: 1, items: [{ id, version, text }] }`([프롬프트](#prompts) 참고). |
| `prompts/versions.json` | 각 프롬프트의 버전과 텍스트의 sha256. 텍스트가 바뀌면 다음 버전이 붙어요. |
| `manifest.json` | 위 모든 파일에 대한 `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }`. `created`는 카탈로그에서 가장 최근의 `updated` 날짜예요. |
| `manifest.sig` | CI에서 `node sign.mjs`가 쓰며, 절대 커밋하지 않아요. |

`index.json`에는 원래 있던 네 가지 유형만 들어가요. 다른 종류가 생기기 전의 앱과 서버가 읽을 수 없기 때문이에요. 새로운 종류는 모두 자기 파일을 가져요. 모든 목록 파일은 `{ "schema": 1, "items": [...] }` 형태이고, 각 레코드는 다음과 같아요.

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

필드는 항목에 있을 때만 나타나요: `category`, `icon`, `description`, `requires`(스타일이 앱에 요구하는 것), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season`, `tested`. `document`는 카드나 설치에 필요한 내용을 추가 요청 없이 담고 있어요. 입력이 있는 루틴이나 봇은 기본값이 채워져 있고, `template`에는 자리표시자가 그대로 있는 필드가 남아 있어요. `sha256`은 폴더의 모든 파일(정렬된 경로, 길이, 바이트)을 대상으로 하며, 설치할 때 확인해요.

## 코딩 에이전트

`coding-agents.json`은 봇이 쓸 수 있는 [코딩 에이전트](/guide/coding-agents) 목록이에요. Casama가 작성하며, 외부 풀 리퀘스트는 거부되고, 검사기는 검증만 하고 절대 다시 쓰지 않아요. 서버는 메인 갤러리에서, 서명된 매니페스트가 이 파일을 포함할 때만 읽고, 그렇지 않으면 기본 제공 목록을 써요. 서버가 읽을 수 없는 항목이나 `min_server`가 서버보다 새로운 항목은 건너뛰고, 같은 id의 기본 제공 항목을 유지해요.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command`에는 `where`의 장소(`my_computer`, `bot_computer`)마다 템플릿이 하나씩 있어요. 자리표시자는 `{task}`, `{folder}`, `{result_file}`뿐이며 온전한 단어로 써야 하고, 서버가 값을 따옴표로 감싸요. 템플릿의 모든 명령은 `bin`으로 시작해요. 따옴표, `;`, `&&`, `||`, `|`, `2>&1` 같은 리디렉션은 쓸 수 있지만 `$`, 백틱, 다른 자리표시자는 쓸 수 없어요.
- `result`: `json_result`, `marker`(`{result_file}` 포함), `json_field:<name>`, `stream_json` 또는 `tail`.
- 선택 사항: `browser`(`claude` 또는 `codex`, 브라우저 도구의 플래그), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Claude Code, Codex, Cursor, Pi, T3 Code 외의 에이전트는 컴퓨터마다 한 번 허용해야 해요.

## 프롬프트

`prompts/<id>.md`에는 봇이 먼저 말 걸기와 설정 인터뷰에서 따르는 텍스트가 있어요(D-374). 서버는 15분마다 메인 카탈로그에서 `prompts.json`을 읽고(추가 소스에서는 절대 읽지 않아요), 없거나 검사에 실패한 프롬프트는 기본 제공 사본을 써요. 그래서 검토를 마친 풀 리퀘스트 하나로 배포 없이 모든 봇의 행동을 바꿀 수 있어요.

| Id | 용도 |
| --- | --- |
| `checkin.brief` | 아침 브리핑. |
| `checkin.scan` | 먼저 말 걸기 확인. |
| `checkin.setup_scan` | 설정 후 첫 확인에 추가돼요. |
| `checkin.reason.connection`, `checkin.reason.event` | 앱 연결이나 앱 변경으로 시작된 확인에 추가돼요. |
| `setup.guide` | 설정 인터뷰. |

코드가 확인하는 부분은 이 파일에 없고, 있을 수도 없어요. 브리핑의 첫 줄("Write my morning brief for today."), 스캔의 첫 줄("Check-in scan."), "Quiet day"와 `NOTHING_NEW` 답장, 설정 요약의 "You're all set."이 그래요. 서버가 이 부분을 텍스트 앞뒤에 붙이고, 검사기는 이를 포함한 파일을 거부해요. 텍스트는 20~8000자예요.

`node check.mjs`는 바뀐 프롬프트에 다음 버전을 붙여요. `--check`는 `prompts.json`이나 `versions.json`이 최신이 아니면 실패해요. 프롬프트를 바꾸는 풀 리퀘스트는 실제 모델로 프롬프트 평가를 실행해요(`packages/evals/src/prompts.ts`, `.github/workflows/evals.yml`의 `prompts` 작업). 조용한 날의 브리핑은 여전히 "Quiet day"로 시작하고, 빈 확인은 여전히 `NOTHING_NEW`로 답하며, 설정 인터뷰는 여전히 카드로 시작하는지 확인해요. 매일 밤에도 실행돼요. 직접 실행하려면:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## 서명

Casama 서버는 `manifest.json`의 정확한 바이트에 대한 base64 Ed25519 서명인 `manifest.sig`를 카탈로그의 공개 키로 확인한 다음, 읽는 JSON 파일마다 매니페스트의 해시와 대조해요. 직접 운영하는 카탈로그에 서명하려면:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY`는 PKCS8 PEM 또는 base64로 된 32바이트 원시 시드이고, 공개 키는 base64로 된 32바이트 원시 값이에요. 개인 키는 저장소가 아니라 CI의 시크릿에 보관하세요.

## 관련 문서

- [봇 템플릿 형식](/develop/bot-templates)
- [플러그인](/develop/plugins)
- [AI 에이전트로 개발하기](/develop/agents): `casama-gallery` 스킬이 항목 추가를 도와줘요
