# 자체 호스팅

Casama는 Casama Cloud에서, 또는 내 컴퓨터나 서버에서 실행돼요. 자체 호스팅하면 Docker가 설치된 컴퓨터 한 대가 전체 스택을 실행해요. Supabase(Postgres, Auth, REST, Realtime), Casama API와 워커, 봇 컴퓨터용 샌드박스 슈퍼바이저와 이그레스 프록시, 라이브 화면용 TURN 릴레이, HTTPS용 Caddy가 포함돼요. 모델 키는 직접 준비하거나 직접 운영하는 모델을 쓰면 돼요.

## Personal과 Business

| | Personal | Business |
| --- | --- | --- |
| **대상** | 1명, 개인 용도. 업무용이나 사업용은 제외 | 업무 및 기업 |
| **가격** | 무료 | 활성 사용자 1명당 월 US$29, 또는 연간 결제 시 월 US$24. [문의해 주세요](mailto:partners@casama.ai) |
| **받는 방법** | Casama 계정으로 로그인 | Business 키. 30일 체험 키는 [casama.ai/self-hosted](https://casama.ai/self-hosted)에서 요청할 수 있어요 |
| **사용자** | 멤버 1명 | 라이선스의 좌석 수만큼의 활성 사용자 |
| **봇** | 컴퓨터가 감당하는 만큼 | 컴퓨터가 감당하는 만큼 |
| **모델** | 로컬 엔드포인트를 포함한 내 제공업체 키와 OpenAI 호환 엔드포인트를 무료로 사용. 또는 Cloud 플랜으로 [Casama Cloud 모델](/self-hosting/casama-link-cloud) 사용 | 내 제공업체 키와 OpenAI 호환 엔드포인트를 무료로 사용. 또는 Cloud 플랜으로 [Casama Cloud 모델](/self-hosting/casama-link-cloud) 사용 |
| **워크스페이스 공유, SSO, 감사 내보내기** | 아니요 | Business. SSO와 감사 전달은 연간 라이선스에 포함돼요 |

Personal 라이선스에는 휴대폰용 [Casama Link](/self-hosting/remote-access) 주소가 포함돼요. 라이선스는 온라인으로 자동 갱신돼요. 라이선스가 만료돼도 데이터는 계속 내 것이라 읽고 내보낼 수 있어요. [라이선스](/self-hosting/licenses)를 참고하세요.

## 공개된 부분과 비공개 부분

Casama의 앱, `computerd`, SDK, CLI, MCP 서버는 오픈 소스(AGPL-3.0과 Apache-2.0)이며, 봇이 무엇을 할 수 있는지 정하는 모든 것, 즉 안전 규칙, 봇의 컴퓨터, 그 네트워크 보호 장치도 마찬가지예요. Casama Cloud는 오픈 소스가 아닌 Casama Engine에서 실행돼요.

엔진을 직접 실행하려면 라이선스에 따라 서명된 컨테이너 이미지로 설치해요. 이미지는 레지스트리 로그인이 필요 없어요. 컴퓨터 이미지와 이그레스 프록시를 포함한 공개 부분은 공개 소스에서 빌드해요. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)를 참고하세요.

## 설치 방법 두 가지

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[내 컴퓨터에서](/self-hosting/desktop):** casama.ai에서 내려받은 Mac 앱이나 Windows, Linux 데스크톱 앱에서 한 번 클릭하면 돼요.
- **[서버에서](/self-hosting/server):** GitHub의 자체 호스팅 릴리스를 `install.sh` 또는 `casama selfhost install`로 설치해요.

이어서 [업데이트 및 롤백](/self-hosting/updates), [외부로 전송되는 정보](/self-hosting/what-goes-home), [설정](/self-hosting/configuration), [운영](/self-hosting/operations)을 참고하세요.

## 받는 것

설치하면 Docker Compose로 다음 서비스가 시작돼요(프로젝트 이름은 `casama-selfhost`라서 같은 컴퓨터의 다른 Casama 스택과 절대 충돌하지 않아요):

