/**
 * The words our components show, in the page's language (config.ts puts them in each language's
 * themeConfig.i18n from .vitepress/i18n/<folder>.json; English in ../i18n/ui.ts).
 */
import { useData } from "vitepress";
import { UI, type UiKey } from "../i18n/ui";

export function useWords() {
  const { theme } = useData();
  return (key: UiKey, language = "") =>
    ((theme.value as { i18n?: Partial<Record<UiKey, string>> }).i18n?.[key] || UI[key]).replace(
      "{language}",
      language,
    );
}
