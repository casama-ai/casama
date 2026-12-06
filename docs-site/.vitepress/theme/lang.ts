/**
 * The docs' languages on the page: which are published (config.ts puts them in themeConfig.l10n),
 * the visitor's choice (the `lang` cookie on .casama.ai, shared with casama.ai and the gallery, else
 * the browser's languages), and the language menu's counts (lang_menu_open, lang_pick).
 */
import { countDocsEvent } from "./index";

export interface DocsLang {
  code: string;
  /** "" for English. */
  folder: string;
  name: string;
  dir?: string;
  ask: string;
  go: string;
  close: string;
}

export function docsLangs(theme: unknown): DocsLang[] {
  return (theme as { l10n?: { langs?: DocsLang[] } }).l10n?.langs ?? [];
}

/** The language shown: VitePress's locale key is "root" for English, else the folder. */
export function currentLang(langs: DocsLang[], localeIndex: string): DocsLang | null {
  const folder = localeIndex === "root" ? "" : localeIndex;
  return langs.find((l) => l.folder === folder) ?? null;
}

function find(langs: DocsLang[], code: string) {
  const want = code.toLowerCase();
  return langs.find((l) => l.code.toLowerCase() === want) ?? null;
}

/** The published language for a browser's tag: "de-AT" is German, "zh-TW" Traditional Chinese. */
function match(langs: DocsLang[], tag: string) {
  const want = tag.toLowerCase();
  const exact = find(langs, want);
  if (exact) return exact;
  if (/^zh\b/.test(want))
    return find(langs, /hant|-(tw|hk|mo)\b/.test(want) ? "zh-Hant" : "zh-Hans");
  let base = want.split("-")[0];
  if (base === "in") base = "id"; // Indonesian's old code
  return langs.find((l) => l.code.toLowerCase().split("-")[0] === base) ?? null;
}

export function preferredLang(langs: DocsLang[]): DocsLang | null {
  try {
    const saved = /(?:^|;\s*)lang=([A-Za-z-]+)/.exec(document.cookie || "");
    if (saved) return find(langs, saved[1]);
    const list = navigator.languages?.length ? navigator.languages : [navigator.language || ""];
    for (const tag of list) {
      const found = match(langs, tag);
      if (found) return found;
    }
  } catch {
    // No cookie access: no suggestion.
  }
  return null;
}

export function saveLang(code: string) {
  try {
    const shared = /(^|\.)casama\.ai$/.test(location.hostname) ? "; domain=.casama.ai" : "";
    const secure = location.protocol === "https:" ? "; Secure" : "";
    document.cookie = `lang=${code}; max-age=31536000; path=/; SameSite=Lax${shared}${secure}`;
  } catch {
    // Ignore.
  }
}

/** Counts the language menu (VitePress's translations flyout, and the one in the mobile menu). */
export function watchLanguageMenu(getLangs: () => DocsLang[], getCurrent: () => DocsLang | null) {
  let opened = "";
  const menus = ".VPNavBarTranslations, .VPNavScreenTranslations";
  const open = (e: Event) => {
    const el = (e.target as HTMLElement | null)?.closest?.(menus);
    if (!el || opened === location.pathname) return;
    opened = location.pathname;
    countDocsEvent("lang_menu_open", { surface: "docs", locale: getCurrent()?.code ?? "en" });
  };
  document.addEventListener("mouseover", open, { passive: true });
  document.addEventListener("focusin", open);
  document.addEventListener("click", (e) => {
    const target = e.target as HTMLElement | null;
    if (target?.closest?.(".VPNavScreenTranslations > button, .VPNavScreenTranslations .title"))
      open(e);
    const a = target?.closest?.(
      `.VPNavBarTranslations a, .VPNavScreenTranslations a`,
    ) as HTMLAnchorElement | null;
    if (!a) return;
    const path = new URL(a.href, location.href).pathname;
    const langs = getLangs();
    const lang =
      langs.find(
        (l) => l.folder && (path === `/${l.folder}` || path.startsWith(`/${l.folder}/`)),
      ) ?? langs.find((l) => !l.folder);
    if (!lang) return;
    saveLang(lang.code);
    if (lang.code !== getCurrent()?.code) {
      countDocsEvent("lang_pick", { surface: "docs", locale: lang.code, via: "menu" });
    }
  });
}
