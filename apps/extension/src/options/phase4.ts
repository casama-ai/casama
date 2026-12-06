/**
 * Settings for Phase 4 (D-323 E2–E7, B11, F3): this browser as a device, each kind opt-in and
 * asking Chrome for its permission only when switched on; bringing bookmarks in as knowledge; and
 * meeting captions, when the server turns that feature on.
 */

import type { CasamaClient, Schemas } from "@casama/client";
import type { BrowserDevice, BrowserDevicePatch } from "../background/device/index.ts";
import { browserName, FEATURES, IS_FIREFOX } from "../lib/browser.ts";
import { h } from "../lib/dom.ts";
import { i18n } from "../lib/i18n.ts";
import { botIsPrivate } from "../lib/private-model.ts";
import { flag, remoteConfig } from "../lib/remote-config.ts";
import { getSettings, updateSettings } from "../lib/settings.ts";
import type { Account } from "../lib/store.ts";
import { appUrl, here } from "../lib/workspace.ts";

type Reply<T> = { ok: true; result: T } | { ok: false; error: string };
async function send<T>(m: Record<string, unknown>): Promise<T> {
  const r = (await chrome.runtime.sendMessage(m)) as Reply<T> | undefined;
  if (!r) throw new Error(i18n("setCasamasBackgroundDidntAnswer"));
  if (!r.ok) throw new Error(r.error);
  return r.result;
}

type Perm = chrome.runtime.ManifestOptionalPermission;

const KINDS: Array<{
  key: keyof BrowserDevicePatch;
  label: string;
  detail: string;
  perms: Perm[];
}> = [
  {
    key: "tab",
    label: i18n("setShareTabInFront"),
    detail: i18n("setForWhatAmI"),
    perms: ["tabs"],
  },
  {
    key: "history",
    label: i18n("setLetBotsYouAllow"),
    detail: i18n("setForArticleIRead"),
    perms: ["history", "bookmarks"],
  },
  {
    key: "triggers",
    label: i18n("setStartYourRoutinesFrom"),
    detail: i18n("setWhenYouOpenSite"),
    perms: ["tabs", "downloads", "bookmarks"],
  },
  {
    key: "activity",
    label: i18n("setActivityRecap"),
    detail: i18n("setMinutesPerSitePer"),
    perms: ["tabs", "idle"],
  },
];

/** This browser as a device: the kinds, the private model rule, and where to pick bots. */
export async function deviceCard(account: Account): Promise<HTMLElement> {
  const card = h(
    "div",
    { className: "card", "data-testid": "device-card" },
    h("h2", {}, i18n("setThisBrowserAsDevice")),
  );
  const status = h("p", { className: "muted", role: "status", "data-testid": "device-status" });
  const [got, granted] = await Promise.all([
    send<{ device: BrowserDevice | null; listening: boolean }>({
      type: "device:get",
    }).catch(() => ({ device: null, listening: false })),
    chrome.permissions
      ?.getAll()
      .then((a) => new Set(a.permissions ?? []))
      .catch(() => null) ?? Promise.resolve(null),
  ]);
  const d = got.device;
  const hasPerms = (perms: Perm[]) => !granted || perms.every((p) => granted.has(p));
  const set = async (patch: BrowserDevicePatch) => {
    status.textContent = i18n("setSaving");
    try {
      await send({ type: "device:set", patch });
      status.textContent = i18n("setSaved");
      card.replaceWith(await deviceCard(account));
    } catch (e) {
      status.textContent = (e as Error).message;
    }
  };
  for (const k of KINDS) {
    const box = h("input", {
      type: "checkbox",
      checked: !!d?.[k.key] && hasPerms(k.perms),
      "data-testid": `device-${k.key}`,
    }) as HTMLInputElement;
    box.addEventListener("change", async () => {
      if (box.checked && k.perms.length) {
        // The browser asks now, while this click counts as the person's.
        const ok = await chrome.permissions.request({ permissions: k.perms }).catch(() => false);
        if (!ok) {
          box.checked = false;
          status.textContent = i18n("setDidntGivePermissionSo", browserName());
          return;
        }
      }
      await set({ [k.key]: box.checked });
    });
    card.append(
      h(
        "label",
        { className: "choice" },
        box,
        h(
          "span",
          {},
          h("strong", {}, k.label),
          h("br"),
          h("span", { className: "muted" }, k.detail),
        ),
      ),
    );
  }
  const priv = h("input", {
    type: "checkbox",
    checked: !!d?.privateModel,
    "data-testid": "device-private",
  }) as HTMLInputElement;
  priv.addEventListener("change", () => void set({ privateModel: priv.checked }));
  card.append(
    h(
      "label",
      { className: "choice" },
      priv,
      h(
        "span",
        {},
        h("strong", {}, i18n("setPrivateModelsOnly")),
        h("br"),
        h("span", { className: "muted" }, i18n("setWhatThisBrowserShares")),
      ),
    ),
    h(
      "p",
      { className: "muted" },
      i18n("setPickWhichBotsMay"),
      h(
        "a",
        { href: appUrl(account, "/settings/devices"), target: "_blank", rel: "noopener" },
        i18n("setOpenDeviceConnections"),
      ),
    ),
    ...(d && ((d.tab && hasPerms(["tabs"])) || (d.history && hasPerms(["history", "bookmarks"])))
      ? [
          h(
            "p",
            { className: "muted", "data-testid": "device-listening" },
            got.listening ? i18n("setListeningForBotsRequests") : i18n("setConnecting"),
          ),
        ]
      : []),
    status,
  );
  return card;
}

