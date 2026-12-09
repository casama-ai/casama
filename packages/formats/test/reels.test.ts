// SPDX-License-Identifier: Apache-2.0
import { existsSync, readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";

interface ReelEntry {
  id: string;
  version: string;
  group: string;
  aspect: string;
  width: number;
  height: number;
  duration_s: number;
  duration_iso: string;
  upload_date: string;
  title: string;
  eyebrow: string;
  tagline: string;
  description: string;
  alt: string;
  cta_label: string;
  cta_href: string;
  docs_href: string;
  file: string;
  poster_webp: string;
  poster_jpg: string;
  transcript_summary: string;
}

const raw = JSON.parse(readFileSync(new URL("../src/reels.json", import.meta.url), "utf8")) as {
  media_base: string;
  reels: ReelEntry[];
};

describe("reels registry (packages/formats/src/reels.json)", () => {
  it("lists all 34 unique marketing reels with valid metadata", () => {
    expect(raw.media_base).toMatch(/^https:\/\/[a-z0-9.-]+\/reels$/);
    expect(raw.reels.length).toBe(34);

    const ids = new Set<string>();
    const files = new Set<string>();
    for (const r of raw.reels) {
      expect(r.id).toMatch(/^[a-z0-9]{2,6}$/);
      expect(ids.has(r.id), `duplicate id ${r.id}`).toBe(false);
      ids.add(r.id);

      expect(r.version).toMatch(/^v\d+$/);
      expect(["why", "dev", "everyday"]).toContain(r.group);
      expect(["16:9", "9:16"]).toContain(r.aspect);
      if (r.aspect === "16:9") {
        expect(r.width).toBe(1920);
        expect(r.height).toBe(1080);
      } else {
        expect(r.width).toBe(1080);
        expect(r.height).toBe(1920);
      }
      expect(r.duration_s).toBeGreaterThan(0);
      expect(r.duration_iso).toBe(`PT${r.duration_s}S`);
      expect(r.upload_date).toMatch(/^\d{4}-\d{2}-\d{2}$/);
      expect(r.title.length).toBeGreaterThan(4);
      expect(r.eyebrow.length).toBeGreaterThan(2);
      expect(r.tagline.length).toBeGreaterThan(10);
      expect(r.description.length).toBeGreaterThan(20);
      expect(r.alt.length).toBeGreaterThan(10);
      expect(r.cta_label.length).toBeGreaterThan(2);
      expect(r.cta_href).toMatch(/^https:\/\//);
      expect(r.docs_href).toMatch(/^https:\/\/docs\.casama\.ai\//);
      expect(r.file).toBe(`${r.id}-${r.version}.mp4`);
      expect(r.poster_webp).toBe(`${r.id}-${r.version}-poster.webp`);
      expect(r.poster_jpg).toBe(`${r.id}-${r.version}-poster.jpg`);
      expect(files.has(r.file), `duplicate file ${r.file}`).toBe(false);
      files.add(r.file);
      expect(r.transcript_summary.length).toBeGreaterThan(20);
    }

    expect(raw.reels.filter((r) => r.group === "why").length).toBe(6);
    expect(raw.reels.filter((r) => r.group === "dev").length).toBe(9);
    expect(raw.reels.filter((r) => r.group === "everyday").length).toBe(19);
  });
});

describe("hero film block (reels.json film, docs/HERO-FILM-L10N-PLAN.md)", () => {
  const film = (raw as unknown as { film: { version: string; media_base: string; locales: string[]; files: Record<string, string> } }).film;

  it("lists live locales and the four file names", () => {
    expect(film.version).toBe("v10");
    expect(film.media_base).toBe("https://media.casama.ai/film");
    expect(film.locales.length).toBeGreaterThan(0);
    for (const l of film.locales) expect(l).toMatch(/^[a-z]{2}(-[a-z]{2,4})?$/);
    expect(new Set(film.locales).size).toBe(film.locales.length);
    expect(Object.keys(film.files).sort()).toEqual(["poster_tall", "poster_wide", "tall", "wide"]);
  });

  it("matches the app's built-in list (client/lib/features/chat/widgets/intro_video.dart)", () => {
    const dart = new URL("../../../client/lib/features/chat/widgets/intro_video.dart", import.meta.url);
    if (!existsSync(dart)) return; // a checkout without the app
    const m = /kIntroFilmLocales\s*=\s*(?:<String>)?\{([^}]*)\}/.exec(readFileSync(dart, "utf8"));
    expect(m, "kIntroFilmLocales not found in intro_video.dart").not.toBeNull();
    const app = [...(m?.[1] ?? "").matchAll(/'([^']+)'/g)].map((x) => x[1]).sort();
    expect(app).toEqual([...film.locales].sort());
  });
});
