import { createRoute, z } from "@hono/zod-openapi";
import {
  AccountConnectStatus,
  AppCatalog,
  ConnectAppRequest,
  ConnectAppResponse,
  ConnectFlowStatus,
  ConnectServerRequest,
  ProbeServerRequest,
  ProbeServerResponse,
  ProviderAccount,
  ProviderApp,
  ProviderConnectRequest,
  SetAccountBotsRequest,
  UpdateIntegrationAccountRequest,
  UpdateIntegrationRequest,
} from "../apps.ts";
import { Integration, IntegrationAccount } from "../autonomy.ts";
import { jsonBody, jsonResponse, problemResponses, Uuid } from "../common.ts";

const security = [{ bearerAuth: [] }];
const { 400: e400, 401: e401, 403: e403, 404: e404 } = problemResponses;
const idParam = z.object({ id: Uuid });
const accountParams = z.object({ id: Uuid, accountId: Uuid });
const Ok = z.object({ ok: z.boolean() });

export const listApps = createRoute({
  operationId: "listApps",
  method: "get",
  path: "/v1/apps",
  tags: ["integrations"],
  security,
  summary: "Built-in apps (vendors' hosted MCP servers) people can connect in one step",
  request: {
    query: z.object({
      org_id: Uuid.optional().openapi({
        description: "Also list apps this workspace's packs brought",
      }),
    }),
  },
  responses: { 200: jsonResponse("Catalog", AppCatalog), 401: e401 },
});

export const connectApp = createRoute({
  operationId: "connectApp",
  method: "post",
  path: "/v1/apps/connect",
  tags: ["integrations"],
  security,
  summary: "Connect a built-in app: with an API key at once, or start an OAuth sign-in",
  request: { body: jsonBody(ConnectAppRequest) },
  responses: {
    200: jsonResponse("Connected, or a sign-in to open", ConnectAppResponse),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
  },
});

export const probeServer = createRoute({
  operationId: "probeServer",
  method: "post",
  path: "/v1/apps/probe",
  tags: ["integrations"],
  security,
  summary: "How an MCP server at an address lets people in: nothing, a browser sign-in, or a key",
  request: { body: jsonBody(ProbeServerRequest) },
  responses: {
    200: jsonResponse("What the server asked for", ProbeServerResponse),
    400: e400,
    401: e401,
    403: e403,
  },
});

export const connectServer = createRoute({
  operationId: "connectServer",
  method: "post",
  path: "/v1/apps/connect-server",
  tags: ["integrations"],
  security,
  summary: "Connect an MCP server by address: at once, with a key, or start a browser sign-in",
  request: { body: jsonBody(ConnectServerRequest) },
  responses: {
    200: jsonResponse("Connected, or a sign-in to open", ConnectAppResponse),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
  },
});

export const connectStatus = createRoute({
  operationId: "connectStatus",
  method: "get",
  path: "/v1/apps/connect/{id}",
  tags: ["integrations"],
  security,
  summary: "Whether an OAuth sign-in has finished",
  request: { params: idParam },
  responses: { 200: jsonResponse("Status", ConnectFlowStatus), 401: e401, 404: e404 },
});

export const updateIntegration = createRoute({
  operationId: "updateIntegration",
  method: "patch",
  path: "/v1/integrations/{id}",
  tags: ["integrations"],
  security,
  request: { params: idParam, body: jsonBody(UpdateIntegrationRequest) },
  responses: { 200: jsonResponse("Updated", Integration), 401: e401, 403: e403, 404: e404 },
});

export const deleteIntegration = createRoute({
  operationId: "deleteIntegration",
  method: "delete",
  path: "/v1/integrations/{id}",
  tags: ["integrations"],
  security,
  summary: "Disconnect: removes it from every bot and deletes its stored credential",
  request: { params: idParam },
  responses: { 200: jsonResponse("Removed", Ok), 401: e401, 403: e403, 404: e404 },
});

export const listProviderApps = createRoute({
  operationId: "listProviderApps",
  method: "get",
  path: "/v1/integrations/{id}/provider/apps",
  tags: ["integrations"],
  security,
  summary: "Search a Composio or Pipedream connection's app directory",
  request: { params: idParam, query: z.object({ q: z.string().max(100).optional() }) },
  responses: {
    200: jsonResponse("Apps", z.object({ items: z.array(ProviderApp) }).openapi("ProviderAppList")),
    400: e400,
    401: e401,
    404: e404,
  },
});

export const connectProviderApp = createRoute({
  operationId: "connectProviderApp",
  method: "post",
  path: "/v1/integrations/{id}/provider/connect",
  tags: ["integrations"],
  security,
  summary: "Add an app to a Composio or Pipedream connection and start signing in to it",
  request: { params: idParam, body: jsonBody(ProviderConnectRequest) },
  responses: {
    200: jsonResponse(
      "Sign-in page",
      z
        .object({ redirect_url: z.string(), account_id: Uuid.optional() })
        .openapi("ProviderConnectResponse"),
    ),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
  },
});

export const listProviderAccounts = createRoute({
  operationId: "listProviderAccounts",
  method: "get",
  path: "/v1/integrations/{id}/provider/accounts",
  tags: ["integrations"],
  security,
  summary: "Accounts signed in through a Composio or Pipedream connection",
  request: { params: idParam },
  responses: {
    200: jsonResponse(
      "Accounts",
      z.object({ items: z.array(ProviderAccount) }).openapi("ProviderAccountList"),
    ),
    400: e400,
    401: e401,
    404: e404,
  },
});

export const getIntegrationAccountStatus = createRoute({
  operationId: "getIntegrationAccountStatus",
  method: "get",
  path: "/v1/integrations/{id}/accounts/{accountId}/status",
  tags: ["integrations"],
  security,
  summary: "Poll sign-in status for a specific hub integration account",
  request: { params: accountParams },
  responses: {
    200: jsonResponse("Account connect status", AccountConnectStatus),
    400: e400,
    401: e401,
    404: e404,
  },
});

export const updateIntegrationAccount = createRoute({
  operationId: "updateIntegrationAccount",
  method: "patch",
  path: "/v1/integrations/{id}/accounts/{accountId}",
  tags: ["integrations"],
  security,
  summary: "Rename a hub integration account or set it as the default for its app",
  request: { params: accountParams, body: jsonBody(UpdateIntegrationAccountRequest) },
  responses: {
    200: jsonResponse("Updated account", IntegrationAccount),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
  },
});

export const deleteIntegrationAccount = createRoute({
  operationId: "deleteIntegrationAccount",
  method: "delete",
  path: "/v1/integrations/{id}/accounts/{accountId}",
  tags: ["integrations"],
  security,
  summary: "Disconnect a single account inside a Composio or Pipedream hub integration",
  request: { params: accountParams },
  responses: {
    200: jsonResponse("Removed", Ok),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
  },
});

export const setIntegrationAccountBots = createRoute({
  operationId: "setIntegrationAccountBots",
  method: "put",
  path: "/v1/integrations/{id}/accounts/{accountId}/bots",
  tags: ["integrations"],
  security,
  summary: "Set which bots may access a specific hub integration account",
  request: { params: accountParams, body: jsonBody(SetAccountBotsRequest) },
  responses: {
    200: jsonResponse("Updated bot access", z.object({ ok: z.boolean(), bot_ids: z.array(Uuid) })),
    400: e400,
    401: e401,
    403: e403,
    404: e404,
  },
});
