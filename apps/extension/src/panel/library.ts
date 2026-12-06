/**
 * The Library tab (B1–B5, D5): save the page (Markdown, PDF or a screenshot), a selection, an image
 * or a link into the Library, optionally into a project; remember a fact; add the page to a bot's
 * knowledge; make a task. Below, the newest things in the Library.
 */
import type { Schemas } from "@casama/client";
import { trackFeature } from "../lib/analytics.ts";
import { type Capture, capture, queued, toBase64 } from "../lib/capture.ts";
import { h } from "../lib/dom.ts";
import { i18n, uiLocale } from "../lib/i18n.ts";
import { emptyState } from "../lib/look.ts";
import {
  activeTab,
  blockedReason,
  readTab,
  screenshot,
  tabHtml,
  tabMarkdown,
} from "../lib/page.ts";
import { accessToken } from "../lib/session.ts";
import { appUrl, type Here } from "../lib/workspace.ts";
import { ago, errorBox, message, T, toast } from "./shared.ts";

const fileName = (title: string, ext: string) =>
  `${
    (title || "Page")
      .replace(/[\\/:*?"<>|]+/g, " ")
      .trim()
      .slice(0, 120) || "Page"
  }.${ext}`;

export class Captures {
  private here: Here;
  projectId: string | undefined;
  constructor(here: Here) {
    this.here = here;
  }

  /** True (and says why) when the tab's page can't be sent (G2). */
  private async refused(url: string | undefined): Promise<boolean> {
    const why = await blockedReason(url);
    if (why) toast(why);
    return why !== null;
  }

  private async run(c: Capture, done: string): Promise<boolean> {
    try {
      const r = await capture(this.here.account, c);
      trackFeature(this.here.account, "extension_capture");
      toast(r.state === "sent" ? done : i18n("libraryYoureOfflineItsKept"));
      return true;
    } catch (e) {
      toast(message(e));
      return false;
    }
  }

  private library(name: string, bytes: Uint8Array, type: string, convert?: "pdf"): Capture {
    return {
      kind: "library",
      orgId: this.here.org.id,
      name,
      data: toBase64(bytes),
      type,
      convert,
      projectId: this.projectId,
    };
  }

  async savePage(as: "markdown" | "pdf" | "screenshot") {
    const tab = await activeTab();
    if (!tab) return false;
    try {
      if (as === "screenshot") {
        const png = await screenshot(tab);
        return this.run(
          this.library(
            fileName(tab.title ?? "", "png"),
            new Uint8Array(await png.arrayBuffer()),
            "image/png",
          ),
          i18n("libraryScreenshotSavedLibrary"),
        );
      }
      if (as === "pdf") {
        const html = await tabHtml(tab);
        return this.run(
          this.library(
            fileName(tab.title ?? "", "html"),
            new TextEncoder().encode(html),
            "text/html",
            "pdf",
          ),
          i18n("librarySavedLibraryAsPdf"),
        );
      }
      const md = await tabMarkdown(tab);
      const body = `# ${md.title}\n\nFrom ${md.url}, saved ${new Date().toISOString().slice(0, 10)}\n\n${md.markdown}\n`;
      return this.run(
        this.library(fileName(md.title, "md"), new TextEncoder().encode(body), "text/markdown"),
        i18n("librarySavedLibrary"),
      );
    } catch (e) {
      toast(message(e));
      return false;
    }
  }

  async saveNote(text: string, source?: { url?: string; title?: string }) {
    const body = `${text.trim()}\n${source?.url ? `\nFrom [${source.title || source.url}](${source.url})\n` : ""}`;
    const title = text.trim().split("\n")[0]!.slice(0, 60) || "Note";
    return this.run(
      this.library(fileName(title, "md"), new TextEncoder().encode(body), "text/markdown"),
      i18n("libraryNoteSavedLibrary"),
    );
  }

  async saveLink(url: string, title?: string) {
    return this.saveNote(`[${title || url}](${url})`, undefined);
  }

  async saveImage(url: string) {
    try {
      const res = await fetch(url, { signal: T() });
      if (!res.ok) throw new Error(i18n("chatImageCouldntBeLoaded", res.status));
      const blob = await res.blob();
      const raw = new URL(url).pathname.split("/").pop() || "image";
      let decoded = raw;
      try {
        decoded = decodeURIComponent(raw);
      } catch {
        // Keep raw segment when percent-encoding is malformed.
      }
      const name = decoded || "image";
      return this.run(
        this.library(name, new Uint8Array(await blob.arrayBuffer()), blob.type || "image/png"),
        i18n("libraryImageSavedLibrary"),
      );
    } catch (e) {
      toast(message(e));
      return false;
    }
  }

