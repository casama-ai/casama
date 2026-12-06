/**
 * Hindi, Russian, Polish, Thai and Dutch (wave 3b): plural categories, and the placeholder, ICU
 * and whole-sentence checks on Cyrillic, Devanagari and Thai text.
 */
import { describe, expect, it } from "vitest";
import { checkTranslation, hasErrors, type Issue } from "../src/checks.ts";
import { pluralHint, pluralInfo } from "../src/plural.ts";
import type { Unit } from "../src/types.ts";
import { displayWidth } from "../src/util.ts";

const icu = (text: string): Unit => ({ key: "k", text, kind: "icu" });
const errors = (issues: Issue[]) => issues.filter((i) => i.severity === "error").map((i) => i.code);
const warnings = (issues: Issue[]) =>
  issues.filter((i) => i.severity === "warning").map((i) => i.code);

const FILES = icu("{n, plural, =0{No files} =1{1 file} other{{n} files}}");

describe("plural categories", () => {
  it("lists the CLDR categories of each language", () => {
    expect(pluralInfo("ru").required).toEqual(["one", "few", "many", "other"]);
    expect(pluralInfo("pl").required).toEqual(["one", "few", "many", "other"]);
    expect(pluralInfo("hi").required).toEqual(["one", "other"]);
    expect(pluralInfo("nl").required).toEqual(["one", "other"]);
    expect(pluralInfo("th").required).toEqual(["other"]);
    for (const l of ["ru", "pl", "hi", "nl", "th"]) expect(pluralInfo(l).known).toBe(true);
    expect(pluralHint("pl")).toBe("one, few, many, other");
  });

  it("Russian and Polish need one, few, many and other", () => {
    const missingMany = checkTranslation(
      FILES,
      "{n, plural, =0{Нет файлов} one{{n} файл} few{{n} файла} other{{n} файла}}",
      { locale: "ru" },
    );
    expect(errors(missingMany)).toEqual(["plural"]);
    expect(missingMany.map((i) => i.message).join(" ")).toMatch(/many/);
    const ok = checkTranslation(
      FILES,
      "{n, plural, =0{Нет файлов} one{{n} файл} few{{n} файла} many{{n} файлов} other{{n} файла}}",
      { locale: "ru" },
    );
    expect(hasErrors(ok)).toBe(false);

    const pl = checkTranslation(
      FILES,
      "{n, plural, =0{Brak plików} one{{n} plik} few{{n} pliki} many{{n} plików} other{{n} pliku}}",
      { locale: "pl" },
    );
    expect(hasErrors(pl)).toBe(false);
    const plMissing = checkTranslation(
      FILES,
      "{n, plural, =0{Brak plików} one{{n} plik} other{{n} plików}}",
      { locale: "pl" },
    );
    expect(errors(plMissing)).toEqual(["plural", "plural"]);
  });

  it("Hindi and Dutch need one and other", () => {
    const hi = checkTranslation(
      FILES,
      "{n, plural, =0{कोई फ़ाइल नहीं} one{{n} फ़ाइल} other{{n} फ़ाइलें}}",
      { locale: "hi" },
    );
    expect(hasErrors(hi)).toBe(false);
    const nl = checkTranslation(
      FILES,
      "{n, plural, =0{Geen bestanden} one{{n} bestand} other{{n} bestanden}}",
      { locale: "nl" },
    );
    expect(hasErrors(nl)).toBe(false);
    // "=1" alone does not cover 0.5, 1.0 style numbers CLDR sends to "one": warn.
    const only1 = checkTranslation(
      FILES,
      "{n, plural, =0{Geen bestanden} =1{1 bestand} other{{n} bestanden}}",
      { locale: "nl" },
    );
    expect(hasErrors(only1)).toBe(false);
    expect(warnings(only1)).toContain("plural");
  });

  it("Thai uses other only: one, few and many are never used", () => {
    const ok = checkTranslation(FILES, "{n, plural, =0{ไม่มีไฟล์} other{{n} ไฟล์}}", {
      locale: "th",
    });
    expect(hasErrors(ok)).toBe(false);
    const extra = checkTranslation(
      icu("{n, plural, one{1 file} other{{n} files}}"),
      "{n, plural, one{1 ไฟล์} other{{n} ไฟล์}}",
      { locale: "th" },
    );
    expect(hasErrors(extra)).toBe(false);
    expect(warnings(extra)).toContain("plural");
  });
});

