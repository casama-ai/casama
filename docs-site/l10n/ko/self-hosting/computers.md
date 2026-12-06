# 컴퓨터 제공업체

봇마다 자체 Linux 컴퓨터를 가질 수 있어요. 셸, 파일, 브라우저가 있고, 데스크톱 이미지를 쓰면 실시간으로 볼 수 있는 화면도 있어요. 샌드박스 감독자는 **제공업체**를 통해 이 컴퓨터를 만들어요. 기본 제공업체는 내 서버에서 Docker 컨테이너로 실행해요. E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway에서 실행할 수도 있고, Casama Link를 통해 Casama Cloud에서, 또는 데스크톱 컴패니언을 통해 사람들의 컴퓨터에서 실행할 수도 있어요.

이 페이지에서는 제공업체별 설정과 옵션, 컴퓨터 이미지, 이그레스 프록시, 실시간 화면용 TURN 릴레이, 리소스 제한을 다뤄요. 컴퓨터가 봇에게 해 주는 일은 [컴퓨터](/guide/computers)를 참고하세요.

## 제공업체들이 함께 작동하는 방식

API와 워커는 감독자 하나(`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`)와 통신해요. 감독자는 오브젝트 저장소와 각 컴퓨터의 토큰을 만드는 비밀 값을 갖고 있어서, 모든 제공업체는 감독자 안에서 실행돼요.

