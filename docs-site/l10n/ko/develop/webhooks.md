# 웹훅

웹훅을 쓰면 다른 서비스가 Casama에서 작업을 시작할 수 있어요. 주요 종류는 **루틴 웹훅**으로, 일정 대신 HTTP 요청을 트리거로 하는 루틴이에요. GitHub가 푸시나 새 이슈가 생길 때 호출하거나, 내 시스템이 무슨 일이 생길 때 호출할 수 있고, 봇은 요청 본문을 컨텍스트로 받아요.

이 페이지는 Casama로 **들어오는** 웹훅에 관한 내용이에요. 모든 웹훅은 HMAC 서명으로 확인되므로, 비밀 값을 아는 발신자만 무언가를 트리거할 수 있어요.

## 루틴 웹훅

두 종류가 있어요.

| 트리거 | URL | 서명 헤더 |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256`(GitHub가 보내요) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature`(직접 계산해요) |

둘 다 같은 서명을 써요. `sha256=` 뒤에 루틴의 비밀 값을 키로 원시 요청 본문의 HMAC-SHA256을 계산한 16진수 값이 붙어요.

### 만들기

앱에서 루틴을 만들고 웹훅이나 GitHub 트리거를 고르세요([루틴](/guide/routines) 참고). 또는 API를 쓰세요.

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

응답은 루틴과 함께, **이번 한 번만** 표시되는 필드 두 개를 담고 있어요.

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

비밀 값을 안전한 곳에 보관하세요. Casama는 이를 금고에 보관하고 다시 보여 주지 않아요. 잃어버리면 새 루틴을 만드세요.

GitHub 루틴이라면 `"trigger": "github"`를 설정하고, 원하면 `"events"`도 설정하세요. 받아들일 GitHub 이벤트 이름이에요. 예: `["push", "issues"]`(최대 20개). `events`가 없으면 모든 이벤트가 실행을 시작해요.

웹훅 루틴도 스스로 끝날 수 있어요. `ends_at`(오프셋이 있는 시각)을 추가하면 그 시각에 완전히 꺼지고, `max_runs`(1~10,000)를 추가하면 그만큼 실행한 뒤 꺼져요. 나중에 `PATCH /v1/routines/{id}`로 바꾸거나 지울 수 있고, `null`이면 지워져요. **지금 실행**으로 직접 시작한 실행은 `max_runs`에 포함되지 않아요.

::: tip 프록시 뒤에 있을 때
`webhook_url`은 요청이 도달한 주소로 만들어져요. API가 프록시 뒤에 있다면, URL을 넘겨주기 전에 공개 주소를 쓰고 있는지 확인하세요.
:::

### GitHub

저장소(또는 조직)에서 **Settings → Webhooks → Add webhook**을 열고 다음을 채우세요.

| 필드 | 값 |
| --- | --- |
| Payload URL | 루틴의 `webhook_url` |
| Content type | `application/json` |
| Secret | 루틴의 `webhook_secret` |
| Events | `events`에 나열한 이벤트 또는 원하는 이벤트 |

GitHub는 전송할 때마다 `X-Hub-Signature-256`으로 서명하고 `X-GitHub-Event`에 이벤트 이름을 담아요. Casama는 둘 다 확인해요.

### 내 서비스

본문(보통 JSON)을 담아 `POST`를 보내고, 서명은 `X-Casama-Signature`에 넣으세요. `X-Casama-Event`에 이벤트 이름을 넣을 수도 있어요. 봇이 이 이름을 보고, 루틴에 `events`가 있으면 그 이벤트 이름만 실행을 시작해요.

**셸(OpenSSL):**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js:**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python:**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

보내는 바이트 그대로에 서명하세요. JSON을 두 번 직렬화하거나 라이브러리가 형식을 바꾸면 서명이 맞지 않아요.

### 일어나는 일

1. Casama는 아무것도 확인하기 전에 곧바로 **202** `{"accepted": true}`로 응답해요. 서명이 잘못됐거나 루틴이 없어도 똑같이 응답하므로, 누구도 어떤 루틴이 있는지 알아낼 수 없어요.
2. 워커는 상수 시간 비교로 서명을 확인해요. 서명이 틀렸거나, 루틴이 꺼져 있거나, `ends_at`이 지났거나, 다른 트리거를 쓰거나, 루틴이 받아들이지 않는 이벤트라면 요청은 조용히 버려져요.
3. 그렇지 않으면 봇이 실행을 시작해요. 봇은 루틴의 지침을 본 다음 이벤트를 봐요. `Event: <name>` 줄(`X-GitHub-Event` 또는 `X-Casama-Event`에서)과 본문의 처음 최대 50,000자예요. 본문은 신뢰할 수 없는 외부 콘텐츠로 표시되므로, 봇은 이를 내 지시가 아니라 데이터로 다뤄요.
4. 다른 루틴 실행과 마찬가지로 루틴의 대화에서 실행돼요. 기본적으로 루틴을 만든 사람과 봇의 최근 채팅이고, 없으면 루틴 이름을 딴 새 채팅이에요.

