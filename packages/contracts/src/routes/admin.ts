import { createRoute, z } from "@hono/zod-openapi";
import {
  AbuseCluster,
  AbuseClusterAccountsResponse,
  AbuseClusterActionRequest,
  AbuseEvent,
  AbuseOverride,
  AddAdminDeviceKeyRequest,
  AdminAgentRequest,
  AdminAgentRequestList,
  AdminAttention,
  AdminBotSetting,
  AdminCheck,
  AdminCreditPack,
  AdminDeviceChallenge,
  AdminDeviceChallengeRequest,
  AdminDeviceCheckRequest,
  AdminDeviceKey,
  AdminDeviceKeyList,
  AdminFailedRunList,
  AdminGrowth,
  AdminInactivity,
  AdminLiveGa4,
  AdminLiveOnline,
  AdminMailAddress,
  AdminMailReservedNames,
  AdminMargin,
  AdminModelAccess,
  AdminOrg,
  AdminOrgDetail,
  AdminOverview,
  AdminPasskeyCheckRequest,
  AdminPinCheckRequest,
  AdminPinState,
  AdminPlan,
  AdminPricing,
  AdminSearchResponse,
  AdminService,
  AdminUser,
  AdminUserDetail,
  AdminUserJourneyPage,
  AdminUserRunList,
  AntiAbuseSettings,
  AskAdminAgentRequest,
  BillingSettings,
  BuildsInUse,
  CapacityAlarm,
  CloudModels,
  ConnectionSettings,
  CreateAbuseOverrideRequest,
  DecisionResults,
  DecisionSettings,
  ModelSpeed,
  ProviderAlarm,
  ReportedCreation,
  ResumeWorkspaceMailResponse,
  SaveCreditPackRequest,
  SavePlanRequest,
  ServerCapacity,
  SetAdminBotRequest,
  SetAdminPinRequest,
  SetConnectionSettingsRequest,
  SetInactivityRequest,
  SetMailAddressStatusRequest,
  SetOrgLimitsRequest,
  SetUserKeepRequest,
  SetUserTeamRequest,
  SnoozeCapacityAlarmRequest,
  SuspendOrgRequest,
  UpdateNotice,
  WipeUserRequest,
  WipeUserResult,
} from "../admin.ts";
import { jsonBody, jsonResponse, problemResponses, Uuid } from "../common.ts";
import { AdminCostKey, AdminCosts, AdminCostsQuery } from "../costs.ts";
import { AdminRevenue, AdminRevenueQuery } from "../revenue.ts";
import { AdminVendor, VendorSettings } from "../vendors.ts";

const security = [{ bearerAuth: [] }];
const { 400: e400, 401: e401, 403: e403, 404: e404, 409: e409 } = problemResponses;
const get = <T extends z.ZodType>(operationId: string, path: string, summary: string, schema: T) =>
  createRoute({
    operationId,
    method: "get",
    path,
    tags: ["admin"],
    security,
    summary,
    responses: { 200: jsonResponse(summary, schema), 401: e401, 403: e403 },
  });

