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
import { i18n } from "./i18n.ts";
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
      heading: i18n("otherDevicesUseCasamaOnYour"),
      intro: i18n("otherDevicesYourChatsBotsApprovals"),
      items: [
        {
          id: "ios",
          title: i18n("otherDevicesIphoneIpad"),
          subtitle: i18n("otherDevicesChatVoiceCallsApprovals"),
        },
        {
          id: "macos",
          title: "Mac",
          subtitle: i18n("otherDevicesNativeDesktopAppWith"),
        },
        {
          id: "watchos",
          title: "Apple Watch",
          subtitle: i18n("otherDevicesVoiceAsksApprovalsWatch"),
        },
        {
          id: "web",
          title: i18n("otherDevicesWebApp"),
          subtitle: i18n("otherDevicesOpenYourWorkspaceIn"),
          url: "https://app.casama.ai",
        },
      ],
      downloadPageUrl: null,
    };
  }

  return {
    heading: i18n("setGetCasamaOnOther"),
    intro: i18n("otherDevicesYourChatsBotsApprovals2"),
    items: [
      {
        id: "android",
        title: i18n("otherDevicesAndroidWearOs"),
        subtitle: i18n("otherDevicesPhoneTabletWearOs"),
        url: "https://casama.ai/get/android-play",
      },
      {
        id: "ios",
        title: i18n("otherDevicesIphoneIpadAppleWatch"),
        subtitle: i18n("otherDevicesMobileWatchAppsVia"),
        url: "https://casama.ai/download",
      },
      {
        id: "macos",
        title: i18n("otherDevicesMacWindowsLinux"),
        subtitle: i18n("otherDevicesNativeDesktopAppsWith"),
        url: "https://casama.ai/download",
      },
      {
        id: "web",
        title: i18n("otherDevicesWebApp"),
        subtitle: i18n("otherDevicesFullWorkspaceInAny"),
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
          i18n("otherDevicesAllDownloads"),
        )
      : false,
    h(
      "button",
      {
        type: "button",
        "data-testid": "other-devices-close",
        onClick: close,
      },
      i18n("actDone"),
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
