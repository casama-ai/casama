# 설정

Compose 설치의 모든 설정은 `.env` 파일 하나에 들어 있어요. 설치 프로그램이 처음 실행될 때 생성된 비밀 값과 몇 가지 기본값으로 이 파일을 만들어요. 이 페이지에는 여기에 넣을 수 있는 모든 설정이 주제별로 기본값, 하는 일과 함께 정리되어 있어요.

그 옆의 `images.env`는 실행 중인 릴리스의 이미지를 고정해요. 설치 프로그램과 업데이트가 이 파일을 써요. Compose가 대신 설정해 주는 값은 [데이터베이스와 인증](#database-and-auth)을 참고하세요.

## 설정 바꾸기

1. `.env`를 편집하세요. 한 줄에 `NAME=value` 하나씩 쓰세요. 값이 비어 있으면 설정하지 않은 것으로 봐요.
2. 적용하기:

   ```sh
   casama selfhost up
   ```

   또는 CLI 없이:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose는 설정이 바뀐 서비스를 모두 다시 만들어요. Casama 서비스는 모두 시작할 때만 설정을 읽으므로, 무엇을 바꾸든 이 단계가 필요해요. `docker compose restart`로는 부족해요. 컨테이너를 이전 설정 그대로 다시 시작하기 때문이에요.

::: tip 선택 프로필
`casama selfhost up`은 Compose 프로필을 지정하지 않아요. 단, 원격 접속이 켜져 있는 동안에는 `link`를 추가해요. 모니터링, 검색, 페이지 PDF, 백업 설정을 바꿨다면 프로필을 추가하세요: `docker compose ... --profile monitoring up -d`. Docker Compose는 env 파일의 `COMPOSE_PROFILES`도 읽으므로, `.env`에 `COMPOSE_PROFILES=monitoring,web`을 넣어 두면 모든 명령에서 켜진 상태로 유지돼요. `--backups`로 설치했다면 `./install.sh`를 다시 실행할 때 `backup` 프로필이 자동으로 추가돼요.
:::

일부 설정은 서버가 읽지만 기본 제공 compose 파일이 전달하지 않아요. 이런 설정과 추가하는 방법은 [고급 설정](#advanced-settings)에 있어요.

## 핵심 설정과 URL

| 이름                     | 기본값                         | 설명                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | 설치 프로그램이 설정            | Caddy가 제공하는 대상: 도메인(`casama.example.com`, 자동 HTTPS) 또는 `:80`(일반 HTTP, `--local`이나 다른 프록시 뒤에서 사용).      |
| `CASAMA_PUBLIC_URL`      | 설치 프로그램이 설정            | 공개 주소(예: `https://casama.example.com`). API, 앱, Supabase 주소와 인증 리디렉션에 쓰여요.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | 웹 앱을 별도 호스트에서 제공할 때의 웹 앱 주소(예: `https://app.example.com`). `CASAMA_OPEN_URL`을 설정하지 않으면 이메일과 초대의 링크가 이 주소로 가요. |
| `CASAMA_OPEN_URL`        | (비어 있음)                         | 설치된 앱에서, 없으면 웹 앱에서 링크를 여는 페이지(Casama Cloud는 `https://casama.ai/open` 사용). 비어 있으면 링크가 웹 앱으로 가요. |
| `HTTP_PORT`              | `80`                            | Caddy가 HTTP를 받는 호스트 포트.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Caddy가 HTTPS를 받는 호스트 포트.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Caddy가 페이지를 제공하는 곳: 별도 도메인(`pages.example.com`, 자동 HTTPS) 또는 포트.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | 페이지의 공개 주소로, 봇 페이지 링크에 쓰여요. `CASAMA_PAGES_SITE`와 맞게 설정하세요.                                        |
| `PAGES_PORT`             | `8790`                          | Caddy가 페이지용으로 공개하는 호스트 포트.                                                                                                  |
| `CORS_ORIGINS`           | (비어 있음)                         | 브라우저에서 API를 호출할 수 있는 추가 웹 출처(쉼표로 구분). 공개 주소는 항상 허용돼요.                       |
| `CHROME_EXTENSION_IDS`   | Casama for Chrome의 id         | Chrome이나 Edge에서 API를 호출할 수 있는 확장 프로그램 id(쉼표로 구분). 기본값은 Casama for Chrome을 허용해요. 직접 빌드한 확장 프로그램을 허용하려면 id를 추가하세요. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Casama for Firefox가 API를 호출할 수 있게 해요. Firefox는 설치마다 고유 주소를 주므로 id로 나열할 수 없어요. `false`로 두면 막혀요. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | API와 웹훅의 분당 요청 수. 로그인한 사용자별로, 아니면 IP 주소별로 계산해요. Casama Link 엔드포인트는 그 열 배를 받아요. |
| `UPDATE_CHECK_URL`       | (비어 있음: 업데이트 확인 안 함)       | 관리 콘솔이 새 릴리스를 확인하는 곳. GitHub의 최신 릴리스 API와 같은 형식이어야 해요.                                         |
| `CASAMA_IMAGE_SERVER`와 그 밖의 `CASAMA_IMAGE_*` | 릴리스에서, `images.env`에 기록 | 각 서비스가 실행하는 정확한 이미지로, 다이제스트로 고정돼요. 업데이트하면 다시 쓰여요. |
| `CASAMA_ENGINE_VERSION`  | 릴리스에서, `images.env`에 기록 | 실행 중인 엔진 버전.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | 멈추는 API가 종료하기 전에, 처리 중인 요청이 끝나도록 기다리는 시간.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | 배포가 새 API를 먼저 시작하고 넘겨줄 때(SIGUSR2), 이전 API가 음성 통화와 전화 통화를 계속 유지하는 시간.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | 멈추는 워커가 각 봇이 진행 중인 단계를 마치도록 기다리는 시간. 실행은 다음 워커에서 이어져요.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Caddy의 HTTP, HTTPS, 페이지 포트가 대기하는 주소. `--behind-proxy`와 `--local`은 `127.0.0.1`로, `--lan`은 `0.0.0.0`으로 설정해요.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (비어 있음: `X-Forwarded-For`)    | 엣지가 호출한 쪽의 주소를 담아 설정하는 헤더로, 로그인하지 않은 요청의 속도 제한에 쓰여요. Cloudflare 뒤에서는 `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (비어 있음: 인증 기본값)         | Supabase Auth의 호출자별 로그인 제한에 쓰이는 같은 용도의 헤더. Cloudflare 뒤에서는 `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | 고정 컨테이너 이름과 봇 컴퓨터의 컨테이너, 네트워크, 볼륨에 붙는 접두사. 한 머신에서 스택 두 개를 돌리려면 바꾸세요. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | 로그인 QR 코드가 여는 페이지로, 코드를 앱에 넘겨줘요. 코드는 `#` 뒤에 붙으므로 페이지는 코드를 받지 않아요.           |

**페이지를 별도 도메인에서 제공하기.** 봇의 웹 페이지는 별도 출처에서 제공되므로, 페이지의 스크립트는 절대 Casama와 출처를 공유하지 않아요. 공개 서버라면 페이지에 별도 이름을 주세요.

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

그 이름의 DNS를 서버로 지정하세요. Caddy가 인증서를 자동으로 받아요.

**설치한 뒤 주소 바꾸기.** 설치 프로그램을 다시 실행해도 주소는 바뀌지 않아요. 다음 값을 함께 편집한 뒤 `casama selfhost up`을 실행하세요.

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### 다른 프록시 뒤에서 실행하기

로드 밸런서나 다른 리버스 프록시가 TLS를 처리한다면:

1. Caddy가 일반 HTTP를 제공하도록 `CASAMA_SITE=:80`을 설정하세요. `./install.sh --behind-proxy --domain <name>`이 이렇게 해 줘요.
2. `CASAMA_PUBLIC_URL`은 공개 `https://` 주소로 유지하세요.
3. 프록시가 WebSocket 업그레이드를 포함해 Caddy의 HTTP 포트(`HTTP_PORT`)로 전달하게 하세요.
4. `HTTP_BIND=127.0.0.1`을 설정하세요(`--behind-proxy`를 쓰면 설치 프로그램이 해 줘요). Docker로 공개한 포트는 호스트 방화벽을 우회하므로, `0.0.0.0`으로 두면 서버 IP에 접근할 수 있는 누구에게나 일반 HTTP로 제공돼요.
5. 실시간 화면을 위해 3478 포트(UDP와 TCP)는 직접 접근할 수 있게 두고, `TURN_PUBLIC_HOST`(`--turn-host`)를 HTTP 프록시를 거치지 않고 DNS만으로 서버를 가리키는 이름으로 설정하세요. 미디어는 coturn 안에서만 오가므로 릴레이 대역 49160–49260은 열 필요가 없어요.
6. 프록시가 같은 머신의 터널(예: Cloudflare Tunnel)이라면, 모든 요청이 터널 자신의 주소에서 Caddy로 들어와요. 실제 주소를 담는 헤더(Cloudflare는 `cf-connecting-ip`)로 `TRUSTED_CLIENT_IP_HEADER`를 설정하세요. 그렇지 않으면 로그인하지 않은 모든 호출자가 속도 제한 하나를 함께 써요.

## 라이선스

| 이름 | 기본값 | 설명 |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | 자체 호스팅 compose 파일에서 `on` | 라이선스 확인을 켜요. |
| `CASAMA_INSTANCE_ID` | 자동 생성 | 이 서버의 임의 id. 설치 프로그램이 한 번 기록하니 그대로 두세요. 라이선스가 이 id에 묶여 있어요. |
| `CASAMA_LICENSE_KEY` | (비어 있음) | 라이선스 키. 데스크톱 앱이 개인 키를 여기에 기록해요. 나중에 앱이나 `casama selfhost license`로 설정한 키는 데이터베이스에 저장되며, 더 최신이면 그 키가 우선해요. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | 서버가 라이선스를 갱신하는 곳. |

[라이선스](/self-hosting/licenses)를 참고하세요.

## 자동 생성되는 비밀 값

설치 프로그램이 처음 실행될 때 이 값들을 생성해요. 표에서 안전하다고 하지 않는 한 실행 중인 서버에서는 편집하지 마세요. 일부는 데이터베이스에 들어가 있거나 서로 엮여 있어요.

| 이름                     | 용도                                                                     | 바꿔도 되나요?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Postgres와 Supabase 서비스 역할의 비밀번호                           | 아니요. Postgres는 처음 시작할 때의 비밀번호를 계속 써요.              |
| `WORKER_DB_PASSWORD`     | 워커의 최소 권한 데이터베이스 역할인 `casama_worker`의 비밀번호       | 예. `migrate` 서비스가 시작할 때마다 다시 설정해요.                |
| `AUTH_HOOK_SECRET`       | 가입 훅용 공유 비밀 값(`v1,whsec_…`). 인증 서비스와 API에 있어요         | 예. 두 곳 모두 바꾸고 인증 서비스와 API를 다시 시작하면 돼요.      |
| `JWT_SECRET`             | Supabase 토큰에 서명해요                                                          | 아니요. `ANON_KEY`와 `SERVICE_ROLE_KEY`가 이 값으로 서명되어 있어요.               |
| `ANON_KEY`               | Supabase anon 키(JWT)                                                      | 아니요                                                                     |
| `SERVICE_ROLE_KEY`       | Supabase 서비스 역할 키(JWT)                                              | 아니요                                                                     |
| `SECRET_KEY_BASE`        | Supabase Realtime의 비밀 값                                                     | 아니요                                                                     |
| `REALTIME_ENC_KEY`       | Supabase Realtime의 암호화 키                                             | 아니요                                                                     |
| `SAML_PRIVATE_KEY`       | Supabase Auth의 SAML 서명 키(RSA, PKCS#1, base64 DER)                     | 아니요                                                                     |
| `SUPERVISOR_TOKEN`       | API와 워커가 감독자에 쓰는 토큰(16자 이상)                 | 예. 전체 `casama selfhost up`과 함께 바꾸세요                                   |
| `COMPUTER_TOKEN_SECRET`  | 각 컴퓨터의 토큰을 만드는 값                                             | 아니요. 기존 컴퓨터가 응답하지 않게 돼요.                            |
| `EGRESS_CONTROL_TOKEN`   | 감독자가 이그레스 프록시의 제어 API에 쓰는 토큰                      | 예. 전체 `casama selfhost up`과 함께 바꾸세요                                   |
| `INTERNAL_TOKEN`         | API 내부 엔드포인트용 공유 비밀 값(32자 이상)                | 예. 전체 `casama selfhost up`과 함께 바꾸세요                                   |
| `TURN_SECRET`            | 짧게 유효한 실시간 화면 자격 증명에 쓰는 coturn의 공유 비밀 값(16자 이상)   | 예. 전체 `casama selfhost up`과 함께 바꾸세요                                   |
| `SEARXNG_SECRET`         | SearXNG 자체 비밀 값(search 프로필)                                          | 예. 전체 `casama selfhost up`과 함께 바꾸세요                                   |
| `METRICS_TOKEN`          | `/metrics`용 Bearer 토큰(16자 이상)                                   | 예. Prometheus가 다시 시작할 때 적용해요.                           |
| `GRAFANA_ADMIN_PASSWORD` | Grafana의 `admin` 비밀번호(monitoring 프로필)                                | Grafana가 처음 시작하기 전에만 바꿀 수 있어요. 그 뒤에는 Grafana에서 바꾸세요.     |

AWS KMS를 쓰지 않는 한 설치 프로그램은 `CONTENT_ENCRYPTION_KEY`도 생성해요. [암호화 키](#encryption-keys)를 참고하세요. 이 값은 다른 값처럼 바꿀 수 없어요.

## 데이터베이스와 인증

Compose가 생성된 비밀 값으로 API와 워커에 이 값들을 연결해 줘요. 직접 구성한 환경에서만 직접 설정하세요.

| 이름                        | 기본값                       | 설명                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` 또는 `worker`. API와 워커는 같은 이미지예요.                                                     |
| `PORT`                      | `8787`                        | API의 HTTP 포트.                                                                                          |
| `NODE_ENV`                  | `development`                 | 프로덕션에서는 `production`으로 설정하세요(Compose가 해 줘요).                                                                |
| `DATABASE_URL`              | 필수                      | API용 전체 권한 Postgres URL.                                                                    |
| `WORKER_DATABASE_URL`       | 없으면 `DATABASE_URL` 사용  | 워커의 최소 권한 URL(`casama_worker`). Compose가 `WORKER_DB_PASSWORD`로 만들어요.               |
| `SUPABASE_URL`              | 필수                      | Supabase의 공개 주소. Caddy가 `/auth/v1` 등을 라우팅하므로 Compose는 `CASAMA_PUBLIC_URL`을 써요.        |
| `SUPABASE_ANON_KEY`         | 필수                      | Supabase anon 키. 앱은 서버에서 이 값을 받아요.                                                            |
| `SUPABASE_JWT_SECRET`       | (비어 있음: JWKS로 확인)     | Supabase의 HS256 비밀 값. 설정하지 않으면 프로젝트의 JWKS로 토큰을 확인해요.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (비어 있음)                       | SAML SSO 관리와 로그인 코드(스캔해서 로그인)에 필요해요.                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | 서버가 Supabase에 직접 접근하는 주소. 공개 주소는 스택 내부에서 응답하지 않을 수 있으므로 Compose는 `http://kong:8000`을 써요. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | 앱의 공개 주소. CORS에서 항상 허용돼요.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | 페이지가 설치된 앱으로 넘겨줘야 할 때, 이메일, 초대, 공유의 링크가 시작되는 주소(D-326). Compose는 `CASAMA_OPEN_URL`을 써요. |
| `PUBLIC_API_URL`            | 요청의 출처          | API의 공개 주소로, OAuth 리디렉션, 전화 통화 웹훅, 실시간 화면에 쓰여요.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | 페이지의 공개 주소. Compose가 `CASAMA_PAGES_URL`로 설정해요.                                              |
| `PAGES_PORT`                | (설정 안 함: 페이지 제공 안 함)     | API 프로세스가 페이지를 제공하는 포트. Compose는 스택 내부에서 `8790`을 써요.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | 워커가 API 내부 엔드포인트에 접근하는 주소.                                                           |
| `INTERNAL_TOKEN`            | `DATABASE_URL`에서 만들어짐   | 내부 엔드포인트용 공유 비밀 값. 항상 임의의 값으로 설정하세요. 설정하지 않으면 프로덕션에서 서버가 경고해요.  |
| `SERVER_ALARM_TOKEN`        | (설정 안 함: 경로 꺼짐)            | `POST /hooks/server-alarm`용 Bearer 토큰. 호스트 자체 모니터링 스크립트가 이 토큰으로 소유자에게 알림을 보내요.      |
| `SUPERVISOR_URL`            | (설정 안 함: 컴퓨터 없음)         | 샌드박스 감독자의 주소. Compose는 `http://casama-selfhost-supervisor:8788`을 써요.                               |
| `SUPERVISOR_TOKEN`          | (설정 안 함)                       | 감독자용 토큰.                                                                                      |

## 페이지 PDF

페이지의 **PDF 내보내기**는 헤드리스 Chromium으로 페이지를 인쇄해요. Chromium은 일반 컨테이너 안에서 자체 샌드박스를 유지할 수 없어서, 비밀 값이 하나도 없는 별도 컨테이너(Gotenberg, 약 500 MB)에서 실행돼요. 이 컨테이너는 API만 있는 사설 네트워크에 있어서 인터넷에도 데이터베이스에도 접근할 수 없어요. 페이지는 API가 보낸 내용으로 인쇄되며, 외부 URL과 다른 파일은 차단돼요.

1. `.env`의 `COMPOSE_PROFILES`에 `pdf`를 추가하세요(또는 `--profile pdf`를 넘기세요).
2. 같은 파일에 `PDF_RENDERER_URL=http://pdf:3000`을 설정하세요.
3. `docker compose --env-file .env --env-file images.env up -d`를 실행하세요.

| 이름               | 기본값                 | 설명                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (비어 있음: PDF 내보내기 꺼짐) | PDF 사이드카의 주소. Compose: `http://pdf:3000`. |

### 봇이 만드는 PDF와 Word 파일

봇은 사이드카나 컴퓨터 없이 워커 안에서 텍스트로 PDF와 Word 파일을 만들어요. 서버 이미지에 중국어, 일본어, 한국어용 Noto Sans CJK가 들어 있어서 따로 설정할 것이 없어요. 워커를 이미지 밖에서 실행한다면 Noto Sans CJK(`NotoSansCJK-Regular.ttc`, `NotoSansCJK-Bold.ttc`)를 설치하고 `CJK_FONT_DIR`이 그 폴더를 가리키게 하세요. 폰트가 없으면 이 언어가 들어간 PDF는 분명한 메시지와 함께 거부되고, 나머지는 모두 정상적으로 작동해요.

| 이름           | 기본값                          | 설명                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Noto Sans CJK 컬렉션이 있는 폴더.      |

## 초대 링크

초대 링크는 `<PUBLIC_APP_URL>/join/<token>` 형식이에요. 웹 앱이 실행 중이면 웹 앱이 초대를 보여 주고, 없으면 Caddy가 `/join/*`을 **Casama에서 열기**가 있는 API의 작은 페이지로 보내요. 링크가 설치된 앱을 바로 열게 하려면 앱 링크 파일을 게시하세요.

| 이름                  | 기본값            | 설명                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (비어 있음: 파일 없음)   | `/.well-known/apple-app-site-association`용 iOS 앱 id(`TEAMID.ai.casama.app`, 쉼표로 구분). |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | `/.well-known/assetlinks.json`용 Android 패키지.                                              |
| `ANDROID_CERT_SHA256` | (비어 있음: 파일 없음)   | Android 서명 인증서의 SHA-256 지문(쉼표로 구분).                       |
| `APP_STORE_URL`       | (비어 있음)            | 초대 페이지에서 연결되는 App Store 페이지.                                                      |
| `PLAY_STORE_URL`      | (비어 있음)            | 초대 페이지에서 연결되는 Google Play 페이지.                                                    |

앱은 앱에 내장된 도메인의 링크만 처리해요. 그래서 내 도메인에서는 링크가 초대 페이지를 열고, 그 페이지의 **Casama에서 열기** 버튼이 앱을 열어 내 서버를 가리키게 해요.

## 이메일

Supabase Auth는 로그인 링크, 확인 메일, 비밀번호 재설정 메일을 SMTP로 보내요. Casama는 초대를 같은 SMTP 서버로 보내거나, `RESEND_API_KEY`가 설정되어 있으면 Resend로 보내요. 이메일은 선택 사항이에요. 이메일이 없으면 사람들은 비밀번호로 로그인하고, 초대하면 공유할 코드가 나와요.

| 이름                | 기본값                        | 설명                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (비어 있음: 인증 이메일을 보내지 않음)   | SMTP 서버.                                                                                     |
| `SMTP_PORT`         | `587`                          | SMTP 포트. `465`는 처음부터 TLS를 쓰고, 다른 포트는 STARTTLS가 필요해요.                                  |
| `SMTP_USER`         | (비어 있음)                        | SMTP 사용자 이름.                                                                                       |
| `SMTP_PASS`         | (비어 있음)                        | SMTP 비밀번호.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (비어 있음)                        | 인증 이메일의 보내는 주소.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | 새 계정을 이메일 확인 없이 승인해요. SMTP가 작동하면 `false`로 설정하세요.                                   |
| `RESEND_API_KEY`    | (비어 있음)                        | 초대 이메일용 Resend 키로, SMTP 대신 쓰여요. 둘 다 없으면 초대할 때 공유할 코드가 나와요.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Casama 자체 이메일의 보내는 사람.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (비어 있음)              | SMTP 서버나 `RESEND_API_KEY`가 실패할 때 Casama 자체 이메일이 대신 쓰는 Resend 키. 인증 이메일에는 대체 수단이 없어요. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | 대체 발송의 보내는 사람. 도메인이 Resend에서 인증되어 있어야 해요.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | 앱이 이동할 곳을 지정하지 않았을 때 인증 이메일 링크가 도착하는 곳. 웹 앱 주소로 설정하세요.  |
| `EMAIL_TEMPLATE_*`  | Casama 브랜드 템플릿     | 인증 이메일 템플릿의 URL(`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). 직접 만든 템플릿을 쓰려면 하나를 덮어쓰세요. |

인증 이메일의 링크는 `<CASAMA_PUBLIC_URL>/auth/v1/verify`로 가고, Caddy가 이를 인증 서비스로 보내요.

이메일 확인과 로그인 링크를 켜려면:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## 가입과 허용 목록

| 이름                     | 기본값                          | 설명                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (비어 있음: 첫 번째 계정)       | 관리 콘솔을 쓰는 인스턴스 소유자의 이메일(쉼표로 구분).                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true`로 두면 Supabase Auth에서 새 가입을 막아요.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (비어 있음: 누구나)                  | 이 이메일이나 도메인만 가입할 수 있어요(쉼표로 구분): `ana@example.com,@example.org`(도메인은 `example.org`로 써도 돼요).       |
| `SIGNUP_HOOK_ENABLED`    | `false`(설치 프로그램은 `true`로 설정) | `true`로 두면 Supabase Auth가 Casama의 가입 훅을 호출해요. 허용 목록에 필요하며, 가입할 때 라이선스 좌석을 확보해요. |
| `SIGNUP_WAITLIST`        | `auto`                           | Casama Cloud의 대기자 명단과 초대 관문. `auto`는 결제가 켜진 곳, 즉 Casama Cloud에서만 작동한다는 뜻이에요. 자체 호스팅 서버에는 영향이 없어 아무것도 바뀌지 않아요. 직접 쓸 수 있는 스위치는 `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`, `DISABLE_SIGNUP`이에요. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | 앱과 가입 거부 화면이 대기자 명단에 등록하거나 코드를 입력하도록 사람들을 보내는 곳. 대기자 명단이 있는 곳에서만 쓰여요.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Casama Cloud의 OpenRouter 키에 설정된 일일 지출 한도를 여기에 똑같이 적어 둔 값. 하루 지출이 이 값의 60%를 넘으면 대기자 명단의 일일 승인은 다음 날 하루를 건너뛰어요. 대기자 명단이 있는 곳에서만 쓰여요. |
| `AUTH_HOOK_SECRET`       | (비어 있음)                          | 훅의 서명 비밀 값, `v1,whsec_<base64>`. 인증 서비스와 API가 함께 써요.                                                              |
| `SIGNUP_HOOK_URI`        | 설치 프로그램이 설정             | 인증 서비스가 훅을 호출하는 곳: `http://host.docker.internal:8787/hooks/auth/before-user-created`. 모든 설치에서 Docker의 사설 `signup-hook` 네트워크에 있는 API예요(이 네트워크가 생기기 전 서버는 `https://<domain>/hooks/auth/before-user-created`를 썼고, `selfhost update`가 옮겨 줘요). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | 로그인 후 Supabase Auth가 허용하는 리디렉션 URL(쉼표로 구분). 앱을 위해 기본값을 유지하세요. iPhone, Mac, Android는 `casama://`로, Windows와 Linux는 `127.0.0.1`의 리스너로 돌아와요. |
| `SAML_ENABLED`           | `true`                           | Supabase Auth의 SAML SSO. 워크스페이스는 API로 ID 공급자를 등록해요(이 기능이 포함된 비즈니스 라이선스가 필요해요).                    |
| `ABUSE_CONTROLS`         | `auto`(자체 호스팅에서는 꺼짐)    | `auto`, `on`, `off`. 가입 증명, 컴퓨터 시작 전 이메일 인증, 이그레스 남용 시 이용 정지. Casama Cloud용이에요.    |
| `EGRESS_ABUSE`           | `off`                            | `on`으로 두면 이그레스 프록시가 컴퓨터의 메일 트래픽과 암호화폐 채굴 트래픽을 거부하고 보고해요.                                          |

가입을 내 팀으로 제한하려면:

1. 비밀 값을 생성하세요.

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. `.env`에 추가하세요.

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. `casama selfhost up`을 실행하세요.

허용 목록은 Google과 Apple을 포함한 모든 로그인 방법에 적용돼요. 다른 사람에게는 "승인된 이메일 주소로 제한됨"이 표시돼요. 훅 비밀 값 없이 허용 목록만 있으면 모두를 허용하는 대신 모든 가입을 거부해요.

::: warning
`SIGNUP_HOOK_URI`는 비어 있거나, `https://` 주소이거나, 설치 프로그램이 쓰는 `http://host.docker.internal:8787/…` 주소여야 해요. 그 밖의 일반 `http://` 주소는 훅을 꺼 둔 상태에서도 Supabase Auth가 시작되지 못하게 해요.
:::

## Apple 및 Google 로그인

로그인 화면에는 **Apple로 계속하기**와 **Google로 계속하기**가 있어요. 새 서버에서는 둘 다 꺼져 있으므로, 이 값을 설정하기 전까지는 이메일로 로그인해요. 이것은 사람들이 Casama에 들어올 때 쓰는 계정이에요. Gmail, Calendar, Drive용 Google 클라이언트는 별도 설정으로, 아래 [연동](#integrations)에 있어요.

| 이름                     | 기본값 | 설명                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true`로 두면 Apple로 계속하기가 켜져요.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (비어 있음) | 쉼표로 구분해요. Services ID를 먼저, 그다음 앱 id `ai.casama.app`을 쓰세요. 첫 번째는 브라우저 로그인용이고, 앱 id는 iPhone과 Mac의 시스템 시트용이에요.           |
| `APPLE_AUTH_SECRET`      | (비어 있음) | Apple의 클라이언트 시크릿으로, 서명된 토큰이에요. 6개월 안에 만료돼요. 만료되기 전에 같은 키로 새로 만드세요. 그렇지 않으면 브라우저 로그인이 실패하기 시작해요.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true`로 두면 Google로 계속하기가 켜져요.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (비어 있음) | Google Cloud의 웹 클라이언트 id. 직접 빌드한 앱이 iPhone과 Mac에서 Google 로그인 시트를 쓰게 하려면, 쉼표 뒤에 그 앱의 iOS 클라이언트 id를 추가하세요.           |
| `GOOGLE_AUTH_SECRET`     | (비어 있음) | 그 클라이언트의 시크릿.                                                                                                                                                 |

Apple과 Google은 모두 사람들을 `https://<your domain>/auth/v1/callback`으로 돌려보내요. 이 주소를 그대로 등록하세요. Apple에서는 Services ID의 반환 URL이고, Google에서는 웹 클라이언트의 승인된 리디렉션 URI예요. Apple과 Google이 `CASAMA_PUBLIC_URL`이 아닌 다른 이름으로 인증 서비스에 접근한다면, 그 전체 주소를 `AUTH_CALLBACK_URL`에 설정하세요.

1. Apple Developer 계정에서 앱 id `ai.casama.app`에 Sign in with Apple을 켜세요. Services ID와 키를 만드세요. `APPLE_AUTH_CLIENT_IDS`에 Services ID를 먼저, 그다음 `ai.casama.app`을 넣으세요.
2. Google Cloud에서 웹 OAuth 클라이언트(iOS나 Android 클라이언트 말고)를 만들고 id와 시크릿을 복사하세요.
3. 값을 `.env`에 추가하고 `casama selfhost up`을 실행하세요.

Apple은 Sign in with Apple을 쓰는 앱이 계정 삭제 시 그 사람의 Apple 토큰을 취소하도록 요구해요. 서버에 같은 Sign in with Apple 키를 주면 서버가 이를 처리해요. 앱이 로그인할 때 Apple에서 받은 정보를 넘겨주고, 계정을 삭제하면 Apple에서 취소돼요.

| 이름                       | 기본값                | 설명                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (비어 있음)                | Sign in with Apple 키: `.p8` 파일의 내용 또는 경로. |
| `APPLE_SIGNIN_KEY_ID`      | (비어 있음)                | 키의 id.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (비어 있음)                | Apple 팀 id.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | 시스템 시트가 로그인할 때 쓰는 앱 id.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | 브라우저 로그인이 쓰는 Services ID.                       |

## 패스키

설정 → 패스키에서 패스키를 추가하면 패스키(Face ID, 지문, 화면 잠금)로 로그인할 수 있어요. 내 서버에서는 내 도메인의 브라우저에서 작동해요. App Store와 Google Play 앱은 `casama.ai`에 묶여 있어서, 다른 서버에 연결하면 패스키를 숨겨요.

| 이름                 | 기본값               | 설명                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true`로 두면 패스키가 켜져요.                                                               |
| `PASSKEY_RP_ID`      | (비어 있음)               | `https://`를 뺀 도메인(예: `casama.example.com`). 켜면 필수예요.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | 공개 주소 외에 웹 앱을 제공하는 주소가 더 있다면 그 주소들(쉼표로 구분). |

패스키는 도메인에 속해요. 나중에 `PASSKEY_RP_ID`를 바꾸면 모두가 패스키를 다시 추가해야 해요.

iPhone과 Mac은 Apple 시스템 시트를 쓰므로 클라이언트 id 목록에 `ai.casama.app`이 있어야 해요. Android, Windows, Linux, 웹은 브라우저를 여는데, 시크릿은 이때 쓰여요. `ADDITIONAL_REDIRECT_URLS`에 `casama://app/login-callback`(Android)과 `http://127.0.0.1:*/auth/callback`(Windows, Linux)을 유지하세요. 웹 앱을 다른 주소에서 제공한다면 그 주소도 추가하세요.

## 모델과 AI Gateway

사람들은 앱(설정 → 모델 키)이나 `casama credential add`로 자신의 모델 키를 추가해요. 로컬 Ollama를 포함해 OpenAI 호환 엔드포인트라면 무엇이든 돼요. 이 설정은 서버 전체의 기본값을 바꿔요.

| 이름                        | 기본값            | 설명                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | OpenRouter를 쓰는 새 봇의 기본 모델.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | OpenAI를 쓰는 새 봇의 기본 모델.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh`, `max` 중 하나.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | 도구가 이 수보다 많은 봇은 나머지 도구를 필요할 때 불러와요. `0`이면 꺼져요.                                                       |
| `CHATGPT_SIGN_IN`           | `auto`(켜짐)        | `auto`, `on`, `off`. 사람들이 API 키 대신 자신의 ChatGPT 플랜을 쓸 수 있게 해요. 각 플랜은 그 소유자만 쓸 수 있어요. `auto`는 결제가 켜져 있지 않으면 켜져요. [ChatGPT 플랜 연결하기](/guide/bots#connect-a-chatgpt-plan)를 참고하세요. |
| `RUN_CONCURRENCY`           | `20`               | 워커 하나가 동시에 처리하는 실행 수. [확장](/self-hosting/operations#scaling)을 참고하세요.                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | 그 실행 중 워크스페이스 하나가 동시에 진행할 수 있는 수. 나머지 실행은 차례를 기다려요. `0`이면 제한이 꺼져요. |
| `AI_GATEWAY_URL`            | (비어 있음)            | 모델 호출을 Cloudflare AI Gateway를 거쳐 보내요: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (비어 있음)            | 인증이 필요한 게이트웨이용 토큰으로, `cf-aig-authorization`으로 전송돼요.                                                              |
| `GOOGLE_AI_API_KEY`         | (비어 있음)            | 서버 전체용 Google AI 키. 자체 Gemini나 OpenAI 키가 없는 워크스페이스의 실시간 통화가 이 키를 써요. 그 통화 비용은 내가 Google에 내요. |
| `LIVE_CALL_RELAY`           | `on`               | `on` 또는 `off`. 결제가 켜져 있으면 크레딧으로 내는 실시간 통화는 API(`PUBLIC_API_URL`)를 거치고, 앱이 보고한 양이 아니라 Gemini가 보고한 양으로 청구돼요. 결제가 꺼져 있거나 `off`면 앱이 Gemini와 직접 통신해요. |

`AI_GATEWAY_URL`을 설정하면 OpenAI, Anthropic, Google, xAI, OpenRouter 키의 호출이 캐싱, 로그, 속도 제한을 위해 게이트웨이를 거쳐요. 자체 기본 URL이 있는 자격 증명은 그 URL을 그대로 써요.

**로컬 모델.** 서버에서 실행 중인 Ollama를 쓰려면 [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress)로 서버가 Ollama에 접근할 수 있게 한 다음, 워커 컨테이너가 접근할 수 있는 주소로 OpenAI 호환 자격 증명을 추가하세요. Docker Desktop에서는 `host.docker.internal`이에요.

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Linux에서는 대신 호스트의 LAN 주소를 쓰세요(예: `http://192.168.1.20:11434/v1`).

`--embedding-model embeddinggemma`를 추가하면(`ollama pull embeddinggemma` 후) 기억 검색도 로컬에서 실행되고, 이미지를 읽지만 이름으로 인식되지 않는 모델에는 `--vision-model <name>`을 추가하세요. 자세한 내용은 [로컬 모델](/guide/bots#local-models)에 있어요.

## 오브젝트 저장소

컴퓨터의 홈 폴더는 절전할 때 오브젝트 저장소에 아카이브되고, 체크포인트도 그곳에 보관돼요. 기본으로 감독자는 이를 `objects` Docker 볼륨에 저장하며, 호스트가 하나라면 추가로 필요한 것이 없어요.

S3 호환 저장소(`s3` 프로필의 SeaweedFS, Cloudflare R2, AWS S3 등)를 쓰려면 감독자가 다음 설정을 읽어요.

| 이름                    | 기본값                | 설명                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (파일 시스템)           | S3 호환 저장소를 쓰려면 `s3`.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | 파일 시스템 저장소용 폴더.                                     |
| `S3_BUCKET`             | `s3`이면 필수     | 버킷 이름.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | 엔드포인트(예: `http://casama-s3:8333`, `https://<account>.r2.cloudflarestorage.com`). |
| `S3_REGION`             | (비어 있음)                | 리전(예: R2는 `auto`).                                   |
| `S3_ACCESS_KEY_ID`      | (비어 있음)                | 액세스 키. `s3` 프로필은 이 키로 SeaweedFS 사용자도 만들어요.  |
| `S3_SECRET_ACCESS_KEY`  | (비어 있음)                | 시크릿 키.                                                          |
| `S3_PREFIX`             | (비어 있음)                | 버킷 안의 키 접두사.                                        |
| `S3_CREATE_BUCKET`      | (꺼짐)                  | `true`로 두면 시작할 때 버킷을 만들어요.                                  |

::: warning 기본 제공 compose 파일은 이 값을 감독자에 전달하지 않아요
`s3` 서비스에는 `S3_ACCESS_KEY_ID`와 `S3_SECRET_ACCESS_KEY`만 전달돼요. 감독자를 S3로 바꾸려면 [고급 설정](#advanced-settings)에 나온 대로 compose 파일의 `supervisor` 서비스 `environment:`에 설정을 추가하세요. 저장소를 바꿔도 기존 아카이브는 옮겨지지 않으므로, 컴퓨터가 절전하기 전에 바꾸거나 `objects` 볼륨의 내용을 직접 버킷으로 복사하세요.
:::

같은 호스트에서 SeaweedFS를 쓴다면:

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

그런 다음 프로필과 함께 시작하세요.

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup`은 `objects` 볼륨만 아카이브해요. S3를 쓴다면 저장소 제공업체의 도구로 버킷을 백업하세요.

### 라이브러리 파일

API와 워커는 두 번째 저장소도 써요. 봇이 답장으로 건네주는 파일(라이브러리가 버전과 함께 보관해요)과 채팅의 사진, 동영상, 소리가 여기에 저장돼요. 기본으로는 `/data/library`에 마운트된 `library` Docker 볼륨이에요. 대신 S3 호환 저장소에 두려면 `.env`에 다음을 설정하세요. Compose가 API와 워커에 전달해요.

| 이름                            | 기본값         | 설명                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (파일 시스템)    | S3 호환 저장소를 쓰려면 `s3`.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | 파일 시스템 저장소용 폴더.                   |
| `LIBRARY_S3_BUCKET`             | `s3`이면 필수 | 버킷 이름.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | 엔드포인트(예: R2 주소).               |
| `LIBRARY_S3_REGION`             | `auto`          | 리전.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (비어 있음)         | 액세스 키.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (비어 있음)         | 시크릿 키.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | 버킷 안의 키 접두사.                      |

예약된 `backup` 컨테이너는 `library` 볼륨(`library.tar.gz`)을 포함해요. `casama selfhost backup`은 포함하지 않아요. [서버 백업하기](/self-hosting/operations#back-up-your-server)를 참고하세요.

## 컴퓨터와 샌드박스

이 설정은 감독자에 넣어요. 호스팅 제공업체와 그 설정은 [컴퓨터 제공업체](/self-hosting/computers)에 있어요.

| 이름                 | 기본값                 | 설명                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | 새 컴퓨터마다 할당할 메모리(MB). 스왑도 같은 양으로 제한돼요. API는 크기가 기록되지 않은 컴퓨터도 이만큼으로 계산해요. |
| `COMPUTER_HOST_MEMORY_GB` | 설치 프로그램이 설정 | 호스팅되는 모든 컴퓨터가 합쳐서 쓸 수 있는 메모리(GB). 이를 넘는 시작은 `capacity_full`로 대기해요. 설치 프로그램은 머신 메모리에서 4 GB를 뺀 값(최소 2)으로 설정해요. `0`은 제한 없음이에요. [서버 용량](/self-hosting/operations#server-capacity)을 참고하세요. |
| `WARM_POOL_SIZE`     | `0`(꺼짐)               | 새 컴퓨터가 바로 시작되도록 미리 시작해 대기시켜 둘 헤드리스 컴퓨터 수. Docker 제공업체에서만 써요.         |
| `SANDBOX_RUNTIME`    | 설치 프로그램이 설정    | 컴퓨터용 Docker 런타임: gVisor는 `runsc`, Docker 기본값은 비워 두세요.                                 |

## 네트워크와 이그레스

| 이름                    | 기본값           | 설명                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (비어 있음)           | API와 워커가 호출할 수 있는 사설 네트워크. 쉼표로 구분한 CIDR(예: `192.168.1.0/24`). 그 밖의 사설 주소는 모두 차단돼요.     |
| `TURN_PUBLIC_HOST`      | 설치 프로그램이 설정 | 시청자가 TURN 릴레이에 접속할 때 쓰는 호스트 이름. 도메인, `--local`이면 `localhost`, `--lan`이면 LAN 주소예요.                                                 |
| `TURN_HOST_PORT`        | `3478`            | TURN 릴레이를 공개하는 호스트 포트이자 시청자에게 알려 주는 포트. 3478이 사용 중이면 "이 컴퓨터에서 Casama 실행"이 포트를 옮겨요.              |
| `TURN_BIND`             | `0.0.0.0`         | TURN 포트가 대기하는 주소. `--local`은 `127.0.0.1`로, `--lan`은 `0.0.0.0`으로 설정해요.                                                                            |

`OUTBOUND_ALLOW_CIDRS`는 서버가 봇과 사람을 위해 보내는 호출에 적용돼요. Ollama 같은 모델 엔드포인트, Vaultwarden 같은 비밀번호 관리자, 연결, MCP 서버, 기억 백엔드가 여기에 해당해요. 컴퓨터가 접근할 수 있는 범위는 바뀌지 않아요. 이그레스 프록시는 컴퓨터에 대해 사설, 루프백, 링크 로컬(클라우드 메타데이터), CGNAT, 멀티캐스트, 예약 주소를 항상 차단해요.

## 음성 통화와 전화 통화

봇이 워크스페이스 자체 Twilio 계정으로 다른 번호에 전화를 거는 기능은 만들어져 있지만 지금은 꺼져 있어요. 써 보려면 서버에 `PHONE_CALLS=true`를 설정하고(봇에게 `voice.call` 도구가 생겨요) 앱을 `--dart-define=PHONE_CALLS=true`로 빌드하세요(관리자에게 **워크스페이스 설정** → **전화 통화**가 보여요). Twilio가 `PUBLIC_API_URL`로 콜백하므로 공개 `https://` 주소가 필요해요(Compose는 이를 `CASAMA_PUBLIC_URL`로 설정해요).

PushKit으로 iPhone에 통화 벨을 울리고, 무언가 바뀌는 즉시 iPhone과 Mac 위젯을 새로 고치려면, 서버에 앱 번들용 APNs 토큰 키가 필요해요.

| 이름            | 기본값   | 설명                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (비어 있음)   | APNs 토큰 키: `.p8` 파일의 내용.     |
| `APNS_KEY_ID`   | (비어 있음)   | 키의 id.                                      |
| `APNS_TEAM_ID`  | (비어 있음)   | Apple 팀 id.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | 앱의 VoIP 푸시 토픽.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | 앱의 번들 id. 위젯 푸시는 `<bundle id>.push-type.widgets`로 가요. |

키가 없어도 Casama Cloud에 연결된 서버는 다른 알림처럼 Casama Cloud 릴레이를 통해 위젯 새로 고침 푸시를 보내요. 푸시에는 무언가 바뀌었다는 사실만 담기고, 위젯은 표시할 내용을 내 서버에서 가져와요. 연결도 키도 없으면 iPhone과 Mac 위젯은 자체 일정에 따라 새로 고쳐지고, Android 위젯은 `FCM_SERVICE_ACCOUNT`로 새로 고쳐져요.

워치 앱(Apple Watch와 Wear OS)은 워치가 서버 주소를 알 수 없으므로 자체 키로 내 서버에 접속하고 휴대폰 앱을 통해 로그인해요. 워치 앱의 푸시도 같은 릴레이를 거쳐요. [Apple Watch의 Casama](/guide/apple-watch)를 참고하세요.

## 푸시 알림

| 이름                   | 기본값   | 설명                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (비어 있음)   | 앱을 빌드할 때 쓴 Firebase 프로젝트의 서비스 계정 JSON(한 줄로). 설정하지 않으면 푸시가 없어요. |
| `FCM_SENDER_ID`        | (비어 있음)   | 그 Firebase 프로젝트의 번호(발신자 id). Casama for Chrome이 이 값으로 푸시를 등록해요. 설정하지 않으면 확장 프로그램은 Chrome이 열려 있는 동안 1분마다 확인해요. |

푸시는 서비스 계정과 같은 Firebase 프로젝트로 빌드한 앱에만 전달돼요. 푸시가 없어도 앱 안의 수신함에는 모든 알림이 표시돼요.

App Store와 Google Play의 앱은 Casama의 Firebase 프로젝트로 빌드되므로, 직접 만든 키로는 그 앱에 푸시를 보낼 수 없어요. 대신 서버를 Casama Cloud에 연결하면, `FCM_SERVICE_ACCOUNT`가 비어 있는 한 알림과 통화 벨이 그쪽을 거쳐 무료로 전달돼요. 내 컴퓨터에 있는 서버라면 `casama selfhost remote on`, 자체 도메인이 있는 서버라면 `casama selfhost remote link`를 쓰세요. **비공개 알림**을 켜면 알림에 텍스트가 담기지 않아요. [휴대폰에서 내 서버 사용하기](/self-hosting/remote-access#notifications)를 참고하세요.

## 연동

| 이름                          | 기본값   | 설명                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (비어 있음)   | Gmail, Calendar, Drive 연결용 Google OAuth 클라이언트.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (비어 있음)   | 그 클라이언트의 시크릿.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (비어 있음)   | 한 번 로그인으로 쓰는 Zoho 앱(Mail, CRM, Desk, Books)용 Zoho OAuth 클라이언트. [연결](/guide/connections#zoho)을 참고하세요.                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (비어 있음)   | 그 클라이언트의 시크릿.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (비어 있음)   | 자동 등록을 지원하지 않는 앱용 OAuth 클라이언트로, 앱 id별 JSON이에요: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (비어 있음)   | 서버 전체용 Composio 키. 서버에 없는 클라이언트가 있어야 로그인할 수 있는 앱(GitHub, Slack, Asana, Google 클라이언트가 없을 때의 Google 앱 등)에 **Composio로 로그인**이 나타나요. 관리 콘솔의 서비스 탭에서 사람들 자신의 계정으로 다시 바꿀 수 있어요. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | 앱 로그인 후 공급업체가 사람들을 돌려보내는 곳. 공급업체가 다른 주소를 꼭 써야 할 때만 바꾸세요.                                 |
| `SEARXNG_URL`                 | (비어 있음)   | 자체 검색 키(Brave Search, Tavily, Parallel, Serper)가 없는 워크스페이스의 웹 검색에 쓰는 SearXNG 인스턴스. 무료예요. `./install.sh --search`가 하나를 실행해요(`http://searxng:8080`). 설정에서 JSON 결과를 허용해야 해요. 항상 마지막 순서로 시도해요. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | 키가 없는 워크스페이스를 위한 서버 자체 웹 검색과 시도 순서. 하나가 실패하거나 결과가 없으면 다음 것이 답해요. 이름: `parallel`, `serper`, `deepseek`, `searxng`. 키가 없는 제공업체는 건너뛰어요. 결과는 워크스페이스별로 6시간 동안 보관돼요. |
| `PARALLEL_API_KEY`            | (비어 있음)   | 서버의 [Parallel](https://parallel.ai) Search 키(검색 1,000회당 $1). 비용은 서버가 내고, 사용량에 검색별 비용이 표시돼요. |
| `SERPER_API_KEY`              | (비어 있음)   | 서버의 [Serper](https://serper.dev) 키로, Google 검색 결과를 줘요(검색 1,000회당 $1). |
| `DEEPSEEK_SEARCH_API_KEY`     | (비어 있음)   | DeepSeek Search API용 DeepSeek API 키(1,000회당 $0.75). `SEARCH_PROVIDER_ORDER`에 `deepseek`이 있을 때만 쓰이며, 이때 검색은 중국에 있는 DeepSeek 서버로 가요. |
| `UNSPLASH_ACCESS_KEY`         | (비어 있음)   | 화면 모드의 배경 화면 사진 검색. 없으면 앱이 자체 패턴과 사진을 제공해요.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | 테마, 색 구성표, 배경 화면, 스킬, 앱, 스타터 봇, 루틴 아이디어, 검토된 플러그인을 모은 공개 갤러리. `off`로 설정하면 꺼져요. 포크는 여기에 다른 주소를 넣을 수 있어요. 갤러리에 연결할 수 없어도 기본 제공 스타일, 스킬, 앱, 봇은 그대로 있어요. |
| `GITHUB_API_TOKEN`            | (비어 있음)                     | GitHub에서 플러그인, 팩, 스킬을 가져올 때 쓰는 GitHub 토큰. 없으면 GitHub가 서버에 시간당 API 호출 60회만 허용해요(Casama는 raw.githubusercontent.com에서 공개 파일을 읽으므로 한 번 가져올 때 호출이 몇 번 들어요). 있으면 5,000회예요. 공개 저장소(읽기 전용) 권한이 있는 세분화된 토큰이면 충분해요. 워크스페이스 자체의 `GITHUB_TOKEN` 시크릿으로는 여전히 그 워크스페이스의 비공개 저장소를 열 수 있어요. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (비어 있음)                     | 서버 전체가 함께 쓰는 Telegram 봇용 @BotFather 봇 토큰(Telegram에서 탭 한 번으로 연결과 가입). [채팅 앱](/guide/chat-apps#casama-s-telegram-bot)을 참고하세요. |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (비어 있음)                  | 호스팅 봇의 Telegram 웹훅 호출을 검증하는 임의의 비밀 값(16자 이상). |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (비어 있음) | 서버 전체가 함께 쓰는 Discord 앱. 사람들은 Discord로 한 번 로그인한 뒤 봇에게 DM을 보내거나 `/ask`를 써요. API와 워커에 설정하세요. 워커가 Gateway 연결 하나를 유지해요. [채팅 앱](/guide/chat-apps#casama-s-discord-bot)과 `infra/discord/`를 참고하세요. |
| `DISCORD_SERVER_INVITE_URL` | (비어 있음)                  | 내 Discord 서버 초대 링크. 봇과 함께 있는 서버가 없어서 봇이 DM을 열 수 없는 사람에게 제공돼요. |
| `EMAIL_SIGNUP_NAME`           | (비어 있음)                     | 이메일로 시작하고 대화하는 데 쓰는, 호스팅 메일 도메인의 로컬 부분(예: `get`). [Casama에 이메일 보내기](/guide/chat-apps#email-casama-get-casama-app)를 참고하세요. |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | `EMAIL_SIGNUP_NAME` 주소에서 하루에 보내는 설정/연결 이메일의 최대 수. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (비어 있음)                     | `/hooks/messenger/hosted`의 서버 전체 Messenger 봇용 Facebook 페이지 액세스 토큰. [Messenger의 Casama](/guide/chat-apps#casama-in-messenger)를 참고하세요. |
| `MESSENGER_HOSTED_APP_SECRET` | (비어 있음)                     | 호스팅 Messenger 웹훅의 `X-Hub-Signature-256`을 검증하는 Meta 앱 시크릿. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (비어 있음)                   | `/hooks/messenger/hosted`에서 Meta 웹훅 핸드셰이크에 쓰는 임의의 확인 토큰(16자 이상). |

채팅의 지도 카드는 서버 설정이 아니라 앱 빌드 시점의 키를 써요. [지도 카드](/develop/contributing#map-cards)를 참고하세요.

각 OAuth 앱에 `https://casama.example.com/oauth/callback`을 리디렉션 URI로 등록하세요. [연결](/guide/connections)을 참고하세요.

### 갤러리

`GALLERY_URL` 외의 갤러리 설정. 기본값이면 거의 모든 서버에 맞아요.

| 이름                   | 기본값                                    | 설명 |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | 갤러리에 서명이 꼭 있어야 하는지 여부. `required`: 서버는 `manifest.sig`가 공개 키로 확인되는 카탈로그만 신뢰하고, 그렇지 않으면 갤러리를 사용할 수 없음으로 표시해요. `optional`: 카탈로그에 서명이 있으면 확인해요(확인되지 않는 서명이면 여전히 사용할 수 없음). `off`: 확인하지 않아요. 공개 키가 없으면 꺼져요. |
| `GALLERY_PUBLIC_KEY`   | (비어 있음)                                    | 카탈로그의 Ed25519 공개 키(원시 32바이트의 base64). 비어 있으면 기본 `GALLERY_URL`에는 Casama 자체 키를 쓰고, 다른 주소에는 키가 없어요. 직접 카탈로그에 서명할 때 설정하세요(CI의 `GALLERY_SIGNING_KEY`). |
| `GALLERY_SOURCES`      | (비어 있음)                                    | 기본 카탈로그 옆에 둘 추가 카탈로그(쉼표로 구분): `url`, `name=url`, `name=url#<base64 public key>`. 항목은 `team:weekly-review` 같은 id로 표시돼요. 각 폴더는 갤러리와 같은 구조로 만들고 같은 `node gallery/check.mjs`로 확인해요. 하나에 연결할 수 없으면 그 카탈로그의 항목만 빠져요. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | 갤러리 항목의 "120명이 사용 중" 같은 숫자를 가져오는 곳. Casama의 공개 집계 수치예요(10명 미만은 표시하지 않아요). `off`로 두면 숨겨져요. 내 서버 자체의 설치 정보는 어디에도 전송되지 않아요. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | **갤러리에 제출**이 풀 리퀘스트를 여는 곳(`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (비어 있음)                                    | 그 저장소에 브랜치를 푸시하고 풀 리퀘스트를 열 수 있는 GitHub 토큰. 비어 있으면 이 서버에서 **갤러리에 제출**이 꺼져요. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Casama Cloud 전용(결제 켜짐): 제출한 항목의 활성 사용자가 일정 수에 이르면 제출한 사람에게 주는 크레딧으로, JSON(활성 사용자 → 크레딧) 형식이에요. 각 항목은 단계마다 한 번씩만 보상을 받아요. `off`로 두면 보상이 꺼져요. 이메일이 확인되고, 계정이 만들어진 지 7일 이상이며, 항목으로 성공한 실행이 있는 사람만 수에 들어가요(항목 작성자는 제외). 기여자 한 명은 한 달(UTC 기준 달력 월)에 최대 $110까지 받고, 나머지는 기록해 두었다가 다음 달에 지급해요. |

오프라인 서버는 로컬 사본을 읽을 수 있어요. `casama gallery mirror <dir>`로 만든 폴더를 제공하고 `GALLERY_URL`이 그 폴더를 가리키게 하세요. 이 명령은 내려받으면서 서명을 확인해요.

## 결제

결제는 Casama Cloud용이에요. 기본 제공 compose 파일은 API와 워커에 `BILLING_ENABLED=false`를 설정하므로 Cloud 플랜, 결제 화면, 크레딧 한도가 없고 결제 관련 설정도 적용되지 않아요. 내 서버가 허용하는 범위는 [라이선스](/self-hosting/licenses)에 따라 정해져요. `auto`가 결제 여부를 따르는 설정은 자체 호스팅 동작을 유지해요. `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION`, `REFERRALS`는 꺼진 채로, `CHATGPT_SIGN_IN`은 켜진 채로 있어요.

무료 플랜과 선물 코드(`scripts/comps.sh`, `/v1/admin/comps` 경로)도 결제의 일부예요. 인스턴스 소유자가 켜기 전까지는 꺼져 있고, 결제가 없는 서버에는 줄 것이 없어요. `COMP_LINK_BASE`(기본값 `https://casama.ai/g`)는 새 선물 코드의 링크가 가리키는 곳이에요.

컴퓨터 사용 시간은 실행하는 쪽이 실제로 드는 비용으로 기록돼요. E2B와 Daytona는 공개 가격으로, Docker는 서버의 일부 비용으로 계산해요. 가격은 `COMPUTER_RATES`로 바꿀 수 있어요. 제공업체별(`docker`, `e2b`, `daytona`, `local`, `casama-cloud`) JSON으로, vCPU 시간당, GB 시간당 USD로 적어요: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. 관리 콘솔의 비용 표에 저장한 요율이 `COMPUTER_RATES`보다 우선해요(아래 참고).

### 관리 콘솔의 모델, 가격, 목록

인스턴스 소유자는 릴리스나 재시작 없이 관리 콘솔에서 이 값을 바꿀 수 있어요(D-373, D-374). 각 항목은 JSON으로 열리고, 옆에 복사해 쓸 수 있는 기본 제공 값이 있어요. 저장할 때 모든 행을 확인하고, 문제가 있으면 무엇이 잘못됐는지 목록과 함께 값 전체를 거부해요. 저장한 값은 1분 안에 모든 프로세스에 적용돼요. 값이 비어 있으면 기본 제공 값을 써요. 더 새롭거나 오래된 서버가 읽을 수 없는 행은 건너뛰고 기본 제공 값이 대신 쓰여요.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| 위치 | 내용 | 우선 적용 대상 |
| --- | --- | --- |
| 서비스 > 모델 카탈로그 | 제공업체별 기본, 소형, 테스트, 추천 모델. 가격과 기능 행(정확한 id 또는 `pattern` 정규식). OpenRouter 모델의 이미지 가격. 가격은 100만 토큰당 USD(이미지 가격은 이미지당)이며, $1,000(이미지당 $5)를 넘는 값은 거부돼요. | 코드에 있는 행. 제공업체의 실시간 가격 목록이 알려 주는 가격은 여전히 행보다 우선하고, `DEFAULT_MODEL_OPENROUTER`와 `DEFAULT_MODEL_OPENAI`는 여전히 카탈로그의 기본값보다 우선해요. |
| 가격 > 비용 표 | 음성(음성 인식 분당, Gemini 음성 1,000자당, Gemini Live 분당), Gemini Live 토큰 가격, 제공업체별 컴퓨터 요율, 미디어(이미지당, 동영상 초당), 그리고 판매 중인 도메인 끝자리와 구매 한도(워크스페이스의 첫 달 3개, 그 뒤로 월 10개). | 코드에 있는 값. 컴퓨터는 `COMPUTER_RATES`, 끝자리는 `CASAMA_DOMAINS_TLDS`(둘 다 저장된 값이 없을 때 쓰여요). 이 값으로 돌아가려면 `"domain_tlds": null`을 저장하세요. |
| 서비스 > 브라우저 보호 사이트 | 보호 기능에서 기본으로 꺼져 있는 종류(`banking`, `health`, `passwords`, `government`)에 추가한 호스트. | 없음: 추가만 해요. 코드에 있는 목록은 항상 확인되고, 사람들은 여전히 종류를 다시 켤 수 있어요. Chrome 확장 프로그램은 한 시간에 한 번 `GET /v1/browser-guard`에서 이를 읽어요. |
| 서비스 > 통화 한도 | 실시간 통화와 봇 벨(D-426): 조용한 통화가 끊기기까지의 `silence_seconds`(60, 20–900), `heartbeat_seconds`(15, 5–60), 앱이 하트비트를 보내지 않은 통화를 서버가 끝내기까지의 `abandoned_seconds`(60, 60–900), `max_call_minutes`(60, 5–240), 한도 전에 봇이 사람에게 경고하는 시점인 `warning_seconds`(60, 15–300), 한 사람이 하루에 받는 벨 수 `ring_daily_cap`(3, 0–20, 0이면 봇이 벨을 울리지 않음), 봇이 같은 사람에게 다시 벨을 울리기까지의 `ring_cooldown_minutes`(30, 0–1440). `{"limits": {...}}`와 함께 `GET`/`PUT /v1/admin/call-limits`로도 설정할 수 있어요. | 코드에 있는 기본값. 범위를 벗어난 값은 저장할 때 거부돼요. 하트비트는 `abandoned_seconds`의 3분의 1 이하로, 경고는 가장 긴 통화의 절반 이하로 유지돼요. 앱은 다음에 시작하는 통화부터 무음 한도와 하트비트를 적용해요. |

가격을 바꾸면 그 뒤의 사용 비용이 바뀌고, 이미 청구된 금액은 바뀌지 않아요. 모델 키 화면의 제공업체(어떤 것을 채팅용으로, 어떤 것을 다른 키로, 어떤 순서와 안내로 보여 줄지)는 서버의 `/v1/config`에서 `key_providers`로 받아요. 이전 앱은 자체 목록을 써요.

먼저 말 걸기와 설정 프롬프트는 관리 콘솔에 없어요. 갤러리 콘텐츠라서 검토된 풀 리퀘스트로 바꾸며, 기본 제공 텍스트가 대체 수단이에요. [갤러리 카탈로그 형식](/develop/gallery-format#prompts)을 참고하세요.

### Casama Cloud만 쓰는 설정

서버는 이 값을 읽고 compose 파일도 대부분 전달하지만, `BILLING_ENABLED=true`일 때만 효과가 있어요. 내 서버에서는 비워 두세요.

| 이름 | 용도 |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | 웹, App Store, Google Play 결제 |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | 친구 초대 보상 |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: 크리에이터 코드와 수수료(결제가 켜지면 함께 켜져요. 지급은 Tolt) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | 가입 남용 방지 |
| `CASAMA_LINK_CLOUD` | 다른 서버에 Casama Link 제공(결제가 켜져 있으면 기본으로 켜짐) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | 연결된 서버의 모델 호출과 컴퓨터가 어디로 가고 얼마인지 |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | `CLOUD_MODEL_UPSTREAM_KEY`의 호출을 어떤 OpenRouter 제공업체가 처리할지. 같은 모델도 여러 제공업체가 몇 배씩 다른 가격으로 팔고, 각자 프롬프트 캐시를 따로 가져요. `price`(기본값)는 가장 저렴한 곳부터, `throughput`과 `latency`는 속도순으로 시도하고, `off`는 OpenRouter 자체의 분산 방식에 맡겨요. `CLOUD_MODEL_PROVIDERS`는 나머지보다 먼저 순서대로 시도할 제공업체 태그 목록이에요(쉼표로 구분, 예: `wafer,deepinfra/fp8`). 워크스페이스 자체의 OpenRouter 키에는 영향이 없어요 |
| `CLOUD_MODEL_CHAT_SORT` | 사람이 기다리고 있는 채팅의 모델 단계에 쓸 다른 정렬 방식(`price`, `throughput`, `latency`). 우리 테스트에서 `throughput`은 약 3배 가격에 약 2.4배 빨리 답했어요. 루틴, 먼저 말 걸기, 백그라운드 작업은 `CLOUD_MODEL_PROVIDER_SORT`를 그대로 써요. 기본으로는 설정되지 않아 채팅도 그 정렬을 써요 |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | OpenRouter가 그 채팅 단계를 제공할 수 있는 정밀도. 설정하지 않으면 도구 호출을 테스트하지 않은 4비트와 6비트 호스트(int4, fp4, mxfp4, nvfp4, fp6)는 빼고, 정밀도를 밝히지 않은 호스트는 유지해요. 쉼표로 구분한 목록(예: `fp8,bf16`)을 넣으면 그것으로 바뀌고, `off`는 모두 허용해요. 루틴과 백그라운드 작업에는 영향이 없어요 |
| `CLOUD_MODEL_SMART` | 실행이 막혔을 때 모델 호출 한 번에 쓸 더 강력한 모델. 같은 단계가 두 번 연속 실패했거나, 두 단계 연속으로 사람에게 넘겨야 했을 때 쓰여요. 그런 다음 실행은 원래 모델로 돌아가요. 서버의 공유 OpenRouter 키와 기본 모델로 실행되는 경우에만 쓰고, 워크스페이스 자체 키나 직접 고른 모델에는 쓰지 않아요. 그 모델은 해당 OpenRouter 키에서 허용되어 있어야 해요(모델 허용 목록이 있는 키는 거부하고, 호출은 실행의 원래 모델로 돌아가요). 기본으로는 설정되지 않아 꺼져 있어요 |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | 연결된 서버의 주소와 터널을 담는 영역(zone)과 Cloudflare 계정 |
| `CASAMA_LINK_SIGN_IN_URL` | 워크스페이스 관리자가 연결 코드를 승인하는 곳(기본값 `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | 확인 신호를 보내지 않는 서버의 터널 제거(`off`, `dry-run`, `on`. 14일 후) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | 터널 수와 DNS 레코드 수에 대해 인스턴스 소유자에게 경고하는 기준(터널 700개, 레코드 200개) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | 컴퓨터에서 떨어져 있을 때 실시간 화면용 릴레이(Cloudflare의 TURN 서비스) |
| `TREG_API_KEY`, `TREG_RESALE` | Treg를 통한 유료 데이터 재판매 |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | 도움말 및 지원: 앱에서 보낸 메시지가 가는 곳(기본값 support@casama.ai, 내 이메일 설정으로 발송)과 `CLOUD_MODEL_UPSTREAM_KEY`로 실행되는 무료 지원 도우미(모델, 일일 지출 한도 $10, 1인당 하루 60개 메시지, 새로 고침할 문서) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | 로그인하지 않은 방문자를 위한 공개 웹 페이지의 Casama 도움말: 문서를 바탕으로 답하고 계정은 보지 않아요. 프로덕션에서는 Cloudflare Turnstile 키가 있어야만 실행되므로, 설정하지 않으면 꺼져 있어요. 자체 모델 키(없으면 `CLOUD_MODEL_UPSTREAM_KEY`), 모델, 일일 지출 한도($5), 방문자 주소 하나가 하루에 보낼 수 있는 메시지 수(20), 호출할 수 있는 페이지 |
| `ABUSE_INBOX` | 앱 안에서 접수된 신고를 이메일로 보내는 곳(기본값 abuse@casama.ai). 관리 콘솔 > 신고에도 표시돼요 |
| `WEB_RISK_API_KEY` | Web Risk API를 켠 Google Cloud API 키. 이 키가 있으면 공개 페이지와 사이트가 새로 생기거나 바뀔 때, 그리고 매주 다시 Google의 악성 코드 및 피싱 목록과 대조해요. 목록에 있는 페이지는 관리 콘솔 > 신고에서 승인하거나 내릴 때까지 보류돼요("이 페이지는 검토 중이에요"). 매월 처음 100,000회 조회는 무료이고(그 뒤로는 1,000회당 $0.50), 워커는 한 달에 95,000회에서 멈춰요. 설정하지 않으면 기본 제공 피싱 패턴 검사만 실행돼요(만든 지 7일이 안 된 페이지의 비밀번호나 카드 입력란, 또는 페이지 제목에 로그인 관련 단어와 함께 있는 큰 브랜드 이름) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | 플랜과 구매에 관한 이메일(무료 체험 종료, 결제 실패, 플랜 종료, 크레딧 부족)과 짧은 환영 이메일 시리즈. 환영 및 팁 이메일은 `EMAIL_POSTAL_ADDRESS`가 설정되어 있을 때만 발송되며, 모두 클릭 한 번으로 수신 거부할 수 있어요 |

## Casama Link

Casama Link는 내 서버를 Casama Cloud 워크스페이스에 연결해요. [Casama Link 개요](/guide/casama-link)를 참고하세요.

| 이름                | 기본값   | 설명                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (비어 있음)   | Casama Cloud의 주소: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (비어 있음)   | 서버의 Casama Link 키(`kcc_...`). 비어 있으면 Casama Link가 꺼져요. 서버는 이 키를 Vault에 한 번 저장한 뒤 그곳에서 읽어요. |

Casama Cloud 모델에는 이 두 값이 필요 없어요. **설정 → 모델 → Casama Cloud**(또는 `casama selfhost cloud-models on`)가 키를 직접 Vault에 저장하며, 서버를 다시 시작하지 않아요. `CASAMA_CLOUD_URL`이 없으면 서버는 `CASAMA_LICENSE_SERVER`(기본값 `https://api.casama.ai`)를 Casama Cloud 주소로 써요.

둘 다 설정하면:

- 키로 알림을 보낼 수 있고 `FCM_SERVICE_ACCOUNT`가 비어 있으면 알림이 Casama Cloud를 거쳐요.
- 키에 `computers` 범위가 있으면 `casama-cloud` 컴퓨터 제공업체를 쓸 수 있어요.
- 키에 `models` 범위가 있으면, 워크스페이스는 기본 URL이 `<cloud>/link/v1/models`이고 키가 Casama Link 키인 OpenRouter 모델 키를 추가할 수 있어요.

[클라우드 컴퓨터와 크레딧](/self-hosting/casama-link-cloud)을 참고하세요.

**원격 접속.** `casama selfhost remote on`(또는 데스크톱 앱의 **휴대폰에서 사용**)은 위의 두 값과 함께 아래 설정을 기록하고, 주소와 가입 설정을 바꿔요. 이 값들은 직접 설정하지 마세요. [설정되는 항목](/self-hosting/remote-access#what-gets-set)을 참고하세요.

| 이름                     | 기본값   | 설명                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: 서버가 Casama Link를 통해 공개 주소를 유지하고, `connector` 컨테이너가 실행되며(Compose 프로필 `link`), `turn` 컨테이너가 Casama Cloud 릴레이로 전달해요. |
| `CASAMA_INSTANCE_ID`     | (비어 있음)   | Casama Cloud에서 쓰는 이 서버의 id. 같은 id는 같은 주소를 받아요.    |
| `CASAMA_LOCAL_URL`       | (비어 있음)   | 서버가 설치된 컴퓨터에서의 주소로, 그 컴퓨터의 앱은 계속 이 주소를 써요. |
| `SIGNUP_INVITED_ONLY`    | (비어 있음)   | `true`: 대기 중인 워크스페이스 초대가 있는 이메일 주소만 계정을 만들 수 있어요. 가입 훅이 필요해요. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | 컴퓨터에서 떨어져 있을 때의 실시간 화면을 위해 `turn` 컨테이너가 봇 컴퓨터의 연결을 전달하는 곳. Casama Cloud의 릴레이와 일치해야 해요. |

Compose는 API에 `CASAMA_LINK_TOKEN_FILE`(`/link/token`, API가 `link` 볼륨에 커넥터의 비밀 값을 보관하는 곳)과 `CONNECTOR_URL`(`http://connector:2000`, 커넥터 준비 상태 확인)도 설정해요.

## 사이트와 도메인

사이트는 자체 주소로 웹에 올린 페이지예요([사이트와 도메인](/guide/sites-and-domains) 참고). 사이트는 페이지 포트(`PAGES_PORT`, Compose에서는 8790)에서 제공되며, `PAGES_URL`을 제공하는 같은 프로세스가 요청의 호스트 이름으로 구분해요.

사이트 도메인을 설정하기 전까지 사이트 주소는 꺼져 있어요.

1. 사이트 전용 도메인을 고르세요. 앱이나 API의 도메인은 절대 안 돼요. 그곳의 사이트가 앱의 쿠키를 읽을 수 있기 때문이에요. 예를 들어 `sites.example.com`이나 별도 도메인을 쓰세요.
2. 와일드카드 레코드를 페이지 포트로 지정하세요. `*.sites.example.com`과 `sites.example.com`을 서버(또는 8790 포트로 전달하는 터널이나 프록시)로 지정하고, 와일드카드 인증서를 쓰세요. Cloudflare Tunnel 뒤라면 `http://api:8790`으로 가는 포괄 인그레스 규칙 하나로 모든 주소를 처리할 수 있어요.
3. `CASAMA_SITES_ZONE=sites.example.com`을 설정하고 API를 다시 시작하세요.

| 이름                | 기본값            | 설명                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (비어 있음: 사이트 꺼짐) | 사이트 도메인. 각 사이트는 `https://<name>.<zone>`을 받아요.            |
| `CASAMA_SITES_SERVER_IPV4` | (비어 있음)     | 사람들이 자기 도메인을 연결할 때 루트 도메인(`example.com`)을 지정하는 주소. |
| `CASAMA_SITES_SERVER_IPV6` | (비어 있음)     | IPv6용으로 같은 값.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: 루트 도메인의 레코드가 서버를 가리키고, 도메인은 `www`로 전달돼요. `aname`: 사람들의 DNS 호스트가 루트 도메인에서 CNAME을 평탄화하고(ALIAS/ANAME), 루트 도메인을 바로 제공해요. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare와 Google | 연결된 도메인의 레코드를 확인하는 데 쓰는 DNS-over-HTTPS 리졸버(쉼표로 구분). |

`www`, `mail`, `api` 등 서버용으로 예약된 이름은 사이트가 쓸 수 없어요. `d-` 뒤에 16자가 붙는 이름도 연결된 도메인용으로 예약되어 있어 쓸 수 없어요.

### 연결된 도메인

서버가 어떤 호스트 이름에든 인증서를 만들 수 있게 되면, 사람들이 자기 도메인에 사이트를 올릴 수 있어요. 다음 중 하나를 고르세요.

- **자체 엣지**(`CASAMA_SITES_OWN_EDGE=true`): 이름이 처음 열릴 때 스택의 Caddy가 API(`http://api:8787/internal/tls-ask`)에 물어본 뒤 인증서를 만들어요. API는 운영 중인 사이트 주소이거나 증명이 있는 도메인 호스트일 때만 허락해요. 같은 스위치가 Caddy의 포괄 사이트(`sites-edge-true.caddy`)도 켜므로, 사이트 도메인의 주소도 이것으로 제공돼요. 80과 443 포트는 터널이 아니라 Caddy에 직접 닿아야 해요. 사람들은 `CASAMA_SITES_SERVER_IPV4`/`IPV6`를 가리키는 `A`/`AAAA` 레코드(또는 페이지 호스트를 가리키는 CNAME)와 도메인 소유를 증명하는 `TXT` 레코드를 추가해요.
- **Cloudflare for SaaS**(`CASAMA_SITES_CF_*` 설정 세 개): Cloudflare가 사이트 도메인 영역의 사용자 지정 호스트 이름에 대한 인증서를 만들어 주고, 터널은 계속 쓸 수 있어요.

| 이름                      | 기본값   | 설명                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: 내 Caddy가 인증서를 만들어요(온디맨드 TLS).        |
| `CASAMA_SITES_CF_ZONE_ID` | (비어 있음)   | Cloudflare for SaaS가 켜진, 사이트 도메인의 Cloudflare 영역.      |
| `CASAMA_SITES_CF_API_TOKEN` | (비어 있음) | 그 영역에만 SSL and Certificates: Edit 권한이 있는 토큰.            |
| `CASAMA_SITES_CF_API_URL` | Cloudflare API | 테스트용이에요.                                                 |

둘 다 없으면 **내 도메인 사용**이 제공되지 않아요. Casama를 통한 도메인 구매는 Casama Cloud 전용이며, 등록 대행 계정을 설정하지 않는 한 자체 호스팅 서버에서는 꺼져 있어요(저장소의 `docs/DOMAINS-RUNBOOK.md` 참고).

## 원격 측정과 관측

| 이름                           | 기본값                                   | 설명                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on`이면 일주일에 한 번 익명 수치를 보내요(아래 참고).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | 원격 측정 데이터를 보내는 곳.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto`(`SENTRY_DSN`이 있으면 Sentry, 없고 `POSTHOG_API_KEY`가 있으면 PostHog, 둘 다 없으면 사용 안 함), `sentry`, `posthog`, `none`. |
| `SENTRY_DSN`                   | (비어 있음)                                   | Sentry 프로토콜 DSN: sentry.io, 자체 호스팅 Sentry, GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (비어 있음)                                   | 오류 보고용 PostHog 프로젝트 키(`PRODUCT_ANALYTICS=on`이면 제품 분석에도 쓰여요).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on`이면 제품 이벤트와 일일 요약을 내 분석 도구(PostHog, Google Analytics 4, 또는 둘 다)로 보내요(Casama Cloud는 켜 둬요). 적어도 하나의 키가 필요해요. 수집을 거부한 사람과 워크스페이스는 건너뛰어요. |
| `ANALYTICS_PROVIDERS`          | (키가 있는 모든 제공업체)                | 제품 이벤트를 받을 제공업체: `posthog`, `ga4`, `posthog,ga4`, `none`. 비워 두면 키가 설정된 제공업체를 모두 써요. |
| `GA4_MEASUREMENT_ID`           | (비어 있음)                                   | Google Analytics 4(무료): 서버 이벤트용 웹 데이터 스트림의 측정 id(`G-…`).                       |
| `GA4_API_SECRET`               | (비어 있음)                                   | 그 스트림의 Measurement Protocol API 비밀 값(관리 → 데이터 스트림 → 해당 스트림 → Measurement Protocol API 비밀 값). |
| `GA4_PROPERTY_ID`              | (비어 있음)                                   | 선택 사항. 숫자로 된 GA4 속성 id. 아래 설정과 함께 쓰면 완전히 삭제된 계정이 GA4에서도 삭제돼요.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (비어 있음)                                   | 그 삭제에 쓰는, 해당 속성의 편집자 권한이 있는 Google 서비스 계정 JSON 키.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | 분석 및 오류 이벤트의 `environment` 태그: `production`, `staging`, `development`.                       |
| `INTERNAL_EMAILS`              | (비어 있음)                                   | 내 계정과 테스트 계정의 이메일 주소(쉼표로 구분). 이 계정들의 이벤트는 내부용으로 표시되어(PostHog에서는 `is_internal`, Google Analytics에서는 `traffic_type=internal`) 걸러낼 수 있어요. 주소 자체는 어느 서비스에도 전송되지 않아요. |
| `INTERNAL_EMAIL_DOMAINS`       | (비어 있음)                                   | 같은 기능을 도메인 전체(`example.com`)에 적용해요. 대소문자를 구분하지 않아요.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (비어 있음)                                   | 선택 사항. person 쓰기 범위가 있는 PostHog 개인 API 키. 계정이 완전히 삭제되면 그 계정의 PostHog person과 이벤트도 삭제돼요. |
| `POSTHOG_PROJECT_ID`           | (비어 있음)                                   | 위 키가 속한 PostHog 프로젝트.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | person 삭제에 쓰는 PostHog 앱 주소(내 리전 또는 자체 호스팅 주소).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | 다른 리전이나 자체 호스팅 PostHog를 쓸 때의 PostHog 수집 주소.                                               |
| `LOG_LEVEL`                    | `info`                                    | API와 워커의 로그 상세 수준: `debug`, `info`, `warn`, `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (비어 있음)                                   | 트레이스를 OpenTelemetry 수집기로 보내요.                                                                           |
| `LANGFUSE_BASE_URL`            | (비어 있음)                                   | Langfuse 주소. Langfuse 설정 세 개를 모두 넣으면 실행이 LLM 트레이스를 보내요(워크스페이스는 거부할 수 있어요).                   |
| `LANGFUSE_PUBLIC_KEY`          | (비어 있음)                                   | Langfuse 공개 키.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (비어 있음)                                   | Langfuse 비밀 키.                                                                                                 |
| `METRICS_TOKEN`                | 자동 생성                                 | `/metrics`의 Prometheus 지표용 Bearer 토큰. 없으면 프로덕션에서 `/metrics`가 꺼져요.                     |

**원격 측정**은 직접 켜지 않는 한 꺼져 있어요. `TELEMETRY=on`이면 워커가 일주일에 한 번 임의의 인스턴스 id, Casama 버전, 그리고 숫자 두 개(최근 7일 동안 활동한 봇 수와 사용자 수)를 보내요. 그 밖에는 아무것도 보내지 않아요. 이름, 이메일, 콘텐츠, 키, 주소 모두 보내지 않아요.

**제품 분석** 데이터는 내가 지정한 곳으로만 가요. 각 제공업체는 키가 설정되면 켜지고, `ANALYTICS_PROVIDERS` 한 줄로 그중에서 고를 수 있어요(예: Google Analytics만 쓰려면 `ga4`, 키는 두고 모두 멈추려면 `none`). GA4는 사람과 연결된 이벤트만 받고, 워크스페이스 수준 이벤트와 일일 요약은 PostHog에만 가요. 직접 빌드한 앱은 `client/config/telemetry.json`에 제공업체가 지정되어 있을 때만 분석 데이터를 보내요(client README 참고).

**오류 보고서**는 밖으로 나가기 전에 정리돼요. 요청 본문, 헤더, 쿠키, 사용자 정보는 빠지고, 비밀 값처럼 보이는 값과 이메일은 가려져요. 직접 빌드한 앱은 `client/config/telemetry.json`에 `CRASHLYTICS_ENABLED=true`를 넣어 내 Firebase Crashlytics로도 보고할 수 있어요(iOS, Android, macOS). 이는 앱의 "사용 데이터 및 충돌 보고서 공유" 스위치를 따라요.

### 어떤 충돌 보고 도구가 실행되나요

앱은 한 번에 충돌 보고 도구 하나만 실행해요(D-417): Sentry, Firebase Crashlytics, PostHog 오류 추적 중 하나이거나 아무것도 실행하지 않아요. 두 개를 함께 쓰면 네이티브 충돌 신호를 두고 충돌하고, 같은 충돌이 두 대시보드로 나뉘어요. 무엇을 실행할 수 있는지는 앱 빌드가 정해요. Sentry는 `SENTRY_DSN`, PostHog는 `POSTHOG_API_KEY`가 필요하고, Crashlytics는 `CRASHLYTICS_ENABLED=true`와 Firebase 프로젝트가 필요하며 iOS, Android, macOS에서만 실행돼요. `ERROR_REPORTING=none`이면 모두 실행되지 않아요.

새로 빌드하지 않고도 관리 → 앱 설정의 원격 앱 설정에서 어느 것을 실행할지 바꿀 수 있어요([원격 앱 설정](/self-hosting/operations#remote-app-settings)).

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

키는 `default`와 플랫폼 `ios`, `android`, `macos`, `windows`, `linux`, `web`이고, 값은 `sentry`, `crashlytics`, `posthog`, `none`이에요. 앱은 실행할 때마다, 보고 도구가 시작되기 전에 다음 순서로 골라요.

1. 마지막으로 확인할 때 저장한 설정에서 이 플랫폼의 값, 없으면 `default`.
2. 그 값이 없거나 빌드가 이 플랫폼에서 실행할 수 없으면, 빌드 자체의 `ERROR_REPORTING`(`auto`는 DSN이 있으면 Sentry, 없고 키가 있으면 PostHog).
3. 그것도 빌드가 실행할 수 없으면 사용 안 함.

`none`은 항상 충돌 보고를 꺼요. 변경 사항은 30분 안에 앱에 전달되고, 다음에 시작할 때 적용돼요. 이 설정을 모르는 앱은 무시해요. "사용 데이터 및 충돌 보고서 공유" 스위치로는 여전히 선택된 보고 도구를 끌 수 있어요. PostHog의 제품 분석은 이 설정과 상관없어요. 공식 빌드는 설정된 모든 보고 도구에 충돌 심볼을 업로드하므로(scripts/upload-symbols.sh), 도구를 바꿔도 충돌 내용을 읽을 수 없게 되는 일은 없어요. 지원 정보(설정 → 도움말)에 사용 중인 보고 도구가 표시돼요.

## 백업과 알림

이 값은 서버가 아니라 선택 프로필인 `backup`과 `monitoring`이 읽어요. 운영 페이지에 설명되어 있어요.

| 이름 | 설명 |
| --- | --- |
| `CASAMA_BACKUPS` | `--backups`로 설치하면 `on`이 되어, 설치 프로그램을 다시 실행해도 `backup` 프로필이 유지돼요. |
| `BACKUP_*` | `backup` 컨테이너가 업로드하는 위치와 시간. [외부 백업](/self-hosting/operations#off-site-backups)을 참고하세요. |
| `ALERT_EMAIL` | Alertmanager가 위의 SMTP 설정으로 알림 이메일을 보내는 주소. [알림](/self-hosting/operations#alerts)을 참고하세요. |
| `CASAMA_BACKUP_RECIPIENTS` | `.env`가 아니라 셸에서 `casama selfhost backup`이 읽는 값: `--encrypt`용 age 수신자. |

## 비밀 값 저장소

봇의 이름 있는 비밀 값은 기본으로 데이터베이스의 Supabase Vault에 저장돼요. 워크스페이스 관리자는 워크스페이스 설정 → **비밀 값 보관 위치**에서 머신 ID의 클라이언트 id와 시크릿으로 대신 Infisical에 보관할 수 있어요. 이를 위한 서버 설정은 없어요. Casama의 다른 자격 증명(모델 키, 연결 토큰)은 어느 쪽이든 Vault에 남아요.

## 암호화 키

저장 데이터 암호화는 Postgres에 있는 메시지 내용, 실행 이벤트, 기억, 요약, 티켓 텍스트, 페이지, 지식을 암호화해요. 기본으로는 꺼져 있고, 서버에 키가 생기면 워크스페이스마다 소유자가 켜요.

| 이름                               | 기본값         | 설명                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (자동 생성)     | 워크스페이스 키를 감싸는 서버 키: 32바이트, base64. KMS를 설정하지 않으면 `install.sh`가 만들어요. 꼭 백업하세요. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (비어 있음)         | 교체 중에 쓰는 이전 키(쉼표로 구분).                                                                  |
| `CONTENT_KMS_KEY_ID`               | (비어 있음)         | 대신 AWS KMS를 쓸 때의 키 id 또는 ARN.                                                                       |
| `CONTENT_KMS_REGION`               | (비어 있음)         | KMS 키의 리전.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (비어 있음)         | KMS용 AWS 자격 증명.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (비어 있음)         | KMS용 AWS 자격 증명.                                                                                        |
| `AWS_SESSION_TOKEN`                | (비어 있음)         | 임시 자격 증명용 세션 토큰(선택 사항).                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto`(꺼짐)    | `on`이면 저장 데이터 암호화가 켜진 워크스페이스에만 건강 데이터를 저장해요.                                         |

::: danger 키 백업하기
키가 없으면 암호화된 내용을 읽을 수 없어요. 서버가 아닌 다른 곳에 사본을 보관하세요.
:::

**서버 키 교체하기:**

1. `openssl rand -base64 32`로 새 키를 생성하세요.
2. 현재 값을 `CONTENT_ENCRYPTION_KEY_PREVIOUS`로 옮기고 새 키를 `CONTENT_ENCRYPTION_KEY`에 넣으세요.
3. `casama selfhost up`을 실행하세요.
4. 최소 한 시간 기다리세요. 워커의 시간별 유지 관리 작업이 아직 이전 서버 키를 쓰는 워크스페이스 키를 모두 다시 감싸요. 소유자는 워크스페이스 설정에서 바로 워크스페이스 키를 교체할 수도 있어요.
5. `CONTENT_ENCRYPTION_KEY_PREVIOUS`를 지우고 `casama selfhost up`을 다시 실행하세요.

교체는 워크스페이스 키와 사람들의 '내 정보' 키를 다시 감쌀 뿐, 행을 다시 쓰지는 않아요. 검색은 암호화된 텍스트 안을 볼 수 없어요. 기억 검색과 지식 검색은 암호화되지 않은 임베딩만 써요.

**데이터베이스가 유출되었다면:** 서버 키를 교체하는 것만으로는 부족해요. 데이터베이스 사본과 이전 서버 키가 있으면 이전 데이터 키를 여전히 열 수 있기 때문이에요. 데이터 키도 바꾸세요.

1. 위와 같이 서버 키를 교체하세요.
2. 인스턴스 소유자로서 `POST /v1/admin/encryption/replace-keys`를 호출하세요. 모든 워크스페이스의 데이터 키와 모든 사람의 '내 정보' 키가 바뀌어요. 워크스페이스 소유자는 `POST /v1/orgs/{id}/encryption/replace-key`로 워크스페이스 하나에 대해 같은 작업을 할 수 있어요.
3. 워커가 백그라운드에서 모든 행을 새 키로 다시 암호화해요. 열마다 1분에 500행씩 처리해요. 행은 Postgres가 아니라 서버에서 복호화되고 다시 암호화되며, 그동안에도 평소처럼 읽혀요. 작업이 끝날 때까지 워크스페이스의 암호화 상태에 `rekeying: true`가 표시돼요.
4. 이전 키는 마지막 행이 옮겨진 뒤 15분이 지나고, 데이터베이스 어디에도 그 키로 암호화된 값이 남아 있지 않으면 삭제돼요.

유출된 사본의 내용은 그것을 가진 사람이 계속 읽을 수 있어요. 키 교체는 그 이후의 모든 것을 보호해요.

## 감사 로그 전달과 엔터프라이즈 기능

SAML 싱글 사인온, 감사 로그 내보내기, 감사 로그 전달은 이 기능이 포함된 비즈니스 라이선스가 필요해요(연간 라이선스에는 싱글 사인온과 감사 로그 전달이 추가돼요). 키는 `CASAMA_LICENSE_KEY`에 넣거나 앱에서 입력해요. [라이선스](/self-hosting/licenses)와 [감사 로그 전달](/self-hosting/operations#audit-log-forwarding)을 참고하세요.

## 개인정보와 보관 기간

| 이름                           | 기본값   | 설명                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | 계정 삭제를 요청한 뒤 완전히 삭제될 때까지의 일수(0~30).                                            |

삭제된 계정은 혼자 소유한 워크스페이스, 컴퓨터 스냅샷과 함께 완전히 삭제돼요. 실행 이벤트는 각 워크스페이스의 보관 설정(기본 180일)에 따라 보관돼요. [개인정보](/guide/privacy)를 참고하세요.

## 고급 설정

서버와 감독자는 이 값을 읽지만, 기본 제공 compose 파일은 전달하지 않아요. 설치 폴더에 있는 compose 파일의 해당 서비스 `environment:`에 추가하세요. 업데이트하면 그 파일이 교체되므로 변경 내용을 메모해 두세요. API와 워커는 맨 위의 `x-casama` 블록을 함께 써요.

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

그런 다음 `.env`에 값을 설정하고 `casama selfhost up`을 실행하세요. 업데이트하면 compose 파일이 교체되므로, 그 뒤에 수정 사항을 다시 적용하세요.

**API와 워커:**

| 이름                       | 기본값             | 설명                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | 데스크톱 컴패니언을 통해 사람들의 컴퓨터를 봇 컴퓨터로 써요.                         |
| `EMBEDDINGS`               | `auto`              | `auto`는 워크스페이스에 OpenAI 키가 있으면 그 키로 기억을 임베딩하고, `none`은 전체 텍스트 검색만 써요. |
| `AI_GATEWAY_PROVIDERS`     | (전체)               | AI Gateway를 일부 제공업체로 제한해요(쉼표로 구분): `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (비어 있음)             | `{trace_id}`가 들어간 트레이스 뷰어 링크로, 실행 타임라인에 표시돼요.                          |
| `TURN_TLS_PORT`            | (비어 있음)             | 이 포트에서 `turns:` 주소도 제공해요. 기본 제공 릴레이는 TLS를 제공하지 않아요.              |
| `CONTENT_KMS_ENDPOINT`     | (AWS 기본값)             | 사용자 지정 KMS 엔드포인트(예: VPC 엔드포인트).                                            |
| `MODEL_PRICES_URL`         | OpenRouter 모델 목록 | 실행과 예산에 표시할 비용을 위해 워커가 하루에 한 번 모델 가격을 읽는 곳. `off`면 기본 제공 표만 써요. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | 실시간 통화용 Gemini Live 모델(워크스페이스에 Google AI 키가 있을 때 쓰여요).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | 실시간 통화를 줄이는 시점. 대화가 기준값(trigger)을 넘으면 목표값(target)만 남을 때까지 가장 오래된 차례부터 지워요. 양방향 대화는 1분에 약 1,500토큰이므로, 기본값은 약 5분 대화 후 줄이기 시작해 마지막 2분 정도를 남겨요. Gemini Live는 차례마다 지금까지의 통화 전체에 요금을 매기므로, 값을 낮추면 긴 통화가 저렴해지고 높이면 봇이 통화를 더 많이 기억해요. 봇의 지침과 도구는 계산에 들어가지 않으며, 어느 쪽이든 매 차례 함께 전송돼요. 두 값 모두 `1000` 이상이어야 하고, 목표값은 기준값보다 작아야 해요. |
| `PDF_CHROMIUM_PATH`        | (비어 있음: PDF 내보내기 꺼짐) | `PDF_RENDERER_URL`이 비어 있을 때 쓰는, API 자체 이미지 안의 Chromium 바이너리. Chromium은 일반 컨테이너에서 샌드박스를 유지할 수 없으므로 [사이드카](#page-pdfs)를 권장해요. |
| `COMPOSIO_WEBHOOK_SECRET`  | (비어 있음)             | `<PUBLIC_API_URL>/hooks/composio`로 보내는 Composio 웹훅 구독의 서명 비밀 값. 이 값이 있으면 Composio로 연결된 앱에 새 메일이나 일정 변경이 생길 때 봇의 먼저 말 걸기 확인이 일찍 시작돼요. 없으면 확인은 일정대로 진행돼요. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (비어 있음: 봇 토큰 붙여넣기) | Slack 워크스페이스에 클릭 한 번으로 봇을 설치하기 위한 내 Slack 앱(매니페스트는 `infra/slack/`에 있어요). 없으면 사람들은 봇 토큰으로 Slack을 연결해요. [채팅 앱](/guide/chat-apps)을 참고하세요. |

**감독자:**

| 이름                   | 기본값         | 설명                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | 새 컴퓨터마다 할당할 CPU.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | 머신에 여유가 있을 때 컴퓨터가 쓸 수 있는 CPU. 머신이 바쁠 때 컴퓨터의 몫은 여전히 크기에 따라 정해져요. |
| `DEFAULT_PROVIDER`     | `docker`        | 기본값을 요청하는 컴퓨터의 제공업체. [컴퓨터 제공업체](/self-hosting/computers)를 참고하세요. |
| `STREAM_IDLE_STOP_MS`  | `60000`         | 마지막 시청자가 나간 뒤 실시간 화면 스트리머가 계속 실행되는 시간.               |
| `OBJECT_STORE`, `S3_*` | 파일 시스템      | [오브젝트 저장소](#object-storage)를 참고하세요.                                                    |
| 제공업체 설정      | (없음)          | [컴퓨터 제공업체](/self-hosting/computers)를 참고하세요.                                        |

**이그레스 프록시:**

| 이름                    | 기본값   | 설명                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (비어 있음)   | 기본 제공 사설 대역 외에 컴퓨터에 대해 추가로 차단할 주소 대역. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | `EGRESS_ABUSE=on`일 때: 컴퓨터 하나가 호스트 하나에 1분 동안 열 수 있는 새 연결 수. 이를 넘으면 프록시가 429(`X-Casama-Egress: flood`)로 응답하고 폭주를 보고해요. 한 시간에 세 번이면 워크스페이스가 이용 정지돼요. `0`이면 꺼져요. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | `EGRESS_ABUSE=on`일 때: 컴퓨터별 업로드 한도(Mbit/s, 약 1분 평균). 10초 분량의 순간 전송은 최대 속도로 나가요. 한도를 넘으면 프록시가 연결을 끊는 대신 컴퓨터에서 더 천천히 읽어요. 다운로드는 제한하지 않아요. `0`이면 꺼져요. |

**테스트와 개발 전용.** 서버는 가짜 서비스를 가리키게 하거나 모델 호출을 기록하는 이름도 읽어요. 실제 서버에는 절대 설정하지 마세요: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL`, `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR`, 그리고 감독자의 `EGRESS_PROXY_PORT`와 `NAME_PREFIX`는 이미지 안에서나 Compose가 설정하므로 그대로 두세요.

## 관련 문서

- [자체 호스팅](/self-hosting/)
- [운영](/self-hosting/operations)
- [컴퓨터 제공업체](/self-hosting/computers)
- [문제 해결](/self-hosting/troubleshooting)
- [개인정보](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [휴대폰에서 내 서버 사용하기](/self-hosting/remote-access)