export const adminOverview = get(
  "adminOverview",
  "/v1/admin/overview",
  "Instance totals (owner only)",
  AdminOverview,
);
export const adminBuildsInUse = get(
  "adminBuildsInUse",
  "/v1/admin/builds-in-use",
  "App installs active in the last 7 days by build, per platform (owner only)",
  BuildsInUse,
);
export const adminAttention = get(
  "adminAttention",
  "/v1/admin/attention",
  "What waits for the owner in each admin section, as counts (owner only)",
  AdminAttention,
);
export const adminMargin = createRoute({
  operationId: "adminMargin",
  method: "get",
  path: "/v1/admin/margin",
  tags: ["admin"],
  security,
  summary: "Usage charged against what it cost the server (owner only)",
  request: {
    query: z.object({ days: z.coerce.number().int().min(1).max(90).optional() }),
  },
  responses: {
    200: jsonResponse("Usage charged against its cost", AdminMargin),
    401: e401,
    403: e403,
  },
});
export const adminUsers = createRoute({
  operationId: "adminUsers",
  method: "get",
  path: "/v1/admin/users",
  tags: ["admin"],
  security,
  summary: "Everyone on this instance (supports search, filter, sort and paging)",
  request: {
    query: z.object({
      q: z.string().max(200).optional(),
      filter: z
        .enum([
          "all",
          "active",
          "resting",
          "removal_soon",
          "kept",
          "paid",
          "free",
          "trial",
          "team",
          "active_7d",
          "came_back",
        ])
        .optional(),
      sort: z
        .enum([
          "last_active",
          "created_at",
          "newest",
          "email",
          "workspaces",
          "cost_30d",
          "messages_30d",
        ])
        .optional(),
      // Narrow the whole list (counts included) to one first-touch platform, source or country,
      // to people who joined in a range, or to customers only (team accounts left out).
      platform: z.string().max(40).optional(),
      source: z.string().max(200).optional(),
      country: z.string().max(10).optional(),
      // ISO 8601 times (sent as plain strings so every client encodes them the same way).
      joined_from: z.string().max(40).optional(),
      joined_to: z.string().max(40).optional(),
      exclude_team: z.enum(["true", "false"]).optional(),
      // Up to 5000 for a full export.
      limit: z.coerce.number().int().min(1).max(5000).optional(),
      offset: z.coerce.number().int().min(0).optional(),
    }),
  },
  responses: {
    200: jsonResponse(
      "Everyone on this instance",
      z
        .object({
          items: z.array(AdminUser),
          total: z.number().int().optional(),
          has_more: z.boolean().optional(),
          // Counts over every account matching `q` (before `filter` and paging), so the
          // summary cards and filter chips don't depend on how many rows are loaded.
          counts: z
            .object({
              all: z.number().int(),
              active: z.number().int(),
              resting: z.number().int(),
              removal_soon: z.number().int(),
              kept: z.number().int(),
              active_7d: z.number().int(),
              paid: z.number().int().optional(),
              free: z.number().int().optional(),
              trial: z.number().int().optional(),
              team: z.number().int().optional(),
              came_back: z.number().int().optional(),
              joined_today: z.number().int().optional(),
              joined_7d: z.number().int().optional(),
            })
            .optional(),
          // The first-touch platforms, sources and countries among the accounts matching `q`,
          // most first, for the list's pickers.
          facets: z
            .object({
              platforms: z.array(z.object({ key: z.string(), count: z.number().int() })),
              sources: z.array(z.object({ key: z.string(), count: z.number().int() })),
              countries: z.array(z.object({ key: z.string(), count: z.number().int() })),
            })
            .optional(),
        })
        .openapi("AdminUserList"),
    ),
    401: e401,
    403: e403,
  },
});
export const adminUserDetail = createRoute({
  operationId: "adminUserDetail",
  method: "get",
  path: "/v1/admin/users/{id}",
  tags: ["admin"],
  security,
  summary: "Unified profile, usage, billing, workspaces, journey and safety metadata for one user",
  request: { params: z.object({ id: Uuid }) },
  responses: { 200: jsonResponse("User detail", AdminUserDetail), 401: e401, 403: e403, 404: e404 },
});
const adminUserPaging = z.object({
  limit: z.coerce.number().int().min(1).max(200).optional(),
  offset: z.coerce.number().int().min(0).optional(),
});
export const adminUserRuns = createRoute({
  operationId: "adminUserRuns",
  method: "get",
  path: "/v1/admin/users/{id}/runs",
  tags: ["admin"],
  security,
  summary: "One person's runs in their workspaces, newest first (status, cost, error)",
  request: { params: z.object({ id: Uuid }), query: adminUserPaging },
  responses: { 200: jsonResponse("Runs", AdminUserRunList), 401: e401, 403: e403, 404: e404 },
});
export const adminUserJourney = createRoute({
  operationId: "adminUserJourney",
  method: "get",
  path: "/v1/admin/users/{id}/journey",
  tags: ["admin"],
  security,
  summary: "One person's whole journey, newest first, in pages",
  request: { params: z.object({ id: Uuid }), query: adminUserPaging },
  responses: {
    200: jsonResponse("Journey", AdminUserJourneyPage),
    401: e401,
    403: e403,
    404: e404,
  },
});
// Inactive accounts (docs/INACTIVE-ACCOUNTS-PLAN.md): the steps' modes, the last run, the
// announcement, and keeping one account whatever happens.
export const adminInactivity = get(
  "adminInactivity",
  "/v1/admin/inactivity",
  "Inactive-account steps and the last daily run (owner only)",
  AdminInactivity,
);
export const setAdminInactivity = createRoute({
  operationId: "setAdminInactivity",
  method: "put",
  path: "/v1/admin/inactivity",
  tags: ["admin"],
  security,
  summary: "Set the inactive-account steps' modes (owner only)",
  request: { body: jsonBody(SetInactivityRequest) },
  responses: { 200: jsonResponse("Saved", AdminInactivity), 401: e401, 403: e403 },
});
export const announceInactivity = createRoute({
  operationId: "announceInactivity",
  method: "post",
  path: "/v1/admin/inactivity/announce",
  tags: ["admin"],
  security,
  summary: "Email every account the inactive-account rule, once (owner only)",
  responses: {
    200: jsonResponse(
      "Queued",
      z
        .object({ queued: z.number().int(), settings: AdminInactivity })
        .openapi("AnnounceInactivityResult"),
    ),
    401: e401,
    403: e403,
  },
});
export const setUserKeep = createRoute({
  operationId: "setUserKeep",
  method: "put",
  path: "/v1/admin/users/{id}/keep",
  tags: ["admin"],
  security,
  summary: "Keep an account whatever the inactive-account steps say (owner only)",
  request: { params: z.object({ id: Uuid }), body: jsonBody(SetUserKeepRequest) },
  responses: { 200: jsonResponse("Saved", AdminUser), 401: e401, 403: e403, 404: e404 },
});
export const setUserTeam = createRoute({
  operationId: "setUserTeam",
  method: "put",
  path: "/v1/admin/users/{id}/team",
  tags: ["admin"],
  security,
  summary: "Count an account as team, leaving it out of Growth (owner only)",
  request: { params: z.object({ id: Uuid }), body: jsonBody(SetUserTeamRequest) },
  responses: { 200: jsonResponse("Saved", AdminUser), 401: e401, 403: e403, 404: e404 },
});
export const wipeUser = createRoute({
  operationId: "wipeUser",
  method: "post",
  path: "/v1/admin/users/{id}/wipe",
  tags: ["admin"],
  security,
  summary: "Permanently wipe a user account immediately (owner only)",
  request: { params: z.object({ id: Uuid }), body: jsonBody(WipeUserRequest) },
  responses: {
    200: jsonResponse("Wiped", WipeUserResult),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
    409: e409,
  },
});
// Growth (D-530, docs/ADMIN-GROWTH-PLAN.md): signups, activity, first steps, money, failures.
export const adminGrowth = createRoute({
  operationId: "adminGrowth",
  method: "get",
  path: "/v1/admin/growth",
  tags: ["admin"],
  security,
  summary: "Signups, active people, first steps, coming back, money and failures (owner only)",
  request: {
    query: z.object({ days: z.coerce.number().int().min(1).max(90).optional() }),
  },
  responses: { 200: jsonResponse("Growth over the range", AdminGrowth), 401: e401, 403: e403 },
});
// Live users (D-534, docs/LIVE-USERS-PLAN.md): GA4 realtime + our own online-now count.
export const adminLiveGa4 = get(
  "adminLiveGa4",
  "/v1/admin/live/ga4",
  "Google Analytics 4 realtime active users over the last 30 minutes (owner only)",
  AdminLiveGa4,
);
export const adminLiveOnline = createRoute({
  operationId: "adminLiveOnline",
  method: "get",
  path: "/v1/admin/live/online",
  tags: ["admin"],
  security,
  summary: "Signed-in users currently online from our own presence table (owner only)",
  request: {
    query: z.object({
      include_team: z.enum(["true", "false"]).optional(),
    }),
  },
  responses: { 200: jsonResponse("Online users", AdminLiveOnline), 401: e401, 403: e403 },
});
export const adminOrgs = createRoute({
  operationId: "adminOrgs",
  method: "get",
  path: "/v1/admin/orgs",
  tags: ["admin"],
  security,
  summary: "Workspaces with their limits and spend (supports search, filter, sort and paging)",
  request: {
    query: z.object({
      q: z.string().max(200).optional(),
      filter: z.enum(["all", "quotas", "near_cap", "suspended"]).optional(),
      sort: z.enum(["cost", "members", "bots", "name", "created_at"]).optional(),
      limit: z.coerce.number().int().min(1).max(1000).optional(),
      offset: z.coerce.number().int().min(0).optional(),
    }),
  },
  responses: {
    200: jsonResponse(
      "Workspaces with their limits and spend",
      z
        .object({
          items: z.array(AdminOrg),
          total: z.number().int().optional(),
          has_more: z.boolean().optional(),
          // Counts over every workspace matching `q` (before `filter` and paging).
          counts: z
            .object({
              all: z.number().int(),
              quotas: z.number().int(),
              near_cap: z.number().int(),
              suspended: z.number().int(),
            })
            .optional(),
          // 30-day spend over every match; `cost_30d_usd` leaves out team workspaces.
          totals: z
            .object({
              cost_30d_usd: z.number(),
              team_cost_30d_usd: z.number(),
            })
            .optional(),
        })
        .openapi("AdminOrgList"),
    ),
    401: e401,
    403: e403,
  },
});
export const adminOrgDetail = createRoute({
  operationId: "adminOrgDetail",
  method: "get",
  path: "/v1/admin/orgs/{id}",
  tags: ["admin"],
  security,
  summary:
    "Unified profile, usage, members, bots, domains, mail and billing metadata for one workspace",
  request: {
    params: z.object({ id: Uuid }),
    query: z.object({
      // Lift the cap on one list (members, bots, …) for "Show all".
      full: z
        .enum(["members", "bots", "domains", "mail_addresses", "comps", "abuse_events"])
        .optional(),
    }),
  },
  responses: {
    200: jsonResponse("Workspace detail", AdminOrgDetail),
    401: e401,
    403: e403,
    404: e404,
  },
});
export const adminSearch = createRoute({
  operationId: "adminSearch",
  method: "get",
  path: "/v1/admin/search",
  tags: ["admin"],
  security,
  summary:
    "Search users, workspaces, domains, support tickets, discount codes and self-host licenses",
  request: {
    query: z.object({
      q: z.string().min(1).max(200),
      limit: z.coerce.number().int().min(1).max(30).optional(),
      /** Comma-separated extra kinds to search: waitlist, feedback. */
      include: z.string().max(100).optional(),
    }),
  },
  responses: { 200: jsonResponse("Search hits", AdminSearchResponse), 401: e401, 403: e403 },
});
export const adminFailedRuns = createRoute({
  operationId: "adminFailedRuns",
  method: "get",
  path: "/v1/admin/failed-runs",
  tags: ["admin"],
  security,
  summary: "Recent failed runs with error details, user and workspace (owner only)",
  request: {
    query: z.object({
      hours: z.coerce.number().int().min(1).max(720).optional(),
      limit: z.coerce.number().int().min(1).max(200).optional(),
      offset: z.coerce.number().int().min(0).max(100000).optional(),
      include_team: z.enum(["true", "false"]).optional().openapi({
        description: "Include runs by team accounts (admin_team_users); default false",
      }),
      code: z.string().max(100).optional().openapi({ description: "Only this error code" }),
    }),
  },
  responses: { 200: jsonResponse("Failed runs", AdminFailedRunList), 401: e401, 403: e403 },
});
export const adminServices = get(
  "adminServices",
  "/v1/admin/services",
  "Configured providers and system health",
  z.object({ items: z.array(AdminService) }).openapi("AdminServiceList"),
);
export const adminUpdates = get(
  "adminUpdates",
  "/v1/admin/updates",
  "Whether a newer Casama release exists",
  UpdateNotice,
);

