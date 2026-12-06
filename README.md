<p align="center">
  <b>简体中文</b> · <a href="README.en.md">English</a>
</p>

<p align="center">
  DSH Go Lite 是 <a href="https://github.com/ccch1mneyyy/dsh-Go">DSH Go</a> 的精简 fork，专注办公：把 DeepSeek Harness 装进手机，随时处理对话、文件、插件和远程电脑上的任务。
</p>

<p align="center">
  <a href="LICENSE"><img alt="许可证 AGPL-3.0" src="https://img.shields.io/badge/%E8%AE%B8%E5%8F%AF%E8%AF%81-AGPL--3.0-4B67B4?style=flat-square&labelColor=2B3245"></a>
  <a href="https://github.com/hairyf/dsh-go-lite"><img alt="GitHub" src="https://img.shields.io/badge/GitHub-hairyf%2Fdsh--go--lite-4B67B4?style=flat-square&logo=github&logoColor=white&labelColor=2B3245"></a>
</p>

<br>

## 这是什么

DSH Go Lite 保留了 DSH Go 的办公主线：手机本机引擎、远程连接电脑、手机操控、对话与工具、插件和分享。它是一个基于 [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) 的第三方客户端；运行在手机上的是 DSH 引擎，模型请求仍由你配置的模型提供方处理。

它**不是** DSH Go 的完整复刻。和原版相比，Lite 删掉了与办公无关的部分：

- 宠物、桌宠、悬浮窗与宠物包
- 伙伴小屋（Live2D 伙伴、记忆、桌面卡片）
- 酒馆（角色卡、世界书、舞台与角色扮演）
- 公测星标提示
- 开屏鲸鱼动画

除此之外，原版里面向办公的界面、本机引擎、远程连接、手机操控、会话、工作区、插件、自动化任务和分享能力都保留。

## 下载

