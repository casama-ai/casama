import { z } from "@hono/zod-openapi";
import { Uuid } from "./common.ts";

const ts = z.iso.datetime({ offset: true });

export const AdminOverview = z
  .object({
    version: z.string(),
    users: z.number().int(),
    orgs: z.number().int(),
    bots: z.number().int(),
    runs_24h: z.number().int(),
    failed_runs_24h: z.number().int(),
    cost_24h_usd: z.number(),
    computers_running: z.number().int(),
    devices_online: z.number().int(),
    /**
     * The same counts with team accounts (admin_team_users) included. The top-level users, orgs,
     * bots, runs, failed runs and cost leave team accounts out, as Growth does; missing on older
     * servers, whose top-level numbers include them.
     */
    with_team: z
      .object({
        users: z.number().int(),
        orgs: z.number().int(),
        bots: z.number().int(),
        runs_24h: z.number().int(),
        failed_runs_24h: z.number().int(),
        cost_24h_usd: z.number(),
      })
      .optional()
      .openapi("AdminOverviewWithTeam"),
  })
  .openapi("AdminOverview");

/**
 * What waits for the owner in each admin section, for the console's badges
 * (docs/ADMIN-CONSOLE-REDESIGN-PLAN.md §7). Each count is 0 where the feature is off.
 */
export const AdminAttention = z
  .object({
    open_tickets: z.number().int().openapi({ description: "Support tickets still open" }),
    new_reports: z
      .number()
      .int()
      .openapi({ description: "Content reports nobody has reviewed yet" }),
    waitlist_waiting: z
      .number()
      .int()
      .openapi({ description: "Waitlist entries waiting and not yet queued to be let in" }),
    abuse_24h: z
      .number()
      .int()
      .openapi({ description: "Abuse events in the last 24 hours, unsuspensions left out" }),
    domain_orders_pending: z.number().int().openapi({
      description: "Domain orders that need the owner: approval, a retry, or a stuck refund",
    }),
    failed_runs_24h: z.number().int().openapi({ description: "As in the admin overview" }),
    new_feedback: z
      .number()
      .int()
      .optional()
      .openapi({ description: "Unread in-app feedback items" }),
    draft_testimonials: z
      .number()
      .int()
      .optional()
      .openapi({ description: "Testimonial drafts awaiting owner review" }),
    applied_partners: z
      .number()
      .int()
      .optional()
      .openapi({ description: "Creator partner applications awaiting review" }),
    auto_paused_mail: z
      .number()
      .int()
      .optional()
      .openapi({ description: "Hosted bot mail addresses automatically paused for health" }),
    pending_agent_requests: z
      .number()
      .int()
      .optional()
      .openapi({ description: "Pending admin agent approval requests" }),
  })
  .openapi("AdminAttention");

const MarginTotals = {
  charged_usd: z.number().openapi({ description: "Taken from credits for usage" }),
  charged_tracked_usd: z
    .number()
    .openapi({ description: "The charged part whose cost is known per row (not computers)" }),
  upstream_usd: z.number().openapi({
    description: "What the server paid its providers, fees included, also for waived rows",
  }),
};

/** What usage on the server's keys earned against what it cost, for the instance owner (D-395). */
export const AdminMargin = z
  .object({
    days: z.number().int(),
    ...MarginTotals,
    by_day: z.array(z.object({ date: z.string(), ...MarginTotals })),
    by_kind: z.array(z.object({ kind: z.string(), ...MarginTotals })),
    top_orgs: z.array(
      z.object({
        org_id: Uuid,
        name: z.string(),
        plan_code: z.string().nullable(),
        ...MarginTotals,
      }),
    ),
  })
  .openapi("AdminMargin");

export const AdminUser = z
  .object({
    id: Uuid,
    email: z.string().nullable(),
    created_at: ts,
    last_sign_in_at: ts.nullable(),
    orgs: z.number().int(),
    /** When they last did something themselves (docs/INACTIVE-ACCOUNTS-PLAN.md). */
    last_active_at: ts.nullable().optional(),
    /** Where the inactive-account steps have them. */
    inactivity_state: z
      .enum(["active", "resting", "files_soon", "removal_soon", "removing"])
      .optional(),
    /** An admin keeps this account whatever happens. */
    keep: z.boolean().optional(),
    /** Marked as team: left out of Growth's numbers (D-530). */
    team: z.boolean().optional(),
    /** An instance owner: always counted as team. */
    owner: z.boolean().optional(),
    /** Their best plan across their workspaces (a live one first), and its state. */
    plan_code: z.string().nullable().optional(),
    plan_status: z.string().nullable().optional(),
    /** A live, paid plan in one of their workspaces (not a test purchase, not a comp). */
    paid: z.boolean().optional(),
    /** A plan on trial in one of their workspaces. */
    trial: z.boolean().optional(),
    /** First-touch country, platform and source, and the app version they first opened. */
    country: z.string().nullable().optional(),
    platform: z.string().nullable().optional(),
    source: z.string().nullable().optional(),
    app_version: z.string().nullable().optional(),
    /** What their workspaces' usage cost in the last 30 days. */
    cost_30d_usd: z.number().optional(),
    /** Messages they typed in the last 30 days. */
    messages_30d: z.number().int().optional(),
  })
  .openapi("AdminUser");

export const SetUserTeamRequest = z.object({ team: z.boolean() }).openapi("SetUserTeamRequest");

