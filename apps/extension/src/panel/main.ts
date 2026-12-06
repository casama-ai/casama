/**
 * The side panel (plan §6 A, B, D): Chat, Inbox, Library and More. Before the first-run agreement,
 * signed out, or switched off remotely, it says so and sends the person to Settings.
 */

import { updateBadge } from "../lib/alerts.ts";
import {
  trackFeature,
  trackOtherDevicesCardShown,
  trackOtherDevicesDismissed,
  trackTab,
} from "../lib/analytics.ts";
import { FEATURES, IS_SAFARI, openSettings, productName } from "../lib/browser.ts";
import { hasConsent } from "../lib/consent.ts";
import { installCrashReporting } from "../lib/crash.ts";
import { Realtime } from "../lib/device/realtime.ts";
import {
  canOfferOtherDevicesLocally,
  dismissOtherDevicesCard,
  shouldOfferOtherDevices,
} from "../lib/devices-card.ts";
import { h } from "../lib/dom.ts";
import { type Intent, takeIntent } from "../lib/intent.ts";
import { workspaceAvatar } from "../lib/look.ts";
import { openOtherDevicesDialog } from "../lib/other-devices.ts";
import { activeTab, blockedReason, readTab } from "../lib/page.ts";
import { dismissPairCard, shouldOfferPairing } from "../lib/pair-card.ts";
import { gate, remoteConfig } from "../lib/remote-config.ts";
import { accessToken, chooseWorkspace, switchAccount } from "../lib/session.ts";
import { activeAccount, getLocal } from "../lib/store.ts";
import { initTheme } from "../lib/theme.ts";
import { type Here, here, rest } from "../lib/workspace.ts";
import { ChatView } from "./chat.ts";

installCrashReporting("panel");

import { i18n, localizePage } from "../lib/i18n.ts";
import { InboxView } from "./inbox.ts";
import { LibraryView } from "./library.ts";
import { MoreView } from "./more.ts";
import { readLater, sendFile, watchPart } from "./page-tools.ts";
import { errorBox, message, toast } from "./shared.ts";

localizePage();

const app = document.getElementById("app")!;
const VERSION = __CASAMA_VERSION__;
const isPopOut =
  new URLSearchParams(location.search).has("window") ||
  new URLSearchParams(location.search).has("tab");
if (IS_SAFARI && !isPopOut) document.body.classList.add("popover");
initTheme();

function centered(
  title: string,
  text: string,
  action?: { label: string; testid: string; run: () => void },
) {
  app.replaceChildren(
    h(
      "div",
      { className: "center" },
      h("img", { src: "/icons/icon-128.png", alt: "", width: 72, height: 72 }),
      h("h1", {}, title),
      h("p", { className: "muted" }, text),
      action
        ? h(
            "button",
            { className: "primary", "data-testid": action.testid, onClick: action.run },
            action.label,
          )
        : "",
    ),
  );
}

type TabName = "chat" | "inbox" | "library" | "more";
let views: { chat: ChatView; inbox: InboxView; library: LibraryView; more: MoreView } | null = null;
let realtime: Realtime | null = null;
let current: TabName = "chat";
let shownKey = "";

async function start() {
  if (!(await hasConsent()))
    return centered(i18n("panelWelcomeCasama"), i18n("panelFinishSettingUpIn"), {
      label: i18n("panelOpenSettings"),
      testid: "finish-setup",
      run: () => void openSettings(),
    });
  const account = await activeAccount();
  const g = gate(await remoteConfig(account?.server ?? "https://api.casama.ai"), VERSION);
  if (g.state === "off")
    return centered(i18n("panelIsOff", productName()), i18n("panelItsTurnedOffFor"));
  if (g.state === "update")
    return centered(
      i18n("panelUpdateNeeded"),
      i18n("panelUpdateOrNewerKeep", g.minVersion, productName()),
    );
  if (g.state === "maintenance") return centered(i18n("panelDownForMaintenance"), g.message);
  if (!account)
    return centered(i18n("optSignInCasama"), i18n("panelSignInOnceIn"), {
      label: i18n("optSignIn"),
      testid: "sign-in",
      run: () => void openSettings(),
    });
  let h_: Here | null;
  try {
    h_ = await here();
  } catch (e) {
    app.replaceChildren(
      h(
        "div",
        { className: "view" },
        errorBox(e, () => void start()),
      ),
    );
    return;
  }
  if (!h_) return centered(i18n("panelNoWorkspaceYet"), i18n("panelCreateWorkspaceInCasama"));
  const key = `${h_.account.id} ${h_.org.id}`;
  if (key === shownKey && views) return;
  shownKey = key;
  shell(h_);
}

