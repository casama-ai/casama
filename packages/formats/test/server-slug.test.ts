import { describe, expect, it } from "vitest";
import { serverSlug } from "../src/index.ts";

describe("serverSlug", () => {
  it("converts a server label to lowercase snake_case", () => {
    expect(serverSlug("Acme CRM")).toBe("acme_crm");
  });

  it("trims and collapses whitespace and punctuation", () => {
    expect(serverSlug("  Acme  CRM!! ")).toBe("acme_crm");
  });

  it("prefixes with server_ when the label does not start with a letter", () => {
    expect(serverSlug("123 Docs")).toBe("server_123_docs");
  });

  it("falls back to server when no ASCII alphanumeric characters remain", () => {
    expect(serverSlug("!!!")).toBe("server");
    expect(serverSlug("日本語")).toBe("server");
  });

  it("truncates labels longer than 30 characters", () => {
    const label = "a".repeat(40);
    const slug = serverSlug(label);
    expect(slug).toBe("a".repeat(30));
    expect(slug).toHaveLength(30);
  });
});
