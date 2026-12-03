/**
 * Store-compliant "Get Casama on other devices" data and modal dialog (CROSS-PLATFORM-DISCOVERY-PLAN).
 *
 * Safari's extension is bundled inside the iOS and Mac App Store apps, so when [isSafari] is true
 * it follows Apple App Store rules strictly: Apple-ecosystem companions + web app only, with zero
 * mentions of Android, Google Play, Windows, Linux, Chrome/Edge/Firefox/Opera, direct DMG downloads,
 * or casama.ai/download.
 */

import {
  type OtherDevicesSource,
  type OtherDevicesTargetPlatform,
  trackOtherDevicesLinkClicked,
  trackOtherDevicesOpened,
} from "./analytics.ts";
import { IS_SAFARI } from "./browser.ts";
import { h } from "./dom.ts";
import type { Account } from "./store.ts";

export interface OtherPlatformOption {
  id: OtherDevicesTargetPlatform;
  title: string;
  subtitle: string;
  url?: string;
}

export interface OtherDevicesCatalog {
  heading: string;
  intro: string;
  items: OtherPlatformOption[];
  downloadPageUrl: string | null;
}

/** Returns the store-compliant list of other platforms for this browser build. */
export function extensionOtherPlatforms(isSafari: boolean = IS_SAFARI): OtherDevicesCatalog {
  if (isSafari) {
    return {
      heading: "Use Casama on your other devices",
      intro: "Your chats, bots, approvals and Library stay in sync across your devices.",
      items: [
        {
          id: "ios",
          title: "iPhone & iPad",
          subtitle: "Chat, voice calls and approvals on the go.",
        },
        {
          id: "macos",
          title: "Mac",
          subtitle: "Native desktop app with keyboard shortcuts and widgets.",
        },
        {
          id: "watchos",
          title: "Apple Watch",
          subtitle: "Voice asks, approvals and watch face complications.",
        },
        {
          id: "web",
          title: "Web app",
          subtitle: "Open your workspace in any browser at app.casama.ai.",
          url: "https://app.casama.ai",
        },
      ],
      downloadPageUrl: null,
    };
  }

  return {
    heading: "Get Casama on other devices",
    intro: "Your chats, bots, approvals and Library stay in sync everywhere you sign in.",
    items: [
      {
        id: "android",
        title: "Android & Wear OS",
        subtitle: "Phone, tablet and Wear OS watch on Google Play.",
        url: "https://casama.ai/get/android-play",
      },
      {
        id: "ios",
        title: "iPhone, iPad & Apple Watch",
        subtitle: "Mobile & watch apps via casama.ai/download.",
        url: "https://casama.ai/download",
      },
      {
        id: "macos",
        title: "Mac, Windows & Linux",
        subtitle: "Native desktop apps with local computer support.",
        url: "https://casama.ai/download",
      },
      {
        id: "web",
        title: "Web app",
        subtitle: "Full workspace in any browser at app.casama.ai.",
        url: "https://app.casama.ai",
      },
    ],
    downloadPageUrl: "https://casama.ai/download",
  };
}

/** Opens the modal dialog listing store-compliant companion platforms. */
export function openOtherDevicesDialog(
  account: Account,
  source: OtherDevicesSource,
  isSafari: boolean = IS_SAFARI,
): HTMLDialogElement {
  document.querySelector("dialog.other-devices-dialog")?.remove();
  trackOtherDevicesOpened(account, source);
  const catalog = extensionOtherPlatforms(isSafari);
  const dlg = h("dialog", {
    className: "other-devices-dialog",
    "data-testid": "other-devices-dialog",
  }) as HTMLDialogElement;

  const close = () => {
    dlg.close?.();
    dlg.remove();
  };

  const rows = catalog.items.map((item) => {
    const content = h(
      "div",
      { className: "other-devices-item-text" },
      h("strong", {}, item.title),
      h("span", { className: "meta" }, item.subtitle),
    );
    if (!item.url) {
      return h(
        "div",
        {
          className: "other-devices-item",
          "data-testid": `other-device-${item.id}`,
        },
        content,
      );
    }
    return h(
      "a",
      {
        className: "other-devices-item clickable",
        href: item.url,
        target: "_blank",
        rel: "noopener",
        "data-testid": `other-device-${item.id}`,
        onClick: () => {
          trackOtherDevicesLinkClicked(account, item.id, source);
        },
      },
      content,
      h("span", { className: "meta", "aria-hidden": "true" }, "↗"),
    );
  });

  const actions: Array<Node | false> = [
    catalog.downloadPageUrl
      ? h(
          "a",
          {
            className: "button primary",
            href: catalog.downloadPageUrl,
            target: "_blank",
            rel: "noopener",
            "data-testid": "other-devices-download-all",
            onClick: () => {
              trackOtherDevicesLinkClicked(account, "download_page", source);
            },
          },
          "All downloads",
        )
      : false,
    h(
      "button",
      {
        type: "button",
        "data-testid": "other-devices-close",
        onClick: close,
      },
      "Done",
    ),
  ];

  dlg.append(
    h("h2", {}, catalog.heading),
    h("p", { className: "muted" }, catalog.intro),
    h("div", { className: "other-devices-list" }, ...rows),
    h("div", { className: "row" }, ...actions),
  );

  dlg.addEventListener("click", (e) => {
    if (e.target === dlg) close();
  });

  document.body.append(dlg);
  if (typeof dlg.showModal === "function") dlg.showModal();
  else dlg.setAttribute("open", "");
  return dlg;
}
