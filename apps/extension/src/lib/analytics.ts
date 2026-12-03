/**
 * Lightweight, privacy-safe GA4 product analytics for the browser extension (D-533).
 *
 * Relays catalog-typed events (`feature_used` once per feature per UTC day, plus `screen_view`
 * for side-panel tabs) through `POST /v1/analytics/events` with `platform: "extension"`.
 * Only runs on Casama Cloud (`api.casama.ai`); the server enforces `analytics_opt_out`, and no
 * page URLs, titles, or text ever leave the browser.
 */
import { accessToken } from "./session.ts";
import type { Account } from "./store.ts";

export type ExtensionFeature = "extension_panel" | "extension_chat" | "extension_capture";

export type OtherDevicesSource = "settings" | "more_tab" | "panel_banner";

export type OtherDevicesTargetPlatform =
  | "ios"
  | "macos"
  | "watchos"
  | "android"
  | "wear_os"
  | "windows"
  | "linux"
  | "chrome"
  | "edge"
  | "firefox"
  | "opera"
  | "safari"
  | "web"
  | "download_page";

const CLOUD_HOSTS = new Set(["api.casama.ai"]);
const seenDaily = new Set<string>();
const seenTabs = new Set<string>();
const seenLimitCards = new Set<string>();

function isCloudServer(server: string): boolean {
  try {
    return CLOUD_HOSTS.has(new URL(server).hostname.toLowerCase());
  } catch {
    return false;
  }
}

async function sendEvents(
  account: Account,
  events: Array<{ name: string; properties?: Record<string, string | number | boolean> }>,
): Promise<void> {
  if (!events.length || !isCloudServer(account.server)) return;
  try {
    const token = await accessToken(account.id);
    if (!token) return;
    await fetch(`${account.server.replace(/\/$/, "")}/v1/analytics/events`, {
      method: "POST",
      headers: {
        authorization: `Bearer ${token}`,
        "content-type": "application/json",
      },
      body: JSON.stringify({ platform: "extension", events }),
    });
  } catch {
    // Analytics must never interrupt the extension.
  }
}

/** Emits `feature_used` at most once per feature per UTC day in this panel session. */
export function trackFeature(account: Account, feature: ExtensionFeature): void {
  const day = new Date().toISOString().slice(0, 10);
  const key = `${account.id}|${feature}|${day}`;
  if (seenDaily.has(key)) return;
  seenDaily.add(key);
  void sendEvents(account, [{ name: "feature_used", properties: { feature } }]);
}

/** Emits one `screen_view` per panel tab per session (route template only, never page URLs). */
export function trackTab(account: Account, tab: "chat" | "inbox" | "library" | "more"): void {
  const key = `${account.id}|${tab}`;
  if (seenTabs.has(key)) return;
  seenTabs.add(key);
  void sendEvents(account, [{ name: "screen_view", properties: { screen: `/extension/${tab}` } }]);
}

/** Emits `other_devices_card_shown` when the post-first-value discovery banner renders. */
export function trackOtherDevicesCardShown(account: Account): void {
  void sendEvents(account, [
    { name: "other_devices_card_shown", properties: { surface: "panel_banner" } },
  ]);
}

/** Emits `other_devices_opened` when the person opens the other-devices dialog. */
export function trackOtherDevicesOpened(account: Account, source: OtherDevicesSource): void {
  void sendEvents(account, [{ name: "other_devices_opened", properties: { source } }]);
}

/** Emits `other_devices_link_clicked` when the person taps a platform link in the dialog. */
export function trackOtherDevicesLinkClicked(
  account: Account,
  targetPlatform: OtherDevicesTargetPlatform,
  source: OtherDevicesSource,
): void {
  void sendEvents(account, [
    {
      name: "other_devices_link_clicked",
      properties: { target_platform: targetPlatform, source },
    },
  ]);
}

/** Emits `other_devices_dismissed` when the person dismisses the post-first-value banner. */
export function trackOtherDevicesDismissed(account: Account): void {
  void sendEvents(account, [
    { name: "other_devices_dismissed", properties: { surface: "panel_banner" } },
  ]);
}

export type LimitCardAction =
  | "keep_going"
  | "see_plans"
  | "dismiss"
  | "use_reset"
  | "open_on_phone";

/** Emits `limit_card_shown` at most once per (account, code, surface) per panel session. */
export function trackLimitCardShown(account: Account, code: string, surface: string): void {
  const key = `${account.id}|${code}|${surface}`;
  if (seenLimitCards.has(key)) return;
  seenLimitCards.add(key);
  void sendEvents(account, [{ name: "limit_card_shown", properties: { code, surface } }]);
}

/** Emits `limit_card_action` when the person acts on a limit card or limit toast. */
export function trackLimitCardAction(
  account: Account,
  code: string,
  action: LimitCardAction,
  surface: string,
): void {
  void sendEvents(account, [{ name: "limit_card_action", properties: { code, action, surface } }]);
}

/** Tests only: clear dedupe caches. */
export function resetAnalyticsForTest(): void {
  seenDaily.clear();
  seenTabs.clear();
  seenLimitCards.clear();
}
