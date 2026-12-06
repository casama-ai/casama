import { beforeEach, describe, expect, it, vi } from "vitest";
import { NoAccessError, screenshot } from "../src/lib/page.ts";
import { installFakeChrome } from "./fake-chrome.ts";

beforeEach(() => {
  installFakeChrome();
});

describe("NoAccessError", () => {
  it("builds a port-free host permission pattern for http(s) URLs only", () => {
    expect(new NoAccessError("https://example.com/a/b").origin).toBe("https://example.com/*");
    expect(new NoAccessError("http://localhost:3000/page").origin).toBe("http://localhost/*");
    expect(new NoAccessError("file:///tmp/test.pdf").origin).toBeUndefined();
    expect(new NoAccessError(undefined).origin).toBeUndefined();
  });
});

describe("screenshot", () => {
  it("asks for <all_urls> instead of a single site when captureVisibleTab needs permission", async () => {
    (
      globalThis.chrome as unknown as {
        scripting: { executeScript: ReturnType<typeof vi.fn> };
        tabs: { captureVisibleTab: ReturnType<typeof vi.fn> };
      }
    ).scripting = {
      executeScript: vi.fn(async () => [{ result: false }]),
    };
    (
      globalThis.chrome as unknown as {
        tabs: { captureVisibleTab: ReturnType<typeof vi.fn> };
      }
    ).tabs = {
      captureVisibleTab: vi.fn(async () => {
        throw new Error("Either the '<all_urls>' or 'activeTab' permission is required.");
      }),
    };

    const err = await screenshot({
      id: 1,
      windowId: 1,
      url: "https://example.com/page",
    } as chrome.tabs.Tab).catch((e: unknown) => e);

    expect(err).toBeInstanceOf(NoAccessError);
    expect((err as NoAccessError).origin).toBe("<all_urls>");
    expect((err as Error).message).toMatch(/screenshot/i);
  });
});