describe("placeholders and ICU in other scripts", () => {
  const cases: [string, string, string][] = [
    ["ru", "Отправить {bot}", "Привет, {name}! У вас {count} новых"],
    ["hi", "{bot} को भेजें", "नमस्ते {name}! आपके पास {count} नए हैं"],
    ["th", "ส่งถึง {bot}", "สวัสดี {name} คุณมี {count} รายการใหม่"],
    ["pl", "Wyślij do {bot}", "Cześć, {name}! Masz {count} nowych"],
    ["nl", "Verstuur naar {bot}", "Hoi {name}! Je hebt {count} nieuwe"],
  ];
  for (const [locale, short, long] of cases) {
    it(`${locale}: placeholders must stay exactly`, () => {
      expect(hasErrors(checkTranslation(icu("Send to {bot}"), short, { locale }))).toBe(false);
      expect(
        hasErrors(checkTranslation(icu("Hi {name}! You have {count} new"), long, { locale })),
      ).toBe(false);
      // A translated placeholder name is an error in any script.
      const src = icu("Hi {name}! You have {count} new");
      // A name written in the target script is not a valid argument name: caught either way.
      const renamed = long.replace("{name}", "{имя}");
      expect(hasErrors(checkTranslation(src, renamed, { locale }))).toBe(true);
      const latinRenamed = long.replace("{name}", "{nom}");
      expect(errors(checkTranslation(src, latinRenamed, { locale }))).toContain("placeholder");
      const dropped = long.replace("{count}", "");
      expect(errors(checkTranslation(src, dropped, { locale }))).toContain("placeholder");
    });
  }

  it("keeps printf and HTML tokens next to Cyrillic, Devanagari and Thai text", () => {
    const tok: Unit = {
      key: "k",
      text: "Hello %@, <b>%d</b> new",
      kind: "plain",
      tokens: ["printf"],
    };
    for (const [locale, text] of [
      ["ru", "Здравствуйте, %@, <b>%d</b> новых"],
      ["hi", "नमस्ते %@, <b>%d</b> नए"],
      ["th", "สวัสดี %@ <b>%d</b> ใหม่"],
    ] as const)
      expect(hasErrors(checkTranslation(tok, text, { locale }))).toBe(false);
    expect(
      errors(checkTranslation(tok, "Здравствуйте, <b>%d</b> новых", { locale: "ru" })),
    ).toContain("placeholder");
    expect(errors(checkTranslation(tok, "สวัสดี %@ %d ใหม่", { locale: "th" }))).toContain("tags");
  });

  it("a branch that drops a placeholder is caught in Thai without spaces", () => {
    const src = icu("{n, plural, one{{name} sent 1 file} other{{name} sent {n} files}}");
    const bad = checkTranslation(src, "{n, plural, other{{name}ส่งไฟล์ {n} ไฟล์}}", { locale: "th" });
    expect(hasErrors(bad)).toBe(false);
    const missing = checkTranslation(src, "{n, plural, other{ส่งไฟล์ {n} ไฟล์}}", { locale: "th" });
    expect(missing.map((i) => i.code)).toContain("placeholder");
  });
});

describe("whole-sentence checks", () => {
  it("English left unchanged is an error in every new language", () => {
    for (const locale of ["ru", "hi", "th", "pl", "nl"])
      expect(
        errors(
          checkTranslation(icu("Please try again a bit later"), "Please try again a bit later", {
            locale,
          }),
        ),
      ).toContain("untranslated");
  });

  it("flags English words left inside Cyrillic, Devanagari and Thai text", () => {
    const src = icu("Your bot is ready to work");
    for (const [locale, text] of [
      ["ru", "Your bot is ready now готов"],
      ["hi", "Your bot is ready now तैयार"],
      ["th", "Your bot is ready now พร้อม"],
    ] as const)
      expect(warnings(checkTranslation(src, text, { locale }))).toContain("english-left");
    // Polish and Dutch are Latin script: no leftover-English heuristic there (as for German).
    expect(
      warnings(checkTranslation(src, "Je bot is klaar om te werken", { locale: "nl" })),
    ).toEqual([]);
  });

  it("does not call a clean translation English", () => {
    expect(checkTranslation(icu("Your bot is ready"), "Ваш бот готов", { locale: "ru" })).toEqual(
      [],
    );
    expect(checkTranslation(icu("Your bot is ready"), "आपका बॉट तैयार है", { locale: "hi" })).toEqual(
      [],
    );
    expect(checkTranslation(icu("Your bot is ready"), "บอทของคุณพร้อมแล้ว", { locale: "th" })).toEqual(
      [],
    );
  });

  it("measures Thai and Devanagari labels without counting combining marks", () => {
    // "Save": 4 wide. Thai "บันทึก" is 6 code points, 2 of them marks (ั, ึ) and ์ is not here.
    expect(displayWidth("บันทึก")).toBe(4);
    expect(displayWidth("ก็")).toBe(1);
    expect(displayWidth("सहेजें")).toBe(3); // स ह े ज ें: two combining signs (े, ें)
    expect(displayWidth("Save")).toBe(4);
    expect(displayWidth("保存")).toBe(4);
    // A normal Thai label is not "much longer than the English".
    const r = checkTranslation(icu("Save and close"), "บันทึกและปิด", { locale: "th" });
    expect(warnings(r)).not.toContain("long-label");
  });
});
