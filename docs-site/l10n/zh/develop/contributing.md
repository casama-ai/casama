# 为 Casama 做贡献

Casama 是开源的，欢迎提交错误报告、文档修正、测试和新功能。本页介绍如何让开发环境跑起来、如何运行检查，以及一项修改如何被合入。想了解代码结构，请先阅读 [Casama 是如何构建的](/develop/architecture)。

- 发现了 Bug？[提交 Issue](https://github.com/casama-ai/casama/issues/new/choose)，并附上复现步骤。
- 打算做较大的修改？请先发起[讨论](https://github.com/casama-ai/casama/discussions)，在动手之前就做法达成一致。
- 发现了安全问题？请不要提交 Issue，而是按照 [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md) 处理。
- 想先从小事做起？找一个 [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue)，并说明由你来处理。

## 仓库里有什么

[`casama-ai/casama`](https://github.com/casama-ai/casama) 包含 Casama 的开源部分：应用（`client/`，含 Apple Watch 和 Wear OS 应用）、浏览器扩展程序（`apps/extension`）、`computerd`、CLI 和 SDK（`dart/`、`packages/client`）、MCP 服务器和插件检查工具、API 数据结构（`packages/contracts`）、安全规则（`packages/safety`）、机器人的电脑镜像和网络防护（`infra/`）、基于 Casama 开发的工具包以及本文档。[LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) 列出了每个文件夹。

Casama Engine（Casama Cloud 背后的 API、worker、Agent 和数据库）不是开源的，也不在该仓库中，因此对它的修改无法通过拉取请求提交。请在 Issue 中告诉我们你的需求。应用和 CLI 都连接 Casama Cloud 运行。

## 你需要什么

| 工具    | 版本                                  | 用途                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 或更高版本（参见 `.nvmrc`）               | TypeScript 软件包和扩展程序  |
| pnpm    | 12（`package.json` 中的 `packageManager`）  | JavaScript 依赖                    |
| Dart    | 3（稳定版）                               | CLI、SDK 和 `computerd`              |
| Flutter | 3.50                                     | 应用                                   |

在 macOS 上：`brew install node pnpm`，然后安装 Flutter。在 Ubuntu 和 Debian 上：`npm install -g pnpm@12`（或 `corepack enable`），然后安装 Flutter。如需构建 Linux 桌面应用，还要安装其构建软件包：

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` 是可选的：没有它，Linux 应用的屏幕共享将没有系统音频。

然后克隆仓库并安装 JavaScript 依赖：

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## 运行应用

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

如果你愿意，也可以用 `-d linux`、`-d chrome`、iOS 模拟器或 Android 模拟器代替 `macos`。应用所需的其他一切都从 API 获取，因此 API 地址是唯一需要的设置。用你的 Casama 账号登录。官方商店版本由 Stackwares 构建。

### 地图卡片

机器人在聊天中绘制的地图会从四个来源之一加载图块，按以下顺序尝试：Google Map Tiles、MapTiler、HERE，最后是 OpenStreetMap。没有密钥的来源会被跳过。某个来源失败时（被拒绝、受速率限制、离线），该应用会话中之后的所有地图都会改用下一个来源。

构建应用时传入密钥，使用 `--dart-define`，或通过 `--dart-define-from-file` 指定的文件：

| 设置 | 来源 |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

没有任何密钥时，地图使用 OpenStreetMap 的公共图块。请为 Google 密钥设置每日配额，这样额外的流量会被拒绝（从而转到下一个来源），而不是产生费用。HERE 有提醒功能，但没有硬性花费上限，所以除非你会关注用量，否则请把它的密钥留空。

## 运行 CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

所有命令参见 [CLI](/develop/cli)。

## 运行文档

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## 运行检查

推送之前，运行与你的修改相关的检查。仓库的 CI 会在每个拉取请求上运行全部检查。

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

针对单个软件包，使用其名称：`pnpm --filter @casama/safety test`。针对单个应用测试文件：`(cd client && flutter test test/<file>_test.dart)`。

- **没有任何测试会调用真实模型或 Casama Cloud。** 应用测试在模拟后端上运行，除非 `CASAMA_E2E_API` 指向某台服务器，否则 CLI 的端到端测试会被跳过。
- **在 Windows 上，第一次运行 `flutter test` 需要几分钟。** 每当 `PATH` 改变，Flutter 的原生构建钩子（sqlite3、flutter_soloud、cnativeapi 等）都会重新构建，因此在 PowerShell、Git Bash 和其他终端之间切换，会额外花费约 2.5 分钟（每次切换一次）。此外，第一次编译时会在 "loading" 停留 2–3 分钟，因为 Windows Defender 正在扫描软件包缓存。之后每个测试文件大约需要 15 秒。要加快速度，请始终在同一种 Shell 中运行测试，并为检出目录、`%LOCALAPPDATA%\Pub\Cache` 和 Flutter SDK 添加 Defender 排除项（需要管理员权限），或将它们放在开发驱动器上。
- **在 Windows 上构建 Android 版：** JDK、SDK、模拟器和发布工具的配置方法参见[在 Windows 上构建 Android 版](./android-windows.md)。

## 每项修改都要遵守的规则

1. **只修改开源文件夹。** 只修改 `LICENSING.md` 中列出的文件夹。根目录的 `package.json`、`pnpm-workspace.yaml`、`pnpm-lock.yaml` 以及其他根配置文件由同步过程写入；如果你的修改需要改动其中之一，请在拉取请求中说明。
2. **契约优先。** 在 `packages/contracts` 中修改路由和数据结构，运行 `pnpm gen`，并提交它生成的内容。永远不要手动编辑生成的 Dart 客户端（`dart/casama_api`）。
3. **不要在代码、日志、测试夹具或测试输出中包含机密。**
4. **每项修改都要附带测试。** 测试失败时，请修复原因；不要跳过测试。
5. **应用中的文字**放在 `client/lib/l10n/app_en.arb` 中。
6. **新依赖**使用其最新的兼容版本，并且要与所在文件夹的许可证兼容。升级请放在单独的提交中。
7. **文档随行为一起修改。** 用户文档位于 `docs-site/`。
8. **只格式化你改动的内容。** 对你修改过的 TypeScript 运行 `npx biome check --write <files>`，对你新建的 Dart 文件运行 `dart format <files>`。现有应用代码并不符合 `dart format` 的行宽，所以请手动编辑现有的 Dart 文件。不要重新格式化整个文件夹。

## 提交修改

1. Fork 仓库，并从 `main` 创建一个分支。
2. 以小而专注的提交完成修改，并附带测试。
3. 为每个提交签署：

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   这会添加一行 `Signed-off-by`，用以证明你遵守[开发者原创证书](https://developercertificate.org/)：即修改由你编写，或你有权提交它。
4. 在 `casama-ai/casama` 上发起拉取请求并填写模板：改了什么、为什么改，以及你是如何测试的。
5. 在你的第一个拉取请求中留言，签署一次性的[贡献者许可协议](https://github.com/casama-ai/casama/blob/main/CLA.md)："I have read the Casama CLA (CLA.md) and I agree to it."

维护者通常会在几天内审核。小的拉取请求审核得最快。

**我们采纳之后会发生什么：** 公开仓库是 Casama 私有仓库的副本，每次通过一个同步提交更新。维护者会把你的拉取请求复制到私有仓库中，将你列为共同作者，并在那里运行完整的检查。之后你的修改会出现在下一个同步提交中，我们会附上该提交的链接并关闭你的拉取请求。因此拉取请求会显示为已关闭而不是已合并，但修改和你的署名都会进入仓库。

## 许可证

应用、`computerd` 和安全规则（规定机器人何时必须先询问、在网站上绝不能做什么、谁可以在工作区中做什么、免打扰时段以及如何隐藏机密）、机器人的电脑镜像和网络防护采用 AGPL-3.0 许可证。SDK、CLI、MCP 服务器、插件工具包、示例和本文档采用 Apache-2.0 许可证，因此你基于 Casama 构建的东西可以使用任何许可证。Casama Cloud 运行在 Casama Engine 上，后者不是开源的。你的贡献将以你所修改文件夹的许可证发布，每项贡献都需要签署一次性的[贡献者许可协议](https://github.com/casama-ai/casama/blob/main/CLA.md)。详情参见 [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)，派生项目使用 Casama 名称的规定参见 [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md)。
