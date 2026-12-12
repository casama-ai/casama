import { createRoute, z } from "@hono/zod-openapi";
import { jsonBody, jsonResponse, problemResponses } from "../common.ts";
import { EmailTicket, EmailTicketRequest, PublicConfig, SignupChallenge } from "../workspaces.ts";

const PoolStats = z.object({
  max: z.number().int(),
  in_use: z.number().int(),
  waiting: z.number().int(),
});

const Health = z
  .object({
    status: z.enum(["ok", "degraded"]),
    checks: z.record(z.string(), z.string()).optional(),
    pool: PoolStats.optional(),
    slow_pool: PoolStats.optional(),
    http_p95_ms: z.number().nullable().optional(),
  })
  .openapi("Health");

export const healthz = createRoute({
  operationId: "healthz",
  method: "get",
  path: "/healthz",
  tags: ["system"],
  responses: { 200: jsonResponse("Process is up", Health) },
});

export const readyz = createRoute({
  operationId: "readyz",
  method: "get",
  path: "/readyz",
  tags: ["system"],
  responses: {
    200: jsonResponse("Dependencies reachable", Health),
    503: jsonResponse("Not ready", Health),
  },
});

export const getConfig = createRoute({
  operationId: "getConfig",
  method: "get",
  path: "/v1/config",
  tags: ["system"],
  summary: "Public client configuration (no auth)",
  responses: { 200: jsonResponse("Client configuration", PublicConfig) },
});

export const getSignupChallenge = createRoute({
  operationId: "getSignupChallenge",
  method: "get",
  path: "/v1/signup/challenge",
  tags: ["system"],
  summary: "A proof-of-work puzzle for signing up when the server asks for one (no auth)",
  responses: { 200: jsonResponse("Challenge", SignupChallenge) },
});

export const createEmailTicket = createRoute({
  operationId: "createEmailTicket",
  method: "post",
  path: "/v1/auth/email-ticket",
  tags: ["system"],
  summary: "A ticket for a sign-in code, link or reset email (no auth)",
  description:
    "Checks the same proof as sign-up and this address's and IP's limits, then signs a ticket Auth's gateway accepts for a few minutes (AUTH-EMAIL-PROOF-PLAN). Answers the same whether or not the address has an account. Errors: 400 proof_failed, 409 email_tickets_unavailable, 429 email_limit.",
  request: { body: jsonBody(EmailTicketRequest) },
  responses: {
    200: jsonResponse("Ticket", EmailTicket),
    400: problemResponses[400],
    409: problemResponses[409],
    429: problemResponses[429],
  },
});
