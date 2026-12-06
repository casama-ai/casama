# AI 에이전트로 개발하기

Claude Code, Codex, Cursor 같은 코딩 에이전트로 Casama 위에서 개발한다면, 아래 자료를 에이전트에게 주세요. 추측하지 않고 실제 문서와 API를 바탕으로 답할 수 있어요. 모든 옵션은 무료이고 Casama 계정도 필요 없어요.

| 항목 | 에이전트가 얻는 것 | 설정 방법 |
| --- | --- | --- |
| [에이전트 키트](#the-agent-kit) | 플러그인, API, A2A, 봇 템플릿, 갤러리, Casama 저장소를 위한 스킬과 문서 서버 | Claude Code에서 명령어 한 줄 |
| [문서 서버(MCP)](#the-docs-server) | 문서 검색, 모든 페이지 읽기, 모든 API 작업 조회 | URL 하나 |
| [마크다운 문서](#docs-as-markdown) | `llms.txt`, 모든 페이지의 마크다운 사본, OpenAPI 문서 | 필요 없음 |
| [갤러리](#check-the-gallery-first) | 직접 만들기 전에 재사용할 수 있는 스킬, 앱, 루틴, 봇, 플러그인, 테마 | `gallery_search` 또는 일반 JSON |
| [스타터 프로젝트](#starter-projects) | `AGENTS.md`가 포함된, 시작점이 되는 플러그인, 스킬, 봇, 루틴 | `casama init` |
| [플러그인 검사기](#check-a-plugin) | Casama가 설치할 때 실행하는 것과 같은 검사 | `npx @casama/plugin-check` |
| [TypeScript 클라이언트](/develop/typescript) | 모든 API 경로에 대한 타입이 지정된 호출 | `npm i @casama/client` |

## 에이전트 키트

에이전트 키트는 작업별 스킬 모음과 문서 서버로 이루어져 있어요. 스킬마다 그 작업에 필요한 정확한 형식, 제한, 단계가 담겨 있고, 에이전트는 작업에 필요할 때만 스킬을 불러와요.

| 스킬 | 용도 |
| --- | --- |
| `casama-overview` | Casama가 무엇인지, 주요 개념, 문서 위치, 다음에 불러올 스킬 |
| `casama-plugin` | [플러그인](/develop/plugins) 작성, 검사, 게시 |
| `casama-api` | [HTTP API](/develop/api) 호출: 로그인, 봇과 채팅, 실행 따라가기, 승인, [웹훅](/develop/webhooks), SDK, CLI |
| `casama-a2a` | [A2A](/develop/a2a)로 봇 공개하기 또는 외부 에이전트 호출하기 |
| `casama-bot-template` | [봇 템플릿](/develop/bot-templates), [파일로 다루는 루틴과 스킬](/develop/workspace-files) |
| `casama-gallery` | [갤러리](https://gallery.casama.ai)에 앱, 스킬, 스타터 봇, 루틴 아이디어, 플러그인, 테마 추가하기 |
| `casama-sites` | 페이지를 고유 주소의 [사이트](/guide/sites-and-domains)로 게시하고, 도메인을 연결하고, DNS 레코드와 상태 확인하기 |
| `casama-contribute` | Casama 자체를 수정하기. [Casama에 기여하기](/develop/contributing)도 참고하세요. |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor 등 다른 도구:** [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills)의 폴더를 도구가 스킬을 읽는 위치(Codex라면 `~/.codex/skills`)에 복사하고, 아래 문서 서버를 추가하세요.

**Casama 봇:** 이 키트는 Casama 플러그인이기도 해요. 봇 설정의 **플러그인**에 `https://github.com/casama-ai/casama/tree/main/agent-kit`을 붙여 넣으세요.

## 문서 서버

`https://api.casama.ai/mcp/docs`는 문서 도구를 갖춘 MCP 서버(Streamable HTTP)예요. 로그인이 필요 없고 어떤 계정도 볼 수 없어요.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor(`~/.cursor/mcp.json`)와 JSON으로 설정하는 다른 도구:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| 도구 | 하는 일 |
| --- | --- |
| `search_docs` | 키워드로 문서를 검색하고 가장 잘 맞는 섹션을 돌려줘요 |
| `read_doc` | 페이지 하나 또는 그 페이지의 한 섹션을 마크다운으로 |
| `list_doc_pages` | 모든 페이지와 각 페이지의 제목, 주소 |
| `get_api_operation` | operationId(`sendMessage`), `METHOD /path`(`POST /v1/routines`) 또는 키워드로 API 작업을 찾아, 매개변수, 요청 본문, 응답을 타입으로 보여 줘요 |

로컬 서버 `npx -y @casama/mcp`에는 같은 도구에 더해 `check_plugin`과 `gallery_search`가 있고, 로그인하면 내 봇과 함께 쓰는 도구도 생겨요. `--docs-only`로 실행하면 로그인 없이 돌아가요. [AI 앱 연결하기](/guide/mcp#docs-tools-for-building-on-casama)를 참고하세요.

자체 호스팅 서버도 함께 배포된 문서를 바탕으로 `/mcp/docs`에서 응답해요.

## 마크다운 문서

| 주소 | 내용 |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | 모든 페이지의 색인과 한 줄 요약, 마크다운 링크([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | 모든 페이지를 마크다운으로: 주소에 `.md`를 붙이세요. 예: [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | 모든 페이지를 파일 하나에, 약 600KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | OpenAPI 3.1 형식의 HTTP API. 내 서버는 자기 버전을 `/openapi.json`에서 제공해요. |

모든 페이지 상단의 버튼으로도 같은 일을 직접 할 수 있어요. **Copy page**는 페이지의 마크다운을 복사하고, **Open in Claude**와 **Open in ChatGPT**는 그 페이지를 읽는 채팅을 시작해요.

## 먼저 갤러리 확인하기

에이전트가 새 스킬, 봇, 루틴, 플러그인, 스타일을 만들기 전에 [갤러리](https://gallery.casama.ai)부터 찾아보게 하세요. 누군가 이미 만들어 두었을 수 있고, 갤러리 항목은 검사를 마친 상태라 바로 추가할 수 있어요.

- **MCP:** `npx -y @casama/mcp`의 `gallery_search` 도구는 일반 단어와, 원하면 검색할 종류(`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`)를 받아요. 가장 잘 맞는 항목을, 각 항목이 접근할 수 있는 것, 필요한 것, 항목 페이지와 함께 돌려줘요.
- **터미널:** `casama gallery search "summarize unread email"`을 실행하거나, `casama init --from-gallery bot/<id>`(또는 `plugin/<id>`)로 봇이나 플러그인에서 시작하세요. [CLI](/develop/cli#the-gallery-gallery)를 참고하세요.
- **일반 JSON**, 로그인 필요 없음:

| 파일 | 내용 |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | 테마, 색 구성표, 배경화면, 스킬 |
| [`apps.json`](https://gallery.casama.ai/apps.json) | 봇이 연결할 수 있는 앱 |
| [`bots.json`](https://gallery.casama.ai/bots.json) | 스타터 봇 |
| [`routines.json`](https://gallery.casama.ai/routines.json) | 루틴 아이디어 |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | 검토를 마친 플러그인(각각 특정 커밋에 고정) |
| [`sets.json`](https://gallery.casama.ai/sets.json) | 함께 쓰면 좋은 항목을 묶은 스타터 세트 |
| [`authors.json`](https://gallery.casama.ai/authors.json) | 작성자와 작성자의 항목 |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | 위 모든 파일의 SHA-256. `manifest.sig`에 Ed25519로 서명돼 있어요 |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | 항목별 사용자 수, 인기 항목, 실행 완료 비율. `<type>/<id>`를 키로 해요. 작은 숫자는 제외돼요. |

각 항목에는 **Casama에서 열기** 버튼이 있는 `https://gallery.casama.ai/i/<type>/<id>/` 페이지가 있어요. 항목 형식은 [갤러리 카탈로그 형식](/develop/gallery-format)에 있어요.

Casama 안의 봇도 똑같이 해요. 누군가 봇에게 스킬이나 앱이 없는 일을 요청하면, 봇이 갤러리를 검색해서 맞는 항목을 **추가** 버튼이 있는 카드로 제안해요.

## 스타터 프로젝트

[CLI](/develop/cli)는 Casama의 검사를 이미 통과하는 시작점을 만들어 줘요.

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

각 프로젝트에는 코딩 에이전트에게 형식 규칙, 작업 검사 방법, 문서 위치를 알려 주는 `AGENTS.md`가 들어 있어요. `init`은 로그인이 필요 없고, `--force`를 넘기지 않는 한 파일을 덮어쓰지 않아요.

저장소의 예제에도 이 파일이 있어요: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin), [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## 플러그인 검사하기

```sh
npx @casama/plugin-check . --strict
```

누군가 플러그인을 설치할 때 Casama가 실행하는 코드를 그대로 실행하고, Casama가 플러그인을 거부할 상황이면 1로 종료해요(`--strict`를 쓰면 무언가를 건너뛸 상황에서도 그래요). 에이전트는 변경할 때마다 이 검사를 실행하고 보고된 문제를 고칠 수 있어요. CI에서는 [플러그인](/develop/plugins#check-your-plugin)에 설명된 대로 GitHub Action을 쓰세요.

## 에이전트와 함께 일하는 요령

- 계획을 세우기 전에 `casama-overview`를 먼저 불러오거나 `llms.txt`를 읽으라고 하세요.
- 스킬, 봇, 루틴, 플러그인을 만들기 전에 갤러리부터 검색하게 하세요.
- API 작업을 할 때는 요청 본문을 기억에 의존해 쓰지 말고, 작업마다 `get_api_operation`으로 찾아보게 하세요. API는 버전마다 바뀌지만, OpenAPI 문서는 거짓말을 하지 않아요.
- 내 서버를 가리키게 하세요. 로컬 MCP 서버는 `CASAMA_API_URL`을 읽고, 내 서버의 `/openapi.json`은 그 서버가 실행하는 내용을 정확히 설명해요.
- 플러그인이라면 플러그인 검사를 작업 흐름에 넣으세요. 작성하고, 검사하고, 고친 다음 커밋하세요.

## 관련 문서

- [HTTP API](/develop/api)
- [플러그인](/develop/plugins)
- [AI 앱 연결하기(MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [TypeScript 클라이언트](/develop/typescript)
