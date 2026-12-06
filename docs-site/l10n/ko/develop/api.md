# HTTP API

Casama 앱이 하는 모든 일은 하나의 HTTP API를 거치고, 여러분도 이 API를 호출할 수 있어요. 셸 스크립트, 백엔드 서비스, 직접 만든 앱 어디서든요. 이 페이지에서는 모든 요청에 공통된 내용(인증, 오류, 속도 제한, 멱등성)과 봇의 작업을 실시간으로 따라가는 방법을 다뤄요. 모든 엔드포인트와 스키마는 [API 레퍼런스](/api/)를 참고하세요.

경로는 `packages/contracts`에 Zod 스키마로 한 번만 정의되고, OpenAPI 문서는 여기서 생성돼요. 그래서 레퍼런스, Dart 클라이언트, 서버가 서로 어긋날 수 없어요.

## 기본 URL과 버전 관리

서버의 API 주소를 쓰세요. 예: `https://casama.example.com`. 모든 경로는 `/v1` 아래에 있어요.

```sh
curl https://casama.example.com/v1/config
```

| 경로 | 설명 |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | 이 서버의 OpenAPI 3.1 문서 |
| `/docs` | 그 문서로 만든 대화형 레퍼런스 |
| `/healthz` | 프로세스가 살아 있는 동안 `{"status":"ok"}` |
| `/readyz` | 데이터베이스와 다른 의존 서비스가 응답하면 200, 응답하지 않으면 503 |

`/v1` 접두사는 호환되지 않는 변경이 있을 때만 바뀌어요. `/v1` 안에서는 새 필드, 엔드포인트, 이벤트 유형이 언제든 추가될 수 있으니 모르는 필드는 무시하세요. 서버 버전은 `GET /v1/config`의 `api_version`과 `/openapi.json`의 `info.version`에 있어요.

## 공개 설정

