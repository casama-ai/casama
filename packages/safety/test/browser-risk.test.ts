import { describe, expect, it } from "vitest";
import {
  clickVerdict,
  fieldVerdict,
  isSearchFieldName,
  isSearchSubmitName,
  keyVerdict,
  passwordLike,
  signInIntentCovers,
} from "../src/browser-risk.ts";

describe("browser step rules: what a hand-off or ask is (FAST-BOTS-PLAN D1, D3)", () => {
  it("says which kind of field a hand-off is", () => {
    expect(fieldVerdict({ role: "textbox", name: "Code", autocomplete: "one-time-code" })).toEqual({
      kind: "hand_off",
      reason: "One-time codes are typed by you",
      what: "code",
    });
    expect(fieldVerdict({ role: "textbox", name: "Card number" })).toMatchObject({
      kind: "hand_off",
      what: "card",
    });
    expect(fieldVerdict({ role: "textbox", name: "x", autocomplete: "cc-number" })).toMatchObject({
      what: "card",
    });
    expect(fieldVerdict({ role: "textbox", name: "Pw", inputType: "password" })).toMatchObject({
      what: "password",
      login: true,
    });
    expect(clickVerdict({ role: "button", name: "Buy now" })).toMatchObject({ what: "purchase" });
    expect(clickVerdict({ role: "link", name: "Change password" })).toMatchObject({
      what: "password_change",
    });
    expect(
      clickVerdict({ role: "button", name: "Go", submits: true, passwordForm: true }),
    ).toMatchObject({ what: "sign_in_form" });
  });

  it("says which kind of ask a click is", () => {
    expect(clickVerdict({ role: "button", name: "Sign up" })).toMatchObject({
      kind: "ask",
      category: "sign_in",
    });
    expect(clickVerdict({ role: "button", name: "Send message" })).toMatchObject({
      category: "sends",
    });
    expect(clickVerdict({ role: "button", name: "Delete account" })).toMatchObject({
      category: "deletes",
    });
    expect(clickVerdict({ role: "button", name: "", submits: true })).toMatchObject({
      category: "form",
    });
    expect(keyVerdict("Enter", { inForm: true, submitName: "Sign up" })).toMatchObject({
      kind: "ask",
      category: "sign_in",
    });
  });

  it("covers plain sign-in, sign-up and register buttons only", () => {
    for (const n of ["Sign up", "Sign Up", "Log in", "Login", "Sign in", "Register", "Signup"])
      expect(signInIntentCovers(n), n).toBe(true);
    for (const n of [
      "Authorize payment",
      "Allow access",
      "Connect account",
      "Accept invitation",
      "Sign up and pay",
      "Sign up with card",
      "Start free trial",
      "Send invite",
      "Confirm sign up",
      "Delete account",
      "Subscribe",
      "",
      "Sign up ".repeat(20),
    ])
      expect(signInIntentCovers(n), n).toBe(false);
  });
});

describe("passwordLike", () => {
  it("spots made-up passwords and lets names, emails and usernames pass", () => {
    for (const t of ["Casama!2026x", "hunter2#abc", "Pass#w0rd99"])
      expect(passwordLike(t)).toBe(true);
    for (const t of [
      "ada@example.com",
      "ada_lovelace99",
      "Ada Lovelace",
      "short1!",
      "12345678",
      "plainword",
    ])
      expect(passwordLike(t)).toBe(false);
  });
});

