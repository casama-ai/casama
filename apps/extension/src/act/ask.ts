/**
 * The window that asks the person before a bot's step in their browser (D-323 C6, C7). An extension
 * page, so neither the web page nor the bot can see or press its buttons.
 */
import type { Ask } from "../background/act/ask.ts";
import { installCrashReporting } from "../lib/crash.ts";
import { h } from "../lib/dom.ts";
import { i18n, localizePage } from "../lib/i18n.ts";
import { initTheme } from "../lib/theme.ts";

localizePage();

initTheme();
installCrashReporting("ask");

const app = document.getElementById("app") as HTMLElement;
const id = new URLSearchParams(location.search).get("id") ?? "";

async function main() {
  const asks = ((await chrome.storage.session.get("actAsks")).actAsks as Ask[] | undefined) ?? [];
  const a = asks.find((x) => x.id === id);
  if (!a) {
    app.replaceChildren(h("p", {}, i18n("askThisWasAlreadyAnswered")));
    setTimeout(() => window.close(), 1500);
    return;
  }
  let sent = false;
  const send = async (answer: string) => {
    if (sent) return;
    sent = true;
    for (const btn of app.querySelectorAll("button")) btn.disabled = true;
    await chrome.runtime.sendMessage({ type: "act:answer", id, answer }).catch(() => {});
    window.close();
  };
  const b = (label: string, answer: string, primary = false) =>
    h(
      "button",
      {
        className: primary ? "primary" : "",
        "data-testid": `ask-${answer}`,
        onClick: () => void send(answer),
      },
      label,
    );
  app.replaceChildren(
    h("h1", { "data-testid": "ask-title" }, a.title),
    h("p", { "data-testid": "ask-detail" }, a.detail),
    a.kind === "site"
      ? h(
          "div",
          { className: "row" },
          b(i18n("askAllowThisOnce"), "once", true),
          b(i18n("askAlwaysAllow"), "always"),
          b(i18n("browserNever"), "never"),
        )
      : h(
          "div",
          { className: "row" },
          b(i18n("askAllow"), "allow", true),
          b(i18n("askDeny"), "deny"),
        ),
    h(
      "p",
      { className: "muted" },
      a.kind === "site" ? i18n("askYouCanChangeSites") : i18n("askIfNobodyAnswersWithin"),
    ),
  );
}

void main();
