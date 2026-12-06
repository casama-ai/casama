/**
 * The docs' navigation bar and sidebar, in English. config.ts uses them for every language (the words
 * from .vitepress/i18n/<folder>.json, links under /<folder>/), and scripts/sync.ts reads the sidebar
 * for llms.txt. Every `text` is in the docs-ui catalog (scripts/locales.ts writes en.json).
 */
import type { DefaultTheme } from "vitepress";

const repo = "https://github.com/casama-ai/casama";

export const nav: DefaultTheme.NavItemWithLink[] = [
  { text: "Get started", link: "/quick-start" },
  { text: "Guides", link: "/guide/bots" },
  { text: "Self-hosting", link: "/self-hosting/" },
  { text: "Build on Casama", link: "/develop/api" },
  { text: "API", link: "/api/", target: "_self" },
  // D-577: the repo, asked for plainly; the count lives on GitHub.
  { text: "Star on GitHub", link: repo, noIcon: true },
];

export const sidebar: DefaultTheme.SidebarItem[] = [
  {
    text: "Get started",
    items: [
      { text: "What is Casama", link: "/introduction" },
      { text: "Quick start", link: "/quick-start" },
      { text: "FAQ", link: "/faq" },
      { text: "Signing up", link: "/guide/getting-an-invite" },
    ],
  },
  {
    text: "Bots",
    collapsed: false,
    items: [
      { text: "Bots and models", link: "/guide/bots" },
      { text: "Memory and knowledge", link: "/guide/memory" },
      { text: "Skills", link: "/guide/skills" },
      { text: "Templates, sharing and import", link: "/guide/sharing" },
      { text: "Packs", link: "/guide/packs" },
      { text: "Bots working together", link: "/guide/bots-together" },
      { text: "Moving from Grok Bot", link: "/guide/moving-from-grok-bot" },
    ],
  },
  {
    text: "Chat",
    collapsed: false,
    items: [
      { text: "Chatting with a bot", link: "/guide/chat" },
      { text: "Group chats", link: "/guide/group-chats" },
      { text: "The Library", link: "/guide/library" },
      { text: "Pages", link: "/guide/pages" },
      { text: "Sites and domains", link: "/guide/sites-and-domains" },
      { text: "Domain terms and prices", link: "/guide/domain-terms" },
      { text: "Voice and calls", link: "/guide/voice" },
      { text: "Chat apps", link: "/guide/chat-apps" },
      { text: "A bot's email address", link: "/guide/bot-email" },
      { text: "Appearance and themes", link: "/guide/appearance" },
    ],
  },
  {
    text: "Getting work done",
    collapsed: false,
    items: [
      { text: "Computers", link: "/guide/computers" },
      { text: "File tools", link: "/guide/file-tools" },
      { text: "Your own computer", link: "/guide/companion" },
      { text: "In-app browser", link: "/guide/in-app-browser" },
      { text: "Casama for Chrome", link: "/guide/chrome" },
      { text: "Bots in the notch and menu bar", link: "/guide/notch" },
      { text: "Bots on the Lock Screen", link: "/guide/lock-screen" },
      { text: "Widgets and controls", link: "/guide/widgets" },
      { text: "Live cards: weather, prices and more", link: "/guide/live-cards" },
      { text: "Casama on Apple Watch", link: "/guide/apple-watch" },
      { text: "Casama on Wear OS", link: "/guide/wear-os" },
      { text: "Casama on a folding phone", link: "/guide/folding-phones" },
      { text: "Coding agents", link: "/guide/coding-agents" },
      { text: "Teach by showing", link: "/guide/teach" },
      { text: "Routines and triggers", link: "/guide/routines" },
      { text: "Meeting notes", link: "/guide/meetings" },
      { text: "Projects and tickets", link: "/guide/projects" },
    ],
  },
  {
    text: "Connections",
    collapsed: false,
    items: [
      { text: "Apps and connections", link: "/guide/connections" },
      { text: "Device connections and health", link: "/guide/devices" },
      { text: "Payments", link: "/guide/payments" },
      { text: "Connect AI apps (MCP)", link: "/guide/mcp" },
    ],
  },
  {
    text: "Control and privacy",
    collapsed: false,
    items: [
      { text: "Autonomy and approvals", link: "/guide/autonomy" },
      { text: "Notifications and attention", link: "/guide/attention" },
      { text: "Usage, budgets and plans", link: "/guide/usage" },
      { text: "Saved resets", link: "/guide/saved-resets" },
      { text: "Limits", link: "/guide/limits" },
      { text: "Workspaces and teams", link: "/guide/workspaces" },
      { text: "Privacy and security", link: "/guide/privacy" },
    ],
  },
  {
    text: "Self-hosting",
    collapsed: false,
    items: [
      { text: "Overview", link: "/self-hosting/" },
      { text: "Install on your computer", link: "/self-hosting/desktop" },
      { text: "Install on a server", link: "/self-hosting/server" },
      { text: "Licenses", link: "/self-hosting/licenses" },
      { text: "Updates and rollback", link: "/self-hosting/updates" },
      { text: "What goes home", link: "/self-hosting/what-goes-home" },
      { text: "Configuration", link: "/self-hosting/configuration" },
      { text: "Casama Link", link: "/guide/casama-link" },
      { text: "Use it on your phone", link: "/self-hosting/remote-access" },
      { text: "Cloud models, computers and credits", link: "/self-hosting/casama-link-cloud" },
      { text: "Move to Casama Cloud", link: "/self-hosting/move-to-cloud" },
      { text: "Computer providers", link: "/self-hosting/computers" },
      { text: "Operations", link: "/self-hosting/operations" },
      { text: "Troubleshooting", link: "/self-hosting/troubleshooting" },
    ],
  },
  {
    text: "Build on Casama",
    collapsed: false,
    items: [
      { text: "Build with AI agents", link: "/develop/agents" },
      { text: "HTTP API", link: "/develop/api" },
      { text: "CLI", link: "/develop/cli" },
      { text: "Dart SDK", link: "/develop/sdk" },
      { text: "TypeScript client", link: "/develop/typescript" },
      { text: "Plugins", link: "/develop/plugins" },
      { text: "Packs", link: "/develop/packs" },
      { text: "Webhooks", link: "/develop/webhooks" },
      { text: "Bot template format", link: "/develop/bot-templates" },
      { text: "Gallery catalog format", link: "/develop/gallery-format" },
      { text: "Routines and skills as files", link: "/develop/workspace-files" },
      { text: "Agent-to-agent (A2A)", link: "/develop/a2a" },
      { text: "How Casama is built", link: "/develop/architecture" },
      { text: "Contribute to Casama", link: "/develop/contributing" },
      { text: "API reference", link: "/api/", target: "_self" },
    ],
  },
];
