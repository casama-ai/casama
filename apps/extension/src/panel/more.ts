/**
 * The More tab: things to do with this page (Phase 2: translate, read aloud, watch, read later,
 * send these tabs), search (D4), routines with Run now and Pause (D6), usage (D7), settings.
 */

import { billingUrl } from "../lib/billing.ts";
import { canOpenShortcuts, FEATURES, openSettings, openShortcuts } from "../lib/browser.ts";
import {
  type CaptionsState,
  captionsState,
  isMeetCall,
  NOTICE,
  startCaptions,
  stopCaptions,
  transcript,
} from "../lib/captions.ts";
import { h } from "../lib/dom.ts";
import { i18n, uiLocale } from "../lib/i18n.ts";
import { LiveView, popOutLiveView } from "../lib/live-view.ts";
import { emptyState } from "../lib/look.ts";
import { openOtherDevicesDialog } from "../lib/other-devices.ts";
import { activeTab } from "../lib/page.ts";
import { flag, remoteConfig } from "../lib/remote-config.ts";
import { getSettings } from "../lib/settings.ts";
import { ensureTabs, SET_MAX, tabBlock, tabChoices } from "../lib/tabs.ts";
import { appUrl, type Here } from "../lib/workspace.ts";
import { readPageAloud, translateHere } from "./page-tools.ts";
import { ago, errorBox, message, T, toast } from "./shared.ts";
import { YourBrowser } from "./your-browser.ts";

export class MoreView {
  readonly el = h("section", { className: "view", "data-testid": "more" });
  private here: Here;
  /** Hooks into the Chat tab, set by the panel. */
  hooks: {
    pageAction: (action: "watch" | "read-later") => Promise<void>;
    addTab: (label: string, text: string) => void;
    ask: (text: string, readText: boolean) => Promise<void>;
  } | null = null;
  private yours: YourBrowser;
  private watching: LiveView | null = null;
  constructor(here: Here) {
    this.here = here;
    this.yours = new YourBrowser(here);
  }

  destroy() {
    this.watching?.stop();
    this.watching = null;
    this.yours.destroy();
  }

  /** Scrolls to the pairing step once the tab has loaded (the sign-in card's "Set up"). */
  async showPairing() {
    await this.load();
    this.yours.el.scrollIntoView?.({ block: "start" });
  }

  private pageTools() {
    const b = (label: string, testid: string, run: () => Promise<void>) =>
      h(
        "button",
        {
          "data-testid": testid,
          onClick: async (e: Event) => {
            const el = e.currentTarget as HTMLButtonElement;
            el.disabled = true;
            try {
              await run();
            } catch (err) {
              toast(message(err));
            } finally {
              el.disabled = false;
            }
          },
        },
        label,
      );
    const tab = async () => {
      const t = await activeTab();
      if (!t) throw new Error(i18n("chatNoTabOpen"));
      return t;
    };
    return h(
      "div",
      { className: "row wrap", style: "margin-top:0", "data-testid": "page-tools" },
      b(i18n("moreTranslatePage"), "translate-page", async () => {
        const t = await tab();
        const r = await translateHere(t);
        if (r === "same") toast(i18n("morePageIsAlreadyIn"));
        else if (r) toast(i18n("moreTranslatedOnThisComputer"));
        // This computer can't: the bot translates it in the chat.
        else await this.hooks?.ask(i18n("moreTranslateThisPageInto"), true);
      }),
      b(i18n("moreReadPageAloud"), "read-page", async () => {
        const on = await readPageAloud(await tab());
        toast(on ? i18n("moreReadingAloudTapAgain") : i18n("chatStopped"));
      }),
      b(i18n("moreWatchPartThisPage"), "watch-page", async () => this.hooks?.pageAction("watch")),
      b(i18n("moreReadItForMe"), "read-later", async () => this.hooks?.pageAction("read-later")),
      b(i18n("moreSendTheseTabs"), "send-tabs", async () => {
        if (!(await ensureTabs())) throw new Error(i18n("moreCasamaNeedsSeeYour"));
        const active = await tab();
        const choices = await tabChoices();
        // The tab group the page in view is in, else every tab in this window.
        const group =
          active.groupId !== undefined && active.groupId >= 0
            ? choices.find((c) => c.kind === "group" && c.tabs.some((x) => x.id === active.id))
                ?.tabs
            : undefined;
        const tabs = (
          group ?? choices.filter((c) => c.kind === "tab").flatMap((c) => c.tabs)
        ).slice(0, SET_MAX);
        let added = 0;
        for (const t of tabs) {
          const block = await tabBlock(t, 6000);
          if (!block.skipped) {
            this.hooks?.addTab(block.label, block.text);
            added++;
          }
        }
        toast(
          added
            ? added === 1
              ? i18n("moreOneTabAdded")
              : i18n("moreTabsAdded", added)
            : i18n("moreNoneTheseTabsCan"),
        );
      }),
    );
  }

