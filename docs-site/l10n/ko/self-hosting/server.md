# 서버에 설치하기

Docker가 있는 Linux 서버, 홈 서버, Mac에서 Casama를 실행하세요. GitHub의 자체 호스팅 릴리스에는 설치에 필요한 모든 것이 들어 있어요. compose 파일, Caddy·게이트웨이·검색 설정, `install.sh`, 그리고 모든 이미지를 고정하는 `images.env`예요. GitHub 계정이나 레지스트리 로그인은 필요 없어요.

서버가 작동하려면 먼저 라이선스가 있어야 해요. 개인 라이선스는 무료예요. [라이선스](/self-hosting/licenses)를 참고하세요.

<ReelEmbed id="i3" />

## 요구 사항

| 항목        | 최소 사양                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| OS          | Docker Engine이 있는 Linux. 체험용으로는 Docker Desktop이 있는 macOS도 돼요.                                      |
| Docker      | Docker Compose v2(`docker compose`)가 있는 Docker Engine. 내 사용자가 `docker`를 실행할 수 있어야 해요.           |
| 도구       | `bash`, `openssl`, `curl`, `tar`                                                                        |
| CPU와 RAM | 컴퓨터 몇 대를 동시에 돌리려면 vCPU 4개와 RAM 8 GB. 실행 중인 컴퓨터 하나당 RAM 약 2 GB를 잡으세요.             |
| 디스크        | 40 GB 이상. 이미지는 약 2.5 GB를 내려받고 압축을 풀면 약 10 GB를 차지하며, 나머지는 홈 폴더와 스냅샷이 써요.                      |
| 도메인      | 공개 서버라면 머신을 가리키는 DNS 이름(예: `casama.example.com`).               |
| 인터넷    | 이미지를 내려받고 `api.casama.ai`에서 라이선스를 갱신하기 위한 외부 HTTPS 연결.                           |

머신의 메모리가 약 8 GB보다 적으면 컴퓨터가 안정적으로 시작되지 않을 수 있어서 설치 프로그램이 경고해요.

### 포트

| 포트            | 프로토콜  | 용도                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP와 Let's Encrypt 인증서 확인                            |
| 443             | TCP       | HTTPS: API와 Supabase                                           |
| 3478            | UDP, TCP  | 실시간 화면용 TURN 릴레이                                              |
| 8790            | TCP       | 페이지를 별도 도메인 대신 포트로 제공할 때의 페이지      |
| 127.0.0.1:3001  | TCP       | Grafana(monitoring 프로필), 루프백 인터페이스에서만          |

공개 서버라면 방화벽에서 80, 443, 3478(UDP와 TCP)을 여세요. `--local`이면 다른 머신에서 접속할 수 있어야 할 것이 없어요. `--lan`이면 HTTP 포트(실시간 화면을 쓰려면 3478도)를 로컬 네트워크에만 여세요. 도메인이나 열린 포트 없이 휴대폰에서 `--local` 서버를 쓰려면 [휴대폰에서 내 서버 사용하기](/self-hosting/remote-access)를 참고하세요.

### 도메인과 TLS

`--domain`을 쓰면 Caddy가 처음 시작할 때 그 이름의 인증서를 요청해요. 설치하기 전에 다음을 확인하세요.

- 도메인의 A(또는 AAAA) 레코드가 서버를 가리키는지,
- 80과 443 포트에 인터넷에서 접속할 수 있는지.

