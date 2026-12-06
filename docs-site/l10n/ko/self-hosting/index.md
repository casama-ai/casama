# 자체 호스팅

::: info 다음 릴리스부터 이용 가능
자체 호스팅은 다음 릴리스에서 다시 제공돼요. 출시되기 전까지는 이 페이지의 다운로드, 명령, 앱 버튼을 아직 쓸 수 없어요.
:::

Casama는 Casama Cloud에서, 또는 내 컴퓨터나 서버에서 실행돼요. 자체 호스팅에서는 Docker가 있는 머신 한 대가 전체 스택을 실행해요. Supabase(Postgres, Auth, REST, Realtime), Casama API와 워커, 봇 컴퓨터용 샌드박스 감독자와 이그레스 프록시, 실시간 화면용 TURN 릴레이, HTTPS용 Caddy가 그 구성이에요. 모델 키는 직접 가져오거나 직접 실행하는 모델을 쓰면 돼요.

## 개인용과 비즈니스용

| | Personal | Business |
| --- | --- | --- |
| **대상** | 한 사람의 개인 용도. 업무나 사업용은 안 돼요 | 업무와 회사 |
| **가격** | 무료 | 활성 사용자 1명당 월 $29, 연간 결제 시 월 $24. [문의하기](mailto:partners@casama.ai) |
| **받는 방법** | Casama 계정으로 로그인 | 비즈니스 키. 30일 체험 키는 [casama.ai/self-hosted](https://casama.ai/self-hosted)에서 받을 수 있어요 |
| **사람** | 멤버 1명 | 라이선스의 좌석 수만큼의 활성 사용자 |
| **봇** | 머신이 감당할 수 있는 만큼 | 머신이 감당할 수 있는 만큼 |
| **모델** | 로컬 엔드포인트를 포함한 내 제공업체 키와 OpenAI 호환 엔드포인트를 무료로 사용. 또는 Cloud 플랜으로 [Casama Cloud 모델](/self-hosting/casama-link-cloud) 사용 | 내 제공업체 키와 OpenAI 호환 엔드포인트를 무료로 사용. 또는 Cloud 플랜으로 [Casama Cloud 모델](/self-hosting/casama-link-cloud) 사용 |
| **워크스페이스 공유, SSO, 감사 로그 내보내기** | 아니요 | Business. SSO와 감사 로그 전달은 연간 라이선스에 포함돼요 |

개인 라이선스에는 휴대폰용 [Casama Link](/self-hosting/remote-access) 주소가 포함돼요. 라이선스는 온라인에서 자동으로 갱신돼요. 라이선스가 만료되어도 데이터는 여전히 내 것이며 읽고 내보낼 수 있어요. [라이선스](/self-hosting/licenses)를 참고하세요.

## 공개된 부분과 비공개 부분

Casama의 앱, `computerd`, SDK, CLI, MCP 서버는 오픈 소스(AGPL-3.0, Apache-2.0)이며, 봇이 할 수 있는 일을 정하는 모든 것, 즉 안전 규칙, 봇의 컴퓨터, 그 네트워크 보호 장치도 마찬가지예요. Casama Cloud는 오픈 소스가 아닌 Casama Engine으로 실행돼요.

엔진을 직접 실행하려면 라이선스에 따라 서명된 컨테이너 이미지로 설치해요. 이미지는 레지스트리 로그인 없이 받을 수 있어요. 컴퓨터 이미지와 이그레스 프록시를 포함한 공개 부분은 공개 소스에서 빌드돼요. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)를 참고하세요.

## 두 가지 설치 방법

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[내 컴퓨터에](/self-hosting/desktop):** casama.ai에서 받은 Mac 앱이나 Windows, Linux 데스크톱 앱에서 클릭 한 번.
- **[서버에](/self-hosting/server):** GitHub의 자체 호스팅 릴리스를 `install.sh`나 `casama selfhost install`로 설치.

그다음 [업데이트 및 롤백](/self-hosting/updates), [외부로 전송되는 정보](/self-hosting/what-goes-home), [설정](/self-hosting/configuration), [운영](/self-hosting/operations)을 참고하세요.

## 구성 요소

설치하면 Docker Compose로 다음 서비스가 시작돼요(프로젝트 이름은 `casama-selfhost`라서 같은 머신의 다른 Casama 스택과 겹치지 않아요).

| 서비스         | 설명                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | 유일한 공개 주소. TLS 인증서를 자동으로 받고 요청을 API, Supabase, 웹 앱으로 보내요. |
| `api`           | Casama API(스택 내부 포트 8787)와 8790 포트의 페이지.                                         |
| `worker`        | 봇을 실행해요: 채팅, 루틴, 기억, 연결, 예약 작업.                                          |
| `db`            | Supabase Postgres 17. Supabase Vault의 암호화된 비밀 값을 포함해 모든 데이터를 보관해요.                         |
| `auth`          | Supabase Auth(계정, 로그인, 2단계 로그인, SAML SSO).                                               |
| `rest`          | 앱이 읽기에 쓰는 PostgREST.                                                                       |
| `realtime`      | 채팅과 실행 업데이트를 앱으로 스트리밍하는 Supabase Realtime.                                           |
| `kong`          | Auth, REST, Realtime 앞에 있는 Supabase 게이트웨이.                                                    |
| `migrate`       | 시작할 때마다 한 번 실행돼요. Auth와 Realtime을 기다린 뒤 Casama의 데이터베이스 마이그레이션을 적용해요.             |
| `supervisor`    | 봇 컴퓨터를 만들고, 절전시키고, 깨워요. Docker 소켓에 접근할 수 있는 유일한 서비스예요.                   |
| `egress`        | 컴퓨터가 인터넷으로 나가는 유일한 경로. 사설, 루프백, 클라우드 메타데이터 주소를 차단해요.        |
| `turn`          | 데스크톱 컴퓨터의 실시간 화면을 위한 coturn 릴레이.                                                           |

선택 Compose 프로필로 더 추가할 수 있어요.

| 프로필      | 서비스                                   | 켜는 방법                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter, Grafana      | 설치 프로그램 옵션 `--monitoring`                |
| `search`     | 봇용 무료 웹 검색 SearXNG          | 설치 프로그램 옵션 `--search`                            |
| `backup`     | 매일 외부 백업                     | 설치 프로그램 옵션 `--backups`                           |
| `link`       | `connector`: 도메인 없이 공개 주소를 주는 Casama Link 터널 | `casama selfhost remote on`. [휴대폰에서 내 서버 사용하기](/self-hosting/remote-access)를 참고하세요 |
| `pdf`        | 페이지 **PDF 내보내기**용 Gotenberg     | [페이지 PDF](/self-hosting/configuration#page-pdfs)를 참고하세요 |
| `s3`         | S3 호환 오브젝트 저장소 SeaweedFS    | [오브젝트 저장소](/self-hosting/configuration#object-storage)를 참고하세요 |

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

봇 컴퓨터는 `casama-c-<id>`라는 이름의 Docker 컨테이너예요. 루트가 아닌 사용자로 실행되며, 읽기 전용 루트 파일 시스템, Linux 권한(capabilities) 없음, CPU·메모리·프로세스 제한, 그리고 이그레스 프록시만 출구로 둔 사설 네트워크를 가져요. 자세한 내용과 E2B, Daytona, Kubernetes 등에서 컴퓨터를 실행하는 방법은 [컴퓨터 제공업체](/self-hosting/computers)를 참고하세요.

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
- [Docker로 AI 에이전트 자체 호스팅하기, 단계별 안내](https://casama.ai/learn/how-to-self-host-an-ai-agent)(casama.ai)