/** The admin console's Growth section (D-530, docs/ADMIN-GROWTH-PLAN.md). Team accounts left out. */
export const AdminGrowth = z
  .object({
    days: z.number().int(),
    from: z.string(),
    to: z.string(),
    /** Accounts that aren't team. */
    people: z.number().int(),
    /** Team accounts left out of every number. */
    team: z.number().int(),
    new_people: z.number().int(),
    /** People who sent a bot a message in the last day, 7 days, 30 days. */
    active_1d: z.number().int(),
    active_7d: z.number().int(),
    active_30d: z.number().int(),
    /** People who opened the app in the last 7 days. */
    opened_app_7d: z.number().int(),
    /** People who sent a bot a message in the range. Missing on older servers. */
    active_in_range: z.number().int().optional(),
    by_day: z.array(
      z
        .object({
          date: z.string(),
          signups: z.number().int(),
          active_people: z.number().int(),
          typers: z.number().int().optional(),
          messages: z.number().int(),
          runs_chat: z.number().int(),
          runs_routine: z.number().int(),
          runs_channel: z.number().int(),
          runs_voice: z.number().int(),
          runs_other: z.number().int(),
          runs_failed: z.number().int(),
          ttft_p50_ms: z.number().int().nullable(),
          ttft_p90_ms: z.number().int().nullable(),
        })
        .openapi("AdminGrowthDay"),
    ),
    /** Of the people who signed up in the range. */
    first_steps: z
      .object({
        signed_up: z.number().int(),
        opened_app: z.number().int().optional(),
        made_bot: z.number().int(),
        sent_message: z.number().int(),
        first_value: z.number().int(),
        came_back: z.number().int(),
        returned_day2: z.number().int().optional(),
        habit_week: z.number().int().optional(),
        connected_app: z.number().int().optional(),
        used_routine: z.number().int().optional(),
      })
      .openapi("AdminGrowthFirstSteps"),
    /**
     * Weekly signup groups (Monday, UTC). `weeks[n]`: of the people whose week n (days 7n to
     * 7n+6 after their own signup) has started, how many sent a bot a message in it.
     */
    coming_back: z.array(
      z
        .object({
          week: z.string(),
          size: z.number().int(),
          weeks: z.array(
            z
              .object({ eligible: z.number().int(), active: z.number().int() })
              .openapi("AdminGrowthCohortWeek"),
          ),
        })
        .openapi("AdminGrowthCohort"),
    ),
    money: z
      .object({
        paid_subscribers: z.number().int(),
        /** At list price; weekly and yearly plans as a month. */
        monthly_usd: z.number(),
        /** Paid in on every platform (Dodo and both stores), ever, refunds taken off (D-552). */
        lifetime_usd: z.number(),
        /** The same after tax and the store's or Dodo's fee (fees partly estimated). */
        lifetime_net_usd: z.number(),
        new_paid: z.number().int(),
        comp_active: z.number().int(),
        test_active: z.number().int(),
        by_plan: z.array(
          z
            .object({
              plan_code: z.string(),
              subscribers: z.number().int(),
              monthly_usd: z.number().nullable(),
            })
            .openapi("AdminGrowthPlan"),
        ),
        /** Real charges in the period on every platform, refunds taken off (D-552). */
        revenue: z
          .object({
            charges: z.number().int(),
            gross_usd: z.number(),
            net_usd: z.number(),
            refunded_usd: z.number(),
            /** Charges whose net isn't known (a currency other than dollars, no store percentages). */
            unpriced_charges: z.number().int(),
            by_source: z.array(
              z
                .object({
                  source: z.string(),
                  charges: z.number().int(),
                  gross_usd: z.number(),
                  net_usd: z.number(),
                  refunded_usd: z.number(),
                })
                .openapi("AdminGrowthRevenueSource"),
            ),
            by_day: z.array(
              z
                .object({
                  date: z.string(),
                  dodo_usd: z.number(),
                  app_store_usd: z.number(),
                  google_play_usd: z.number(),
                })
                .openapi("AdminGrowthRevenueDay"),
            ),
          })
          .openapi("AdminGrowthRevenue"),
      })
      .openapi("AdminGrowthMoney"),
    failures: z.array(
      z
        .object({ code: z.string(), runs: z.number().int(), message: z.string().nullable() })
        .openapi("AdminGrowthFailure"),
    ),
    /** Failed runs in the range past the top codes in `failures`. Missing on older servers. */
    failures_other: z.number().int().optional(),
    /** Signups in the range by first-touch platform (web, ios, android, macos, …). */
    by_platform: z
      .array(
        z
          .object({ platform: z.string(), signups: z.number().int() })
          .openapi("AdminGrowthPlatform"),
      )
      .optional(),
    /** Signups on platforms past the top 10 in `by_platform`, so the list sums. */
    by_platform_other: z.number().int().optional(),
    /** Signups in the range by first-touch acquisition source (google, casama.ai, direct, …). */
    by_source: z
      .array(
        z.object({ source: z.string(), signups: z.number().int() }).openapi("AdminGrowthSource"),
      )
      .optional(),
    /** Signups from sources past the top 10 in `by_source`, so the list sums. */
    by_source_other: z.number().int().optional(),
    /**
     * People by the language Casama speaks to them in: the one they picked, else their device's,
     * else English (LOCALIZATION-PLAN §6). Team accounts excluded.
     */
    by_language: z
      .array(
        z
          .object({
            language: z.string(),
            name: z.string(),
            people: z.number().int(),
            picked: z.number().int(),
            new_people: z.number().int(),
            returned_day2: z.number().int(),
            active_7d: z.number().int(),
            paying: z.number().int(),
          })
          .openapi("AdminGrowthLanguage"),
      )
      .optional(),
    /** Device languages Casama doesn't speak yet (those people get English), most people first. */
    unserved_languages: z
      .array(
        z
          .object({ language: z.string(), name: z.string(), people: z.number().int() })
          .openapi("AdminGrowthUnservedLanguage"),
      )
      .optional(),
    /**
     * Chat availability in the range (CHAT-RESILIENCE-PLAN §8): minutes the chat canary measured
     * and minutes it failed, per UTC day. Uptime is over measured minutes; null when none were.
     */
    chat_availability: z
      .object({
        uptime: z.number().nullable(),
        checked_minutes: z.number().int(),
        down_minutes: z.number().int(),
        days: z.array(
          z
            .object({
              day: z.string(),
              checked_minutes: z.number().int(),
              down_minutes: z.number().int(),
              uptime: z.number().nullable(),
              worst_ms: z.number().int().nullable(),
            })
            .openapi("AdminGrowthChatDay"),
        ),
      })
      .openapi("AdminGrowthChatAvailability")
      .optional(),
    /** First-party conversion funnel in the range, team accounts excluded (CONVERSION-FUNNEL-PLAN §2.1). */
    conversion: z
      .object({
        hit_limit: z.number().int(),
        saw_paywall: z.number().int(),
        selected_plan: z.number().int(),
        started_checkout: z.number().int(),
        started_trial: z.number().int(),
        paid: z.number().int(),
        /** Unique non-team people with at least one real settled charge (gross_usd > 0, non-sandbox) in range (D-702). */
        settled_paid_users: z.number().int().optional(),
        /** Settled payers / new sign-ups in range (0..1; null when 0 sign-ups). */
        settled_conversion_rate: z.number().nullable().optional(),
        /** Matured trials (>= 8 days old) in range that produced a settled charge (0..1; null when 0 matured). */
        trial_survival_rate: z.number().nullable().optional(),
        /** Unique Free workspaces that received a lazy daily refill in range (D-702). */
        daily_refill_users: z.number().int().optional(),
        by_source: z.array(
          z
            .object({
              source: z.string(),
              views: z.number().int(),
              checkouts: z.number().int(),
            })
            .openapi("AdminGrowthPaywallSource"),
        ),
        connection_failures: z.array(
          z
            .object({ detail: z.string(), count: z.number().int() })
            .openapi("AdminGrowthConnectionFailure"),
        ),
        /** Paywall sources past the top 20 in `by_source`, summed. Missing on older servers. */
        by_source_other: z
          .object({ views: z.number().int(), checkouts: z.number().int() })
          .optional()
          .openapi("AdminGrowthPaywallOther"),
        /** Connection failures past the top 8 in `connection_failures`. */
        connection_failures_other: z.number().int().optional(),
      })
      .openapi("AdminGrowthConversion")
      .optional(),
  })
  .openapi("AdminGrowth");

export const AdminLivePlatform = z
  .object({
    platform: z.string(),
    users: z.number().int(),
  })
  .openapi("AdminLivePlatform");

export const AdminLiveCountry = z
  .object({
    country: z.string(),
    users: z.number().int(),
  })
  .openapi("AdminLiveCountry");

/** Google Analytics 4 realtime report for the admin Growth Live tile (D-533). */
export const AdminLiveGa4 = z
  .object({
    configured: z.boolean(),
    error: z.string().nullable(),
    /** Active users in the last 30 minutes (deduplicated). */
    active_users: z.number().int(),
    /** Active users in the last 5 minutes (deduplicated). */
    active_users_5m: z.number().int(),
    by_platform: z.array(AdminLivePlatform),
    by_country: z.array(AdminLiveCountry),
    /** Per-minute active users across the last 30 minutes, oldest (29m ago) first. */
    by_minute: z.array(z.number().int()),
    fetched_at: ts,
    cached: z.boolean(),
  })
  .openapi("AdminLiveGa4");

export const AdminLivePerson = z
  .object({
    user_id: Uuid,
    display_name: z.string().nullable(),
    email: z.string().nullable(),
    platform: z.string(),
    in_chat: z.boolean(),
    devices: z.number().int(),
    last_seen_at: ts,
    online_since: ts.nullable(),
    /** True when the person is an instance owner or marked as team (returned with include_team=true). */
    team: z.boolean().optional(),
  })
  .openapi("AdminLivePerson");

