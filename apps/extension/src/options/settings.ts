/**
 * Settings (plan §6 G1–G8) and the first-run site access step: what the extension may read and
 * where, what goes with a message by default, notifications, the account's analytics switch,
 * signed-in devices and "sign out everywhere".
 */

import type { CasamaClient, Schemas } from "@casama/client";
import { logout } from "../lib/auth.ts";
import {
  browserName,
  canOpenShortcuts,
  FEATURES,
  IS_SAFARI,
  openShortcuts,
} from "../lib/browser.ts";
import { h } from "../lib/dom.ts";
import { i18n, uiLocale } from "../lib/i18n.ts";
import { openOtherDevicesDialog } from "../lib/other-devices.ts";
import { accessToken, signOut } from "../lib/session.ts";
import {
  type Chips,
  cleanHost,
  currentSiteAccess,
  getSettings,
  originsFor,
  type SiteAccess,
  type ThemeMode,
  updateSettings,
} from "../lib/settings.ts";
import type { Account } from "../lib/store.ts";
import { applyTheme } from "../lib/theme.ts";
import { rest } from "../lib/workspace.ts";
import { onPagesCard, pageCommandsCard } from "./phase2.ts";
import { actSitesCard } from "./phase3.ts";
import { bookmarksCard, captionsCard, deviceCard } from "./phase4.ts";

export interface PreloadedWorkspace {
  api: CasamaClient;
  org: Schemas["OrganizationWithRole"];
  bots: Schemas["Bot"][];
}

const ACCESS: Array<{ value: SiteAccess; title: string; text: string }> = [
  {
    value: "all",
    title: i18n("setOnAllSitesRecommended"),
    text: i18n("setCasamaCanReadWhichever"),
  },
  {
    value: "sites",
    title: i18n("setOnSitesYouPick"),
    text: i18n("setLikeAboveButOnly"),
  },
  {
    value: "click",
    title: i18n("setWhenYouClick"),
    text: i18n("setCasamaCanReadTab"),
  },
];

/** Asks Chrome for the mode's site permissions (from a click) and drops the ones not needed. */
export async function applySiteAccess(access: SiteAccess, sites: string[]): Promise<boolean> {
  const want = originsFor(access, sites);
  if (want.length && !(await chrome.permissions.request({ origins: want }))) return false;
  const have = (await chrome.permissions.getAll()).origins ?? [];
  // Only what this card granted: the all-sites patterns and the previous list. Origins granted
  // elsewhere stay (a self-hosted server, Meet for captions, "Allow on this site" in the panel).
  const mine = new Set([
    "<all_urls>",
    "https://*/*",
    "http://*/*",
    ...originsFor("sites", (await getSettings()).sites ?? []),
  ]);
  const extra = have.filter((o) => !want.includes(o) && mine.has(o));
  if (access !== "all" && extra.length)
    await chrome.permissions.remove({ origins: extra }).catch(() => false);
  await updateSettings((s) => {
    s.siteAccess = access;
    s.sites = sites;
    s.siteAccessChosen = true;
  });
  return true;
}

