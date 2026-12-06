/**
 * The pop-out live view of a bot's cloud computer (D-323 D10 + Phase 5 optional WebRTC upgrade).
 * Defaults to lightweight JPEG screenshots (works on headless and desktop computers) and offers
 * one-click upgrade to live WebRTC video on desktop computers with automatic fallback.
 */
import { installCrashReporting } from "../lib/crash.ts";
import { h } from "../lib/dom.ts";
import { i18n, localizePage } from "../lib/i18n.ts";
import { LiveView } from "../lib/live-view.ts";
import { LiveWebRtc } from "../lib/live-webrtc.ts";
import { initTheme } from "../lib/theme.ts";
import { appUrl, here } from "../lib/workspace.ts";

localizePage();

initTheme();
installCrashReporting("live");

const app = document.getElementById("app") as HTMLElement;
const q = new URLSearchParams(location.search);
const id = q.get("computer") ?? "";
const name = q.get("name") ?? i18n("chatCardComputer");

async function main() {
  const w = await here().catch(() => null);
  if (!w || !id) {
    app.replaceChildren(h("p", {}, i18n("liveSignInCasamaWatch")));
    return;
  }
  document.title = i18n("liveLiveView", name);
  const status = h(
    "span",
    { className: "muted", "data-testid": "live-status" },
    i18n("setConnecting"),
  );
  const img = h("img", { alt: `${name}'s screen`, "data-testid": "live-img" }) as HTMLImageElement;
  const video = h("video", {
    autoplay: true,
    playsinline: true,
    muted: true,
    hidden: true,
    "data-testid": "live-video",
  }) as HTMLVideoElement;

  let mode: "jpeg" | "webrtc" = "jpeg";
  let jpeg: LiveView | null = null;
  let rtc: LiveWebRtc | null = null;

  const startJpeg = (note?: string) => {
    mode = "jpeg";
    rtc?.stop();
    rtc = null;
    video.hidden = true;
    img.hidden = false;
    toggleBtn.textContent = i18n("liveLiveVideo");
    if (note) status.textContent = i18n("liveUsingScreenshots", note);
    jpeg?.stop();
    jpeg = new LiveView({
      account: w.account,
      api: w.api,
      computerId: id,
      img,
      status: (t) => {
        status.textContent = note && t === i18n("screenLive") ? i18n("liveScreenshots", note) : t;
      },
    });
    void jpeg.start().catch((e) => {
      status.textContent = (e as Error).message;
    });
  };

  const startWebRtc = () => {
    mode = "webrtc";
    jpeg?.stop();
    jpeg = null;
    img.hidden = true;
    video.hidden = false;
    toggleBtn.textContent = i18n("liveScreenshots2");
    rtc?.stop();
    rtc = new LiveWebRtc({
      api: w.api,
      computerId: id,
      video,
      status: (t) => {
        status.textContent = t;
      },
      onFallback: (reason) => {
        if (mode === "webrtc") startJpeg(reason);
      },
    });
    void rtc.start();
  };

  const toggleBtn = h(
    "button",
    {
      type: "button",
      "data-testid": "live-mode-toggle",
      onClick: () => {
        if (mode === "jpeg") startWebRtc();
        else startJpeg();
      },
    },
    i18n("liveLiveVideo"),
  ) as HTMLButtonElement;

  app.replaceChildren(
    h(
      "header",
      {},
      h("h1", {}, name),
      status,
      toggleBtn,
      h(
        "a",
        { href: appUrl(w.account, `/computer/live?c=${id}`), target: "_blank", rel: "noopener" },
        i18n("moreTakeOverInCasama"),
      ),
    ),
    h("div", { className: "stage" }, img, video),
  );

  addEventListener("pagehide", () => {
    jpeg?.stop();
    rtc?.stop();
  });
  startJpeg();
}
void main();
