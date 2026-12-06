/**
 * The right-click menu (A7), keyboard shortcuts (A8) and the address bar (A9). Each one opens the
 * side panel with what it started; the panel does the rest where the person can see it.
 */
import { IS_FIREFOX, IS_SAFARI, sidebarAction } from "../lib/browser.ts";
import { i18n } from "../lib/i18n.ts";
import { focusedField } from "../lib/inject.ts";
import { type Intent, SELECTION_PROMPTS, setIntent } from "../lib/intent.ts";
import { blockedReason } from "../lib/page.ts";
import { cachedRemoteConfig, promptFor, type RemoteAppConfig } from "../lib/remote-config.ts";
import { activeAccount } from "../lib/store.ts";

type Context = "selection" | "link" | "image" | "page";
type Item = { id: string; title: string; contexts: [Context, ...Context[]] };

export const MENU: Item[] = [
  { id: "ask-selection", title: i18n("menuAskCasamaAbout"), contexts: ["selection"] },
  { id: "explain", title: i18n("menuExplain"), contexts: ["selection"] },
  { id: "summarize", title: i18n("menuSummarize"), contexts: ["selection"] },
  { id: "translate", title: i18n("menuTranslate"), contexts: ["selection"] },
  { id: "rewrite", title: i18n("menuRewrite"), contexts: ["selection"] },
  { id: "remember", title: i18n("menuRememberThis"), contexts: ["selection"] },
  { id: "save-note", title: i18n("menuSaveAsNoteIn"), contexts: ["selection"] },
  { id: "ask-link", title: i18n("menuAskCasamaAboutThis"), contexts: ["link"] },
  { id: "save-link", title: i18n("menuSaveThisLinkLibrary"), contexts: ["link"] },
  { id: "send-file", title: i18n("menuSendThisLinksFile"), contexts: ["link"] },
  { id: "ask-image", title: i18n("menuAskCasamaAboutThis2"), contexts: ["image"] },
  { id: "save-image", title: i18n("menuSaveThisImageLibrary"), contexts: ["image"] },
  { id: "ask-page", title: i18n("menuAskCasamaAboutThis3"), contexts: ["page"] },
  { id: "save-page", title: i18n("menuSaveThisPageLibrary"), contexts: ["page"] },
  { id: "knowledge", title: i18n("menuAddThisPageBots"), contexts: ["page"] },
  { id: "task", title: i18n("menuMakeTaskFromThis"), contexts: ["page"] },
  { id: "read-later", title: i18n("menuReadItForMe"), contexts: ["page"] },
  { id: "watch", title: i18n("menuWatchPartThisPage"), contexts: ["page"] },
];

export function installMenus() {
  if (!chrome.contextMenus?.removeAll) return;
  chrome.contextMenus.removeAll(() => {
    const parent = chrome.contextMenus.create({
      id: "casama",
      title: "Casama",
      contexts: ["selection", "link", "image", "page"] as never,
    });
    for (const m of MENU)
      chrome.contextMenus.create({ ...m, contexts: m.contexts as never, parentId: parent });
  });
}

/** What a menu item asks the panel to do. */
export function intentFor(
  info: chrome.contextMenus.OnClickData,
  tabId?: number,
  config?: RemoteAppConfig | null,
): Omit<Intent, "at"> | null {
  const id = String(info.menuItemId);
  const selection = info.selectionText;
  // The server's owner may reword these (D-372); the built-in text otherwise.
  if (id in SELECTION_PROMPTS)
    return {
      text: promptFor(config, `selection.${id}`, SELECTION_PROMPTS[id] as string),
      send: true,
      selection,
      tabId,
    };
  switch (id) {
    case "ask-selection":
      return { selection, tabId };
    case "remember":
      return { action: "remember", selection, tabId };
    case "save-note":
      return { action: "save-note", selection, tabId };
    case "ask-link":
      return { linkUrl: info.linkUrl, text: i18n("menuWhatsAtThisLink"), tabId };
    case "save-link":
    case "send-file":
      return { action: id, linkUrl: info.linkUrl, tabId };
    case "ask-image":
      return { imageUrl: info.srcUrl, text: i18n("menuWhatsInThisImage"), tabId };
    case "save-image":
      return { action: "save-image", imageUrl: info.srcUrl, tabId };
    case "ask-page":
      return { tabId };
    case "save-page":
    case "knowledge":
    case "task":
    case "read-later":
    case "watch":
      return { action: id, tabId };
    default:
      return null;
  }
}

