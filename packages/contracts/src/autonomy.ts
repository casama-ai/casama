import { z } from "@hono/zod-openapi";
import { ActionRuleTarget } from "./action-rules.ts";
import { Uuid } from "./common.ts";
import { galleryExtras } from "./gallery.ts";

const templateGalleryExtras = {
  added: galleryExtras.added,
  updated: galleryExtras.updated,
  pick: galleryExtras.pick,
  examples: galleryExtras.examples,
  access: galleryExtras.access,
  needs: galleryExtras.needs,
  inputs: galleryExtras.inputs,
  min_app: galleryExtras.min_app,
  season: galleryExtras.season,
  source: galleryExtras.source,
  version: z.number().int().optional(),
  stats: galleryExtras.stats,
  cover: galleryExtras.cover,
};

const ts = z.iso.datetime({ offset: true });
const Risk = z.enum(["low", "medium", "high"]).openapi("Risk");

export const Approval = z
  .object({
    id: Uuid,
    bot_id: Uuid,
    run_id: Uuid,
    tool_name: z.string(),
    args_redacted: z.record(z.string(), z.unknown()),
    summary: z.string(),
    risk: Risk,
    status: z.enum(["pending", "approved", "denied", "expired"]),
    decided_at: ts.nullable(),
    expires_at: ts,
    created_at: ts,
  })
  .openapi("Approval");

export const PermissionBundleItemDecision = z
  .object({
    match_kind: z.enum(["tool", "group", "category"]),
    match_value: z.string().min(1).max(200),
    target: ActionRuleTarget.nullable().optional(),
  })
  .openapi("PermissionBundleItemDecision");

export const ApprovalDecisionRequest = z
  .object({
    decision: z.enum(["approved", "denied"]),
    always_allow: z
      .boolean()
      .optional()
      .openapi({ description: "Always allow this tool for this bot" }),
    bundle: z
      .object({
        until: ts.optional(),
        items: z.array(PermissionBundleItemDecision).max(30).optional(),
      })
      .optional()
      .openapi({
        description: "Edited items and end time when approving a permissions.request bundle",
      }),
    surface: z
      .enum(["card", "plain_card", "inbox"])
      .optional()
      .openapi({ description: "Where the person answered (analytics)" }),
  })
  .openapi("ApprovalDecisionRequest");

export const SecretKind = z.enum(["value", "totp"]).openapi("SecretKind", {
  description: "value: the secret itself; totp: a two-step seed bots use as {{totp:NAME}}",
});

export const Secret = z
  .object({
    id: Uuid,
    org_id: Uuid,
    name: z.string(),
    allowed_hosts: z.array(z.string()),
    allowed_bot_ids: z.array(Uuid).nullable(),
    kind: SecretKind,
    created_at: ts,
  })
  .openapi("Secret");

export const BotSecretRequest = z
  .object({
    id: Uuid,
    org_id: Uuid,
    bot_id: Uuid,
    run_id: Uuid,
    conversation_id: Uuid.nullable(),
    name: z.string(),
    service: z.string(),
    allowed_hosts: z.array(z.string()),
    reason: z.string(),
    kind: SecretKind,
    status: z.enum(["pending", "fulfilled", "declined", "expired", "on_page"]),
    login_host: z.string().nullable().optional().openapi({
      description:
        "Set on a sign-in card (D-511): the site whose login is asked for; answer with the login or on-page routes",
    }),
    expires_at: ts,
    created_at: ts,
  })
  .openapi("BotSecretRequest", {
    description: "A bot asking for a secret; never holds a value",
  });

export const McpQuestion = z
  .object({
    id: Uuid,
    org_id: Uuid,
    bot_id: Uuid,
    run_id: Uuid,
    connection: z.string(),
    message: z.string(),
    schema: z.record(z.string(), z.unknown()),
    status: z.enum(["pending", "accepted", "declined", "cancelled", "expired"]),
    expires_at: ts,
    created_at: ts,
  })
  .openapi("McpQuestion", {
    description: "A connected MCP server asking the person something during a call (D-363)",
  });

export const AnswerMcpQuestionBody = z
  .object({
    action: z.enum(["accept", "decline", "cancel"]),
    content: z.record(z.string(), z.unknown()).optional().openapi({
      description:
        "The answers, by field, when accepting: text, numbers and yes/no, checked against the question's form",
    }),
  })
  .openapi("AnswerMcpQuestionBody");

