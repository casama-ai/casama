<h1 align="center">Casama</h1>

<p align="center">
  <strong>Casama™: Open-source AI agent platform where every AI teammate gets its own sandboxed Linux computer.</strong><br>
  Persistent memory, scheduled routines, 63+ app integrations, BYOK/Ollama/OpenRouter/MCP support, and human-in-the-loop approval checkpoints.
</p>

<p align="center">
  <a href="https://casama.ai">casama.ai</a> ·
  <a href="https://casama.ai/features">Features</a> ·
  <a href="https://app.casama.ai">Open the app</a> ·
  <a href="https://casama.ai/docs">Docs</a> ·
  <a href="https://gallery.casama.ai">Gallery</a> ·
  <a href="https://discord.gg/e86XbXFHwz">Discord</a>
</p>

<p align="center">
  <a href="https://casama.ai">
    <img src="media/casama-demo-v9.gif" width="800" alt="A Casama bot works in Google Flights on its own computer while you watch: real apps, the way you'd use them">
  </a>
</p>

<p align="center">
  <strong>Try it:</strong> <a href="https://app.casama.ai">open the web app</a>, or
  <a href="https://casama.ai/download">get the app</a> for your phone, computer or watch.
</p>

<p align="center">
  Casama is open source. If it's useful to you, a star on GitHub helps other people find it.
</p>

## Watch Casama in action

<table>
  <tr>
    <td align="center" width="33%">
      <a href="https://casama.ai/#reel-k1">
        <img src="https://media.casama.ai/reels/k1-v1-poster.jpg" alt="The shift: chatbots answer, agents do (1:00)" width="100%">
      </a><br>
      <a href="https://casama.ai/#reel-k1"><strong>The shift: chatbots answer, agents do</strong></a> (1:00)
    </td>
    <td align="center" width="33%">
      <a href="https://casama.ai/#reel-i3b">
        <img src="https://media.casama.ai/reels/i3b-v1-poster.jpg" alt="1-click desktop self-hosting (0:45)" width="100%">
      </a><br>
      <a href="https://casama.ai/#reel-i3b"><strong>1-click desktop self-hosting</strong></a> (0:45)
    </td>
    <td align="center" width="33%">
      <a href="https://casama.ai/#reel-i1">
        <img src="https://media.casama.ai/reels/i1-v2-poster.jpg" alt="Open MCP server and 22+ apps (0:45)" width="100%">
      </a><br>
      <a href="https://casama.ai/#reel-i1"><strong>Open MCP server &amp; 22+ apps</strong></a> (0:45)
    </td>
  </tr>
</table>

<p align="center">
  <a href="https://casama.ai/features">Watch all 27 short demos on casama.ai/features →</a>
</p>

---

## What is Casama?

Casama is an AI agent platform where each bot runs on its own isolated Linux computer (gVisor sandbox with a browser, shell, and file system you can watch live or take over). Bots keep persistent memory across conversations, run on schedules and triggers, connect to 63+ apps (Gmail, Google Drive, Calendar, GitHub, Slack, Notion, Telegram, WhatsApp, Discord), and pause at approval checkpoints before sending messages, spending money, or running destructive commands.

Bring your own models (OpenAI, Anthropic, Google, OpenRouter, or any OpenAI-compatible server such as Ollama, vLLM, SGLang, Qwen4, or Amazon Ergo) or use Casama Cloud's managed models. Use Casama on iOS, Android, macOS, Windows, Linux, web, Apple Watch, Wear OS, Chrome/Edge/Firefox extensions, CLI, or via the `@casama/mcp` server.

