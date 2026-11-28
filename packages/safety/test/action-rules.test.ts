import { describe, expect, it } from "vitest";
import {
  type ActionRule,
  describeActionRule,
  extractTarget,
  isCredentialChange,
  resolveActionRule,
  toolCategory,
} from "../src/action-rules.ts";

const rule = (r: Partial<ActionRule>): ActionRule => ({
  id: Math.random().toString(),
  bot_id: null,
  match_kind: "category",
  match_value: "send",
  target: null,
  rule: "ask",
  ...r,
});
const BOT = "b1";

describe("action rules", () => {
  it("categorizes tools and reads targets from arguments", () => {
    expect(toolCategory("composio.gmail.GMAIL_SEND_EMAIL")).toBe("send");
    expect(toolCategory("stripe.create_refund")).toBe("pay");
    expect(toolCategory("files.read")).toBeNull();
    expect(
      extractTarget({ to: "Ana <ana@acme.com>", cc: ["bo@sub.acme.com"], amount: "$120.50" }),
    ).toEqual({
      recipients: ["ana@acme.com", "bo@sub.acme.com"],
      domains: ["acme.com", "sub.acme.com"],
      amount: 120.5,
      paths: [],
    });
    expect(isCredentialChange("browser.fill", { field: "change password" })).toBe(true);
    expect(isCredentialChange("browser.fill", { field: "search" })).toBe(false);
  });

  it("email to your domain is allowed, external email asks", () => {
    const rules = [
      rule({ rule: "ask" }),
      rule({ rule: "allow_within_limits", target: { domains: ["acme.com"] } }),
    ];
    const send = (to: string) =>
      resolveActionRule(rules, {
        botId: BOT,
        tool: "mail.send",
        category: "send",
        target: extractTarget({ to }),
      })?.rule;
    expect(send("ana@acme.com")).toBe("allow_within_limits");
    expect(send("ana@acme.com, eve@evil.example")).toBe("ask");
    expect(send("eve@evil.example")).toBe("ask");
  });

  it("the most specific rule wins; ask or hand off wins ties", () => {
    const t = extractTarget({});
    expect(
      resolveActionRule(
        [
          rule({ rule: "ask" }),
          rule({ match_kind: "tool", match_value: "mail.send", rule: "allow" }),
        ],
        { botId: BOT, tool: "mail.send", category: "send", target: t },
      )?.rule,
    ).toBe("allow");
    expect(
      resolveActionRule([rule({ rule: "allow" }), rule({ bot_id: BOT, rule: "hand_off" })], {
        botId: BOT,
        tool: "mail.send",
        category: "send",
        target: t,
      })?.rule,
    ).toBe("hand_off");
    expect(
      resolveActionRule([rule({ rule: "allow" }), rule({ rule: "ask" })], {
        botId: BOT,
        tool: "mail.send",
        category: "send",
        target: t,
      })?.rule,
    ).toBe("ask");
    expect(
      resolveActionRule([rule({ bot_id: "other", rule: "allow" })], {
        botId: BOT,
        tool: "mail.send",
        category: "send",
        target: t,
      }),
    ).toBeNull();
  });

  it("reads rules in plain language", () => {
    expect(
      describeActionRule({
        match_kind: "category",
        match_value: "send",
        target: { domains: ["acme.com"] },
        rule: "allow_within_limits",
      }),
    ).toBe("Sends messages to anyone at acme.com without asking");
    expect(
      describeActionRule({
        match_kind: "category",
        match_value: "pay",
        target: null,
        rule: "hand_off",
      }),
    ).toBe("Makes payments only by handing it to you to finish");
  });

  it("ignores expired rules and enforces run/conversation/routine/project scope", () => {
    const now = Date.parse("2026-11-29T05:00:00Z");
    const t = extractTarget({});
    const active = rule({
      bot_id: BOT,
      match_kind: "tool",
      match_value: "shell.exec",
      rule: "allow",
      expires_at: "2026-11-29T08:00:00Z",
      bundle_id: "bundle-1",
      scope_conversation_id: "conv-1",
    });
    const expired = rule({
      bot_id: BOT,
      match_kind: "tool",
      match_value: "shell.exec",
      rule: "allow",
      expires_at: "2026-11-29T04:59:59Z",
      bundle_id: "bundle-old",
      scope_conversation_id: "conv-1",
    });

    // Matches when unexpired and conversation scope matches.
    expect(
      resolveActionRule([active], {
        botId: BOT,
        tool: "shell.exec",
        category: null,
        target: t,
        now,
        scope: { conversationId: "conv-1" },
      })?.id,
    ).toBe(active.id);

    // Does not match in a different conversation or with no scope.
    expect(
      resolveActionRule([active], {
        botId: BOT,
        tool: "shell.exec",
        category: null,
        target: t,
        now,
        scope: { conversationId: "conv-2" },
      }),
    ).toBeNull();
    expect(
      resolveActionRule([active], {
        botId: BOT,
        tool: "shell.exec",
        category: null,
        target: t,
        now,
      }),
    ).toBeNull();

    // Does not match once expired.
    expect(
      resolveActionRule([expired], {
        botId: BOT,
        tool: "shell.exec",
        category: null,
        target: t,
        now,
        scope: { conversationId: "conv-1" },
      }),
    ).toBeNull();
  });
});

describe("path limits (OVERNIGHT-PERMISSIONS-PLAN Phase 3)", () => {
  const allowIn = (paths: string[]) =>
    rule({
      match_kind: "tool",
      match_value: "files.write",
      rule: "allow_within_limits",
      target: { paths },
    });
  const pick = (paths: string[], args: unknown) =>
    resolveActionRule([allowIn(paths)], {
      botId: BOT,
      tool: "files.write",
      category: null,
      target: extractTarget(args),
    });

  it("allows a call inside the folder and below it", () => {
    expect(pick(["/home/casama/Clients"], { path: "/home/casama/Clients/a.txt" })?.rule).toBe(
      "allow_within_limits",
    );
    expect(pick(["/home/casama/Clients/"], { path: "/home/casama/Clients" })).not.toBeNull();
  });

  it("doesn't allow a sibling folder that shares the prefix, or one reached with ..", () => {
    expect(pick(["/home/casama/Clients"], { path: "/home/casama/ClientsOld/a.txt" })).toBeNull();
    expect(
      pick(["/home/casama/Clients"], { path: "/home/casama/Clients/../secrets/k" }),
    ).toBeNull();
    expect(pick(["Clients"], { path: "../Clients/x" })).toBeNull();
  });

  it("compares Drive folder ids exactly, case included", () => {
    expect(pick(["1AbCdEf"], { folder_id: "1AbCdEf" })).not.toBeNull();
    expect(pick(["1AbCdEf"], { folder_id: "1abcdef" })).toBeNull();
  });

  it("a call that names no path isn't covered by a path limit", () => {
    expect(pick(["/home/casama/Clients"], { file_id: "xyz" })).toBeNull();
  });

  it("every path the call names must be inside", () => {
    expect(
      pick(["/home/casama/Clients"], {
        path: "/home/casama/Clients/a",
        destination: "/home/casama/Other/a",
      }),
    ).toBeNull();
  });

  it("says where in the rule's description", () => {
    expect(describeActionRule(allowIn(["/home/casama/Clients"]))).toContain(
      "in /home/casama/Clients",
    );
  });
});