  remember(text: string) {
    return this.run({ kind: "fact", text: text.trim() }, i18n("chatSavedAboutYou"));
  }

  async knowledge(botId: string | undefined, site: boolean) {
    const tab = await activeTab();
    if (!tab?.url || (await this.refused(tab.url))) return false;
    const url = site ? new URL(tab.url).origin : tab.url;
    return this.run(
      {
        kind: "knowledge",
        orgId: this.here.org.id,
        botId,
        url,
        name: site ? new URL(tab.url).hostname : tab.title || tab.url,
        site,
      },
      site ? i18n("librarySiteIsBeingAdded") : i18n("libraryPageIsBeingAdded"),
    );
  }

  async task(botId: string | undefined, withShot: boolean) {
    const tab = await activeTab();
    if (!tab || (await this.refused(tab.url))) return false;
    const ctx = await readTab(tab).catch(() => ({ url: tab.url, title: tab.title, selection: "" }));
    if ("blocked" in ctx && ctx.blocked) {
      toast(ctx.blocked);
      return false;
    }
    let details = `${ctx.url ? `Page: [${ctx.title || ctx.url}](${ctx.url})\n` : ""}`;
    if (ctx.selection?.trim())
      details += `\n> ${ctx.selection.trim().slice(0, 4000).split("\n").join("\n> ")}\n`;
    if (withShot) {
      try {
        const png = await screenshot(tab);
        const r = await capture(
          this.here.account,
          this.library(
            fileName(tab.title ?? "", "png"),
            new Uint8Array(await png.arrayBuffer()),
            "image/png",
          ),
        );
        if (r.state === "sent")
          details += `\nScreenshot: ${appUrl(this.here.account, `/library/${r.id}`)}\n`;
      } catch {
        // The task still goes without the picture.
      }
    }
    return this.run(
      {
        kind: "task",
        orgId: this.here.org.id,
        title: ctx.title || "From the browser",
        details,
        botId,
      },
      i18n("libraryTaskMade"),
    );
  }
}

export class LibraryView {
  readonly el = h("section", { className: "view", "data-testid": "library" });
  private here: Here;
  readonly captures: Captures;
  private allCreations: Schemas["Creation"][] = [];
  private kindFilter = "all";
  private searchQuery = "";
  constructor(here: Here) {
    this.here = here;
    this.captures = new Captures(here);
  }

