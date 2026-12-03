import { readFileSync } from "node:fs";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import {
  resetAnalyticsForTest,
  trackOtherDevicesCardShown,
  trackOtherDevicesDismissed,
  trackOtherDevicesLinkClicked,
  trackOtherDevicesOpened,
} from "../src/lib/analytics.ts";
import {
  canOfferOtherDevicesLocally,
  dismissOtherDevicesCard,
  MIN_MESSAGES_FOR_DEVICES_CARD,
  recordExtensionChatSent,
  shouldOfferOtherDevices,
} from "../src/lib/devices-card.ts";
import { extensionOtherPlatforms } from "../src/lib/other-devices.ts";
import type { Account } from "../src/lib/store.ts";
import { installFakeChrome } from "./fake-chrome.ts";

vi.mock("../src/lib/session.ts", () => ({
  accessToken: vi.fn(async () => "tok-1"),
}));

const cloudAccount: Account = {
  id: "acc-1",
  userId: "u-1",
  email: "user@example.com",
  server: "https://api.casama.ai",
  authUrl: "https://auth.casama.ai",
  anonKey: "anon",
  refreshToken: "ref",
  orgId: "org-1",
  addedAt: "2026-12-03T00:00:00Z",
};

describe("extension cross-platform discovery (CROSS-PLATFORM-DISCOVERY-PLAN)", () => {
  const realFetch = globalThis.fetch;
  let calls: Array<{ url: string; body: Record<string, unknown> }> = [];

  beforeEach(() => {
    installFakeChrome();
    resetAnalyticsForTest();
    calls = [];
    globalThis.fetch = (async (url: string | URL, init?: RequestInit) => {
      calls.push({ url: String(url), body: JSON.parse(String(init?.body ?? "{}")) });
      return new Response(null, { status: 204 });
    }) as typeof fetch;
  });

  afterEach(() => {
    globalThis.fetch = realFetch;
  });

  it("Safari build complies strictly with Apple App Store rules", () => {
    const safari = extensionOtherPlatforms(true);
    const serialized = JSON.stringify(safari).toLowerCase();
    expect(safari.downloadPageUrl).toBeNull();
    expect(safari.items.map((i) => i.id)).toEqual(["ios", "macos", "watchos", "web"]);
    for (const forbidden of [
      "android",
      "google play",
      "play.google",
      "windows",
      "linux",
      "chrome",
      "edge",
      "firefox",
      "opera",
      "casama.ai/download",
      "casama.ai/get",
      ".dmg",
    ]) {
      expect(serialized, `Safari catalog must not contain "${forbidden}"`).not.toContain(forbidden);
    }
    const webItem = safari.items.find((i) => i.id === "web");
    expect(webItem?.url).toBe("https://app.casama.ai");
  });

  it("Chromium/Firefox build includes all platforms and casama.ai/download", () => {
    const catalog = extensionOtherPlatforms(false);
    expect(catalog.downloadPageUrl).toBe("https://casama.ai/download");
    expect(catalog.items.map((i) => i.id)).toEqual(["android", "ios", "macos", "web"]);
    expect(catalog.items.find((i) => i.id === "android")?.url).toBe(
      "https://casama.ai/get/android-play",
    );
  });

  it("post-first-value banner respects message threshold, mobile device presence, Safari, and dismiss", async () => {
    expect(await canOfferOtherDevicesLocally(false)).toBe(false);
    expect(await shouldOfferOtherDevices(false, false)).toBe(false);
    for (let i = 1; i < MIN_MESSAGES_FOR_DEVICES_CARD; i++) {
      await recordExtensionChatSent();
      expect(await canOfferOtherDevicesLocally(false)).toBe(false);
      expect(await shouldOfferOtherDevices(false, false)).toBe(false);
    }
    await recordExtensionChatSent();
    // Local gate opens for Chromium/Firefox, stays closed on Safari.
    expect(await canOfferOtherDevicesLocally(false)).toBe(true);
    expect(await canOfferOtherDevicesLocally(true)).toBe(false);
    // Ready for Chromium/Firefox without a mobile device.
    expect(await shouldOfferOtherDevices(false, false)).toBe(true);
    // Never shown when a mobile device is already linked.
    expect(await shouldOfferOtherDevices(true, false)).toBe(false);
    // Never shown on Safari.
    expect(await shouldOfferOtherDevices(false, true)).toBe(false);
    // Dismissed for good.
    await dismissOtherDevicesCard();
    expect(await canOfferOtherDevicesLocally(false)).toBe(false);
    expect(await shouldOfferOtherDevices(false, false)).toBe(false);
  });

  it("extension store listings include USE CASAMA EVERYWHERE and obey Opera naming rules", () => {
    for (const rel of [
      "../store/listing.md",
      "../store/firefox/listing.md",
      "../store/opera/listing.md",
    ]) {
      const text = readFileSync(new URL(rel, import.meta.url), "utf8");
      expect(text, rel).toContain("USE CASAMA EVERYWHERE");
      expect(text, rel).toContain("https://casama.ai/download");
    }
    const opera = readFileSync(new URL("../store/opera/listing.md", import.meta.url), "utf8");
    expect(opera).not.toMatch(/Opera Casama(?!["”])/);
  });

  it("relays the four other-devices analytics events", async () => {
    trackOtherDevicesCardShown(cloudAccount);
    trackOtherDevicesOpened(cloudAccount, "more_tab");
    trackOtherDevicesLinkClicked(cloudAccount, "android", "more_tab");
    trackOtherDevicesDismissed(cloudAccount);
    await new Promise((r) => setTimeout(r, 10));

    expect(calls.map((c) => c.body)).toEqual([
      {
        platform: "extension",
        events: [{ name: "other_devices_card_shown", properties: { surface: "panel_banner" } }],
      },
      {
        platform: "extension",
        events: [{ name: "other_devices_opened", properties: { source: "more_tab" } }],
      },
      {
        platform: "extension",
        events: [
          {
            name: "other_devices_link_clicked",
            properties: { target_platform: "android", source: "more_tab" },
          },
        ],
      },
      {
        platform: "extension",
        events: [{ name: "other_devices_dismissed", properties: { surface: "panel_banner" } }],
      },
    ]);
  });
});
