<p align="center">
  <a href="README.md">简体中文</a> · <b>English</b>
</p>

<p align="center">
  DSH Go Lite is a trimmed fork of <a href="https://github.com/ccch1mneyyy/dsh-Go">DSH Go</a>, focused on work: DeepSeek Harness on your phone, ready for chats, files, plugins and tasks on a remote computer.
</p>

<p align="center">
  <a href="LICENSE"><img alt="License AGPL-3.0" src="https://img.shields.io/badge/license-AGPL--3.0-4B67B4?style=flat-square&labelColor=2B3245"></a>
  <a href="https://github.com/hairyf/dsh-go-lite"><img alt="GitHub" src="https://img.shields.io/badge/GitHub-hairyf%2Fdsh--go--lite-4B67B4?style=flat-square&logo=github&logoColor=white&labelColor=2B3245"></a>
</p>

<br>

## What this is

DSH Go Lite keeps DSH Go's work-focused core: an on-device engine, remote connections to your computer, phone control, chats and tools, plugins and sharing. It is a third-party client built on [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness). The DSH engine runs on your phone; model requests are still handled by the model provider you configure.

It is **not** a full copy of DSH Go. Compared with the original, Lite drops what does not serve work:

- Pets, desktop pets, floating windows and pet packs
- The companion room (Live2D companion, memory, home-screen cards)
- The tavern (character cards, lorebooks, stage and role-play)
- The beta star prompt
- The whale launch animation
- The whale launch animation

Everything else aimed at work stays: the native interface, local engine, remote connections, phone control, sessions, workspaces, plugins, automations and sharing.

## Download

