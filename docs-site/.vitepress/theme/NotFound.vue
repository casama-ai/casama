<script setup lang="ts">
// The docs' 404: the painted lost scene with the real mascot on it, as on casama.ai, casama.link and the gallery.
// biome-ignore lint/correctness/noUnusedImports: used in the template below
import { useData, withBase } from "vitepress";
import { computed, onMounted } from "vue";
import { useWords } from "./i18n";
import { countDocsEvent } from "./index";

onMounted(() => countDocsEvent("page_not_found"));
const t = useWords();
// A missing page under a language's folder links to that language's pages.
const { localeIndex, theme } = useData();
/** A label from the language's sidebar, by its link ("/quick-start"). */
const label = (link: string, english: string) => {
  const find = (
    items: { text?: string; link?: string; items?: unknown[] }[],
  ): string | undefined => {
    for (const item of items ?? []) {
      if (item.link === `${home.value}${link}`) return item.text;
      const inner = item.items && find(item.items as typeof items);
      if (inner) return inner;
    }
    return undefined;
  };
  return find((theme.value.sidebar ?? []) as never) ?? english;
};
const home = computed(() => (localeIndex.value === "root" ? "" : `/${localeIndex.value}`));
</script>

<template>
  <div class="casama-lost">
    <div class="casama-lost-art" aria-hidden="true">
      <img :src="withBase('/casama-brand-animated.svg')" alt="" width="120" height="120" />
    </div>
    <h1>{{ t("notFoundTitle") }}</h1>
    <p>{{ t("notFoundText") }}</p>
    <ul>
      <li><a :href="withBase(`${home}/`)">{{ t("docsHome") }}</a></li>
      <li><a :href="withBase(`${home}/quick-start`)">{{ label("/quick-start", "Quick start") }}</a></li>
      <li><a :href="withBase(`${home}/self-hosting/`)">{{ label("/self-hosting/", "Self-hosting") }}</a></li>
      <li><a href="https://casama.ai">casama.ai</a></li>
    </ul>
  </div>
</template>
