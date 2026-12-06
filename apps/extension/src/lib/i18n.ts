/**
 * The extension's words in the browser's language (LOCALIZATION-PLAN Phase 5c): `chrome.i18n` with
 * `public/_locales/<lang>/messages.json`. English (`_locales/en`) is the source; l10n-kit's
 * `extension` surface translates it into every shipped language. Chrome, Edge, Opera, Firefox and
 * Safari all read the same files, so the Safari extension shares these strings.
 *
 * `i18n(key, a, b)` fills the message's placeholders in order (`$NAME$` → `$1`, …). Outside an
 * extension page (unit tests) it falls back to the English catalog a test setup puts on
 * `globalThis.__CASAMA_MESSAGES__`, and finally to the key itself, so a missing key shows up.
 */

type Sub = string | number | null | undefined;
type Entry = { message: string; placeholders?: Record<string, { content: string }> };

declare global {
  // Set by test/setup-i18n.ts; never in a build.
  var __CASAMA_MESSAGES__: Record<string, Entry> | undefined;
}

function chromeI18n(): typeof chrome.i18n | undefined {
  try {
    return globalThis.chrome?.i18n;
  } catch {
    return undefined;
  }
}

/** Formats a catalog entry the way chrome.i18n does: named placeholders, then `$$` → `$`. */
export function formatEntry(entry: Entry, subs: readonly string[]): string {
  const named = new Map<string, string>();
  for (const [name, p] of Object.entries(entry.placeholders ?? {}))
    named.set(
      name.toLowerCase(),
      p.content.replace(/\$(\d)/g, (_, d) => subs[Number(d) - 1] ?? ""),
    );
  return entry.message
    .replace(
      /\$([A-Za-z0-9_@]+)\$/g,
      (whole, name: string) => named.get(name.toLowerCase()) ?? whole,
    )
    .replace(/\$\$/g, "$");
}

export function i18n(key: string, ...subs: Sub[]): string {
  const s = subs.map((x) => (x == null ? "" : String(x)));
  let out = "";
  try {
    out = chromeI18n()?.getMessage(key, s) ?? "";
  } catch {
    out = "";
  }
  if (out) return out;
  const entry = globalThis.__CASAMA_MESSAGES__?.[key];
  return entry ? formatEntry(entry, s) : key;
}

/** The browser's UI language as a BCP 47 tag ("ar", "pt-BR"), for number and date formatting. */
export function uiLocale(): string {
  try {
    return chromeI18n()?.getUILanguage?.() || "en";
  } catch {
    return "en";
  }
}

/** "rtl" when the extension shows a right-to-left language (Arabic), else "ltr". */
export function uiDir(): "ltr" | "rtl" {
  let d = "";
  try {
    d = chromeI18n()?.getMessage("@@bidi_dir") ?? "";
  } catch {
    d = "";
  }
  return d === "rtl" ? "rtl" : "ltr";
}

/**
 * Sets the page's `lang` and `dir`, then fills `data-i18n` (text), `data-i18n-title`,
 * `data-i18n-placeholder` and `data-i18n-aria-label` from the catalog. Each extension page calls
 * it once at start.
 */
export function localizePage(doc: Document = document) {
  const lang = uiLocale();
  doc.documentElement.lang = lang;
  doc.documentElement.dir = uiDir();
  for (const el of doc.querySelectorAll<HTMLElement>("[data-i18n]"))
    el.textContent = i18n(el.dataset.i18n!);
  for (const [attr, data] of [
    ["title", "i18nTitle"],
    ["placeholder", "i18nPlaceholder"],
    ["aria-label", "i18nAriaLabel"],
  ] as const)
    for (const el of doc.querySelectorAll<HTMLElement>(
      `[data-${attr === "aria-label" ? "i18n-aria-label" : `i18n-${attr}`}]`,
    ))
      el.setAttribute(attr, i18n(el.dataset[data]!));
}

/** A step's risk level ("low", "medium", "high" from the server) in the extension's language. */
export function riskLabel(risk: string | null | undefined): string {
  if (risk === "low") return i18n("riskLow");
  if (risk === "medium") return i18n("riskMedium");
  if (risk === "high") return i18n("riskHigh");
  return risk ?? "";
}