export const FulfillSecretRequestBody = z
  .object({
    value: z
      .string()
      .min(1)
      .max(10_000)
      .openapi({ description: "Stored in Vault; never returned, logged or shown to the bot" }),
  })
  .openapi("FulfillSecretRequestBody");

export const CreateSecretRequest = z
  .object({
    org_id: Uuid,
    name: z
      .string()
      .regex(/^[A-Z][A-Z0-9_]{0,63}$/)
      .openapi({ description: "Referenced as {{secret:NAME}}" }),
    value: z
      .string()
      .min(1)
      .max(10_000)
      .openapi({ description: "Stored in Vault; never returned" }),
    allowed_hosts: z.array(z.string().min(1).max(253)).min(1).max(50),
    allowed_bot_ids: z.array(Uuid).optional(),
    kind: SecretKind.optional().openapi({
      description: "totp: value is an otpauth://totp link or a base32 key",
    }),
  })
  .openapi("CreateSecretRequest");

export const IntegrationKind = z
  .enum(["mcp", "openapi", "composio", "pipedream", "local_mcp", "a2a"])
  .openapi("IntegrationKind");

export const IntegrationAccount = z
  .object({
    id: Uuid,
    integration_id: Uuid,
    provider_account_id: z.string(),
    toolkit: z.string(),
    app_id: z.string().nullable().optional(),
    label: z.string().nullable().optional(),
    account_identifier: z.string().nullable().optional(),
    account_key: z.string(),
    status: z.enum(["pending", "connected", "error"]),
    is_default: z.boolean(),
    auth_mode: z.enum(["managed", "custom"]).optional(),
    reconnect_recommended: z.boolean().optional(),
    bot_ids: z.array(Uuid).optional(),
    created_at: ts.optional(),
  })
  .openapi("IntegrationAccount");

export const Integration = z
  .object({
    id: Uuid,
    org_id: Uuid,
    kind: IntegrationKind,
    name: z.string(),
    status: z.enum(["pending", "ok", "error"]),
    error: z.string().nullable(),
    tools: z.array(z.object({ name: z.string(), description: z.string(), risk: Risk.optional() })),
    tools_cached_at: ts.nullable(),
    created_at: ts,
    /** The catalog app this came from (stripe, linear…); null for custom connections. */
    app_id: z.string().nullable().optional(),
    /** How it signs in. */
    auth: z.enum(["oauth", "api_key", "none"]).nullable().optional(),
    /** Bots that may use it. */
    bot_ids: z.array(Uuid).optional(),
    /** The bot that offered it in a chat or added it for itself, if one did (D-473). */
    added_by_bot: Uuid.nullable().optional(),
    /** A server outside the catalog that nobody at Casama checked (D-473). */
    unverified: z.boolean().optional(),
    /** Admin overrides of a tool's risk (low runs freely, high always asks). */
    risk_overrides: z.record(z.string(), Risk).optional(),
    /** User-chosen account label on direct/native connections (e.g. "Work", "Personal"). */
    account_label: z.string().nullable().optional(),
    /** Auto-discovered account identity (e.g. email or workspace name). */
    account_identifier: z.string().nullable().optional(),
    /** Whether this direct/native connection is the default account for its app. */
    is_default: z.boolean().optional(),
    /** Connected accounts inside a Composio or Pipedream hub integration. */
    accounts: z.array(IntegrationAccount).optional(),
    /** local_mcp: the computer it runs on and the person who owns it (D-096). */
    device: z
      .object({ id: Uuid, computer_id: Uuid.nullable(), owner_user_id: Uuid, label: z.string() })
      .nullable()
      .optional(),
  })
  .openapi("Integration");

export const CreateIntegrationRequest = z
  .object({
    org_id: Uuid,
    kind: IntegrationKind,
    name: z.string().regex(/^[a-z][a-z0-9_]{0,39}$/),
    config: z.record(z.string(), z.unknown()).openapi({
      description:
        "mcp: {url, auth_header?}; a2a: {url} (the agent's address or agent card; secret: its bearer token); openapi: {spec, base_url?, auth?: {type, header?, secret}}; composio: {toolkits[], user_id?}; pipedream: {project_id, client_id, apps[], environment?}",
    }),
    secret: z
      .string()
      .min(1)
      .max(10_000)
      .optional()
      .openapi({ description: "API key or client secret; stored in Vault" }),
  })
  .openapi("CreateIntegrationRequest");

