import { createRoute, z } from "@hono/zod-openapi";
import {
  AnswerMcpQuestionBody,
  Approval,
  ApprovalDecisionRequest,
  AttachIntegrationRequest,
  AvailableAppTrigger,
  BotSecretRequest,
  CreatedRoutine,
  CreateIntegrationRequest,
  CreateRoutineRequest,
  CreateSecretRequest,
  CreateTaskCommentRequest,
  CreateTaskRequest,
  FulfillSecretRequestBody,
  Integration,
  IntegrationTestResult,
  McpQuestion,
  RotateWebhookSecretResponse,
  Routine,
  RoutineDelivery,
  Secret,
  Task,
  TaskComment,
  Template,
  TestRoutineTriggerRequest,
  TestRoutineTriggerResponse,
  UpdateRoutineRequest,
  UpdateTaskRequest,
} from "../autonomy.ts";
import { IdempotencyKeyHeader, jsonBody, jsonResponse, problemResponses, Uuid } from "../common.ts";
import { ShareTakeoverLoginBody } from "../computers.ts";

const security = [{ bearerAuth: [] }];
const { 400: e400, 401: e401, 403: e403, 404: e404, 409: e409, 429: e429 } = problemResponses;
const list = <T extends z.ZodType>(name: string, item: T) =>
  z.object({ items: z.array(item) }).openapi(name);
const idParam = z.object({ id: Uuid });
const orgQuery = z.object({ org_id: Uuid });

export const listApprovals = createRoute({
  operationId: "listApprovals",
  method: "get",
  path: "/v1/approvals",
  tags: ["approvals"],
  security,
  request: {
    query: orgQuery.extend({
      status: z.enum(["pending", "approved", "denied", "expired"]).optional(),
    }),
  },
  responses: { 200: jsonResponse("Newest first", list("ApprovalList", Approval)), 401: e401 },
});

export const decideApproval = createRoute({
  operationId: "decideApproval",
  method: "post",
  path: "/v1/approvals/{id}/decision",
  tags: ["approvals"],
  security,
  summary:
    "Approve or deny; denying cancels that step only. A watch key is refused an allow it may not give (403 watch_allow_refused, watch_always_allow) and is held to its minute (429)",
  request: { params: idParam, body: jsonBody(ApprovalDecisionRequest) },
  responses: {
    200: jsonResponse("Decided", Approval),
    401: e401,
    403: e403,
    404: e404,
    409: e409,
    429: e429,
  },
});

export const listSecrets = createRoute({
  operationId: "listSecrets",
  method: "get",
  path: "/v1/secrets",
  tags: ["secrets"],
  security,
  request: { query: orgQuery },
  responses: { 200: jsonResponse("Secret metadata", list("SecretList", Secret)), 401: e401 },
});

export const createSecret = createRoute({
  operationId: "createSecret",
  method: "post",
  path: "/v1/secrets",
  tags: ["secrets"],
  security,
  summary: "Create a named secret with allowed hosts (value stored in Vault)",
  request: { headers: IdempotencyKeyHeader, body: jsonBody(CreateSecretRequest) },
  responses: { 201: jsonResponse("Created", Secret), 400: e400, 401: e401, 403: e403, 409: e409 },
});

export const deleteSecret = createRoute({
  operationId: "deleteSecret",
  method: "delete",
  path: "/v1/secrets/{id}",
  tags: ["secrets"],
  security,
  request: { params: idParam },
  responses: {
    200: jsonResponse("Deleted", z.object({ deleted: Uuid }).openapi("DeletedId")),
    401: e401,
    403: e403,
    404: e404,
  },
});

export const listSecretRequests = createRoute({
  operationId: "listSecretRequests",
  method: "get",
  path: "/v1/secrets/requests",
  tags: ["secrets"],
  security,
  summary: "Bots waiting for a secret (pending requests you can see)",
  request: { query: orgQuery },
  responses: {
    200: jsonResponse("Secret requests", list("BotSecretRequestList", BotSecretRequest)),
    401: e401,
  },
});

export const fulfillSecretRequest = createRoute({
  operationId: "fulfillSecretRequest",
  method: "post",
  path: "/v1/secrets/requests/{id}/fulfill",
  tags: ["secrets"],
  security,
  summary: "Save the value a bot asked for (into Vault, for that bot and those hosts only)",
  request: { params: idParam, body: jsonBody(FulfillSecretRequestBody) },
  responses: {
    200: jsonResponse("Fulfilled", BotSecretRequest),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
    409: e409,
  },
});

