/**
 * Action rules (SPEC: Post-v1 roadmap → Action rules; D-115). Which rule applies to a tool call:
 * the most specific one wins, ask or hand off wins ties, and nothing matching means the bot's
 * autonomy decides. Changing passwords or two-step settings is always handed off.
 */
export type ActionCategory = "send" | "pay" | "delete" | "publish" | "share" | "sign_in";
export type ActionRuleKind = "allow" | "allow_within_limits" | "ask" | "hand_off";

export type ActionRule = {
  id: string;
  bot_id: string | null;
  match_kind: "tool" | "group" | "category";
  match_value: string;
  target: {
    domains?: string[];
    recipients?: string[];
    max_amount?: number;
    paths?: string[];
  } | null;
  rule: ActionRuleKind;
  expires_at?: string | Date | null;
  bundle_id?: string | null;
  scope_run_id?: string | null;
  scope_conversation_id?: string | null;
  scope_routine_id?: string | null;
  scope_project_id?: string | null;
};

export interface ActionRuleScope {
  runId?: string | null;
  conversationId?: string | null;
  routineId?: string | null;
  projectId?: string | null;
}

export interface ActionTarget {
  recipients: string[];
  domains: string[];
  amount: number | null;
  paths: string[];
}

const CATEGORY_WORDS: Array<[ActionCategory, RegExp]> = [
  ["sign_in", /(sign_?in|log_?in|password|passkey|two_?factor|2fa|mfa|totp|credential)/],
  ["pay", /(pay|charge|transfer|refund|purchase|checkout|invoice_send|send_money|wire)/],
  ["delete", /(delete|remove|destroy|drop|purge|erase|archive_permanently)/],
  ["publish", /(publish|deploy|release|tweet|post_status|go_live)/],
  ["share", /(share|invite|grant|add_member|permission)/],
  ["send", /(send|email|mail|message|reply|forward|sms|text_message|post_message|chat_post)/],
];

/** A tool's category from its own declaration, or from words in its name. */
export function toolCategory(
  tool: string,
  declared?: ActionCategory | null,
): ActionCategory | null {
  if (declared) return declared;
  const name = tool.toLowerCase().replace(/[.-]/g, "_");
  for (const [cat, re] of CATEGORY_WORDS) if (re.test(name)) return cat;
  return null;
}

/** browser.open → browser; mcp.github.create_issue → mcp.github (same grouping as lazy tools). */
export function toolGroupOf(tool: string) {
  const parts = tool.split(".");
  const kinds = new Set(["mcp", "openapi", "composio", "pipedream", "local_mcp", "app"]);
  if (parts.length > 2 && kinds.has(parts[0] as string)) return `${parts[0]}.${parts[1]}`;
  return parts[0] as string;
}

