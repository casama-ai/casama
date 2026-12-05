/**
 * Which steps a bot may take in the person's browser on its own (D-323 C7, plan §11). Pure, so it's
 * tested without a browser. One copy for both of a person's browsers: Casama for Chrome runs it in
 * the extension, and for the phone app's browser the server runs it before it forwards a step
 * (docs/PHONE-BROWSER-PLAN.md §8.5).
 *
 * - Clicks that send, pay, delete, publish, share or sign in ask the person first, always (the
 *   workspace's action rules apply on top, on the server).
 * - Purchases and password changes are handed to the person: the bot stops and says so.
 * - A password field is never filled by a bot from its own text: signing in is handed to the
 *   person, or the person shares their login on a protected card and the server fills it from the
 *   vault, only on that site (D-511). After that, the sign-in button on that site goes ahead.
 * - Text read on one site and typed into another asks (the cross-site check), so a page can't get a
 *   bot to carry what it read somewhere else unseen.
 * - A one-time code field is the person's too, with one exception (D1 of docs/FAST-BOTS-PLAN.md):
 *   a code the person's own mail or chat sent for this very site, typed by the server, never seen
 *   by the model. The engine decides that (same registrable domain, this run, unused) and passes
 *   it in; this file only says the field is a code field (`what: "code"`).
 * - A sign-in or sign-up button the person asked for in the message that started the run goes
 *   ahead on the site the run opened for it (D3). The engine checks the request and the site;
 *   this file only says the ask is a sign-in one (`category: "sign_in"`) and whether its words are
 *   plainly that and nothing more (`signInIntentCovers`): never a send, delete, payment, share,
 *   grant of access or purchase.
 */

/** Why a step asks first. */
export type AskCategory =
  | "sends"
  | "deletes"
  | "publishes"
  | "shares"
  | "sign_in"
  | "transaction"
  | "form"
  | "enter"
  | "cross_site"
  | "upload";

/** What a handed-off step is, so the person can be told what to do in words. */
export type HandOffWhat =
  | "purchase"
  | "password_change"
  | "password"
  | "sign_in_form"
  | "code"
  | "card";

export type Verdict =
  | { kind: "ok" }
  | { kind: "ask"; reason: string; category?: AskCategory }
  | {
      kind: "hand_off";
      reason: string /** A password field: the sign-in card can help. */;
      login?: boolean;
      what?: HandOffWhat;
    };

const OK: Verdict = { kind: "ok" };

/** Words on buttons and links that hand the step to the person. */
const HAND_OFF: Array<[RegExp, string, HandOffWhat]> = [
  [
    /\b(buy|purchase|place (your )?order|pay( now)?|checkout|check out|complete (purchase|order|payment)|confirm (purchase|order|payment)|subscribe|upgrade|donate|book now|reserve now)\b/i,
    "a purchase",
    "purchase",
  ],
  [
    /\b(change|reset|update|set) (your |my )?(password|passcode|pin)\b/i,
    "a password change",
    "password_change",
  ],
];

const SIGN_IN_ASK =
  /\b(sign ?in|log ?in|sign ?up|register|authori[sz]e|allow access|connect account|accept invit\w*)\b/i;

/** Words that make a click ask first. */
const ASK: Array<[RegExp, string, AskCategory]> = [
  [
    /\b(send|reply|reply all|forward|post|submit|comment|tweet|message)\b/i,
    "sends something",
    "sends",
  ],
  [
    /\b(delete|remove|discard|trash|erase|destroy|archive all|empty)\b/i,
    "deletes something",
    "deletes",
  ],
  [/\b(publish|go live|release|deploy|merge)\b/i, "publishes something", "publishes"],
  [
    /\b(share|invite|grant access|make public|add (people|member))\b/i,
    "shares something",
    "shares",
  ],
  [SIGN_IN_ASK, "signs in or grants access", "sign_in"],
  [/\b(transfer|withdraw|send money|confirm)\b/i, "confirms a transaction", "transaction"],
];