export const IntegrationTestResult = z
  .object({ ok: z.boolean(), tools: z.array(z.string()), error: z.string().optional() })
  .openapi("IntegrationTestResult");

export const AttachIntegrationRequest = z
  .object({
    integration_id: Uuid,
    tool_allowlist: z.array(z.string()).optional(),
    /** Hub integrations only: restrict this bot to specific integration_accounts.id rows; null means all accounts. */
    account_ids: z.array(Uuid).nullable().optional(),
  })
  .openapi("AttachIntegrationRequest");

export const RoutineTrigger = z
  .enum([
    "schedule",
    "once",
    "app_event",
    "github",
    "webhook",
    "calendar_event",
    "message",
    "device",
  ])
  .openapi("RoutineTrigger", {
    description:
      "schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events",
  });

export const EventMatchRule = z
  .object({
    path: z
      .string()
      .min(1)
      .max(120)
      // The escaped [ is needed: OpenAI checks tool schemas with a regex engine that reads a bare [
      // in a class as a nested class and rejects the whole tool list ("is not a 'regex'").
      // biome-ignore lint/complexity/noUselessEscapeInRegex: see above
      .regex(/^[a-zA-Z0-9_.\[\]-]+$/)
      .openapi({
        description: "Dot-path into the event payload (e.g. action, repository.full_name)",
      }),
    op: z.enum(["eq", "neq", "contains", "not_contains", "in", "exists", "gt", "lt"]),
    value: z
      .union([z.string().max(300), z.number(), z.boolean(), z.array(z.string().max(200)).max(20)])
      .optional(),
  })
  .openapi("EventMatchRule");

export const WebhookProvider = z
  .enum(["standard", "github", "linear", "sentry", "stripe", "custom", "bearer"])
  .openapi("WebhookProvider", {
    description:
      "Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer",
  });

export const WebhookTriggerConfig = z
  .object({
    provider: WebhookProvider.optional(),
    events: z.array(z.string().min(1).max(100)).max(50).optional(),
  })
  .openapi("WebhookTriggerConfig");

export const AppEventTriggerConfig = z
  .object({
    integration_id: Uuid.openapi({ description: "Connected Composio integration id" }),
    account_id: Uuid.nullable().optional().openapi({
      description: "Optional integration_accounts.id when multiple accounts are connected",
    }),
    toolkit: z
      .string()
      .min(1)
      .max(80)
      .openapi({ description: "Composio toolkit slug (e.g. github, slack, gmail)" }),
    trigger_slug: z
      .string()
      .min(1)
      .max(160)
      .openapi({ description: "Composio trigger slug (e.g. GITHUB_PULL_REQUEST_EVENT)" }),
    trigger_config: z.record(z.string(), z.unknown()).optional(),
  })
  .openapi("AppEventTriggerConfig");

export const CalendarTriggerConfig = z
  .object({
    integration_id: Uuid.openapi({ description: "A connected Google or Outlook calendar" }),
    offset_minutes: z.number().int().min(-1440).max(1440).openapi({
      description:
        "Relative to the event's start (or end, with anchor end); -15 is 15 minutes before",
    }),
    anchor: z.enum(["start", "end"]).optional().openapi({
      description: "What the offset counts from; end is for after a meeting (D-287)",
    }),
    calendar: z.string().max(200).optional(),
    outside_guests: z.boolean().optional(),
    title_match: z.string().max(200).optional(),
    has_video_link: z.boolean().optional(),
  })
  .openapi("CalendarTriggerConfig");

export const MessageTriggerConfig = z
  .object({
    channel_id: Uuid.optional(),
    channel_kind: z
      .enum([
        "telegram",
        "email",
        "sms",
        "slack",
        "whatsapp",
        "messenger",
        "feishu",
        "imessage",
        "teams",
        "discord",
        "linear",
        "jira",
      ])
      .optional(),
    sender: z
      .string()
      .max(300)
      .optional()
      .openapi({ description: "An address or id; *@domain for email" }),
    subject_match: z.string().max(200).optional(),
    text_match: z.string().max(200).optional(),
    to_tag: z
      .string()
      .max(100)
      .optional()
      .openapi({ description: "Hosted mail only: the plus tag it arrived on (ada+shop@)" }),
    allow_unconfirmed: z
      .boolean()
      .optional()
      .openapi({ description: "Hosted mail: also hear senders whose domain didn't confirm them" }),
    include_automatic: z
      .boolean()
      .optional()
      .openapi({ description: "Also hear automatic mail (bounces, out-of-office, lists)" }),
  })
  .openapi("MessageTriggerConfig");