describe("read-only search submissions (Mac U4)", () => {
  it("allows plain search submit buttons without asking", () => {
    for (const name of [
      "Submit search keywords",
      "Submit search",
      "Submit search query",
      "Submit search term",
      "Submit search terms",
      "Submit your search",
      "Submit a search",
      "Submit site search",
      "Submit product search",
      "Submit catalog search",
      "Submit catalogue search",
      "Search submit",
      "  Submit   search   keywords  ",
    ]) {
      expect(isSearchSubmitName(name), name).toBe(true);
      expect(clickVerdict({ role: "button", name, submits: true }).kind, name).toBe("ok");
      expect(clickVerdict({ role: "button", name, submits: false }).kind, name).toBe("ok");
      expect(keyVerdict("Enter", { inForm: true, submitName: name }).kind, name).toBe("ok");
    }
  });

  it("still asks or hands off for non-search, checkout, login, send, delete or generic submit buttons", () => {
    for (const name of [
      "Submit",
      "Submit order",
      "Submit payment",
      "Submit form",
      "Submit query",
      "Submit a query",
      "Submit search feedback",
      "Submit search request",
      "Submit search alert",
      "Submit search report",
      "Submit search application",
      "Submit search order",
      "Send search",
      "Post search",
      "Publish search",
      "Delete search history",
      "Share search",
      "Sign in to search",
      "Confirm search",
      "Submit search ".repeat(10),
    ]) {
      expect(isSearchSubmitName(name), name).toBe(false);
      expect(clickVerdict({ role: "button", name, submits: true }).kind, name).toBe("ask");
    }
    for (const name of [
      "Buy now",
      "Checkout",
      "Place your order",
      "Pay now",
      "Submit search and buy now",
      "Submit search and pay",
    ]) {
      expect(isSearchSubmitName(name), name).toBe(false);
      expect(clickVerdict({ role: "button", name, submits: true }).kind, name).toBe("hand_off");
    }
    // A search-labelled button on a password form still hands off (submits) or asks.
    expect(
      clickVerdict({
        role: "button",
        name: "Submit search keywords",
        submits: true,
        passwordForm: true,
      }).kind,
    ).toBe("hand_off");
    expect(
      clickVerdict({
        role: "button",
        name: "Submit search keywords",
        submits: false,
        passwordForm: true,
      }).kind,
    ).toBe("ask");
    // Clicking an unnamed submit button directly still asks (no proof it is a search button).
    expect(clickVerdict({ role: "button", name: "", submits: true }).kind).toBe("ask");
  });

  it("allows pressing Enter inside a search field in a form with an unnamed icon submit button", () => {
    expect(
      keyVerdict("Enter", { inForm: true, submitName: "", inputType: "search", editable: true })
        .kind,
    ).toBe("ok");
    expect(
      keyVerdict("Enter", { inForm: true, submitName: "", role: "searchbox", editable: true }).kind,
    ).toBe("ok");
    expect(
      keyVerdict("Enter", {
        inForm: true,
        submitName: "",
        role: "textbox",
        name: "Search products",
        editable: true,
      }).kind,
    ).toBe("ok");
    expect(
      keyVerdict("Enter", {
        inForm: false,
        role: "textbox",
        name: "Search",
        editable: true,
      }).kind,
    ).toBe("ok");
    for (const n of ["Search", "Search products", "Search for items", "Site search"])
      expect(isSearchFieldName(n), n).toBe(true);
  });

  it("keeps Enter gated for non-search fields, password forms, and forms with risky submit buttons", () => {
    // Non-search field in a form with an unnamed submit button still asks.
    expect(
      keyVerdict("Enter", {
        inForm: true,
        submitName: "",
        role: "textbox",
        name: "Message",
        editable: true,
      }).kind,
    ).toBe("ask");
    // A combobox inside a form (e.g. address picker) with an unnamed submit button still asks.
    expect(
      keyVerdict("Enter", {
        inForm: true,
        submitName: "",
        role: "combobox",
        name: "Shipping address",
        editable: true,
      }).kind,
    ).toBe("ask");
    // Search field inside a password form still hands off.
    expect(
      keyVerdict("Enter", {
        inForm: true,
        submitName: "",
        inputType: "search",
        passwordForm: true,
        editable: true,
      }).kind,
    ).toBe("hand_off");
    // Search field in a form whose submit button is risky still asks or hands off.
    expect(
      keyVerdict("Enter", {
        inForm: true,
        submitName: "Buy now",
        inputType: "search",
        editable: true,
      }).kind,
    ).toBe("hand_off");
    expect(
      keyVerdict("Enter", {
        inForm: true,
        submitName: "Send",
        inputType: "search",
        editable: true,
      }).kind,
    ).toBe("ask");
    expect(
      keyVerdict("Enter", {
        inForm: true,
        submitName: "Submit",
        inputType: "search",
        editable: true,
      }).kind,
    ).toBe("ask");
    expect(
      keyVerdict("Enter", {
        inForm: true,
        submitName: "Delete",
        inputType: "search",
        editable: true,
      }).kind,
    ).toBe("ask");
    for (const n of ["Search and delete", "Search order to buy", "Message", "Email", "Card number"])
      expect(isSearchFieldName(n), n).toBe(false);
  });
});