/** Plainly a sign-in, sign-up or register button. */
const SIGN_IN_WORDS = /\b(sign ?in|log ?in|sign ?up|register|create (an |my |your )?account)\b/i;
/** Anything beyond signing in that a request to sign up never covers. */
const BEYOND_SIGN_IN =
  /\b(authori[sz]e|allow|grant|connect|accept|invit\w*|pay\w*|transfer|withdraw|purchase|order|buy|subscri\w*|send|share|delete|remove|confirm|donate|book|reserve|upgrade|checkout|trial|card)\b/i;

/**
 * Whether a button's words are plainly a sign-in, sign-up or register step and nothing more, so a
 * person who asked for that has already said yes to it (D3). Unsure means no.
 */
export function signInIntentCovers(name: string): boolean {
  const n = name.trim();
  return n.length > 0 && n.length <= 60 && SIGN_IN_WORDS.test(n) && !BEYOND_SIGN_IN.test(n);
}

/**
 * Plainly a read-only search submission button (e.g. "Submit search keywords" on retail sites)
 * and nothing else: anchored to a closed search vocabulary so checkout, order, payment, feedback,
 * support-query ("Submit query"), send, delete, share, or generic "Submit" buttons still ask or
 * hand off.
 */
const SEARCH_SUBMIT_NAME =
  /^(?:submit\s+(?:(?:a|the|your|site|product|store|catalog(?:ue)?|keyword|web)\s+)?search(?:\s+(?:keywords?|quer(?:y|ies)|terms?|box|bar|input|text))?|search\s+submit)$/i;

/** Whether a button's accessible name is plainly a search submission and nothing more. */
export function isSearchSubmitName(name: string): boolean {
  const n = name.trim().replace(/\s+/g, " ");
  return n.length > 0 && n.length <= 60 && SEARCH_SUBMIT_NAME.test(n);
}

/** Plainly a search input label (e.g. "Search", "Search products") and nothing else. */
const SEARCH_FIELD_NAME =
  /^(?:(?:site|product|store|catalog(?:ue)?|keyword|web)\s+)?search(?:\s+(?:for(?:\s+(?:products?|items?|anything))?|products?|items?|catalog(?:ue)?|store|site|keywords?|terms?|box|bar|input|here))?$/i;

/** Whether an editable field's accessible name is plainly a search box and nothing more. */
export function isSearchFieldName(name: string): boolean {
  const n = name.trim().replace(/\s+/g, " ");
  return n.length > 0 && n.length <= 60 && SEARCH_FIELD_NAME.test(n);
}

function isSearchField(field: { inputType?: string; role?: string; name?: string }): boolean {
  if ((field.inputType ?? "").toLowerCase() === "search") return true;
  const role = (field.role ?? "").toLowerCase();
  if (role === "searchbox") return true;
  if ((!role || role === "textbox" || role === "combobox") && isSearchFieldName(field.name ?? ""))
    return true;
  return false;
}

export interface ClickTarget {
  role: string;
  name: string;
  /** The page's address, for the person's sake. */
  url?: string;
  /** A submit button of a form whose fields include a password. */
  passwordForm?: boolean;
  /** An input of type "submit" or a button inside a form. */
  submits?: boolean;
  /**
   * The run filled a login the person shared (from the vault) on this site: its sign-in button
   * goes ahead without asking again (D-511).
   */
  signInShared?: boolean;
}

/** What a click on [t] needs. */
export function clickVerdict(t: ClickTarget): Verdict {
  const name = t.name.trim();
  for (const [re, what, kind] of HAND_OFF)
    if (re.test(name))
      return { kind: "hand_off", reason: `"${short(name)}" looks like ${what}`, what: kind };
  if (t.passwordForm && t.submits && !t.signInShared)
    return { kind: "hand_off", reason: "This form signs in with a password", what: "sign_in_form" };
  if (
    !["button", "link", "menuitem", "option", "switch", "checkbox", "radio", "tab"].includes(t.role)
  )
    return OK;
  for (const [re, what, category] of ASK) {
    if (!re.test(name)) continue;
    if (t.signInShared && re === SIGN_IN_ASK) continue;
    if (category === "sends" && !t.passwordForm && isSearchSubmitName(name)) continue;
    return { kind: "ask", reason: `"${short(name)}" ${what}`, category };
  }
  // A form's submit button with no telling name still sends the form.
  if (t.submits && !name) return { kind: "ask", reason: "This submits a form", category: "form" };
  return OK;
}