/** Opens the panel for [tab]. Must run straight from the click, before any await. */
export function openPanel(tab?: chrome.tabs.Tab): Promise<void> {
  // Firefox desktop: the sidebar; Firefox Android has no sidebarAction so falls back to a tab.
  if (IS_FIREFOX) {
    const sidebar = sidebarAction();
    return sidebar ? sidebar.open().catch(() => openPanelTab()) : openPanelTab();
  }
  // Safari has no sidePanel API: open the popover if permitted, otherwise a panel tab.
  if (IS_SAFARI) {
    const openPopup = (chrome.action as typeof chrome.action & { openPopup?: () => Promise<void> })
      ?.openPopup;
    return openPopup ? openPopup().catch(() => openPanelTab()) : openPanelTab();
  }
  if (tab?.id !== undefined)
    return chrome.sidePanel.open({ tabId: tab.id }).catch(() => openPanelTab());
  if (tab?.windowId !== undefined)
    return chrome.sidePanel.open({ windowId: tab.windowId }).catch(() => openPanelTab());
  return openPanelTab();
}

/** Where the side panel can't open (no gesture), the panel opens as a tab instead. */
async function openPanelTab() {
  await chrome.tabs.create({ url: chrome.runtime.getURL("panel/panel.html?tab=1") });
}

export function onMenuClick(info: chrome.contextMenus.OnClickData, tab?: chrome.tabs.Tab) {
  if (!intentFor(info, tab?.id)) return;
  // The panel opens inside the click (a user gesture); the intent follows with the server's
  // wording from the last settings fetched, never waiting on the network.
  void openPanel(tab);
  void (async () => {
    const account = await activeAccount().catch(() => null);
    const config = account ? await cachedRemoteConfig(account.server) : null;
    const intent = intentFor(info, tab?.id, config);
    if (intent) await setIntent(intent);
  })();
}

export const COMMANDS = {
  "ask-selection": { attach: undefined },
  screenshot: { attach: "screenshot" as const },
  "save-page": { action: "save-page" as const },
};

export async function onCommand(command: string, tab?: chrome.tabs.Tab) {
  if (!(command in COMMANDS)) return;
  const opened = openPanel(tab);
  const c = COMMANDS[command as keyof typeof COMMANDS];
  // A16's shortcut: in a text box, "ask about the selection" writes for the box instead.
  // Nothing is read on a blocked page, not even to look for the box (G2).
  if (command === "ask-selection" && tab?.id !== undefined && !(await blockedReason(tab.url))) {
    const field = await chrome.scripting
      .executeScript({ target: { tabId: tab.id }, func: focusedField })
      .then((r) => r[0]?.result ?? null)
      .catch(() => null);
    if (field === "secret") {
      await setIntent({ tabId: tab.id });
      return opened;
    }
    if (field) {
      await setIntent({
        write: {
          mode: field.text.trim() ? "rewrite" : "draft",
          fieldId: field.id,
          text: field.text,
        },
        tabId: tab.id,
      });
      return opened;
    }
  }
  await setIntent({ ...c, tabId: tab?.id });
  await opened;
}

/**
 * The window used last, kept current so the address bar can open the side panel straight from the
 * keypress: Chrome only opens it during the user's gesture, which an await would lose.
 */
let lastWindow: number | undefined;

/** Refreshes the cached focused window (e.g. when the user starts typing `ca ` in the address bar). */
export function refreshLastWindow() {
  if (!chrome.windows?.getLastFocused) return;
  void chrome.windows
    .getLastFocused()
    .then((w) => {
      if (w.id !== undefined) lastWindow = w.id;
    })
    .catch(() => {});
}

export function trackWindows() {
  // Firefox for Android has no windows API; throwing here would stop the worker's other listeners.
  if (!chrome.windows) return;
  refreshLastWindow();
  chrome.windows.onFocusChanged.addListener((id) => {
    if (id !== chrome.windows.WINDOW_ID_NONE) lastWindow = id;
  });
  chrome.windows.onRemoved?.addListener((id) => {
    if (lastWindow !== id) return;
    lastWindow = undefined;
    void chrome.windows
      .getLastFocused()
      .then((w) => {
        if (w.id !== undefined && w.id !== id) lastWindow = w.id;
      })
      .catch(() => {});
  });
}

/** `ca <question>` in the address bar. */
export function onOmnibox(text: string) {
  const q = text.trim();
  if (!q) return;
  // After the service worker wakes from idle, lastWindow may not be populated yet; look up the
  // focused window before falling back to a tab so Chrome still opens the side panel.
  if (!IS_FIREFOX && !IS_SAFARI && lastWindow === undefined && chrome.windows?.getLastFocused) {
    void chrome.windows
      .getLastFocused()
      .then((w) => {
        if (w.id !== undefined) lastWindow = w.id;
        return openPanel(w.id !== undefined ? ({ windowId: w.id } as chrome.tabs.Tab) : undefined);
      })
      .catch(() => openPanel(undefined));
  } else {
    void openPanel(
      lastWindow !== undefined ? ({ windowId: lastWindow } as chrome.tabs.Tab) : undefined,
    );
  }
  void setIntent({ text: q, send: true });
}
