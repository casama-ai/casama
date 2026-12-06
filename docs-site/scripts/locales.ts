/**
 * Builds the docs in other languages before VitePress runs (LOCALIZATION-PLAN Phase 5b).
 *
 * - Writes .vitepress/i18n/en.json: the words around the pages (UI) and every menu label, the
 *   English source of l10n-kit's docs-ui surface.
 * - For each language with translations in l10n/<folder>/, writes <folder>/ with every English page:
 *   the translation when the page is fully translated, else the English page marked `fallback`
 *   (shown with a one-line note, kept out of search, the sitemap and hreflang, canonical to English).
 * - Writes .vitepress/i18n/built.json: which pages each language has translated, for hreflang and
 *   the sitemaps in config.ts.
 *
 * The <folder>/ trees are build output (gitignored); edit the translations in l10n/<folder>/.
 */
import {
  existsSync,
  mkdirSync,
  readdirSync,
  readFileSync,
  rmSync,
  statSync,
  writeFileSync,
} from "node:fs";
import { markdownAdapter } from "../../packages/l10n/src/adapters/markdown.ts";
import { DOCS_LOCALES, FRONT_MATTER } from "../.vitepress/i18n/locales.ts";
import { UI } from "../.vitepress/i18n/ui.ts";
import { nav, sidebar } from "../.vitepress/menu.ts";
import { fixStrongPage, pinAnchors } from "./page-fixes.ts";

const here = new URL("../", import.meta.url);
const SKIP = new Set([
  "node_modules",
  "public",
  "scripts",
  ".vitepress",
  ".wrangler",
  "l10n",
  ...DOCS_LOCALES.map((l) => l.folder),
]);
/** Share of a page's words that may still read as English (names, code-like headings). */
const MAX_ENGLISH = 0.05;
/** Words a reader sees as prose: not inline code, link targets, URLs or tags. */
const proseWords = (text: string) =>
  text
    .replace(/`[^`]*`/g, " ")
    .replace(/\]\([^)]*\)/g, "] ")
    .replace(/https?:\/\/\S+/g, " ")
    .replace(/<[^<>]*>/g, " ")
    .split(/\s+/)
    .filter((w) => /\p{L}/u.test(w)).length;

// ---------------------------------------------------------------- the docs-ui catalog

type Item = { text?: string; items?: Item[] };
const labels = new Set<string>();
const collect = (items: Item[]) => {
  for (const item of items) {
    if (item.text) labels.add(item.text);
    if (item.items) collect(item.items);
  }
};
collect(nav);
collect(sidebar);
const english = {
  ui: UI,
  menu: Object.fromEntries([...labels].map((t) => [t, t])),
};
const enPath = new URL(".vitepress/i18n/en.json", here);
const enText = `${JSON.stringify(english, null, 2)}\n`;
if (!existsSync(enPath) || readFileSync(enPath, "utf8") !== enText) writeFileSync(enPath, enText);

// ---------------------------------------------------------------- pages

const pages: string[] = [];
const walk = (dir: URL, rel: string) => {
  for (const name of readdirSync(dir).sort()) {
    if (name.startsWith(".") || SKIP.has(name)) continue;
    const url = new URL(name, dir);
    if (statSync(url).isDirectory()) walk(new URL(`${name}/`, dir), `${rel}${name}/`);
    else if (name.endsWith(".md")) pages.push(`${rel}${name}`);
  }
};
walk(here, "");

const ctx = (folder: string, path: string) => ({
  options: { frontMatter: FRONT_MATTER },
  sourceLocale: "en",
  path,
  locale: folder,
  mappedLocale: folder,
});

/** Whether a translation covers its page: almost every word differs from the English. */
function complete(source: string, target: string, folder: string, path: string): boolean {
  const units = markdownAdapter.read(source, ctx(folder, path));
  const read = markdownAdapter.readTarget(target, ctx(folder, path));
  if (read.kind !== "ordered" || read.values.length !== units.length) return false;
  let words = 0;
  let same = 0;
  units.forEach((unit, i) => {
    // Code-only lines (`casama packs …`) and short names in tables (Node.js, `jq`) rightly stay as
    // they are, so they don't count: the kit's own report already says the page is complete.
    const n = proseWords(unit.text);
    if (n <= 3) return;
    words += n;
    if (read.values[i] === unit.text) same += n;
  });
  return words === 0 || same / words <= MAX_ENGLISH;
}

/** Front matter links (the home page's buttons and cards) to docs pages move under /<folder>/. */
function localFrontMatterLinks(text: string, folder: string): string {
  if (!text.startsWith("---\n")) return text;
  const end = text.indexOf("\n---", 4);
  if (end < 0) return text;
  const fm = text
    .slice(0, end)
    .replace(
      /^(\s*(?:-\s+)?link:\s+)(\/(?!api\/)[^\s#?]*)/gm,
      (_m, key: string, link: string) => `${key}/${folder}${link}`,
    );
  return fm + text.slice(end);
}

/** The English page, marked so the theme shows the note and search, sitemap and hreflang skip it. */
function fallback(source: string): string {
  const marks = "fallback: true\nsearch: false\neditLink: false\npageClass: is-fallback\n";
  if (source.startsWith("---\n")) return `---\n${marks}${source.slice(4)}`;
  return `---\n${marks}---\n\n${source}`;
}

const built: Record<string, string[]> = {};
let total = 0;
for (const locale of DOCS_LOCALES) {
  const out = new URL(`${locale.folder}/`, here);
  rmSync(out, { recursive: true, force: true });
  const sources = new URL(`l10n/${locale.folder}/`, here);
  if (!existsSync(sources)) continue;
  const done: string[] = [];
  for (const page of pages) {
    const source = readFileSync(new URL(page, here), "utf8");
    const translated = new URL(page, sources);
    const target = existsSync(translated) ? readFileSync(translated, "utf8") : null;
    const ok = target !== null && complete(source, target, locale.folder, page);
    const file = new URL(page, out);
    mkdirSync(new URL("./", file), { recursive: true });
    writeFileSync(
      file,
      localFrontMatterLinks(
        ok ? fixStrongPage(pinAnchors(source, target as string)) : fallback(source),
        locale.folder,
      ),
    );
    if (ok) done.push(page);
  }
  // A language with no page translated yet isn't published at all.
  if (!done.length) {
    rmSync(out, { recursive: true, force: true });
    continue;
  }
  built[locale.folder] = done;
  total += done.length;
  console.log(`${locale.folder}: ${done.length} of ${pages.length} pages translated`);
}
writeFileSync(
  new URL(".vitepress/i18n/built.json", here),
  `${JSON.stringify({ pages, translated: built }, null, 2)}\n`,
);
console.log(`docs languages: ${Object.keys(built).length}, ${total} translated pages`);