export async function siteAccessCard(onDone: () => void, firstRun = false): Promise<HTMLElement> {
  const s = await getSettings();
  const actualAccess = firstRun ? "all" : await currentSiteAccess(s);
  const revoked = !firstRun && actualAccess !== s.siteAccess;
  const sitesInput = h("textarea", {
    placeholder: "docs.example.com\nmail.example.com",
    "data-testid": "sites-input",
    "aria-label": i18n("setSites"),
  }) as HTMLTextAreaElement;
  sitesInput.value = s.sites.join("\n");
  const error = h("div", { className: "error", role: "alert" });
  const form = h(
    "form",
    { className: "card", "data-testid": firstRun ? "first-run-access" : "site-access" },
    h("h2", {}, firstRun ? i18n("setWhereMayCasamaRead") : i18n("setSiteAccess")),
    h("p", { className: "muted" }, i18n("setPagesAreReadOnly")),
    ...(revoked
      ? [
          h(
            "p",
            { className: "muted", "data-testid": "site-access-revoked" },
            i18n("setCurrentlyLimitsCasamasSite", browserName()),
          ),
        ]
      : []),
    ...ACCESS.map((a) =>
      h(
        "label",
        { className: "choice" },
        h("input", {
          type: "radio",
          name: "access",
          value: a.value,
          checked: actualAccess === a.value,
          "data-testid": `access-${a.value}`,
        }),
        h("span", {}, h("strong", {}, a.title), h("br"), h("span", { className: "muted" }, a.text)),
      ),
    ),
    h("label", { for: "sites" }, i18n("setSitesOnePerLine")),
    sitesInput,
    h(
      "div",
      { className: "row" },
      h(
        "button",
        { className: "primary", type: "submit", "data-testid": "save-access" },
        firstRun ? i18n("setContinue") : i18n("setSave"),
      ),
    ),
    error,
  );
  form.addEventListener("submit", async (e) => {
    e.preventDefault();
    error.textContent = "";
    const access = (new FormData(form).get("access") as SiteAccess) ?? "click";
    const sites = sitesInput.value
      .split(/[\s,]+/)
      .map(cleanHost)
      .filter((x): x is string => !!x);
    if (access === "sites" && !sites.length) {
      error.textContent = i18n("setListAtLeastOne");
      return;
    }
    if (await applySiteAccess(access, sites)) onDone();
    else error.textContent = i18n("setDidntGivePermissionPick", browserName());
  });
  return form;
}

function chipsCard(chips: Chips) {
  const labels: Record<keyof Chips, string> = {
    page: i18n("setPagesAddressTitle"),
    selection: i18n("setTextYouveSelected"),
    text: i18n("setPagesText"),
    screenshot: "A screenshot",
  };
  return h(
    "div",
    { className: "card", "data-testid": "chip-defaults" },
    h("h2", {}, i18n("setSentWithMessageUnless")),
    ...(Object.keys(labels) as (keyof Chips)[]).map((k) =>
      h(
        "label",
        { className: "choice" },
        h("input", {
          type: "checkbox",
          checked: chips[k],
          "data-testid": `default-${k}`,
          onChange: (e: Event) =>
            void updateSettings((s) => {
              s.chips[k] = (e.target as HTMLInputElement).checked;
            }),
        }),
        h("span", {}, labels[k]),
      ),
    ),
  );
}

function themeCard(theme: ThemeMode) {
  const modes: Array<{ value: ThemeMode; label: string }> = [
    { value: "system", label: i18n("setSystem") },
    { value: "light", label: i18n("setLight") },
    { value: "dark", label: i18n("setDark") },
  ];
  const select = h(
    "select",
    {
      "aria-label": i18n("setTheme"),
      "data-testid": "theme-select",
      onChange: async (e: Event) => {
        const next = (e.target as HTMLSelectElement).value as ThemeMode;
        await updateSettings((s) => {
          s.theme = next;
        });
        applyTheme(next);
      },
    },
    ...modes.map((m) => h("option", { value: m.value, selected: m.value === theme }, m.label)),
  );
  return h(
    "div",
    { className: "card", "data-testid": "theme-card" },
    h("h2", {}, i18n("setAppearance")),
    h("label", { for: "theme-select" }, i18n("setTheme")),
    select,
  );
}

async function neverCard() {
  const s = await getSettings();
  const input = h("textarea", {
    "data-testid": "never-input",
    "aria-label": i18n("setNeverList"),
  }) as HTMLTextAreaElement;
  input.value = s.neverList.join("\n");
  const note = h("div", { className: "notice", role: "status" });
  return h(
    "div",
    { className: "card", "data-testid": "never-list" },
    h("h2", {}, i18n("setNeverReadTheseSites")),
    h("p", { className: "muted" }, i18n("setAlwaysOffCasamasOwn")),
    input,
    h(
      "div",
      { className: "row" },
      h(
        "button",
        {
          "data-testid": "save-never",
          onClick: async () => {
            const list = [
              ...new Set(
                input.value
                  .split(/[\s,]+/)
                  .map(cleanHost)
                  .filter((x): x is string => !!x),
              ),
            ];
            await updateSettings((x) => {
              x.neverList = list;
            });
            input.value = list.join("\n");
            note.textContent = i18n("setSaved");
          },
        },
        i18n("setSave"),
      ),
    ),
    note,
  );
}