  async load() {
    const q = h("input", {
      type: "search",
      placeholder: i18n("moreSearchCasama"),
      "aria-label": i18n("moreSearchCasama"),
      "data-testid": "search-input",
    }) as HTMLInputElement;
    const results = h("div", { "data-testid": "search-results" });
    const form = h("form", {}, q);
    form.addEventListener("submit", (e) => {
      e.preventDefault();
      void this.search(q.value, results);
    });
    const routines = h(
      "div",
      { "data-testid": "routines" },
      h("p", { className: "empty" }, i18n("inboxLoading")),
    );
    const usage = h("div", { "data-testid": "usage" });
    const computers = h("div", { "data-testid": "computers" });
    const captions = h("div", { "data-testid": "captions" });
    this.el.replaceChildren(
      h("div", { className: "section-title" }, i18n("moreThisPage")),
      this.pageTools(),
      captions,
      form,
      results,
      h("div", { className: "section-title" }, i18n("moreRoutines")),
      routines,
      h("div", { className: "section-title" }, i18n("moreLiveView")),
      computers,
      h("div", { className: "section-title" }, i18n("moreUsageThisMonth")),
      usage,
      ...(FEATURES.act
        ? [h("div", { className: "section-title" }, i18n("moreYourBrowser")), this.yours.el]
        : []),
      h("div", { className: "section-title" }, i18n("moreThisBrowser")),
      h(
        "div",
        { className: "row wrap", style: "margin-top:0" },
        h(
          "button",
          { "data-testid": "open-settings", onClick: () => void openSettings() },
          i18n("setSettings"),
        ),
        canOpenShortcuts() &&
          h(
            "button",
            { "data-testid": "open-shortcuts", onClick: () => void openShortcuts() },
            i18n("setKeyboardShortcuts"),
          ),
        h(
          "button",
          {
            "data-testid": "more-other-devices",
            onClick: () => openOtherDevicesDialog(this.here.account, "more_tab"),
          },
          i18n("setGetCasamaOnOther"),
        ),
      ),
    );
    await Promise.all([
      this.routines(routines),
      this.computers(computers),
      FEATURES.device ? this.captions(captions) : undefined,
      this.usage(usage),
      FEATURES.act ? this.yours.load() : undefined,
    ]);
  }

  private async search(text: string, el: HTMLElement) {
    if (!text.trim()) return;
    const { api, org, account } = this.here;
    el.replaceChildren(h("p", { className: "empty" }, i18n("moreSearching")));
    try {
      const r = await api.unwrap(
        api.GET("/v1/search", {
          params: { query: { org_id: org.id, q: text.trim() } },
          signal: T(),
        }),
      );
      el.replaceChildren(
        ...(r.items.length
          ? r.items.slice(0, 20).map((it) =>
              h(
                "div",
                { className: "item", "data-testid": "search-result" },
                h(
                  "h3",
                  {},
                  h(
                    "a",
                    {
                      href: appUrl(
                        account,
                        it.bot_id
                          ? `/bots/${it.bot_id}/chat${it.conversation_id ? `?c=${it.conversation_id}` : ""}`
                          : "/search",
                      ),
                      target: "_blank",
                      rel: "noopener",
                    },
                    it.title || it.kind,
                  ),
                ),
                h("div", { className: "meta" }, `${it.kind} · ${ago(it.created_at)}`),
                it.snippet ? h("p", {}, it.snippet.slice(0, 240)) : "",
              ),
            )
          : [emptyState({ mascot: "thinker", compact: true, message: i18n("moreNothingFound") })]),
      );
    } catch (e) {
      el.replaceChildren(errorBox(e));
    }
  }

