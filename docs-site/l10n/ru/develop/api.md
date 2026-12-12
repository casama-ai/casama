# HTTP API

Всё, что делают приложения Casama, проходит через один HTTP API, и вы тоже можете его вызывать: из shell-скрипта, бэкенд-сервиса или собственного приложения. На этой странице описано то, что общего у всех запросов (аутентификация, ошибки, лимиты запросов, идемпотентность), и как следить за работой бота в реальном времени. Все конечные точки и схемы смотрите в [справочнике API](/api/).

Маршруты описаны один раз, как схемы Zod в `packages/contracts`, и документ OpenAPI генерируется из них. Поэтому справочник, клиент на Dart и сервер не могут разойтись.

## Базовый URL и версии

Используйте адрес API вашего сервера, например `https://casama.example.com`. Все маршруты находятся под `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Путь | Что это |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | Документ OpenAPI 3.1 для этого сервера |
| `/docs` | Интерактивный справочник, построенный по этому документу |
| `/healthz` | `{"status":"ok"}`, пока процесс работает |
| `/readyz` | 200, когда база данных и другие зависимости отвечают, и 503, когда не отвечают |

Префикс `/v1` меняется только при несовместимых изменениях. Внутри `/v1` новые поля, конечные точки и типы событий могут появиться в любой момент, поэтому игнорируйте незнакомые поля. Версия сервера указана в `api_version` из `GET /v1/config` и в `info.version` документа `/openapi.json`.

## Публичная конфигурация

`GET /v1/config` не требует входа. Он сообщает клиенту всё, что ему нужно, кроме адреса API:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| Поле | Значение |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Куда и как входить (см. ниже) |
| `billing_enabled` | Действуют ли на этом сервере тарифы и окна оплаты |
| `default_models` | Идентификатор модели по умолчанию для каждого провайдера моделей |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` или `max` |
| `signup_proofs` | Подтверждения, которые должен предъявить новый аккаунт, если они нужны: `app_check`, `pow` |
| `chatgpt_sign_in` | Могут ли люди подключить здесь тариф ChatGPT |
| `wallpapers_enabled` | Доступен ли поиск фотографий для обоев |
| `trace_url_template` | Где открывается трассировка запуска; в адрес подставляется `{trace_id}`. Либо `null` |
| `server_voice` | Голосовые функции, которые покрывают собственные ключи сервера: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Идентификаторы клиентов Google, которые принимает Auth, для собственного окна входа Google в приложениях |
| `sign_in_codes` | Создаёт ли этот сервер коды для входа по сканированию (см. ниже) |
| `signups_open` | `false`, когда здесь нельзя создавать новые аккаунты, поэтому клиенту стоит предлагать только вход |
| `signups_by_invitation` | Создаются ли новые аккаунты только для адресов, которые пригласил кто-то на этом сервере. Также `true`, пока включён вход по приглашениям в Casama Cloud |
| `signup_gate` | Только пока включён вход по приглашениям в Casama Cloud: `{ "mode": "invite_only", "waitlist_url": "…" }`. В остальных случаях отсутствует |

Поля после `default_reasoning_effort` необязательны и на некоторых серверах могут отсутствовать.

## Аутентификация

API принимает **токен доступа Supabase** (JWT) как bearer-токен:

```http
Authorization: Bearer eyJhbGciOi...
```

Его выдаёт сервер Supabase Auth, указанный в `/v1/config`, при входе. У Casama нет собственной конечной точки для входа; она проверяет подпись токена и требует `aud=authenticated` и `role=authenticated`.

### Вход по электронной почте и паролю

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

В ответе есть `access_token`, `refresh_token` и `expires_in` (в секундах). Токен доступа отправляйте в Casama. До его истечения обменяйте токен обновления на новую пару:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Это стандартные конечные точки Supabase Auth, поэтому подойдёт и любая клиентская библиотека Supabase. [Dart SDK](/develop/sdk) и [CLI](/develop/cli) сами выполняют вход и обновление, в том числе по кодам из писем и при двухэтапном входе.

::: tip Двухэтапный вход
Рабочее пространство может требовать двухэтапный вход от своих владельцев и администраторов. Токен, полученный при входе только по паролю, по-прежнему подходит для всего остального, но действия администратора в этом рабочем пространстве получают ответ 403 с кодом `mfa_required`, пока вы не подтвердите второй фактор (сессия `aal2`).
:::

### А как же API-ключи рабочего пространства?

