# AI 앱을 Casama에 연결하기(MCP)

Casama는 MCP 서버라서 Claude, ChatGPT, Gemini CLI, Cursor 같은 AI 앱과 기타 MCP 클라이언트가 내 봇 목록을 보고, 봇에게 일을 맡기고, 결과를 읽을 수 있어요. 다른 AI 앱에서 작업하다가 자기 컴퓨터, 기억, 도구를 갖춘 Casama 봇에게 일의 일부를 맡기고 싶을 때 쓰세요.

연결하는 방법은 두 가지예요.

| | 호스팅, URL로 연결 | 로컬, stdio로 연결 |
| --- | --- | --- |
| 주소 | `https://<your Casama API>/mcp`(Streamable HTTP) | `@casama/mcp`의 `casama-mcp` 명령 |
| 이럴 때 좋아요 | URL만 받는 앱: 웹과 모바일 AI 앱, 사용자 지정 커넥터 | 데스크톱 코딩 도구 |
| 로그인 | OAuth 또는 워크스페이스 API 키 | `casama login` 세션 또는 `CASAMA_TOKEN` |
| 범위 | 워크스페이스 하나 | 내가 속한 모든 워크스페이스 |

두 방법 모두 같은 도구를 제공하며, 어느 쪽이든 봇의 승인, 동작 규칙, 예산이 그대로 적용돼요.

