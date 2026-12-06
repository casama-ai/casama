/**
 * The chrome.i18n catalogs (LOCALIZATION-PLAN Phase 5c): every key the code asks for exists in
 * English, and every translated catalog matches English's keys and placeholders.
 */
import { readdirSync, readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { formatEntry, i18n } from "../src/lib/i18n.ts";

type Entry = { message: string; placeholders?: Record<string, { content: string }> };
const dir = new URL("../public/_locales/", import.meta.url);
const read = (lang: string): Record<string, Entry> =>
  JSON.parse(readFileSync(new URL(`${lang}/messages.json`, dir), "utf8"));
const en = read("en");
const langs = readdirSync(dir).filter((d) => d !== "en");

function sources(sub = "../src/"): string[] {
  const root = new URL(sub, import.meta.url);
  return readdirSync(root, { recursive: true, withFileTypes: true })
    .filter((e) => e.isFile() && /\.(ts|html)$/.test(e.name))
    .map((e) => readFileSync(`${e.parentPath}/${e.name}`, "utf8"));
}
const tokens = (m: string) =>
  [...m.matchAll(/\$([A-Za-z0-9_]+)\$/g)].map((x) => x[1]!.toLowerCase()).sort();

describe("extension messages", () => {
  const code = sources().join("\n");

  it("has every key the code and the manifest use", () => {
    const used = new Set([
      ...[...code.matchAll(/\bi18n\(\s*"([A-Za-z0-9_]+)"/g)].map((m) => m[1]!),
      ...[...code.matchAll(/__MSG_([A-Za-z0-9_]+)__/g)].map((m) => m[1]!),
      ...[...code.matchAll(/data-i18n(?:-[a-z-]+)?="([A-Za-z0-9_]+)"/g)].map((m) => m[1]!),
    ]);
    const missing = [...used].filter((k) => !(k in en));
    expect(missing).toEqual([]);
  });

  it("declares a placeholder for every $NAME$ in English", () => {
    for (const [key, e] of Object.entries(en)) {
      const declared = Object.keys(e.placeholders ?? {}).map((n) => n.toLowerCase());
      for (const t of tokens(e.message)) expect(declared, key).toContain(t);
    }
  });

  it("fills placeholders the way chrome.i18n does", () => {
    expect(
      formatEntry(
        { message: "$AMOUNT$ left, $$5 off", placeholders: { amount: { content: "$1" } } },
        ["$4.20"],
      ),
    ).toBe("$4.20 left, $5 off");
    expect(i18n("chatAskBotAboutPage", "Chief")).toBe(
      "Ask Chief about this page, or anything else.",
    );
    expect(i18n("noSuchKeyAnywhere")).toBe("noSuchKeyAnywhere");
  });

  it.each(langs)("%s matches English's keys and placeholders", (lang) => {
    const tr = read(lang);
    expect(Object.keys(tr).filter((k) => !(k in en))).toEqual([]);
    // Apple App Store Connect error 90862 rejects Safari extensions when extName > 40 or extDescription > 112 chars.
    expect(tr.extName?.message.length ?? 0, `${lang} extName`).toBeGreaterThan(0);
    expect(tr.extName?.message.length ?? 0, `${lang} extName`).toBeLessThanOrEqual(40);
    expect(tr.extDescription?.message.length ?? 0, `${lang} extDescription`).toBeLessThanOrEqual(
      112,
    );
    for (const [key, e] of Object.entries(tr)) {
      expect(tokens(e.message), `${lang} ${key}`).toEqual(tokens(en[key]!.message));
      // Direction marks break search and copy-paste; the page's dir handles Arabic.
      expect(/[‎‏‪-‮⁦-⁩]/.test(e.message), `${lang} ${key}`).toBe(false);
    }
  });
});
