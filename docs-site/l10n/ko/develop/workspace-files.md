# 파일로 다루는 루틴과 스킬

워크스페이스의 모든 루틴과 스킬은 Markdown 파일로 다룰 수 있어요. 폴더로 내보내고, 아무 에디터로나 수정하고, 풀 리퀘스트에서 변경 사항을 검토하고, 다시 가져오세요. 또는 GitHub 저장소를 연결해 Casama가 양쪽을 동기화하게 하세요.

내보내기, 가져오기, Git 동기화는 워크스페이스 소유자와 관리자만 할 수 있어요. 파일이 워크스페이스의 모든 봇을 다루기 때문이에요.

## 폴더 구조

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

봇 폴더는 봇 이름(소문자, 대시 연결)을 따서 지어요. `workspace/`는 워크스페이스 전체가 공유하는 스킬용으로 예약돼 있어요.

### casama.json

폴더와 봇을 연결하는 색인이에요.

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

가져올 때 폴더는 `casama.json`의 `id`로 봇과 연결돼요. 거기서 일치하는 것이 없으면(또는 `casama.json`이 아예 없으면) Casama는 폴더 이름을 봇 이름과 대조해요. `casama.json`이 id를 유지하는 한, 앱에서 봇 이름을 바꿔도 연결이 끊어지지 않아요.

### 루틴 파일

