import { createHash } from "node:crypto";
import { describe, expect, it } from "vitest";
import { solvePuzzle } from "../src/lib/pow.ts";

const zeroBits = (buf: Buffer) => {
  let bits = 0;
  for (const byte of buf) {
    if (byte === 0) {
      bits += 8;
      continue;
    }
    return bits + Math.clz32(byte) - 24;
  }
  return bits;
};

describe("the sign-up puzzle", () => {
  it("finds a nonce the server would accept, for short and long challenges", async () => {
    for (const challenge of ["v1.12.1.abc.def", `v1.12.1.${"x".repeat(70)}.sig`]) {
      const nonce = await solvePuzzle(challenge, 12);
      const digest = createHash("sha256").update(`${challenge}:${nonce}`).digest();
      expect(zeroBits(digest)).toBeGreaterThanOrEqual(12);
    }
  });

  it("refuses a puzzle it can't sensibly solve", async () => {
    await expect(solvePuzzle("x", 31)).rejects.toThrow(/Unexpected/);
  });
});
