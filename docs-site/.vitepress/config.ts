import { execFileSync } from "node:child_process";
import { existsSync, readFileSync, statSync } from "node:fs";
import { type DefaultTheme, defineConfig, type LocaleConfig } from "vitepress";
import { DOCS_LOCALES, type DocsLocale, splitLocale } from "./i18n/locales.ts";
import { UI, type UiKey } from "./i18n/ui.ts";
import { nav, sidebar } from "./menu.ts";

const repo = "https://github.com/casama-ai/casama";
const site = "https://docs.casama.ai";
const reelRegistry = JSON.parse(
  readFileSync(new URL("../../packages/formats/src/reels.json", import.meta.url), "utf8"),
) as {
  media_base: string;
  reels: Array<{
    id: string;
    title: string;
    description: string;
    upload_date: string;
    duration_iso: string;
    file: string;
    poster_jpg: string;
    poster_webp: string;
  }>;
};
const reelById = new Map(reelRegistry.reels.map((r) => [r.id, r]));
const reelMediaBase = reelRegistry.media_base.replace(/\/$/, "");

/** Extracts unique reel IDs from <ReelEmbed id="..." /> and <ReelStrip :ids="[...]" /> in a docs page. */
const pageReelIds = (relativePath: string) => {
  let source: string;
  try {
    source = readFileSync(new URL(`../${relativePath}`, import.meta.url), "utf8");
  } catch {
    return [];
  }
  const ids = new Set<string>();
  for (const m of source.matchAll(/<ReelEmbed\b[^>]*\bid=["']([a-z0-9]+)["']/g)) ids.add(m[1]);
  for (const m of source.matchAll(/<ReelStrip\b[^>]*:ids=["']\[([^\]]+)\]["']/g)) {
    for (const id of m[1].matchAll(/['"]([a-z0-9]+)['"]/g)) ids.add(id[1]);
  }
  return [...ids];
};
const sectionNames: Record<string, string> = {
  guide: "Guides",
  develop: "Build on Casama",
  "self-hosting": "Self-hosting",
};

// ---------------------------------------------------------------- languages (LOCALIZATION-PLAN 5b)

/** Which pages each language has translated, written by scripts/locales.ts before the build. */
const built = (() => {
  try {
    return JSON.parse(readFileSync(new URL("./i18n/built.json", import.meta.url), "utf8")) as {
      pages: string[];
      translated: Record<string, string[]>;
    };
  } catch {
    return { pages: [], translated: {} };
  }
})();
const builtLocales = DOCS_LOCALES.filter((l) => built.translated[l.folder]);
const translatedIn = (path: string) =>
  builtLocales.filter((l) => built.translated[l.folder]?.includes(path));

type Catalog = { ui?: Partial<Record<UiKey, string>>; menu?: Record<string, string> };
const catalogs = new Map<string, Catalog>(
  builtLocales.map((l) => {
    try {
      const url = new URL(`./i18n/${l.folder}.json`, import.meta.url);
      return [l.folder, JSON.parse(readFileSync(url, "utf8")) as Catalog];
    } catch {
      return [l.folder, {}];
    }
  }),
);
/** A UI string in a language, English when it isn't translated. */
const ui = (folder: string | null, key: UiKey, language = "") =>
  ((folder && catalogs.get(folder)?.ui?.[key]) || UI[key]).replace("{language}", language);
const menuText = (folder: string, text: string) => catalogs.get(folder)?.menu?.[text] || text;

/** A docs link in a language: our own pages move under /<folder>/, the API and other sites don't. */
const localLink = (folder: string, link: string) =>
  link.startsWith("/") && !link.startsWith("/api/") && !/\.[a-z0-9]+$/i.test(link.split(/[?#]/)[0])
    ? `/${folder}${link}`
    : link;

const localSidebar = (
  folder: string,
  items: DefaultTheme.SidebarItem[],
): DefaultTheme.SidebarItem[] =>
  items.map((item) => ({
    ...item,
    ...(item.text ? { text: menuText(folder, item.text) } : {}),
    ...(item.link ? { link: localLink(folder, item.link) } : {}),
    ...(item.items ? { items: localSidebar(folder, item.items) } : {}),
  }));

/** The words VitePress itself shows, in a language. */
const themeWords = (folder: string | null) => ({
  outline: { level: [2, 3] as [number, number], label: ui(folder, "outlineTitle") },
  docFooter: { prev: ui(folder, "prevPage"), next: ui(folder, "nextPage") },
  lastUpdated: { text: ui(folder, "lastUpdated") },
  darkModeSwitchLabel: ui(folder, "appearance"),
  lightModeSwitchTitle: ui(folder, "switchToLight"),
  darkModeSwitchTitle: ui(folder, "switchToDark"),
  sidebarMenuLabel: ui(folder, "menu"),
  returnToTopLabel: ui(folder, "returnToTop"),
  langMenuLabel: ui(folder, "changeLanguage"),
  skipToContentLabel: ui(folder, "skipToContent"),
  // Our components' words (theme/i18n.ts reads them).
  i18n: Object.fromEntries(Object.keys(UI).map((k) => [k, ui(folder, k as UiKey)])),
});

const searchWords = (folder: string) => ({
  button: { buttonText: ui(folder, "searchButton"), buttonAriaLabel: ui(folder, "searchButton") },
  modal: {
    displayDetails: ui(folder, "searchDetails"),
    resetButtonTitle: ui(folder, "searchReset"),
    backButtonTitle: ui(folder, "searchClose"),
    noResultsText: ui(folder, "searchNoResults"),
    footer: {
      selectText: ui(folder, "searchSelect"),
      navigateText: ui(folder, "searchNavigate"),
      closeText: ui(folder, "searchCloseKey"),
    },
  },
});

const locales: LocaleConfig<DefaultTheme.Config> = {
  root: { label: "English", lang: "en" },
  ...Object.fromEntries(
    builtLocales.map((l: DocsLocale) => [
      l.folder,
      {
        label: l.name,
        lang: l.code,
        ...(l.dir ? { dir: l.dir } : {}),
        link: `/${l.folder}/`,
        description: ui(l.folder, "siteDescription"),
        themeConfig: {
          ...themeWords(l.folder),
          nav: nav.map((item) => ({
            ...item,
            text: menuText(l.folder, item.text),
            link: localLink(l.folder, item.link),
          })),
          sidebar: localSidebar(l.folder, sidebar),
          // A translated page is edited in l10n/<folder>/ (its English copies hide the link).
          editLink: {
            pattern: `${repo}/edit/main/docs-site/l10n/:path`,
            text: ui(l.folder, "editLink"),
          },
        },
      },
    ]),
  ),
};

/** introduction.md → /introduction, self-hosting/index.md → /self-hosting/, index.md → /. */
const cleanPath = (relativePath: string) =>
  `/${relativePath.replace(/\.md$/, "").replace(/(^|\/)index$/, "$1")}`;

/** The first paragraph under a page's title as plain text, cut at a sentence end near 160 characters. */
const firstParagraph = (relativePath: string) => {
  let source: string;
  try {
    source = readFileSync(new URL(`../${relativePath}`, import.meta.url), "utf8");
  } catch {
    return "";
  }
  const body = source.replace(/^---[\s\S]*?\n---\n/, "").split(/^# .+$/m)[1] ?? "";
  const paragraph = body
    .split(/\n\s*\n/)
    .map((block) => block.trim())
    .find((block) => block && !/^(#|<|:::|```|\||- |\d+\. |!\[|>)/.test(block));
  if (!paragraph) return "";
  const text = paragraph
    .replace(/\[([^\]]+)\]\([^)]*\)/g, "$1")
    .replace(/[`*_]/g, "")
    .replace(/\s+/g, " ")
    .trim();
  if (text.length <= 160) return text;
  const cut = text.slice(0, 160);
  const end = Math.max(cut.lastIndexOf(". "), cut.lastIndexOf("? "));
  return end > 80 ? cut.slice(0, end + 1) : `${cut.slice(0, cut.lastIndexOf(" ", 158))}…`;
};

/** Markdown to plain text for structured data: links keep their words, formatting goes. */
const plain = (markdown: string) =>
  markdown
    .replace(/!\[[^\]]*\]\([^)]*\)/g, "")
    .replace(/\[([^\]]+)\]\([^)]*\)/g, "$1")
    .replace(/<[^>]+>/g, " ")
    .replace(/^\s*([-*]|\d+\.)\s+/gm, "")
    .replace(/^:::.*$/gm, "")
    .replace(/[`*_]/g, "")
    .replace(/\s+/g, " ")
    .trim();

/** The FAQ's questions ("### Question?" and the answer up to the next heading) for FAQPage data. */
const faqQuestions = (relativePath: string) => {
  let source: string;
  try {
    source = readFileSync(new URL(`../${relativePath}`, import.meta.url), "utf8");
  } catch {
    return [];
  }
  const items: { question: string; answer: string[] }[] = [];
  let current: { question: string; answer: string[] } | null = null;
  let fence = false;
  for (const line of source.replace(/^---[\s\S]*?\n---\n/, "").split("\n")) {
    if (/^\s*(```|~~~)/.test(line)) fence = !fence;
    const h3 = !fence && line.match(/^###\s+(.+?)\s*(\{#[^}]*\})?\s*$/);
    if (h3) {
      current = { question: plain(h3[1]), answer: [] };
      items.push(current);
    } else if (!fence && /^#{1,2}\s/.test(line)) {
      current = null;
    } else if (current) {
      current.answer.push(line);
    }
  }
  return items
    .map((q) => ({ question: q.question, answer: plain(q.answer.join("\n")) }))
    .filter((q) => q.question && q.answer);
};

const searchTitles: Record<string, string> = {
  "develop/cli.md": "Casama CLI: commands for bots, runs and servers",
  "develop/packs.md": "Pack format: build and publish a pack",
  "guide/packs.md": "Packs: install whole bots, routines and apps",
  "develop/plugins.md": "Plugins: give a Casama bot new skills and tools",
  "develop/webhooks.md": "Webhooks: send Casama events to your own URL",
  "develop/api.md": "Casama HTTP API reference (OpenAPI 3.1)",
  "develop/sdk.md": "Dart SDK for the Casama API",
  "faq.md": "Casama FAQ: pricing, privacy and self-hosting",
  "guide/skills.md": "Skills: a repeatable way of working for a bot",
  "guide/routines.md": "Routines: scheduled and triggered bot work",
  "guide/computers.md": "Computers: a Linux machine for every Casama bot",
  "guide/file-tools.md": "File tools: PDFs, images, video and SQL, no computer",
  "guide/in-app-browser.md": "In-app browser: bots browse on your device",
  "guide/limits.md": "Limits: every default cap, timeout and budget",
  "guide/pages.md": "Pages: reports and dashboards a bot publishes",
  "guide/memory.md": "Memory and knowledge: what a Casama bot remembers",
  "guide/library.md": "The Library: files and pages your bots keep for you",
  "guide/chat.md": "Chatting with a bot: messages, files and voice",
  "guide/bots.md": "Bots and models: pick the AI model for each bot",
  "self-hosting/index.md": "Self-hosting Casama: your computer or server",
  "self-hosting/desktop.md": "Run Casama on your own computer in one click",
  "self-hosting/server.md": "Install a self-hosted Casama server with Docker",
  "self-hosting/licenses.md": "Self-hosting licenses: personal, trial, business",
  "self-hosting/updates.md": "Update a Casama server, with rollback",
  "self-hosting/casama-link-cloud.md": "Casama Cloud for self-hosters: models, credits",
  "self-hosting/move-to-cloud.md": "Move a self-hosted workspace to Cloud and back",
  "self-hosting/what-goes-home.md": "What a self-hosted Casama server sends home",
  "self-hosting/configuration.md": "Self-hosting configuration: all settings",
  "self-hosting/operations.md": "Operating a Casama server: updates and backups",
  "self-hosting/troubleshooting.md": "Self-hosting troubleshooting: common fixes",
};

/** Map of relative path → ISO last-modified timestamp (from git log, falling back to mtime). */
const lastmodCache = new Map<string, string>();
const FALLBACK_LASTMOD = new Date().toISOString();
const fileLastmod = (relFromDocs: string): string => {
  const cached = lastmodCache.get(relFromDocs);
  if (cached) return cached;
  let iso = "";
  try {
    const out = execFileSync("git", ["log", "-1", "--format=%cI", "--", relFromDocs], {
      cwd: new URL("..", import.meta.url),
      encoding: "utf8",
      stdio: ["ignore", "pipe", "ignore"],
    }).trim();
    if (out) iso = new Date(out).toISOString();
  } catch {
    // ignore
  }
  if (!iso) {
    try {
      iso = statSync(new URL(`../${relFromDocs}`, import.meta.url)).mtime.toISOString();
    } catch {
      iso = FALLBACK_LASTMOD;
    }
  }
  lastmodCache.set(relFromDocs, iso);
  return iso;
};
const pageLastmod = (localeFolder: string | null, enPath: string): string => {
  if (localeFolder) {
    const l10nRel = `l10n/${localeFolder}/${enPath}`;
    if (existsSync(new URL(`../${l10nRel}`, import.meta.url))) {
      return fileLastmod(l10nRel);
    }
  }
  return fileLastmod(enPath);
};

export default defineConfig({
  title: "Casama",
  // Every page's <title> reads "<what it covers> | Casama docs": the docs' own name in the search result.
  titleTemplate: ":title | Casama docs",
  description:
    "Casama docs: guides, the HTTP API, SDKs and self-hosting for open-source AI teammates that have their own computers.",
  sitemap: {
    hostname: "https://docs.casama.ai",
    // English pages and translated pages, each with its hreflang alternates and lastmod.
    // A single non-overlapping sitemap.xml is referenced by robots.txt.
    transformItems: (items) =>
      items.flatMap((item) => {
        const rel = `${item.url.replace(/\/$/, "/index").replace(/^\/?$/, "index") || "index"}.md`;
        const { locale, path } = splitLocale(rel.replace(/^\//, ""));
        const known = built.pages.includes(path);
        if (locale && !(known && built.translated[locale.folder]?.includes(path))) return [];
        const lastmod = item.lastmod ?? pageLastmod(locale?.folder ?? null, path);
        const others = known ? translatedIn(path) : [];
        if (!others.length) return [{ ...item, lastmod }];
        const page = cleanPath(path);
        return [
          {
            ...item,
            lastmod,
            links: [
              { lang: "en", url: `${site}${page}` },
              ...others.map((l) => ({ lang: l.code, url: `${site}/${l.folder}${page}` })),
              { lang: "x-default", url: `${site}${page}` },
            ],
          },
        ];
      }),
  },
  cleanUrls: true,
  lastUpdated: true,
  // public/ holds each page's markdown copy (scripts/sync.ts). Without this VitePress builds those
  // copies as pages too, so every page existed twice, once under /public/ (docs/SEO-PLAN.md §2.3).
  // l10n/ holds the translations; scripts/locales.ts builds the language folders from it.
  srcExclude: ["public/**", "node_modules/**", "scripts/**", "l10n/**"],
  locales,
  ignoreDeadLinks: [/^\/api\//],
  markdown: {
    // Inline code shows placeholders like {{secret:NAME}} as written, instead of Vue evaluating them.
    config: (md) => {
      const render = md.renderer.rules.code_inline;
      md.renderer.rules.code_inline = (...args) =>
        (render?.(...args) ?? "").replace("<code", "<code v-pre");
      // In a language's page, links to other docs pages stay in that language. The translations keep
      // the English link targets (l10n-kit checks them), so the folder is added here.
      const linkOpen = md.renderer.rules.link_open;
      md.renderer.rules.link_open = (tokens, idx, options, env, self) => {
        const { locale } = splitLocale((env as { relativePath?: string }).relativePath ?? "");
        const href = tokens[idx].attrGet("href");
        if (locale && href) tokens[idx].attrSet("href", localLink(locale.folder, href));
        return linkOpen
          ? linkOpen(tokens, idx, options, env, self)
          : self.renderToken(tokens, idx, options);
      };
    },
  },
  head: [
    ["link", { rel: "icon", type: "image/svg+xml", href: "/casama-winky-animated.svg" }],
    ["link", { rel: "icon", href: "/favicon.ico", sizes: "48x48" }],
    ["link", { rel: "apple-touch-icon", href: "/apple-touch-icon.png" }],
    // Error reports (D-416): loads Sentry only when a page breaks; no cookie (docs-site/public/errors.js).
    [
      "script",
      {
        src: "/errors.js",
        defer: "",
        "data-dsn":
          "https://86edd9eaf9c8b7f88c6a1cf3b71a1e94@o219011.ingest.us.sentry.io/4512413457776640",
        "data-surface": "docs",
      },
    ],
    ["meta", { name: "theme-color", content: "#ffffff", media: "(prefers-color-scheme: light)" }],
    ["meta", { name: "theme-color", content: "#1c1c1e", media: "(prefers-color-scheme: dark)" }],
    [
      "link",
      {
        rel: "preload",
        href: "/brand/GoogleSans-Regular.woff2",
        as: "font",
        type: "font/woff2",
        crossorigin: "",
      },
    ],
    ["link", { rel: "alternate", type: "text/plain", href: "/llms.txt", title: "llms.txt" }],
    // Share images are per page (transformHead below).
  ],
  // robots.txt references only the single deduplicated sitemap.xml (which already contains all
  // English and translated pages with hreflang alternates and lastmod).
  // A page with no description of its own gets its first paragraph, so search results and share
  // cards say what the page is about instead of repeating the site's one line.
  transformPageData: (pageData) => {
    // A one-word page title ("Packs", "CLI") says little in a search result, and two pages shared
    // "Packs". These pages get a fuller <title>; their on-page heading stays as written.
    const fuller = splitLocale(pageData.relativePath).locale
      ? undefined
      : searchTitles[pageData.relativePath];
    if (fuller) pageData.title = fuller;
    if (pageData.frontmatter.description) return;
    const description = firstParagraph(pageData.relativePath);
    if (description) pageData.description = description;
  },
  // Each page names its one address, carries share tags and structured data, and points at its
  // markdown copy (written by scripts/sync.ts), for AI agents.
  transformHead: ({ pageData }) => {
    if (pageData.isNotFound) return [];
    const { locale, path } = splitLocale(pageData.relativePath);
    const url = `${site}${cleanPath(pageData.relativePath)}`;
    const englishUrl = `${site}${cleanPath(path)}`;
    const isFallback = !!locale && !!pageData.frontmatter.fallback;
    const home = path === "index.md";
    const title = home ? "Casama docs" : `${pageData.title} | Casama docs`;
    const description =
      pageData.description || "Self-hostable AI teammates with their own computers.";
    // Each page shares its own card (public/cards/<path>.jpg, drawn by visuals/render-cards.mjs);
    // the docs home, and a page whose card isn't drawn yet, share the docs card.
    const cardPath = `cards/${path.replace(/\.md$/, ".jpg")}`;
    const hasCard = !home && existsSync(new URL(`../public/${cardPath}`, import.meta.url));
    const image = `${site}/${hasCard ? cardPath : "og-card.jpg"}`;
    const imageAlt = hasCard
      ? `${pageData.title} · Casama docs`
      : "Casama docs: guides for using, hosting and building on Casama.";
    const crumbs = cleanPath(path).split("/").filter(Boolean);
    const prefix = locale ? `${site}/${locale.folder}` : site;
    const section = (part: string) =>
      sectionNames[part] && locale
        ? menuText(locale.folder, sectionNames[part])
        : (sectionNames[part] ?? part);
    const orgNode = {
      "@type": "Organization",
      "@id": "https://casama.ai/#org",
      name: "Casama",
      url: "https://casama.ai/",
      logo: "https://casama.ai/logo.png",
      parentOrganization: {
        "@type": "Organization",
        name: "Stackwares",
        url: "https://stackwares.com/",
      },
    };
    const data: Record<string, unknown>[] = [
      {
        "@context": "https://schema.org",
        ...orgNode,
      },
      {
        "@context": "https://schema.org",
        "@type": "WebSite",
        "@id": `${site}/#website`,
        name: "Casama docs",
        url: `${site}/`,
        publisher: { "@id": "https://casama.ai/#org" },
      },
      {
        "@context": "https://schema.org",
        "@type": "TechArticle",
        headline: pageData.title || "Casama docs",
        description,
        url,
        inLanguage: isFallback ? "en" : (locale?.code ?? "en"),
        ...(pageData.lastUpdated
          ? { dateModified: new Date(pageData.lastUpdated).toISOString() }
          : {}),
        author: { "@id": "https://casama.ai/#org" },
        publisher: { "@id": "https://casama.ai/#org" },
        isPartOf: { "@id": `${site}/#website` },
      },
      {
        "@context": "https://schema.org",
        "@type": "BreadcrumbList",
        itemListElement: [
          { "@type": "ListItem", position: 1, name: "Docs", item: `${prefix}/` },
          ...crumbs.map((part, i) => ({
            "@type": "ListItem",
            position: i + 2,
            name: i === crumbs.length - 1 ? pageData.title || part : section(part),
            item: `${prefix}/${crumbs.slice(0, i + 1).join("/")}${i === crumbs.length - 1 ? "" : "/"}`,
          })),
        ],
      },
    ];
    if (path === "faq.md") {
      const questions = faqQuestions(pageData.relativePath);
      if (questions.length) {
        data.push({
          "@context": "https://schema.org",
          "@type": "FAQPage",
          url,
          mainEntity: questions.map((q) => ({
            "@type": "Question",
            name: q.question,
            acceptedAnswer: { "@type": "Answer", text: q.answer },
          })),
        });
      }
    }
    for (const id of pageReelIds(pageData.relativePath)) {
      const r = reelById.get(id);
      if (!r) continue;
      data.push({
        "@context": "https://schema.org",
        "@type": "VideoObject",
        name: `${r.title} | Casama`,
        description: r.description,
        thumbnailUrl: [`${reelMediaBase}/${r.poster_jpg}`, `${reelMediaBase}/${r.poster_webp}`],
        uploadDate: /^\d{4}-\d{2}-\d{2}$/.test(r.upload_date)
          ? `${r.upload_date}T00:00:00Z`
          : r.upload_date,
        duration: r.duration_iso,
        contentUrl: `${reelMediaBase}/${r.file}`,
        embedUrl: `${url}#reel-${r.id}`,
        inLanguage: "en",
        publisher: { "@type": "Organization", name: "Casama", url: "https://casama.ai/" },
      });
    }
    // hreflang: the English page and every language that has this page translated, plus x-default.
    // A page shown in English under a language's folder points to the English page instead.
    const translations = translatedIn(path);
    const alternates: [string, Record<string, string>][] =
      translations.length && !isFallback
        ? [
            ["link", { rel: "alternate", hreflang: "en", href: englishUrl }],
            ...translations.map((l): [string, Record<string, string>] => [
              "link",
              { rel: "alternate", hreflang: l.code, href: `${site}/${l.folder}${cleanPath(path)}` },
            ]),
            ["link", { rel: "alternate", hreflang: "x-default", href: englishUrl }],
          ]
        : [];
    return [
      ["link", { rel: "canonical", href: isFallback ? englishUrl : url }],
      ...(isFallback
        ? [
            ["meta", { name: "robots", content: "noindex, follow" }] as [
              string,
              Record<string, string>,
            ],
          ]
        : []),
      ...alternates,
      // The markdown copies are English (scripts/sync.ts).
      ["link", { rel: "alternate", type: "text/markdown", href: `/${path}` }],
      ...(locale && !isFallback
        ? [
            ["meta", { property: "og:locale", content: locale.code.replace("-", "_") }] as [
              string,
              Record<string, string>,
            ],
          ]
        : []),
      ["meta", { property: "og:type", content: home ? "website" : "article" }],
      ["meta", { property: "og:site_name", content: "Casama docs" }],
      ["meta", { property: "og:url", content: url }],
      ["meta", { property: "og:title", content: title }],
      ["meta", { property: "og:description", content: description }],
      ["meta", { property: "og:image", content: image }],
      ["meta", { property: "og:image:width", content: "1200" }],
      ["meta", { property: "og:image:height", content: "630" }],
      ["meta", { property: "og:image:alt", content: imageAlt }],
      ["meta", { name: "twitter:card", content: "summary_large_image" }],
      ["meta", { name: "twitter:title", content: title }],
      ["meta", { name: "twitter:description", content: description }],
      ["meta", { name: "twitter:image", content: image }],
      ["meta", { name: "twitter:image:alt", content: imageAlt }],
      ["script", { type: "application/ld+json" }, JSON.stringify(data).replace(/</g, "\\u003c")],
    ];
  },
  themeConfig: {
    nav,
    sidebar,
    socialLinks: [
      { icon: "github", link: repo },
      { icon: "discord", link: "https://discord.gg/e86XbXFHwz", ariaLabel: "Casama on Discord" },
      { icon: "x", link: "https://x.com/CasamaAI", ariaLabel: "Casama on X" },
      {
        icon: "bluesky",
        link: "https://bsky.app/profile/casama.ai",
        ariaLabel: "Casama on Bluesky",
      },
      {
        icon: "youtube",
        link: "https://www.youtube.com/@casamaai",
        ariaLabel: "Casama on YouTube",
      },
      {
        icon: "facebook",
        link: "https://www.facebook.com/casamaai",
        ariaLabel: "Casama on Facebook",
      },
    ],
    search: {
      provider: "local",
      options: {
        locales: Object.fromEntries(
          builtLocales.map((l) => [l.folder, { translations: searchWords(l.folder) }]),
        ),
        // A language's English-only copies stay out of its search: the English results already have them.
        _render(src, env, md) {
          const html = md.render(src, env);
          return env.frontmatter?.search === false ? "" : html;
        },
      },
    },
    ...themeWords(null),
    // For the language bar and the language menu's counts (theme/lang.ts): every published language,
    // its offer in its own words, and which pages it has translated (indexes into `pages`).
    l10n: {
      langs: [
        {
          code: "en",
          folder: "",
          name: "English",
          ask: ui(null, "suggest", "English"),
          go: ui(null, "suggestGo", "English"),
          close: ui(null, "close"),
        },
        ...builtLocales.map((l) => ({
          code: l.code,
          folder: l.folder,
          name: l.name,
          ...(l.dir ? { dir: l.dir } : {}),
          ask: ui(l.folder, "suggest", l.name),
          go: ui(l.folder, "suggestGo", l.name),
          close: ui(l.folder, "close"),
        })),
      ],
      pages: built.pages,
      done: Object.fromEntries(
        builtLocales.map((l) => [
          l.folder,
          (built.translated[l.folder] ?? []).map((p) => built.pages.indexOf(p)),
        ]),
      ),
    },
    editLink: {
      pattern: `${repo}/edit/main/docs-site/:path`,
      text: "Suggest a change to this page",
    },
    footer: {
      message:
        'Made by <a href="https://stackwares.com" rel="noopener">Stackwares</a> · Open source: apps AGPL-3.0, SDKs and docs Apache-2.0; the Casama Engine is closed (<a href="https://github.com/casama-ai/casama/blob/main/LICENSING.md">licensing</a>). <a href="https://casama.ai/features">Features</a> · <a href="https://github.com/casama-ai/casama/blob/main/CONTRIBUTING.md">Contribute</a> · <a href="https://github.com/sponsors/stackwares">Sponsor</a> · <a href="https://status.casama.ai">Status</a> · <a href="https://ideas.casama.ai">Ideas</a> · <a href="https://casama.ai/newsletter">Monthly email</a> · <a href="https://casama.ai/partners">Partners</a>',
    },
  },
});