- **Docker**는 감독자 자신의 Docker 호스트에서 실행돼요. 기본 제공업체일 때 설정돼요.
- **호스팅 제공업체**(E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway)는 감독자에 설정을 넣으면 켜져요. 각 제공업체는 `computerd`가 들어 있는 Casama 자체 컴퓨터 이미지를 실행하므로, 파일, 명령, 체크포인트, 절전과 깨우기, 실시간 화면이 어디서나 똑같이 작동해요.
- **Casama Cloud**(`casama-cloud`)는 감독자가 아니라 API와 워커에서 설정해요. [Casama Link 컴퓨터](#casama-link-computers)를 참고하세요.
- **사람들의 컴퓨터**(`local`)는 데스크톱 컴패니언을 통해 연결돼요. 기본으로 켜져 있어요(`LOCAL_COMPUTERS`). [컴패니언](/guide/companion)을 참고하세요.

각 컴퓨터는 만들어질 때 제공업체를 기록해요. 기본값(`docker`)을 요청하는 컴퓨터가 어디로 갈지는 감독자의 `DEFAULT_PROVIDER`가 정하며, 앱은 기본값을 요청해요. API로 만드는 컴퓨터는 `provider` 필드에 다른 제공업체를 지정할 수 있어요. 단, 그 제공업체가 감독자에 설정되어 있어야 해요.

::: warning 설정은 감독자에 넣어요
기본 제공되는 compose 파일은 `supervisor` 서비스에 Docker 설정만 전달해요. 호스팅 제공업체를 쓰려면 설치 폴더에 있는 compose 파일의 `services.supervisor.environment`에 그 설정을 추가하고([고급 설정](/self-hosting/configuration#advanced-settings) 참고) `casama selfhost up`을 실행하세요.
:::

새 컴퓨터를 모두 호스팅 제공업체로 보내려면 그 설정과 `DEFAULT_PROVIDER`를 지정하세요. 예를 들면 다음과 같아요.

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

기본 제공업체가 호스팅 제공업체면 감독자는 Docker를 아예 설정하지 않으므로 Docker 소켓이 필요 없어요. `DEFAULT_PROVIDER`에 설정되지 않은 제공업체를 지정하면 감독자가 시작을 거부해요.

## Docker

기본 제공업체예요. 각 컴퓨터는 `casama-c-<id>`라는 이름의 컨테이너로, `/home/casama`용 볼륨과 내부 Docker 네트워크를 따로 가져요. 감독자는 `computerd`에 닿기 위해 그 네트워크에 참여하고, 이그레스 프록시는 컴퓨터에 인터넷 접속을 주기 위해 참여하며, TURN 릴레이는 실시간 화면을 위해 데스크톱 컴퓨터의 네트워크에 참여해요.

모든 컨테이너는 다음 조건으로 실행돼요.

- 사용자 `1000:1000`, 읽기 전용 루트 파일 시스템, 1 GB 메모리 파일 시스템으로 된 `/tmp`
- 모든 Linux 권한(capabilities) 제거, `no-new-privileges`
- CPU, 메모리(스왑도 같은 양으로 제한), 프로세스 512개 제한
- 컴퓨터별 자격 증명으로 이그레스 프록시를 가리키는 `HTTP_PROXY`와 `HTTPS_PROXY`

### Linux의 gVisor

gVisor(`runsc`)를 쓰면 각 컴퓨터와 호스트 사이에 사용자 공간 커널이 들어가요. 설치 프로그램은 처음 실행할 때 `docker info`에 `runsc`가 있으면 `SANDBOX_RUNTIME=runsc`를 설정해요. 나중에 추가하려면 gVisor를 설치하고 Docker에 등록한 뒤, `.env`에 `SANDBOX_RUNTIME=runsc`를 설정하고 `casama selfhost up`을 실행하세요. 컴퓨터는 다음에 시작할 때 이를 적용해요.

### Docker 설정

| 이름                      | Compose 기본값                         | 설명                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | 설치 프로그램이 설정                    | 컴퓨터용 Docker 런타임(gVisor는 `runsc`). 비어 있으면 Docker 기본값.  |
| `COMPUTER_IMAGE_HEADLESS` | `images.env`의 `CASAMA_IMAGE_COMPUTER_HEADLESS` | 헤드리스 컴퓨터용 이미지.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `images.env`의 `CASAMA_IMAGE_COMPUTER_DESKTOP`  | 데스크톱 컴퓨터용 이미지.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | 새 컴퓨터마다 할당할 메모리.                                                |
| `COMPUTER_CPUS`           | `1`(Compose가 전달하지 않음)             | 새 컴퓨터마다 할당할 CPU.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | 머신에 여유가 있을 때 컴퓨터가 쓸 수 있는 CPU. 바쁠 때는 각 컴퓨터의 몫이 여전히 크기에 따라 정해져요. 2로 두면 gVisor에서 브라우저가 약 세 배 빨리 시작돼요. |
| `WARM_POOL_SIZE`          | `0`                                     | 미리 시작해 대기시켜 두는 헤드리스 컴퓨터 수. [확장](/self-hosting/operations#scaling)을 참고하세요. |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | 감독자가 쓰는 Docker 소켓.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | 이그레스 프록시의 컨테이너 이름.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | 이그레스 프록시의 제어 API.                                              |
| `EGRESS_CONTROL_TOKEN`    | 자동 생성                               | 제어 API용 토큰.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | TURN 릴레이의 컨테이너 이름.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | 감독자 자신의 컨테이너 이름. 컴퓨터 네트워크에 참여할 때 써요.       |
| `COMPUTER_TOKEN_SECRET`   | 자동 생성                               | 각 컴퓨터의 토큰을 만드는 값. 실행 중인 서버에서는 바꾸지 마세요.         |

Compose는 이그레스 프록시, TURN 릴레이, 감독자 컨테이너 이름에 접두사 `CASAMA_CONTAINER_PREFIX`(기본값 `casama-selfhost`)를 붙이고, 봇 컴퓨터의 컨테이너, 네트워크, 볼륨도 이 접두사를 써요(감독자의 `NAME_PREFIX`). Docker 호스트 하나에서 Casama 스택 두 개를 돌리려면, 두 번째 스택의 `.env`에 별도의 접두사와 포트를 지정하세요.

## E2B

Casama 이미지로 만든 템플릿에서 컴퓨터를 E2B 샌드박스로 실행해요.

1. 헤드리스 이미지(실시간 화면을 쓰려면 데스크톱 이미지도)로 E2B 템플릿을 만들고, 시작 명령은 `computerd`로 지정하세요. 이름은 `casama-computer-headless`와 `casama-computer-desktop`으로 하거나, 아래 설정으로 이름을 지정하세요.
2. 감독자에 설정을 추가하고 `casama selfhost up`을 실행하세요.

| 이름                    | 기본값                     | 설명                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (비어 있음)                     | 제공업체를 켜요.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | E2B API 주소.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | 헤드리스 컴퓨터용 템플릿. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | 데스크톱 컴퓨터용 템플릿.  |

## Daytona

Casama 이미지로 만든 Daytona 스냅샷에서 컴퓨터를 실행해요.

| 이름                         | 기본값                         | 설명                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (비어 있음)                         | 제공업체를 켜요.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Daytona API 주소.             |
| `DAYTONA_ORGANIZATION_ID`    | (비어 있음)                         | 내 Daytona 조직.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | 헤드리스 컴퓨터용 스냅샷. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | 데스크톱 컴퓨터용 스냅샷.  |

## Novita

Novita Agent Sandbox는 E2B와 호환돼요. E2B와 같은 방법으로 이미지에서 템플릿을 만드세요.

| 이름                       | 기본값                            | 설명                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (비어 있음)                            | 제공업체를 켜요.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Novita API 주소.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | 헤드리스 컴퓨터용 템플릿. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | 데스크톱 컴퓨터용 템플릿.  |

## 이미지 기반 제공업체

Kubernetes, Incus, Boat, Railway는 레지스트리에서 컴퓨터 이미지를 바로 실행해요. 이들은 두 가지 설정을 공유해요.

| 이름                    | 기본값                                          | 설명                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | 헤드리스 컴퓨터용 이미지.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | 데스크톱 컴퓨터용 이미지.    |

이미지를 직접 빌드한다면 이 제공업체들이 가져올 수 있는 레지스트리에 푸시하고 두 값을 모두 설정하세요.

### Kubernetes

컴퓨터마다 파드 하나를 Kubernetes API로 네임스페이스 안에 만들어요. 클러스터 안에서는 감독자가 자신의 서비스 계정을 쓰고 IP로 파드에 접근해요. 클러스터 밖에서는 API 서버의 파드 프록시를 써요.

| 이름                     | 기본값                         | 설명                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (비어 있음)                         | 제공업체를 켜요. 컴퓨터 파드용 네임스페이스예요.             |
| `K8S_API_URL`            | 클러스터 내부 API 서버       | 감독자가 클러스터 밖에서 실행될 때의 API 서버 주소.   |
| `K8S_TOKEN`              | 파드의 서비스 계정 토큰 | API 서버용 Bearer 토큰.                                    |
| `K8S_CA_FILE`            | 파드의 서비스 계정 CA    | API 서버용 CA 인증서 파일.                             |
| `K8S_IMAGE_PULL_SECRET`  | (비어 있음)                         | 컴퓨터 파드용 이미지 풀 시크릿.                                |
| `K8S_RUNTIME_CLASS`      | (비어 있음)                         | 컴퓨터 파드용 런타임 클래스(예: gVisor, Kata).        |

감독자에게는 그 네임스페이스에서 파드에 대한 `create`, `get`, `list`, `delete` 권한과 `pods/proxy` 접근 권한이 필요해요.

### Incus

컴퓨터마다 컨테이너 하나를 OCI 레지스트리에서 가져와 만들고, 인스턴스의 IPv4 주소로 접근해요.

| 이름                      | 기본값             | 설명                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (비어 있음)             | 제공업체를 켜요. Incus API 주소예요(예: `https://incus.example.com:8443`). |
| `INCUS_TOKEN`             | (비어 있음)             | Bearer 토큰. 또는 클라이언트 인증서를 사용하세요.                          |
| `INCUS_CLIENT_CERT_FILE`  | (비어 있음)             | 클라이언트 인증서 파일.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (비어 있음)             | 클라이언트 키 파일.                                                    |
| `INCUS_CA_FILE`           | (비어 있음)             | Incus 서버용 CA 인증서.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | 이미지를 가져올 레지스트리. 이미지 이름에서 `ghcr.io/` 부분은 빠져요. |
| `INCUS_PROJECT`           | (비어 있음)             | Incus 프로젝트.                                                       |

### Boat

컴퓨터마다 VM 하나를 써요. Boat는 OCI 이미지를 실행하지 않으므로, VM 안에서 Docker로 컴퓨터 이미지를 실행해요.

| 이름                        | 기본값                         | 설명                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (비어 있음)                         | 감독자에서 제공업체를 켜요.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Boat API 주소.                                                             |
| `BOAT_SANDBOX_TYPE`         | (비어 있음)                         | Boat 샌드박스 유형.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (비어 있음)                         | 서버 측 Boat OAuth 앱의 클라이언트 ID(클릭 한 번으로 "Boat로 로그인"을 켜요). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (비어 있음)                         | 서버 측 Boat OAuth 앱의 클라이언트 시크릿(API/워커 서버에 보관).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Boat OAuth 앱에 등록한 리디렉션 URI를 덮어쓰는 선택 항목.             |

설정 → 컴퓨터 → 샌드박스 제공업체에서 **Boat로 로그인**을 켜려면 Boat에서 OAuth 앱을 만들고(`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` 또는 Boat 대시보드의 **OAuth apps**), API와 워커 서버에 `BOAT_OAUTH_CLIENT_ID`와 `BOAT_OAUTH_CLIENT_SECRET`을 설정하세요. Casama는 꼭 필요한 최소 범위(`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`)만 요청하고, 액세스 토큰은 자동으로 갱신해요.

### Railway

컴퓨터마다 Railway 서비스 하나를 한 프로젝트와 환경 안에 만들고, 포트마다 Railway 도메인을 하나씩 붙여요.

| 이름                             | 기본값                         | 설명                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (비어 있음)                         | Railway API 토큰. 다음 두 항목과 함께 설정하면 감독자에서 제공업체가 켜져요.  |
| `RAILWAY_PROJECT_ID`             | (비어 있음)                         | 컴퓨터 서비스용 프로젝트.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (비어 있음)                         | 컴퓨터 서비스용 환경.                                               |
| `RAILWAY_TOKEN_KIND`             | (계정)                       | `RAILWAY_TOKEN`이 프로젝트 토큰이면 `project`.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (비어 있음)                         | 서버 측 Railway OAuth 앱의 클라이언트 ID("Railway로 로그인"을 켜요).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (비어 있음)                         | 서버 측 Railway OAuth 앱의 클라이언트 시크릿(API/워커 서버에 보관).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Railway OAuth 앱에 등록한 리디렉션 URI를 덮어쓰는 선택 항목.             |

클릭 한 번으로 **Railway로 로그인**하려면 Railway 워크스페이스 설정 → **Developer → New OAuth App**에서 리디렉션 URI가 `https://<your-api>/oauth/railway/callback`인 웹 OAuth 앱을 만들고 `RAILWAY_OAUTH_CLIENT_ID`와 `RAILWAY_OAUTH_CLIENT_SECRET`을 설정하세요. Casama가 선택한 프로젝트와 그 `production` 환경을 자동으로 찾아요.

### DigitalOcean

| 이름                                | 기본값                             | 설명                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (비어 있음)                             | 서버 측 DigitalOcean OAuth 앱의 클라이언트 ID("DigitalOcean으로 로그인"을 켜요). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (비어 있음)                             | 서버 측 DigitalOcean OAuth 앱의 클라이언트 시크릿(API/워커 서버에 보관). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | DigitalOcean OAuth 앱에 등록한 리디렉션 URI를 덮어쓰는 선택 항목.         |

### 호스팅 제공업체에서 달라지는 점

- **인터넷 접속.** 호스팅 컴퓨터는 제공업체의 네트워크를 쓰므로, 이그레스 프록시의 사설 대역 차단이 적용되지 않아요.
- **실시간 화면**을 쓰려면 인터넷에서 TURN 릴레이에 접속할 수 있어야 해요. 감독자는 호스팅 컴퓨터에 `TURN_PUBLIC_HOST`와 `TURN_PORT`를 전달해요.
- **리소스 제한.** `COMPUTER_MEMORY_MB`와 `COMPUTER_CPUS`는 Docker에만 적용돼요. 호스팅 제공업체는 크기가 따로 지정된 컴퓨터에만 CPU와 메모리를 설정하고, 그 밖에는 제공업체의 기본값이 적용돼요.
- **웜 풀**은 Docker에서만 써요.
- 절전할 때 만드는 아카이브는 여전히 감독자의 오브젝트 저장소에 저장돼요.

## Casama Link 컴퓨터

API와 워커에 `CASAMA_CLOUD_URL`과 `CASAMA_CLOUD_KEY`를 설정하면, `casama-cloud` 제공업체로 만든 컴퓨터는 Casama Cloud에서 실행되고 사용 시간은 키를 만든 Casama Cloud 워크스페이스에 청구돼요. 키에는 `computers` 범위가 필요해요. 원격 접속을 위해 연결해서 만든 키에는 이 범위가 없어요. 이 컴퓨터에서는 실시간 화면과 터미널을 쓸 수 없어요. [클라우드 컴퓨터와 크레딧](/self-hosting/casama-link-cloud)과 [설정](/self-hosting/configuration#casama-link)을 참고하세요.

## 이미지

Casama의 컴퓨터 이미지는 두 가지이며, 둘 다 `infra/images/computer/`에서 빌드해요.

| 이미지                       | 구성                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, 셸 도구, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf, Tesseract |
| `computer-desktop`          | 헤드리스 이미지에 X 서버, 창 관리자, 접근성 도구, 텍스트 편집기, 실시간 화면용 Neko WebRTC 스트리머를 더한 이미지 |

릴리스는 `images.env`에 두 이미지를 고정해 두며, 이미지는 공개 소스에서 빌드돼요. 데스크톱 이미지는 설치 프로그램 옵션 `--with-desktop`으로 받으세요.

공개 저장소에서 직접 빌드하려면:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

둘 다 x86-64와 ARM64에서 빌드돼요. `computerd`는 7070 포트에서 대기해요. 헤드리스 이미지는 `CMD ["computerd"]`로, 데스크톱 이미지는 `desktop-start`로 시작해요. 직접 빌드한 이미지를 쓰려면 `COMPUTER_IMAGE_HEADLESS`와 `COMPUTER_IMAGE_DESKTOP`을 설정하세요.

업데이트하면 새 이미지가 들어와요. 컴퓨터는 다음에 절전했다가 깨어날 때 새 이미지를 적용해요. 호스팅 제공업체를 쓴다면 템플릿, 스냅샷, 레지스트리 이미지도 다시 빌드하세요.

## 이그레스 프록시

`egress` 서비스는 Docker 컴퓨터가 인터넷으로 나가는 유일한 경로예요. HTTP 포워드 프록시(일반 요청과 `CONNECT`)로 작동해요.

- 컴퓨터마다 자체 자격 증명으로 인증하므로, 프록시는 각 연결을 어느 컴퓨터가 만들었는지 알아요.
- 호스트 이름을 직접 확인하고, 주소 중 하나라도 사설, 루프백, 링크 로컬(클라우드 메타데이터), CGNAT, 멀티캐스트, 예약 주소이면(IPv4 매핑 IPv6 포함) 거부해요. 그런 다음 확인한 그 주소로 연결하므로 DNS 리바인딩을 막을 수 있어요.
- SSH처럼 HTTP가 아닌 트래픽은 밖으로 나갈 경로가 없어요.
- `egress` 서비스의 `EGRESS_BLOCKED_CIDRS`로 차단할 대역을 더 추가할 수 있어요.
- `EGRESS_ABUSE=on`을 설정하면 외부 메일 포트와 암호화폐 채굴 트래픽도 거부하고 보고해요. 자체 호스팅 서버에서는 기본으로 꺼져 있어요.

컴퓨터는 프록시를 통해 내 LAN에 접근할 수 없어요. `OUTBOUND_ALLOW_CIDRS`는 API와 워커가 LAN 서비스에 접근하게 해 줄 뿐, 컴퓨터에는 해당하지 않아요.

## 실시간 화면용 TURN

실시간 화면은 데스크톱 컴퓨터의 화면을 `turn` 서비스(coturn)를 거쳐 WebRTC로 스트리밍해요. 보는 사람은 항상 릴레이를 거치고, 미디어는 보는 사람 ↔ 릴레이 ↔ 컴퓨터로 흐르므로 컴퓨터는 외부에서 절대 접근할 수 없어요. 릴레이는 자기 주소 외의 모든 피어 주소를 거부하므로 다른 호스트에 접근하는 데 쓸 수 없어요.

1. 데스크톱 이미지를 받으세요(`./install.sh --with-desktop`).
2. 서버에서 3478 포트를 UDP와 TCP로 여세요. Compose는 둘 다 공개해요.
3. `TURN_PUBLIC_HOST`가 보는 사람이 서버 주소로 확인할 수 있는 이름인지 확인하세요. 설치 프로그램은 이 값을 내 도메인으로, `--local`이면 `localhost`로 설정해요.

스트리머는 첫 번째 시청자가 들어올 때 시작하고, 마지막 시청자가 나간 뒤 60초가 지나면 멈춰요(감독자의 `STREAM_IDLE_STOP_MS`). 자격 증명은 짧은 시간만 유효하며 `TURN_SECRET`에서 만들어져요. 기본 제공 릴레이는 TLS(5349의 `turns:`)를 제공하지 않으므로, UDP와 3478 포트를 막는 네트워크의 시청자는 연결할 수 없어요.

Casama Link 원격 접속을 켜면, 서버가 설치된 컴퓨터가 아닌 곳의 시청자는 이 릴레이에 접근할 수 없어요. 대신 Casama Cloud 릴레이용 자격 증명을 받고, `turn` 컨테이너가 추가 포트 하나(3479, 공개되지 않음)를 그쪽으로 전달하므로, 봇의 컴퓨터는 다른 출구 없이도 그 릴레이에 접근할 수 있어요. [컴퓨터에서 떨어져 있을 때 실시간 화면 보기](/self-hosting/remote-access#live-view-away-from-the-computer)를 참고하세요.

## 리소스 제한

| 제한              | Docker 기본값                    | 설정 방법                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| 메모리             | 2048 MB(스왑도 같은 양으로 제한)     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS`(Compose에 추가)          |
| 여유 있을 때 CPU    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| 프로세스          | 512                               | 고정                                        |
| `/tmp`             | 메모리 1 GB                    | 고정                                        |
| 공유 메모리      | 512 MB                            | 고정                                        |
| 절전 전 유휴 시간  | 5분                         | 고정                                        |

홈 폴더는 컴퓨터마다 Docker 볼륨에 저장되며 자체 크기 제한이 없어요. 호스트의 디스크 사용량을 지켜보세요. 팀 컴퓨터는 화면이 하나뿐이라서, 동시에 데스크톱 도구를 쓸 수 있는 봇 수는 워크스페이스 관리자가 팀 컴퓨터 메뉴(**동시 데스크톱 사용자**)에서 정해요.

## 관련 문서

- [컴퓨터](/guide/computers)
- [클라우드 컴퓨터와 크레딧](/self-hosting/casama-link-cloud)
- [컴패니언](/guide/companion)
- [설정](/self-hosting/configuration)
- [운영](/self-hosting/operations)
- [문제 해결](/self-hosting/troubleshooting)