There are **no release packages yet**. Build from source yourself; the APK entry point is [`tooling/build-apk.sh`](tooling/build-apk.sh), and the full steps are under [Build from source](#build-from-source). Releases will be published on this repository's [GitHub Releases](https://github.com/hairyf/dsh-go-lite); in-app updates check only this repository, not the original download site or beta channel.

## Features

- **On-device runtime:** install Ubuntu, Node.js and DSH from the app without Root or a separate Termux installation.
- **Remote connections:** use DSH on a computer or server through SSH or [DSHarness Remote](https://github.com/liguobao/ds-harness-remote).
- **Phone control:** after you enable the required permissions, let the local engine read the screen, tap and type. You can stop it at any time.
- **Chat and tools:** switch models, send images, use voice input, and respond to tool approvals and questions. Native and web interfaces are available.
- **Plugin interfaces:** use native tool cards, forms and panels from plugins adapted for DSH Go Lite. This repository includes an SDK, guides and examples.
- **Sessions and workspaces:** session list, subagents and agent teams, terminal, workspace files and automations.
- **Sharing and appearance:** share, export and replay conversations, and customize themes, icons and wallpapers.

Capabilities depend on the host and connection. DSHarness Remote currently accepts image attachments only, does not open the web interface inside the app, limits plugin management to enabling or disabling plugins, and does not support DS Bot or conversation-log export. See [Engine and remote hosts](docs/guide/en/03-engine-hosts.md).

## Install

Installation requires Android 8.0 (API 26) or later. For now, build an APK first as described under [Build from source](#build-from-source), then install it.

1. Build the APK for your device architecture, and follow Android's prompt to allow that installation source.
2. On first launch, choose an on-device runtime or a remote host.
3. Configure a model and its credentials for the selected host, then start a conversation. Some remote providers must be configured on the host itself.

A remote-only setup does not need a local runtime on the phone. Phone control works with the local engine outside safe mode and requires permissions such as Accessibility, as explained in the app. Non-disruptive mode additionally requires Android 14 or later and Shizuku or self-ADB. Follow the [user guide](docs/guide/README.md) for setup.

The local engine uses compatible PRoot startup by default. Direct startup is off by default in Developer options; see [Troubleshooting](docs/guide/en/11-faq.md) for compatibility and fallback behavior. The current Android build targets APK sideloading, not Google Play distribution.

## Data and permissions

Model requests go to the provider you configure. During phone-control tasks, relevant screen text may be sent to the model, and vision-capable models may receive screenshots. Read the app's permission disclosure before enabling the feature.

“Send anonymous usage statistics” is on by default. You can turn it off during onboarding or in Settings → Privacy and sharing. See [Troubleshooting](docs/guide/en/11-faq.md) for the fields collected and what happens when it is disabled. Review content before sharing it; recipients can save a copy of a shared link or file's contents.

## Risks and disclaimer

DSH Go Lite is an unofficial community fork. It is not affiliated with, endorsed by, or a representative of DeepSeek. Before using it, please understand:

- **AI is fallible:** answers, code and actions may be wrong, and malicious instructions in web pages, messages or files may mislead it. Verify important results; do not rely solely on AI output for high-stakes medical, legal or investment decisions.
- **Tools have real effects:** commands and file changes on local or remote hosts, as well as phone control, may cause data loss, privacy breaches, or harm to accounts, funds or devices. Skipping confirmations, relaxing app rules or lifting limits reduces safeguards; confirmation and blocking mechanisms cannot eliminate all risks. Keep default protections, grant only necessary permissions, and avoid lifting limits on devices holding payment or banking details. See the [phone-control guide](docs/guide/en/04-phone-control.md).
- **Third-party services and costs:** models, remote hosts and plugins operate under their own terms. Data handling, availability and charges depend on the services and configuration you choose. Running locally does not mean the model is offline or that data never leaves the device.
- **Take precautions:** back up important data, connect only to trusted hosts, install only trusted plugins, and monitor model usage and costs. Do not leave AI unattended on irreversible or high-risk tasks.
- **No warranty and limits of liability:** to the extent permitted by applicable law, the software is provided “as is,” without guarantees of accuracy, continuous availability or fitness for a particular purpose. See sections 15–17 of [LICENSE](LICENSE) for warranty disclaimers and liability limits. This notice does not exclude or limit liability that cannot legally be excluded or limited, or reduce your statutory rights.

## FAQ

<details>
<summary><b>Is this an official DeepSeek app?</b></summary>
<br>

No. DSH Go Lite is an unofficial client made by the community, built on the open-source [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness). DSH itself runs on your phone; model requests go to the provider you configure, so it needs a connection and bills your account with that provider.

</details>

<details>
<summary><b>How does it relate to DSH Go?</b></summary>
<br>

DSH Go Lite is a trimmed fork of [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go). It keeps the upstream AGPL-3.0 code and work features, and drops pets, the companion room, the tavern and other non-work parts. Upstream and original-author credits are under [Upstream and license](#upstream-and-license).

</details>

<details>
<summary><b>Is it safe?</b></summary>
<br>

The local web interface only answers to the app itself. Shared links are end-to-end encrypted: the key lives only in the link, and the server never sees the content, but anyone with the complete link can read and save it. Phone control retains sensitive-action protections by default; relaxing app rules or using “Lift limits” reduces those protections. Safeguards cannot guarantee zero risk. See [Risks and disclaimer](#risks-and-disclaimer) and the [phone-control guide](docs/guide/en/04-phone-control.md).

</details>

<details>
<summary><b>Will the system kill it in the background?</b></summary>
<br>

Some battery savers hold apps back. When that happens, DSH Go Lite tells you and opens the right setting, on vivo, Xiaomi, Huawei, Honor and OPPO.

</details>

<details>
<summary><b>What phone do I need?</b></summary>
<br>

Android 8 or later. Running DSH on the phone needs the built-in environment, so keep about 1 GB free; connecting to DSH on a computer or server doesn't.

</details>

<details>
<summary><b>Is it open source?</b></summary>
<br>

Yes. The code is in this repository under [AGPL-3.0](LICENSE); `sdk/` and `examples/` are MIT. This fork keeps the upstream copyright and license notices; see [Upstream and license](#upstream-and-license) for credit requirements.

</details>

## Build from source

The following workflow targets **Linux x86_64**. The toolchain script currently defaults to JDK 17, Flutter 3.47.7 and the Android SDK/NDK. The app requires Dart `^3.13.5`. Prepare Bash, Git, curl, tar, unzip, xz, Python 3, zstd (for unpacking zstd-compressed deb archives when Python does not provide `compression.zstd`), file and standard GNU utilities. Resolving Ubuntu package locks again also requires gpgv.

Start with the complete source tree and project assets. Fonts, images and other files declared in `app/pubspec.yaml` are build inputs. The following script generates the runtime bundle.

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

The toolchain script downloads the SDK/NDK and emulator images and runs Android SDK license acceptance. Its default location is `~/dev`; set `DEV_ROOT` to use a separate directory. The script reuses existing installations, so check their versions before building.

The output is `app/build/app/outputs/flutter-apk/app-arm64-release.apk`. Runtime assembly uses the versions and verification data pinned in the repository and needs network access to download dependencies. `DSH_BETA_TOKEN_FILE=` leaves out the maintainer's beta-channel token. `--keep-daemon` preserves Gradle daemons, which is useful when working on other Android projects at the same time.

For an x86_64 APK, generate its runtime first:

```bash
bash runtime/build-runtime.sh x86_64
DSH_BETA_TOKEN_FILE= bash tooling/build-apk.sh -f x64 --keep-daemon
```

Without `app/android/key.properties`, a local release build uses debug signing. Install it on a test device and preserve existing data; do not uninstall your daily-use app just to resolve a signing mismatch. Do not commit signing keys or their configuration.

To inspect APK build commands without building:

```bash
DSH_BETA_TOKEN_FILE= bash tooling/build-apk.sh --dry-run -f all
```

## Repository layout

| Path | Contents |
| --- | --- |
| `app/` | Flutter interface, Android Kotlin code, and iOS Swift code under development |
| `packages/dsh_client/` | Dart client for the DSH Web API |
| `packages/dsh_remote/` | Dart client for DSH Remote |
| `runtime/` | Android Linux runtime assembly, iOS runtime specialization, engine patches and the app bridge |
| `sdk/plugin-kit/` | Native plugin authoring kit, used from the repository and not published to npm |
| `examples/plugins/` | Example plugins |
| `docs/guide/`, `docs/plugins/` | User guide and plugin authoring guides |
| `docs/assets/` | Showcase images used on this page |
| `tooling/` | Toolchain, Android APK/iOS development build, and diagnostic scripts |
| `services/`, `site/`, `infra/` | Supporting share service, website and deployment materials |

## Contribute

Report bugs and suggest improvements in [Issues](https://github.com/hairyf/dsh-go-lite/issues). For code, documentation and translation changes, start with [CONTRIBUTING.en.md](CONTRIBUTING.en.md). Plugin authors can use the [plugin guides](docs/plugins/en/README.md) and [SDK](sdk/plugin-kit/README.en.md).

Report security issues through [SECURITY.en.md](SECURITY.en.md). Keep vulnerability details and credentials out of public issues.

## Upstream and license

This repository is a fork of [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go), under the upstream AGPL-3.0 license. The original author is [ccch1mneyyy](https://github.com/ccch1mneyyy).

- **Keep the credits.** When redistributing this fork or building on it, credit the upstream repository and author in the repository README, the in-app About screen and the release page, and retain copyright, license and modification notices as AGPL-3.0 requires.
- **Brand and assets.** The DSH Go name and logo belong to the original author and are not covered by AGPL-3.0; this fork no longer includes the Deepy and Whale girl mascots. Ship a modified build under your own name and assets; see [ASSETS.md](ASSETS.md).

**License clarification:** AGPL-3.0 permits modification, redistribution and commercial use subject to its terms. The credit requirements above are the upstream author's collaboration request and basic respect for upstream work; they do not change the licenses of `sdk/`, `examples/` or third-party content.

## License and acknowledgments

This project is licensed under [AGPL-3.0](LICENSE). `sdk/` and `examples/` remain **MIT**. Third-party code and assets retain the terms stated in their own notices.

- [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness): the agent DSH Go Lite runs and connects to.
- [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go): the upstream project this fork comes from.

Code derived from Phase is used under the MIT License with the author's permission. DeepSeek Harness, PiPilot, DS Bot, DSH Remote and other third-party components and assets retain their own licenses and attribution. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for sources and terms.

<sub>Remote connections follow the [ds-harness-remote](https://github.com/liguobao/ds-harness-remote) (MIT) protocol; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for sources and terms.</sub>

<br>

<p align="center"><sub>DSH Go Lite is an unofficial community fork. It is not affiliated with or endorsed by DeepSeek. DeepSeek names and marks belong to their owners.</sub></p>
