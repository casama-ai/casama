# 서버 운영하기

이 페이지에서는 실행 중인 Casama 서버의 일상 작업을 다뤄요. 업데이트, 백업, 모니터링, 로그, 감사 로그 전달, 확장이에요. 명령은 설치에 맞게 `docker compose`를 감싼 [Casama CLI](/develop/cli)를 써요.

## 자주 쓰는 명령

설치 폴더에서 실행하거나, `--dir ~/casama`를 넘기세요(또는 `CASAMA_SELFHOST_DIR`을 설정하세요).

| 작업          | 명령                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| 상태        | `casama selfhost status`                                                      |
| 로그          | `casama selfhost logs -f`(api와 worker), 또는 서비스 이름 지정: `logs migrate supervisor` |
| 시작         | `casama selfhost up`                                                          |
| 중지          | `casama selfhost down`(데이터는 유지돼요)                                         |
| 업데이트        | `casama selfhost update`                                                      |
| 라이선스       | `casama selfhost license`([라이선스](/self-hosting/licenses) 참고)            |
| 백업       | `casama selfhost backup --out /backups`                                       |
| 복원       | `casama selfhost restore /backups/<timestamp>`                                |
| 휴대폰 접속  | `casama selfhost remote status`([휴대폰에서 내 서버 사용하기](/self-hosting/remote-access) 참고) |

