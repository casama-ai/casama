# Casama에 기여하기

Casama는 오픈 소스이고, 버그 신고, 문서 수정, 테스트, 기능 기여 모두 환영해요. 이 페이지에서는 개발 환경을 준비하고, 검사를 실행하는 방법을 알려 드리고, 변경 사항이 어떻게 반영되는지 설명해요. 코드 구조를 먼저 보려면 [Casama의 구조](/develop/architecture)를 읽어 보세요.

- 버그를 찾았나요? 재현 단계와 함께 [이슈를 등록하세요](https://github.com/casama-ai/casama/issues/new/choose).
- 큰 변경을 계획하고 있나요? 먼저 [토론](https://github.com/casama-ai/casama/discussions)을 시작해서, 코드를 쓰기 전에 접근 방식을 합의하세요.
- 보안 문제를 찾았나요? 이슈를 등록하지 말고 [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md)를 따라 주세요.
- 작은 일부터 시작하고 싶나요? [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue)를 찾아 맡겠다고 말해 주세요.

## 저장소에 있는 것

[`casama-ai/casama`](https://github.com/casama-ai/casama)에는 Casama의 공개된 부분이 있어요. 앱(`client/`, Apple Watch와 Wear OS 앱 포함), 브라우저 확장 프로그램(`apps/extension`), `computerd`, CLI와 SDK(`dart/`, `packages/client`), MCP 서버와 플러그인 검사기, API 스키마(`packages/contracts`), 안전 규칙(`packages/safety`), 봇의 컴퓨터 이미지와 네트워크 보호 장치(`infra/`), Casama 기반 개발 키트, 그리고 이 문서예요. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)에 모든 폴더가 나와 있어요.

Casama Engine(Casama Cloud를 움직이는 API, 워커, 에이전트, 데이터베이스)은 오픈 소스가 아니며 저장소에 없어서, 여기에 대한 변경은 풀 리퀘스트로 보낼 수 없어요. 필요한 것이 있으면 이슈로 알려 주세요. 앱과 CLI는 Casama Cloud를 대상으로 실행돼요.

## 필요한 것

| 도구    | 버전                                  | 용도                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 이상(`.nvmrc` 참고)               | TypeScript 패키지와 확장 프로그램  |
| pnpm    | 12(`package.json`의 `packageManager`)  | JavaScript 의존성                    |
| Dart    | 3(stable)                               | CLI, SDK, `computerd`              |
| Flutter | 3.50                                     | 앱                                   |

macOS에서는 `brew install node pnpm`을 실행한 다음 Flutter를 설치하세요. Ubuntu와 Debian에서는 `npm install -g pnpm@12`(또는 `corepack enable`)를 실행한 다음 Flutter를 설치하세요. Linux 데스크톱 앱을 빌드하려면 빌드 패키지도 설치하세요.

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev`는 선택 사항이에요. 없으면 Linux 앱에서 화면을 공유할 때 시스템 오디오가 나가지 않아요.

그런 다음 저장소를 클론하고 JavaScript 의존성을 설치하세요.

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## 앱 실행하기

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

원하면 `macos` 대신 `-d linux`, `-d chrome`, iOS 시뮬레이터 또는 Android 에뮬레이터를 쓰세요. 앱은 필요한 나머지 정보를 API에서 받으므로, 설정할 것은 API 주소 하나뿐이에요. Casama 계정으로 로그인하세요. 공식 스토어 빌드는 Stackwares가 만들어요.

### 지도 카드

봇이 채팅에 그리는 지도는 네 가지 소스 중 하나에서 타일을 불러오며, Google Map Tiles, MapTiler, HERE, OpenStreetMap 순서로 시도해요. 키가 없는 소스는 건너뛰어요. 한 소스가 실패하면(거부, 속도 제한, 오프라인) 그 앱 세션의 이후 지도는 모두 다음 소스로 넘어가요.

앱을 빌드할 때 `--dart-define`이나 `--dart-define-from-file`에 주는 파일로 키를 전달하세요.

| 설정 | 소스 |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

키가 없으면 지도는 OpenStreetMap의 공개 타일을 써요. Google 키에는 일일 할당량을 걸어 두세요. 그러면 초과 트래픽은 요금이 청구되는 대신 거부되고, 다음 소스로 넘어가요. HERE에는 알림은 있지만 지출 상한이 없으니, 사용량을 지켜볼 게 아니라면 키를 비워 두세요.

## CLI 실행하기

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

모든 명령은 [CLI](/develop/cli)를 참고하세요.

## 문서 실행하기

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## 검사 실행하기

푸시하기 전에 변경 사항에 해당하는 검사를 실행하세요. 저장소의 CI는 모든 풀 리퀘스트에서 전체 검사를 실행해요.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

패키지 하나만 검사하려면 이름을 쓰세요: `pnpm --filter @casama/safety test`. 앱 테스트 파일 하나는 `(cd client && flutter test test/<file>_test.dart)`예요.

- **어떤 테스트도 실제 모델이나 Casama Cloud를 호출하지 않아요.** 앱 테스트는 가짜 백엔드를 대상으로 실행되고, CLI의 엔드투엔드 테스트는 `CASAMA_E2E_API`가 서버를 가리키지 않으면 건너뛰어요.
- **Windows에서는 처음 `flutter test`에 몇 분이 걸려요.** Flutter의 네이티브 빌드 훅(sqlite3, flutter_soloud, cnativeapi 등)은 `PATH`가 바뀔 때마다 다시 빌드되므로, PowerShell, Git Bash, 다른 터미널 사이를 오가면 한 번에 약 2.5분이 걸려요. 게다가 Windows Defender가 패키지 캐시를 검사하는 동안 첫 컴파일이 2~3분 동안 "loading"에 머물러요. 그 후에는 테스트 파일 하나에 약 15초가 걸려요. 더 빠르게 하려면 한 종류의 셸에서만 테스트를 실행하고, 체크아웃 폴더, `%LOCALAPPDATA%\Pub\Cache`, Flutter SDK를 Defender 예외에 추가하거나(관리자 권한) Dev Drive에 두세요.
- **Windows에서 Android 빌드하기:** JDK, SDK, 에뮬레이터, 릴리스 도구는 [Windows에서 Android 빌드하기](./android-windows.md)처럼 설정해요.

## 모든 변경에 적용되는 규칙

1. **공개 폴더만 수정하세요.** `LICENSING.md`에 나열된 폴더를 바꾸세요. 루트의 `package.json`, `pnpm-workspace.yaml`, `pnpm-lock.yaml` 등 루트 설정 파일은 동기화가 작성해요. 변경에 이런 파일 수정이 필요하면 풀 리퀘스트에 적어 주세요.
2. **계약이 먼저예요.** 경로와 스키마는 `packages/contracts`에서 바꾸고, `pnpm gen`을 실행한 다음 생성된 내용을 커밋하세요. 생성된 Dart 클라이언트(`dart/casama_api`)는 절대 직접 수정하지 마세요.
3. 코드, 로그, 픽스처, 테스트 출력에 **비밀 값을 넣지 마세요**.
4. **모든 변경에 테스트를 포함하세요.** 테스트가 실패하면 원인을 고치세요. 테스트를 건너뛰지 마세요.
5. **앱의 텍스트**는 `client/lib/l10n/app_en.arb`에 넣으세요.
6. **새 의존성**은 호환되는 최신 버전으로, 폴더의 라이선스와도 호환되게 추가하세요. 업그레이드는 별도 커밋으로 하세요.
7. **문서는 설명하는 동작과 함께 바꾸세요.** 사용자 문서는 `docs-site/`에 있어요.
8. **건드린 부분만 포맷하세요.** 바꾼 TypeScript에는 `npx biome check --write <files>`를, 새로 만든 Dart 파일에는 `dart format <files>`를 실행하세요. 기존 앱 코드는 `dart format`의 줄 너비에 맞춰져 있지 않으니, 기존 Dart 파일은 직접 수정하세요. 폴더 전체를 다시 포맷하지 마세요.

## 변경 사항 보내기

1. 저장소를 포크하고 `main`에서 브랜치를 만드세요.
2. 작고 집중된 커밋으로, 테스트와 함께 변경하세요.
3. 모든 커밋에 서명(sign-off)하세요.

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   이렇게 하면 [Developer Certificate of Origin](https://developercertificate.org/)을 인증하는 `Signed-off-by` 줄이 추가돼요. 내가 변경 사항을 작성했거나 제출할 권리가 있다는 뜻이에요.
4. `casama-ai/casama`에 풀 리퀘스트를 열고 템플릿을 채우세요: 무엇을, 왜 바꿨는지, 어떻게 테스트했는지.
5. 첫 풀 리퀘스트에 "I have read the Casama CLA (CLA.md) and I agree to it."라고 댓글을 달아 한 번만 하면 되는 [기여자 라이선스 계약](https://github.com/casama-ai/casama/blob/main/CLA.md)에 서명하세요.

메인테이너가 보통 며칠 안에 검토해요. 작은 풀 리퀘스트일수록 빨리 검토돼요.

**변경 사항을 받아들이면 이렇게 돼요.** 공개 저장소는 Casama 비공개 저장소의 사본이며, 한 번에 동기화 커밋 하나씩 업데이트돼요. 메인테이너가 내 풀 리퀘스트를 공동 작성자로 나를 넣어 비공개 저장소에 복사하고, 그곳에서 전체 검사를 실행해요. 그러면 변경 사항이 다음 동기화 커밋에 반영되고, 우리는 그 커밋 링크와 함께 풀 리퀘스트를 닫아요. 그래서 풀 리퀘스트는 병합이 아니라 닫힘으로 표시되지만, 변경 사항과 기여 크레딧은 저장소에 그대로 남아요.

## 라이선스

앱, `computerd`, 안전 규칙(봇이 먼저 물어야 하는 경우, 웹사이트에서 절대 하면 안 되는 일, 워크스페이스에서 누가 무엇을 할 수 있는지, 방해 금지 시간, 시크릿을 숨기는 방식에 대한 규칙), 봇의 컴퓨터 이미지, 네트워크 보호 장치는 AGPL-3.0을 따라요. SDK, CLI, MCP 서버, 플러그인 키트, 예제, 이 문서는 Apache-2.0을 따르므로, Casama 위에서 만든 것에는 어떤 라이선스든 쓸 수 있어요. Casama Cloud는 오픈 소스가 아닌 Casama Engine에서 실행돼요. 기여한 내용은 수정한 폴더의 라이선스로 공개되며, 모든 기여에는 한 번만 하면 되는 [기여자 라이선스 계약](https://github.com/casama-ai/casama/blob/main/CLA.md)이 필요해요. 자세한 내용은 [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)에 있고, 포크에서 Casama 이름을 쓰는 방법은 [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md)에서 다뤄요.
