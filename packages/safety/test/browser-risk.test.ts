import { describe, expect, it } from "vitest";
import {
  clickVerdict,
  fieldVerdict,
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
