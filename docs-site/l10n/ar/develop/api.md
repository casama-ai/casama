# HTTP API

كل ما تفعله تطبيقات Casama يمر عبر HTTP API واحد، ويمكنك استدعاؤه أنت أيضًا: من سكربت shell أو خدمة خلفية أو تطبيقك الخاص. تشرح هذه الصفحة ما تشترك فيه كل الطلبات (المصادقة، والأخطاء، وحدود المعدل، وعدم التكرار) وكيف تتابع عمل البوت مباشرة. لكل نقطة نهاية ومخطط، راجع [مرجع API](/api/).

تُعرَّف المسارات مرة واحدة، كمخططات Zod في `packages/contracts`، ويُولَّد مستند OpenAPI منها. لذلك لا يمكن أن يختلف المرجع وعميل Dart والخادم عن بعضها.

## عنوان URL الأساسي والإصدارات

استخدم عنوان API لخادمك، مثل `https://casama.example.com`. كل المسارات موجودة ضمن `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| المسار | ما هو |
| --- | --- |
| `/v1/...` | الـ API |
| `/openapi.json` | مستند OpenAPI 3.1 لهذا الخادم |
| `/docs` | مرجع تفاعلي مولَّد من ذلك المستند |
| `/healthz` | `{"status":"ok"}` ما دامت العملية تعمل |
| `/readyz` | 200 عندما تستجيب قاعدة البيانات والاعتماديات الأخرى، و503 عندما لا تستجيب |

لا تتغير البادئة `/v1` إلا مع التغييرات التي تكسر التوافق. وضمن `/v1` قد تظهر حقول ونقاط نهاية وأنواع أحداث جديدة في أي وقت، لذا تجاهل الحقول التي لا تعرفها. إصدار الخادم موجود في `api_version` من `GET /v1/config` وفي `info.version` من `/openapi.json`.

## الإعدادات العامة

لا يحتاج `GET /v1/config` إلى تسجيل دخول. ويخبر العميل بكل ما يحتاج إليه إلى جانب عنوان الـ API:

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

| الحقل | المعنى |
| --- | --- |
| `supabase_url`، `supabase_anon_key` | أين وكيف يتم تسجيل الدخول (انظر أدناه) |
| `billing_enabled` | هل تنطبق الخطط وشاشات الدفع على هذا الخادم |
| `default_models` | معرف النموذج الافتراضي لكل مزود نماذج |
| `default_reasoning_effort` | `none` أو `low` أو `medium` أو `high` أو `xhigh` أو `max` |
| `signup_proofs` | الإثباتات التي يجب أن يحملها الحساب الجديد، إن وُجدت: `app_check`، `pow` |
| `chatgpt_sign_in` | هل يمكن للأشخاص ربط خطة ChatGPT هنا |
| `wallpapers_enabled` | هل البحث عن صور الخلفيات متاح |
| `trace_url_template` | المكان الذي يُفتح فيه تتبع عملية التشغيل، ويحتوي على `{trace_id}`، أو `null` |
| `server_voice` | ميزات الصوت التي تغطيها مفاتيح الخادم نفسه: `live`، `read_aloud`، `dictation` |
| `google_client_ids` | معرفات عملاء Google التي يقبلها Auth، لنافذة تسجيل الدخول الخاصة بـ Google في التطبيقات |
| `sign_in_codes` | هل يُنشئ هذا الخادم رموز تسجيل الدخول بالمسح (انظر أدناه) |
| `signups_open` | تكون `false` عندما لا يمكن إنشاء حسابات جديدة هنا، فيعرض العميل تسجيل الدخول فقط |
| `signups_by_invitation` | هل الحسابات الجديدة متاحة فقط لعناوين البريد التي دعاها شخص على هذا الخادم. وتكون أيضًا `true` ما دامت بوابة التسجيل في Casama Cloud مفعّلة |
| `signup_gate` | فقط ما دامت بوابة Casama Cloud مفعّلة: `{ "mode": "invite_only", "waitlist_url": "…" }`. وتغيب في غير ذلك |

الحقول التي تلي `default_reasoning_effort` اختيارية وقد تغيب على بعض الخوادم.

## المصادقة

يقبل الـ API **رمز وصول Supabase** (JWT) كرمز مميز من نوع bearer:

```http
Authorization: Bearer eyJhbGciOi...
```

تحصل عليه بتسجيل الدخول إلى خادم Supabase Auth المذكور في `/v1/config`. لا يشغّل Casama نقطة تسجيل دخول خاصة به؛ بل يتحقق من توقيع الرمز ويشترط `aud=authenticated` و`role=authenticated`.

### تسجيل الدخول بالبريد الإلكتروني وكلمة المرور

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

تحتوي الاستجابة على `access_token` و`refresh_token` و`expires_in` (بالثواني). أرسل رمز الوصول إلى Casama. وقبل انتهاء صلاحيته، استبدل رمز التحديث بزوج جديد:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

هذه نقاط نهاية قياسية في Supabase Auth، لذا تعمل معها أي مكتبة عميل لـ Supabase أيضًا. تتولى [Dart SDK](/develop/sdk) و[CLI](/develop/cli) تسجيل الدخول والتحديث نيابةً عنك، بما في ذلك رموز الروابط السحرية وتسجيل الدخول بخطوتين.

::: tip تسجيل الدخول بخطوتين
يمكن لمساحة العمل أن تشترط تسجيل الدخول بخطوتين لمالكيها ومشرفيها. يظل الرمز الناتج عن تسجيل دخول بكلمة مرور فقط صالحًا لكل شيء آخر، لكن إجراءات الإدارة في مساحة العمل تلك تُرجع 403 بالرمز `mfa_required` إلى أن تتحقق من عامل ثانٍ (جلسة `aal2`).
:::

### ماذا عن مفاتيح API لمساحة العمل؟

مفاتيح API لمساحة العمل (`ksk_...`، التي ينشئها المشرفون في إعدادات مساحة العمل) لا تعمل على `/v1`. فهي مخصصة لـ [نقطة MCP المستضافة](/guide/mcp) ولاستدعاءات [من وكيل إلى وكيل](/develop/a2a). أما السكربتات التي تستدعي REST API، فسجّل فيها الدخول كشخص (يناسب ذلك حساب مخصص) وحدّث الرمز كما هو موضح أعلاه.

### نقاط نهاية بلا رمز

بعض نقاط النهاية لا تحتاج إلى رمز bearer:

- `GET /v1/config` و`GET /v1/app-config` ([إعدادات التطبيق عن بُعد](/self-hosting/operations#remote-app-settings) الخاصة بالمالك) و`GET /v1/signup/challenge`
- `GET /v1/join/preview` و`GET /v1/referral/preview`، اللتان تعرضان ما تفتحه الدعوة قبل الانضمام
- [مسارات قائمة الانتظار](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`، التي تستبدل رمز تسجيل دخول ممسوحًا برمز تسجيل دخول لمرة واحدة
- `/healthz` و`/readyz`
- [webhooks](/develop/webhooks) الواردة ضمن `/hooks/`، التي تتحقق من توقيع بدلًا من ذلك

