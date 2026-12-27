import { createRoute, z } from "@hono/zod-openapi";
import { jsonBody, jsonResponse, Problem, problemResponses, Uuid } from "../common.ts";

const security = [{ bearerAuth: [] }];
const { 400: e400, 401: e401, 403: e403, 429: e429 } = problemResponses;
const e402 = {
  description: "Guest turn or spend limit reached",
  content: { "application/problem+json": { schema: Problem } },
};
const e503 = {
  description: "Preview model temporarily unavailable",
  content: { "application/problem+json": { schema: Problem } },
};
const tags = ["guest"];

const GuestHistoryItem = z
  .object({
    role: z.enum(["user", "assistant"]),
    text: z.string().min(1).max(2000),
  })
  .openapi("GuestHistoryItem");

const GuestTurnRequest = z
  .object({
    text: z.string().trim().min(1).max(1200),
    kind: z.enum(["quick_ask", "studio_image", "studio_doc", "other"]).optional(),
    device_claim_id: z.string().regex(/^[A-Za-z0-9_-]{16,128}$/),
    app_check_token: z.string().min(1).max(4096).optional(),
    history: z.array(GuestHistoryItem).max(4).optional(),
  })
  .openapi("GuestTurnRequest");

const GuestTurnResponse = z
  .object({
    reply: z.string(),
    turn_number: z.number().int().min(1),
    turns_remaining: z.number().int().min(0),
    requires_sign_in: z.boolean(),
  })
  .openapi("GuestTurnResponse");

const LinkGuestClaimRequest = z
  .object({
    org_id: Uuid,
    device_claim_id: z.string().regex(/^[A-Za-z0-9_-]{16,128}$/),
    preview_messages: z.array(GuestHistoryItem).max(4).optional(),
  })
  .openapi("LinkGuestClaimRequest");

const LinkGuestClaimResponse = z
  .object({
    linked: z.boolean(),
    deducted_usd: z.number(),
    imported_messages: z.number().int(),
  })
  .openapi("LinkGuestClaimResponse");

export const guestTurn = createRoute({
  operationId: "guestTurn",
  method: "post",
  path: "/v1/guest/turn",
  tags,
  summary: "Hardened zero-leak deferred-login preview turn (D-702)",
  description:
    "Stateless fast-model preview turn for mobile visitors before sign-in. Requires Firebase App Check in production, X-Casama-Device-Claim-Id, and passes atomic per-device/IP/subnet/global spend caps.",
  request: {
    body: jsonBody(GuestTurnRequest),
  },
  responses: {
    200: jsonResponse("GuestTurnResponse", GuestTurnResponse),
    400: e400,
    402: e402,
    403: e403,
    429: e429,
    503: e503,
  },
});

export const linkGuestClaim = createRoute({
  operationId: "linkGuestClaim",
  method: "post",
  path: "/v1/guest/link",
  tags,
  security,
  summary: "Link a mobile guest preview device claim to the signed-in account (D-702)",
  description:
    "Binds the guest claim hash to the new workspace so guest spend is deducted from the post-signup free cap (zero double-dipping).",
  request: {
    body: jsonBody(LinkGuestClaimRequest),
  },
  responses: {
    200: jsonResponse("LinkGuestClaimResponse", LinkGuestClaimResponse),
    400: e400,
    401: e401,
    403: e403,
  },
});
