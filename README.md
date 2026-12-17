# CleanYourTV - Liquid Glass Edition

**Liquid Glass custom edition by [janaybayti18-boop](https://github.com/janaybayti18-boop).**

An open-source Android TV launcher with an Apple TV-inspired Liquid Glass design, a seven-column glass dock, optional Now Playing card, reversible debloating and a photo-enhanced news screensaver. Developed and customized for a real Vu / Hisense TV, with documented setup and recovery workflows.

**Tested device (reported by the project owner):** Vu California / Hisense HiSmartTV A4, Android TV 9 (SDK 28). Other devices require separate compatibility checks. This is an unofficial community project, not affiliated with Apple, Google, Hisense or Vu.

## Install with AI - No Coding Required

Use a coding assistant with access to your computer and terminal, such as Codex, Claude Code, Cursor or Antigravity. Your TV and computer should be on the same trusted local network. You may need to approve tool access, install dependencies, enable debugging temporarily, and confirm changes on the TV.

**Copy the entire prompt below into your AI assistant. The repository URL is already filled in.**

```text
I want to customize my own Android TV using CleanYourTV - Liquid Glass Edition.

Repository: https://github.com/janaybayti18-boop/cleanyourtv-liquid-glass

Act as my hands-on setup assistant. Use your available computer and terminal tools to do the work yourself, rather than just giving me commands to copy. Ask me only for information, preferences, physical TV actions, and approvals you genuinely need.

1. Clone the repository, read its documentation and inspect the scripts. Identify my TV model, Android version, SDK, CPU ABI and firmware compatibility. Stop if the device is unsupported. Install the required Python, Java and Android build dependencies with my approval.
2. Ask permission to connect to my TV. Use the local TV address I provide and authorized ADB pairing. Never expose debugging to the internet. Before making changes, save the package list, disabled packages, original Home component, settings and a screenshot in the ignored local backup folder.
3. Ask what I want to keep and customize: streaming apps, dock order, wallpaper, visual effects, optional Now Playing card, screensaver topics and idle time. Explain optional notification access and network requests.
4. Propose a model-specific debloat plan for my approval. Disable only verified nonessential packages in small reversible batches. Preserve TV inputs, tuners, keyboard, Play services, updates and recovery access. Test the custom launcher before changing stock Home.
5. Build the launcher and install it using the reviewed repository scripts. Configure the optional news and photo screensaver if requested. Do not download or install third-party APKs automatically. Verify each change and stop on unexpected errors.
6. Test Home, remote controls, Wi-Fi, HDMI/AV, tuner and streaming after reboot. Ask me to perform any physical remote tests you cannot do. Restore failed changes using the recorded original states.
7. Finish by disabling debugging, revoking authorizations, verifying the ADB port is closed, and giving me a concise setup report and recovery instructions. Keep private device information out of Git.

Do not assume every TV is supported. Do not claim success until the relevant checks pass. If you lack computer or terminal access, tell me before proceeding.
```

The same prompt is available in [AI-SETUP.md](AI-SETUP.md). Automated setup depends on your assistant's permissions and your TV's compatibility; it is not guaranteed to be unattended.

## Features

- Seven-column frosted-glass dock, focus glow, smaller hero title, no dock dots or last-opened line.
- Optional Now Playing card using Android media sessions. Notification-listener permission is sensitive; grant only if you want this feature.
- Customizable dock order.
- News and photo screensaver: RSS headlines, clock, topic-based Wikimedia Commons thumbnails streamed into memory, and photo-only lifestyle slides. RSS metadata may still be cached locally.
- Model-specific, reversible package disabling using upstream tools. No universal debloat list.
- Optional upstream family add-ons and Windows installation helpers.

## Before starting

Use only a TV you own or have permission to administer. Back up its package state, stock Home component, settings and screenshots locally. Check the upstream [device notes](docs/devices/) and [original guide](README-UPSTREAM.md) before changing anything. Keep inputs, tuner, keyboard, Play services, stock launcher recovery and updates intact. Test a custom launcher before disabling stock Home. Do not expose ADB to the internet.

## Windows setup

Install Python 3, JDK 17, and Android SDK 34 (check each module's build.gradle for requirements). Clone this repository. Enable debugging temporarily on the TV, approve its pairing prompt, and use its actual local address instead of the placeholder below.

```powershell
python -m venv tools\venv
.\tools\venv\Scripts\python.exe -m pip install -r tools\requirements.txt
.\install-when-home.ps1 -TvHost "<TV_IP>"
```

The helper builds the launcher and leaves optional notification access and the screensaver off unless explicitly selected. Review the upstream launcher script first: it changes the default Home app and may disable a recognized stock launcher. Only continue after backing up and verifying recovery for your device. It does not debloat or fetch third-party APKs automatically.

To opt into the media card and the five-minute screensaver:

```powershell
Copy-Item addons\news-screensaver\feeds.public.example.txt addons\news-screensaver\feeds.txt
.\install-when-home.ps1 -TvHost "<TV_IP>" -NowPlaying -NewsScreensaver
```

If the TV goes to standby instead of showing a screensaver, adjust its own energy settings. Test remote buttons, Home, Inputs and streaming, then turn off debugging and revoke authorizations. See [Vu-specific notes](README-VU.md) for recovery and customization.

## Customize

Edit `launcher/app/src/main/res/values/config.xml` for dock order, columns and visual effects. Edit the local `addons/news-screensaver/feeds.txt` for up to ten HTTPS feeds. Rebuild with the helper. Use official stores or trusted publishers for optional streaming apps; no third-party APKs or credentials are bundled.

## Before and after

![Before: stock Android TV launcher. After: Liquid Glass on the test TV, with an arrow showing the transformation.](docs/showcase/before-after-hd-xyz.webp)

The before image is a stock-launcher reference from the [upstream CleanYourTV documentation](docs/stock-home.jpg). The after screenshot is from the Vu / Hisense test TV; the Wi-Fi name was replaced with `xyz` for privacy. Installed apps and dock order may differ from the public defaults.

[View stock-launcher reference](docs/showcase/launcher-before-hd.webp) · [View full-resolution after screenshot](docs/showcase/launcher-after-xyz.png)

## Privacy and limitations

Backups, screenshots, local feeds, ADB keys, build outputs, and APKs are excluded from Git. Media metadata is read locally by the launcher. The screensaver makes network requests to configured feed providers and Wikimedia Commons. Image attribution/license handling and broader device compatibility need review before this is presented as a stable release. The source is provided as-is; no warranty.

## Credits and license

Custom edition development, configuration, integration and testing: [janaybayti18-boop](https://github.com/janaybayti18-boop). The original CleanYourTV foundation is by [Gathin23](https://github.com/Gathin23/cleanyourtv) and its contributors. Original MIT license and upstream notices are retained in [LICENSE](LICENSE). See [README-UPSTREAM.md](README-UPSTREAM.md) for the original documentation and credits. Individual Wikimedia images and third-party apps have their own licenses and terms.
