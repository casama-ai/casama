<script setup lang="ts">
// The hero film (docs/HERO-FILM-L10N-PLAN.md §4.2). A page in a language with its own cut of the film
// (reels.json → film.locales) gets a poster that plays that cut from media.casama.ai in a native
// player; every other page, English included, gets the English YouTube embed as before.
import { useData } from "vitepress";
import { computed, ref } from "vue";
import registry from "../../../packages/formats/src/reels.json";
import { countDocsEvent } from "./index";

const YOUTUBE_ID = "QCdp2VIByDs";
const TITLE = "Casama walkthrough";

/**
 * The film's locale for a docs language code (the page's `lang`, from DOCS_LOCALES): "pt-BR" → "pt",
 * "zh-Hans" → "zh", "zh-Hant" → "zh-hant", "es" → "es". English and unknown codes → null.
 */
function filmLocaleFor(lang: string, locales: readonly string[]): string | null {
  const want = (lang || "").toLowerCase();
  if (!want || want === "en" || want.startsWith("en-")) return null;
  const loc = want.startsWith("zh")
    ? /hant|-(tw|hk|mo)\b/.test(want)
      ? "zh-hant"
      : "zh"
    : want.split("-")[0];
  return locales.includes(loc) ? loc : null;
}

const film = registry.film;
const base = film.media_base.replace(/\/$/, "");
const { lang } = useData();
const locale = computed(() => filmLocaleFor(lang.value, film.locales));
const src = computed(() => (locale.value ? `${base}/${locale.value}/${film.files.wide}` : ""));
const poster = computed(() =>
  locale.value ? `${base}/${locale.value}/${film.files.poster_wide}` : "",
);

const playing = ref(false);
const errored = ref(false);
const videoEl = ref<HTMLVideoElement | null>(null);
let counted = false;

function onPlay() {
  playing.value = true;
  requestAnimationFrame(() => {
    videoEl.value?.play?.().catch(() => {});
  });
  if (!counted && locale.value) {
    counted = true;
    countDocsEvent("film_play", { film_locale: locale.value, source: "docs" });
  }
}

// The localized file failed to load: show the English YouTube film rather than an empty player.
function onError() {
  errored.value = true;
}
</script>

<template>
  <figure v-if="locale && !errored" class="casama-video casama-film" :data-film-locale="locale">
    <div class="casama-video-frame">
      <button v-if="!playing" type="button" class="vp-reel-trigger casama-film-trigger" :aria-label="`Play video: ${TITLE}`" @click="onPlay">
        <img :src="poster" width="1920" height="1080" alt="" loading="lazy" decoding="async" />
        <span class="vp-reel-play" aria-hidden="true" />
      </button>
      <video
        v-else
        ref="videoEl"
        :src="src"
        :poster="poster"
        :title="TITLE"
        controls
        autoplay
        playsinline
        preload="auto"
        @error="onError"
      />
    </div>
  </figure>
  <figure v-else class="casama-video">
    <div class="casama-video-frame">
      <iframe
        :src="`https://www.youtube-nocookie.com/embed/${YOUTUBE_ID}?rel=0`"
        :title="TITLE"
        allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
        referrerpolicy="strict-origin-when-cross-origin"
        allowfullscreen
      ></iframe>
    </div>
  </figure>
</template>