/** B11: bookmarks (and the reading list) into a bot's or the workspace's knowledge, once. */
export async function bookmarksCard(preloaded?: {
  api: CasamaClient;
  org: Schemas["OrganizationWithRole"];
  bots: Schemas["Bot"][];
}): Promise<HTMLElement> {
  const card = h(
    "div",
    { className: "card", "data-testid": "bookmarks-card" },
    h("h2", {}, i18n("setBringInYourBookmarks")),
    h("p", { className: "muted" }, i18n("setYourBookmarksReadingList")),
  );
  const w = preloaded ?? (await here().catch(() => null));
  if (!w) return card;
  let bots: { id: string; name: string }[];
  try {
    bots =
      preloaded?.bots ??
      (await w.api.unwrap(w.api.GET("/v1/bots", { params: { query: { org_id: w.org.id } } })))
        .items;
  } catch {
    // A failed bot list mustn't take the whole Settings section down with it.
    card.append(h("p", { className: "muted" }, i18n("setCouldntLoadYourBots")));
    return card;
  }
  const select = h(
    "select",
    { "aria-label": i18n("setBot"), "data-testid": "bookmarks-bot" },
    ...bots.map((b) => h("option", { value: b.id }, b.name)),
  ) as HTMLSelectElement;
  const canReadList = FEATURES.readingList && browserName() !== "Edge" && browserName() !== "Opera";
  const reading = h("input", {
    type: "checkbox",
    checked: canReadList,
    "data-testid": "bookmarks-reading",
  }) as HTMLInputElement;
  const status = h("p", { className: "muted", role: "status", "data-testid": "bookmarks-status" });
  const go = h(
    "button",
    {
      className: "primary",
      "data-testid": "bookmarks-go",
      onClick: async () => {
        let includeReading = canReadList && reading.checked;
        let ok = false;
        if (includeReading) {
          try {
            ok = await chrome.permissions.request({
              permissions: ["bookmarks", "readingList"],
            });
          } catch {
            // Browser lacks the readingList API (e.g. a Chromium fork): import bookmarks only.
            includeReading = false;
            ok = await chrome.permissions
              .request({ permissions: ["bookmarks"] })
              .catch(() => false);
          }
        } else {
          // Firefox also asks the person's consent to send bookmarks (its data consent, Phase 5).
          ok = await chrome.permissions
            .request({
              permissions: ["bookmarks"],
              ...(IS_FIREFOX ? { data_collection: ["bookmarksInfo"] } : {}),
            } as chrome.permissions.Permissions)
            .catch(() => false);
        }
        if (!ok) {
          status.textContent = i18n("setDidntGivePermission", browserName());
          return;
        }
        go.disabled = true;
        status.textContent = i18n("setBringingThemIn");
        try {
          // F3: kept to private models, bookmarks go only to a bot on them.
          const rule = !!(
            (await chrome.storage.local.get("browserDevice")).browserDevice as
              | { privateModel?: boolean }
              | undefined
          )?.privateModel;
          if (rule && !(await botIsPrivate(w.api, select.value).catch(() => false))) {
            status.textContent = i18n("setYouKeepThisBrowsers");
            return;
          }
          const { bookmarksMarkdown } = await import("../lib/device/bookmarks.ts");
          const md = await bookmarksMarkdown(includeReading);
          if (!md.count) {
            status.textContent = i18n("setThereAreNoBookmarks");
            return;
          }
          const bytes = new TextEncoder().encode(md.text);
          let bin = "";
          for (const b of bytes) bin += String.fromCharCode(b);
          await w.api.unwrap(
            w.api.POST("/v1/knowledge-sources", {
              body: {
                org_id: w.org.id,
                bot_id: select.value,
                kind: "upload",
                name: i18n("setBookmarksFrom", browserName()),
                files: [{ name: "bookmarks.md", content_base64: btoa(bin) }],
              },
            }),
          );
          status.textContent =
            md.count === 1
              ? i18n("setBroughtInOneBookmark")
              : i18n("setBroughtInBookmarks", md.count);
        } catch (e) {
          status.textContent = (e as Error).message;
        } finally {
          go.disabled = false;
        }
      },
    },
    i18n("setBringInBookmarks"),
  ) as HTMLButtonElement;
  card.append(
    h("div", { className: "row" }, select, go),
    ...(canReadList
      ? [h("label", { className: "choice" }, reading, h("span", {}, i18n("setIncludeReadingList")))]
      : []),
    status,
  );
  return card;
}

/** E7: meeting captions, behind the server's flag and off until the person turns it on. */
export async function captionsCard(account: Account): Promise<HTMLElement | null> {
  const config = await remoteConfig(account.server).catch(() => null);
  if (!config || !flag(config, "chrome_meeting_captions", false)) return null;
  const s = await getSettings();
  const hasMeet = chrome.permissions?.contains
    ? await chrome.permissions
        .contains({ origins: ["https://meet.google.com/*"] })
        .catch(() => false)
    : true;
  const box = h("input", {
    type: "checkbox",
    checked: s.meetingCaptions && hasMeet,
    "data-testid": "captions-switch",
  }) as HTMLInputElement;
  const status = h("p", { className: "muted", role: "status" });
  box.addEventListener("change", async () => {
    if (box.checked) {
      const ok = await chrome.permissions
        .request({ origins: ["https://meet.google.com/*"] })
        .catch(() => false);
      if (!ok) {
        box.checked = false;
        status.textContent = i18n("setDidntGiveAccessGoogle", browserName());
        return;
      }
    }
    await updateSettings((x) => {
      x.meetingCaptions = box.checked;
    });
    status.textContent = i18n("setSaved");
  });
  return h(
    "div",
    { className: "card", "data-testid": "captions-card" },
    h("h2", {}, i18n("setMeetingNotesFromCaptions")),
    h("label", { className: "choice" }, box, h("span", {}, i18n("setOnGoogleMeetCall"))),
    status,
  );
}