/** Signed-in users online right now from our own chat_focus presence table (D-533). */
export const AdminLiveOnline = z
  .object({
    window_seconds: z.number().int(),
    /** Distinct non-team people online in the window. */
    online_now: z.number().int(),
    /** Subset of online_now who currently have a chat open on screen. */
    in_chat: z.number().int(),
    /** Team and owner accounts currently online (left out of online_now). */
    team_online: z.number().int(),
    by_platform: z.array(AdminLivePlatform),
    /** First 50 online non-team people, most recently active first. */
    people: z.array(AdminLivePerson),
    fetched_at: ts,
  })
  .openapi("AdminLiveOnline");

const StepMode = z.enum(["off", "report", "on"]).openapi("InactivityStepMode");

/** Each inactive-account step's mode (docs/INACTIVE-ACCOUNTS-PLAN.md §3 decision 19). */
export const InactivitySettings = z
  .object({
    rest: StepMode,
    files: StepMode,
    removal: StepMode,
    unconfirmed: StepMode,
    /** When every account was emailed the rule; `on` takes effect 14 days later. */
    announced_at: ts.nullable(),
  })
  .openapi("InactivitySettings");

export const SetInactivityRequest = z
  .object({
    rest: StepMode.optional(),
    files: StepMode.optional(),
    removal: StepMode.optional(),
    unconfirmed: StepMode.optional(),
  })
  .openapi("SetInactivityRequest");

/** What the last daily run did, or would have done for steps in report mode. */
export const InactivityReport = z
  .object({
    ran_at: ts,
    modes: z.object({ rest: StepMode, files: StepMode, removal: StepMode, unconfirmed: StepMode }),
    resting: z.number().int(),
    files_warned: z.number().int(),
    files_removed: z.number().int(),
    files_bytes: z.number(),
    removal_warned: z.number().int(),
    removals_scheduled: z.number().int(),
    unconfirmed: z.number().int(),
    resting_now: z.number().int(),
    removals_pending: z.number().int(),
  })
  .openapi("InactivityReport");

export const AdminInactivity = z
  .object({
    settings: InactivitySettings,
    /** The modes in force now: `on` reads as `report` until 14 days after the announcement. */
    effective: z.object({
      rest: StepMode,
      files: StepMode,
      removal: StepMode,
      unconfirmed: StepMode,
    }),
    report: InactivityReport.nullable(),
  })
  .openapi("AdminInactivity");

export const SetUserKeepRequest = z
  .object({ keep: z.boolean(), note: z.string().trim().max(500).optional() })
  .openapi("SetUserKeepRequest");

export const WipeUserRequest = z
  .object({
    confirm_email: z.string().trim().min(1).max(320),
    reset_eligibility: z.boolean().optional(),
    allow_paid: z.boolean().optional(),
  })
  .openapi("WipeUserRequest");

export const WipeUserResult = z
  .object({
    email: z.string().nullable(),
    orgs_deleted: z.number().int(),
    bots_deleted: z.number().int(),
    computers_deleted: z.number().int(),
    reset_eligibility: z.boolean(),
    store_plans: z.array(z.object({ source: z.string(), plan: z.string() })),
  })
  .openapi("WipeUserResult");

export const AdminOrg = z
  .object({
    id: Uuid,
    name: z.string(),
    plan_code: z.string().nullable(),
    limits: z.record(z.string(), z.number()),
    members: z.number().int(),
    bots: z.number().int(),
    cost_30d_usd: z.number(),
    suspended_at: z.string().nullable().optional(),
    suspended_reason: z.string().nullable().optional(),
    // Made by a team account (`admin_team_users`), so its spend isn't a customer's.
    team: z.boolean().optional(),
    created_at: z.string().optional(),
  })
  .openapi("AdminOrg");

export const SuspendOrgRequest = z
  .object({
    reason: z.string().trim().min(1).max(500),
    notify: z.boolean().optional().openapi({
      description:
        "Email the workspace's owners and admins that it is suspended (default true). The reason stays internal.",
    }),
  })
  .openapi("SuspendOrgRequest");

export const AbuseEvent = z
  .object({
    id: Uuid,
    org_id: Uuid.nullable(),
    org_name: z.string().nullable(),
    computer_id: Uuid.nullable(),
    kind: z.string(),
    action: z.string(),
    detail: z.record(z.string(), z.unknown()),
    created_at: z.string(),
  })
  .openapi("AbuseEvent");

export const AbuseCluster = z
  .object({
    id: Uuid,
    signal_kind: z.string(),
    label: z.string().nullable(),
    account_count: z.number().int(),
    free_spend_usd: z.number(),
    referral_usd: z.number(),
    status: z.enum(["open", "allowed", "held", "suspended"]),
    /** Held by the hourly detector, not by an admin (D-661). Older servers leave it out. */
    auto_held: z.boolean().optional(),
    created_at: z.string(),
    updated_at: z.string(),
  })
  .openapi("AbuseCluster");

export const AbuseClusterAccount = z
  .object({
    user_id: Uuid,
    email: z.string().nullable(),
    display_name: z.string().nullable(),
    provider: z.string().nullable(),
    plan: z.string().nullable(),
    suspended: z.boolean(),
    free_spend_usd: z.number(),
    granted_usd: z.number(),
    withheld_count: z.number().int(),
    created_at: z.string(),
    last_seen_at: z.string(),
  })
  .openapi("AbuseClusterAccount");

export const AbuseClusterAccountsResponse = z
  .object({
    cluster: AbuseCluster,
    items: z.array(AbuseClusterAccount),
  })
  .openapi("AbuseClusterAccountsResponse");

export const AbuseClusterActionRequest = z
  .object({
    action: z.enum(["allow", "hold_free", "suspend"]),
    note: z.string().trim().max(300).optional(),
    notify: z.boolean().optional().openapi({
      description:
        "Email the affected people about a hold or suspension (default false: a quiet action).",
    }),
  })
  .openapi("AbuseClusterActionRequest");

export const AbuseOverride = z
  .object({
    id: Uuid,
    kind: z.enum(["allow_domain", "allow_user", "block_domain", "hold_user_free"]),
    target: z.string(),
    cap: z.number().int().nullable(),
    note: z.string().nullable(),
    created_at: z.string(),
  })
  .openapi("AbuseOverride");

export const CreateAbuseOverrideRequest = z
  .object({
    kind: z.enum(["allow_domain", "allow_user", "block_domain", "hold_user_free"]),
    target: z.string().trim().min(1).max(200),
    cap: z.number().int().min(0).max(10000).nullable().optional(),
    note: z.string().trim().max(300).optional(),
  })
  .openapi("CreateAbuseOverrideRequest");

const AbuseRuleMode = z.enum(["off", "shadow", "enforce"]);

export const AntiAbuseSettings = z
  .object({
    disposable_signup: z.enum(["off", "enforce"]),
    inbox_dedupe: AbuseRuleMode,
    oauth_sub_dedupe: AbuseRuleMode,
    custom_domain_mode: AbuseRuleMode,
    custom_domain_free_cap: z.number().int().min(0).max(100),
    alias_domain_mode: AbuseRuleMode,
    device_dedupe_mode: AbuseRuleMode,
    device_free_cap: z.number().int().min(1).max(20),
    ip_velocity_mode: AbuseRuleMode,
    ip_24h_free_cap: z.number().int().min(1).max(100),
    subnet_24h_free_cap: z.number().int().min(1).max(200),
    referral_guard_mode: AbuseRuleMode,
    /** D-661; optional so the app still reads a server from before it. */
    cluster_auto_hold_mode: AbuseRuleMode.optional(),
    cluster_auto_hold_min_accounts: z.number().int().min(2).max(20).optional(),
  })
  .openapi("AntiAbuseSettings");

export const SetOrgLimitsRequest = z
  .object({
    limits: z.record(z.string(), z.number().min(0)).openapi({
      description: "For example {max_bots, max_computers, monthly_usd}; replaces the org's limits",
    }),
  })
  .openapi("SetOrgLimitsRequest");