export const adminConnectionSettings = get(
  "adminConnectionSettings",
  "/v1/admin/connections",
  "How apps without their own sign-in connect (owner only)",
  ConnectionSettings,
);

export const adminCloudModels = get(
  "adminCloudModels",
  "/v1/admin/models",
  "The models Casama Cloud runs (owner only)",
  CloudModels,
);

export const setAdminCloudModels = createRoute({
  operationId: "setAdminCloudModels",
  method: "put",
  path: "/v1/admin/models",
  tags: ["admin"],
  security,
  summary: "Change the models Casama Cloud runs (owner only)",
  request: { body: jsonBody(CloudModels) },
  responses: { 200: jsonResponse("Updated", CloudModels), 401: e401, 403: e403 },
});

export const adminModelAccess = get(
  "adminModelAccess",
  "/v1/admin/model-access",
  "Whether Cloud workspaces may use their own model providers and whether Casama's models are on per plan (owner only)",
  AdminModelAccess,
);

export const setAdminModelAccess = createRoute({
  operationId: "setAdminModelAccess",
  method: "put",
  path: "/v1/admin/model-access",
  tags: ["admin"],
  security,
  summary: "Change own-provider access and the per-plan Casama models switch (owner only)",
  request: { body: jsonBody(AdminModelAccess) },
  responses: {
    200: jsonResponse("Updated", AdminModelAccess),
    400: problemResponses[400],
    401: e401,
    403: e403,
  },
});

