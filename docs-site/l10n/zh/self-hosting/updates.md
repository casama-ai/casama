# 更新与回滚

新的自托管版本会随 Casama Cloud 的服务器更新一同发布，所以自托管服务器可以运行与 Cloud 相同的内容。每个版本都会按 digest 固定每个镜像。

## 在桌面 App 中

App 每天检查一次新版本。有新版本时，选择 **更新**。它会：

1. 备份服务器。
2. 拉取新镜像。
3. 执行数据库迁移并启动新版本。
4. 等待服务器报告运行正常。

如果健康检查失败，App 会恢复到你之前运行的镜像。

## 在服务器上

```sh
casama selfhost update
```

它的操作相同：备份、拉取、迁移、启动、健康检查，检查失败时恢复到之前的镜像。你在 `.env` 中的设置和你的数据都会保留。

如果你是手动安装且不使用 CLI，请先备份，然后把较新的版本解压到安装文件夹中覆盖，再重新运行 `./install.sh`。它会保留 `.env`。这种方式不会自动回退到旧版本。

运行可以在重启后继续。等待批准、密钥或接管的运行会继续，等待的时间不计入运行的时间上限。

## 更新之后

- 用 `casama selfhost status` 和管理控制台检查服务器。
- 电脑会在下次休眠并唤醒或重启时用上新的电脑镜像，同时保留它的文件和登录状态。

## 如果更新回滚了

你的服务器会再次运行之前的版本。回滚只会恢复之前的镜像，不会恢复数据库：更新已经做出的数据库更改会保留。如果之前的版本无法在这些更改上启动，请恢复更新前的备份（见下文）。阅读日志，修复其中报告的问题，然后再试一次：

```sh
casama selfhost logs migrate api worker
```

更新前的备份会保留在磁盘上。如果还想把数据也恢复，请看[恢复](/self-hosting/operations#restore)。

## 版本

版本号形如 `2026.11.26-c20edba`：构建日期和所基于的提交。安装文件夹中的 `images.env` 以 `CASAMA_ENGINE_VERSION` 记录你运行的版本。最新版本列在 `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`。

## 相关内容

- [运维](/self-hosting/operations)
- [许可证](/self-hosting/licenses)
- [故障排查](/self-hosting/troubleshooting)
