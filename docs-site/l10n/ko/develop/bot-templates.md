# 봇 템플릿 형식

봇 템플릿은 다른 사람이 가져올 수 있는 봇을 설명하는 JSON 파일 하나예요. 봇의 지침, 스킬, 루틴, 함께 쓰는 서비스가 담겨요. 키, 비밀 값, 채팅은 절대 담기지 않으므로 공개적으로 공유해도 안전해요. 파일 확장자는 `.casama-bot.json`이고, 형식 이름은 `casama.bot`, 버전 1이에요.

## 템플릿을 얻는 방법

- **앱에서 내보내기.** 봇 설정의 **템플릿으로 공유**에서 파일을 저장하거나 공유 링크를 복사해요. 봇의 기억을 포함할지 고를 수 있어요.
- **API로 내보내기.** `GET /v1/bots/{id}/export`는 내가 볼 수 있는 모든 봇의 템플릿을 돌려줘요. 기억을 포함하려면 `?memories=true`를 추가하세요. 이 옵션은 봇을 관리하는 사람에게만 적용돼요.
- **직접 작성하기.** 일반 JSON이에요. 아래 전체 예제로 시작하면 좋아요.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## 전체 예제

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## 필드

| 필드 | 유형 | 필수 | 규칙 |
| --- | --- | --- | --- |
| `format` | string | 예 | 항상 `"casama.bot"` |
| `version` | integer | 예 | 항상 `1` |
| `name` | string | 예 | 1~80자 |
| `description` | string | 아니요 | 최대 300자. 템플릿을 둘러보는 사람을 위한 한 줄 요약이에요. |
| `persona_md` | string | 예 | Markdown으로 쓴 봇의 지침. 최대 20,000자(비워 둘 수 있어요). |
| `autonomy` | string | 예 | `ask_always`, `ask_risky` 또는 `autonomous` |
| `avatar` | string 또는 null | 아니요 | 기본 제공 마스코트 `mascot:<name>` 또는 `null` |
| `skills` | array | 아니요 | 최대 30개. [스킬](#skills)을 참고하세요. |
| `routines` | array | 아니요 | 최대 20개. [루틴](#routines)을 참고하세요. |
| `connections` | array | 아니요 | 최대 30개. [연결](#connections)을 참고하세요. |
| `memories` | array | 아니요 | 최대 200개. [기억](#memories)을 참고하세요. |

선택 목록은 생략할 수 있어요. 목록이 없으면 항목이 없다는 뜻이에요.

### `autonomy`

봇이 묻지 않고 할 수 있는 범위예요. [자율성과 승인](/guide/autonomy)을 참고하세요.

| 값 | 의미 |
| --- | --- |
| `ask_always` | 부수 효과가 있는 모든 작업 전에 물어요 |
| `ask_risky` | 기본값. 고위험 작업, 유료 데이터 조회, 결제 전에 묻고, 외부 콘텐츠를 읽은 뒤 데이터를 밖으로 보내는 중간 위험 작업 전에도 물어요 |
| `autonomous` | 개인 컴퓨터에서 하는 고위험 작업 전에만 물어요 |

### `avatar`

기본 제공 마스코트 중 하나: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky`, `mascot:wow`. `mascot:`으로 시작하지 않는 값은 가져올 때 버려지고, 업로드한 사진은 절대 내보내지 않아요.

### 스킬

봇 자체의 스킬로, 개방형 [Agent Skills](https://agentskills.io) 형식을 따라요. [스킬](/guide/skills)을 참고하세요.

| 필드 | 유형 | 필수 | 규칙 |
| --- | --- | --- | --- |
| `name` | string | 예 | 영문 소문자, 숫자, `-`, `_`로 이루어지고 문자나 숫자로 시작하며 최대 63자 |
| `description` | string | 예 | 1~300자. 봇이 스킬을 고를 때 읽으므로 언제 써야 하는지 적으세요. |
| `body_md` | string | 예 | 스킬의 지침, 최대 50,000자 |
| `files` | array | 아니요 | 스킬이 쓰는 파일, 최대 60개 |

각 파일:

| 필드 | 유형 | 필수 | 규칙 |
| --- | --- | --- | --- |
| `path` | string | 예 | 문자, 숫자, `.`, `_`, `-`, `/`로 된 상대 경로. `..`는 쓸 수 없어요 |
| `content_base64` | string | 예 | base64로 인코딩한 파일 바이트. 디코딩한 크기 기준으로 파일당 최대 1MB. |
| `executable` | boolean | 아니요 | 실행 권한 비트 유지(기본값 `false`) |

스킬의 파일은 합계 최대 5MB까지 가능해요. 스킬 안의 스크립트는 항상 봇 자신의 샌드박스 컴퓨터에서만 실행되고, Casama 서버에서는 절대 실행되지 않아요.

### 루틴

반복 일정이에요. [루틴](/guide/routines)을 참고하세요.

| 필드 | 유형 | 필수 | 규칙 |
| --- | --- | --- | --- |
| `name` | string | 예 | 1~120자 |
| `instructions_md` | string | 예 | 매번 할 일, 1~20,000자 |
| `schedule_cron` | string | 예 | 표준 5필드 cron 표현식. 예: `0 9 * * 1`(매주 월요일 9:00) |

파일에는 시간대가 없어요. 루틴은 가져온 사람의 시간대로 실행돼요. 종료 조건(`ends_at` 또는 `max_runs`)도 옮겨지지 않으므로, 가져온 루틴은 누군가 종료 조건을 설정할 때까지 반복돼요.

내보내기에는 cron 일정이 있는 모든 루틴이 포함되고, 일시 정지된 루틴도 포함돼요. 단, 봇의 먼저 말 걸기 설정에 속한 먼저 말 걸기는 빠져요. 가져온 루틴은 켜진 상태로 시작해요.

### 연결

봇이 함께 쓰는 서비스로, 가져오는 사람이 무엇을 연결해야 하는지 알 수 있게 해 줘요. 이름만 담기며, 자격 증명, 토큰, 주소는 절대 옮겨지지 않아요.

| 필드 | 유형 | 규칙 |
| --- | --- | --- |
| `kind` | string | 연결 유형. 예: `mcp`, `openapi`, `composio`, `a2a`. 최대 40자. |
| `name` | string | 내보낸 워크스페이스에서의 연결 이름. 최대 120자. |

### 기억

내보내는 사람이 포함하기로 선택했을 때만 있어요.

| 필드 | 유형 | 규칙 |
| --- | --- | --- |
| `kind` | string | `fact`, `episode`, `summary` 또는 `preference` |
| `content` | string | 1~8,000자 |

내보내기에는 최대 200개의 기억이 포함되며, 고정된 기억과 중요한 기억이 먼저 와요.

## 템플릿에 절대 들어가지 않는 것

Casama는 다음 항목을 템플릿에 절대 쓰지 않고, 가져오기도 이를 읽지 않아요.

- 모델 키, 비밀 값, OAuth 토큰 등 모든 자격 증명
- 모델 선택(가져오는 사람이 키와 모델을 골라요)
- 채팅과 대화 기록
- 봇 컴퓨터의 파일
- 업로드한 아바타 사진
- 워크스페이스 전체가 공유하는 스킬, 꺼진 스킬, 반복 일정이 아닌 루틴(웹훅, 일회성, 기타 트리거)

## 템플릿 가져오기

앱에서 **봇 → 봇 가져오기**를 열고 파일을 고르거나, 공유 링크(`https://<your app>/import/<token>`)를 여세요. Casama가 지침, 스킬, 루틴, 연결, 기억 개수를 미리 보여 주고, 모델 키와 모델, 루틴과 기억을 가져올지 여부를 고를 수 있어요.

API에서는 `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| 필드 | 필수 | 의미 |
| --- | --- | --- |
| `org_id` | 예 | 봇을 만들 워크스페이스 |
| `template` | 예 | 템플릿 파일의 내용 |
| `credential_id` | 예 | 그 워크스페이스의 모델 키 |
| `model` | 예 | 봇이 그 키로 쓸 모델 id |

Casama Cloud와, 결제와 Casama 자체 모델 업스트림이 켜진 서버에서는 새 봇이 대신 서버의 클라우드 모델과 크레딧을 써요. `credential_id`와 `model`은 여전히 필수지만 대체돼요. | `include_routines` | 아니요 | 루틴 만들기(기본값 `true`) | | `include_memories` | 아니요 | 기억 추가하기(기본값 `true`) |

`201 Created`로 응답해요.

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

가져오기가 하는 일:

- **먼저 확인해요.** 파일은 위 스키마와 맞아야 하고(`validation_failed`가 잘못된 부분을 나열해요), 모든 스킬의 파일이 한도를 넘지 않는지, 모든 루틴의 cron 일정이 올바른지 검사해요. 문제가 있으면 아무것도 만들지 않고 가져오기를 멈춰요(`skill_too_large`, `skill_bad_path` 또는 `invalid_cron`).
- **새 봇을 만들어요.** 소유자는 나이고, 템플릿의 이름, 지침, 자율성, 마스코트와 내가 고른 키와 모델을 써요. 결제가 켜져 있으면 플랜의 봇 한도에 포함돼요.
- **스킬을 추가해요.** 파일과 실행 권한 비트도 함께요.
- **루틴을 추가해요**(`include_routines`일 때). 내 프로필의 시간대를 쓰고, 설정하지 않았다면 UTC를 써요.
- **기억을 추가해요**(`include_memories`일 때).
- **아무것도 연결하지 않아요.** `connections_to_add`에 직접 연결할 서비스가 나열돼요. [연결](/guide/connections)을 참고하세요.

가져오기는 항상 새 봇을 만들고, 기존 봇을 바꾸지 않아요. 자주 나오는 오류: `forbidden`(그 워크스페이스에서 봇을 만들 수 없음), `credential_not_found`(그 워크스페이스에 키가 없음), 플랜의 봇 한도.

## OpenClaw나 Hermes Agent의 에이전트 변환하기

`POST /v1/agent-imports`는 OpenClaw나 Hermes Agent 폴더를 읽어 검토할 수 있는 `casama.bot` 템플릿을 돌려줘요. 아직 아무것도 만들지 않아요. 폴더는 ZIP이나 파일 목록으로 보내며, 최대 50MB, 파일 3,000개까지 가능해요.

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| 응답 필드 | 의미 |
| --- | --- |
| `id` | 나중에 남은 파일을 복사할 때 쓰는 가져오기 id |
| `kind` | `openclaw` 또는 `hermes` |
| `template` | `POST /v1/bots/import`에 바로 쓸 수 있는 `casama.bot` 템플릿 |
| `sources` | 각 스킬, 루틴, 기억의 출처. 템플릿과 같은 순서예요 |
| `leftovers` | 아무것에도 대응되지 않은 파일과 그 크기 |
| `skipped` | 읽지 않은 파일(키, 설정, 세션, 로그)과 그 이유 |
| `notes` | 빠지거나 잘린 내용. 예: 일시 정지된 작업, 20,000자를 넘는 페르소나 |

`template`에서 원하지 않는 부분을 지운 다음, 위와 같이 `POST /v1/bots/import`로 보내세요. 남은 파일을 새 봇 컴퓨터의 `~/imported/openclaw/` 또는 `~/imported/hermes/`에 복사하려면 `{"bot_id": "..."}`를 담아 `POST /v1/agent-imports/{id}/files`를 호출하세요(봇을 관리하는 사람만 가능). 봇에 아직 컴퓨터가 없으면 `409`로 응답해요. 업로드한 파일은 하루 동안 보관돼요. 종류별로 무엇이 어디에 대응되는지는 [에이전트 가져오기](/guide/sharing#import-an-agent)를 참고하세요.

## Grok Bot, Muse, Dots, Duet, Hark, Instinct에서 붙여 넣은 설정 변환하기

`GET /v1/bot-imports/paste/prompt?source=grok_bot`은 `{prompt, version}`을 돌려줘요. 이전 봇에게 보내서 자기 설정을 설명하게 하는 프롬프트예요. `source`는 `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct`, `other` 중 하나예요. 봇의 답장을 `POST /v1/bot-imports/paste`로 보내세요.

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

에이전트 가져오기와 같은 필드로 응답하며, `kind`는 출처로 설정되고 `leftovers`와 `skipped` 파일은 없어요. 아무것도 저장되지 않고, `id`는 자리표시자일 뿐이에요. 최대 100,000자의 텍스트를 모델 호출 없이 읽어요. 키처럼 보이는 줄은 먼저 제거되고, 형식을 따르지 않는 텍스트는 템플릿의 `persona_md`가 돼요. 가져올 내용이 없으면 `400 import_empty`로 응답해요. 형식은 [봇 설정 붙여 넣기](/guide/sharing#paste-a-bot-s-setup)를 참고하세요.

## 공유 링크

`POST /v1/bots/{id}/share`(봇을 관리하는 사람만 가능)는 템플릿의 스냅숏을 저장하고 링크를 돌려줘요.

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days`는 1~365(기본값 30)이고, 만료되지 않는 링크는 `null`이에요. 같은 Casama 서버에 로그인한 사람이라면 어느 워크스페이스에 있든 링크를 열어 스냅숏을 미리 보고 가져올 수 있어요. `GET /v1/bot-shares/{token}`이 스냅숏을 돌려줘요. 나중에 봇을 수정해도 스냅숏은 바뀌지 않으니, 새 스냅숏이 필요하면 다시 공유하세요.

## 제한

| 항목 | 제한 |
| --- | --- |
| 이름 | 80자 |
| 설명 | 300자 |
| 지침(`persona_md`) | 20,000자 |
| 스킬 | 템플릿당 30개 |
| 스킬 본문 | 50,000자 |
| 스킬당 파일 수 | 60 |
| 파일 크기 | 파일당 1MB, 스킬당 5MB |
| 루틴 | 템플릿당 20개 |
| 연결 | 템플릿당 30개 |
| 기억 | 템플릿당 200개, 각각 8,000자 |
| 공유 링크 만료 | 1~365일 또는 만료 없음 |

## 관련 문서

- [봇](/guide/bots)
- [스킬](/guide/skills)
- [루틴](/guide/routines)
- [공유](/guide/sharing)
- [파일로 다루는 루틴과 스킬](/develop/workspace-files): 워크스페이스의 루틴과 스킬을 Markdown 파일로