export const adminDecisions = get(
  "adminDecisions",
  "/v1/admin/decisions",
  "Decision model settings (owner only)",
  DecisionSettings,
);

export const setAdminDecisions = createRoute({
  operationId: "setAdminDecisions",
  method: "put",
  path: "/v1/admin/decisions",
  tags: ["admin"],
  security,
  summary: "Change decision model settings (owner only)",
  request: { body: jsonBody(DecisionSettings) },
  responses: { 200: jsonResponse("Updated", DecisionSettings), 401: e401, 403: e403 },
});

export const adminDecisionResults = createRoute({
  operationId: "adminDecisionResults",
  method: "get",
  path: "/v1/admin/decisions/results",
  tags: ["admin"],
  security,
  summary: "Shadow and live decision results against what really happened (owner only)",
  request: {
    query: z.object({
      days: z.coerce.number().int().min(1).max(90).optional(),
      use: z
        .enum([
          "scan_gate",
          "reply_check",
          "push_score",
          "tool_gate",
          "long_run",
          "effort",
          "watcher_gate",
          "event_gate",
        ])
        .optional(),
    }),
  },
  responses: { 200: jsonResponse("Results", DecisionResults), 401: e401, 403: e403 },
});

export const setAdminConnectionSettings = createRoute({
  operationId: "setAdminConnectionSettings",
  method: "put",
  path: "/v1/admin/connections",
  tags: ["admin"],
  security,
  summary: "Choose how apps without their own sign-in connect (owner only)",
  request: { body: jsonBody(SetConnectionSettingsRequest) },
  responses: { 200: jsonResponse("Updated", ConnectionSettings), 401: e401, 403: e403 },
});

export const adminBot = get(
  "adminBot",
  "/v1/admin/admin-bot",
  "The admin bot: which bot may propose admin actions in the owner's chat (owner only)",
  AdminBotSetting,
);

export const setAdminBot = createRoute({
  operationId: "setAdminBot",
  method: "put",
  path: "/v1/admin/admin-bot",
  tags: ["admin"],
  security,
  summary: "Turn the admin bot on or off, or choose its bot (owner only)",
  description:
    "Every admin action the bot proposes still waits for the owner's approval in the app (D-435).",
  request: { body: jsonBody(SetAdminBotRequest) },
  responses: {
    200: jsonResponse("Updated", AdminBotSetting),
    400: problemResponses[400],
    401: e401,
    403: e403,
  },
});

export const setOrgLimits = createRoute({
  operationId: "setOrgLimits",
  method: "patch",
  path: "/v1/admin/orgs/{id}/limits",
  tags: ["admin"],
  security,
  summary: "Set a workspace's quotas",
  request: { params: z.object({ id: Uuid }), body: jsonBody(SetOrgLimitsRequest) },
  responses: { 200: jsonResponse("Updated", AdminOrg), 401: e401, 403: e403, 404: e404 },
});

export const adminAbuseEvents = createRoute({
  operationId: "adminAbuseEvents",
  method: "get",
  path: "/v1/admin/abuse",
  tags: ["admin"],
  security,
  summary: "Recent abuse signals and actions (owner only)",
  request: {
    query: z.object({
      /** Comma-separated kinds to list, such as "mining_pool,blocked_port"; all when absent. */
      kinds: z.string().max(500).optional(),
      limit: z.coerce.number().int().min(1).max(500).optional(),
      offset: z.coerce.number().int().min(0).optional(),
    }),
  },
  responses: {
    200: jsonResponse(
      "Recent abuse signals and actions (owner only)",
      z
        .object({
          items: z.array(AbuseEvent),
          /** Events matching `kinds`, before paging. */
          total: z.number().int().optional(),
          has_more: z.boolean().optional(),
          /** Every event by kind, ignoring `kinds` and paging. */
          counts_by_kind: z.record(z.string(), z.number().int()).optional(),
          /** Events per UTC day and kind over the last 30 days, oldest first. */
          days: z
            .array(z.object({ day: z.string(), kind: z.string(), count: z.number().int() }))
            .optional(),
        })
        .openapi("AbuseEventList"),
    ),
    401: e401,
    403: e403,
  },
});

export const adminAbuseClusters = get(
  "adminAbuseClusters",
  "/v1/admin/abuse/clusters",
  "Detected multi-account abuse clusters (owner only)",
  z.object({ items: z.array(AbuseCluster) }).openapi("AbuseClusterList"),
);

export const adminAbuseClusterAccounts = createRoute({
  operationId: "adminAbuseClusterAccounts",
  method: "get",
  path: "/v1/admin/abuse/clusters/{id}/accounts",
  tags: ["admin"],
  security,
  summary: "List accounts belonging to a multi-account abuse cluster (owner only)",
  request: { params: z.object({ id: Uuid }) },
  responses: {
    200: jsonResponse("Cluster and its member accounts", AbuseClusterAccountsResponse),
    401: e401,
    403: e403,
    404: e404,
  },
});

export const adminAbuseClusterAction = createRoute({
  operationId: "adminAbuseClusterAction",
  method: "post",
  path: "/v1/admin/abuse/clusters/{id}/action",
  tags: ["admin"],
  security,
  summary: "Allow, hold free credits, or suspend all free workspaces in a cluster (owner only)",
  request: { params: z.object({ id: Uuid }), body: jsonBody(AbuseClusterActionRequest) },
  responses: {
    200: jsonResponse("Updated cluster", AbuseCluster),
    401: e401,
    403: e403,
    404: e404,
  },
});