  private async routines(el: HTMLElement) {
    const { api, org } = this.here;
    try {
      const bots = (
        await api.unwrap(
          api.GET("/v1/bots", { params: { query: { org_id: org.id } }, signal: T() }),
        )
      ).items;
      const lists = await Promise.all(
        bots.map((b) =>
          api
            .unwrap(
              api.GET("/v1/bots/{id}/routines", { params: { path: { id: b.id } }, signal: T() }),
            )
            .then((r) => r.items.map((x) => ({ ...x, botName: b.name })))
            .catch(() => []),
        ),
      );
      const all = lists.flat();
      el.replaceChildren(
        ...(all.length
          ? all.map((r) => {
              const card = h(
                "div",
                { className: "item", "data-testid": "routine" },
                h("h3", {}, r.name),
                h(
                  "div",
                  { className: "meta" },
                  `${r.botName} · ${r.enabled ? (r.next_run_at ? i18n("moreRoutineNext", new Date(r.next_run_at).toLocaleString(uiLocale(), { weekday: "short", hour: "numeric", minute: "2-digit" })) : i18n("moreRoutineOn")) : i18n("moreRoutinePaused")}`,
                ),
              );
              const runBtn = h(
                "button",
                {
                  onClick: async () => {
                    if (runBtn.disabled) return;
                    runBtn.disabled = true;
                    try {
                      await api.unwrap(
                        api.POST("/v1/routines/{id}/run", {
                          params: { path: { id: r.id } },
                          signal: T(),
                        }),
                      );
                      toast(i18n("moreIsRunning", r.name));
                    } catch (e) {
                      toast(message(e));
                    } finally {
                      runBtn.disabled = false;
                    }
                  },
                },
                i18n("moreRunNow"),
              ) as HTMLButtonElement;
              const toggleBtn = h(
                "button",
                {
                  onClick: async () => {
                    if (toggleBtn.disabled) return;
                    toggleBtn.disabled = true;
                    try {
                      await api.unwrap(
                        api.PATCH("/v1/routines/{id}", {
                          params: { path: { id: r.id } },
                          body: { enabled: !r.enabled },
                          signal: T(),
                        }),
                      );
                      await this.routines(el);
                    } catch (e) {
                      toggleBtn.disabled = false;
                      toast(message(e));
                    }
                  },
                },
                r.enabled ? i18n("morePause") : i18n("moreResume"),
              ) as HTMLButtonElement;
              card.append(h("div", { className: "row" }, runBtn, toggleBtn));
              return card;
            })
          : [emptyState({ mascot: "sleepy", compact: true, message: i18n("moreNoRoutinesYet") })]),
      );
    } catch (e) {
      el.replaceChildren(errorBox(e, () => void this.routines(el)));
    }
  }

