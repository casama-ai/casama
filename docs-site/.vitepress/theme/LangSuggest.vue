<script setup lang="ts">
// The language bar, as on casama.ai and the gallery: when this page exists in the visitor's language
// (the `lang` cookie shared across .casama.ai, else the browser's languages) and that isn't the
// language shown, offer it in a small bar, in that language. Nothing ever redirects on its own.
// Counts lang_suggest (shown, accepted, dismissed) with surface "docs".
import { useData, useRoute, withBase } from "vitepress";
import { onMounted, ref, watch } from "vue";
import { countDocsEvent } from "./index";
import { currentLang, type DocsLang, docsLangs, preferredLang, saveLang } from "./lang";

const { theme, localeIndex } = useData();
const route = useRoute();
const offer = ref<{ lang: DocsLang; href: string } | null>(null);

function update() {
  offer.value = null;
  if (typeof window === "undefined") return;
  const langs = docsLangs(theme.value);
  const current = currentLang(langs, localeIndex.value);
  const want = preferredLang(langs);
  if (!current || !want || want.code === current.code) return;
  const page = route.path.replace(/^\/[^/]+(?=\/)/, (m) =>
    langs.some((l) => l.folder && `/${l.folder}` === m) ? "" : m,
  );
  const rel = `${(page.replace(/\.html$/, "").replace(/\/$/, "/index") || "/index").slice(1)}.md`;
  const l10n = (theme.value as { l10n?: { pages: string[]; done: Record<string, number[]> } }).l10n;
  const index = l10n?.pages.indexOf(rel) ?? -1;
  if (want.folder && !(index >= 0 && l10n?.done[want.folder]?.includes(index))) return;
  offer.value = { lang: want, href: withBase(want.folder ? `/${want.folder}${page}` : page) };
  countDocsEvent("lang_suggest", { surface: "docs", locale: want.code, action: "shown" });
}

function accept() {
  if (!offer.value) return;
  saveLang(offer.value.lang.code);
  countDocsEvent("lang_suggest", {
    surface: "docs",
    locale: offer.value.lang.code,
    action: "accepted",
  });
}

function dismiss() {
  const langs = docsLangs(theme.value);
  const current = currentLang(langs, localeIndex.value);
  if (offer.value) {
    countDocsEvent("lang_suggest", {
      surface: "docs",
      locale: offer.value.lang.code,
      action: "dismissed",
    });
  }
  // Closing it means: stay in this language.
  if (current) saveLang(current.code);
  offer.value = null;
}

onMounted(update);
watch(() => route.path, update);
</script>

<template>
  <aside
    v-if="offer"
    class="casama-lang-bar"
    :lang="offer.lang.code"
    :dir="offer.lang.dir || 'ltr'"
    :aria-label="offer.lang.ask"
  >
    <p>{{ offer.lang.ask }}</p>
    <a class="casama-lang-bar-go" :href="offer.href" :hreflang="offer.lang.code" @click="accept">{{
      offer.lang.go
    }}</a>
    <button type="button" class="casama-lang-bar-close" :aria-label="offer.lang.close" @click="dismiss">
      ×
    </button>
  </aside>
</template>