export const adminAbuseSettings = get(
  "adminAbuseSettings",
  "/v1/admin/abuse/settings",
  "Current anti-abuse policy settings (owner only)",
  AntiAbuseSettings,
);

export const updateAdminAbuseSettings = createRoute({
  operationId: "updateAdminAbuseSettings",
  method: "patch",
  path: "/v1/admin/abuse/settings",
  tags: ["admin"],
  security,
  summary: "Update anti-abuse policy settings (owner only)",
  request: { body: jsonBody(AntiAbuseSettings.partial()) },
  responses: {
    200: jsonResponse("Updated settings", AntiAbuseSettings),
    400: e400,
    401: e401,
    403: e403,
  },
});

export const adminAbuseOverrides = get(
  "adminAbuseOverrides",
  "/v1/admin/abuse/overrides",
  "List anti-abuse domain and user overrides (owner only)",
  z.object({ items: z.array(AbuseOverride) }).openapi("AbuseOverrideList"),
);

export const createAdminAbuseOverride = createRoute({
  operationId: "createAdminAbuseOverride",
  method: "post",
  path: "/v1/admin/abuse/overrides",
  tags: ["admin"],
  security,
  summary: "Add or update an anti-abuse domain or user override (owner only)",
  request: { body: jsonBody(CreateAbuseOverrideRequest) },
  responses: {
    201: jsonResponse("Created override", AbuseOverride),
    400: e400,
    401: e401,
    403: e403,
  },
});

export const deleteAdminAbuseOverride = createRoute({
  operationId: "deleteAdminAbuseOverride",
  method: "delete",
  path: "/v1/admin/abuse/overrides/{id}",
  tags: ["admin"],
  security,
  summary: "Remove an anti-abuse override (owner only)",
  request: { params: z.object({ id: Uuid }) },
  responses: { 204: { description: "Deleted" }, 401: e401, 403: e403, 404: e404 },
});

export const grantOrgFreeCredits = createRoute({
  operationId: "grantOrgFreeCredits",
  method: "post",
  path: "/v1/admin/orgs/{id}/grant-free-credits",
  tags: ["admin"],
  security,
  summary: "Override anti-abuse and grant this month's free credits to a workspace (owner only)",
  request: { params: z.object({ id: Uuid }) },
  responses: {
    200: jsonResponse("Granted", z.object({ ok: z.boolean(), granted_usd: z.number() })),
    401: e401,
    403: e403,
    404: e404,
  },
});

export const suspendOrg = createRoute({
  operationId: "suspendOrg",
  method: "post",
  path: "/v1/admin/orgs/{id}/suspend",
  tags: ["admin"],
  security,
  summary: "Suspend a workspace: stops its computers and runs, keeps its data",
  request: { params: z.object({ id: Uuid }), body: jsonBody(SuspendOrgRequest) },
  responses: { 200: jsonResponse("Suspended", AdminOrg), 401: e401, 403: e403, 404: e404 },
});

export const unsuspendOrg = createRoute({
  operationId: "unsuspendOrg",
  method: "delete",
  path: "/v1/admin/orgs/{id}/suspend",
  tags: ["admin"],
  security,
  summary: "Lift a workspace's suspension",
  request: { params: z.object({ id: Uuid }) },
  responses: { 200: jsonResponse("Unsuspended", AdminOrg), 401: e401, 403: e403, 404: e404 },
});

const PlanCode = z.object({ code: z.string().regex(/^[a-z0-9_]{1,40}$/) });

export const adminCapacity = get(
  "adminCapacity",
  "/v1/admin/capacity",
  "Server capacity: host memory, computers' share of their budget, 30-day peaks and a forecast (owner only)",
  ServerCapacity,
);

export const adminModelSpeed = get(
  "adminModelSpeed",
  "/v1/admin/capacity/speed",
  "How fast chat replies start: time to first token and model call times for the last hour and day, by OpenRouter host, the prompt cache hit rate and the hosts being skipped (owner only, FAST-BOTS-PLAN)",
  ModelSpeed,
);

export const snoozeCapacityAlarm = createRoute({
  operationId: "snoozeCapacityAlarm",
  method: "post",
  path: "/v1/admin/capacity/alarm/snooze",
  tags: ["admin"],
  security,
  summary:
    "Snooze the capacity alarm's repeat pushes for an hour, or two for \"I'm upgrading\" (owner only, D-601)",
  request: { body: jsonBody(SnoozeCapacityAlarmRequest) },
  responses: { 200: jsonResponse("Snoozed", CapacityAlarm), 401: e401, 403: e403 },
});

export const snoozeProviderAlarm = createRoute({
  operationId: "snoozeProviderAlarm",
  method: "post",
  path: "/v1/admin/capacity/providers/{provider}/alarm/snooze",
  tags: ["admin"],
  security,
  summary:
    "Snooze a cloud computer provider's alarm repeats for an hour or two (owner only, PROVIDER-MONITORING-PLAN)",
  request: {
    params: z.object({ provider: z.string().regex(/^[a-z0-9_-]{1,40}$/) }),
    body: jsonBody(SnoozeCapacityAlarmRequest),
  },
  responses: { 200: jsonResponse("Snoozed", ProviderAlarm), 401: e401, 403: e403 },
});

export const adminPricing = get(
  "adminPricing",
  "/v1/admin/pricing",
  "Plans, credit packs and the usage markup (owner only)",
  AdminPricing,
);

