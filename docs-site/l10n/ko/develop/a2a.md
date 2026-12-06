# 에이전트 간 통신(A2A)

[A2A](https://a2a-protocol.org)는 AI 에이전트끼리 작업을 주고받는 개방형 프로토콜이에요. Casama는 양방향으로 A2A를 지원해요.

- **봇을 공개**하면 외부 에이전트(다른 회사의 어시스턴트, 직접 만든 에이전트 프레임워크, 스크립트 등)가 봇에게 작업을 맡길 수 있어요.
- **봇에서 외부 에이전트를 호출**할 수 있어요. 다른 도구처럼 봇이 쓰는 도구 중 하나가 돼요.

Casama는 A2A 1.0 버전을 JSON-RPC 바인딩으로 구현해요. `/.well-known/agent-card.json`의 에이전트 카드, `SendMessage`, `GetTask`, `CancelTask`, `ListTasks` 메서드, 그리고 텍스트 메시지를 지원해요. 스트리밍과 푸시 알림은 아직 지원하지 않으며, 에이전트 카드에도 그렇게 표시돼요.

## 봇 공개하기

공개 기능은 직접 켜기 전까지 꺼져 있어요. 두 단계로 켤 수 있어요.

1. **워크스페이스에서 A2A를 켜요.** 소유자나 관리자가 워크스페이스 설정에서 **Agent-to-Agent (A2A)**를 켜거나, `PATCH /v1/orgs/{id}/settings`로 `a2a_enabled`를 설정해요. 나중에 이 설정을 끄면 모든 봇의 공개가 해제돼요.
2. **봇을 공개해요.** 봇을 관리하는 사람이 봇 설정에서 **A2A 에이전트로 게시**를 켜거나 API를 호출해요.

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   워크스페이스 스위치가 꺼진 상태에서 공개하면 409 `a2a_off`로 응답해요. `GET /v1/bots/{id}/a2a`로 같은 상태를 읽을 수 있어요. 공개와 공개 해제는 감사 로그에 기록돼요.

### 워크스페이스 API 키 만들기

호출하는 쪽은 **워크스페이스 API 키**로 인증해요. [호스팅 MCP 엔드포인트](/guide/mcp)가 쓰는 것과 같은 `ksk_...` 키예요. 소유자나 관리자가 워크스페이스 설정의 **AI 앱 연결**에서 만들거나 API로 만들 수 있어요.

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

응답의 `key`는 한 번만 표시돼요. 키를 폐기하려면 `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`를 호출해요.

키는 해당 워크스페이스 안에서만 **키를 만든 사람으로 동작**해요. 그래서 이 키로 보낸 작업은 그 사람이 보낸 메시지처럼 실행돼요. 봇의 평소 승인, 예산, 행동 규칙이 그대로 적용되고, 감사 로그에 기록되며, 그 사람이 쓸 수 있는 봇에서만 실행돼요. 키를 만든 사람이 워크스페이스를 떠나면 키도 더 이상 작동하지 않아요.

::: tip
호출하는 쪽이 접근해야 할 범위에 맞는 권한을 가진 계정에서 키를 만드세요. 그리고 호출하는 쪽마다 별도의 키를 주면, 다른 키에 영향을 주지 않고 하나만 폐기할 수 있어요.
:::

### 에이전트 카드

공개된 봇의 카드는 공개 정보예요(비밀 정보는 담겨 있지 않아요). 그래서 어떤 A2A 클라이언트든 이 카드를 찾을 수 있어요.

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

설명은 봇 지침의 앞부분(최대 500자)이에요. 그러니 지침의 첫 줄은 외부 독자를 염두에 두고 작성하세요. 공개되지 않은 봇은 404로 응답해요.

## 봇에게 작업 보내기

모든 호출은 `/a2a/{bot id}`로 보내는 JSON-RPC 2.0 `POST` 요청이며, 키를 bearer 토큰으로 사용해요. `A2A-Version` 헤더는 선택 사항이고, 보낸다면 값은 `1` 또는 `1.x`여야 해요.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- 메시지에는 `role: "ROLE_USER"`와 `text`가 있는 파트가 하나 이상 있어야 해요. 텍스트 파트는 하나로 합쳐지고, 다른 종류의 파트는 무시돼요.
- 작업은 키를 만든 사람이 시작한 봇과의 대화에서 하나의 실행이 돼요. 그래서 앱에서 다른 채팅과 똑같이 보여요.
- **기본적으로 블로킹 방식이에요.** 호출은 봇이 작업을 끝내거나 승인이 필요해질 때까지 최대 55초 동안 기다려요. 그때까지 작업 중이면 현재 상태의 작업을 돌려받으니 `GetTask`로 폴링하세요. 작업을 바로 돌려받으려면 `params`에 `"configuration": {"returnImmediately": true}`를 넣으세요.
- **후속 메시지.** 다음 메시지에 작업의 `contextId`(UUID여야 해요)를 보내면 같은 대화를 이어 갈 수 있어서, 봇이 앞서 나눈 이야기를 기억해요. 또는 `taskId`를 보내 그 작업의 대화를 이어 갈 수도 있어요.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

결과는 작업 자체예요. 상태가 `TASK_STATE_COMPLETED`가 되면 답변이 `answer`라는 이름의 아티팩트와 최종 상태 메시지로 전달돼요.

| Casama 실행 상태 | 작업 상태 |
| --- | --- |
| 대기 중 | `TASK_STATE_SUBMITTED` |
| 실행 중, 승인 대기 중, 사람이 직접 조작하기를 기다리는 중 | `TASK_STATE_WORKING` |
| 완료됨 | `TASK_STATE_COMPLETED` |
| 실패함 | `TASK_STATE_FAILED` |
| 취소됨 | `TASK_STATE_CANCELED` |

봇이 소유자의 단계 승인을 기다리는 동안 상태는 `TASK_STATE_WORKING`으로 유지되고, 상태 메시지는 "Waiting for the bot's owner to approve a step."이에요. 승인은 A2A가 아니라 Casama에서 이루어져요.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

실행을 취소하고 작업을 `TASK_STATE_CANCELED` 상태로 돌려줘요. 이미 끝난 작업이면 `-32002` 오류로 응답해요.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

`{"tasks": [...], "nextPageToken": ""}`를 돌려줘요. 키를 만든 사람이 이 봇에게 보낸 작업이 최신순으로 담기며, 원하면 하나의 `contextId`에 속한 작업만 받을 수 있어요. `pageSize`는 1~100이에요(기본값 50). 다음 페이지는 없어요.

### 오류

오류는 JSON-RPC 오류로 돌아와요.

| 코드 | HTTP 상태 | 의미 |
| --- | --- | --- |
| `-32600` | 404 | 해당 id로 공개된 봇이 없음 |
| `-32600` | 401 | 키가 없거나, 폐기됐거나, 잘못됐거나, 다른 워크스페이스의 키임 |
| `-32600` | 403 | 키를 만든 사람이 이 봇을 쓸 수 없음 |
| `-32600` | 200 | 올바른 JSON-RPC 요청이 아님 |
| `-32700` | 200 | 본문이 JSON이 아님 |
| `-32601` | 200 | 알 수 없는 메서드 |
| `-32602` | 200 | 잘못된 매개변수(예: `ROLE_USER`나 텍스트가 없는 메시지) |
| `-32001` | 200 | 작업을 찾을 수 없음(또는 내 작업이 아님) |
| `-32002` | 200 | 이미 끝난 작업이라 취소할 수 없음 |
| `-32009` | 200 | 지원하지 않는 `A2A-Version` |
| `-32603` | 200 | 서버에서 문제가 생김 |

## 봇에서 외부 에이전트 호출하기

JSON-RPC 인터페이스가 있는 A2A 1.0 에이전트 카드를 공개한 에이전트라면 무엇이든 봇의 도구가 될 수 있어요. 다른 Casama 서버의 봇도 마찬가지예요.

**앱에서:** **AI 에이전트 (A2A)** 종류의 연결을 추가하고, 에이전트의 주소나 에이전트 카드의 URL을 입력한 다음, 필요하면 액세스 토큰도 입력하세요. 그런 다음 이 연결을 사용할 봇에 연결을 붙이세요.

**API로:** `kind: "a2a"`로 연동을 만든 다음 봇에 붙이세요.

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| 필드 | 의미 |
| --- | --- |
| `name` | 영문 소문자, 숫자, `_`로 이루어지고 문자로 시작하며 최대 40자 |
| `config.url` | 에이전트의 주소(Casama가 `/.well-known/agent-card.json`을 붙여요) 또는 에이전트 카드의 전체 URL(`.json`으로 끝남) |
| `secret` | 선택 사항. `Authorization: Bearer <secret>`로 전송돼요. 금고에 저장되며 다시 반환되지 않아요. |

연동은 소유자와 관리자만 추가할 수 있어요. Casama는 연결을 확인하려고 에이전트 카드를 바로 읽어요.

### 봇이 얻는 것

에이전트 카드의 설명과 스킬로 설명이 채워진 도구 하나, `a2a.<name>.send`가 생겨요. 입력은 다음과 같아요.

| 입력 | 의미 |
| --- | --- |
| `task` | 할 일과 에이전트에게 필요한 모든 정보(필수) |
| `context_id` | 이 에이전트와 나눈 이전 대화 이어 가기 |
| `task_id` | 추가 입력을 요청한 작업에 답하기 |

이 도구는 작업을 보낸 다음, 작업이 끝나거나 입력이 필요해지거나 10분이 지날 때까지 1.5초마다 상태를 확인해요. 에이전트의 답변(아티팩트 또는 마지막 상태 메시지)과 후속 메시지용 `context_id`를 돌려주고, 에이전트가 추가 입력을 원하거나 실패하거나 거절하면 그 사실도 알려 줘요.

이 도구는 **보통 위험** 도구라서, 기본 자율성에서는 봇이 사용 전에 먼저 물어볼 수 있어요. 예를 들어 신뢰할 수 없는 콘텐츠를 읽은 뒤라면 그래요. 다른 연결의 도구처럼 위험 수준을 바꿀 수 있어요. [자율성과 승인](/guide/autonomy)을 참고하세요.

### Casama 서버 두 대 연결하기

한 서버의 봇이 다른 서버의 봇을 쓰게 하려면:

1. 상대 서버에서 봇을 공개하고 워크스페이스 API 키를 만들어요.
2. 내 서버에서 공개된 봇의 주소(`https://other.example.com/a2a/<bot id>`)로 A2A 연결을 추가하고, 그 키를 액세스 토큰으로 넣어요.

서로 신뢰하는 두 사람이라면 [연결된 봇](/guide/bots-together#linked-bots)이 더 간단해요. 양쪽이 앱에서 초대하거나 수락하기만 하면 되고, 공개나 키가 필요 없어요. 연결된 봇도 내부적으로는 A2A를 쓰지만, 워크스페이스 API 키 대신 연결마다 따로 발급되는 토큰을 써요. 그래서 연결된 봇은 공개 여부와 상관없이 같은 `/a2a/{bot id}` 주소로 응답해요.

## 제한

| 항목 | 제한 |
| --- | --- |
| `SendMessage` 대기 시간 | 55초, 그 후에는 `GetTask`로 폴링 |
| `ListTasks` 페이지 크기 | 100(기본값 50) |
| 카드 설명 | 500자 |
| 외부 에이전트 도구 대기 시간 | 10분 |
| 카드에서 가져온 도구 설명 | 1,024자 |
| 메시지 파트 | 텍스트만(입력과 출력 모두) |

## 관련 문서

- [호스팅 MCP](/guide/mcp): 같은 키로 외부에서 봇을 쓰는 또 다른 방법
- [연결](/guide/connections): 연결 추가하고 붙이기
- [자율성과 승인](/guide/autonomy)
- [함께 일하는 봇](/guide/bots-together)
- [HTTP API](/develop/api)
