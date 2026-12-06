/** Small pieces the panel's views share. */
import { CasamaError } from "@casama/client";
import { trackLimitCardAction, trackLimitCardShown } from "../lib/analytics.ts";
import {
  billingUrl,
  errorCodeOf,
  limitCardHint,
  limitCardTitle,
  needsPlan,
  planMessage,
} from "../lib/billing.ts";
import { h } from "../lib/dom.ts";
import { i18n } from "../lib/i18n.ts";
import { NoAccessError } from "../lib/page.ts";
import { UnreachableError } from "../lib/session.ts";
import { activeAccount } from "../lib/store.ts";

export interface LimitCardOptions {
  code?: string | null;
  surface?: string;
  testId?: string;
  resetsAt?: string | null;
  availableResets?: number;
  onUseReset?: () => Promise<void>;
  onDismiss?: () => void;
}

/** "See plans": opens Billing for the active account (native app on Safari, web app elsewhere). */
export function seePlans(opts?: {
  code?: string;
  surface?: string;
  primary?: boolean;
}): HTMLElement {
  return h(
    "button",
    {
      type: "button",
      className: opts?.primary ? "primary" : "link",
      "data-testid": "see-plans",
      onClick: async () => {
        const account = await activeAccount();
        if (!account) return;
        trackLimitCardAction(
          account,
          opts?.code || "plan_limit",
          "see_plans",
          opts?.surface || "extension",
        );
        await chrome.tabs.create({ url: billingUrl(account) });
      },
    },
    i18n("moreSeePlans"),
  );
}

/**
 * Calm explanation card when a usage or plan limit stops something (matching the main app's
 * LimitCard): heading, server detail, local reset time when known, inline daily-limit reset when
 * available, and "See plans".
 */
export function limitCard(text: string, opts: LimitCardOptions = {}): HTMLElement {
  const code = opts.code || "plan_limit";
  const surface = opts.surface || "extension";
  void activeAccount().then((account) => {
    if (account) trackLimitCardShown(account, code, surface);
  });
  const hint = limitCardHint(code, opts.resetsAt);
  const actions: HTMLElement[] = [];
  if (code === "cloud_daily_cap" && (opts.availableResets ?? 0) > 0 && opts.onUseReset) {
    const useReset = opts.onUseReset;
    const btn = h(
      "button",
      {
        type: "button",
        className: "primary",
        "data-testid": "use-limit-reset",
        onClick: async () => {
          btn.disabled = true;
          const account = await activeAccount();
          if (account) trackLimitCardAction(account, code, "use_reset", surface);
          try {
            await useReset();
          } catch (e) {
            toast(message(e));
            btn.disabled = false;
          }
        },
      },
      i18n("commonUseDailyResetLeft", opts.availableResets),
    ) as HTMLButtonElement;
    actions.push(btn);
  }
  actions.push(seePlans({ code, surface, primary: actions.length === 0 }));
  if (opts.onDismiss) {
    const dismiss = opts.onDismiss;
    actions.push(
      h(
        "button",
        {
          type: "button",
          className: "link",
          "data-testid": "dismiss-limit-card",
          onClick: async () => {
            const account = await activeAccount();
            if (account) trackLimitCardAction(account, code, "dismiss", surface);
            dismiss();
          },
        },
        i18n("inboxDismiss"),
      ),
    );
  }
  return h(
    "div",
    {
      className: "limit-card",
      role: "alert",
      "data-testid": opts.testId ?? "limit-card",
      "data-limit-code": code,
    },
    h("div", { className: "limit-card-title" }, limitCardTitle(code)),
    h("div", { className: "limit-card-body" }, text),
    ...(hint ? [h("div", { className: "limit-card-hint" }, hint)] : []),
    h("div", { className: "limit-card-actions" }, ...actions),
  );
}

/** Messages of plan and credit refusals that message() produced -> their error code, so toasts offer Billing. */
const planTexts = new Map<string, string>();

let toastTimer: ReturnType<typeof setTimeout> | undefined;
export function toast(text: string) {
  document.querySelector(".toast")?.remove();
  const planCode = planTexts.get(text);
  if (planCode) {
    void activeAccount().then((account) => {
      if (account) trackLimitCardShown(account, planCode, "extension_toast");
    });
  }
  const el = h(
    "div",
    { className: "toast", role: "status", "data-testid": "toast" },
    text,
    ...(planCode ? [" ", seePlans({ code: planCode, surface: "extension_toast" })] : []),
  );
  document.body.append(el);
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => el.remove(), planCode ? 10_000 : 4000);
}

/** A run's failure under the message: calm limit card when Billing fixes it, plain error otherwise. */
export function failureBox(
  text: string,
  code?: string | null,
  testId?: string,
  limitOpts?: Omit<LimitCardOptions, "code" | "testId">,
): HTMLElement {
  if (code && needsPlan(code)) {
    return limitCard(text, { ...limitOpts, code, testId });
  }
  return h(
    "div",
    { className: "error", role: "alert", ...(testId ? { "data-testid": testId } : {}) },
    text,
  );
}

export function message(e: unknown): string {
  if (e instanceof CasamaError && needsPlan(e)) {
    const text = planMessage(e);
    planTexts.set(text, errorCodeOf(e) ?? "plan_limit");
    return text;
  }
  if (e instanceof CasamaError) return e.message || `The server said no (${e.status}).`;
  if (e instanceof UnreachableError) return i18n("commonCheckYourConnection", e.message);
  return (e as Error)?.message || "Something went wrong.";
}

export function errorBox(
  e: unknown,
  retry?: () => void,
  limitOpts?: Omit<LimitCardOptions, "code" | "testId">,
): HTMLElement {
  if (needsPlan(e)) {
    return limitCard(message(e), {
      ...limitOpts,
      code: errorCodeOf(e) ?? "plan_limit",
      testId: "error",
    });
  }
  const box = h(
    "div",
    { className: "error", role: "alert", "data-testid": "error" },
    message(e),
    " ",
  );
  if (e instanceof NoAccessError && e.origin) {
    const origin = e.origin;
    box.append(
      h(
        "button",
        {
          className: "link",
          "data-testid": "allow-site",
          onClick: async () => {
            let granted = false;
            try {
              granted = await chrome.permissions.request({ origins: [origin] });
            } catch (err) {
              return toast(message(err));
            }
            if (!granted) return toast(i18n("commonCasamaStillCantRead"));
            // The notice is answered: it goes, whether or not there's a retry to redraw over it.
            box.remove();
            if (retry) retry();
            else toast(i18n("commonAllowedTryAgain"));
          },
        },
        origin === "<all_urls>" ? i18n("commonAllowScreenshots") : i18n("commonAllowOnThisSite"),
      ),
    );
  } else if (retry)
    box.append(h("button", { className: "link", onClick: retry }, i18n("commonTryAgain")));
  return box;
}

export const T = (ms = 20_000) => AbortSignal.timeout(ms);

export const ago = (iso: string | null | undefined) => {
  if (!iso) return "";
  const s = (Date.now() - new Date(iso).getTime()) / 1000;
  if (s < 60) return "just now";
  if (s < 3600) return i18n("commonMinAgo", Math.floor(s / 60));
  if (s < 86400) return i18n("commonHAgo", Math.floor(s / 3600));
  return new Date(iso).toLocaleDateString("en-US", { month: "short", day: "numeric" });
};
