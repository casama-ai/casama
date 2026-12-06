# 限制

Casama 中的所有默认限制、超时、预算和上限，执行或通话达到它们时会发生什么，以及你能否更改。关于后台执行或聊天执行因达到限制而结束时会怎样，请参阅[执行达到限制时](/guide/usage#when-a-run-hits-a-limit)；关于实时通话，请参阅[实时通话因限制而结束时](#when-a-live-call-ends-for-a-limit)。

## 执行、主动消息和预算

| 限制 | 默认值 | 达到时 | 可以更改吗？ | 详情 |
| --- | --- | --- | --- | --- |
| 每次执行的步数 | 按方案：免费版 40，Plus 60，Pro 100，Max 150；自托管时为 100 | 机器人会说明进展到了哪里，执行以 `max_steps_exceeded` 结束；轻点**继续**即可接着进行 | 随你的方案而定 | [用量](/guide/usage#other-limits-on-every-run) |
| 每次主动消息的步数（简报和查看） | 8（每次读取应用另加 8,000 个字符） | 主动消息以 `max_steps_exceeded` 结束；过长的应用结果会被截断 | 否（固定） | [例行任务](/guide/routines#check-ins) |
| 每次执行的时长 | 30 分钟 | 执行以 `wall_time_exceeded` 结束 | 否（固定） | [用量](/guide/usage#other-limits-on-every-run) |
| 机器人单次执行预算 | $1 | 执行以 `budget_exceeded` 结束 | 是（CLI、API，或管理机器人的机器人） | [用量](/guide/usage#bot-budgets) |
| 机器人每日预算 | $10（按 UTC 日计） | 正在进行的执行会停止，新的执行会被拒绝（`daily_budget_exceeded`），直到 UTC 午夜 | 是（CLI、API，或管理机器人的机器人） | [用量](/guide/usage#bot-budgets) |
| 每次执行的付费应用调用（服务器的 Composio 账号） | 40 次调用 | 后续调用会暂停，机器人会先询问再继续；你的下一条消息会获得新的额度。批量操作会使用批量工具 | 否（固定） | [连接](/guide/connections#composio-and-pipedream) |
| 子代理预算和时长 | 上级剩余预算的 20%（最少 $0.01）；默认 10 分钟（最长 1 小时） | 子代理停止，并把状态返回给上级 | 上级机器人可以要求更少的预算，或把时长设为最多 1 小时 | [机器人协同工作](/guide/bots-together#subagents) |
| 并行子代理 | 一次最多 5 个（共享剩余预算的 40%） | 机器人会等这一批完成后再启动更多 | 否（固定） | [机器人协同工作](/guide/bots-together#subagents) |
| 机器人之间的委派深度 | 最多 3 层 | 更深的委派，或绕回链条中已有机器人的委派，会被拒绝 | 否（固定） | [机器人协同工作](/guide/bots-together#hand-a-task-to-another-bot) |
| 循环保护 | 连续第 3 次相同的修改型步骤会被拦截；连续 5 个步骤失败会结束执行 | 执行以 `stuck_looping` 停止，说明已完成的内容，并提供“继续” | 否（固定） | [自主程度](/guide/autonomy#the-loop-guard) |
| 等待批准或屏幕接管 | 24 小时 | 请求过期，并视为已拒绝或已忽略 | 否（固定） | [自主程度](/guide/autonomy#approvals) |
| 已连接的 AI 应用（`ask_bot`）和外部 A2A Agent 的等待时间 | 10 分钟 | 调用方会收到 `waiting_approval` 或超时状态 | 否（固定） | [MCP](/guide/mcp)、[机器人协同工作](/guide/bots-together) |
| 每个工作区的同时执行数 | 5 个活跃执行（每个 worker 20 个） | 多出的执行会排队等待，直到有空位 | 自托管：`RUN_WORKSPACE_CONCURRENCY`、`RUN_CONCURRENCY` | [配置](/self-hosting/configuration#models-and-ai-gateway) |

## 工具、编程 Agent 和电脑

| 限制 | 默认值 | 达到时 | 可以更改吗？ | 详情 |
| --- | --- | --- | --- | --- |
| Shell 命令超时 | 10 分钟（机器人最多可请求 1 小时） | 命令会被停止，并向执行返回超时错误 | 机器人每条命令最多可设为 3,600 秒 | [电脑](/guide/computers#limits) |
| 浏览器操作超时 | 90 秒 | 步骤失败并返回浏览器错误 | 否（固定） | [电脑](/guide/computers#the-browser-and-sign-ins) |
| 跨聊天的浏览器锁等待 | 90 秒 | 第二个聊天/机器人会在不使用浏览器的情况下继续，或告诉你它正在等待 | 否（固定） | [电脑](/guide/computers#the-browser-and-sign-ins) |
| 桌面操作超时 | 60 秒 | 步骤失败并返回桌面错误 | 否（固定） | [电脑](/guide/computers#limits) |
| 编程 Agent 执行 | 在电脑上 30 分钟；在云端 60 分钟 | Agent 进程或云端任务会被停止 | 机器人或自定义 Agent 可设为 1–120 分钟 | [编程 Agent](/guide/coding-agents#options-the-bot-can-set) |
| 编程工具辅助命令（安装、git diff） | 2 分钟 | 辅助步骤失败并返回超时错误 | 否（固定） | [编程 Agent](/guide/coding-agents#limits) |
| 电脑闲置休眠 | 5 分钟未使用 | 主文件夹会被保存，电脑停止运行 | 可以，按电脑设置：5、15、30 或 60 分钟 | [电脑](/guide/computers#sleep-and-wake) |
| 实时视图自动暂停 | 5 分钟内没有输入，也没有机器人在工作 | 询问**还在观看吗？**，然后暂停画面串流，让电脑可以休眠 | 否（固定） | [电脑](/guide/computers#live-view) |
| 实时视图控制权自动交还 | 15 分钟没有输入 | 控制权自动交还给机器人 | 否（固定） | [电脑](/guide/computers#take-control-and-hand-back) |
| 实时视图重新连接 | 约 45 秒 | 退回到截图模式，并显示**重试** | 否（固定） | [电脑](/guide/computers#live-view) |
| 还原点 | 自动还原点间隔 10 分钟；保留最近 20 个或 7 天 | 快速连续删除时会跳过额外的自动还原点；最旧的还原点会被删除 | 机器人或用户随时可以手动保存还原点 | [电脑](/guide/computers#restore-points) |
| 下载所有文件的 zip | 1 GB（`~/workspace`） | 更大的文件夹无法一次打包下载 | 否（固定） | [电脑](/guide/computers#manage-a-computer) |
| 本地伴侣应用的命令/提问超时 | 等待你回答 10 分钟 | 问题过期，并视为拒绝 | 否（固定） | [你自己的电脑](/guide/companion) |

## 语音、实时通话和机器人来电

自托管服务器的所有者可以在**管理控制台 → 服务 → 通话限制**中更改通话和来电限制（或使用 `GET`/`PUT /v1/admin/call-limits`）。

| 限制 | 默认值 | 达到时 | 可以更改吗？ | 详情 |
| --- | --- | --- | --- | --- |
| 安静通话挂断 | 60 秒无人说话 | 应用挂断（任务运行或通话保持期间暂停计时） | 管理控制台：`silence_seconds`（20–900 秒） | [语音](/guide/voice#the-call-screen) |
| 最长实时通话 | 60 分钟 | 机器人会在结束前提醒，然后道别，通话结束 | 管理控制台：`max_call_minutes`（5–240 分钟） | [语音](/guide/voice#the-call-screen) |
| 达到限制前的提醒 | 达到时长或花费限制前约 60 秒 | 机器人会在收尾前用一句简短的话提醒 | 管理控制台：`warning_seconds`（15–300 秒，最多为通话时长的一半） | [语音](/guide/voice#the-call-screen) |
| 废弃通话清理 | 60 秒没有收到应用心跳 | 服务器结束通话并结算费用（`heartbeat_seconds` 15 秒，范围 5–60 秒） | 管理控制台：`abandoned_seconds`（60–900 秒） | [语音](/guide/voice#the-call-screen) |
| 每个工作区同时进行的计费实时通话 | 3 个进行中的通话 | 新通话会被拒绝，并返回 `429 too_many_calls` | 否（固定） | [语音](/guide/voice) |
| 实时通话启动预留（Casama Cloud） | 至少 2 分钟的额度 | 通话在接通前被拒绝（`out_of_credits`） | 添加额度或升级方案 | [语音](/guide/voice) |
| 机器人来电响铃超时 | 45 秒 | 停止响铃，并发送未接来电通知 | 否（固定） | [语音](/guide/voice#when-a-bot-calls-you) |
| 机器人每日来电上限 | 所有机器人合计每天 3 次来电 | 停止响铃，发送通知，并告诉机器人原因。未送达任何设备的来电不计入 | 管理控制台：`ring_daily_cap`（0–20；`0` 会禁用来电） | [语音](/guide/voice#when-a-bot-calls-you) |
| 单个机器人的来电冷却时间 | 两次来电之间间隔 30 分钟 | 同一个机器人需要等待后才能再次来电，期间会改为发送通知。未送达任何设备的来电不计入 | 管理控制台：`ring_cooldown_minutes`（0–1440 分钟） | [语音](/guide/voice#when-a-bot-calls-you) |
| 语音工具转交 | 约 12 秒 | 耗时更长的工具会转到聊天中进行，完成时机器人会告诉你 | 否（固定） | [语音](/guide/voice#the-call-screen) |
| 通话上下文和角色设定 | 指令的前 1,500 个字符；最多 20 轮先前对话（约 600 个 token）；约 5 分钟的实时滚动窗口 | 最早的实时对话轮次会被裁剪（8,000 → 3,000 个 token）；所有内容都会保存在聊天中 | 自托管：`VOICE_CONTEXT_TRIGGER_TOKENS`、`VOICE_CONTEXT_TARGET_TOKENS` | [语音](/guide/voice#the-call-screen)、[配置](/self-hosting/configuration#advanced-settings) |
| 朗读片段 | 4,000 个字符 | 更长的回复会朗读到上限为止 | 否（固定） | [语音](/guide/voice) |

## 实时通话因限制而结束时

与聊天执行和例行任务执行不同（它们会立即结束，并给出[执行达到限制时](/guide/usage#when-a-run-hits-a-limit)中的失败代码），实时通话会尽量正常收尾，以免你话说到一半被打断。

### 通话开始前

在 Casama Cloud（或任何执行计费/配额的服务器）上，发起通话时会在打开会话之前检查余量。如果已经达到某项限制，通话不会开始：

- **额度已用完**（`out_of_credits`）：工作区剩余的通话预留不足 2 分钟；应用会打开额度或付费墙面板。
- **方案每日限额**（`cloud_daily_cap`）：Casama Cloud 工作区已达到每日模型/语音花费上限（UTC 午夜重置）。
- **工作区月度配额**（`quota_exceeded`）：自托管工作区已达到每月花费限额。
- **机器人每日预算**（`daily_budget_exceeded`）：机器人已达到它在当前 UTC 日的每日预算。
- **进行中的通话过多**（`too_many_calls`）：工作区中已有 3 个计费通话在进行。

### 通话中

对于中继通话（Casama Cloud，或设置了 `LIVE_CALL_RELAY=on` 的自托管服务器），服务器每 20 秒检查一次剩余时间和余量：

1. **警告（剩余约 60 秒）**：机器人会收到提示，用一句简短的话告诉你通话即将达到限制。
2. **告别并正常结束**：达到限制时（或余量不足 20 秒时），机器人会用 1–2 句话简短道别，说明原因，并告诉你已经开始的事情会在聊天中继续。播放结束后（最多 30 秒），服务器会正常关闭通话（应用不会自动重连），结算用量，并在聊天中发布通话回顾卡片。

| 结束原因（`end_reason`） | 通话结束的原因 |
| --- | --- |
| `max_length` | 达到最长通话限制（默认 60 分钟） |
| `credits` | 工作区额度已用完 |
| `daily_cap` | Casama Cloud 方案已达到每日花费限额（UTC 午夜重置） |
| `quota` | 工作区已达到每月花费配额 |
| `bot_budget` | 机器人已达到每日预算（UTC 午夜重置） |
| `silent` | 安静通话闲置挂断（60 秒内没有说话或正在运行的任务），或废弃通话清理（60 秒内没有应用心跳） |
| `hung_up` | 你（或替代它的另一个通话）结束了通话 |

对于用你自己的 Google AI 密钥直接连接到 Gemini 的通话（`LIVE_CALL_RELAY=off`），服务器不在音频路径中，所以由应用自己执行闲置静音挂断和最长通话收尾，而服务器的废弃通话清理会处理掉线的应用。

## 通知、工作区和 Casama Cloud 方案

| 限制 | 默认值 | 达到时 | 可以更改吗？ | 详情 |
| --- | --- | --- | --- | --- |
| 主动发送的非紧急推送 | 每个机器人每天 5 条（按用户时区；不含简报） | 超出的普通紧急程度推送会留在你的收件箱中，等待下一次晨间简报 | 否（紧急推送和回复不计入） | [注意力](/guide/attention#attention-rules-when-youre-busy) |
| 免打扰时段 | 22:00 至 07:00 | 非紧急推送和定时主动消息会等到免打扰时段结束 | 可以，在设置中或按机器人设置 | [注意力](/guide/attention#set-quiet-hours) |
| 主动消息占每日限额的比例（Casama Cloud） | 所有主动消息合计 40% | 当天的主动消息停止，为你自己的聊天保留余量 | 否（固定） | [例行任务](/guide/routines#check-ins) |
| 工作区邀请码和链接 | 邀请码：48 小时；邮件邀请：7 天；自定义链接：1、7、30 天或永不过期（1、5、25 次或无限次使用） | 过期的邀请会被拒绝；10 分钟内错误尝试 10 次会被锁定 | 管理员可为自定义链接选择有效期/使用次数 | [工作区](/guide/workspaces#invite-people) |
| 每人的 Casama Cloud 工作区数 | 最多拥有 5 个工作区 | 无法再创建工作区 | 否（固定） | [用量](/guide/usage#plans) |
| 邀请好友奖励 | 最多 20 位获得奖励的好友（每位 $2 额度）；需在注册后 7 天内输入邀请码 | 超出的邀请不再发放额度奖励 | 否（固定） | [用量](/guide/usage#invite-friends) |
| 自托管工作区配额 | 未设置时不限 | 超出每月花费后，阻止新建机器人或新的执行（`quota_exceeded`） | 管理控制台 → **工作区** → **编辑配额** | [用量](/guide/usage#workspace-quotas) |
| 机器人邮箱地址 | 每个工作区：免费版 1 个，Plus 2 个，Pro 5 个，Max 15 个；每年可申领次数：该数量加 3 | 无法再申领 | 升级，或释放一个 | [机器人的邮箱地址](/guide/bot-email) |
| 机器人发送的邮件 | 每天：免费版 20 封，Plus 50 封，Pro 150 封，Max 300 封；发给新联系人：免费版不可发送，其余依次为 10、30、100 封 | 当天停止发送。删除已发送的邮件不会重置 | 否（固定） | [机器人的邮箱地址](/guide/bot-email#writing-to-new-people) |
| 机器人邮箱容量 | 每个地址：免费版 100 MB，Plus 500 MB，Pro 1 GB，Max 2 GB，计入每封邮件的原始文件及其附件 | 达到 90% 时会发出提醒；满了之后，新邮件会被拒绝并提示“mailbox full” | 删除旧邮件，或升级 | [机器人的邮箱地址](/guide/bot-email#limits) |
| 陌生人邮件的保留时间 | 30 天 | 自动删除 | 否（固定） | [机器人的邮箱地址](/guide/bot-email) |
| 邮件的原始文件（`.eml`） | 30 天 | 自动删除；正文和附件会保留 | 否（固定） | [机器人的邮箱地址](/guide/bot-email#storage-and-deleting-mail) |

### Casama Cloud 方案上限

| 方案 | 机器人 | 电脑（同时运行） | 电脑时长 / 月 | 每日模型和语音限额 | 成员 | 资料库存储空间 | Casama Link 服务器 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **免费版** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | 不限 | 5 (2) | 100 | $10 | 3（可额外付费增加） | 50 GB | 3 |
| **Max** | 不限 | 10 (2) | 300 | $25 | 10（可额外付费增加） | 200 GB | 10 |

完整的方案规则、试用额度和主动消息频率上限，请参阅[Casama Cloud 方案与额度](/guide/usage#casama-cloud-plans-and-credits)。

## 相关内容

- [用量、预算与方案](/guide/usage)
- [语音与通话](/guide/voice)
- [电脑](/guide/computers)
- [编程 Agent](/guide/coding-agents)
- [例行任务与触发器](/guide/routines)
- [自主程度与批准](/guide/autonomy)
- [自托管配置](/self-hosting/configuration)