원한다면 대부분 일반 Compose 명령으로도 할 수 있어요. 설치 폴더에서 실행하세요.

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down`은 스택을 멈추지만, 실행 중인 봇 컴퓨터는 그대로 둬요. 감독자가 Compose 밖에서 만들기 때문이에요. 다음에 `up`하면 워커가 5분 동안 유휴 상태였던 컴퓨터를 아카이브하고 멈춰요.

::: danger 볼륨을 삭제하지 마세요
`docker compose down -v`는 데이터베이스, 컴퓨터 아카이브, 인증서를 삭제해요. CLI는 절대 `-v`를 넘기지 않아요.
:::

## 공급업체 사용량

인스턴스 소유자는 **Admin → Costs**에서 원하는 기간 동안 서버가 쓴 금액을 서비스별, 서버 자체 키별(값이 아니라 설정 이름으로 표시), 앱이나 MCP 서버별, 기능, 모델, 워크스페이스별로 보고 CSV로 내보낼 수 있어요. 숫자에는 측정값, 집계값, 고정값, 추정값 표시가 붙고, 날짜는 UTC 기준이에요. 제공업체가 자체 사용량을 알려 주는 경우(OpenRouter는 키별로 알려 줘요) 탭에서 그 수치를 서버 수치 옆에 보여 줘요.

인스턴스 소유자는 **관리 → 공급업체**에서 제공업체의 할당량, 선불 잔액, 갱신일을 볼 수 있어요. 구매한 크레딧과 갱신일은 내 계정에 맞게 설정하세요. 집계 사용량은 모니터링을 설치한 시점부터 시작되며, 그 전의 호출은 되찾을 수 없어요.

**알 수 없음**은 확인에 실패했다는 뜻이에요. 제공업체에 아직 크레딧이 남아 있다는 뜻이 아니에요. 모니터링 자격 증명이 없는 제공업체는 설정해야 잔액을 알려 줄 수 있어요. 크레딧 구매와 제공업체 플랜 변경은 여전히 제공업체의 결제 페이지에서 해야 해요.

사용량 조회는 가능한 경우 별도의 모니터링 자격 증명을 써요.

| 제공업체 | 설정 |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | 기존 `DEEPSEEK_SEARCH_API_KEY` |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | 기존 등록 대행업체 자격 증명 |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

자격 증명은 비밀 값 저장소에 보관하세요. MapTiler 서비스 토큰은 계정 전체 접근 권한을 주므로, 제공하기 전에 그 범위를 고려하세요. Google Maps 모니터링은 요금이 청구되는 타일 메서드만 걸러야 해요. 세션이나 뷰포트 요청까지 세면 타일 사용량이 부풀려져요. 기본으로는 확인된 타일 메서드 `maps_api.tas.TileService.GetTileMedia`를 써요.

`VENDOR_ALERT_EMAILS`에 알림 받을 사람을 쉼표로 구분해 설정하세요. 없으면 `INSTANCE_ADMIN_EMAILS`를, 그 목록도 비어 있으면 인스턴스의 첫 번째 계정을 써요. 이메일은 설정된 트랜잭션 발신자와 대체 발신자로 보내요. 집계에는 이 서버를 거친 호출만 들어가며, Supabase Auth가 직접 보낸 ZeptoMail 발송은 빠져요.

## 업데이트

```sh
casama selfhost update
```

백업하고, 새 릴리스의 이미지를 가져오고, 데이터베이스 마이그레이션을 적용하고, 새 버전을 시작한 뒤 상태를 확인해요. 확인에 실패하면 전에 실행하던 이미지로 돌아가요. [업데이트 및 롤백](/self-hosting/updates)을 참고하세요.

**업데이트 중 사람들이 느끼는 것.** 거의 없어요. API가 다시 시작되는 동안 Caddy가 새 요청을 잡아 두었다가(최대 30초) API가 응답하면 넘겨주므로, 앱은 오류를 보여 주는 대신 잠깐 기다려요. 그 몇 초 사이에 보낸 4 MiB 넘는 업로드만 실패해요. 멈추는 API는 처리 중인 요청을 마치게 하고(`API_DRAIN_SECONDS`), 실시간 화면, 터미널, 데스크톱 앱, 음성 통화에 다시 시작한다고 알려서 알아서 다시 연결되게 해요. 워커는 각 봇이 진행 중인 단계를 마치고(`WORKER_DRAIN_SECONDS`), 새 워커가 거기서부터 모든 실행을 이어 가요. 코드가 바뀌는 동안 누군가를 기다리던 실행은 같은 채팅의 새 실행이 이어받아요. Twilio를 통한 전화 통화는 API가 다시 시작될 때 끊겨요.

참고:

- 마이그레이션은 시작할 때마다 일회성 `migrate` 서비스에서 자동으로, 각각 한 번씩 순서대로 실행돼요. `public.casama_migrations`에 기록돼요.
- 실행 중인 컴퓨터는 시작할 때의 이미지를 유지해요. 절전하면 컴퓨터의 홈 폴더를 아카이브하고 컨테이너를 제거하며, 깨어나면 현재 이미지로 새 컨테이너를 만들어요. 그래서 각 컴퓨터는 다음에 절전했다가 깨어나거나 다시 시작할 때 파일, 로그인, 설정은 그대로 둔 채 새 이미지를 적용해요. 안에 있는 도구(agent-browser, Playwright 등)도 이렇게 최신 상태를 유지해요. 도구는 이미지에 고정되어 새 릴리스와 함께 들어오며, 실행 중인 컴퓨터 안에서 업데이트되지 않아요. 5분 동안 유휴 상태가 되지 않는 컴퓨터는 다시 시작할 때까지 이전 이미지를 유지해요. 이전 이미지를 쓰는 웜 풀 컴퓨터는 1분 안에 교체돼요.
- 실행은 재시작을 견뎌요. 승인, 키, 직접 조작을 기다리던 실행은 업데이트 후 다시 이어지고, 기다린 시간은 실행의 30분 한도에 들어가지 않아요. 기록된 단계가 새 코드와 맞지 않는 실행은 "기다리는 동안 Casama가 업데이트되었어요"로 끝나요. 워커가 멈췄을 때 실행 중이던 작업은 무작정 반복하지 않아요. 조회와 위험이 낮은 도구는 다시 실행하고, 그 밖의 작업은 실행 중에 Casama가 다시 시작되었다고 봇에게 알려서 봇이 먼저 확인하게 해요. 워크플로가 끝나고 2분이 지나도 작업 중으로 표시된 실행은 실패로 표시돼요.
- 원격 접속이 켜져 있으면 업데이트가 `connector`를 계속 실행해요. `.env`에서 `CASAMA_REMOTE_ACCESS`를 읽기 때문이에요.

### 이미지

각 릴리스는 `images.env`에 다이제스트로 이미지를 고정해요. 이미지는 공개되어 있고, cosign으로 서명되며, `linux/amd64`와 `linux/arm64`용으로 빌드되고, 레지스트리 로그인이 필요 없어요.

| 이미지 | 설명 |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | API와 워커(Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | 샌드박스 감독자(Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | 데이터베이스 마이그레이션(Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | 컴퓨터가 인터넷으로 나가는 유일한 경로 |
| `ghcr.io/casama-ai/turn` | 실시간 화면 릴레이 |
| `ghcr.io/casama-ai/connector` | Casama Link 커넥터(원격 접속) |
| `ghcr.io/casama-ai/backup` | 예약 백업 컨테이너 |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | 봇 컴퓨터 |

각 이미지에는 릴리스 버전(예: `2026.11.26-c20edba`)과 `latest` 태그가 붙어요.

## 서버 백업하기

```sh
casama selfhost backup --out /backups
```

실행할 때마다 `/backups/2026-11-11T09-30-00`처럼 타임스탬프가 붙은 폴더에 다음 파일을 기록해요.

| 파일              | 내용                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | 데이터베이스 전체(`pg_dump` 사용자 지정 형식)                    |
| `objects.tar.gz`  | `objects` 볼륨의 컴퓨터 아카이브와 체크포인트     |
| `library.tar.gz`  | `library` 볼륨에 있는 라이브러리 보관 파일과 채팅의 사진, 동영상, 소리(비어 있으면 빠져요) |
| `env`             | 모든 키가 들어 있는 `.env` 사본                               |
| `vault-key`       | 데이터베이스의 Vault 루트 키. 이 키가 없으면 덤프에 저장된 비밀 값(모델 키, 앱 로그인)을 다른 머신에서 읽을 수 없어요 |

`--out`의 기본값은 현재 디렉터리의 `casama-backups`예요. S3 오브젝트 저장소를 쓴다면 아카이브는 로컬 볼륨만 포함하므로, 버킷은 제공업체의 도구로 백업하세요.

`library.tar.gz`는 예약된 [외부 백업](#off-site-backups)이 기록하는 것과 같은 파일이라서, `casama selfhost restore`는 둘 다 받을 수 있어요. 이 파일이 포함되기 전에 만든 백업은 라이브러리 파일 없이 예전처럼 복원돼요.

### 백업 암호화하고 개수 유지하기

백업에는 서버의 모든 키가 들어 있으므로, 머신 밖으로 내보내기 전에 암호화하세요. Casama는 [age](https://age-encryption.org)를 써요.

1. age를 설치하세요(`apt install age` 또는 `brew install age`).
2. 다른 머신에서 키 쌍을 만드세요.

   ```sh
   age-keygen -o backup.key
   ```

   공개 키(`age1...`)가 출력돼요. `backup.key`는 서버에 두지 마세요.

3. 암호화와 보관 개수를 지정해 백업하세요.

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| 옵션                 | 설명                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | 백업 폴더를 둘 곳(기본값 `casama-backups`).                                               |
| `--encrypt`            | 각 파일을 age로 암호화하고(`postgres.dump.age` 등) 평문은 삭제해요.             |
| `--recipient <key>`    | 암호화에 쓸 age 공개 키(`age1...`)나 SSH 공개 키. 여러 개면 반복하세요.                    |
| `--keep <n>`           | `--out`에 가장 최근 백업 n개만 남겨요.                                                         |
| `--keep-days <n>`      | n일보다 오래된 백업을 삭제해요. `--keep`도 함께 쓰면 두 조건 모두에서 벗어난 백업만 삭제해요.    |

`CASAMA_BACKUP_RECIPIENTS`(쉼표로 구분)로 `--recipient`를 대신할 수 있어요. 보관 정리는 CLI가 직접 기록한 타임스탬프 폴더만 삭제해요.

### 백업 예약하기

cron으로 매일 백업을 실행하고 폴더를 머신 밖으로 복사하세요. 예를 들어 Docker를 실행할 수 있는 사용자의 crontab에 다음을 넣으세요.

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

그런 다음 평소 쓰는 도구로 `/backups`를 다른 저장소에 동기화하세요.

### 외부 백업

설치 프로그램 옵션 `--backups`를 쓰면 cron 없이 매일 이 작업을 하는 `backup` 컨테이너가 시작돼요. 데이터베이스, 라이브러리 파일, 그리고 선택적으로 컴퓨터 아카이브를 덤프하고, 각 파일을 age로 암호화한 뒤, 폴더를 S3 호환 버킷(Cloudflare R2, AWS S3, Backblaze B2, MinIO)에 업로드해요. `.env`와 Vault 키(`vault-key`)는 `BACKUP_AGE_RECIPIENTS`가 설정되어 있을 때만 포함되므로 꼭 설정하세요. Vault 키가 없으면 다른 머신에서 복원할 때 저장된 비밀 값을 모두 잃어요. 암호화에 실패하면 폴더를 삭제하고 아무것도 업로드하지 않아요.

| 설정 | 설명 |
| --- | --- |
| `BACKUP_S3_BUCKET` | 버킷 이름. 비워 두면 백업은 로컬 `backups` 볼륨에만 남아요. |
| `BACKUP_S3_ENDPOINT` | R2는 `https://<account>.r2.cloudflarestorage.com`. AWS는 비워 두세요. |
| `BACKUP_S3_REGION` | R2는 `auto`. AWS는 버킷의 리전. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | 버킷의 키. |
| `BACKUP_S3_PREFIX` | 버킷 안의 폴더(기본값 `casama`). |
| `BACKUP_TIME` | UTC 기준 `HH:MM`(기본값 `03:30`). |
| `BACKUP_KEEP_DAYS` | 이 일수보다 오래된 백업을 삭제해요(기본값 `30`). |
| `BACKUP_AGE_RECIPIENTS` | 쉼표로 구분한 age 공개 키(`age1…`)나 SSH 공개 키. |
| `BACKUP_OBJECTS` | `true`면 컴퓨터 아카이브를 포함해요(버킷에서는 증분 방식, 아래 참고). |
| `BACKUP_PING_URL` | 성공할 때마다 호출해요. 실패하면 뒤에 `/fail`을 붙여 호출해요. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**버킷에서 컴퓨터 아카이브는 증분 방식이에요.** 아카이브는 한 번 기록되면 바뀌지 않으므로, 각 아카이브는 따로 암호화되어 `<prefix>/objects/`에 한 번만 업로드돼요. 매일 밤의 폴더에는 대신 그날 밤 존재한 아카이브의 이름을 담은 `objects-manifest.txt`가 들어가요. 서버에서 삭제된 아카이브는 `<prefix>/objects-deleted/<date>/`로 옮겨졌다가 `BACKUP_KEEP_DAYS`가 지나면 삭제되므로, 보관된 모든 날의 상태를 다시 맞춰 볼 수 있어요. 버킷이 없으면 각 로컬 백업에 전체 `objects.tar.gz`가 들어가요.