نقطتا نهاية WebSocket تحملان رموزهما الخاصة بدلًا من رمز bearer: العرض المباشر لكمبيوتر (`GET /v1/computers/{id}/stream`، بالرمز الناتج عن `POST /v1/computers/{id}/stream-session`) واتصال الكمبيوتر في تطبيق سطح المكتب (`GET /v1/local-computer/connect`).

### تسجيل الدخول على جهاز آخر برمز

عندما تكون `sign_in_codes` بالقيمة `true` في `/v1/config`، يمكن لعميل مسجّل الدخول إنشاء رمز لمرة واحدة عبر `POST /v1/auth/pairing-codes` وعرضه كرمز QR. يرسل الجهاز الآخر الرمز الممسوح إلى `POST /v1/auth/pairing-codes/redeem` ويحصل على رمز تسجيل دخول لمرة واحدة. تستخدم التطبيقات ذلك لتسجيل دخول هاتف إلى خادم يُوصَل إليه عبر [Casama Link](/guide/casama-link).

## قائمة الانتظار (Casama Cloud)

يمكن أن يقبل Casama Cloud الحسابات الجديدة بالدعوة فقط. المسارات أدناه موجودة هناك فقط. والخادم الذي لا يملك قائمة انتظار، مثل الخادم المستضاف ذاتيًا، يُرجع لكل منها 404 `waitlist_off`. وما دامت البوابة مفعّلة، يحمل `GET /v1/config` الحقلين `signup_gate` و`signups_by_invitation: true`.

دون تسجيل دخول. أول مسارين يحتاجان إلى لغز تسجيل محلول (انظر `GET /v1/signup/challenge`):