  /** E7: meeting notes from Meet's captions, when the person turned it on and is on a call. */
  async captions(el: HTMLElement) {
    el.replaceChildren();
    if (!(await getSettings()).meetingCaptions) return;
    // The server's switch is checked here too, so turning it off takes effect at once.
    const config = await remoteConfig(this.here.account.server).catch(() => null);
    if (!config || !flag(config, "chrome_meeting_captions", false)) return;
    const tab = await activeTab();
    if (!tab?.id || !isMeetCall(tab.url)) return;
    const tabId = tab.id;
    const run = async <T>(func: (...a: never[]) => T, args: unknown[] = []): Promise<T> => {
      const [r] = await chrome.scripting.executeScript({
        target: { tabId },
        func: func as () => T,
        args: args as [],
      });
      return r?.result as T;
    };
    const state = await run<CaptionsState>(captionsState).catch(() => null);
    if (!state) {
      el.replaceChildren(
        emptyState({
          mascot: "shy",
          compact: true,
          message: i18n("moreCasamaCantReachGoogle"),
        }),
      );
      return;
    }
    const status = h("p", { className: "meta", "data-testid": "captions-status" });
    if (!state.running) {
      const told = h("input", {
        type: "checkbox",
        "data-testid": "captions-told",
      }) as HTMLInputElement;
      const start = h(
        "button",
        {
          className: "primary",
          disabled: true,
          "data-testid": "captions-start",
          onClick: async () => {
            // The Meet tab may have closed or moved on: say so rather than doing nothing.
            try {
              const s = await run<CaptionsState>(startCaptions, [i18n("moreCasamaIsTakingNotes")]);
              if (!s?.found) toast(i18n("moreTurnOnCaptionsIn"));
            } catch (e) {
              toast(message(e));
            }
            await this.captions(el);
          },
        },
        i18n("moreTakeNotesFromCaptions"),
      ) as HTMLButtonElement;
      told.addEventListener("change", () => {
        start.disabled = !told.checked;
      });
      el.replaceChildren(
        h(
          "div",
          { className: "item", "data-testid": "captions-consent" },
          h("h3", {}, i18n("moreMeetingNotes")),
          h("p", {}, i18n("moreThisCollectsWhatMeets")),
          h(
            "div",
            { className: "row" },
            h(
              "button",
              {
                onClick: async () => {
                  await navigator.clipboard.writeText(NOTICE).catch(() => {});
                  toast(i18n("moreCopiedPasteItIn"));
                },
              },
              i18n("moreCopyNoteForChat"),
            ),
          ),
          h("label", { className: "choice" }, told, h("span", {}, i18n("moreIveToldOthersOn"))),
          h("div", { className: "row" }, start),
        ),
      );
      return;
    }
    status.textContent = `${state.lines === 1 ? i18n("moreOneCaptionLine") : i18n("moreCaptionLines", state.lines)}${state.found ? "" : ` ${i18n("moreCaptionsOffInMeet")}`}`;
    el.replaceChildren(
      h(
        "div",
        { className: "item" },
        h("h3", {}, i18n("moreTakingNotesFromCaptions")),
        status,
        h(
          "div",
          { className: "row" },
          h(
            "button",
            {
              className: "primary",
              "data-testid": "captions-stop",
              onClick: async () => {
                let r: { lines: { speaker: string; text: string; at: number }[]; title: string };
                try {
                  r = await run(stopCaptions);
                } catch (e) {
                  toast(message(e));
                  return this.captions(el);
                }
                await this.captions(el);
                if (!r?.lines?.length) return toast(i18n("moreNoCaptionsWereCollected"));
                this.hooks?.addTab(
                  i18n("moreTranscriptOf", r.title || i18n("moreMeetCall")),
                  transcript(r.lines, r.title),
                );
                await this.hooks?.ask(
                  "Write meeting notes from this transcript: a short summary, decisions, action items with owners, and open questions.",
                  false,
                );
              },
            },
            i18n("moreStopWriteNotes"),
          ),
          h(
            "button",
            {
              "data-testid": "captions-discard",
              onClick: async () => {
                try {
                  await run(stopCaptions);
                  toast(i18n("moreStoppedNothingWasSent"));
                } catch (e) {
                  toast(message(e));
                }
                await this.captions(el);
              },
            },
            i18n("moreStopWithoutSending"),
          ),
        ),
      ),
    );
  }