머신 앞에서 다른 프록시가 이미 TLS를 처리한다면 [다른 프록시 뒤에서 실행하기](/self-hosting/configuration#behind-another-proxy)를 참고하세요.

## CLI로 설치하기

[`casama` CLI](/develop/cli)를 설치한 다음, 다음 중 하나를 실행하세요.

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

이 명령은 최신 릴리스를 내려받아 확인하고, 새 비밀 값으로 `.env`를, 고정된 이미지로 `images.env`를 기록한 뒤, 이미지를 가져와 스택을 시작하고 응답할 때까지 기다려요. 소스 코드 사본은 필요 없어요.

### 로컬 네트워크에서 접속하기(`--lan`)

`--local` 서버는 실행 중인 머신에서만 응답해요. 같은 네트워크의 다른 기기(휴대폰, 다른 컴퓨터)에서 쓰려면 `--lan`으로 설치하거나, 기존 `--local` 설치에서 `--lan`으로 다시 실행하세요.

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

그러면 서버가 모든 네트워크 인터페이스에서 접속을 받고, 주소는 `http://<LAN address>[:port]`가 돼요. 명령이 끝나면 이 주소를 출력해요. 다른 기기의 앱에 이 주소를 입력하세요. 키와 데이터는 그대로 유지돼요.

::: warning 일반 HTTP
`--lan`은 로컬 네트워크에서 일반 HTTP로 제공해요. 같은 네트워크에 있는 누구나 로그인 페이지에 접근할 수 있고, 트래픽은 암호화되지 않아요. 신뢰하는 네트워크에서만 쓰세요. 그 밖의 경우에는 도메인(`--domain`)이나 [원격 접속](/self-hosting/remote-access)을 쓰세요.
:::

`--lan`은 CLI 옵션이에요. `--domain`과 함께 쓸 수 없고, 이미 https 주소가 있는 서버에는 거부돼요.

## install.sh로 설치하기

최신 릴리스는 항상 파일 하나에 나와 있어요: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. 이 파일에는 버전, 번들 주소(`bundle_url`), SHA-256(`bundle_sha256`)이 들어 있어요.

1. 매니페스트를 읽으세요.

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. `bundle_url`에 있는 `casama-selfhost-<version>.tar.gz` 파일을 내려받으세요.

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. 다음 명령이 `bundle_sha256`과 같은 값을 출력하는지 확인하세요.

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. 압축을 풀고, 새 폴더로 이동해 설치 프로그램을 실행하세요.

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

그 폴더를 보관하세요. `.env`에는 서버의 키가, `images.env`에는 실행 중인 버전이 기록되어 있어요.

::: warning `.env` 백업하기
`.env`에는 저장 데이터 암호화용 서버 키(`CONTENT_ENCRYPTION_KEY`, AWS KMS를 설정하지 않은 경우)와 서버의 인스턴스 id가 들어 있어요. 키가 없으면 암호화된 데이터를 읽을 수 없어요.
:::

| 옵션 | 설명 |
| --- | --- |
| `--domain <name>` | 자동 HTTPS가 적용된 `https://<name>`의 공개 서버 |
| `--local` | 이 머신 전용, 일반 HTTP |
| `--http-port <n>` | HTTP용 호스트 포트(기본값 `80`) |
| `--license-key <key>` | 처음부터 쓸 라이선스 키. 없으면 서버가 설정 모드로 시작해요 |
| `--with-desktop` | 실시간 화면에 필요한 데스크톱 컴퓨터 이미지도 가져와요. 용량이 더 커요 |
| `--monitoring` | Prometheus와 Grafana를 추가해요 |
| `--search` | SearXNG를 추가해 봇이 검색 키 없이 웹을 검색할 수 있게 해요 |
| `--backups` | 매일 암호화된 외부 백업을 추가해요. [운영](/self-hosting/operations#off-site-backups)을 참고하세요 |
| `--behind-proxy` | TLS가 터널이나 다른 프록시에서 끝나요. `--domain`이 필요해요 |
| `--turn-host <name>` | `--domain`과 다를 때 실시간 화면에 쓰는 이름이나 IP |
| `--admin-email <list>` | 쉼표로 구분한 인스턴스 관리자 이메일 |
| `--settings <file>` | 파일의 `KEY=VALUE` 줄을 `.env`에 합쳐요 |
| `--no-start` | 시작하지 않고 `.env`를 기록하고 이미지를 가져와요 |

`./install.sh --help`로도 목록을 볼 수 있어요. 다시 실행해도 `.env`가 유지되므로 데이터, 키, 인스턴스 id가 그대로 남아요.

### `--local`과 `--domain` 비교

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| 주소             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | 없음                                    | 자동(Caddy를 통한 Let's Encrypt)       |
| 접속할 수 있는 사람    | 이 머신                            | 도메인에 접속할 수 있는 누구나               |
| 가입 허용 목록   | 사용 가능(훅이 Docker 네트워크로 실행돼요) | 사용 가능                             |
| 실시간 화면 TURN 호스트 | `localhost`                             | 해당 도메인                                    |

## 이미지 확인하기

모든 이미지는 [cosign](https://docs.sigstore.dev)으로 서명되어 있어요. `images.env`가 각 이미지를 다이제스트로 고정하므로, 스택은 릴리스에 나온 그대로를 실행해요.

## 첫 로그인과 인스턴스 소유자

새 서버에서 처음 만든 계정이 **인스턴스 소유자**가 돼요. 소유자는 설정에서 관리 콘솔을 쓸 수 있어요. 관리 콘솔에서 각 서비스의 상태를 보고, 워크스페이스를 관리하고, 업데이트를 확인할 수 있어요.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

관리 콘솔은 5분 동안 활동이 없을 때, 앱이 백그라운드로 갈 때, 콘솔을 나갈 때 잠겨요. **지금 잠그기**를 누르면 바로 잠겨요. 계정 비밀번호나 이메일로 받은 일회용 코드(이메일 코드에는 SMTP가 필요해요)로 잠금을 해제하며, 2단계 로그인을 쓰는 계정은 인증 앱 코드도 입력해요. 앱의 나머지 부분은 로그인 상태를 유지해요. 관리자 변경은 새로 로그인해서 확인하라고 요청하며, 최대 45초에 한 번이에요.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

비밀번호 외에도 콘솔 잠금을 해제하고 변경을 확인하는 방법이 세 가지 있어요.

- iPhone, iPad, Android 앱과 casama.ai나 Mac App Store에서 받은 Mac 앱의 **화면 잠금**. 패스키나 비밀번호로 잠금을 해제하면 앱이 설정을 제안해요(또는 **관리 → 보안**을 쓰세요). 기기는 보안 칩 안에 Face ID, Touch ID, 지문, 기기 암호나 비밀번호를 거쳐야만 작동하는 키를 만들어요. 이 키로 서버의 일회용 챌린지에 서명하고, 서버는 키의 공개 부분으로 확인해요. 개인 키는 기기를 절대 떠나지 않아요. 기기 목록은 **관리 → 보안**에서 보고 제거할 수 있어요. Apple 서명 없이 직접 빌드한 Mac 앱은 이런 키를 보관할 수 없어서 이 방법을 제공하지 않아요.
- 앱이 패스키를 쓸 수 있는 곳(웹, 그리고 패스키가 `casama.ai`용인 서버의 iPhone 및 Android 앱)에서는 **패스키로 확인**: Face ID, 지문, 기기 암호 확인 한 번이면 돼요.
- **관리 → 보안**에서 설정하는 6자리 **관리자 PIN**. 기기가 아니라 서버에 솔트를 더한 해시로 보관되며, 이미 로그인한 기기를 확인하는 데만 쓰여요. 뻔한 PIN(000000, 123456, 121212 등)은 거부돼요. 연속으로 다섯 번 틀리면 PIN이 꺼지고 이메일이 와요. 그 뒤에 새로 설정하세요. PIN을 설정, 변경, 제거하거나 휴대폰을 추가하려면 이미 설정된 휴대폰의 Face ID, 패스키, 비밀번호가 필요하며, PIN으로는 할 수 없어요.

인증 앱이 있는 계정에서도 이 방법들은 각각 두 단계를 모두 거친 것으로 쳐요. 서버는 로그인한 세션에 확인 기록을 남기고(`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey`, `/v1/admin/checks/pin`), 그 세션에 한해서만 새로 로그인한 것으로 봐요. 대체 수단은 비밀번호이며, 2단계 로그인 계정이라면 인증 앱 코드가 이어져요.

API는 이와 별도로 관리자 읽기에는 최근 5분 이내, 변경에는 최근 1분 이내의 로그인을 요구하고, 인증 앱이 있는 계정이라면 2단계 코드도 요구해요. 토큰을 새로 고쳐도 이 시간은 늘어나지 않으므로, 콘솔을 계속 쓰고 있어도 가끔 다시 확인을 요청해요. 같은 1분 확인이 관리자 봇의 작업 승인, 인스턴스 소유자로서 스캔 로그인 코드 만들기, 갤러리 요청 변경에도 적용돼요. API와 CLI 호출자는 `admin_reauthentication_required`나 `admin_confirmation_required`(HTTP 403)를 받으면 다시 인증해야 해요. 사용자 지정 인증 훅은 서명된 `amr` 인증 방법과 타임스탬프, `aal` 클레임을 유지해야 해요. 증명이 빠지면 토큰이 방금 발급되었더라도 거부돼요. 설정에서 콘솔을 찾을 때 쓰는 소유자 전용 개요는 일반 세션으로도 계속 볼 수 있고, 인스턴스 집계 수치는 잠금을 해제하지 않아도 보여요.

1. Casama 앱을 열고 내 서버를 가리키게 하세요(다음 섹션 참고).
2. 이메일과 비밀번호로 계정을 만드세요.
3. 라이선스를 받으세요. [라이선스 받기](#get-your-license)를 참고하세요.
4. 모델 키(또는 로컬 모델 엔드포인트)를 추가하고 첫 번째 봇을 만드세요.

새 서버는 이메일을 보내지 않으므로 비밀번호로 시작하세요. 이메일 로그인 링크에는 [SMTP](/self-hosting/configuration#email)가 필요해요. 이메일 확인을 켜기 전까지 새 계정은 자동으로 확인돼요.

소유자를 직접 지정하려면 설치 폴더의 `.env`에 `INSTANCE_ADMIN_EMAILS`를 쉼표로 구분한 이메일 목록으로 설정한 뒤 `casama selfhost up`을 실행하세요.

## 라이선스 받기

라이선스가 생기기 전까지 새 서버는 설정 모드예요. 로그인하고, 상태를 확인하고, 라이선스를 입력할 수 있어요. 아직 그 밖의 기능은 작동하지 않아요.

- **Personal:** 서버에 연결된 Casama 앱을 열고 무료 개인 라이선스를 요청하면 Casama 계정으로 로그인하거나, 서버에서 `casama selfhost license personal`을 실행하세요.
- **Business 또는 체험:** 받은 키를 입력하세요.

[라이선스](/self-hosting/licenses)를 참고하세요.

## 앱과 CLI 연결하기

**앱에서**(iOS, iPadOS, Android, macOS, Windows, Linux):

1. 로그인 화면에서 **추가 옵션**을 탭하세요.
2. 현재 서버가 표시된 **서버** 칩을 탭하세요.
3. 서버 주소(예: `https://casama.example.com`)를 입력하고 **연결**을 탭하세요.

앱이 주소를 기억해요. 서버에 연결할 수 없으면 오류 화면에서 **다른 서버 사용**도 제안해요.

**CLI로:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

전역 `--api` 옵션으로 명령 하나에만 주소를 넘기거나(`casama --api https://casama.example.com login --email you@example.com`) `CASAMA_API_URL`을 설정할 수도 있어요.

## 프로덕션 보안 강화

### 컴퓨터에 gVisor 사용하기

gVisor(`runsc`)는 각 컴퓨터에 자체 커널 경계를 줘요. Linux 호스트에 설치하고 Docker에 등록한 다음(gVisor 문서 참고), Docker 목록에 나오는지 확인하세요.

```sh
docker info | grep -i runsc
```

처음 설치할 때는 자동으로 적용돼요. 기존 설치에서는 직접 설정하세요.

1. 설치 폴더의 `.env`에 `SANDBOX_RUNTIME=runsc`를 설정하세요.
2. `casama selfhost up`을 실행하세요.

새 컴퓨터는 gVisor로 시작해요. 실행 중인 컴퓨터는 절전했다가 깨어날 때까지 기존 런타임을 유지해요.

gVisor가 없으면 컴퓨터는 Docker 기본 런타임(runc)과 함께 다른 보호 장치를 써요. 루트가 아닌 사용자, 읽기 전용 루트 파일 시스템, 권한(capabilities) 없음, `no-new-privileges`, 컴퓨터별 네트워크, 이그레스 프록시, 리소스 제한이에요.

### 컴퓨터를 두 번째 호스트에서 실행하기

공개 서버라면 신뢰할 수 없는 코드와 Docker 소켓을 데이터가 있는 머신과 분리하세요. 감독자, 이그레스 프록시, TURN 릴레이를 두 번째 호스트에서 실행하고, API와 워커가 사설 네트워크나 WireGuard로 그 호스트를 가리키게 하세요. [컴퓨터를 별도 호스트에서 실행하기](/self-hosting/operations#run-computers-on-a-separate-host)를 참고하세요.

### 방화벽

- 들어오는 연결은 80/tcp, 443/tcp, 3478(UDP와 TCP)만 허용하세요. 8790/tcp는 페이지를 포트로 제공할 때만 허용하세요.
- Grafana는 루프백 인터페이스에 두고 SSH 터널로 접속하세요.
- 감독자(8788), API 내부 포트(8787), Postgres는 절대 인터넷에 노출하지 마세요.
- Docker로 공개한 포트는 일부 호스트 방화벽(예: ufw)을 우회해요. 다른 머신에서 위의 포트만 응답하는지 확인하세요.

### 기타 확인 사항

- 페이지를 별도 도메인에서 제공해 봇의 페이지가 Casama와 출처를 공유하지 않게 하세요. [페이지](/self-hosting/configuration#core-and-urls)를 참고하세요.
- 이메일 확인을 켜고 [SMTP](/self-hosting/configuration#email)를 설정하세요.
- `DISABLE_SIGNUP`이나 [가입 허용 목록](/self-hosting/configuration#sign-ups-and-allowlists)으로 가입할 수 있는 사람을 제한하세요.
- [암호화된 백업](/self-hosting/operations#back-up-your-server)을 설정하고 머신 밖으로 복사하세요.
- 워크스페이스 콘텐츠에 [저장 데이터 암호화](/self-hosting/configuration#encryption-keys)를 고려하세요.
- `COMPUTER_HOST_MEMORY_GB`를 머신이 감당할 수 있는 숫자로 유지하세요. [서버 용량](/self-hosting/operations#server-capacity)을 참고하세요.

## 이번 릴리스에 없는 것

Kubernetes용 Helm 차트는 이후 릴리스에서 제공할 예정이에요. 지금 서버 설치는 Docker Compose 방식이에요.

## 관련 문서

- [자체 호스팅](/self-hosting/)
- [라이선스](/self-hosting/licenses)
- [업데이트 및 롤백](/self-hosting/updates)
- [설정](/self-hosting/configuration)
- [운영](/self-hosting/operations)
- [문제 해결](/self-hosting/troubleshooting)
