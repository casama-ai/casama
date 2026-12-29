import { describe, expect, it } from "vitest";
import { lineDiff } from "../src/diff.ts";
import { parseFrontMatter, parseSkillMd, renderSkillMd } from "../src/skill-format.ts";

describe("SKILL.md", () => {
  it("reads front matter, block scalars and the body", () => {
    const s = parseSkillMd(
      '---\nname: pdf-forms\ndescription: >\n  Fill PDF forms\n  from data.\nlicense: MIT\nmetadata:\n  version: "1"\n---\n# Steps\n\nRun fill.py\n',
    );
    expect(s).toMatchObject({
      name: "pdf-forms",
      description: "Fill PDF forms from data.",
      body: "# Steps\n\nRun fill.py",
    });
    expect(s.meta.license).toBe("MIT");
    expect(
      parseSkillMd(renderSkillMd({ name: "a-b", description: "Says: hi", body: "x" })).description,
    ).toBe("Says: hi");
  });

  it("explains what is wrong", () => {
    expect(() => parseSkillMd("no front matter")).toThrow(/front matter/);
    expect(() => parseSkillMd("---\nname: Bad Name\ndescription: x\n---\n")).toThrow(/lowercase/);
    expect(() => parseSkillMd("---\nname: ok\n---\n")).toThrow(/description/);
  });
});

describe("parseFrontMatter", () => {
  it("reads plain values and quoted values", () => {
    expect(parseFrontMatter("name: pdf-forms\nsingle: 'it''s'\ndouble: \"a\\nb\"")).toEqual({
      name: "pdf-forms",
      single: "it's",
      double: "a\nb",
    });
  });

  it("joins > blocks with spaces and keeps newlines in | blocks", () => {
    expect(
      parseFrontMatter("summary: >\n  Fill PDF\n  forms\n\nnotes: |\n  line one\n  line two\n"),
    ).toEqual({
      summary: "Fill PDF forms",
      notes: "line one\nline two",
    });
  });

  it("keeps indented lines under a key with no value as raw text", () => {
    expect(parseFrontMatter('metadata:\n  version: "1"\n  tags:\n    - a')).toEqual({
      metadata: '  version: "1"\n  tags:\n    - a',
    });
  });

  it("handles Windows line endings", () => {
    expect(
      parseFrontMatter(
        "name: pdf-forms\r\nsingle: 'it''s'\r\nsummary: >\r\n  one\r\n  two\r\nnotes: |\r\n  a\r\n  b\r\n",
      ),
    ).toEqual({
      name: "pdf-forms",
      single: "it's",
      summary: "one two",
      notes: "a\nb",
    });
  });

  it("skips lines that are not key: value", () => {
    expect(
      parseFrontMatter("---\nnot a pair\n  indented: ignored\n: no key\nname: pdf-forms\n- item\n"),
    ).toEqual({ name: "pdf-forms" });
  });
});

describe("lineDiff", () => {
  it("shows changed lines with context", () => {
    expect(lineDiff("a\nb\nc\nd\ne\nf\ng", "a\nb\nC\nd\ne\nf\ng", { context: 1 })).toEqual([
      "  b",
      "- c",
      "+ C",
      "  d",
    ]);
    expect(lineDiff("x", "x")).toEqual([]);
  });
});
