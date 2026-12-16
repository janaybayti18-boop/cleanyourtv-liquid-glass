# AI-assisted Android TV setup prompt

Paste the following into a coding assistant with access to your computer. Replace the repository URL and model.

> I own or have permission to administer this Android TV. Repository: <REPOSITORY_URL>. TV model: <MODEL>.
>
> 1. Inspect the repository and upstream device documentation. Verify Android TV / Google TV, SDK, CPU ABI, firmware restrictions, tools and build requirements. Stop if unsupported. Do not assume all Android TVs are compatible.
> 2. Ask before connecting to my TV. Use the local address I provide and authorized ADB pairing only. Never expose ADB to the internet. Back up package lists, existing disabled state, stock Home, settings and a screenshot into ignored local files.
> 3. Propose changes in small batches. Explain the risks and obtain approval. Never disable critical system packages, inputs, tuners, keyboards, Play services, factory menus or update services. Verify recovery and test the launcher before changing stock Home.
> 4. Ask for dock order, effects, wallpaper, news topics and optional media-card access. Explain notification access and external feed/image requests. Do not install third-party apps automatically.
> 5. Build from source and use the repository's scripts only after reviewing them. Install the launcher and test remote navigation. If requested, configure the screensaver and verify idle behavior. Keep debloat and picture tuning separate, opt-in and model-specific.
> 6. Verify after reboot: Home, remote, HDMI/AV, tuner, Wi-Fi and streaming. Keep a restore plan using the actual recorded package states. Restore any failed change. Turn debugging off and revoke authorizations. Keep personal files out of Git.