| 서비스         | 하는 일                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | 유일한 공개 주소예요. TLS 인증서를 자동으로 받고 요청을 API, Supabase, 웹 앱으로 보내요. |
| `api`           | Casama API(스택 내부 포트 8787)와 포트 8790의 페이지예요.                                         |
| `worker`        | 봇을 실행해요: 채팅, 루틴, 기억, 연결, 예약 작업.                                          |
| `db`            | Supabase Postgres 17. 암호화된 시크릿을 Supabase Vault에 저장하는 등 모든 데이터를 보관해요.                         |
| `auth`          | Supabase Auth(계정, 로그인, 2단계 로그인, SAML SSO).                                               |
| `rest`          | PostgREST. 앱이 데이터를 읽을 때 사용해요.                                                                       |
| `realtime`      | Supabase Realtime. 채팅과 실행 업데이트를 앱으로 스트리밍해요.                                           |
| `kong`          | Auth, REST, Realtime 앞에 있는 Supabase 게이트웨이예요.                                                    |
| `migrate`       | 시작할 때마다 한 번 실행돼요. Auth와 Realtime을 기다린 뒤 Casama의 데이터베이스 마이그레이션을 적용해요.             |
| `supervisor`    | 봇 컴퓨터를 만들고, 재우고, 깨워요. Docker 소켓에 접근할 수 있는 유일한 서비스예요.                   |
| `egress`        | 컴퓨터에서 인터넷으로 나가는 유일한 경로예요. 사설 주소, 루프백 주소, 클라우드 메타데이터 주소를 차단해요.        |
| `turn`          | 데스크톱 컴퓨터를 실시간으로 보기 위한 coturn 릴레이예요.                                                           |

선택 사항인 Compose 프로필로 더 추가할 수 있어요:

| 프로필      | 서비스                                   | 켜려면                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter, Grafana      | 설치 프로그램 옵션 `--monitoring`                |
| `search`     | SearXNG, 봇을 위한 무료 웹 검색          | 설치 프로그램 옵션 `--search`                            |
| `backup`     | 매일 외부 백업                     | 설치 프로그램 옵션 `--backups`                           |
| `link`       | `connector`: Casama Link의 터널, 도메인 없이 쓰는 공개 주소 | `casama selfhost remote on`. [휴대폰에서 내 서버 사용하기](/self-hosting/remote-access)를 참고하세요 |
| `pdf`        | Gotenberg, 페이지의 **PDF 내보내기**용     | [페이지 PDF](/self-hosting/configuration#page-pdfs)를 참고하세요 |
| `s3`         | SeaweedFS, S3 호환 오브젝트 스토리지    | [오브젝트 저장소](/self-hosting/configuration#object-storage)를 참고하세요 |

요청이 흐르는 방식:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

봇 컴퓨터는 `casama-c-<id>`라는 이름의 Docker 컨테이너예요. 루트가 아닌 사용자로 실행되고, 루트 파일 시스템은 읽기 전용이며, Linux 권한(capability)이 없고, CPU, 메모리, 프로세스에 제한이 있으며, 이그레스 프록시가 유일한 출구인 비공개 네트워크에서 동작해요. 자세한 내용과 E2B, Daytona, Kubernetes 등에서 컴퓨터를 실행하는 방법은 [컴퓨터 제공업체](/self-hosting/computers)를 참고하세요.

## 관련 문서

- [내 컴퓨터에 설치하기](/self-hosting/desktop)
- [서버에 설치하기](/self-hosting/server)
- [라이선스](/self-hosting/licenses)
- [업데이트 및 롤백](/self-hosting/updates)
- [외부로 전송되는 정보](/self-hosting/what-goes-home)
- [설정](/self-hosting/configuration)
- [운영](/self-hosting/operations)
- [컴퓨터 제공업체](/self-hosting/computers)
- [휴대폰에서 내 서버 사용하기](/self-hosting/remote-access)
- [Casama Cloud 모델, 컴퓨터, 크레딧](/self-hosting/casama-link-cloud)
- [Casama Cloud로 옮기기](/self-hosting/move-to-cloud)
- [문제 해결](/self-hosting/troubleshooting)
- [빠른 시작](/quick-start)
- [CLI](/develop/cli)
- [Docker로 AI 봇 자체 호스팅하기, 단계별 안내](https://casama.ai/learn/how-to-self-host-an-ai-agent) (casama.ai)