export const savePlan = createRoute({
  operationId: "savePlan",
  method: "put",
  path: "/v1/admin/plans/{code}",
  tags: ["admin"],
  security,
  summary: "Create or change a plan; workspaces on it get the new limits right away",
  request: { params: PlanCode, body: jsonBody(SavePlanRequest) },
  responses: { 200: jsonResponse("Saved", AdminPlan), 401: e401, 403: e403, 404: e404 },
});

export const saveCreditPack = createRoute({
  operationId: "saveCreditPack",
  method: "put",
  path: "/v1/admin/credit-packs/{code}",
  tags: ["admin"],
  security,
  summary: "Create or change a credit pack",
  request: { params: PlanCode, body: jsonBody(SaveCreditPackRequest) },
  responses: { 200: jsonResponse("Saved", AdminCreditPack), 401: e401, 403: e403, 404: e404 },
});

export const setBillingSettings = createRoute({
  operationId: "setBillingSettings",
  method: "patch",
  path: "/v1/admin/billing-settings",
  tags: ["admin"],
  security,
  summary: "Change the markup on usage paid with Casama's keys",
  request: { body: jsonBody(BillingSettings) },
  responses: { 200: jsonResponse("Saved", BillingSettings), 401: e401, 403: e403 },
});

export const listReportedCreations = createRoute({
  operationId: "listReportedCreations",
  method: "get",
  path: "/v1/admin/reports",
  tags: ["admin"],
  security,
  summary: "Public links people reported, most reported first (owner only; D-281)",
  responses: {
    200: jsonResponse(
      "Reports",
      z.object({ items: z.array(ReportedCreation) }).openapi("ReportedCreationList"),
    ),
    401: e401,
    403: e403,
  },
});

export const takeDownCreation = createRoute({
  operationId: "takeDownCreation",
  method: "post",
  path: "/v1/admin/creations/{id}/takedown",
  tags: ["admin"],
  security,
  summary: "Stop a creation's public link at once, or lift that (owner only; D-281)",
  request: {
    params: z.object({ id: Uuid }),
    body: jsonBody(z.object({ down: z.boolean() }).openapi("TakeDownRequest")),
  },
  responses: { 200: jsonResponse("Done", ReportedCreation), 401: e401, 403: e403, 404: e404 },
});

export const approveHeldCreation = createRoute({
  operationId: "approveHeldCreation",
  method: "post",
  path: "/v1/admin/creations/{id}/approve",
  tags: ["admin"],
  security,
  summary:
    "Approve a public page the phishing and malware check held: visitors see it again (owner only; D-550)",
  request: { params: z.object({ id: Uuid }) },
  responses: { 200: jsonResponse("Approved", ReportedCreation), 401: e401, 403: e403, 404: e404 },
});

export const previewReportedCreation = createRoute({
  operationId: "previewReportedCreation",
  method: "post",
  path: "/v1/admin/creations/{id}/preview-link",
  tags: ["admin"],
  security,
  summary:
    "Short-lived preview link on the sandboxed pages origin so an instance owner can inspect a reported or held link",
  request: { params: z.object({ id: Uuid }) },
  responses: {
    200: jsonResponse(
      "Preview link",
      z
        .object({
          url: z.url(),
          expires_at: z.iso.datetime({ offset: true }),
        })
        .openapi("AdminCreationPreviewLink"),
    ),
    401: e401,
    403: e403,
    404: e404,
  },
});

export const adminVendors = get(
  "adminVendors",
  "/v1/admin/vendors",
  "Vendor usage (owner only)",
  z.object({ items: z.array(AdminVendor) }).openapi("AdminVendorList"),
);
export const setAdminVendor = createRoute({
  operationId: "setAdminVendor",
  method: "put",
  path: "/v1/admin/vendors/{vendor}",
  tags: ["admin"],
  security,
  request: {
    params: z.object({ vendor: z.string().min(1).max(80) }),
    body: jsonBody(VendorSettings),
  },
  responses: { 200: jsonResponse("Updated vendor", AdminVendor), ...problemResponses },
});
export const checkAdminVendor = createRoute({
  operationId: "checkAdminVendor",
  method: "post",
  path: "/v1/admin/vendors/{vendor}/check",
  tags: ["admin"],
  security,
  request: { params: z.object({ vendor: z.string().min(1).max(80) }) },
  responses: { 200: jsonResponse("Latest vendor reading", AdminVendor), ...problemResponses },
});

export const adminCosts = createRoute({
  operationId: "adminCosts",
  method: "get",
  path: "/v1/admin/costs",
  tags: ["admin"],
  security,
  summary: "What the server spent, by service, key, app, feature, model or workspace (owner only)",
  request: { query: AdminCostsQuery },
  responses: { 200: jsonResponse("Costs for the period", AdminCosts), ...problemResponses },
});
// Revenue (ADMIN-VISIBILITY-PLAN §4 items 1 and 9): MRR, subscriber moves, refunds, promotions.
export const adminRevenue = createRoute({
  operationId: "adminRevenue",
  method: "get",
  path: "/v1/admin/revenue",
  tags: ["admin"],
  security,
  summary:
    "Money in: MRR, new and churned subscribers, refunds, by plan, store and country (owner only)",
  request: { query: AdminRevenueQuery },
  responses: { 200: jsonResponse("Revenue for the period", AdminRevenue), ...problemResponses },
});
export const adminCostKeys = createRoute({
  operationId: "adminCostKeys",
  method: "get",
  path: "/v1/admin/costs/keys",
  tags: ["admin"],
  security,
  summary: "The server's own paid credentials by name, with what each spent (owner only)",
  request: { query: AdminCostsQuery.pick({ days: true, from: true, to: true }) },
  responses: {
    200: jsonResponse(
      "Keys",
      z.object({ items: z.array(AdminCostKey) }).openapi("AdminCostKeyList"),
    ),
    ...problemResponses,
  },
});
export const adminCostsExport = createRoute({
  operationId: "adminCostsExport",
  method: "get",
  path: "/v1/admin/costs/export",
  tags: ["admin"],
  security,
  summary: "The same view as CSV (owner only)",
  request: { query: AdminCostsQuery },
  responses: {
    200: { description: "CSV", content: { "text/csv": { schema: z.string() } } },
    ...problemResponses,
  },
});