| المسار | ما يفعله | الأخطاء |
| --- | --- | --- |
| `POST /v1/waitlist` | يضيف عنوان بريد إلى قائمة الانتظار. لا يرسل أي بريد. ويرد بالطريقة نفسها لكل عنوان | 400 `bad_email`، 400 `disposable_email`، 403 `proof_required`، 404 `waitlist_off`، 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | يستخدم رمز دعوة لعنوان بريد، ليتمكن بعدها من التسجيل بأي طريقة تسجيل دخول. يأخذ `email`، أو رمز ID من Apple أو Google بدلًا منه (أدناه) | 400 `bad_email`، 400 `disposable_email`، 400 `bad_id_token`، 400 `provider_off`، 403 `proof_required`، 404 `invite_not_found`، 404 `waitlist_off`، 429 `too_many_attempts`، و503 عندما يتعذر جلب مفاتيح Apple أو Google |
| `GET /v1/invites/preview?code=` | يوضح نوع رمز الدعوة وهل بقيت فيه دعوة | 404, 429 |
| `POST /v1/waitlist/leave` | يزيل عنوانًا من قائمة الانتظار، بالرمز الموجود في رسالة «You're in» الخاصة به | 400, 404, 429 |

الرمز هو رمز العضو المكون من 6 أحرف، أو رمز حملة، أو الرمز لمرة واحدة من رسالة «You're in» (`XXXX-XXXX`، صالح لعنوان إضافي واحد)، أو رابط دعوة. وقيمة `kind` في الرد هي `personal` أو `campaign` أو `one_time`.

**باستخدام رمز ID.** في «تسجيل الدخول باستخدام Apple» ونافذة تسجيل الدخول الخاصة بـ Google، أرسل رمز ID بدلًا من `email`، فيُقبل العنوان الموجود داخله. وبهذه الطريقة يحصل عنوان «إخفاء بريدي الإلكتروني» من Apple على دعوة. ثم سجّل الدخول بالرمز نفسه.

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

يتحقق الخادم من توقيع الرمز مقابل المفاتيح المنشورة من Apple أو Google، ومن جهة إصداره، وانتهاء صلاحيته، وجمهوره (أحد معرفات العملاء التي يقبلها Auth: `APPLE_SIGNIN_APP_ID` و`APPLE_SIGNIN_SERVICES_ID` لـ Apple، و`GOOGLE_AUTH_CLIENT_ID` لـ Google). عندما يحمل الرمز المطالبة `nonce`، أرسل قيمة nonce الأصلية في `token_nonce`: يجب أن تكون المطالبة بصمة SHA-256 لها بصيغة hex، كما يتحقق منها Auth. ويجب أن يكون عنوان Google موثقًا.