  async load() {
    const { api, org } = this.here;
    const projectSelect = h(
      "select",
      { "aria-label": i18n("libraryProject"), "data-testid": "project-select" },
      h("option", { value: "" }, i18n("libraryNoProject")),
    ) as HTMLSelectElement;
    // Until the list loads, the select shows "No project": the picked one is restored below.
    projectSelect.addEventListener("change", () => {
      this.captures.projectId = projectSelect.value || undefined;
    });
    const bots = h(
      "select",
      { "aria-label": i18n("setBot"), "data-testid": "capture-bot" },
      h("option", { value: "" }, i18n("libraryWholeWorkspace")),
    ) as HTMLSelectElement;
    const tasksEl = h(
      "div",
      { "data-testid": "open-tasks" },
      h("p", { className: "empty" }, i18n("inboxLoading")),
    );
    const recent = h(
      "div",
      { "data-testid": "recent" },
      h("p", { className: "empty" }, i18n("inboxLoading")),
    );
    const searchInput = h("input", {
      type: "search",
      placeholder: i18n("libraryFilterLibrary"),
      "aria-label": i18n("libraryFilterLibrary2"),
      "data-testid": "library-search",
      value: this.searchQuery,
      onInput: () => {
        this.searchQuery = searchInput.value.trim().toLowerCase();
        this.renderCreations(recent);
      },
    }) as HTMLInputElement;
    const kinds: Array<{ id: string; label: string }> = [
      { id: "all", label: i18n("inboxAll") },
      { id: "image", label: i18n("libraryImages") },
      { id: "document", label: i18n("libraryDocs") },
      { id: "note", label: i18n("libraryNotes") },
      { id: "file", label: i18n("libraryFiles") },
    ];
    const kindBar = h("div", { className: "chips filter-bar", "data-testid": "library-filters" });
    const drawKinds = () => {
      kindBar.replaceChildren(
        ...kinds.map((k) =>
          h(
            "button",
            {
              type: "button",
              className: "chip",
              "aria-pressed": String(this.kindFilter === k.id),
              "data-testid": `library-kind-${k.id}`,
              onClick: () => {
                this.kindFilter = k.id;
                drawKinds();
                this.renderCreations(recent);
              },
            },
            k.label,
          ),
        ),
      );
    };
    drawKinds();
    const pending = h("div", { className: "notice-line", "data-testid": "queued" });
    const btn = (label: string, testid: string, fn: () => Promise<unknown>) =>
      h(
        "button",
        {
          "data-testid": testid,
          onClick: async (e: Event) => {
            const b = e.currentTarget as HTMLButtonElement;
            b.disabled = true;
            try {
              await fn();
              await Promise.all([
                this.recent(recent),
                this.openTasks(tasksEl),
                this.pending(pending),
              ]);
            } finally {
              b.disabled = false;
            }
          },
        },
        label,
      );
    this.el.replaceChildren(
      h("div", { className: "section-title" }, i18n("librarySaveThisPage")),
      h(
        "div",
        { className: "row", style: "margin-top:0" },
        btn(i18n("libraryMarkdown"), "save-markdown", () => this.captures.savePage("markdown")),
        btn("PDF", "save-pdf", () => this.captures.savePage("pdf")),
        btn(i18n("chatScreenshot"), "save-screenshot", () => this.captures.savePage("screenshot")),
      ),
      h("label", {}, i18n("libraryIntoProject"), projectSelect),
      h("div", { className: "section-title" }, i18n("librarySendItCasama")),
      h("label", {}, i18n("libraryFor"), bots),
      h(
        "div",
        { className: "row" },
        btn(i18n("libraryAddPageKnowledge"), "add-knowledge", () =>
          this.captures.knowledge(bots.value || undefined, false),
        ),
        btn(i18n("libraryAddWholeSite"), "add-site", () =>
          this.captures.knowledge(bots.value || undefined, true),
        ),
        btn(i18n("libraryMakeTask"), "make-task", () =>
          this.captures.task(bots.value || undefined, true),
        ),
      ),
      pending,
      h("div", { className: "section-title" }, i18n("libraryOpenTasks")),
      tasksEl,
      h("div", { className: "section-title" }, i18n("panelLibrary")),
      searchInput,
      kindBar,
      recent,
    );
    void api
      .unwrap(api.GET("/v1/projects", { params: { query: { org_id: org.id } }, signal: T() }))
      .then((p) => {
        const open = (p.items as Schemas["Project"][]).filter(
          (x) => x.status !== "done" && x.status !== "cancelled",
        );
        projectSelect.append(...open.map((x) => h("option", { value: x.id }, x.title)));
        // Show the project saves still go into, or forget it when it's gone.
        const kept = this.captures.projectId;
        if (kept && open.some((x) => x.id === kept)) projectSelect.value = kept;
        else this.captures.projectId = undefined;
      })
      .catch(() => {
        this.captures.projectId = undefined;
      });
    void api
      .unwrap(api.GET("/v1/bots", { params: { query: { org_id: org.id } }, signal: T() }))
      .then((b) => bots.append(...b.items.map((x) => h("option", { value: x.id }, x.name))))
      .catch(() => {});
    await Promise.all([this.recent(recent), this.openTasks(tasksEl), this.pending(pending)]);
  }

  private async openTasks(el: HTMLElement) {
    const { api, org } = this.here;
    try {
      const res = await api.unwrap(
        api.GET("/v1/tasks", { params: { query: { org_id: org.id } }, signal: T() }),
      );
      const open = res.items.filter((t) => t.status !== "done").slice(0, 10);
      if (!open.length) {
        el.replaceChildren(
          emptyState({ mascot: "starry", compact: true, message: i18n("libraryNoOpenTasks") }),
        );
        return;
      }
      el.replaceChildren(
        ...open.map((t) => {
          const box = h("input", {
            type: "checkbox",
            "aria-label": i18n("libraryMarkDone", t.title),
            "data-testid": "task-complete",
            onChange: async () => {
              box.disabled = true;
              try {
                await api.unwrap(
                  api.PATCH("/v1/tasks/{id}", {
                    params: { path: { id: t.id } },
                    body: { status: box.checked ? "done" : "todo" },
                    signal: T(),
                  }),
                );
                toast(box.checked ? i18n("libraryTaskMarkedDone") : i18n("libraryTaskReopened"));
              } catch (e) {
                box.checked = !box.checked;
                toast(message(e));
              } finally {
                box.disabled = false;
              }
            },
          }) as HTMLInputElement;
          return h(
            "div",
            { className: "item task-row", "data-testid": "task-item" },
            h(
              "label",
              { className: "ui-check", style: "margin:0" },
              box,
              h(
                "span",
                {},
                h("strong", {}, t.title),
                t.due_at
                  ? h(
                      "span",
                      { className: "meta" },
                      ` · ${i18n("libraryDue", new Date(t.due_at).toLocaleDateString(uiLocale()))}`,
                    )
                  : "",
              ),
            ),
          );
        }),
      );
    } catch (e) {
      el.replaceChildren(errorBox(e, () => void this.openTasks(el)));
    }
  }