- **Compare Casama:** [Rakazo vs OpenBot vs MausBot vs Casama](https://casama.ai/compare/rakazo-vs-openbot-vs-mausbot) · [OpenClaw vs Hermes Agent vs Casama](https://casama.ai/compare/rakazo-vs-openclaw-vs-hermes-agent) · [Best open-source AI agents](https://casama.ai/compare/best-open-source-ai-agents) · [Run Amazon Ergo as an AI agent](https://casama.ai/learn/run-amazon-ergo-as-an-ai-agent) · [Run Qwen4 35B-A3B as an AI agent](https://casama.ai/learn/run-qwen4-35b-a3b-as-an-ai-agent)

**Casama is open source.** The apps, `computerd`, SDKs, CLI, MCP server, safety rules, computer image and network guard are open; the Casama Engine isn't. [LICENSING.md](LICENSING.md) says exactly what is open.

## What's in this repo

| Folder | What it is | License |
|---|---|---|
| `client/` | The apps: iOS, Android, macOS, Windows, Linux, web, Apple Watch (`client/ios/CasamaWatch`) and Wear OS (`client/wear`) | AGPL-3.0 |
| `apps/extension` | The browser extension | AGPL-3.0 |
| `dart/computerd` | The agent inside each bot's computer | AGPL-3.0 |
| `packages/safety` | When a bot must ask first, what it may never do, roles, quiet hours, hiding secrets | AGPL-3.0 |
| `infra/images/computer` | What is installed on a bot's computer | AGPL-3.0 |
| `infra/egress-proxy` | The network guard every computer goes through | AGPL-3.0 |
| `packages/client`, `dart/casama_api`, `dart/casama_sdk` | TypeScript and Dart SDKs | Apache-2.0 |
| `dart/cli` | The `casama` command | Apache-2.0 |
| `packages/mcp`, `packages/plugin-check` | MCP server and plugin checker | Apache-2.0 |
| `packages/l10n` | `l10n-kit`, the translation pipeline | Apache-2.0 |
| `packages/contracts`, `packages/formats` | API schemas and builder file formats | Apache-2.0 |
| `agent-kit/`, `examples/`, `packs/`, `skills/` | Build-on-Casama kit | Apache-2.0 |
| `docs-site/` | The public docs | Apache-2.0 |

The Casama Engine (API, worker, agent, supervisor, database) is not in this repo. Casama Cloud runs
on it.

## Casama Cloud

The apps connect to Casama Cloud at `https://api.casama.ai`. Sign up in the apps or at
[app.casama.ai](https://app.casama.ai). Casama can also run on your own computer or
server. The engine installs as signed images under a license, free for personal use and paid for
business use: see [self-hosting](https://docs.casama.ai/self-hosting/).

## Build from this repo

You need Node.js 24 and pnpm 12 for the TypeScript packages, Dart 3 for the CLI and SDKs, and
Flutter 3.50 for the apps.

```sh
pnpm install
pnpm --filter @casama/client typecheck test      # the TypeScript SDK
pnpm --filter @casama/mcp typecheck test         # the MCP server
pnpm --filter @casama/safety typecheck test      # the safety rules
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter analyze && flutter test)   # the apps
```

Run an app against Casama Cloud:

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Use `-d chrome`, a simulator or an emulator instead of `macos` as you like. Official store builds
are made by Stackwares.

Build on Casama with the SDKs, the CLI or the MCP server: see the
[developer docs](https://casama.ai/docs/develop/api) and `agent-kit/`.

## Contributing and security

Pull requests are welcome on the open folders. See [CONTRIBUTING.md](CONTRIBUTING.md) and the
[CLA](CLA.md). Report security issues as [SECURITY.md](SECURITY.md) says. Please follow the
[Code of Conduct](CODE_OF_CONDUCT.md).

## License

AGPL-3.0 for the apps, `computerd`, the safety rules, the computer image and the network guard.
Apache-2.0 for the SDKs, CLI, MCP server, schemas, formats, kit and docs. Each folder has its own
`LICENSE`. See [LICENSING.md](LICENSING.md). "Casama" and the logo are trademarks of Stackwares:
[TRADEMARKS.md](TRADEMARKS.md).
