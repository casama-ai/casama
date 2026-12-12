/**
 * The server's sign-up puzzle (a proof of work, D-094): a nonce so sha256("<challenge>:<nonce>")
 * starts with `difficulty` zero bits. WebCrypto's digest is async and far too slow for ~260,000
 * tries, so this carries a small synchronous SHA-256 and searches in chunks, letting the page
 * breathe between them. The same method as the waitlist page's script.
 */

const K = new Int32Array([
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
  0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
  0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
  0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
  0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
  0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
]);
const INIT = [
  0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
];

/** An in-range read from a typed array (every index here is; the type can't tell). */
const at = (a: ArrayLike<number>, i: number) => a[i] as number;

/** Runs one 64-byte block (m[o..o+63]) through the compression function, updating h in place. */
function block(h: Int32Array, w: Int32Array, m: Uint8Array, o: number) {
  for (let i = 0; i < 16; i++) {
    const j = o + i * 4;
    w[i] = (at(m, j) << 24) | (at(m, j + 1) << 16) | (at(m, j + 2) << 8) | at(m, j + 3);
  }
  for (let i = 16; i < 64; i++) {
    const x = at(w, i - 15);
    const y = at(w, i - 2);
    const s0 = ((x >>> 7) | (x << 25)) ^ ((x >>> 18) | (x << 14)) ^ (x >>> 3);
    const s1 = ((y >>> 17) | (y << 15)) ^ ((y >>> 19) | (y << 13)) ^ (y >>> 10);
    w[i] = (at(w, i - 16) + s0 + at(w, i - 7) + s1) | 0;
  }
  let a = at(h, 0);
  let b = at(h, 1);
  let c = at(h, 2);
  let d = at(h, 3);
  let e = at(h, 4);
  let f = at(h, 5);
  let g = at(h, 6);
  let hh = at(h, 7);
  for (let i = 0; i < 64; i++) {
    const S1 = ((e >>> 6) | (e << 26)) ^ ((e >>> 11) | (e << 21)) ^ ((e >>> 25) | (e << 7));
    const ch = (e & f) ^ (~e & g);
    const t1 = (hh + S1 + ch + at(K, i) + at(w, i)) | 0;
    const S0 = ((a >>> 2) | (a << 30)) ^ ((a >>> 13) | (a << 19)) ^ ((a >>> 22) | (a << 10));
    const maj = (a & b) ^ (a & c) ^ (b & c);
    const t2 = (S0 + maj) | 0;
    hh = g;
    g = f;
    f = e;
    e = (d + t1) | 0;
    d = c;
    c = b;
    b = a;
    a = (t1 + t2) | 0;
  }
  h[0] = (at(h, 0) + a) | 0;
  h[1] = (at(h, 1) + b) | 0;
  h[2] = (at(h, 2) + c) | 0;
  h[3] = (at(h, 3) + d) | 0;
  h[4] = (at(h, 4) + e) | 0;
  h[5] = (at(h, 5) + f) | 0;
  h[6] = (at(h, 6) + g) | 0;
  h[7] = (at(h, 7) + hh) | 0;
}

/** True when the digest words start with at least `bits` zero bits. */
function leadingZeros(h: Int32Array, bits: number) {
  const whole = bits >> 5;
  for (let i = 0; i < whole; i++) if (at(h, i) !== 0) return false;
  const rem = bits & 31;
  return rem === 0 || at(h, whole) >>> (32 - rem) === 0;
}

/** search(from, count): the first nonce in [from, from + count) that solves the puzzle, or null. */
function searcher(challenge: string, difficulty: number) {
  const prefix = new TextEncoder().encode(`${challenge}:`);
  const full = prefix.length >> 6;
  const w = new Int32Array(64);
  const base = new Int32Array(INIT);
  for (let i = 0; i < full; i++) block(base, w, prefix, i * 64);
  const r = prefix.length - full * 64;
  const buf = new Uint8Array(128);
  for (let i = 0; i < r; i++) buf[i] = at(prefix, full * 64 + i);
  const h = new Int32Array(8);
  return (from: number, count: number): string | null => {
    for (let n = from; n < from + count; n++) {
      const s = String(n);
      const len = s.length;
      for (let k = 0; k < len; k++) buf[r + k] = s.charCodeAt(k);
      const total = r + len;
      buf[total] = 0x80;
      const end = total + 9 <= 64 ? 64 : 128;
      for (let k = total + 1; k < end - 8; k++) buf[k] = 0;
      const bits = (prefix.length + len) * 8;
      buf[end - 8] = 0;
      buf[end - 7] = 0;
      buf[end - 6] = 0;
      buf[end - 5] = 0;
      buf[end - 4] = bits >>> 24;
      buf[end - 3] = bits >>> 16;
      buf[end - 2] = bits >>> 8;
      buf[end - 1] = bits;
      h.set(base);
      block(h, w, buf, 0);
      if (end === 128) block(h, w, buf, 64);
      if (leadingZeros(h, difficulty)) return s;
    }
    return null;
  };
}

/** Solves the puzzle in chunks, yielding between them. Resolves with the nonce. */
export async function solvePuzzle(challenge: string, difficulty: number, chunk = 20_000) {
  if (!Number.isInteger(difficulty) || difficulty < 0 || difficulty > 30)
    throw new Error("Unexpected puzzle");
  const search = searcher(challenge, difficulty);
  for (let from = 0; ; from += chunk) {
    const hit = search(from, chunk);
    if (hit !== null) return hit;
    await new Promise((r) => setTimeout(r, 0));
  }
}
