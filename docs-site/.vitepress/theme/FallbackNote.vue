<script setup lang="ts">
// On a language's copy of a page that isn't translated yet (scripts/locales.ts marks it `fallback`):
// one line in that language saying the page is shown in English.
import { useData } from "vitepress";
import { computed } from "vue";
import { useWords } from "./i18n";

const { frontmatter } = useData();
const t = useWords();
const shown = computed(() => !!frontmatter.value.fallback);
</script>

<template>
  <p v-if="shown" class="casama-fallback-note" role="note">{{ t("fallbackNote") }}</p>
</template>