async function accountCard(account: Account) {
  const s = await getSettings();
  const analytics = h("input", {
    type: "checkbox",
    "data-testid": "analytics",
    disabled: true,
  }) as HTMLInputElement;
  // G5: the account's own opt-out, the same switch as in the app.
  void rest(account, `profiles?user_id=eq.${account.userId}&select=analytics_opt_out`)
    .then((r) => r.json() as Promise<{ analytics_opt_out: boolean }[]>)
    .then((rows) => {
      const optedOut = Boolean(rows[0]?.analytics_opt_out);
      analytics.checked = !optedOut;
      analytics.disabled = false;
      void chrome.storage.local.set({ crashAccountOptOut: optedOut }).catch(() => {});
    })
    .catch(() => {});
  const note = h("div", { className: "notice", role: "status" });
  const err = h("div", { className: "error", role: "alert" });
  analytics.addEventListener("change", async () => {
    const want = analytics.checked;
    err.textContent = "";
    analytics.disabled = true;
    try {
      const token = await accessToken(account.id);
      if (!token) throw new Error(i18n("setYoureSignedOut"));
      const res = await fetch(`${account.server}/v1/me/analytics-opt-out`, {
        method: "POST",
        headers: { authorization: `Bearer ${token}`, "content-type": "application/json" },
        body: JSON.stringify({ opt_out: !want }),
        signal: AbortSignal.timeout(15_000),
      });
      if (!res.ok) throw new Error(i18n("setCouldntSaveThatPreference", res.status));
      void chrome.storage.local.set({ crashAccountOptOut: !want }).catch(() => {});
    } catch (e) {
      analytics.checked = !want;
      err.textContent = (e as Error)?.message || "Couldn't save that preference.";
    } finally {
      analytics.disabled = false;
    }
  });
  const devices = h("ul", { className: "bots", "data-testid": "devices" });
  void rest(
    account,
    `devices?user_id=eq.${account.userId}&select=id,platform,last_seen_at,fcm_token&order=last_seen_at.desc`,
  )
    .then(
      (r) =>
        r.json() as Promise<
          { id: string; platform: string; last_seen_at: string; fcm_token: string }[]
        >,
    )
    .then((rows) =>
      devices.replaceChildren(
        ...(rows.length
          ? rows.map((d) =>
              h(
                "li",
                {},
                h(
                  "span",
                  {},
                  `${d.platform === "chrome" ? "Chrome" : d.platform}${d.fcm_token === account.deviceToken ? " (this browser)" : ""}`,
                ),
                h(
                  "span",
                  { className: "muted" },
                  i18n("setSeen", new Date(d.last_seen_at).toLocaleDateString(uiLocale())),
                ),
              ),
            )
          : [h("li", { className: "muted" }, i18n("setNoDevicesTakeNotifications"))]),
      ),
    )
    .catch(() =>
      devices.replaceChildren(h("li", { className: "muted" }, i18n("setCouldntLoadDevices"))),
    );
  return h(
    "div",
    { className: "card", "data-testid": "account-settings" },
    h("h2", {}, i18n("setNotificationsPrivacy")),
    h(
      "label",
      { className: "choice" },
      h("input", {
        type: "checkbox",
        checked: s.notifications,
        "data-testid": "notifications",
        onChange: (e: Event) =>
          void updateSettings((x) => {
            x.notifications = (e.target as HTMLInputElement).checked;
          }),
      }),
      h("span", {}, i18n("setShowNotificationWhenBot")),
    ),
    h("label", { className: "choice" }, analytics, h("span", {}, i18n("setShareWhichFeaturesI"))),
    h(
      "label",
      { className: "choice" },
      h("input", {
        type: "checkbox",
        checked: s.crashReports,
        "data-testid": "crash-reports",
        onChange: (e: Event) =>
          void updateSettings((x) => {
            x.crashReports = (e.target as HTMLInputElement).checked;
          }),
      }),
      h("span", {}, i18n("setShareCrashReportsNever")),
    ),
    err,
    h("h2", { style: "margin-top:16px" }, i18n("setSignedInDevices")),
    devices,
    h(
      "div",
      { className: "row" },
      h(
        "button",
        {
          "data-testid": "sign-out-everywhere",
          onClick: async () => {
            if (!confirm(i18n("setSignOutCasamaOn"))) return;
            const token = await accessToken(account.id);
            if (token)
              await logout(
                { authUrl: account.authUrl, anonKey: account.anonKey },
                token,
                fetch,
                "global",
              ).catch(() => {});
            await signOut(account.id);
            note.textContent = i18n("setSignedOutEverywhere");
          },
        },
        i18n("setSignOutEverywhere"),
      ),
    ),
    note,
  );
}