/** One hosted bot address with its recent sending health, for the instance owner. */
export const AdminMailAddress = z
  .object({
    id: Uuid,
    address: z.string(),
    org_id: Uuid.nullable(),
    org_name: z.string(),
    bot_id: Uuid.nullable(),
    bot_name: z.string(),
    status: z.enum(["active", "paused", "retired"]),
    auto_paused: z.boolean(),
    /** The address's whole workspace has its bot email paused for bounces or spam reports (D-551). */
    workspace_paused: z.boolean().optional(),
    /** Why, when it is. */
    workspace_pause_reason: z.string().nullable().optional(),
    sent_30d: z.number().int(),
    bounced_30d: z.number().int(),
    complained_30d: z.number().int(),
    created_at: z.string(),
  })
  .openapi("AdminMailAddress");

/** A workspace whose bot email was resumed by the instance owner (D-551). */
export const ResumeWorkspaceMailResponse = z
  .object({
    org_id: Uuid,
    /** False when it wasn't paused. */
    resumed: z.boolean(),
  })
  .openapi("ResumeWorkspaceMailResponse");

export const SetMailAddressStatusRequest = z
  .object({ status: z.enum(["active", "paused"]) })
  .openapi("SetMailAddressStatusRequest");

/** The owner's admin PIN (D-452): whether one is set; the PIN itself never leaves the server. */
export const AdminPinState = z
  .object({
    set: z.boolean(),
    /** Turned off after too many wrong PINs in a row; set a new one. */
    disabled: z.boolean(),
    tries_left: z.number().int(),
  })
  .openapi("AdminPinState");

export const SetAdminPinRequest = z
  .object({ pin: z.string().regex(/^\d{6}$/) })
  .openapi("SetAdminPinRequest");

export const AdminPasskeyCheckRequest = z
  .object({
    /** The access token of the passkey sign-in the app made on the side, as proof. */
    token: z.string().min(1).max(8192),
  })
  .openapi("AdminPasskeyCheckRequest");

export const AdminPinCheckRequest = z
  .object({ pin: z.string().min(1).max(12) })
  .openapi("AdminPinCheckRequest");

/** A device whose secure hardware key confirms the owner with the screen lock (D-453). */
export const AdminDeviceKey = z
  .object({
    id: Uuid,
    name: z.string(),
    created_at: z.string().datetime({ offset: true }),
    last_used_at: z.string().datetime({ offset: true }).nullable(),
    /** `full`: a phone, the whole check. `read`: an agent's key, admin reads only (D-598). */
    scope: z.enum(["full", "read"]),
  })
  .openapi("AdminDeviceKey");

export const AdminDeviceKeyList = z
  .object({ items: z.array(AdminDeviceKey) })
  .openapi("AdminDeviceKeyList");

export const AddAdminDeviceKeyRequest = z
  .object({
    name: z.string().min(1).max(80),
    /** EC P-256 SubjectPublicKeyInfo, DER, base64. */
    public_key: z.string().min(80).max(400),
    /** `read` for an agent's key (D-598); a phone's is `full`. */
    scope: z.enum(["full", "read"]).optional(),
  })
  .openapi("AddAdminDeviceKeyRequest");

export const AdminDeviceChallengeRequest = z
  .object({ key_id: Uuid })
  .openapi("AdminDeviceChallengeRequest");

export const AdminDeviceChallenge = z
  .object({
    challenge_id: Uuid,
    /** Sign `casama-admin-check:<challenge>` (UTF-8) with the device's key, ECDSA SHA-256. */
    challenge: z.string(),
  })
  .openapi("AdminDeviceChallenge");

export const AdminDeviceCheckRequest = z
  .object({ challenge_id: Uuid, signature: z.string().min(1).max(512) })
  .openapi("AdminDeviceCheckRequest");

/** An agent's request for admin changes, answered by the owner on the phone (D-598). */
export const AdminAgentRequest = z
  .object({
    id: Uuid,
    key_id: Uuid,
    /** The agent key's name, such as "Agent · Oliver's MacBook". */
    key_name: z.string(),
    reason: z.string(),
    /** How long the grant lasts once approved. */
    minutes: z.number().int(),
    /** `ended` once a grant's time is up, Stop was pressed or the agent finished. */
    status: z.enum(["pending", "approved", "denied", "expired", "ended"]),
    created_at: z.string().datetime({ offset: true }),
    /** When a pending request stops waiting. */
    expires_at: z.string().datetime({ offset: true }),
    answered_at: z.string().datetime({ offset: true }).nullable(),
    /** When an approved grant ends. */
    valid_until: z.string().datetime({ offset: true }).nullable(),
    ended_at: z.string().datetime({ offset: true }).nullable(),
    /** Admin changes made under this grant. */
    changes: z.number().int(),
  })
  .openapi("AdminAgentRequest");

export const AskAdminAgentRequest = z
  .object({
    reason: z.string().min(1).max(300),
    /** 10 by default, 30 at most. */
    minutes: z.number().int().min(1).max(30).optional(),
  })
  .openapi("AskAdminAgentRequest");

/** One line of what agents did in the admin console (D-598). */
export const AdminAgentLogEntry = z
  .object({
    at: z.string().datetime({ offset: true }),
    /** `read`, `change`, `asked`, `approved`, `denied` or `ended`. */
    action: z.string(),
    key_name: z.string().nullable(),
    method: z.string().nullable(),
    path: z.string().nullable(),
    status: z.number().int().nullable(),
  })
  .openapi("AdminAgentLogEntry");

export const AdminAgentRequestList = z
  .object({
    items: z.array(AdminAgentRequest),
    log: z.array(AdminAgentLogEntry),
    /** Every agent request and log line kept, past the ones returned. */
    total: z.number().int().optional(),
    log_total: z.number().int().optional(),
  })
  .openapi("AdminAgentRequestList");

/** A passkey or PIN check recorded on this sign-in session (D-452). */
export const AdminCheck = z
  .object({ verified_at: z.string().datetime({ offset: true }) })
  .openapi("AdminCheck");

export const AdminMailReservedNames = z
  .object({ names: z.array(z.string()) })
  .openapi("AdminMailReservedNames");

export const AdminService = z
  .object({
    name: z.string(),
    configured: z.boolean(),
    healthy: z.boolean().nullable(),
    detail: z.string(),
  })
  .openapi("AdminService");

export const UpdateNotice = z
  .object({
    current: z.string(),
    latest: z.string().nullable(),
    update_available: z.boolean(),
    url: z.string().nullable(),
  })
  .openapi("UpdateNotice");

/** How apps without their own sign-in connect (D-173), set from the admin console. */
export const ConnectionSettings = z
  .object({
    composio: z.enum(["server", "own"]).openapi({
      description:
        "server: through this server's Composio account (one click). own: people use their own Composio, Pipedream or Zapier accounts.",
    }),
    google: z.enum(["composio", "direct"]).openapi({
      description:
        "Google's apps. composio: through this server's Composio account whenever it has one (the default; Google's own MCP servers need Developer Preview enrollment, D-166). direct: Google's own MCP servers with GOOGLE_OAUTH_CLIENT_ID. Casama Cloud always uses Composio.",
    }),
    composio_key: z
      .boolean()
      .openapi({ description: "Whether this server has a Composio key (COMPOSIO_API_KEY)." }),
    google_direct_available: z.boolean().openapi({
      description:
        "Whether Google's own servers can be chosen: this server has a Google client (GOOGLE_OAUTH_CLIENT_ID) and isn't Casama Cloud.",
    }),
  })
  .openapi("ConnectionSettings");

/** Either field may be left out to keep its current value. */
export const SetConnectionSettingsRequest = z
  .object({
    composio: z.enum(["server", "own"]).optional(),
    google: z.enum(["composio", "direct"]).optional(),
  })
  .openapi("SetConnectionSettingsRequest");

