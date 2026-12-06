# 安装到你的电脑上

Casama 桌面 App 一键就能在你自己的电脑上运行服务器，不需要终端。个人版许可证供个人非商业使用，免费；工作用途需要[商业版许可证](/self-hosting/licenses)。

<ReelEmbed id="i3b" />

## 哪些 App 可以这样做

| App | 在这台电脑上运行 |
| --- | --- |
| 从 [casama.ai/download](https://casama.ai/download) 下载的 Mac 版 | 是 |
| Windows 桌面 App | 是 |
| Linux 桌面 App | 是 |
| Mac App Store 版 | 否 |
| iPhone、iPad、Android、Web | 否。它们会连接到你的服务器，请看[在手机上使用你的服务器](/self-hosting/remote-access) |

## 你需要准备

- **Docker。**Mac 或 Windows 上的 Docker Desktop（Windows 使用 WSL 2），或 Linux 上带 Compose v2 的 Docker。App 会帮你安装。
- **约 10 GB 可用磁盘空间。**首次下载约 2.5 GB；加上解压后的内容，镜像约占 10 GB。你的机器人的文件会随时间增加。
- **8 GB 或更多内存。**每台运行中的电脑大约需要 2 GB。
- **一个 Casama 账号**，用于获取免费的个人版许可证。
- **一个模型：**你自己的提供方密钥，或你自己运行的模型，例如 Ollama 中的模型。

## 开始设置

1. 打开 App。在登录页面，选择 **在这台 Mac 上运行**（Windows 和 Linux 上为 **在这台电脑上运行**）。
2. **Docker。**App 会查找 Docker。如果没有，它会引导你去安装程序。Docker 运行后，设置会继续。
3. **服务器。**App 会下载最新的自托管版本，写入配置和新生成的密钥，拉取镜像并启动服务器。首次启动需要几分钟。
4. **许可证。**用你的 Casama 账号登录，获取免费的个人版许可证。如果你有商业版密钥，请改为输入它。
5. **账号和模型。**创建你在这台服务器上使用的账号，然后添加模型密钥或本地模型地址。
6. **手机（可选）。**开启 [Casama Link](/self-hosting/remote-access)，然后用手机扫描二维码。

服务器只在这台电脑上监听。如果它需要的端口被占用，App 会另选一个。

在 Linux 上，如果 Docker 在运行但你的用户无权使用，请运行 `sudo usermod -aG docker $USER`，然后注销并重新登录。

## 改用终端运行

CLI 会安装同一个版本：

```sh
casama selfhost install --local
```

完整步骤请看[安装到服务器上](/self-hosting/server)。

## 保持最新

App 每天检查一次新版本。**更新** 会先备份，再安装新版本，如果新版本无法正常启动，就会恢复到旧版本。请看[更新与回滚](/self-hosting/updates)。

## 相关内容

- [自托管](/self-hosting/)
- [许可证](/self-hosting/licenses)
- [在手机上使用你的服务器](/self-hosting/remote-access)
- [哪些数据会回传](/self-hosting/what-goes-home)
- [故障排查](/self-hosting/troubleshooting)
