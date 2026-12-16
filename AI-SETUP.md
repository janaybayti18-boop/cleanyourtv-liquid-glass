# AI-assisted Android TV setup prompt

Copy the entire prompt below into a coding assistant with computer and terminal access. No coding experience is required, but you must approve device connections and sensitive changes.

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