export const declineSecretRequest = createRoute({
  operationId: "declineSecretRequest",
  method: "post",
  path: "/v1/secrets/requests/{id}/decline",
  tags: ["secrets"],
  security,
  summary: "Decline a bot's request for a secret; the bot continues without it",
  request: { params: idParam },
  responses: {
    200: jsonResponse("Declined", BotSecretRequest),
    401: e401,
    403: e403,
    404: e404,
    409: e409,
  },
});

export const shareSecretRequestLogin = createRoute({
  operationId: "shareSecretRequestLogin",
  method: "post",
  path: "/v1/secrets/requests/{id}/login",
  tags: ["secrets"],
  security,
  summary:
    "Answer a sign-in card with a login: saved to Vault for that bot and site only, then the bot signs in itself (D-511)",
  request: { params: idParam, body: jsonBody(ShareTakeoverLoginBody) },
  responses: {
    200: jsonResponse("Login saved", BotSecretRequest),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
    409: e409,
  },
});

export const signInOnPage = createRoute({
  operationId: "signInOnPage",
  method: "post",
  path: "/v1/secrets/requests/{id}/on-page",
  tags: ["secrets"],
  security,
  summary:
    "Answer a sign-in card by signing in on the page yourself, in the browser inside the app; the bot waits for Hand Back (D-511)",
  request: { params: idParam },
  responses: {
    200: jsonResponse("Signing in on the page", BotSecretRequest),
    401: e401,
    403: e403,
    404: e404,
    409: e409,
  },
});

export const answerMcpQuestion = createRoute({
  operationId: "answerMcpQuestion",
  method: "post",
  path: "/v1/mcp-questions/{id}/answer",
  tags: ["integrations"],
  security,
  summary:
    "Answer a connected MCP server's question (or decline it); the bot's call continues with it",
  request: { params: idParam, body: jsonBody(AnswerMcpQuestionBody) },
  responses: {
    200: jsonResponse("Answered", McpQuestion),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
    409: e409,
  },
});

export const listIntegrations = createRoute({
  operationId: "listIntegrations",
  method: "get",
  path: "/v1/integrations",
  tags: ["integrations"],
  security,
  request: { query: orgQuery },
  responses: { 200: jsonResponse("Integrations", list("IntegrationList", Integration)), 401: e401 },
});

export const createIntegration = createRoute({
  operationId: "createIntegration",
  method: "post",
  path: "/v1/integrations",
  tags: ["integrations"],
  security,
  summary: "Add an MCP server, OpenAPI source, Composio or Pipedream Connect",
  request: { headers: IdempotencyKeyHeader, body: jsonBody(CreateIntegrationRequest) },
  responses: {
    201: jsonResponse("Created", Integration),
    400: e400,
    401: e401,
    403: e403,
    409: e409,
  },
});

export const testIntegration = createRoute({
  operationId: "testIntegration",
  method: "post",
  path: "/v1/integrations/{id}/test",
  tags: ["integrations"],
  security,
  summary: "List tools to prove the connection works (refreshes the tool cache)",
  request: { params: idParam },
  responses: {
    200: jsonResponse("Result", IntegrationTestResult),
    401: e401,
    403: e403,
    404: e404,
  },
});

export const attachIntegration = createRoute({
  operationId: "attachIntegration",
  method: "post",
  path: "/v1/bots/{id}/integrations",
  tags: ["integrations"],
  security,
  summary: "Let a bot use an integration's tools (optionally only some)",
  request: { params: idParam, body: jsonBody(AttachIntegrationRequest) },
  responses: {
    200: jsonResponse("Attached", z.object({ ok: z.boolean() }).openapi("Ok")),
    400: e400,
    401: e401,
    404: e404,
  },
});

/** Backward-compatibility flags for older app builds that strictly decode enums. */
const AllEventsQuery = z.object({
  all_events: z.enum(["true", "false"]).optional().openapi({
    description:
      "true: include browser trigger events (site_opened, download_done, bookmark_added) in `device`; app builds before D-323 can't read them",
  }),
  all_triggers: z.enum(["true", "false"]).optional().openapi({
    description:
      "true: return trigger='app_event' verbatim; older app builds without app_event receive it projected as 'webhook' so strict Dart enum decoding never fails",
  }),
});