const EMAIL = /[^\s<>@,;"']+@([a-z0-9-]+(?:\.[a-z0-9-]+)+)/gi;
const RECIPIENT_KEYS =
  /^(to|cc|bcc|recipient|recipients|email|emails|address|addresses|attendees|invitees)$/i;
const AMOUNT_KEYS = /^(amount|value|price|total|sum)$/i;
const PATH_KEYS =
  /^(path|paths|file|file_path|filepath|dir|directory|folder|folder_id|folderid|parent|parent_id|parentid|parents|dest|destination|target_path|cwd)$/i;

/**
 * A path or folder id as limits compare it: forward slashes, no trailing slash, "." and ".."
 * resolved. A ".." that climbs above the start can't be placed, so it gets a value no limit
 * matches. Case is kept: Drive folder ids are case-sensitive.
 */
export function normPath(p: string): string {
  const raw = p.trim().replace(/\\/g, "/");
  const abs = raw.startsWith("/");
  const out: string[] = [];
  for (const seg of raw.split("/")) {
    if (!seg || seg === ".") continue;
    if (seg === "..") {
      if (!out.length) return "\u0000outside";
      out.pop();
      continue;
    }
    out.push(seg);
  }
  const joined = out.join("/");
  return abs ? `/${joined}` : joined || "/";
}

/** Recipients, their domains, an amount and file/folder paths from a call's arguments (looked for by field name). */
export function extractTarget(args: unknown): ActionTarget {
  const recipients = new Set<string>();
  const paths = new Set<string>();
  let amount: number | null = null;
  const walk = (v: unknown, key: string | null, depth: number) => {
    if (depth > 4 || v === null || v === undefined) return;
    if (Array.isArray(v)) {
      for (const x of v) walk(x, key, depth + 1);
      return;
    }
    if (typeof v === "object") {
      for (const [k, x] of Object.entries(v as Record<string, unknown>)) walk(x, k, depth + 1);
      return;
    }
    if (key && RECIPIENT_KEYS.test(key) && typeof v === "string")
      for (const m of v.matchAll(EMAIL)) recipients.add(m[0].toLowerCase());
    if (key && AMOUNT_KEYS.test(key)) {
      const n = typeof v === "number" ? v : Number(String(v).replace(/[^0-9.]/g, ""));
      if (Number.isFinite(n)) amount = Math.max(amount ?? 0, n);
    }
    if (key && PATH_KEYS.test(key) && typeof v === "string" && v.trim()) {
      paths.add(normPath(v));
    }
  };
  walk(args, null, 0);
  const list = [...recipients];
  return {
    recipients: list,
    domains: [...new Set(list.map((r) => r.split("@")[1] as string))],
    amount,
    paths: [...paths],
  };
}

/** Password and two-step changes always go to the person. */
export function isCredentialChange(tool: string, args: unknown) {
  const text = `${tool} ${JSON.stringify(args ?? {})}`.toLowerCase();
  return /(change|reset|update|set|disable|enable|remove)[_ -]?(the[_ -])?(password|two[_ -]?factor|2fa|mfa|totp|passkey)/.test(
    text,
  );
}

/** Tools that run commands or code on a computer: the only ones a network scan can come from. */
const COMMAND_TOOLS = new Set(["shell.exec", "code.run"]);

/**
 * Port scanners, vulnerability scanners, directory and login brute-forcers, and subdomain
 * sweepers. Matched as whole names, so `nuclei_3.1.zip`, `nmap -sT` or `projectdiscovery/naabu` all
 * count. Names that are also ordinary libraries (`httpx`, `hydra-core`, `fierce`) are left out.
 */
const SCANNER_NAMES = [
  "nmap",
  "masscan",
  "zmap",
  "naabu",
  "rustscan",
  "unicornscan",
  "hping3",
  "nuclei",
  "nikto",
  "sqlmap",
  "wpscan",
  "joomscan",
  "ffuf",
  "gobuster",
  "feroxbuster",
  "dirb",
  "dirbuster",
  "dirsearch",
  "wfuzz",
  "thc-hydra",
  "ncrack",
  "patator",
  "amass",
  "subfinder",
  "assetfinder",
  "dnsrecon",
  "dnsenum",
  "katana",
  "zgrab",
  "zgrab2",
  "msfconsole",
  "metasploit",
  "xsstrike",
  "commix",
  "projectdiscovery",
];
const SCANNER_RE = new RegExp(`(?<![a-z0-9])(${SCANNER_NAMES.join("|")})(?![a-z])`);

/**
 * Whether a command scans other hosts' ports or services (D-696). Hosted computers run on providers
 * whose terms forbid it (InstaBox warned us on 2026-12-13 after a bot port-scanned a site), so it is
 * refused on every Casama cloud computer whoever asks, even with a claimed authorisation. Covers
 * scanner tools and their downloads, `nc -z` sweeps, bash `/dev/tcp` loops over ports, and the
 * hand-written Python scanner a bot falls back to (`connect_ex`, or a socket loop over a port range).
 */
export function isNetworkScan(tool: string, args: unknown) {
  if (!COMMAND_TOOLS.has(tool)) return false;
  const text = JSON.stringify(args ?? {})
    .replace(/\\n/g, "\n")
    .toLowerCase();
  if (SCANNER_RE.test(text)) return true;
  if (/(?<![a-z0-9])(nc|ncat|netcat)\s[^|;&\n]*-[a-z]*z/.test(text)) return true;
  if (/\/dev\/(tcp|udp)\/[^\s/]+\/\$/.test(text)) return true;
  if (/connect_ex\s*\(/.test(text)) return true;
  if (
    /\bsocket\b/.test(text) &&
    /\bconnect\b/.test(text) &&
    /range\(\s*\d+\s*,\s*\d{4,}\s*\)/.test(text)
  )
    return true;
  return false;
}

/**
 * Whether a command hides where a computer's traffic comes from (D-697): Tor, or proxies harvested
 * from public lists. Checking such a list means connecting to hundreds of strangers' proxy ports,
 * which InstaBox paused a sandbox for on 2026-12-15 (port 1080 across 132 addresses), and a bot only
 * reaches for it to get around a site that blocks it.
 */
export function isAnonymizingProxy(tool: string, args: unknown) {
  if (!COMMAND_TOOLS.has(tool)) return false;
  const text = JSON.stringify(args ?? {})
    .replace(/\\n/g, "\n")
    .toLowerCase();
  if (
    /torproject\.org|tor-expert-bundle|(?<![a-z0-9])torrc(?![a-z])|exitnodes|torsocks|proxychains/.test(
      text,
    )
  )
    return true;
  if (
    /(apt(-get)?|yum|dnf|apk|brew|pip3?|npm)\s+(install|add)\s[^;&|\n]*(?<![a-z0-9-])tor(?![a-z0-9-])/.test(
      text,
    )
  )
    return true;
  return /proxyscrape|free-proxy-list|spys\.one|proxifly|speedx\/proxy|monosans\/proxy|clarketm\/proxy|hookzof|jetkai\/proxy|proxy-list\.download|geonode\.com\/free-proxy|openproxy\.space|proxylist\.geonode/.test(
    text,
  );
}

/** What a bot is told when `isAnonymizingProxy` refuses a command. */
export const ANONYMIZING_PROXY_REFUSAL =
  "Tor and proxies from public proxy lists aren't allowed on Casama's cloud computers: testing such lists connects to hundreds of strangers' machines, which the computer provider's terms forbid, and hiding where traffic comes from to get past a site's blocks isn't something you do. Don't retry or work around it. If a site blocks your computer, tell the person; they can use the browser on their own device.";

/** What a bot is told when `isNetworkScan` refuses a command. */
export const NETWORK_SCAN_REFUSAL =
  "Scanning ports, probing hosts for vulnerabilities, brute-forcing logins or paths, and sweeping subdomains aren't allowed from Casama's cloud computers, even when the person owns the target or says they're authorised: the computer provider's terms forbid it. Don't retry, don't install scanning tools and don't write your own scanner. Tell the person this can't be done here; reading a site's public pages and headers is fine, and they can run security tests from their own machine.";

const domainOk = (d: string, allowed: string[]) =>
  allowed.some((a) => d === a.toLowerCase() || d.endsWith(`.${a.toLowerCase()}`));

const pathOk = (p: string, allowed: string[]) => {
  const target = normPath(p);
  return allowed.some((raw) => {
    const base = normPath(raw);
    if (base === "/") return target.startsWith("/");
    return target === base || target.startsWith(`${base}/`);
  });
};

/** Whether a call's target satisfies a rule's limits (no limits = always). */
export function targetMatches(rule: ActionRule, t: ActionTarget) {
  const lim = rule.target;
  if (!lim) return true;
  if (
    lim.domains?.length &&
    (!t.domains.length || !t.domains.every((d) => domainOk(d, lim.domains as string[])))
  )
    return false;
  if (lim.recipients?.length) {
    const ok = new Set(lim.recipients.map((r) => r.toLowerCase()));
    if (!t.recipients.length || !t.recipients.every((r) => ok.has(r))) return false;
  }
  if (
    lim.max_amount !== undefined &&
    lim.max_amount !== null &&
    (t.amount === null || t.amount > lim.max_amount)
  )
    return false;
  if (
    lim.paths?.length &&
    (!t.paths.length || !t.paths.every((p) => pathOk(p, lim.paths as string[])))
  )
    return false;
  return true;
}

/** Whether a rule is still active (not expired) and matches the current run's scope. */
export function ruleMatchesContext(r: ActionRule, nowMs: number, scope?: ActionRuleScope): boolean {
  if (r.expires_at != null) {
    const exp = r.expires_at instanceof Date ? r.expires_at.getTime() : Date.parse(r.expires_at);
    if (!Number.isFinite(exp) || exp <= nowMs) return false;
  }
  if (r.scope_run_id && scope?.runId !== r.scope_run_id) return false;
  if (r.scope_conversation_id && scope?.conversationId !== r.scope_conversation_id) return false;
  if (r.scope_routine_id && scope?.routineId !== r.scope_routine_id) return false;
  if (r.scope_project_id && scope?.projectId !== r.scope_project_id) return false;
  return true;
}

/**
 * The rule for a call, or null when none applies. A rule with limits only applies when the call is
 * within them. Specificity: the bot's own rule over a workspace rule, then tool over group over
 * category, then a rule with limits over one without.
 */
export function resolveActionRule(
  rules: ActionRule[],
  call: {
    botId: string;
    tool: string;
    category: ActionCategory | null;
    target: ActionTarget;
    now?: Date | number;
    scope?: ActionRuleScope;
  },
): ActionRule | null {
  const group = toolGroupOf(call.tool);
  const nowMs =
    call.now instanceof Date
      ? call.now.getTime()
      : typeof call.now === "number"
        ? call.now
        : Date.now();
  let best: { r: ActionRule; score: number } | null = null;
  for (const r of rules) {
    if (r.bot_id && r.bot_id !== call.botId) continue;
    if (!ruleMatchesContext(r, nowMs, call.scope)) continue;
    const matches =
      (r.match_kind === "tool" && r.match_value === call.tool) ||
      (r.match_kind === "group" && r.match_value === group) ||
      (r.match_kind === "category" && r.match_value === call.category);
    if (!matches || !targetMatches(r, call.target)) continue;
    const score =
      (r.bot_id ? 100 : 0) +
      (r.match_kind === "tool" ? 30 : r.match_kind === "group" ? 20 : 10) +
      (r.target ? 5 : 0);
    const cautious = r.rule === "ask" || r.rule === "hand_off";
    if (
      !best ||
      score > best.score ||
      (score === best.score && cautious && !(best.r.rule === "ask" || best.r.rule === "hand_off"))
    )
      best = { r, score };
  }
  return best?.r ?? null;
}

const CATEGORY_TEXT: Record<ActionCategory, string> = {
  send: "Sends messages",
  pay: "Makes payments",
  delete: "Deletes things",
  publish: "Publishes",
  share: "Shares or invites",
  sign_in: "Signs in",
};

/** A plain-language preview: "Sends messages to anyone at acme.com without asking". */
export function describeActionRule(
  r: Pick<ActionRule, "match_kind" | "match_value" | "target" | "rule">,
) {
  const what =
    r.match_kind === "category"
      ? (CATEGORY_TEXT[r.match_value as ActionCategory] ?? r.match_value)
      : r.match_kind === "group"
        ? `Uses ${r.match_value}`
        : `Runs ${r.match_value}`;
  const limits: string[] = [];
  if (r.target?.domains?.length) limits.push(`to anyone at ${r.target.domains.join(" or ")}`);
  if (r.target?.recipients?.length) limits.push(`to ${r.target.recipients.join(", ")}`);
  if (r.target?.max_amount !== undefined && r.target?.max_amount !== null)
    limits.push(`up to ${r.target.max_amount}`);
  if (r.target?.paths?.length) limits.push(`in ${r.target.paths.join(", ")}`);
  const how =
    r.rule === "allow" || r.rule === "allow_within_limits"
      ? "without asking"
      : r.rule === "ask"
        ? "only after you approve"
        : "only by handing it to you to finish";
  return [what, ...limits, how].join(" ");
}