`GET /v1/config`는 로그인이 필요 없어요. API 주소 외에 클라이언트에게 필요한 모든 정보를 알려 줘요.

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| 필드 | 의미 |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | 로그인할 위치와 방법(아래 참고) |
| `billing_enabled` | 이 서버에 플랜과 페이월이 적용되는지 여부 |
| `default_models` | 모델 제공자별 기본 모델 id |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` 또는 `max` |
| `signup_proofs` | 새 계정이 갖춰야 하는 증명(있다면): `app_check`, `pow` |
| `chatgpt_sign_in` | 이 서버에서 ChatGPT 플랜을 연결할 수 있는지 여부 |
| `wallpapers_enabled` | 배경화면 사진 검색을 쓸 수 있는지 여부 |
| `trace_url_template` | 실행의 트레이스가 열리는 위치(`{trace_id}` 포함) 또는 `null` |
| `server_voice` | 서버 자체 키로 제공되는 음성 기능: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | 앱 안에서 Google 자체 로그인 시트를 쓸 때 Auth가 받아들이는 Google 클라이언트 id |
| `sign_in_codes` | 이 서버가 스캔해서 로그인하는 코드를 만드는지 여부(아래 참고) |
| `signups_open` | 이 서버에서 새 계정을 만들 수 없으면 `false`. 이때 클라이언트는 로그인만 제공해야 해요 |
| `signups_by_invitation` | 이 서버의 누군가가 초대한 이메일 주소만 새 계정을 만들 수 있는지 여부. Casama Cloud의 가입 제한이 켜져 있는 동안에도 `true`예요 |
| `signup_gate` | Casama Cloud의 가입 제한이 켜져 있을 때만: `{ "mode": "invite_only", "waitlist_url": "…" }`. 그 외에는 없어요 |

`default_reasoning_effort` 이후의 필드는 선택 사항이라 서버에 따라 없을 수 있어요.

## 인증

API는 **Supabase 액세스 토큰**(JWT)을 bearer 토큰으로 받아요.

```http
Authorization: Bearer eyJhbGciOi...
```

`/v1/config`에 나온 Supabase Auth 서버에 로그인하면 토큰을 받을 수 있어요. Casama는 자체 로그인 엔드포인트를 운영하지 않고, 토큰의 서명을 검증하며 `aud=authenticated`와 `role=authenticated`를 요구해요.

### 이메일과 비밀번호로 로그인하기

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

응답에는 `access_token`, `refresh_token`, `expires_in`(초)이 들어 있어요. 액세스 토큰을 Casama에 보내세요. 만료되기 전에 리프레시 토큰으로 새 토큰 쌍을 받으세요.

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

표준 Supabase Auth 엔드포인트라서 어떤 Supabase 클라이언트 라이브러리든 쓸 수 있어요. [Dart SDK](/develop/sdk)와 [CLI](/develop/cli)는 매직 링크 코드와 2단계 로그인을 포함해 로그인과 토큰 갱신을 대신 처리해 줘요.

::: tip 2단계 로그인
워크스페이스는 소유자와 관리자에게 2단계 로그인을 요구할 수 있어요. 비밀번호만으로 로그인해 받은 토큰도 다른 작업에는 그대로 쓸 수 있지만, 그 워크스페이스의 관리자 작업은 두 번째 인증 요소를 확인할 때까지(`aal2` 세션) `mfa_required` 코드와 함께 403으로 응답해요.
:::

### 워크스페이스 API 키는요?

워크스페이스 API 키(`ksk_...`, 관리자가 워크스페이스 설정에서 만들어요)는 `/v1`에서 작동하지 않아요. 이 키는 [호스팅 MCP 엔드포인트](/guide/mcp)와 [에이전트 간 통신](/develop/a2a) 호출용이에요. REST API를 호출하는 스크립트라면 사람 계정으로 로그인하고(전용 계정을 쓰면 좋아요) 위에서 설명한 대로 토큰을 갱신하세요.

### 토큰 없이 쓰는 엔드포인트

몇몇 엔드포인트는 bearer 토큰이 필요 없어요.

- `GET /v1/config`, `GET /v1/app-config`(소유자의 [원격 앱 설정](/self-hosting/operations#remote-app-settings)), `GET /v1/signup/challenge`
- 가입하기 전에 초대가 무엇을 열어 주는지 보여 주는 `GET /v1/join/preview`와 `GET /v1/referral/preview`
- [대기자 명단 경로](#the-waitlist-casama-cloud)
- 스캔한 로그인 코드를 일회용 로그인 토큰으로 바꿔 주는 `POST /v1/auth/pairing-codes/redeem`
- `/healthz`와 `/readyz`
- `/hooks/` 아래의 수신 [웹훅](/develop/webhooks)(토큰 대신 서명을 확인해요)

WebSocket 엔드포인트 두 개는 bearer 토큰 대신 자체 토큰을 써요. 컴퓨터 실시간 화면(`GET /v1/computers/{id}/stream`, 토큰은 `POST /v1/computers/{id}/stream-session`에서 받아요)과 데스크톱 앱의 컴퓨터 연결(`GET /v1/local-computer/connect`)이에요.

### 코드로 다른 기기에서 로그인하기

`/v1/config`의 `sign_in_codes`가 `true`이면, 로그인한 클라이언트가 `POST /v1/auth/pairing-codes`로 일회용 코드를 만들어 QR 코드로 보여 줄 수 있어요. 다른 기기는 스캔한 코드를 `POST /v1/auth/pairing-codes/redeem`으로 보내고 일회용 로그인 토큰을 돌려받아요. 앱은 이 방법으로 [Casama Link](/guide/casama-link)를 통해 연결된 서버에 휴대폰을 로그인시켜요.

## 대기자 명단(Casama Cloud)

Casama Cloud는 초대받은 사람만 새 계정을 만들게 할 수 있어요. 아래 경로는 Casama Cloud에만 있어요. 대기자 명단이 없는 서버(예: 자체 호스팅 서버)는 이 경로 모두에 404 `waitlist_off`로 응답해요. 가입 제한이 켜져 있는 동안 `GET /v1/config`에는 `signup_gate`와 `signups_by_invitation: true`가 들어 있어요.

로그아웃 상태에서 쓰는 경로예요. 처음 두 개는 가입 퍼즐을 풀어야 해요(`GET /v1/signup/challenge` 참고).

| 경로 | 하는 일 | 오류 |
| --- | --- | --- |
| `POST /v1/waitlist` | 이메일 주소를 대기자 명단에 추가해요. 이메일은 보내지 않아요. 어떤 주소든 똑같이 응답해요 | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | 이메일 주소에 초대 코드를 적용해요. 그 주소는 이후 어떤 로그인 방법으로든 가입할 수 있어요. `email`을 받거나, 그 대신 Apple 또는 Google ID 토큰을 받아요(아래 참고) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, Apple 또는 Google의 키를 가져올 수 없으면 503 |
| `GET /v1/invites/preview?code=` | 초대 코드가 어떤 코드인지, 남은 초대가 있는지 알려 줘요 | 404, 429 |
| `POST /v1/waitlist/leave` | "You're in" 이메일에 담긴 토큰으로 주소를 대기자 명단에서 빼요 | 400, 404, 429 |

코드는 회원의 6자리 코드, 캠페인 코드, "You're in" 이메일의 일회용 코드(`XXXX-XXXX`, 주소 하나를 더 초대할 수 있어요), 또는 초대 링크예요. 응답의 `kind`는 `personal`, `campaign`, `one_time` 중 하나예요.

**ID 토큰으로.** Apple로 로그인이나 Google 자체 로그인 시트를 쓸 때는 `email` 대신 ID 토큰을 보내면, 그 안에 든 주소가 입장 처리돼요. Apple의 "나의 이메일 가리기" 주소도 이렇게 초대를 받아요. 그런 다음 같은 토큰으로 로그인하세요.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

서버는 토큰의 서명을 Apple 또는 Google이 공개한 키로 확인하고, 발급자, 만료 시간, 대상(Auth가 받아들이는 클라이언트 id 중 하나: Apple은 `APPLE_SIGNIN_APP_ID`와 `APPLE_SIGNIN_SERVICES_ID`, Google은 `GOOGLE_AUTH_CLIENT_ID`)도 확인해요. 토큰에 `nonce` 클레임이 있으면 원래 nonce를 `token_nonce`로 보내세요. Auth가 확인하는 방식대로, 클레임은 그 값의 SHA-256 16진수여야 해요. Google 주소는 인증된 주소여야 해요.

**가입할 때.** 가입 요청의 사용자 메타데이터에 코드를 담을 수 있고, 가입 훅이 같은 방식으로 그 자리에서 가입 주소에 코드를 적용해요. supabase-js나 supabase_flutter에서는 `options.data.invite_code`예요(`data: { "invite_code": "SHOWHN-DEC8" }`). 다 쓴 코드라면 주소가 대기자 명단에 올라가고, 가입은 평소 문구와 함께 거부돼요. 이메일 가입에는 여전히 `signup_proof`가 필요하고, 증명은 코드를 쓰기 전에 확인돼요.

인스턴스 소유자 전용:

| 경로 | 하는 일 | 오류 |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | 통계, 가입 제한, 일일 배치의 마지막 날짜(`stats.last_batch`), 항목 한 페이지 | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | 선택한 항목이나 다음 N명을 입장시켜요. "You're in" 이메일이 나가는 대로 입장 처리되며, 하루 한도를 넘지 않아요 | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | 주소를 직접 입장시켜요 | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | 항목을 삭제해요. 삭제된 주소는 더 이상 가입할 수 없어요 | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | 가입 제한 설정을 읽어요 | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | 가입 제한을 켜거나 끄고, 열리는 시각과 숫자를 설정해요. 빠진 필드는 기존 값을 유지해요. 15초 안에 적용돼요 | 400, 401, 403, 404 |

**일일 배치.** `daily_admit`이 0보다 크면, 워커가 하루에 한 번 `batch_hour_utc`(UTC, 기본값 15)부터 대기자 명단에서 최대 `daily_admit`명을 골라요. 그날 보낼 수 있는 "You're in" 이메일 수(`daily_emails_max`)를 넘지는 않아요. 전날이 바빴다면, 즉 컴퓨터가 최대 사용 시점에 할당된 메모리(`COMPUTER_HOST_MEMORY_GB`)의 7/9를 썼거나 Casama 키의 모델 비용이 `OPENROUTER_DAILY_CAP_USD`(기본값 50)의 60%를 넘었다면, 그날은 건너뛰고 인스턴스 소유자에게 알림을 보내요. 소유자는 그래도 직접 사람들을 입장시킬 수 있어요. | `GET /v1/admin/invite-campaigns` | 캠페인 초대 코드 목록 | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | 총 사용 횟수를 정한 캠페인 코드 만들기 | 400 `bad_code`, 401, 403, 404, 코드가 이미 있으면 409 | | `PATCH /v1/admin/invite-campaigns/{code}` | 코드의 총 사용 횟수, 날짜, 이름을 바꾸거나 코드를 끄기 | 400, 401, 403, 404 |

## 오류

오류는 [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) problem details 형식을 따르고, 콘텐츠 유형은 `application/problem+json`이며, 비교에 쓸 수 있는 고정된 `code`가 있어요.

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| 필드 | 의미 |
| --- | --- |
| `code` | 고정된 기계용 값. `title`이나 `detail`이 아니라 이 값으로 비교하세요. |
| `status` | HTTP 상태(반복) |
| `title` | 상태의 표준 이름 |
| `detail` | 사람이 읽는 문장. 바뀔 수 있어요. |
| `instance` | 요청 경로 |
| `errors` | `validation_failed`일 때: 잘못된 필드마다 하나씩, 점으로 구분된 `path`와 함께 |

자주 나오는 코드:

| 상태 | 코드 | 발생 시점 |
| --- | --- | --- |
| 400 | `validation_failed` | 본문, 쿼리 또는 경로가 스키마와 맞지 않음 |
| 401 | `unauthorized` | 토큰이 필요한 경로에 bearer 토큰이 없음 |
| 401 | `invalid_token` | 토큰 형식이 잘못됐거나, 만료됐거나, 사용자 토큰이 아님 |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | 플랜 한도에 도달함(결제가 켜져 있을 때만) |
| 402 | `out_of_credits` | 워크스페이스의 크레딧이 떨어져서 컴퓨터를 시작할 수 없음(결제가 켜져 있을 때만) |
| 403 | `forbidden` | 로그인했지만 이 작업을 할 권한이 없음 |
| 403 | `mfa_required` | 워크스페이스가 이 작업에 2단계 로그인을 요구함 |
| 403 | `email_unverified` | 컴퓨터를 시작하기 전에 이메일 주소를 인증해야 함 |
| 403 | `workspace_suspended` | 인스턴스 소유자가 이 워크스페이스를 이용 정지함 |
| 403 | `computer_forbidden` | 개인 컴퓨터의 파일은 소유자와 소유자가 허용한 봇만 쓸 수 있음 |
| 404 | `not_found` | 해당 경로가 없음 |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | 대상이 없거나 볼 수 없음 |
| 409 | `run_finished` | 이미 끝난 실행을 취소하려고 함 |
| 409 | `device_offline` | 개인 컴퓨터의 데스크톱 앱이 연결되어 있지 않음 |
| 409 | `chat_private` | 개인 기기 데이터가 담긴 채팅은 공개로 공유할 수 없음 |
| 422 | `idempotency_key_reused` | `Idempotency-Key`가 다른 요청에 이미 쓰였음 |
| 429 | `rate_limited` | 요청이 너무 많음. `Retry-After`를 확인하세요 |
| 429 | `too_many_links` | 워크스페이스가 하루에 만들 수 있는 공개 라이브러리 링크 수를 다 씀 |
| 500 | `internal_error` | 서버 버그. 나중에 다시 시도하세요. 서버에 기록되었어요. |
| 503 | `computer_unavailable` | 봇의 컴퓨터에 연결할 수 없음(중지, 깨어나는 중 또는 재시작 중). 잠시 후 다시 시도하세요. |
| 503 | `capacity_full` | 지금은 서버에 컴퓨터를 더 시작할 여유가 없음. 몇 분 후 다시 시도하세요. |

모든 응답에는 `x-request-id` 헤더가 있어요. 직접 `x-request-id`를 보내 요청을 내 로그와 연결하고, 문제를 신고할 때 이 값을 함께 알려 주세요.

## 속도 제한

`/v1/*`와 `/hooks/*` 요청은 로그인한 사용자별로(토큰이 없으면 클라이언트 IP 주소별로) 분당 횟수가 제한돼요. 기본값은 분당 120회이고, 자체 호스팅하는 경우 `RATE_LIMIT_PER_MINUTE`로 바꿀 수 있어요.

한도를 넘으면 API는 `rate_limited` 코드와 초 단위 `Retry-After` 헤더를 담아 429로 응답해요. 그 시간만큼 기다린 다음 다시 시도하세요.

제한 구간은 API 프로세스 메모리에 보관되는 고정된 1분이라, API 프로세스를 여러 개 실행하는 서버는 프로세스마다 따로 계산해요. 자체 호스팅 서버가 호출하는 `/link/` 아래의 [Casama Link](/guide/casama-link) 경로는 한도가 10배예요.

## 멱등성 키

네트워크 오류는 일어나기 마련이에요. `POST`, `PUT`, `PATCH`, `DELETE`를 두 번 실행하지 않고 다시 시도하려면, 작업마다 한 번 생성한 값(UUID가 좋아요)을 `Idempotency-Key` 헤더로 보내세요.

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- 서버 오류가 아닌 첫 응답(상태 500 미만)이 저장되고, 같은 키로 다시 시도하면 같은 상태와 본문을 `idempotent-replayed: true` 헤더와 함께 돌려받아요.
- 키는 로그인한 사용자에게 속하고 24시간 동안 보관돼요.
- 다른 메서드나 경로에 키를 다시 쓰면 422 `idempotency_key_reused`로 응답해요.
- 키는 최대 255자이고, 더 길면 400 `validation_failed`로 응답해요. 토큰 없는 요청과 `GET` 요청은 이 헤더를 무시해요.

## 목록과 페이지 나누기

대부분의 목록 엔드포인트는 볼 수 있는 모든 항목을 객체로 감싸 한 번에 돌려줘요.

```json
{ "items": [ { "id": "..." } ] }
```

몇몇 목록은 각자에게 맞는 방식으로 페이지를 나눠요.

| 목록 | 페이지 나누는 방법 |
| --- | --- |
| 실행 이벤트(`GET /v1/runs/{id}/events`) | 시퀀스 번호로: `after_seq`와 `limit`([아래](#read-events-after-the-fact) 참고) |
| 라이브러리(`GET /v1/creations`) | 커서로: 응답의 `next_cursor`가 `null`이 될 때까지 그 값을 `cursor`로 다시 보내세요 |
| 채팅 메시지(`GET /v1/conversations/{id}/thread`) | `limit`이 없으면 전체 브랜치. `limit`(최대 500)이 있으면 최신 메시지. 그 앞 페이지를 보려면 `before=<message id>`를 추가하세요 |

각 엔드포인트의 매개변수는 [API 레퍼런스](/api/)에 있어요.

## 실행과 실시간 이벤트

메시지를 보내면 봇이 **실행**을 시작해요. 실행은 메시지를 읽는 것부터 최종 답변까지 이어지는 하나의 작업이에요. 실행의 모든 단계는 **이벤트**로 순서대로 저장돼요. 나중에 읽을 수도 있고, 실행이 진행되는 동안 스트리밍으로 받을 수도 있어요.

### 이벤트 봉투

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| 필드 | 의미 |
| --- | --- |
| `v` | 프로토콜 버전, 현재 `1` |
| `run_id`, `bot_id` | 어떤 실행, 어떤 봇인지 |
| `seq` | 실행마다 1, 2, 3, ... 빠짐없이 |
| `ts` | 발생 시각 |
| `type` | 이벤트 유형 |
| `payload` | `type`에 따라 달라요 |

모르는 이벤트 유형은 무시하세요. 새 유형은 버전 변경 없이 추가돼요.

### 이벤트 유형

대부분의 클라이언트가 신경 쓰는 유형:

| 유형 | 페이로드 | 의미 |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | 실행이 시작됨 |
| `message.delta` | `message_id`, `text` | 봇 답장의 일부. `text`를 이어 붙이세요 |
| `message.completed` | `message_id`, `content` | 답장이 완료됨. `content`는 전체 파트 목록이에요 |
| `tool.started` | `call_id`, `tool`, `args_redacted` | 봇이 도구를 쓰기 시작함 |
| `tool.output` | `call_id`, `chunk` | 실행 중인 도구의 출력(예: 셸 명령) |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | 도구가 끝남 |
| `tool.failed` | `call_id`, `error_code`, `message` | 도구가 실패함. 실행은 보통 계속돼요 |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | 봇이 누군가 단계를 승인하기를 기다리는 중 |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` 또는 `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | 실행의 누적 합계 |
| `notice` | `code`, `message` | 사용자가 실행에 대해 알아야 할 내용 |
| `run.completed` | `final_message_id` | 끝남. 마지막 이벤트예요. |
| `run.failed` | `error_code`, `message` | 실패함. 마지막 이벤트예요. |
| `run.cancelled` | `cancelled_by` | 취소됨. 마지막 이벤트예요. |

그 밖에 볼 수 있는 유형: `secret.requested`와 `secret.resolved`(봇이 비밀 값을 요청함), `takeover.requested`와 `takeover.resolved`(봇이 사람에게 자기 컴퓨터를 직접 조작해 달라고 요청함), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started`와 `subrun.completed`(도우미에게 넘긴 작업), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed`(사용자 컴퓨터의 서버가 로그인을 요구함), `mcp.question`과 `mcp.question_resolved`(연결된 MCP 서버가 사용자에게 질문함. `POST /v1/mcp-questions/{id}/answer`로 답하세요), `ui.shown`(채팅의 대화형 카드), `screen.pointer`(봇이 자기 컴퓨터 화면에서 클릭하거나 입력하려는 위치. `width`×`height` 크기 그림 안의 `x`와 `y`로, 단계 직전에 전송되며 화면 위에 커서를 그리는 데 써요). 모든 페이로드는 [API 레퍼런스](/api/)에 스키마(`RunEvent`)로 있어요.

### 지난 이벤트 읽기

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq`(기본값 0)는 그보다 큰 `seq`의 이벤트를 돌려줘요. `limit`은 1~1000이에요(기본값 500). 다음 페이지를 받으려면 마지막으로 받은 `seq`를 `after_seq`로 넣어 다시 호출하세요. `run_status`는 실행의 현재 상태로, `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed`, `cancelled` 중 하나예요.

### 실시간 이벤트 스트리밍(SSE)

같은 엔드포인트에 `Accept: text/event-stream`을 보내면 [server-sent event](https://html.spec.whatwg.org/multipage/server-sent-events.html) 스트림을 받아요.

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- 스트림은 먼저 `after_seq` 이후에 저장된 모든 이벤트를 보내고, 그다음 실시간 이벤트를 발생하는 대로 보내요.
- 각 `run_event`의 SSE `id`는 이벤트의 `seq`예요.
- 아무 일도 없는 동안에는 15초마다 `ping` 이벤트가 와요. 무시하세요.
- 서버는 `run.completed`, `run.failed` 또는 `run.cancelled` 후에 스트림을 닫아요. 실행이 이미 끝났다면 저장된 이벤트를 받은 뒤 스트림이 닫혀요.

**다시 연결하기.** 연결이 끊기면 마지막으로 처리한 `seq`를 `Last-Event-ID` 헤더(또는 `?after_seq=`)에 넣어 다시 연결하세요. 놓친 이벤트만 정확히 받아요. 이벤트는 전송 전에 저장되므로, `seq`를 추적하면 잃어버리거나 두 번 받는 이벤트가 없어요. Dart SDK의 `watchRun`은 백오프를 포함해 이 과정을 대신 처리해 줘요.

::: details 앱: Supabase Realtime
Casama 앱은 대신 Supabase Realtime(비공개 토픽 `run:<run id>`)으로 실시간 이벤트를 받고, 빠진 부분은 `GET /v1/runs/{id}/events?after_seq=`로 채워요. 스크립트와 서버에는 SSE가 더 간단해요.
:::

### 승인

실행이 `approval.requested` 이벤트에서 기다리면, 접근 권한이 있는 사람이 승인하거나 거절해요.

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision`은 `approved` 또는 `denied`예요. `"always_allow": true`를 추가하면 이 봇에서 이 도구에 대해 더 이상 묻지 않아요. 거절하면 그 단계만 실패하고 봇은 계속 일해요. 관리자 봇 승인(`admin.*`라는 이름의 도구)에는 인스턴스 소유자의 일반 로그인 세션이 필요하고, 항상 허용으로 설정할 수 없어요([관리자 봇](/guide/workspaces#the-admin-bot)). `GET`과 `PUT /v1/admin/admin-bot`으로 어떤 봇이 관리자 봇인지 읽고 설정해요. `GET /v1/approvals?org_id=...&status=pending`은 대기 중인 항목을 보여 줘요. 위험도에 따라 무엇을 묻는지는 [자율성과 승인](/guide/autonomy)을 참고하세요.

### 실행 취소하기

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API는 실행과 함께 202로 응답하고, 워커가 약 2초 안에 실행(과 그 실행이 시작한 도우미 실행)을 멈춰요. 그러면 실행은 `run.cancelled` 이벤트로 끝나요. 이미 끝난 실행을 취소하면 409 `run_finished`로 응답해요.

## 라이브러리

봇이 만든 것 중 다시 열어 볼 수 있는 모든 것(페이지, 사진, 동영상, 소리, 문서, 보관한 파일)은 **창작물**이며 라이브러리에 표시돼요. 워크스페이스의 창작물을 최신순으로 나열하세요.

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

`kind`(`page`, `image`, `video`, `audio`, `document`, `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` 또는 `q`의 검색어로 걸러요. `sort=opened`는 최근에 연 순서로 나열해요. `limit`은 1~100이에요(기본값 40).

하나를 읽으려면 `GET /v1/creations/{id}`를 쓰세요. 바이트는 `GET /v1/creations/{id}/content`(사진, 동영상, 소리. 바이트 범위 하나를 지원해요)에서, 카드 그림은 `has_cover`가 true일 때 `/cover`에서, 문서의 PDF는 `has_preview`가 true일 때 `/preview`에서 받아요.

`PATCH`로 볼 수 있는 사람을 바꾸세요.

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility`는 `private`, `workspace`(모든 멤버) 또는 `public`(링크가 있는 누구나)이에요. 공개 링크는 이 응답의 `public_url`에만 담겨요. 다시 공개로 바꾸면 새 링크가 생기고 이전 링크는 더 이상 작동하지 않아요. 같은 `PATCH`로 이름을 바꾸고(`title`), 고정하고(`pinned`), 프로젝트에 넣을 수도 있어요(`project_id`). `DELETE`는 즉시 숨기고, `POST /v1/creations/{id}/restore`로 30일 안에 되살릴 수 있어요.

공개 링크는 서버의 페이지 주소에서 스크립트 없이 읽기 전용 뷰어로 열려요. 사진, 동영상, 소리, PDF는 페이지 안에서 보이고, 그 밖의 파일은 다운로드돼요.

## 채팅 내보내기와 공유하기

채팅을 Markdown(기본값)이나 JSON으로 다운로드하세요. 내가 볼 수 있는 내용만 담겨요.

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

공개 읽기 전용 링크를 만들어요.

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

채팅을 시작한 사람이나 그 봇을 관리하는 사람만 공유할 수 있어요. 다시 공유하면 새 링크가 생겨요. `{"public": false}`는 링크를 끄고 `{"url": null}`을 돌려줘요. 기기의 개인 데이터가 담긴 채팅은 409 `chat_private`로 응답해요.

## 반응

앱에서처럼 메시지에 이모지 하나로 반응해요. 한 사람은 메시지 하나에 반응 하나만 남길 수 있고, 다른 이모지를 고르면 기존 반응이 바뀌어요.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

같은 경로에 `DELETE`를 보내면 내 반응을 취소해요. `GET …/messages/$MESSAGE/reactions`는 모든 반응을 사람이나 봇의 이름, 사진과 함께 나열해요. `GET /v1/conversations/{id}/thread`의 각 메시지에는 이모지별로 묶어 많은 순으로 정렬한 `reactions`가 있고, `users`에는 처음 20명이 담겨요.

반응은 실행을 시작하지 않아요. 봇은 다음에 그 채팅에서 일할 때 반응을 봐요. 오류: 텍스트가 정확히 이모지 하나가 아니면 400 `invalid_emoji`, 도구 단계처럼 사람이 읽지 않는 메시지면 400 `not_reactable`, 404 `message_not_found`, 분당 60회를 넘게 바꾸면 429 `rate_limited`예요. 채팅을 지켜보는 앱은 그 채팅의 Realtime 토픽에서 `message_reaction` 브로드캐스트를 받아요.

## 둘러보기

[API 레퍼런스](/api/)는 엔드포인트를 태그별로 묶어요. 주요 그룹:

| 영역 | 경로 |
| --- | --- |
| 워크스페이스, 멤버, 초대, 설정 | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| 봇과 봇의 기억 | `/v1/bots`, `/v1/bots/{id}/...` |
| 채팅과 실행 | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| 루틴, 티켓, 지켜보기 | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| 컴퓨터 | `/v1/computers`, `/v1/local-devices` |
| 라이브러리와 페이지 | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| 연결과 모델 키 | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| 스킬과 플러그인 | `/v1/skills`, `/v1/plugins` |
| 사용량과 결제 | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| 인스턴스 소유자 | `/v1/admin/...` |

## 따라 하기: 셸에서 봇과 채팅하기

`curl`과 `jq`로 지금까지의 내용을 모두 엮어 봐요. 서버 계정과 사용할 수 있는 봇이 필요해요.

**1. 로그인해요.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. 워크스페이스와 봇을 찾아요.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. 대화를 시작해요.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. 메시지를 보내요.** API는 시작한 실행과 함께 202로 응답해요.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

응답에는 `message_id`와 `conversation_id`도 있어요. 봇이 이미 이 대화에서 일하고 있었다면 `joined`가 `true`이고 `run_id`는 그 실행이에요. 봇은 다음 단계 전에 내 메시지를 읽어요.

**5. 실행을 스트리밍**하고 답장이 도착하는 대로 출력해요.

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. 결과를 확인해요.** `GET /v1/runs/{id}`는 실행의 상태, 토큰, 비용, 오류를 돌려주고, `GET /v1/conversations/{id}/thread`는 대화의 메시지를 오래된 순으로 돌려줘요.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## 제한

| 항목 | 제한 |
| --- | --- |
| 요청 | 기본값은 사용자 또는 IP 주소별 분당 120회(`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255자, 24시간 보관 |
| 메시지 `text` | 100,000자 |
| 메시지당 첨부 파일 | 10 |
| 페이지당 실행 이벤트 | 1,000(기본값 500) |
| 페이지당 라이브러리 항목 | 100(기본값 40) |
| 페이지당 채팅 메시지 | 500 |
| 새 공개 라이브러리 링크 | 워크스페이스당 하루 20개 |
| 그룹 채팅의 봇 | 10 |

## 관련 문서

- [API 레퍼런스](/api/): 모든 엔드포인트와 스키마
- [Dart SDK](/develop/sdk): 로그인과 `watchRun`을 갖춘 타입 지정 클라이언트
- [CLI](/develop/cli): 터미널에서 쓰는 같은 API
- [웹훅](/develop/webhooks): 다른 서비스에서 루틴 시작하기
- [에이전트 간 통신(A2A)](/develop/a2a): 워크스페이스 API 키로 봇 호출하기
- [호스팅 MCP](/guide/mcp): AI 앱에서 봇 쓰기