/** Device triggers (D-151): events from the routine creator's own phone or computer. */
export const DeviceTriggerConfig = z
  .object({
    event: z.enum([
      "wake",
      "arrive",
      "leave",
      "leave_now",
      "workout_ended",
      "notification",
      "focus_on",
      "focus_off",
      "file_added",
      "site_opened",
      "download_done",
      "bookmark_added",
    ]),
    site: z.string().trim().min(1).max(253).optional().openapi({
      description:
        "site_opened: a site the person names (wiki.example.com); its subdomains count. Banking, health, password manager and government ID sites are refused",
    }),
    place: z
      .string()
      .trim()
      .min(1)
      .max(60)
      .optional()
      .openapi({ description: "arrive and leave: a named place (Home, Work, Gym)" }),
    app: z
      .string()
      .trim()
      .min(1)
      .max(200)
      .optional()
      .openapi({ description: "notification: the watched app (its name or package id)" }),
    minutes_before: z
      .number()
      .int()
      .min(0)
      .max(120)
      .optional()
      .openapi({ description: "leave_now: extra minutes on top of the travel time (default 5)" }),
    folder: z
      .string()
      .trim()
      .min(1)
      .max(200)
      .optional()
      .openapi({ description: "file_added: a folder the desktop app watches (Downloads)" }),
    pattern: z
      .string()
      .trim()
      .min(1)
      .max(100)
      .optional()
      .openapi({ description: "file_added and download_done: a file name pattern like *.pdf" }),
  })
  .openapi("DeviceTriggerConfig");

export const Routine = z
  .object({
    id: Uuid,
    bot_id: Uuid,
    name: z.string(),
    instructions_md: z.string(),
    schedule_cron: z.string().nullable(),
    timezone: z.string(),
    trigger: RoutineTrigger,
    calendar: CalendarTriggerConfig.nullable().optional(),
    message: MessageTriggerConfig.nullable().optional(),
    device: DeviceTriggerConfig.nullable().optional(),
    app_event: AppEventTriggerConfig.nullable().optional(),
    webhook: WebhookTriggerConfig.nullable().optional(),
    match: z.array(EventMatchRule).max(8).optional(),
    condition_md: z.string().max(500).nullable().optional().openapi({
      description:
        "Optional natural-language filter evaluated by the Decision Model before waking the bot",
    }),
    cooldown_seconds: z.number().int().min(0).max(86400).optional(),
    debounce_seconds: z.number().int().min(0).max(300).optional(),
    ignore_self: z.boolean().optional(),
    trigger_status: z
      .enum(["pending", "active", "error", "removing"])
      .nullable()
      .optional()
      .openapi({
        description: "Subscription health for app_event routines",
      }),
    trigger_error: z.string().nullable().optional(),
    notify: z.boolean(),
    enabled: z.boolean(),
    next_run_at: ts.nullable(),
    last_run_at: ts.nullable(),
    ends_at: ts
      .nullable()
      .optional()
      .openapi({ description: "When it switches itself off for good (D-262)" }),
    max_runs: z
      .number()
      .int()
      .nullable()
      .optional()
      .openapi({ description: "How many runs before it switches itself off (D-262)" }),
    run_count: z
      .number()
      .int()
      .optional()
      .openapi({ description: "Runs that count toward max_runs (manual runs don't)" }),
    browser: z.enum(["computer", "mine", "mine_or_computer"]).optional().openapi({
      description:
        'Where its browser work happens (D-323 C13): "computer" (the bot\'s own), "mine" (your Chrome; waits until it\'s online) or "mine_or_computer"',
    }),
    computer: z.enum(["bot_computer", "my_computer"]).optional().openapi({
      description:
        'Where its computer work happens (computer places): "bot_computer" (the bot\'s own, the default) or "my_computer" (your own computer, when it is on and lets the bot in)',
    }),
    uses_computer: z.boolean().optional().openapi({
      description:
        "Whether its runs may use a computer at all (D-627). Off: no files, shell or computer browser, and no computer is started. Defaults to off for briefs and check-ins, on otherwise",
    }),
    waiting_for_model: z.boolean().optional().openapi({
      description:
        "True when a scheduled run was skipped because Casama's models are off for this plan and no own provider is connected (docs/OWN-KEYS-PLAN.md §3.4)",
    }),
    conversation_id: Uuid.nullable(),
    created_at: ts,
  })
  .openapi("Routine");

