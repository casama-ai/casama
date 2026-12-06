/**
 * The words around the docs pages: VitePress's own labels, the search box and our components.
 * English here; scripts/locales.ts copies them into .vitepress/i18n/en.json (with the menu's
 * words) for l10n-kit, and each language's <folder>.json holds the translations.
 * `{language}` is filled in with a language's own name.
 */
export const UI = {
  outlineTitle: "On this page",
  prevPage: "Previous page",
  nextPage: "Next page",
  lastUpdated: "Last updated",
  appearance: "Appearance",
  switchToLight: "Switch to light theme",
  switchToDark: "Switch to dark theme",
  menu: "Menu",
  returnToTop: "Return to top",
  changeLanguage: "Change language",
  skipToContent: "Skip to content",
  editLink: "Suggest a change to this page",
  searchButton: "Search",
  searchDetails: "Display detailed list",
  searchReset: "Reset search",
  searchClose: "Close search",
  searchNoResults: "No results for",
  searchSelect: "to select",
  searchNavigate: "to navigate",
  searchCloseKey: "to close",
  askHelp: "Ask Casama Help about",
  fallbackNote: "This page isn't translated yet, so it's shown in English.",
  suggest: "View this page in {language}?",
  suggestGo: "View in {language}",
  close: "Close",
  pageActions: "Use this page with AI",
  copyPage: "Copy page",
  copied: "Copied",
  copyFailed: "Couldn't copy",
  openInClaude: "Open in Claude",
  openInChatGpt: "Open in ChatGPT",
  faqSearch: "Search the questions",
  faqNone: "No matching questions.",
  notFoundTitle: "That page isn't in the docs.",
  notFoundText:
    "It may have moved, or the link may be wrong. Try the search, or start from one of these.",
  docsHome: "Docs home",
  siteDescription:
    "Casama docs: guides, the HTTP API, SDKs and self-hosting for open-source AI teammates that have their own computers.",
  homeTitle: "AI teammates with their own computers",
};

export type UiKey = keyof typeof UI;