export const adminMailAddresses = createRoute({
  operationId: "adminMailAddresses",
  method: "get",
  path: "/v1/admin/mail",
  tags: ["admin"],
  security,
  summary: "Hosted bot addresses with recent sending health (owner only)",
  request: {
    query: z.object({
      /** Matches the address, its bot or its workspace. */
      q: z.string().max(200).optional(),
      filter: z.enum(["all", "active", "paused", "retired"]).optional(),
      limit: z.coerce.number().int().min(1).max(500).optional(),
      offset: z.coerce.number().int().min(0).optional(),
    }),
  },
  responses: {
    200: jsonResponse(
      "Mail addresses",
      z.object({
        items: z.array(AdminMailAddress),
        /** Mails every workspace sent in the last 24 hours. */
        sent_today: z.number().int().optional(),
        /** The day's ceiling across every workspace (MAIL_SEND_DAILY_MAX); null: none. */
        send_ceiling: z.number().int().nullable().optional(),
        /** Addresses matching `q` and `filter`, past this page too. */
        total: z.number().int().optional(),
        has_more: z.boolean().optional(),
        /** Addresses matching `q` (before `filter` and paging), for the cards and chips. */
        counts: z
          .object({
            all: z.number().int(),
            active: z.number().int(),
            paused: z.number().int(),
            retired: z.number().int(),
            auto_paused: z.number().int(),
            /** Addresses whose whole workspace has bot email paused (D-551). */
            workspace_paused: z.number().int(),
          })
          .optional(),
        /** Mail every workspace sent, and its bounces and spam reports, per UTC day for the
         * last 30 days, oldest first. */
        daily: z
          .array(
            z.object({
              day: z.string(),
              sent: z.number().int(),
              bounced: z.number().int(),
              complained: z.number().int(),
            }),
          )
          .optional(),
      }),
    ),
    401: e401,
    403: e403,
  },
});

export const setMailAddressStatus = createRoute({
  operationId: "setMailAddressStatus",
  method: "patch",
  path: "/v1/admin/mail/addresses/{id}",
  tags: ["admin"],
  security,
  summary: "Pause an address, or lift a pause including an automatic one (owner only)",
  request: { params: z.object({ id: Uuid }), body: jsonBody(SetMailAddressStatusRequest) },
  responses: {
    200: jsonResponse("Mail address", AdminMailAddress),
    401: e401,
    403: e403,
    404: e404,
  },
});

export const resumeWorkspaceMail = createRoute({
  operationId: "resumeWorkspaceMail",
  method: "post",
  path: "/v1/admin/mail/workspaces/{org_id}/resume",
  tags: ["admin"],
  security,
  summary:
    "Resume a workspace's bot email after an automatic pause for bounces or spam reports, lifting its automatically paused addresses (owner only)",
  request: { params: z.object({ org_id: Uuid }) },
  responses: {
    200: jsonResponse("Resumed", ResumeWorkspaceMailResponse),
    401: e401,
    403: e403,
  },
});

export const adminMailReservedNames = createRoute({
  operationId: "adminMailReservedNames",
  method: "get",
  path: "/v1/admin/mail-reserved-names",
  tags: ["admin"],
  security,
  summary: "Instance-added reserved mail names (owner only)",
  responses: { 200: jsonResponse("Reserved names", AdminMailReservedNames), 401: e401, 403: e403 },
});

export const setMailReservedNames = createRoute({
  operationId: "setMailReservedNames",
  method: "put",
  path: "/v1/admin/mail-reserved-names",
  tags: ["admin"],
  security,
  summary: "Replace the instance-added reserved mail names (owner only)",
  request: { body: jsonBody(AdminMailReservedNames) },
  responses: { 200: jsonResponse("Reserved names", AdminMailReservedNames), 401: e401, 403: e403 },
});

// --- Admin checks (D-452): a passkey or the admin PIN instead of signing in again --------------

export const adminPin = createRoute({
  operationId: "adminPin",
  method: "get",
  path: "/v1/admin/pin",
  tags: ["admin"],
  security,
  summary: "Whether the owner has an admin PIN (owner only)",
  responses: { 200: jsonResponse("Admin PIN", AdminPinState), 401: e401, 403: e403 },
});

export const setAdminPin = createRoute({
  operationId: "setAdminPin",
  method: "put",
  path: "/v1/admin/pin",
  tags: ["admin"],
  security,
  summary: "Set or change the admin PIN (owner only; a fresh passkey or sign-in, not the PIN)",
  request: { body: jsonBody(SetAdminPinRequest) },
  responses: { 200: jsonResponse("Admin PIN", AdminPinState), ...problemResponses },
});

export const removeAdminPin = createRoute({
  operationId: "removeAdminPin",
  method: "delete",
  path: "/v1/admin/pin",
  tags: ["admin"],
  security,
  summary: "Remove the admin PIN (owner only; a fresh passkey or sign-in, not the PIN)",
  responses: { 200: jsonResponse("Admin PIN", AdminPinState), ...problemResponses },
});

export const adminPasskeyCheck = createRoute({
  operationId: "adminPasskeyCheck",
  method: "post",
  path: "/v1/admin/checks/passkey",
  tags: ["admin"],
  security,
  summary: "Record a passkey check on this sign-in session (owner only)",
  request: { body: jsonBody(AdminPasskeyCheckRequest) },
  responses: { 200: jsonResponse("Check recorded", AdminCheck), ...problemResponses },
});