const modelId = z.string().trim().min(1).max(200);

/** The models Casama Cloud runs. People cannot change them; the instance owner can (D-188). */
export const CloudModels = z
  .object({
    chat: modelId.openapi({ description: "OpenRouter model for chat on Casama's key." }),
    background: modelId.openapi({
      description: "OpenRouter model for summaries, memory and briefs.",
    }),
    image: modelId.openapi({ description: "OpenRouter image model." }),
    image_resolution: z.enum(["1K", "2K", "4K"]),
    live: modelId.openapi({ description: "Gemini Live model for calls." }),
    tts: modelId.openapi({
      description:
        "OpenRouter text-to-speech model for read aloud (google/gemini-3.8-flash-lite-tts).",
    }),
    stt: modelId.openapi({
      description: "OpenRouter transcription model for dictation (openai/whisper-large-v3-turbo).",
    }),
    embedding: modelId.openapi({ description: "OpenAI embedding model." }),
    video: modelId.openapi({
      description: "OpenRouter video model (google/gemini-omni-1.2-flash).",
    }),
  })
  .openapi("CloudModels");

const decisionMode = z.enum(["off", "shadow", "on"]);
const prob = z.number().min(0).max(1);
const steps = z.number().int().min(1).max(100);

/**
 * Decision models (D-454): which model answers, which are compared in shadow, and per use off,
 * shadow (asked and logged, never acted on) or on, with its thresholds. Owner only.
 */
export const DecisionSettings = z
  .object({
    model: z.string().trim().max(200).openapi({
      description:
        "OpenRouter decision model for uses that are on (pinned, e.g. typesafe/jev-1.14). Empty: nothing acts.",
    }),
    shadow_models: z.array(z.string().trim().min(1).max(200)).max(5),
    timeout_ms: z.number().int().min(200).max(5000),
    uses: z.object({
      scan_gate: z.object({ mode: decisionMode, skip_below: prob, max_skips_in_row: steps }),
      reply_check: z.object({
        mode: decisionMode,
        flag_above: prob,
        memory_skip_below: prob,
        correction_above: prob,
      }),
      push_score: z.object({ mode: decisionMode, hold_below: prob }),
      tool_gate: z.object({ mode: decisionMode, ask_below: prob }),
      long_run: z.object({
        mode: decisionMode,
        repeating_above: prob,
        first_step: steps,
        every: steps,
      }),
      effort: z.object({ mode: decisionMode, quick_above: prob }),
      watcher_gate: z.object({ mode: decisionMode, skip_below: prob }),
      event_gate: z.object({ mode: decisionMode, skip_below: prob }).optional(),
    }),
  })
  .openapi("DecisionSettings");

/** How one signal of one model did against what really happened, at each threshold. */
export const DecisionSignalResult = z
  .object({
    use: z.string(),
    signal: z
      .string()
      .openapi({ description: "What is measured, e.g. scan_gate or reply_check:memory" }),
    model: z.string(),
    rows: z.number().int(),
    answered: z.number().int(),
    errors: z.number().int(),
    latency_p50_ms: z.number(),
    latency_p95_ms: z.number(),
    cost_usd: z.number(),
    labelled: z.number().int(),
    positives: z.number().int().openapi({
      description: "Labelled rows where the thing happened (a find, a flag, an accept)",
    }),
    thresholds: z.array(
      z.object({
        threshold: z.number(),
        acted: z.number().int().openapi({ description: "Answered rows the code would act on" }),
        acted_positive: z.number().int(),
        acted_negative: z.number().int(),
        acted_severe: z
          .number()
          .int()
          .openapi({ description: "scan_gate: skipped scans whose suggestion was accepted" }),
      }),
    ),
  })
  .openapi("DecisionSignalResult");

export const DecisionResults = z
  .object({ days: z.number().int(), items: z.array(DecisionSignalResult) })
  .openapi("DecisionResults");

/** A plan as the instance owner edits it (D-244). */
export const AdminPlan = z
  .object({
    code: z.string(),
    name: z.string(),
    interval: z.enum(["none", "week", "month", "year"]),
    active: z.boolean(),
    sort: z.number().int(),
    price_label: z.string().nullable(),
    limits: z.record(z.string(), z.number()),
    credit_gate: z.boolean().openapi({
      description: "Runs on Casama's keys stop when the workspace's credits run out",
    }),
    store_product_ids: z.record(z.string(), z.string()),
    dodo_product_id: z.string().nullable(),
    paywall_default: z.boolean().openapi({
      description:
        "The paywall opens on this plan: its tier for a Free workspace, its period for everyone",
    }),
    paywall_popular: z.boolean().openapi({ description: 'Marked "Most popular" on the paywall' }),
    workspaces: z.number().int().openapi({ description: "Workspaces on this plan now" }),
    /** Live subscriptions on this plan, split (docs/ADMIN-VISIBILITY-PLAN.md §4 item 1). */
    paying: z.number().int().optional(),
    trialing: z.number().int().optional(),
    comped: z.number().int().optional().openapi({ description: "Free plans given by the owner" }),
    test: z.number().int().optional().openapi({ description: "Test purchases" }),
    mrr_usd: z.number().nullable().optional(),
  })
  .openapi("AdminPlan");

export const AdminCreditPack = z
  .object({
    code: z.string(),
    name: z.string(),
    credits_usd: z.number(),
    active: z.boolean(),
    price_label: z.string().nullable(),
    store_product_ids: z.record(z.string(), z.string()),
    dodo_product_id: z.string().nullable(),
  })
  .openapi("AdminCreditPack");

export const BillingSettings = z
  .object({
    markup: z.number().min(1).openapi({
      description: "Multiplier on what Casama pays for usage on its own keys (1.3 = 30% over cost)",
    }),
  })
  .openapi("BillingSettings");

export const AdminPricing = z
  .object({
    billing_enabled: z.boolean(),
    plans: z.array(AdminPlan),
    packs: z.array(AdminCreditPack),
    settings: BillingSettings,
  })
  .openapi("AdminPricing");

const productIds = z.record(z.string(), z.string().min(1).max(200));

export const SavePlanRequest = z
  .object({
    name: z.string().min(1).max(80).optional(),
    interval: z.enum(["none", "week", "month", "year"]).optional(),
    active: z.boolean().optional(),
    sort: z.number().int().optional(),
    price_label: z.string().max(80).nullable().optional(),
    limits: z.record(z.string(), z.number().min(0)).optional().openapi({
      description: "Replaces the plan's limits; every workspace on the plan gets them right away",
    }),
    credit_gate: z.boolean().optional(),
    store_product_ids: productIds.optional(),
    dodo_product_id: z.string().max(200).nullable().optional(),
    paywall_default: z.boolean().optional().openapi({
      description: "Open the paywall on this plan; turning it on turns it off on every other plan",
    }),
    paywall_popular: z.boolean().optional(),
  })
  .openapi("SavePlanRequest");

export const SaveCreditPackRequest = z
  .object({
    name: z.string().min(1).max(80).optional(),
    credits_usd: z.number().positive().max(10000).optional(),
    active: z.boolean().optional(),
    price_label: z.string().max(80).nullable().optional(),
    store_product_ids: productIds.optional(),
    dodo_product_id: z.string().max(200).nullable().optional(),
  })
  .openapi("SaveCreditPackRequest");

const AlertKind = z.enum(["early_warning", "capacity_full", "low_memory", "disk"]);

