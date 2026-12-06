# 내 컴퓨터에 설치하기

Casama 데스크톱 앱은 클릭 한 번으로 내 컴퓨터에서 서버를 실행할 수 있어요. 터미널이 필요 없어요. 개인 라이선스는 한 사람의 개인 용도라면 무료이고, 업무용으로 쓰려면 [비즈니스 라이선스](/self-hosting/licenses)가 필요해요.

<ReelEmbed id="i3b" />

## 이 기능을 쓸 수 있는 앱

| 앱 | 이 컴퓨터에서 실행 |
| --- | --- |
| [casama.ai/download](https://casama.ai/download)에서 받은 Mac 앱 | 예 |
| Windows 데스크톱 앱 | 예 |
| Linux 데스크톱 앱 | 예 |
| Mac App Store | 아니요 |
| iPhone, iPad, Android, 웹 | 아니요. 이 앱들은 내 서버에 연결해서 써요. [휴대폰에서 내 서버 사용하기](/self-hosting/remote-access)를 참고하세요 |

## 필요한 것

- **Docker.** Mac이나 Windows에서는 Docker Desktop(Windows는 WSL 2 사용), Linux에서는 Compose v2가 있는 Docker. 앱이 설치를 도와줘요.
- **약 10 GB의 여유 디스크 공간.** 처음 내려받는 양은 약 2.5 GB이고, 압축을 풀면 이미지가 약 10 GB를 차지해요. 봇의 파일은 시간이 지나면서 더 늘어나요.
- **8 GB 이상의 메모리.** 실행 중인 컴퓨터 하나당 약 2 GB를 잡으세요.
- 무료 개인 라이선스를 위한 **Casama 계정**.
- **모델:** 내 제공업체 키, 또는 Ollama처럼 직접 실행하는 모델.

## 설정하기

1. 앱을 여세요. 로그인 화면에서 **이 Mac에서 실행**(Windows와 Linux에서는 **이 컴퓨터에서 실행**)을 선택하세요.
2. **Docker.** 앱이 Docker를 찾아요. 없으면 설치 프로그램을 안내해 줘요. Docker가 실행되면 설정이 계속돼요.
3. **서버.** 앱이 최신 자체 호스팅 릴리스를 내려받고, 설정과 새 비밀 값을 기록하고, 이미지를 가져와 서버를 시작해요. 처음 시작할 때는 몇 분 걸려요.
4. **라이선스.** Casama 계정으로 로그인해 무료 개인 라이선스를 받으세요. 비즈니스 키가 있다면 대신 입력하세요.
5. **계정과 모델.** 이 서버에서 쓸 계정을 만든 다음, 모델 키나 로컬 모델 주소를 추가하세요.
6. **휴대폰(선택 사항).** [Casama Link](/self-hosting/remote-access)를 켜고 휴대폰으로 코드를 스캔하세요.

서버는 이 컴퓨터에서만 접속을 받아요. 필요한 포트가 사용 중이면 앱이 다른 포트를 골라요.

Linux에서 Docker는 실행되지만 내 사용자가 쓸 수 없다면 `sudo usermod -aG docker $USER`를 실행한 뒤 로그아웃했다가 다시 로그인하세요.

## 대신 터미널에서 실행하기

CLI로도 같은 릴리스를 설치해요.

```sh
casama selfhost install --local
```

모든 단계는 [서버에 설치하기](/self-hosting/server)를 참고하세요.

## 최신 상태로 유지하기

앱은 매일 새 릴리스를 확인해요. **업데이트**를 누르면 백업한 뒤 새 버전을 설치하고, 새 버전이 제대로 시작되지 않으면 이전 버전으로 돌아가요. [업데이트 및 롤백](/self-hosting/updates)을 참고하세요.

## 관련 문서

- [자체 호스팅](/self-hosting/)
- [라이선스](/self-hosting/licenses)
- [휴대폰에서 내 서버 사용하기](/self-hosting/remote-access)
- [외부로 전송되는 정보](/self-hosting/what-goes-home)
- [문제 해결](/self-hosting/troubleshooting)