`<bot>/routines/<name>.md`: `---` 줄 사이의 프런트 매터, 그다음 지침.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| 필드 | 필수 | 의미 |
| --- | --- | --- |
| `id` | 아니요 | 루틴의 id. 내보낼 때 Casama가 써요. 새 루틴이라면 비워 두세요. |
| `name` | 예 | 최대 120자 |
| `schedule` | `schedule` 트리거일 때 | 5필드 cron 표현식. 다른 트리거는 `null` |
| `run_at` | `once` 트리거일 때 | 일회성 루틴이 실행되는 시각. 예: `2027-01-15T09:00:00.000Z`. [일회성 루틴](#one-time-routines)을 참고하세요. |
| `timezone` | 아니요 | IANA 시간대. 예: `America/Chicago`. 기본값은 `UTC`예요. |
| `trigger` | 아니요 | `schedule`(기본값), `once`, `webhook`, `github`, `calendar_event`, `message` 또는 `device` |
| `calendar`, `message`, `device` | 해당 트리거일 때 | 트리거의 설정. [이벤트 트리거](#event-triggers)를 참고하세요. |
| `enabled` | 아니요 | `true`(기본값) 또는 `false` |
| `notify` | 아니요 | 실행될 때 알림을 받을지 여부: `true`(기본값) 또는 `false` |
| `ends_at` | 아니요 | 루틴이 스스로 꺼지는 시각. 끝나지 않으면 `null`. `once`에는 쓸 수 없어요. |
| `max_runs` | 아니요 | 스스로 꺼지기 전까지 남은 실행 횟수(1~10,000). 제한이 없으면 `null`. `once`에는 쓸 수 없어요. |

프런트 매터 뒤의 본문이 지침이에요. 필수이고 최대 20,000자예요.

#### 일회성 루틴

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

내보내기는 대기 중인 실행을 `run_at`으로 쓰고, 루틴이 실행된 뒤에는 `null`로 써요. 가져올 때 `run_at`이 있으면 실행 시각이 바뀌고, `run_at`이 없거나 `null`이면 루틴의 대기 중인 실행이 유지되므로 지침을 수정해도 실행이 취소되지 않아요. 일회성 루틴을 켜려면 미래의 `run_at`이 필요해요. 앱에서처럼 `trigger`를 `schedule`과 `once` 사이에서 바꾸면 루틴이 반복 실행과 한 번 실행 사이에서 전환돼요.

#### 이벤트 트리거

캘린더, 메시지, 기기 루틴은 트리거 이름을 딴 키 아래에 설정을 보관해요. `calendar_event`는 `calendar`, 그리고 `message`, `device`예요. 내보내기는 이를 JSON 한 줄(YAML이기도 해요)로 쓰며, 필드는 API의 [`calendar`, `message`, `device` 필드](/develop/api)와 같아요.

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

직접 쓸 때는 들여쓴 맵도 쓸 수 있어요.

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

가져오기는 API와 똑같이 이를 확인해요. 메시지 루틴은 필터가 하나 이상 있어야 하고, 도착과 출발에는 `place`가, 알림 루틴에는 `app`이, 파일 루틴에는 `folder`가 필요하며, 캘린더 루틴의 `integration_id`는 이 워크스페이스에 연결된 캘린더여야 해요(그래서 다른 워크스페이스의 캘린더 루틴은 먼저 id를 바꿔야 해요). Git 동기화로는 기기 루틴을 만들 수 없어요. 기기 루틴은 한 사람의 휴대폰이나 컴퓨터를 따르기 때문이에요. 기기 루틴은 앱이나 CLI에서 가져오세요.

#### 루틴이 끝날 때

`ends_at`과 `max_runs`는 앱의 **종료 시점**, `PATCH /v1/routines/{id}`와 똑같이 작동해요.

- 내보내기는 `once`를 제외한 모든 루틴에 둘 다 쓰고, 끝이 없으면 `null`로 써요.
- 가져올 때 `null`이면 종료 조건이 지워지고, 키가 없으면 그대로 유지돼요(종료 기능이 생기기 전의 파일에는 이 키가 없어요).
- 바뀐 `max_runs`는 가져온 시점부터 세므로, `max_runs: 3`은 앞으로 세 번 더 실행한다는 뜻이에요. 바뀌지 않았다면 계속 이어서 세요.
- `ends_at`이 지났거나 `max_runs`만큼 실행한 루틴은 켤 수 없어요(`enabled: true`). 해당 파일은 `errors`에 보고되고, 파일에서 종료 시각을 옮기거나 실행 횟수를 늘리거나 종료 조건을 지울 때까지 루틴은 꺼진 상태로 남아요. 일시 정지된 루틴은 지난 `ends_at`을 유지할 수 있으므로, 끝난 루틴을 내보낸 파일은 그대로 다시 가져올 수 있어요.

::: warning 웹훅과 GitHub 트리거
웹훅이나 GitHub 루틴에는 앱에서만 보여 주는 비밀 값이 필요하므로, 파일로는 이런 루틴을 만들거나 다른 루틴을 이런 트리거로 바꿀 수 없어요. 앱이나 API로 만드세요([웹훅](/develop/webhooks) 참고). 그다음에는 다른 루틴처럼 파일로 이름, 지침, 기타 필드를 업데이트할 수 있어요.
:::

::: tip 트리거 바꾸기
파일로 루틴을 `schedule`과 `once` 사이에서 전환할 수 있어요. 캘린더, 메시지, 기기, 웹훅, GitHub 루틴은 트리거 종류가 유지돼요(설정은 바꿀 수 있어요). 종류를 바꾸려면 새 루틴을 만드세요.
:::

### 스킬 파일

봇 하나의 스킬은 `<bot>/skills/<name>/SKILL.md`에, 워크스페이스의 모든 봇이 가진 스킬은 `workspace/skills/<name>/SKILL.md`에 있어요. 일반 [Agent Skills](https://agentskills.io) `SKILL.md`에 Casama의 `id`와 `enabled`를 더한 형식이에요.

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| 필드 | 필수 | 의미 |
| --- | --- | --- |
| `name` | 예 | 영문 소문자, 숫자, `-`, `_`로 최대 63자. 폴더 이름과 같아야 해요. |
| `description` | 예 | 스킬을 쓸 때. Casama는 처음 300자를 보관해요. |
| `id` | 아니요 | 내보낼 때 기록돼요 |
| `enabled` | 아니요 | `true`(기본값) 또는 `false` |

본문은 스킬의 지침이에요(최대 50,000자). 스킬 폴더의 다른 모든 파일도 함께 가므로, 봇이 자기 컴퓨터에서 찾을 수 있어요. 이렇게 가져온 파일은 실행 가능으로 표시되지 않으니, 스크립트는 인터프리터로 시작하세요(`bash scripts/check.sh`, `python3 tool.py`). [스킬](/guide/skills)을 참고하세요.

### 제외되는 것

내보내기는 [플러그인](/develop/plugins)이 설치한 스킬(대신 플러그인을 수정하세요)과 Casama가 대신 관리하는 먼저 말 걸기 루틴을 건너뛰어요. 보관된 봇은 내보내지 않아요.

루틴 파일에는 루틴의 실행 횟수(`max_runs`를 향해 몇 번 실행했는지), 웹훅의 비밀 값, GitHub 루틴의 이벤트 목록이 담기지 않아요. 이 값들은 그대로 유지돼요.

## 내보내기

**앱 내:** 워크스페이스 설정 → **루틴 및 스킬 파일로 관리** → **파일로 내보내기**를 누르면 ZIP이 저장돼요.

**CLI로:**

```sh
casama files export ./casama-files --org acme
```

**API로:** `POST /v1/orgs/{id}/files/export`는 같은 파일을 ZIP 하나와 base64로 인코딩한 개별 파일, 두 가지 형태로 모두 돌려줘요.

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## 가져오기

**앱 내:** 워크스페이스 설정 → **루틴 및 스킬 파일로 관리** → **파일 가져오기**에서 ZIP을 고르고, 미리 보기(새 항목, 변경된 항목, 그대로인 항목)를 검토한 다음 **적용**을 누르세요.

**CLI로:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

CLI는 `.git`처럼 이름이 `.`으로 시작하는 파일과 폴더를 건너뛰어요.

**API로:** `POST /v1/orgs/{id}/files/import`는 ZIP 또는 파일 목록을 받아요.

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| 필드 | 의미 |
| --- | --- |
| `zip_base64` | base64로 인코딩한 폴더 ZIP. 모든 파일이 `casama.json`이 든 최상위 폴더 하나에 들어 있는 ZIP도 돼요. |
| `files` | ZIP 대신: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true`면 아무것도 바꾸지 않고 무엇이 바뀔지만 보여 줘요 |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### 가져오기가 판단하는 방법

- **일치시키기.** 루틴은 `id`로, 없으면 봇과 이름으로 일치시켜요. 스킬은 봇과 이름으로 일치시켜요.
- **변경.** 바뀐 파일은 해당 루틴이나 스킬을 업데이트하고, 새 파일은 새로 만들어요. 일정이나 시간대를 바꾸면 다음 실행 시각이 바뀌어요.
- **아무것도 삭제하지 않아요.** 파일을 지우고 가져와도 루틴이나 스킬은 그대로 남아요. 삭제는 앱에서 하세요. (Git 동기화는 달라요. 아래를 참고하세요.)
- **잘못된 파일은 건너뛰어요.** 모든 파일을 확인해요: 프런트 매터, cron, 시간대, 이름, 트리거 설정, 종료 조건(위 참고), 그리고 스킬 폴더가 이름과 일치하는지. 문제는 `errors`에 나열되고, 다른 파일은 그대로 적용돼요. 오류가 있으면 CLI는 코드 1로 종료해요.
- **플러그인 스킬은 그대로 유지돼요.** 플러그인에서 온 스킬에 대한 파일은 오류로 보고돼요.

## Git 동기화

Git 동기화는 워크스페이스의 루틴과 스킬을 GitHub 저장소와 양방향으로 맞춰요. 앱에서 루틴을 수정하면 Casama가 변경 사항을 커밋하고, 저장소에 변경 사항을 푸시하면 Casama가 적용해요.

### 설정하기

1. **GitHub 토큰을 추가하세요.** 워크스페이스 비밀 값에 `GITHUB_TOKEN`이라는 비밀 값을 추가하고, 호스트 `api.github.com`을 허용하세요. 토큰은 저장소에 푸시하고 풀 리퀘스트를 열 수 있어야 해요.
2. **저장소를 연결하세요.** 워크스페이스 설정 → **루틴 및 스킬 파일로 관리** → **Git 동기화**에서 저장소(`owner/name`), 브랜치(기본값 `main`), 그리고 원하면 저장소 안의 폴더를 입력하세요. 또는 API를 쓰세요.

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **웹훅을 추가하세요.** 처음 설정하면 이번 한 번만 표시되는 `webhook_url`과 `webhook_secret`이 돌아와요. 저장소의 **Settings → Webhooks**에서 그 페이로드 URL과 비밀 값, 콘텐츠 유형 `application/json`으로 push 이벤트용 웹훅을 추가하세요. [Git 동기화 웹훅](/develop/webhooks#git-sync-webhook)을 참고하세요.

웹훅은 선택 사항이지만, 있으면 저장소의 변경 사항이 10분이 아니라 1분 안에 반영돼요.

### 동기화 방식

동기화할 때마다 모든 파일의 세 가지 버전을 비교해요. 지난번에 동기화한 버전, 지금 Casama에 있는 버전, 지금 브랜치에 있는 버전이에요.

| 변경된 곳 | 결과 |
| --- | --- |
| Casama에서만 | Casama가 변경 사항을 브랜치에 커밋해요 |
| 저장소에서만 | Casama가 파일을 확인하고 적용해요. 잘못된 파일은 보고되고, 고쳐지면 다시 시도해요. |
| 양쪽 모두 | Casama는 자기 버전을 유지하고, 그 버전으로 `casama/sync-...` 브랜치에 풀 리퀘스트를 열어요. 병합하면 양쪽이 같아져요. |

- **시점.** Casama의 변경 사항은 약 1분 안에 동기화돼요. Casama는 10분마다 저장소도 확인하고, 푸시 웹훅이 있으면 다음 1분 안에 확인해요. 앱의 **지금 동기화**(또는 `POST /v1/orgs/{id}/git-sync/run`)도 같은 일을 해요.
- **가져오기와 같은 규칙.** Git 동기화는 위의 검사를 거쳐 저장소의 파일을 적용하므로, 푸시로도 종료 시각이 지났거나 실행 횟수를 다 쓴 루틴을 켤 수 없어요.
- **삭제.** 가져오기와 달리 Git 동기화는 저장소에서 파일을 지우면 루틴이나 스킬을 삭제해요(`id`가 있는 파일만).
- **옮기기.** 저장소, 브랜치, 폴더를 바꾸면 처음 동기화하는 것처럼 다시 시작해요.

`GET /v1/orgs/{id}/git-sync`는 상태를 보여 줘요: `last_synced_at`, `last_commit`, `last_error`(잘못된 파일과 기타 문제), 그리고 풀 리퀘스트가 기다리고 있으면 `open_pr_url`. `has_token`은 `GITHUB_TOKEN` 비밀 값이 설정되어 있는지 알려 줘요. `DELETE /v1/orgs/{id}/git-sync`는 동기화를 멈추고 저장소는 그대로 둬요.

## 제한

| 항목 | 제한 |
| --- | --- |
| 루틴 이름 | 120자 |
| 루틴 지침 | 20,000자 |
| 스킬 이름 | 63자 |
| 스킬 설명 | 300자까지 보관 |
| 스킬 본문 | 50,000자까지 보관 |
| API 가져오기의 `files` 목록에 든 파일 | 5,000 |
| 사용 가능한 사람 | 워크스페이스 소유자와 관리자 |

## 관련 문서

- [루틴](/guide/routines)
- [스킬](/guide/skills)
- [웹훅](/develop/webhooks)
- [봇 템플릿 형식](/develop/bot-templates): 봇 하나를 공유할 수 있는 파일로
- [CLI](/develop/cli#routines-and-skills-as-files-files)
