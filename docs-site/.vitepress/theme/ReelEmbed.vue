<script setup lang="ts">
import { computed, onBeforeUnmount, onMounted, ref } from "vue";
import registry from "../../../packages/formats/src/reels.json";
import { countDocsEvent } from "./index";

const props = defineProps<{
  id: string;
  compact?: boolean;
}>();

const base = registry.media_base.replace(/\/$/, "");
const reel = computed(() => registry.reels.find((r) => r.id === props.id));
const isTall = computed(() => reel.value?.aspect === "9:16");
const dur = computed(() => {
  const s = reel.value?.duration_s ?? 0;
  return `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}`;
});

const playing = ref(false);
const modalOpen = ref(false);
const errored = ref(false);
const rootEl = ref<HTMLElement | null>(null);
const videoEl = ref<HTMLVideoElement | null>(null);
const dialogEl = ref<HTMLDialogElement | null>(null);

const sent = new Set<string>();
function sendProgress(action: string, reason?: string) {
  if (!reel.value || sent.has(action)) return;
  sent.add(action);
  const payload: Record<string, unknown> = { reel_id: reel.value.id, surface: "docs", action };
  if (reason) payload.reason = reason;
  countDocsEvent("reel_progress", payload);
}

let playedOnce = false;
function onPlayClick() {
  if (!reel.value) return;
  errored.value = false;
  if (isTall.value || props.compact) {
    modalOpen.value = true;
    requestAnimationFrame(() => {
      dialogEl.value?.showModal?.();
      videoEl.value?.play?.().catch(() => {});
    });
    if (!playedOnce) {
      playedOnce = true;
      countDocsEvent("reel_play", { reel_id: reel.value.id, surface: "docs", mode: "lightbox" });
    }
  } else {
    playing.value = true;
    requestAnimationFrame(() => {
      videoEl.value?.play?.().catch(() => {});
    });
    if (!playedOnce) {
      playedOnce = true;
      countDocsEvent("reel_play", { reel_id: reel.value.id, surface: "docs", mode: "inline" });
    }
  }
}

function closeModal() {
  const v = videoEl.value;
  if (
    v &&
    v.duration &&
    Number.isFinite(v.duration) &&
    v.currentTime > 0.5 &&
    v.currentTime / v.duration < 0.25
  ) {
    sendProgress("close_early");
  }
  v?.pause();
  dialogEl.value?.close?.();
  modalOpen.value = false;
}

function onTimeUpdate(e: Event) {
  const v = e.target as HTMLVideoElement;
  if (!v.duration || !Number.isFinite(v.duration)) return;
  const pct = v.currentTime / v.duration;
  if (pct >= 0.5) sendProgress("50");
  if (pct >= 0.95) sendProgress("complete");
}

function onEnded() {
  sendProgress("complete");
}

function onError(e: Event) {
  const v = e.target as HTMLVideoElement;
  const code = v.error?.code ?? 0;
  const reason =
    code === 2 ? "network" : code === 3 ? "decode" : code === 4 ? "unsupported" : "network";
  sendProgress("error", reason);
  errored.value = true;
}

function onCtaClick(via: "card_cta" | "lightbox_cta") {
  if (!reel.value) return;
  countDocsEvent("reel_cta_click", { reel_id: reel.value.id, surface: "docs", via });
}

let observer: IntersectionObserver | null = null;
let impTimer: ReturnType<typeof setTimeout> | null = null;
onMounted(() => {
  if (props.compact || !rootEl.value || !reel.value || typeof IntersectionObserver === "undefined")
    return;
  const id = reel.value.id;
  observer = new IntersectionObserver(
    (entries) => {
      const entry = entries[0];
      if (!entry) return;
      if (entry.isIntersecting && entry.intersectionRatio >= 0.5) {
        if (!impTimer) {
          impTimer = setTimeout(() => {
            countDocsEvent("reel_impression", { reel_id: id, surface: "docs", mode: "inline" });
            observer?.disconnect();
          }, 500);
        }
      } else if (impTimer) {
        clearTimeout(impTimer);
        impTimer = null;
      }
    },
    { threshold: [0, 0.5] },
  );
  observer.observe(rootEl.value);
});
onBeforeUnmount(() => {
  observer?.disconnect();
  if (impTimer) clearTimeout(impTimer);
});
</script>

