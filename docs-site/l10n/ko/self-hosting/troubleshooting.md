# 문제 해결

내 Casama 서버를 운영하면서 겪을 수 있는 문제를 증상, 원인, 해결 방법 순서로 정리했어요. 대부분 다음 두 명령으로 시작해요.

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

인스턴스 소유자는 설정 → 관리 콘솔에서 각 서비스의 상태도 확인할 수 있어요.

## 라이선스

### "license_required"

**원인:** 서버에 아직 라이선스가 없어서 설정 모드예요.

**해결:** 서버에 연결된 앱에서 Casama 계정으로 로그인해 개인 라이선스를 받거나, 비즈니스 키를 입력하세요. 서버에서는 `casama selfhost license personal`을 실행하면 개인 라이선스를 받아요. [라이선스](/self-hosting/licenses)를 참고하세요.

### "license_expired"

**원인:** 라이선스가 만료된 지 14일이 넘어서 새 봇 실행이 멈췄어요. 데이터는 그대로 있어서 읽고, 내보내고, 백업할 수 있어요.

**해결:** 개인 키나 체험 키가 갱신될 수 있도록 서버가 `api.casama.ai`에 접속할 수 있는지 확인하거나, 새 키를 입력하세요.

### "license_seats"

**원인:** 멤버를 더 추가하려면 좌석이 더 필요해요. 개인 라이선스는 멤버 1명이에요.