export const CreateRoutineRequest = z
  .object({
    bot_id: Uuid,
    name: z.string().trim().min(1).max(120),
    instructions: z.string().min(1).max(20_000),
    trigger: RoutineTrigger.optional(),
    schedule_cron: z
      .string()
      .max(100)
      .optional()
      .openapi({ description: "5-field cron, required for schedule triggers" }),
    run_at: z.iso
      .datetime({ offset: true })
      .optional()
      .openapi({ description: "When a once routine runs (it switches itself off afterwards)" }),
    timezone: z
      .string()
      .max(64)
      .optional()
      .openapi({ description: "IANA timezone; defaults to your profile's" }),
    notify: z.boolean().optional(),
    events: z
      .array(z.string().max(64))
      .max(20)
      .optional()
      .openapi({ description: "GitHub event names to accept" }),
    calendar: CalendarTriggerConfig.optional().openapi({
      description: "Required for calendar_event triggers",
    }),
    message: MessageTriggerConfig.optional().openapi({
      description:
        "Filters for message triggers: an email or chat message that matches starts the routine",
    }),
    device: DeviceTriggerConfig.optional().openapi({
      description: "Required for device triggers: the event on your own phone or computer",
    }),
    app_event: AppEventTriggerConfig.optional().openapi({
      description: "Required for app_event triggers: connected app, account, and trigger slug",
    }),
    webhook: WebhookTriggerConfig.optional().openapi({
      description:
        "Optional webhook provider preset and event allowlist for webhook/github triggers",
    }),
    match: z.array(EventMatchRule).max(8).optional().openapi({
      description: "Deterministic JSON-path payload filters (AND-combined; zero LLM tokens)",
    }),
    condition_md: z.string().trim().min(1).max(500).optional().openapi({
      description: "Optional natural-language filter evaluated by the Decision Model (event_gate)",
    }),
    cooldown_seconds: z.number().int().min(0).max(86400).optional(),
    debounce_seconds: z.number().int().min(0).max(300).optional(),
    ignore_self: z.boolean().optional(),
    ends_at: z.iso.datetime({ offset: true }).optional().openapi({
      description: "Repeating and event routines: switch off for good at this time",
    }),
    max_runs: z.number().int().min(1).max(10_000).optional().openapi({
      description: "Repeating and event routines: switch off for good after this many runs",
    }),
    gallery_id: z.string().min(1).max(100).optional().openapi({
      description:
        "The gallery routine idea this came from, so the workspace sees its updates (D-315)",
    }),
    browser: z.enum(["computer", "mine", "mine_or_computer"]).optional().openapi({
      description:
        'Where its browser work happens (D-323 C13): "computer" (the bot\'s own), "mine" (your Chrome; waits until it\'s online) or "mine_or_computer"',
    }),
    computer: z.enum(["bot_computer", "my_computer"]).optional().openapi({
      description:
        'Where its computer work happens (computer places): "bot_computer" (the bot\'s own, the default) or "my_computer" (your own computer, when it is on and lets the bot in)',
    }),
    uses_computer: z.boolean().optional().openapi({
      description:
        "Whether its runs may use a computer at all (D-627). Off: no files, shell or computer browser, and no computer is started. Defaults to off for briefs and check-ins, on otherwise",
    }),
  })
  .openapi("CreateRoutineRequest");

export const CreatedRoutine = Routine.extend({
  webhook_url: z.string().optional(),
  webhook_secret: z
    .string()
    .optional()
    .openapi({ description: "Shown once; sign requests with HMAC-SHA256" }),
}).openapi("CreatedRoutine");

