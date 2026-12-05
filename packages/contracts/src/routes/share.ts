import { createRoute, z } from "@hono/zod-openapi";
import { problemResponses } from "../common.ts";

/**
 * Sharing (docs/SHARE-GROWTH-PLAN.md): the picture an invite link unfurls with, and run replays
 * (a short video of a bot's screen, made from frames the app already has).
 */
const security = [{ bearerAuth: [] }];
const { 400: e400, 401: e401, 429: e429 } = problemResponses;
const tags = ["share"];
const binary = (types: string[]) =>
  Object.fromEntries(types.map((t) => [t, { schema: z.string().openapi({ format: "binary" }) }]));

export const getInviteCard = createRoute({
  operationId: "getInviteCard",
  method: "get",
  path: "/v1/share/invite-card",
  tags,
  summary: "The 1200×630 preview picture of an invite link (no sign-in, cached for a day)",
  description:
    "Drawn for the friend the link was made for: `to` is their first name (first word only, letters, `-` and `'`, at most 24; anything else draws the card without a name), `l` the link's language. The inviter is never named. The site worker serves it at casama.ai/i/<code>/card.jpg. Errors: 429 rate_limited.",
  request: {
    query: z.object({
      to: z.string().max(200).optional().openapi({ example: "Maya" }),
      l: z.string().max(35).optional().openapi({ example: "pt-BR" }),
    }),
  },
  responses: {
    200: { description: "JPEG, 1200×630", content: binary(["image/jpeg"]) },
    429: e429,
  },
});

/** Not a zod schema on purpose: the handler reads the form itself (repeated file parts). */
const ReelForm = {
  type: "object" as const,
  required: ["frames", "orientation"],
  properties: {
    frames: {
      type: "array" as const,
      description:
        "The replay's frames in order: 6 to 150 JPEG or PNG pictures, each at most 1.5 MB, 60 MB in all. Send each as its own `frames` part (`frames[]` works too).",
      items: { type: "string" as const, format: "binary" },
    },
    orientation: {
      type: "string" as const,
      enum: ["wide", "tall"],
      description: "wide: 1920×1080. tall: 1080×1920 (stories).",
    },
  },
};

export const createReel = createRoute({
  operationId: "createReel",
  method: "post",
  path: "/v1/share/reels",
  tags,
  security,
  summary: "Make a short replay video (MP4) from a run's screen frames; nothing is kept",
  description:
    "Frames play at about 4 a second (at most 25 seconds; more frames are thinned evenly), letterboxed on a dark background with a small Casama mark, then a 2.5-second end card with your invite link. The video comes back in the response and isn't stored. 10 a day per person. Errors: 400 too_few_frames, 400 too_large, 400 bad_frame (not a JPEG or PNG, or unreadable), 400 bad_orientation, 429 reel_limit, 503 reels_unavailable (this server makes no videos: offer a picture instead), 503 reels_busy (try again shortly), 502 reel_failed.",
  request: {
    body: {
      required: true,
      content: { "multipart/form-data": { schema: ReelForm } },
    },
  },
  responses: {
    200: { description: "MP4 (H.264)", content: binary(["video/mp4"]) },
    400: e400,
    401: e401,
    429: e429,
    502: { description: "The video couldn't be made", content: e400.content },
    503: { description: "No videos on this server, or busy", content: e400.content },
  },
});