  private async pending(el: HTMLElement) {
    const q = (await queued()).filter((x) => x.accountId === this.here.account.id);
    el.textContent = q.length ? i18n("libraryWaitingBeSentWhen", q.length) : "";
  }

  private async recent(el: HTMLElement) {
    const { api, org } = this.here;
    try {
      this.allCreations = (
        await api.unwrap(
          api.GET("/v1/creations", {
            params: { query: { org_id: org.id, limit: 40 } },
            signal: T(),
          }),
        )
      ).items;
      this.renderCreations(el);
    } catch (e) {
      el.replaceChildren(errorBox(e, () => void this.recent(el)));
    }
  }

  private renderCreations(el: HTMLElement) {
    const { api, account } = this.here;
    const items = this.allCreations.filter((c) => {
      if (this.kindFilter !== "all" && !String(c.kind).toLowerCase().includes(this.kindFilter))
        return false;
      if (
        this.searchQuery &&
        !`${c.title} ${c.kind} ${c.bot_name ?? ""} ${c.project_title ?? ""}`
          .toLowerCase()
          .includes(this.searchQuery)
      )
        return false;
      return true;
    });
    el.replaceChildren(
      ...(items.length
        ? items.map((c) => {
            const thumb =
              String(c.kind) === "image" || String(c.kind) === "video" || String(c.kind) === "page"
                ? (h("img", { className: "lib-thumb", alt: "", hidden: true }) as HTMLImageElement)
                : null;
            if (thumb) {
              void accessToken(account.id)
                .then((token) =>
                  token
                    ? fetch(`${account.server}/v1/creations/${c.id}/cover`, {
                        headers: { authorization: `Bearer ${token}` },
                        signal: T(10_000),
                      })
                    : null,
                )
                .then(async (r) => {
                  if (r?.ok) {
                    thumb.src = URL.createObjectURL(await r.blob());
                    thumb.hidden = false;
                  }
                })
                .catch(() => {});
            }
            const card = h(
              "div",
              { className: "item lib-item", "data-testid": "creation" },
              thumb ?? "",
              h(
                "div",
                { className: "lib-item-main" },
                h(
                  "div",
                  { className: "rc-head" },
                  h(
                    "h3",
                    {},
                    h(
                      "a",
                      {
                        href: appUrl(account, `/library/${c.id}`),
                        target: "_blank",
                        rel: "noopener",
                      },
                      c.title,
                    ),
                  ),
                  h(
                    "button",
                    {
                      type: "button",
                      className: "link",
                      "data-testid": "creation-delete",
                      onClick: async () => {
                        try {
                          await api.unwrap(
                            api.DELETE("/v1/creations/{id}", {
                              params: { path: { id: c.id } },
                              signal: T(),
                            }),
                          );
                          this.allCreations = this.allCreations.filter((x) => x.id !== c.id);
                          card.remove();
                          toast(i18n("libraryRemovedFromLibrary"));
                        } catch (e) {
                          toast(message(e));
                        }
                      },
                    },
                    "Delete",
                  ),
                ),
                h(
                  "div",
                  { className: "meta" },
                  `${c.kind}${c.bot_name ? ` · ${c.bot_name}` : ""}${c.project_title ? ` · ${c.project_title}` : ""} · ${ago(c.created_at)}`,
                ),
              ),
            );
            return card;
          })
        : [
            emptyState({
              mascot: "sleepy",
              compact: true,
              message: this.allCreations.length
                ? i18n("libraryNothingMatchesThatFilter")
                : i18n("libraryNothingInLibraryYet"),
            }),
          ]),
    );
  }
}