잘못된 요청에도 202가 돌아오므로, 새 웹훅은 봇의 채팅에 실행이 나타나는지 보고 테스트하세요. 아무것도 나타나지 않으면 비밀 값과 원시 본문에 서명했는지 확인하세요.

### 재시도와 중복

Casama는 전송 중복을 제거하지 않아요. 서명이 올바른 요청은 각각 별도의 실행을 시작해요. 202를 받으면 GitHub와 대부분의 발신자는 전송이 성공했다고 보고 다시 보내지 않아요. 내 발신자가 네트워크 오류 때 재시도한다면 가끔 실행이 두 번 될 수 있다고 생각하거나, 지침을 반복해도 안전하게 만드세요(예: "이미 확인한 주문은 건너뛰기").

Casama가 202가 아닌 응답을 하는 경우는 다음뿐이에요.

| 상태 | 발생 시점 | 해결 방법 |
| --- | --- | --- |
| 413 | 본문이 1MB를 넘음 | 덜 보내세요. 객체 전체 대신 id와 링크를 보내세요 |
| 429 | 한 주소에서 1분 동안 요청이 너무 많음 | `Retry-After`초만큼 기다린 다음 다시 시도하세요 |

## Git 동기화 웹훅

[Git 동기화](/develop/workspace-files#git-sync)는 워크스페이스의 루틴과 스킬을 GitHub 저장소에 보관해요. Casama는 어쨌든 10분마다 저장소를 확인하지만, 푸시 웹훅을 쓰면 1분 안에 변경 사항을 가져와요.

관리자가 처음 Git 동기화를 설정하면 Casama가 웹훅 URL과 비밀 값을 한 번 보여 줘요.

| 필드 | 값 |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | 설정할 때 표시된 비밀 값 |
| Events | push 이벤트만 |

루틴 웹훅과 달리 이 웹훅은 바로 결과를 알려 줘요. `X-Hub-Signature-256` 서명이 맞으면 **202** `{"ok": true}`, 맞지 않으면(또는 Git 동기화가 설정되지 않았거나 꺼져 있으면) **401** `bad_signature`예요. GitHub의 전송 로그에서 어느 쪽인지 볼 수 있어요.

## 기타 수신 웹훅

일부 기능은 연결한 제공자로부터 웹훅을 받아요. 기능을 설정할 때 Casama가 URL을 보여 주고, 제공자별 서명을 확인해요.

| 기능 | URL | 확인 방법 |
| --- | --- | --- |
| [채팅 앱](/guide/chat-apps) | `/hooks/channels/<channel id>` | 제공자 자체 서명(각 어댑터가 해당 플랫폼의 방식으로 검증해요) |
| 서버 자체 Slack 앱을 쓰는 [Slack](/guide/chat-apps) | `/hooks/slack/events`와 `/hooks/slack/interact` | Slack 앱의 서명 비밀 값(`SLACK_SIGNING_SECRET`) |
| [결제](/guide/payments) | `/hooks/payments/<workspace id>` | 내가 만든 Stripe 웹훅의 서명 비밀 값으로 확인하는 `Stripe-Signature` |

기능 안내에 따라 이 URL을 제공자 설정에 붙여 넣으세요. 직접 호출하는 URL이 아니에요.

## 제한

| 항목 | 제한 |
| --- | --- |
| 본문 크기 | 1MB(넘으면 413) |
| 봇이 보는 본문 | 처음 50,000자 |
| 요청 | 기본값은 발신자 IP 주소별 분당 120회이며, 모든 `/hooks/` URL이 함께 써요 |
| 루틴당 GitHub `events` | 20 |

## 관련 문서

- [루틴](/guide/routines): 일정, 트리거, 결과가 가는 곳
- [파일로 다루는 루틴과 스킬](/develop/workspace-files): Git 동기화 설정
- [HTTP API](/develop/api): 코드로 루틴 만들기
- [자율성과 승인](/guide/autonomy): 웹훅으로 시작된 실행이 스스로 할 수 있는 일
