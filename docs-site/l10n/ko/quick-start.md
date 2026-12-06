# 빠른 시작

로그인하고 첫 봇에게 작업을 맡기세요. 15분 정도 걸려요.

Casama는 Casama Cloud에서, 또는 내 컴퓨터나 서버에서 실행돼요. 대부분은 Casama Cloud로 시작해요.

앱이나 [app.casama.ai](https://app.casama.ai)에서 [Casama Cloud](https://casama.ai/download)를 시작하고 [5단계](#_5-meet-your-first-bot)로 건너뛰세요. Telegram에서 [@casama_ai_bot](https://t.me/casama_ai_bot)에게 메시지를 보내거나, **get@casama.app**으로 이메일을 보내거나, [Messenger](https://m.me/1539129842611601)에서 Casama에게 메시지를 보내면 아무것도 설치하지 않고 시작할 수도 있어요. [채팅 앱](/guide/chat-apps)을 참고하세요.

<ReelEmbed id="k4" />

## 1. 또는 내 서버 운영하기

한 사람의 개인 용도는 무료이며, 업무용은 [라이선스](/self-hosting/licenses)가 필요해요. 하나를 고르세요.

- **내 컴퓨터에서:** casama.ai에서 받은 Mac 앱이나 Windows 또는 Linux 앱의 로그인 화면에서 **이 Mac에서 실행**(**이 컴퓨터에서 실행**)을 고르세요. [내 컴퓨터에 설치하기](/self-hosting/desktop)를 참고하세요. 설정이 2~4단계를 대신해 줘요.
- **서버에서:** `casama selfhost install --domain casama.example.com`(또는 `--local`)을 실행하세요. [서버에 설치하기](/self-hosting/server)를 참고하세요.

## 2. 클라이언트 설치하기

- **앱**: iOS, iPadOS, Android, macOS, Windows, Linux, 웹. Mac에서 봇이 내 Mac을 쓰거나 Mac에서 서버를 실행하게 하려면 Mac App Store 대신 [casama.ai/download](https://casama.ai/download)에서 앱을 받으세요. [어떤 Mac 앱을 받아야 하는지](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store)를 참고하세요.
- **CLI**: `brew install stackwares/tap/casama`를 실행하거나, [릴리스 페이지](https://github.com/casama-ai/casama-releases/releases)에서 바이너리를 다운로드하세요. [CLI](/develop/cli)를 참고하세요.

## 3. 내 서버에 로그인하기

**앱에서:**

1. **시작하기**를 탭하세요.
2. **다른 옵션**을 탭한 뒤 현재 서버를 보여 주는 버튼(**서버:** 뒤에 주소)을 탭하세요. 서버 주소(예: `https://casama.example.com`, 또는 `--local`이 출력한 주소)를 입력하고 **연결**을 탭하세요.
3. **이메일로 계속하기** → **대신 비밀번호 사용** → **처음이신가요? 계정 만들기**를 탭하고 이메일과 비밀번호를 입력하세요.

서버의 첫 계정이 서버의 소유자가 돼요.

::: info 이메일 링크, Google, Apple
이메일로 받은 링크로 로그인하려면 서버가 이메일을 보낼 수 있어야 하고, Google과 Apple 로그인은 서버에 설정돼 있어야 해요. 새 서버에는 둘 다 없으므로 비밀번호로 시작하세요. [설정](/self-hosting/configuration)을 참고하세요.
:::

**CLI에서:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. 모델 추가하기

봇에게는 모델이 필요해요. Casama Cloud에서는 이미 모델이 있어요. 내 서버에서는 **설정** → **모델 키**를 열고 다음 중 하나를 고르세요.

- 이미 결제하고 있는 ChatGPT 플랜을 쓰려면 **ChatGPT로 계속하기**. 데스크톱 앱이나 CLI의 `casama credential chatgpt`가 필요해요.
- OpenRouter, OpenAI, Anthropic, Google, xAI는 **키 추가**.
- Ollama, LM Studio, vLLM이 제공하는 로컬 모델은 **키 추가** → **OpenAI 호환 서버**. 서버가 닿을 수 있는 주소를 쓰세요. 자체 호스팅 서버에서는 `localhost`가 아니라 모델이 있는 머신의 네트워크 주소이며, `OUTBOUND_ALLOW_CIDRS`로 허용해야 해요([설정](/self-hosting/configuration) 참고). 로컬 모델 호출에는 비용이 들지 않아요.

CLI에서:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. 첫 번째 봇 만나기

처음 로그인하면 앱이 **봇이 나를 어떻게 부를까요?**라고 물은 뒤, 내 이름을 딴 워크스페이스와 Casama라는 개인 봇을 만들고 그 채팅을 열어요. 이것이 봇의 **일반** 대화이며, 빠른 질문, 브리핑, 봇의 제안이 여기에 올라와요. 채팅은 비어 있는 상태로 시작하며, **앱 연결하기** 타일과 탭할 수 있는 시작 요청 몇 개가 있어요. 직접 설정하고 싶나요? 워크스페이스가 만들어지는 동안 **직접 설정**을 고르세요.

첫 봇에는 먼저 말 걸기가 켜져 있어요. 매일 아침 브리핑을 보내고, 낮 동안 도울 수 있는 일을 찾아 내가 수락하거나 닫을 수 있는 제안으로 보여 줘요. [루틴과 트리거](/guide/routines#check-ins)를 참고하세요.

CLI에서:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. 실제 일 맡기기

컴퓨터가 필요한 작업을 시켜 보세요.

> GitHub에서 별이 가장 많은 Rust 웹 프레임워크 5개를 찾아서 최신 릴리스를 비교하고, 표로 `frameworks.md`에 저장해 줘.

봇의 컴퓨터를 열어 일하는 모습을 지켜보세요. 봇이 위험한 일을 하려 하면 채팅과 알림에 승인 요청이 나타나요. 위의 표, 보고서, 사진, 사이트처럼 봇이 만든 것은 [라이브러리](/guide/library)에 보관돼요.

::: tip 잘 되고 있나요?
Casama는 오픈 소스예요. 도움이 된다면 [GitHub에서 별](https://github.com/casama-ai/casama)을 눌러 다른 사람들도 찾을 수 있게 해 주세요.
:::

## 다음 단계

- 도구 연결하기: [앱과 연결](/guide/connections)
- 일정에 맞춰 실행하기: [루틴과 트리거](/guide/routines)
- 스스로 할 수 있는 일 정하기: [자율성과 승인](/guide/autonomy)
- 팀 초대하기: [워크스페이스와 팀](/guide/workspaces)
- Slack, Teams, Telegram 등에서 만나기: [채팅 앱](/guide/chat-apps)
- 코딩 도구에서 쓰기: [AI 앱 연결](/guide/mcp)
