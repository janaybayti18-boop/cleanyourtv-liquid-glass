# CleanYourTV - Liquid Glass Edition

**Liquid Glass custom edition by [janaybayti18-boop](https://github.com/janaybayti18-boop).**

A cinematic Android TV experience with a seven-column glass dock, an enhanced app library, an optional Now Playing card, and a photo-enhanced news screensaver. Developed and customized for a real Vu / Hisense TV, with documented setup and recovery workflows.

**Tested device (reported by the project owner):** Vu California / Hisense HiSmartTV A4, Android TV 9 (SDK 28). Other devices require separate compatibility checks. This is an unofficial community project, not affiliated with Apple, Google, Hisense or Vu.

## Features

- Seven-column frosted-glass dock, focus glow, smaller hero title, no dock dots or last-opened line.
- Optional Now Playing card using Android media sessions. Notification-listener permission is sensitive; grant only if you want this feature.
- Five-column app library option and customizable dock order.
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

## Screenshots

Real screenshots from the Vu / Hisense test TV, with the Wi-Fi name redacted. Installed apps and dock order may differ from the public defaults.

**Cinematic home screen**

![Seven-app glass dock on the test TV](docs/showcase/launcher-home.png)

**Full-screen app library**

![Five-column app library on the test TV](docs/showcase/app-library.png)

## AI-assisted setup

See [AI-SETUP.md](AI-SETUP.md) for a reusable setup prompt. Review proposed commands before executing them on a TV.

## Privacy and limitations

Backups, screenshots, local feeds, ADB keys, build outputs, and APKs are excluded from Git. Media metadata is read locally by the launcher. The screensaver makes network requests to configured feed providers and Wikimedia Commons. Image attribution/license handling and broader device compatibility need review before this is presented as a stable release. The source is provided as-is; no warranty.

## Credits and license

Custom edition development, configuration, integration and testing: [janaybayti18-boop](https://github.com/janaybayti18-boop). The original CleanYourTV foundation is by [Gathin23](https://github.com/Gathin23/cleanyourtv) and its contributors. Original MIT license and upstream notices are retained in [LICENSE](LICENSE). See [README-UPSTREAM.md](README-UPSTREAM.md) for the original documentation and credits. Individual Wikimedia images and third-party apps have their own licenses and terms.