/** The settings cards shown under the account on the signed-in screen. */
export async function settingsSection(
  account: Account,
  redraw: () => void,
  preloaded?: PreloadedWorkspace,
): Promise<HTMLElement> {
  const s = await getSettings();
  const wrap = h(
    "div",
    { "data-testid": "settings" },
    h("h1", { style: "margin-top:32px" }, i18n("setSettings")),
  );
  wrap.append(
    await siteAccessCard(redraw),
    themeCard(s.theme),
    chipsCard(s.chips),
    ...(FEATURES.pageKit ? [await onPagesCard()] : []),
    await pageCommandsCard(account),
    await neverCard(),
    // Phase 5: Firefox has no Act and isn't a device source (src/lib/browser.ts).
    ...(FEATURES.act ? [await actSitesCard()] : []),
    ...(FEATURES.device ? [await deviceCard(account)] : []),
    // Safari has no bookmarks API, so the import could never get its permission there.
    ...(IS_SAFARI ? [] : [await bookmarksCard(preloaded)]),
    ...(FEATURES.device ? [await captionsCard(account)] : []).filter((c): c is HTMLElement => !!c),
    await accountCard(account),
    h(
      "div",
      { className: "card" },
      h("h2", {}, i18n("setMore")),
      h(
        "div",
        { className: "row" },
        canOpenShortcuts() &&
          h(
            "button",
            { "data-testid": "open-shortcuts", onClick: () => void openShortcuts() },
            i18n("setKeyboardShortcuts"),
          ),
        h(
          "button",
          {
            type: "button",
            "data-testid": "settings-other-devices",
            onClick: () => openOtherDevicesDialog(account, "settings"),
          },
          i18n("setGetCasamaOnOther"),
        ),
        h(
          "a",
          { href: "https://casama.ai/chrome/whats-new", target: "_blank", rel: "noopener" },
          i18n("setWhatsNew"),
        ),
        h(
          "a",
          { href: "https://docs.casama.ai/guide/chrome", target: "_blank", rel: "noopener" },
          i18n("setHelp"),
        ),
      ),
    ),
  );
  return wrap;
}

/** Settings#microphone: the side panel can't ask for the microphone, so this page asks once. */
export async function microphoneScreen(): Promise<HTMLElement> {
  const status = h(
    "p",
    { className: "muted", role: "status" },
    i18n("setWillAskUseYour", browserName()),
  );
  const button = h(
    "button",
    {
      className: "primary",
      onClick: async () => {
        try {
          const s = await navigator.mediaDevices.getUserMedia({ audio: true });
          for (const t of s.getTracks()) t.stop();
          allowed();
        } catch {
          status.textContent = i18n("setDidntAllowItCheck", browserName(), browserName());
        }
      },
    },
    i18n("setAllowMicrophone"),
  ) as HTMLButtonElement;
  const allowed = () => {
    status.textContent = i18n("setDoneCloseThisTab");
    button.textContent = i18n("setMicrophoneAllowed");
    button.disabled = true;
  };
  const blocked = () => {
    button.textContent = i18n("setAllowMicrophone");
    button.disabled = false;
  };
  // Already allowed (or allowed later in the browser's own settings): show it, not the ask.
  try {
    const perm = await navigator.permissions.query({ name: "microphone" as PermissionName });
    if (perm.state === "granted") allowed();
    perm.onchange = () => (perm.state === "granted" ? allowed() : blocked());
  } catch {
    // This browser can't tell; the button asks.
  }
  const card = h(
    "div",
    { className: "card", "data-testid": "microphone" },
    h("h1", {}, i18n("setDictation")),
    status,
    button,
  );
  return card;
}