Casama 위에서 무언가를 만들고 있나요? [문서 도구](#docs-tools-for-building-on-casama)를 쓰면 코딩 에이전트가 로그인 없이 이 문서와 API 레퍼런스를 검색할 수 있어요.

이 페이지는 AI 앱이 Casama를 쓰는 방법을 다뤄요. 봇이 다른 MCP 서버를 도구로 쓰게 하려면 [연결](/guide/connections)을 참고하세요.

<ReelEmbed id="i1" />

## 내 주소 찾기

1. **설정 → 워크스페이스 설정**을 열고 **고급**을 여세요.
2. **AI 앱 연결** 아래에서 주소를 복사하세요.

주소는 내 API 주소 뒤에 `/mcp`를 붙인 형태예요. 예: `https://api.example.com/mcp`. 자체 호스팅에서는 `PUBLIC_API_URL`로 알릴 주소를 정할 수 있고, 정하지 않으면 Casama는 요청이 들어온 주소를 써요.

## AI 앱에 Casama 추가하기

Casama Cloud의 주소는 `https://api.casama.ai/mcp`예요. 내 서버라면 [내 주소](#find-your-address)를 쓰세요. 아래의 모든 앱은 OAuth로 로그인해요. [OAuth로 호스팅 연결](#hosted-with-oauth-recommended)에서처럼 Casama에서 워크스페이스를 고르고 **허용**을 탭하면 돼요.

| 앱 | 추가하는 곳 |
| --- | --- |
| Claude(claude.ai와 데스크톱 앱) | **Settings → Connectors → Add custom connector**. 이름(Casama)과 주소를 입력한 뒤 **Connect**를 누르세요. |
| ChatGPT | **Settings → Apps → Advanced settings**에서 개발자 모드를 켠 다음, 주소와 OAuth 로그인으로 앱을 만드세요. |
| Gemini(Gemini 앱) | Gemini 앱 설정에서 **Developer Mode**를 켠 다음, 주소로 원격 MCP 서버를 추가하세요. [Gemini에서 Casama 쓰기](#use-casama-in-gemini)를 참고하세요. |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini` 또는 `gemini mcp add --transport http casama https://api.casama.ai/mcp`. 그다음 `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`를 실행한 다음 `/mcp`로 로그인하세요. |
| VS Code(Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | `~/.cursor/mcp.json`의 `mcpServers` 아래에 주소를 `"url"`로 추가하세요. |

이 앱들이 업데이트되면서 메뉴 이름이 바뀔 수 있어요. "connectors", "apps", "MCP servers"를 찾아보세요. OAuth로 로그인할 수 없는 앱은 [API 키](#hosted-with-an-api-key)를 쓸 수 있어요.

이런 요청으로 시험해 보세요.

- "내 Casama 봇 목록 보여 줘."
- "리서치 봇한테 5인 빵집에 맞는 CRM 세 개를 비교해서 표로 달라고 해 줘."
- "내 Casama 봇 중에 내 승인을 기다리는 단계 있어?"

## OAuth로 호스팅 연결(권장)

1. AI 앱에서 사용자 지정 커넥터나 원격 MCP 서버를 추가하고 주소를 입력하세요.

   ```text
   https://api.example.com/mcp
   ```

2. 앱이 Casama의 로그인을 알아서 찾아 스스로 등록하고, 브라우저에서 Casama를 열어요.
3. 앱이 Casama를 쓰려고 한다는 화면에서 **워크스페이스**를 고르고 **허용**(또는 **거부**)을 탭하세요.
4. **완료되었어요. AI 앱으로 돌아갈 수 있어요.**가 보이면 앱으로 돌아가세요.

앱은 그 워크스페이스 하나에서만 나로서 동작해요. 액세스 토큰은 1시간 동안 유효해요. 앱은 60일 동안 유효하고 쓸 때마다 새로 바뀌는 갱신 토큰으로 액세스 토큰을 갱신해요. 연결 기록은 워크스페이스의 감사 로그에 남아요.

## API 키로 호스팅 연결

OAuth를 지원하지 않는 앱이나 스크립트에는 키를 쓰세요. 키는 소유자와 관리자가 만들어요.

1. **설정 → 워크스페이스 설정 → 고급 → AI 앱 연결**을 여세요.
2. **새 API 키**를 탭하고 **이름**을 입력한 뒤 **만들기**를 탭하세요.
3. 키를 복사하세요(`ksk_`로 시작해요). 다시 표시되지 않아요.

키는 그 워크스페이스에서만, 키를 만든 사람으로서 동작해요. 언제든 그곳에서 취소할 수 있어요. 그 사람이 워크스페이스를 떠나도 키나 OAuth 연결은 작동을 멈춰요.

Cursor(`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

사용자 지정 헤더가 있는 Streamable HTTP를 지원하는 클라이언트라면 모두 같은 방식으로 작동해요.

## stdio로 로컬 연결

로컬 서버는 내 컴퓨터에서 실행되며 Casama CLI와 같은 로그인을 써요. `@casama/mcp`는 공식 MCP Registry에도 `ai.casama/casama`로 등록되어 있어서, 레지스트리를 탐색하는 도구라면 거기서 추가할 수 있어요.

1. CLI로 로그인하세요.

   ```sh
   casama login
   ```

2. 도구에 서버를 추가하세요. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   JSON 설정을 받는 모든 도구:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| 환경 변수 | 하는 일 |
| --- | --- |
| `CASAMA_API_URL` | 내 Casama API. 기본값: `casama config`의 주소, 없으면 `https://api.casama.ai`. |
| `CASAMA_TOKEN` | CLI에 저장된 세션 대신 쓸 액세스 토큰 |
| `CASAMA_CONFIG_DIR` | CLI에 저장된 세션과 설정을 찾을 위치 |
| `CASAMA_DOCS_URL` | 문서 도구가 문서를 읽는 곳. 기본값: `https://docs.casama.ai` |

CLI 세션을 쓰면 서버가 필요할 때 로그인을 갱신해요. [CLI](/develop/cli)를 참고하세요.

## 도구

**읽기**는 도구가 읽기만 한다는 뜻이에요. **변경**은 Casama 안의 무언가를 바꿀 수 있다는 뜻이고, **동작**은 Casama 밖의 행동으로 이어질 수 있다는 뜻이에요. 각 도구는 자신이 어느 쪽인지 AI 앱에 알려 주므로, 앱은 변경하거나 동작하는 도구를 부르기 전에 내게 물어볼 수 있어요.

| 도구 | 종류 | 하는 일 |
| --- | --- | --- |
| `list_workspaces` | 읽기 | 내가 속한 워크스페이스와 내 역할 |
| `list_bots` | 읽기 | 워크스페이스의 봇과 상태. 워크스페이스 slug, 이름, id를 선택적으로 받아요. |
| `ask_bot` | 동작 | 봇(이름이나 id로)에게 메시지를 보내고 실행이 끝나거나, 실패하거나, 승인이 필요해질 때까지 기다려요. 답장, 사용한 도구, 비용, 대화 id와 실행 id를 돌려줘요. 스레드를 이어 가려면 `conversation_id`를, 덜 기다리려면 `wait_seconds`(5–120)를 넘기세요. 그러면 아직 일하는 봇은 실행 id와 함께 "still working"이라고 답하고, 끝나면 알림을 받아요. 봇은 자기 컴퓨터와 연결된 앱을 쓸 수 있으며, 위험한 단계는 승인을 기다려요. |
| `get_run` | 읽기 | 실행의 상태와 비용, 최근 이벤트(도구 호출, 출력, 오류) |
| `react_to_message` | 변경 | 메시지에 이모지 하나로 반응하거나 내 반응을 취소해요(`remove`). `message_id`가 없으면 대화에서 봇의 최근 답장에 반응해요. 👍나 👎는 답장이 도움이 됐는지 봇에게 알려 줘요. |
| `what_needs_me` | 읽기 | 나를 기다리는 것들: 승인, 직접 조작 요청, 제안. 각각 Casama에서 여는 링크가 함께 있어요 |
| `list_approvals` | 읽기 | 워크스페이스에서 승인을 기다리는 동작 |
| `decide_approval` | 동작 | 대기 중인 동작을 승인하거나 거절해요. 봇은 곧바로 계속하거나 그 단계를 건너뛰어요. Gemini는 결정하지 않고 대신 승인 링크를 받아요([이유](#use-casama-in-gemini)). |
| `list_routines` | 읽기 | 봇의 루틴과 일정, 다음 실행 시각. 봇을 선택적으로 받아요. |
| `run_routine` | 동작 | 이름이나 id로 루틴을 지금 시작해요. 1분 안에 다시 시도해도 두 번 시작되지 않도록 `request_id`를 넘기세요. 결과는 예약된 실행처럼 Casama로 와요. |
| `list_sites` | 읽기 | 자체 주소로 웹에 게시된 페이지와 호스트, 상태 |
| `list_domains`, `get_domain` | 읽기 | 연결하거나 구입한 도메인: 각 도메인이 보여 주는 사이트, 상태, 추가할 DNS 레코드와 현재 DNS 값 |
| `check_domain` | 변경 | 도메인의 DNS와 인증서를 지금 확인해요(관리자) |
| `connect_domain` | 변경 | 워크스페이스가 소유한 도메인을 연결하고, 원하면 게시된 사이트에 연결해요. 추가할 레코드를 알려 줘요(관리자) |
| `search_domains` | 읽기 | 사용 가능 여부와 가격이 담긴 도메인 이름. 구입은 사람만 앱에서 할 수 있어요. |
| `list_packs` | 읽기 | 워크스페이스에 설치된 팩 |
| `preview_pack` | 읽기 | GitHub나 플러그인 디렉터리의 팩이 추가할 내용과 설치할 커밋 |
| `install_pack` | 변경 | 미리 본 커밋으로 팩을 설치해요. 시크릿은 앱에서만 추가하며, MCP로는 절대 추가하지 않아요. |

두 서버 모두 [문서 도구](#docs-tools-for-building-on-casama)도 제공하며, 로컬 서버에는 `check_plugin`과 `gallery_search`도 있어요.

`ask_bot`은 `wait_seconds`를 넘기지 않으면 최대 10분까지 기다려요. 봇에게 승인이 필요하면 결과에 `waiting_approval`이 표시돼요. Casama 앱에서 승인하거나, 워크스페이스가 허용하면 `decide_approval`로 승인하세요.

## Casama 위에서 만들기 위한 문서 도구

Casama 위에서 무언가를 만드는 사람과 그 코딩 에이전트를 위해 `https://api.casama.ai/mcp/docs`에 문서 전용 서버가 있어요. 로그인이 필요 없고 어떤 계정도 볼 수 없어요. 자체 호스팅 서버에도 `/mcp/docs`에 같은 서버가 있으며, 그 서버와 함께 배포된 문서를 읽어요.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| 도구 | 하는 일 |
| --- | --- |
| `search_docs` | 키워드로 이 문서를 검색해 가장 잘 맞는 섹션을 주소와 함께 돌려줘요 |
| `read_doc` | 경로(`/develop/plugins`)나 주소로 페이지 하나를 마크다운으로 돌려줘요. 섹션 하나만 보려면 `section`을 넘기세요. |
| `list_doc_pages` | 모든 페이지와 제목, 주소 |
| `get_api_operation` | operationId(`sendMessage`), `METHOD /path` 또는 키워드로 [HTTP API](/develop/api)를 찾아 매개변수, 요청 본문, 응답을 타입으로 보여 줘요 |
| `check_plugin` | 로컬 서버 전용: Casama가 설치할 때와 같은 방식으로 [플러그인](/develop/plugins) 폴더를 검사해요 |
| `gallery_search` | 로컬 서버 전용: [갤러리](https://gallery.casama.ai)에서 바로 쓸 수 있는 스킬, 앱, 루틴, 봇, 플러그인, 스타터 세트, 테마를 검색해서, 에이전트가 직접 만들기 전에 있는 걸 다시 쓰게 해요 |

로컬 서버에도 이 도구들이 있어요. 로그인 없이 이 도구들만 실행하려면:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

에이전트가 Casama를 배우는 다른 방법은 [AI 에이전트와 만들기](/develop/agents)를 참고하세요.

## AI 앱의 승인 허용

기본적으로 연결된 앱은 봇의 동작을 승인하거나 거절할 수 없어요. 그래서 봇이 자기 위험한 단계를 그 일을 요청한 앱을 통해 승인받을 수 없어요.

이걸 바꾸려면 소유자나 관리자가 **설정 → 워크스페이스 설정 → 고급 → AI 앱 연결**을 열고 **AI 앱의 승인 허용**을 켜세요.

| 연결 | `decide_approval` 사용 가능 여부 |
| --- | --- |
| OAuth 또는 API 키 | **AI 앱의 승인 허용**이 켜져 있을 때만 |
| 내 로그인을 쓰는 로컬 stdio | 네, 앱과 같아요 |
| Gemini(Google의 연결된 앱 로그인) | 절대 안 돼요. Casama의 승인 링크를 받아요 |

어느 쪽이든 위험도가 높은 단계는 여전히 멈추고 결정을 기다려요. [자율성, 승인, 동작 규칙](/guide/autonomy)을 참고하세요.

## Gemini에서 Casama 쓰기

Gemini는 위의 앱들처럼 OAuth로 Casama에 로그인해요. Google의 로그인은 자체 연결된 앱 주소(`oauth-redirect.googleusercontent.com`)를 거쳐 돌아오고, Casama는 **허용** 화면에서 Gemini를 알려진 앱으로 표시해요. 지금은 Gemini 앱의 **Developer Mode**로 Casama를 직접 추가할 수 있어요.

1. Gemini 앱 설정에서 Developer Mode를 켜세요.
2. `https://api.casama.ai/mcp`(또는 [내 주소](#find-your-address))로 원격 MCP 서버를 추가하세요.
3. Gemini가 요청하면 Casama에 로그인하고 워크스페이스를 고른 뒤 **허용**을 탭하세요.

그다음 이렇게 물어보세요.

- "@Casama 리서치 봇한테 출시 목록에 뭐가 남았는지 물어봐 줘"
- "@Casama 내가 확인해야 할 거 있어?"
- "Casama에서 아침 브리핑 실행해 줘"

승인은 Casama에 머물러요. Gemini는 나를 기다리는 항목의 목록을 볼 수 있지만, [AI 앱의 승인 허용](#allow-approvals-from-ai-apps)이 켜져 있어도 `decide_approval`은 Gemini를 위해 결정하지 않아요. 대신 Casama에서 승인을 여는 링크로 답하고, 거기서 내가 검토해요. Gemini도 다른 앱처럼 [연결된 앱](#see-and-disconnect-connected-apps)에서 연결을 해제할 수 있어요.

## 연결된 앱이 볼 수 있는 것

연결된 앱은 한 워크스페이스에서 나로서, 위의 [도구](#tools)를 통해서만 동작해요. Casama 앱과 같은 규칙을 거치므로 내가 앱에서 접근할 수 있는 것에만 접근해요. 어떤 도구도 연결의 시크릿을 읽거나, 무언가를 구입하거나, 결제 정보를 바꾸지 않으며, `decide_approval`은 소유자나 관리자가 [허용](#allow-approvals-from-ai-apps)하지 않으면 거부돼요. 앱이 읽은 내용으로 무엇을 하는지는 그 앱의 개인정보 처리방침을 따라요. [개인정보 보호와 보안](/guide/privacy)과 [casama.ai/privacy](https://casama.ai/privacy)를 참고하세요.

## 연결된 앱 보기와 연결 해제

**설정 → 워크스페이스 설정**을 열고 **고급**을 연 다음 **연결된 AI 앱**을 찾으세요. 로그인으로 연결한 앱이 마지막 사용 시각과 함께 나열돼요. 소유자와 관리자는 워크스페이스에서 모든 사람의 연결된 앱과 각각 누가 연결했는지 볼 수 있어요.

앱 옆의 **연결 해제**를 탭하세요. 그 앱은 즉시 워크스페이스에 접근할 수 없게 돼요. 다음 요청은 거부되고 로그인도 갱신할 수 없어요. 다시 쓰려면 앱에서 다시 연결하세요. 앱 안에서 Casama를 제거해도 접근이 끝나요.

API 키는 **AI 앱 연결**에서 취소하는 즉시 작동을 멈추며, 워크스페이스를 떠나면 내가 만든 모든 연결이 끊겨요. 문의: [support@casama.ai](mailto:support@casama.ai).

## 제한 사항

- 로컬 서버에는 Node.js 20 이상이 필요해요.
- OAuth 연결과 API 키는 2단계 로그인으로 인정되지 않아요. 관리자에게 2단계 로그인을 요구하는 워크스페이스에서는 멤버 권한만 받아요.
- **AI 앱 연결** 섹션은 소유자와 관리자에게만 보여요.
- OAuth 로그인은 리디렉션 주소가 `https`나 `localhost`인 앱만 받아요.

## 디렉터리

Casama는 [공식 MCP 레지스트리](https://registry.modelcontextprotocol.io/)에 `ai.casama/casama`로 등록되어 있고, 이 레지스트리를 읽는 디렉터리에도 있어요.

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## 관련 문서

- [연결](/guide/connections)
- [자율성, 승인, 동작 규칙](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [AI 에이전트와 만들기](/develop/agents)
- [외부 에이전트와 대화하기(A2A)](/develop/a2a)