/** The capacity alarm (D-601): repeat pushes to the owners while computers are close to full. */
export const CapacityAlarm = z
  .object({
    level: z.number().int().openapi({
      description:
        "0 = no alarm; 70, 80, 90 or 95 = percent of the memory budget; 100 = full (a start refused or the host low on memory)",
    }),
    started_at: z.string().nullable(),
    level_since: z.string().nullable(),
    last_push_at: z.string().nullable(),
    snoozed_until: z.string().nullable(),
    ended_at: z.string().nullable(),
  })
  .openapi("CapacityAlarm");

export const SnoozeCapacityAlarmRequest = z
  .object({
    minutes: z
      .union([z.literal(60), z.literal(120)])
      .openapi({ description: '60 = snooze an hour; 120 = "I\'m upgrading"' }),
  })
  .openapi("SnoozeCapacityAlarmRequest");

/** A cloud computer provider's alarm (PROVIDER-MONITORING-PLAN): like CapacityAlarm, per provider. */
export const ProviderAlarm = z
  .object({
    level: z.number().int().openapi({
      description:
        "0 = no alarm; 70, 80, 90 or 95 = percent of its fullest start quota or machines; 100 = refusing starts",
    }),
    started_at: z.string().nullable(),
    last_push_at: z.string().nullable(),
    snoozed_until: z.string().nullable(),
    ended_at: z.string().nullable(),
  })
  .openapi("ProviderAlarm");

/** A cloud computer provider (InstaBox): quota use, credit, refused starts and start times. */
export const ProviderCapacity = z
  .object({
    provider: z.string(),
    name: z.string(),
    latest: z
      .object({
        at: z.string(),
        tier: z.string().nullable(),
        running: z.number().int().nullable(),
        machines: z.number().int().nullable(),
        machines_max: z.number().int().nullable(),
        starts_hour_used: z.number().int().nullable(),
        starts_hour_max: z.number().int().nullable(),
        starts_day_used: z.number().int().nullable(),
        starts_day_max: z.number().int().nullable(),
        extra_starts_allowed: z.boolean().nullable(),
        cost_usd: z.number().nullable(),
        credit_remaining_usd: z.number().nullable(),
      })
      .nullable(),
    alarm: ProviderAlarm,
    refusals_24h: z.array(
      z.object({ reason: z.string(), result: z.string(), count: z.number().int() }),
    ),
    refusals_7d: z.number().int(),
    start_times_7d: z.array(
      z.object({
        provider: z.string(),
        count: z.number().int(),
        p50_ms: z.number().int(),
        p90_ms: z.number().int(),
      }),
    ),
    days: z.array(
      z.object({
        day: z.string(),
        peak_hour_pct: z.number().int().nullable(),
        peak_day_pct: z.number().int().nullable(),
      }),
    ),
  })
  .openapi("ProviderCapacity");

/** How full the server is and when it runs out of room for computers (D-252). */
export const ServerCapacity = z
  .object({
    budget_mb: z.number().int().openapi({
      description: "Memory hosted computers may use (COMPUTER_HOST_MEMORY_GB); 0 = none set",
    }),
    latest: z
      .object({
        at: z.string(),
        mem_total_mb: z.number().int(),
        mem_available_mb: z.number().int(),
        load1: z.number(),
        cpus: z.number().int(),
        disk_used_pct: z.number().nullable(),
        computers_running: z.number().int(),
        computers_mem_mb: z.number().int(),
      })
      .nullable(),
    days: z.array(
      z.object({
        day: z.string(),
        peak_computers_mem_mb: z.number().int(),
        peak_computers: z.number().int(),
        min_available_mb: z.number().int(),
        peak_load1: z.number(),
      }),
    ),
    refusals_30d: z.number().int(),
    full_in_weeks: z
      .number()
      .nullable()
      .openapi({ description: "Weeks until daily peaks reach the budget at the 30-day trend" }),
    alerts: z.array(z.object({ kind: AlertKind, day: z.string(), body: z.string() })),
    alarm: CapacityAlarm.optional().openapi({ description: "Missing on servers before D-601" }),
    computer_metrics: z
      .object({
        wake_times: z.array(
          z.object({
            mode: z.string(),
            count: z.number().int(),
            p50_ms: z.number().int(),
            p90_ms: z.number().int(),
          }),
        ),
        browser_ooms_7d: z.number().int(),
        wakes_by_caller_7d: z.array(z.object({ caller: z.string(), count: z.number().int() })),
        shell_programs_7d: z.array(z.object({ program: z.string(), count: z.number().int() })),
        job_boxes_7d: z.object({
          count: z.number().int(),
          p50_ms: z.number().int().nullable(),
          p90_ms: z.number().int().nullable(),
        }),
      })
      .optional()
      .openapi({ description: "Wake timings, OOM kills, shell programs, and job-box stats (7d)" }),
    providers: z.array(ProviderCapacity).optional().openapi({
      description: "Cloud computer providers in use (InstaBox); missing on older servers",
    }),
    queues: z
      .array(
        z
          .object({
            queue: z
              .string()
              .openapi({ description: "Worker queue name (runs, …); none = not queued" }),
            enqueued: z.number().int().openapi({ description: "Waiting for a worker" }),
            running: z.number().int().openapi({ description: "Started and not finished" }),
            oldest_wait_s: z
              .number()
              .int()
              .nullable()
              .openapi({ description: "How long the oldest waiting job has waited, in seconds" }),
          })
          .openapi("WorkerQueue"),
      )
      .optional()
      .openapi({ description: "Worker job backlog by queue; missing on older servers" }),
  })
  .openapi("ServerCapacity");

/** One window of chat model speed on the server's model key (FAST-BOTS-PLAN Phase 1). */
export const ModelSpeedWindow = z
  .object({
    calls: z.number().int(),
    ttft_p50_ms: z.number().int().nullable().openapi({ description: "Median time to first token" }),
    ttft_p90_ms: z.number().int().nullable(),
    model_p50_ms: z
      .number()
      .int()
      .nullable()
      .openapi({ description: "Median whole model call, request to finish" }),
    model_p90_ms: z.number().int().nullable(),
    cache_hit_rate: z
      .number()
      .nullable()
      .openapi({ description: "Cached share of the prompt tokens, 0-1; null without calls" }),
  })
  .openapi("ModelSpeedWindow");

/**
 * How fast chat replies start (FAST-BOTS-PLAN Phase 1): chat calls a person waited on, on the
 * server's model key, by window and by the OpenRouter host that served them, and the hosts the
 * provider guard is skipping now.
 */
export const ModelSpeed = z
  .object({
    slow_ms: z.number().int().openapi({ description: "The alarm line for the median first token" }),
    hour: ModelSpeedWindow,
    day: ModelSpeedWindow,
    providers: z.array(
      z.object({
        provider: z.string().openapi({ description: "The host's name as OpenRouter gives it" }),
        slug: z.string(),
        calls_1h: z.number().int(),
        ttft_p50_1h_ms: z.number().int().nullable(),
        calls_1d: z.number().int(),
        ttft_p50_1d_ms: z.number().int().nullable(),
      }),
    ),
    by_day: z
      .array(
        z
          .object({
            day: z.string(),
            calls: z.number().int(),
            ttft_p50_ms: z.number().int().nullable(),
            ttft_p90_ms: z.number().int().nullable(),
            model_p50_ms: z.number().int().nullable(),
            model_p90_ms: z.number().int().nullable(),
            cache_hit_rate: z.number().nullable(),
          })
          .openapi("ModelSpeedDay"),
      )
      .optional()
      .openapi({ description: "The last 30 UTC days, oldest first; missing on older servers" }),
    ignored: z.array(
      z.object({
        provider: z.string().openapi({ description: "OpenRouter slug" }),
        since: z.string(),
        until: z.string(),
        p50_ttft_ms: z.number().int(),
        window_calls: z.number().int(),
        strikes: z.number().int().openapi({ description: "Times skipped today (UTC)" }),
      }),
    ),
  })
  .openapi("ModelSpeed");