API-ключи рабочего пространства (`ksk_...`, их создают администраторы в настройках пространства) на `/v1` не работают. Они предназначены для [размещённой конечной точки MCP](/guide/mcp) и для вызовов [agent-to-agent](/develop/a2a). Для скриптов, которые вызывают REST API, входите как человек (хорошо подходит отдельный аккаунт) и обновляйте токен, как показано выше.

### Конечные точки без токена

Для нескольких конечных точек bearer-токен не нужен:

- `GET /v1/config`, `GET /v1/app-config` ([удалённые настройки приложения](/self-hosting/operations#remote-app-settings) владельца) и `GET /v1/signup/challenge`
- `GET /v1/join/preview` и `GET /v1/referral/preview`: они показывают, что откроет приглашение, ещё до регистрации
- [маршруты списка ожидания](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`: обменивает отсканированный код входа на одноразовый токен входа
- `/healthz` и `/readyz`
- входящие [вебхуки](/develop/webhooks) под `/hooks/`, которые вместо токена проверяют подпись

Две конечные точки WebSocket используют собственные токены вместо bearer-токена: живой экран компьютера (`GET /v1/computers/{id}/stream`, токен берётся из `POST /v1/computers/{id}/stream-session`) и подключение компьютера из приложения для компьютера (`GET /v1/local-computer/connect`).

### Вход на другом устройстве по коду

Если в `/v1/config` значение `sign_in_codes` равно `true`, клиент, в котором уже выполнен вход, может создать одноразовый код через `POST /v1/auth/pairing-codes` и показать его как QR-код. Другое устройство отправляет отсканированный код в `POST /v1/auth/pairing-codes/redeem` и получает в ответ одноразовый токен входа. Так приложения входят на телефоне на сервер, к которому подключаются через [Casama Link](/guide/casama-link).

## Список ожидания (Casama Cloud)

Casama Cloud может принимать новые аккаунты только по приглашениям. Маршруты ниже есть только там. Сервер без списка ожидания, например развёрнутый на своём сервере, отвечает на каждый из них 404 `waitlist_off`. Пока вход по приглашениям включён, `GET /v1/config` содержит `signup_gate` и `signups_by_invitation: true`.

Без входа. Для первых двух нужно решить головоломку при регистрации (см. `GET /v1/signup/challenge`):

| Маршрут | Что делает | Ошибки |
| --- | --- | --- |
| `POST /v1/waitlist` | Добавляет адрес эл. почты в список ожидания. Письмо не отправляет. Для любого адреса отвечает одинаково | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Закрепляет код приглашения за адресом эл. почты, после чего этот адрес может зарегистрироваться любым способом входа. Принимает `email` или вместо него ID-токен Apple или Google (см. ниже) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503, если не удаётся получить ключи Apple или Google |
| `GET /v1/invites/preview?code=` | Сообщает, что это за код приглашения и остались ли в нём приглашения | 404, 429 |
| `POST /v1/waitlist/leave` | Убирает адрес из списка ожидания по токену из письма «You're in» | 400, 404, 429 |

Кодом может быть личный 6-значный код участника, код кампании, одноразовый код из письма «You're in» (`XXXX-XXXX`, подходит ещё для одного адреса) или ссылка-приглашение. В ответе `kind` принимает значения `personal`, `campaign` или `one_time`.

**С ID-токеном.** Для входа через Apple и собственного окна входа Google отправьте ID-токен вместо `email`, и адрес внутри него будет допущен. Так приглашение получает адрес Apple «Скрыть e-mail». Затем входите с тем же токеном.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

Сервер проверяет подпись токена по опубликованным ключам Apple или Google, его издателя, срок действия и аудиторию (один из идентификаторов клиентов, которые принимает Auth: `APPLE_SIGNIN_APP_ID` и `APPLE_SIGNIN_SERVICES_ID` для Apple, `GOOGLE_AUTH_CLIENT_ID` для Google). Если в токене есть утверждение `nonce`, передайте исходный nonce как `token_nonce`: в утверждении должен быть его SHA-256 в шестнадцатеричном виде, как это проверяет Auth. Адрес Google должен быть подтверждён.

**При регистрации.** Регистрация может нести код в пользовательских метаданных, а хук регистрации сразу закрепляет его за адресом регистрации тем же способом. В supabase-js или supabase_flutter это `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Если код уже использован, адрес попадает в список ожидания, а регистрация отклоняется с обычным сообщением. Для регистрации по эл. почте по-прежнему нужен `signup_proof`, и он проверяется до использования кода.

Только для владельцев сервера:

| Маршрут | Что делает | Ошибки |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Числа, состояние входа по приглашениям, последний день ежедневной партии (`stats.last_batch`) и страница записей | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Допускает выбранные записи или следующие N. Их допускают по мере отправки писем «You're in», но не больше дневного числа | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Допускает адреса вручную | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Удаляет запись. Удалённый адрес больше не может зарегистрироваться | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Читает настройки входа по приглашениям | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Включает или выключает вход по приглашениям и задаёт время открытия и числа. Пропущенные поля сохраняют значение. Вступает в силу в течение 15 секунд | 400, 401, 403, 404 |

**Ежедневная партия.** Если `daily_admit` больше 0, раз в сутки начиная с `batch_hour_utc` (UTC, по умолчанию 15) worker выбирает из списка ожидания до `daily_admit` человек, но не больше, чем позволяет дневное число писем «You're in» (`daily_emails_max`). Он пропускает день и отправляет владельцам сервера уведомление, если предыдущий день был загруженным: на пике компьютеры заняли 7/9 отведённой для них памяти (`COMPUTER_HOST_MEMORY_GB`) или расходы на модели по ключу Casama превысили 60 % от `OPENROUTER_DAILY_CAP_USD` (по умолчанию 50). Владельцы по-прежнему могут допускать людей вручную. | `GET /v1/admin/invite-campaigns` | Показывает коды приглашений кампаний | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Создаёт код кампании с общим числом приглашений | 400 `bad_code`, 401, 403, 404, 409, если такой код уже есть | | `PATCH /v1/admin/invite-campaigns/{code}` | Меняет общее число, даты или название кода либо выключает его | 400, 401, 403, 404 |

## Ошибки

Ошибки оформляются как сведения о проблеме по [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), с типом содержимого `application/problem+json` и устойчивым `code`, по которому можно ориентироваться:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| Поле | Значение |
| --- | --- |
| `code` | Устойчивый, для машинного чтения. Ориентируйтесь на него, а не на `title` или `detail`. |
| `status` | HTTP-статус, повторённый здесь |
| `title` | Стандартное название статуса |
| `detail` | Фраза для людей. Может измениться. |
| `instance` | Путь запроса |
| `errors` | Для `validation_failed`: по одной записи на каждое неверное поле, с его `path` через точки |

Частые коды:

| Статус | Код | Когда |
| --- | --- | --- |
| 400 | `validation_failed` | Тело, запрос или путь не соответствуют схеме |
| 401 | `unauthorized` | На маршруте, которому нужен bearer-токен, его нет |
| 401 | `invalid_token` | Токен повреждён, просрочен или не является токеном пользователя |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Достигнут лимит тарифа (только при включённой оплате) |
| 402 | `out_of_credits` | В рабочем пространстве закончились кредиты, поэтому компьютер не запустится (только при включённой оплате) |
| 403 | `forbidden` | Вы вошли, но это действие вам недоступно |
| 403 | `mfa_required` | Для этого рабочее пространство требует двухэтапный вход |
| 403 | `email_unverified` | Подтвердите адрес электронной почты, прежде чем запускать компьютер |
| 403 | `workspace_suspended` | Владелец сервера приостановил это рабочее пространство |
| 403 | `computer_forbidden` | Файлы личного компьютера доступны только его владельцу и ботам, которым тот разрешил |
| 404 | `not_found` | Такого маршрута нет |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | Этого нет, либо вы его не видите |
| 409 | `run_finished` | Вы пытались отменить запуск, который уже завершился |
| 409 | `device_offline` | Приложение личного компьютера для компьютера не подключено |
| 409 | `chat_private` | Чатом с личными данными с устройства нельзя поделиться публично |
| 422 | `idempotency_key_reused` | `Idempotency-Key` уже использовался для другого запроса |
| 429 | `rate_limited` | Слишком много запросов; см. `Retry-After` |
| 429 | `too_many_links` | Рабочее пространство исчерпало дневное число публичных ссылок на библиотеку |
| 500 | `internal_error` | Ошибка сервера. Повторите позже; сервер её записал в журнал. |
| 503 | `computer_unavailable` | Не удалось связаться с компьютером бота (он останавливается, просыпается или перезапускается). Повторите чуть позже. |
| 503 | `capacity_full` | У сервера сейчас нет места, чтобы запустить ещё один компьютер. Повторите через несколько минут. |

В каждом ответе есть заголовок `x-request-id`. Передайте собственный `x-request-id`, чтобы связать запрос со своими журналами, и укажите его, когда сообщаете о проблеме.

## Лимиты запросов

Запросы к `/v1/*` и `/hooks/*` ограничены по минутам: на каждого вошедшего пользователя (а без токена — на каждый IP-адрес клиента). По умолчанию лимит — 120 запросов в минуту; те, кто развернул Casama у себя, меняют его через `RATE_LIMIT_PER_MINUTE`.

При превышении лимита API отвечает 429 с кодом `rate_limited` и заголовком `Retry-After` в секундах. Подождите столько и повторите запрос.

Окно — это фиксированная минута, которая хранится в памяти процесса API, поэтому сервер с несколькими процессами API считает каждый отдельно. Пути [Casama Link](/guide/casama-link) под `/link/`, которые вызывают серверы, развёрнутые на своём сервере, получают лимит в десять раз выше.

## Ключи идемпотентности

Сетевые ошибки случаются. Чтобы повторить `POST`, `PUT`, `PATCH` или `DELETE` и не выполнить действие дважды, отправьте заголовок `Idempotency-Key` со значением, которое вы создаёте один раз на действие (подойдёт UUID):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- Первый ответ, не являющийся ошибкой сервера (статус ниже 500), сохраняется, а повтор с тем же ключом получает тот же статус и тело, с заголовком `idempotent-replayed: true`.
- Ключи принадлежат вошедшему пользователю и хранятся 24 часа.
- Если использовать ключ для другого метода или пути, ответ будет 422 `idempotency_key_reused`.
- Длина ключа — до 255 символов; более длинный даёт ответ 400 `validation_failed`. Запросы без токена и запросы `GET` заголовок игнорируют.

## Списки и постраничная выдача

Большинство конечных точек со списками возвращают в одном ответе всё, что вам видно, завёрнутое в объект:

```json
{ "items": [ { "id": "..." } ] }
```

Некоторые списки разбиты на страницы, каждый по-своему:

| Список | Как листать |
| --- | --- |
| События запуска (`GET /v1/runs/{id}/events`) | По порядковому номеру: `after_seq` и `limit` (см. [ниже](#read-events-after-the-fact)) |
| Библиотека (`GET /v1/creations`) | По курсору: передавайте `next_cursor` из ответа обратно как `cursor`, пока он не станет `null` |
| Сообщения чата (`GET /v1/conversations/{id}/thread`) | Без `limit` — вся ветка. С `limit` (до 500) — самые новые сообщения; добавьте `before=<message id>`, чтобы получить страницу перед ними |

Параметры каждой конечной точки перечислены в [справочнике API](/api/).

## Запуски и события в реальном времени

Когда вы отправляете сообщение, бот начинает **запуск**: единицу работы от чтения вашего сообщения до итогового ответа. Каждый шаг запуска — это **событие**, они хранятся по порядку. Их можно прочитать позже или получать потоком, пока запуск работает.

### Конверт события

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| Поле | Значение |
| --- | --- |
| `v` | Версия протокола, сейчас `1` |
| `run_id`, `bot_id` | Какой запуск, какой бот |
| `seq` | 1, 2, 3, ... внутри запуска, без пропусков |
| `ts` | Когда это произошло |
| `type` | Тип события |
| `payload` | Зависит от `type` |

Игнорируйте неизвестные типы событий: новые добавляются без смены версии.

### Типы событий

Те, что важны большинству клиентов:

| Тип | Payload | Значение |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | Запуск начался |
| `message.delta` | `message_id`, `text` | Фрагмент ответа бота; добавляйте `text` к уже полученному |
| `message.completed` | `message_id`, `content` | Ответ готов; `content` — полный список частей |
| `tool.started` | `call_id`, `tool`, `args_redacted` | Бот начал пользоваться инструментом |
| `tool.output` | `call_id`, `chunk` | Вывод работающего инструмента, например команды оболочки |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | Инструмент закончил работу |
| `tool.failed` | `call_id`, `error_code`, `message` | Инструмент дал сбой; запуск обычно продолжается |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | Бот ждёт, пока кто-нибудь одобрит шаг |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` или `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Накопленные итоги по запуску |
| `notice` | `code`, `message` | То, о чём человеку стоит знать про запуск |
| `run.completed` | `final_message_id` | Завершён. Последнее событие. |
| `run.failed` | `error_code`, `message` | Не удался. Последнее событие. |
| `run.cancelled` | `cancelled_by` | Отменён. Последнее событие. |

Другие, которые вам могут встретиться: `secret.requested` и `secret.resolved` (бот запросил секрет), `takeover.requested` и `takeover.resolved` (бот попросил человека взять управление его компьютером), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` и `subrun.completed` (работа передана помощнику), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (серверу на компьютере человека нужно, чтобы тот вошёл), `mcp.question` и `mcp.question_resolved` (подключённый MCP-сервер задал человеку вопрос; ответить можно через `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (интерактивная карточка в чате) и `screen.pointer` (в какое место экрана своего компьютера бот сейчас нажмёт или что-то введёт: `x` и `y` в картинке размером `width` на `height`, отправляется прямо перед шагом, чтобы нарисовать курсор поверх экрана). Все payload в виде схем (`RunEvent`) есть в [справочнике API](/api/).

### Чтение событий постфактум

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (по умолчанию 0) возвращает события с большим `seq`. `limit` — от 1 до 1000 (по умолчанию 500). Чтобы листать дальше, вызовите снова, передав в `after_seq` последний полученный `seq`. `run_status` — это текущий статус запуска: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` или `cancelled`.

### Потоковое получение событий (SSE)

Отправьте `Accept: text/event-stream` на ту же конечную точку, чтобы получить поток [server-sent events](https://html.spec.whatwg.org/multipage/server-sent-events.html):

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- Сначала поток отправляет все сохранённые события после `after_seq`, а затем живые по мере появления.
- У каждого `run_event` в качестве SSE `id` указан `seq` события.
- Пока ничего не происходит, каждые 15 секунд приходит событие `ping`. Игнорируйте его.
- Сервер закрывает поток после `run.completed`, `run.failed` или `run.cancelled`. Если запуск уже закончился, вы получите сохранённые события, а затем поток закроется.

**Переподключение.** Если соединение оборвалось, подключитесь снова с заголовком `Last-Event-ID`, равным последнему обработанному `seq` (или с `?after_seq=`). Вы получите ровно те события, которые пропустили. События сохраняются до отправки, поэтому ничего не теряется и не приходит дважды, если вы отслеживаете `seq`. `watchRun` в Dart SDK делает это за вас, с нарастающей паузой между попытками.

::: details Приложения: Supabase Realtime
Приложение Casama получает живые события через Supabase Realtime (закрытая тема `run:<run id>`) и восполняет пропуски через `GET /v1/runs/{id}/events?after_seq=`. Для скриптов и серверов проще SSE.
:::

### Одобрения

Когда запуск ждёт события `approval.requested`, человек с доступом одобряет или отклоняет его:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` — `approved` или `denied`; добавьте `"always_allow": true`, чтобы больше не спрашивать об этом инструменте для этого бота. Отказ срывает только этот шаг, а бот продолжает работу. Одобрения для бота-администратора (инструменты с именами `admin.*`) принимаются из обычной сессии владельца сервера и не могут быть разрешены «всегда» ([бот-администратор](/guide/workspaces#the-admin-bot)); `GET` и `PUT /v1/admin/admin-bot` читают и задают, какой это бот. `GET /v1/approvals?org_id=...&status=pending` показывает, что ждёт ответа. О том, как риск определяет, что требует вопроса, см. [Самостоятельность и одобрения](/guide/autonomy).

### Отмена запуска

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API отвечает 202 с запуском, а worker останавливает его (и все запуски помощников, которые он начал) примерно за две секунды. После этого запуск заканчивается событием `run.cancelled`. Отмена уже завершённого запуска даёт ответ 409 `run_finished`.

## Библиотека

Всё, что делают боты и что можно открыть снова (страницы, картинки, видео, звуки, документы и сохранённые файлы), — это **творение**, оно отображается в библиотеке. Список творений рабочего пространства, сначала новые:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Фильтруйте по `kind` (`page`, `image`, `video`, `audio`, `document` или `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` или по поисковому запросу в `q`. `sort=opened` показывает то, что вы открывали недавно. `limit` — от 1 до 100 (по умолчанию 40).

Одно творение читается через `GET /v1/creations/{id}`. Его содержимое отдаёт `GET /v1/creations/{id}/content` (картинки, видео и звук; один диапазон байтов поддерживается), картинку для карточки — `/cover`, если `has_cover` равно true, а PDF документа — `/preview`, если `has_preview` равно true.

Изменить, кто его видит, можно через `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` — `private`, `workspace` (все участники) или `public` (любой, у кого есть ссылка). Публичная ссылка есть в `public_url` только в этом одном ответе; если снова сделать творение публичным, появится новая ссылка, а старая перестанет работать. Тот же `PATCH` переименовывает его (`title`), закрепляет (`pinned`) или относит к проекту (`project_id`). `DELETE` скрывает его сразу, а `POST /v1/creations/{id}/restore` возвращает в течение 30 дней.

Публичная ссылка открывает просмотр только для чтения на адресе страниц сервера, без скриптов. Картинки, видео, звук и PDF показываются на странице; любой другой файл скачивается.

## Экспорт чата и ссылка на него

Скачайте чат как Markdown (по умолчанию) или JSON. В нём только то, что вы видите:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Создайте публичную ссылку на чат только для чтения:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Поделиться чатом может только тот, кто его начал, или тот, кто управляет его ботом. Если поделиться снова, будет новая ссылка; `{"public": false}` отключает ссылку и возвращает `{"url": null}`. Чат с личными данными с устройства отвечает 409 `chat_private`.

## Реакции

Отреагируйте на сообщение одним эмодзи, как это делает приложение. Одна реакция на человека на сообщение: другой эмодзи заменяет вашу.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` на тот же путь забирает вашу реакцию. `GET …/messages/$MESSAGE/reactions` показывает все реакции с именем и картинкой человека или бота. Каждое сообщение в `GET /v1/conversations/{id}/thread` содержит свои `reactions`, сгруппированные по эмодзи, самые частые первыми; в `users` — первые 20 человек.

Реакция никогда не запускает бота; он увидит её, когда в следующий раз будет работать в чате. Ошибки: 400 `invalid_emoji`, если в тексте не ровно один эмодзи, 400 `not_reactable` для шагов инструментов и других сообщений, которые люди не читают, 404 `message_not_found` и 429 `rate_limited`, если больше 60 изменений в минуту. Приложения, следящие за чатом, получают рассылку `message_reaction` в его теме Realtime.

## Как ориентироваться

[Справочник API](/api/) группирует конечные точки по тегам. Основные группы:

| Раздел | Пути |
| --- | --- |
| Рабочие пространства, участники, приглашения, настройки | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Боты и их память | `/v1/bots`, `/v1/bots/{id}/...` |
| Чаты и запуски | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Сценарии, тикеты, отслеживания | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Компьютеры | `/v1/computers`, `/v1/local-devices` |
| Библиотека и страницы | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Подключения и ключи моделей | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Навыки и плагины | `/v1/skills`, `/v1/plugins` |
| Использование и оплата | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Владелец сервера | `/v1/admin/...` |

## Пример: чат с ботом из командной строки

Здесь всё собрано вместе с помощью `curl` и `jq`. Вам понадобятся аккаунт на сервере и бот, которым вы можете пользоваться.

**1. Войдите.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. Найдите своё рабочее пространство и бота.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Начните разговор.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Отправьте сообщение.** API отвечает 202 и возвращает запуск, который начал.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

В ответе также есть `message_id` и `conversation_id`. Если бот уже работал в этом разговоре, `joined` равно `true`, а `run_id` — это тот запуск: он прочитает ваше сообщение перед следующим шагом.

**5. Следите за запуском потоком** и выводите ответ по мере поступления:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. Проверьте результат.** `GET /v1/runs/{id}` возвращает статус запуска, токены, стоимость и ошибку, если она была; `GET /v1/conversations/{id}/thread` возвращает сообщения разговора, сначала старые.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Ограничения

| Что | Ограничение |
| --- | --- |
| Запросы | По умолчанию 120 в минуту на пользователя или IP-адрес (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 символов; хранится 24 часа |
| `text` сообщения | 100 000 символов |
| Вложений в одном сообщении | 10 |
| Событий запуска на странице | 1 000 (по умолчанию 500) |
| Элементов библиотеки на странице | 100 (по умолчанию 40) |
| Сообщений чата на странице | 500 |
| Новые публичные ссылки на библиотеку | 20 в день на рабочее пространство |
| Боты в групповом чате | 10 |

## Читайте также

- [Справочник API](/api/): все конечные точки и схемы
- [Dart SDK](/develop/sdk): типизированный клиент со входом и `watchRun`
- [CLI](/develop/cli): тот же API из вашего терминала
- [Вебхуки](/develop/webhooks): запуск сценариев из других сервисов
- [Agent-to-agent (A2A)](/develop/a2a): вызов ботов с API-ключами рабочего пространства
- [Размещённый MCP](/guide/mcp): пользуйтесь ботами из ИИ-приложений
