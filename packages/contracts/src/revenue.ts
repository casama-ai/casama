import { z } from "@hono/zod-openapi";

/**
 * Admin → Revenue (docs/ADMIN-VISIBILITY-PLAN.md §4 items 1 and 9): money in from the billing
 * data the server already stores (`subscriptions`, `billing_charges`, `funnel_events`). Team
 * accounts' workspaces and test purchases are left out, as on Growth.
 */
const Day = z.string().regex(/^\d{4}-\d{2}-\d{2}$/);

export const AdminRevenueQuery = z.object({
  days: z.coerce.number().int().min(1).max(366).optional(),
  from: Day.optional(),
  to: Day.optional(),
});

/** One period's money and subscriber moves. */
export const AdminRevenuePeriod = z
  .object({
    charges: z.number().int(),
    gross_usd: z.number().openapi({ description: "Charged, refunds taken off" }),
    net_usd: z.number().openapi({ description: "After tax and store fees, refunds taken off" }),
    refunded_usd: z.number(),
    refunds: z
      .number()
      .int()
      .openapi({ description: "Charges in the period refunded in part or whole" }),
    unpriced_charges: z
      .number()
      .int()
      .openapi({ description: "Charges whose net isn't known yet" }),
    paying_users: z.number().int().openapi({ description: "Workspace owners with a paid charge" }),
    arpu_usd: z.number().nullable().openapi({ description: "gross_usd per paying user" }),
    new_subscribers: z.number().int().openapi({ description: "First paid subscription" }),
    reactivated: z
      .number()
      .int()
      .openapi({ description: "Paid again after an earlier plan ended" }),
    churned: z.number().int().openapi({ description: "Paid subscriptions that ended" }),
    trials_started: z.number().int(),
    trials_converted: z
      .number()
      .int()
      .openapi({ description: "Of trials_started, people who have paid since" }),
    mrr_end_usd: z.number().openapi({ description: "MRR at the end of the period (estimated)" }),
  })
  .openapi("AdminRevenuePeriod");

const Money = {
  charges: z.number().int(),
  gross_usd: z.number(),
  net_usd: z.number(),
  previous_gross_usd: z.number(),
};

export const AdminRevenue = z
  .object({
    from: z.string(),
    to: z.string(),
    days: z.number().int(),
    mrr_usd: z
      .number()
      .openapi({ description: "Monthly recurring revenue of live paid plans now" }),
    arr_usd: z.number(),
    paying_subscribers: z.number().int(),
    trialing: z.number().int(),
    comp_active: z.number().int(),
    test_active: z.number().int(),
    current: AdminRevenuePeriod,
    /** The same number of days right before `from`. */
    previous: AdminRevenuePeriod,
    by_day: z.array(
      z
        .object({
          date: z.string(),
          mrr_usd: z.number().openapi({ description: "Estimated from plan start and end" }),
          subscribers: z.number().int(),
          gross_usd: z.number(),
          net_usd: z.number(),
          refunded_usd: z.number(),
        })
        .openapi("AdminRevenueDay"),
    ),
    by_plan: z.array(
      z
        .object({
          plan_code: z.string(),
          name: z.string(),
          subscribers: z.number().int(),
          mrr_usd: z.number(),
          ...Money,
        })
        .openapi("AdminRevenuePlan"),
    ),
    by_source: z.array(
      z
        .object({ source: z.string(), refunded_usd: z.number(), ...Money })
        .openapi("AdminRevenueSource"),
    ),
    by_kind: z.array(z.object({ kind: z.string(), ...Money }).openapi("AdminRevenueKind")),
    by_country: z.array(
      z
        .object({
          country: z.string().openapi({ description: "ISO code, or 'unknown'" }),
          paying_users: z.number().int(),
          ...Money,
        })
        .openapi("AdminRevenueCountry"),
    ),
    promotions: z
      .object({
        codes: z.array(
          z
            .object({
              code: z.string(),
              charges: z.number().int(),
              redeemers: z.number().int().openapi({ description: "Workspaces that paid with it" }),
              gross_usd: z.number(),
              net_usd: z.number(),
              discount_usd: z.number().nullable().openapi({
                description: "List price minus what was charged; null when no list price is known",
              }),
              retained: z
                .number()
                .int()
                .openapi({ description: "Redeemers on a live paid plan now" }),
            })
            .openapi("AdminRevenueCode"),
        ),
        comps_started: z.number().int().openapi({ description: "Free plans given in the period" }),
        comps_paid: z
          .number()
          .int()
          .openapi({ description: "Of them, workspaces with a paid charge after the free plan" }),
        resets: z.array(
          z
            .object({
              campaign_id: z.string(),
              name: z.string(),
              used: z.number().int(),
              upgraded: z
                .number()
                .int()
                .openapi({ description: "Started a plan within 14 days of using the reset" }),
            })
            .openapi("AdminRevenueReset"),
        ),
      })
      .openapi("AdminRevenuePromotions"),
  })
  .openapi("AdminRevenue");