export const UpdateRoutineRequest = z
  .object({
    name: z.string().trim().min(1).max(120).optional(),
    instructions: z.string().min(1).max(20_000).optional(),
    schedule_cron: z
      .string()
      .max(100)
      .optional()
      .openapi({ description: "A once routine given a cron becomes a repeating one" }),
    run_at: z.iso
      .datetime({ offset: true })
      .optional()
      .openapi({ description: "A repeating routine given run_at becomes a once one" }),
    timezone: z.string().max(64).optional(),
    notify: z.boolean().optional(),
    enabled: z.boolean().optional(),
    ends_at: z.iso
      .datetime({ offset: true })
      .nullable()
      .optional()
      .openapi({ description: "When it switches itself off; null removes the end time" }),
    max_runs: z.number().int().min(1).max(10_000).nullable().optional().openapi({
      description: "Runs left before it switches itself off, counted from now; null removes it",
    }),
    browser: z.enum(["computer", "mine", "mine_or_computer"]).optional().openapi({
      description:
        'Where its browser work happens (D-323 C13): "computer" (the bot\'s own), "mine" (your Chrome; waits until it\'s online) or "mine_or_computer"',
    }),
    computer: z.enum(["bot_computer", "my_computer"]).optional().openapi({
      description:
        'Where its computer work happens (computer places): "bot_computer" (the bot\'s own, the default) or "my_computer" (your own computer, when it is on and lets the bot in)',
    }),
    uses_computer: z.boolean().optional().openapi({
      description:
        "Whether its runs may use a computer at all (D-627). Off: no files, shell or computer browser, and no computer is started. Defaults to off for briefs and check-ins, on otherwise",
    }),
    events: z.array(z.string().max(100)).max(50).nullable().optional(),
    calendar: CalendarTriggerConfig.optional(),
    message: MessageTriggerConfig.optional(),
    device: DeviceTriggerConfig.optional(),
    app_event: AppEventTriggerConfig.optional(),
    webhook: WebhookTriggerConfig.optional(),
    match: z.array(EventMatchRule).max(8).nullable().optional(),
    condition_md: z.string().max(500).nullable().optional(),
    cooldown_seconds: z.number().int().min(0).max(86400).nullable().optional(),
    debounce_seconds: z.number().int().min(0).max(300).nullable().optional(),
    ignore_self: z.boolean().nullable().optional(),
  })
  .openapi("UpdateRoutineRequest");

export const RoutineDeliveryStatus = z
  .enum([
    "started",
    "batched",
    "filtered",
    "gate_skipped",
    "deduped",
    "cooldown",
    "rate_limited",
    "loop_paused",
    "daily_cap",
    "bad_signature",
    "error",
    "dry_run_match",
    "dry_run_skip",
  ])
  .openapi("RoutineDeliveryStatus");

export const RoutineDelivery = z
  .object({
    id: Uuid,
    routine_id: Uuid,
    trigger_type: z.string(),
    event_name: z.string().nullable(),
    status: RoutineDeliveryStatus,
    reason: z.string().nullable(),
    run_id: Uuid.nullable(),
    created_at: ts,
  })
  .openapi("RoutineDelivery");

export const TestRoutineTriggerRequest = z
  .object({
    dry_run: z
      .boolean()
      .optional()
      .openapi({ description: "Default true: test filters & gate without spending a run" }),
    event_name: z.string().max(160).optional(),
    payload: z.record(z.string(), z.unknown()).optional(),
  })
  .openapi("TestRoutineTriggerRequest");

export const TestRoutineTriggerResponse = z
  .object({
    would_fire: z.boolean(),
    status: RoutineDeliveryStatus,
    reason: z.string().nullable().optional(),
    gate_score: z.number().nullable().optional(),
    event_preview: z.string().nullable().optional(),
    run_id: Uuid.nullable().optional(),
  })
  .openapi("TestRoutineTriggerResponse");

export const RotateWebhookSecretResponse = z
  .object({
    webhook_url: z.string(),
    webhook_secret: z.string().openapi({ description: "Shown once; store securely" }),
    provider: WebhookProvider,
  })
  .openapi("RotateWebhookSecretResponse");