백업을 다시 읽으려면 `fetch`가 하룻밤 분량을 [복원](#restore)이 받을 수 있는 폴더로 내려받아요. age 키가 있으면 모든 파일을 복호화하고 컴퓨터 아카이브를 `objects.tar.gz`로 묶어 줘요.

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

덤프를 직접 확인하려면: `age -d -i backup.key -o postgres.dump postgres.dump.age`를 실행한 다음 `pg_restore --list postgres.dump`를 실행하세요.

### 복원

`restore`는 현재 데이터를 백업으로 바꿔요.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

API와 워커를 멈추고, 백업의 Vault 키를 제자리에 둔 뒤 데이터베이스를 다시 시작해 키를 불러오고, 데이터베이스 관리자 사용자로 `pg_restore --clean`을 실행해 데이터베이스를 복원해요(그래서 로그인 계정과 저장된 비밀 값이 소유자와 함께 돌아와요). 그런 다음 컴퓨터 아카이브는 `objects` 볼륨에, 라이브러리 파일(`library.tar.gz`, 어느 백업에서든)은 `library` 볼륨에 풀고 스택을 다시 시작해요.

백업 이후 서버의 [암호화 키](/self-hosting/configuration#encryption-keys)가 바뀌었다면, 백업 당시의 `CONTENT_ENCRYPTION_KEY`를 되돌려 놓거나 `CONTENT_ENCRYPTION_KEY_PREVIOUS`에 두세요. 그렇지 않으면 암호화된 내용을 읽을 수 없어요.

`vault-key`가 추가되기 전에 만든 백업에는 키가 없어요. 원래 머신에서는 문제없이 복원되지만, 새 머신에서는 저장된 비밀 값(모델 키, 앱 로그인)을 다시 입력해야 해요.

`restore`는 `.env`를 건드리지 않아요. 새 머신에 복원하려면:

1. 새 머신에 같은 릴리스를 설치하세요([서버에 설치하기](/self-hosting/server) 참고).
2. 백업의 `env` 파일을 `.env`로 복사하세요(암호화되어 있다면 먼저 `age -d -i backup.key -o .env env.age`로 복호화하세요).
3. 설치 폴더에서 `./install.sh`를 실행하세요. 그 `.env`를 유지하므로 새 스택이 같은 키를 써요. 라이선스는 새 머신으로 옮겨져요. [새 컴퓨터로 옮기기](/self-hosting/licenses#moving-to-a-new-computer)를 참고하세요.
4. `casama selfhost restore <backup-folder>`를 실행하세요.

::: warning 복원 테스트하기
백업에는 데이터베이스, 컴퓨터 아카이브, `.env`가 들어 있어요. 다른 Docker 볼륨(예: 데이터베이스 자체 설정이 있는 `db-config`나 Caddy의 인증서)은 포함되지 않아요. 가끔 여분의 머신에 복원해 보고, 로그인할 수 있는지, 봇이 저장된 모델 키로 답하는지, 컴퓨터가 파일과 함께 깨어나는지 확인하세요.
:::

## 모니터링

`monitoring` 프로필은 Prometheus, node-exporter, Grafana 대시보드를 추가해요.

1. 켜려면:

   ```sh
   ./install.sh --monitoring
   ```

   또는 실행 중인 스택에 프로필을 추가하세요.

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana는 서버의 `127.0.0.1:3001`에서 대기해요. 내 컴퓨터에서 SSH 터널을 여세요.

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. `http://localhost:3001`을 열고 `.env`의 `GRAFANA_ADMIN_PASSWORD`로 `admin`으로 로그인하세요. **Casama overview** 대시보드가 이미 준비되어 있어요.

Prometheus는 30일치 데이터를 보관하며 호스트에 공개되지 않아요. 스택 안에서 `METRICS_TOKEN`으로 API의 `/metrics`를 수집하고, 호스트 지표는 node-exporter에서 수집해요.

### 지표

API는 Bearer 토큰(`METRICS_TOKEN`)과 함께 `/metrics`에서 Prometheus 지표를 제공해요. Caddy는 `/metrics`를 라우팅하지 않으므로 스택 안에서만 접근할 수 있어요. 값은 수집할 때마다 Postgres에서 계산돼요.

| 지표                                  | 측정 내용                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | 최근 15분 동안 만들어진 실행 수(상태별)          |
| `casama_run_failure_ratio_15m`          | 최근 15분 동안 끝난 실행 중 실패한 실행의 비율       |
| `casama_time_to_first_token_seconds`    | 실행 시작부터 첫 모델 토큰까지의 시간(p50, p95, 최근 1시간)  |
| `casama_computer_start_seconds`         | 컴퓨터 시작 또는 깨우기 시간(p50, p95, 최근 1시간)     |
| `casama_computers`                      | 상태별 컴퓨터 수                                      |
| `casama_cost_per_run_usd`               | 완료된 실행의 평균 비용(최근 1시간)               |
| `casama_queue_depth`                    | 대기 중이거나 실행 중인 워크플로(큐별)                  |
| `casama_http_requests_total`            | 상태별 API 응답 수                                 |
| `casama_http_request_seconds_sum`, `_count` | 전체 API 응답 시간과 측정된 응답 수         |

### 알림

프로필의 알림 규칙:

| 알림                          | 발생 조건                                                         | 심각도 |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | 15분 동안 실행의 5% 넘게 실패(끝난 실행이 최소 20개), 5분 동안 지속 | page     |
| `CasamaSandboxMemoryHigh`      | 호스트 메모리가 10분 동안 85% 초과                          | page     |
| `CasamaTimeToFirstTokenSlow`   | 첫 토큰까지의 p95 시간이 15분 동안 3초 초과          | warn     |
| `CasamaQueueBacklog`           | 대기 중인 실행이 200개 넘는 상태가 10분 동안 지속                     | warn     |
| `CasamaApiDown`                | Prometheus가 2분 동안 API를 수집하지 못함                      | page     |
| `CasamaDiskFilling`            | 디스크 사용률이 15분 동안 85% 초과                             | page     |

프로필에는 Alertmanager가 포함돼요. `.env`에 `ALERT_EMAIL`을 설정하면 로그인 이메일과 같은 SMTP 서버(`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, 보내는 주소 `SMTP_ADMIN_EMAIL`)로 그 주소에 알림 이메일을 보내요. `ALERT_EMAIL`이 없으면 알림은 Prometheus에만 표시돼요.

### 서버를 안정적으로 유지하는 제한

- **봇 컴퓨터의 메모리:** 설치 프로그램은 `COMPUTER_HOST_MEMORY_GB`가 아직 설정되지 않았으면 머신 메모리에서 4 GB를 뺀 값(최소 2 GB)으로 설정해요. 이를 넘으면 컴퓨터가 데이터베이스의 메모리를 빼앗는 대신 `capacity_full`로 시작을 기다려요. 숫자는 `.env`에서 바꾸세요. 크기가 기록되지 않은 컴퓨터는 `COMPUTER_MEMORY_MB`(기본값 2,048)로 계산해요. [서버 용량](#server-capacity)을 참고하세요.
- **로그:** Casama 컨테이너마다 로그 파일을 20 MB씩 최대 5개, 봇 컴퓨터마다 10 MB씩 3개까지 보관해요.
- **워커 상태:** 워커의 1분 주기 작업이 3분 동안 실행되지 않으면 워커 컨테이너가 비정상 상태가 돼요. `casama selfhost status`에 표시돼요.
- **컴퓨터별 디스크:** 일반 Docker 저장소에서는 제한하지 않아요. 엄격하게 제한하려면 샌드박스 호스트에 XFS 프로젝트 할당량이 필요해요. `CasamaDiskFilling`이 디스크가 가득 차기 전에 경고해요.

### 서버 용량

워커는 5분마다 호스트를 측정해요. 여유 메모리, 부하, 디스크 사용량, 실행 중인 봇 컴퓨터가 쓰는 메모리를 확인하고, 측정값은 90일 동안 보관해요.

**설정 → Admin console**의 **Server capacity** 카드에는 `COMPUTER_HOST_MEMORY_GB` 대비 컴퓨터 메모리, 여유 메모리, 디스크와 부하, 30일 동안의 일일 최고치, 거부된 컴퓨터 시작 수, 현재 추세로 가득 차기까지 남은 주 수가 표시돼요. 예산이 없으면 "Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room."라고 표시돼요.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

인스턴스 소유자(`INSTANCE_ADMIN_EMAILS`, 없으면 첫 번째 계정)는 앱 수신함, 푸시, 이메일(Resend 또는 SMTP)로 알림을 받으며, 종류마다 하루에 최대 한 번이에요.

| 알림          | 시점                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| 조기 경고  | 최근 7일 중 3일 동안 컴퓨터의 일일 최고치가 예산의 60%를 넘음 |
| 가득 참           | 예산이 가득 차서 컴퓨터 시작이 거부됨                 |
| 메모리 부족     | 호스트 여유 메모리가 10분 동안 1.5 GB 미만                             |
| 디스크           | 디스크 사용률 80% 초과                                                |

이 알림에는 monitoring 프로필이 필요 없어요. 푸시를 받으려면 서버 자체의 `FCM_SERVICE_ACCOUNT`가 필요해요. Casama Link로 연결되었지만 이 값이 없는 서버에서는 수신함과 이메일로만 알림이 가요.

### 관리 콘솔

인스턴스 소유자는 **설정 → 관리 콘솔**에서 상태 요약을 볼 수 있어요. 데이터베이스, 워커, 샌드박스 감독자, 실시간 화면 릴레이, 개인 컴퓨터, 이메일, 오류 보고, 라이선스, 원격 측정이 각각 설정되어 있고 정상인지 표시되며, [서버 용량](#server-capacity) 카드도 있어요.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

**Usage margin** 카드는 서버 자체 키 사용에 크레딧을 청구하는 서버(`BILLING_ENABLED`)를 위한 거예요. 7일, 30일, 90일 동안 청구한 금액, 제공업체가 서버에 청구한 금액(OpenRouter 수수료 5.5% 포함), 그리고 마진을 보여 줘요. 종류별로, 그리고 상위 20개 워크스페이스별로 나눠서 보여 줘요. 컴퓨터 사용 시간은 `COMPUTER_RATES`의 제공업체 요율로 계산해요(내 Docker 호스트라면 머신에 실제로 드는 비용으로 설정하세요. Admin → Pricing은 워크스페이스에 청구하는 금액만 바꿔요). 서버 자체 제공업체로 한 웹 검색과 실패한 실행에 돌려준 사용량은 청구하지 않았어도 비용으로 계산돼요. 비용이 기록되지 않은 청구 항목(오래된 행)은 따로 표시되고 마진에서 빠져요. 같은 수치는 `GET /v1/admin/margin?days=30`에서도 받을 수 있어요.

**설정 > 답장에 사용량 표시**를 켜면, 인스턴스 소유자의 답장 사용량 내역에 그 답장의 서버 비용과 마진도 줄마다 표시돼요. 다른 사람은 이 수치를 볼 수 없어요. API가 이 값을 빼고 보내며, 멤버는 사용량 표의 비용 열을 읽을 수 없어요.

### 판단 모델

판단 모델은 글을 쓰지 않아요. 짧은 예/아니요 확인에 1초도 안 걸려 답하며, Casama는 자체 규칙과 함께 판단 모델에 물어볼 수 있어요(D-454). 모든 용도는 설정하기 전까지 **꺼져** 있고, 꺼져 있거나 섀도 상태인 동안에는 누구에게도 아무것도 바뀌지 않아요. 서버의 공유 OpenRouter 키(`CLOUD_MODEL_UPSTREAM_KEY`)가 필요하며, 없으면 꺼진 상태로 남아요.

| 용도 | 켜면 하는 일 |
|---|---|
| `scan_gate` | 새 메일, 일정, 보드 항목에 알릴 만한 내용이 전혀 없다는 게 분명하면 모델 없이 먼저 말 걸기 확인을 끝내요(봇당 연속 최대 3번) |
| `reply_check` | 짧은 실행의 답장이 실제로 한 것보다 더 많이 했다고 주장하는 것처럼 보이면 기존의 "한 것보다 더 많이 주장하나요" 확인으로 보내요. 기억할 것이 전혀 없으면 기억 단계를 건너뛰어요. 분명한 "그건 틀렸어"는 스킬 학습을 위한 수정으로 쳐요 |
| `push_score` | 그 사람이 지금 원하지 않을 것 같은 일반 제안을 다음 브리핑까지 보류해요. 긴급한 제안은 절대 보류하지 않아요 |
| `tool_gate` | 사람이 요청한 것과 맞지 않는 외부 작업을 승인 요청으로 바꿔요. 승인 요청을 추가하기만 하며, 전체 접근은 건드리지 않아요 |
| `long_run` | 같은 일을 계속 반복하는 실행에게 지금까지 한 것을 일찍 전달하라고 알려 줘요 |
| `effort` | 간단한 채팅 메시지는 낮은 추론 수준으로 생각하게 해요 |
| `watcher_gate` | 지켜보기 변경이 조건에 맞지 않는 게 분명하면 실행을 시작하지 않아요 |

각 용도는 `off`, `shadow`(섀도 모델에 물어보고 그 답을 실제로 일어난 일 옆에 기록하지만, 답에 따라 아무것도 하지 않아요), `on`(선택한 모델이 확신하는 답에 따라 동작해요) 중 하나예요. `GET`과 `PUT /v1/admin/decisions`로 설정하세요(소유자 전용). `GET /v1/admin/decisions/results?days=14`는 모델별, 0.05부터 0.95까지 기준값별로 몇 건에 대해 동작했을지, 그중 몇 건이 틀렸을지를 보여 줘요. 로그는 내용이 아니라 숫자로만 답을 90일 동안 보관해요.

쓰려는 모델은 먼저 OpenRouter 키의 허용 목록에 추가하세요. 섀도 호출은 워크스페이스에 비용 없이 기록돼요. 켜진 용도의 호출은 `BILLING_ENABLED`가 설정되어 있으면 다른 백그라운드 호출처럼 청구돼요.

### 사용자 후기

**설정 → 관리 콘솔 → 사용자 후기**에서 인스턴스 소유자는 서버 서비스에 대한 실제 사람들의 짧은 후기를, 그 사람이 동의한 내용과 함께 글자 그대로 보관해요. 후기는 **게시 중**일 때만, 그리고 내가 고른 곳에만 표시돼요. 앱의 로그인 화면과 플랜 화면(게시 중인 후기가 두 개 이상이어야 하며, 아니면 아무것도 표시되지 않아요), 그리고 공개 `GET /v1/testimonials`로 만든 웹사이트예요(로그인 불필요, 1시간 동안 캐시. 후기, 표시할 이름과 직함, 별점, 출처, 라벨을 돌려주며, 이메일, 계정, 동의 기록은 절대 돌려주지 않아요).

- 동의 문구가 없거나 후기 내용이 `[PLACEHOLDER`로 시작하면 게시할 수 없어요.
- **철회**하면 후기를 내리고 동의 기록은 남겨요(앱에 있는 사본은 하루 안에 새로 고쳐져요). 삭제하면 완전히 지워져요. 철회한 후기는 새로 동의를 받아야만 다시 게시할 수 있고, 그 계정이 삭제되는 중에는 절대 다시 게시되지 않아요. 계정을 삭제하면 그 계정과 연결된 후기는 바로 철회돼요.
- 후기를 쓰고 무언가(무료 이용 기간, 후기와 연결된 할인)를 받은 사람에게는 "할인을 받았어요" 같은 라벨이 붙어요.
- 앱은 좋은 순간 뒤에 "Casama가 마음에 드세요? 한 문장으로 알려 주세요."라고 물어볼 수도 있어요. [원격 앱 설정](#remote-app-settings)에서 원격 플래그 `testimonial_ask`를 켜기 전까지는 꺼져 있어요. 사람들이 보낸 내용은 초안으로 들어오며(1인당 90일마다 1개), 저절로 표시되지 않아요.

### 원격 앱 설정

설정 → 관리 콘솔 → **앱 설정**에서 인스턴스 소유자는 릴리스 없이 설치된 모든 앱의 설정을 바꿀 수 있어요. 설정은 JSON이에요.

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: 플랫폼별로 이 버전보다 오래된 앱은 앱 대신 **Casama를 업데이트할 시간이에요**를 표시하고, 그 플랫폼의 `update_urls`로 가는 **업데이트** 버튼을 보여 줘요. 플랫폼: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }`를 넣으면 다시 `null`이 될 때까지 모든 앱을 그 메시지로 덮어요.
- `announcements`: 배너를 최대 10개까지. 각 배너에는 `id`, `title`, 선택 항목인 `body`, `url`, `level`(`info` 또는 `warning`), 표시 기간, `platforms`, `min_version` / `max_version`이 있어요. 닫은 배너는 그 기기에서 계속 닫힌 상태로 있어요.
- `flags`: 앱이 이름으로 읽는 켜기/끄기 스위치.
- `links`(D-372): 앱이 여는 링크를 이름별로 바꿔요. 값은 `https://`여야 하며, 넣지 않은 이름은 앱 자체 링크를 그대로 써요. 이름: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64`, 그리고 소개 영상(D-459): `intro_video`(16:9 영상), `intro_video_vertical`(휴대폰을 세워 들었을 때의 9:16 버전. 없으면 휴대폰에서 `intro_video` 재생), `intro_video_youtube` / `intro_video_youtube_vertical`(플레이어의 **YouTube에서 보기**). `.mp4`, `.m4v`, `.mov`, `.webm`, `.m3u8`로 끝나는 영상 링크는 앱 자체 플레이어에서 재생되고, YouTube 페이지 같은 다른 링크는 브라우저에서 열려요. `intro_video` 플래그를 `false`로 설정하면 새 채팅에서 영상 행이 숨겨져요.
- `prompts`(D-372): Chrome 확장 프로그램의 기본 제공 프롬프트를 이름별로: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite`(오른쪽 클릭 메뉴), `write.draft`, `write.rewrite`, `write.shorten`, `write.reply`(텍스트 상자에서 쓰기). 최대 40개, 각 1~1,000자.
- `quick_reactions`(D-372): 메시지에 반응할 때 먼저 보여 주는 이모지 1~8개.
- `crash_reporter`(D-417): 앱이 실행할 충돌 보고 도구 하나(`sentry`, `crashlytics`, `posthog`, `none`)를 `default`와 플랫폼별로 지정해요. 예: `{ "default": "sentry", "android": "crashlytics" }`. 앱은 다음에 실행할 때 적용해요. [어떤 충돌 보고 도구가 실행되나요](/self-hosting/configuration#which-crash-reporter-runs)를 참고하세요.

서버는 보내는 내용에 `names`(도구 호출 앱과 DNS 제공업체의 표시 이름)를 추가해요. 직접 설정하는 값이 아니에요. 이전 앱은 모르는 필드를 모두 무시해요.

App settings 옆의 **Email words**(D-372)에서 환영 이메일(`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`)과 갤러리 다이제스트(`gallery_digest`)의 문구를 바꿀 수 있어요. 종류마다 선택 항목으로 `subject`, `preheader`(`{count}`는 다이제스트의 새 항목 수), `title`, `intro`("안녕하세요 …님," 인사 뒤의 1~8개 문단), `button`이 있어요. 시트는 기본 제공 문구로 열리고, 지운 필드는 기본 문구로 돌아가요. 링크, 인사말, 다이제스트의 항목 목록, 결제 및 도메인 이메일은 Casama가 쓴 그대로 유지돼요.

앱은 로그인 없이(`GET /v1/app-config`) 30분마다, 그리고 다시 앞으로 나올 때마다 설정을 읽고, 오프라인일 때를 위해 마지막 사본을 보관해요.

### 상태 확인 엔드포인트

| 엔드포인트    | 확인 내용                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | API 프로세스가 응답하는지. 실행 중이면 항상 `200`이에요.               |
| `/readyz`   | API가 데이터베이스에 접근할 수 있는지. 아니면 `"degraded"`와 함께 `503`이에요. |

감독자는 스택 안의 8788 포트에 자체 `/healthz`가 있어요.

## 로그

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs`는 각 서비스의 마지막 200줄을 보여 주고, `-f`는 계속 따라가요. API, 워커, 감독자, 이그레스 프록시는 이벤트마다 한 줄씩 JSON으로 기록해요. 이그레스 프록시는 컴퓨터가 여는 외부 연결을 모두 기록해요.

Compose 밖에서 실행되는 봇 컴퓨터를 보려면:

```sh
docker ps --filter name=casama-c-
```

API와 워커의 로그 상세 수준은 `LOG_LEVEL`로 설정하세요([원격 측정과 관측](/self-hosting/configuration#telemetry-and-observability) 참고). 실행 수준의 트레이스는 Langfuse나 OpenTelemetry 수집기를 쓰세요([원격 측정과 관측](/self-hosting/configuration#telemetry-and-observability) 참고).

## 감사 로그 전달

감사 로그 전달은 각 워크스페이스의 감사 로그를 내 시스템으로 스트리밍해요. 비즈니스 기능이라서 `audit_forwarding`이 포함된 라이선스 키가 필요해요. 없으면 엔드포인트가 `402`로 응답해요.

워크스페이스 소유자와 관리자는 API의 `/v1/orgs/{id}/audit-forwarders`로 전달기를 관리해요(`GET`으로 목록, `POST`로 추가, `DELETE /{forwarder_id}`로 제거). 각 전달기는 대상 하나로 보내요.

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | 필수: 서명 비밀 값                                     |
| `otlp`    | `url`(Casama가 `<url>/v1/logs`로 전송)                          | 선택: 추가 헤더 JSON(예: 인증 토큰)       |
| `s3`      | `bucket`. 선택 항목 `endpoint`, `region`(기본값 `us-east-1`), `prefix`(기본값 `casama-audit`) | 필수: `{"access_key_id":"...","secret_access_key":"..."}` |

예를 들어 서명된 웹훅은 다음과 같아요.

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN`은 로그인한 관리자의 액세스 토큰이에요([API](/develop/api) 참고). 지금부터가 아니라 전체 기록을 보내려면 `"from":"start"`를 추가하세요.

전달 방식:

- 워커가 1분마다 작업을 실행해, 새 행을 순서대로 최대 500개씩 묶어 보내요.
- **웹훅:** JSON `{forwarder_id, events}`를 `X-Casama-Signature: t=<unix>,v1=<hex>` 헤더와 함께 보내요. 헤더 값은 내 비밀 값으로 계산한 `<t>.<body>`의 HMAC-SHA256이에요.
- **OTLP:** 각 행이 `service.name=casama`, 범위 `casama.audit` 아래의 로그 레코드가 돼요.
- **S3:** 묶음마다 JSON Lines 객체 하나를 `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`에 경로 방식으로 저장하므로, AWS S3, R2, MinIO에서 작동해요.
- 전달은 최소 한 번 보장돼요. 실패한 묶음은 그대로 남아 있다가(전달기의 `last_error`에 이유가 나와요) 다음 작업에서 다시 보내져요.

비밀 값은 Supabase Vault에 저장돼요.

## 확장

**워커 동시성.** `RUN_CONCURRENCY`(기본값 `20`)는 워커 하나가 동시에 처리하는 실행 수예요. 더 큰 머신에서는 값을 올린 뒤 `casama selfhost up`을 실행하세요. 워커는 최대 `RUN_CONCURRENCY + 5`개의 데이터베이스 연결을 열어요. 언제 늘려야 할지는 `casama_queue_depth`와 `CasamaQueueBacklog` 알림으로 확인하세요.

**컴퓨터 크기.** `COMPUTER_MEMORY_MB`(기본값 `2048`)는 새 컴퓨터마다 할당할 메모리예요. 각 컴퓨터는 CPU 1개, 프로세스 512개, 1 GB `/tmp`, 512 MB 공유 메모리도 받아요. 호스트 메모리는 실행 중인 컴퓨터 하나당 약 2 GB에 스택 자체가 쓰는 만큼을 더해 계획하세요.

**웜 풀.** `WARM_POOL_SIZE`만큼의 헤드리스 컴퓨터를 미리 시작해 할당하지 않은 채로 두므로, 새 컴퓨터가 부팅하지 않고 몇 초 만에 시작돼요. 기본 크기의 새 컴퓨터가 하나를 가져가고, 풀은 가져갈 때마다 그리고 1분마다 다시 채워져요. 데스크톱 컴퓨터와 크기를 따로 지정한 컴퓨터는 항상 처음부터 시작해요. 풀의 각 컴퓨터는 기다리는 동안 메모리를 써요. Docker 제공업체에서만 작동해요.

**유휴 컴퓨터.** 워커는 5분 동안 활동이 없는 컴퓨터를 절전 상태로 만들어서, 사용 중인 컴퓨터만 메모리와 CPU를 써요. 열린 터미널, 실행 중인 명령, 실시간 화면을 보는 사람이 있으면 컴퓨터가 깨어 있어요. Docker 제공업체에서는 절전 중인 컴퓨터가 홈 폴더를 24시간 동안 디스크에 보관하므로(`COMPUTER_WARM_HOURS`) 몇 초 만에 깨어나요. 그 뒤에는, 또는 디스크 여유 공간이 25% 미만이면 더 일찍, 홈 폴더를 오브젝트 저장소에 아카이브하고 삭제해요. 여유 공간이 10% 미만이면 절전하자마자 아카이브해요. `COMPUTER_WARM_SLEEP=off`면 예전처럼 절전할 때마다 아카이브해요.

### 컴퓨터를 별도 호스트에서 실행하기

공개 서버라면 신뢰할 수 없는 코드와 Docker 소켓을 데이터가 있는 머신과 분리하세요. 감독자, 이그레스 프록시, TURN 릴레이는 컴퓨터 호스트에서 함께 실행되어야 해요. 감독자가 컨테이너 이름으로 프록시와 릴레이를 각 컴퓨터의 네트워크에 연결하기 때문이에요.

1. 컴퓨터 호스트에서 같은 릴리스의 압축을 풀고, 앱 호스트에서 `.env`와 `images.env`를 복사하세요.
2. 컴퓨터 호스트의 compose 파일에서 감독자의 포트를 사설 인터페이스에만 공개하세요. 예를 들어 `services.supervisor` 아래에 다음을 넣으세요.

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. 그 서비스만 가져와서 시작하세요.

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. 두 호스트 모두에서 `TURN_PUBLIC_HOST`를 컴퓨터 호스트를 가리키는 이름으로 설정하고, 컴퓨터 호스트에서 3478(UDP와 TCP)을 여세요.
5. 앱 호스트의 compose 파일은 공유 `x-casama` 블록에 `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788`을 설정해요. 이를 컴퓨터 호스트의 사설 주소(`http://10.0.0.2:8788`)로 바꾼 다음, 로컬 `supervisor`, `egress`, `turn` 서비스를 멈추고 제거하세요.
6. 두 호스트를 사설 네트워크나 WireGuard로 연결하세요. 감독자는 모든 호출에서 `SUPERVISOR_TOKEN`을 확인하지만, 인터넷에서 접근할 수 있어서는 절대 안 돼요.

컴퓨터가 다른 호스트에 있으면 아카이브는 그 호스트의 `objects` 볼륨에 저장돼요. 그곳에서 백업하거나, 두 호스트가 같은 저장소를 보도록 [S3 오브젝트 저장소](/self-hosting/configuration#object-storage)로 바꾸세요. 컴퓨터 호스트의 메모리 알림을 받으려면 그 호스트의 node-exporter를 Prometheus 설정에 추가하세요.

## Kubernetes

Helm 차트는 이후 릴리스에서 제공할 예정이에요. 지금은 자체 호스팅 서버가 Docker Compose로 실행돼요.

## 비활성 계정

**관리 → 개요 → 비활성 계정**에서 사용하지 않는 계정 규칙의 각 단계를 **끄기**, **보고**, **켜기** 중 하나로 설정해요. 기본으로는 모두 **끄기**예요. **보고**는 일어날 일을 세기만 해요. **켜기**는 **모두에게 규칙 안내 이메일 보내기**를 누르고 14일 뒤부터 동작해요. 작업은 매일 04:05 UTC에 실행돼요. 매일 실행되는 컴퓨터 아카이브 정리 작업은 쓰다 만 업로드와 참조되지 않는 아카이브도 삭제하며, 저장소의 절반 넘게 삭제하게 되면 실행을 거부해요. 규칙은 [비활성 계정](/guide/privacy#inactive-accounts)을 참고하세요.

## 관련 문서

- [자체 호스팅](/self-hosting/)
- [설정](/self-hosting/configuration)
- [컴퓨터 제공업체](/self-hosting/computers)
- [문제 해결](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