  /** D10: bots' cloud computers that are on, each with a live view here or in its own window. */
  private async computers(el: HTMLElement) {
    const { api, org, account } = this.here;
    this.watching?.stop();
    this.watching = null;
    try {
      const list = (
        await api.unwrap(
          api.GET("/v1/computers", { params: { query: { org_id: org.id } }, signal: T() }),
        )
      ).items.filter((c) => c.kind !== "local" && (c.state === "running" || c.state === "idle"));
      if (!list.length) {
        el.replaceChildren(
          emptyState({ mascot: "sleepy", compact: true, message: i18n("moreNoComputerIsOn") }),
        );
        return;
      }
      const viewer = h("div", { "data-testid": "live-view" });
      el.replaceChildren(
        ...list.map((c) =>
          h(
            "div",
            { className: "item", "data-testid": "computer" },
            h("h3", {}, c.name),
            h("div", { className: "meta" }, `${c.profile} · ${c.state}`),
            h(
              "div",
              { className: "row" },
              h(
                "button",
                {
                  "data-testid": "watch-computer",
                  onClick: () => void this.watch(c.id, c.name, viewer),
                },
                i18n("inboxWatch"),
              ),
              h(
                "button",
                {
                  onClick: () => void popOutLiveView(c.id, c.name).catch((e) => toast(message(e))),
                },
                i18n("morePopOut"),
              ),
              h(
                "a",
                {
                  href: appUrl(account, `/computer/live?c=${c.id}`),
                  target: "_blank",
                  rel: "noopener",
                },
                i18n("moreTakeOverInCasama"),
              ),
            ),
          ),
        ),
        viewer,
      );
    } catch (e) {
      el.replaceChildren(errorBox(e, () => void this.computers(el)));
    }
  }

  private async watch(id: string, name: string, viewer: HTMLElement) {
    this.watching?.stop();
    const status = h(
      "span",
      { className: "meta", "data-testid": "live-status" },
      i18n("setConnecting"),
    );
    const img = h("img", {
      alt: `${name}'s screen`,
      style: "width:100%;border-radius:6px;display:block",
      "data-testid": "live-img",
    }) as HTMLImageElement;
    viewer.replaceChildren(
      h(
        "div",
        { className: "item" },
        h(
          "div",
          { className: "row", style: "margin-top:0" },
          h("strong", {}, name),
          status,
          h(
            "button",
            {
              onClick: () => {
                this.watching?.stop();
                this.watching = null;
                viewer.replaceChildren();
              },
            },
            i18n("moreStopWatching"),
          ),
        ),
        img,
      ),
    );
    const view = new LiveView({
      account: this.here.account,
      api: this.here.api,
      computerId: id,
      img,
      status: (t) => {
        status.textContent = t;
      },
    });
    this.watching = view;
    await view.start().catch((e) => {
      status.textContent = message(e);
    });
  }