export const listRoutines = createRoute({
  operationId: "listRoutines",
  method: "get",
  path: "/v1/bots/{id}/routines",
  tags: ["routines"],
  security,
  request: { params: idParam, query: AllEventsQuery },
  responses: { 200: jsonResponse("Routines", list("RoutineList", Routine)), 401: e401, 404: e404 },
});

export const createRoutine = createRoute({
  operationId: "createRoutine",
  method: "post",
  path: "/v1/routines",
  tags: ["routines"],
  security,
  summary: "Schedule a routine (cron in a timezone) or create a GitHub/custom webhook trigger",
  request: { headers: IdempotencyKeyHeader, body: jsonBody(CreateRoutineRequest) },
  responses: { 201: jsonResponse("Created", CreatedRoutine), 400: e400, 401: e401, 404: e404 },
});

export const updateRoutine = createRoute({
  operationId: "updateRoutine",
  method: "patch",
  path: "/v1/routines/{id}",
  tags: ["routines"],
  security,
  request: { params: idParam, query: AllEventsQuery, body: jsonBody(UpdateRoutineRequest) },
  responses: { 200: jsonResponse("Updated", Routine), 400: e400, 401: e401, 404: e404 },
});

export const deleteRoutine = createRoute({
  operationId: "deleteRoutine",
  method: "delete",
  path: "/v1/routines/{id}",
  tags: ["routines"],
  security,
  summary: "Delete a routine (its past runs and conversation are kept)",
  request: { params: idParam },
  responses: {
    200: jsonResponse("Deleted", z.object({ deleted: Uuid }).openapi("DeletedRoutine")),
    401: e401,
    404: e404,
  },
});

export const runRoutine = createRoute({
  operationId: "runRoutine",
  method: "post",
  path: "/v1/routines/{id}/run",
  tags: ["routines"],
  security,
  summary: "Run a routine now",
  request: { params: idParam },
  responses: {
    202: jsonResponse("Started", z.object({ run_id: Uuid }).openapi("RunStarted")),
    401: e401,
    404: e404,
  },
});

export const listRoutineDeliveries = createRoute({
  operationId: "listRoutineDeliveries",
  method: "get",
  path: "/v1/routines/{id}/deliveries",
  tags: ["routines"],
  security,
  summary:
    "Recent event deliveries for an event-triggered routine (matched, filtered, skipped, errors)",
  request: {
    params: idParam,
    query: z.object({ limit: z.coerce.number().int().min(1).max(100).optional() }),
  },
  responses: {
    200: jsonResponse("Deliveries", list("RoutineDeliveryList", RoutineDelivery)),
    401: e401,
    404: e404,
  },
});

export const testRoutineTrigger = createRoute({
  operationId: "testRoutineTrigger",
  method: "post",
  path: "/v1/routines/{id}/test-trigger",
  tags: ["routines"],
  security,
  summary:
    "Test an event routine's filters and semantic gate (dry-run by default) or fire a live test run",
  request: { params: idParam, body: jsonBody(TestRoutineTriggerRequest) },
  responses: {
    200: jsonResponse("Test result", TestRoutineTriggerResponse),
    400: e400,
    401: e401,
    404: e404,
  },
});

export const rotateRoutineWebhookSecret = createRoute({
  operationId: "rotateRoutineWebhookSecret",
  method: "post",
  path: "/v1/routines/{id}/rotate-webhook-secret",
  tags: ["routines"],
  security,
  summary: "Rotate a webhook or GitHub routine's signing secret (returned once)",
  request: { params: idParam },
  responses: {
    200: jsonResponse("Rotated secret", RotateWebhookSecretResponse),
    400: e400,
    401: e401,
    404: e404,
  },
});

export const claimRoutineWebhookSecret = createRoute({
  operationId: "claimRoutineWebhookSecret",
  method: "post",
  path: "/v1/routines/{id}/claim-webhook-secret",
  tags: ["routines"],
  security,
  summary: "Reveal a bot-created webhook routine's signing secret once (creator-only, 15-min TTL)",
  request: { params: idParam },
  responses: {
    200: jsonResponse("Claimed secret", RotateWebhookSecretResponse),
    401: e401,
    403: e403,
    404: e404,
  },
});

