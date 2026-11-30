<script setup lang="ts">
import { onBeforeUnmount, onMounted, ref } from "vue";
import ReelEmbed from "./ReelEmbed.vue";
import { countDocsEvent } from "./index";

const props = defineProps<{
  ids: string[];
}>();

const rootEl = ref<HTMLElement | null>(null);
let observer: IntersectionObserver | null = null;
let timer: ReturnType<typeof setTimeout> | null = null;

onMounted(() => {
  const lead = props.ids[0];
  if (!lead || !rootEl.value || typeof IntersectionObserver === "undefined") return;
  observer = new IntersectionObserver(
    (entries) => {
      const entry = entries[0];
      if (!entry) return;
      if (entry.isIntersecting && entry.intersectionRatio >= 0.5) {
        if (!timer) {
          timer = setTimeout(() => {
            countDocsEvent("reel_impression", { reel_id: lead, surface: "docs", mode: "strip" });
            observer?.disconnect();
          }, 500);
        }
      } else if (timer) {
        clearTimeout(timer);
        timer = null;
      }
    },
    { threshold: [0, 0.5] },
  );
  observer.observe(rootEl.value);
});

onBeforeUnmount(() => {
  observer?.disconnect();
  if (timer) clearTimeout(timer);
});
</script>

<template>
  <div ref="rootEl" class="vp-reel-strip" :class="{ 'vp-reel-strip--3': ids.length >= 3 }">
    <ReelEmbed v-for="id in ids" :key="id" :id="id" compact />
  </div>
</template>
