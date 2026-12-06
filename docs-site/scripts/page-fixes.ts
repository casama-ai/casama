/**
 * Fixes applied to a translated docs page before VitePress renders it (scripts/locales.ts):
 * headings keep the English anchors, and CJK bold that CommonMark would not close becomes <strong>.
 * Tested in scripts/docs-i18n.test.mjs.
 */
// VitePress's heading slugs (vitepress/dist/node, `slugify`), so a translated heading keeps the
// English anchor and every `#…` link, here and from other pages, still lands.
// biome-ignore lint/suspicious/noControlCharactersInRegex: VitePress strips control characters.
const rControl = /[\u0000-\u001f]/g;
const rSpecial = /[\s~`!@#$%^&*()\-_+=[\]{}|\\;:"'“”‘’<>,.?/]+/g;
const rCombining = /[̀-ͯ]/g;
export const slugify = (str: string) =>
  str
    .normalize("NFKD")
    .replace(rCombining, "")
    .replace(rControl, "")
    .replace(rSpecial, "-")
    .replace(/-{2,}/g, "-")
    .replace(/^-+|-+$/g, "")
    .replace(/^(\d)/, "_$1")
    .toLowerCase();

/** A heading's text as rendered: no Markdown markers, link targets or HTML tags. */
const plain = (heading: string) =>
  heading
    .replace(/!?\[([^\]]*)\]\([^)]*\)/g, "$1")
    .replace(/<[^>]+>/g, "")
    .replace(/[`*_]/g, "")
    .trim();

/** Heading lines outside fenced code: [line index, level marks, text]. */
function headings(lines: string[]): [number, string, string][] {
  const out: [number, string, string][] = [];
  let fence: string | null = null;
  let start = 0;
  if (lines[0] === "---") start = lines.indexOf("---", 1) + 1;
  for (let i = start; i < lines.length; i++) {
    const f = lines[i].match(/^\s*(```+|~~~+)(.*)$/);
    if (f) {
      if (!fence) fence = f[1];
      else if (f[1][0] === fence[0] && f[1].length >= fence.length && !f[2].trim()) fence = null;
      continue;
    }
    if (fence) continue;
    const h = lines[i].match(/^(#{1,6})\s+(.*?)\s*$/);
    if (h) out.push([i, h[1], h[2]]);
  }
  return out;
}

/** Gives each translated heading the English heading's anchor, unless it already has one. */
export function pinAnchors(source: string, target: string): string {
  const en = headings(source.split("\n"));
  const lines = target.split("\n");
  const tr = headings(lines);
  if (en.length !== tr.length) return target;
  const seen = new Map<string, number>();
  en.forEach(([, , text], k) => {
    const own = text.match(/\{#([^}]+)\}\s*$/);
    let slug = own ? own[1] : slugify(plain(text));
    if (!own) {
      const n = seen.get(slug) ?? 0;
      seen.set(slug, n + 1);
      if (n) slug = `${slug}-${n}`;
    }
    const [i, marks, t] = tr[k];
    if (!/\{#[^}]+\}\s*$/.test(t) && slug) lines[i] = `${marks} ${t} {#${slug}}`;
  });
  return lines.join("\n");
}

// CommonMark only closes `**` that is "right-flanking": in Japanese, Chinese and Korean a bold
// label often ends in punctuation and runs straight into the next word (`**完了：**固定が…`), so
// the stars show as text. Such pairs become <strong> tags; pairs that already work stay as they are.
const isSpace = (c: string | undefined) => c === undefined || /\s/u.test(c);
const isPunct = (c: string | undefined) => c !== undefined && /[\p{P}\p{S}]/u.test(c);
const opens = (before: string | undefined, after: string | undefined) =>
  !isSpace(after) && (!isPunct(after) || isSpace(before) || isPunct(before));
const closes = (before: string | undefined, after: string | undefined) =>
  !isSpace(before) && (!isPunct(before) || isSpace(after) || isPunct(after));

export function fixStrong(line: string): string {
  // `**` positions outside inline code.
  const marks: number[] = [];
  for (let i = 0; i < line.length; i++) {
    if (line[i] === "`") {
      const run = line.slice(i).match(/^`+/)?.[0] ?? "`";
      const end = line.indexOf(run, i + run.length);
      if (end < 0) break;
      i = end + run.length - 1;
    } else if (line[i] === "*") {
      // A run of 2 is one mark; 4 is a bold run closing straight into the next (`**a：****b**`).
      const run = line.slice(i).match(/^\*+/)?.[0].length ?? 1;
      if (run === 2) marks.push(i);
      if (run === 4) marks.push(i, i + 2);
      i += run - 1;
    }
  }
  if (marks.length < 2) return line;
  let out = "";
  let last = 0;
  for (let k = 0; k + 1 < marks.length; k += 2) {
    const a = marks[k];
    const b = marks[k + 1];
    // Flanking is judged on the whole run of stars, so look past a neighbouring run.
    const before = (i: number) => line.slice(0, i).replace(/\*+$/, "").at(-1);
    const after = (i: number) => line.slice(i + 2).replace(/^\*+/, "")[0];
    const ok = opens(before(a), after(a)) && closes(before(b), after(b));
    if (ok) continue;
    out += `${line.slice(last, a)}<strong>${line.slice(a + 2, b)}</strong>`;
    last = b + 2;
  }
  return out + line.slice(last);
}

export function fixStrongPage(text: string): string {
  const lines = text.split("\n");
  let fence: string | null = null;
  let i = 0;
  if (lines[0] === "---") i = lines.indexOf("---", 1) + 1;
  for (; i < lines.length; i++) {
    const f = lines[i].match(/^\s*(```+|~~~+)(.*)$/);
    if (f) {
      if (!fence) fence = f[1];
      else if (f[1][0] === fence[0] && f[1].length >= fence.length && !f[2].trim()) fence = null;
      continue;
    }
    if (!fence && lines[i].includes("**")) lines[i] = fixStrong(lines[i]);
  }
  return lines.join("\n");
}
