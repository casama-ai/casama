import { describe, expect, it } from "vitest";
import { serverSlug } from "../src/index.ts";

describe("serverSlug", () => {
  it.each([
    ["Acme CRM", "acme_crm"],
    ["  Acme  CRM!! ", "acme_crm"],
    ["123 Docs", "server_123_docs"],
    ["!!!", "server"],
    ["日本語", "server"],
    ["a".repeat(40), "a".repeat(30)],
  ])("turns %j into %j", (label, expected) => {
    expect(serverSlug(label)).toBe(expected);
  });
});
