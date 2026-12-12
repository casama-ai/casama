/**
 * The docs' languages (LOCALIZATION-PLAN Phase 5b). `folder` is the address (docs.casama.ai/de/…),
 * the same folders casama.ai uses; `code` is the hreflang and `lang` value. Translations live in
 * docs-site/l10n/<folder>/ (written by l10n-kit, surfaces docs, docs-self-hosting, docs-develop)
 * and the words around the pages in .vitepress/i18n/<folder>.json (surface docs-ui).
 * scripts/locales.ts builds docs-site/<folder>/ from them before VitePress runs.
 *
 * Keep in step with l10n/locales.json (scripts/site-worker.test.mjs checks it).
 */
export interface DocsLocale {
  code: string;
  folder: string;
  /** The language's own name, for the menu. */
  name: string;
  dir?: "rtl";
}

export const DOCS_LOCALES: DocsLocale[] = [
  { code: "es", folder: "es", name: "Español" },
  { code: "pt-BR", folder: "pt", name: "Português (Brasil)" },
  { code: "fr", folder: "fr", name: "Français" },
  { code: "de", folder: "de", name: "Deutsch" },
  { code: "ja", folder: "ja", name: "日本語" },
  { code: "ko", folder: "ko", name: "한국어" },
  { code: "zh-Hans", folder: "zh", name: "简体中文" },
  { code: "zh-Hant", folder: "zh-hant", name: "繁體中文" },
  { code: "it", folder: "it", name: "Italiano" },
  { code: "id", folder: "id", name: "Bahasa Indonesia" },
  { code: "tr", folder: "tr", name: "Türkçe" },
  { code: "vi", folder: "vi", name: "Tiếng Việt" },
  { code: "ar", folder: "ar", name: "العربية", dir: "rtl" },
  { code: "hi", folder: "hi", name: "हिन्दी" },
  { code: "ru", folder: "ru", name: "Русский" },
  { code: "pl", folder: "pl", name: "Polski" },
  { code: "th", folder: "th", name: "ไทย" },
  { code: "nl", folder: "nl", name: "Nederlands" },
];

/** A page's path without its language folder: "de/guide/bots.md" → "guide/bots.md". */
export function splitLocale(relativePath: string): { locale: DocsLocale | null; path: string } {
  const first = relativePath.split("/")[0];
  const locale = DOCS_LOCALES.find((l) => l.folder === first) ?? null;
  return { locale, path: locale ? relativePath.slice(first.length + 1) : relativePath };
}

/** The front matter fields l10n-kit translates (the docs surfaces' `frontMatter` option in
 * l10n/l10n.config.json; scripts/docs-i18n.test.mjs keeps them equal). */
export const FRONT_MATTER = [
  "title",
  "titleTemplate",
  "description",
  "hero.text",
  "hero.tagline",
  "hero.actions.text",
  "features.title",
  "features.details",
  "features.linkText",
];