export const AvailableAppTrigger = z
  .object({
    integration_id: Uuid,
    toolkit: z.string(),
    app_id: z.string().nullable(),
    app_name: z.string(),
    slug: z.string(),
    label: z.string(),
    description: z.string(),
    default_uses_computer: z.boolean(),
    config_fields: z
      .array(
        z.object({
          name: z.string(),
          label: z.string(),
          required: z.boolean(),
          placeholder: z.string().optional(),
        }),
      )
      .optional(),
    accounts: z
      .array(
        z.object({
          id: Uuid,
          label: z.string().nullable(),
          account_identifier: z.string().nullable(),
          is_default: z.boolean(),
        }),
      )
      .optional(),
  })
  .openapi("AvailableAppTrigger");

export const Template = z
  .object({
    id: z.string(),
    name: z.string(),
    /** The person's name a new bot made from it gets ("Rome"); `name` is its job ("Travel"). */
    bot_name: z.string().optional(),
    description: z.string(),
    autonomy: z.enum(["ask_always", "ask_risky", "autonomous"]),
    skills: z.array(z.string()),
    routines: z.array(z.object({ name: z.string(), schedule_cron: z.string() })),
    /** The persona's standing instructions (system prompt), so the app can show and edit them. */
    persona: z.string().optional(),
    category: z.enum(["work", "research", "build", "create", "life"]).optional(),
    /** Lucide icon name, kebab-case. */
    icon: z.string().optional(),
    /** Suggested cloud mascot name (avatar `mascot:<name>`). */
    mascot: z.string().optional(),
    /** Example first messages. */
    starters: z.array(z.string()).optional(),
    /** Who made it, for starter bots from the open gallery (D-241). Built-in ones have none. */
    author: z
      .object({ name: z.string(), url: z.string().optional(), handle: z.string().optional() })
      .optional(),
    /** Gallery v2 (D-315): what it needs and asks, what it can touch, and how it's used. */
    ...templateGalleryExtras,
  })
  .openapi("Template");

export const TaskStatus = z
  .enum(["todo", "in_progress", "in_review", "blocked", "done"])
  .openapi("TaskStatus");
export const TaskPriority = z
  .enum(["urgent", "high", "medium", "low", "none"])
  .openapi("TaskPriority");

export const Task = z
  .object({
    id: Uuid,
    title: z.string(),
    details_md: z.string(),
    status: TaskStatus,
    priority: TaskPriority,
    assignee_bot_id: Uuid.nullable(),
    assignee_user_id: Uuid.nullable(),
    created_by_bot_id: Uuid.nullable(),
    created_by_user_id: Uuid.nullable(),
    result_md: z.string().nullable(),
    due_at: ts.nullable(),
    labels: z.array(z.string()),
    position: z.number(),
    review_required: z.boolean(),
    project_id: Uuid.nullable().openapi({ description: "Its project" }),
    milestone_id: Uuid.nullable(),
    parent_task_id: Uuid.nullable(),
    conversation_id: Uuid.nullable(),
    comments: z.number().int().openapi({ description: "How many comments the ticket has" }),
    updated_at: ts,
    created_at: ts,
  })
  .openapi("Task");

export const CreateTaskRequest = z
  .object({
    org_id: Uuid,
    title: z.string().trim().min(1).max(300),
    details_md: z.string().max(10_000).optional(),
    status: TaskStatus.optional(),
    priority: TaskPriority.optional(),
    assignee_bot_id: Uuid.nullable()
      .optional()
      .openapi({ description: "The bot starts on it at once" }),
    assignee_user_id: Uuid.nullable().optional(),
    due_at: ts.nullable().optional(),
    labels: z.array(z.string().trim().min(1).max(40)).max(10).optional(),
    review_required: z.boolean().optional(),
  })
  .openapi("CreateTaskRequest");

export const UpdateTaskRequest = CreateTaskRequest.omit({ org_id: true })
  .partial()
  .extend({ position: z.number().optional() })
  .openapi("UpdateTaskRequest");

export const TaskComment = z
  .object({
    id: Uuid,
    task_id: Uuid,
    author_type: z.enum(["user", "bot"]),
    author_user_id: Uuid.nullable(),
    author_bot_id: Uuid.nullable(),
    body_md: z.string(),
    created_at: ts,
  })
  .openapi("TaskComment");

export const CreateTaskCommentRequest = z
  .object({ body_md: z.string().trim().min(1).max(20_000) })
  .openapi("CreateTaskCommentRequest");