**해결:** 좌석이 충분한 [비즈니스 라이선스](/self-hosting/licenses#business)를 받거나 멤버를 제거하세요.

### 라이선스 갱신이 멈췄어요

**원인:** 서버가 `api.casama.ai`에 접속할 수 없거나, 라이선스가 옮겨졌어요. 다른 컴퓨터에서 개인 라이선스를 받으려고 로그인한 경우예요.

**해결:** 외부 HTTPS 연결을 확인하세요. 이 서버를 다시 쓰려면 이 서버에서 개인 라이선스를 받으세요. 라이선스가 다시 옮겨져요.

## 설치

### "Docker is not running (or this user cannot use it)" 메시지

**원인:** Docker 데몬이 실행되지 않았거나, 내 사용자가 쓸 권한이 없어요.

**해결:** Docker를 시작하세요(`sudo systemctl start docker` 또는 Docker Desktop 열기). Linux에서는 내 사용자를 `docker` 그룹에 추가하고(`sudo usermod -aG docker $USER`) 로그아웃했다가 다시 로그인한 뒤, `docker info`로 확인하세요.

**Mac 앱의 안내 설정**(이 Mac에서 Casama 설정)에서는 Docker 단계가 `docker info`가 응답할 때까지 기다려요. 1분 넘게 기다린다면:

- 메뉴 막대에서 Docker의 고래 아이콘을 찾아보세요. 고래가 움직임을 멈추면 Docker가 준비된 거예요.
- Docker가 약관 동의 창을 보여 주면 먼저 그것부터 끝내세요. Docker 로그인은 선택 사항이에요.
- 터미널에서 `docker info`를 실행하세요. 서버 버전이 출력되면 앱에서 **다시 확인**을 누르세요. 오류가 출력되면 Docker 메뉴에서 Docker를 종료하고 다시 연 뒤 고래를 기다리세요.
- OrbStack과 Colima도 돼요. 시작한 뒤 `docker info`가 응답하는지 확인하세요.

### "Docker Compose v2 is needed" 메시지

**원인:** 예전 `docker-compose`(v1)만 설치되어 있거나 Compose가 아예 없어요.

**해결:** `docker compose version`이 작동하도록 Docker Compose 플러그인을 설치한 뒤 설치 프로그램을 다시 실행하세요.

### "Couldn't pull the images" 메시지

**원인:** 인터넷에 접속할 수 없거나, 레지스트리가 익명 가져오기 속도를 제한했어요. Supabase 이미지는 `public.ecr.aws`에서 오는데, 이곳은 한 번에 몇 개의 익명 가져오기만 허용해요. 설치 프로그램은 이미 두 개씩 가져오고 다섯 번까지 다시 시도해요.

**해결:** 몇 분 기다린 뒤 다시 설치하세요. 내려받기가 끝난 이미지는 유지돼요.

### "Warning: less than 8 GB of memory" 메시지

**원인:** 머신의 메모리가 Casama가 컴퓨터 몇 대를 돌리는 데 필요한 양보다 적어요.

**해결:** 설치는 계속되지만 컴퓨터가 시작되지 않을 수 있어요. 더 큰 머신을 쓰거나, `COMPUTER_MEMORY_MB`를 낮추거나, 컴퓨터를 다른 곳에서 실행하세요([컴퓨터 제공업체](/self-hosting/computers) 참고).

### "The API did not become ready" 메시지

**원인:** 스택의 무언가가 3분 안에 시작되지 못했어요. 흔한 원인은 `migrate` 서비스, Supabase Auth, 또는 잘못된 설정 때문에 충돌하는 API예요.

**해결:**

1. 어떤 서비스가 멈췄는지 확인하세요: `casama selfhost status`.
2. 그 서비스의 로그를 읽어 보세요: `casama selfhost logs migrate api auth`.
3. `api`가 `Invalid environment: <NAME>: ...`를 기록하면 `.env`에서 그 설정을 고친 뒤 `casama selfhost up`을 실행하세요.
4. `migrate`가 `Auth/Realtime schemas did not appear`를 기록하면 다음 항목을 참고하세요.

### 마이그레이션이 기다리다가 "Auth/Realtime schemas did not appear"로 실패해요

**원인:** `migrate`는 Casama의 마이그레이션을 적용하기 전에 Supabase Auth와 Realtime이 데이터베이스 스키마를 만들 때까지 최대 4분 동안 기다려요. Auth나 Realtime이 계속 충돌하면 스키마가 만들어지지 않아요.

**해결:** `casama selfhost logs auth realtime`을 읽고 보고된 문제를 고치세요(가장 흔한 문제는 다음 항목에 있어요). 그런 다음 `casama selfhost up`을 실행하세요. `migrate`가 다시 실행되어 아직 적용하지 않은 마이그레이션만 적용해요(`public.casama_migrations`에 기록돼요).

### Supabase Auth가 시작되지 않아요

**증상:** `auth`가 계속 다시 시작되고, 로그인이 게이트웨이 오류로 실패해요.

**원인:** 보통 다음 중 하나예요.

- `SIGNUP_HOOK_URI`가 일반 `http://` 주소예요. Supabase Auth는 `https://` 훅 URL만 받고(일반 http는 localhost와 `host.docker.internal`에서만 허용), 그렇지 않으면 훅이 꺼져 있어도 시작을 거부해요.
- `SAML_PRIVATE_KEY`가 PKCS#8 형식이에요. Auth에는 PKCS#1이 필요해요. 2026년 11월 이전 설치 프로그램은 PKCS#8로 기록했어요.

**해결:** `./install.sh`를 다시 실행하세요. SAML 키를 변환하고 `.env`의 나머지는 그대로 둬요. `SIGNUP_HOOK_URI`는 비워 두거나(설치 프로그램이 채워요) `https://<your domain>/hooks/auth/before-user-created`로 설정하세요. 그런 다음 `casama selfhost up`을 실행하세요.

### `--domain`으로 설치 프로그램을 다시 실행했는데 주소가 바뀌지 않았어요

**원인:** `.env`가 있으면 설치 프로그램은 그대로 유지해요. `--domain`, `--local`, `--http-port`는 처음 실행할 때만 적용돼요.

**해결:** `.env`의 주소 설정을 직접 편집하세요. [핵심 설정과 URL](/self-hosting/configuration#core-and-urls)을 참고하세요.

### Caddy가 인증서를 받지 못해요

**증상:** 브라우저에 TLS 오류가 표시되고, `casama selfhost logs caddy`에 ACME 오류가 나와요.

**원인:** 도메인이 아직 서버를 가리키지 않거나, 인터넷에서 80과 443 포트에 접속할 수 없어요.

**해결:** DNS 레코드(`dig +short casama.example.com`)와 방화벽을 확인한 뒤 `docker compose --env-file .env --env-file images.env restart caddy`를 실행하세요. TLS를 처리하는 다른 프록시 뒤에 있다면 `CASAMA_SITE=:80`을 설정하세요([다른 프록시 뒤에서 실행하기](/self-hosting/configuration#behind-another-proxy) 참고).

## 상태 확인

### 루트 페이지에 "Casama is running"이 표시되는데 앱에서 로그인할 수 없어요

**원인:** 이 문구는 Caddy는 실행 중이지만 웹 앱이 설치되지 않았다는 뜻이에요. 루트 페이지에만 응답해요. 다른 경로에서 실제 상태를 볼 수 있어요.

**해결:** API를 직접 확인하세요.

```sh
curl -i https://casama.example.com/readyz
```

`"status":"ok"`와 함께 `200`이면 API와 데이터베이스가 정상이에요. `"degraded"`와 함께 `503`이면 API가 데이터베이스에 접근할 수 없다는 뜻이니 `casama selfhost logs db api`를 확인하세요. "Casama isn't ready yet"과 함께 `502`면 Caddy가 그 서비스에 접근할 수 없다는 뜻이에요.

## 로그인과 이메일

### 확인 이메일과 로그인 이메일이 오지 않아요

**원인:** Supabase Auth는 SMTP로만 이메일을 보내는데, 새 서버에는 SMTP가 없어요. 새 계정은 자동으로 확인되므로(`EMAIL_AUTOCONFIRM=true`) 비밀번호는 작동하지만, 이메일 로그인 링크, 코드, 비밀번호 재설정은 작동하지 않아요.

**해결:** `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, `SMTP_ADMIN_EMAIL`을 설정한 뒤([이메일](/self-hosting/configuration#email) 참고) `casama selfhost up`을 실행하세요. 전송 문제는 `casama selfhost logs auth`에서 확인하세요.

### 이메일 링크가 없는 페이지를 열어요

**원인:** 예전 compose 파일은 Auth 링크를 `<address>/verify`로 만들었지만, Auth는 `/auth/v1` 아래에서 제공돼요. 또는 웹 앱을 기대했는데 링크가 API 주소로 가는 경우예요.

**해결:** 업데이트하세요. 이제 기본 제공 compose 파일은 링크를 `<address>/auth/v1/verify`로 보내요. 링크를 연 사람이 웹 앱으로 가게 하려면 `AUTH_SITE_URL`을 웹 앱 주소로 설정한 뒤([이메일](/self-hosting/configuration#email) 참고) `casama selfhost up`을 실행하세요.

### 초대할 때 이메일 대신 코드가 표시돼요

**원인:** SMTP(`SMTP_HOST`)와 Resend(`RESEND_API_KEY`) 모두 설정되지 않아서 Casama가 이메일을 보낼 수 없어요.

**해결:** 코드를 그 사람에게 공유하거나, SMTP 설정(또는 `RESEND_API_KEY`)과 `EMAIL_FROM`을 설정한 뒤 다시 시작하세요.

### 모든 가입이 "승인된 이메일 주소로 제한됨"으로 거부돼요

**원인:** `SIGNUP_ALLOWED_EMAILS`에 그 이메일이나 도메인이 없어요. 아무도 가입할 수 없다면 `AUTH_HOOK_SECRET`이 없거나 Auth와 API 사이에서 값이 달라요. 유효한 비밀 값이 없으면 허용 목록이 모두를 거부해요.

**해결:** 목록을 확인하고 `SIGNUP_HOOK_ENABLED=true`와 `AUTH_HOOK_SECRET=v1,whsec_...`가 설정되어 있는지 확인한 뒤 `casama selfhost up`을 실행하세요.

### 아무도 관리 콘솔을 쓸 수 없어요

**원인:** `INSTANCE_ADMIN_EMAILS`가 설정되지 않았다면 인스턴스 소유자는 첫 번째 계정이에요. 설정되어 있다면 그 이메일만 소유자예요.

**해결:** `INSTANCE_ADMIN_EMAILS=you@example.com`을 설정하고 `casama selfhost up`을 실행하세요.

## 앱이 서버에 접속할 수 없어요

### 앱이나 CLI에 "연결할 수 없음"이 표시돼요

**원인:** 앱이나 CLI가 잘못된 주소를 가리키고 있거나, 그 기기에서 서버에 접속할 수 없어요. `--local` 서버는 실행 중인 머신에서만 응답해요. 네트워크의 다른 기기에서 접속하려면 `--lan`으로 설치하세요([로컬 네트워크에서 접속하기](/self-hosting/server#reach-it-from-your-local-network-lan) 참고).

**해결:**

1. 앱에서 **추가 옵션** → **서버** 칩(또는 **다른 서버 사용**)을 탭하고 `https://`를 포함한 주소를 확인하세요.
2. CLI에서는 `casama config`로 확인하고, `casama config --api-url <address>`로 설정하세요.
3. 그 기기의 브라우저에서 `<address>/healthz`를 여세요. `{"status":"ok"}`가 돌아와야 해요.

### 다른 도메인의 웹 앱에서 CORS 오류가 나요

**원인:** 프로덕션에서 API는 공개 주소와 `CORS_ORIGINS`에 있는 출처에서 오는 브라우저 호출만 허용해요.

**해결:** 웹 앱의 출처를 추가하세요(예: `CORS_ORIGINS=https://app.example.com`). 그런 다음 `casama selfhost up`을 실행하세요. 네이티브 앱과 CLI에는 필요 없어요.

### 봇 페이지 링크가 `localhost:8790`을 가리켜요

**원인:** 페이지는 별도 출처에서 제공되며, `CASAMA_PAGES_URL`의 기본값은 `http://localhost:8790`이에요.

**해결:** `CASAMA_PAGES_SITE`와 `CASAMA_PAGES_URL`로 페이지에 별도 도메인을 주세요([핵심 설정과 URL](/self-hosting/configuration#core-and-urls) 참고).

### OAuth 연결, 호스팅 MCP, 에이전트 간 호출이 502나 웹 앱을 돌려줘요

**원인:** Caddy는 설치 폴더의 `Caddyfile`에 있는 `@api` 매처의 경로만 API로 전달하고, 나머지는 모두 웹 앱으로 보내요. 예전 Caddyfile에는 `/oauth/*`(앱 연결의 리디렉션 대상), `/mcp`, `/a2a/*`, `/links/*`, `/link/*`, `/telephony/*` 중 일부가 빠져 있었어요.

**해결:** 업데이트하거나(`casama selfhost update`), 빠진 경로를 직접 `@api` 매처에 추가하세요(예: `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`). 그런 다음 Caddy를 다시 시작하세요: `docker compose --env-file .env --env-file images.env restart caddy`.

### 터널 뒤에서 로그인하지 않은 요청이 "rate_limited"를 받아요

**원인:** 같은 머신의 터널(예: Cloudflare Tunnel) 뒤에서는 모든 요청이 터널 주소에서 Caddy로 들어오므로, 로그인하지 않은 모든 호출자가 속도 제한 하나를 함께 써요.

**해결:** 호출자의 실제 주소를 담는 헤더(Cloudflare는 `cf-connecting-ip`)로 `TRUSTED_CLIENT_IP_HEADER`를 설정한 뒤 `casama selfhost up`을 실행하세요.

## 컴퓨터

### 봇이 컴퓨터가 없다고 해요

**원인:** API나 워커가 감독자에 접근할 수 없거나, 감독자가 설정되지 않았어요. 관리 콘솔에 "샌드박스 감독자: 설정되지 않음" 또는 비정상으로 표시돼요.

**해결:** `casama selfhost logs supervisor`를 확인하세요. 감독자는 `SUPERVISOR_TOKEN`(16자 이상), `COMPUTER_TOKEN_SECRET`, `EGRESS_CONTROL_TOKEN`이 없으면 시작을 거부해요. 빠진 자동 생성 설정을 추가하려면 `./install.sh`를 다시 실행하세요. `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`가 기록되면 그 제공업체의 설정을 추가하거나 `DEFAULT_PROVIDER`를 지우세요.

### 컴퓨터가 시작되지 않아요

**원인:** 흔한 원인은 다음과 같아요.

- 컴퓨터 이미지가 없어요. 설치하면 헤드리스 이미지를 가져오고, 데스크톱 이미지는 `--with-desktop`을 쓸 때만 가져와요.
- `SANDBOX_RUNTIME=runsc`가 설정되어 있지만 gVisor가 설치되지 않았거나 Docker에 등록되지 않았어요.
- 호스트의 메모리나 디스크가 부족해요.

**해결:**

1. 이미지를 확인하세요: `docker images | grep computer-`. 데스크톱 이미지는 `./install.sh --with-desktop`으로 받으세요.
2. `docker info | grep -i runsc`를 확인하세요. 없으면 `SANDBOX_RUNTIME=`(빈 값)으로 설정하고 `casama selfhost up`을 실행하거나, gVisor를 설치하세요.
3. `free -h`와 `df -h`, 그리고 감독자의 로그를 확인하세요.

### "컴퓨터에 연결할 수 없어요"

**원인:** API는 컴퓨터에 접근할 수 없을 때 `computer_unavailable`과 함께 `503`으로 응답해요. 예를 들어 컴퓨터가 멈추는 중이거나, 다시 시작하거나, 깨어나는 중일 때, 또는 감독자가 멈췄을 때예요. 데스크톱 앱이 연결되지 않은 개인 컴퓨터는 대신 `device_offline`과 함께 `409`로 응답해요.

**해결:** 잠시 기다렸다가 다시 시도하세요. 계속 일어나면 `casama selfhost logs supervisor`와 `docker ps --filter name=casama-c-`를 확인하세요.

### 컴퓨터가 웹사이트에 접속할 수 없어요

**원인:** 이그레스 프록시는 사설, 루프백, 링크 로컬, CGNAT, 예약 주소와 `EGRESS_BLOCKED_CIDRS`에 있는 주소를 차단해요. HTTP가 아닌 트래픽(예: SSH)은 밖으로 나갈 경로가 없어요.

**해결:** 거부된 연결이 모두 기록되는 `casama selfhost logs egress`를 확인하세요. LAN의 서비스는 설계상 컴퓨터에서 접근할 수 없어요. `OUTBOUND_ALLOW_CIDRS`는 API와 워커에만 적용돼요.

### 봇이 내 네트워크의 Ollama나 다른 서비스에 접속할 수 없어요

**원인:** 서버의 외부 호출은 허용하지 않는 한 사설 주소를 차단해요. Linux에서는 기본으로 컨테이너 안에서 `host.docker.internal`을 확인할 수 없어요.

**해결:** `OUTBOUND_ALLOW_CIDRS`를 해당 네트워크(예: `192.168.1.0/24`)로 설정하고 `casama selfhost up`을 실행한 뒤, 자격 증명의 기본 URL에 호스트의 LAN 주소를 쓰세요.

### 플러그인 서버가 컴퓨터에서 시작되지 않아요

**증상:** 로컬(stdio) 서버가 있는 플러그인 설치가 실패하거나, 도구가 나타나지 않아요.

**원인:** 플러그인 서버는 봇의 컴퓨터 안에서 `computerd`가 시작해요. 업데이트 전 이미지를 아직 쓰는 컴퓨터에는 이를 실행할 수 없는 예전 `computerd`가 있어요. 예전 이미지로 만든 호스팅 템플릿과 스냅샷도 같은 문제가 있어요.

**해결:** `casama selfhost update`를 실행해 컴퓨터 이미지를 서버와 맞춘 다음, 컴퓨터가 절전했다가 깨어나게 하거나 앱에서 다시 시작하세요. 호스팅 제공업체라면 새 이미지로 템플릿이나 스냅샷을 다시 빌드하세요.

### 오래된 컴퓨터 컨테이너가 많이 실행 중이에요

**원인:** 감독자는 Compose 밖에서 컴퓨터를 만들기 때문에 `casama selfhost down`은 컴퓨터를 남겨 둬요. 워커는 5분 동안 유휴 상태인 컴퓨터를 멈추지만, 워커가 실행 중일 때만 그래요.

**해결:** `casama selfhost up`으로 스택을 다시 시작하세요. 확인하려면: `docker ps --filter name=casama-c-`.

## 실시간 화면

### 실시간 화면이 "연결 중"에서 멈춰 있어요

**원인:** 시청자는 3478 포트의 TURN 릴레이를 통해서만 컴퓨터 화면에 접근해요. 보통 방화벽이 막고 있거나, `TURN_PUBLIC_HOST`가 시청자가 접근할 수 없는 호스트(예: 서버의 `localhost`)를 가리키고 있어요.

**해결:**

1. 서버 방화벽과 클라우드 보안 그룹에서 3478을 UDP와 TCP로 여세요.
2. `.env`의 `TURN_PUBLIC_HOST`가 시청자 기기에서 서버 주소로 확인되는지 확인하세요.
3. 관리 콘솔의 "실시간 화면 릴레이" 줄과 `casama selfhost logs turn`을 확인하세요.
4. 컴퓨터가 데스크톱 이미지를 쓰는지 확인하세요.

UDP와 3478 포트를 모두 막는 네트워크에서는 실시간 화면을 쓸 수 없어요. 기본 제공 릴레이는 5349에서 TLS를 제공하지 않아요. 호스팅 제공업체를 쓴다면 인터넷에서 릴레이에 접속할 수 있어야 해요.

### 집 밖에서 실시간 화면이 스크린샷으로 보여요

**원인:** 서버가 내 컴퓨터에 있고, Casama Link 주소로 접속했어요. 서버의 릴레이는 공유기 뒤에 있어서, 집 밖에서 보는 실시간 영상은 Casama Cloud의 릴레이를 거치는데, 이는 Plus 이상 플랜에 포함돼요. 없으면 약 1초에 한 번 화면을 보게 돼요.

**해결:**

1. `casama selfhost remote status`를 실행하거나 **설정 → Casama Link**를 여세요. 컴퓨터에서 떨어져 있을 때의 실시간 화면이 포함되는지 알려 줘요.
2. 포함되어 있는데도 스크린샷이 보이면 스택을 한 번 다시 시작해(`casama selfhost up`) `turn` 컨테이너가 릴레이로 전달을 시작하게 하고, `casama selfhost logs turn`에서 "forwarding port 3479"를 확인하세요.
3. 이미 스트리밍 중이던 봇의 컴퓨터는 누군가 밖에서 처음 볼 때 릴레이와 함께 다시 시작돼요. 실시간 화면을 닫았다가 다시 여세요.

## 원격 접속(Casama Link)

먼저 이렇게 시작하세요.

```sh
casama selfhost remote status
```

휴대폰 요청이 지나는 경로를 먼 쪽부터 거꾸로 확인해요. Casama Cloud에 있는 내 서버의 기록, 내 컴퓨터의 `connector`, 그리고 바깥에서 보이는 주소예요. 앱의 Casama Link 화면에서도 **다시 확인**과 함께 같은 내용을 보여 줘요.

### "먼저 이 서버에서 계정을 만드세요"

**원인:** 원격 접속은 가입을 닫고, 계정이 생기기 전까지는 처음 가입하는 사람이 서버를 소유하게 돼요.

**해결:** 컴퓨터에서 앱을 열고 내 서버에 가입한 다음 원격 접속을 켜세요.

### "서버가 실행되고 있지 않아요"

**원인:** `remote on`은 먼저 데이터베이스에서 서버의 계정을 확인하는데, 스택이 멈춰 있어요.

**해결:** `casama selfhost up`을 실행한 뒤 다시 시도하세요.

### "이 서버에는 이미 공개 주소가 있어요"

**원인:** 서버의 `CASAMA_PUBLIC_URL`이 이 머신이 아닌 `https://` 주소(도메인이나 직접 만든 터널)예요. Casama Link 주소는 공개 주소가 없는 서버를 위한 거예요.

**해결:** 접속을 위해서는 할 일이 없어요. 스토어 앱으로 알림을 받으려면 `casama selfhost remote link`를 실행하세요.

### "이 Casama Cloud는 주소를 발급하지 않아요"

**원인:** 서버가 연결하는 Casama Cloud(`CASAMA_CLOUD_URL`, `--cloud`, 또는 `https://api.casama.ai`)가 Casama Link 주소를 운영하지 않아요.

**해결:** 넘긴 주소를 확인하세요. 직접 운영하는 Casama Cloud라면 [Casama Cloud만 쓰는 설정](/self-hosting/configuration#settings-only-casama-cloud-uses)에 나온 `CASAMA_LINK_*` 설정이 필요해요.

### "이 서버의 Casama Cloud 키로는 주소를 가질 수 없어요"

**원인:** `CASAMA_CLOUD_KEY`가 Casama Cloud의 결제 화면에서 만든, 클라우드 컴퓨터와 크레딧용 키예요. `remote_access` 범위가 없어요.

**해결:** `casama selfhost remote on --relink`를 실행해 연결 키를 받으세요. 이전 키가 교체되므로, 클라우드 컴퓨터와 크레딧도 계속 쓰려면 네 가지 범위를 모두 가진 키 하나를 쓰세요. [서버당 키 하나](/self-hosting/casama-link-cloud#_2-configure-your-server)를 참고하세요.

### "승인되기 전에 코드가 만료되었어요"

**원인:** 연결 코드는 15분 동안 유효해요.

**해결:** 명령을 다시 실행하고(또는 **휴대폰에서 사용**을 다시 선택하고) 새 코드를 승인하세요. Casama Cloud 워크스페이스의 소유자나 관리자만 승인할 수 있어요.

### "내 플랜으로는 서버 1대를 연결할 수 있어요"

**원인:** Casama Cloud 워크스페이스에 플랜이 허용하는 만큼 서버가 이미 연결되어 있어요.

**해결:** 그 워크스페이스에서 더 이상 쓰지 않는 서버를 제거하거나(**설정 → 결제**, **서버별 요금, Casama Link 서버 및 키**, **연결된 서버**), `casama selfhost remote on --relink`로 이 서버를 다른 워크스페이스에 연결하세요.

### 커넥터가 연결되지 않아요

**증상:** "주소는 설정되었지만 이 서버의 커넥터가 아직 연결되지 않았어요"가 표시되거나, 앱에 "이 네트워크가 연결을 막고 있어요"가 표시돼요.

**원인:** `connector` 컨테이너는 외부 포트 7844(TCP와 UDP)로 Cloudflare에 연결해요. VPN, 회사 네트워크, 엄격한 방화벽이 이를 막는 경우가 많아요.

**해결:**

1. `casama selfhost logs connector`에서 무엇을 시도했는지 볼 수 있어요.
2. VPN을 끄거나 외부 7844를 허용하고 1분 기다리세요.
3. 로그에 터널 비밀 값을 기다리는 중이라고 나오면 `casama selfhost logs api`에서 `casama link:` 줄을 확인하세요. API는 시작할 때 Casama Cloud에서 비밀 값을 받고 한 시간마다 확인 신호를 보내요.

### "커넥터가 실행되고 있지 않아요"

**원인:** `connector` 컨테이너가 없어요. 보통 `link` 프로필 없이 스택을 시작했기 때문이에요.

**해결:** `casama selfhost up`으로 시작하거나(원격 접속이 켜져 있으면 프로필을 추가해요) `./install.sh`를 다시 실행하세요. 일반 Compose라면 `--profile link`를 추가하세요.

### 커넥터는 연결되었는데 주소가 응답하지 않아요

**원인:** 새 주소는 1분 정도 걸릴 수 있어요. 그 뒤에도 안 되면 보통 Caddy나 API가 실행되지 않은 경우예요.

**해결:** `casama selfhost status`를 실행한 다음 `casama selfhost logs caddy api`를 실행하세요.

### "이 서버의 주소가 바뀌었어요"

**원인:** Casama Cloud가 서버에 `.env`에 있는 주소와 다른 주소를 줬어요. 서버는 로그인 링크와 웹훅이 쓰지 않는 주소로는 터널을 실행하지 않아요.

**해결:** `casama selfhost remote on`을 다시 실행해 새 주소로 스택을 설정하세요.

### 휴대폰에 "서버가 오프라인이에요" 또는 "Casama 서버에 연결할 수 없어요"가 표시돼요

**원인:** "서버가 오프라인이에요"는 Cloudflare는 응답했지만 주소 뒤의 컴퓨터가 응답하지 않았다는 뜻이에요. 컴퓨터가 잠자기 상태이거나, 꺼져 있거나, 인터넷이 끊겼거나, 스택이 멈춘 경우예요. "Casama 서버에 연결할 수 없어요"는 아무것도 응답하지 않았다는 뜻으로, 휴대폰 자체가 오프라인인 경우가 많아요.

**해결:** 컴퓨터를 깨우고 `casama selfhost status`를 확인하세요. 앱은 10초마다 다시 확인하고 저절로 다시 연결돼요. Mac에서는 Casama Link 화면에서 **전원 연결 시 이 Mac 깨어 있음 유지**를 켜세요.

### 켠 뒤로 컴퓨터의 앱에서 로그아웃됐어요

**원인:** 서버가 있는 컴퓨터의 앱은 계속 로컬 주소를 써야 해요. 그러려면 `.env`에 `CASAMA_LOCAL_URL`이 있어야 하고, `casama selfhost remote on`이 이를 설정해요.

**해결:** `CASAMA_LOCAL_URL`이 설정되어 있는지(예: `http://localhost:8080`), 그리고 앱의 서버가 공개 주소가 아닌 그 주소인지 확인하세요.

### 휴대폰에 알림이 오지 않아요

**원인:** 스토어 앱에 알림을 보낼 수 있는 건 연결된 서버뿐이고, 서버에 자체 Firebase 키가 없을 때만 가능해요. 다른 Firebase 프로젝트의 `FCM_SERVICE_ACCOUNT`로는 보낼 수 없어요. Casama Cloud가 키를 거부한 서버는 다시 시작할 때까지 Casama Cloud를 통해 보내지 않아요.

**해결:** Casama Link 화면을 확인하세요. 그곳에 **비공개 알림**이 제공되면 알림은 Casama Cloud를 거쳐요. `FCM_SERVICE_ACCOUNT`에 다른 프로젝트의 키가 있다면 비우고 `casama selfhost up`을 실행한 뒤, `casama selfhost logs worker`에서 `push relay` 줄을 확인하세요.

### Casama Cloud가 원격 접속을 껐어요

**원인:** 서버가 워크스페이스에서 제거되었거나, 키가 폐기되었거나, 신고를 받아 주소가 정지되었어요.

**해결:** `casama selfhost remote status`가 어느 경우인지 알려 줘요. 제거되었거나 폐기된 경우: `casama selfhost remote on --relink`를 실행하세요. 정지된 경우: `security@casama.ai`로 연락하세요.

## 백업과 복원

### "age가 설치되어 있지 않아요"

**해결:** 백업이나 복원을 실행하는 머신에 age를 설치하세요(`apt install age` 또는 `brew install age`).

### "이 백업은 암호화되어 있어요. age 키 파일과 함께 --identity를 넘기세요"

**해결:** 백업을 암호화할 때 쓴 수신자와 짝이 맞는 개인 키로 `casama selfhost restore <folder> --identity backup.key`를 실행하세요. "age could not decrypt ... (wrong identity?)"는 키가 맞지 않는다는 뜻이에요.

### 복원 중에 `pg_restore`가 경고를 많이 출력해요

**원인:** 일부 데이터베이스 객체는 Supabase가 소유하고 있어서 `pg_restore --clean`이 삭제하거나 다시 만들 수 없어요.

**해결:** 할 일이 없어요. 데이터는 복원되었어요. 스택이 다시 실행되면 로그인해서 확인하세요.

### 새 머신에서 복원한 뒤 로그인이나 암호화된 콘텐츠가 실패해요

**원인:** `restore`는 `.env`를 복원하지 않아요. 새로 설치하면서 새 키가 만들어졌기 때문에 토큰, JWT 비밀 값, `CONTENT_ENCRYPTION_KEY`가 더 이상 데이터와 맞지 않아요.

**해결:** 백업의 `env` 파일을 `.env` 위치에 두고 `./install.sh`를 실행한 뒤(그 파일은 유지돼요) 다시 복원하세요. [복원](/self-hosting/operations#restore)을 참고하세요.

### 복원한 뒤 라이브러리의 파일이 없어요

**원인:** `casama selfhost backup`은 `library` 볼륨을 보관하지 않고, `restore`는 예약 백업 컨테이너의 `library.tar.gz`를 풀지 않아요.

**해결:** `library.tar.gz`를 직접 `library` 볼륨에 풀어 넣으세요. 예를 들어 그 볼륨을 마운트하는 일회용 컨테이너를 쓰면 돼요. [서버 백업하기](/self-hosting/operations#back-up-your-server)를 참고하세요.

### "... 안에 install.sh가 없어요"

**원인:** `casama selfhost` 명령에는 설치 폴더가 필요해요. `--dir`, `CASAMA_SELFHOST_DIR`, 현재 디렉터리 순서로 찾아요.

**해결:** `--dir /path/to/casama`를 넘기거나 `CASAMA_SELFHOST_DIR`을 설정하세요.

## 관련 문서

- [자체 호스팅](/self-hosting/)
- [설정](/self-hosting/configuration)
- [운영](/self-hosting/operations)
- [컴퓨터 제공업체](/self-hosting/computers)
- [자주 묻는 질문](/faq)