/** A public link someone reported (D-281). */
export const ReportedCreation = z
  .object({
    id: Uuid,
    org_id: Uuid,
    org_name: z.string(),
    title: z.string(),
    kind: z.string(),
    reports: z.number().int(),
    reporters: z.number().int(),
    last_reason: z.string(),
    taken_down: z.boolean(),
    last_reported_at: z.iso.datetime({ offset: true }),
    /** Held by the phishing and malware check: visitors see "under review" (D-550). */
    held: z.boolean().optional(),
    /** What the check saw, in words, while it is held. */
    held_reason: z.string().nullable().optional(),
    /** Active site hostname (e.g. name.casama.page) when the reported link is a site. */
    site_host: z.string().nullable().optional(),
  })
  .openapi("ReportedCreation");

/** The admin bot (D-435): one of the owner's bots that may propose admin actions in their chat. */
export const AdminBotSetting = z
  .object({
    enabled: z.boolean(),
    bot_id: z.uuid().nullable().openapi({
      description:
        "The bot. It must be in a workspace whose every member is an instance owner (INSTANCE_ADMIN_EMAILS).",
    }),
    available: z.boolean().openapi({
      description: "False when INSTANCE_ADMIN_EMAILS isn't set: the admin bot can't be used.",
    }),
  })
  .openapi("AdminBotSetting");

export const SetAdminBotRequest = z
  .object({ enabled: z.boolean(), bot_id: z.uuid().nullable().optional() })
  .openapi("SetAdminBotRequest");

const casamaModelsSwitch = z.enum(["on", "off"]);

/**
 * Model access on Casama Cloud (docs/OWN-KEYS-PLAN.md §3.3, §6): whether workspaces may connect
 * their own model keys or ChatGPT plans, and whether Casama's own model keys are on or off per plan.
 */
export const AdminModelAccess = z
  .object({
    own_providers: z.boolean().openapi({
      description: "Whether Cloud workspaces may use their own model keys and ChatGPT plans.",
    }),
    casama_models: z.object({
      default: casamaModelsSwitch.openapi({
        description: "Default state for any plan not listed in plans.",
      }),
      plans: z.record(z.string(), casamaModelsSwitch).openapi({
        description: "Per-plan override (for example { free: 'off' }).",
      }),
    }),
    note: z.string().max(500).nullable().openapi({
      description: "Optional note shown on the blocked card when Casama's models are off.",
    }),
  })
  .openapi("AdminModelAccess");

// --- Admin Console v2: Unified User/Workspace detail, Omnibox search & Failed runs --------------

export const AdminUsageSlice = z
  .object({
    key: z.string(),
    cost_usd: z.number(),
    calls: z.number().int(),
  })
  .openapi("AdminUsageSlice");

export const AdminUserDailyActivity = z
  .object({
    date: z.string(),
    messages: z.number().int(),
    cost_usd: z.number(),
  })
  .openapi("AdminUserDailyActivity");

export const AdminUserWorkspaceSummary = z
  .object({
    id: Uuid,
    name: z.string(),
    role: z.string(),
    plan_code: z.string().nullable(),
    plan_status: z.string().nullable(),
    bots: z.number().int(),
    members: z.number().int(),
    cost_30d_usd: z.number(),
    credit_balance_usd: z.number(),
    monthly_cap_usd: z.number().nullable(),
    suspended_at: ts.nullable(),
    suspended_reason: z.string().nullable(),
    free_credits_withheld: z.boolean(),
  })
  .openapi("AdminUserWorkspaceSummary");

export const AdminUserCompSummary = z
  .object({
    id: Uuid,
    org_id: Uuid,
    plan_code: z.string(),
    ends_at: ts,
    ended_at: ts.nullable(),
    note: z.string().nullable(),
  })
  .openapi("AdminUserCompSummary");

export const AdminUserResetSummary = z
  .object({
    id: Uuid,
    org_id: Uuid,
    action: z.string(),
    created_at: ts,
    detail: z.string().nullable(),
  })
  .openapi("AdminUserResetSummary");

export const AdminUserDeviceSummary = z
  .object({
    id: z.string(),
    platform: z.string(),
    app_version: z.string().nullable(),
    last_seen_at: ts.nullable(),
  })
  .openapi("AdminUserDeviceSummary");

export const AdminUserJourneyEvent = z
  .object({
    id: z.number().int(),
    kind: z.string(),
    title: z.string(),
    body: z.string(),
    created_at: ts,
  })
  .openapi("AdminUserJourneyEvent");

export const AdminUserJourneySummary = z
  .object({
    id: z.string(),
    source: z.string().nullable(),
    medium: z.string().nullable(),
    campaign: z.string().nullable(),
    country: z.string().nullable(),
    platform: z.string().nullable(),
    distribution: z.string().nullable(),
    app_version: z.string().nullable(),
    steps: z.object({
      click: z.boolean(),
      open: z.boolean(),
      signup: z.boolean(),
      chat: z.boolean(),
      paying: z.boolean(),
    }),
    events: z.array(AdminUserJourneyEvent),
  })
  .openapi("AdminUserJourneySummary");

export const AdminUserTicketSummary = z
  .object({
    id: Uuid,
    reference: z.string(),
    subject: z.string(),
    status: z.string(),
    created_at: ts,
  })
  .openapi("AdminUserTicketSummary");

export const AdminUserAbuseSummary = z
  .object({
    id: Uuid,
    kind: z.string(),
    action: z.string().nullable(),
    created_at: ts,
  })
  .openapi("AdminUserAbuseSummary");

/** One money event for a person: a charge, renewal, refund, cancel or checkout attempt. */
export const AdminUserPayment = z
  .object({
    kind: z.enum(["purchase", "renewal", "refund", "clawback", "cancel", "checkout", "trial"]),
    at: ts,
    org_id: Uuid.nullable(),
    /** dodo, app_store, google_play, or the paywall for a checkout attempt. */
    store: z.string().nullable(),
    product: z.string().nullable(),
    amount_usd: z.number().nullable(),
    /** Paywall source for a checkout, offer code for a charge, status for a cancel. */
    detail: z.string().nullable(),
    sandbox: z.boolean(),
  })
  .openapi("AdminUserPayment");

/** Unified user profile for Admin Console v2 (metadata, usage, billing, journey — never chat text). */
export const AdminUserDetail = z
  .object({
    user: AdminUser,
    display_name: z.string().nullable(),
    online: z
      .object({
        active: z.boolean(),
        in_chat: z.boolean(),
        platform: z.string().nullable(),
        last_seen_at: ts.nullable(),
      })
      .nullable(),
    usage: z.object({
      cost_7d_usd: z.number(),
      cost_30d_usd: z.number(),
      cost_all_usd: z.number(),
      charged_30d_usd: z.number(),
      messages_total: z.number().int(),
      messages_30d: z.number().int(),
      runs_30d: z.number().int(),
      failed_runs_30d: z.number().int(),
      active_days_30d: z.number().int(),
      by_kind_30d: z.array(AdminUsageSlice),
      top_models_30d: z.array(AdminUsageSlice),
      by_day_14d: z.array(AdminUserDailyActivity),
    }),
    workspaces: z.array(AdminUserWorkspaceSummary),
    comps: z.array(AdminUserCompSummary),
    recent_resets: z.array(AdminUserResetSummary),
    devices: z.array(AdminUserDeviceSummary),
    journey: AdminUserJourneySummary.nullable(),
    tickets: z.array(AdminUserTicketSummary),
    abuse_events: z.array(AdminUserAbuseSummary),
    /** Purchases, renewals, refunds, cancels and checkout attempts, newest first (at most 100). */
    payments: z.array(AdminUserPayment).optional(),
  })
  .openapi("AdminUserDetail");