**عند التسجيل.** يمكن أن يحمل التسجيل الرمز في بيانات المستخدم الوصفية، فيستخدمه خطاف التسجيل لعنوان التسجيل فورًا، بالطريقة نفسها. في supabase-js أو supabase_flutter يكون ذلك `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). الرمز المستنفد يضع العنوان في قائمة الانتظار ويُرفض التسجيل بالجملة المعتادة. ولا يزال التسجيل بالبريد يحتاج إلى `signup_proof`، ويُتحقق من الإثبات قبل استخدام الرمز.

لمالكي الخادم فقط:

| المسار | ما يفعله | الأخطاء |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | الأرقام، والبوابة، وآخر يوم للدفعة اليومية (`stats.last_batch`)، وصفحة من الإدخالات | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | يقبل إدخالات مختارة، أو الـ N التالية. يُقبل أصحابها مع إرسال رسائل «You're in» إليهم، ولا يتجاوز العدد أبدًا رقم اليوم | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | يقبل عناوين يدويًا | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | يزيل إدخالًا. ولا يعود بإمكان العنوان المُزال التسجيل | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | يقرأ بوابة التسجيل | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | يفعّل البوابة أو يوقفها ويضبط وقت فتحها وأرقامها. الحقول غير المرسلة تحتفظ بقيمتها. يسري التغيير خلال 15 ثانية | 400, 401, 403, 404 |

**الدفعة اليومية.** عندما تكون `daily_admit` أكبر من 0، يختار العامل مرة يوميًا بدءًا من `batch_hour_utc` (بتوقيت UTC، الافتراضي 15) حتى `daily_admit` شخصًا من قائمة الانتظار، دون أن يتجاوز ما تتسع له رسائل «You're in» لذلك اليوم (`daily_emails_max`). ويتخطى اليوم ويرسل إشعارًا إلى مالكي الخادم إذا كان اليوم السابق مزدحمًا: استخدمت أجهزة الكمبيوتر في ذروتها 7/9 من الذاكرة المخصصة لها (`COMPUTER_HOST_MEMORY_GB`)، أو تجاوز الإنفاق على النماذج بمفتاح Casama نسبة 60% من `OPENROUTER_DAILY_CAP_USD` (الافتراضي 50). ويظل بإمكان المالكين قبول الأشخاص يدويًا. | `GET /v1/admin/invite-campaigns` | يعرض رموز دعوات الحملات | 401، 403، 404 | | `POST /v1/admin/invite-campaigns` | ينشئ رمز حملة بعدد إجمالي | 400 `bad_code`، 401، 403، 404، و409 عندما يكون الرمز موجودًا | | `PATCH /v1/admin/invite-campaigns/{code}` | يغيّر العدد الإجمالي للرمز أو تواريخه أو اسمه، أو يعطّله | 400، 401، 403، 404 |

## الأخطاء

تستخدم الأخطاء تفاصيل المشكلات وفق [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457)، بنوع المحتوى `application/problem+json` ورمز `code` ثابت يمكنك المطابقة عليه:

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

| الحقل | المعنى |
| --- | --- |
| `code` | ثابت وقابل للقراءة آليًا. طابق عليه، لا على `title` أو `detail`. |
| `status` | حالة HTTP، مكررة |
| `title` | الاسم القياسي للحالة |
| `detail` | جملة للقراء من البشر. قد تتغير. |
| `instance` | مسار الطلب |
| `errors` | مع `validation_failed`: إدخال واحد لكل حقل غير صالح، مع `path` بصيغة النقاط |

الرموز الشائعة:

| الحالة | الرمز | متى |
| --- | --- | --- |
| 400 | `validation_failed` | النص الأساسي أو الاستعلام أو المسار لا يطابق المخطط |
| 401 | `unauthorized` | لا يوجد رمز bearer على مسار يحتاج إليه |
| 401 | `invalid_token` | الرمز تالف أو منتهي الصلاحية أو ليس رمز مستخدم |
| 402 | `plan_limit`، `workspace_limit`، `paid_plan_required` | تم بلوغ أحد حدود الخطة (فقط عندما تكون الفوترة مفعّلة) |
| 402 | `out_of_credits` | نفد رصيد مساحة العمل، لذلك لن يبدأ الكمبيوتر (فقط عندما تكون الفوترة مفعّلة) |
| 403 | `forbidden` | أنت مسجّل الدخول لكن غير مسموح لك بهذا |
| 403 | `mfa_required` | تشترط مساحة العمل تسجيل الدخول بخطوتين لهذا الإجراء |
| 403 | `email_unverified` | أكّد عنوان بريدك الإلكتروني قبل تشغيل كمبيوتر |
| 403 | `workspace_suspended` | علّق مالك الخادم مساحة العمل هذه |
| 403 | `computer_forbidden` | ملفات الكمبيوتر الشخصي لمالكه وحده وللبوتات التي سمح لها |
| 404 | `not_found` | لا يوجد مسار كهذا |
| 404 | `bot_not_found`، `org_not_found`، `conversation_not_found`، ... | العنصر غير موجود أو لا يمكنك رؤيته |
| 409 | `run_finished` | حاولت إلغاء عملية تشغيل انتهت بالفعل |
| 409 | `device_offline` | تطبيق سطح المكتب للكمبيوتر الشخصي غير متصل |
| 409 | `chat_private` | لا يمكن مشاركة محادثة تحتوي على بيانات جهاز شخصي بشكل عام |
| 422 | `idempotency_key_reused` | استُخدم `Idempotency-Key` لطلب مختلف |
| 429 | `rate_limited` | طلبات كثيرة جدًا؛ راجع `Retry-After` |
| 429 | `too_many_links` | أنشأت مساحة العمل عددها اليومي من روابط المكتبة العامة |
| 500 | `internal_error` | خطأ في الخادم. أعد المحاولة لاحقًا؛ فقد سجّله الخادم. |
| 503 | `computer_unavailable` | تعذر الوصول إلى كمبيوتر البوت (يتوقف أو يستيقظ أو يُعاد تشغيله). أعد المحاولة بعد قليل. |
| 503 | `capacity_full` | لا يملك الخادم مساحة لتشغيل كمبيوتر آخر الآن. أعد المحاولة بعد بضع دقائق. |

تحمل كل استجابة ترويسة `x-request-id`. أرسل `x-request-id` خاصًا بك لربط الطلب بسجلاتك، وأدرجه عند الإبلاغ عن مشكلة.

## حدود المعدل

الطلبات إلى `/v1/*` و`/hooks/*` محدودة في الدقيقة، لكل مستخدم مسجّل الدخول (أو لكل عنوان IP للعميل في غياب الرمز). الحد الافتراضي 120 طلبًا في الدقيقة؛ ويغيّره من يستضيفون ذاتيًا عبر `RATE_LIMIT_PER_MINUTE`.

عند تجاوز الحد، يُرجع الـ API الحالة 429 بالرمز `rate_limited` وترويسة `Retry-After` بالثواني. انتظر تلك المدة، ثم أعد المحاولة.

النافذة دقيقة ثابتة محفوظة في ذاكرة عملية API، لذلك يحسب الخادم الذي يشغّل عدة عمليات API كل واحدة منها على حدة. أما مسارات [Casama Link](/guide/casama-link) ضمن `/link/`، التي تستدعيها الخوادم المستضافة ذاتيًا، فتحصل على عشرة أضعاف الحد.

## مفاتيح عدم التكرار

أخطاء الشبكة تحدث. لإعادة محاولة `POST` أو `PUT` أو `PATCH` أو `DELETE` دون تنفيذها مرتين، أرسل ترويسة `Idempotency-Key` بقيمة تولّدها مرة واحدة لكل إجراء (يصلح UUID لذلك):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- تُحفظ أول استجابة ليست خطأ خادم (حالة أقل من 500)، وتحصل إعادة المحاولة بالمفتاح نفسه على الحالة والنص الأساسي نفسيهما، مع الترويسة `idempotent-replayed: true`.
- تنتمي المفاتيح إلى المستخدم المسجّل الدخول وتُحفظ لمدة 24 ساعة.
- إعادة استخدام مفتاح لطريقة أو مسار مختلف تُرجع 422 `idempotency_key_reused`.
- طول المفاتيح حتى 255 حرفًا؛ والمفتاح الأطول يُرجع 400 `validation_failed`. الطلبات بلا رمز وطلبات `GET` تتجاهل الترويسة.

## القوائم وتقسيم الصفحات

تُرجع معظم نقاط نهاية القوائم كل ما يمكنك رؤيته في استجابة واحدة، داخل كائن:

```json
{ "items": [ { "id": "..." } ] }
```

بعض القوائم مقسمة إلى صفحات، كل منها بالطريقة التي تناسبها:

| القائمة | التنقل بين الصفحات |
| --- | --- |
| أحداث التشغيل (`GET /v1/runs/{id}/events`) | حسب الرقم التسلسلي: `after_seq` و`limit` (انظر [أدناه](#read-events-after-the-fact)) |
| المكتبة (`GET /v1/creations`) | حسب المؤشر: أعد `next_cursor` من الاستجابة كقيمة `cursor` حتى يصبح `null` |
| رسائل محادثة (`GET /v1/conversations/{id}/thread`) | دون `limit`، الفرع كاملًا. ومع `limit` (حتى 500)، أحدث الرسائل؛ أضف `before=<message id>` للصفحة التي تسبقها |

يسرد [مرجع API](/api/) معاملات كل نقطة نهاية.

## عمليات التشغيل والأحداث المباشرة

عندما ترسل رسالة، يبدأ البوت **عملية تشغيل**: قطعة عمل واحدة، من قراءة رسالتك إلى إجابته النهائية. كل خطوة في عملية التشغيل **حدث** يُحفظ بالترتيب. يمكنك قراءة الأحداث لاحقًا، أو بثها أثناء عمل التشغيل.

### غلاف الحدث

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

| الحقل | المعنى |
| --- | --- |
| `v` | إصدار البروتوكول، حاليًا `1` |
| `run_id`، `bot_id` | أي عملية تشغيل، وأي بوت |
| `seq` | 1، 2، 3، ... لكل عملية تشغيل، دون فجوات |
| `ts` | متى حدث |
| `type` | نوع الحدث |
| `payload` | يعتمد على `type` |

تجاهل أنواع الأحداث التي لا تعرفها: تُضاف أنواع جديدة دون تغيير الإصدار.

### أنواع الأحداث

أكثرها أهمية لمعظم العملاء:

| النوع | الحمولة | المعنى |
| --- | --- | --- |
| `run.started` | `trigger`، `model`، `computer_id` | بدأت عملية التشغيل |
| `message.delta` | `message_id`، `text` | جزء من رد البوت؛ ألحق `text` |
| `message.completed` | `message_id`، `content` | اكتمل الرد؛ و`content` هي القائمة الكاملة للأجزاء |
| `tool.started` | `call_id`، `tool`، `args_redacted` | بدأ البوت استخدام أداة |
| `tool.output` | `call_id`، `chunk` | مخرجات أداة قيد التشغيل، مثل أمر shell |
| `tool.completed` | `call_id`، `result_preview`، `artifact_path`، `duration_ms` | انتهت الأداة |
| `tool.failed` | `call_id`، `error_code`، `message` | فشلت الأداة؛ وعادةً تستمر عملية التشغيل |
| `approval.requested` | `approval_id`، `tool`، `args_redacted`، `risk`، `expires_at` | ينتظر البوت موافقة شخص على خطوة |
| `approval.resolved` | `approval_id`، `decision`، `decided_by` | `approved` أو `denied` أو `expired` |
| `usage` | `tokens_in`، `tokens_out`، `cost_usd` | المجاميع الجارية لعملية التشغيل |
| `notice` | `code`، `message` | أمر يجب أن يعرفه الشخص عن عملية التشغيل |
| `run.completed` | `final_message_id` | انتهت. الحدث الأخير. |
| `run.failed` | `error_code`، `message` | فشلت. الحدث الأخير. |
| `run.cancelled` | `cancelled_by` | أُلغيت. الحدث الأخير. |

أحداث أخرى قد تراها: `secret.requested` و`secret.resolved` (طلب البوت سرًا)، و`takeover.requested` و`takeover.resolved` (طلب البوت من شخص تولي التحكم في كمبيوتره)، و`lease.changed`، و`computer.state`، و`checkpoint.created`، و`subrun.started` و`subrun.completed` (عمل سُلّم إلى مساعد)، و`memory.written`، و`skill.loaded`، و`model.fallback`، و`device.access_requested`، و`device.data_used`، و`local_mcp.sign_in_needed` (خادم على كمبيوتر الشخص يحتاج إلى تسجيل دخوله)، و`mcp.question` و`mcp.question_resolved` (سأل خادم MCP متصل الشخص عن شيء؛ أجب عبر `POST /v1/mcp-questions/{id}/answer`)، و`ui.shown` (بطاقة تفاعلية في المحادثة)، و`screen.pointer` (المكان على شاشة كمبيوتره الذي يوشك البوت أن ينقر أو يكتب فيه: `x` و`y` في صورة أبعادها `width` في `height`، يُرسل قبل الخطوة مباشرة، لرسم مؤشر فوق الشاشة). يحتوي [مرجع API](/api/) على كل حمولة كمخطط (`RunEvent`).

### قراءة الأحداث لاحقًا

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

يُرجع `after_seq` (الافتراضي 0) الأحداث ذات `seq` أعلى. وقيمة `limit` من 1 إلى 1000 (الافتراضي 500). للانتقال إلى الصفحة التالية، استدعِ مرة أخرى مع ضبط `after_seq` على آخر `seq` حصلت عليه. و`run_status` هي حالة عملية التشغيل الآن: `queued` أو `running` أو `waiting_approval` أو `waiting_takeover` أو `completed` أو `failed` أو `cancelled`.

### بث الأحداث مباشرة (SSE)

أرسل `Accept: text/event-stream` إلى نقطة النهاية نفسها لتحصل على بث [أحداث مرسلة من الخادم](https://html.spec.whatwg.org/multipage/server-sent-events.html):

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

- يرسل البث أولًا كل حدث محفوظ بعد `after_seq`، ثم الأحداث المباشرة فور وقوعها.
- لكل `run_event` قيمة `seq` الخاصة بالحدث كمعرف `id` في SSE.
- ما دام لا شيء يحدث، يصل حدث `ping` كل 15 ثانية. تجاهله.
- يغلق الخادم البث بعد `run.completed` أو `run.failed` أو `run.cancelled`. وإذا كانت عملية التشغيل قد انتهت بالفعل، تحصل على الأحداث المحفوظة ثم يُغلق البث.

**إعادة الاتصال.** إذا انقطع الاتصال، أعد الاتصال مع ضبط الترويسة `Last-Event-ID` على آخر `seq` عالجته (أو `?after_seq=`). تحصل بالضبط على الأحداث التي فاتتك. تُحفظ الأحداث قبل إرسالها، فلا يضيع شيء ولا يُرسل شيء مرتين إذا تتبعت `seq`. وتتولى `watchRun` في Dart SDK ذلك نيابةً عنك، مع تراجع تدريجي.

::: details التطبيقات: Supabase Realtime
يحصل تطبيق Casama على الأحداث المباشرة عبر Supabase Realtime بدلًا من ذلك (الموضوع الخاص `run:<run id>`) ويملأ أي فجوات من `GET /v1/runs/{id}/events?after_seq=`. أما SSE فهو الخيار الأبسط للسكربتات والخوادم.
:::

### الموافقات

عندما تنتظر عملية تشغيل عند حدث `approval.requested`، يوافق عليها شخص لديه صلاحية أو يرفضها:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

قيمة `decision` هي `approved` أو `denied`؛ أضف `"always_allow": true` للتوقف عن السؤال عن هذه الأداة لهذا البوت. الرفض يُفشل تلك الخطوة وحدها، ويواصل البوت عمله. موافقات بوت الإدارة (الأدوات المسماة `admin.*`) تتطلب جلسة تسجيل دخول عادية لمالك الخادم ولا يمكن السماح بها دائمًا ([بوت الإدارة](/guide/workspaces#the-admin-bot))؛ ويقرأ `GET` و`PUT /v1/admin/admin-bot` أي بوت هو ويضبطانه. ويسرد `GET /v1/approvals?org_id=...&status=pending` ما ينتظر. راجع [الاستقلالية والموافقات](/guide/autonomy) لتعرف كيف تحدد الخطورة ما يستدعي السؤال.

### إلغاء عملية تشغيل

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

يُرجع الـ API الحالة 202 مع عملية التشغيل، ويوقفها العامل (وأي عمليات تشغيل مساعدة بدأتها) خلال ثانيتين تقريبًا. ثم تنتهي عملية التشغيل بحدث `run.cancelled`. وإلغاء عملية تشغيل انتهت بالفعل يُرجع 409 `run_finished`.

## المكتبة

كل ما تصنعه البوتات ويمكنك فتحه مجددًا (الصفحات والصور ومقاطع الفيديو والأصوات والمستندات والملفات المحفوظة) هو **إبداع**، ويظهر في المكتبة. اعرض إبداعات مساحة عمل، الأحدث أولًا:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

يمكن التصفية حسب `kind` (`page` أو `image` أو `video` أو `audio` أو `document` أو `file`)، أو `bot_id`، أو `conversation_id`، أو `project_id`، أو `pinned=true`، أو بعبارة بحث في `q`. ويعرض `sort=opened` ما فتحته مؤخرًا. وقيمة `limit` من 1 إلى 100 (الافتراضي 40).

اقرأ واحدًا بـ `GET /v1/creations/{id}`. تأتي بياناته من `GET /v1/creations/{id}/content` (الصور ومقاطع الفيديو والصوت؛ ويدعم نطاق بايتات واحدًا)، وصورة بطاقته من `/cover` عندما تكون `has_cover` صحيحة، وملف PDF للمستند من `/preview` عندما تكون `has_preview` صحيحة.

غيّر من يمكنه رؤيته عبر `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

قيمة `visibility` هي `private`، أو `workspace` (كل الأعضاء)، أو `public` (أي شخص لديه الرابط). يظهر الرابط العام في `public_url` في هذه الاستجابة وحدها؛ وجعله عامًا مرة أخرى يعطي رابطًا جديدًا ويتوقف الرابط القديم. ويعيد `PATCH` نفسه تسميته (`title`)، أو يثبّته (`pinned`)، أو يضعه ضمن مشروع (`project_id`). ويخفيه `DELETE` فورًا، ويعيده `POST /v1/creations/{id}/restore` خلال 30 يومًا.

يفتح الرابط العام عارضًا للقراءة فقط على عنوان صفحات الخادم، دون سكربتات. تظهر الصور ومقاطع الفيديو والصوت وملفات PDF في الصفحة؛ أما أي ملف آخر فيُنزَّل بدلًا من ذلك.

## تصدير محادثة أو مشاركتها

نزّل محادثة بصيغة Markdown (الافتراضية) أو JSON. وهي تحتوي فقط على ما يمكنك رؤيته:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

أنشئ رابطًا عامًا للقراءة فقط لها:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

لا يستطيع مشاركة المحادثة إلا من بدأها، أو من يدير البوت الخاص بها. المشاركة مرة أخرى تعطي رابطًا جديدًا؛ و`{"public": false}` يعطّل الرابط ويُرجع `{"url": null}`. والمحادثة التي تحتوي على بيانات شخصية من جهاز تُرجع 409 `chat_private`.

## التفاعلات

تفاعل مع رسالة برمز تعبيري واحد، كما يفعل التطبيق. تفاعل واحد لكل شخص في كل رسالة: الرمز التعبيري الآخر يحل محل تفاعلك.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

يسحب `DELETE` على المسار نفسه تفاعلك. ويسرد `GET …/messages/$MESSAGE/reactions` كل التفاعلات مع اسم الشخص أو البوت وصورته. وتحمل كل رسالة في `GET /v1/conversations/{id}/thread` تفاعلاتها `reactions`، مجمّعة حسب الرمز التعبيري، الأكثر أولًا؛ ويحتوي `users` على أول 20 شخصًا.

لا يبدأ التفاعل أي عملية تشغيل أبدًا؛ يراه البوت في المرة التالية التي يعمل فيها في المحادثة. الأخطاء: 400 `invalid_emoji` عندما لا يكون النص رمزًا تعبيريًا واحدًا بالضبط، و400 `not_reactable` لخطوات الأدوات والرسائل الأخرى التي لا يقرؤها الناس، و404 `message_not_found`، و429 `rate_limited` بعد 60 تغييرًا في الدقيقة. التطبيقات التي تتابع محادثة تتلقى بث `message_reaction` على موضوع Realtime الخاص بها.

## التنقل في المرجع

يجمّع [مرجع API](/api/) نقاط النهاية حسب الوسم. المجموعات الرئيسية:

| المجال | المسارات |
| --- | --- |
| مساحات العمل، والأعضاء، والدعوات، والإعدادات | `/v1/orgs`، `/v1/orgs/{id}/...`، `/v1/join`، `/v1/me` |
| البوتات وذاكرتها | `/v1/bots`، `/v1/bots/{id}/...` |
| المحادثات وعمليات التشغيل | `/v1/conversations`، `/v1/runs`، `/v1/approvals`، `/v1/search` |
| الإجراءات الروتينية، والتذاكر، وعمليات التتبع | `/v1/routines`، `/v1/tasks`، `/v1/watchers` |
| أجهزة الكمبيوتر | `/v1/computers`، `/v1/local-devices` |
| المكتبة والصفحات | `/v1/creations`، `/v1/pages`، `/v1/projects` |
| الحسابات المرتبطة ومفاتيح النماذج | `/v1/integrations`، `/v1/apps`، `/v1/credentials` |
| المهارات والمكونات الإضافية | `/v1/skills`، `/v1/plugins` |
| الاستخدام والفوترة | `/v1/usage`، `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`، `/v1/admin/remote-access` |
| مالك الخادم | `/v1/admin/...` |

## جولة عملية: المحادثة مع بوت من shell

يجمع هذا كل ما سبق باستخدام `curl` و`jq`. تحتاج إلى حساب على الخادم وبوت يمكنك استخدامه.

**1. سجّل الدخول.**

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

**2. اعثر على مساحة عملك وبوتك.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. ابدأ محادثة.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. أرسل رسالة.** يُرجع الـ API الحالة 202 مع عملية التشغيل التي بدأها.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

تحتوي الاستجابة أيضًا على `message_id` و`conversation_id`. إذا كان البوت يعمل بالفعل في هذه المحادثة، تكون `joined` بالقيمة `true` ويكون `run_id` هو عملية التشغيل تلك: يقرأ البوت رسالتك قبل خطوته التالية.

**5. بُث عملية التشغيل** واطبع الرد فور وصوله:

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

**6. تحقق من النتيجة.** يُرجع `GET /v1/runs/{id}` حالة عملية التشغيل ورموزها المميزة وتكلفتها وأي خطأ؛ ويُرجع `GET /v1/conversations/{id}/thread` رسائل المحادثة، الأقدم أولًا.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## الحدود

| العنصر | الحد |
| --- | --- |
| الطلبات | 120 في الدقيقة لكل مستخدم أو عنوان IP افتراضيًا (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 حرفًا؛ يُحفظ 24 ساعة |
| `text` في الرسالة | 100,000 حرف |
| المرفقات في كل رسالة | 10 |
| أحداث التشغيل في كل صفحة | 1,000 (الافتراضي 500) |
| عناصر المكتبة في كل صفحة | 100 (الافتراضي 40) |
| رسائل المحادثة في كل صفحة | 500 |
| روابط المكتبة العامة الجديدة | 20 لكل مساحة عمل يوميًا |
| البوتات في المحادثة الجماعية | 10 |

## ذو صلة

- [مرجع API](/api/): كل نقطة نهاية ومخطط
- [Dart SDK](/develop/sdk): عميل محدد الأنواع مع تسجيل الدخول و`watchRun`
- [CLI](/develop/cli): الـ API نفسها من الطرفية
- [Webhooks](/develop/webhooks): بدء الإجراءات الروتينية من خدمات أخرى
- [من وكيل إلى وكيل (A2A)](/develop/a2a): استدعاء البوتات بمفاتيح API لمساحة العمل
- [MCP المستضاف](/guide/mcp): استخدام البوتات من تطبيقات الذكاء الاصطناعي