<template>
  <figure
    v-if="reel"
    ref="rootEl"
    :id="`reel-${reel.id}`"
    class="vp-reel"
    :class="{
      'vp-reel--tall': isTall && !compact,
      'vp-reel--compact': compact,
      'vp-reel--compact-tall': compact && isTall,
    }"
  >
    <div class="vp-reel-stage">
      <button
        v-if="!playing"
        type="button"
        class="vp-reel-trigger"
        :aria-label="`Play video: ${reel.title} (${dur})`"
        @click="onPlayClick"
      >
        <picture>
          <source :srcset="`${base}/${reel.poster_webp}`" type="image/webp" />
          <img
            :src="`${base}/${reel.poster_jpg}`"
            :width="reel.width"
            :height="reel.height"
            :alt="reel.alt"
            loading="lazy"
            decoding="async"
          />
        </picture>
        <span class="vp-reel-play" aria-hidden="true" />
        <span class="vp-reel-dur">{{ dur }}</span>
      </button>

      <div v-else-if="errored" class="vp-reel-error">
        <p>Couldn't load video.</p>
        <a :href="`${base}/${reel.file}`" target="_blank" rel="noopener">Open video directly</a>
      </div>

      <video
        v-else
        ref="videoEl"
        class="vp-reel-video"
        :src="`${base}/${reel.file}`"
        :poster="`${base}/${reel.poster_jpg}`"
        controls
        autoplay
        playsinline
        preload="auto"
        crossorigin="anonymous"
        @timeupdate="onTimeUpdate"
        @ended="onEnded"
        @error="onError"
      />
    </div>

    <figcaption class="vp-reel-body">
      <span class="vp-reel-eyebrow">{{ reel.eyebrow }}</span>
      <strong class="vp-reel-title">{{ reel.title }}</strong>
      <p class="vp-reel-tagline">{{ reel.tagline }}</p>
    </figcaption>

    <dialog
      v-if="modalOpen"
      ref="dialogEl"
      class="vp-reel-dialog"
      :class="{ 'vp-reel-dialog--tall': isTall }"
      :aria-label="reel.title"
      @click.self="closeModal"
      @cancel.prevent="closeModal"
    >
      <div class="vp-reel-dialog-head">
        <div>
          <strong>{{ reel.title }}</strong>
          <span>{{ dur }}</span>
        </div>
        <button type="button" class="vp-reel-dialog-close" aria-label="Close video" @click="closeModal">
          &times;
        </button>
      </div>
      <div class="vp-reel-dialog-stage">
        <div v-if="errored" class="vp-reel-error">
          <p>Couldn't load video.</p>
          <a :href="`${base}/${reel.file}`" target="_blank" rel="noopener">Open video directly</a>
        </div>
        <video
          v-else
          ref="videoEl"
          class="vp-reel-dialog-video"
          :src="`${base}/${reel.file}`"
          :poster="`${base}/${reel.poster_jpg}`"
          controls
          autoplay
          playsinline
          preload="auto"
          crossorigin="anonymous"
          @timeupdate="onTimeUpdate"
          @ended="onEnded"
          @error="onError"
        />
      </div>
      <div class="vp-reel-dialog-foot">
        <a
          class="vp-reel-dialog-cta"
          :href="reel.cta_href"
          @click="onCtaClick('lightbox_cta')"
        >
          {{ reel.cta_label }}
        </a>
      </div>
    </dialog>
  </figure>
</template>