/** One of a person's runs (metadata only, never chat text). */
export const AdminUserRun = z
  .object({
    id: Uuid,
    created_at: ts,
    org_id: Uuid,
    bot_id: Uuid.nullable(),
    bot_name: z.string().nullable(),
    status: z.string(),
    trigger: z.string().nullable(),
    cost_usd: z.number(),
    error_code: z.string().nullable(),
    error_message: z.string().nullable(),
  })
  .openapi("AdminUserRun");

export const AdminUserRunList = z
  .object({ items: z.array(AdminUserRun), total: z.number().int(), has_more: z.boolean() })
  .openapi("AdminUserRunList");

export const AdminUserJourneyPage = z
  .object({
    items: z.array(AdminUserJourneyEvent),
    total: z.number().int(),
    has_more: z.boolean(),
  })
  .openapi("AdminUserJourneyPage");

export const AdminOrgMemberSummary = z
  .object({
    user_id: Uuid,
    email: z.string().nullable(),
    display_name: z.string().nullable(),
    role: z.string(),
    last_active_at: ts.nullable(),
    joined_at: ts.nullable().optional(),
  })
  .openapi("AdminOrgMemberSummary");

export const AdminOrgBotSummary = z
  .object({
    id: Uuid,
    name: z.string(),
    created_at: ts,
    // Activity in the last 30 days (ADMIN-VISIBILITY-PLAN §4.3).
    runs_30d: z.number().int().optional(),
    failed_runs_30d: z.number().int().optional(),
    messages_30d: z.number().int().optional(),
    last_run_at: ts.nullable().optional(),
    // The model it used most in 30 days, else the one its settings pick.
    model: z.string().nullable().optional(),
    channels: z.array(z.string()).optional(),
    archived: z.boolean().optional(),
  })
  .openapi("AdminOrgBotSummary");

export const AdminOrgChannelSummary = z
  .object({
    id: Uuid,
    bot_id: Uuid,
    kind: z.string(),
    name: z.string(),
    enabled: z.boolean(),
    last_inbound_at: ts.nullable(),
    has_error: z.boolean(),
  })
  .openapi("AdminOrgChannelSummary");

export const AdminOrgComputerSummary = z
  .object({
    id: Uuid,
    name: z.string(),
    kind: z.string(),
    state: z.string(),
    last_active_at: ts.nullable(),
    hours_30d: z.number(),
  })
  .openapi("AdminOrgComputerSummary");

export const AdminOrgDailyRuns = z
  .object({
    date: z.string(),
    runs: z.number().int(),
    failed: z.number().int(),
  })
  .openapi("AdminOrgDailyRuns");

export const AdminOrgDomainSummary = z
  .object({
    id: Uuid,
    name: z.string(),
    status: z.string(),
    suspended: z.boolean(),
  })
  .openapi("AdminOrgDomainSummary");

export const AdminOrgMailSummary = z
  .object({
    id: Uuid,
    address: z.string(),
    status: z.string(),
    auto_paused: z.boolean(),
  })
  .openapi("AdminOrgMailSummary");

/** Unified workspace profile for Admin Console v2. */
export const AdminOrgDetail = z
  .object({
    org: AdminOrg,
    plan_status: z.string().nullable(),
    credit_balance_usd: z.number(),
    free_credits_withheld: z.boolean(),
    usage: z.object({
      cost_7d_usd: z.number(),
      cost_30d_usd: z.number(),
      cost_all_usd: z.number(),
      charged_30d_usd: z.number(),
      runs_30d: z.number().int(),
      failed_runs_30d: z.number().int(),
      by_kind_30d: z.array(AdminUsageSlice),
      top_models_30d: z.array(AdminUsageSlice),
      messages_30d: z.number().int().optional(),
      computer_hours_30d: z.number().optional(),
      by_day_14d: z.array(AdminOrgDailyRuns).optional(),
    }),
    created_at: ts.nullable().optional(),
    members: z.array(AdminOrgMemberSummary),
    bots: z.array(AdminOrgBotSummary),
    domains: z.array(AdminOrgDomainSummary),
    mail_addresses: z.array(AdminOrgMailSummary),
    comps: z.array(AdminUserCompSummary),
    abuse_events: z.array(AdminUserAbuseSummary),
    channels: z.array(AdminOrgChannelSummary).optional(),
    computers: z.array(AdminOrgComputerSummary).optional(),
    // Full sizes of the lists above, which are capped unless `full` asks for one in whole.
    totals: z
      .object({
        members: z.number().int(),
        bots: z.number().int(),
        domains: z.number().int(),
        mail_addresses: z.number().int(),
        comps: z.number().int(),
        abuse_events: z.number().int(),
        channels: z.number().int(),
        computers: z.number().int(),
      })
      .optional(),
  })
  .openapi("AdminOrgDetail");

export const AdminSearchHit = z
  .object({
    // waitlist and feedback come back only when the request asks for them (`include`), so
    // older apps with a closed enum never see them.
    kind: z.enum([
      "user",
      "workspace",
      "domain",
      "ticket",
      "discount",
      "license",
      "waitlist",
      "feedback",
    ]),
    id: z.string(),
    title: z.string(),
    subtitle: z.string().nullable(),
    meta: z.string().nullable(),
  })
  .openapi("AdminSearchHit");

export const AdminSearchResponse = z
  .object({
    items: z.array(AdminSearchHit),
    /** Kinds with more matches than came back, for "See all in <section>". */
    more: z.record(z.string(), z.boolean()).optional(),
  })
  .openapi("AdminSearchResponse");

export const AdminFailedRun = z
  .object({
    id: Uuid,
    created_at: ts,
    org_id: Uuid,
    org_name: z.string().nullable(),
    user_id: Uuid.nullable(),
    user_email: z.string().nullable(),
    bot_id: Uuid.nullable(),
    bot_name: z.string().nullable(),
    trigger: z.string().nullable(),
    model: z.string().nullable(),
    error_code: z.string().nullable(),
    error_message: z.string().nullable(),
  })
  .openapi("AdminFailedRun");

export const AdminFailedRunList = z
  .object({
    items: z.array(AdminFailedRun),
    /** Every failed run in the window that matches (team runs per include_team). */
    total: z.number().int().optional(),
    has_more: z.boolean().optional(),
    /** Failed runs in the window by error code, most first, over every match. */
    by_code: z
      .array(z.object({ code: z.string(), runs: z.number().int() }).openapi("AdminFailedRunCode"))
      .optional(),
  })
  .openapi("AdminFailedRunList");

// Builds in use (docs/UPDATE-PROMPTS-PLAN.md §5, D13): installs active in the last 7 days by build.
export const BuildsInUseBuild = z
  .object({ build: z.number().int(), installs: z.number().int() })
  .openapi("BuildsInUseBuild");

export const BuildsInUsePlatform = z
  .object({
    platform: z.string(),
    distribution: z.string().nullable().openapi({
      description: "How the app was installed (play, app_store, download…), when the app says",
    }),
    active_7d: z.number().int().openapi({ description: "Installs seen in the last 7 days" }),
    newest_build_24h: z.number().int().nullable().openapi({
      description: "The newest build seen in the last 24 hours; warn when min_build is above it",
    }),
    newest_build: z.number().int().nullable(),
    on_newest: z.number().int().openapi({ description: "Installs on newest_build" }),
    below_min: z.number().int().openapi({ description: "Installs below min_build" }),
    min_build: z.number().int().nullable().openapi({
      description: "The platform's min_builds setting, if any",
    }),
    builds: z.array(BuildsInUseBuild).openapi({
      description: "Installs per build, newest first, at most 10",
    }),
  })
  .openapi("BuildsInUsePlatform");

export const BuildsInUse = z
  .object({ platforms: z.array(BuildsInUsePlatform) })
  .openapi("BuildsInUse");