export const listAppTriggers = createRoute({
  operationId: "listAppTriggers",
  method: "get",
  path: "/v1/apps/triggers",
  tags: ["routines"],
  security,
  summary:
    "List available app_event triggers for connected Composio apps in a workspace (optionally scoped to a bot)",
  request: {
    query: orgQuery.extend({
      bot_id: Uuid.optional(),
      integration_id: Uuid.optional(),
      toolkit: z.string().max(80).optional(),
    }),
  },
  responses: {
    200: jsonResponse(
      "Available app triggers",
      list("AvailableAppTriggerList", AvailableAppTrigger),
    ),
    401: e401,
  },
});

export const listTemplates = createRoute({
  operationId: "listTemplates",
  method: "get",
  path: "/v1/templates",
  tags: ["bots"],
  security,
  responses: { 200: jsonResponse("Starter bots", list("TemplateList", Template)), 401: e401 },
});

export const listTasks = createRoute({
  operationId: "listTasks",
  method: "get",
  path: "/v1/tasks",
  tags: ["tasks"],
  security,
  request: { query: orgQuery.extend({ project_id: Uuid.optional() }) },
  responses: { 200: jsonResponse("The shared task board", list("TaskList", Task)), 401: e401 },
});

export const createTask = createRoute({
  operationId: "createTask",
  method: "post",
  path: "/v1/tasks",
  tags: ["tasks"],
  security,
  summary: "Create a ticket; assigning a bot starts its work",
  request: { body: jsonBody(CreateTaskRequest) },
  responses: { 201: jsonResponse("Created", Task), 400: e400, 401: e401, 404: e404 },
});

export const updateTask = createRoute({
  operationId: "updateTask",
  method: "patch",
  path: "/v1/tasks/{id}",
  tags: ["tasks"],
  security,
  summary: "Change a ticket (moving, reassigning, editing); a newly assigned bot starts its work",
  request: { params: idParam, body: jsonBody(UpdateTaskRequest) },
  responses: { 200: jsonResponse("Updated", Task), 400: e400, 401: e401, 404: e404 },
});

export const deleteTask = createRoute({
  operationId: "deleteTask",
  method: "delete",
  path: "/v1/tasks/{id}",
  tags: ["tasks"],
  security,
  request: { params: idParam },
  responses: { 204: { description: "Deleted" }, 401: e401, 404: e404 },
});

export const listTaskComments = createRoute({
  operationId: "listTaskComments",
  method: "get",
  path: "/v1/tasks/{id}/comments",
  tags: ["tasks"],
  security,
  request: { params: idParam },
  responses: {
    200: jsonResponse("Comments, oldest first", list("TaskCommentList", TaskComment)),
    401: e401,
    404: e404,
  },
});

export const createTaskComment = createRoute({
  operationId: "createTaskComment",
  method: "post",
  path: "/v1/tasks/{id}/comments",
  tags: ["tasks"],
  security,
  summary: "Comment on a ticket; a comment on a bot's ticket wakes that bot",
  request: { params: idParam, body: jsonBody(CreateTaskCommentRequest) },
  responses: { 201: jsonResponse("Posted", TaskComment), 400: e400, 401: e401, 404: e404 },
});

const webhook = (kind: "github" | "custom" | "routine") =>
  createRoute({
    operationId:
      kind === "github" ? "githubWebhook" : kind === "custom" ? "customWebhook" : "routineWebhook",
    method: "post",
    path: `/hooks/${kind}/{routine_id}`,
    tags: ["webhooks"],
    summary:
      kind === "github"
        ? "GitHub webhook for a routine (X-Hub-Signature-256)"
        : "Webhook for a routine (Standard Webhooks, GitHub, Linear, Sentry, Stripe, X-Casama-Signature, or Bearer)",
    request: { params: z.object({ routine_id: Uuid }) },
    responses: {
      202: jsonResponse(
        "Accepted for verification",
        z.object({ accepted: z.boolean() }).openapi("Accepted"),
      ),
      413: { description: "Body too large" },
    },
  });
export const githubWebhook = webhook("github");
export const customWebhook = webhook("custom");
export const routineWebhook = webhook("routine");
