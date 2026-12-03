/**
 * Post-first-value "Get Casama on your phone" card (CROSS-PLATFORM-DISCOVERY-PLAN §3.3).
 *
 * Shown at most once in Chromium and Firefox (never Safari) after the person has sent at least 3
 * messages in the extension and has no mobile device registered on their account. Never stacked
 * with the browser-pairing card.
 */

import { IS_SAFARI } from "./browser.ts";

export const DEVICES_CARD_KEY = "devicesCardDismissed";
export const CHAT_SENT_COUNT_KEY = "extensionChatSentCount";
export const MIN_MESSAGES_FOR_DEVICES_CARD = 3;

/** Records a sent chat message so the discovery card only appears after first value. */
export async function recordExtensionChatSent(): Promise<number> {
  const got = await chrome.storage.local.get(CHAT_SENT_COUNT_KEY);
  const current = Number(got[CHAT_SENT_COUNT_KEY] ?? 0);
  if (current >= 10) return current;
  const next = current + 1;
  await chrome.storage.local.set({ [CHAT_SENT_COUNT_KEY]: next });
  return next;
}

/** Cheap local check before querying the server for registered devices. */
export async function canOfferOtherDevicesLocally(isSafari: boolean = IS_SAFARI): Promise<boolean> {
  if (isSafari) return false;
  const got = await chrome.storage.local.get([DEVICES_CARD_KEY, CHAT_SENT_COUNT_KEY]);
  if (got[DEVICES_CARD_KEY]) return false;
  return Number(got[CHAT_SENT_COUNT_KEY] ?? 0) >= MIN_MESSAGES_FOR_DEVICES_CARD;
}

/** Whether to show the post-first-value other-devices banner now. */
export async function shouldOfferOtherDevices(
  hasMobileDevice: boolean,
  isSafari: boolean = IS_SAFARI,
): Promise<boolean> {
  if (hasMobileDevice) return false;
  return canOfferOtherDevicesLocally(isSafari);
}

/** "Not now" dismisses the card for good. */
export async function dismissOtherDevicesCard(): Promise<void> {
  await chrome.storage.local.set({ [DEVICES_CARD_KEY]: true });
}
