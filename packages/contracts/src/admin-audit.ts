import { z } from "@hono/zod-openapi";

/**
 * The owner action log (docs/ADMIN-VISIBILITY-PLAN.md §4 item 5): changes made through the admin
 * API, console sign-ins and admin checks, and what agents did (D-598), in one list.
 */
export const AdminAuditEntry = z
  .object({
    /** `a<n>` for an owner action, `g<n>` for an agent log line. */
    id: z.string(),
    at: z.string().datetime({ offset: true }),
    actor_id: z.string().nullable(),
    /** The actor's email when it happened. */
    actor_email: z.string().nullable(),
    /** `owner` or `agent`. */
    kind: z.string(),
    method: z.string(),
    /** The matched route pattern, e.g. `/v1/admin/orgs/{id}/suspend`. */
    route: z.string(),
    /** The operation id, e.g. `suspendOrg`, or `consoleSignIn`. */
    operation: z.string(),
    /** `user`, `org`, `domain`, …, or null when the action has no single target. */
    target_type: z.string().nullable(),
    target_id: z.string().nullable(),
    summary: z.string(),
    /** The response status: 2xx done, anything else refused. */
    status: z.number().int(),
    /** Redacted: field names sent, short values for actions on one target, never secrets. */
    details: z.record(z.string(), z.unknown()),
    ip_country: z.string().nullable(),
    user_agent: z.string().nullable(),
  })
  .openapi("AdminAuditEntry");

export const AdminAuditQuery = z.object({
  q: z.string().max(200).optional(),
  /** A user id, or part of an email. */
  actor: z.string().max(200).optional(),
  kind: z.enum(["owner", "agent"]).optional(),
  target_type: z.string().max(60).optional(),
  target_id: z.string().max(200).optional(),
  operation: z.string().max(120).optional(),
  /** Only refused (non-2xx) or only done (2xx) entries. */
  outcome: z.enum(["done", "refused"]).optional(),
  from: z.string().datetime({ offset: true }).optional(),
  to: z.string().datetime({ offset: true }).optional(),
  limit: z.coerce.number().int().min(1).max(500).optional(),
  offset: z.coerce.number().int().min(0).optional(),
});

export const AdminAuditList = z
  .object({
    items: z.array(AdminAuditEntry),
    total: z.number().int(),
    has_more: z.boolean(),
    /** Over every match, not the page. */
    counts: z.object({
      owner: z.number().int(),
      agent: z.number().int(),
      refused: z.number().int(),
    }),
  })
  .openapi("AdminAuditList");
