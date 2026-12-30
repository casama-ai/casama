/**
 * Post-build optimizer for docs-site/.vitepress/dist:
 * 1. Injects real width, height, and loading="lazy" onto local content <img> tags missing them.
 * 2. Externalizes the ~238 KB inline window.__VP_HASH_MAP__ / window.__VP_SITE_DATA__ script into a
 *    single cache-busted /assets/vp-meta.<hash>.js loaded with defer right before app.*.js.
 */
import { createHash } from "node:crypto";
import { existsSync, readdirSync, readFileSync, statSync, writeFileSync } from "node:fs";
import { extname, join } from "node:path";

const distDir = new URL("../.vitepress/dist", import.meta.url).pathname;
const assetsDir = join(distDir, "assets");
const sizeCache = new Map<string, { width: number; height: number } | null>();

function readPngSize(buf: Buffer): { width: number; height: number } | null {
  if (buf.length < 24 || buf.toString("ascii", 1, 4) !== "PNG") return null;
  return { width: buf.readUInt32BE(16), height: buf.readUInt32BE(20) };
}

function readJpegSize(buf: Buffer): { width: number; height: number } | null {
  let i = 2;
  while (i + 9 < buf.length) {
    if (buf[i] !== 0xff) { i++; continue; }
    const marker = buf[i + 1];
    if (marker === 0xc0 || marker === 0xc1 || marker === 0xc2) {
      return { height: buf.readUInt16BE(i + 5), width: buf.readUInt16BE(i + 7) };
    }
    const len = buf.readUInt16BE(i + 2);
    if (len < 2) break;
    i += 2 + len;
  }
  return null;
}

function readWebpSize(buf: Buffer): { width: number; height: number } | null {
  if (buf.length < 30 || buf.toString("ascii", 0, 4) !== "RIFF" || buf.toString("ascii", 8, 12) !== "WEBP") return null;
  const chunk = buf.toString("ascii", 12, 16);
  if (chunk === "VP8X") {
    const w = 1 + buf.readUIntLE(24, 3);
    const h = 1 + buf.readUIntLE(27, 3);
    return { width: w, height: h };
  }
  if (chunk === "VP8 " && buf.length >= 30) {
    const w = buf.readUInt16LE(26) & 0x3fff;
    const h = buf.readUInt16LE(28) & 0x3fff;
    return { width: w, height: h };
  }
  if (chunk === "VP8L" && buf.length >= 25) {
    const b0 = buf[21], b1 = buf[22], b2 = buf[23], b3 = buf[24];
    const w = 1 + (((b1 & 0x3f) << 8) | b0);
    const h = 1 + (((b3 & 0x0f) << 10) | (b2 << 2) | ((b1 & 0xc0) >> 6));
    return { width: w, height: h };
  }
  return null;
}

function getImageSize(src: string): { width: number; height: number } | null {
  const clean = src.split(/[?#]/)[0];
  if (!clean.startsWith("/") || clean.startsWith("//")) return null;
  if (sizeCache.has(clean)) return sizeCache.get(clean) ?? null;
  const full = join(distDir, clean);
  if (!existsSync(full) || !statSync(full).isFile()) {
    sizeCache.set(clean, null);
    return null;
  }
  const buf = readFileSync(full);
  const ext = extname(clean).toLowerCase();
  const res = ext === ".png" ? readPngSize(buf) : ext === ".webp" ? readWebpSize(buf) : (ext === ".jpg" || ext === ".jpeg") ? readJpegSize(buf) : null;
  sizeCache.set(clean, res);
  return res;
}

function walkHtml(dir: string, out: string[] = []): string[] {
  for (const name of readdirSync(dir)) {
    const p = join(dir, name);
    const st = statSync(p);
    if (st.isDirectory()) walkHtml(p, out);
    else if (name.endsWith(".html") && !p.includes("/api/")) out.push(p);
  }
  return out;
}

const files = walkHtml(distDir);
const metaScriptRe = /<script>(window\.__VP_HASH_MAP__=[\s\S]*?)<\/script>/;
let metaFile: string | null = null;
let metaHash: string | null = null;
let imgsPatched = 0;
let pagesExternalized = 0;

for (const file of files) {
  let html = readFileSync(file, "utf8");
  let changed = false;

  // 1. Externalize inline __VP_HASH_MAP__ + __VP_SITE_DATA__
  const m = metaScriptRe.exec(html);
  if (m) {
    if (!metaFile) {
      metaHash = createHash("sha256").update(m[1]).digest("hex").slice(0, 8);
      metaFile = `vp-meta.${metaHash}.js`;
      writeFileSync(join(assetsDir, metaFile), m[1]);
    }
    html = html.replace(m[0], "");
    const tag = `<script defer src="/assets/${metaFile}"></script>`;
    const appIdx = html.search(/<script type="module" src="\/assets\/app\.[^"]+\.js"><\/script>/);
    if (appIdx >= 0) {
      html = `${html.slice(0, appIdx)}${tag}${html.slice(appIdx)}`;
    } else {
      html = html.replace("</head>", `${tag}</head>`);
    }
    pagesExternalized++;
    changed = true;
  }

  // 2. Add explicit width, height, loading="lazy", decoding="async" to local content images missing them
  html = html.replace(/<img\b([^>]*)>/g, (full, attrs: string) => {
    const srcMatch = /\bsrc="([^"]+)"/.exec(attrs);
    if (!srcMatch) return full;
    const src = srcMatch[1];
    if (!src.startsWith("/screens/") && !src.startsWith("/art/") && !src.startsWith("/cards/")) return full;
    let next = attrs;
    const hasW = /\bwidth=/.test(next);
    const hasH = /\bheight=/.test(next);
    if (!hasW || !hasH) {
      const size = getImageSize(src);
      if (size) {
        if (!hasW) next += ` width="${size.width}"`;
        if (!hasH) next += ` height="${size.height}"`;
      }
    }
    if (!/\bloading=/.test(next)) next += ' loading="lazy"';
    if (!/\bdecoding=/.test(next)) next += ' decoding="async"';
    if (next !== attrs) {
      imgsPatched++;
      changed = true;
      return `<img${next}>`;
    }
    return full;
  });

  if (changed) writeFileSync(file, html);
}

console.log(`optimize-dist: externalized __VP_HASH_MAP__ on ${pagesExternalized}/${files.length} pages -> /assets/${metaFile ?? "none"}; patched ${imgsPatched} <img> tags.`);
