---
description: "Casama 소개: 자체 샌드박스 Linux 컴퓨터, 기억, 일정을 갖추고 위험한 일 전에는 먼저 묻는 오픈 소스 AI 팀원(봇)."
---

# Casama란

Casama는 채팅을 닫은 뒤에도 계속 일하는 AI 팀원, 즉 봇을 제공해요. 봇마다 자체 지침, 기억, 스킬, 샌드박스 Linux 컴퓨터가 있어요. 조사하고, 글을 쓰고, 코딩하고, 웹을 탐색하고, 일정에 따라 작업을 실행하며, 위험한 일을 하기 전에는 먼저 물어요. Casama Cloud에서 쓰거나, 내 모델 키로 내 컴퓨터나 서버에서 실행하고, 모든 플랫폼의 앱, 터미널, 채팅 앱, AI 코딩 도구에서 봇을 만나세요.

이 페이지에서는 주요 개념을 설명해요. 직접 써 보려면 [빠른 시작](/quick-start)으로 가거나, [검색 가능한 전체 기능 목록](https://casama.ai/features)을 둘러보세요.

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## 주요 개념

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### 워크스페이스

**워크스페이스**에는 봇, 채팅, 연결, 모델 키가 들어 있어요. 개인용과 팀용처럼 여러 워크스페이스에 속할 수 있어요. 워크스페이스의 모든 사람에게는 무엇을 바꿀 수 있는지 정하는 역할(소유자, 관리자, 멤버)이 있어요. [워크스페이스와 팀](/guide/workspaces)을 참고하세요.

### 봇

**봇**은 다음을 갖춘 팀원이에요.

- **지침**: 봇이 누구이고 어떻게 일하는지. 내가 쓰거나, 페르소나에서 시작하거나, 짧은 설정 인터뷰에서 봇이 직접 제안해요.
- **모델**: 키가 있는 어떤 모델이든(로컬 모델이나 ChatGPT 플랜 포함). 하나를 쓸 수 없을 때를 위한 대체 모델도 있어요. Casama Cloud에서는 Casama가 모델을 골라요.
- **기억**: 일하면서 저장하고 나중 채팅에서 떠올리는 사실과 선호.
- **스킬**: 자주 하는 작업을 위한 재사용 가능한 지침. 관련 있을 때 불러와요.
- **컴퓨터**: 파일, 코드, 웹 작업을 위한 봇 전용 샌드박스 컴퓨터.
- **한도**: 자율성 수준, 예산, 쓸 수 있는 도구.

[봇과 모델](/guide/bots)을 참고하세요.

### 채팅과 실행

봇과는 **채팅**에서 대화해요. 봇마다 나와 나누는 주 대화가 하나 있는데, **일반**이라고 해요. 빠른 질문, 아침 브리핑, 루틴 결과, 봇의 제안이 여기에 올라와요. 더 큰 작업은 자체 **주제**를 가지며, 끝나면 일반에 한 줄 결과를 올려요. [봇과 채팅하기](/guide/chat)를 참고하세요.

봇이 메시지, 일정, 웹훅에서 무언가를 맡을 때마다 **실행**이 시작돼요. 실행은 일련의 단계예요. 모델이 생각하고, 도구를 호출하고, 결과를 읽고, 답해요. 모든 단계가 실행 타임라인에 기록되므로 봇이 무엇을 했고, 비용이 얼마였고, 왜 그랬는지 볼 수 있어요. 실행은 재시작에도 살아남아요. 실행 중에 서버가 멈추면 마지막으로 끝난 단계부터 이어 가요.

### 도구와 위험

봇은 **도구**로 일해요. 셸 명령, 파일, 브라우저, 기억, 앱 연결, MCP 서버 등이에요. 모든 도구에는 위험 수준(낮음, 보통, 높음)이 있어요. 봇의 **자율성** 설정이 어떤 동작을 스스로 하고 어떤 동작이 내 **승인**을 기다릴지 정해요. 승인 요청은 앱에서 푸시 알림과 함께, 그리고 Telegram과 Slack에서는 채팅의 버튼으로 와요. [자율성과 승인](/guide/autonomy)을 참고하세요.

### 컴퓨터

봇은 저마다 **컴퓨터**에서 일해요. 셸, 파일, 브라우저, 그리고 선택적으로 전체 데스크톱을 갖춘 격리된 Linux 컴퓨터예요. 컴퓨터는 쉬고 있을 때 절전 상태가 되고, 모든 것이 그대로인 채로 깨어나요. 실시간으로 지켜보고, 직접 조작하고, 파괴적인 명령 전에 만든 체크포인트를 복원할 수 있어요. 봇은 내가 지켜보는 동안 휴대폰, Mac, Linux 컴퓨터의 Casama 앱 안에서 바로 웹을 탐색하거나, 데스크톱 앱을 통해 내 컴퓨터에서 일할 수도 있어요. [컴퓨터](/guide/computers), [앱 내 브라우저](/guide/in-app-browser), [내 컴퓨터](/guide/companion)를 참고하세요.

### 루틴과 먼저 말 걸기

**루틴**은 내가 없어도 실행을 시작해요. 일정에 따라, 웹훅이 도착할 때, 회의 전후에, 메시지가 들어올 때, 휴대폰이 어딘가에 도착했다고 알릴 때예요. 루틴은 특정 날짜에, 또는 일정 횟수를 실행한 뒤 멈출 수 있어요.

**먼저 말 걸기**로 봇이 먼저 연락할 수 있어요. 아침 브리핑을 보내고, 낮 동안 연결된 메일과 캘린더를 살펴보고, 할 수 있는 일을 **실행하기**와 **나중에** 버튼이 있는 제안으로 보내요. 첫 봇에는 켜져 있고, 급하지 않은 알림은 방해 금지 시간(기본값 22:00부터 07:00까지)이 끝날 때까지 기다려요. [루틴과 트리거](/guide/routines)와 [알림 관리](/guide/attention)를 참고하세요.

### 라이브러리와 프로젝트

사이트와 게임, 보고서, 문서, 사진, 동영상, 소리처럼 봇이 건네는 모든 것은 버전, 검색, 공유 링크와 함께 **라이브러리**에 보관돼요. **프로젝트**는 하나의 작업을 한데 모아요. 그 채팅, 계획, 할 일, 그리고 그 작업을 위해 만든 것이에요. 라이브러리의 사이트는 Casama의 사이트 도메인이나 내 도메인의 자체 주소로 웹에 올릴 수 있어요. [라이브러리](/guide/library), [프로젝트와 티켓](/guide/projects), [사이트와 도메인](/guide/sites-and-domains)을 참고하세요.

### 앱 밖에서

봇이 무엇을 하는지 알려고 Casama 창을 앞에 띄워 둘 필요가 없어요. 답장이 준비되면 푸시로 알려 줘요. 일하는 봇은 Mac의 노치와 메뉴 막대, 휴대폰 잠금 화면의 실시간 현황이나 Android 실시간 알림에 표시되며, 거기서 멈추거나 요청에 응답할 수 있어요. Chrome용 Casama는 지금 보고 있는 페이지로 봇을 데려와요. [알림 관리](/guide/attention), [노치와 메뉴 막대의 봇](/guide/notch), [잠금 화면의 봇](/guide/lock-screen), [Chrome용 Casama](/guide/chrome)를 참고하세요.

### 연결

**연결**로 봇이 다른 도구를 쓸 수 있어요. GitHub, Notion, Slack, Google 같은 기본 제공 앱, 회의록 앱, 모든 MCP 서버, 플러그인, 채팅 앱, 비밀번호 관리자, 내 기기예요. 시크릿은 금고에 저장되며 모델에게 절대 보이지 않아요. [앱과 연결](/guide/connections)을 참고하세요.

## Casama를 실행하는 방법

| 옵션 | 설명 |
| --- | --- |
| **자체 호스팅** | 내 컴퓨터나 서버에서 전체 스택을 실행해요. 한 사람의 개인 용도는 무료이고, 업무용은 유료 라이선스가 필요해요. 엔진은 비공개이며 서명된 컨테이너 이미지로 설치돼요. [자체 호스팅](/self-hosting/)을 참고하세요. |
| **Casama Cloud** | [casama.ai](https://casama.ai)의 호스팅 서비스예요. 무료 플랜, 그다음 Plus(월 US$15), Pro(US$49), Max(US$99)가 있고 크레딧으로 결제돼요. 선택 사항이에요. [사용량, 예산, 플랜](/guide/usage)을 참고하세요. |
| **Casama Link** | 자체 호스팅 서버를 Casama Cloud 계정에 연결해요. 무료: 도메인이나 열린 포트 없이 휴대폰에서 닿을 수 있는 `https://k7qm2xfd9abc.casama.link` 같은 주소, QR 코드 스캔으로 로그인, 스토어 앱의 알림. 유료: 내 서버를 위한 Casama Cloud의 컴퓨터와 모델 크레딧. [휴대폰에서 내 서버 쓰기](/self-hosting/remote-access)와 [Casama Link](/guide/casama-link)를 참고하세요. |

## 쓰는 곳

- iOS, iPadOS, Android, macOS, Windows, Linux, 웹용 **앱**.
- 터미널과 스크립트를 위한 **`casama` CLI**. [CLI](/develop/cli)를 참고하세요.
- **채팅 앱**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, 이메일, SMS. 봇에게 Linear나 Jira 이슈를 할당하면 그 이슈를 처리해요. [채팅 앱](/guide/chat-apps)을 참고하세요.
- **음성**: 앱의 실시간 통화와 전화. [음성과 통화](/guide/voice)를 참고하세요.
- MCP를 통한 **AI 앱과 코딩 도구**. [AI 앱 연결](/guide/mcp)을 참고하세요.
- 내 소프트웨어를 위한 **HTTP API**와 **Dart SDK**. [HTTP API](/develop/api)를 참고하세요.

## 전체 구조

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- **API**는 요청을 처리하고, 내가 누구인지 확인하고, 작업을 대기열에 넣어요.
- **워커**는 봇을 실행해요. 모델을 호출하고, 도구를 실행하고, 모든 단계를 기록해요. 실행은 지속되므로, 충돌이 나도 마지막으로 끝난 단계부터 다시 시작해요.
- **Postgres**는 모든 것을 저장하며, 모든 테이블에 행 수준 보안이 적용돼 있어 한 워크스페이스가 다른 워크스페이스의 데이터를 절대 읽을 수 없어요. 실시간 업데이트는 Realtime을 통해 앱에 전달돼요.
- **샌드박스 감독자**는 컴퓨터를 시작하고 멈춰요. Docker(또는 다른 컴퓨터 제공업체)에 접근할 수 있는 유일한 부분이에요. 컴퓨터는 사설 주소와 클라우드 메타데이터 주소를 막는 이그레스 프록시를 통해서만 인터넷에 닿아요.

전체 그림은 [Casama의 구조](/develop/architecture)를 참고하세요.

## 오픈 소스

Casama는 오픈 소스예요. Casama의 앱, `computerd`, SDK, CLI, MCP 서버는 오픈 소스(AGPL-3.0과 Apache-2.0)이며, 봇이 무엇을 할 수 있는지 정하는 모든 것, 즉 안전 규칙, 봇의 컴퓨터, 그 네트워크 보호 장치도 마찬가지예요. Casama Cloud는 오픈 소스가 아닌 Casama Engine에서 실행돼요. 코드는 [GitHub](https://github.com/casama-ai/casama)에 있으며, 기여를 환영해요.

## 관련 문서

- [빠른 시작](/quick-start)
- [자체 호스팅](/self-hosting/)
- [Casama에 기여하기](/develop/contributing)
- [자주 묻는 질문](/faq)