function shell(hereNow: Here) {
  views?.chat.destroy();
  views?.more.destroy();
  realtime?.stop();
  realtime = null;
  views = {
    chat: new ChatView(hereNow),
    inbox: new InboxView(hereNow),
    library: new LibraryView(hereNow),
    more: new MoreView(hereNow),
  };
  // Compact workspace/account switcher with workspace pictures (WORKSPACE-PICTURES-PLAN).
  const head = h("div", { className: "panel-head", "data-testid": "workspace-switcher" });
  const wsSelect = h(
    "select",
    {
      className: "ws-select",
      "aria-label": i18n("optWorkspace"),
      "data-testid": "panel-workspace-select",
      onChange: async () => {
        const val = wsSelect.value;
        if (val.startsWith("org:")) {
          await chooseWorkspace(hereNow.account.id, val.slice(4));
          shownKey = "";
          void start();
        } else if (val.startsWith("acct:")) {
          await switchAccount(val.slice(5));
          shownKey = "";
          void start();
        }
      },
    },
    ...hereNow.orgs.map((o) =>
      h("option", { value: `org:${o.id}`, selected: o.id === hereNow.org.id }, o.name),
    ),
  ) as HTMLSelectElement;
  void getLocal().then((st) => {
    if (st.accounts.length > 1) {
      const grp = h(
        "optgroup",
        { label: i18n("panelSwitchAccount") },
        ...st.accounts
          .filter((a) => a.id !== hereNow.account.id)
          .map((a) => h("option", { value: `acct:${a.id}` }, a.email)),
      );
      wsSelect.append(grp);
    }
  });
  head.append(workspaceAvatar(hereNow.org, 22), wsSelect);
  // Safari has no sidePanel API: let macOS users pop the popover into a persistent companion window.
  if (FEATURES.popOutWindow && !isPopOut && chrome.windows?.create) {
    head.append(
      h(
        "button",
        {
          type: "button",
          className: "pop-out-btn",
          title: i18n("panelOpenInSeparateWindow"),
          "aria-label": i18n("panelOpenInSeparateWindow"),
          "data-testid": "pop-out",
          onClick: async () => {
            await chrome.windows.create({
              url: chrome.runtime.getURL("panel/panel.html?window=1"),
              type: "popup",
              width: 420,
              height: 720,
            });
            window.close();
          },
        },
        "↗",
      ),
    );
  }
  // Panel-scoped Realtime subscription on user:<id> so idle Chat & Inbox stay fresh.
  realtime = new Realtime({
    authUrl: hereNow.account.authUrl,
    anonKey: hereNow.account.anonKey,
    topic: `user:${hereNow.account.userId}`,
    token: () => accessToken(hereNow.account.id),
    onBroadcast: (event, payload) => {
      views?.chat.onRealtimeEvent(event, payload);
      if (/approval|secret|takeover|suggestion|notification|proposal|inbox|badge/i.test(event)) {
        void views?.inbox.load();
        void updateBadge().catch(() => {});
      }
    },
  });
  void realtime.start();
  const count = h("span", { className: "count", hidden: true });
  const tabs: Record<TabName, HTMLButtonElement> = {
    chat: h(
      "button",
      { role: "tab", "data-testid": "tab-chat" },
      i18n("panelChat"),
    ) as HTMLButtonElement,
    inbox: h(
      "button",
      { role: "tab", "data-testid": "tab-inbox" },
      i18n("panelInbox"),
      count,
    ) as HTMLButtonElement,
    library: h(
      "button",
      { role: "tab", "data-testid": "tab-library" },
      i18n("panelLibrary"),
    ) as HTMLButtonElement,
    more: h(
      "button",
      { role: "tab", "data-testid": "tab-more" },
      i18n("setMore"),
    ) as HTMLButtonElement,
  };
  views.more.hooks = {
    pageAction: async (action) => pageAction({ action }, await activeTab()),
    addTab: (label, text) => {
      views!.chat.addExtra({ kind: "tab", label, text });
      show("chat");
    },
    ask: async (text, readText) => {
      show("chat");
      await views!.chat.apply({ text, send: true, readText, at: Date.now() });
    },
  };
  views.inbox.onCount = (n) => {
    count.hidden = n === 0;
    count.textContent = String(n);
  };
  const body = h("div", { style: "flex:1;display:flex;flex-direction:column;min-height:0" });
  const show = (name: TabName) => {
    current = name;
    for (const [k, b] of Object.entries(tabs)) b.setAttribute("aria-selected", String(k === name));
    body.replaceChildren(views![name].el);
    trackTab(hereNow.account, name);
    if (name !== "chat") void views![name].load();
  };
  for (const [k, b] of Object.entries(tabs)) b.addEventListener("click", () => show(k as TabName));
  const offer = h("div", { "data-testid": "pair-card-slot" });
  app.replaceChildren(
    head,
    h("nav", { className: "tabs", role: "tablist" }, ...Object.values(tabs)),
    offer,
    body,
  );
  // Signed in but not paired: offer to let bots use this browser (D-549, A5). The button pairs
  // for all bots (the same message as More → Your browser); the card goes once paired.
  // When pairing isn't offered, show a one-time post-first-value other-devices card if the person
  // has no mobile device registered yet (CROSS-PLATFORM-DISCOVERY-PLAN §3.3).
  void shouldOfferPairing().then(async (yes) => {
    if (!yes) {
      if (!(await canOfferOtherDevicesLocally())) return;
      const devices = await rest(
        hereNow.account,
        `devices?user_id=eq.${hereNow.account.userId}&select=platform`,
      )
        .then((r) => r.json() as Promise<unknown>)
        .catch(() => null);
      if (!offer.isConnected) return;
      const hasMobile =
        !Array.isArray(devices) ||
        devices.some(
          (d) =>
            typeof d === "object" &&
            d !== null &&
            ((d as { platform?: unknown }).platform === "ios" ||
              (d as { platform?: unknown }).platform === "android"),
        );
      if (!(await shouldOfferOtherDevices(hasMobile))) return;
      trackOtherDevicesCardShown(hereNow.account);
      offer.replaceChildren(
        h(
          "div",
          { className: "item", "data-testid": "other-devices-card" },
          h("h3", {}, i18n("panelContinueOnYourPhone")),
          h("p", {}, i18n("panelApproveBotStepsChat")),
          h(
            "div",
            { className: "row" },
            h(
              "button",
              {
                className: "primary",
                "data-testid": "other-devices-card-open",
                onClick: () => {
                  offer.replaceChildren();
                  void dismissOtherDevicesCard();
                  openOtherDevicesDialog(hereNow.account, "panel_banner");
                },
              },
              i18n("panelGetApp"),
            ),
            h(
              "button",
              {
                "data-testid": "other-devices-card-dismiss",
                onClick: () => {
                  offer.replaceChildren();
                  trackOtherDevicesDismissed(hereNow.account);
                  void dismissOtherDevicesCard();
                },
              },
              i18n("panelNotNow"),
            ),
          ),
        ),
      );
      return;
    }
    const setup = h(
      "button",
      {
        className: "primary",
        "data-testid": "pair-card-setup",
        onClick: async () => {
          setup.disabled = true;
          try {
            const r = (await chrome.runtime.sendMessage({
              type: "act:pair",
              accountId: hereNow.account.id,
              orgId: hereNow.org.id,
              botIds: [],
              allBots: true,
            })) as { ok: boolean; error?: string } | undefined;
            if (!r) throw new Error(i18n("panelCasamasBackgroundDidntAnswer"));
            if (!r.ok) throw new Error(r.error);
            offer.replaceChildren();
            toast(i18n("panelThisBrowserIsPaired"));
          } catch (e) {
            const m = message(e);
            toast(/act_off|doesn't let bots/.test(m) ? i18n("panelYourWorkspaceDoesntLet") : m);
            setup.disabled = false;
          }
        },
      },
      i18n("panelLetBotsUseThis"),
    );
    offer.replaceChildren(
      h(
        "div",
        { className: "item", "data-testid": "pair-card" },
        h("h3", {}, i18n("panelLetBotsUseThis")),
        h("p", {}, i18n("panelYourBotsCanThen")),
        h(
          "div",
          { className: "row" },
          setup,
          h(
            "button",
            {
              "data-testid": "pair-card-dismiss",
              onClick: () => {
                offer.replaceChildren();
                void dismissPairCard();
              },
            },
            i18n("panelNotNow"),
          ),
        ),
      ),
    );
  });
  addEventListener(
    "pagehide",
    () => {
      realtime?.stop();
    },
    { once: true },
  );
  trackFeature(hereNow.account, "extension_panel");
  show("chat");
  void views.chat.load().then(() => void pickUpIntent());
  void views.inbox.load();
  void updateBadge().catch(() => {});
}

async function pickUpIntent() {
  const intent = await takeIntent();
  if (intent && views) await runIntent(intent);
}

/** The tab a menu, shortcut or address-bar intent came from, or the one in use now. */
async function intentTab(intent: Intent) {
  if (intent.tabId !== undefined) {
    const t = await chrome.tabs.get(intent.tabId).catch(() => undefined);
    if (t) return t;
  }
  return activeTab();
}

async function runIntent(intent: Intent) {
  if (!views) return;
  const lib = views.library.captures;
  const tab = await intentTab(intent);
  // Nothing from a blocked page goes anywhere (G2): not its selection, link, image or address.
  const blocked =
    intent.action || intent.selection || intent.linkUrl || intent.imageUrl || intent.write
      ? await blockedReason(tab?.url)
      : null;
  if (blocked && intent.action) return toast(blocked);
  const selection = async () =>
    intent.selection ?? (await readTab(tab).catch(() => ({ selection: "" }))).selection ?? "";
  switch (intent.action) {
    case "save-page":
      await lib.savePage("markdown");
      return;
    case "save-image":
      if (intent.imageUrl) await lib.saveImage(intent.imageUrl);
      return;
    case "save-link":
      if (intent.linkUrl) await lib.saveLink(intent.linkUrl);
      return;
    case "save-note": {
      const text = await selection();
      if (text.trim()) await lib.saveNote(text, { url: tab?.url, title: tab?.title });
      return;
    }
    case "remember": {
      const text = await selection();
      if (text.trim()) await lib.remember(text);
      return;
    }
    case "knowledge":
      await lib.knowledge(undefined, false);
      return;
    case "task":
      await lib.task(undefined, true);
      return;
    case "watch":
    case "read-later":
    case "send-file":
      await pageAction(intent, tab);
      return;
  }
  if (blocked && intent.write) return toast(blocked);
  if (current !== "chat")
    (app.querySelector('[data-testid="tab-chat"]') as HTMLButtonElement | null)?.click();
  if (blocked) {
    toast(blocked);
    await views.chat.apply({
      ...intent,
      selection: undefined,
      linkUrl: undefined,
      imageUrl: undefined,
      send: false,
    });
    return;
  }
  await views.chat.apply(intent);
}

/** Phase 2 actions on the page: watch part of it, read it later, send a link's file. */
export async function pageAction(
  intent: Pick<Intent, "action" | "linkUrl" | "watchHint">,
  tab: chrome.tabs.Tab | undefined,
) {
  if (!views || !tab) return;
  const h_ = views.chat.hereNow;
  const bot = views.chat.currentBot;
  try {
    if (intent.action === "read-later") {
      await readLater(h_, tab);
      toast(i18n("panelAddedYourBotWill"));
    } else if (intent.action === "watch") {
      if (!bot) return toast(i18n("panelPickBotFirst"));
      const r = await watchPart(h_, bot, tab, intent.watchHint);
      if (r) toast(i18n("panelWatchingItWillTell", bot.name));
    } else if (intent.action === "send-file" && intent.linkUrl) {
      if (!bot) return toast(i18n("panelPickBotFirst"));
      toast(i18n("panelSendingFile"));
      const r = await sendFile(h_, bot, intent.linkUrl, tab);
      toast(i18n("panelIsInComputerUnder", r.name, bot.name));
    }
  } catch (e) {
    toast(message(e));
  }
}

// The open tab changed: the chips follow it, from its address and title only. The page itself is
// read when the person starts a message, switches a chip on, sends or saves (never in the background).
chrome.tabs.onActivated.addListener(() => void views?.chat.tabChanged());
chrome.tabs.onUpdated.addListener((_id, info, tab) => {
  if ((info.status === "complete" || info.url) && tab.active) void views?.chat.tabChanged();
});
chrome.storage.onChanged.addListener((changes, area) => {
  if (area === "session" && changes.intent?.newValue) void pickUpIntent();
  if (area === "local" && (changes.accounts || changes.activeAccountId || changes.consent))
    void start();
});

void start();