  private async usage(el: HTMLElement) {
    const { api, org, account } = this.here;
    try {
      const [u, b, resets, creds] = await Promise.all([
        api.unwrap(
          api.GET("/v1/usage", {
            params: { query: { org_id: org.id, period: "month" } },
            signal: T(),
          }),
        ),
        api
          .unwrap(
            api.GET("/v1/orgs/{id}/billing", { params: { path: { id: org.id } }, signal: T() }),
          )
          .catch(() => null),
        api
          .unwrap(
            api.GET("/v1/orgs/{id}/billing/resets", {
              params: { path: { id: org.id } },
              signal: T(),
            }),
          )
          .catch(() => []),
        api
          .unwrap(
            api.GET("/v1/credentials", {
              params: { query: { org_id: org.id } },
              signal: T(),
            }),
          )
          .then((r) => r.items)
          .catch(() => []),
      ]);

      const meter = (label: string, detail: string, pct: number, warn = false) =>
        h(
          "div",
          { className: "usage-meter", "data-testid": "usage-meter" },
          h(
            "div",
            { className: "rc-head" },
            h("strong", {}, label),
            h("span", { className: "meta" }, detail),
          ),
          h(
            "div",
            { className: "meter-track" },
            h("div", {
              className: `meter-fill${warn ? " warn" : ""}`,
              style: `width:${Math.max(0, Math.min(100, Math.round(pct)))}%`,
            }),
          ),
        );

      const blocks: Node[] = [];
      if (b?.enabled) {
        const planCredits = Number(b.limits?.credits_usd ?? 0);
        const creditsPct =
          planCredits > 0
            ? Math.min(100, (b.credits_usd / planCredits) * 100)
            : b.credits_usd > 0
              ? 100
              : 0;
        blocks.push(
          meter(
            b.plan_name,
            b.unlimited
              ? i18n("moreUnlimited")
              : i18n("moreCreditsLeft", `$${b.credits_usd.toFixed(2)}`),
            b.unlimited ? 100 : creditsPct,
            !b.unlimited && b.credits_usd < 1,
          ),
        );
        if (b.daily && b.daily.cap_usd > 0) {
          const dailyPct = (b.daily.used_usd / b.daily.cap_usd) * 100;
          const resetIn = b.daily.resets_at ? formatResetCountdown(b.daily.resets_at) : "";
          blocks.push(
            meter(
              i18n("moreDailyLimit"),
              `$${b.daily.used_usd.toFixed(2)} / $${b.daily.cap_usd.toFixed(2)}${resetIn ? ` · ${i18n("moreResets", resetIn)}` : ""}`,
              dailyPct,
              dailyPct >= 85,
            ),
          );
        }
        const compHoursLimit = Number(b.limits?.computer_hours ?? 0);
        const compUsed = Number((u as { computer_hours?: number }).computer_hours ?? 0);
        if (compHoursLimit > 0) {
          const left = Math.max(0, compHoursLimit - compUsed);
          blocks.push(
            meter(
              "Computer hours",
              i18n("moreHoursLeft", left.toFixed(1), compHoursLimit),
              (left / compHoursLimit) * 100,
              left < 1,
            ),
          );
        }
        const availResets = Array.isArray(resets)
          ? resets.filter(
              (r) =>
                (r as { status?: string }).status === "available" ||
                !(r as { redeemed_at?: string | null }).redeemed_at,
            )
          : [];
        if (availResets.length) {
          const resetBtn = h(
            "button",
            {
              type: "button",
              className: "primary",
              "data-testid": "use-limit-reset",
              onClick: async () => {
                resetBtn.disabled = true;
                try {
                  await api.unwrap(
                    api.POST("/v1/orgs/{id}/billing/resets/redeem", {
                      params: { path: { id: org.id } },
                      signal: T(),
                    }),
                  );
                  toast("Daily limit reset applied.");
                  await this.usage(el);
                } catch (e) {
                  toast(message(e));
                  resetBtn.disabled = false;
                }
              },
            },
            i18n("moreUseResetSaved", availResets.length),
          ) as HTMLButtonElement;
          blocks.push(h("div", { className: "row" }, resetBtn));
        }
      }
      blocks.push(
        h(
          "div",
          { className: "meta" },
          `${(u.runs ?? 0) === 1 ? i18n("moreOneRunThisMonth") : i18n("moreRunsThisMonth", u.runs ?? 0)}${creds.length ? ` · ${creds.length === 1 ? i18n("moreOneOwnKey") : i18n("moreOwnKeys", creds.length)}` : ""}`,
        ),
        h(
          "div",
          { className: "row" },
          h(
            "a",
            { href: billingUrl(account), target: "_blank", rel: "noopener" },
            i18n("moreSeePlans"),
          ),
          h(
            "a",
            { href: appUrl(account, "/settings/models"), target: "_blank", rel: "noopener" },
            i18n("moreOwnKeys"),
          ),
        ),
      );
      el.replaceChildren(h("div", { className: "item usage-card" }, ...blocks));
    } catch (e) {
      el.replaceChildren(errorBox(e));
    }
  }
}

export function formatResetCountdown(iso: string): string {
  const diff = new Date(iso).getTime() - Date.now();
  if (Number.isNaN(diff) || diff <= 0) return "soon";
  const mins = Math.ceil(diff / 60_000);
  if (mins < 60) return `in ${mins}m`;
  const h_ = Math.floor(mins / 60);
  const m = mins % 60;
  return m ? `in ${h_}h ${m}m` : `in ${h_}h`;
}