export interface FieldTarget {
  role: string;
  name: string;
  /** The input's type attribute. */
  inputType?: string;
  autocomplete?: string;
}

/** Filling or typing into a field. */
export function fieldVerdict(f: FieldTarget): Verdict {
  const type = (f.inputType ?? "").toLowerCase();
  const ac = (f.autocomplete ?? "").toLowerCase();
  if (type === "password" || /(current|new)-password/.test(ac))
    return {
      kind: "hand_off",
      reason: "Passwords are typed by you, never by a bot",
      login: true,
      what: "password",
    };
  if (/^cc-/.test(ac) || /\b(card number|cvc|cvv|security code)\b/i.test(f.name))
    return { kind: "hand_off", reason: "Card details are typed by you", what: "card" };
  if (/one-time-code/.test(ac))
    return { kind: "hand_off", reason: "One-time codes are typed by you", what: "code" };
  return OK;
}

/**
 * Whether text a bot types looks like a password rather than a name, email or username: 8 to 64
 * characters, no spaces, no "@", with letters, digits and a symbol other than `._-`. Used on
 * forms with a password field, where a bot once typed a made-up password into the focused email
 * box (2026-12-02). Unsure means no: plain usernames and emails pass.
 */
export function passwordLike(text: string): boolean {
  const t = text.trim();
  if (t.length < 8 || t.length > 64 || /\s|@/.test(t)) return false;
  return /[a-z]/i.test(t) && /\d/.test(t) && /[^a-z0-9._-]/i.test(t);
}

/**
 * Pressing a key. Enter (or Ctrl/Cmd+Enter) in a form sends it, so it follows the form's submit
 * button; in any other text field or editable area it often sends what's typed (chat boxes,
 * comment boxes), so it asks, except in search boxes.
 */
export function keyVerdict(
  key: string,
  field?: {
    inForm?: boolean;
    submitName?: string;
    passwordForm?: boolean;
    editable?: boolean;
    inputType?: string;
    role?: string;
    name?: string;
    signInShared?: boolean;
  },
): Verdict {
  const last = key.split("+").pop() ?? key;
  if (!/^(Enter|NumpadEnter)$/i.test(last) || !field) return OK;
  if (field.inForm) {
    const v = clickVerdict({
      role: "button",
      name: field.submitName ?? "",
      submits: true,
      passwordForm: field.passwordForm,
      signInShared: field.signInShared,
    });
    // Pressing Enter in a search field inside a non-password form with an unnamed (icon-only)
    // submit button is a read-only search, never a form submission that sends/buys/signs in.
    if (v.kind === "ask" && v.category === "form" && !field.passwordForm && isSearchField(field))
      return OK;
    return v;
  }
  if (!field.editable) return OK;
  if (isSearchField(field) || (field.role ?? "").toLowerCase() === "combobox") return OK;
  return { kind: "ask", reason: "Pressing Enter here may send what's typed", category: "enter" };
}

/**
 * The cross-site check: whether [text] (to be typed on [host]) carries something the run read on
 * another site. Short or common text doesn't count; 24 characters in a row of something read
 * elsewhere does.
 */
export function crossSite(
  text: string,
  host: string,
  readBy: Map<string, string[]>,
): { from: string } | null {
  const t = norm(text);
  if (t.length < 24) return null;
  for (const [other, pages] of readBy) {
    if (other === host || sameSite(other, host)) continue;
    for (const page of pages) {
      const p = norm(page);
      // Any 24-character piece of the text appearing in what was read there.
      for (let i = 0; i + 24 <= t.length; i += 12)
        if (p.includes(t.slice(i, i + 24))) return { from: other };
    }
  }
  return null;
}

/** Same registrable-ish site: the last two labels (three for co.uk-style names). */
export function sameSite(a: string, b: string): boolean {
  const site = (h: string) => {
    const parts = h.split(".");
    const n =
      parts.length >= 3 &&
      parts[parts.length - 2]!.length <= 3 &&
      parts[parts.length - 1]!.length === 2
        ? 3
        : 2;
    return parts.slice(-n).join(".");
  };
  return site(a) === site(b);
}

const norm = (s: string) => s.replace(/\s+/g, " ").trim().toLowerCase();
const short = (s: string) => (s.length > 60 ? `${s.slice(0, 59)}…` : s);