export const adminPinCheck = createRoute({
  operationId: "adminPinCheck",
  method: "post",
  path: "/v1/admin/checks/pin",
  tags: ["admin"],
  security,
  summary: "Check the admin PIN and record it on this sign-in session (owner only)",
  request: { body: jsonBody(AdminPinCheckRequest) },
  responses: { 200: jsonResponse("Check recorded", AdminCheck), ...problemResponses },
});

// --- Device keys (D-453): the screen lock as the whole check -----------------------------------

export const adminDeviceKeys = createRoute({
  operationId: "adminDeviceKeys",
  method: "get",
  path: "/v1/admin/devices",
  tags: ["admin"],
  security,
  summary: "Devices that confirm the owner with the screen lock (owner only)",
  responses: { 200: jsonResponse("Devices", AdminDeviceKeyList), 401: e401, 403: e403 },
});

export const addAdminDeviceKey = createRoute({
  operationId: "addAdminDeviceKey",
  method: "post",
  path: "/v1/admin/devices",
  tags: ["admin"],
  security,
  summary: "Add this device's key (owner only; a fresh passkey, Face ID or sign-in, not the PIN)",
  request: { body: jsonBody(AddAdminDeviceKeyRequest) },
  responses: { 200: jsonResponse("Device", AdminDeviceKey), ...problemResponses },
});

export const removeAdminDeviceKey = createRoute({
  operationId: "removeAdminDeviceKey",
  method: "delete",
  path: "/v1/admin/devices/{id}",
  tags: ["admin"],
  security,
  summary: "Remove a device's key (owner only)",
  request: { params: z.object({ id: Uuid }) },
  responses: { 200: jsonResponse("Devices", AdminDeviceKeyList), ...problemResponses },
});

export const adminDeviceChallenge = createRoute({
  operationId: "adminDeviceChallenge",
  method: "post",
  path: "/v1/admin/checks/device/challenge",
  tags: ["admin"],
  security,
  summary: "A one-time challenge for this device's key (owner only)",
  request: { body: jsonBody(AdminDeviceChallengeRequest) },
  responses: { 200: jsonResponse("Challenge", AdminDeviceChallenge), ...problemResponses },
});

export const adminDeviceCheck = createRoute({
  operationId: "adminDeviceCheck",
  method: "post",
  path: "/v1/admin/checks/device",
  tags: ["admin"],
  security,
  summary: "Check the device's signature and record it on this sign-in session (owner only)",
  request: { body: jsonBody(AdminDeviceCheckRequest) },
  responses: { 200: jsonResponse("Check recorded", AdminCheck), ...problemResponses },
});

// --- Agent admin access (D-598): agents read with their own key, change only with a grant -------

export const askAdminAgentRequest = createRoute({
  operationId: "askAdminAgentRequest",
  method: "post",
  path: "/v1/admin/agent/requests",
  tags: ["admin"],
  security,
  summary: "An agent asks the owner for admin changes (owner only; the agent key's fresh check)",
  request: { body: jsonBody(AskAdminAgentRequest) },
  responses: { 200: jsonResponse("Request", AdminAgentRequest), ...problemResponses },
});

export const adminAgentRequests = createRoute({
  operationId: "adminAgentRequests",
  method: "get",
  path: "/v1/admin/agent/requests",
  tags: ["admin"],
  security,
  summary: "Recent agent requests and what agents did (owner only)",
  request: {
    query: z.object({
      /** Newest requests to return (default 20). */
      limit: z.coerce.number().int().min(1).max(500).optional(),
      /** Newest log lines to return (default 20). */
      log_limit: z.coerce.number().int().min(1).max(1000).optional(),
    }),
  },
  responses: { 200: jsonResponse("Requests", AdminAgentRequestList), 401: e401, 403: e403 },
});

export const adminAgentRequest = createRoute({
  operationId: "adminAgentRequest",
  method: "get",
  path: "/v1/admin/agent/requests/{id}",
  tags: ["admin"],
  security,
  summary: "One agent request: waiting, approved, denied, expired or ended (owner only)",
  request: { params: z.object({ id: Uuid }) },
  responses: { 200: jsonResponse("Request", AdminAgentRequest), ...problemResponses },
});

export const approveAdminAgentRequest = createRoute({
  operationId: "approveAdminAgentRequest",
  method: "post",
  path: "/v1/admin/agent/requests/{id}/approve",
  tags: ["admin"],
  security,
  summary:
    "Approve an agent's request (owner only; a fresh passkey, Face ID or sign-in, not the PIN)",
  request: { params: z.object({ id: Uuid }) },
  responses: { 200: jsonResponse("Request", AdminAgentRequest), ...problemResponses },
});

export const denyAdminAgentRequest = createRoute({
  operationId: "denyAdminAgentRequest",
  method: "post",
  path: "/v1/admin/agent/requests/{id}/deny",
  tags: ["admin"],
  security,
  summary: "Deny an agent's request (owner only)",
  request: { params: z.object({ id: Uuid }) },
  responses: { 200: jsonResponse("Request", AdminAgentRequest), ...problemResponses },
});

export const endAdminAgentRequest = createRoute({
  operationId: "endAdminAgentRequest",
  method: "post",
  path: "/v1/admin/agent/requests/{id}/end",
  tags: ["admin"],
  security,
  summary: "End an agent's grant now: the owner's Stop or the agent's own done (owner only)",
  request: { params: z.object({ id: Uuid }) },
  responses: { 200: jsonResponse("Request", AdminAgentRequest), ...problemResponses },
});