目前**暂无发布包**，请从源码自行构建。APK 构建入口是 [`tooling/build-apk.sh`](tooling/build-apk.sh)，完整步骤见下面的[从源码构建](#从源码构建)。发布时安装包和更新清单都会挂在本仓库的 [GitHub Releases](https://github.com/hairyf/dsh-go-lite/releases)；App 内更新只检查这个仓库，不使用原版的下载站或内测通道。

## 可以做什么

- **本机运行**：在 App 内安装 Ubuntu、Node.js 与 DSH 运行环境，无需 Root 或另装 Termux。
- **远程连接**：通过 SSH 或 [DSHarness Remote](https://github.com/liguobao/ds-harness-remote) 使用电脑、服务器上的 DSH。
- **手机操控**：在你开启权限后，让本机引擎读取屏幕、点按和输入，并可随时停止。
- **对话与工具**：切换模型，发送图片、使用语音输入，处理工具审批和提问；支持原生界面与网页模式。
- **插件界面**：使用适配 DSH Go Lite 的原生工具卡、表单和面板；仓库提供 SDK、教程和示例。
- **会话与工作区**：会话列表、子代理与智能体团队、终端、工作区文件、自动化任务。
- **分享与外观**：分享、导出和回放对话，调整主题、图标和壁纸。

功能随主机和连接方式不同。DSHarness Remote 当前只支持图片附件，不能在 App 内打开网页版，插件管理限于开关，且不支持 DS Bot 和对话日志导出。详见[本机引擎与远程主机](docs/guide/zh/03-engine-hosts.md)。

## 安装

安装要求为 Android 8.0（API 26）及以上。目前需要先按[从源码构建](#从源码构建)生成 APK，再安装到手机。

1. 自行构建对应架构的 APK，并按系统提示允许该安装来源。
2. 首次启动时，选择在本机安装运行环境，或连接远程主机。
3. 为所选主机配置模型和所需凭据，再开始对话；部分远程渠道需要在主机侧配置。

仅连接远程主机时，不必在手机上安装本机运行环境。手机操控只对正常模式下的本机引擎开放，需要按界面说明开启无障碍等权限；不打扰模式另外要求 Android 14 及以上，以及 Shizuku 或自连 ADB。首次使用可按[使用指南](docs/guide/README.md)逐项配置。

本地引擎默认使用 PRoot 兼容启动。开发者选项中的直接启动默认关闭，开启后的兼容性和回退方式见[常见问题](docs/guide/zh/11-faq.md)。当前 Android 构建以 APK 侧载为目标，不是 Google Play 发布配置。

## 数据与权限

模型请求会发送给你配置的提供方。开启手机操控后，任务需要的屏幕文字可能发送给模型，支持看图的模型也可能收到截图；请先阅读 App 的权限说明。

“发送匿名使用统计”默认开启，可在首次引导或“设置 → 隐私与分享”关闭。采集范围和关闭后的处理见[常见问题](docs/guide/zh/11-faq.md)。分享内容前，请检查预览；收到链接或文件的人可以保存其中的内容。

## 风险提示与免责声明

DSH Go Lite 是社区开发的非官方 fork，与 DeepSeek 无关联，也不代表 DeepSeek。使用前请了解：

- **AI 并非万无一失**：回答、代码和操作可能出错，也可能被网页、消息或文件中的恶意指令误导。请核验重要结果；医疗、法律、投资等高风险决策不应仅依赖 AI 输出。
- **工具会产生真实影响**：本机或远程主机上的命令、文件修改及手机操控可能导致数据丢失、隐私泄露、账号、资金或设备损失。免确认、放宽应用规则或解除限制会减少保护；确认与拦截机制不能保证消除所有风险。建议保留默认保护，只授予必要权限，不在存有支付或银行信息的设备上解除限制。详见[手机操控指南](docs/guide/zh/04-phone-control.md)。
- **第三方服务与费用**：模型、远程主机和插件等按各自条款运行；相关数据处理、服务可用性和费用取决于你选择的服务与配置。本机运行不等于模型离线，也不代表数据不会离开设备。
- **使用前做好防护**：备份重要数据，只连接可信主机、安装可信插件，留意模型用量与费用；不要让 AI 无人值守地处理不可逆或高风险任务。
- **无担保与责任范围**：在适用法律允许的范围内，本软件按“现状”提供，不保证准确性、持续可用性或满足特定用途；相关无担保及责任限制见 [LICENSE](LICENSE) 第 15–17 条。本声明不排除或限制依法不得排除或限制的责任，也不减损你依法享有的权利。

## 常见问题

<details>
<summary><b>和 DeepSeek 官方是什么关系？</b></summary>
<br>

没有关系。DSH Go Lite 是社区开发的非官方客户端，基于开源的 [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) 构建。手机上运行的是 DSH 本身；模型请求发给你配置的模型提供方，需要联网，按你在提供方的账户计费。

</details>

<details>
<summary><b>和 DSH Go 是什么关系？</b></summary>
<br>

DSH Go Lite 是 [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go) 的精简 fork，沿用其 AGPL-3.0 代码与办公能力，删掉了宠物、伙伴小屋和酒馆等非办公功能。上游项目和原作者的信息见[上游与授权](#上游与授权)。

</details>

<details>
<summary><b>安全吗？</b></summary>
<br>

本机网页版只接受 App 自己的访问。分享链接端到端加密，密钥只在链接里，服务器看不到内容，但获得完整链接的人可以读取并保存内容。手机操控默认保留敏感操作保护；放宽应用规则或开启「解除限制」会减少这些保护。安全机制不能保证零风险，详见[风险提示与免责声明](#风险提示与免责声明)和[手机操控指南](docs/guide/zh/04-phone-control.md)。

</details>

<details>
<summary><b>切到后台会被杀吗？</b></summary>
<br>

部分系统的省电策略会拦住后台。DSH Go Lite 发现后会提醒你，并直达对应的放行设置，vivo、小米、华为、荣耀、OPPO 都有。

</details>

<details>
<summary><b>对手机有什么要求？</b></summary>
<br>

Android 8 及以上。在手机上运行 DSH 要先准备内置的运行环境，请预留约 1 GB 空间；只连电脑或服务器上的 DSH 可以不装。

</details>

<details>
<summary><b>开源吗？</b></summary>
<br>

开源，代码就在这个仓库，以 [AGPL-3.0](LICENSE) 发布，`sdk/` 和 `examples/` 为 MIT。本 fork 保留上游的版权与许可声明，再发布和 fork 时的署名要求见[上游与授权](#上游与授权)。

</details>

## 从源码构建

以下流程面向 **Linux x86_64**。当前工具链脚本默认安装 JDK 17、Flutter 3.47.7 和 Android SDK/NDK；App 要求 Dart `^3.13.5`。准备 Bash、Git、curl、tar、unzip、xz、Python 3、zstd（Python 未提供 `compression.zstd` 时用于解包 zstd 压缩的 deb）、file 和常见 GNU 命令；重新解析 Ubuntu 软件包锁时还需要 gpgv。

先取得完整源码和项目资源。`app/pubspec.yaml` 声明的字体、图片等都是构建输入，运行时包由下面的脚本生成。

```bash
git clone https://github.com/hairyf/dsh-go-lite.git
cd dsh-go-lite

bash tooling/setup-toolchain.sh
source tooling/env.sh
flutter --version
java -version

bash runtime/build-runtime.sh arm64-v8a
DSH_BETA_TOKEN_FILE= bash tooling/build-apk.sh -f arm64 --keep-daemon
```

工具链脚本会下载 SDK/NDK 与模拟器镜像，并执行 Android SDK 许可接受步骤。默认安装到 `~/dev`；可通过 `DEV_ROOT` 指定独立目录。脚本会复用已有安装，构建前请核对版本。

产物为 `app/build/app/outputs/flutter-apk/app-arm64-release.apk`。运行时构建使用仓库固定的版本与校验信息，并需要联网下载依赖。示例中的 `DSH_BETA_TOKEN_FILE=` 不嵌入维护者的内测通道令牌；`--keep-daemon` 保留 Gradle daemon，适合同时开发其他 Android 项目的环境。

构建 x86_64 包时，先生成对应运行时：

```bash
bash runtime/build-runtime.sh x86_64
DSH_BETA_TOKEN_FILE= bash tooling/build-apk.sh -f x64 --keep-daemon
```

未配置 `app/android/key.properties` 时，本地 release 构建使用 debug 签名。请在测试设备上安装，保留已有数据，不要为解决签名冲突直接卸载正在使用的 App。发布签名与密钥文件不要提交到仓库。

只查看 APK 构建命令，可运行：

```bash
DSH_BETA_TOKEN_FILE= bash tooling/build-apk.sh --dry-run -f all
```

## 目录

| 路径 | 内容 |
| --- | --- |
| `app/` | Flutter 界面、Android Kotlin 实现与开发中的 iOS Swift 实现 |
| `packages/dsh_client/` | DSH Web API 的 Dart 客户端 |
| `packages/dsh_remote/` | DSH Remote 的 Dart 客户端 |
| `runtime/` | Android Linux 运行时、iOS 运行时特化、引擎补丁与 App 桥接 |
| `sdk/plugin-kit/` | 原生插件作者工具包；在仓库中使用，未发布到 npm |
| `examples/plugins/` | 插件示例 |
| `docs/guide/`、`docs/plugins/` | 用户指南、插件开发教程 |
| `docs/assets/` | 本页用到的展示图 |
| `tooling/` | 工具链、Android APK/iOS 开发构建与诊断脚本 |
| `services/`、`site/`、`infra/` | 配套分享服务、网站和部署材料 |

## 参与贡献

问题反馈和改进建议可提交到 [Issues](https://github.com/hairyf/dsh-go-lite/issues)。代码、文档和翻译贡献请先看 [CONTRIBUTING.md](CONTRIBUTING.md)。插件作者可以从[插件教程](docs/plugins/README.md)和 [SDK](sdk/plugin-kit/README.md)开始。

安全问题请按 [SECURITY.md](SECURITY.md) 报告，避免在公开 Issue 中提交漏洞细节或凭据。

## 上游与授权

本仓库是 [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go) 的 fork，遵循上游的 AGPL-3.0 许可证。原作者为 [ccch1mneyyy](https://github.com/ccch1mneyyy)。

- **保留来源标注**：再发布本 fork 或基于它继续开发时，请在仓库说明、应用「关于」页和发布页面保留上游仓库与原作者信息，并按 AGPL-3.0 保留版权、许可及修改声明。
- **品牌与素材**：DSH Go 的名称和标识归原作者所有，不在 AGPL 授权范围内；本 fork 不再包含 Deepy、鲸娘等吉祥物素材。以修改版身份发布时请使用自己的名称和素材，见 [ASSETS.md](ASSETS.md)。

**许可说明**：AGPL-3.0 允许符合其条款的修改、再发布和商业使用；上述署名要求是上游作者的协作请求，也是对上游成果的基本尊重。本说明不改变 `sdk/`、`examples/` 及第三方内容的许可。

## 许可证与致谢

本项目采用 [AGPL-3.0](LICENSE)；`sdk/` 和 `examples/` 保持 **MIT**。第三方代码和素材以各自声明为准。

- [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness)：DSH Go Lite 运行和连接的就是它。
- [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go)：本 fork 的上游项目。

Phase 相关代码经作者授权按 MIT 许可使用。DeepSeek Harness、PiPilot、DS Bot、DSH Remote 及其他第三方组件、素材保留各自的许可证和署名。具体来源和条款见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

<sub>远程连接协议与 [ds-harness-remote](https://github.com/liguobao/ds-harness-remote)（MIT）兼容；来源与条款见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。</sub>

<br>

<p align="center"><sub>DSH Go Lite 是社区开发的非官方 fork，与 DeepSeek 没有关联，也不代表 DeepSeek。DeepSeek 名称与标识归其所有者所有。</sub></p>
