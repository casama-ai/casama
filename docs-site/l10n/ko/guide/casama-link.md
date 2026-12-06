# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link는 내가 직접 운영하는 Casama 서버를 Casama Cloud 워크스페이스에 연결해요. 예전 이름은 Casama Connect였고, 유료 부분은 Cloud Connect였어요.

두 부분으로 되어 있어요. 하나만 쓰거나 둘 다 쓸 수 있어요.

| 구성 요소 | 내 서버에 주는 것 | 비용 | 시작하는 곳 |
| --- | --- | --- | --- |
| **원격 접속** | 도메인이나 열린 포트 없이 휴대폰에서 접속할 수 있는 `https://….casama.link` 주소, 코드 스캔 로그인, App Store와 Google Play 앱의 알림 | 모든 플랜에서 무료예요. 컴퓨터에서 떨어진 곳에서 보는 실시간 영상은 Plus 이상에서 제공돼요. | [휴대폰에서 내 서버 쓰기](/self-hosting/remote-access) |
| **클라우드 컴퓨터와 크레딧** | Casama Cloud에서 실행되는 봇 컴퓨터, 그리고 Casama Cloud 크레딧으로 결제하는 모델 호출 | 클라우드 워크스페이스에 청구돼요 | [클라우드 컴퓨터와 크레딧](/self-hosting/casama-link-cloud) |

Casama Link를 쓰려면 Casama Cloud 계정이 필요해요. [가입하기](/guide/getting-an-invite)를 참고하세요.

어느 쪽이든 봇, 채팅, 기억, 파일은 내 서버에 남아요. Casama Cloud는 연결된 서버의 기록(이름, 주소, 마지막 확인 시각)을 보관하고, 쓰는 부분에 필요한 것을 전달해요: 원격 접속에는 알림, 유료 부분에는 컴퓨터 명령과 모델 호출이에요.

<ReelEmbed id="i2" />

## 나에게는 어떤 것이 필요한가요?

- **내 서버가 Mac이나 PC에서 실행되고, 휴대폰에서 쓰고 싶어요.** 원격 접속이에요. `casama selfhost remote on`을 실행하거나, 데스크톱 앱의 **설정 → Casama Link**에서 **휴대폰에서 사용**을 선택하세요.
- **내 서버에 도메인이 있지만, 스토어 앱으로 알림이 가지 않아요.** 원격 접속의 알림 부분만 쓰세요: `casama selfhost remote link`. [주소 없이 연결하기](/self-hosting/remote-access#link-without-an-address)를 참고하세요.
- **봇 컴퓨터를 호스팅하거나 모델 키를 관리하고 싶지 않아요.** 클라우드 컴퓨터와 크레딧이에요.
- **내 서버 기기에서 봇 컴퓨터를 실행할 수 없어요.** 클라우드 컴퓨터가 봇이 실행될 곳을 제공해요. [클라우드 컴퓨터와 크레딧](/self-hosting/casama-link-cloud)을 참고하세요.

## 키

연결된 모든 서버는 `CASAMA_CLOUD_KEY`에 키(`kcc_…`) 하나를 가지고 있어요. 키로 할 수 있는 일은 키를 만든 방법에 따라 달라요:

| 만든 방법 | 할 수 있는 일 | 크레딧 사용 |
| --- | --- | --- |
| 연결하기(`casama selfhost remote on`이나 `remote link`, 또는 데스크톱 앱) | 주소 보유, 알림 보내기 | 아니요 |
| Casama Cloud 결제 화면의 **새 Casama Link 키** | 클라우드 컴퓨터, 모델 크레딧 | 예 |
| API(`scopes`를 포함한 `POST /v1/orgs/{id}/link/keys`) | 네 가지를 원하는 대로 조합 | 컴퓨터나 모델이 포함된 경우 |

워크스페이스 소유자와 관리자는 Casama Cloud의 **설정 → 결제**에 있는 **서버별 요금, Casama Link 서버 및 키**에서 연결된 서버와 키를 볼 수 있어요. 키를 취소하면 그 서버는 즉시 키를 쓸 수 없게 되고, 주소가 있었다면 주소도 삭제돼요.

## 관련 문서

- [휴대폰에서 내 서버 쓰기](/self-hosting/remote-access)
- [클라우드 컴퓨터와 크레딧](/self-hosting/casama-link-cloud)
- [자체 호스팅](/self-hosting/)
- [사용량, 예산 및 플랜](/guide/usage)
- [개인정보 및 보안](/guide/privacy)
