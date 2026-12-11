import { createRoute, z } from "@hono/zod-openapi";
import { AdminAuditList, AdminAuditQuery } from "../admin-audit.ts";
import { jsonResponse, problemResponses } from "../common.ts";

/** The owner action log (docs/ADMIN-VISIBILITY-PLAN.md §4 item 5): Admin → Security. */
const security = [{ bearerAuth: [] }];

export const adminAuditLog = createRoute({
  operationId: "adminAuditLog",
  method: "get",
  path: "/v1/admin/audit-log",
  tags: ["admin"],
  security,
  summary: "Owner actions, console sign-ins, admin checks and agent use (owner only)",
  request: { query: AdminAuditQuery },
  responses: { 200: jsonResponse("Activity", AdminAuditList), ...problemResponses },
});

export const adminAuditLogExport = createRoute({
  operationId: "adminAuditLogExport",
  method: "get",
  path: "/v1/admin/audit-log/export",
  tags: ["admin"],
  security,
  summary: "The same list as CSV, up to 10,000 rows (owner only)",
  request: { query: AdminAuditQuery.omit({ limit: true, offset: true }) },
  responses: {
    200: { description: "CSV", content: { "text/csv": { schema: z.string() } } },
    ...problemResponses,
  },
});
