/** Gives src/lib/i18n.ts the English catalog in unit tests, where chrome.i18n doesn't exist. */
import { readFileSync } from "node:fs";

globalThis.__CASAMA_MESSAGES__ = JSON.parse(
  readFileSync(new URL("../public/_locales/en/messages.json", import.meta.url), "utf8"),
);
